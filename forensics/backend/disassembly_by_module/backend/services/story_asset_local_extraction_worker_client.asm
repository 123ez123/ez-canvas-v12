; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.story_asset_local_extraction_worker_client
; NOT original source code.

0000000100e18740 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__>:
100e18740:     	sub	sp, sp, #0xc0
100e18744:     	stp	x28, x27, [sp, #0x60]
100e18748:     	stp	x26, x25, [sp, #0x70]
100e1874c:     	stp	x24, x23, [sp, #0x80]
100e18750:     	stp	x22, x21, [sp, #0x90]
100e18754:     	stp	x20, x19, [sp, #0xa0]
100e18758:     	stp	x29, x30, [sp, #0xb0]
100e1875c:     	add	x29, sp, #0xb0
100e18760:     	mov	x22, x0
100e18764:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e18768:     	ldr	x8, [x8, #0x10]
100e1876c:     	ldr	x8, [x8]
100e18770:     	str	x8, [sp, #0x58]
100e18774:     	ldp	x24, x23, [x2]
100e18778:     	ldp	x21, x20, [x2, #0x10]
100e1877c:     	ldr	x19, [x2, #0x20]
100e18780:     	stp	xzr, xzr, [sp, #0x30]
100e18784:     	str	xzr, [sp, #0x40]
100e18788:     	adrp	x27, 0x102622000 <__MergedGlobals.111+0x168>
100e1878c:     	ldr	x25, [x27, #0x870]
100e18790:     	cbz	x25, 0x100e187d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x90>
100e18794:     	ldr	x8, [x25]
100e18798:     	cmp	x8, #0x2
100e1879c:     	b.lt	0x100e187ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x6c>
100e187a0:     	sub	x8, x8, #0x1
100e187a4:     	str	x8, [x25]
100e187a8:     	b	0x100e187d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x90>
100e187ac:     	ldr	x9, [x25, #0x10]
100e187b0:     	cbz	x9, 0x100e187f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xb8>
100e187b4:     	subs	x8, x8, #0x1
100e187b8:     	str	x8, [x25]
100e187bc:     	b.ne	0x100e187d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x90>
100e187c0:     	ldr	x8, [x25, #0x8]
100e187c4:     	ldr	x8, [x8, #0x30]
100e187c8:     	mov	x0, x25
100e187cc:     	blr	x8
100e187d0:     	adrp	x26, 0x102622000 <__MergedGlobals.111+0x168>
100e187d4:     	add	x26, x26, #0x828
100e187d8:     	ldr	x1, [x26]
100e187dc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e187e0:     	ldr	x2, [x8, #0xdd0]
100e187e4:     	mov	x0, x22
100e187e8:     	mov	w3, #0x28               ; =40
100e187ec:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e187f0:     	mov	x25, x0
100e187f4:     	str	x0, [x26, #0x48]
100e187f8:     	ldr	x9, [x22, #0x38]
100e187fc:     	add	x10, x25, #0x58
100e18800:     	ldr	x8, [x9, #0x8]
100e18804:     	str	x8, [x25, #0x88]
100e18808:     	str	x10, [x9, #0x8]
100e1880c:     	cbz	x8, 0x100e18858 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x118>
100e18810:     	ldrb	w9, [x8, #0x45]
100e18814:     	cmp	w9, #0x1
100e18818:     	b.eq	0x100e18838 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xf8>
100e1881c:     	ldr	x9, [x8, #0x38]
100e18820:     	ldr	x10, [x8, #0x20]
100e18824:     	ldrsw	x11, [x10, #0xa8]
100e18828:     	add	x10, x10, x11, lsl #1
100e1882c:     	add	x10, x10, #0xb8
100e18830:     	cmp	x9, x10
100e18834:     	b.lo	0x100e18858 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x118>
100e18838:     	ldr	x9, [x25, #0x80]
100e1883c:     	cbz	x9, 0x100e18858 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x118>
100e18840:     	ldr	x8, [x8, #0x28]
100e18844:     	str	x8, [x9, #0x10]
100e18848:     	cbz	x8, 0x100e18858 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x118>
100e1884c:     	ldr	x9, [x8]
100e18850:     	add	x9, x9, #0x1
100e18854:     	str	x9, [x8]
100e18858:     	str	wzr, [x25, #0x40]
100e1885c:     	ldr	x8, [x25]
100e18860:     	add	x8, x8, #0x1
100e18864:     	str	x8, [x25]
100e18868:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1886c:     	ldr	x28, [x28, #0x3a0]
100e18870:     	cmp	x23, x28
100e18874:     	b.eq	0x100e188c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x188>
100e18878:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1887c:     	ldr	x8, [x8, #0x380]
100e18880:     	cmp	x23, x8
100e18884:     	b.eq	0x100e18910 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x1d0>
100e18888:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1888c:     	ldr	x8, [x8, #0x388]
100e18890:     	cmp	x23, x8
100e18894:     	b.eq	0x100e18910 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x1d0>
100e18898:     	ldr	x8, [x23, #0x8]
100e1889c:     	ldr	x9, [x8, #0x60]
100e188a0:     	cbz	x9, 0x100e188d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x190>
100e188a4:     	ldr	x9, [x9, #0x48]
100e188a8:     	cbz	x9, 0x100e188d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x190>
100e188ac:     	mov	x0, x23
100e188b0:     	blr	x9
100e188b4:     	sxtw	x0, w0
100e188b8:     	mov	x8, x23
100e188bc:     	cmp	x0, #0x0
100e188c0:     	b.gt	0x100e1891c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x1dc>
100e188c4:     	b	0x100e1890c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x1cc>
100e188c8:     	mov	x8, x28
100e188cc:     	b	0x100e1891c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x1dc>
100e188d0:     	ldr	x9, [x8, #0x70]
100e188d4:     	cbz	x9, 0x100e188e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x1a0>
100e188d8:     	ldr	x9, [x9]
100e188dc:     	cbnz	x9, 0x100e188f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x1b8>
100e188e0:     	ldr	x9, [x8, #0x68]
100e188e4:     	mov	x8, x23
100e188e8:     	cbz	x9, 0x100e1891c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x1dc>
100e188ec:     	ldr	x9, [x9]
100e188f0:     	mov	x8, x23
100e188f4:     	cbz	x9, 0x100e1891c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x1dc>
100e188f8:     	mov	x0, x23
100e188fc:     	blr	x9
100e18900:     	mov	x8, x23
100e18904:     	cmp	x0, #0x0
100e18908:     	b.gt	0x100e1891c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x1dc>
100e1890c:     	cbnz	x0, 0x100e18954 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x214>
100e18910:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e18914:     	add	x8, x8, #0xf78
100e18918:     	ldr	x8, [x8, #0x48]
100e1891c:     	mov	x0, x8
100e18920:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e18924:     	cbz	x0, 0x100e18954 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x214>
100e18928:     	mov	x27, x0
100e1892c:     	mov	x0, x22
100e18930:     	mov	x1, x27
100e18934:     	bl	0x10256cb54 <_OS_PATH_ABSPATH>
100e18938:     	mov	x26, x0
100e1893c:     	ldr	x8, [x27]
100e18940:     	subs	x8, x8, #0x1
100e18944:     	str	x8, [x27]
100e18948:     	b.eq	0x100e18974 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x234>
100e1894c:     	cbnz	x26, 0x100e18988 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x248>
100e18950:     	b	0x100e18a84 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x344>
100e18954:     	ldr	q0, [x22, #0x60]
100e18958:     	str	q0, [sp, #0x30]
100e1895c:     	ldr	x8, [x22, #0x70]
100e18960:     	str	x8, [sp, #0x40]
100e18964:     	stp	xzr, xzr, [x22, #0x68]
100e18968:     	str	xzr, [x22, #0x60]
100e1896c:     	mov	w1, #0x17               ; =23
100e18970:     	b	0x100e18c00 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4c0>
100e18974:     	ldr	x8, [x27, #0x8]
100e18978:     	ldr	x8, [x8, #0x30]
100e1897c:     	mov	x0, x27
100e18980:     	blr	x8
100e18984:     	cbz	x26, 0x100e18a84 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x344>
100e18988:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1898c:     	ldr	x2, [x8, #0x8f8]
100e18990:     	mov	x0, x22
100e18994:     	mov	x1, x24
100e18998:     	mov	x3, x26
100e1899c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e189a0:     	mov	x27, x0
100e189a4:     	ldr	x8, [x26]
100e189a8:     	subs	x8, x8, #0x1
100e189ac:     	str	x8, [x26]
100e189b0:     	b.eq	0x100e18a70 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x330>
100e189b4:     	tbz	w27, #0x0, 0x100e18a84 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x344>
100e189b8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e189bc:     	ldr	x26, [x8, #0x900]
100e189c0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e189c4:     	add	x8, x8, #0x390
100e189c8:     	ldr	x27, [x8]
100e189cc:     	ldr	x2, [x26, #0x18]
100e189d0:     	cmn	x2, #0x1
100e189d4:     	b.ne	0x100e189f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x2b0>
100e189d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e189dc:     	ldr	x8, [x8, #0x2c0]
100e189e0:     	ldr	x8, [x8, #0x78]
100e189e4:     	mov	x0, x26
100e189e8:     	blr	x8
100e189ec:     	mov	x2, x0
100e189f0:     	ldr	x8, [x27, #0x20]
100e189f4:     	ldrb	w8, [x8, #0xa]
100e189f8:     	cbz	w8, 0x100e193fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xcbc>
100e189fc:     	add	x3, sp, #0x48
100e18a00:     	mov	x0, x27
100e18a04:     	mov	x1, x26
100e18a08:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100e18a0c:     	ldr	x8, [sp, #0x48]
100e18a10:     	cbz	x8, 0x100e19414 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xcd4>
100e18a14:     	ldr	x26, [x8]
100e18a18:     	cbz	x26, 0x100e19414 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xcd4>
100e18a1c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e18a20:     	ldr	x27, [x8, #0x908]
100e18a24:     	cmp	x21, x28
100e18a28:     	b.eq	0x100e18aa4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x364>
100e18a2c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e18a30:     	ldr	x8, [x8, #0x380]
100e18a34:     	cmp	x21, x8
100e18a38:     	b.eq	0x100e18aec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x3ac>
100e18a3c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e18a40:     	ldr	x8, [x8, #0x388]
100e18a44:     	cmp	x21, x8
100e18a48:     	b.eq	0x100e18aec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x3ac>
100e18a4c:     	ldr	x8, [x21, #0x8]
100e18a50:     	ldr	x9, [x8, #0x60]
100e18a54:     	cbz	x9, 0x100e18aac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x36c>
100e18a58:     	ldr	x9, [x9, #0x48]
100e18a5c:     	cbz	x9, 0x100e18aac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x36c>
100e18a60:     	mov	x0, x21
100e18a64:     	blr	x9
100e18a68:     	sxtw	x0, w0
100e18a6c:     	b	0x100e18adc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x39c>
100e18a70:     	ldr	x8, [x26, #0x8]
100e18a74:     	ldr	x8, [x8, #0x30]
100e18a78:     	mov	x0, x26
100e18a7c:     	blr	x8
100e18a80:     	tbnz	w27, #0x0, 0x100e189b8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x278>
100e18a84:     	ldr	q0, [x22, #0x60]
100e18a88:     	str	q0, [sp, #0x30]
100e18a8c:     	ldr	x8, [x22, #0x70]
100e18a90:     	str	x8, [sp, #0x40]
100e18a94:     	stp	xzr, xzr, [x22, #0x68]
100e18a98:     	str	xzr, [x22, #0x60]
100e18a9c:     	mov	w1, #0x17               ; =23
100e18aa0:     	b	0x100e18bfc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4bc>
100e18aa4:     	mov	x8, x28
100e18aa8:     	b	0x100e18af4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x3b4>
100e18aac:     	ldr	x9, [x8, #0x70]
100e18ab0:     	cbz	x9, 0x100e18abc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x37c>
100e18ab4:     	ldr	x9, [x9]
100e18ab8:     	cbnz	x9, 0x100e18ad4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x394>
100e18abc:     	ldr	x9, [x8, #0x68]
100e18ac0:     	mov	x8, x21
100e18ac4:     	cbz	x9, 0x100e18af4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x3b4>
100e18ac8:     	ldr	x9, [x9]
100e18acc:     	mov	x8, x21
100e18ad0:     	cbz	x9, 0x100e18af4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x3b4>
100e18ad4:     	mov	x0, x21
100e18ad8:     	blr	x9
100e18adc:     	mov	x8, x21
100e18ae0:     	cmp	x0, #0x0
100e18ae4:     	b.gt	0x100e18af4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x3b4>
100e18ae8:     	cbnz	x0, 0x100e18be0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4a0>
100e18aec:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e18af0:     	ldr	x8, [x8, #0x910]
100e18af4:     	mov	x28, x27
100e18af8:     	mov	x0, x8
100e18afc:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100e18b00:     	cbz	x0, 0x100e18be0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4a0>
100e18b04:     	mov	x27, x0
100e18b08:     	mov	w8, #0x18               ; =24
100e18b0c:     	str	w8, [x25, #0x28]
100e18b10:     	stp	x28, x0, [sp, #0x48]
100e18b14:     	add	x2, sp, #0x48
100e18b18:     	mov	x0, x22
100e18b1c:     	mov	x1, x26
100e18b20:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e18b24:     	mov	x26, x0
100e18b28:     	ldr	x8, [x27]
100e18b2c:     	subs	x8, x8, #0x1
100e18b30:     	str	x8, [x27]
100e18b34:     	b.ne	0x100e18b48 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x408>
100e18b38:     	ldr	x8, [x27, #0x8]
100e18b3c:     	ldr	x8, [x8, #0x30]
100e18b40:     	mov	x0, x27
100e18b44:     	blr	x8
100e18b48:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e18b4c:     	ldr	x28, [x28, #0x3a0]
100e18b50:     	cbz	x26, 0x100e18be0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4a0>
100e18b54:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e18b58:     	ldr	x2, [x8, #0x918]
100e18b5c:     	mov	x0, x22
100e18b60:     	mov	x1, x24
100e18b64:     	mov	x3, x26
100e18b68:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e18b6c:     	mov	x27, x0
100e18b70:     	ldr	x8, [x26]
100e18b74:     	subs	x8, x8, #0x1
100e18b78:     	str	x8, [x26]
100e18b7c:     	b.ne	0x100e18b90 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x450>
100e18b80:     	ldr	x8, [x26, #0x8]
100e18b84:     	ldr	x8, [x8, #0x30]
100e18b88:     	mov	x0, x26
100e18b8c:     	blr	x8
100e18b90:     	tbz	w27, #0x0, 0x100e18be0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4a0>
100e18b94:     	cmp	x20, x28
100e18b98:     	b.eq	0x100e18f28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x7e8>
100e18b9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e18ba0:     	ldr	x8, [x8, #0x380]
100e18ba4:     	cmp	x20, x8
100e18ba8:     	b.eq	0x100e18f64 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x824>
100e18bac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e18bb0:     	ldr	x8, [x8, #0x388]
100e18bb4:     	cmp	x20, x8
100e18bb8:     	b.eq	0x100e18f64 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x824>
100e18bbc:     	ldr	x8, [x20, #0x8]
100e18bc0:     	ldr	x9, [x8, #0x60]
100e18bc4:     	cbz	x9, 0x100e18eec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x7ac>
100e18bc8:     	ldr	x9, [x9, #0x48]
100e18bcc:     	cbz	x9, 0x100e18eec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x7ac>
100e18bd0:     	mov	x0, x20
100e18bd4:     	blr	x9
100e18bd8:     	sxtw	x0, w0
100e18bdc:     	b	0x100e18f20 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x7e0>
100e18be0:     	ldr	q0, [x22, #0x60]
100e18be4:     	str	q0, [sp, #0x30]
100e18be8:     	ldr	x8, [x22, #0x70]
100e18bec:     	str	x8, [sp, #0x40]
100e18bf0:     	stp	xzr, xzr, [x22, #0x68]
100e18bf4:     	str	xzr, [x22, #0x60]
100e18bf8:     	mov	w1, #0x18               ; =24
100e18bfc:     	adrp	x27, 0x102622000 <__MergedGlobals.111+0x168>
100e18c00:     	ldr	x26, [sp, #0x40]
100e18c04:     	cbz	x26, 0x100e18c38 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4f8>
100e18c08:     	ldr	x8, [x26, #0x18]
100e18c0c:     	cmp	x8, x25
100e18c10:     	b.eq	0x100e18c74 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x534>
100e18c14:     	mov	x0, x25
100e18c18:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e18c1c:     	str	x26, [x0, #0x10]
100e18c20:     	ldr	x8, [x26]
100e18c24:     	add	x8, x8, #0x1
100e18c28:     	str	x8, [x26]
100e18c2c:     	ldr	x8, [sp, #0x40]
100e18c30:     	cbnz	x8, 0x100e18c48 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x508>
100e18c34:     	b	0x100e18c70 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x530>
100e18c38:     	mov	x0, x25
100e18c3c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e18c40:     	ldr	x8, [sp, #0x40]
100e18c44:     	cbz	x8, 0x100e18c70 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x530>
100e18c48:     	ldr	x9, [x8]
100e18c4c:     	subs	x9, x9, #0x1
100e18c50:     	str	x9, [x8]
100e18c54:     	b.ne	0x100e18c70 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x530>
100e18c58:     	ldr	x9, [x8, #0x8]
100e18c5c:     	ldr	x9, [x9, #0x30]
100e18c60:     	mov	x26, x0
100e18c64:     	mov	x0, x8
100e18c68:     	blr	x9
100e18c6c:     	mov	x0, x26
100e18c70:     	str	x0, [sp, #0x40]
100e18c74:     	stp	x20, x19, [sp, #0x18]
100e18c78:     	stp	x23, x21, [sp, #0x8]
100e18c7c:     	str	x24, [sp]
100e18c80:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e18c84:     	add	x1, x1, #0xbcc
100e18c88:     	mov	x0, x25
100e18c8c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e18c90:     	ldr	x0, [x27, #0x870]
100e18c94:     	cmp	x25, x0
100e18c98:     	b.ne	0x100e18cbc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x57c>
100e18c9c:     	ldr	x8, [x0]
100e18ca0:     	subs	x8, x8, #0x1
100e18ca4:     	str	x8, [x0]
100e18ca8:     	b.ne	0x100e18cb8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x578>
100e18cac:     	ldr	x8, [x0, #0x8]
100e18cb0:     	ldr	x8, [x8, #0x30]
100e18cb4:     	blr	x8
100e18cb8:     	str	xzr, [x27, #0x870]
100e18cbc:     	ldr	x8, [x22, #0x38]
100e18cc0:     	ldr	x9, [x8, #0x8]
100e18cc4:     	ldp	x25, x9, [x9, #0x28]
100e18cc8:     	str	x9, [x8, #0x8]
100e18ccc:     	mov	w8, #-0x1               ; =-1
100e18cd0:     	str	w8, [x25, #0x40]
100e18cd4:     	ldr	x0, [x25, #0x10]
100e18cd8:     	cbz	x0, 0x100e18cf0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x5b0>
100e18cdc:     	str	xzr, [x25, #0x10]
100e18ce0:     	ldr	x8, [x0]
100e18ce4:     	subs	x8, x8, #0x1
100e18ce8:     	str	x8, [x0]
100e18cec:     	b.eq	0x100e18e18 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x6d8>
100e18cf0:     	ldr	x8, [x25]
100e18cf4:     	subs	x8, x8, #0x1
100e18cf8:     	str	x8, [x25]
100e18cfc:     	b.eq	0x100e18e34 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x6f4>
100e18d00:     	str	xzr, [x25, #0x88]
100e18d04:     	ldr	x8, [x24]
100e18d08:     	subs	x8, x8, #0x1
100e18d0c:     	str	x8, [x24]
100e18d10:     	b.eq	0x100e18e58 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x718>
100e18d14:     	ldr	x8, [x23]
100e18d18:     	subs	x8, x8, #0x1
100e18d1c:     	str	x8, [x23]
100e18d20:     	b.eq	0x100e18e78 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x738>
100e18d24:     	ldr	x8, [x21]
100e18d28:     	subs	x8, x8, #0x1
100e18d2c:     	str	x8, [x21]
100e18d30:     	b.eq	0x100e18e98 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x758>
100e18d34:     	ldr	x8, [x20]
100e18d38:     	subs	x8, x8, #0x1
100e18d3c:     	str	x8, [x20]
100e18d40:     	b.eq	0x100e18eb8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x778>
100e18d44:     	ldr	x8, [x19]
100e18d48:     	subs	x8, x8, #0x1
100e18d4c:     	str	x8, [x19]
100e18d50:     	b.eq	0x100e18ed8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x798>
100e18d54:     	ldr	x8, [sp, #0x40]
100e18d58:     	ldp	x0, x20, [x22, #0x60]
100e18d5c:     	ldr	x19, [x22, #0x70]
100e18d60:     	ldr	q0, [sp, #0x30]
100e18d64:     	str	q0, [x22, #0x60]
100e18d68:     	str	x8, [x22, #0x70]
100e18d6c:     	cbz	x0, 0x100e18d8c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x64c>
100e18d70:     	ldr	x8, [x0]
100e18d74:     	subs	x8, x8, #0x1
100e18d78:     	str	x8, [x0]
100e18d7c:     	b.ne	0x100e18d8c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x64c>
100e18d80:     	ldr	x8, [x0, #0x8]
100e18d84:     	ldr	x8, [x8, #0x30]
100e18d88:     	blr	x8
100e18d8c:     	cbz	x20, 0x100e18db0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x670>
100e18d90:     	ldr	x8, [x20]
100e18d94:     	subs	x8, x8, #0x1
100e18d98:     	str	x8, [x20]
100e18d9c:     	b.ne	0x100e18db0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x670>
100e18da0:     	ldr	x8, [x20, #0x8]
100e18da4:     	ldr	x8, [x8, #0x30]
100e18da8:     	mov	x0, x20
100e18dac:     	blr	x8
100e18db0:     	mov	x0, #0x0                ; =0
100e18db4:     	cbz	x19, 0x100e18de0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x6a0>
100e18db8:     	ldr	x8, [x19]
100e18dbc:     	subs	x8, x8, #0x1
100e18dc0:     	str	x8, [x19]
100e18dc4:     	b.ne	0x100e18de0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x6a0>
100e18dc8:     	ldr	x8, [x19, #0x8]
100e18dcc:     	ldr	x8, [x8, #0x30]
100e18dd0:     	mov	x20, x0
100e18dd4:     	mov	x0, x19
100e18dd8:     	blr	x8
100e18ddc:     	mov	x0, x20
100e18de0:     	ldr	x8, [sp, #0x58]
100e18de4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e18de8:     	ldr	x9, [x9, #0x10]
100e18dec:     	ldr	x9, [x9]
100e18df0:     	cmp	x9, x8
100e18df4:     	b.ne	0x100e19538 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xdf8>
100e18df8:     	ldp	x29, x30, [sp, #0xb0]
100e18dfc:     	ldp	x20, x19, [sp, #0xa0]
100e18e00:     	ldp	x22, x21, [sp, #0x90]
100e18e04:     	ldp	x24, x23, [sp, #0x80]
100e18e08:     	ldp	x26, x25, [sp, #0x70]
100e18e0c:     	ldp	x28, x27, [sp, #0x60]
100e18e10:     	add	sp, sp, #0xc0
100e18e14:     	ret
100e18e18:     	ldr	x8, [x0, #0x8]
100e18e1c:     	ldr	x8, [x8, #0x30]
100e18e20:     	blr	x8
100e18e24:     	ldr	x8, [x25]
100e18e28:     	subs	x8, x8, #0x1
100e18e2c:     	str	x8, [x25]
100e18e30:     	b.ne	0x100e18d00 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x5c0>
100e18e34:     	ldr	x8, [x25, #0x8]
100e18e38:     	ldr	x8, [x8, #0x30]
100e18e3c:     	mov	x0, x25
100e18e40:     	blr	x8
100e18e44:     	str	xzr, [x25, #0x88]
100e18e48:     	ldr	x8, [x24]
100e18e4c:     	subs	x8, x8, #0x1
100e18e50:     	str	x8, [x24]
100e18e54:     	b.ne	0x100e18d14 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x5d4>
100e18e58:     	ldr	x8, [x24, #0x8]
100e18e5c:     	ldr	x8, [x8, #0x30]
100e18e60:     	mov	x0, x24
100e18e64:     	blr	x8
100e18e68:     	ldr	x8, [x23]
100e18e6c:     	subs	x8, x8, #0x1
100e18e70:     	str	x8, [x23]
100e18e74:     	b.ne	0x100e18d24 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x5e4>
100e18e78:     	ldr	x8, [x23, #0x8]
100e18e7c:     	ldr	x8, [x8, #0x30]
100e18e80:     	mov	x0, x23
100e18e84:     	blr	x8
100e18e88:     	ldr	x8, [x21]
100e18e8c:     	subs	x8, x8, #0x1
100e18e90:     	str	x8, [x21]
100e18e94:     	b.ne	0x100e18d34 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x5f4>
100e18e98:     	ldr	x8, [x21, #0x8]
100e18e9c:     	ldr	x8, [x8, #0x30]
100e18ea0:     	mov	x0, x21
100e18ea4:     	blr	x8
100e18ea8:     	ldr	x8, [x20]
100e18eac:     	subs	x8, x8, #0x1
100e18eb0:     	str	x8, [x20]
100e18eb4:     	b.ne	0x100e18d44 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x604>
100e18eb8:     	ldr	x8, [x20, #0x8]
100e18ebc:     	ldr	x8, [x8, #0x30]
100e18ec0:     	mov	x0, x20
100e18ec4:     	blr	x8
100e18ec8:     	ldr	x8, [x19]
100e18ecc:     	subs	x8, x8, #0x1
100e18ed0:     	str	x8, [x19]
100e18ed4:     	b.ne	0x100e18d54 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x614>
100e18ed8:     	ldr	x8, [x19, #0x8]
100e18edc:     	ldr	x8, [x8, #0x30]
100e18ee0:     	mov	x0, x19
100e18ee4:     	blr	x8
100e18ee8:     	b	0x100e18d54 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x614>
100e18eec:     	ldr	x9, [x8, #0x70]
100e18ef0:     	cbz	x9, 0x100e18f08 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x7c8>
100e18ef4:     	ldr	x9, [x9]
100e18ef8:     	cbz	x9, 0x100e18f08 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x7c8>
100e18efc:     	mov	x0, x20
100e18f00:     	blr	x9
100e18f04:     	b	0x100e18f20 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x7e0>
100e18f08:     	ldr	x8, [x8, #0x68]
100e18f0c:     	cbz	x8, 0x100e18f28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x7e8>
100e18f10:     	ldr	x8, [x8]
100e18f14:     	cbz	x8, 0x100e18f28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x7e8>
100e18f18:     	mov	x0, x20
100e18f1c:     	blr	x8
100e18f20:     	cmp	x0, #0x0
100e18f24:     	b.le	0x100e18f3c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x7fc>
100e18f28:     	ldr	x8, [x20]
100e18f2c:     	add	x8, x8, #0x1
100e18f30:     	str	x8, [x20]
100e18f34:     	mov	x27, x20
100e18f38:     	b	0x100e18f84 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x844>
100e18f3c:     	adrp	x27, 0x102622000 <__MergedGlobals.111+0x168>
100e18f40:     	cbz	x0, 0x100e18f64 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x824>
100e18f44:     	ldr	q0, [x22, #0x60]
100e18f48:     	str	q0, [sp, #0x30]
100e18f4c:     	ldr	x8, [x22, #0x70]
100e18f50:     	str	x8, [sp, #0x40]
100e18f54:     	stp	xzr, xzr, [x22, #0x68]
100e18f58:     	str	xzr, [x22, #0x60]
100e18f5c:     	mov	w1, #0x19               ; =25
100e18f60:     	b	0x100e18c00 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4c0>
100e18f64:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100e18f68:     	mov	x1, x0
100e18f6c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e18f70:     	ldr	x2, [x8, #0x920]
100e18f74:     	mov	x0, x22
100e18f78:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e18f7c:     	mov	x27, x0
100e18f80:     	cbz	x0, 0x100e19048 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x908>
100e18f84:     	mov	x0, x22
100e18f88:     	mov	x1, x27
100e18f8c:     	mov	x2, #0x0                ; =0
100e18f90:     	bl	0x10240eedc <_TO_DICT>
100e18f94:     	mov	x26, x0
100e18f98:     	ldr	x8, [x27]
100e18f9c:     	subs	x8, x8, #0x1
100e18fa0:     	str	x8, [x27]
100e18fa4:     	b.ne	0x100e18fb8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x878>
100e18fa8:     	ldr	x8, [x27, #0x8]
100e18fac:     	ldr	x8, [x8, #0x30]
100e18fb0:     	mov	x0, x27
100e18fb4:     	blr	x8
100e18fb8:     	cbz	x26, 0x100e19048 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x908>
100e18fbc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e18fc0:     	ldr	x2, [x8, #0x928]
100e18fc4:     	mov	x0, x22
100e18fc8:     	mov	x1, x24
100e18fcc:     	mov	x3, x26
100e18fd0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e18fd4:     	mov	x27, x0
100e18fd8:     	ldr	x8, [x26]
100e18fdc:     	subs	x8, x8, #0x1
100e18fe0:     	str	x8, [x26]
100e18fe4:     	b.ne	0x100e18ff8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x8b8>
100e18fe8:     	ldr	x8, [x26, #0x8]
100e18fec:     	ldr	x8, [x8, #0x30]
100e18ff0:     	mov	x0, x26
100e18ff4:     	blr	x8
100e18ff8:     	tbz	w27, #0x0, 0x100e19048 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x908>
100e18ffc:     	cmp	x19, x28
100e19000:     	b.eq	0x100e190a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x964>
100e19004:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e19008:     	ldr	x8, [x8, #0x380]
100e1900c:     	cmp	x19, x8
100e19010:     	b.eq	0x100e190bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x97c>
100e19014:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e19018:     	ldr	x8, [x8, #0x388]
100e1901c:     	cmp	x19, x8
100e19020:     	b.eq	0x100e190bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x97c>
100e19024:     	ldr	x8, [x19, #0x8]
100e19028:     	ldr	x9, [x8, #0x60]
100e1902c:     	cbz	x9, 0x100e19068 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x928>
100e19030:     	ldr	x9, [x9, #0x48]
100e19034:     	cbz	x9, 0x100e19068 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x928>
100e19038:     	mov	x0, x19
100e1903c:     	blr	x9
100e19040:     	sxtw	x0, w0
100e19044:     	b	0x100e1909c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x95c>
100e19048:     	ldr	q0, [x22, #0x60]
100e1904c:     	str	q0, [sp, #0x30]
100e19050:     	ldr	x8, [x22, #0x70]
100e19054:     	str	x8, [sp, #0x40]
100e19058:     	stp	xzr, xzr, [x22, #0x68]
100e1905c:     	str	xzr, [x22, #0x60]
100e19060:     	mov	w1, #0x19               ; =25
100e19064:     	b	0x100e18bfc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4bc>
100e19068:     	ldr	x9, [x8, #0x70]
100e1906c:     	cbz	x9, 0x100e19084 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x944>
100e19070:     	ldr	x9, [x9]
100e19074:     	cbz	x9, 0x100e19084 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x944>
100e19078:     	mov	x0, x19
100e1907c:     	blr	x9
100e19080:     	b	0x100e1909c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x95c>
100e19084:     	ldr	x8, [x8, #0x68]
100e19088:     	cbz	x8, 0x100e190a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x964>
100e1908c:     	ldr	x8, [x8]
100e19090:     	cbz	x8, 0x100e190a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x964>
100e19094:     	mov	x0, x19
100e19098:     	blr	x8
100e1909c:     	cmp	x0, #0x0
100e190a0:     	b.le	0x100e190b8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x978>
100e190a4:     	ldr	x8, [x19]
100e190a8:     	add	x8, x8, #0x1
100e190ac:     	str	x8, [x19]
100e190b0:     	mov	x26, x19
100e190b4:     	b	0x100e190e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x9a0>
100e190b8:     	cbnz	x0, 0x100e1933c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xbfc>
100e190bc:     	bl	0x100e19588 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$subprocess>
100e190c0:     	cbz	x0, 0x100e19520 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xde0>
100e190c4:     	mov	x1, x0
100e190c8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e190cc:     	ldr	x2, [x8, #0x938]
100e190d0:     	mov	x0, x22
100e190d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e190d8:     	mov	x26, x0
100e190dc:     	cbz	x0, 0x100e1933c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xbfc>
100e190e0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e190e4:     	ldr	x2, [x8, #0x940]
100e190e8:     	mov	x0, x22
100e190ec:     	mov	x1, x24
100e190f0:     	mov	x3, x26
100e190f4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e190f8:     	mov	x27, x0
100e190fc:     	ldr	x8, [x26]
100e19100:     	subs	x8, x8, #0x1
100e19104:     	str	x8, [x26]
100e19108:     	b.ne	0x100e1911c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x9dc>
100e1910c:     	ldr	x8, [x26, #0x8]
100e19110:     	ldr	x8, [x8, #0x30]
100e19114:     	mov	x0, x26
100e19118:     	blr	x8
100e1911c:     	tbz	w27, #0x0, 0x100e1933c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xbfc>
100e19120:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e19124:     	ldr	x2, [x8, #0x948]
100e19128:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1912c:     	ldr	x28, [x28, #0x388]
100e19130:     	mov	x0, x22
100e19134:     	mov	x1, x24
100e19138:     	mov	x3, x28
100e1913c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e19140:     	tbz	w0, #0x0, 0x100e1935c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xc1c>
100e19144:     	bl	0x100e196ac <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$queue>
100e19148:     	cbz	x0, 0x100e1953c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xdfc>
100e1914c:     	mov	x1, x0
100e19150:     	mov	w8, #0x1c               ; =28
100e19154:     	str	w8, [x25, #0x28]
100e19158:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1915c:     	ldr	x2, [x8, #0x958]
100e19160:     	mov	x0, x22
100e19164:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e19168:     	cbz	x0, 0x100e1937c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xc3c>
100e1916c:     	mov	x27, x0
100e19170:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e19174:     	ldr	x2, [x8, #0x960]
100e19178:     	mov	x0, x22
100e1917c:     	mov	x1, x24
100e19180:     	mov	x3, x27
100e19184:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e19188:     	ldr	x8, [x27]
100e1918c:     	subs	x8, x8, #0x1
100e19190:     	str	x8, [x27]
100e19194:     	b.ne	0x100e191b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xa70>
100e19198:     	ldr	x8, [x27, #0x8]
100e1919c:     	ldr	x8, [x8, #0x30]
100e191a0:     	mov	x26, x0
100e191a4:     	mov	x0, x27
100e191a8:     	blr	x8
100e191ac:     	mov	x0, x26
100e191b0:     	adrp	x27, 0x102622000 <__MergedGlobals.111+0x168>
100e191b4:     	tbz	w0, #0x0, 0x100e1939c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xc5c>
100e191b8:     	bl	0x100e197d0 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$threading>
100e191bc:     	cbz	x0, 0x100e19554 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xe14>
100e191c0:     	mov	x1, x0
100e191c4:     	mov	w8, #0x1d               ; =29
100e191c8:     	str	w8, [x25, #0x28]
100e191cc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e191d0:     	ldr	x2, [x8, #0x970]
100e191d4:     	mov	x0, x22
100e191d8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e191dc:     	cbz	x0, 0x100e193bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xc7c>
100e191e0:     	mov	x27, x0
100e191e4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e191e8:     	ldr	x2, [x8, #0x978]
100e191ec:     	mov	x0, x22
100e191f0:     	mov	x1, x24
100e191f4:     	mov	x3, x27
100e191f8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e191fc:     	mov	x26, x0
100e19200:     	ldr	x8, [x27]
100e19204:     	subs	x8, x8, #0x1
100e19208:     	str	x8, [x27]
100e1920c:     	b.ne	0x100e19220 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xae0>
100e19210:     	ldr	x8, [x27, #0x8]
100e19214:     	ldr	x8, [x8, #0x30]
100e19218:     	mov	x0, x27
100e1921c:     	blr	x8
100e19220:     	tbz	w26, #0x0, 0x100e193dc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xc9c>
100e19224:     	bl	0x100e198f4 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$atexit>
100e19228:     	cbz	x0, 0x100e19570 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xe30>
100e1922c:     	mov	x1, x0
100e19230:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e19234:     	add	x26, x26, #0xf78
100e19238:     	ldr	x2, [x26, #0x308]
100e1923c:     	mov	x0, x22
100e19240:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e19244:     	cbz	x0, 0x100e1948c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xd4c>
100e19248:     	mov	x27, x0
100e1924c:     	ldr	x2, [x26, #0x230]
100e19250:     	mov	x0, x22
100e19254:     	mov	x1, x24
100e19258:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1925c:     	cbz	x0, 0x100e19418 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xcd8>
100e19260:     	mov	x9, x0
100e19264:     	mov	w8, #0x1e               ; =30
100e19268:     	str	w8, [x25, #0x28]
100e1926c:     	mov	x0, x22
100e19270:     	mov	x1, x27
100e19274:     	str	x9, [sp, #0x28]
100e19278:     	mov	x2, x9
100e1927c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e19280:     	mov	x26, x0
100e19284:     	ldr	x8, [x27]
100e19288:     	subs	x8, x8, #0x1
100e1928c:     	str	x8, [x27]
100e19290:     	b.eq	0x100e19454 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xd14>
100e19294:     	ldr	x9, [sp, #0x28]
100e19298:     	ldr	x8, [x9]
100e1929c:     	subs	x8, x8, #0x1
100e192a0:     	str	x8, [x9]
100e192a4:     	b.eq	0x100e19478 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xd38>
100e192a8:     	cbz	x26, 0x100e1948c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xd4c>
100e192ac:     	ldr	x8, [x26]
100e192b0:     	subs	x8, x8, #0x1
100e192b4:     	str	x8, [x26]
100e192b8:     	b.ne	0x100e192cc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xb8c>
100e192bc:     	ldr	x8, [x26, #0x8]
100e192c0:     	ldr	x8, [x8, #0x30]
100e192c4:     	mov	x0, x26
100e192c8:     	blr	x8
100e192cc:     	ldr	x0, [x22, #0x38]
100e192d0:     	bl	0x100e18388 <_popFrameStack>
100e192d4:     	ldr	x8, [x28]
100e192d8:     	add	x8, x8, #0x1
100e192dc:     	str	x8, [x28]
100e192e0:     	ldr	x8, [x24]
100e192e4:     	subs	x8, x8, #0x1
100e192e8:     	str	x8, [x24]
100e192ec:     	b.eq	0x100e194ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xd6c>
100e192f0:     	ldr	x8, [x23]
100e192f4:     	subs	x8, x8, #0x1
100e192f8:     	str	x8, [x23]
100e192fc:     	b.eq	0x100e194cc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xd8c>
100e19300:     	ldr	x8, [x21]
100e19304:     	subs	x8, x8, #0x1
100e19308:     	str	x8, [x21]
100e1930c:     	b.eq	0x100e194ec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xdac>
100e19310:     	ldr	x8, [x20]
100e19314:     	subs	x8, x8, #0x1
100e19318:     	str	x8, [x20]
100e1931c:     	b.eq	0x100e1950c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xdcc>
100e19320:     	ldr	x8, [x19]
100e19324:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e19328:     	ldr	x0, [x0, #0x388]
100e1932c:     	subs	x8, x8, #0x1
100e19330:     	str	x8, [x19]
100e19334:     	b.ne	0x100e18de0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x6a0>
100e19338:     	b	0x100e18dc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x688>
100e1933c:     	ldr	q0, [x22, #0x60]
100e19340:     	str	q0, [sp, #0x30]
100e19344:     	ldr	x8, [x22, #0x70]
100e19348:     	str	x8, [sp, #0x40]
100e1934c:     	stp	xzr, xzr, [x22, #0x68]
100e19350:     	str	xzr, [x22, #0x60]
100e19354:     	mov	w1, #0x1a               ; =26
100e19358:     	b	0x100e18bfc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4bc>
100e1935c:     	ldr	q0, [x22, #0x60]
100e19360:     	str	q0, [sp, #0x30]
100e19364:     	ldr	x8, [x22, #0x70]
100e19368:     	str	x8, [sp, #0x40]
100e1936c:     	stp	xzr, xzr, [x22, #0x68]
100e19370:     	str	xzr, [x22, #0x60]
100e19374:     	mov	w1, #0x1b               ; =27
100e19378:     	b	0x100e18bfc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4bc>
100e1937c:     	ldr	q0, [x22, #0x60]
100e19380:     	str	q0, [sp, #0x30]
100e19384:     	ldr	x8, [x22, #0x70]
100e19388:     	str	x8, [sp, #0x40]
100e1938c:     	stp	xzr, xzr, [x22, #0x68]
100e19390:     	str	xzr, [x22, #0x60]
100e19394:     	mov	w1, #0x1c               ; =28
100e19398:     	b	0x100e18bfc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4bc>
100e1939c:     	ldr	q0, [x22, #0x60]
100e193a0:     	str	q0, [sp, #0x30]
100e193a4:     	ldr	x8, [x22, #0x70]
100e193a8:     	str	x8, [sp, #0x40]
100e193ac:     	stp	xzr, xzr, [x22, #0x68]
100e193b0:     	str	xzr, [x22, #0x60]
100e193b4:     	mov	w1, #0x1c               ; =28
100e193b8:     	b	0x100e18c00 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4c0>
100e193bc:     	ldr	q0, [x22, #0x60]
100e193c0:     	str	q0, [sp, #0x30]
100e193c4:     	ldr	x8, [x22, #0x70]
100e193c8:     	str	x8, [sp, #0x40]
100e193cc:     	stp	xzr, xzr, [x22, #0x68]
100e193d0:     	str	xzr, [x22, #0x60]
100e193d4:     	mov	w1, #0x1d               ; =29
100e193d8:     	b	0x100e18c00 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4c0>
100e193dc:     	ldr	q0, [x22, #0x60]
100e193e0:     	str	q0, [sp, #0x30]
100e193e4:     	ldr	x8, [x22, #0x70]
100e193e8:     	str	x8, [sp, #0x40]
100e193ec:     	stp	xzr, xzr, [x22, #0x68]
100e193f0:     	str	xzr, [x22, #0x60]
100e193f4:     	mov	w1, #0x1d               ; =29
100e193f8:     	b	0x100e18bfc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4bc>
100e193fc:     	add	x3, sp, #0x48
100e19400:     	mov	x0, x27
100e19404:     	mov	x1, x26
100e19408:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100e1940c:     	ldr	x8, [sp, #0x48]
100e19410:     	cbnz	x8, 0x100e18a14 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x2d4>
100e19414:     	bl	0x1024c229c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__.cold.1>
100e19418:     	ldr	q0, [x22, #0x60]
100e1941c:     	str	q0, [sp, #0x30]
100e19420:     	ldr	x8, [x22, #0x70]
100e19424:     	str	x8, [sp, #0x40]
100e19428:     	stp	xzr, xzr, [x22, #0x68]
100e1942c:     	str	xzr, [x22, #0x60]
100e19430:     	ldr	x8, [x27]
100e19434:     	subs	x8, x8, #0x1
100e19438:     	str	x8, [x27]
100e1943c:     	b.ne	0x100e194a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xd64>
100e19440:     	ldr	x8, [x27, #0x8]
100e19444:     	ldr	x8, [x8, #0x30]
100e19448:     	mov	x0, x27
100e1944c:     	blr	x8
100e19450:     	b	0x100e194a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xd64>
100e19454:     	ldr	x8, [x27, #0x8]
100e19458:     	ldr	x8, [x8, #0x30]
100e1945c:     	mov	x0, x27
100e19460:     	blr	x8
100e19464:     	ldr	x9, [sp, #0x28]
100e19468:     	ldr	x8, [x9]
100e1946c:     	subs	x8, x8, #0x1
100e19470:     	str	x8, [x9]
100e19474:     	b.ne	0x100e192a8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xb68>
100e19478:     	ldr	x0, [sp, #0x28]
100e1947c:     	ldr	x8, [x0, #0x8]
100e19480:     	ldr	x8, [x8, #0x30]
100e19484:     	blr	x8
100e19488:     	cbnz	x26, 0x100e192ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xb6c>
100e1948c:     	ldr	q0, [x22, #0x60]
100e19490:     	str	q0, [sp, #0x30]
100e19494:     	ldr	x8, [x22, #0x70]
100e19498:     	str	x8, [sp, #0x40]
100e1949c:     	stp	xzr, xzr, [x22, #0x68]
100e194a0:     	str	xzr, [x22, #0x60]
100e194a4:     	mov	w1, #0x1e               ; =30
100e194a8:     	b	0x100e18bfc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4bc>
100e194ac:     	ldr	x8, [x24, #0x8]
100e194b0:     	ldr	x8, [x8, #0x30]
100e194b4:     	mov	x0, x24
100e194b8:     	blr	x8
100e194bc:     	ldr	x8, [x23]
100e194c0:     	subs	x8, x8, #0x1
100e194c4:     	str	x8, [x23]
100e194c8:     	b.ne	0x100e19300 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xbc0>
100e194cc:     	ldr	x8, [x23, #0x8]
100e194d0:     	ldr	x8, [x8, #0x30]
100e194d4:     	mov	x0, x23
100e194d8:     	blr	x8
100e194dc:     	ldr	x8, [x21]
100e194e0:     	subs	x8, x8, #0x1
100e194e4:     	str	x8, [x21]
100e194e8:     	b.ne	0x100e19310 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xbd0>
100e194ec:     	ldr	x8, [x21, #0x8]
100e194f0:     	ldr	x8, [x8, #0x30]
100e194f4:     	mov	x0, x21
100e194f8:     	blr	x8
100e194fc:     	ldr	x8, [x20]
100e19500:     	subs	x8, x8, #0x1
100e19504:     	str	x8, [x20]
100e19508:     	b.ne	0x100e19320 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xbe0>
100e1950c:     	ldr	x8, [x20, #0x8]
100e19510:     	ldr	x8, [x8, #0x30]
100e19514:     	mov	x0, x20
100e19518:     	blr	x8
100e1951c:     	b	0x100e19320 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xbe0>
100e19520:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e19524:     	ldr	x2, [x8, #0x930]
100e19528:     	add	x1, sp, #0x30
100e1952c:     	mov	x0, x22
100e19530:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e19534:     	b	0x100e19354 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xc14>
100e19538:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100e1953c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e19540:     	ldr	x2, [x8, #0x950]
100e19544:     	add	x1, sp, #0x30
100e19548:     	mov	x0, x22
100e1954c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e19550:     	b	0x100e19394 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xc54>
100e19554:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e19558:     	ldr	x2, [x8, #0x968]
100e1955c:     	add	x1, sp, #0x30
100e19560:     	mov	x0, x22
100e19564:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e19568:     	mov	w1, #0x1d               ; =29
100e1956c:     	b	0x100e18c00 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0x4c0>
100e19570:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e19574:     	ldr	x2, [x8, #0x980]
100e19578:     	add	x1, sp, #0x30
100e1957c:     	mov	x0, x22
100e19580:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e19584:     	b	0x100e194a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__+0xd64>

0000000100e19a18 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script>:
100e19a18:     	sub	sp, sp, #0xa0
100e19a1c:     	stp	x26, x25, [sp, #0x50]
100e19a20:     	stp	x24, x23, [sp, #0x60]
100e19a24:     	stp	x22, x21, [sp, #0x70]
100e19a28:     	stp	x20, x19, [sp, #0x80]
100e19a2c:     	stp	x29, x30, [sp, #0x90]
100e19a30:     	add	x29, sp, #0x90
100e19a34:     	mov	x20, x0
100e19a38:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e19a3c:     	ldr	x8, [x8, #0x10]
100e19a40:     	ldr	x8, [x8]
100e19a44:     	str	x8, [sp, #0x48]
100e19a48:     	ldr	x19, [x2]
100e19a4c:     	adrp	x25, 0x102622000 <__MergedGlobals.111+0x168>
100e19a50:     	ldr	x21, [x25, #0x898]
100e19a54:     	cbz	x21, 0x100e19a94 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x7c>
100e19a58:     	ldr	x8, [x21]
100e19a5c:     	cmp	x8, #0x2
100e19a60:     	b.lt	0x100e19a70 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x58>
100e19a64:     	sub	x8, x8, #0x1
100e19a68:     	str	x8, [x21]
100e19a6c:     	b	0x100e19a94 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x7c>
100e19a70:     	ldr	x9, [x21, #0x10]
100e19a74:     	cbz	x9, 0x100e19abc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0xa4>
100e19a78:     	subs	x8, x8, #0x1
100e19a7c:     	str	x8, [x21]
100e19a80:     	b.ne	0x100e19a94 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x7c>
100e19a84:     	ldr	x8, [x21, #0x8]
100e19a88:     	ldr	x8, [x8, #0x30]
100e19a8c:     	mov	x0, x21
100e19a90:     	blr	x8
100e19a94:     	adrp	x22, 0x102622000 <__MergedGlobals.111+0x168>
100e19a98:     	add	x22, x22, #0x868
100e19a9c:     	ldr	x1, [x22]
100e19aa0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e19aa4:     	ldr	x2, [x8, #0xdd0]
100e19aa8:     	mov	x0, x20
100e19aac:     	mov	w3, #0x8                ; =8
100e19ab0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e19ab4:     	mov	x21, x0
100e19ab8:     	str	x0, [x22, #0x30]
100e19abc:     	ldr	x9, [x20, #0x38]
100e19ac0:     	add	x10, x21, #0x58
100e19ac4:     	ldr	x8, [x9, #0x8]
100e19ac8:     	str	x8, [x21, #0x88]
100e19acc:     	str	x10, [x9, #0x8]
100e19ad0:     	cbz	x8, 0x100e19b1c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x104>
100e19ad4:     	ldrb	w9, [x8, #0x45]
100e19ad8:     	cmp	w9, #0x1
100e19adc:     	b.eq	0x100e19afc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0xe4>
100e19ae0:     	ldr	x9, [x8, #0x38]
100e19ae4:     	ldr	x10, [x8, #0x20]
100e19ae8:     	ldrsw	x11, [x10, #0xa8]
100e19aec:     	add	x10, x10, x11, lsl #1
100e19af0:     	add	x10, x10, #0xb8
100e19af4:     	cmp	x9, x10
100e19af8:     	b.lo	0x100e19b1c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x104>
100e19afc:     	ldr	x9, [x21, #0x80]
100e19b00:     	cbz	x9, 0x100e19b1c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x104>
100e19b04:     	ldr	x8, [x8, #0x28]
100e19b08:     	str	x8, [x9, #0x10]
100e19b0c:     	cbz	x8, 0x100e19b1c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x104>
100e19b10:     	ldr	x9, [x8]
100e19b14:     	add	x9, x9, #0x1
100e19b18:     	str	x9, [x8]
100e19b1c:     	str	wzr, [x21, #0x40]
100e19b20:     	ldr	x8, [x21]
100e19b24:     	add	x8, x8, #0x1
100e19b28:     	str	x8, [x21]
100e19b2c:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100e19b30:     	mov	x1, x0
100e19b34:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e19b38:     	ldr	x2, [x8, #0x988]
100e19b3c:     	mov	x0, x20
100e19b40:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e19b44:     	cbz	x0, 0x100e19cac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x294>
100e19b48:     	mov	x24, x0
100e19b4c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e19b50:     	ldr	x2, [x8, #0x8f8]
100e19b54:     	mov	x0, x20
100e19b58:     	mov	x1, x19
100e19b5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e19b60:     	cbz	x0, 0x100e19c2c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x214>
100e19b64:     	mov	x23, x0
100e19b68:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e19b6c:     	add	x8, x8, #0x990
100e19b70:     	ldr	x9, [x8, #0x10]
100e19b74:     	mov	w10, #0x22              ; =34
100e19b78:     	str	w10, [x21, #0x28]
100e19b7c:     	str	x0, [sp, #0x28]
100e19b80:     	ldr	q0, [x8]
100e19b84:     	stur	q0, [sp, #0x30]
100e19b88:     	str	x9, [sp, #0x40]
100e19b8c:     	add	x2, sp, #0x28
100e19b90:     	mov	x0, x20
100e19b94:     	mov	x1, x24
100e19b98:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100e19b9c:     	mov	x22, x0
100e19ba0:     	ldr	x8, [x24]
100e19ba4:     	subs	x8, x8, #0x1
100e19ba8:     	str	x8, [x24]
100e19bac:     	b.eq	0x100e19c78 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x260>
100e19bb0:     	ldr	x8, [x23]
100e19bb4:     	subs	x8, x8, #0x1
100e19bb8:     	str	x8, [x23]
100e19bbc:     	b.eq	0x100e19c98 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x280>
100e19bc0:     	cbz	x22, 0x100e19cac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x294>
100e19bc4:     	ldr	x8, [x20, #0x38]
100e19bc8:     	ldr	x9, [x8, #0x8]
100e19bcc:     	ldp	x20, x9, [x9, #0x28]
100e19bd0:     	str	x9, [x8, #0x8]
100e19bd4:     	mov	w8, #-0x1               ; =-1
100e19bd8:     	str	w8, [x20, #0x40]
100e19bdc:     	ldr	x0, [x20, #0x10]
100e19be0:     	cbz	x0, 0x100e19c04 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x1ec>
100e19be4:     	str	xzr, [x20, #0x10]
100e19be8:     	ldr	x8, [x0]
100e19bec:     	subs	x8, x8, #0x1
100e19bf0:     	str	x8, [x0]
100e19bf4:     	b.ne	0x100e19c04 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x1ec>
100e19bf8:     	ldr	x8, [x0, #0x8]
100e19bfc:     	ldr	x8, [x8, #0x30]
100e19c00:     	blr	x8
100e19c04:     	ldr	x8, [x20]
100e19c08:     	subs	x8, x8, #0x1
100e19c0c:     	str	x8, [x20]
100e19c10:     	b.ne	0x100e19c24 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x20c>
100e19c14:     	ldr	x8, [x20, #0x8]
100e19c18:     	ldr	x8, [x8, #0x30]
100e19c1c:     	mov	x0, x20
100e19c20:     	blr	x8
100e19c24:     	str	xzr, [x20, #0x88]
100e19c28:     	b	0x100e19e68 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x450>
100e19c2c:     	ldr	q0, [x20, #0x60]
100e19c30:     	str	q0, [sp, #0x10]
100e19c34:     	ldr	x23, [x20, #0x70]
100e19c38:     	stp	xzr, xzr, [x20, #0x68]
100e19c3c:     	str	xzr, [x20, #0x60]
100e19c40:     	ldr	x8, [x24]
100e19c44:     	subs	x8, x8, #0x1
100e19c48:     	str	x8, [x24]
100e19c4c:     	b.ne	0x100e19c60 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x248>
100e19c50:     	ldr	x8, [x24, #0x8]
100e19c54:     	ldr	x8, [x8, #0x30]
100e19c58:     	mov	x0, x24
100e19c5c:     	blr	x8
100e19c60:     	mov	w1, #0x23               ; =35
100e19c64:     	cbnz	x23, 0x100e19cc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x2b0>
100e19c68:     	mov	x0, x21
100e19c6c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e19c70:     	mov	x22, x0
100e19c74:     	b	0x100e19d04 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x2ec>
100e19c78:     	ldr	x8, [x24, #0x8]
100e19c7c:     	ldr	x8, [x8, #0x30]
100e19c80:     	mov	x0, x24
100e19c84:     	blr	x8
100e19c88:     	ldr	x8, [x23]
100e19c8c:     	subs	x8, x8, #0x1
100e19c90:     	str	x8, [x23]
100e19c94:     	b.ne	0x100e19bc0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x1a8>
100e19c98:     	ldr	x8, [x23, #0x8]
100e19c9c:     	ldr	x8, [x8, #0x30]
100e19ca0:     	mov	x0, x23
100e19ca4:     	blr	x8
100e19ca8:     	cbnz	x22, 0x100e19bc4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x1ac>
100e19cac:     	ldr	q0, [x20, #0x60]
100e19cb0:     	str	q0, [sp, #0x10]
100e19cb4:     	ldr	x23, [x20, #0x70]
100e19cb8:     	stp	xzr, xzr, [x20, #0x68]
100e19cbc:     	mov	w1, #0x22               ; =34
100e19cc0:     	str	xzr, [x20, #0x60]
100e19cc4:     	cbz	x23, 0x100e19c68 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x250>
100e19cc8:     	ldr	x8, [x23, #0x18]
100e19ccc:     	cmp	x8, x21
100e19cd0:     	b.eq	0x100e19d00 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x2e8>
100e19cd4:     	mov	x0, x21
100e19cd8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e19cdc:     	mov	x22, x0
100e19ce0:     	str	x23, [x0, #0x10]
100e19ce4:     	ldr	x8, [x23]
100e19ce8:     	cbnz	x8, 0x100e19d04 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x2ec>
100e19cec:     	ldr	x8, [x23, #0x8]
100e19cf0:     	ldr	x8, [x8, #0x30]
100e19cf4:     	mov	x0, x23
100e19cf8:     	blr	x8
100e19cfc:     	b	0x100e19d04 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x2ec>
100e19d00:     	mov	x22, x23
100e19d04:     	str	x19, [sp]
100e19d08:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e19d0c:     	add	x1, x1, #0xb26
100e19d10:     	mov	x0, x21
100e19d14:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e19d18:     	ldr	x0, [x25, #0x898]
100e19d1c:     	cmp	x21, x0
100e19d20:     	b.ne	0x100e19d44 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x32c>
100e19d24:     	ldr	x8, [x0]
100e19d28:     	subs	x8, x8, #0x1
100e19d2c:     	str	x8, [x0]
100e19d30:     	b.ne	0x100e19d40 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x328>
100e19d34:     	ldr	x8, [x0, #0x8]
100e19d38:     	ldr	x8, [x8, #0x30]
100e19d3c:     	blr	x8
100e19d40:     	str	xzr, [x25, #0x898]
100e19d44:     	ldr	x8, [x20, #0x38]
100e19d48:     	ldr	x9, [x8, #0x8]
100e19d4c:     	ldp	x21, x9, [x9, #0x28]
100e19d50:     	str	x9, [x8, #0x8]
100e19d54:     	mov	w8, #-0x1               ; =-1
100e19d58:     	str	w8, [x21, #0x40]
100e19d5c:     	ldr	x0, [x21, #0x10]
100e19d60:     	cbz	x0, 0x100e19d78 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x360>
100e19d64:     	str	xzr, [x21, #0x10]
100e19d68:     	ldr	x8, [x0]
100e19d6c:     	subs	x8, x8, #0x1
100e19d70:     	str	x8, [x0]
100e19d74:     	b.eq	0x100e19db8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x3a0>
100e19d78:     	ldr	x8, [x21]
100e19d7c:     	subs	x8, x8, #0x1
100e19d80:     	str	x8, [x21]
100e19d84:     	b.eq	0x100e19dd4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x3bc>
100e19d88:     	str	xzr, [x21, #0x88]
100e19d8c:     	ldr	x8, [x19]
100e19d90:     	subs	x8, x8, #0x1
100e19d94:     	str	x8, [x19]
100e19d98:     	b.eq	0x100e19df8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x3e0>
100e19d9c:     	ldp	x0, x21, [x20, #0x60]
100e19da0:     	ldr	x19, [x20, #0x70]
100e19da4:     	ldr	q0, [sp, #0x10]
100e19da8:     	str	q0, [x20, #0x60]
100e19dac:     	str	x22, [x20, #0x70]
100e19db0:     	cbnz	x0, 0x100e19e20 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x408>
100e19db4:     	b	0x100e19e3c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x424>
100e19db8:     	ldr	x8, [x0, #0x8]
100e19dbc:     	ldr	x8, [x8, #0x30]
100e19dc0:     	blr	x8
100e19dc4:     	ldr	x8, [x21]
100e19dc8:     	subs	x8, x8, #0x1
100e19dcc:     	str	x8, [x21]
100e19dd0:     	b.ne	0x100e19d88 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x370>
100e19dd4:     	ldr	x8, [x21, #0x8]
100e19dd8:     	ldr	x8, [x8, #0x30]
100e19ddc:     	mov	x0, x21
100e19de0:     	blr	x8
100e19de4:     	str	xzr, [x21, #0x88]
100e19de8:     	ldr	x8, [x19]
100e19dec:     	subs	x8, x8, #0x1
100e19df0:     	str	x8, [x19]
100e19df4:     	b.ne	0x100e19d9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x384>
100e19df8:     	ldr	x8, [x19, #0x8]
100e19dfc:     	ldr	x8, [x8, #0x30]
100e19e00:     	mov	x0, x19
100e19e04:     	blr	x8
100e19e08:     	ldp	x0, x21, [x20, #0x60]
100e19e0c:     	ldr	x19, [x20, #0x70]
100e19e10:     	ldr	q0, [sp, #0x10]
100e19e14:     	str	q0, [x20, #0x60]
100e19e18:     	str	x22, [x20, #0x70]
100e19e1c:     	cbz	x0, 0x100e19e3c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x424>
100e19e20:     	ldr	x8, [x0]
100e19e24:     	subs	x8, x8, #0x1
100e19e28:     	str	x8, [x0]
100e19e2c:     	b.ne	0x100e19e3c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x424>
100e19e30:     	ldr	x8, [x0, #0x8]
100e19e34:     	ldr	x8, [x8, #0x30]
100e19e38:     	blr	x8
100e19e3c:     	cbz	x21, 0x100e19e60 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x448>
100e19e40:     	ldr	x8, [x21]
100e19e44:     	subs	x8, x8, #0x1
100e19e48:     	str	x8, [x21]
100e19e4c:     	b.ne	0x100e19e60 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x448>
100e19e50:     	ldr	x8, [x21, #0x8]
100e19e54:     	ldr	x8, [x8, #0x30]
100e19e58:     	mov	x0, x21
100e19e5c:     	blr	x8
100e19e60:     	mov	x22, #0x0               ; =0
100e19e64:     	cbz	x19, 0x100e19e88 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x470>
100e19e68:     	ldr	x8, [x19]
100e19e6c:     	subs	x8, x8, #0x1
100e19e70:     	str	x8, [x19]
100e19e74:     	b.ne	0x100e19e88 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x470>
100e19e78:     	ldr	x8, [x19, #0x8]
100e19e7c:     	ldr	x8, [x8, #0x30]
100e19e80:     	mov	x0, x19
100e19e84:     	blr	x8
100e19e88:     	ldr	x8, [sp, #0x48]
100e19e8c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e19e90:     	ldr	x9, [x9, #0x10]
100e19e94:     	ldr	x9, [x9]
100e19e98:     	cmp	x9, x8
100e19e9c:     	b.ne	0x100e19ec0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__2_worker_script+0x4a8>
100e19ea0:     	mov	x0, x22
100e19ea4:     	ldp	x29, x30, [sp, #0x90]
100e19ea8:     	ldp	x20, x19, [sp, #0x80]
100e19eac:     	ldp	x22, x21, [sp, #0x70]
100e19eb0:     	ldp	x24, x23, [sp, #0x60]
100e19eb4:     	ldp	x26, x25, [sp, #0x50]
100e19eb8:     	add	sp, sp, #0xa0
100e19ebc:     	ret
100e19ec0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100e19ec4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates>:
100e19ec4:     	sub	sp, sp, #0xc0
100e19ec8:     	stp	x28, x27, [sp, #0x60]
100e19ecc:     	stp	x26, x25, [sp, #0x70]
100e19ed0:     	stp	x24, x23, [sp, #0x80]
100e19ed4:     	stp	x22, x21, [sp, #0x90]
100e19ed8:     	stp	x20, x19, [sp, #0xa0]
100e19edc:     	stp	x29, x30, [sp, #0xb0]
100e19ee0:     	add	x29, sp, #0xb0
100e19ee4:     	mov	x20, x0
100e19ee8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e19eec:     	ldr	x8, [x8, #0x10]
100e19ef0:     	ldr	x8, [x8]
100e19ef4:     	str	x8, [sp, #0x58]
100e19ef8:     	ldr	x19, [x2]
100e19efc:     	adrp	x28, 0x102622000 <__MergedGlobals.111+0x168>
100e19f00:     	ldr	x21, [x28, #0x8a0]
100e19f04:     	cbz	x21, 0x100e19f44 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x80>
100e19f08:     	ldr	x8, [x21]
100e19f0c:     	cmp	x8, #0x2
100e19f10:     	b.lt	0x100e19f20 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x5c>
100e19f14:     	sub	x8, x8, #0x1
100e19f18:     	str	x8, [x21]
100e19f1c:     	b	0x100e19f44 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x80>
100e19f20:     	ldr	x9, [x21, #0x10]
100e19f24:     	cbz	x9, 0x100e19f6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0xa8>
100e19f28:     	subs	x8, x8, #0x1
100e19f2c:     	str	x8, [x21]
100e19f30:     	b.ne	0x100e19f44 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x80>
100e19f34:     	ldr	x8, [x21, #0x8]
100e19f38:     	ldr	x8, [x8, #0x30]
100e19f3c:     	mov	x0, x21
100e19f40:     	blr	x8
100e19f44:     	adrp	x22, 0x102622000 <__MergedGlobals.111+0x168>
100e19f48:     	add	x22, x22, #0x838
100e19f4c:     	ldr	x1, [x22]
100e19f50:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e19f54:     	ldr	x2, [x8, #0xdd0]
100e19f58:     	mov	x0, x20
100e19f5c:     	mov	w3, #0x18               ; =24
100e19f60:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e19f64:     	mov	x21, x0
100e19f68:     	str	x0, [x22, #0x68]
100e19f6c:     	ldr	x9, [x20, #0x38]
100e19f70:     	add	x10, x21, #0x58
100e19f74:     	ldr	x8, [x9, #0x8]
100e19f78:     	str	x8, [x21, #0x88]
100e19f7c:     	str	x10, [x9, #0x8]
100e19f80:     	cbz	x8, 0x100e19fcc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x108>
100e19f84:     	ldrb	w9, [x8, #0x45]
100e19f88:     	cmp	w9, #0x1
100e19f8c:     	b.eq	0x100e19fac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0xe8>
100e19f90:     	ldr	x9, [x8, #0x38]
100e19f94:     	ldr	x10, [x8, #0x20]
100e19f98:     	ldrsw	x11, [x10, #0xa8]
100e19f9c:     	add	x10, x10, x11, lsl #1
100e19fa0:     	add	x10, x10, #0xb8
100e19fa4:     	cmp	x9, x10
100e19fa8:     	b.lo	0x100e19fcc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x108>
100e19fac:     	ldr	x9, [x21, #0x80]
100e19fb0:     	cbz	x9, 0x100e19fcc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x108>
100e19fb4:     	ldr	x8, [x8, #0x28]
100e19fb8:     	str	x8, [x9, #0x10]
100e19fbc:     	cbz	x8, 0x100e19fcc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x108>
100e19fc0:     	ldr	x9, [x8]
100e19fc4:     	add	x9, x9, #0x1
100e19fc8:     	str	x9, [x8]
100e19fcc:     	str	wzr, [x21, #0x40]
100e19fd0:     	ldr	x8, [x21]
100e19fd4:     	add	x8, x8, #0x1
100e19fd8:     	str	x8, [x21]
100e19fdc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e19fe0:     	ldr	x2, [x8, #0x928]
100e19fe4:     	mov	x0, x20
100e19fe8:     	mov	x1, x19
100e19fec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e19ff0:     	mov	x22, x0
100e19ff4:     	cbz	x0, 0x100e1a0e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x21c>
100e19ff8:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e19ffc:     	add	x24, x24, #0xf78
100e1a000:     	ldr	x2, [x24, #0x160]
100e1a004:     	mov	x0, x20
100e1a008:     	mov	x1, x22
100e1a00c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1a010:     	mov	x23, x0
100e1a014:     	ldr	x8, [x22]
100e1a018:     	subs	x8, x8, #0x1
100e1a01c:     	str	x8, [x22]
100e1a020:     	b.eq	0x100e1a0b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x1ec>
100e1a024:     	cbz	x23, 0x100e1a0c4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x200>
100e1a028:     	mov	w8, #0x2b               ; =43
100e1a02c:     	str	w8, [x21, #0x28]
100e1a030:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1a034:     	ldr	x2, [x8, #0x9a8]
100e1a038:     	mov	x0, x20
100e1a03c:     	mov	x1, x23
100e1a040:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100e1a044:     	mov	x22, x0
100e1a048:     	ldr	x8, [x23]
100e1a04c:     	subs	x8, x8, #0x1
100e1a050:     	str	x8, [x23]
100e1a054:     	b.eq	0x100e1a0cc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x208>
100e1a058:     	cbz	x22, 0x100e1a0e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x21c>
100e1a05c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1a060:     	ldr	x25, [x25, #0x3a0]
100e1a064:     	cmp	x22, x25
100e1a068:     	b.eq	0x100e1a348 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x484>
100e1a06c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1a070:     	ldr	x8, [x8, #0x380]
100e1a074:     	cmp	x22, x8
100e1a078:     	b.eq	0x100e1a3d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x510>
100e1a07c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1a080:     	ldr	x8, [x8, #0x388]
100e1a084:     	cmp	x22, x8
100e1a088:     	b.eq	0x100e1a3d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x510>
100e1a08c:     	ldr	x8, [x22, #0x8]
100e1a090:     	ldr	x9, [x8, #0x60]
100e1a094:     	cbz	x9, 0x100e1a350 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x48c>
100e1a098:     	ldr	x9, [x9, #0x48]
100e1a09c:     	cbz	x9, 0x100e1a350 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x48c>
100e1a0a0:     	mov	x0, x22
100e1a0a4:     	blr	x9
100e1a0a8:     	sxtw	x0, w0
100e1a0ac:     	b	0x100e1a384 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x4c0>
100e1a0b0:     	ldr	x8, [x22, #0x8]
100e1a0b4:     	ldr	x8, [x8, #0x30]
100e1a0b8:     	mov	x0, x22
100e1a0bc:     	blr	x8
100e1a0c0:     	cbnz	x23, 0x100e1a028 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x164>
100e1a0c4:     	mov	x22, #0x0               ; =0
100e1a0c8:     	b	0x100e1a0e4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x220>
100e1a0cc:     	ldr	x8, [x23, #0x8]
100e1a0d0:     	ldr	x8, [x8, #0x30]
100e1a0d4:     	mov	x0, x23
100e1a0d8:     	blr	x8
100e1a0dc:     	cbnz	x22, 0x100e1a05c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x198>
100e1a0e0:     	mov	x23, #0x0               ; =0
100e1a0e4:     	ldr	q0, [x20, #0x60]
100e1a0e8:     	str	q0, [sp, #0x20]
100e1a0ec:     	ldr	x24, [x20, #0x70]
100e1a0f0:     	str	xzr, [x20, #0x70]
100e1a0f4:     	mov	w1, #0x2b               ; =43
100e1a0f8:     	stp	xzr, xzr, [x20, #0x60]
100e1a0fc:     	cbz	x24, 0x100e1a138 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x274>
100e1a100:     	ldr	x8, [x24, #0x18]
100e1a104:     	cmp	x8, x21
100e1a108:     	b.eq	0x100e1a148 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x284>
100e1a10c:     	mov	x0, x21
100e1a110:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1a114:     	mov	x25, x0
100e1a118:     	str	x24, [x0, #0x10]
100e1a11c:     	ldr	x8, [x24]
100e1a120:     	cbnz	x8, 0x100e1a14c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x288>
100e1a124:     	ldr	x8, [x24, #0x8]
100e1a128:     	ldr	x8, [x8, #0x30]
100e1a12c:     	mov	x0, x24
100e1a130:     	blr	x8
100e1a134:     	b	0x100e1a14c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x288>
100e1a138:     	mov	x0, x21
100e1a13c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1a140:     	mov	x25, x0
100e1a144:     	b	0x100e1a14c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x288>
100e1a148:     	mov	x25, x24
100e1a14c:     	stp	x22, x23, [sp, #0x8]
100e1a150:     	str	x19, [sp]
100e1a154:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e1a158:     	add	x1, x1, #0x97d
100e1a15c:     	mov	x0, x21
100e1a160:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e1a164:     	ldr	x0, [x28, #0x8a0]
100e1a168:     	cmp	x21, x0
100e1a16c:     	b.ne	0x100e1a190 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x2cc>
100e1a170:     	ldr	x8, [x0]
100e1a174:     	subs	x8, x8, #0x1
100e1a178:     	str	x8, [x0]
100e1a17c:     	b.ne	0x100e1a18c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x2c8>
100e1a180:     	ldr	x8, [x0, #0x8]
100e1a184:     	ldr	x8, [x8, #0x30]
100e1a188:     	blr	x8
100e1a18c:     	str	xzr, [x28, #0x8a0]
100e1a190:     	ldr	x8, [x20, #0x38]
100e1a194:     	ldr	x9, [x8, #0x8]
100e1a198:     	ldp	x21, x9, [x9, #0x28]
100e1a19c:     	str	x9, [x8, #0x8]
100e1a1a0:     	mov	w8, #-0x1               ; =-1
100e1a1a4:     	str	w8, [x21, #0x40]
100e1a1a8:     	ldr	x0, [x21, #0x10]
100e1a1ac:     	cbz	x0, 0x100e1a1c4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x300>
100e1a1b0:     	str	xzr, [x21, #0x10]
100e1a1b4:     	ldr	x8, [x0]
100e1a1b8:     	subs	x8, x8, #0x1
100e1a1bc:     	str	x8, [x0]
100e1a1c0:     	b.eq	0x100e1a2ec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x428>
100e1a1c4:     	ldr	x8, [x21]
100e1a1c8:     	subs	x8, x8, #0x1
100e1a1cc:     	str	x8, [x21]
100e1a1d0:     	b.ne	0x100e1a1e4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x320>
100e1a1d4:     	ldr	x8, [x21, #0x8]
100e1a1d8:     	ldr	x8, [x8, #0x30]
100e1a1dc:     	mov	x0, x21
100e1a1e0:     	blr	x8
100e1a1e4:     	str	xzr, [x21, #0x88]
100e1a1e8:     	cbz	x22, 0x100e1a1fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x338>
100e1a1ec:     	ldr	x8, [x22]
100e1a1f0:     	subs	x8, x8, #0x1
100e1a1f4:     	str	x8, [x22]
100e1a1f8:     	b.eq	0x100e1a30c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x448>
100e1a1fc:     	cbz	x23, 0x100e1a210 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x34c>
100e1a200:     	ldr	x8, [x23]
100e1a204:     	subs	x8, x8, #0x1
100e1a208:     	str	x8, [x23]
100e1a20c:     	b.eq	0x100e1a324 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x460>
100e1a210:     	ldr	x8, [x19]
100e1a214:     	subs	x8, x8, #0x1
100e1a218:     	str	x8, [x19]
100e1a21c:     	b.ne	0x100e1a230 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x36c>
100e1a220:     	ldr	x8, [x19, #0x8]
100e1a224:     	ldr	x8, [x8, #0x30]
100e1a228:     	mov	x0, x19
100e1a22c:     	blr	x8
100e1a230:     	ldp	x0, x21, [x20, #0x60]
100e1a234:     	ldr	x19, [x20, #0x70]
100e1a238:     	ldr	q0, [sp, #0x20]
100e1a23c:     	str	q0, [x20, #0x60]
100e1a240:     	str	x25, [x20, #0x70]
100e1a244:     	cbz	x0, 0x100e1a264 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x3a0>
100e1a248:     	ldr	x8, [x0]
100e1a24c:     	subs	x8, x8, #0x1
100e1a250:     	str	x8, [x0]
100e1a254:     	b.ne	0x100e1a264 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x3a0>
100e1a258:     	ldr	x8, [x0, #0x8]
100e1a25c:     	ldr	x8, [x8, #0x30]
100e1a260:     	blr	x8
100e1a264:     	cbz	x21, 0x100e1a288 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x3c4>
100e1a268:     	ldr	x8, [x21]
100e1a26c:     	subs	x8, x8, #0x1
100e1a270:     	str	x8, [x21]
100e1a274:     	b.ne	0x100e1a288 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x3c4>
100e1a278:     	ldr	x8, [x21, #0x8]
100e1a27c:     	ldr	x8, [x8, #0x30]
100e1a280:     	mov	x0, x21
100e1a284:     	blr	x8
100e1a288:     	mov	x23, #0x0               ; =0
100e1a28c:     	cbz	x19, 0x100e1a2b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x3ec>
100e1a290:     	ldr	x8, [x19]
100e1a294:     	subs	x8, x8, #0x1
100e1a298:     	str	x8, [x19]
100e1a29c:     	b.ne	0x100e1a2b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x3ec>
100e1a2a0:     	ldr	x8, [x19, #0x8]
100e1a2a4:     	ldr	x8, [x8, #0x30]
100e1a2a8:     	mov	x0, x19
100e1a2ac:     	blr	x8
100e1a2b0:     	ldr	x8, [sp, #0x58]
100e1a2b4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1a2b8:     	ldr	x9, [x9, #0x10]
100e1a2bc:     	ldr	x9, [x9]
100e1a2c0:     	cmp	x9, x8
100e1a2c4:     	b.ne	0x100e1a968 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0xaa4>
100e1a2c8:     	mov	x0, x23
100e1a2cc:     	ldp	x29, x30, [sp, #0xb0]
100e1a2d0:     	ldp	x20, x19, [sp, #0xa0]
100e1a2d4:     	ldp	x22, x21, [sp, #0x90]
100e1a2d8:     	ldp	x24, x23, [sp, #0x80]
100e1a2dc:     	ldp	x26, x25, [sp, #0x70]
100e1a2e0:     	ldp	x28, x27, [sp, #0x60]
100e1a2e4:     	add	sp, sp, #0xc0
100e1a2e8:     	ret
100e1a2ec:     	ldr	x8, [x0, #0x8]
100e1a2f0:     	ldr	x8, [x8, #0x30]
100e1a2f4:     	blr	x8
100e1a2f8:     	ldr	x8, [x21]
100e1a2fc:     	subs	x8, x8, #0x1
100e1a300:     	str	x8, [x21]
100e1a304:     	b.ne	0x100e1a1e4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x320>
100e1a308:     	b	0x100e1a1d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x310>
100e1a30c:     	ldr	x8, [x22, #0x8]
100e1a310:     	ldr	x8, [x8, #0x30]
100e1a314:     	mov	x0, x22
100e1a318:     	blr	x8
100e1a31c:     	cbnz	x23, 0x100e1a200 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x33c>
100e1a320:     	b	0x100e1a210 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x34c>
100e1a324:     	ldr	x8, [x23, #0x8]
100e1a328:     	ldr	x8, [x8, #0x30]
100e1a32c:     	mov	x0, x23
100e1a330:     	blr	x8
100e1a334:     	ldr	x8, [x19]
100e1a338:     	subs	x8, x8, #0x1
100e1a33c:     	str	x8, [x19]
100e1a340:     	b.ne	0x100e1a230 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x36c>
100e1a344:     	b	0x100e1a220 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x35c>
100e1a348:     	mov	x22, x25
100e1a34c:     	b	0x100e1a404 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x540>
100e1a350:     	ldr	x9, [x8, #0x70]
100e1a354:     	cbz	x9, 0x100e1a36c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x4a8>
100e1a358:     	ldr	x9, [x9]
100e1a35c:     	cbz	x9, 0x100e1a36c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x4a8>
100e1a360:     	mov	x0, x22
100e1a364:     	blr	x9
100e1a368:     	b	0x100e1a384 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x4c0>
100e1a36c:     	ldr	x8, [x8, #0x68]
100e1a370:     	cbz	x8, 0x100e1a404 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x540>
100e1a374:     	ldr	x8, [x8]
100e1a378:     	cbz	x8, 0x100e1a404 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x540>
100e1a37c:     	mov	x0, x22
100e1a380:     	blr	x8
100e1a384:     	cmp	x0, #0x0
100e1a388:     	b.gt	0x100e1a404 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x540>
100e1a38c:     	cbz	x0, 0x100e1a3d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x510>
100e1a390:     	ldr	q0, [x20, #0x60]
100e1a394:     	str	q0, [sp, #0x20]
100e1a398:     	ldr	x24, [x20, #0x70]
100e1a39c:     	stp	xzr, xzr, [x20, #0x68]
100e1a3a0:     	str	xzr, [x20, #0x60]
100e1a3a4:     	ldr	x8, [x22]
100e1a3a8:     	subs	x8, x8, #0x1
100e1a3ac:     	str	x8, [x22]
100e1a3b0:     	b.ne	0x100e1a3c4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x500>
100e1a3b4:     	ldr	x8, [x22, #0x8]
100e1a3b8:     	ldr	x8, [x8, #0x30]
100e1a3bc:     	mov	x0, x22
100e1a3c0:     	blr	x8
100e1a3c4:     	mov	x22, #0x0               ; =0
100e1a3c8:     	mov	x23, #0x0               ; =0
100e1a3cc:     	mov	w1, #0x2b               ; =43
100e1a3d0:     	b	0x100e1a0fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x238>
100e1a3d4:     	ldr	x8, [x22]
100e1a3d8:     	subs	x8, x8, #0x1
100e1a3dc:     	str	x8, [x22]
100e1a3e0:     	b.ne	0x100e1a3f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x530>
100e1a3e4:     	ldr	x8, [x22, #0x8]
100e1a3e8:     	ldr	x8, [x8, #0x30]
100e1a3ec:     	mov	x0, x22
100e1a3f0:     	blr	x8
100e1a3f4:     	ldr	x22, [x24, #0x48]
100e1a3f8:     	ldr	x8, [x22]
100e1a3fc:     	add	x8, x8, #0x1
100e1a400:     	str	x8, [x22]
100e1a404:     	mov	x0, x22
100e1a408:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e1a40c:     	mov	x23, x0
100e1a410:     	ldr	x8, [x22]
100e1a414:     	subs	x8, x8, #0x1
100e1a418:     	str	x8, [x22]
100e1a41c:     	b.eq	0x100e1a4d8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x614>
100e1a420:     	cbz	x23, 0x100e1a4ec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x628>
100e1a424:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1a428:     	ldr	x2, [x8, #0x9b0]
100e1a42c:     	mov	x0, x20
100e1a430:     	mov	x1, x23
100e1a434:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1a438:     	mov	x24, x0
100e1a43c:     	ldr	x8, [x23]
100e1a440:     	subs	x8, x8, #0x1
100e1a444:     	str	x8, [x23]
100e1a448:     	b.eq	0x100e1a4f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x630>
100e1a44c:     	cbz	x24, 0x100e1a508 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x644>
100e1a450:     	mov	w8, #0x2a               ; =42
100e1a454:     	str	w8, [x21, #0x28]
100e1a458:     	mov	x0, x20
100e1a45c:     	mov	x1, x24
100e1a460:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e1a464:     	mov	x22, x0
100e1a468:     	ldr	x8, [x24]
100e1a46c:     	subs	x8, x8, #0x1
100e1a470:     	str	x8, [x24]
100e1a474:     	b.ne	0x100e1a488 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x5c4>
100e1a478:     	ldr	x8, [x24, #0x8]
100e1a47c:     	ldr	x8, [x8, #0x30]
100e1a480:     	mov	x0, x24
100e1a484:     	blr	x8
100e1a488:     	cbz	x22, 0x100e1a50c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x648>
100e1a48c:     	cmp	x22, x25
100e1a490:     	b.eq	0x100e1a564 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x6a0>
100e1a494:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1a498:     	ldr	x8, [x8, #0x380]
100e1a49c:     	cmp	x22, x8
100e1a4a0:     	b.eq	0x100e1a5ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x6e8>
100e1a4a4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1a4a8:     	ldr	x8, [x8, #0x388]
100e1a4ac:     	cmp	x22, x8
100e1a4b0:     	b.eq	0x100e1a5ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x6e8>
100e1a4b4:     	ldr	x8, [x22, #0x8]
100e1a4b8:     	ldr	x9, [x8, #0x60]
100e1a4bc:     	cbz	x9, 0x100e1a528 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x664>
100e1a4c0:     	ldr	x9, [x9, #0x48]
100e1a4c4:     	cbz	x9, 0x100e1a528 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x664>
100e1a4c8:     	mov	x0, x22
100e1a4cc:     	blr	x9
100e1a4d0:     	sxtw	x0, w0
100e1a4d4:     	b	0x100e1a55c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x698>
100e1a4d8:     	ldr	x8, [x22, #0x8]
100e1a4dc:     	ldr	x8, [x8, #0x30]
100e1a4e0:     	mov	x0, x22
100e1a4e4:     	blr	x8
100e1a4e8:     	cbnz	x23, 0x100e1a424 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x560>
100e1a4ec:     	mov	x22, #0x0               ; =0
100e1a4f0:     	b	0x100e1a510 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x64c>
100e1a4f4:     	ldr	x8, [x23, #0x8]
100e1a4f8:     	ldr	x8, [x8, #0x30]
100e1a4fc:     	mov	x0, x23
100e1a500:     	blr	x8
100e1a504:     	cbnz	x24, 0x100e1a450 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x58c>
100e1a508:     	mov	x22, #0x0               ; =0
100e1a50c:     	mov	x23, #0x0               ; =0
100e1a510:     	ldr	q0, [x20, #0x60]
100e1a514:     	str	q0, [sp, #0x20]
100e1a518:     	ldr	x24, [x20, #0x70]
100e1a51c:     	str	xzr, [x20, #0x70]
100e1a520:     	mov	w1, #0x2a               ; =42
100e1a524:     	b	0x100e1a0f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x234>
100e1a528:     	ldr	x9, [x8, #0x70]
100e1a52c:     	cbz	x9, 0x100e1a544 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x680>
100e1a530:     	ldr	x9, [x9]
100e1a534:     	cbz	x9, 0x100e1a544 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x680>
100e1a538:     	mov	x0, x22
100e1a53c:     	blr	x9
100e1a540:     	b	0x100e1a55c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x698>
100e1a544:     	ldr	x8, [x8, #0x68]
100e1a548:     	cbz	x8, 0x100e1a564 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x6a0>
100e1a54c:     	ldr	x8, [x8]
100e1a550:     	cbz	x8, 0x100e1a564 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x6a0>
100e1a554:     	mov	x0, x22
100e1a558:     	blr	x8
100e1a55c:     	cmp	x0, #0x0
100e1a560:     	b.le	0x100e1a58c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x6c8>
100e1a564:     	mov	x0, x20
100e1a568:     	mov	w1, #0x1                ; =1
100e1a56c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e1a570:     	mov	x23, x0
100e1a574:     	ldr	x8, [x22]
100e1a578:     	add	x8, x8, #0x1
100e1a57c:     	str	x8, [x22]
100e1a580:     	ldr	x8, [x0, #0x18]
100e1a584:     	str	x22, [x8]
100e1a588:     	b	0x100e1a5bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x6f8>
100e1a58c:     	cbz	x0, 0x100e1a5ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x6e8>
100e1a590:     	mov	x23, #0x0               ; =0
100e1a594:     	ldr	q0, [x20, #0x60]
100e1a598:     	str	q0, [sp, #0x20]
100e1a59c:     	ldr	x24, [x20, #0x70]
100e1a5a0:     	str	xzr, [x20, #0x70]
100e1a5a4:     	mov	w1, #0x2d               ; =45
100e1a5a8:     	b	0x100e1a0f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x234>
100e1a5ac:     	mov	x0, x20
100e1a5b0:     	mov	x1, #0x0                ; =0
100e1a5b4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e1a5b8:     	mov	x23, x0
100e1a5bc:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100e1a5c0:     	mov	x1, x0
100e1a5c4:     	adrp	x27, 0x102622000 <__MergedGlobals.111+0x168>
100e1a5c8:     	ldr	x2, [x27, #0x988]
100e1a5cc:     	mov	x0, x20
100e1a5d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1a5d4:     	cbz	x0, 0x100e1a85c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x998>
100e1a5d8:     	mov	x25, x0
100e1a5dc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1a5e0:     	ldr	x2, [x8, #0x8f8]
100e1a5e4:     	mov	x0, x20
100e1a5e8:     	mov	x1, x19
100e1a5ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1a5f0:     	cbz	x0, 0x100e1a7ec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x928>
100e1a5f4:     	mov	x24, x0
100e1a5f8:     	adrp	x10, 0x102622000 <__MergedGlobals.111+0x168>
100e1a5fc:     	add	x10, x10, #0x9b8
100e1a600:     	ldr	x8, [x10, #0x10]
100e1a604:     	mov	w9, #0x30               ; =48
100e1a608:     	str	w9, [x21, #0x28]
100e1a60c:     	str	x0, [sp, #0x38]
100e1a610:     	ldr	q0, [x10]
100e1a614:     	stur	q0, [sp, #0x40]
100e1a618:     	str	x8, [sp, #0x50]
100e1a61c:     	add	x2, sp, #0x38
100e1a620:     	mov	x0, x20
100e1a624:     	mov	x1, x25
100e1a628:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100e1a62c:     	mov	x26, x0
100e1a630:     	ldr	x8, [x25]
100e1a634:     	subs	x8, x8, #0x1
100e1a638:     	str	x8, [x25]
100e1a63c:     	b.eq	0x100e1a828 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x964>
100e1a640:     	ldr	x8, [x24]
100e1a644:     	subs	x8, x8, #0x1
100e1a648:     	str	x8, [x24]
100e1a64c:     	b.eq	0x100e1a848 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x984>
100e1a650:     	cbz	x26, 0x100e1a85c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x998>
100e1a654:     	mov	x0, x20
100e1a658:     	mov	w1, #0x2                ; =2
100e1a65c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e1a660:     	mov	x25, x0
100e1a664:     	str	x26, [x0, #0x18]
100e1a668:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100e1a66c:     	mov	x1, x0
100e1a670:     	ldr	x2, [x27, #0x988]
100e1a674:     	mov	x0, x20
100e1a678:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1a67c:     	cbz	x0, 0x100e1a8e4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0xa20>
100e1a680:     	mov	x26, x0
100e1a684:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1a688:     	ldr	x2, [x8, #0x8f8]
100e1a68c:     	mov	x0, x20
100e1a690:     	mov	x1, x19
100e1a694:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1a698:     	cbz	x0, 0x100e1a874 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x9b0>
100e1a69c:     	mov	x24, x0
100e1a6a0:     	adrp	x10, 0x102622000 <__MergedGlobals.111+0x168>
100e1a6a4:     	add	x10, x10, #0x9b8
100e1a6a8:     	ldr	x8, [x10]
100e1a6ac:     	mov	w9, #0x36               ; =54
100e1a6b0:     	str	w9, [x21, #0x28]
100e1a6b4:     	stp	x0, x8, [sp, #0x38]
100e1a6b8:     	ldur	q0, [x10, #0x18]
100e1a6bc:     	stur	q0, [sp, #0x48]
100e1a6c0:     	add	x2, sp, #0x38
100e1a6c4:     	mov	x0, x20
100e1a6c8:     	mov	x1, x26
100e1a6cc:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100e1a6d0:     	mov	x27, x0
100e1a6d4:     	ldr	x8, [x26]
100e1a6d8:     	subs	x8, x8, #0x1
100e1a6dc:     	str	x8, [x26]
100e1a6e0:     	b.eq	0x100e1a8b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x9ec>
100e1a6e4:     	ldr	x8, [x24]
100e1a6e8:     	subs	x8, x8, #0x1
100e1a6ec:     	str	x8, [x24]
100e1a6f0:     	b.eq	0x100e1a8d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0xa0c>
100e1a6f4:     	cbz	x27, 0x100e1a8e4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0xa20>
100e1a6f8:     	str	x27, [x25, #0x20]
100e1a6fc:     	mov	x0, x20
100e1a700:     	mov	x1, x23
100e1a704:     	mov	x2, x25
100e1a708:     	bl	0x1024117d4 <_LIST_EXTEND_FROM_ITERABLE>
100e1a70c:     	ldr	x8, [x25]
100e1a710:     	subs	x8, x8, #0x1
100e1a714:     	str	x8, [x25]
100e1a718:     	b.ne	0x100e1a734 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x870>
100e1a71c:     	ldr	x8, [x25, #0x8]
100e1a720:     	ldr	x8, [x8, #0x30]
100e1a724:     	mov	x24, x0
100e1a728:     	mov	x0, x25
100e1a72c:     	blr	x8
100e1a730:     	mov	x0, x24
100e1a734:     	tbz	w0, #0x0, 0x100e1a928 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0xa64>
100e1a738:     	ldr	x8, [x20, #0x38]
100e1a73c:     	ldr	x9, [x8, #0x8]
100e1a740:     	ldp	x20, x9, [x9, #0x28]
100e1a744:     	str	x9, [x8, #0x8]
100e1a748:     	mov	w8, #-0x1               ; =-1
100e1a74c:     	str	w8, [x20, #0x40]
100e1a750:     	ldr	x0, [x20, #0x10]
100e1a754:     	cbz	x0, 0x100e1a778 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x8b4>
100e1a758:     	str	xzr, [x20, #0x10]
100e1a75c:     	ldr	x8, [x0]
100e1a760:     	subs	x8, x8, #0x1
100e1a764:     	str	x8, [x0]
100e1a768:     	b.ne	0x100e1a778 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x8b4>
100e1a76c:     	ldr	x8, [x0, #0x8]
100e1a770:     	ldr	x8, [x8, #0x30]
100e1a774:     	blr	x8
100e1a778:     	ldr	x8, [x20]
100e1a77c:     	subs	x8, x8, #0x1
100e1a780:     	str	x8, [x20]
100e1a784:     	b.ne	0x100e1a798 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x8d4>
100e1a788:     	ldr	x8, [x20, #0x8]
100e1a78c:     	ldr	x8, [x8, #0x30]
100e1a790:     	mov	x0, x20
100e1a794:     	blr	x8
100e1a798:     	str	xzr, [x20, #0x88]
100e1a79c:     	ldr	x8, [x23]
100e1a7a0:     	add	x8, x8, #0x1
100e1a7a4:     	str	x8, [x23]
100e1a7a8:     	ldr	x8, [x22]
100e1a7ac:     	subs	x8, x8, #0x1
100e1a7b0:     	str	x8, [x22]
100e1a7b4:     	b.ne	0x100e1a7c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x904>
100e1a7b8:     	ldr	x8, [x22, #0x8]
100e1a7bc:     	ldr	x8, [x8, #0x30]
100e1a7c0:     	mov	x0, x22
100e1a7c4:     	blr	x8
100e1a7c8:     	ldr	x8, [x23]
100e1a7cc:     	subs	x8, x8, #0x1
100e1a7d0:     	str	x8, [x23]
100e1a7d4:     	b.ne	0x100e1a290 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x3cc>
100e1a7d8:     	ldr	x8, [x23, #0x8]
100e1a7dc:     	ldr	x8, [x8, #0x30]
100e1a7e0:     	mov	x0, x23
100e1a7e4:     	blr	x8
100e1a7e8:     	b	0x100e1a290 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x3cc>
100e1a7ec:     	ldr	q0, [x20, #0x60]
100e1a7f0:     	str	q0, [sp, #0x20]
100e1a7f4:     	ldr	x24, [x20, #0x70]
100e1a7f8:     	stp	xzr, xzr, [x20, #0x68]
100e1a7fc:     	str	xzr, [x20, #0x60]
100e1a800:     	ldr	x8, [x25]
100e1a804:     	subs	x8, x8, #0x1
100e1a808:     	str	x8, [x25]
100e1a80c:     	b.ne	0x100e1a820 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x95c>
100e1a810:     	ldr	x8, [x25, #0x8]
100e1a814:     	ldr	x8, [x8, #0x30]
100e1a818:     	mov	x0, x25
100e1a81c:     	blr	x8
100e1a820:     	mov	w1, #0x31               ; =49
100e1a824:     	b	0x100e1a0fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x238>
100e1a828:     	ldr	x8, [x25, #0x8]
100e1a82c:     	ldr	x8, [x8, #0x30]
100e1a830:     	mov	x0, x25
100e1a834:     	blr	x8
100e1a838:     	ldr	x8, [x24]
100e1a83c:     	subs	x8, x8, #0x1
100e1a840:     	str	x8, [x24]
100e1a844:     	b.ne	0x100e1a650 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x78c>
100e1a848:     	ldr	x8, [x24, #0x8]
100e1a84c:     	ldr	x8, [x8, #0x30]
100e1a850:     	mov	x0, x24
100e1a854:     	blr	x8
100e1a858:     	cbnz	x26, 0x100e1a654 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x790>
100e1a85c:     	ldr	q0, [x20, #0x60]
100e1a860:     	str	q0, [sp, #0x20]
100e1a864:     	ldr	x24, [x20, #0x70]
100e1a868:     	str	xzr, [x20, #0x70]
100e1a86c:     	mov	w1, #0x30               ; =48
100e1a870:     	b	0x100e1a0f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x234>
100e1a874:     	ldr	q0, [x20, #0x60]
100e1a878:     	str	q0, [sp, #0x20]
100e1a87c:     	ldr	x24, [x20, #0x70]
100e1a880:     	stp	xzr, xzr, [x20, #0x68]
100e1a884:     	str	xzr, [x20, #0x60]
100e1a888:     	ldr	x8, [x26]
100e1a88c:     	subs	x8, x8, #0x1
100e1a890:     	str	x8, [x26]
100e1a894:     	b.eq	0x100e1a940 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0xa7c>
100e1a898:     	mov	w1, #0x37               ; =55
100e1a89c:     	ldr	x8, [x25]
100e1a8a0:     	subs	x8, x8, #0x1
100e1a8a4:     	str	x8, [x25]
100e1a8a8:     	b.ne	0x100e1a0fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x238>
100e1a8ac:     	b	0x100e1a90c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0xa48>
100e1a8b0:     	ldr	x8, [x26, #0x8]
100e1a8b4:     	ldr	x8, [x8, #0x30]
100e1a8b8:     	mov	x0, x26
100e1a8bc:     	blr	x8
100e1a8c0:     	ldr	x8, [x24]
100e1a8c4:     	subs	x8, x8, #0x1
100e1a8c8:     	str	x8, [x24]
100e1a8cc:     	b.ne	0x100e1a6f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x830>
100e1a8d0:     	ldr	x8, [x24, #0x8]
100e1a8d4:     	ldr	x8, [x8, #0x30]
100e1a8d8:     	mov	x0, x24
100e1a8dc:     	blr	x8
100e1a8e0:     	cbnz	x27, 0x100e1a6f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x834>
100e1a8e4:     	ldr	q0, [x20, #0x60]
100e1a8e8:     	str	q0, [sp, #0x20]
100e1a8ec:     	ldr	x24, [x20, #0x70]
100e1a8f0:     	stp	xzr, xzr, [x20, #0x68]
100e1a8f4:     	mov	w1, #0x36               ; =54
100e1a8f8:     	str	xzr, [x20, #0x60]
100e1a8fc:     	ldr	x8, [x25]
100e1a900:     	subs	x8, x8, #0x1
100e1a904:     	str	x8, [x25]
100e1a908:     	b.ne	0x100e1a0fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x238>
100e1a90c:     	ldr	x8, [x25, #0x8]
100e1a910:     	ldr	x8, [x8, #0x30]
100e1a914:     	mov	x0, x25
100e1a918:     	mov	x25, x1
100e1a91c:     	blr	x8
100e1a920:     	mov	x1, x25
100e1a924:     	b	0x100e1a0fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x238>
100e1a928:     	ldr	q0, [x20, #0x60]
100e1a92c:     	str	q0, [sp, #0x20]
100e1a930:     	ldr	x24, [x20, #0x70]
100e1a934:     	str	xzr, [x20, #0x70]
100e1a938:     	mov	w1, #0x2f               ; =47
100e1a93c:     	b	0x100e1a0f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x234>
100e1a940:     	ldr	x8, [x26, #0x8]
100e1a944:     	ldr	x8, [x8, #0x30]
100e1a948:     	mov	x0, x26
100e1a94c:     	blr	x8
100e1a950:     	mov	w1, #0x37               ; =55
100e1a954:     	ldr	x8, [x25]
100e1a958:     	subs	x8, x8, #0x1
100e1a95c:     	str	x8, [x25]
100e1a960:     	b.ne	0x100e1a0fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0x238>
100e1a964:     	b	0x100e1a90c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__3__python_candidates+0xa48>
100e1a968:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100e1a96c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python>:
100e1a96c:     	sub	sp, sp, #0xe0
100e1a970:     	stp	x28, x27, [sp, #0x80]
100e1a974:     	stp	x26, x25, [sp, #0x90]
100e1a978:     	stp	x24, x23, [sp, #0xa0]
100e1a97c:     	stp	x22, x21, [sp, #0xb0]
100e1a980:     	stp	x20, x19, [sp, #0xc0]
100e1a984:     	stp	x29, x30, [sp, #0xd0]
100e1a988:     	add	x29, sp, #0xd0
100e1a98c:     	mov	x20, x0
100e1a990:     	ldr	x19, [x2]
100e1a994:     	stp	xzr, xzr, [sp, #0x60]
100e1a998:     	str	xzr, [sp, #0x70]
100e1a99c:     	adrp	x27, 0x102622000 <__MergedGlobals.111+0x168>
100e1a9a0:     	ldr	x21, [x27, #0x8a8]
100e1a9a4:     	cbz	x21, 0x100e1a9e4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x78>
100e1a9a8:     	ldr	x8, [x21]
100e1a9ac:     	cmp	x8, #0x2
100e1a9b0:     	b.lt	0x100e1a9c0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x54>
100e1a9b4:     	sub	x8, x8, #0x1
100e1a9b8:     	str	x8, [x21]
100e1a9bc:     	b	0x100e1a9e4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x78>
100e1a9c0:     	ldr	x9, [x21, #0x10]
100e1a9c4:     	cbz	x9, 0x100e1aa0c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xa0>
100e1a9c8:     	subs	x8, x8, #0x1
100e1a9cc:     	str	x8, [x21]
100e1a9d0:     	b.ne	0x100e1a9e4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x78>
100e1a9d4:     	ldr	x8, [x21, #0x8]
100e1a9d8:     	ldr	x8, [x8, #0x30]
100e1a9dc:     	mov	x0, x21
100e1a9e0:     	blr	x8
100e1a9e4:     	adrp	x22, 0x102622000 <__MergedGlobals.111+0x168>
100e1a9e8:     	add	x22, x22, #0x860
100e1a9ec:     	ldr	x1, [x22]
100e1a9f0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e1a9f4:     	ldr	x2, [x8, #0xdd0]
100e1a9f8:     	mov	x0, x20
100e1a9fc:     	mov	w3, #0x18               ; =24
100e1aa00:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e1aa04:     	mov	x21, x0
100e1aa08:     	str	x0, [x22, #0x48]
100e1aa0c:     	ldr	x9, [x20, #0x38]
100e1aa10:     	add	x10, x21, #0x58
100e1aa14:     	ldr	x8, [x9, #0x8]
100e1aa18:     	str	x8, [x21, #0x88]
100e1aa1c:     	str	x10, [x9, #0x8]
100e1aa20:     	cbz	x8, 0x100e1aa6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x100>
100e1aa24:     	ldrb	w9, [x8, #0x45]
100e1aa28:     	cmp	w9, #0x1
100e1aa2c:     	b.eq	0x100e1aa4c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xe0>
100e1aa30:     	ldr	x9, [x8, #0x38]
100e1aa34:     	ldr	x10, [x8, #0x20]
100e1aa38:     	ldrsw	x11, [x10, #0xa8]
100e1aa3c:     	add	x10, x10, x11, lsl #1
100e1aa40:     	add	x10, x10, #0xb8
100e1aa44:     	cmp	x9, x10
100e1aa48:     	b.lo	0x100e1aa6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x100>
100e1aa4c:     	ldr	x9, [x21, #0x80]
100e1aa50:     	cbz	x9, 0x100e1aa6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x100>
100e1aa54:     	ldr	x8, [x8, #0x28]
100e1aa58:     	str	x8, [x9, #0x10]
100e1aa5c:     	cbz	x8, 0x100e1aa6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x100>
100e1aa60:     	ldr	x9, [x8]
100e1aa64:     	add	x9, x9, #0x1
100e1aa68:     	str	x9, [x8]
100e1aa6c:     	str	wzr, [x21, #0x40]
100e1aa70:     	ldr	x8, [x21]
100e1aa74:     	add	x8, x8, #0x1
100e1aa78:     	str	x8, [x21]
100e1aa7c:     	mov	w8, #0x41               ; =65
100e1aa80:     	str	w8, [x21, #0x28]
100e1aa84:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1aa88:     	ldr	x2, [x8, #0x9e0]
100e1aa8c:     	mov	x0, x20
100e1aa90:     	mov	x1, x19
100e1aa94:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e1aa98:     	cbnz	x0, 0x100e1ad28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x3bc>
100e1aa9c:     	mov	x23, #0x0               ; =0
100e1aaa0:     	mov	x22, #0x0               ; =0
100e1aaa4:     	ldr	q0, [x20, #0x60]
100e1aaa8:     	str	q0, [sp, #0x60]
100e1aaac:     	ldr	x8, [x20, #0x70]
100e1aab0:     	str	x8, [sp, #0x70]
100e1aab4:     	stp	xzr, xzr, [x20, #0x68]
100e1aab8:     	str	xzr, [x20, #0x60]
100e1aabc:     	mov	w1, #0x41               ; =65
100e1aac0:     	ldr	x24, [sp, #0x70]
100e1aac4:     	cbz	x24, 0x100e1aaf8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x18c>
100e1aac8:     	ldr	x8, [x24, #0x18]
100e1aacc:     	cmp	x8, x21
100e1aad0:     	b.eq	0x100e1ab34 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x1c8>
100e1aad4:     	mov	x0, x21
100e1aad8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1aadc:     	str	x24, [x0, #0x10]
100e1aae0:     	ldr	x8, [x24]
100e1aae4:     	add	x8, x8, #0x1
100e1aae8:     	str	x8, [x24]
100e1aaec:     	ldr	x8, [sp, #0x70]
100e1aaf0:     	cbnz	x8, 0x100e1ab08 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x19c>
100e1aaf4:     	b	0x100e1ab30 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x1c4>
100e1aaf8:     	mov	x0, x21
100e1aafc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1ab00:     	ldr	x8, [sp, #0x70]
100e1ab04:     	cbz	x8, 0x100e1ab30 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x1c4>
100e1ab08:     	ldr	x9, [x8]
100e1ab0c:     	subs	x9, x9, #0x1
100e1ab10:     	str	x9, [x8]
100e1ab14:     	b.ne	0x100e1ab30 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x1c4>
100e1ab18:     	ldr	x9, [x8, #0x8]
100e1ab1c:     	ldr	x9, [x9, #0x30]
100e1ab20:     	mov	x24, x0
100e1ab24:     	mov	x0, x8
100e1ab28:     	blr	x9
100e1ab2c:     	mov	x0, x24
100e1ab30:     	str	x0, [sp, #0x70]
100e1ab34:     	stp	x22, x23, [sp, #0x8]
100e1ab38:     	str	x19, [sp]
100e1ab3c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e1ab40:     	add	x1, x1, #0x97d
100e1ab44:     	mov	x0, x21
100e1ab48:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e1ab4c:     	ldr	x0, [x27, #0x8a8]
100e1ab50:     	cmp	x21, x0
100e1ab54:     	b.ne	0x100e1ab78 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x20c>
100e1ab58:     	ldr	x8, [x0]
100e1ab5c:     	subs	x8, x8, #0x1
100e1ab60:     	str	x8, [x0]
100e1ab64:     	b.ne	0x100e1ab74 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x208>
100e1ab68:     	ldr	x8, [x0, #0x8]
100e1ab6c:     	ldr	x8, [x8, #0x30]
100e1ab70:     	blr	x8
100e1ab74:     	str	xzr, [x27, #0x8a8]
100e1ab78:     	ldr	x8, [x20, #0x38]
100e1ab7c:     	ldr	x9, [x8, #0x8]
100e1ab80:     	ldp	x21, x9, [x9, #0x28]
100e1ab84:     	str	x9, [x8, #0x8]
100e1ab88:     	mov	w8, #-0x1               ; =-1
100e1ab8c:     	str	w8, [x21, #0x40]
100e1ab90:     	ldr	x0, [x21, #0x10]
100e1ab94:     	cbz	x0, 0x100e1abac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x240>
100e1ab98:     	str	xzr, [x21, #0x10]
100e1ab9c:     	ldr	x8, [x0]
100e1aba0:     	subs	x8, x8, #0x1
100e1aba4:     	str	x8, [x0]
100e1aba8:     	b.eq	0x100e1ad08 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x39c>
100e1abac:     	ldr	x8, [x21]
100e1abb0:     	subs	x8, x8, #0x1
100e1abb4:     	str	x8, [x21]
100e1abb8:     	b.ne	0x100e1abcc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x260>
100e1abbc:     	ldr	x8, [x21, #0x8]
100e1abc0:     	ldr	x8, [x8, #0x30]
100e1abc4:     	mov	x0, x21
100e1abc8:     	blr	x8
100e1abcc:     	str	xzr, [x21, #0x88]
100e1abd0:     	ldr	q0, [sp, #0x60]
100e1abd4:     	str	q0, [sp, #0x20]
100e1abd8:     	ldr	x8, [sp, #0x70]
100e1abdc:     	str	x8, [sp, #0x30]
100e1abe0:     	stp	xzr, xzr, [sp, #0x60]
100e1abe4:     	str	xzr, [sp, #0x70]
100e1abe8:     	cbz	x22, 0x100e1ac0c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x2a0>
100e1abec:     	ldr	x8, [x22]
100e1abf0:     	subs	x8, x8, #0x1
100e1abf4:     	str	x8, [x22]
100e1abf8:     	b.ne	0x100e1ac0c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x2a0>
100e1abfc:     	ldr	x8, [x22, #0x8]
100e1ac00:     	ldr	x8, [x8, #0x30]
100e1ac04:     	mov	x0, x22
100e1ac08:     	blr	x8
100e1ac0c:     	cbz	x23, 0x100e1ac30 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x2c4>
100e1ac10:     	ldr	x8, [x23]
100e1ac14:     	subs	x8, x8, #0x1
100e1ac18:     	str	x8, [x23]
100e1ac1c:     	b.ne	0x100e1ac30 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x2c4>
100e1ac20:     	ldr	x8, [x23, #0x8]
100e1ac24:     	ldr	x8, [x8, #0x30]
100e1ac28:     	mov	x0, x23
100e1ac2c:     	blr	x8
100e1ac30:     	ldr	q0, [sp, #0x20]
100e1ac34:     	str	q0, [sp, #0x60]
100e1ac38:     	ldr	x8, [sp, #0x30]
100e1ac3c:     	str	x8, [sp, #0x70]
100e1ac40:     	ldr	x8, [x19]
100e1ac44:     	subs	x8, x8, #0x1
100e1ac48:     	str	x8, [x19]
100e1ac4c:     	b.ne	0x100e1ac60 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x2f4>
100e1ac50:     	ldr	x8, [x19, #0x8]
100e1ac54:     	ldr	x8, [x8, #0x30]
100e1ac58:     	mov	x0, x19
100e1ac5c:     	blr	x8
100e1ac60:     	ldr	x8, [sp, #0x70]
100e1ac64:     	ldp	x0, x21, [x20, #0x60]
100e1ac68:     	ldr	x19, [x20, #0x70]
100e1ac6c:     	ldr	q0, [sp, #0x60]
100e1ac70:     	str	q0, [x20, #0x60]
100e1ac74:     	str	x8, [x20, #0x70]
100e1ac78:     	cbz	x0, 0x100e1ac98 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x32c>
100e1ac7c:     	ldr	x8, [x0]
100e1ac80:     	subs	x8, x8, #0x1
100e1ac84:     	str	x8, [x0]
100e1ac88:     	b.ne	0x100e1ac98 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x32c>
100e1ac8c:     	ldr	x8, [x0, #0x8]
100e1ac90:     	ldr	x8, [x8, #0x30]
100e1ac94:     	blr	x8
100e1ac98:     	cbz	x21, 0x100e1acbc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x350>
100e1ac9c:     	ldr	x8, [x21]
100e1aca0:     	subs	x8, x8, #0x1
100e1aca4:     	str	x8, [x21]
100e1aca8:     	b.ne	0x100e1acbc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x350>
100e1acac:     	ldr	x8, [x21, #0x8]
100e1acb0:     	ldr	x8, [x8, #0x30]
100e1acb4:     	mov	x0, x21
100e1acb8:     	blr	x8
100e1acbc:     	cbz	x19, 0x100e1ace0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x374>
100e1acc0:     	ldr	x8, [x19]
100e1acc4:     	subs	x8, x8, #0x1
100e1acc8:     	str	x8, [x19]
100e1accc:     	b.ne	0x100e1ace0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x374>
100e1acd0:     	ldr	x8, [x19, #0x8]
100e1acd4:     	ldr	x8, [x8, #0x30]
100e1acd8:     	mov	x0, x19
100e1acdc:     	blr	x8
100e1ace0:     	mov	x23, #0x0               ; =0
100e1ace4:     	mov	x0, x23
100e1ace8:     	ldp	x29, x30, [sp, #0xd0]
100e1acec:     	ldp	x20, x19, [sp, #0xc0]
100e1acf0:     	ldp	x22, x21, [sp, #0xb0]
100e1acf4:     	ldp	x24, x23, [sp, #0xa0]
100e1acf8:     	ldp	x26, x25, [sp, #0x90]
100e1acfc:     	ldp	x28, x27, [sp, #0x80]
100e1ad00:     	add	sp, sp, #0xe0
100e1ad04:     	ret
100e1ad08:     	ldr	x8, [x0, #0x8]
100e1ad0c:     	ldr	x8, [x8, #0x30]
100e1ad10:     	blr	x8
100e1ad14:     	ldr	x8, [x21]
100e1ad18:     	subs	x8, x8, #0x1
100e1ad1c:     	str	x8, [x21]
100e1ad20:     	b.ne	0x100e1abcc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x260>
100e1ad24:     	b	0x100e1abbc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x250>
100e1ad28:     	mov	x22, x0
100e1ad2c:     	bl	0x1024c2008 <_MAKE_ITERATOR>
100e1ad30:     	mov	x24, x0
100e1ad34:     	ldr	x8, [x22]
100e1ad38:     	subs	x8, x8, #0x1
100e1ad3c:     	str	x8, [x22]
100e1ad40:     	b.ne	0x100e1ad54 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x3e8>
100e1ad44:     	ldr	x8, [x22, #0x8]
100e1ad48:     	ldr	x8, [x8, #0x30]
100e1ad4c:     	mov	x0, x22
100e1ad50:     	blr	x8
100e1ad54:     	cbz	x24, 0x100e1b0f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x78c>
100e1ad58:     	mov	x25, #0x0               ; =0
100e1ad5c:     	mov	x26, #0x0               ; =0
100e1ad60:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1ad64:     	ldr	x28, [x28, #0x3a0]
100e1ad68:     	b	0x100e1ad7c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x410>
100e1ad6c:     	ldr	x1, [x20, #0x90]
100e1ad70:     	mov	x25, x23
100e1ad74:     	mov	x26, x22
100e1ad78:     	cbnz	x1, 0x100e1b3ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xa40>
100e1ad7c:     	ldr	x8, [x24, #0x8]
100e1ad80:     	ldr	x8, [x8, #0xe0]
100e1ad84:     	cbz	x8, 0x100e1b2c0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x954>
100e1ad88:     	mov	x0, x24
100e1ad8c:     	blr	x8
100e1ad90:     	cbz	x0, 0x100e1b2d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x964>
100e1ad94:     	mov	x22, x0
100e1ad98:     	cbz	x26, 0x100e1ade4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x478>
100e1ad9c:     	ldr	x8, [x26]
100e1ada0:     	subs	x8, x8, #0x1
100e1ada4:     	str	x8, [x26]
100e1ada8:     	b.ne	0x100e1adbc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x450>
100e1adac:     	ldr	x8, [x26, #0x8]
100e1adb0:     	ldr	x8, [x8, #0x30]
100e1adb4:     	mov	x0, x26
100e1adb8:     	blr	x8
100e1adbc:     	ldr	x8, [x22]
100e1adc0:     	add	x8, x8, #0x1
100e1adc4:     	str	x8, [x22]
100e1adc8:     	ldr	x8, [x26]
100e1adcc:     	subs	x8, x8, #0x1
100e1add0:     	str	x8, [x26]
100e1add4:     	b.eq	0x100e1adfc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x490>
100e1add8:     	cmp	x22, x28
100e1addc:     	b.ne	0x100e1ae14 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x4a8>
100e1ade0:     	b	0x100e1aea0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x534>
100e1ade4:     	ldr	x8, [x22]
100e1ade8:     	add	x8, x8, #0x1
100e1adec:     	str	x8, [x22]
100e1adf0:     	cmp	x22, x28
100e1adf4:     	b.ne	0x100e1ae14 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x4a8>
100e1adf8:     	b	0x100e1aea0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x534>
100e1adfc:     	ldr	x8, [x26, #0x8]
100e1ae00:     	ldr	x8, [x8, #0x30]
100e1ae04:     	mov	x0, x26
100e1ae08:     	blr	x8
100e1ae0c:     	cmp	x22, x28
100e1ae10:     	b.eq	0x100e1aea0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x534>
100e1ae14:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1ae18:     	ldr	x8, [x8, #0x380]
100e1ae1c:     	cmp	x22, x8
100e1ae20:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1ae24:     	ldr	x8, [x8, #0x388]
100e1ae28:     	ccmp	x22, x8, #0x4, ne
100e1ae2c:     	b.eq	0x100e1aec0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x554>
100e1ae30:     	ldr	x8, [x22, #0x8]
100e1ae34:     	ldr	x9, [x8, #0x60]
100e1ae38:     	cbz	x9, 0x100e1ae5c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x4f0>
100e1ae3c:     	ldr	x9, [x9, #0x48]
100e1ae40:     	cbz	x9, 0x100e1ae5c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x4f0>
100e1ae44:     	mov	x0, x22
100e1ae48:     	blr	x9
100e1ae4c:     	sxtw	x0, w0
100e1ae50:     	cmp	x0, #0x0
100e1ae54:     	b.gt	0x100e1aea0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x534>
100e1ae58:     	b	0x100e1aebc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x550>
100e1ae5c:     	ldr	x9, [x8, #0x70]
100e1ae60:     	cbz	x9, 0x100e1ae80 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x514>
100e1ae64:     	ldr	x9, [x9]
100e1ae68:     	cbz	x9, 0x100e1ae80 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x514>
100e1ae6c:     	mov	x0, x22
100e1ae70:     	blr	x9
100e1ae74:     	cmp	x0, #0x0
100e1ae78:     	b.gt	0x100e1aea0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x534>
100e1ae7c:     	b	0x100e1aebc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x550>
100e1ae80:     	ldr	x8, [x8, #0x68]
100e1ae84:     	cbz	x8, 0x100e1aea0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x534>
100e1ae88:     	ldr	x8, [x8]
100e1ae8c:     	cbz	x8, 0x100e1aea0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x534>
100e1ae90:     	mov	x0, x22
100e1ae94:     	blr	x8
100e1ae98:     	cmp	x0, #0x0
100e1ae9c:     	b.le	0x100e1aebc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x550>
100e1aea0:     	mov	x0, x20
100e1aea4:     	mov	x1, x22
100e1aea8:     	bl	0x10256cb54 <_OS_PATH_ABSPATH>
100e1aeac:     	mov	x23, x0
100e1aeb0:     	cbz	x0, 0x100e1b11c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x7b0>
100e1aeb4:     	cbnz	x25, 0x100e1aedc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x570>
100e1aeb8:     	b	0x100e1aeec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x580>
100e1aebc:     	cbnz	x0, 0x100e1b11c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x7b0>
100e1aec0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e1aec4:     	add	x8, x8, #0xf78
100e1aec8:     	ldr	x23, [x8, #0x48]
100e1aecc:     	ldr	x8, [x23]
100e1aed0:     	add	x8, x8, #0x1
100e1aed4:     	str	x8, [x23]
100e1aed8:     	cbz	x25, 0x100e1aeec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x580>
100e1aedc:     	ldr	x8, [x25]
100e1aee0:     	subs	x8, x8, #0x1
100e1aee4:     	str	x8, [x25]
100e1aee8:     	b.eq	0x100e1af3c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x5d0>
100e1aeec:     	cmp	x23, x28
100e1aef0:     	b.eq	0x100e1af9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x630>
100e1aef4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1aef8:     	ldr	x8, [x8, #0x380]
100e1aefc:     	cmp	x23, x8
100e1af00:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1af04:     	ldr	x8, [x8, #0x388]
100e1af08:     	ccmp	x23, x8, #0x4, ne
100e1af0c:     	b.eq	0x100e1b074 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x708>
100e1af10:     	ldr	x8, [x23, #0x8]
100e1af14:     	ldr	x9, [x8, #0x60]
100e1af18:     	cbz	x9, 0x100e1af58 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x5ec>
100e1af1c:     	ldr	x9, [x9, #0x48]
100e1af20:     	cbz	x9, 0x100e1af58 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x5ec>
100e1af24:     	mov	x0, x23
100e1af28:     	blr	x9
100e1af2c:     	sxtw	x0, w0
100e1af30:     	cmp	x0, #0x0
100e1af34:     	b.gt	0x100e1af9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x630>
100e1af38:     	b	0x100e1b018 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x6ac>
100e1af3c:     	ldr	x8, [x25, #0x8]
100e1af40:     	ldr	x8, [x8, #0x30]
100e1af44:     	mov	x0, x25
100e1af48:     	blr	x8
100e1af4c:     	cmp	x23, x28
100e1af50:     	b.ne	0x100e1aef4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x588>
100e1af54:     	b	0x100e1af9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x630>
100e1af58:     	ldr	x9, [x8, #0x70]
100e1af5c:     	cbz	x9, 0x100e1af7c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x610>
100e1af60:     	ldr	x9, [x9]
100e1af64:     	cbz	x9, 0x100e1af7c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x610>
100e1af68:     	mov	x0, x23
100e1af6c:     	blr	x9
100e1af70:     	cmp	x0, #0x0
100e1af74:     	b.gt	0x100e1af9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x630>
100e1af78:     	b	0x100e1b018 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x6ac>
100e1af7c:     	ldr	x8, [x8, #0x68]
100e1af80:     	cbz	x8, 0x100e1af9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x630>
100e1af84:     	ldr	x8, [x8]
100e1af88:     	cbz	x8, 0x100e1af9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x630>
100e1af8c:     	mov	x0, x23
100e1af90:     	blr	x8
100e1af94:     	cmp	x0, #0x0
100e1af98:     	b.le	0x100e1b018 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x6ac>
100e1af9c:     	mov	x0, x20
100e1afa0:     	mov	x1, x23
100e1afa4:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100e1afa8:     	cbz	x0, 0x100e1b140 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x7d4>
100e1afac:     	cmp	x0, x28
100e1afb0:     	b.eq	0x100e1b050 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x6e4>
100e1afb4:     	mov	w25, #0x1               ; =1
100e1afb8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1afbc:     	ldr	x8, [x8, #0x380]
100e1afc0:     	cmp	x0, x8
100e1afc4:     	b.eq	0x100e1b054 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x6e8>
100e1afc8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1afcc:     	ldr	x8, [x8, #0x388]
100e1afd0:     	cmp	x0, x8
100e1afd4:     	b.eq	0x100e1b054 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x6e8>
100e1afd8:     	ldr	x8, [x0, #0x8]
100e1afdc:     	ldr	x9, [x8, #0x60]
100e1afe0:     	cbz	x9, 0x100e1affc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x690>
100e1afe4:     	ldr	x9, [x9, #0x48]
100e1afe8:     	cbz	x9, 0x100e1affc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x690>
100e1afec:     	mov	x26, x0
100e1aff0:     	blr	x9
100e1aff4:     	sxtw	x8, w0
100e1aff8:     	b	0x100e1b03c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x6d0>
100e1affc:     	ldr	x9, [x8, #0x70]
100e1b000:     	cbz	x9, 0x100e1b020 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x6b4>
100e1b004:     	ldr	x9, [x9]
100e1b008:     	cbz	x9, 0x100e1b020 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x6b4>
100e1b00c:     	mov	x26, x0
100e1b010:     	blr	x9
100e1b014:     	b	0x100e1b038 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x6cc>
100e1b018:     	cbz	x0, 0x100e1b074 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x708>
100e1b01c:     	b	0x100e1b140 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x7d4>
100e1b020:     	ldr	x8, [x8, #0x68]
100e1b024:     	cbz	x8, 0x100e1b050 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x6e4>
100e1b028:     	ldr	x8, [x8]
100e1b02c:     	cbz	x8, 0x100e1b050 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x6e4>
100e1b030:     	mov	x26, x0
100e1b034:     	blr	x8
100e1b038:     	mov	x8, x0
100e1b03c:     	cmp	x8, #0x0
100e1b040:     	b.le	0x100e1b0c0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x754>
100e1b044:     	mov	w25, #0x0               ; =0
100e1b048:     	mov	x0, x26
100e1b04c:     	b	0x100e1b054 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x6e8>
100e1b050:     	mov	w25, #0x0               ; =0
100e1b054:     	ldr	x8, [x0]
100e1b058:     	subs	x8, x8, #0x1
100e1b05c:     	str	x8, [x0]
100e1b060:     	b.ne	0x100e1b070 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x704>
100e1b064:     	ldr	x8, [x0, #0x8]
100e1b068:     	ldr	x8, [x8, #0x30]
100e1b06c:     	blr	x8
100e1b070:     	tbz	w25, #0x0, 0x100e1b160 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x7f4>
100e1b074:     	ldr	x25, [x20, #0x10]
100e1b078:     	ldr	x8, [x25, #0x28]
100e1b07c:     	add	x8, x8, #0x160
100e1b080:     	ldar	w8, [x8]
100e1b084:     	cbnz	w8, 0x100e1b094 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x728>
100e1b088:     	add	x8, x25, #0x78
100e1b08c:     	ldar	w8, [x8]
100e1b090:     	cbz	w8, 0x100e1b0a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x738>
100e1b094:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100e1b098:     	tbz	w0, #0x1f, 0x100e1b0a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x738>
100e1b09c:     	ldur	x8, [x20, #0x60]
100e1b0a0:     	cbnz	x8, 0x100e1b3bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xa50>
100e1b0a4:     	add	x8, x25, #0x68
100e1b0a8:     	ldar	w8, [x8]
100e1b0ac:     	cbz	w8, 0x100e1ad6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x400>
100e1b0b0:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100e1b0b4:     	mov	x0, x20
100e1b0b8:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100e1b0bc:     	b	0x100e1ad6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x400>
100e1b0c0:     	mov	x0, x26
100e1b0c4:     	cbz	x8, 0x100e1b054 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x6e8>
100e1b0c8:     	ldr	q0, [x20, #0x60]
100e1b0cc:     	str	q0, [sp, #0x60]
100e1b0d0:     	ldr	x8, [x20, #0x70]
100e1b0d4:     	str	x8, [sp, #0x70]
100e1b0d8:     	stp	xzr, xzr, [x20, #0x68]
100e1b0dc:     	stur	xzr, [x20, #0x60]
100e1b0e0:     	ldr	x8, [x0]
100e1b0e4:     	subs	x8, x8, #0x1
100e1b0e8:     	str	x8, [x0]
100e1b0ec:     	b.eq	0x100e1b2ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x940>
100e1b0f0:     	mov	w1, #0x43               ; =67
100e1b0f4:     	b	0x100e1b3d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xa68>
100e1b0f8:     	mov	x23, #0x0               ; =0
100e1b0fc:     	mov	x22, #0x0               ; =0
100e1b100:     	ldr	q0, [x20, #0x60]
100e1b104:     	str	q0, [sp, #0x60]
100e1b108:     	ldr	x8, [x20, #0x70]
100e1b10c:     	str	x8, [sp, #0x70]
100e1b110:     	stp	xzr, xzr, [x20, #0x68]
100e1b114:     	stur	xzr, [x20, #0x60]
100e1b118:     	b	0x100e1aabc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x150>
100e1b11c:     	ldr	q0, [x20, #0x60]
100e1b120:     	str	q0, [sp, #0x60]
100e1b124:     	ldr	x8, [x20, #0x70]
100e1b128:     	str	x8, [sp, #0x70]
100e1b12c:     	stp	xzr, xzr, [x20, #0x68]
100e1b130:     	stur	xzr, [x20, #0x60]
100e1b134:     	mov	w1, #0x42               ; =66
100e1b138:     	mov	x23, x25
100e1b13c:     	b	0x100e1b3d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xa68>
100e1b140:     	ldr	q0, [x20, #0x60]
100e1b144:     	str	q0, [sp, #0x60]
100e1b148:     	ldr	x8, [x20, #0x70]
100e1b14c:     	str	x8, [sp, #0x70]
100e1b150:     	stp	xzr, xzr, [x20, #0x68]
100e1b154:     	stur	xzr, [x20, #0x60]
100e1b158:     	mov	w1, #0x43               ; =67
100e1b15c:     	b	0x100e1b3d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xa68>
100e1b160:     	ldr	x8, [x23]
100e1b164:     	add	x8, x8, #0x1
100e1b168:     	str	x8, [x23]
100e1b16c:     	ldr	x8, [x22]
100e1b170:     	subs	x8, x8, #0x1
100e1b174:     	str	x8, [x22]
100e1b178:     	b.ne	0x100e1b18c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x820>
100e1b17c:     	ldr	x8, [x22, #0x8]
100e1b180:     	ldr	x8, [x8, #0x30]
100e1b184:     	mov	x0, x22
100e1b188:     	blr	x8
100e1b18c:     	ldr	x8, [x24]
100e1b190:     	subs	x8, x8, #0x1
100e1b194:     	str	x8, [x24]
100e1b198:     	b.ne	0x100e1b1ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x840>
100e1b19c:     	ldr	x8, [x24, #0x8]
100e1b1a0:     	ldr	x8, [x8, #0x30]
100e1b1a4:     	mov	x0, x24
100e1b1a8:     	blr	x8
100e1b1ac:     	ldr	x8, [x20, #0x38]
100e1b1b0:     	ldr	x9, [x8, #0x8]
100e1b1b4:     	ldp	x20, x9, [x9, #0x28]
100e1b1b8:     	str	x9, [x8, #0x8]
100e1b1bc:     	mov	w8, #-0x1               ; =-1
100e1b1c0:     	str	w8, [x20, #0x40]
100e1b1c4:     	ldr	x0, [x20, #0x10]
100e1b1c8:     	cbz	x0, 0x100e1b1ec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x880>
100e1b1cc:     	str	xzr, [x20, #0x10]
100e1b1d0:     	ldr	x8, [x0]
100e1b1d4:     	subs	x8, x8, #0x1
100e1b1d8:     	str	x8, [x0]
100e1b1dc:     	b.ne	0x100e1b1ec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x880>
100e1b1e0:     	ldr	x8, [x0, #0x8]
100e1b1e4:     	ldr	x8, [x8, #0x30]
100e1b1e8:     	blr	x8
100e1b1ec:     	ldr	x8, [x20]
100e1b1f0:     	subs	x8, x8, #0x1
100e1b1f4:     	str	x8, [x20]
100e1b1f8:     	b.eq	0x100e1b234 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x8c8>
100e1b1fc:     	str	xzr, [x20, #0x88]
100e1b200:     	ldr	x8, [x22]
100e1b204:     	subs	x8, x8, #0x1
100e1b208:     	str	x8, [x22]
100e1b20c:     	b.eq	0x100e1b258 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x8ec>
100e1b210:     	ldr	x8, [x23]
100e1b214:     	subs	x8, x8, #0x1
100e1b218:     	str	x8, [x23]
100e1b21c:     	b.eq	0x100e1b278 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x90c>
100e1b220:     	ldr	x8, [x19]
100e1b224:     	subs	x8, x8, #0x1
100e1b228:     	str	x8, [x19]
100e1b22c:     	b.ne	0x100e1ace4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x378>
100e1b230:     	b	0x100e1b298 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x92c>
100e1b234:     	ldr	x8, [x20, #0x8]
100e1b238:     	ldr	x8, [x8, #0x30]
100e1b23c:     	mov	x0, x20
100e1b240:     	blr	x8
100e1b244:     	str	xzr, [x20, #0x88]
100e1b248:     	ldr	x8, [x22]
100e1b24c:     	subs	x8, x8, #0x1
100e1b250:     	str	x8, [x22]
100e1b254:     	b.ne	0x100e1b210 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x8a4>
100e1b258:     	ldr	x8, [x22, #0x8]
100e1b25c:     	ldr	x8, [x8, #0x30]
100e1b260:     	mov	x0, x22
100e1b264:     	blr	x8
100e1b268:     	ldr	x8, [x23]
100e1b26c:     	subs	x8, x8, #0x1
100e1b270:     	str	x8, [x23]
100e1b274:     	b.ne	0x100e1b220 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x8b4>
100e1b278:     	ldr	x8, [x23, #0x8]
100e1b27c:     	ldr	x8, [x8, #0x30]
100e1b280:     	mov	x0, x23
100e1b284:     	blr	x8
100e1b288:     	ldr	x8, [x19]
100e1b28c:     	subs	x8, x8, #0x1
100e1b290:     	str	x8, [x19]
100e1b294:     	b.ne	0x100e1ace4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x378>
100e1b298:     	ldr	x8, [x19, #0x8]
100e1b29c:     	ldr	x8, [x8, #0x30]
100e1b2a0:     	mov	x0, x19
100e1b2a4:     	blr	x8
100e1b2a8:     	b	0x100e1ace4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x378>
100e1b2ac:     	ldr	x8, [x0, #0x8]
100e1b2b0:     	ldr	x8, [x8, #0x30]
100e1b2b4:     	blr	x8
100e1b2b8:     	mov	w1, #0x43               ; =67
100e1b2bc:     	b	0x100e1b3d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xa68>
100e1b2c0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e1b2c4:     	add	x0, x0, #0x9c7
100e1b2c8:     	mov	x1, x24
100e1b2cc:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e1b2d0:     	mov	x0, x20
100e1b2d4:     	bl	0x100e1b46c <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e1b2d8:     	tbz	w0, #0x0, 0x100e1b35c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x9f0>
100e1b2dc:     	cbz	x26, 0x100e1b300 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x994>
100e1b2e0:     	ldr	x8, [x26]
100e1b2e4:     	subs	x8, x8, #0x1
100e1b2e8:     	str	x8, [x26]
100e1b2ec:     	b.ne	0x100e1b300 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x994>
100e1b2f0:     	ldr	x8, [x26, #0x8]
100e1b2f4:     	ldr	x8, [x8, #0x30]
100e1b2f8:     	mov	x0, x26
100e1b2fc:     	blr	x8
100e1b300:     	ldr	x8, [x24]
100e1b304:     	subs	x8, x8, #0x1
100e1b308:     	str	x8, [x24]
100e1b30c:     	b.ne	0x100e1b320 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x9b4>
100e1b310:     	ldr	x8, [x24, #0x8]
100e1b314:     	ldr	x8, [x8, #0x30]
100e1b318:     	mov	x0, x24
100e1b31c:     	blr	x8
100e1b320:     	bl	0x100e1b584 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$StoryAssetLocalWorkerUnavailable>
100e1b324:     	cbz	x0, 0x100e1b454 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xae8>
100e1b328:     	mov	x1, x0
100e1b32c:     	mov	w8, #0x45               ; =69
100e1b330:     	str	w8, [x21, #0x28]
100e1b334:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1b338:     	ldr	x2, [x8, #0x9f0]
100e1b33c:     	mov	x0, x20
100e1b340:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e1b344:     	cbz	x0, 0x100e1b384 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xa18>
100e1b348:     	str	x0, [sp, #0x60]
100e1b34c:     	add	x1, sp, #0x60
100e1b350:     	mov	x0, x20
100e1b354:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e1b358:     	b	0x100e1b39c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xa30>
100e1b35c:     	ldr	q0, [x20, #0x60]
100e1b360:     	str	q0, [sp, #0x60]
100e1b364:     	ldr	x8, [x20, #0x70]
100e1b368:     	str	x8, [sp, #0x70]
100e1b36c:     	stp	xzr, xzr, [x20, #0x68]
100e1b370:     	stur	xzr, [x20, #0x60]
100e1b374:     	mov	w1, #0x41               ; =65
100e1b378:     	mov	x22, x26
100e1b37c:     	mov	x23, x25
100e1b380:     	b	0x100e1b3d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xa68>
100e1b384:     	ldr	q0, [x20, #0x60]
100e1b388:     	str	q0, [sp, #0x60]
100e1b38c:     	ldr	x8, [x20, #0x70]
100e1b390:     	str	x8, [sp, #0x70]
100e1b394:     	stp	xzr, xzr, [x20, #0x68]
100e1b398:     	stur	xzr, [x20, #0x60]
100e1b39c:     	mov	w1, #0x45               ; =69
100e1b3a0:     	mov	x23, x25
100e1b3a4:     	mov	x22, x26
100e1b3a8:     	b	0x100e1aac0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x154>
100e1b3ac:     	str	xzr, [x20, #0x90]
100e1b3b0:     	mov	x0, x20
100e1b3b4:     	bl	0x100e1b6a8 <_SET_CURRENT_EXCEPTION_TYPE0>
100e1b3b8:     	ldr	x8, [x20, #0x60]
100e1b3bc:     	str	x8, [sp, #0x60]
100e1b3c0:     	ldur	q0, [x20, #0x68]
100e1b3c4:     	stur	q0, [sp, #0x68]
100e1b3c8:     	stp	xzr, xzr, [x20, #0x60]
100e1b3cc:     	stur	xzr, [x20, #0x70]
100e1b3d0:     	mov	w1, #0x41               ; =65
100e1b3d4:     	ldr	q0, [sp, #0x60]
100e1b3d8:     	str	q0, [sp, #0x40]
100e1b3dc:     	ldr	x8, [sp, #0x70]
100e1b3e0:     	str	x8, [sp, #0x50]
100e1b3e4:     	stp	xzr, xzr, [sp, #0x68]
100e1b3e8:     	str	xzr, [sp, #0x60]
100e1b3ec:     	cbz	x22, 0x100e1b418 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xaac>
100e1b3f0:     	ldr	x8, [x22]
100e1b3f4:     	subs	x8, x8, #0x1
100e1b3f8:     	str	x8, [x22]
100e1b3fc:     	b.ne	0x100e1b418 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xaac>
100e1b400:     	ldr	x8, [x22, #0x8]
100e1b404:     	ldr	x8, [x8, #0x30]
100e1b408:     	mov	x0, x22
100e1b40c:     	mov	x25, x1
100e1b410:     	blr	x8
100e1b414:     	mov	x1, x25
100e1b418:     	ldr	x8, [x24]
100e1b41c:     	subs	x8, x8, #0x1
100e1b420:     	str	x8, [x24]
100e1b424:     	b.ne	0x100e1b440 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xad4>
100e1b428:     	ldr	x8, [x24, #0x8]
100e1b42c:     	ldr	x8, [x8, #0x30]
100e1b430:     	mov	x0, x24
100e1b434:     	mov	x24, x1
100e1b438:     	blr	x8
100e1b43c:     	mov	x1, x24
100e1b440:     	ldr	q0, [sp, #0x40]
100e1b444:     	str	q0, [sp, #0x60]
100e1b448:     	ldr	x8, [sp, #0x50]
100e1b44c:     	str	x8, [sp, #0x70]
100e1b450:     	b	0x100e1aac0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0x154>
100e1b454:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1b458:     	ldr	x2, [x8, #0x9e8]
100e1b45c:     	add	x1, sp, #0x60
100e1b460:     	mov	x0, x20
100e1b464:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e1b468:     	b	0x100e1b39c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__4_resolve_python+0xa30>

0000000100e1b758 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process>:
100e1b758:     	sub	sp, sp, #0x130
100e1b75c:     	stp	x28, x27, [sp, #0xd0]
100e1b760:     	stp	x26, x25, [sp, #0xe0]
100e1b764:     	stp	x24, x23, [sp, #0xf0]
100e1b768:     	stp	x22, x21, [sp, #0x100]
100e1b76c:     	stp	x20, x19, [sp, #0x110]
100e1b770:     	stp	x29, x30, [sp, #0x120]
100e1b774:     	add	x29, sp, #0x120
100e1b778:     	mov	x20, x0
100e1b77c:     	ldr	x19, [x2]
100e1b780:     	stp	xzr, xzr, [x29, #-0x70]
100e1b784:     	stur	xzr, [x29, #-0x60]
100e1b788:     	adrp	x26, 0x102622000 <__MergedGlobals.111+0x168>
100e1b78c:     	ldr	x22, [x26, #0x8b8]
100e1b790:     	cbz	x22, 0x100e1b7d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x78>
100e1b794:     	ldr	x8, [x22]
100e1b798:     	cmp	x8, #0x2
100e1b79c:     	b.lt	0x100e1b7ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x54>
100e1b7a0:     	sub	x8, x8, #0x1
100e1b7a4:     	str	x8, [x22]
100e1b7a8:     	b	0x100e1b7d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x78>
100e1b7ac:     	ldr	x9, [x22, #0x10]
100e1b7b0:     	cbz	x9, 0x100e1b7f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0xa0>
100e1b7b4:     	subs	x8, x8, #0x1
100e1b7b8:     	str	x8, [x22]
100e1b7bc:     	b.ne	0x100e1b7d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x78>
100e1b7c0:     	ldr	x8, [x22, #0x8]
100e1b7c4:     	ldr	x8, [x8, #0x30]
100e1b7c8:     	mov	x0, x22
100e1b7cc:     	blr	x8
100e1b7d0:     	adrp	x21, 0x102622000 <__MergedGlobals.111+0x168>
100e1b7d4:     	add	x21, x21, #0x848
100e1b7d8:     	ldr	x1, [x21]
100e1b7dc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e1b7e0:     	ldr	x2, [x8, #0xdd0]
100e1b7e4:     	mov	x0, x20
100e1b7e8:     	mov	w3, #0x10               ; =16
100e1b7ec:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e1b7f0:     	mov	x22, x0
100e1b7f4:     	str	x0, [x21, #0x70]
100e1b7f8:     	ldr	x9, [x20, #0x38]
100e1b7fc:     	add	x10, x22, #0x58
100e1b800:     	ldr	x8, [x9, #0x8]
100e1b804:     	str	x8, [x22, #0x88]
100e1b808:     	str	x10, [x9, #0x8]
100e1b80c:     	cbz	x8, 0x100e1b858 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x100>
100e1b810:     	ldrb	w9, [x8, #0x45]
100e1b814:     	cmp	w9, #0x1
100e1b818:     	b.eq	0x100e1b838 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0xe0>
100e1b81c:     	ldr	x9, [x8, #0x38]
100e1b820:     	ldr	x10, [x8, #0x20]
100e1b824:     	ldrsw	x11, [x10, #0xa8]
100e1b828:     	add	x10, x10, x11, lsl #1
100e1b82c:     	add	x10, x10, #0xb8
100e1b830:     	cmp	x9, x10
100e1b834:     	b.lo	0x100e1b858 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x100>
100e1b838:     	ldr	x9, [x22, #0x80]
100e1b83c:     	cbz	x9, 0x100e1b858 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x100>
100e1b840:     	ldr	x8, [x8, #0x28]
100e1b844:     	str	x8, [x9, #0x10]
100e1b848:     	cbz	x8, 0x100e1b858 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x100>
100e1b84c:     	ldr	x9, [x8]
100e1b850:     	add	x9, x9, #0x1
100e1b854:     	str	x9, [x8]
100e1b858:     	str	wzr, [x22, #0x40]
100e1b85c:     	ldr	x8, [x22]
100e1b860:     	add	x8, x8, #0x1
100e1b864:     	str	x8, [x22]
100e1b868:     	adrp	x23, 0x102622000 <__MergedGlobals.111+0x168>
100e1b86c:     	ldr	x2, [x23, #0x948]
100e1b870:     	mov	x0, x20
100e1b874:     	mov	x1, x19
100e1b878:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1b87c:     	mov	x21, x0
100e1b880:     	cbz	x0, 0x100e1b9a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x24c>
100e1b884:     	ldr	x2, [x23, #0x948]
100e1b888:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1b88c:     	ldr	x23, [x23, #0x388]
100e1b890:     	mov	x0, x20
100e1b894:     	mov	x1, x19
100e1b898:     	mov	x3, x23
100e1b89c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e1b8a0:     	tbz	w0, #0x0, 0x100e1b9f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x29c>
100e1b8a4:     	cmp	x21, x23
100e1b8a8:     	b.eq	0x100e1bc20 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x4c8>
100e1b8ac:     	mov	w8, #0x4f               ; =79
100e1b8b0:     	str	w8, [x22, #0x28]
100e1b8b4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1b8b8:     	ldr	x2, [x8, #0x9f8]
100e1b8bc:     	mov	x0, x20
100e1b8c0:     	mov	x1, x21
100e1b8c4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e1b8c8:     	cbz	x0, 0x100e1bc94 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x53c>
100e1b8cc:     	ldr	x8, [x0]
100e1b8d0:     	subs	x8, x8, #0x1
100e1b8d4:     	str	x8, [x0]
100e1b8d8:     	b.ne	0x100e1b8f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x198>
100e1b8dc:     	ldr	x8, [x0, #0x8]
100e1b8e0:     	ldr	x8, [x8, #0x30]
100e1b8e4:     	mov	x24, x0
100e1b8e8:     	blr	x8
100e1b8ec:     	mov	x0, x24
100e1b8f0:     	cmp	x0, x23
100e1b8f4:     	b.eq	0x100e1be08 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x6b0>
100e1b8f8:     	ldr	x8, [x20, #0x38]
100e1b8fc:     	ldr	x9, [x8, #0x8]
100e1b900:     	ldp	x20, x9, [x9, #0x28]
100e1b904:     	str	x9, [x8, #0x8]
100e1b908:     	mov	w8, #-0x1               ; =-1
100e1b90c:     	str	w8, [x20, #0x40]
100e1b910:     	ldr	x0, [x20, #0x10]
100e1b914:     	cbz	x0, 0x100e1b938 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x1e0>
100e1b918:     	str	xzr, [x20, #0x10]
100e1b91c:     	ldr	x8, [x0]
100e1b920:     	subs	x8, x8, #0x1
100e1b924:     	str	x8, [x0]
100e1b928:     	b.ne	0x100e1b938 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x1e0>
100e1b92c:     	ldr	x8, [x0, #0x8]
100e1b930:     	ldr	x8, [x8, #0x30]
100e1b934:     	blr	x8
100e1b938:     	ldr	x8, [x20]
100e1b93c:     	subs	x8, x8, #0x1
100e1b940:     	str	x8, [x20]
100e1b944:     	b.ne	0x100e1b958 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x200>
100e1b948:     	ldr	x8, [x20, #0x8]
100e1b94c:     	ldr	x8, [x8, #0x30]
100e1b950:     	mov	x0, x20
100e1b954:     	blr	x8
100e1b958:     	str	xzr, [x20, #0x88]
100e1b95c:     	ldr	x8, [x23]
100e1b960:     	add	x8, x8, #0x1
100e1b964:     	str	x8, [x23]
100e1b968:     	ldr	x8, [x21]
100e1b96c:     	subs	x8, x8, #0x1
100e1b970:     	str	x8, [x21]
100e1b974:     	b.ne	0x100e1b988 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x230>
100e1b978:     	ldr	x8, [x21, #0x8]
100e1b97c:     	ldr	x8, [x8, #0x30]
100e1b980:     	mov	x0, x21
100e1b984:     	blr	x8
100e1b988:     	ldr	x8, [x19]
100e1b98c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1b990:     	ldr	x0, [x0, #0x388]
100e1b994:     	subs	x8, x8, #0x1
100e1b998:     	str	x8, [x19]
100e1b99c:     	b.ne	0x100e1bbe0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x488>
100e1b9a0:     	b	0x100e1bbc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x470>
100e1b9a4:     	ldr	q0, [x20, #0x60]
100e1b9a8:     	stur	q0, [x29, #-0x70]
100e1b9ac:     	ldr	x23, [x20, #0x70]
100e1b9b0:     	stur	x23, [x29, #-0x60]
100e1b9b4:     	stp	xzr, xzr, [x20, #0x68]
100e1b9b8:     	str	xzr, [x20, #0x60]
100e1b9bc:     	mov	w1, #0x4a               ; =74
100e1b9c0:     	cbz	x23, 0x100e1ba14 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x2bc>
100e1b9c4:     	ldr	x8, [x23, #0x18]
100e1b9c8:     	cmp	x8, x22
100e1b9cc:     	b.eq	0x100e1ba50 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x2f8>
100e1b9d0:     	mov	x0, x22
100e1b9d4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1b9d8:     	str	x23, [x0, #0x10]
100e1b9dc:     	ldr	x8, [x23]
100e1b9e0:     	add	x8, x8, #0x1
100e1b9e4:     	str	x8, [x23]
100e1b9e8:     	ldur	x8, [x29, #-0x60]
100e1b9ec:     	cbnz	x8, 0x100e1ba24 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x2cc>
100e1b9f0:     	b	0x100e1ba4c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x2f4>
100e1b9f4:     	ldr	q0, [x20, #0x60]
100e1b9f8:     	stur	q0, [x29, #-0x70]
100e1b9fc:     	ldr	x23, [x20, #0x70]
100e1ba00:     	stur	x23, [x29, #-0x60]
100e1ba04:     	stp	xzr, xzr, [x20, #0x68]
100e1ba08:     	str	xzr, [x20, #0x60]
100e1ba0c:     	mov	w1, #0x4b               ; =75
100e1ba10:     	cbnz	x23, 0x100e1b9c4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x26c>
100e1ba14:     	mov	x0, x22
100e1ba18:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1ba1c:     	ldur	x8, [x29, #-0x60]
100e1ba20:     	cbz	x8, 0x100e1ba4c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x2f4>
100e1ba24:     	ldr	x9, [x8]
100e1ba28:     	subs	x9, x9, #0x1
100e1ba2c:     	str	x9, [x8]
100e1ba30:     	b.ne	0x100e1ba4c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x2f4>
100e1ba34:     	ldr	x9, [x8, #0x8]
100e1ba38:     	ldr	x9, [x9, #0x30]
100e1ba3c:     	mov	x23, x0
100e1ba40:     	mov	x0, x8
100e1ba44:     	blr	x9
100e1ba48:     	mov	x0, x23
100e1ba4c:     	stur	x0, [x29, #-0x60]
100e1ba50:     	stp	x19, x21, [sp]
100e1ba54:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e1ba58:     	add	x1, x1, #0x9e6
100e1ba5c:     	mov	x0, x22
100e1ba60:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e1ba64:     	ldr	x0, [x26, #0x8b8]
100e1ba68:     	cmp	x22, x0
100e1ba6c:     	b.ne	0x100e1ba90 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x338>
100e1ba70:     	ldr	x8, [x0]
100e1ba74:     	subs	x8, x8, #0x1
100e1ba78:     	str	x8, [x0]
100e1ba7c:     	b.ne	0x100e1ba8c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x334>
100e1ba80:     	ldr	x8, [x0, #0x8]
100e1ba84:     	ldr	x8, [x8, #0x30]
100e1ba88:     	blr	x8
100e1ba8c:     	str	xzr, [x26, #0x8b8]
100e1ba90:     	ldr	x8, [x20, #0x38]
100e1ba94:     	ldr	x9, [x8, #0x8]
100e1ba98:     	ldp	x22, x9, [x9, #0x28]
100e1ba9c:     	str	x9, [x8, #0x8]
100e1baa0:     	mov	w8, #-0x1               ; =-1
100e1baa4:     	str	w8, [x22, #0x40]
100e1baa8:     	ldr	x0, [x22, #0x10]
100e1baac:     	cbz	x0, 0x100e1bac4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x36c>
100e1bab0:     	str	xzr, [x22, #0x10]
100e1bab4:     	ldr	x8, [x0]
100e1bab8:     	subs	x8, x8, #0x1
100e1babc:     	str	x8, [x0]
100e1bac0:     	b.eq	0x100e1bc00 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x4a8>
100e1bac4:     	ldr	x8, [x22]
100e1bac8:     	subs	x8, x8, #0x1
100e1bacc:     	str	x8, [x22]
100e1bad0:     	b.ne	0x100e1bae4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x38c>
100e1bad4:     	ldr	x8, [x22, #0x8]
100e1bad8:     	ldr	x8, [x8, #0x30]
100e1badc:     	mov	x0, x22
100e1bae0:     	blr	x8
100e1bae4:     	str	xzr, [x22, #0x88]
100e1bae8:     	ldur	q0, [x29, #-0x70]
100e1baec:     	str	q0, [sp, #0x10]
100e1baf0:     	ldur	x8, [x29, #-0x60]
100e1baf4:     	str	x8, [sp, #0x20]
100e1baf8:     	stp	xzr, xzr, [x29, #-0x70]
100e1bafc:     	stur	xzr, [x29, #-0x60]
100e1bb00:     	cbz	x21, 0x100e1bb24 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x3cc>
100e1bb04:     	ldr	x8, [x21]
100e1bb08:     	subs	x8, x8, #0x1
100e1bb0c:     	str	x8, [x21]
100e1bb10:     	b.ne	0x100e1bb24 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x3cc>
100e1bb14:     	ldr	x8, [x21, #0x8]
100e1bb18:     	ldr	x8, [x8, #0x30]
100e1bb1c:     	mov	x0, x21
100e1bb20:     	blr	x8
100e1bb24:     	ldr	q0, [sp, #0x10]
100e1bb28:     	stur	q0, [x29, #-0x70]
100e1bb2c:     	ldr	x8, [sp, #0x20]
100e1bb30:     	stur	x8, [x29, #-0x60]
100e1bb34:     	ldr	x8, [x19]
100e1bb38:     	subs	x8, x8, #0x1
100e1bb3c:     	str	x8, [x19]
100e1bb40:     	b.ne	0x100e1bb54 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x3fc>
100e1bb44:     	ldr	x8, [x19, #0x8]
100e1bb48:     	ldr	x8, [x8, #0x30]
100e1bb4c:     	mov	x0, x19
100e1bb50:     	blr	x8
100e1bb54:     	ldur	x8, [x29, #-0x60]
100e1bb58:     	ldp	x0, x21, [x20, #0x60]
100e1bb5c:     	ldr	x19, [x20, #0x70]
100e1bb60:     	ldur	q0, [x29, #-0x70]
100e1bb64:     	str	q0, [x20, #0x60]
100e1bb68:     	str	x8, [x20, #0x70]
100e1bb6c:     	cbz	x0, 0x100e1bb8c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x434>
100e1bb70:     	ldr	x8, [x0]
100e1bb74:     	subs	x8, x8, #0x1
100e1bb78:     	str	x8, [x0]
100e1bb7c:     	b.ne	0x100e1bb8c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x434>
100e1bb80:     	ldr	x8, [x0, #0x8]
100e1bb84:     	ldr	x8, [x8, #0x30]
100e1bb88:     	blr	x8
100e1bb8c:     	cbz	x21, 0x100e1bbb0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x458>
100e1bb90:     	ldr	x8, [x21]
100e1bb94:     	subs	x8, x8, #0x1
100e1bb98:     	str	x8, [x21]
100e1bb9c:     	b.ne	0x100e1bbb0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x458>
100e1bba0:     	ldr	x8, [x21, #0x8]
100e1bba4:     	ldr	x8, [x8, #0x30]
100e1bba8:     	mov	x0, x21
100e1bbac:     	blr	x8
100e1bbb0:     	mov	x0, #0x0                ; =0
100e1bbb4:     	cbz	x19, 0x100e1bbe0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x488>
100e1bbb8:     	ldr	x8, [x19]
100e1bbbc:     	subs	x8, x8, #0x1
100e1bbc0:     	str	x8, [x19]
100e1bbc4:     	b.ne	0x100e1bbe0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x488>
100e1bbc8:     	ldr	x8, [x19, #0x8]
100e1bbcc:     	ldr	x8, [x8, #0x30]
100e1bbd0:     	mov	x20, x0
100e1bbd4:     	mov	x0, x19
100e1bbd8:     	blr	x8
100e1bbdc:     	mov	x0, x20
100e1bbe0:     	ldp	x29, x30, [sp, #0x120]
100e1bbe4:     	ldp	x20, x19, [sp, #0x110]
100e1bbe8:     	ldp	x22, x21, [sp, #0x100]
100e1bbec:     	ldp	x24, x23, [sp, #0xf0]
100e1bbf0:     	ldp	x26, x25, [sp, #0xe0]
100e1bbf4:     	ldp	x28, x27, [sp, #0xd0]
100e1bbf8:     	add	sp, sp, #0x130
100e1bbfc:     	ret
100e1bc00:     	ldr	x8, [x0, #0x8]
100e1bc04:     	ldr	x8, [x8, #0x30]
100e1bc08:     	blr	x8
100e1bc0c:     	ldr	x8, [x22]
100e1bc10:     	subs	x8, x8, #0x1
100e1bc14:     	str	x8, [x22]
100e1bc18:     	b.ne	0x100e1bae4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x38c>
100e1bc1c:     	b	0x100e1bad4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x37c>
100e1bc20:     	ldr	x8, [x23]
100e1bc24:     	add	x8, x8, #0x1
100e1bc28:     	str	x8, [x23]
100e1bc2c:     	ldr	x8, [x20, #0x38]
100e1bc30:     	ldr	x9, [x8, #0x8]
100e1bc34:     	ldp	x20, x9, [x9, #0x28]
100e1bc38:     	str	x9, [x8, #0x8]
100e1bc3c:     	mov	w8, #-0x1               ; =-1
100e1bc40:     	str	w8, [x20, #0x40]
100e1bc44:     	ldr	x0, [x20, #0x10]
100e1bc48:     	cbz	x0, 0x100e1bc6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x514>
100e1bc4c:     	str	xzr, [x20, #0x10]
100e1bc50:     	ldr	x8, [x0]
100e1bc54:     	subs	x8, x8, #0x1
100e1bc58:     	str	x8, [x0]
100e1bc5c:     	b.ne	0x100e1bc6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x514>
100e1bc60:     	ldr	x8, [x0, #0x8]
100e1bc64:     	ldr	x8, [x8, #0x30]
100e1bc68:     	blr	x8
100e1bc6c:     	ldr	x8, [x20]
100e1bc70:     	subs	x8, x8, #0x1
100e1bc74:     	str	x8, [x20]
100e1bc78:     	b.eq	0x100e1becc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x774>
100e1bc7c:     	str	xzr, [x20, #0x88]
100e1bc80:     	ldr	x8, [x21]
100e1bc84:     	subs	x8, x8, #0x1
100e1bc88:     	str	x8, [x21]
100e1bc8c:     	b.ne	0x100e1b988 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x230>
100e1bc90:     	b	0x100e1b978 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x220>
100e1bc94:     	mov	x8, x20
100e1bc98:     	ldr	x9, [x8, #0x60]!
100e1bc9c:     	stur	x9, [x29, #-0x70]
100e1bca0:     	mov	w1, #0x4f               ; =79
100e1bca4:     	ldp	x9, x10, [x20, #0x68]
100e1bca8:     	stp	xzr, xzr, [x8, #0x8]
100e1bcac:     	str	xzr, [x8]
100e1bcb0:     	str	x10, [sp, #0xa0]
100e1bcb4:     	stp	x9, xzr, [x29, #-0x68]
100e1bcb8:     	ldur	q0, [x29, #-0x70]
100e1bcbc:     	str	q0, [sp, #0x90]
100e1bcc0:     	stp	xzr, xzr, [x29, #-0x70]
100e1bcc4:     	ldr	x27, [x20, #0x140]
100e1bcc8:     	cbz	x27, 0x100e1bcd8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x580>
100e1bccc:     	ldr	x8, [x27]
100e1bcd0:     	add	x8, x8, #0x1
100e1bcd4:     	str	x8, [x27]
100e1bcd8:     	ldr	x24, [sp, #0xa0]
100e1bcdc:     	mov	x0, x22
100e1bce0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1bce4:     	cbz	x24, 0x100e1bd0c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x5b4>
100e1bce8:     	str	x24, [x0, #0x10]
100e1bcec:     	ldr	x8, [x24]
100e1bcf0:     	cbnz	x8, 0x100e1bd0c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x5b4>
100e1bcf4:     	ldr	x8, [x24, #0x8]
100e1bcf8:     	ldr	x8, [x8, #0x30]
100e1bcfc:     	mov	x25, x0
100e1bd00:     	mov	x0, x24
100e1bd04:     	blr	x8
100e1bd08:     	mov	x0, x25
100e1bd0c:     	str	x0, [sp, #0xa0]
100e1bd10:     	add	x1, sp, #0x90
100e1bd14:     	mov	x0, x20
100e1bd18:     	bl	0x100e1c170 <_PUBLISH_CURRENT_EXCEPTION>
100e1bd1c:     	ldr	x8, [x20, #0x140]
100e1bd20:     	ldr	x24, [x8, #0x8]
100e1bd24:     	bl	0x100e19588 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$subprocess>
100e1bd28:     	cbz	x0, 0x100e1c138 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x9e0>
100e1bd2c:     	mov	x1, x0
100e1bd30:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1bd34:     	ldr	x2, [x8, #0xa20]
100e1bd38:     	mov	x0, x20
100e1bd3c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1bd40:     	cbz	x0, 0x100e1bd8c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x634>
100e1bd44:     	mov	x25, x0
100e1bd48:     	mov	x0, x20
100e1bd4c:     	mov	x1, x24
100e1bd50:     	mov	x2, x25
100e1bd54:     	bl	0x100e1c2b0 <_EXCEPTION_MATCH_BOOL>
100e1bd58:     	ldr	x8, [x25]
100e1bd5c:     	subs	x8, x8, #0x1
100e1bd60:     	str	x8, [x25]
100e1bd64:     	b.ne	0x100e1bd80 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x628>
100e1bd68:     	ldr	x8, [x25, #0x8]
100e1bd6c:     	ldr	x8, [x8, #0x30]
100e1bd70:     	mov	x24, x0
100e1bd74:     	mov	x0, x25
100e1bd78:     	blr	x8
100e1bd7c:     	mov	x0, x24
100e1bd80:     	cbz	w0, 0x100e1bef4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x79c>
100e1bd84:     	cmn	w0, #0x1
100e1bd88:     	b.ne	0x100e1bf48 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x7f0>
100e1bd8c:     	ldr	q0, [x20, #0x60]
100e1bd90:     	stur	q0, [x29, #-0x70]
100e1bd94:     	ldr	x8, [x20, #0x70]
100e1bd98:     	stur	x8, [x29, #-0x60]
100e1bd9c:     	stp	xzr, xzr, [x20, #0x68]
100e1bda0:     	str	xzr, [x20, #0x60]
100e1bda4:     	mov	w1, #0x52               ; =82
100e1bda8:     	ldur	q0, [x29, #-0x70]
100e1bdac:     	str	q0, [sp, #0x30]
100e1bdb0:     	ldur	x8, [x29, #-0x60]
100e1bdb4:     	str	x8, [sp, #0x40]
100e1bdb8:     	stp	xzr, xzr, [x29, #-0x68]
100e1bdbc:     	stur	xzr, [x29, #-0x70]
100e1bdc0:     	ldr	x0, [x20, #0x140]
100e1bdc4:     	str	x27, [x20, #0x140]
100e1bdc8:     	cbz	x0, 0x100e1bdf0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x698>
100e1bdcc:     	ldr	x8, [x0]
100e1bdd0:     	subs	x8, x8, #0x1
100e1bdd4:     	str	x8, [x0]
100e1bdd8:     	b.ne	0x100e1bdf0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x698>
100e1bddc:     	ldr	x8, [x0, #0x8]
100e1bde0:     	ldr	x8, [x8, #0x30]
100e1bde4:     	mov	x23, x1
100e1bde8:     	blr	x8
100e1bdec:     	mov	x1, x23
100e1bdf0:     	ldr	q0, [sp, #0x30]
100e1bdf4:     	stur	q0, [x29, #-0x70]
100e1bdf8:     	ldr	x23, [sp, #0x40]
100e1bdfc:     	stur	x23, [x29, #-0x60]
100e1be00:     	cbnz	x23, 0x100e1b9c4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x26c>
100e1be04:     	b	0x100e1ba14 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x2bc>
100e1be08:     	mov	w8, #0x50               ; =80
100e1be0c:     	str	w8, [x22, #0x28]
100e1be10:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1be14:     	ldr	x2, [x8, #0xa00]
100e1be18:     	mov	x0, x20
100e1be1c:     	mov	x1, x21
100e1be20:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e1be24:     	cbz	x0, 0x100e1bfc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x870>
100e1be28:     	ldr	x8, [x0]
100e1be2c:     	subs	x8, x8, #0x1
100e1be30:     	str	x8, [x0]
100e1be34:     	b.ne	0x100e1be44 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x6ec>
100e1be38:     	ldr	x8, [x0, #0x8]
100e1be3c:     	ldr	x8, [x8, #0x30]
100e1be40:     	blr	x8
100e1be44:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1be48:     	ldr	x2, [x8, #0xa08]
100e1be4c:     	mov	x0, x20
100e1be50:     	mov	x1, x21
100e1be54:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1be58:     	cbz	x0, 0x100e1bfb4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x85c>
100e1be5c:     	mov	x24, x0
100e1be60:     	mov	w8, #0x51               ; =81
100e1be64:     	str	w8, [x22, #0x28]
100e1be68:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1be6c:     	add	x8, x8, #0xa10
100e1be70:     	ldp	x9, x3, [x8]
100e1be74:     	add	x2, x9, #0x18
100e1be78:     	mov	x0, x20
100e1be7c:     	mov	x1, x24
100e1be80:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100e1be84:     	ldr	x8, [x24]
100e1be88:     	subs	x8, x8, #0x1
100e1be8c:     	str	x8, [x24]
100e1be90:     	b.ne	0x100e1beac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x754>
100e1be94:     	ldr	x8, [x24, #0x8]
100e1be98:     	ldr	x8, [x8, #0x30]
100e1be9c:     	mov	x25, x0
100e1bea0:     	mov	x0, x24
100e1bea4:     	blr	x8
100e1bea8:     	mov	x0, x25
100e1beac:     	cbz	x0, 0x100e1bfb4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x85c>
100e1beb0:     	ldr	x8, [x0]
100e1beb4:     	subs	x8, x8, #0x1
100e1beb8:     	str	x8, [x0]
100e1bebc:     	b.ne	0x100e1b8f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x1a0>
100e1bec0:     	ldr	x8, [x0, #0x8]
100e1bec4:     	ldr	x8, [x8, #0x30]
100e1bec8:     	b	0x100e1bfac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x854>
100e1becc:     	ldr	x8, [x20, #0x8]
100e1bed0:     	ldr	x8, [x8, #0x30]
100e1bed4:     	mov	x0, x20
100e1bed8:     	blr	x8
100e1bedc:     	str	xzr, [x20, #0x88]
100e1bee0:     	ldr	x8, [x21]
100e1bee4:     	subs	x8, x8, #0x1
100e1bee8:     	str	x8, [x21]
100e1beec:     	b.ne	0x100e1b988 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x230>
100e1bef0:     	b	0x100e1b978 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x220>
100e1bef4:     	ldr	x8, [x20, #0x140]
100e1bef8:     	ldr	x1, [x8, #0x8]
100e1befc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1bf00:     	ldr	x8, [x8, #0xe0]
100e1bf04:     	ldr	x2, [x8]
100e1bf08:     	mov	x0, x20
100e1bf0c:     	bl	0x100e1c2b0 <_EXCEPTION_MATCH_BOOL>
100e1bf10:     	cbnz	w0, 0x100e1bf84 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x82c>
100e1bf14:     	sub	x1, x29, #0x70
100e1bf18:     	mov	x0, x20
100e1bf1c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e1bf20:     	tbz	w0, #0x0, 0x100e1c150 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x9f8>
100e1bf24:     	mov	w1, #0x0                ; =0
100e1bf28:     	ldur	x8, [x29, #-0x60]
100e1bf2c:     	cbz	x8, 0x100e1bda8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x650>
100e1bf30:     	ldr	x9, [x8, #0x18]
100e1bf34:     	cmp	x9, x22
100e1bf38:     	b.ne	0x100e1bda8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x650>
100e1bf3c:     	ldr	w8, [x8, #0x24]
100e1bf40:     	str	w8, [x22, #0x28]
100e1bf44:     	b	0x100e1bda8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x650>
100e1bf48:     	mov	w8, #0x54               ; =84
100e1bf4c:     	str	w8, [x22, #0x28]
100e1bf50:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1bf54:     	ldr	x2, [x8, #0xa28]
100e1bf58:     	mov	x0, x20
100e1bf5c:     	mov	x1, x21
100e1bf60:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e1bf64:     	cbz	x0, 0x100e1bfdc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x884>
100e1bf68:     	ldr	x8, [x0]
100e1bf6c:     	subs	x8, x8, #0x1
100e1bf70:     	str	x8, [x0]
100e1bf74:     	b.ne	0x100e1bf84 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x82c>
100e1bf78:     	ldr	x8, [x0, #0x8]
100e1bf7c:     	ldr	x8, [x8, #0x30]
100e1bf80:     	blr	x8
100e1bf84:     	ldr	x24, [x20, #0x140]
100e1bf88:     	str	x27, [x20, #0x140]
100e1bf8c:     	cbz	x24, 0x100e1b8f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x1a0>
100e1bf90:     	ldr	x8, [x24]
100e1bf94:     	subs	x8, x8, #0x1
100e1bf98:     	str	x8, [x24]
100e1bf9c:     	b.ne	0x100e1b8f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x1a0>
100e1bfa0:     	ldr	x8, [x24, #0x8]
100e1bfa4:     	ldr	x8, [x8, #0x30]
100e1bfa8:     	mov	x0, x24
100e1bfac:     	blr	x8
100e1bfb0:     	b	0x100e1b8f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x1a0>
100e1bfb4:     	mov	x8, x20
100e1bfb8:     	ldr	x9, [x8, #0x60]!
100e1bfbc:     	stur	x9, [x29, #-0x70]
100e1bfc0:     	mov	w1, #0x51               ; =81
100e1bfc4:     	b	0x100e1bca4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x54c>
100e1bfc8:     	mov	x8, x20
100e1bfcc:     	ldr	x9, [x8, #0x60]!
100e1bfd0:     	stur	x9, [x29, #-0x70]
100e1bfd4:     	mov	w1, #0x50               ; =80
100e1bfd8:     	b	0x100e1bca4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x54c>
100e1bfdc:     	ldr	q0, [x20, #0x60]
100e1bfe0:     	stur	q0, [x29, #-0x70]
100e1bfe4:     	ldr	x8, [x20, #0x70]
100e1bfe8:     	stp	xzr, xzr, [x20, #0x68]
100e1bfec:     	str	xzr, [x20, #0x60]
100e1bff0:     	str	x8, [sp, #0x80]
100e1bff4:     	ldur	q0, [x29, #-0x70]
100e1bff8:     	str	q0, [sp, #0x70]
100e1bffc:     	stp	xzr, xzr, [x29, #-0x68]
100e1c000:     	stur	xzr, [x29, #-0x70]
100e1c004:     	ldr	x24, [x20, #0x140]
100e1c008:     	cbz	x24, 0x100e1c018 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x8c0>
100e1c00c:     	ldr	x8, [x24]
100e1c010:     	add	x8, x8, #0x1
100e1c014:     	str	x8, [x24]
100e1c018:     	ldr	x25, [sp, #0x80]
100e1c01c:     	mov	x0, x22
100e1c020:     	mov	w1, #0x54               ; =84
100e1c024:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1c028:     	cbz	x25, 0x100e1c03c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x8e4>
100e1c02c:     	str	x25, [x0, #0x10]
100e1c030:     	ldr	x8, [x25]
100e1c034:     	add	x8, x8, #0x1
100e1c038:     	str	x8, [x25]
100e1c03c:     	ldr	x8, [sp, #0x80]
100e1c040:     	cbz	x8, 0x100e1c06c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x914>
100e1c044:     	ldr	x9, [x8]
100e1c048:     	subs	x9, x9, #0x1
100e1c04c:     	str	x9, [x8]
100e1c050:     	b.ne	0x100e1c06c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x914>
100e1c054:     	ldr	x9, [x8, #0x8]
100e1c058:     	ldr	x9, [x9, #0x30]
100e1c05c:     	mov	x25, x0
100e1c060:     	mov	x0, x8
100e1c064:     	blr	x9
100e1c068:     	mov	x0, x25
100e1c06c:     	str	x0, [sp, #0x80]
100e1c070:     	add	x1, sp, #0x70
100e1c074:     	mov	x0, x20
100e1c078:     	bl	0x100e1c170 <_PUBLISH_CURRENT_EXCEPTION>
100e1c07c:     	ldr	x8, [x20, #0x140]
100e1c080:     	ldr	x1, [x8, #0x8]
100e1c084:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1c088:     	ldr	x8, [x8, #0xe0]
100e1c08c:     	ldr	x2, [x8]
100e1c090:     	mov	x0, x20
100e1c094:     	bl	0x100e1c2b0 <_EXCEPTION_MATCH_BOOL>
100e1c098:     	cbz	w0, 0x100e1c0ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x954>
100e1c09c:     	ldr	x0, [x20, #0x140]
100e1c0a0:     	str	x24, [x20, #0x140]
100e1c0a4:     	cbnz	x0, 0x100e1bf68 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x810>
100e1c0a8:     	b	0x100e1bf88 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x830>
100e1c0ac:     	sub	x1, x29, #0x70
100e1c0b0:     	mov	x0, x20
100e1c0b4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e1c0b8:     	tbz	w0, #0x0, 0x100e1c160 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0xa08>
100e1c0bc:     	mov	w1, #0x0                ; =0
100e1c0c0:     	ldur	x8, [x29, #-0x60]
100e1c0c4:     	cbz	x8, 0x100e1c0dc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x984>
100e1c0c8:     	ldr	x9, [x8, #0x18]
100e1c0cc:     	cmp	x9, x22
100e1c0d0:     	b.ne	0x100e1c0dc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x984>
100e1c0d4:     	ldr	w8, [x8, #0x24]
100e1c0d8:     	str	w8, [x22, #0x28]
100e1c0dc:     	ldur	q0, [x29, #-0x70]
100e1c0e0:     	str	q0, [sp, #0x50]
100e1c0e4:     	ldur	x8, [x29, #-0x60]
100e1c0e8:     	str	x8, [sp, #0x60]
100e1c0ec:     	stp	xzr, xzr, [x29, #-0x68]
100e1c0f0:     	stur	xzr, [x29, #-0x70]
100e1c0f4:     	ldr	x0, [x20, #0x140]
100e1c0f8:     	str	x24, [x20, #0x140]
100e1c0fc:     	cbz	x0, 0x100e1c124 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x9cc>
100e1c100:     	ldr	x8, [x0]
100e1c104:     	subs	x8, x8, #0x1
100e1c108:     	str	x8, [x0]
100e1c10c:     	b.ne	0x100e1c124 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x9cc>
100e1c110:     	ldr	x8, [x0, #0x8]
100e1c114:     	ldr	x8, [x8, #0x30]
100e1c118:     	mov	x23, x1
100e1c11c:     	blr	x8
100e1c120:     	mov	x1, x23
100e1c124:     	ldr	q0, [sp, #0x50]
100e1c128:     	stur	q0, [x29, #-0x70]
100e1c12c:     	ldr	x8, [sp, #0x60]
100e1c130:     	stur	x8, [x29, #-0x60]
100e1c134:     	b	0x100e1bda8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x650>
100e1c138:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1c13c:     	ldr	x2, [x8, #0x930]
100e1c140:     	sub	x1, x29, #0x70
100e1c144:     	mov	x0, x20
100e1c148:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e1c14c:     	b	0x100e1bda4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x64c>
100e1c150:     	mov	w1, #0x4e               ; =78
100e1c154:     	ldur	x8, [x29, #-0x60]
100e1c158:     	cbnz	x8, 0x100e1bf30 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x7d8>
100e1c15c:     	b	0x100e1bda8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x650>
100e1c160:     	mov	w1, #0x53               ; =83
100e1c164:     	ldur	x8, [x29, #-0x60]
100e1c168:     	cbnz	x8, 0x100e1c0c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x970>
100e1c16c:     	b	0x100e1c0dc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__5__reset_process+0x984>

0000000100e1c3e4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close>:
100e1c3e4:     	sub	sp, sp, #0x130
100e1c3e8:     	stp	x28, x27, [sp, #0xd0]
100e1c3ec:     	stp	x26, x25, [sp, #0xe0]
100e1c3f0:     	stp	x24, x23, [sp, #0xf0]
100e1c3f4:     	stp	x22, x21, [sp, #0x100]
100e1c3f8:     	stp	x20, x19, [sp, #0x110]
100e1c3fc:     	stp	x29, x30, [sp, #0x120]
100e1c400:     	add	x29, sp, #0x120
100e1c404:     	mov	x20, x0
100e1c408:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1c40c:     	ldr	x8, [x8, #0x10]
100e1c410:     	ldr	x8, [x8]
100e1c414:     	stur	x8, [x29, #-0x60]
100e1c418:     	ldr	x19, [x2]
100e1c41c:     	stp	xzr, xzr, [sp, #0x80]
100e1c420:     	str	xzr, [sp, #0x90]
100e1c424:     	adrp	x28, 0x102622000 <__MergedGlobals.111+0x168>
100e1c428:     	ldr	x21, [x28, #0x8c0]
100e1c42c:     	cbz	x21, 0x100e1c46c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x88>
100e1c430:     	ldr	x8, [x21]
100e1c434:     	cmp	x8, #0x2
100e1c438:     	b.lt	0x100e1c448 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x64>
100e1c43c:     	sub	x8, x8, #0x1
100e1c440:     	str	x8, [x21]
100e1c444:     	b	0x100e1c46c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x88>
100e1c448:     	ldr	x9, [x21, #0x10]
100e1c44c:     	cbz	x9, 0x100e1c494 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0xb0>
100e1c450:     	subs	x8, x8, #0x1
100e1c454:     	str	x8, [x21]
100e1c458:     	b.ne	0x100e1c46c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x88>
100e1c45c:     	ldr	x8, [x21, #0x8]
100e1c460:     	ldr	x8, [x8, #0x30]
100e1c464:     	mov	x0, x21
100e1c468:     	blr	x8
100e1c46c:     	adrp	x22, 0x102622000 <__MergedGlobals.111+0x168>
100e1c470:     	add	x22, x22, #0x850
100e1c474:     	ldr	x1, [x22]
100e1c478:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e1c47c:     	ldr	x2, [x8, #0xdd0]
100e1c480:     	mov	x0, x20
100e1c484:     	mov	w3, #0x8                ; =8
100e1c488:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e1c48c:     	mov	x21, x0
100e1c490:     	str	x0, [x22, #0x70]
100e1c494:     	ldr	x9, [x20, #0x38]
100e1c498:     	add	x10, x21, #0x58
100e1c49c:     	ldr	x8, [x9, #0x8]
100e1c4a0:     	str	x8, [x21, #0x88]
100e1c4a4:     	str	x10, [x9, #0x8]
100e1c4a8:     	cbz	x8, 0x100e1c4f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x110>
100e1c4ac:     	ldrb	w9, [x8, #0x45]
100e1c4b0:     	cmp	w9, #0x1
100e1c4b4:     	b.eq	0x100e1c4d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0xf0>
100e1c4b8:     	ldr	x9, [x8, #0x38]
100e1c4bc:     	ldr	x10, [x8, #0x20]
100e1c4c0:     	ldrsw	x11, [x10, #0xa8]
100e1c4c4:     	add	x10, x10, x11, lsl #1
100e1c4c8:     	add	x10, x10, #0xb8
100e1c4cc:     	cmp	x9, x10
100e1c4d0:     	b.lo	0x100e1c4f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x110>
100e1c4d4:     	ldr	x9, [x21, #0x80]
100e1c4d8:     	cbz	x9, 0x100e1c4f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x110>
100e1c4dc:     	ldr	x8, [x8, #0x28]
100e1c4e0:     	str	x8, [x9, #0x10]
100e1c4e4:     	cbz	x8, 0x100e1c4f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x110>
100e1c4e8:     	ldr	x9, [x8]
100e1c4ec:     	add	x9, x9, #0x1
100e1c4f0:     	str	x9, [x8]
100e1c4f4:     	str	wzr, [x21, #0x40]
100e1c4f8:     	ldr	x8, [x21]
100e1c4fc:     	add	x8, x8, #0x1
100e1c500:     	str	x8, [x21]
100e1c504:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1c508:     	ldr	x2, [x8, #0x978]
100e1c50c:     	mov	x0, x20
100e1c510:     	mov	x1, x19
100e1c514:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1c518:     	cbz	x0, 0x100e1c698 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x2b4>
100e1c51c:     	mov	x23, x0
100e1c520:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e1c524:     	add	x25, x25, #0xf78
100e1c528:     	ldr	x2, [x25, #0xb0]
100e1c52c:     	mov	x0, x20
100e1c530:     	mov	x1, x23
100e1c534:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100e1c538:     	mov	x22, x0
100e1c53c:     	cbz	x0, 0x100e1c6ec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x308>
100e1c540:     	mov	w8, #0x5b               ; =91
100e1c544:     	str	w8, [x21, #0x28]
100e1c548:     	mov	x0, x20
100e1c54c:     	mov	x1, x22
100e1c550:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e1c554:     	mov	x24, x0
100e1c558:     	ldr	x8, [x22]
100e1c55c:     	subs	x8, x8, #0x1
100e1c560:     	str	x8, [x22]
100e1c564:     	b.eq	0x100e1c6f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x310>
100e1c568:     	cbz	x24, 0x100e1c708 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x324>
100e1c56c:     	ldr	x2, [x25, #0xb8]
100e1c570:     	mov	x0, x20
100e1c574:     	mov	x1, x23
100e1c578:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100e1c57c:     	mov	x22, x0
100e1c580:     	cbz	x0, 0x100e1c70c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x328>
100e1c584:     	mov	w8, #0x5c               ; =92
100e1c588:     	str	w8, [x21, #0x28]
100e1c58c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1c590:     	ldr	x2, [x8, #0xa30]
100e1c594:     	mov	x0, x20
100e1c598:     	mov	x1, x19
100e1c59c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e1c5a0:     	cbz	x0, 0x100e1c9e8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x604>
100e1c5a4:     	ldr	x8, [x0]
100e1c5a8:     	subs	x8, x8, #0x1
100e1c5ac:     	str	x8, [x0]
100e1c5b0:     	b.ne	0x100e1c5c0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x1dc>
100e1c5b4:     	ldr	x8, [x0, #0x8]
100e1c5b8:     	ldr	x8, [x8, #0x30]
100e1c5bc:     	blr	x8
100e1c5c0:     	mov	w8, #0x5b               ; =91
100e1c5c4:     	str	w8, [x21, #0x28]
100e1c5c8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1c5cc:     	ldr	x2, [x8, #0xa38]
100e1c5d0:     	mov	x0, x20
100e1c5d4:     	mov	x1, x22
100e1c5d8:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100e1c5dc:     	cbz	x0, 0x100e1c70c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x328>
100e1c5e0:     	ldr	x8, [x0]
100e1c5e4:     	subs	x8, x8, #0x1
100e1c5e8:     	str	x8, [x0]
100e1c5ec:     	b.ne	0x100e1c5fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x218>
100e1c5f0:     	ldr	x8, [x0, #0x8]
100e1c5f4:     	ldr	x8, [x8, #0x30]
100e1c5f8:     	blr	x8
100e1c5fc:     	ldr	x8, [x20, #0x38]
100e1c600:     	ldr	x9, [x8, #0x8]
100e1c604:     	ldp	x20, x9, [x9, #0x28]
100e1c608:     	str	x9, [x8, #0x8]
100e1c60c:     	mov	w8, #-0x1               ; =-1
100e1c610:     	str	w8, [x20, #0x40]
100e1c614:     	ldr	x0, [x20, #0x10]
100e1c618:     	cbz	x0, 0x100e1c63c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x258>
100e1c61c:     	str	xzr, [x20, #0x10]
100e1c620:     	ldr	x8, [x0]
100e1c624:     	subs	x8, x8, #0x1
100e1c628:     	str	x8, [x0]
100e1c62c:     	b.ne	0x100e1c63c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x258>
100e1c630:     	ldr	x8, [x0, #0x8]
100e1c634:     	ldr	x8, [x8, #0x30]
100e1c638:     	blr	x8
100e1c63c:     	ldr	x8, [x20]
100e1c640:     	subs	x8, x8, #0x1
100e1c644:     	str	x8, [x20]
100e1c648:     	b.eq	0x100e1cb3c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x758>
100e1c64c:     	str	xzr, [x20, #0x88]
100e1c650:     	ldr	x8, [x23]
100e1c654:     	subs	x8, x8, #0x1
100e1c658:     	str	x8, [x23]
100e1c65c:     	b.eq	0x100e1cb60 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x77c>
100e1c660:     	ldr	x8, [x24]
100e1c664:     	subs	x8, x8, #0x1
100e1c668:     	str	x8, [x24]
100e1c66c:     	b.eq	0x100e1cb80 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x79c>
100e1c670:     	ldr	x8, [x22]
100e1c674:     	subs	x8, x8, #0x1
100e1c678:     	str	x8, [x22]
100e1c67c:     	b.eq	0x100e1cba0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x7bc>
100e1c680:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1c684:     	ldr	x0, [x0, #0x388]
100e1c688:     	ldr	x8, [x0]
100e1c68c:     	add	x8, x8, #0x1
100e1c690:     	str	x8, [x0]
100e1c694:     	b	0x100e1c8f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x510>
100e1c698:     	ldr	q0, [x20, #0x60]
100e1c69c:     	str	q0, [sp, #0x80]
100e1c6a0:     	ldr	x8, [x20, #0x70]
100e1c6a4:     	str	x8, [sp, #0x90]
100e1c6a8:     	stp	xzr, xzr, [x20, #0x68]
100e1c6ac:     	str	xzr, [x20, #0x60]
100e1c6b0:     	str	x8, [sp, #0x30]
100e1c6b4:     	ldr	q0, [sp, #0x80]
100e1c6b8:     	str	q0, [sp, #0x20]
100e1c6bc:     	mov	w25, #0x5b              ; =91
100e1c6c0:     	ldr	q0, [sp, #0x20]
100e1c6c4:     	str	q0, [sp, #0x80]
100e1c6c8:     	mov	x22, x8
100e1c6cc:     	str	x8, [sp, #0x90]
100e1c6d0:     	cbnz	x8, 0x100e1c79c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x3b8>
100e1c6d4:     	mov	x0, x21
100e1c6d8:     	mov	x1, x25
100e1c6dc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1c6e0:     	ldr	x8, [sp, #0x90]
100e1c6e4:     	cbnz	x8, 0x100e1c7cc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x3e8>
100e1c6e8:     	b	0x100e1c7f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x410>
100e1c6ec:     	mov	x24, #0x0               ; =0
100e1c6f0:     	b	0x100e1c70c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x328>
100e1c6f4:     	ldr	x8, [x22, #0x8]
100e1c6f8:     	ldr	x8, [x8, #0x30]
100e1c6fc:     	mov	x0, x22
100e1c700:     	blr	x8
100e1c704:     	cbnz	x24, 0x100e1c56c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x188>
100e1c708:     	mov	x22, #0x0               ; =0
100e1c70c:     	ldr	q0, [x20, #0x60]
100e1c710:     	str	q0, [sp, #0x80]
100e1c714:     	ldr	x8, [x20, #0x70]
100e1c718:     	str	x8, [sp, #0x90]
100e1c71c:     	stp	xzr, xzr, [x20, #0x68]
100e1c720:     	str	xzr, [x20, #0x60]
100e1c724:     	mov	w25, #0x5b              ; =91
100e1c728:     	ldr	q0, [sp, #0x80]
100e1c72c:     	str	q0, [sp, #0x20]
100e1c730:     	ldr	x8, [sp, #0x90]
100e1c734:     	str	x8, [sp, #0x30]
100e1c738:     	stp	xzr, xzr, [sp, #0x88]
100e1c73c:     	str	xzr, [sp, #0x80]
100e1c740:     	ldr	x8, [x23]
100e1c744:     	subs	x8, x8, #0x1
100e1c748:     	str	x8, [x23]
100e1c74c:     	b.ne	0x100e1c760 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x37c>
100e1c750:     	ldr	x8, [x23, #0x8]
100e1c754:     	ldr	x8, [x8, #0x30]
100e1c758:     	mov	x0, x23
100e1c75c:     	blr	x8
100e1c760:     	cbz	x24, 0x100e1c774 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x390>
100e1c764:     	ldr	x8, [x24]
100e1c768:     	subs	x8, x8, #0x1
100e1c76c:     	str	x8, [x24]
100e1c770:     	b.eq	0x100e1c9a8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x5c4>
100e1c774:     	cbz	x22, 0x100e1c788 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x3a4>
100e1c778:     	ldr	x8, [x22]
100e1c77c:     	subs	x8, x8, #0x1
100e1c780:     	str	x8, [x22]
100e1c784:     	b.eq	0x100e1c9c0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x5dc>
100e1c788:     	ldr	q0, [sp, #0x20]
100e1c78c:     	str	q0, [sp, #0x80]
100e1c790:     	ldr	x22, [sp, #0x30]
100e1c794:     	str	x22, [sp, #0x90]
100e1c798:     	cbz	x22, 0x100e1c6d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x2f0>
100e1c79c:     	ldr	x8, [x22, #0x18]
100e1c7a0:     	cmp	x8, x21
100e1c7a4:     	b.eq	0x100e1c7f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x414>
100e1c7a8:     	mov	x0, x21
100e1c7ac:     	mov	x1, x25
100e1c7b0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1c7b4:     	str	x22, [x0, #0x10]
100e1c7b8:     	ldr	x8, [x22]
100e1c7bc:     	add	x8, x8, #0x1
100e1c7c0:     	str	x8, [x22]
100e1c7c4:     	ldr	x8, [sp, #0x90]
100e1c7c8:     	cbz	x8, 0x100e1c7f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x410>
100e1c7cc:     	ldr	x9, [x8]
100e1c7d0:     	subs	x9, x9, #0x1
100e1c7d4:     	str	x9, [x8]
100e1c7d8:     	b.ne	0x100e1c7f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x410>
100e1c7dc:     	ldr	x9, [x8, #0x8]
100e1c7e0:     	ldr	x9, [x9, #0x30]
100e1c7e4:     	mov	x22, x0
100e1c7e8:     	mov	x0, x8
100e1c7ec:     	blr	x9
100e1c7f0:     	mov	x0, x22
100e1c7f4:     	str	x0, [sp, #0x90]
100e1c7f8:     	str	x19, [sp]
100e1c7fc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e1c800:     	add	x1, x1, #0xb26
100e1c804:     	mov	x0, x21
100e1c808:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e1c80c:     	ldr	x0, [x28, #0x8c0]
100e1c810:     	cmp	x21, x0
100e1c814:     	b.ne	0x100e1c838 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x454>
100e1c818:     	ldr	x8, [x0]
100e1c81c:     	subs	x8, x8, #0x1
100e1c820:     	str	x8, [x0]
100e1c824:     	b.ne	0x100e1c834 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x450>
100e1c828:     	ldr	x8, [x0, #0x8]
100e1c82c:     	ldr	x8, [x8, #0x30]
100e1c830:     	blr	x8
100e1c834:     	str	xzr, [x28, #0x8c0]
100e1c838:     	ldr	x8, [x20, #0x38]
100e1c83c:     	ldr	x9, [x8, #0x8]
100e1c840:     	ldp	x21, x9, [x9, #0x28]
100e1c844:     	str	x9, [x8, #0x8]
100e1c848:     	mov	w8, #-0x1               ; =-1
100e1c84c:     	str	w8, [x21, #0x40]
100e1c850:     	ldr	x0, [x21, #0x10]
100e1c854:     	cbz	x0, 0x100e1c86c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x488>
100e1c858:     	str	xzr, [x21, #0x10]
100e1c85c:     	ldr	x8, [x0]
100e1c860:     	subs	x8, x8, #0x1
100e1c864:     	str	x8, [x0]
100e1c868:     	b.eq	0x100e1c954 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x570>
100e1c86c:     	ldr	x8, [x21]
100e1c870:     	subs	x8, x8, #0x1
100e1c874:     	str	x8, [x21]
100e1c878:     	b.eq	0x100e1c970 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x58c>
100e1c87c:     	str	xzr, [x21, #0x88]
100e1c880:     	ldr	x8, [x19]
100e1c884:     	subs	x8, x8, #0x1
100e1c888:     	str	x8, [x19]
100e1c88c:     	b.eq	0x100e1c994 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x5b0>
100e1c890:     	ldr	x8, [sp, #0x90]
100e1c894:     	ldp	x0, x21, [x20, #0x60]
100e1c898:     	ldr	x19, [x20, #0x70]
100e1c89c:     	ldr	q0, [sp, #0x80]
100e1c8a0:     	str	q0, [x20, #0x60]
100e1c8a4:     	str	x8, [x20, #0x70]
100e1c8a8:     	cbz	x0, 0x100e1c8c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x4e4>
100e1c8ac:     	ldr	x8, [x0]
100e1c8b0:     	subs	x8, x8, #0x1
100e1c8b4:     	str	x8, [x0]
100e1c8b8:     	b.ne	0x100e1c8c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x4e4>
100e1c8bc:     	ldr	x8, [x0, #0x8]
100e1c8c0:     	ldr	x8, [x8, #0x30]
100e1c8c4:     	blr	x8
100e1c8c8:     	cbz	x21, 0x100e1c8ec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x508>
100e1c8cc:     	ldr	x8, [x21]
100e1c8d0:     	subs	x8, x8, #0x1
100e1c8d4:     	str	x8, [x21]
100e1c8d8:     	b.ne	0x100e1c8ec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x508>
100e1c8dc:     	ldr	x8, [x21, #0x8]
100e1c8e0:     	ldr	x8, [x8, #0x30]
100e1c8e4:     	mov	x0, x21
100e1c8e8:     	blr	x8
100e1c8ec:     	mov	x0, #0x0                ; =0
100e1c8f0:     	cbz	x19, 0x100e1c91c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x538>
100e1c8f4:     	ldr	x8, [x19]
100e1c8f8:     	subs	x8, x8, #0x1
100e1c8fc:     	str	x8, [x19]
100e1c900:     	b.ne	0x100e1c91c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x538>
100e1c904:     	ldr	x8, [x19, #0x8]
100e1c908:     	ldr	x8, [x8, #0x30]
100e1c90c:     	mov	x20, x0
100e1c910:     	mov	x0, x19
100e1c914:     	blr	x8
100e1c918:     	mov	x0, x20
100e1c91c:     	ldur	x8, [x29, #-0x60]
100e1c920:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1c924:     	ldr	x9, [x9, #0x10]
100e1c928:     	ldr	x9, [x9]
100e1c92c:     	cmp	x9, x8
100e1c930:     	b.ne	0x100e1cd38 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x954>
100e1c934:     	ldp	x29, x30, [sp, #0x120]
100e1c938:     	ldp	x20, x19, [sp, #0x110]
100e1c93c:     	ldp	x22, x21, [sp, #0x100]
100e1c940:     	ldp	x24, x23, [sp, #0xf0]
100e1c944:     	ldp	x26, x25, [sp, #0xe0]
100e1c948:     	ldp	x28, x27, [sp, #0xd0]
100e1c94c:     	add	sp, sp, #0x130
100e1c950:     	ret
100e1c954:     	ldr	x8, [x0, #0x8]
100e1c958:     	ldr	x8, [x8, #0x30]
100e1c95c:     	blr	x8
100e1c960:     	ldr	x8, [x21]
100e1c964:     	subs	x8, x8, #0x1
100e1c968:     	str	x8, [x21]
100e1c96c:     	b.ne	0x100e1c87c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x498>
100e1c970:     	ldr	x8, [x21, #0x8]
100e1c974:     	ldr	x8, [x8, #0x30]
100e1c978:     	mov	x0, x21
100e1c97c:     	blr	x8
100e1c980:     	str	xzr, [x21, #0x88]
100e1c984:     	ldr	x8, [x19]
100e1c988:     	subs	x8, x8, #0x1
100e1c98c:     	str	x8, [x19]
100e1c990:     	b.ne	0x100e1c890 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x4ac>
100e1c994:     	ldr	x8, [x19, #0x8]
100e1c998:     	ldr	x8, [x8, #0x30]
100e1c99c:     	mov	x0, x19
100e1c9a0:     	blr	x8
100e1c9a4:     	b	0x100e1c890 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x4ac>
100e1c9a8:     	ldr	x8, [x24, #0x8]
100e1c9ac:     	ldr	x8, [x8, #0x30]
100e1c9b0:     	mov	x0, x24
100e1c9b4:     	blr	x8
100e1c9b8:     	cbnz	x22, 0x100e1c778 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x394>
100e1c9bc:     	b	0x100e1c788 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x3a4>
100e1c9c0:     	ldr	x8, [x22, #0x8]
100e1c9c4:     	ldr	x8, [x8, #0x30]
100e1c9c8:     	mov	x0, x22
100e1c9cc:     	blr	x8
100e1c9d0:     	ldr	q0, [sp, #0x20]
100e1c9d4:     	str	q0, [sp, #0x80]
100e1c9d8:     	ldr	x22, [sp, #0x30]
100e1c9dc:     	str	x22, [sp, #0x90]
100e1c9e0:     	cbnz	x22, 0x100e1c79c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x3b8>
100e1c9e4:     	b	0x100e1c6d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x2f0>
100e1c9e8:     	mov	x26, x20
100e1c9ec:     	ldr	q0, [x26, #0x60]!
100e1c9f0:     	str	q0, [sp, #0x80]
100e1c9f4:     	ldr	x8, [x26, #0x10]
100e1c9f8:     	stp	xzr, xzr, [x26]
100e1c9fc:     	str	xzr, [x26, #0x10]
100e1ca00:     	str	x8, [sp, #0x70]
100e1ca04:     	ldr	q0, [sp, #0x80]
100e1ca08:     	str	q0, [sp, #0x60]
100e1ca0c:     	stp	xzr, xzr, [sp, #0x88]
100e1ca10:     	str	xzr, [sp, #0x80]
100e1ca14:     	ldr	x27, [x26, #0xe0]
100e1ca18:     	cbz	x27, 0x100e1ca28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x644>
100e1ca1c:     	ldr	x8, [x27]
100e1ca20:     	add	x8, x8, #0x1
100e1ca24:     	str	x8, [x27]
100e1ca28:     	ldr	x25, [sp, #0x70]
100e1ca2c:     	mov	x0, x21
100e1ca30:     	mov	w1, #0x5c               ; =92
100e1ca34:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1ca38:     	cbz	x25, 0x100e1ca68 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x684>
100e1ca3c:     	str	x25, [x0, #0x10]
100e1ca40:     	ldr	x8, [x25]
100e1ca44:     	cbnz	x8, 0x100e1ca68 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x684>
100e1ca48:     	ldr	x8, [x25, #0x8]
100e1ca4c:     	ldr	x8, [x8, #0x30]
100e1ca50:     	str	x27, [sp, #0x10]
100e1ca54:     	mov	x27, x0
100e1ca58:     	mov	x0, x25
100e1ca5c:     	blr	x8
100e1ca60:     	mov	x0, x27
100e1ca64:     	ldr	x27, [sp, #0x10]
100e1ca68:     	str	x0, [sp, #0x70]
100e1ca6c:     	add	x1, sp, #0x60
100e1ca70:     	mov	x0, x20
100e1ca74:     	bl	0x100e1c170 <_PUBLISH_CURRENT_EXCEPTION>
100e1ca78:     	ldr	x8, [x20, #0x140]
100e1ca7c:     	ldr	x1, [x8, #0x8]
100e1ca80:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1ca84:     	ldr	x8, [x8, #0xc0]
100e1ca88:     	ldr	x2, [x8]
100e1ca8c:     	mov	x0, x20
100e1ca90:     	bl	0x100e1c2b0 <_EXCEPTION_MATCH_BOOL>
100e1ca94:     	str	w0, [sp, #0x1c]
100e1ca98:     	cbz	w0, 0x100e1cbb4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x7d0>
100e1ca9c:     	ldr	x8, [x20, #0x140]
100e1caa0:     	ldr	x9, [x8, #0x8]
100e1caa4:     	ldr	x10, [x8, #0x28]
100e1caa8:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1caac:     	ldr	x11, [x11, #0x388]
100e1cab0:     	cmp	x10, #0x0
100e1cab4:     	csel	x10, x11, x10, eq
100e1cab8:     	mov	w11, #0x5b              ; =91
100e1cabc:     	str	w11, [x21, #0x28]
100e1cac0:     	stp	x9, x8, [x29, #-0x80]
100e1cac4:     	stur	x10, [x29, #-0x70]
100e1cac8:     	sub	x2, x29, #0x80
100e1cacc:     	mov	x0, x20
100e1cad0:     	mov	x1, x22
100e1cad4:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100e1cad8:     	cbz	x0, 0x100e1cbd4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x7f0>
100e1cadc:     	mov	x25, x0
100e1cae0:     	str	x27, [sp, #0x10]
100e1cae4:     	bl	0x100e17d80 <_CHECK_IF_TRUE>
100e1cae8:     	mov	x27, x0
100e1caec:     	ldr	x8, [x25]
100e1caf0:     	subs	x8, x8, #0x1
100e1caf4:     	str	x8, [x25]
100e1caf8:     	b.ne	0x100e1cb0c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x728>
100e1cafc:     	ldr	x8, [x25, #0x8]
100e1cb00:     	ldr	x8, [x8, #0x30]
100e1cb04:     	mov	x0, x25
100e1cb08:     	blr	x8
100e1cb0c:     	cbz	w27, 0x100e1cbf4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x810>
100e1cb10:     	cmn	w27, #0x1
100e1cb14:     	b.ne	0x100e1ccdc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x8f8>
100e1cb18:     	ldr	q0, [x20, #0x60]
100e1cb1c:     	str	q0, [sp, #0x80]
100e1cb20:     	ldr	x8, [x20, #0x70]
100e1cb24:     	str	x8, [sp, #0x90]
100e1cb28:     	stp	xzr, xzr, [x26, #0x8]
100e1cb2c:     	str	xzr, [x26]
100e1cb30:     	mov	w25, #0x5b              ; =91
100e1cb34:     	ldr	x27, [sp, #0x10]
100e1cb38:     	b	0x100e1cc28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x844>
100e1cb3c:     	ldr	x8, [x20, #0x8]
100e1cb40:     	ldr	x8, [x8, #0x30]
100e1cb44:     	mov	x0, x20
100e1cb48:     	blr	x8
100e1cb4c:     	str	xzr, [x20, #0x88]
100e1cb50:     	ldr	x8, [x23]
100e1cb54:     	subs	x8, x8, #0x1
100e1cb58:     	str	x8, [x23]
100e1cb5c:     	b.ne	0x100e1c660 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x27c>
100e1cb60:     	ldr	x8, [x23, #0x8]
100e1cb64:     	ldr	x8, [x8, #0x30]
100e1cb68:     	mov	x0, x23
100e1cb6c:     	blr	x8
100e1cb70:     	ldr	x8, [x24]
100e1cb74:     	subs	x8, x8, #0x1
100e1cb78:     	str	x8, [x24]
100e1cb7c:     	b.ne	0x100e1c670 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x28c>
100e1cb80:     	ldr	x8, [x24, #0x8]
100e1cb84:     	ldr	x8, [x8, #0x30]
100e1cb88:     	mov	x0, x24
100e1cb8c:     	blr	x8
100e1cb90:     	ldr	x8, [x22]
100e1cb94:     	subs	x8, x8, #0x1
100e1cb98:     	str	x8, [x22]
100e1cb9c:     	b.ne	0x100e1c680 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x29c>
100e1cba0:     	ldr	x8, [x22, #0x8]
100e1cba4:     	ldr	x8, [x8, #0x30]
100e1cba8:     	mov	x0, x22
100e1cbac:     	blr	x8
100e1cbb0:     	b	0x100e1c680 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x29c>
100e1cbb4:     	add	x1, sp, #0x80
100e1cbb8:     	mov	x0, x20
100e1cbbc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e1cbc0:     	tbz	w0, #0x0, 0x100e1cd14 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x930>
100e1cbc4:     	mov	w25, #0x0               ; =0
100e1cbc8:     	ldr	x8, [sp, #0x90]
100e1cbcc:     	cbnz	x8, 0x100e1cc14 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x830>
100e1cbd0:     	b	0x100e1cc28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x844>
100e1cbd4:     	ldr	q0, [x20, #0x60]
100e1cbd8:     	str	q0, [sp, #0x80]
100e1cbdc:     	ldr	x8, [x20, #0x70]
100e1cbe0:     	str	x8, [sp, #0x90]
100e1cbe4:     	stp	xzr, xzr, [x26, #0x8]
100e1cbe8:     	str	xzr, [x26]
100e1cbec:     	mov	w25, #0x5b              ; =91
100e1cbf0:     	b	0x100e1cc28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x844>
100e1cbf4:     	add	x1, sp, #0x80
100e1cbf8:     	mov	x0, x20
100e1cbfc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e1cc00:     	tbz	w0, #0x0, 0x100e1cd24 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x940>
100e1cc04:     	mov	w25, #0x0               ; =0
100e1cc08:     	ldr	x27, [sp, #0x10]
100e1cc0c:     	ldr	x8, [sp, #0x90]
100e1cc10:     	cbz	x8, 0x100e1cc28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x844>
100e1cc14:     	ldr	x9, [x8, #0x18]
100e1cc18:     	cmp	x9, x21
100e1cc1c:     	b.ne	0x100e1cc28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x844>
100e1cc20:     	ldr	w8, [x8, #0x24]
100e1cc24:     	str	w8, [x21, #0x28]
100e1cc28:     	ldr	q0, [sp, #0x80]
100e1cc2c:     	stur	q0, [x29, #-0x80]
100e1cc30:     	ldr	x8, [sp, #0x90]
100e1cc34:     	stur	x8, [x29, #-0x70]
100e1cc38:     	stp	xzr, xzr, [sp, #0x88]
100e1cc3c:     	str	xzr, [sp, #0x80]
100e1cc40:     	ldr	x0, [x20, #0x140]
100e1cc44:     	str	x27, [x20, #0x140]
100e1cc48:     	cbz	x0, 0x100e1cc68 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x884>
100e1cc4c:     	ldr	x8, [x0]
100e1cc50:     	subs	x8, x8, #0x1
100e1cc54:     	str	x8, [x0]
100e1cc58:     	b.ne	0x100e1cc68 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x884>
100e1cc5c:     	ldr	x8, [x0, #0x8]
100e1cc60:     	ldr	x8, [x8, #0x30]
100e1cc64:     	blr	x8
100e1cc68:     	ldur	q0, [x29, #-0x80]
100e1cc6c:     	str	q0, [sp, #0x40]
100e1cc70:     	ldur	x8, [x29, #-0x70]
100e1cc74:     	str	x8, [sp, #0x50]
100e1cc78:     	stp	xzr, xzr, [sp, #0x88]
100e1cc7c:     	str	xzr, [sp, #0x80]
100e1cc80:     	ldr	w8, [sp, #0x1c]
100e1cc84:     	cbz	w8, 0x100e1cc9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x8b8>
100e1cc88:     	ldur	q0, [x29, #-0x80]
100e1cc8c:     	str	q0, [sp, #0x80]
100e1cc90:     	ldur	x8, [x29, #-0x70]
100e1cc94:     	str	x8, [sp, #0x90]
100e1cc98:     	b	0x100e1c728 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x344>
100e1cc9c:     	mov	w8, #0x5b               ; =91
100e1cca0:     	str	w8, [x21, #0x28]
100e1cca4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1cca8:     	ldr	x2, [x8, #0xa38]
100e1ccac:     	mov	x0, x20
100e1ccb0:     	mov	x1, x22
100e1ccb4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100e1ccb8:     	cbz	x0, 0x100e1ccf0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x90c>
100e1ccbc:     	ldr	x8, [x0]
100e1ccc0:     	subs	x8, x8, #0x1
100e1ccc4:     	str	x8, [x0]
100e1ccc8:     	b.ne	0x100e1cc88 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x8a4>
100e1cccc:     	ldr	x8, [x0, #0x8]
100e1ccd0:     	ldr	x8, [x8, #0x30]
100e1ccd4:     	blr	x8
100e1ccd8:     	b	0x100e1cc88 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x8a4>
100e1ccdc:     	ldr	x0, [x20, #0x140]
100e1cce0:     	ldr	x8, [sp, #0x10]
100e1cce4:     	str	x8, [x20, #0x140]
100e1cce8:     	cbnz	x0, 0x100e1c5e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x1fc>
100e1ccec:     	b	0x100e1c5fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x218>
100e1ccf0:     	ldr	q0, [x20, #0x60]
100e1ccf4:     	str	q0, [sp, #0x80]
100e1ccf8:     	ldr	x8, [x20, #0x70]
100e1ccfc:     	str	x8, [sp, #0x90]
100e1cd00:     	stp	xzr, xzr, [x26, #0x8]
100e1cd04:     	str	xzr, [x26]
100e1cd08:     	add	x0, sp, #0x40
100e1cd0c:     	bl	0x100e1cd3c <_RELEASE_ERROR_OCCURRED_STATE>
100e1cd10:     	b	0x100e1c724 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x340>
100e1cd14:     	mov	w25, #0x5b              ; =91
100e1cd18:     	ldr	x8, [sp, #0x90]
100e1cd1c:     	cbnz	x8, 0x100e1cc14 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x830>
100e1cd20:     	b	0x100e1cc28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x844>
100e1cd24:     	mov	w25, #0x5b              ; =91
100e1cd28:     	ldr	x27, [sp, #0x10]
100e1cd2c:     	ldr	x8, [sp, #0x90]
100e1cd30:     	cbnz	x8, 0x100e1cc14 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x830>
100e1cd34:     	b	0x100e1cc28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__6_close+0x844>
100e1cd38:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100e1cdd4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout>:
100e1cdd4:     	sub	sp, sp, #0x120
100e1cdd8:     	stp	x28, x27, [sp, #0xc0]
100e1cddc:     	stp	x26, x25, [sp, #0xd0]
100e1cde0:     	stp	x24, x23, [sp, #0xe0]
100e1cde4:     	stp	x22, x21, [sp, #0xf0]
100e1cde8:     	stp	x20, x19, [sp, #0x100]
100e1cdec:     	stp	x29, x30, [sp, #0x110]
100e1cdf0:     	add	x29, sp, #0x110
100e1cdf4:     	mov	x21, x0
100e1cdf8:     	ldp	x20, x19, [x2]
100e1cdfc:     	stp	xzr, xzr, [x29, #-0x70]
100e1ce00:     	stur	xzr, [x29, #-0x60]
100e1ce04:     	adrp	x28, 0x102622000 <__MergedGlobals.111+0x168>
100e1ce08:     	ldr	x22, [x28, #0x8c8]
100e1ce0c:     	cbz	x22, 0x100e1ce4c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x78>
100e1ce10:     	ldr	x8, [x22]
100e1ce14:     	cmp	x8, #0x2
100e1ce18:     	b.lt	0x100e1ce28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x54>
100e1ce1c:     	sub	x8, x8, #0x1
100e1ce20:     	str	x8, [x22]
100e1ce24:     	b	0x100e1ce4c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x78>
100e1ce28:     	ldr	x9, [x22, #0x10]
100e1ce2c:     	cbz	x9, 0x100e1ce74 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xa0>
100e1ce30:     	subs	x8, x8, #0x1
100e1ce34:     	str	x8, [x22]
100e1ce38:     	b.ne	0x100e1ce4c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x78>
100e1ce3c:     	ldr	x8, [x22, #0x8]
100e1ce40:     	ldr	x8, [x8, #0x30]
100e1ce44:     	mov	x0, x22
100e1ce48:     	blr	x8
100e1ce4c:     	adrp	x23, 0x102622000 <__MergedGlobals.111+0x168>
100e1ce50:     	add	x23, x23, #0x840
100e1ce54:     	ldr	x1, [x23]
100e1ce58:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e1ce5c:     	ldr	x2, [x8, #0xdd0]
100e1ce60:     	mov	x0, x21
100e1ce64:     	mov	w3, #0x20               ; =32
100e1ce68:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e1ce6c:     	mov	x22, x0
100e1ce70:     	str	x0, [x23, #0x88]
100e1ce74:     	ldr	x9, [x21, #0x38]
100e1ce78:     	add	x10, x22, #0x58
100e1ce7c:     	ldr	x8, [x9, #0x8]
100e1ce80:     	str	x8, [x22, #0x88]
100e1ce84:     	str	x10, [x9, #0x8]
100e1ce88:     	cbz	x8, 0x100e1ced4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x100>
100e1ce8c:     	ldrb	w9, [x8, #0x45]
100e1ce90:     	cmp	w9, #0x1
100e1ce94:     	b.eq	0x100e1ceb4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xe0>
100e1ce98:     	ldr	x9, [x8, #0x38]
100e1ce9c:     	ldr	x10, [x8, #0x20]
100e1cea0:     	ldrsw	x11, [x10, #0xa8]
100e1cea4:     	add	x10, x10, x11, lsl #1
100e1cea8:     	add	x10, x10, #0xb8
100e1ceac:     	cmp	x9, x10
100e1ceb0:     	b.lo	0x100e1ced4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x100>
100e1ceb4:     	ldr	x9, [x22, #0x80]
100e1ceb8:     	cbz	x9, 0x100e1ced4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x100>
100e1cebc:     	ldr	x8, [x8, #0x28]
100e1cec0:     	str	x8, [x9, #0x10]
100e1cec4:     	cbz	x8, 0x100e1ced4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x100>
100e1cec8:     	ldr	x9, [x8]
100e1cecc:     	add	x9, x9, #0x1
100e1ced0:     	str	x9, [x8]
100e1ced4:     	str	wzr, [x22, #0x40]
100e1ced8:     	ldr	x8, [x22]
100e1cedc:     	add	x8, x8, #0x1
100e1cee0:     	str	x8, [x22]
100e1cee4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1cee8:     	ldr	x2, [x8, #0xa40]
100e1ceec:     	mov	x0, x21
100e1cef0:     	mov	x1, x19
100e1cef4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1cef8:     	cbnz	x0, 0x100e1d484 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x6b0>
100e1cefc:     	mov	x24, #0x0               ; =0
100e1cf00:     	mov	x23, #0x0               ; =0
100e1cf04:     	ldr	q0, [x21, #0x60]
100e1cf08:     	stur	q0, [x29, #-0x70]
100e1cf0c:     	ldr	x8, [x21, #0x70]
100e1cf10:     	stur	x8, [x29, #-0x60]
100e1cf14:     	stp	xzr, xzr, [x21, #0x68]
100e1cf18:     	str	xzr, [x21, #0x60]
100e1cf1c:     	mov	w1, #0x60               ; =96
100e1cf20:     	ldur	q0, [x29, #-0x70]
100e1cf24:     	str	q0, [sp, #0x60]
100e1cf28:     	ldur	x8, [x29, #-0x60]
100e1cf2c:     	str	x8, [sp, #0x70]
100e1cf30:     	stp	xzr, xzr, [x29, #-0x68]
100e1cf34:     	stur	xzr, [x29, #-0x70]
100e1cf38:     	ldr	x26, [x21, #0x140]
100e1cf3c:     	cbz	x26, 0x100e1cf4c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x178>
100e1cf40:     	ldr	x8, [x26]
100e1cf44:     	add	x8, x8, #0x1
100e1cf48:     	str	x8, [x26]
100e1cf4c:     	ldr	x25, [sp, #0x70]
100e1cf50:     	mov	x0, x22
100e1cf54:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1cf58:     	cbz	x25, 0x100e1cf6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x198>
100e1cf5c:     	str	x25, [x0, #0x10]
100e1cf60:     	ldr	x8, [x25]
100e1cf64:     	add	x8, x8, #0x1
100e1cf68:     	str	x8, [x25]
100e1cf6c:     	ldr	x8, [sp, #0x70]
100e1cf70:     	cbz	x8, 0x100e1cf84 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x1b0>
100e1cf74:     	ldr	x9, [x8]
100e1cf78:     	subs	x9, x9, #0x1
100e1cf7c:     	str	x9, [x8]
100e1cf80:     	b.eq	0x100e1d03c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x268>
100e1cf84:     	str	x0, [sp, #0x70]
100e1cf88:     	add	x1, sp, #0x60
100e1cf8c:     	mov	x0, x21
100e1cf90:     	bl	0x100e1c170 <_PUBLISH_CURRENT_EXCEPTION>
100e1cf94:     	cbz	x20, 0x100e1d064 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x290>
100e1cf98:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1cf9c:     	ldr	x2, [x8, #0x960]
100e1cfa0:     	mov	x0, x21
100e1cfa4:     	mov	x1, x20
100e1cfa8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1cfac:     	cbz	x0, 0x100e1d158 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x384>
100e1cfb0:     	mov	x25, x0
100e1cfb4:     	mov	w8, #0x65               ; =101
100e1cfb8:     	str	w8, [x22, #0x28]
100e1cfbc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1cfc0:     	add	x8, x8, #0xa50
100e1cfc4:     	ldp	x2, x8, [x8]
100e1cfc8:     	ldr	x3, [x8, #0x18]
100e1cfcc:     	mov	x0, x21
100e1cfd0:     	mov	x1, x25
100e1cfd4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e1cfd8:     	ldr	x8, [x25]
100e1cfdc:     	subs	x8, x8, #0x1
100e1cfe0:     	str	x8, [x25]
100e1cfe4:     	b.eq	0x100e1d13c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x368>
100e1cfe8:     	cbz	x0, 0x100e1d158 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x384>
100e1cfec:     	ldr	x8, [x0]
100e1cff0:     	subs	x8, x8, #0x1
100e1cff4:     	str	x8, [x0]
100e1cff8:     	b.ne	0x100e1d008 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x234>
100e1cffc:     	ldr	x8, [x0, #0x8]
100e1d000:     	ldr	x8, [x8, #0x30]
100e1d004:     	blr	x8
100e1d008:     	sub	x1, x29, #0x70
100e1d00c:     	mov	x0, x21
100e1d010:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e1d014:     	tbz	w0, #0x0, 0x100e1d960 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xb8c>
100e1d018:     	mov	w1, #0x0                ; =0
100e1d01c:     	ldur	x8, [x29, #-0x60]
100e1d020:     	cbz	x8, 0x100e1d174 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x3a0>
100e1d024:     	ldr	x9, [x8, #0x18]
100e1d028:     	cmp	x9, x22
100e1d02c:     	b.ne	0x100e1d174 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x3a0>
100e1d030:     	ldr	w8, [x8, #0x24]
100e1d034:     	str	w8, [x22, #0x28]
100e1d038:     	b	0x100e1d174 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x3a0>
100e1d03c:     	ldr	x9, [x8, #0x8]
100e1d040:     	ldr	x9, [x9, #0x30]
100e1d044:     	mov	x25, x0
100e1d048:     	mov	x0, x8
100e1d04c:     	blr	x9
100e1d050:     	str	x25, [sp, #0x70]
100e1d054:     	add	x1, sp, #0x60
100e1d058:     	mov	x0, x21
100e1d05c:     	bl	0x100e1c170 <_PUBLISH_CURRENT_EXCEPTION>
100e1d060:     	cbnz	x20, 0x100e1cf98 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x1c4>
100e1d064:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1d068:     	ldr	x2, [x8, #0xa48]
100e1d06c:     	sub	x1, x29, #0x70
100e1d070:     	mov	x0, x21
100e1d074:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e1d078:     	ldur	x8, [x29, #-0x70]
100e1d07c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1d080:     	ldr	x28, [x28, #0x388]
100e1d084:     	cmp	x8, x28
100e1d088:     	b.eq	0x100e1d0a8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x2d4>
100e1d08c:     	cbz	x8, 0x100e1d0a8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x2d4>
100e1d090:     	sub	x8, x29, #0x70
100e1d094:     	sub	x1, x29, #0x70
100e1d098:     	orr	x2, x8, #0x8
100e1d09c:     	add	x3, x8, #0x10
100e1d0a0:     	mov	x0, x21
100e1d0a4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e1d0a8:     	ldur	x25, [x29, #-0x68]
100e1d0ac:     	ldr	x27, [x21, #0x140]
100e1d0b0:     	mov	w1, #0x65               ; =101
100e1d0b4:     	cmp	x27, x25
100e1d0b8:     	b.eq	0x100e1d47c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x6a8>
100e1d0bc:     	cbz	x27, 0x100e1d47c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x6a8>
100e1d0c0:     	cmp	x27, x28
100e1d0c4:     	adrp	x28, 0x102622000 <__MergedGlobals.111+0x168>
100e1d0c8:     	b.eq	0x100e1d174 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x3a0>
100e1d0cc:     	mov	x0, x27
100e1d0d0:     	mov	x8, x0
100e1d0d4:     	ldr	x0, [x0, #0x30]
100e1d0d8:     	cbz	x0, 0x100e1d104 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x330>
100e1d0dc:     	cmp	x0, x25
100e1d0e0:     	b.ne	0x100e1d0d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x2fc>
100e1d0e4:     	str	xzr, [x8, #0x30]
100e1d0e8:     	ldr	x8, [x0]
100e1d0ec:     	subs	x8, x8, #0x1
100e1d0f0:     	str	x8, [x0]
100e1d0f4:     	b.ne	0x100e1d104 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x330>
100e1d0f8:     	ldr	x8, [x0, #0x8]
100e1d0fc:     	ldr	x8, [x8, #0x30]
100e1d100:     	blr	x8
100e1d104:     	ldr	x8, [x27]
100e1d108:     	add	x8, x8, #0x1
100e1d10c:     	str	x8, [x27]
100e1d110:     	ldr	x0, [x25, #0x30]
100e1d114:     	str	x27, [x25, #0x30]
100e1d118:     	cbz	x0, 0x100e1d170 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x39c>
100e1d11c:     	ldr	x8, [x0]
100e1d120:     	subs	x8, x8, #0x1
100e1d124:     	str	x8, [x0]
100e1d128:     	b.ne	0x100e1d170 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x39c>
100e1d12c:     	ldr	x8, [x0, #0x8]
100e1d130:     	ldr	x8, [x8, #0x30]
100e1d134:     	blr	x8
100e1d138:     	b	0x100e1d170 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x39c>
100e1d13c:     	ldr	x8, [x25, #0x8]
100e1d140:     	ldr	x8, [x8, #0x30]
100e1d144:     	mov	x27, x0
100e1d148:     	mov	x0, x25
100e1d14c:     	blr	x8
100e1d150:     	mov	x0, x27
100e1d154:     	cbnz	x27, 0x100e1cfec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x218>
100e1d158:     	ldr	q0, [x21, #0x60]
100e1d15c:     	stur	q0, [x29, #-0x70]
100e1d160:     	ldr	x8, [x21, #0x70]
100e1d164:     	stur	x8, [x29, #-0x60]
100e1d168:     	stp	xzr, xzr, [x21, #0x68]
100e1d16c:     	str	xzr, [x21, #0x60]
100e1d170:     	mov	w1, #0x65               ; =101
100e1d174:     	ldur	q0, [x29, #-0x70]
100e1d178:     	str	q0, [sp, #0x40]
100e1d17c:     	ldur	x8, [x29, #-0x60]
100e1d180:     	str	x8, [sp, #0x50]
100e1d184:     	stp	xzr, xzr, [x29, #-0x68]
100e1d188:     	stur	xzr, [x29, #-0x70]
100e1d18c:     	ldr	x0, [x21, #0x140]
100e1d190:     	str	x26, [x21, #0x140]
100e1d194:     	cbz	x0, 0x100e1d1a8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x3d4>
100e1d198:     	ldr	x8, [x0]
100e1d19c:     	subs	x8, x8, #0x1
100e1d1a0:     	str	x8, [x0]
100e1d1a4:     	b.eq	0x100e1d1f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x41c>
100e1d1a8:     	ldr	q0, [sp, #0x40]
100e1d1ac:     	stur	q0, [x29, #-0x70]
100e1d1b0:     	ldr	x8, [sp, #0x50]
100e1d1b4:     	stur	x8, [x29, #-0x60]
100e1d1b8:     	mov	x25, x8
100e1d1bc:     	cbz	x8, 0x100e1d21c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x448>
100e1d1c0:     	ldr	x8, [x25, #0x18]
100e1d1c4:     	cmp	x8, x22
100e1d1c8:     	b.eq	0x100e1d258 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x484>
100e1d1cc:     	mov	x0, x22
100e1d1d0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1d1d4:     	str	x25, [x0, #0x10]
100e1d1d8:     	ldr	x8, [x25]
100e1d1dc:     	add	x8, x8, #0x1
100e1d1e0:     	str	x8, [x25]
100e1d1e4:     	ldur	x8, [x29, #-0x60]
100e1d1e8:     	cbnz	x8, 0x100e1d22c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x458>
100e1d1ec:     	b	0x100e1d254 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x480>
100e1d1f0:     	ldr	x8, [x0, #0x8]
100e1d1f4:     	ldr	x8, [x8, #0x30]
100e1d1f8:     	mov	x25, x1
100e1d1fc:     	blr	x8
100e1d200:     	mov	x1, x25
100e1d204:     	ldr	q0, [sp, #0x40]
100e1d208:     	stur	q0, [x29, #-0x70]
100e1d20c:     	ldr	x8, [sp, #0x50]
100e1d210:     	stur	x8, [x29, #-0x60]
100e1d214:     	mov	x25, x8
100e1d218:     	cbnz	x8, 0x100e1d1c0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x3ec>
100e1d21c:     	mov	x0, x22
100e1d220:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1d224:     	ldur	x8, [x29, #-0x60]
100e1d228:     	cbz	x8, 0x100e1d254 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x480>
100e1d22c:     	ldr	x9, [x8]
100e1d230:     	subs	x9, x9, #0x1
100e1d234:     	str	x9, [x8]
100e1d238:     	b.ne	0x100e1d254 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x480>
100e1d23c:     	ldr	x9, [x8, #0x8]
100e1d240:     	ldr	x9, [x9, #0x30]
100e1d244:     	mov	x25, x0
100e1d248:     	mov	x0, x8
100e1d24c:     	blr	x9
100e1d250:     	mov	x0, x25
100e1d254:     	stur	x0, [x29, #-0x60]
100e1d258:     	stp	x23, x24, [sp, #0x10]
100e1d25c:     	stp	x20, x19, [sp]
100e1d260:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e1d264:     	add	x1, x1, #0xc2b
100e1d268:     	mov	x0, x22
100e1d26c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e1d270:     	ldr	x0, [x28, #0x8c8]
100e1d274:     	cmp	x22, x0
100e1d278:     	b.ne	0x100e1d29c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x4c8>
100e1d27c:     	ldr	x8, [x0]
100e1d280:     	subs	x8, x8, #0x1
100e1d284:     	str	x8, [x0]
100e1d288:     	b.ne	0x100e1d298 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x4c4>
100e1d28c:     	ldr	x8, [x0, #0x8]
100e1d290:     	ldr	x8, [x8, #0x30]
100e1d294:     	blr	x8
100e1d298:     	str	xzr, [x28, #0x8c8]
100e1d29c:     	ldr	x8, [x21, #0x38]
100e1d2a0:     	ldr	x9, [x8, #0x8]
100e1d2a4:     	ldp	x22, x9, [x9, #0x28]
100e1d2a8:     	str	x9, [x8, #0x8]
100e1d2ac:     	mov	w8, #-0x1               ; =-1
100e1d2b0:     	str	w8, [x22, #0x40]
100e1d2b4:     	ldr	x0, [x22, #0x10]
100e1d2b8:     	cbz	x0, 0x100e1d2d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x4fc>
100e1d2bc:     	str	xzr, [x22, #0x10]
100e1d2c0:     	ldr	x8, [x0]
100e1d2c4:     	subs	x8, x8, #0x1
100e1d2c8:     	str	x8, [x0]
100e1d2cc:     	b.eq	0x100e1d45c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x688>
100e1d2d0:     	ldr	x8, [x22]
100e1d2d4:     	subs	x8, x8, #0x1
100e1d2d8:     	str	x8, [x22]
100e1d2dc:     	b.ne	0x100e1d2f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x51c>
100e1d2e0:     	ldr	x8, [x22, #0x8]
100e1d2e4:     	ldr	x8, [x8, #0x30]
100e1d2e8:     	mov	x0, x22
100e1d2ec:     	blr	x8
100e1d2f0:     	str	xzr, [x22, #0x88]
100e1d2f4:     	ldur	q0, [x29, #-0x70]
100e1d2f8:     	str	q0, [sp, #0x20]
100e1d2fc:     	ldur	x8, [x29, #-0x60]
100e1d300:     	str	x8, [sp, #0x30]
100e1d304:     	stp	xzr, xzr, [x29, #-0x70]
100e1d308:     	stur	xzr, [x29, #-0x60]
100e1d30c:     	cbz	x23, 0x100e1d330 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x55c>
100e1d310:     	ldr	x8, [x23]
100e1d314:     	subs	x8, x8, #0x1
100e1d318:     	str	x8, [x23]
100e1d31c:     	b.ne	0x100e1d330 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x55c>
100e1d320:     	ldr	x8, [x23, #0x8]
100e1d324:     	ldr	x8, [x8, #0x30]
100e1d328:     	mov	x0, x23
100e1d32c:     	blr	x8
100e1d330:     	cbz	x24, 0x100e1d354 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x580>
100e1d334:     	ldr	x8, [x24]
100e1d338:     	subs	x8, x8, #0x1
100e1d33c:     	str	x8, [x24]
100e1d340:     	b.ne	0x100e1d354 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x580>
100e1d344:     	ldr	x8, [x24, #0x8]
100e1d348:     	ldr	x8, [x8, #0x30]
100e1d34c:     	mov	x0, x24
100e1d350:     	blr	x8
100e1d354:     	ldr	q0, [sp, #0x20]
100e1d358:     	stur	q0, [x29, #-0x70]
100e1d35c:     	ldr	x8, [sp, #0x30]
100e1d360:     	stur	x8, [x29, #-0x60]
100e1d364:     	ldr	x8, [x20]
100e1d368:     	subs	x8, x8, #0x1
100e1d36c:     	str	x8, [x20]
100e1d370:     	b.eq	0x100e1d428 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x654>
100e1d374:     	ldr	x8, [x19]
100e1d378:     	subs	x8, x8, #0x1
100e1d37c:     	str	x8, [x19]
100e1d380:     	b.eq	0x100e1d448 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x674>
100e1d384:     	ldur	x8, [x29, #-0x60]
100e1d388:     	ldp	x0, x20, [x21, #0x60]
100e1d38c:     	ldr	x19, [x21, #0x70]
100e1d390:     	ldur	q0, [x29, #-0x70]
100e1d394:     	str	q0, [x21, #0x60]
100e1d398:     	str	x8, [x21, #0x70]
100e1d39c:     	cbz	x0, 0x100e1d3bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x5e8>
100e1d3a0:     	ldr	x8, [x0]
100e1d3a4:     	subs	x8, x8, #0x1
100e1d3a8:     	str	x8, [x0]
100e1d3ac:     	b.ne	0x100e1d3bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x5e8>
100e1d3b0:     	ldr	x8, [x0, #0x8]
100e1d3b4:     	ldr	x8, [x8, #0x30]
100e1d3b8:     	blr	x8
100e1d3bc:     	cbz	x20, 0x100e1d3e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x60c>
100e1d3c0:     	ldr	x8, [x20]
100e1d3c4:     	subs	x8, x8, #0x1
100e1d3c8:     	str	x8, [x20]
100e1d3cc:     	b.ne	0x100e1d3e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x60c>
100e1d3d0:     	ldr	x8, [x20, #0x8]
100e1d3d4:     	ldr	x8, [x8, #0x30]
100e1d3d8:     	mov	x0, x20
100e1d3dc:     	blr	x8
100e1d3e0:     	cbz	x19, 0x100e1d404 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x630>
100e1d3e4:     	ldr	x8, [x19]
100e1d3e8:     	subs	x8, x8, #0x1
100e1d3ec:     	str	x8, [x19]
100e1d3f0:     	b.ne	0x100e1d404 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x630>
100e1d3f4:     	ldr	x8, [x19, #0x8]
100e1d3f8:     	ldr	x8, [x8, #0x30]
100e1d3fc:     	mov	x0, x19
100e1d400:     	blr	x8
100e1d404:     	mov	x0, #0x0                ; =0
100e1d408:     	ldp	x29, x30, [sp, #0x110]
100e1d40c:     	ldp	x20, x19, [sp, #0x100]
100e1d410:     	ldp	x22, x21, [sp, #0xf0]
100e1d414:     	ldp	x24, x23, [sp, #0xe0]
100e1d418:     	ldp	x26, x25, [sp, #0xd0]
100e1d41c:     	ldp	x28, x27, [sp, #0xc0]
100e1d420:     	add	sp, sp, #0x120
100e1d424:     	ret
100e1d428:     	ldr	x8, [x20, #0x8]
100e1d42c:     	ldr	x8, [x8, #0x30]
100e1d430:     	mov	x0, x20
100e1d434:     	blr	x8
100e1d438:     	ldr	x8, [x19]
100e1d43c:     	subs	x8, x8, #0x1
100e1d440:     	str	x8, [x19]
100e1d444:     	b.ne	0x100e1d384 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x5b0>
100e1d448:     	ldr	x8, [x19, #0x8]
100e1d44c:     	ldr	x8, [x8, #0x30]
100e1d450:     	mov	x0, x19
100e1d454:     	blr	x8
100e1d458:     	b	0x100e1d384 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x5b0>
100e1d45c:     	ldr	x8, [x0, #0x8]
100e1d460:     	ldr	x8, [x8, #0x30]
100e1d464:     	blr	x8
100e1d468:     	ldr	x8, [x22]
100e1d46c:     	subs	x8, x8, #0x1
100e1d470:     	str	x8, [x22]
100e1d474:     	b.ne	0x100e1d2f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x51c>
100e1d478:     	b	0x100e1d2e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x50c>
100e1d47c:     	adrp	x28, 0x102622000 <__MergedGlobals.111+0x168>
100e1d480:     	b	0x100e1d174 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x3a0>
100e1d484:     	mov	x23, x0
100e1d488:     	bl	0x1024c2008 <_MAKE_ITERATOR>
100e1d48c:     	mov	x25, x0
100e1d490:     	ldr	x8, [x23]
100e1d494:     	subs	x8, x8, #0x1
100e1d498:     	str	x8, [x23]
100e1d49c:     	b.ne	0x100e1d4b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x6dc>
100e1d4a0:     	ldr	x8, [x23, #0x8]
100e1d4a4:     	ldr	x8, [x8, #0x30]
100e1d4a8:     	mov	x0, x23
100e1d4ac:     	blr	x8
100e1d4b0:     	cbz	x25, 0x100e1cefc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x128>
100e1d4b4:     	mov	x26, #0x0               ; =0
100e1d4b8:     	mov	x27, #0x0               ; =0
100e1d4bc:     	b	0x100e1d4d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x6fc>
100e1d4c0:     	ldr	x1, [x21, #0x90]
100e1d4c4:     	mov	x26, x24
100e1d4c8:     	mov	x27, x23
100e1d4cc:     	cbnz	x1, 0x100e1dca8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xed4>
100e1d4d0:     	ldr	x8, [x25, #0x8]
100e1d4d4:     	ldr	x8, [x8, #0xe0]
100e1d4d8:     	cbz	x8, 0x100e1d970 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xb9c>
100e1d4dc:     	mov	x0, x25
100e1d4e0:     	blr	x8
100e1d4e4:     	cbz	x0, 0x100e1d980 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xbac>
100e1d4e8:     	mov	x23, x0
100e1d4ec:     	cbz	x27, 0x100e1d58c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x7b8>
100e1d4f0:     	ldr	x8, [x27]
100e1d4f4:     	subs	x8, x8, #0x1
100e1d4f8:     	str	x8, [x27]
100e1d4fc:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1d500:     	ldr	x24, [x24, #0x3a0]
100e1d504:     	b.ne	0x100e1d518 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x744>
100e1d508:     	ldr	x8, [x27, #0x8]
100e1d50c:     	ldr	x8, [x8, #0x30]
100e1d510:     	mov	x0, x27
100e1d514:     	blr	x8
100e1d518:     	ldr	x8, [x23]
100e1d51c:     	add	x8, x8, #0x1
100e1d520:     	str	x8, [x23]
100e1d524:     	ldr	x8, [x27]
100e1d528:     	subs	x8, x8, #0x1
100e1d52c:     	str	x8, [x27]
100e1d530:     	b.ne	0x100e1d544 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x770>
100e1d534:     	ldr	x8, [x27, #0x8]
100e1d538:     	ldr	x8, [x8, #0x30]
100e1d53c:     	mov	x0, x27
100e1d540:     	blr	x8
100e1d544:     	cmp	x23, x24
100e1d548:     	b.eq	0x100e1d5a8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x7d4>
100e1d54c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1d550:     	ldr	x8, [x8, #0x380]
100e1d554:     	cmp	x23, x8
100e1d558:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1d55c:     	ldr	x8, [x8, #0x388]
100e1d560:     	ccmp	x23, x8, #0x4, ne
100e1d564:     	b.eq	0x100e1d5f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x81c>
100e1d568:     	ldr	x8, [x23, #0x8]
100e1d56c:     	ldr	x9, [x8, #0x60]
100e1d570:     	cbz	x9, 0x100e1d5b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x7dc>
100e1d574:     	ldr	x9, [x9, #0x48]
100e1d578:     	cbz	x9, 0x100e1d5b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x7dc>
100e1d57c:     	mov	x0, x23
100e1d580:     	blr	x9
100e1d584:     	sxtw	x0, w0
100e1d588:     	b	0x100e1d5e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x80c>
100e1d58c:     	ldr	x8, [x23]
100e1d590:     	add	x8, x8, #0x1
100e1d594:     	str	x8, [x23]
100e1d598:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1d59c:     	ldr	x24, [x24, #0x3a0]
100e1d5a0:     	cmp	x23, x24
100e1d5a4:     	b.ne	0x100e1d54c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x778>
100e1d5a8:     	mov	x8, x24
100e1d5ac:     	b	0x100e1d5fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x828>
100e1d5b0:     	ldr	x9, [x8, #0x70]
100e1d5b4:     	cbz	x9, 0x100e1d5c0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x7ec>
100e1d5b8:     	ldr	x9, [x9]
100e1d5bc:     	cbnz	x9, 0x100e1d5d8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x804>
100e1d5c0:     	ldr	x9, [x8, #0x68]
100e1d5c4:     	mov	x8, x23
100e1d5c8:     	cbz	x9, 0x100e1d5fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x828>
100e1d5cc:     	ldr	x9, [x9]
100e1d5d0:     	mov	x8, x23
100e1d5d4:     	cbz	x9, 0x100e1d5fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x828>
100e1d5d8:     	mov	x0, x23
100e1d5dc:     	blr	x9
100e1d5e0:     	mov	x8, x23
100e1d5e4:     	cmp	x0, #0x0
100e1d5e8:     	b.gt	0x100e1d5fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x828>
100e1d5ec:     	cbnz	x0, 0x100e1d814 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xa40>
100e1d5f0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e1d5f4:     	add	x8, x8, #0xf78
100e1d5f8:     	ldr	x8, [x8, #0x48]
100e1d5fc:     	mov	x0, x8
100e1d600:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e1d604:     	cbz	x0, 0x100e1d814 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xa40>
100e1d608:     	mov	x24, x0
100e1d60c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1d610:     	ldr	x2, [x8, #0x9b0]
100e1d614:     	mov	x0, x21
100e1d618:     	mov	x1, x24
100e1d61c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1d620:     	mov	x27, x0
100e1d624:     	ldr	x8, [x24]
100e1d628:     	subs	x8, x8, #0x1
100e1d62c:     	str	x8, [x24]
100e1d630:     	b.ne	0x100e1d644 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x870>
100e1d634:     	ldr	x8, [x24, #0x8]
100e1d638:     	ldr	x8, [x8, #0x30]
100e1d63c:     	mov	x0, x24
100e1d640:     	blr	x8
100e1d644:     	cbz	x27, 0x100e1d814 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xa40>
100e1d648:     	mov	w8, #0x61               ; =97
100e1d64c:     	str	w8, [x22, #0x28]
100e1d650:     	mov	x0, x21
100e1d654:     	mov	x1, x27
100e1d658:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e1d65c:     	mov	x24, x0
100e1d660:     	ldr	x8, [x27]
100e1d664:     	subs	x8, x8, #0x1
100e1d668:     	str	x8, [x27]
100e1d66c:     	b.ne	0x100e1d680 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x8ac>
100e1d670:     	ldr	x8, [x27, #0x8]
100e1d674:     	ldr	x8, [x8, #0x30]
100e1d678:     	mov	x0, x27
100e1d67c:     	blr	x8
100e1d680:     	cbz	x24, 0x100e1d814 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xa40>
100e1d684:     	cbz	x26, 0x100e1d6a8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x8d4>
100e1d688:     	ldr	x8, [x26]
100e1d68c:     	subs	x8, x8, #0x1
100e1d690:     	str	x8, [x26]
100e1d694:     	b.ne	0x100e1d6a8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x8d4>
100e1d698:     	ldr	x8, [x26, #0x8]
100e1d69c:     	ldr	x8, [x8, #0x30]
100e1d6a0:     	mov	x0, x26
100e1d6a4:     	blr	x8
100e1d6a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1d6ac:     	ldr	x8, [x8, #0x3a0]
100e1d6b0:     	cmp	x24, x8
100e1d6b4:     	b.eq	0x100e1d738 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x964>
100e1d6b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1d6bc:     	ldr	x8, [x8, #0x380]
100e1d6c0:     	cmp	x24, x8
100e1d6c4:     	b.eq	0x100e1d7c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x9f4>
100e1d6c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1d6cc:     	ldr	x8, [x8, #0x388]
100e1d6d0:     	cmp	x24, x8
100e1d6d4:     	b.eq	0x100e1d7c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x9f4>
100e1d6d8:     	ldr	x8, [x24, #0x8]
100e1d6dc:     	ldr	x9, [x8, #0x60]
100e1d6e0:     	cbz	x9, 0x100e1d6fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x928>
100e1d6e4:     	ldr	x9, [x9, #0x48]
100e1d6e8:     	cbz	x9, 0x100e1d6fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x928>
100e1d6ec:     	mov	x0, x24
100e1d6f0:     	blr	x9
100e1d6f4:     	sxtw	x0, w0
100e1d6f8:     	b	0x100e1d730 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x95c>
100e1d6fc:     	ldr	x9, [x8, #0x70]
100e1d700:     	cbz	x9, 0x100e1d718 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x944>
100e1d704:     	ldr	x9, [x9]
100e1d708:     	cbz	x9, 0x100e1d718 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x944>
100e1d70c:     	mov	x0, x24
100e1d710:     	blr	x9
100e1d714:     	b	0x100e1d730 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x95c>
100e1d718:     	ldr	x8, [x8, #0x68]
100e1d71c:     	cbz	x8, 0x100e1d738 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x964>
100e1d720:     	ldr	x8, [x8]
100e1d724:     	cbz	x8, 0x100e1d738 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x964>
100e1d728:     	mov	x0, x24
100e1d72c:     	blr	x8
100e1d730:     	cmp	x0, #0x0
100e1d734:     	b.le	0x100e1d7c4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x9f0>
100e1d738:     	cbz	x20, 0x100e1d858 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xa84>
100e1d73c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1d740:     	ldr	x2, [x8, #0x960]
100e1d744:     	mov	x0, x21
100e1d748:     	mov	x1, x20
100e1d74c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1d750:     	cbz	x0, 0x100e1d838 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xa64>
100e1d754:     	mov	x26, x0
100e1d758:     	mov	w8, #0x63               ; =99
100e1d75c:     	str	w8, [x22, #0x28]
100e1d760:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1d764:     	ldr	x2, [x8, #0xa50]
100e1d768:     	mov	x0, x21
100e1d76c:     	mov	x1, x26
100e1d770:     	mov	x3, x24
100e1d774:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e1d778:     	ldr	x8, [x26]
100e1d77c:     	subs	x8, x8, #0x1
100e1d780:     	str	x8, [x26]
100e1d784:     	b.ne	0x100e1d7a0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x9cc>
100e1d788:     	ldr	x8, [x26, #0x8]
100e1d78c:     	ldr	x8, [x8, #0x30]
100e1d790:     	mov	x27, x0
100e1d794:     	mov	x0, x26
100e1d798:     	blr	x8
100e1d79c:     	mov	x0, x27
100e1d7a0:     	cbz	x0, 0x100e1d838 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xa64>
100e1d7a4:     	ldr	x8, [x0]
100e1d7a8:     	subs	x8, x8, #0x1
100e1d7ac:     	str	x8, [x0]
100e1d7b0:     	b.ne	0x100e1d7c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x9f4>
100e1d7b4:     	ldr	x8, [x0, #0x8]
100e1d7b8:     	ldr	x8, [x8, #0x30]
100e1d7bc:     	blr	x8
100e1d7c0:     	b	0x100e1d7c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x9f4>
100e1d7c4:     	cbnz	x0, 0x100e1d92c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xb58>
100e1d7c8:     	ldr	x26, [x21, #0x10]
100e1d7cc:     	ldr	x8, [x26, #0x28]
100e1d7d0:     	add	x8, x8, #0x160
100e1d7d4:     	ldar	w8, [x8]
100e1d7d8:     	cbnz	w8, 0x100e1d7e8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xa14>
100e1d7dc:     	add	x8, x26, #0x78
100e1d7e0:     	ldar	w8, [x8]
100e1d7e4:     	cbz	w8, 0x100e1d7f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xa24>
100e1d7e8:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100e1d7ec:     	tbz	w0, #0x1f, 0x100e1d7f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xa24>
100e1d7f0:     	ldur	x8, [x21, #0x60]
100e1d7f4:     	cbnz	x8, 0x100e1dcb8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xee4>
100e1d7f8:     	add	x8, x26, #0x68
100e1d7fc:     	ldar	w8, [x8]
100e1d800:     	cbz	w8, 0x100e1d4c0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x6ec>
100e1d804:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100e1d808:     	mov	x0, x21
100e1d80c:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100e1d810:     	b	0x100e1d4c0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x6ec>
100e1d814:     	ldr	q0, [x21, #0x60]
100e1d818:     	stur	q0, [x29, #-0x70]
100e1d81c:     	ldr	x8, [x21, #0x70]
100e1d820:     	stur	x8, [x29, #-0x60]
100e1d824:     	stp	xzr, xzr, [x21, #0x68]
100e1d828:     	stur	xzr, [x21, #0x60]
100e1d82c:     	mov	w1, #0x61               ; =97
100e1d830:     	mov	x24, x26
100e1d834:     	b	0x100e1dcd0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xefc>
100e1d838:     	ldr	q0, [x21, #0x60]
100e1d83c:     	stur	q0, [x29, #-0x70]
100e1d840:     	ldr	x8, [x21, #0x70]
100e1d844:     	stur	x8, [x29, #-0x60]
100e1d848:     	stp	xzr, xzr, [x21, #0x68]
100e1d84c:     	stur	xzr, [x21, #0x60]
100e1d850:     	mov	w1, #0x63               ; =99
100e1d854:     	b	0x100e1dcd0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xefc>
100e1d858:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1d85c:     	ldr	x2, [x8, #0xa48]
100e1d860:     	sub	x1, x29, #0x70
100e1d864:     	mov	x0, x21
100e1d868:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e1d86c:     	ldur	x8, [x29, #-0x70]
100e1d870:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1d874:     	ldr	x9, [x9, #0x388]
100e1d878:     	cmp	x8, x9
100e1d87c:     	b.eq	0x100e1d89c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xac8>
100e1d880:     	cbz	x8, 0x100e1d89c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xac8>
100e1d884:     	sub	x8, x29, #0x70
100e1d888:     	sub	x1, x29, #0x70
100e1d88c:     	orr	x2, x8, #0x8
100e1d890:     	add	x3, x8, #0x10
100e1d894:     	mov	x0, x21
100e1d898:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e1d89c:     	ldur	x26, [x29, #-0x68]
100e1d8a0:     	ldr	x27, [x21, #0x140]
100e1d8a4:     	mov	w1, #0x63               ; =99
100e1d8a8:     	cmp	x27, x26
100e1d8ac:     	b.eq	0x100e1dcd0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xefc>
100e1d8b0:     	cbz	x27, 0x100e1dcd0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xefc>
100e1d8b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1d8b8:     	ldr	x8, [x8, #0x388]
100e1d8bc:     	cmp	x27, x8
100e1d8c0:     	b.eq	0x100e1dcd0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xefc>
100e1d8c4:     	mov	x0, x27
100e1d8c8:     	mov	x8, x0
100e1d8cc:     	ldr	x0, [x0, #0x30]
100e1d8d0:     	cbz	x0, 0x100e1d8fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xb28>
100e1d8d4:     	cmp	x0, x26
100e1d8d8:     	b.ne	0x100e1d8c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xaf4>
100e1d8dc:     	str	xzr, [x8, #0x30]
100e1d8e0:     	ldr	x8, [x0]
100e1d8e4:     	subs	x8, x8, #0x1
100e1d8e8:     	str	x8, [x0]
100e1d8ec:     	b.ne	0x100e1d8fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xb28>
100e1d8f0:     	ldr	x8, [x0, #0x8]
100e1d8f4:     	ldr	x8, [x8, #0x30]
100e1d8f8:     	blr	x8
100e1d8fc:     	ldr	x8, [x27]
100e1d900:     	add	x8, x8, #0x1
100e1d904:     	str	x8, [x27]
100e1d908:     	ldr	x0, [x26, #0x30]
100e1d90c:     	str	x27, [x26, #0x30]
100e1d910:     	cbz	x0, 0x100e1d924 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xb50>
100e1d914:     	ldr	x8, [x0]
100e1d918:     	subs	x8, x8, #0x1
100e1d91c:     	str	x8, [x0]
100e1d920:     	b.eq	0x100e1d94c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xb78>
100e1d924:     	mov	w1, #0x63               ; =99
100e1d928:     	b	0x100e1dcd0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xefc>
100e1d92c:     	ldr	q0, [x21, #0x60]
100e1d930:     	stur	q0, [x29, #-0x70]
100e1d934:     	ldr	x8, [x21, #0x70]
100e1d938:     	stur	x8, [x29, #-0x60]
100e1d93c:     	stp	xzr, xzr, [x21, #0x68]
100e1d940:     	stur	xzr, [x21, #0x60]
100e1d944:     	mov	w1, #0x62               ; =98
100e1d948:     	b	0x100e1dcd0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xefc>
100e1d94c:     	ldr	x8, [x0, #0x8]
100e1d950:     	ldr	x8, [x8, #0x30]
100e1d954:     	blr	x8
100e1d958:     	mov	w1, #0x63               ; =99
100e1d95c:     	b	0x100e1dcd0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xefc>
100e1d960:     	mov	w1, #0x5f               ; =95
100e1d964:     	ldur	x8, [x29, #-0x60]
100e1d968:     	cbnz	x8, 0x100e1d024 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x250>
100e1d96c:     	b	0x100e1d174 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x3a0>
100e1d970:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e1d974:     	add	x0, x0, #0x9c7
100e1d978:     	mov	x1, x25
100e1d97c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e1d980:     	mov	x0, x21
100e1d984:     	bl	0x100e1b46c <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e1d988:     	tbz	w0, #0x0, 0x100e1db58 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xd84>
100e1d98c:     	cbz	x27, 0x100e1d9b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xbdc>
100e1d990:     	ldr	x8, [x27]
100e1d994:     	subs	x8, x8, #0x1
100e1d998:     	str	x8, [x27]
100e1d99c:     	b.ne	0x100e1d9b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xbdc>
100e1d9a0:     	ldr	x8, [x27, #0x8]
100e1d9a4:     	ldr	x8, [x8, #0x30]
100e1d9a8:     	mov	x0, x27
100e1d9ac:     	blr	x8
100e1d9b0:     	ldr	x8, [x25]
100e1d9b4:     	subs	x8, x8, #0x1
100e1d9b8:     	str	x8, [x25]
100e1d9bc:     	b.ne	0x100e1d9d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xbfc>
100e1d9c0:     	ldr	x8, [x25, #0x8]
100e1d9c4:     	ldr	x8, [x8, #0x30]
100e1d9c8:     	mov	x0, x25
100e1d9cc:     	blr	x8
100e1d9d0:     	cbz	x20, 0x100e1dbb0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xddc>
100e1d9d4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1d9d8:     	ldr	x2, [x8, #0x960]
100e1d9dc:     	mov	x0, x21
100e1d9e0:     	mov	x1, x20
100e1d9e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1d9e8:     	cbz	x0, 0x100e1db80 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xdac>
100e1d9ec:     	mov	x23, x0
100e1d9f0:     	mov	w8, #0x65               ; =101
100e1d9f4:     	str	w8, [x22, #0x28]
100e1d9f8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1d9fc:     	add	x8, x8, #0xa50
100e1da00:     	ldp	x2, x8, [x8]
100e1da04:     	ldr	x3, [x8, #0x18]
100e1da08:     	mov	x0, x21
100e1da0c:     	mov	x1, x23
100e1da10:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e1da14:     	ldr	x8, [x23]
100e1da18:     	subs	x8, x8, #0x1
100e1da1c:     	str	x8, [x23]
100e1da20:     	b.ne	0x100e1da3c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xc68>
100e1da24:     	ldr	x8, [x23, #0x8]
100e1da28:     	ldr	x8, [x8, #0x30]
100e1da2c:     	mov	x24, x0
100e1da30:     	mov	x0, x23
100e1da34:     	blr	x8
100e1da38:     	mov	x0, x24
100e1da3c:     	cbz	x0, 0x100e1db80 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xdac>
100e1da40:     	ldr	x8, [x0]
100e1da44:     	subs	x8, x8, #0x1
100e1da48:     	str	x8, [x0]
100e1da4c:     	b.ne	0x100e1da5c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xc88>
100e1da50:     	ldr	x8, [x0, #0x8]
100e1da54:     	ldr	x8, [x8, #0x30]
100e1da58:     	blr	x8
100e1da5c:     	ldr	x8, [x21, #0x38]
100e1da60:     	ldr	x9, [x8, #0x8]
100e1da64:     	ldp	x21, x9, [x9, #0x28]
100e1da68:     	str	x9, [x8, #0x8]
100e1da6c:     	mov	w8, #-0x1               ; =-1
100e1da70:     	str	w8, [x21, #0x40]
100e1da74:     	ldr	x0, [x21, #0x10]
100e1da78:     	cbz	x0, 0x100e1da9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xcc8>
100e1da7c:     	str	xzr, [x21, #0x10]
100e1da80:     	ldr	x8, [x0]
100e1da84:     	subs	x8, x8, #0x1
100e1da88:     	str	x8, [x0]
100e1da8c:     	b.ne	0x100e1da9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xcc8>
100e1da90:     	ldr	x8, [x0, #0x8]
100e1da94:     	ldr	x8, [x8, #0x30]
100e1da98:     	blr	x8
100e1da9c:     	ldr	x8, [x21]
100e1daa0:     	subs	x8, x8, #0x1
100e1daa4:     	str	x8, [x21]
100e1daa8:     	b.ne	0x100e1dabc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xce8>
100e1daac:     	ldr	x8, [x21, #0x8]
100e1dab0:     	ldr	x8, [x8, #0x30]
100e1dab4:     	mov	x0, x21
100e1dab8:     	blr	x8
100e1dabc:     	str	xzr, [x21, #0x88]
100e1dac0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1dac4:     	ldr	x9, [x9, #0x388]
100e1dac8:     	ldr	x8, [x9]
100e1dacc:     	add	x8, x8, #0x1
100e1dad0:     	str	x8, [x9]
100e1dad4:     	cbz	x27, 0x100e1daf8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xd24>
100e1dad8:     	ldr	x8, [x27]
100e1dadc:     	subs	x8, x8, #0x1
100e1dae0:     	str	x8, [x27]
100e1dae4:     	b.ne	0x100e1daf8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xd24>
100e1dae8:     	ldr	x8, [x27, #0x8]
100e1daec:     	ldr	x8, [x8, #0x30]
100e1daf0:     	mov	x0, x27
100e1daf4:     	blr	x8
100e1daf8:     	cbz	x26, 0x100e1db1c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xd48>
100e1dafc:     	ldr	x8, [x26]
100e1db00:     	subs	x8, x8, #0x1
100e1db04:     	str	x8, [x26]
100e1db08:     	b.ne	0x100e1db1c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xd48>
100e1db0c:     	ldr	x8, [x26, #0x8]
100e1db10:     	ldr	x8, [x8, #0x30]
100e1db14:     	mov	x0, x26
100e1db18:     	blr	x8
100e1db1c:     	ldr	x8, [x20]
100e1db20:     	subs	x8, x8, #0x1
100e1db24:     	str	x8, [x20]
100e1db28:     	b.ne	0x100e1db3c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xd68>
100e1db2c:     	ldr	x8, [x20, #0x8]
100e1db30:     	ldr	x8, [x8, #0x30]
100e1db34:     	mov	x0, x20
100e1db38:     	blr	x8
100e1db3c:     	ldr	x8, [x19]
100e1db40:     	subs	x8, x8, #0x1
100e1db44:     	str	x8, [x19]
100e1db48:     	b.eq	0x100e1dc8c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xeb8>
100e1db4c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1db50:     	ldr	x0, [x0, #0x388]
100e1db54:     	b	0x100e1d408 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x634>
100e1db58:     	ldr	q0, [x21, #0x60]
100e1db5c:     	stur	q0, [x29, #-0x70]
100e1db60:     	ldr	x8, [x21, #0x70]
100e1db64:     	stur	x8, [x29, #-0x60]
100e1db68:     	stp	xzr, xzr, [x21, #0x68]
100e1db6c:     	stur	xzr, [x21, #0x60]
100e1db70:     	mov	w1, #0x60               ; =96
100e1db74:     	mov	x23, x27
100e1db78:     	mov	x24, x26
100e1db7c:     	b	0x100e1dcd0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xefc>
100e1db80:     	ldr	q0, [x21, #0x60]
100e1db84:     	stur	q0, [x29, #-0x70]
100e1db88:     	ldr	x8, [x21, #0x70]
100e1db8c:     	stur	x8, [x29, #-0x60]
100e1db90:     	stp	xzr, xzr, [x21, #0x68]
100e1db94:     	stur	xzr, [x21, #0x60]
100e1db98:     	mov	w1, #0x65               ; =101
100e1db9c:     	mov	x24, x26
100e1dba0:     	mov	x23, x27
100e1dba4:     	ldur	x25, [x29, #-0x60]
100e1dba8:     	cbnz	x25, 0x100e1d1c0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x3ec>
100e1dbac:     	b	0x100e1d21c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x448>
100e1dbb0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1dbb4:     	ldr	x2, [x8, #0xa48]
100e1dbb8:     	sub	x1, x29, #0x70
100e1dbbc:     	mov	x0, x21
100e1dbc0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e1dbc4:     	ldur	x8, [x29, #-0x70]
100e1dbc8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1dbcc:     	ldr	x9, [x9, #0x388]
100e1dbd0:     	cmp	x8, x9
100e1dbd4:     	b.eq	0x100e1dbf4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xe20>
100e1dbd8:     	cbz	x8, 0x100e1dbf4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xe20>
100e1dbdc:     	sub	x8, x29, #0x70
100e1dbe0:     	sub	x1, x29, #0x70
100e1dbe4:     	orr	x2, x8, #0x8
100e1dbe8:     	add	x3, x8, #0x10
100e1dbec:     	mov	x0, x21
100e1dbf0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e1dbf4:     	ldur	x23, [x29, #-0x68]
100e1dbf8:     	ldr	x24, [x21, #0x140]
100e1dbfc:     	mov	w1, #0x65               ; =101
100e1dc00:     	cmp	x24, x23
100e1dc04:     	b.eq	0x100e1db9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xdc8>
100e1dc08:     	cbz	x24, 0x100e1db9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xdc8>
100e1dc0c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1dc10:     	ldr	x8, [x8, #0x388]
100e1dc14:     	cmp	x24, x8
100e1dc18:     	b.eq	0x100e1db9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xdc8>
100e1dc1c:     	mov	x0, x24
100e1dc20:     	mov	x8, x0
100e1dc24:     	ldr	x0, [x0, #0x30]
100e1dc28:     	cbz	x0, 0x100e1dc54 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xe80>
100e1dc2c:     	cmp	x0, x23
100e1dc30:     	b.ne	0x100e1dc20 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xe4c>
100e1dc34:     	str	xzr, [x8, #0x30]
100e1dc38:     	ldr	x8, [x0]
100e1dc3c:     	subs	x8, x8, #0x1
100e1dc40:     	str	x8, [x0]
100e1dc44:     	b.ne	0x100e1dc54 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xe80>
100e1dc48:     	ldr	x8, [x0, #0x8]
100e1dc4c:     	ldr	x8, [x8, #0x30]
100e1dc50:     	blr	x8
100e1dc54:     	ldr	x8, [x24]
100e1dc58:     	add	x8, x8, #0x1
100e1dc5c:     	str	x8, [x24]
100e1dc60:     	ldr	x0, [x23, #0x30]
100e1dc64:     	str	x24, [x23, #0x30]
100e1dc68:     	cbz	x0, 0x100e1db98 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xdc4>
100e1dc6c:     	ldr	x8, [x0]
100e1dc70:     	subs	x8, x8, #0x1
100e1dc74:     	str	x8, [x0]
100e1dc78:     	b.ne	0x100e1db98 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xdc4>
100e1dc7c:     	ldr	x8, [x0, #0x8]
100e1dc80:     	ldr	x8, [x8, #0x30]
100e1dc84:     	blr	x8
100e1dc88:     	b	0x100e1db98 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xdc4>
100e1dc8c:     	ldr	x8, [x19, #0x8]
100e1dc90:     	ldr	x8, [x8, #0x30]
100e1dc94:     	mov	x0, x19
100e1dc98:     	blr	x8
100e1dc9c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1dca0:     	ldr	x0, [x0, #0x388]
100e1dca4:     	b	0x100e1d408 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x634>
100e1dca8:     	str	xzr, [x21, #0x90]
100e1dcac:     	mov	x0, x21
100e1dcb0:     	bl	0x100e1b6a8 <_SET_CURRENT_EXCEPTION_TYPE0>
100e1dcb4:     	ldr	x8, [x21, #0x60]
100e1dcb8:     	stur	x8, [x29, #-0x70]
100e1dcbc:     	ldur	q0, [x21, #0x68]
100e1dcc0:     	stur	q0, [x29, #-0x68]
100e1dcc4:     	stp	xzr, xzr, [x21, #0x60]
100e1dcc8:     	stur	xzr, [x21, #0x70]
100e1dccc:     	mov	w1, #0x60               ; =96
100e1dcd0:     	ldur	q0, [x29, #-0x70]
100e1dcd4:     	str	q0, [sp, #0x80]
100e1dcd8:     	ldur	x8, [x29, #-0x60]
100e1dcdc:     	str	x8, [sp, #0x90]
100e1dce0:     	stp	xzr, xzr, [x29, #-0x68]
100e1dce4:     	stur	xzr, [x29, #-0x70]
100e1dce8:     	cbz	x23, 0x100e1dd14 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xf40>
100e1dcec:     	ldr	x8, [x23]
100e1dcf0:     	subs	x8, x8, #0x1
100e1dcf4:     	str	x8, [x23]
100e1dcf8:     	b.ne	0x100e1dd14 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xf40>
100e1dcfc:     	ldr	x8, [x23, #0x8]
100e1dd00:     	ldr	x8, [x8, #0x30]
100e1dd04:     	mov	x0, x23
100e1dd08:     	mov	x26, x1
100e1dd0c:     	blr	x8
100e1dd10:     	mov	x1, x26
100e1dd14:     	ldr	x8, [x25]
100e1dd18:     	subs	x8, x8, #0x1
100e1dd1c:     	str	x8, [x25]
100e1dd20:     	b.ne	0x100e1dd3c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0xf68>
100e1dd24:     	ldr	x8, [x25, #0x8]
100e1dd28:     	ldr	x8, [x8, #0x30]
100e1dd2c:     	mov	x0, x25
100e1dd30:     	mov	x25, x1
100e1dd34:     	blr	x8
100e1dd38:     	mov	x1, x25
100e1dd3c:     	ldr	q0, [sp, #0x80]
100e1dd40:     	stur	q0, [x29, #-0x70]
100e1dd44:     	ldr	x8, [sp, #0x90]
100e1dd48:     	stur	x8, [x29, #-0x60]
100e1dd4c:     	b	0x100e1cf20 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__7__read_stdout+0x14c>

0000000100e1de20 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process>:
100e1de20:     	sub	sp, sp, #0x1a0
100e1de24:     	stp	x28, x27, [sp, #0x140]
100e1de28:     	stp	x26, x25, [sp, #0x150]
100e1de2c:     	stp	x24, x23, [sp, #0x160]
100e1de30:     	stp	x22, x21, [sp, #0x170]
100e1de34:     	stp	x20, x19, [sp, #0x180]
100e1de38:     	stp	x29, x30, [sp, #0x190]
100e1de3c:     	add	x29, sp, #0x190
100e1de40:     	mov	x20, x0
100e1de44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1de48:     	ldr	x8, [x8, #0x10]
100e1de4c:     	ldr	x8, [x8]
100e1de50:     	stur	x8, [x29, #-0x60]
100e1de54:     	ldr	x19, [x2]
100e1de58:     	stp	xzr, xzr, [sp, #0xa0]
100e1de5c:     	str	xzr, [sp, #0xb0]
100e1de60:     	adrp	x26, 0x102622000 <__MergedGlobals.111+0x168>
100e1de64:     	ldr	x21, [x26, #0x8d0]
100e1de68:     	cbz	x21, 0x100e1dea8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x88>
100e1de6c:     	ldr	x8, [x21]
100e1de70:     	cmp	x8, #0x2
100e1de74:     	b.lt	0x100e1de84 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x64>
100e1de78:     	sub	x8, x8, #0x1
100e1de7c:     	str	x8, [x21]
100e1de80:     	b	0x100e1dea8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x88>
100e1de84:     	ldr	x9, [x21, #0x10]
100e1de88:     	cbz	x9, 0x100e1ded0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xb0>
100e1de8c:     	subs	x8, x8, #0x1
100e1de90:     	str	x8, [x21]
100e1de94:     	b.ne	0x100e1dea8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x88>
100e1de98:     	ldr	x8, [x21, #0x8]
100e1de9c:     	ldr	x8, [x8, #0x30]
100e1dea0:     	mov	x0, x21
100e1dea4:     	blr	x8
100e1dea8:     	adrp	x22, 0x102622000 <__MergedGlobals.111+0x168>
100e1deac:     	add	x22, x22, #0x830
100e1deb0:     	ldr	x1, [x22]
100e1deb4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e1deb8:     	ldr	x2, [x8, #0xdd0]
100e1debc:     	mov	x0, x20
100e1dec0:     	mov	w3, #0x30               ; =48
100e1dec4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e1dec8:     	mov	x21, x0
100e1decc:     	str	x0, [x22, #0xa0]
100e1ded0:     	ldr	x9, [x20, #0x38]
100e1ded4:     	add	x10, x21, #0x58
100e1ded8:     	ldr	x8, [x9, #0x8]
100e1dedc:     	str	x8, [x21, #0x88]
100e1dee0:     	str	x10, [x9, #0x8]
100e1dee4:     	cbz	x8, 0x100e1df30 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x110>
100e1dee8:     	ldrb	w9, [x8, #0x45]
100e1deec:     	cmp	w9, #0x1
100e1def0:     	b.eq	0x100e1df10 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xf0>
100e1def4:     	ldr	x9, [x8, #0x38]
100e1def8:     	ldr	x10, [x8, #0x20]
100e1defc:     	ldrsw	x11, [x10, #0xa8]
100e1df00:     	add	x10, x10, x11, lsl #1
100e1df04:     	add	x10, x10, #0xb8
100e1df08:     	cmp	x9, x10
100e1df0c:     	b.lo	0x100e1df30 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x110>
100e1df10:     	ldr	x9, [x21, #0x80]
100e1df14:     	cbz	x9, 0x100e1df30 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x110>
100e1df18:     	ldr	x8, [x8, #0x28]
100e1df1c:     	str	x8, [x9, #0x10]
100e1df20:     	cbz	x8, 0x100e1df30 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x110>
100e1df24:     	ldr	x9, [x8]
100e1df28:     	add	x9, x9, #0x1
100e1df2c:     	str	x9, [x8]
100e1df30:     	str	wzr, [x21, #0x40]
100e1df34:     	ldr	x8, [x21]
100e1df38:     	add	x8, x8, #0x1
100e1df3c:     	str	x8, [x21]
100e1df40:     	adrp	x25, 0x102622000 <__MergedGlobals.111+0x168>
100e1df44:     	ldr	x2, [x25, #0x948]
100e1df48:     	mov	x0, x20
100e1df4c:     	mov	x1, x19
100e1df50:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1df54:     	cbz	x0, 0x100e1df7c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x15c>
100e1df58:     	ldr	x8, [x0]
100e1df5c:     	subs	x8, x8, #0x1
100e1df60:     	str	x8, [x0]
100e1df64:     	b.eq	0x100e1df8c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x16c>
100e1df68:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1df6c:     	ldr	x24, [x24, #0x388]
100e1df70:     	cmp	x0, x24
100e1df74:     	b.ne	0x100e1dfac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x18c>
100e1df78:     	b	0x100e1e010 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1f0>
100e1df7c:     	mov	x25, #0x0               ; =0
100e1df80:     	mov	x24, #0x0               ; =0
100e1df84:     	mov	x23, #0x0               ; =0
100e1df88:     	b	0x100e1e0d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2b0>
100e1df8c:     	ldr	x8, [x0, #0x8]
100e1df90:     	ldr	x8, [x8, #0x30]
100e1df94:     	mov	x22, x0
100e1df98:     	blr	x8
100e1df9c:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1dfa0:     	ldr	x24, [x24, #0x388]
100e1dfa4:     	cmp	x22, x24
100e1dfa8:     	b.eq	0x100e1e010 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1f0>
100e1dfac:     	ldr	x2, [x25, #0x948]
100e1dfb0:     	mov	x0, x20
100e1dfb4:     	mov	x1, x19
100e1dfb8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1dfbc:     	mov	x23, x0
100e1dfc0:     	cbz	x0, 0x100e1e0c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2a8>
100e1dfc4:     	mov	w8, #0x68               ; =104
100e1dfc8:     	str	w8, [x21, #0x28]
100e1dfcc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1dfd0:     	ldr	x2, [x8, #0x9f8]
100e1dfd4:     	mov	x0, x20
100e1dfd8:     	mov	x1, x23
100e1dfdc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e1dfe0:     	mov	x22, x0
100e1dfe4:     	ldr	x8, [x23]
100e1dfe8:     	subs	x8, x8, #0x1
100e1dfec:     	str	x8, [x23]
100e1dff0:     	b.eq	0x100e1e3ec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x5cc>
100e1dff4:     	cbz	x22, 0x100e1e400 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x5e0>
100e1dff8:     	ldr	x8, [x22]
100e1dffc:     	subs	x8, x8, #0x1
100e1e000:     	str	x8, [x22]
100e1e004:     	b.eq	0x100e1e43c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x61c>
100e1e008:     	cmp	x22, x24
100e1e00c:     	b.eq	0x100e1e454 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x634>
100e1e010:     	mov	w8, #0x6a               ; =106
100e1e014:     	str	w8, [x21, #0x28]
100e1e018:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1e01c:     	ldr	x2, [x8, #0xa30]
100e1e020:     	mov	x0, x20
100e1e024:     	mov	x1, x19
100e1e028:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e1e02c:     	cbz	x0, 0x100e1e3bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x59c>
100e1e030:     	ldr	x8, [x0]
100e1e034:     	subs	x8, x8, #0x1
100e1e038:     	str	x8, [x0]
100e1e03c:     	b.ne	0x100e1e04c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x22c>
100e1e040:     	ldr	x8, [x0, #0x8]
100e1e044:     	ldr	x8, [x8, #0x30]
100e1e048:     	blr	x8
100e1e04c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1e050:     	ldr	x2, [x8, #0xa60]
100e1e054:     	mov	x0, x20
100e1e058:     	mov	x1, x19
100e1e05c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1e060:     	mov	x22, x0
100e1e064:     	cbz	x0, 0x100e1e410 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x5f0>
100e1e068:     	mov	x0, x20
100e1e06c:     	mov	x1, x22
100e1e070:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100e1e074:     	cbz	x0, 0x100e1e570 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x750>
100e1e078:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1e07c:     	ldr	x8, [x8, #0x3a0]
100e1e080:     	cmp	x0, x8
100e1e084:     	b.eq	0x100e1e544 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x724>
100e1e088:     	mov	w23, #0x0               ; =0
100e1e08c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1e090:     	ldr	x8, [x8, #0x380]
100e1e094:     	cmp	x0, x8
100e1e098:     	b.eq	0x100e1e548 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x728>
100e1e09c:     	cmp	x0, x24
100e1e0a0:     	b.eq	0x100e1e548 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x728>
100e1e0a4:     	ldr	x8, [x0, #0x8]
100e1e0a8:     	ldr	x9, [x8, #0x60]
100e1e0ac:     	cbz	x9, 0x100e1e500 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x6e0>
100e1e0b0:     	ldr	x9, [x9, #0x48]
100e1e0b4:     	cbz	x9, 0x100e1e500 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x6e0>
100e1e0b8:     	mov	x24, x0
100e1e0bc:     	blr	x9
100e1e0c0:     	sxtw	x0, w0
100e1e0c4:     	b	0x100e1e534 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x714>
100e1e0c8:     	mov	x25, #0x0               ; =0
100e1e0cc:     	mov	x24, #0x0               ; =0
100e1e0d0:     	mov	x22, #0x0               ; =0
100e1e0d4:     	ldr	q0, [x20, #0x60]
100e1e0d8:     	str	q0, [sp, #0xa0]
100e1e0dc:     	ldr	x8, [x20, #0x70]
100e1e0e0:     	str	x8, [sp, #0xb0]
100e1e0e4:     	stp	xzr, xzr, [x20, #0x68]
100e1e0e8:     	str	xzr, [x20, #0x60]
100e1e0ec:     	mov	w1, #0x68               ; =104
100e1e0f0:     	ldr	x27, [sp, #0xb0]
100e1e0f4:     	cbz	x27, 0x100e1e128 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x308>
100e1e0f8:     	ldr	x8, [x27, #0x18]
100e1e0fc:     	cmp	x8, x21
100e1e100:     	b.eq	0x100e1e164 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x344>
100e1e104:     	mov	x0, x21
100e1e108:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1e10c:     	str	x27, [x0, #0x10]
100e1e110:     	ldr	x8, [x27]
100e1e114:     	add	x8, x8, #0x1
100e1e118:     	str	x8, [x27]
100e1e11c:     	ldr	x8, [sp, #0xb0]
100e1e120:     	cbnz	x8, 0x100e1e138 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x318>
100e1e124:     	b	0x100e1e160 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x340>
100e1e128:     	mov	x0, x21
100e1e12c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1e130:     	ldr	x8, [sp, #0xb0]
100e1e134:     	cbz	x8, 0x100e1e160 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x340>
100e1e138:     	ldr	x9, [x8]
100e1e13c:     	subs	x9, x9, #0x1
100e1e140:     	str	x9, [x8]
100e1e144:     	b.ne	0x100e1e160 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x340>
100e1e148:     	ldr	x9, [x8, #0x8]
100e1e14c:     	ldr	x9, [x9, #0x30]
100e1e150:     	mov	x27, x0
100e1e154:     	mov	x0, x8
100e1e158:     	blr	x9
100e1e15c:     	mov	x0, x27
100e1e160:     	str	x0, [sp, #0xb0]
100e1e164:     	stp	xzr, x25, [sp, #0x20]
100e1e168:     	stp	x23, x24, [sp, #0x10]
100e1e16c:     	stp	x19, x22, [sp]
100e1e170:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e1e174:     	add	x1, x1, #0xd69
100e1e178:     	mov	x0, x21
100e1e17c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e1e180:     	ldr	x0, [x26, #0x8d0]
100e1e184:     	cmp	x21, x0
100e1e188:     	b.ne	0x100e1e1ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x38c>
100e1e18c:     	ldr	x8, [x0]
100e1e190:     	subs	x8, x8, #0x1
100e1e194:     	str	x8, [x0]
100e1e198:     	b.ne	0x100e1e1a8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x388>
100e1e19c:     	ldr	x8, [x0, #0x8]
100e1e1a0:     	ldr	x8, [x8, #0x30]
100e1e1a4:     	blr	x8
100e1e1a8:     	str	xzr, [x26, #0x8d0]
100e1e1ac:     	ldr	x8, [x20, #0x38]
100e1e1b0:     	ldr	x9, [x8, #0x8]
100e1e1b4:     	ldp	x21, x9, [x9, #0x28]
100e1e1b8:     	str	x9, [x8, #0x8]
100e1e1bc:     	mov	w8, #-0x1               ; =-1
100e1e1c0:     	str	w8, [x21, #0x40]
100e1e1c4:     	ldr	x0, [x21, #0x10]
100e1e1c8:     	cbz	x0, 0x100e1e1e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x3c0>
100e1e1cc:     	str	xzr, [x21, #0x10]
100e1e1d0:     	ldr	x8, [x0]
100e1e1d4:     	subs	x8, x8, #0x1
100e1e1d8:     	str	x8, [x0]
100e1e1dc:     	b.eq	0x100e1e39c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x57c>
100e1e1e0:     	ldr	x8, [x21]
100e1e1e4:     	subs	x8, x8, #0x1
100e1e1e8:     	str	x8, [x21]
100e1e1ec:     	b.ne	0x100e1e200 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x3e0>
100e1e1f0:     	ldr	x8, [x21, #0x8]
100e1e1f4:     	ldr	x8, [x8, #0x30]
100e1e1f8:     	mov	x0, x21
100e1e1fc:     	blr	x8
100e1e200:     	str	xzr, [x21, #0x88]
100e1e204:     	ldr	q0, [sp, #0xa0]
100e1e208:     	str	q0, [sp, #0x60]
100e1e20c:     	ldr	x8, [sp, #0xb0]
100e1e210:     	str	x8, [sp, #0x70]
100e1e214:     	stp	xzr, xzr, [sp, #0xa0]
100e1e218:     	str	xzr, [sp, #0xb0]
100e1e21c:     	cbz	x22, 0x100e1e240 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x420>
100e1e220:     	ldr	x8, [x22]
100e1e224:     	subs	x8, x8, #0x1
100e1e228:     	str	x8, [x22]
100e1e22c:     	b.ne	0x100e1e240 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x420>
100e1e230:     	ldr	x8, [x22, #0x8]
100e1e234:     	ldr	x8, [x8, #0x30]
100e1e238:     	mov	x0, x22
100e1e23c:     	blr	x8
100e1e240:     	cbz	x23, 0x100e1e264 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x444>
100e1e244:     	ldr	x8, [x23]
100e1e248:     	subs	x8, x8, #0x1
100e1e24c:     	str	x8, [x23]
100e1e250:     	b.ne	0x100e1e264 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x444>
100e1e254:     	ldr	x8, [x23, #0x8]
100e1e258:     	ldr	x8, [x8, #0x30]
100e1e25c:     	mov	x0, x23
100e1e260:     	blr	x8
100e1e264:     	cbz	x24, 0x100e1e288 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x468>
100e1e268:     	ldr	x8, [x24]
100e1e26c:     	subs	x8, x8, #0x1
100e1e270:     	str	x8, [x24]
100e1e274:     	b.ne	0x100e1e288 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x468>
100e1e278:     	ldr	x8, [x24, #0x8]
100e1e27c:     	ldr	x8, [x8, #0x30]
100e1e280:     	mov	x0, x24
100e1e284:     	blr	x8
100e1e288:     	cbz	x25, 0x100e1e2ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x48c>
100e1e28c:     	ldr	x8, [x25]
100e1e290:     	subs	x8, x8, #0x1
100e1e294:     	str	x8, [x25]
100e1e298:     	b.ne	0x100e1e2ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x48c>
100e1e29c:     	ldr	x8, [x25, #0x8]
100e1e2a0:     	ldr	x8, [x8, #0x30]
100e1e2a4:     	mov	x0, x25
100e1e2a8:     	blr	x8
100e1e2ac:     	ldr	q0, [sp, #0x60]
100e1e2b0:     	str	q0, [sp, #0xa0]
100e1e2b4:     	ldr	x8, [sp, #0x70]
100e1e2b8:     	str	x8, [sp, #0xb0]
100e1e2bc:     	ldr	x8, [x19]
100e1e2c0:     	subs	x8, x8, #0x1
100e1e2c4:     	str	x8, [x19]
100e1e2c8:     	b.ne	0x100e1e2dc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x4bc>
100e1e2cc:     	ldr	x8, [x19, #0x8]
100e1e2d0:     	ldr	x8, [x8, #0x30]
100e1e2d4:     	mov	x0, x19
100e1e2d8:     	blr	x8
100e1e2dc:     	ldr	x8, [sp, #0xb0]
100e1e2e0:     	ldp	x0, x21, [x20, #0x60]
100e1e2e4:     	ldr	x19, [x20, #0x70]
100e1e2e8:     	ldr	q0, [sp, #0xa0]
100e1e2ec:     	str	q0, [x20, #0x60]
100e1e2f0:     	str	x8, [x20, #0x70]
100e1e2f4:     	cbz	x0, 0x100e1e314 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x4f4>
100e1e2f8:     	ldr	x8, [x0]
100e1e2fc:     	subs	x8, x8, #0x1
100e1e300:     	str	x8, [x0]
100e1e304:     	b.ne	0x100e1e314 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x4f4>
100e1e308:     	ldr	x8, [x0, #0x8]
100e1e30c:     	ldr	x8, [x8, #0x30]
100e1e310:     	blr	x8
100e1e314:     	cbz	x21, 0x100e1e338 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x518>
100e1e318:     	ldr	x8, [x21]
100e1e31c:     	subs	x8, x8, #0x1
100e1e320:     	str	x8, [x21]
100e1e324:     	b.ne	0x100e1e338 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x518>
100e1e328:     	ldr	x8, [x21, #0x8]
100e1e32c:     	ldr	x8, [x8, #0x30]
100e1e330:     	mov	x0, x21
100e1e334:     	blr	x8
100e1e338:     	mov	x24, #0x0               ; =0
100e1e33c:     	cbz	x19, 0x100e1e360 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x540>
100e1e340:     	ldr	x8, [x19]
100e1e344:     	subs	x8, x8, #0x1
100e1e348:     	str	x8, [x19]
100e1e34c:     	b.ne	0x100e1e360 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x540>
100e1e350:     	ldr	x8, [x19, #0x8]
100e1e354:     	ldr	x8, [x8, #0x30]
100e1e358:     	mov	x0, x19
100e1e35c:     	blr	x8
100e1e360:     	ldur	x8, [x29, #-0x60]
100e1e364:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1e368:     	ldr	x9, [x9, #0x10]
100e1e36c:     	ldr	x9, [x9]
100e1e370:     	cmp	x9, x8
100e1e374:     	b.ne	0x100e1f644 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1824>
100e1e378:     	mov	x0, x24
100e1e37c:     	ldp	x29, x30, [sp, #0x190]
100e1e380:     	ldp	x20, x19, [sp, #0x180]
100e1e384:     	ldp	x22, x21, [sp, #0x170]
100e1e388:     	ldp	x24, x23, [sp, #0x160]
100e1e38c:     	ldp	x26, x25, [sp, #0x150]
100e1e390:     	ldp	x28, x27, [sp, #0x140]
100e1e394:     	add	sp, sp, #0x1a0
100e1e398:     	ret
100e1e39c:     	ldr	x8, [x0, #0x8]
100e1e3a0:     	ldr	x8, [x8, #0x30]
100e1e3a4:     	blr	x8
100e1e3a8:     	ldr	x8, [x21]
100e1e3ac:     	subs	x8, x8, #0x1
100e1e3b0:     	str	x8, [x21]
100e1e3b4:     	b.ne	0x100e1e200 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x3e0>
100e1e3b8:     	b	0x100e1e1f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x3d0>
100e1e3bc:     	mov	x25, #0x0               ; =0
100e1e3c0:     	mov	x24, #0x0               ; =0
100e1e3c4:     	mov	x23, #0x0               ; =0
100e1e3c8:     	mov	x22, #0x0               ; =0
100e1e3cc:     	ldr	q0, [x20, #0x60]
100e1e3d0:     	str	q0, [sp, #0xa0]
100e1e3d4:     	ldr	x8, [x20, #0x70]
100e1e3d8:     	str	x8, [sp, #0xb0]
100e1e3dc:     	stp	xzr, xzr, [x20, #0x68]
100e1e3e0:     	str	xzr, [x20, #0x60]
100e1e3e4:     	mov	w1, #0x6a               ; =106
100e1e3e8:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>
100e1e3ec:     	ldr	x8, [x23, #0x8]
100e1e3f0:     	ldr	x8, [x8, #0x30]
100e1e3f4:     	mov	x0, x23
100e1e3f8:     	blr	x8
100e1e3fc:     	cbnz	x22, 0x100e1dff8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1d8>
100e1e400:     	mov	x25, #0x0               ; =0
100e1e404:     	mov	x24, #0x0               ; =0
100e1e408:     	mov	x23, #0x0               ; =0
100e1e40c:     	b	0x100e1e0d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2b4>
100e1e410:     	mov	x25, #0x0               ; =0
100e1e414:     	mov	x24, #0x0               ; =0
100e1e418:     	mov	x23, #0x0               ; =0
100e1e41c:     	ldr	q0, [x20, #0x60]
100e1e420:     	str	q0, [sp, #0xa0]
100e1e424:     	ldr	x8, [x20, #0x70]
100e1e428:     	str	x8, [sp, #0xb0]
100e1e42c:     	stp	xzr, xzr, [x20, #0x68]
100e1e430:     	str	xzr, [x20, #0x60]
100e1e434:     	mov	w1, #0x6b               ; =107
100e1e438:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>
100e1e43c:     	ldr	x8, [x22, #0x8]
100e1e440:     	ldr	x8, [x8, #0x30]
100e1e444:     	mov	x0, x22
100e1e448:     	blr	x8
100e1e44c:     	cmp	x22, x24
100e1e450:     	b.ne	0x100e1e010 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1f0>
100e1e454:     	ldr	x2, [x25, #0x948]
100e1e458:     	mov	x0, x20
100e1e45c:     	mov	x1, x19
100e1e460:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1e464:     	mov	x24, x0
100e1e468:     	cbz	x0, 0x100e1e4d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x6b4>
100e1e46c:     	ldr	x8, [x20, #0x38]
100e1e470:     	ldr	x9, [x8, #0x8]
100e1e474:     	ldp	x20, x9, [x9, #0x28]
100e1e478:     	str	x9, [x8, #0x8]
100e1e47c:     	mov	w8, #-0x1               ; =-1
100e1e480:     	str	w8, [x20, #0x40]
100e1e484:     	ldr	x0, [x20, #0x10]
100e1e488:     	cbz	x0, 0x100e1e4ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x68c>
100e1e48c:     	str	xzr, [x20, #0x10]
100e1e490:     	ldr	x8, [x0]
100e1e494:     	subs	x8, x8, #0x1
100e1e498:     	str	x8, [x0]
100e1e49c:     	b.ne	0x100e1e4ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x68c>
100e1e4a0:     	ldr	x8, [x0, #0x8]
100e1e4a4:     	ldr	x8, [x8, #0x30]
100e1e4a8:     	blr	x8
100e1e4ac:     	ldr	x8, [x20]
100e1e4b0:     	subs	x8, x8, #0x1
100e1e4b4:     	str	x8, [x20]
100e1e4b8:     	b.ne	0x100e1e4cc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x6ac>
100e1e4bc:     	ldr	x8, [x20, #0x8]
100e1e4c0:     	ldr	x8, [x8, #0x30]
100e1e4c4:     	mov	x0, x20
100e1e4c8:     	blr	x8
100e1e4cc:     	str	xzr, [x20, #0x88]
100e1e4d0:     	b	0x100e1e340 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x520>
100e1e4d4:     	mov	x25, #0x0               ; =0
100e1e4d8:     	mov	x23, #0x0               ; =0
100e1e4dc:     	mov	x22, #0x0               ; =0
100e1e4e0:     	ldr	q0, [x20, #0x60]
100e1e4e4:     	str	q0, [sp, #0xa0]
100e1e4e8:     	ldr	x8, [x20, #0x70]
100e1e4ec:     	str	x8, [sp, #0xb0]
100e1e4f0:     	stp	xzr, xzr, [x20, #0x68]
100e1e4f4:     	str	xzr, [x20, #0x60]
100e1e4f8:     	mov	w1, #0x69               ; =105
100e1e4fc:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>
100e1e500:     	ldr	x9, [x8, #0x70]
100e1e504:     	cbz	x9, 0x100e1e51c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x6fc>
100e1e508:     	ldr	x9, [x9]
100e1e50c:     	cbz	x9, 0x100e1e51c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x6fc>
100e1e510:     	mov	x24, x0
100e1e514:     	blr	x9
100e1e518:     	b	0x100e1e534 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x714>
100e1e51c:     	ldr	x8, [x8, #0x68]
100e1e520:     	cbz	x8, 0x100e1e544 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x724>
100e1e524:     	ldr	x8, [x8]
100e1e528:     	cbz	x8, 0x100e1e544 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x724>
100e1e52c:     	mov	x24, x0
100e1e530:     	blr	x8
100e1e534:     	cmp	x0, #0x0
100e1e538:     	b.le	0x100e1e9c4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xba4>
100e1e53c:     	mov	w23, #0x1               ; =1
100e1e540:     	b	0x100e1e9c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xba8>
100e1e544:     	mov	w23, #0x1               ; =1
100e1e548:     	ldr	x8, [x0]
100e1e54c:     	subs	x8, x8, #0x1
100e1e550:     	str	x8, [x0]
100e1e554:     	b.ne	0x100e1e564 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x744>
100e1e558:     	ldr	x8, [x0, #0x8]
100e1e55c:     	ldr	x8, [x8, #0x30]
100e1e560:     	blr	x8
100e1e564:     	cbz	w23, 0x100e1e59c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x77c>
100e1e568:     	cmn	w23, #0x1
100e1e56c:     	b.ne	0x100e1e5e8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x7c8>
100e1e570:     	mov	x25, #0x0               ; =0
100e1e574:     	mov	x24, #0x0               ; =0
100e1e578:     	mov	x23, #0x0               ; =0
100e1e57c:     	ldr	q0, [x20, #0x60]
100e1e580:     	str	q0, [sp, #0xa0]
100e1e584:     	ldr	x8, [x20, #0x70]
100e1e588:     	str	x8, [sp, #0xb0]
100e1e58c:     	stp	xzr, xzr, [x20, #0x68]
100e1e590:     	str	xzr, [x20, #0x60]
100e1e594:     	mov	w1, #0x6c               ; =108
100e1e598:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>
100e1e59c:     	bl	0x100e1b584 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$StoryAssetLocalWorkerUnavailable>
100e1e5a0:     	cbz	x0, 0x100e1f49c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x167c>
100e1e5a4:     	mov	x1, x0
100e1e5a8:     	mov	w8, #0x6d               ; =109
100e1e5ac:     	str	w8, [x21, #0x28]
100e1e5b0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1e5b4:     	ldr	x2, [x8, #0xa68]
100e1e5b8:     	mov	x0, x20
100e1e5bc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e1e5c0:     	cbz	x0, 0x100e1e998 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xb78>
100e1e5c4:     	str	x0, [sp, #0xa0]
100e1e5c8:     	add	x1, sp, #0xa0
100e1e5cc:     	mov	x0, x20
100e1e5d0:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e1e5d4:     	mov	x25, #0x0               ; =0
100e1e5d8:     	mov	x24, #0x0               ; =0
100e1e5dc:     	mov	x23, #0x0               ; =0
100e1e5e0:     	mov	w1, #0x6d               ; =109
100e1e5e4:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>
100e1e5e8:     	mov	w8, #0x70               ; =112
100e1e5ec:     	str	w8, [x21, #0x28]
100e1e5f0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1e5f4:     	ldr	x2, [x8, #0xa70]
100e1e5f8:     	mov	x0, x20
100e1e5fc:     	mov	x1, x19
100e1e600:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e1e604:     	mov	x23, x0
100e1e608:     	cbz	x0, 0x100e1e970 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xb50>
100e1e60c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1e610:     	ldr	x2, [x8, #0x940]
100e1e614:     	mov	x0, x20
100e1e618:     	mov	x1, x19
100e1e61c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1e620:     	cbz	x0, 0x100e1edac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xf8c>
100e1e624:     	mov	x27, x0
100e1e628:     	mov	x0, x20
100e1e62c:     	mov	w1, #0x3                ; =3
100e1e630:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e1e634:     	mov	x28, x0
100e1e638:     	ldr	x8, [x23]
100e1e63c:     	add	x8, x8, #0x1
100e1e640:     	str	x8, [x23]
100e1e644:     	ldr	x8, [x0, #0x18]
100e1e648:     	str	x23, [x8]
100e1e64c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1e650:     	add	x8, x8, #0x8f8
100e1e654:     	ldr	x9, [x8, #0x180]
100e1e658:     	ldr	x10, [x9]
100e1e65c:     	add	x10, x10, #0x1
100e1e660:     	str	x10, [x9]
100e1e664:     	ldr	x10, [x0, #0x18]
100e1e668:     	str	x9, [x10, #0x8]
100e1e66c:     	ldr	x9, [x22]
100e1e670:     	add	x9, x9, #0x1
100e1e674:     	str	x9, [x22]
100e1e678:     	ldr	x9, [x0, #0x18]
100e1e67c:     	str	x22, [x9, #0x10]
100e1e680:     	ldr	x2, [x8]
100e1e684:     	mov	x0, x20
100e1e688:     	mov	x1, x19
100e1e68c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1e690:     	cbz	x0, 0x100e1e9e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xbc0>
100e1e694:     	mov	x24, x0
100e1e698:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1e69c:     	ldr	x2, [x8, #0x928]
100e1e6a0:     	mov	x0, x20
100e1e6a4:     	mov	x1, x19
100e1e6a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1e6ac:     	cbz	x0, 0x100e1ea30 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xc10>
100e1e6b0:     	stp	x24, x0, [sp, #0x50]
100e1e6b4:     	bl	0x100e19588 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$subprocess>
100e1e6b8:     	cbz	x0, 0x100e1f570 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1750>
100e1e6bc:     	mov	x1, x0
100e1e6c0:     	adrp	x24, 0x102622000 <__MergedGlobals.111+0x168>
100e1e6c4:     	ldr	x2, [x24, #0xa80]
100e1e6c8:     	mov	x0, x20
100e1e6cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1e6d0:     	cbz	x0, 0x100e1ea80 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xc60>
100e1e6d4:     	str	x0, [sp, #0x48]
100e1e6d8:     	bl	0x100e19588 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$subprocess>
100e1e6dc:     	cbz	x0, 0x100e1f5d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x17b0>
100e1e6e0:     	mov	x1, x0
100e1e6e4:     	ldr	x2, [x24, #0xa80]
100e1e6e8:     	mov	x0, x20
100e1e6ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1e6f0:     	cbz	x0, 0x100e1eafc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xcdc>
100e1e6f4:     	str	x0, [sp, #0x40]
100e1e6f8:     	bl	0x100e19588 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$subprocess>
100e1e6fc:     	ldr	x24, [sp, #0x58]
100e1e700:     	cbz	x0, 0x100e1f648 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1828>
100e1e704:     	mov	x1, x0
100e1e708:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1e70c:     	ldr	x2, [x8, #0xa88]
100e1e710:     	mov	x0, x20
100e1e714:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1e718:     	cbz	x0, 0x100e1ebcc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xdac>
100e1e71c:     	mov	w8, #0x72               ; =114
100e1e720:     	str	w8, [x21, #0x28]
100e1e724:     	stur	x28, [x29, #-0x80]
100e1e728:     	ldp	x10, x9, [sp, #0x48]
100e1e72c:     	stp	x9, x24, [sp, #0xc0]
100e1e730:     	ldr	x8, [sp, #0x40]
100e1e734:     	stp	x10, x8, [sp, #0xd0]
100e1e738:     	str	x0, [sp, #0x38]
100e1e73c:     	str	x0, [sp, #0xe0]
100e1e740:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1e744:     	ldr	x8, [x8, #0x3a0]
100e1e748:     	str	x8, [sp, #0xe8]
100e1e74c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1e750:     	add	x8, x8, #0xa90
100e1e754:     	adrp	x9, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e1e758:     	add	x9, x9, #0xf78
100e1e75c:     	ldr	q0, [x8]
100e1e760:     	ldr	q1, [x9, #0x10]
100e1e764:     	ext.16b	v1, v1, v1, #0x8
100e1e768:     	stp	q0, q1, [sp, #0xf0]
100e1e76c:     	ldr	x4, [x8, #0x10]
100e1e770:     	sub	x2, x29, #0x80
100e1e774:     	add	x3, sp, #0xc0
100e1e778:     	mov	x0, x20
100e1e77c:     	mov	x1, x27
100e1e780:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100e1e784:     	mov	x24, x0
100e1e788:     	ldr	x8, [x27]
100e1e78c:     	subs	x8, x8, #0x1
100e1e790:     	str	x8, [x27]
100e1e794:     	b.eq	0x100e1ecd8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xeb8>
100e1e798:     	ldr	x8, [x28]
100e1e79c:     	subs	x8, x8, #0x1
100e1e7a0:     	str	x8, [x28]
100e1e7a4:     	b.eq	0x100e1ecf8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xed8>
100e1e7a8:     	ldr	x0, [sp, #0x50]
100e1e7ac:     	ldr	x8, [x0]
100e1e7b0:     	subs	x8, x8, #0x1
100e1e7b4:     	str	x8, [x0]
100e1e7b8:     	b.eq	0x100e1ed1c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xefc>
100e1e7bc:     	ldr	x0, [sp, #0x58]
100e1e7c0:     	ldr	x8, [x0]
100e1e7c4:     	subs	x8, x8, #0x1
100e1e7c8:     	str	x8, [x0]
100e1e7cc:     	b.eq	0x100e1ed3c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xf1c>
100e1e7d0:     	ldr	x0, [sp, #0x48]
100e1e7d4:     	ldr	x8, [x0]
100e1e7d8:     	subs	x8, x8, #0x1
100e1e7dc:     	str	x8, [x0]
100e1e7e0:     	b.eq	0x100e1ed5c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xf3c>
100e1e7e4:     	ldr	x0, [sp, #0x40]
100e1e7e8:     	ldr	x8, [x0]
100e1e7ec:     	subs	x8, x8, #0x1
100e1e7f0:     	str	x8, [x0]
100e1e7f4:     	b.eq	0x100e1ed7c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xf5c>
100e1e7f8:     	ldr	x0, [sp, #0x38]
100e1e7fc:     	ldr	x8, [x0]
100e1e800:     	subs	x8, x8, #0x1
100e1e804:     	str	x8, [x0]
100e1e808:     	b.eq	0x100e1ed9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xf7c>
100e1e80c:     	cbz	x24, 0x100e1edac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xf8c>
100e1e810:     	ldr	x2, [x25, #0x948]
100e1e814:     	mov	x0, x20
100e1e818:     	mov	x1, x19
100e1e81c:     	mov	x3, x24
100e1e820:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e1e824:     	tbz	w0, #0x0, 0x100e1f254 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1434>
100e1e828:     	bl	0x100e196ac <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$queue>
100e1e82c:     	cbz	x0, 0x100e1f8b4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1a94>
100e1e830:     	mov	x1, x0
100e1e834:     	mov	w8, #0x88               ; =136
100e1e838:     	str	w8, [x21, #0x28]
100e1e83c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1e840:     	ldr	x2, [x8, #0x958]
100e1e844:     	mov	x0, x20
100e1e848:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e1e84c:     	mov	x25, x0
100e1e850:     	cbz	x0, 0x100e1f328 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1508>
100e1e854:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1e858:     	ldr	x2, [x8, #0x960]
100e1e85c:     	mov	x0, x20
100e1e860:     	mov	x1, x19
100e1e864:     	mov	x3, x25
100e1e868:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e1e86c:     	ldr	x8, [x25]
100e1e870:     	subs	x8, x8, #0x1
100e1e874:     	str	x8, [x25]
100e1e878:     	b.ne	0x100e1e894 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xa74>
100e1e87c:     	ldr	x8, [x25, #0x8]
100e1e880:     	ldr	x8, [x8, #0x30]
100e1e884:     	mov	x27, x0
100e1e888:     	mov	x0, x25
100e1e88c:     	blr	x8
100e1e890:     	mov	x0, x27
100e1e894:     	tbz	w0, #0x0, 0x100e1f324 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1504>
100e1e898:     	bl	0x100e197d0 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$threading>
100e1e89c:     	cbz	x0, 0x100e1f8d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1ab4>
100e1e8a0:     	mov	x1, x0
100e1e8a4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1e8a8:     	ldr	x2, [x8, #0xab0]
100e1e8ac:     	mov	x0, x20
100e1e8b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1e8b4:     	cbz	x0, 0x100e1f348 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1528>
100e1e8b8:     	mov	x27, x0
100e1e8bc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1e8c0:     	ldr	x2, [x8, #0xab8]
100e1e8c4:     	mov	x0, x20
100e1e8c8:     	mov	x1, x19
100e1e8cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1e8d0:     	cbz	x0, 0x100e1f36c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x154c>
100e1e8d4:     	mov	x28, x0
100e1e8d8:     	mov	x0, x20
100e1e8dc:     	mov	w1, #0x1                ; =1
100e1e8e0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e1e8e4:     	ldr	x8, [x24]
100e1e8e8:     	add	x8, x8, #0x1
100e1e8ec:     	str	x8, [x24]
100e1e8f0:     	str	x24, [x0, #0x18]
100e1e8f4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1e8f8:     	add	x8, x8, #0xac0
100e1e8fc:     	ldr	x9, [x8]
100e1e900:     	mov	w10, #0x89              ; =137
100e1e904:     	str	w10, [x21, #0x28]
100e1e908:     	stp	x28, x0, [sp, #0xc0]
100e1e90c:     	str	x0, [sp, #0x58]
100e1e910:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1e914:     	ldr	x10, [x10, #0x3a0]
100e1e918:     	stp	x10, x9, [sp, #0xd0]
100e1e91c:     	ldr	x3, [x8, #0x8]
100e1e920:     	add	x2, sp, #0xc0
100e1e924:     	mov	x0, x20
100e1e928:     	mov	x1, x27
100e1e92c:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100e1e930:     	mov	x25, x0
100e1e934:     	ldr	x8, [x27]
100e1e938:     	subs	x8, x8, #0x1
100e1e93c:     	str	x8, [x27]
100e1e940:     	b.eq	0x100e1f3b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1590>
100e1e944:     	ldr	x8, [x28]
100e1e948:     	subs	x8, x8, #0x1
100e1e94c:     	str	x8, [x28]
100e1e950:     	b.eq	0x100e1f3d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x15b0>
100e1e954:     	ldr	x9, [sp, #0x58]
100e1e958:     	ldr	x8, [x9]
100e1e95c:     	subs	x8, x8, #0x1
100e1e960:     	str	x8, [x9]
100e1e964:     	b.eq	0x100e1f3f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x15d4>
100e1e968:     	cbnz	x25, 0x100e1f408 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x15e8>
100e1e96c:     	b	0x100e1f34c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x152c>
100e1e970:     	mov	x25, #0x0               ; =0
100e1e974:     	mov	x24, #0x0               ; =0
100e1e978:     	ldr	q0, [x20, #0x60]
100e1e97c:     	str	q0, [sp, #0xa0]
100e1e980:     	ldr	x8, [x20, #0x70]
100e1e984:     	str	x8, [sp, #0xb0]
100e1e988:     	stp	xzr, xzr, [x20, #0x68]
100e1e98c:     	str	xzr, [x20, #0x60]
100e1e990:     	mov	w1, #0x70               ; =112
100e1e994:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>
100e1e998:     	mov	x25, #0x0               ; =0
100e1e99c:     	mov	x24, #0x0               ; =0
100e1e9a0:     	mov	x23, #0x0               ; =0
100e1e9a4:     	ldr	q0, [x20, #0x60]
100e1e9a8:     	str	q0, [sp, #0xa0]
100e1e9ac:     	ldr	x8, [x20, #0x70]
100e1e9b0:     	str	x8, [sp, #0xb0]
100e1e9b4:     	stp	xzr, xzr, [x20, #0x68]
100e1e9b8:     	str	xzr, [x20, #0x60]
100e1e9bc:     	mov	w1, #0x6d               ; =109
100e1e9c0:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>
100e1e9c4:     	csetm	w23, ne
100e1e9c8:     	mov	x0, x24
100e1e9cc:     	ldr	x8, [x24]
100e1e9d0:     	subs	x8, x8, #0x1
100e1e9d4:     	str	x8, [x24]
100e1e9d8:     	b.ne	0x100e1e564 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x744>
100e1e9dc:     	b	0x100e1e558 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x738>
100e1e9e0:     	ldr	q0, [x20, #0x60]
100e1e9e4:     	str	q0, [sp, #0xa0]
100e1e9e8:     	ldr	x8, [x20, #0x70]
100e1e9ec:     	str	x8, [sp, #0xb0]
100e1e9f0:     	stp	xzr, xzr, [x20, #0x68]
100e1e9f4:     	str	xzr, [x20, #0x60]
100e1e9f8:     	ldr	x8, [x27]
100e1e9fc:     	subs	x8, x8, #0x1
100e1ea00:     	str	x8, [x27]
100e1ea04:     	b.ne	0x100e1ea18 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xbf8>
100e1ea08:     	ldr	x8, [x27, #0x8]
100e1ea0c:     	ldr	x8, [x8, #0x30]
100e1ea10:     	mov	x0, x27
100e1ea14:     	blr	x8
100e1ea18:     	ldr	x8, [x28]
100e1ea1c:     	subs	x8, x8, #0x1
100e1ea20:     	str	x8, [x28]
100e1ea24:     	b.eq	0x100e1eae4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xcc4>
100e1ea28:     	mov	w1, #0x74               ; =116
100e1ea2c:     	b	0x100e1edc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xfa8>
100e1ea30:     	ldr	q0, [x20, #0x60]
100e1ea34:     	str	q0, [sp, #0xa0]
100e1ea38:     	ldr	x8, [x20, #0x70]
100e1ea3c:     	str	x8, [sp, #0xb0]
100e1ea40:     	stp	xzr, xzr, [x20, #0x68]
100e1ea44:     	str	xzr, [x20, #0x60]
100e1ea48:     	ldr	x8, [x27]
100e1ea4c:     	subs	x8, x8, #0x1
100e1ea50:     	str	x8, [x27]
100e1ea54:     	b.eq	0x100e1eb74 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xd54>
100e1ea58:     	ldr	x8, [x28]
100e1ea5c:     	subs	x8, x8, #0x1
100e1ea60:     	str	x8, [x28]
100e1ea64:     	b.eq	0x100e1eb94 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xd74>
100e1ea68:     	ldr	x8, [x24]
100e1ea6c:     	subs	x8, x8, #0x1
100e1ea70:     	str	x8, [x24]
100e1ea74:     	b.eq	0x100e1ebb4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xd94>
100e1ea78:     	mov	w1, #0x75               ; =117
100e1ea7c:     	b	0x100e1edc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xfa8>
100e1ea80:     	ldr	q0, [x20, #0x60]
100e1ea84:     	str	q0, [sp, #0xa0]
100e1ea88:     	ldr	x8, [x20, #0x70]
100e1ea8c:     	str	x8, [sp, #0xb0]
100e1ea90:     	stp	xzr, xzr, [x20, #0x68]
100e1ea94:     	str	xzr, [x20, #0x60]
100e1ea98:     	ldr	x8, [x27]
100e1ea9c:     	subs	x8, x8, #0x1
100e1eaa0:     	str	x8, [x27]
100e1eaa4:     	b.eq	0x100e1ec54 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xe34>
100e1eaa8:     	ldr	x8, [x28]
100e1eaac:     	subs	x8, x8, #0x1
100e1eab0:     	str	x8, [x28]
100e1eab4:     	ldr	x24, [sp, #0x58]
100e1eab8:     	b.eq	0x100e1ec78 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xe58>
100e1eabc:     	ldr	x0, [sp, #0x50]
100e1eac0:     	ldr	x8, [x0]
100e1eac4:     	subs	x8, x8, #0x1
100e1eac8:     	str	x8, [x0]
100e1eacc:     	b.eq	0x100e1ec9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xe7c>
100e1ead0:     	ldr	x8, [x24]
100e1ead4:     	subs	x8, x8, #0x1
100e1ead8:     	str	x8, [x24]
100e1eadc:     	b.ne	0x100e1ecb8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xe98>
100e1eae0:     	b	0x100e1ecc0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xea0>
100e1eae4:     	ldr	x8, [x28, #0x8]
100e1eae8:     	ldr	x8, [x8, #0x30]
100e1eaec:     	mov	x0, x28
100e1eaf0:     	blr	x8
100e1eaf4:     	mov	w1, #0x74               ; =116
100e1eaf8:     	b	0x100e1edc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xfa8>
100e1eafc:     	ldr	q0, [x20, #0x60]
100e1eb00:     	str	q0, [sp, #0xa0]
100e1eb04:     	ldr	x8, [x20, #0x70]
100e1eb08:     	str	x8, [sp, #0xb0]
100e1eb0c:     	stp	xzr, xzr, [x20, #0x68]
100e1eb10:     	str	xzr, [x20, #0x60]
100e1eb14:     	ldr	x8, [x27]
100e1eb18:     	subs	x8, x8, #0x1
100e1eb1c:     	str	x8, [x27]
100e1eb20:     	ldr	x24, [sp, #0x58]
100e1eb24:     	b.eq	0x100e1f1c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x13a8>
100e1eb28:     	ldr	x8, [x28]
100e1eb2c:     	subs	x8, x8, #0x1
100e1eb30:     	str	x8, [x28]
100e1eb34:     	b.eq	0x100e1f1e8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x13c8>
100e1eb38:     	ldr	x0, [sp, #0x50]
100e1eb3c:     	ldr	x8, [x0]
100e1eb40:     	subs	x8, x8, #0x1
100e1eb44:     	str	x8, [x0]
100e1eb48:     	b.eq	0x100e1f20c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x13ec>
100e1eb4c:     	ldr	x8, [x24]
100e1eb50:     	subs	x8, x8, #0x1
100e1eb54:     	str	x8, [x24]
100e1eb58:     	b.eq	0x100e1f228 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1408>
100e1eb5c:     	ldr	x0, [sp, #0x48]
100e1eb60:     	ldr	x8, [x0]
100e1eb64:     	subs	x8, x8, #0x1
100e1eb68:     	str	x8, [x0]
100e1eb6c:     	b.ne	0x100e1f24c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x142c>
100e1eb70:     	b	0x100e1f7d8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x19b8>
100e1eb74:     	ldr	x8, [x27, #0x8]
100e1eb78:     	ldr	x8, [x8, #0x30]
100e1eb7c:     	mov	x0, x27
100e1eb80:     	blr	x8
100e1eb84:     	ldr	x8, [x28]
100e1eb88:     	subs	x8, x8, #0x1
100e1eb8c:     	str	x8, [x28]
100e1eb90:     	b.ne	0x100e1ea68 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xc48>
100e1eb94:     	ldr	x8, [x28, #0x8]
100e1eb98:     	ldr	x8, [x8, #0x30]
100e1eb9c:     	mov	x0, x28
100e1eba0:     	blr	x8
100e1eba4:     	ldr	x8, [x24]
100e1eba8:     	subs	x8, x8, #0x1
100e1ebac:     	str	x8, [x24]
100e1ebb0:     	b.ne	0x100e1ea78 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xc58>
100e1ebb4:     	ldr	x8, [x24, #0x8]
100e1ebb8:     	ldr	x8, [x8, #0x30]
100e1ebbc:     	mov	x0, x24
100e1ebc0:     	blr	x8
100e1ebc4:     	mov	w1, #0x75               ; =117
100e1ebc8:     	b	0x100e1edc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xfa8>
100e1ebcc:     	ldr	q0, [x20, #0x60]
100e1ebd0:     	str	q0, [sp, #0xa0]
100e1ebd4:     	ldr	x8, [x20, #0x70]
100e1ebd8:     	str	x8, [sp, #0xb0]
100e1ebdc:     	stp	xzr, xzr, [x20, #0x68]
100e1ebe0:     	str	xzr, [x20, #0x60]
100e1ebe4:     	ldr	x8, [x27]
100e1ebe8:     	subs	x8, x8, #0x1
100e1ebec:     	str	x8, [x27]
100e1ebf0:     	b.eq	0x100e1f278 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1458>
100e1ebf4:     	ldr	x8, [x28]
100e1ebf8:     	subs	x8, x8, #0x1
100e1ebfc:     	str	x8, [x28]
100e1ec00:     	b.eq	0x100e1f298 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1478>
100e1ec04:     	ldr	x0, [sp, #0x50]
100e1ec08:     	ldr	x8, [x0]
100e1ec0c:     	subs	x8, x8, #0x1
100e1ec10:     	str	x8, [x0]
100e1ec14:     	b.eq	0x100e1f2bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x149c>
100e1ec18:     	ldr	x8, [x24]
100e1ec1c:     	subs	x8, x8, #0x1
100e1ec20:     	str	x8, [x24]
100e1ec24:     	b.eq	0x100e1f2d8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x14b8>
100e1ec28:     	ldr	x0, [sp, #0x48]
100e1ec2c:     	ldr	x8, [x0]
100e1ec30:     	subs	x8, x8, #0x1
100e1ec34:     	str	x8, [x0]
100e1ec38:     	b.eq	0x100e1f2fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x14dc>
100e1ec3c:     	ldr	x0, [sp, #0x40]
100e1ec40:     	ldr	x8, [x0]
100e1ec44:     	subs	x8, x8, #0x1
100e1ec48:     	str	x8, [x0]
100e1ec4c:     	b.ne	0x100e1f31c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x14fc>
100e1ec50:     	b	0x100e1f8a0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1a80>
100e1ec54:     	ldr	x8, [x27, #0x8]
100e1ec58:     	ldr	x8, [x8, #0x30]
100e1ec5c:     	mov	x0, x27
100e1ec60:     	blr	x8
100e1ec64:     	ldr	x8, [x28]
100e1ec68:     	subs	x8, x8, #0x1
100e1ec6c:     	str	x8, [x28]
100e1ec70:     	ldr	x24, [sp, #0x58]
100e1ec74:     	b.ne	0x100e1eabc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xc9c>
100e1ec78:     	ldr	x8, [x28, #0x8]
100e1ec7c:     	ldr	x8, [x8, #0x30]
100e1ec80:     	mov	x0, x28
100e1ec84:     	blr	x8
100e1ec88:     	ldr	x0, [sp, #0x50]
100e1ec8c:     	ldr	x8, [x0]
100e1ec90:     	subs	x8, x8, #0x1
100e1ec94:     	str	x8, [x0]
100e1ec98:     	b.ne	0x100e1ead0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xcb0>
100e1ec9c:     	ldr	x8, [x0, #0x8]
100e1eca0:     	ldr	x8, [x8, #0x30]
100e1eca4:     	blr	x8
100e1eca8:     	ldr	x8, [x24]
100e1ecac:     	subs	x8, x8, #0x1
100e1ecb0:     	str	x8, [x24]
100e1ecb4:     	b.eq	0x100e1ecc0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xea0>
100e1ecb8:     	mov	w1, #0x76               ; =118
100e1ecbc:     	b	0x100e1edc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xfa8>
100e1ecc0:     	ldr	x8, [x24, #0x8]
100e1ecc4:     	ldr	x8, [x8, #0x30]
100e1ecc8:     	mov	x0, x24
100e1eccc:     	blr	x8
100e1ecd0:     	mov	w1, #0x76               ; =118
100e1ecd4:     	b	0x100e1edc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xfa8>
100e1ecd8:     	ldr	x8, [x27, #0x8]
100e1ecdc:     	ldr	x8, [x8, #0x30]
100e1ece0:     	mov	x0, x27
100e1ece4:     	blr	x8
100e1ece8:     	ldr	x8, [x28]
100e1ecec:     	subs	x8, x8, #0x1
100e1ecf0:     	str	x8, [x28]
100e1ecf4:     	b.ne	0x100e1e7a8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x988>
100e1ecf8:     	ldr	x8, [x28, #0x8]
100e1ecfc:     	ldr	x8, [x8, #0x30]
100e1ed00:     	mov	x0, x28
100e1ed04:     	blr	x8
100e1ed08:     	ldr	x0, [sp, #0x50]
100e1ed0c:     	ldr	x8, [x0]
100e1ed10:     	subs	x8, x8, #0x1
100e1ed14:     	str	x8, [x0]
100e1ed18:     	b.ne	0x100e1e7bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x99c>
100e1ed1c:     	ldr	x8, [x0, #0x8]
100e1ed20:     	ldr	x8, [x8, #0x30]
100e1ed24:     	blr	x8
100e1ed28:     	ldr	x0, [sp, #0x58]
100e1ed2c:     	ldr	x8, [x0]
100e1ed30:     	subs	x8, x8, #0x1
100e1ed34:     	str	x8, [x0]
100e1ed38:     	b.ne	0x100e1e7d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x9b0>
100e1ed3c:     	ldr	x8, [x0, #0x8]
100e1ed40:     	ldr	x8, [x8, #0x30]
100e1ed44:     	blr	x8
100e1ed48:     	ldr	x0, [sp, #0x48]
100e1ed4c:     	ldr	x8, [x0]
100e1ed50:     	subs	x8, x8, #0x1
100e1ed54:     	str	x8, [x0]
100e1ed58:     	b.ne	0x100e1e7e4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x9c4>
100e1ed5c:     	ldr	x8, [x0, #0x8]
100e1ed60:     	ldr	x8, [x8, #0x30]
100e1ed64:     	blr	x8
100e1ed68:     	ldr	x0, [sp, #0x40]
100e1ed6c:     	ldr	x8, [x0]
100e1ed70:     	subs	x8, x8, #0x1
100e1ed74:     	str	x8, [x0]
100e1ed78:     	b.ne	0x100e1e7f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x9d8>
100e1ed7c:     	ldr	x8, [x0, #0x8]
100e1ed80:     	ldr	x8, [x8, #0x30]
100e1ed84:     	blr	x8
100e1ed88:     	ldr	x0, [sp, #0x38]
100e1ed8c:     	ldr	x8, [x0]
100e1ed90:     	subs	x8, x8, #0x1
100e1ed94:     	str	x8, [x0]
100e1ed98:     	b.ne	0x100e1e80c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x9ec>
100e1ed9c:     	ldr	x8, [x0, #0x8]
100e1eda0:     	ldr	x8, [x8, #0x30]
100e1eda4:     	blr	x8
100e1eda8:     	cbnz	x24, 0x100e1e810 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x9f0>
100e1edac:     	ldr	q0, [x20, #0x60]
100e1edb0:     	str	q0, [sp, #0xa0]
100e1edb4:     	ldr	x8, [x20, #0x70]
100e1edb8:     	str	x8, [sp, #0xb0]
100e1edbc:     	stp	xzr, xzr, [x20, #0x68]
100e1edc0:     	str	xzr, [x20, #0x60]
100e1edc4:     	mov	w1, #0x72               ; =114
100e1edc8:     	ldr	q0, [sp, #0xa0]
100e1edcc:     	str	q0, [sp, #0xc0]
100e1edd0:     	ldr	x8, [sp, #0xb0]
100e1edd4:     	str	x8, [sp, #0xd0]
100e1edd8:     	stp	xzr, xzr, [sp, #0xa8]
100e1eddc:     	str	xzr, [sp, #0xa0]
100e1ede0:     	ldr	x28, [x20, #0x140]
100e1ede4:     	cbz	x28, 0x100e1edf4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xfd4>
100e1ede8:     	ldr	x8, [x28]
100e1edec:     	add	x8, x8, #0x1
100e1edf0:     	str	x8, [x28]
100e1edf4:     	ldr	x24, [sp, #0xd0]
100e1edf8:     	mov	x0, x21
100e1edfc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1ee00:     	cbz	x24, 0x100e1ee14 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xff4>
100e1ee04:     	str	x24, [x0, #0x10]
100e1ee08:     	ldr	x8, [x24]
100e1ee0c:     	add	x8, x8, #0x1
100e1ee10:     	str	x8, [x24]
100e1ee14:     	ldr	x8, [sp, #0xd0]
100e1ee18:     	cbz	x8, 0x100e1ee44 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1024>
100e1ee1c:     	ldr	x9, [x8]
100e1ee20:     	subs	x9, x9, #0x1
100e1ee24:     	str	x9, [x8]
100e1ee28:     	b.ne	0x100e1ee44 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1024>
100e1ee2c:     	ldr	x9, [x8, #0x8]
100e1ee30:     	ldr	x9, [x9, #0x30]
100e1ee34:     	mov	x24, x0
100e1ee38:     	mov	x0, x8
100e1ee3c:     	blr	x9
100e1ee40:     	mov	x0, x24
100e1ee44:     	str	x0, [sp, #0xd0]
100e1ee48:     	add	x1, sp, #0xc0
100e1ee4c:     	mov	x0, x20
100e1ee50:     	bl	0x100e1c170 <_PUBLISH_CURRENT_EXCEPTION>
100e1ee54:     	ldr	x8, [x20, #0x140]
100e1ee58:     	ldr	x1, [x8, #0x8]
100e1ee5c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1ee60:     	ldr	x8, [x8, #0xe0]
100e1ee64:     	ldr	x2, [x8]
100e1ee68:     	mov	x0, x20
100e1ee6c:     	bl	0x100e1c2b0 <_EXCEPTION_MATCH_BOOL>
100e1ee70:     	cbz	w0, 0x100e1ef18 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x10f8>
100e1ee74:     	ldr	x24, [x20, #0x140]
100e1ee78:     	ldr	x8, [x24]
100e1ee7c:     	add	x8, x8, #0x1
100e1ee80:     	str	x8, [x24]
100e1ee84:     	bl	0x100e1b584 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$StoryAssetLocalWorkerUnavailable>
100e1ee88:     	str	x0, [sp, #0x58]
100e1ee8c:     	cbz	x0, 0x100e1f548 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1728>
100e1ee90:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1ee94:     	ldr	x27, [x8, #0xaa8]
100e1ee98:     	mov	x0, x20
100e1ee9c:     	mov	w1, #0x2                ; =2
100e1eea0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e1eea4:     	mov	x25, x0
100e1eea8:     	ldr	x8, [x27]
100e1eeac:     	add	x8, x8, #0x1
100e1eeb0:     	str	x8, [x27]
100e1eeb4:     	str	x27, [x0, #0x18]
100e1eeb8:     	mov	x0, x24
100e1eebc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e1eec0:     	cbz	x0, 0x100e1f0b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1290>
100e1eec4:     	mov	x27, x0
100e1eec8:     	bl	0x100e17d80 <_CHECK_IF_TRUE>
100e1eecc:     	cmp	w0, #0x1
100e1eed0:     	b.eq	0x100e1efc0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x11a0>
100e1eed4:     	cmn	w0, #0x1
100e1eed8:     	b.ne	0x100e1ef4c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x112c>
100e1eedc:     	ldr	q0, [x20, #0x60]
100e1eee0:     	str	q0, [sp, #0xa0]
100e1eee4:     	ldr	x8, [x20, #0x70]
100e1eee8:     	str	x8, [sp, #0xb0]
100e1eeec:     	stp	xzr, xzr, [x20, #0x68]
100e1eef0:     	str	xzr, [x20, #0x60]
100e1eef4:     	ldr	x8, [x27]
100e1eef8:     	subs	x8, x8, #0x1
100e1eefc:     	str	x8, [x27]
100e1ef00:     	b.ne	0x100e1f0c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x12a8>
100e1ef04:     	ldr	x8, [x27, #0x8]
100e1ef08:     	ldr	x8, [x8, #0x30]
100e1ef0c:     	mov	x0, x27
100e1ef10:     	blr	x8
100e1ef14:     	b	0x100e1f0c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x12a8>
100e1ef18:     	add	x1, sp, #0xa0
100e1ef1c:     	mov	x0, x20
100e1ef20:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e1ef24:     	tbz	w0, #0x0, 0x100e1f560 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1740>
100e1ef28:     	mov	w1, #0x0                ; =0
100e1ef2c:     	ldr	x8, [sp, #0xb0]
100e1ef30:     	cbz	x8, 0x100e1f164 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1344>
100e1ef34:     	ldr	x9, [x8, #0x18]
100e1ef38:     	cmp	x9, x21
100e1ef3c:     	b.ne	0x100e1f164 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1344>
100e1ef40:     	ldr	w8, [x8, #0x24]
100e1ef44:     	str	w8, [x21, #0x28]
100e1ef48:     	b	0x100e1f164 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1344>
100e1ef4c:     	str	x28, [sp, #0x50]
100e1ef50:     	ldr	x8, [x27]
100e1ef54:     	subs	x8, x8, #0x1
100e1ef58:     	str	x8, [x27]
100e1ef5c:     	b.ne	0x100e1ef70 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1150>
100e1ef60:     	ldr	x8, [x27, #0x8]
100e1ef64:     	ldr	x8, [x8, #0x30]
100e1ef68:     	mov	x0, x27
100e1ef6c:     	blr	x8
100e1ef70:     	mov	x0, x24
100e1ef74:     	bl	0x10240cddc <_BUILTIN_TYPE1>
100e1ef78:     	mov	x28, x0
100e1ef7c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e1ef80:     	add	x8, x8, #0xf78
100e1ef84:     	ldr	x2, [x8, #0x68]
100e1ef88:     	mov	x0, x20
100e1ef8c:     	mov	x1, x28
100e1ef90:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1ef94:     	mov	x27, x0
100e1ef98:     	ldr	x8, [x28]
100e1ef9c:     	subs	x8, x8, #0x1
100e1efa0:     	str	x8, [x28]
100e1efa4:     	b.ne	0x100e1efb8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1198>
100e1efa8:     	ldr	x8, [x28, #0x8]
100e1efac:     	ldr	x8, [x8, #0x30]
100e1efb0:     	mov	x0, x28
100e1efb4:     	blr	x8
100e1efb8:     	ldr	x28, [sp, #0x50]
100e1efbc:     	cbz	x27, 0x100e1f0b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1290>
100e1efc0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e1efc4:     	add	x8, x8, #0xf78
100e1efc8:     	ldr	x2, [x8, #0x48]
100e1efcc:     	mov	x0, x20
100e1efd0:     	mov	x1, x27
100e1efd4:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e1efd8:     	ldr	x8, [x27]
100e1efdc:     	subs	x8, x8, #0x1
100e1efe0:     	str	x8, [x27]
100e1efe4:     	b.ne	0x100e1f008 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x11e8>
100e1efe8:     	ldr	x8, [x27, #0x8]
100e1efec:     	ldr	x8, [x8, #0x30]
100e1eff0:     	str	x28, [sp, #0x50]
100e1eff4:     	mov	x28, x0
100e1eff8:     	mov	x0, x27
100e1effc:     	blr	x8
100e1f000:     	mov	x0, x28
100e1f004:     	ldr	x28, [sp, #0x50]
100e1f008:     	cbz	x0, 0x100e1f0b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1290>
100e1f00c:     	str	x0, [x25, #0x20]
100e1f010:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e1f014:     	add	x8, x8, #0xf78
100e1f018:     	ldr	x0, [x8, #0x48]
100e1f01c:     	mov	x1, x25
100e1f020:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e1f024:     	mov	x27, x0
100e1f028:     	ldr	x8, [x25]
100e1f02c:     	subs	x8, x8, #0x1
100e1f030:     	str	x8, [x25]
100e1f034:     	b.ne	0x100e1f048 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1228>
100e1f038:     	ldr	x8, [x25, #0x8]
100e1f03c:     	ldr	x8, [x8, #0x30]
100e1f040:     	mov	x0, x25
100e1f044:     	blr	x8
100e1f048:     	mov	w8, #0x84               ; =132
100e1f04c:     	str	w8, [x21, #0x28]
100e1f050:     	mov	x0, x20
100e1f054:     	ldr	x1, [sp, #0x58]
100e1f058:     	mov	x2, x27
100e1f05c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e1f060:     	mov	x25, x0
100e1f064:     	ldr	x8, [x27]
100e1f068:     	subs	x8, x8, #0x1
100e1f06c:     	str	x8, [x27]
100e1f070:     	b.ne	0x100e1f084 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1264>
100e1f074:     	ldr	x8, [x27, #0x8]
100e1f078:     	ldr	x8, [x8, #0x30]
100e1f07c:     	mov	x0, x27
100e1f080:     	blr	x8
100e1f084:     	cbz	x25, 0x100e1f0f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x12d8>
100e1f088:     	str	x25, [sp, #0xa0]
100e1f08c:     	ldr	x8, [x24]
100e1f090:     	add	x8, x8, #0x1
100e1f094:     	str	x8, [x24]
100e1f098:     	add	x1, sp, #0xa0
100e1f09c:     	mov	x0, x20
100e1f0a0:     	mov	x2, x24
100e1f0a4:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
100e1f0a8:     	mov	w1, #0x86               ; =134
100e1f0ac:     	b	0x100e1f114 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x12f4>
100e1f0b0:     	ldr	q0, [x20, #0x60]
100e1f0b4:     	str	q0, [sp, #0xa0]
100e1f0b8:     	ldr	x8, [x20, #0x70]
100e1f0bc:     	str	x8, [sp, #0xb0]
100e1f0c0:     	stp	xzr, xzr, [x20, #0x68]
100e1f0c4:     	str	xzr, [x20, #0x60]
100e1f0c8:     	ldr	x8, [x25]
100e1f0cc:     	subs	x8, x8, #0x1
100e1f0d0:     	str	x8, [x25]
100e1f0d4:     	b.eq	0x100e1f0e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x12c0>
100e1f0d8:     	mov	w1, #0x85               ; =133
100e1f0dc:     	b	0x100e1f114 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x12f4>
100e1f0e0:     	ldr	x8, [x25, #0x8]
100e1f0e4:     	ldr	x8, [x8, #0x30]
100e1f0e8:     	mov	x0, x25
100e1f0ec:     	blr	x8
100e1f0f0:     	mov	w1, #0x85               ; =133
100e1f0f4:     	b	0x100e1f114 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x12f4>
100e1f0f8:     	ldr	q0, [x20, #0x60]
100e1f0fc:     	str	q0, [sp, #0xa0]
100e1f100:     	ldr	x8, [x20, #0x70]
100e1f104:     	str	x8, [sp, #0xb0]
100e1f108:     	stp	xzr, xzr, [x20, #0x68]
100e1f10c:     	str	xzr, [x20, #0x60]
100e1f110:     	mov	w1, #0x84               ; =132
100e1f114:     	ldr	q0, [sp, #0xa0]
100e1f118:     	stur	q0, [x29, #-0x80]
100e1f11c:     	ldr	x8, [sp, #0xb0]
100e1f120:     	stur	x8, [x29, #-0x70]
100e1f124:     	stp	xzr, xzr, [sp, #0xa8]
100e1f128:     	str	xzr, [sp, #0xa0]
100e1f12c:     	ldr	x8, [x24]
100e1f130:     	subs	x8, x8, #0x1
100e1f134:     	str	x8, [x24]
100e1f138:     	b.ne	0x100e1f154 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1334>
100e1f13c:     	ldr	x8, [x24, #0x8]
100e1f140:     	ldr	x8, [x8, #0x30]
100e1f144:     	mov	x0, x24
100e1f148:     	mov	x24, x1
100e1f14c:     	blr	x8
100e1f150:     	mov	x1, x24
100e1f154:     	ldur	q0, [x29, #-0x80]
100e1f158:     	str	q0, [sp, #0xa0]
100e1f15c:     	ldur	x8, [x29, #-0x70]
100e1f160:     	str	x8, [sp, #0xb0]
100e1f164:     	ldr	q0, [sp, #0xa0]
100e1f168:     	str	q0, [sp, #0x80]
100e1f16c:     	ldr	x8, [sp, #0xb0]
100e1f170:     	str	x8, [sp, #0x90]
100e1f174:     	stp	xzr, xzr, [sp, #0xa8]
100e1f178:     	str	xzr, [sp, #0xa0]
100e1f17c:     	ldr	x0, [x20, #0x140]
100e1f180:     	str	x28, [x20, #0x140]
100e1f184:     	cbz	x0, 0x100e1f1ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x138c>
100e1f188:     	ldr	x8, [x0]
100e1f18c:     	subs	x8, x8, #0x1
100e1f190:     	str	x8, [x0]
100e1f194:     	b.ne	0x100e1f1ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x138c>
100e1f198:     	ldr	x8, [x0, #0x8]
100e1f19c:     	ldr	x8, [x8, #0x30]
100e1f1a0:     	mov	x24, x1
100e1f1a4:     	blr	x8
100e1f1a8:     	mov	x1, x24
100e1f1ac:     	mov	x25, #0x0               ; =0
100e1f1b0:     	mov	x24, #0x0               ; =0
100e1f1b4:     	ldr	q0, [sp, #0x80]
100e1f1b8:     	str	q0, [sp, #0xa0]
100e1f1bc:     	ldr	x8, [sp, #0x90]
100e1f1c0:     	str	x8, [sp, #0xb0]
100e1f1c4:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>
100e1f1c8:     	ldr	x8, [x27, #0x8]
100e1f1cc:     	ldr	x8, [x8, #0x30]
100e1f1d0:     	mov	x0, x27
100e1f1d4:     	blr	x8
100e1f1d8:     	ldr	x8, [x28]
100e1f1dc:     	subs	x8, x8, #0x1
100e1f1e0:     	str	x8, [x28]
100e1f1e4:     	b.ne	0x100e1eb38 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xd18>
100e1f1e8:     	ldr	x8, [x28, #0x8]
100e1f1ec:     	ldr	x8, [x8, #0x30]
100e1f1f0:     	mov	x0, x28
100e1f1f4:     	blr	x8
100e1f1f8:     	ldr	x0, [sp, #0x50]
100e1f1fc:     	ldr	x8, [x0]
100e1f200:     	subs	x8, x8, #0x1
100e1f204:     	str	x8, [x0]
100e1f208:     	b.ne	0x100e1eb4c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xd2c>
100e1f20c:     	ldr	x8, [x0, #0x8]
100e1f210:     	ldr	x8, [x8, #0x30]
100e1f214:     	blr	x8
100e1f218:     	ldr	x8, [x24]
100e1f21c:     	subs	x8, x8, #0x1
100e1f220:     	str	x8, [x24]
100e1f224:     	b.ne	0x100e1eb5c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xd3c>
100e1f228:     	ldr	x8, [x24, #0x8]
100e1f22c:     	ldr	x8, [x8, #0x30]
100e1f230:     	mov	x0, x24
100e1f234:     	blr	x8
100e1f238:     	ldr	x0, [sp, #0x48]
100e1f23c:     	ldr	x8, [x0]
100e1f240:     	subs	x8, x8, #0x1
100e1f244:     	str	x8, [x0]
100e1f248:     	b.eq	0x100e1f7d8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x19b8>
100e1f24c:     	mov	w1, #0x77               ; =119
100e1f250:     	b	0x100e1edc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xfa8>
100e1f254:     	mov	x25, #0x0               ; =0
100e1f258:     	ldr	q0, [x20, #0x60]
100e1f25c:     	str	q0, [sp, #0xa0]
100e1f260:     	ldr	x8, [x20, #0x70]
100e1f264:     	str	x8, [sp, #0xb0]
100e1f268:     	stp	xzr, xzr, [x20, #0x68]
100e1f26c:     	str	xzr, [x20, #0x60]
100e1f270:     	mov	w1, #0x87               ; =135
100e1f274:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>
100e1f278:     	ldr	x8, [x27, #0x8]
100e1f27c:     	ldr	x8, [x8, #0x30]
100e1f280:     	mov	x0, x27
100e1f284:     	blr	x8
100e1f288:     	ldr	x8, [x28]
100e1f28c:     	subs	x8, x8, #0x1
100e1f290:     	str	x8, [x28]
100e1f294:     	b.ne	0x100e1ec04 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xde4>
100e1f298:     	ldr	x8, [x28, #0x8]
100e1f29c:     	ldr	x8, [x8, #0x30]
100e1f2a0:     	mov	x0, x28
100e1f2a4:     	blr	x8
100e1f2a8:     	ldr	x0, [sp, #0x50]
100e1f2ac:     	ldr	x8, [x0]
100e1f2b0:     	subs	x8, x8, #0x1
100e1f2b4:     	str	x8, [x0]
100e1f2b8:     	b.ne	0x100e1ec18 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xdf8>
100e1f2bc:     	ldr	x8, [x0, #0x8]
100e1f2c0:     	ldr	x8, [x8, #0x30]
100e1f2c4:     	blr	x8
100e1f2c8:     	ldr	x8, [x24]
100e1f2cc:     	subs	x8, x8, #0x1
100e1f2d0:     	str	x8, [x24]
100e1f2d4:     	b.ne	0x100e1ec28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xe08>
100e1f2d8:     	ldr	x8, [x24, #0x8]
100e1f2dc:     	ldr	x8, [x8, #0x30]
100e1f2e0:     	mov	x0, x24
100e1f2e4:     	blr	x8
100e1f2e8:     	ldr	x0, [sp, #0x48]
100e1f2ec:     	ldr	x8, [x0]
100e1f2f0:     	subs	x8, x8, #0x1
100e1f2f4:     	str	x8, [x0]
100e1f2f8:     	b.ne	0x100e1ec3c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xe1c>
100e1f2fc:     	ldr	x8, [x0, #0x8]
100e1f300:     	ldr	x8, [x8, #0x30]
100e1f304:     	blr	x8
100e1f308:     	ldr	x0, [sp, #0x40]
100e1f30c:     	ldr	x8, [x0]
100e1f310:     	subs	x8, x8, #0x1
100e1f314:     	str	x8, [x0]
100e1f318:     	b.eq	0x100e1f8a0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1a80>
100e1f31c:     	mov	w1, #0x78               ; =120
100e1f320:     	b	0x100e1edc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xfa8>
100e1f324:     	mov	x25, #0x0               ; =0
100e1f328:     	ldr	q0, [x20, #0x60]
100e1f32c:     	str	q0, [sp, #0xa0]
100e1f330:     	ldr	x8, [x20, #0x70]
100e1f334:     	str	x8, [sp, #0xb0]
100e1f338:     	stp	xzr, xzr, [x20, #0x68]
100e1f33c:     	str	xzr, [x20, #0x60]
100e1f340:     	mov	w1, #0x88               ; =136
100e1f344:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>
100e1f348:     	mov	x25, #0x0               ; =0
100e1f34c:     	ldr	q0, [x20, #0x60]
100e1f350:     	str	q0, [sp, #0xa0]
100e1f354:     	ldr	x8, [x20, #0x70]
100e1f358:     	str	x8, [sp, #0xb0]
100e1f35c:     	stp	xzr, xzr, [x20, #0x68]
100e1f360:     	str	xzr, [x20, #0x60]
100e1f364:     	mov	w1, #0x89               ; =137
100e1f368:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>
100e1f36c:     	ldr	q0, [x20, #0x60]
100e1f370:     	str	q0, [sp, #0xa0]
100e1f374:     	ldr	x8, [x20, #0x70]
100e1f378:     	str	x8, [sp, #0xb0]
100e1f37c:     	stp	xzr, xzr, [x20, #0x68]
100e1f380:     	str	xzr, [x20, #0x60]
100e1f384:     	ldr	x8, [x27]
100e1f388:     	subs	x8, x8, #0x1
100e1f38c:     	str	x8, [x27]
100e1f390:     	b.ne	0x100e1f3a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1584>
100e1f394:     	ldr	x8, [x27, #0x8]
100e1f398:     	ldr	x8, [x8, #0x30]
100e1f39c:     	mov	x0, x27
100e1f3a0:     	blr	x8
100e1f3a4:     	mov	x25, #0x0               ; =0
100e1f3a8:     	mov	w1, #0x8a               ; =138
100e1f3ac:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>
100e1f3b0:     	ldr	x8, [x27, #0x8]
100e1f3b4:     	ldr	x8, [x8, #0x30]
100e1f3b8:     	mov	x0, x27
100e1f3bc:     	blr	x8
100e1f3c0:     	ldr	x8, [x28]
100e1f3c4:     	subs	x8, x8, #0x1
100e1f3c8:     	str	x8, [x28]
100e1f3cc:     	b.ne	0x100e1e954 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xb34>
100e1f3d0:     	ldr	x8, [x28, #0x8]
100e1f3d4:     	ldr	x8, [x8, #0x30]
100e1f3d8:     	mov	x0, x28
100e1f3dc:     	blr	x8
100e1f3e0:     	ldr	x9, [sp, #0x58]
100e1f3e4:     	ldr	x8, [x9]
100e1f3e8:     	subs	x8, x8, #0x1
100e1f3ec:     	str	x8, [x9]
100e1f3f0:     	b.ne	0x100e1e968 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xb48>
100e1f3f4:     	ldr	x0, [sp, #0x58]
100e1f3f8:     	ldr	x8, [x0, #0x8]
100e1f3fc:     	ldr	x8, [x8, #0x30]
100e1f400:     	blr	x8
100e1f404:     	cbz	x25, 0x100e1f34c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x152c>
100e1f408:     	mov	w8, #0x8f               ; =143
100e1f40c:     	str	w8, [x21, #0x28]
100e1f410:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1f414:     	ldr	x2, [x8, #0xad0]
100e1f418:     	mov	x0, x20
100e1f41c:     	mov	x1, x25
100e1f420:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e1f424:     	cbz	x0, 0x100e1f4b4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1694>
100e1f428:     	ldr	x8, [x0]
100e1f42c:     	subs	x8, x8, #0x1
100e1f430:     	str	x8, [x0]
100e1f434:     	b.ne	0x100e1f444 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1624>
100e1f438:     	ldr	x8, [x0, #0x8]
100e1f43c:     	ldr	x8, [x8, #0x30]
100e1f440:     	blr	x8
100e1f444:     	ldr	x0, [x20, #0x38]
100e1f448:     	bl	0x100e18388 <_popFrameStack>
100e1f44c:     	ldr	x8, [x24]
100e1f450:     	add	x8, x8, #0x1
100e1f454:     	str	x8, [x24]
100e1f458:     	ldr	x8, [x22]
100e1f45c:     	subs	x8, x8, #0x1
100e1f460:     	str	x8, [x22]
100e1f464:     	b.eq	0x100e1f4d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x16b4>
100e1f468:     	ldr	x8, [x23]
100e1f46c:     	subs	x8, x8, #0x1
100e1f470:     	str	x8, [x23]
100e1f474:     	b.eq	0x100e1f4f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x16d4>
100e1f478:     	ldr	x8, [x24]
100e1f47c:     	subs	x8, x8, #0x1
100e1f480:     	str	x8, [x24]
100e1f484:     	b.eq	0x100e1f514 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x16f4>
100e1f488:     	ldr	x8, [x25]
100e1f48c:     	subs	x8, x8, #0x1
100e1f490:     	str	x8, [x25]
100e1f494:     	b.ne	0x100e1e340 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x520>
100e1f498:     	b	0x100e1f534 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1714>
100e1f49c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1f4a0:     	ldr	x2, [x8, #0x9e8]
100e1f4a4:     	add	x1, sp, #0xa0
100e1f4a8:     	mov	x0, x20
100e1f4ac:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e1f4b0:     	b	0x100e1e5d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x7b4>
100e1f4b4:     	ldr	q0, [x20, #0x60]
100e1f4b8:     	str	q0, [sp, #0xa0]
100e1f4bc:     	ldr	x8, [x20, #0x70]
100e1f4c0:     	str	x8, [sp, #0xb0]
100e1f4c4:     	stp	xzr, xzr, [x20, #0x68]
100e1f4c8:     	str	xzr, [x20, #0x60]
100e1f4cc:     	mov	w1, #0x8f               ; =143
100e1f4d0:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>
100e1f4d4:     	ldr	x8, [x22, #0x8]
100e1f4d8:     	ldr	x8, [x8, #0x30]
100e1f4dc:     	mov	x0, x22
100e1f4e0:     	blr	x8
100e1f4e4:     	ldr	x8, [x23]
100e1f4e8:     	subs	x8, x8, #0x1
100e1f4ec:     	str	x8, [x23]
100e1f4f0:     	b.ne	0x100e1f478 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1658>
100e1f4f4:     	ldr	x8, [x23, #0x8]
100e1f4f8:     	ldr	x8, [x8, #0x30]
100e1f4fc:     	mov	x0, x23
100e1f500:     	blr	x8
100e1f504:     	ldr	x8, [x24]
100e1f508:     	subs	x8, x8, #0x1
100e1f50c:     	str	x8, [x24]
100e1f510:     	b.ne	0x100e1f488 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1668>
100e1f514:     	ldr	x8, [x24, #0x8]
100e1f518:     	ldr	x8, [x8, #0x30]
100e1f51c:     	mov	x0, x24
100e1f520:     	blr	x8
100e1f524:     	ldr	x8, [x25]
100e1f528:     	subs	x8, x8, #0x1
100e1f52c:     	str	x8, [x25]
100e1f530:     	b.ne	0x100e1e340 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x520>
100e1f534:     	ldr	x8, [x25, #0x8]
100e1f538:     	ldr	x8, [x8, #0x30]
100e1f53c:     	mov	x0, x25
100e1f540:     	blr	x8
100e1f544:     	b	0x100e1e340 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x520>
100e1f548:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1f54c:     	ldr	x2, [x8, #0x9e8]
100e1f550:     	add	x1, sp, #0xa0
100e1f554:     	mov	x0, x20
100e1f558:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e1f55c:     	b	0x100e1f110 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x12f0>
100e1f560:     	mov	w1, #0x71               ; =113
100e1f564:     	ldr	x8, [sp, #0xb0]
100e1f568:     	cbnz	x8, 0x100e1ef34 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1114>
100e1f56c:     	b	0x100e1f164 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1344>
100e1f570:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1f574:     	ldr	x2, [x8, #0x930]
100e1f578:     	add	x1, sp, #0xa0
100e1f57c:     	mov	x0, x20
100e1f580:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e1f584:     	ldr	x8, [x27]
100e1f588:     	subs	x8, x8, #0x1
100e1f58c:     	str	x8, [x27]
100e1f590:     	b.eq	0x100e1f6d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x18b0>
100e1f594:     	ldr	x8, [x28]
100e1f598:     	subs	x8, x8, #0x1
100e1f59c:     	str	x8, [x28]
100e1f5a0:     	b.eq	0x100e1f6f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x18d0>
100e1f5a4:     	ldr	x9, [sp, #0x50]
100e1f5a8:     	ldr	x8, [x9]
100e1f5ac:     	subs	x8, x8, #0x1
100e1f5b0:     	str	x8, [x9]
100e1f5b4:     	b.eq	0x100e1f714 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x18f4>
100e1f5b8:     	ldr	x9, [sp, #0x58]
100e1f5bc:     	ldr	x8, [x9]
100e1f5c0:     	subs	x8, x8, #0x1
100e1f5c4:     	str	x8, [x9]
100e1f5c8:     	b.ne	0x100e1ecb8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xe98>
100e1f5cc:     	b	0x100e1f738 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1918>
100e1f5d0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1f5d4:     	ldr	x2, [x8, #0x930]
100e1f5d8:     	add	x1, sp, #0xa0
100e1f5dc:     	mov	x0, x20
100e1f5e0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e1f5e4:     	ldr	x8, [x27]
100e1f5e8:     	subs	x8, x8, #0x1
100e1f5ec:     	str	x8, [x27]
100e1f5f0:     	b.eq	0x100e1f748 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1928>
100e1f5f4:     	ldr	x8, [x28]
100e1f5f8:     	subs	x8, x8, #0x1
100e1f5fc:     	str	x8, [x28]
100e1f600:     	b.eq	0x100e1f768 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1948>
100e1f604:     	ldr	x9, [sp, #0x50]
100e1f608:     	ldr	x8, [x9]
100e1f60c:     	subs	x8, x8, #0x1
100e1f610:     	str	x8, [x9]
100e1f614:     	b.eq	0x100e1f78c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x196c>
100e1f618:     	ldr	x9, [sp, #0x58]
100e1f61c:     	ldr	x8, [x9]
100e1f620:     	subs	x8, x8, #0x1
100e1f624:     	str	x8, [x9]
100e1f628:     	b.eq	0x100e1f7b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1990>
100e1f62c:     	ldr	x9, [sp, #0x48]
100e1f630:     	ldr	x8, [x9]
100e1f634:     	subs	x8, x8, #0x1
100e1f638:     	str	x8, [x9]
100e1f63c:     	b.ne	0x100e1f24c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x142c>
100e1f640:     	b	0x100e1f7d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x19b4>
100e1f644:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100e1f648:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1f64c:     	ldr	x2, [x8, #0x930]
100e1f650:     	add	x1, sp, #0xa0
100e1f654:     	mov	x0, x20
100e1f658:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e1f65c:     	ldr	x8, [x27]
100e1f660:     	subs	x8, x8, #0x1
100e1f664:     	str	x8, [x27]
100e1f668:     	b.eq	0x100e1f7ec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x19cc>
100e1f66c:     	ldr	x8, [x28]
100e1f670:     	subs	x8, x8, #0x1
100e1f674:     	str	x8, [x28]
100e1f678:     	b.eq	0x100e1f80c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x19ec>
100e1f67c:     	ldr	x9, [sp, #0x50]
100e1f680:     	ldr	x8, [x9]
100e1f684:     	subs	x8, x8, #0x1
100e1f688:     	str	x8, [x9]
100e1f68c:     	b.eq	0x100e1f830 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1a10>
100e1f690:     	ldr	x9, [sp, #0x58]
100e1f694:     	ldr	x8, [x9]
100e1f698:     	subs	x8, x8, #0x1
100e1f69c:     	str	x8, [x9]
100e1f6a0:     	b.eq	0x100e1f854 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1a34>
100e1f6a4:     	ldr	x9, [sp, #0x48]
100e1f6a8:     	ldr	x8, [x9]
100e1f6ac:     	subs	x8, x8, #0x1
100e1f6b0:     	str	x8, [x9]
100e1f6b4:     	b.eq	0x100e1f878 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1a58>
100e1f6b8:     	ldr	x9, [sp, #0x40]
100e1f6bc:     	ldr	x8, [x9]
100e1f6c0:     	subs	x8, x8, #0x1
100e1f6c4:     	str	x8, [x9]
100e1f6c8:     	b.ne	0x100e1f31c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x14fc>
100e1f6cc:     	b	0x100e1f89c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1a7c>
100e1f6d0:     	ldr	x8, [x27, #0x8]
100e1f6d4:     	ldr	x8, [x8, #0x30]
100e1f6d8:     	mov	x0, x27
100e1f6dc:     	blr	x8
100e1f6e0:     	ldr	x8, [x28]
100e1f6e4:     	subs	x8, x8, #0x1
100e1f6e8:     	str	x8, [x28]
100e1f6ec:     	b.ne	0x100e1f5a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1784>
100e1f6f0:     	ldr	x8, [x28, #0x8]
100e1f6f4:     	ldr	x8, [x8, #0x30]
100e1f6f8:     	mov	x0, x28
100e1f6fc:     	blr	x8
100e1f700:     	ldr	x9, [sp, #0x50]
100e1f704:     	ldr	x8, [x9]
100e1f708:     	subs	x8, x8, #0x1
100e1f70c:     	str	x8, [x9]
100e1f710:     	b.ne	0x100e1f5b8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1798>
100e1f714:     	ldr	x0, [sp, #0x50]
100e1f718:     	ldr	x8, [x0, #0x8]
100e1f71c:     	ldr	x8, [x8, #0x30]
100e1f720:     	blr	x8
100e1f724:     	ldr	x9, [sp, #0x58]
100e1f728:     	ldr	x8, [x9]
100e1f72c:     	subs	x8, x8, #0x1
100e1f730:     	str	x8, [x9]
100e1f734:     	b.ne	0x100e1ecb8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xe98>
100e1f738:     	ldr	x0, [sp, #0x58]
100e1f73c:     	ldr	x8, [x0, #0x8]
100e1f740:     	ldr	x8, [x8, #0x30]
100e1f744:     	b	0x100e1eccc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xeac>
100e1f748:     	ldr	x8, [x27, #0x8]
100e1f74c:     	ldr	x8, [x8, #0x30]
100e1f750:     	mov	x0, x27
100e1f754:     	blr	x8
100e1f758:     	ldr	x8, [x28]
100e1f75c:     	subs	x8, x8, #0x1
100e1f760:     	str	x8, [x28]
100e1f764:     	b.ne	0x100e1f604 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x17e4>
100e1f768:     	ldr	x8, [x28, #0x8]
100e1f76c:     	ldr	x8, [x8, #0x30]
100e1f770:     	mov	x0, x28
100e1f774:     	blr	x8
100e1f778:     	ldr	x9, [sp, #0x50]
100e1f77c:     	ldr	x8, [x9]
100e1f780:     	subs	x8, x8, #0x1
100e1f784:     	str	x8, [x9]
100e1f788:     	b.ne	0x100e1f618 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x17f8>
100e1f78c:     	ldr	x0, [sp, #0x50]
100e1f790:     	ldr	x8, [x0, #0x8]
100e1f794:     	ldr	x8, [x8, #0x30]
100e1f798:     	blr	x8
100e1f79c:     	ldr	x9, [sp, #0x58]
100e1f7a0:     	ldr	x8, [x9]
100e1f7a4:     	subs	x8, x8, #0x1
100e1f7a8:     	str	x8, [x9]
100e1f7ac:     	b.ne	0x100e1f62c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x180c>
100e1f7b0:     	ldr	x0, [sp, #0x58]
100e1f7b4:     	ldr	x8, [x0, #0x8]
100e1f7b8:     	ldr	x8, [x8, #0x30]
100e1f7bc:     	blr	x8
100e1f7c0:     	ldr	x9, [sp, #0x48]
100e1f7c4:     	ldr	x8, [x9]
100e1f7c8:     	subs	x8, x8, #0x1
100e1f7cc:     	str	x8, [x9]
100e1f7d0:     	b.ne	0x100e1f24c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x142c>
100e1f7d4:     	ldr	x0, [sp, #0x48]
100e1f7d8:     	ldr	x8, [x0, #0x8]
100e1f7dc:     	ldr	x8, [x8, #0x30]
100e1f7e0:     	blr	x8
100e1f7e4:     	mov	w1, #0x77               ; =119
100e1f7e8:     	b	0x100e1edc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xfa8>
100e1f7ec:     	ldr	x8, [x27, #0x8]
100e1f7f0:     	ldr	x8, [x8, #0x30]
100e1f7f4:     	mov	x0, x27
100e1f7f8:     	blr	x8
100e1f7fc:     	ldr	x8, [x28]
100e1f800:     	subs	x8, x8, #0x1
100e1f804:     	str	x8, [x28]
100e1f808:     	b.ne	0x100e1f67c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x185c>
100e1f80c:     	ldr	x8, [x28, #0x8]
100e1f810:     	ldr	x8, [x8, #0x30]
100e1f814:     	mov	x0, x28
100e1f818:     	blr	x8
100e1f81c:     	ldr	x9, [sp, #0x50]
100e1f820:     	ldr	x8, [x9]
100e1f824:     	subs	x8, x8, #0x1
100e1f828:     	str	x8, [x9]
100e1f82c:     	b.ne	0x100e1f690 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1870>
100e1f830:     	ldr	x0, [sp, #0x50]
100e1f834:     	ldr	x8, [x0, #0x8]
100e1f838:     	ldr	x8, [x8, #0x30]
100e1f83c:     	blr	x8
100e1f840:     	ldr	x9, [sp, #0x58]
100e1f844:     	ldr	x8, [x9]
100e1f848:     	subs	x8, x8, #0x1
100e1f84c:     	str	x8, [x9]
100e1f850:     	b.ne	0x100e1f6a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1884>
100e1f854:     	ldr	x0, [sp, #0x58]
100e1f858:     	ldr	x8, [x0, #0x8]
100e1f85c:     	ldr	x8, [x8, #0x30]
100e1f860:     	blr	x8
100e1f864:     	ldr	x9, [sp, #0x48]
100e1f868:     	ldr	x8, [x9]
100e1f86c:     	subs	x8, x8, #0x1
100e1f870:     	str	x8, [x9]
100e1f874:     	b.ne	0x100e1f6b8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x1898>
100e1f878:     	ldr	x0, [sp, #0x48]
100e1f87c:     	ldr	x8, [x0, #0x8]
100e1f880:     	ldr	x8, [x8, #0x30]
100e1f884:     	blr	x8
100e1f888:     	ldr	x9, [sp, #0x40]
100e1f88c:     	ldr	x8, [x9]
100e1f890:     	subs	x8, x8, #0x1
100e1f894:     	str	x8, [x9]
100e1f898:     	b.ne	0x100e1f31c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x14fc>
100e1f89c:     	ldr	x0, [sp, #0x40]
100e1f8a0:     	ldr	x8, [x0, #0x8]
100e1f8a4:     	ldr	x8, [x8, #0x30]
100e1f8a8:     	blr	x8
100e1f8ac:     	mov	w1, #0x78               ; =120
100e1f8b0:     	b	0x100e1edc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0xfa8>
100e1f8b4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1f8b8:     	ldr	x2, [x8, #0x950]
100e1f8bc:     	add	x1, sp, #0xa0
100e1f8c0:     	mov	x0, x20
100e1f8c4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e1f8c8:     	mov	x25, #0x0               ; =0
100e1f8cc:     	mov	w1, #0x88               ; =136
100e1f8d0:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>
100e1f8d4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1f8d8:     	ldr	x2, [x8, #0x968]
100e1f8dc:     	add	x1, sp, #0xa0
100e1f8e0:     	mov	x0, x20
100e1f8e4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e1f8e8:     	mov	x25, #0x0               ; =0
100e1f8ec:     	mov	w1, #0x89               ; =137
100e1f8f0:     	b	0x100e1e0f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__8__ensure_process+0x2d0>

0000000100e1f8f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract>:
100e1f8f4:     	stp	x28, x27, [sp, #-0x60]!
100e1f8f8:     	stp	x26, x25, [sp, #0x10]
100e1f8fc:     	stp	x24, x23, [sp, #0x20]
100e1f900:     	stp	x22, x21, [sp, #0x30]
100e1f904:     	stp	x20, x19, [sp, #0x40]
100e1f908:     	stp	x29, x30, [sp, #0x50]
100e1f90c:     	add	x29, sp, #0x50
100e1f910:     	sub	sp, sp, #0x1d0
100e1f914:     	mov	x21, x0
100e1f918:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1f91c:     	ldr	x8, [x8, #0x10]
100e1f920:     	ldr	x8, [x8]
100e1f924:     	stur	x8, [x29, #-0x60]
100e1f928:     	ldp	x26, x19, [x2]
100e1f92c:     	stp	xzr, xzr, [x29, #-0xc0]
100e1f930:     	stur	xzr, [x29, #-0xb0]
100e1f934:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1f938:     	ldr	x22, [x8, #0x8d8]
100e1f93c:     	cbz	x22, 0x100e1f97c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x88>
100e1f940:     	ldr	x8, [x22]
100e1f944:     	cmp	x8, #0x2
100e1f948:     	b.lt	0x100e1f958 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x64>
100e1f94c:     	sub	x8, x8, #0x1
100e1f950:     	str	x8, [x22]
100e1f954:     	b	0x100e1f97c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x88>
100e1f958:     	ldr	x9, [x22, #0x10]
100e1f95c:     	cbz	x9, 0x100e1f9a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xb0>
100e1f960:     	subs	x8, x8, #0x1
100e1f964:     	str	x8, [x22]
100e1f968:     	b.ne	0x100e1f97c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x88>
100e1f96c:     	ldr	x8, [x22, #0x8]
100e1f970:     	ldr	x8, [x8, #0x30]
100e1f974:     	mov	x0, x22
100e1f978:     	blr	x8
100e1f97c:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e1f980:     	add	x20, x20, #0x858
100e1f984:     	ldr	x1, [x20]
100e1f988:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e1f98c:     	ldr	x2, [x8, #0xdd0]
100e1f990:     	mov	x0, x21
100e1f994:     	mov	w3, #0x40               ; =64
100e1f998:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e1f99c:     	mov	x22, x0
100e1f9a0:     	str	x0, [x20, #0x80]
100e1f9a4:     	ldr	x9, [x21, #0x38]
100e1f9a8:     	add	x10, x22, #0x58
100e1f9ac:     	ldr	x8, [x9, #0x8]
100e1f9b0:     	str	x8, [x22, #0x88]
100e1f9b4:     	str	x10, [x9, #0x8]
100e1f9b8:     	cbz	x8, 0x100e1fa04 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x110>
100e1f9bc:     	ldrb	w9, [x8, #0x45]
100e1f9c0:     	cmp	w9, #0x1
100e1f9c4:     	b.eq	0x100e1f9e4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xf0>
100e1f9c8:     	ldr	x9, [x8, #0x38]
100e1f9cc:     	ldr	x10, [x8, #0x20]
100e1f9d0:     	ldrsw	x11, [x10, #0xa8]
100e1f9d4:     	add	x10, x10, x11, lsl #1
100e1f9d8:     	add	x10, x10, #0xb8
100e1f9dc:     	cmp	x9, x10
100e1f9e0:     	b.lo	0x100e1fa04 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x110>
100e1f9e4:     	ldr	x9, [x22, #0x80]
100e1f9e8:     	cbz	x9, 0x100e1fa04 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x110>
100e1f9ec:     	ldr	x8, [x8, #0x28]
100e1f9f0:     	str	x8, [x9, #0x10]
100e1f9f4:     	cbz	x8, 0x100e1fa04 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x110>
100e1f9f8:     	ldr	x9, [x8]
100e1f9fc:     	add	x9, x9, #0x1
100e1fa00:     	str	x9, [x8]
100e1fa04:     	str	wzr, [x22, #0x40]
100e1fa08:     	ldr	x8, [x22]
100e1fa0c:     	add	x8, x8, #0x1
100e1fa10:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1fa14:     	ldr	x27, [x27, #0x3a0]
100e1fa18:     	str	x8, [x22]
100e1fa1c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1fa20:     	ldr	x28, [x28, #0x380]
100e1fa24:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1fa28:     	ldr	x8, [x8, #0x388]
100e1fa2c:     	cmp	x19, x27
100e1fa30:     	b.eq	0x100e1fe2c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x538>
100e1fa34:     	cmp	x19, x28
100e1fa38:     	b.eq	0x100e1fe40 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x54c>
100e1fa3c:     	cmp	x19, x8
100e1fa40:     	b.eq	0x100e1fe40 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x54c>
100e1fa44:     	ldr	x8, [x19, #0x8]
100e1fa48:     	ldr	x9, [x8, #0x60]
100e1fa4c:     	cbz	x9, 0x100e1fa68 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x174>
100e1fa50:     	ldr	x9, [x9, #0x48]
100e1fa54:     	cbz	x9, 0x100e1fa68 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x174>
100e1fa58:     	mov	x0, x19
100e1fa5c:     	blr	x9
100e1fa60:     	sxtw	x0, w0
100e1fa64:     	b	0x100e1fa9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1a8>
100e1fa68:     	ldr	x9, [x8, #0x70]
100e1fa6c:     	cbz	x9, 0x100e1fa84 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x190>
100e1fa70:     	ldr	x9, [x9]
100e1fa74:     	cbz	x9, 0x100e1fa84 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x190>
100e1fa78:     	mov	x0, x19
100e1fa7c:     	blr	x9
100e1fa80:     	b	0x100e1fa9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1a8>
100e1fa84:     	ldr	x8, [x8, #0x68]
100e1fa88:     	cbz	x8, 0x100e1fe2c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x538>
100e1fa8c:     	ldr	x8, [x8]
100e1fa90:     	cbz	x8, 0x100e1fe2c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x538>
100e1fa94:     	mov	x0, x19
100e1fa98:     	blr	x8
100e1fa9c:     	cmp	x0, #0x0
100e1faa0:     	b.gt	0x100e1fe2c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x538>
100e1faa4:     	cbz	x0, 0x100e1fe40 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x54c>
100e1faa8:     	ldr	q0, [x21, #0x60]
100e1faac:     	stur	q0, [x29, #-0xc0]
100e1fab0:     	ldr	x8, [x21, #0x70]
100e1fab4:     	stur	x8, [x29, #-0xb0]
100e1fab8:     	stp	xzr, xzr, [x21, #0x68]
100e1fabc:     	str	xzr, [x21, #0x60]
100e1fac0:     	stur	x8, [x29, #-0xd0]
100e1fac4:     	ldur	q0, [x29, #-0xc0]
100e1fac8:     	stur	q0, [x29, #-0xe0]
100e1facc:     	str	xzr, [sp, #0x78]
100e1fad0:     	mov	x28, #0x0               ; =0
100e1fad4:     	mov	x27, #0x0               ; =0
100e1fad8:     	mov	x25, #0x0               ; =0
100e1fadc:     	mov	x24, #0x0               ; =0
100e1fae0:     	ldur	q0, [x29, #-0xe0]
100e1fae4:     	stur	q0, [x29, #-0xc0]
100e1fae8:     	ldur	x8, [x29, #-0xd0]
100e1faec:     	stur	x8, [x29, #-0xb0]
100e1faf0:     	mov	w20, #0x93              ; =147
100e1faf4:     	ldur	x23, [x29, #-0xb0]
100e1faf8:     	cbz	x23, 0x100e1fb30 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x23c>
100e1fafc:     	ldr	x8, [x23, #0x18]
100e1fb00:     	cmp	x8, x22
100e1fb04:     	b.eq	0x100e1fb70 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x27c>
100e1fb08:     	mov	x0, x22
100e1fb0c:     	mov	x1, x20
100e1fb10:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1fb14:     	str	x23, [x0, #0x10]
100e1fb18:     	ldr	x8, [x23]
100e1fb1c:     	add	x8, x8, #0x1
100e1fb20:     	str	x8, [x23]
100e1fb24:     	ldur	x8, [x29, #-0xb0]
100e1fb28:     	cbnz	x8, 0x100e1fb44 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x250>
100e1fb2c:     	b	0x100e1fb6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x278>
100e1fb30:     	mov	x0, x22
100e1fb34:     	mov	x1, x20
100e1fb38:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1fb3c:     	ldur	x8, [x29, #-0xb0]
100e1fb40:     	cbz	x8, 0x100e1fb6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x278>
100e1fb44:     	ldr	x9, [x8]
100e1fb48:     	subs	x9, x9, #0x1
100e1fb4c:     	str	x9, [x8]
100e1fb50:     	b.ne	0x100e1fb6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x278>
100e1fb54:     	ldr	x9, [x8, #0x8]
100e1fb58:     	ldr	x9, [x9, #0x30]
100e1fb5c:     	mov	x20, x0
100e1fb60:     	mov	x0, x8
100e1fb64:     	blr	x9
100e1fb68:     	mov	x0, x20
100e1fb6c:     	stur	x0, [x29, #-0xb0]
100e1fb70:     	stp	x27, x28, [sp, #0x30]
100e1fb74:     	stp	x25, xzr, [sp, #0x20]
100e1fb78:     	ldr	x23, [sp, #0x78]
100e1fb7c:     	stp	x23, x24, [sp, #0x10]
100e1fb80:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e1fb84:     	add	x1, x1, #0xbd2
100e1fb88:     	stp	x26, x19, [sp]
100e1fb8c:     	mov	x0, x22
100e1fb90:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e1fb94:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e1fb98:     	ldr	x0, [x20, #0x8d8]
100e1fb9c:     	cmp	x22, x0
100e1fba0:     	b.ne	0x100e1fbc4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2d0>
100e1fba4:     	ldr	x8, [x0]
100e1fba8:     	subs	x8, x8, #0x1
100e1fbac:     	str	x8, [x0]
100e1fbb0:     	b.ne	0x100e1fbc0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2cc>
100e1fbb4:     	ldr	x8, [x0, #0x8]
100e1fbb8:     	ldr	x8, [x8, #0x30]
100e1fbbc:     	blr	x8
100e1fbc0:     	str	xzr, [x20, #0x8d8]
100e1fbc4:     	ldr	x8, [x21, #0x38]
100e1fbc8:     	ldr	x9, [x8, #0x8]
100e1fbcc:     	ldp	x20, x9, [x9, #0x28]
100e1fbd0:     	str	x9, [x8, #0x8]
100e1fbd4:     	mov	w8, #-0x1               ; =-1
100e1fbd8:     	str	w8, [x20, #0x40]
100e1fbdc:     	ldr	x0, [x20, #0x10]
100e1fbe0:     	cbz	x0, 0x100e1fbf8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x304>
100e1fbe4:     	str	xzr, [x20, #0x10]
100e1fbe8:     	ldr	x8, [x0]
100e1fbec:     	subs	x8, x8, #0x1
100e1fbf0:     	str	x8, [x0]
100e1fbf4:     	b.eq	0x100e1fe0c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x518>
100e1fbf8:     	ldr	x8, [x20]
100e1fbfc:     	subs	x8, x8, #0x1
100e1fc00:     	str	x8, [x20]
100e1fc04:     	b.ne	0x100e1fc18 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x324>
100e1fc08:     	ldr	x8, [x20, #0x8]
100e1fc0c:     	ldr	x8, [x8, #0x30]
100e1fc10:     	mov	x0, x20
100e1fc14:     	blr	x8
100e1fc18:     	str	xzr, [x20, #0x88]
100e1fc1c:     	ldur	q0, [x29, #-0xc0]
100e1fc20:     	str	q0, [sp, #0x80]
100e1fc24:     	ldur	x8, [x29, #-0xb0]
100e1fc28:     	str	x8, [sp, #0x90]
100e1fc2c:     	stp	xzr, xzr, [x29, #-0xc0]
100e1fc30:     	stur	xzr, [x29, #-0xb0]
100e1fc34:     	cbz	x23, 0x100e1fc58 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x364>
100e1fc38:     	ldr	x8, [x23]
100e1fc3c:     	subs	x8, x8, #0x1
100e1fc40:     	str	x8, [x23]
100e1fc44:     	b.ne	0x100e1fc58 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x364>
100e1fc48:     	ldr	x8, [x23, #0x8]
100e1fc4c:     	ldr	x8, [x8, #0x30]
100e1fc50:     	mov	x0, x23
100e1fc54:     	blr	x8
100e1fc58:     	cbz	x24, 0x100e1fc7c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x388>
100e1fc5c:     	ldr	x8, [x24]
100e1fc60:     	subs	x8, x8, #0x1
100e1fc64:     	str	x8, [x24]
100e1fc68:     	b.ne	0x100e1fc7c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x388>
100e1fc6c:     	ldr	x8, [x24, #0x8]
100e1fc70:     	ldr	x8, [x8, #0x30]
100e1fc74:     	mov	x0, x24
100e1fc78:     	blr	x8
100e1fc7c:     	cbz	x25, 0x100e1fca0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x3ac>
100e1fc80:     	ldr	x8, [x25]
100e1fc84:     	subs	x8, x8, #0x1
100e1fc88:     	str	x8, [x25]
100e1fc8c:     	b.ne	0x100e1fca0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x3ac>
100e1fc90:     	ldr	x8, [x25, #0x8]
100e1fc94:     	ldr	x8, [x8, #0x30]
100e1fc98:     	mov	x0, x25
100e1fc9c:     	blr	x8
100e1fca0:     	cbz	x27, 0x100e1fcc4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x3d0>
100e1fca4:     	ldr	x8, [x27]
100e1fca8:     	subs	x8, x8, #0x1
100e1fcac:     	str	x8, [x27]
100e1fcb0:     	b.ne	0x100e1fcc4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x3d0>
100e1fcb4:     	ldr	x8, [x27, #0x8]
100e1fcb8:     	ldr	x8, [x8, #0x30]
100e1fcbc:     	mov	x0, x27
100e1fcc0:     	blr	x8
100e1fcc4:     	cbz	x28, 0x100e1fce8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x3f4>
100e1fcc8:     	ldr	x8, [x28]
100e1fccc:     	subs	x8, x8, #0x1
100e1fcd0:     	str	x8, [x28]
100e1fcd4:     	b.ne	0x100e1fce8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x3f4>
100e1fcd8:     	ldr	x8, [x28, #0x8]
100e1fcdc:     	ldr	x8, [x8, #0x30]
100e1fce0:     	mov	x0, x28
100e1fce4:     	blr	x8
100e1fce8:     	ldr	q0, [sp, #0x80]
100e1fcec:     	stur	q0, [x29, #-0xc0]
100e1fcf0:     	ldr	x8, [sp, #0x90]
100e1fcf4:     	stur	x8, [x29, #-0xb0]
100e1fcf8:     	ldr	x8, [x26]
100e1fcfc:     	subs	x8, x8, #0x1
100e1fd00:     	str	x8, [x26]
100e1fd04:     	b.eq	0x100e1fdd8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x4e4>
100e1fd08:     	ldr	x8, [x19]
100e1fd0c:     	subs	x8, x8, #0x1
100e1fd10:     	str	x8, [x19]
100e1fd14:     	b.eq	0x100e1fdf8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x504>
100e1fd18:     	ldur	x8, [x29, #-0xb0]
100e1fd1c:     	ldp	x0, x20, [x21, #0x60]
100e1fd20:     	ldr	x19, [x21, #0x70]
100e1fd24:     	ldur	q0, [x29, #-0xc0]
100e1fd28:     	str	q0, [x21, #0x60]
100e1fd2c:     	str	x8, [x21, #0x70]
100e1fd30:     	cbz	x0, 0x100e1fd50 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x45c>
100e1fd34:     	ldr	x8, [x0]
100e1fd38:     	subs	x8, x8, #0x1
100e1fd3c:     	str	x8, [x0]
100e1fd40:     	b.ne	0x100e1fd50 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x45c>
100e1fd44:     	ldr	x8, [x0, #0x8]
100e1fd48:     	ldr	x8, [x8, #0x30]
100e1fd4c:     	blr	x8
100e1fd50:     	cbz	x20, 0x100e1fd74 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x480>
100e1fd54:     	ldr	x8, [x20]
100e1fd58:     	subs	x8, x8, #0x1
100e1fd5c:     	str	x8, [x20]
100e1fd60:     	b.ne	0x100e1fd74 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x480>
100e1fd64:     	ldr	x8, [x20, #0x8]
100e1fd68:     	ldr	x8, [x8, #0x30]
100e1fd6c:     	mov	x0, x20
100e1fd70:     	blr	x8
100e1fd74:     	mov	x26, #0x0               ; =0
100e1fd78:     	cbz	x19, 0x100e1fd9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x4a8>
100e1fd7c:     	ldr	x8, [x19]
100e1fd80:     	subs	x8, x8, #0x1
100e1fd84:     	str	x8, [x19]
100e1fd88:     	b.ne	0x100e1fd9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x4a8>
100e1fd8c:     	ldr	x8, [x19, #0x8]
100e1fd90:     	ldr	x8, [x8, #0x30]
100e1fd94:     	mov	x0, x19
100e1fd98:     	blr	x8
100e1fd9c:     	ldur	x8, [x29, #-0x60]
100e1fda0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1fda4:     	ldr	x9, [x9, #0x10]
100e1fda8:     	ldr	x9, [x9]
100e1fdac:     	cmp	x9, x8
100e1fdb0:     	b.ne	0x100e20dd0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x14dc>
100e1fdb4:     	mov	x0, x26
100e1fdb8:     	add	sp, sp, #0x1d0
100e1fdbc:     	ldp	x29, x30, [sp, #0x50]
100e1fdc0:     	ldp	x20, x19, [sp, #0x40]
100e1fdc4:     	ldp	x22, x21, [sp, #0x30]
100e1fdc8:     	ldp	x24, x23, [sp, #0x20]
100e1fdcc:     	ldp	x26, x25, [sp, #0x10]
100e1fdd0:     	ldp	x28, x27, [sp], #0x60
100e1fdd4:     	ret
100e1fdd8:     	ldr	x8, [x26, #0x8]
100e1fddc:     	ldr	x8, [x8, #0x30]
100e1fde0:     	mov	x0, x26
100e1fde4:     	blr	x8
100e1fde8:     	ldr	x8, [x19]
100e1fdec:     	subs	x8, x8, #0x1
100e1fdf0:     	str	x8, [x19]
100e1fdf4:     	b.ne	0x100e1fd18 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x424>
100e1fdf8:     	ldr	x8, [x19, #0x8]
100e1fdfc:     	ldr	x8, [x8, #0x30]
100e1fe00:     	mov	x0, x19
100e1fe04:     	blr	x8
100e1fe08:     	b	0x100e1fd18 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x424>
100e1fe0c:     	ldr	x8, [x0, #0x8]
100e1fe10:     	ldr	x8, [x8, #0x30]
100e1fe14:     	blr	x8
100e1fe18:     	ldr	x8, [x20]
100e1fe1c:     	subs	x8, x8, #0x1
100e1fe20:     	str	x8, [x20]
100e1fe24:     	b.ne	0x100e1fc18 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x324>
100e1fe28:     	b	0x100e1fc08 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x314>
100e1fe2c:     	ldr	x8, [x19]
100e1fe30:     	add	x8, x8, #0x1
100e1fe34:     	str	x8, [x19]
100e1fe38:     	mov	x20, x19
100e1fe3c:     	b	0x100e1fe50 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x55c>
100e1fe40:     	mov	x0, x21
100e1fe44:     	mov	x1, #0x0                ; =0
100e1fe48:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e1fe4c:     	mov	x20, x0
100e1fe50:     	mov	x0, x20
100e1fe54:     	bl	0x1024c2008 <_MAKE_ITERATOR>
100e1fe58:     	mov	x24, x0
100e1fe5c:     	ldr	x8, [x20]
100e1fe60:     	subs	x8, x8, #0x1
100e1fe64:     	str	x8, [x20]
100e1fe68:     	b.ne	0x100e1fe7c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x588>
100e1fe6c:     	ldr	x8, [x20, #0x8]
100e1fe70:     	ldr	x8, [x8, #0x30]
100e1fe74:     	mov	x0, x20
100e1fe78:     	blr	x8
100e1fe7c:     	cbz	x24, 0x100e1faa8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1b4>
100e1fe80:     	mov	x0, x21
100e1fe84:     	mov	x1, #0x0                ; =0
100e1fe88:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e1fe8c:     	stp	x26, x0, [sp, #0x70]
100e1fe90:     	mov	x20, #0x0               ; =0
100e1fe94:     	adrp	x23, 0x102622000 <__MergedGlobals.111+0x168>
100e1fe98:     	b	0x100e1fea8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x5b4>
100e1fe9c:     	ldr	x1, [x21, #0x90]
100e1fea0:     	mov	x20, x25
100e1fea4:     	cbnz	x1, 0x100e20438 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xb44>
100e1fea8:     	ldr	x8, [x24, #0x8]
100e1feac:     	ldr	x8, [x8, #0xe0]
100e1feb0:     	cbz	x8, 0x100e201bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x8c8>
100e1feb4:     	mov	x0, x24
100e1feb8:     	blr	x8
100e1febc:     	cbz	x0, 0x100e201cc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x8d8>
100e1fec0:     	mov	x25, x0
100e1fec4:     	cbz	x20, 0x100e1ff50 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x65c>
100e1fec8:     	ldr	x8, [x20]
100e1fecc:     	subs	x8, x8, #0x1
100e1fed0:     	str	x8, [x20]
100e1fed4:     	b.ne	0x100e1fee8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x5f4>
100e1fed8:     	ldr	x8, [x20, #0x8]
100e1fedc:     	ldr	x8, [x8, #0x30]
100e1fee0:     	mov	x0, x20
100e1fee4:     	blr	x8
100e1fee8:     	ldr	x8, [x25]
100e1feec:     	add	x8, x8, #0x1
100e1fef0:     	str	x8, [x25]
100e1fef4:     	ldr	x8, [x20]
100e1fef8:     	subs	x8, x8, #0x1
100e1fefc:     	str	x8, [x20]
100e1ff00:     	b.eq	0x100e1ff6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x678>
100e1ff04:     	cmp	x25, x27
100e1ff08:     	b.eq	0x100e1ff64 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x670>
100e1ff0c:     	cmp	x25, x28
100e1ff10:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1ff14:     	ldr	x8, [x8, #0x388]
100e1ff18:     	ccmp	x25, x8, #0x4, ne
100e1ff1c:     	b.eq	0x100e1ffc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x6d4>
100e1ff20:     	ldr	x8, [x25, #0x8]
100e1ff24:     	ldr	x9, [x8, #0x60]
100e1ff28:     	cbz	x9, 0x100e1ff88 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x694>
100e1ff2c:     	ldr	x9, [x9, #0x48]
100e1ff30:     	cbz	x9, 0x100e1ff88 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x694>
100e1ff34:     	mov	x0, x25
100e1ff38:     	blr	x9
100e1ff3c:     	sxtw	x0, w0
100e1ff40:     	mov	x8, x25
100e1ff44:     	cmp	x0, #0x0
100e1ff48:     	b.gt	0x100e1ffd4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x6e0>
100e1ff4c:     	b	0x100e1ffc4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x6d0>
100e1ff50:     	ldr	x8, [x25]
100e1ff54:     	add	x8, x8, #0x1
100e1ff58:     	str	x8, [x25]
100e1ff5c:     	cmp	x25, x27
100e1ff60:     	b.ne	0x100e1ff0c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x618>
100e1ff64:     	mov	x8, x27
100e1ff68:     	b	0x100e1ffd4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x6e0>
100e1ff6c:     	ldr	x8, [x20, #0x8]
100e1ff70:     	ldr	x8, [x8, #0x30]
100e1ff74:     	mov	x0, x20
100e1ff78:     	blr	x8
100e1ff7c:     	cmp	x25, x27
100e1ff80:     	b.ne	0x100e1ff0c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x618>
100e1ff84:     	b	0x100e1ff64 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x670>
100e1ff88:     	ldr	x9, [x8, #0x70]
100e1ff8c:     	cbz	x9, 0x100e1ff98 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x6a4>
100e1ff90:     	ldr	x9, [x9]
100e1ff94:     	cbnz	x9, 0x100e1ffb0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x6bc>
100e1ff98:     	ldr	x9, [x8, #0x68]
100e1ff9c:     	mov	x8, x25
100e1ffa0:     	cbz	x9, 0x100e1ffd4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x6e0>
100e1ffa4:     	ldr	x9, [x9]
100e1ffa8:     	mov	x8, x25
100e1ffac:     	cbz	x9, 0x100e1ffd4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x6e0>
100e1ffb0:     	mov	x0, x25
100e1ffb4:     	blr	x9
100e1ffb8:     	mov	x8, x25
100e1ffbc:     	cmp	x0, #0x0
100e1ffc0:     	b.gt	0x100e1ffd4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x6e0>
100e1ffc4:     	cbnz	x0, 0x100e201b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x8bc>
100e1ffc8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e1ffcc:     	add	x8, x8, #0xf78
100e1ffd0:     	ldr	x8, [x8, #0x48]
100e1ffd4:     	mov	x0, x8
100e1ffd8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e1ffdc:     	cbz	x0, 0x100e200b8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x7c4>
100e1ffe0:     	mov	x26, x0
100e1ffe4:     	ldr	x2, [x23, #0x9b0]
100e1ffe8:     	mov	x0, x21
100e1ffec:     	mov	x1, x26
100e1fff0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1fff4:     	mov	x20, x0
100e1fff8:     	ldr	x8, [x26]
100e1fffc:     	subs	x8, x8, #0x1
100e20000:     	str	x8, [x26]
100e20004:     	b.ne	0x100e20018 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x724>
100e20008:     	ldr	x8, [x26, #0x8]
100e2000c:     	ldr	x8, [x8, #0x30]
100e20010:     	mov	x0, x26
100e20014:     	blr	x8
100e20018:     	cbz	x20, 0x100e200b8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x7c4>
100e2001c:     	mov	w8, #0x93               ; =147
100e20020:     	str	w8, [x22, #0x28]
100e20024:     	mov	x0, x21
100e20028:     	mov	x1, x20
100e2002c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e20030:     	mov	x26, x0
100e20034:     	ldr	x8, [x20]
100e20038:     	subs	x8, x8, #0x1
100e2003c:     	str	x8, [x20]
100e20040:     	b.ne	0x100e20054 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x760>
100e20044:     	ldr	x8, [x20, #0x8]
100e20048:     	ldr	x8, [x8, #0x30]
100e2004c:     	mov	x0, x20
100e20050:     	blr	x8
100e20054:     	cbz	x26, 0x100e200b8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x7c4>
100e20058:     	ldr	x0, [sp, #0x78]
100e2005c:     	mov	x1, x26
100e20060:     	bl	0x10241197c <_LIST_APPEND1>
100e20064:     	tbz	w0, #0x0, 0x100e200b8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x7c4>
100e20068:     	ldr	x20, [x21, #0x10]
100e2006c:     	ldr	x8, [x20, #0x28]
100e20070:     	add	x8, x8, #0x160
100e20074:     	ldar	w8, [x8]
100e20078:     	ldr	x26, [sp, #0x70]
100e2007c:     	cbnz	w8, 0x100e2008c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x798>
100e20080:     	add	x8, x20, #0x78
100e20084:     	ldar	w8, [x8]
100e20088:     	cbz	w8, 0x100e2009c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x7a8>
100e2008c:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100e20090:     	tbz	w0, #0x1f, 0x100e2009c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x7a8>
100e20094:     	ldur	x8, [x21, #0x60]
100e20098:     	cbnz	x8, 0x100e201b4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x8c0>
100e2009c:     	add	x8, x20, #0x68
100e200a0:     	ldar	w8, [x8]
100e200a4:     	cbz	w8, 0x100e1fe9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x5a8>
100e200a8:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100e200ac:     	mov	x0, x21
100e200b0:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100e200b4:     	b	0x100e1fe9c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x5a8>
100e200b8:     	ldur	x8, [x21, #0x60]
100e200bc:     	stur	x8, [x29, #-0xc0]
100e200c0:     	ldr	x26, [sp, #0x70]
100e200c4:     	ldr	x20, [sp, #0x78]
100e200c8:     	ldp	x8, x9, [x21, #0x68]
100e200cc:     	stur	x9, [x29, #-0x70]
100e200d0:     	stp	xzr, xzr, [x21, #0x68]
100e200d4:     	stur	xzr, [x21, #0x60]
100e200d8:     	stp	x8, xzr, [x29, #-0xb8]
100e200dc:     	ldur	q0, [x29, #-0xc0]
100e200e0:     	stur	q0, [x29, #-0x80]
100e200e4:     	stp	xzr, xzr, [x29, #-0xc0]
100e200e8:     	ldr	x8, [x24]
100e200ec:     	subs	x8, x8, #0x1
100e200f0:     	str	x8, [x24]
100e200f4:     	b.eq	0x100e20168 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x874>
100e200f8:     	ldr	x8, [x20]
100e200fc:     	subs	x8, x8, #0x1
100e20100:     	str	x8, [x20]
100e20104:     	b.eq	0x100e20188 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x894>
100e20108:     	cbz	x25, 0x100e2019c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x8a8>
100e2010c:     	ldr	x8, [x25]
100e20110:     	subs	x8, x8, #0x1
100e20114:     	str	x8, [x25]
100e20118:     	b.ne	0x100e2012c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x838>
100e2011c:     	ldr	x8, [x25, #0x8]
100e20120:     	ldr	x8, [x8, #0x30]
100e20124:     	mov	x0, x25
100e20128:     	blr	x8
100e2012c:     	ldur	q0, [x29, #-0x80]
100e20130:     	stur	q0, [x29, #-0xe0]
100e20134:     	ldur	x8, [x29, #-0x70]
100e20138:     	stur	x8, [x29, #-0xd0]
100e2013c:     	stp	xzr, xzr, [x29, #-0xb8]
100e20140:     	stur	xzr, [x29, #-0xc0]
100e20144:     	ldr	x8, [x25]
100e20148:     	subs	x8, x8, #0x1
100e2014c:     	str	x8, [x25]
100e20150:     	b.ne	0x100e1facc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d8>
100e20154:     	ldr	x8, [x25, #0x8]
100e20158:     	ldr	x8, [x8, #0x30]
100e2015c:     	mov	x0, x25
100e20160:     	blr	x8
100e20164:     	b	0x100e1facc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d8>
100e20168:     	ldr	x8, [x24, #0x8]
100e2016c:     	ldr	x8, [x8, #0x30]
100e20170:     	mov	x0, x24
100e20174:     	blr	x8
100e20178:     	ldr	x8, [x20]
100e2017c:     	subs	x8, x8, #0x1
100e20180:     	str	x8, [x20]
100e20184:     	b.ne	0x100e20108 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x814>
100e20188:     	ldr	x8, [x20, #0x8]
100e2018c:     	ldr	x8, [x8, #0x30]
100e20190:     	mov	x0, x20
100e20194:     	blr	x8
100e20198:     	cbnz	x25, 0x100e2010c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x818>
100e2019c:     	ldur	q0, [x29, #-0x80]
100e201a0:     	stur	q0, [x29, #-0xe0]
100e201a4:     	ldur	x8, [x29, #-0x70]
100e201a8:     	stur	x8, [x29, #-0xd0]
100e201ac:     	b	0x100e1facc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d8>
100e201b0:     	ldur	x8, [x21, #0x60]
100e201b4:     	stur	x8, [x29, #-0xc0]
100e201b8:     	b	0x100e200c4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x7d0>
100e201bc:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e201c0:     	add	x0, x0, #0x9c7
100e201c4:     	mov	x1, x24
100e201c8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e201cc:     	mov	x0, x21
100e201d0:     	bl	0x100e1b46c <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e201d4:     	tbz	w0, #0x0, 0x100e20218 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x924>
100e201d8:     	ldr	x23, [sp, #0x78]
100e201dc:     	ldr	x8, [x23]
100e201e0:     	add	x8, x8, #0x1
100e201e4:     	str	x8, [x23]
100e201e8:     	ldr	x8, [x24]
100e201ec:     	subs	x8, x8, #0x1
100e201f0:     	str	x8, [x24]
100e201f4:     	b.eq	0x100e20228 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x934>
100e201f8:     	ldr	x8, [x23]
100e201fc:     	subs	x8, x8, #0x1
100e20200:     	str	x8, [x23]
100e20204:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e20208:     	ldr	x25, [x25, #0x388]
100e2020c:     	b.eq	0x100e20250 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x95c>
100e20210:     	cbnz	x20, 0x100e20264 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x970>
100e20214:     	b	0x100e202a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x9b0>
100e20218:     	ldur	x8, [x21, #0x60]
100e2021c:     	stur	x8, [x29, #-0xc0]
100e20220:     	mov	x25, x20
100e20224:     	b	0x100e200c4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x7d0>
100e20228:     	ldr	x8, [x24, #0x8]
100e2022c:     	ldr	x8, [x8, #0x30]
100e20230:     	mov	x0, x24
100e20234:     	blr	x8
100e20238:     	ldr	x8, [x23]
100e2023c:     	subs	x8, x8, #0x1
100e20240:     	str	x8, [x23]
100e20244:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e20248:     	ldr	x25, [x25, #0x388]
100e2024c:     	b.ne	0x100e20210 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x91c>
100e20250:     	ldr	x8, [x23, #0x8]
100e20254:     	ldr	x8, [x8, #0x30]
100e20258:     	mov	x0, x23
100e2025c:     	blr	x8
100e20260:     	cbz	x20, 0x100e202a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x9b0>
100e20264:     	ldr	x8, [x20]
100e20268:     	subs	x8, x8, #0x1
100e2026c:     	str	x8, [x20]
100e20270:     	b.ne	0x100e20288 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x994>
100e20274:     	ldr	x8, [x20, #0x8]
100e20278:     	ldr	x8, [x8, #0x30]
100e2027c:     	mov	x0, x20
100e20280:     	blr	x8
100e20284:     	ldr	x8, [x20]
100e20288:     	subs	x8, x8, #0x1
100e2028c:     	str	x8, [x20]
100e20290:     	b.ne	0x100e202a4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x9b0>
100e20294:     	ldr	x8, [x20, #0x8]
100e20298:     	ldr	x8, [x8, #0x30]
100e2029c:     	mov	x0, x20
100e202a0:     	blr	x8
100e202a4:     	cmp	x23, x27
100e202a8:     	b.eq	0x100e20358 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xa64>
100e202ac:     	cmp	x23, x28
100e202b0:     	b.eq	0x100e204d8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xbe4>
100e202b4:     	ldr	x8, [sp, #0x78]
100e202b8:     	cmp	x8, x25
100e202bc:     	b.eq	0x100e204d8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xbe4>
100e202c0:     	ldr	x23, [sp, #0x78]
100e202c4:     	ldr	x8, [x23, #0x8]
100e202c8:     	ldr	x9, [x8, #0x60]
100e202cc:     	cbz	x9, 0x100e202e8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x9f4>
100e202d0:     	ldr	x9, [x9, #0x48]
100e202d4:     	cbz	x9, 0x100e202e8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x9f4>
100e202d8:     	mov	x0, x23
100e202dc:     	blr	x9
100e202e0:     	sxtw	x0, w0
100e202e4:     	b	0x100e2031c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xa28>
100e202e8:     	ldr	x9, [x8, #0x70]
100e202ec:     	cbz	x9, 0x100e20304 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xa10>
100e202f0:     	ldr	x9, [x9]
100e202f4:     	cbz	x9, 0x100e20304 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xa10>
100e202f8:     	mov	x0, x23
100e202fc:     	blr	x9
100e20300:     	b	0x100e2031c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xa28>
100e20304:     	ldr	x8, [x8, #0x68]
100e20308:     	cbz	x8, 0x100e20358 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xa64>
100e2030c:     	ldr	x8, [x8]
100e20310:     	cbz	x8, 0x100e20358 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xa64>
100e20314:     	mov	x0, x23
100e20318:     	blr	x8
100e2031c:     	cmp	x0, #0x0
100e20320:     	b.gt	0x100e20358 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xa64>
100e20324:     	cbz	x0, 0x100e204d8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xbe4>
100e20328:     	mov	x28, #0x0               ; =0
100e2032c:     	mov	x27, #0x0               ; =0
100e20330:     	mov	x25, #0x0               ; =0
100e20334:     	mov	x24, #0x0               ; =0
100e20338:     	ldr	q0, [x21, #0x60]
100e2033c:     	stur	q0, [x29, #-0xc0]
100e20340:     	ldr	x8, [x21, #0x70]
100e20344:     	stur	x8, [x29, #-0xb0]
100e20348:     	stp	xzr, xzr, [x21, #0x68]
100e2034c:     	stur	xzr, [x21, #0x60]
100e20350:     	mov	w20, #0x94              ; =148
100e20354:     	b	0x100e1faf4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x200>
100e20358:     	mov	x0, x23
100e2035c:     	bl	0x1024c2008 <_MAKE_ITERATOR>
100e20360:     	cbz	x0, 0x100e20328 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xa34>
100e20364:     	mov	x20, x0
100e20368:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100e2036c:     	stur	x0, [x29, #-0x80]
100e20370:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e20374:     	ldr	x1, [x8, #0xdd0]
100e20378:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2037c:     	add	x8, x8, #0x820
100e20380:     	ldr	x2, [x8, #0x388]
100e20384:     	ldr	x3, [x8, #0x390]
100e20388:     	ldr	x4, [x8]
100e2038c:     	adrp	x0, 0x100e22000 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x270c>
100e20390:     	add	x0, x0, #0x38c
100e20394:     	sub	x5, x29, #0x80
100e20398:     	mov	w6, #0x1                ; =1
100e2039c:     	mov	w7, #0x478              ; =1144
100e203a0:     	bl	0x102405f44 <_Nuitka_Generator_New>
100e203a4:     	mov	x24, x0
100e203a8:     	ldr	x8, [x20]
100e203ac:     	subs	x8, x8, #0x1
100e203b0:     	str	x8, [x20]
100e203b4:     	b.ne	0x100e203c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xad4>
100e203b8:     	ldr	x8, [x20, #0x8]
100e203bc:     	ldr	x8, [x8, #0x30]
100e203c0:     	mov	x0, x20
100e203c4:     	blr	x8
100e203c8:     	mov	x0, x21
100e203cc:     	mov	x1, x24
100e203d0:     	bl	0x10256facc <_BUILTIN_ANY>
100e203d4:     	mov	x20, x0
100e203d8:     	ldr	x8, [x24]
100e203dc:     	subs	x8, x8, #0x1
100e203e0:     	str	x8, [x24]
100e203e4:     	b.ne	0x100e203f8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xb04>
100e203e8:     	ldr	x8, [x24, #0x8]
100e203ec:     	ldr	x8, [x8, #0x30]
100e203f0:     	mov	x0, x24
100e203f4:     	blr	x8
100e203f8:     	cbz	x20, 0x100e20328 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xa34>
100e203fc:     	cmp	x20, x27
100e20400:     	b.eq	0x100e2044c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xb58>
100e20404:     	cmp	x20, x28
100e20408:     	b.eq	0x100e20454 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xb60>
100e2040c:     	cmp	x20, x25
100e20410:     	b.eq	0x100e20454 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xb60>
100e20414:     	ldr	x8, [x20, #0x8]
100e20418:     	ldr	x9, [x8, #0x60]
100e2041c:     	cbz	x9, 0x100e20478 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xb84>
100e20420:     	ldr	x9, [x9, #0x48]
100e20424:     	cbz	x9, 0x100e20478 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xb84>
100e20428:     	mov	x0, x20
100e2042c:     	blr	x9
100e20430:     	sxtw	x0, w0
100e20434:     	b	0x100e204b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xbbc>
100e20438:     	str	xzr, [x21, #0x90]
100e2043c:     	mov	x0, x21
100e20440:     	bl	0x100e1b6a8 <_SET_CURRENT_EXCEPTION_TYPE0>
100e20444:     	ldr	x8, [x21, #0x60]
100e20448:     	b	0x100e201b4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x8c0>
100e2044c:     	mov	w23, #0x1               ; =1
100e20450:     	b	0x100e204c4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xbd0>
100e20454:     	ldr	x8, [x20]
100e20458:     	subs	x8, x8, #0x1
100e2045c:     	str	x8, [x20]
100e20460:     	b.ne	0x100e20534 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xc40>
100e20464:     	ldr	x8, [x20, #0x8]
100e20468:     	ldr	x8, [x8, #0x30]
100e2046c:     	mov	x0, x20
100e20470:     	blr	x8
100e20474:     	b	0x100e20534 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xc40>
100e20478:     	ldr	x9, [x8, #0x70]
100e2047c:     	cbz	x9, 0x100e20494 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xba0>
100e20480:     	ldr	x9, [x9]
100e20484:     	cbz	x9, 0x100e20494 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xba0>
100e20488:     	mov	x0, x20
100e2048c:     	blr	x9
100e20490:     	b	0x100e204b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xbbc>
100e20494:     	ldr	x8, [x8, #0x68]
100e20498:     	cbz	x8, 0x100e204bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xbc8>
100e2049c:     	ldr	x8, [x8]
100e204a0:     	cbz	x8, 0x100e204bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xbc8>
100e204a4:     	mov	x0, x20
100e204a8:     	blr	x8
100e204ac:     	ldr	x26, [sp, #0x70]
100e204b0:     	cmp	x0, #0x0
100e204b4:     	cset	w23, gt
100e204b8:     	b	0x100e204c4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xbd0>
100e204bc:     	mov	w23, #0x1               ; =1
100e204c0:     	ldr	x26, [sp, #0x70]
100e204c4:     	ldr	x8, [x20]
100e204c8:     	subs	x8, x8, #0x1
100e204cc:     	str	x8, [x20]
100e204d0:     	b.eq	0x100e20520 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xc2c>
100e204d4:     	cbz	w23, 0x100e20534 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xc40>
100e204d8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e204dc:     	ldr	x2, [x8, #0xad8]
100e204e0:     	mov	w20, #0x95              ; =149
100e204e4:     	str	w20, [x22, #0x28]
100e204e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e204ec:     	ldr	x8, [x8, #0x1e8]
100e204f0:     	ldr	x1, [x8]
100e204f4:     	mov	x0, x21
100e204f8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e204fc:     	stur	x0, [x29, #-0xc0]
100e20500:     	sub	x1, x29, #0xc0
100e20504:     	mov	x0, x21
100e20508:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e2050c:     	mov	x28, #0x0               ; =0
100e20510:     	mov	x27, #0x0               ; =0
100e20514:     	mov	x25, #0x0               ; =0
100e20518:     	mov	x24, #0x0               ; =0
100e2051c:     	b	0x100e1faf4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x200>
100e20520:     	ldr	x8, [x20, #0x8]
100e20524:     	ldr	x8, [x8, #0x30]
100e20528:     	mov	x0, x20
100e2052c:     	blr	x8
100e20530:     	tbnz	w23, #0x0, 0x100e204d8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xbe4>
100e20534:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e20538:     	ldr	x2, [x8, #0x978]
100e2053c:     	mov	x0, x21
100e20540:     	mov	x1, x26
100e20544:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e20548:     	cbz	x0, 0x100e20c80 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x138c>
100e2054c:     	mov	x8, x0
100e20550:     	adrp	x9, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e20554:     	add	x9, x9, #0xf78
100e20558:     	ldr	x2, [x9, #0xb0]
100e2055c:     	mov	x0, x21
100e20560:     	str	x8, [sp, #0x68]
100e20564:     	mov	x1, x8
100e20568:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100e2056c:     	cbz	x0, 0x100e20cbc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x13c8>
100e20570:     	mov	x20, x0
100e20574:     	mov	w8, #0x96               ; =150
100e20578:     	str	w8, [x22, #0x28]
100e2057c:     	mov	x0, x21
100e20580:     	mov	x1, x20
100e20584:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e20588:     	mov	x23, x0
100e2058c:     	ldr	x8, [x20]
100e20590:     	subs	x8, x8, #0x1
100e20594:     	str	x8, [x20]
100e20598:     	b.ne	0x100e205ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xcb8>
100e2059c:     	ldr	x8, [x20, #0x8]
100e205a0:     	ldr	x8, [x8, #0x30]
100e205a4:     	mov	x0, x20
100e205a8:     	blr	x8
100e205ac:     	cbz	x23, 0x100e20cc0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x13cc>
100e205b0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e205b4:     	add	x8, x8, #0xf78
100e205b8:     	ldr	x2, [x8, #0xb8]
100e205bc:     	mov	x0, x21
100e205c0:     	ldr	x1, [sp, #0x68]
100e205c4:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100e205c8:     	str	x0, [sp, #0x60]
100e205cc:     	cbz	x0, 0x100e20cc0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x13cc>
100e205d0:     	str	x23, [sp, #0x50]
100e205d4:     	mov	w8, #0x97               ; =151
100e205d8:     	str	w8, [x22, #0x28]
100e205dc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e205e0:     	ldr	x2, [x8, #0xae0]
100e205e4:     	mov	x0, x21
100e205e8:     	mov	x1, x26
100e205ec:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e205f0:     	mov	x24, x0
100e205f4:     	cbz	x0, 0x100e20cf4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1400>
100e205f8:     	bl	0x100e22144 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$uuid>
100e205fc:     	cbz	x0, 0x100e21b00 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x220c>
100e20600:     	mov	x1, x0
100e20604:     	mov	w8, #0x98               ; =152
100e20608:     	str	w8, [x22, #0x28]
100e2060c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e20610:     	ldr	x2, [x8, #0xaf0]
100e20614:     	mov	x0, x21
100e20618:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e2061c:     	cbz	x0, 0x100e20d20 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x142c>
100e20620:     	mov	x20, x0
100e20624:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e20628:     	ldr	x2, [x8, #0xaf8]
100e2062c:     	mov	x0, x21
100e20630:     	mov	x1, x20
100e20634:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e20638:     	mov	x25, x0
100e2063c:     	ldr	x8, [x20]
100e20640:     	subs	x8, x8, #0x1
100e20644:     	str	x8, [x20]
100e20648:     	b.ne	0x100e2065c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xd68>
100e2064c:     	ldr	x8, [x20, #0x8]
100e20650:     	ldr	x8, [x8, #0x30]
100e20654:     	mov	x0, x20
100e20658:     	blr	x8
100e2065c:     	cbz	x25, 0x100e20d30 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x143c>
100e20660:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e20664:     	ldr	x2, [x8, #0xb00]
100e20668:     	mov	x0, x21
100e2066c:     	mov	x1, x24
100e20670:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e20674:     	cbz	x0, 0x100e20e58 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1564>
100e20678:     	mov	x26, x0
100e2067c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e20680:     	ldr	x2, [x8, #0xb08]
100e20684:     	mov	x0, x21
100e20688:     	mov	x1, x26
100e2068c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e20690:     	mov	x20, x0
100e20694:     	ldr	x8, [x26]
100e20698:     	subs	x8, x8, #0x1
100e2069c:     	str	x8, [x26]
100e206a0:     	b.ne	0x100e206b4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xdc0>
100e206a4:     	ldr	x8, [x26, #0x8]
100e206a8:     	ldr	x8, [x8, #0x30]
100e206ac:     	mov	x0, x26
100e206b0:     	blr	x8
100e206b4:     	cbz	x20, 0x100e20e58 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1564>
100e206b8:     	bl	0x100e22268 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$json>
100e206bc:     	cbz	x0, 0x100e21c78 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2384>
100e206c0:     	mov	x1, x0
100e206c4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e206c8:     	ldr	x2, [x8, #0xb18]
100e206cc:     	mov	x0, x21
100e206d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e206d4:     	cbz	x0, 0x100e20d90 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x149c>
100e206d8:     	mov	x27, x0
100e206dc:     	adrp	x23, 0x102622000 <__MergedGlobals.111+0x168>
100e206e0:     	add	x23, x23, #0xb20
100e206e4:     	ldr	x28, [x23]
100e206e8:     	mov	w0, #0x2                ; =2
100e206ec:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100e206f0:     	mov	x26, x0
100e206f4:     	mov	x1, x28
100e206f8:     	mov	x2, x25
100e206fc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e20700:     	ldr	x1, [x23, #0x8]
100e20704:     	mov	x0, x26
100e20708:     	ldr	x2, [sp, #0x78]
100e2070c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e20710:     	mov	w8, #0x9b               ; =155
100e20714:     	str	w8, [x22, #0x28]
100e20718:     	stur	x26, [x29, #-0x80]
100e2071c:     	ldp	x8, x4, [x23, #0x10]
100e20720:     	sub	x2, x29, #0x80
100e20724:     	add	x3, x8, #0x18
100e20728:     	mov	x0, x21
100e2072c:     	mov	x1, x27
100e20730:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100e20734:     	mov	x28, x0
100e20738:     	ldr	x8, [x27]
100e2073c:     	subs	x8, x8, #0x1
100e20740:     	str	x8, [x27]
100e20744:     	b.eq	0x100e20d5c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1468>
100e20748:     	ldr	x8, [x26]
100e2074c:     	subs	x8, x8, #0x1
100e20750:     	str	x8, [x26]
100e20754:     	b.eq	0x100e20d7c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1488>
100e20758:     	cbz	x28, 0x100e20d90 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x149c>
100e2075c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e20760:     	ldr	x1, [x8, #0xb40]
100e20764:     	mov	x0, x28
100e20768:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
100e2076c:     	mov	x26, x0
100e20770:     	ldr	x8, [x28]
100e20774:     	subs	x8, x8, #0x1
100e20778:     	str	x8, [x28]
100e2077c:     	b.ne	0x100e20790 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xe9c>
100e20780:     	ldr	x8, [x28, #0x8]
100e20784:     	ldr	x8, [x8, #0x30]
100e20788:     	mov	x0, x28
100e2078c:     	blr	x8
100e20790:     	cbz	x26, 0x100e20dd4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x14e0>
100e20794:     	mov	w8, #0x9a               ; =154
100e20798:     	str	w8, [x22, #0x28]
100e2079c:     	mov	x0, x21
100e207a0:     	mov	x1, x20
100e207a4:     	mov	x2, x26
100e207a8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e207ac:     	mov	x27, x0
100e207b0:     	ldr	x8, [x20]
100e207b4:     	subs	x8, x8, #0x1
100e207b8:     	str	x8, [x20]
100e207bc:     	b.eq	0x100e20e24 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1530>
100e207c0:     	ldr	x8, [x26]
100e207c4:     	subs	x8, x8, #0x1
100e207c8:     	str	x8, [x26]
100e207cc:     	b.eq	0x100e20e44 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1550>
100e207d0:     	cbz	x27, 0x100e20e58 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1564>
100e207d4:     	ldr	x8, [x27]
100e207d8:     	subs	x8, x8, #0x1
100e207dc:     	str	x8, [x27]
100e207e0:     	b.ne	0x100e207f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xf00>
100e207e4:     	ldr	x8, [x27, #0x8]
100e207e8:     	ldr	x8, [x8, #0x30]
100e207ec:     	mov	x0, x27
100e207f0:     	blr	x8
100e207f4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e207f8:     	ldr	x2, [x8, #0xb00]
100e207fc:     	mov	x0, x21
100e20800:     	mov	x1, x24
100e20804:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e20808:     	cbz	x0, 0x100e20e04 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1510>
100e2080c:     	mov	x26, x0
100e20810:     	mov	w8, #0xa1               ; =161
100e20814:     	str	w8, [x22, #0x28]
100e20818:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e2081c:     	ldr	x2, [x8, #0xb48]
100e20820:     	mov	x0, x21
100e20824:     	mov	x1, x26
100e20828:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e2082c:     	mov	x20, x0
100e20830:     	ldr	x8, [x26]
100e20834:     	subs	x8, x8, #0x1
100e20838:     	str	x8, [x26]
100e2083c:     	b.ne	0x100e20850 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xf5c>
100e20840:     	ldr	x8, [x26, #0x8]
100e20844:     	ldr	x8, [x8, #0x30]
100e20848:     	mov	x0, x26
100e2084c:     	blr	x8
100e20850:     	cbz	x20, 0x100e20e04 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1510>
100e20854:     	ldr	x8, [x20]
100e20858:     	subs	x8, x8, #0x1
100e2085c:     	str	x8, [x20]
100e20860:     	b.ne	0x100e20874 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xf80>
100e20864:     	ldr	x8, [x20, #0x8]
100e20868:     	ldr	x8, [x8, #0x30]
100e2086c:     	mov	x0, x20
100e20870:     	blr	x8
100e20874:     	ldr	x8, [sp, #0x70]
100e20878:     	cbz	x8, 0x100e215b8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1cc4>
100e2087c:     	mov	x28, #0x0               ; =0
100e20880:     	mov	x27, #0x0               ; =0
100e20884:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e20888:     	ldr	x2, [x8, #0x960]
100e2088c:     	mov	x0, x21
100e20890:     	ldr	x1, [sp, #0x70]
100e20894:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e20898:     	mov	x20, x0
100e2089c:     	cbz	x0, 0x100e216a8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1db4>
100e208a0:     	mov	x23, x27
100e208a4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e208a8:     	add	x8, x8, #0xf78
100e208ac:     	ldr	x2, [x8, #0x160]
100e208b0:     	mov	x0, x21
100e208b4:     	mov	x1, x20
100e208b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e208bc:     	mov	x26, x0
100e208c0:     	ldr	x8, [x20]
100e208c4:     	subs	x8, x8, #0x1
100e208c8:     	str	x8, [x20]
100e208cc:     	b.ne	0x100e208e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xfec>
100e208d0:     	ldr	x8, [x20, #0x8]
100e208d4:     	ldr	x8, [x8, #0x30]
100e208d8:     	mov	x0, x20
100e208dc:     	blr	x8
100e208e0:     	cbz	x26, 0x100e21618 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d24>
100e208e4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e208e8:     	ldr	x2, [x8, #0x918]
100e208ec:     	mov	x0, x21
100e208f0:     	ldr	x1, [sp, #0x70]
100e208f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e208f8:     	cbz	x0, 0x100e216c4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1dd0>
100e208fc:     	mov	x20, x0
100e20900:     	mov	w8, #0xaa               ; =170
100e20904:     	str	w8, [x22, #0x28]
100e20908:     	stur	x0, [x29, #-0x80]
100e2090c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e20910:     	ldr	x3, [x8, #0xa18]
100e20914:     	sub	x2, x29, #0x80
100e20918:     	mov	x0, x21
100e2091c:     	mov	x1, x26
100e20920:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100e20924:     	mov	x27, x0
100e20928:     	ldr	x8, [x26]
100e2092c:     	subs	x8, x8, #0x1
100e20930:     	str	x8, [x26]
100e20934:     	b.eq	0x100e20950 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x105c>
100e20938:     	ldr	x8, [x20]
100e2093c:     	subs	x8, x8, #0x1
100e20940:     	str	x8, [x20]
100e20944:     	b.eq	0x100e20970 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x107c>
100e20948:     	cbnz	x27, 0x100e20984 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1090>
100e2094c:     	b	0x100e21618 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d24>
100e20950:     	ldr	x8, [x26, #0x8]
100e20954:     	ldr	x8, [x8, #0x30]
100e20958:     	mov	x0, x26
100e2095c:     	blr	x8
100e20960:     	ldr	x8, [x20]
100e20964:     	subs	x8, x8, #0x1
100e20968:     	str	x8, [x20]
100e2096c:     	b.ne	0x100e20948 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1054>
100e20970:     	ldr	x8, [x20, #0x8]
100e20974:     	ldr	x8, [x8, #0x30]
100e20978:     	mov	x0, x20
100e2097c:     	blr	x8
100e20980:     	cbz	x27, 0x100e21618 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d24>
100e20984:     	cbz	x23, 0x100e209a8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x10b4>
100e20988:     	ldr	x8, [x23]
100e2098c:     	subs	x8, x8, #0x1
100e20990:     	str	x8, [x23]
100e20994:     	b.ne	0x100e209a8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x10b4>
100e20998:     	ldr	x8, [x23, #0x8]
100e2099c:     	ldr	x8, [x8, #0x30]
100e209a0:     	mov	x0, x23
100e209a4:     	blr	x8
100e209a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e209ac:     	ldr	x8, [x8, #0x388]
100e209b0:     	cmp	x27, x8
100e209b4:     	b.eq	0x100e219fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2108>
100e209b8:     	bl	0x100e22268 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$json>
100e209bc:     	cbz	x0, 0x100e20c68 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1374>
100e209c0:     	mov	x1, x0
100e209c4:     	mov	w8, #0xb8               ; =184
100e209c8:     	str	w8, [x22, #0x28]
100e209cc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e209d0:     	ldr	x2, [x8, #0xb78]
100e209d4:     	mov	x0, x21
100e209d8:     	mov	x3, x27
100e209dc:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e209e0:     	cbnz	x0, 0x100e20b1c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1228>
100e209e4:     	ldr	q0, [x21, #0x60]
100e209e8:     	stur	q0, [x29, #-0xc0]
100e209ec:     	ldr	x8, [x21, #0x70]
100e209f0:     	stur	x8, [x29, #-0xb0]
100e209f4:     	stp	xzr, xzr, [x21, #0x68]
100e209f8:     	stur	xzr, [x21, #0x60]
100e209fc:     	ldur	q0, [x29, #-0xc0]
100e20a00:     	str	q0, [sp, #0x100]
100e20a04:     	ldur	x8, [x29, #-0xb0]
100e20a08:     	str	x8, [sp, #0x110]
100e20a0c:     	stp	xzr, xzr, [x29, #-0xb8]
100e20a10:     	stur	xzr, [x29, #-0xc0]
100e20a14:     	ldr	x23, [x21, #0x140]
100e20a18:     	cbz	x23, 0x100e20a28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1134>
100e20a1c:     	ldr	x8, [x23]
100e20a20:     	add	x8, x8, #0x1
100e20a24:     	str	x8, [x23]
100e20a28:     	ldr	x26, [sp, #0x110]
100e20a2c:     	mov	x0, x22
100e20a30:     	mov	w1, #0xb8               ; =184
100e20a34:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e20a38:     	mov	x20, x0
100e20a3c:     	cbz	x26, 0x100e20a50 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x115c>
100e20a40:     	str	x26, [x20, #0x10]
100e20a44:     	ldr	x8, [x26]
100e20a48:     	add	x8, x8, #0x1
100e20a4c:     	str	x8, [x26]
100e20a50:     	ldr	x0, [sp, #0x110]
100e20a54:     	cbz	x0, 0x100e20a74 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1180>
100e20a58:     	ldr	x8, [x0]
100e20a5c:     	subs	x8, x8, #0x1
100e20a60:     	str	x8, [x0]
100e20a64:     	b.ne	0x100e20a74 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1180>
100e20a68:     	ldr	x8, [x0, #0x8]
100e20a6c:     	ldr	x8, [x8, #0x30]
100e20a70:     	blr	x8
100e20a74:     	str	x20, [sp, #0x110]
100e20a78:     	add	x1, sp, #0x100
100e20a7c:     	mov	x0, x21
100e20a80:     	bl	0x100e1c170 <_PUBLISH_CURRENT_EXCEPTION>
100e20a84:     	ldr	x8, [x21, #0x140]
100e20a88:     	ldr	x20, [x8, #0x8]
100e20a8c:     	bl	0x100e22268 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$json>
100e20a90:     	cbz	x0, 0x100e21db8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x24c4>
100e20a94:     	mov	x1, x0
100e20a98:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e20a9c:     	ldr	x2, [x8, #0xb80]
100e20aa0:     	mov	x0, x21
100e20aa4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e20aa8:     	cbz	x0, 0x100e21638 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d44>
100e20aac:     	mov	x26, x0
100e20ab0:     	mov	x0, x21
100e20ab4:     	mov	x1, x20
100e20ab8:     	mov	x2, x26
100e20abc:     	bl	0x100e1c2b0 <_EXCEPTION_MATCH_BOOL>
100e20ac0:     	mov	x20, x0
100e20ac4:     	ldr	x8, [x26]
100e20ac8:     	subs	x8, x8, #0x1
100e20acc:     	str	x8, [x26]
100e20ad0:     	b.ne	0x100e20ae4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x11f0>
100e20ad4:     	ldr	x8, [x26, #0x8]
100e20ad8:     	ldr	x8, [x8, #0x30]
100e20adc:     	mov	x0, x26
100e20ae0:     	blr	x8
100e20ae4:     	cbz	w20, 0x100e21a74 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2180>
100e20ae8:     	cmn	w20, #0x1
100e20aec:     	b.eq	0x100e21638 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d44>
100e20af0:     	ldr	x0, [x21, #0x140]
100e20af4:     	str	x23, [x21, #0x140]
100e20af8:     	cbz	x0, 0x100e20884 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xf90>
100e20afc:     	ldr	x8, [x0]
100e20b00:     	subs	x8, x8, #0x1
100e20b04:     	str	x8, [x0]
100e20b08:     	b.ne	0x100e20884 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xf90>
100e20b0c:     	ldr	x8, [x0, #0x8]
100e20b10:     	ldr	x8, [x8, #0x30]
100e20b14:     	blr	x8
100e20b18:     	b	0x100e20884 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xf90>
100e20b1c:     	mov	x26, x0
100e20b20:     	cbz	x28, 0x100e20b44 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1250>
100e20b24:     	ldr	x8, [x28]
100e20b28:     	subs	x8, x8, #0x1
100e20b2c:     	str	x8, [x28]
100e20b30:     	b.ne	0x100e20b44 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1250>
100e20b34:     	ldr	x8, [x28, #0x8]
100e20b38:     	ldr	x8, [x8, #0x30]
100e20b3c:     	mov	x0, x28
100e20b40:     	blr	x8
100e20b44:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e20b48:     	add	x8, x8, #0xf78
100e20b4c:     	ldr	x2, [x8, #0x160]
100e20b50:     	mov	x0, x21
100e20b54:     	mov	x1, x26
100e20b58:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e20b5c:     	cbz	x0, 0x100e21cd4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x23e0>
100e20b60:     	mov	x28, x0
100e20b64:     	mov	w8, #0xbb               ; =187
100e20b68:     	str	w8, [x22, #0x28]
100e20b6c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e20b70:     	ldr	x2, [x8, #0xb88]
100e20b74:     	mov	x0, x21
100e20b78:     	mov	x1, x28
100e20b7c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e20b80:     	mov	x20, x0
100e20b84:     	ldr	x8, [x28]
100e20b88:     	subs	x8, x8, #0x1
100e20b8c:     	str	x8, [x28]
100e20b90:     	b.ne	0x100e20ba4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x12b0>
100e20b94:     	ldr	x8, [x28, #0x8]
100e20b98:     	ldr	x8, [x8, #0x30]
100e20b9c:     	mov	x0, x28
100e20ba0:     	blr	x8
100e20ba4:     	cbz	x20, 0x100e21cd4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x23e0>
100e20ba8:     	mov	x0, x20
100e20bac:     	bl	0x100e17d80 <_CHECK_IF_TRUE>
100e20bb0:     	cmp	w0, #0x1
100e20bb4:     	b.eq	0x100e20bf8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1304>
100e20bb8:     	cmn	w0, #0x1
100e20bbc:     	b.eq	0x100e21dd0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x24dc>
100e20bc0:     	ldr	x8, [x20]
100e20bc4:     	subs	x8, x8, #0x1
100e20bc8:     	str	x8, [x20]
100e20bcc:     	b.ne	0x100e20be0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x12ec>
100e20bd0:     	ldr	x8, [x20, #0x8]
100e20bd4:     	ldr	x8, [x8, #0x30]
100e20bd8:     	mov	x0, x20
100e20bdc:     	blr	x8
100e20be0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e20be4:     	add	x8, x8, #0xf78
100e20be8:     	ldr	x20, [x8, #0x48]
100e20bec:     	ldr	x8, [x20]
100e20bf0:     	add	x8, x8, #0x1
100e20bf4:     	str	x8, [x20]
100e20bf8:     	mov	x0, x20
100e20bfc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e20c00:     	mov	x28, x0
100e20c04:     	ldr	x8, [x20]
100e20c08:     	subs	x8, x8, #0x1
100e20c0c:     	str	x8, [x20]
100e20c10:     	b.ne	0x100e20c24 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1330>
100e20c14:     	ldr	x8, [x20, #0x8]
100e20c18:     	ldr	x8, [x8, #0x30]
100e20c1c:     	mov	x0, x20
100e20c20:     	blr	x8
100e20c24:     	cbz	x28, 0x100e21cd4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x23e0>
100e20c28:     	mov	x0, x28
100e20c2c:     	mov	x1, x25
100e20c30:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
100e20c34:     	mov	x20, x0
100e20c38:     	ldr	x8, [x28]
100e20c3c:     	subs	x8, x8, #0x1
100e20c40:     	str	x8, [x28]
100e20c44:     	b.ne	0x100e20c58 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1364>
100e20c48:     	ldr	x8, [x28, #0x8]
100e20c4c:     	ldr	x8, [x8, #0x30]
100e20c50:     	mov	x0, x28
100e20c54:     	blr	x8
100e20c58:     	mov	x28, x26
100e20c5c:     	cmp	w20, #0x1
100e20c60:     	b.eq	0x100e20884 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xf90>
100e20c64:     	b	0x100e21ccc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x23d8>
100e20c68:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e20c6c:     	ldr	x2, [x8, #0xb10]
100e20c70:     	sub	x1, x29, #0xc0
100e20c74:     	mov	x0, x21
100e20c78:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e20c7c:     	b	0x100e209fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1108>
100e20c80:     	mov	x24, #0x0               ; =0
100e20c84:     	mov	x25, #0x0               ; =0
100e20c88:     	mov	x27, #0x0               ; =0
100e20c8c:     	mov	x28, #0x0               ; =0
100e20c90:     	ldr	q0, [x21, #0x60]
100e20c94:     	stur	q0, [x29, #-0xc0]
100e20c98:     	ldr	x8, [x21, #0x70]
100e20c9c:     	stur	x8, [x29, #-0xb0]
100e20ca0:     	stp	xzr, xzr, [x21, #0x68]
100e20ca4:     	stur	xzr, [x21, #0x60]
100e20ca8:     	str	x8, [sp, #0xb0]
100e20cac:     	ldur	q0, [x29, #-0xc0]
100e20cb0:     	str	q0, [sp, #0xa0]
100e20cb4:     	mov	w20, #0x96              ; =150
100e20cb8:     	b	0x100e21368 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1a74>
100e20cbc:     	mov	x23, #0x0               ; =0
100e20cc0:     	ldp	x9, x8, [x21, #0x60]
100e20cc4:     	stp	x9, x8, [x29, #-0xc0]
100e20cc8:     	mov	x24, #0x0               ; =0
100e20ccc:     	mov	x25, #0x0               ; =0
100e20cd0:     	mov	x27, #0x0               ; =0
100e20cd4:     	mov	x28, #0x0               ; =0
100e20cd8:     	mov	x0, #0x0                ; =0
100e20cdc:     	ldr	x9, [x21, #0x70]
100e20ce0:     	stur	x9, [x29, #-0xb0]
100e20ce4:     	stp	xzr, xzr, [x21, #0x68]
100e20ce8:     	stur	xzr, [x21, #0x60]
100e20cec:     	mov	w20, #0x96              ; =150
100e20cf0:     	b	0x100e212d8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x19e4>
100e20cf4:     	mov	x28, #0x0               ; =0
100e20cf8:     	mov	x27, #0x0               ; =0
100e20cfc:     	mov	x25, #0x0               ; =0
100e20d00:     	ldr	q0, [x21, #0x60]
100e20d04:     	stur	q0, [x29, #-0xc0]
100e20d08:     	ldr	x8, [x21, #0x70]
100e20d0c:     	stur	x8, [x29, #-0xb0]
100e20d10:     	stp	xzr, xzr, [x21, #0x68]
100e20d14:     	stur	xzr, [x21, #0x60]
100e20d18:     	mov	w8, #0x97               ; =151
100e20d1c:     	b	0x100e20d54 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1460>
100e20d20:     	mov	x28, #0x0               ; =0
100e20d24:     	mov	x27, #0x0               ; =0
100e20d28:     	mov	x25, #0x0               ; =0
100e20d2c:     	b	0x100e20d38 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1444>
100e20d30:     	mov	x28, #0x0               ; =0
100e20d34:     	mov	x27, #0x0               ; =0
100e20d38:     	ldr	q0, [x21, #0x60]
100e20d3c:     	stur	q0, [x29, #-0xc0]
100e20d40:     	ldr	x8, [x21, #0x70]
100e20d44:     	stur	x8, [x29, #-0xb0]
100e20d48:     	stp	xzr, xzr, [x21, #0x68]
100e20d4c:     	stur	xzr, [x21, #0x60]
100e20d50:     	mov	w8, #0x98               ; =152
100e20d54:     	str	w8, [sp, #0x58]
100e20d58:     	b	0x100e210c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x17d4>
100e20d5c:     	ldr	x8, [x27, #0x8]
100e20d60:     	ldr	x8, [x8, #0x30]
100e20d64:     	mov	x0, x27
100e20d68:     	blr	x8
100e20d6c:     	ldr	x8, [x26]
100e20d70:     	subs	x8, x8, #0x1
100e20d74:     	str	x8, [x26]
100e20d78:     	b.ne	0x100e20758 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xe64>
100e20d7c:     	ldr	x8, [x26, #0x8]
100e20d80:     	ldr	x8, [x8, #0x30]
100e20d84:     	mov	x0, x26
100e20d88:     	blr	x8
100e20d8c:     	cbnz	x28, 0x100e2075c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xe68>
100e20d90:     	ldr	q0, [x21, #0x60]
100e20d94:     	stur	q0, [x29, #-0xc0]
100e20d98:     	ldr	x8, [x21, #0x70]
100e20d9c:     	stur	x8, [x29, #-0xb0]
100e20da0:     	stp	xzr, xzr, [x21, #0x68]
100e20da4:     	stur	xzr, [x21, #0x60]
100e20da8:     	ldr	x8, [x20]
100e20dac:     	subs	x8, x8, #0x1
100e20db0:     	str	x8, [x20]
100e20db4:     	b.ne	0x100e20dc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x14d4>
100e20db8:     	ldr	x8, [x20, #0x8]
100e20dbc:     	ldr	x8, [x8, #0x30]
100e20dc0:     	mov	x0, x20
100e20dc4:     	blr	x8
100e20dc8:     	mov	w1, #0x9b               ; =155
100e20dcc:     	b	0x100e20e74 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1580>
100e20dd0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100e20dd4:     	ldr	q0, [x21, #0x60]
100e20dd8:     	stur	q0, [x29, #-0xc0]
100e20ddc:     	ldr	x8, [x21, #0x70]
100e20de0:     	stur	x8, [x29, #-0xb0]
100e20de4:     	stp	xzr, xzr, [x21, #0x68]
100e20de8:     	stur	xzr, [x21, #0x60]
100e20dec:     	ldr	x8, [x20]
100e20df0:     	subs	x8, x8, #0x1
100e20df4:     	str	x8, [x20]
100e20df8:     	b.eq	0x100e215a0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1cac>
100e20dfc:     	mov	w1, #0x9f               ; =159
100e20e00:     	b	0x100e20e74 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1580>
100e20e04:     	ldr	q0, [x21, #0x60]
100e20e08:     	stur	q0, [x29, #-0xc0]
100e20e0c:     	ldr	x8, [x21, #0x70]
100e20e10:     	stur	x8, [x29, #-0xb0]
100e20e14:     	stp	xzr, xzr, [x21, #0x68]
100e20e18:     	stur	xzr, [x21, #0x60]
100e20e1c:     	mov	w1, #0xa1               ; =161
100e20e20:     	b	0x100e20e74 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1580>
100e20e24:     	ldr	x8, [x20, #0x8]
100e20e28:     	ldr	x8, [x8, #0x30]
100e20e2c:     	mov	x0, x20
100e20e30:     	blr	x8
100e20e34:     	ldr	x8, [x26]
100e20e38:     	subs	x8, x8, #0x1
100e20e3c:     	str	x8, [x26]
100e20e40:     	b.ne	0x100e207d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xedc>
100e20e44:     	ldr	x8, [x26, #0x8]
100e20e48:     	ldr	x8, [x8, #0x30]
100e20e4c:     	mov	x0, x26
100e20e50:     	blr	x8
100e20e54:     	cbnz	x27, 0x100e207d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0xee0>
100e20e58:     	ldr	q0, [x21, #0x60]
100e20e5c:     	stur	q0, [x29, #-0xc0]
100e20e60:     	ldr	x8, [x21, #0x70]
100e20e64:     	stur	x8, [x29, #-0xb0]
100e20e68:     	stp	xzr, xzr, [x21, #0x68]
100e20e6c:     	stur	xzr, [x21, #0x60]
100e20e70:     	mov	w1, #0x9a               ; =154
100e20e74:     	ldur	q0, [x29, #-0xc0]
100e20e78:     	stur	q0, [x29, #-0x80]
100e20e7c:     	ldur	x8, [x29, #-0xb0]
100e20e80:     	stur	x8, [x29, #-0x70]
100e20e84:     	stp	xzr, xzr, [x29, #-0xb8]
100e20e88:     	stur	xzr, [x29, #-0xc0]
100e20e8c:     	ldr	x26, [x21, #0x140]
100e20e90:     	cbz	x26, 0x100e20ea0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x15ac>
100e20e94:     	ldr	x8, [x26]
100e20e98:     	add	x8, x8, #0x1
100e20e9c:     	str	x8, [x26]
100e20ea0:     	ldur	x23, [x29, #-0x70]
100e20ea4:     	mov	x0, x22
100e20ea8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e20eac:     	mov	x20, x0
100e20eb0:     	cbz	x23, 0x100e20ec4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x15d0>
100e20eb4:     	str	x23, [x20, #0x10]
100e20eb8:     	ldr	x8, [x23]
100e20ebc:     	add	x8, x8, #0x1
100e20ec0:     	str	x8, [x23]
100e20ec4:     	ldur	x0, [x29, #-0x70]
100e20ec8:     	cbz	x0, 0x100e20ee8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x15f4>
100e20ecc:     	ldr	x8, [x0]
100e20ed0:     	subs	x8, x8, #0x1
100e20ed4:     	str	x8, [x0]
100e20ed8:     	b.ne	0x100e20ee8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x15f4>
100e20edc:     	ldr	x8, [x0, #0x8]
100e20ee0:     	ldr	x8, [x8, #0x30]
100e20ee4:     	blr	x8
100e20ee8:     	stur	x20, [x29, #-0x70]
100e20eec:     	sub	x1, x29, #0x80
100e20ef0:     	mov	x0, x21
100e20ef4:     	bl	0x100e1c170 <_PUBLISH_CURRENT_EXCEPTION>
100e20ef8:     	ldr	x8, [x21, #0x140]
100e20efc:     	ldr	x1, [x8, #0x8]
100e20f00:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e20f04:     	ldr	x8, [x8, #0xe0]
100e20f08:     	ldr	x2, [x8]
100e20f0c:     	mov	x0, x21
100e20f10:     	bl	0x100e1c2b0 <_EXCEPTION_MATCH_BOOL>
100e20f14:     	cbz	w0, 0x100e20fb4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x16c0>
100e20f18:     	ldr	x20, [x21, #0x140]
100e20f1c:     	ldr	x8, [x20]
100e20f20:     	add	x8, x8, #0x1
100e20f24:     	str	x8, [x20]
100e20f28:     	mov	w8, #0xa3               ; =163
100e20f2c:     	str	w8, [x22, #0x28]
100e20f30:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e20f34:     	ldr	x2, [x8, #0xa30]
100e20f38:     	mov	x0, x21
100e20f3c:     	ldr	x1, [sp, #0x70]
100e20f40:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e20f44:     	cbz	x0, 0x100e20fe8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x16f4>
100e20f48:     	ldr	x8, [x0]
100e20f4c:     	subs	x8, x8, #0x1
100e20f50:     	str	x8, [x0]
100e20f54:     	b.ne	0x100e20f64 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1670>
100e20f58:     	ldr	x8, [x0, #0x8]
100e20f5c:     	ldr	x8, [x8, #0x30]
100e20f60:     	blr	x8
100e20f64:     	bl	0x100e1b584 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$StoryAssetLocalWorkerUnavailable>
100e20f68:     	cbz	x0, 0x100e21ca0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x23ac>
100e20f6c:     	mov	x1, x0
100e20f70:     	mov	w8, #0xa4               ; =164
100e20f74:     	str	w8, [x22, #0x28]
100e20f78:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e20f7c:     	ldr	x2, [x8, #0xb50]
100e20f80:     	mov	x0, x21
100e20f84:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e20f88:     	cbz	x0, 0x100e21008 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1714>
100e20f8c:     	stur	x0, [x29, #-0xc0]
100e20f90:     	ldr	x8, [x20]
100e20f94:     	add	x8, x8, #0x1
100e20f98:     	str	x8, [x20]
100e20f9c:     	sub	x1, x29, #0xc0
100e20fa0:     	mov	x0, x21
100e20fa4:     	mov	x2, x20
100e20fa8:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
100e20fac:     	mov	w8, #0xa6               ; =166
100e20fb0:     	b	0x100e21024 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1730>
100e20fb4:     	sub	x1, x29, #0xc0
100e20fb8:     	mov	x0, x21
100e20fbc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e20fc0:     	tbz	w0, #0x0, 0x100e21cb8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x23c4>
100e20fc4:     	str	wzr, [sp, #0x58]
100e20fc8:     	ldur	x8, [x29, #-0xb0]
100e20fcc:     	cbz	x8, 0x100e21070 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x177c>
100e20fd0:     	ldr	x9, [x8, #0x18]
100e20fd4:     	cmp	x9, x22
100e20fd8:     	b.ne	0x100e21070 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x177c>
100e20fdc:     	ldr	w8, [x8, #0x24]
100e20fe0:     	str	w8, [x22, #0x28]
100e20fe4:     	b	0x100e21070 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x177c>
100e20fe8:     	ldr	q0, [x21, #0x60]
100e20fec:     	stur	q0, [x29, #-0xc0]
100e20ff0:     	ldr	x8, [x21, #0x70]
100e20ff4:     	stur	x8, [x29, #-0xb0]
100e20ff8:     	stp	xzr, xzr, [x21, #0x68]
100e20ffc:     	stur	xzr, [x21, #0x60]
100e21000:     	mov	w8, #0xa3               ; =163
100e21004:     	b	0x100e21024 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1730>
100e21008:     	ldr	q0, [x21, #0x60]
100e2100c:     	stur	q0, [x29, #-0xc0]
100e21010:     	ldr	x8, [x21, #0x70]
100e21014:     	stur	x8, [x29, #-0xb0]
100e21018:     	stp	xzr, xzr, [x21, #0x68]
100e2101c:     	stur	xzr, [x21, #0x60]
100e21020:     	mov	w8, #0xa4               ; =164
100e21024:     	str	w8, [sp, #0x58]
100e21028:     	ldur	q0, [x29, #-0xc0]
100e2102c:     	stur	q0, [x29, #-0xe0]
100e21030:     	ldur	x8, [x29, #-0xb0]
100e21034:     	stur	x8, [x29, #-0xd0]
100e21038:     	stp	xzr, xzr, [x29, #-0xb8]
100e2103c:     	stur	xzr, [x29, #-0xc0]
100e21040:     	ldr	x8, [x20]
100e21044:     	subs	x8, x8, #0x1
100e21048:     	str	x8, [x20]
100e2104c:     	b.ne	0x100e21060 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x176c>
100e21050:     	ldr	x8, [x20, #0x8]
100e21054:     	ldr	x8, [x8, #0x30]
100e21058:     	mov	x0, x20
100e2105c:     	blr	x8
100e21060:     	ldur	q0, [x29, #-0xe0]
100e21064:     	stur	q0, [x29, #-0xc0]
100e21068:     	ldur	x8, [x29, #-0xd0]
100e2106c:     	stur	x8, [x29, #-0xb0]
100e21070:     	ldur	q0, [x29, #-0xc0]
100e21074:     	stur	q0, [x29, #-0x100]
100e21078:     	ldur	x8, [x29, #-0xb0]
100e2107c:     	stur	x8, [x29, #-0xf0]
100e21080:     	stp	xzr, xzr, [x29, #-0xb8]
100e21084:     	stur	xzr, [x29, #-0xc0]
100e21088:     	ldr	x0, [x21, #0x140]
100e2108c:     	str	x26, [x21, #0x140]
100e21090:     	cbz	x0, 0x100e210b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x17bc>
100e21094:     	ldr	x8, [x0]
100e21098:     	subs	x8, x8, #0x1
100e2109c:     	str	x8, [x0]
100e210a0:     	b.ne	0x100e210b0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x17bc>
100e210a4:     	ldr	x8, [x0, #0x8]
100e210a8:     	ldr	x8, [x8, #0x30]
100e210ac:     	blr	x8
100e210b0:     	mov	x28, #0x0               ; =0
100e210b4:     	mov	x27, #0x0               ; =0
100e210b8:     	ldur	q0, [x29, #-0x100]
100e210bc:     	stur	q0, [x29, #-0xc0]
100e210c0:     	ldur	x8, [x29, #-0xf0]
100e210c4:     	stur	x8, [x29, #-0xb0]
100e210c8:     	ldur	q0, [x29, #-0xc0]
100e210cc:     	str	q0, [sp, #0xe0]
100e210d0:     	ldur	x8, [x29, #-0xb0]
100e210d4:     	str	x8, [sp, #0xf0]
100e210d8:     	stp	xzr, xzr, [x29, #-0xb8]
100e210dc:     	stur	xzr, [x29, #-0xc0]
100e210e0:     	ldr	x9, [x21, #0x140]
100e210e4:     	cbz	x9, 0x100e210f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1800>
100e210e8:     	ldr	x8, [x9]
100e210ec:     	add	x8, x8, #0x1
100e210f0:     	str	x8, [x9]
100e210f4:     	str	x9, [sp, #0x48]
100e210f8:     	ldr	x23, [sp, #0xf0]
100e210fc:     	cbz	x23, 0x100e2112c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1838>
100e21100:     	ldr	w8, [sp, #0x58]
100e21104:     	cbz	w8, 0x100e21164 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1870>
100e21108:     	mov	x0, x22
100e2110c:     	ldr	w1, [sp, #0x58]
100e21110:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e21114:     	mov	x20, x0
100e21118:     	str	x23, [x0, #0x10]
100e2111c:     	ldr	x8, [x23]
100e21120:     	add	x8, x8, #0x1
100e21124:     	str	x8, [x23]
100e21128:     	b	0x100e2113c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1848>
100e2112c:     	mov	x0, x22
100e21130:     	ldr	w1, [sp, #0x58]
100e21134:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e21138:     	mov	x20, x0
100e2113c:     	ldr	x0, [sp, #0xf0]
100e21140:     	cbz	x0, 0x100e21160 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x186c>
100e21144:     	ldr	x8, [x0]
100e21148:     	subs	x8, x8, #0x1
100e2114c:     	str	x8, [x0]
100e21150:     	b.ne	0x100e21160 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x186c>
100e21154:     	ldr	x8, [x0, #0x8]
100e21158:     	ldr	x8, [x8, #0x30]
100e2115c:     	blr	x8
100e21160:     	str	x20, [sp, #0xf0]
100e21164:     	add	x1, sp, #0xe0
100e21168:     	mov	x0, x21
100e2116c:     	bl	0x100e1c170 <_PUBLISH_CURRENT_EXCEPTION>
100e21170:     	ldr	x8, [x21, #0x140]
100e21174:     	ldr	x1, [x8, #0x8]
100e21178:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e2117c:     	ldr	x8, [x8, #0xc0]
100e21180:     	ldr	x2, [x8]
100e21184:     	mov	x0, x21
100e21188:     	bl	0x100e1c2b0 <_EXCEPTION_MATCH_BOOL>
100e2118c:     	mov	x23, x0
100e21190:     	cbz	w0, 0x100e2122c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1938>
100e21194:     	ldr	x8, [x21, #0x140]
100e21198:     	ldr	x9, [x8, #0x8]
100e2119c:     	ldr	x10, [x8, #0x28]
100e211a0:     	cmp	x10, #0x0
100e211a4:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e211a8:     	ldr	x11, [x11, #0x388]
100e211ac:     	csel	x10, x11, x10, eq
100e211b0:     	mov	w11, #0x96              ; =150
100e211b4:     	str	w11, [x22, #0x28]
100e211b8:     	stp	x9, x8, [x29, #-0xa0]
100e211bc:     	stur	x10, [x29, #-0x90]
100e211c0:     	sub	x2, x29, #0xa0
100e211c4:     	mov	x0, x21
100e211c8:     	ldr	x1, [sp, #0x60]
100e211cc:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100e211d0:     	cbz	x0, 0x100e2120c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1918>
100e211d4:     	mov	x20, x0
100e211d8:     	bl	0x100e17d80 <_CHECK_IF_TRUE>
100e211dc:     	mov	x26, x0
100e211e0:     	ldr	x8, [x20]
100e211e4:     	subs	x8, x8, #0x1
100e211e8:     	str	x8, [x20]
100e211ec:     	b.ne	0x100e21200 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x190c>
100e211f0:     	ldr	x8, [x20, #0x8]
100e211f4:     	ldr	x8, [x8, #0x30]
100e211f8:     	mov	x0, x20
100e211fc:     	blr	x8
100e21200:     	cbz	w26, 0x100e2122c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1938>
100e21204:     	cmn	w26, #0x1
100e21208:     	b.ne	0x100e213bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1ac8>
100e2120c:     	ldr	q0, [x21, #0x60]
100e21210:     	stur	q0, [x29, #-0xc0]
100e21214:     	ldr	x8, [x21, #0x70]
100e21218:     	stur	x8, [x29, #-0xb0]
100e2121c:     	stp	xzr, xzr, [x21, #0x68]
100e21220:     	stur	xzr, [x21, #0x60]
100e21224:     	mov	w20, #0x96              ; =150
100e21228:     	b	0x100e2125c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1968>
100e2122c:     	sub	x1, x29, #0xc0
100e21230:     	mov	x0, x21
100e21234:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e21238:     	tbz	w0, #0x0, 0x100e21b24 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2230>
100e2123c:     	mov	w20, #0x0               ; =0
100e21240:     	ldur	x8, [x29, #-0xb0]
100e21244:     	cbz	x8, 0x100e2125c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1968>
100e21248:     	ldr	x9, [x8, #0x18]
100e2124c:     	cmp	x9, x22
100e21250:     	b.ne	0x100e2125c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1968>
100e21254:     	ldr	w8, [x8, #0x24]
100e21258:     	str	w8, [x22, #0x28]
100e2125c:     	ldur	q0, [x29, #-0xc0]
100e21260:     	stur	q0, [x29, #-0xa0]
100e21264:     	ldur	x8, [x29, #-0xb0]
100e21268:     	stur	x8, [x29, #-0x90]
100e2126c:     	stp	xzr, xzr, [x29, #-0xb8]
100e21270:     	stur	xzr, [x29, #-0xc0]
100e21274:     	ldr	x0, [x21, #0x140]
100e21278:     	ldr	x8, [sp, #0x48]
100e2127c:     	str	x8, [x21, #0x140]
100e21280:     	cbz	x0, 0x100e212a0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x19ac>
100e21284:     	ldr	x8, [x0]
100e21288:     	subs	x8, x8, #0x1
100e2128c:     	str	x8, [x0]
100e21290:     	b.ne	0x100e212a0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x19ac>
100e21294:     	ldr	x8, [x0, #0x8]
100e21298:     	ldr	x8, [x8, #0x30]
100e2129c:     	blr	x8
100e212a0:     	ldur	q0, [x29, #-0xa0]
100e212a4:     	str	q0, [sp, #0xc0]
100e212a8:     	ldur	x8, [x29, #-0x90]
100e212ac:     	str	x8, [sp, #0xd0]
100e212b0:     	stp	xzr, xzr, [x29, #-0xb8]
100e212b4:     	stur	xzr, [x29, #-0xc0]
100e212b8:     	cbz	w23, 0x100e2137c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1a88>
100e212bc:     	ldur	q0, [x29, #-0xa0]
100e212c0:     	stur	q0, [x29, #-0xc0]
100e212c4:     	ldur	x8, [x29, #-0x90]
100e212c8:     	stur	x8, [x29, #-0xb0]
100e212cc:     	ldr	x26, [sp, #0x70]
100e212d0:     	ldr	x23, [sp, #0x50]
100e212d4:     	ldr	x0, [sp, #0x60]
100e212d8:     	ldr	x9, [sp, #0x68]
100e212dc:     	ldur	q0, [x29, #-0xc0]
100e212e0:     	str	q0, [sp, #0xa0]
100e212e4:     	ldur	x8, [x29, #-0xb0]
100e212e8:     	str	x8, [sp, #0xb0]
100e212ec:     	stp	xzr, xzr, [x29, #-0xb8]
100e212f0:     	stur	xzr, [x29, #-0xc0]
100e212f4:     	ldr	x8, [x9]
100e212f8:     	subs	x8, x8, #0x1
100e212fc:     	str	x8, [x9]
100e21300:     	b.ne	0x100e2131c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1a28>
100e21304:     	ldr	x8, [x9, #0x8]
100e21308:     	ldr	x8, [x8, #0x30]
100e2130c:     	str	x0, [sp, #0x60]
100e21310:     	mov	x0, x9
100e21314:     	blr	x8
100e21318:     	ldr	x0, [sp, #0x60]
100e2131c:     	cbz	x23, 0x100e21348 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1a54>
100e21320:     	ldr	x8, [x23]
100e21324:     	subs	x8, x8, #0x1
100e21328:     	str	x8, [x23]
100e2132c:     	b.ne	0x100e21348 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1a54>
100e21330:     	ldr	x8, [x23, #0x8]
100e21334:     	ldr	x8, [x8, #0x30]
100e21338:     	str	x0, [sp, #0x60]
100e2133c:     	mov	x0, x23
100e21340:     	blr	x8
100e21344:     	ldr	x0, [sp, #0x60]
100e21348:     	cbz	x0, 0x100e21368 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1a74>
100e2134c:     	ldr	x8, [x0]
100e21350:     	subs	x8, x8, #0x1
100e21354:     	str	x8, [x0]
100e21358:     	b.ne	0x100e21368 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1a74>
100e2135c:     	ldr	x8, [x0, #0x8]
100e21360:     	ldr	x8, [x8, #0x30]
100e21364:     	blr	x8
100e21368:     	ldr	q0, [sp, #0xa0]
100e2136c:     	stur	q0, [x29, #-0xc0]
100e21370:     	ldr	x8, [sp, #0xb0]
100e21374:     	stur	x8, [x29, #-0xb0]
100e21378:     	b	0x100e1faf4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x200>
100e2137c:     	mov	w8, #0x96               ; =150
100e21380:     	str	w8, [x22, #0x28]
100e21384:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e21388:     	ldr	x2, [x8, #0xa38]
100e2138c:     	mov	x0, x21
100e21390:     	ldr	x1, [sp, #0x60]
100e21394:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100e21398:     	cbz	x0, 0x100e2151c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1c28>
100e2139c:     	ldr	x8, [x0]
100e213a0:     	subs	x8, x8, #0x1
100e213a4:     	str	x8, [x0]
100e213a8:     	b.ne	0x100e212bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x19c8>
100e213ac:     	ldr	x8, [x0, #0x8]
100e213b0:     	ldr	x8, [x8, #0x30]
100e213b4:     	blr	x8
100e213b8:     	b	0x100e212bc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x19c8>
100e213bc:     	ldr	x0, [x21, #0x140]
100e213c0:     	ldr	x8, [sp, #0x48]
100e213c4:     	str	x8, [x21, #0x140]
100e213c8:     	cbz	x0, 0x100e213e8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1af4>
100e213cc:     	ldr	x8, [x0]
100e213d0:     	subs	x8, x8, #0x1
100e213d4:     	str	x8, [x0]
100e213d8:     	b.ne	0x100e213e8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1af4>
100e213dc:     	ldr	x8, [x0, #0x8]
100e213e0:     	ldr	x8, [x8, #0x30]
100e213e4:     	blr	x8
100e213e8:     	ldr	x0, [x21, #0x38]
100e213ec:     	bl	0x100e18388 <_popFrameStack>
100e213f0:     	ldr	x9, [sp, #0x68]
100e213f4:     	ldr	x8, [x9]
100e213f8:     	subs	x8, x8, #0x1
100e213fc:     	str	x8, [x9]
100e21400:     	b.eq	0x100e21544 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1c50>
100e21404:     	ldr	x9, [sp, #0x50]
100e21408:     	ldr	x8, [x9]
100e2140c:     	subs	x8, x8, #0x1
100e21410:     	str	x8, [x9]
100e21414:     	b.eq	0x100e21568 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1c74>
100e21418:     	ldr	x9, [sp, #0x60]
100e2141c:     	ldr	x8, [x9]
100e21420:     	subs	x8, x8, #0x1
100e21424:     	str	x8, [x9]
100e21428:     	b.eq	0x100e2158c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1c98>
100e2142c:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e21430:     	ldr	x26, [x26, #0x388]
100e21434:     	ldr	x8, [x26]
100e21438:     	add	x8, x8, #0x1
100e2143c:     	str	x8, [x26]
100e21440:     	ldr	x9, [sp, #0x78]
100e21444:     	ldr	x8, [x9]
100e21448:     	subs	x8, x8, #0x1
100e2144c:     	str	x8, [x9]
100e21450:     	b.ne	0x100e21464 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1b70>
100e21454:     	ldr	x0, [sp, #0x78]
100e21458:     	ldr	x8, [x0, #0x8]
100e2145c:     	ldr	x8, [x8, #0x30]
100e21460:     	blr	x8
100e21464:     	cbz	x24, 0x100e21488 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1b94>
100e21468:     	ldr	x8, [x24]
100e2146c:     	subs	x8, x8, #0x1
100e21470:     	str	x8, [x24]
100e21474:     	b.ne	0x100e21488 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1b94>
100e21478:     	ldr	x8, [x24, #0x8]
100e2147c:     	ldr	x8, [x8, #0x30]
100e21480:     	mov	x0, x24
100e21484:     	blr	x8
100e21488:     	cbz	x25, 0x100e214ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1bb8>
100e2148c:     	ldr	x8, [x25]
100e21490:     	subs	x8, x8, #0x1
100e21494:     	str	x8, [x25]
100e21498:     	b.ne	0x100e214ac <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1bb8>
100e2149c:     	ldr	x8, [x25, #0x8]
100e214a0:     	ldr	x8, [x8, #0x30]
100e214a4:     	mov	x0, x25
100e214a8:     	blr	x8
100e214ac:     	cbz	x27, 0x100e214d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1bdc>
100e214b0:     	ldr	x8, [x27]
100e214b4:     	subs	x8, x8, #0x1
100e214b8:     	str	x8, [x27]
100e214bc:     	b.ne	0x100e214d0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1bdc>
100e214c0:     	ldr	x8, [x27, #0x8]
100e214c4:     	ldr	x8, [x8, #0x30]
100e214c8:     	mov	x0, x27
100e214cc:     	blr	x8
100e214d0:     	cbz	x28, 0x100e214f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1c00>
100e214d4:     	ldr	x8, [x28]
100e214d8:     	subs	x8, x8, #0x1
100e214dc:     	str	x8, [x28]
100e214e0:     	b.ne	0x100e214f4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1c00>
100e214e4:     	ldr	x8, [x28, #0x8]
100e214e8:     	ldr	x8, [x8, #0x30]
100e214ec:     	mov	x0, x28
100e214f0:     	blr	x8
100e214f4:     	ldr	x9, [sp, #0x70]
100e214f8:     	ldr	x8, [x9]
100e214fc:     	subs	x8, x8, #0x1
100e21500:     	str	x8, [x9]
100e21504:     	b.ne	0x100e1fd7c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x488>
100e21508:     	ldr	x0, [sp, #0x70]
100e2150c:     	ldr	x8, [x0, #0x8]
100e21510:     	ldr	x8, [x8, #0x30]
100e21514:     	blr	x8
100e21518:     	b	0x100e1fd7c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x488>
100e2151c:     	ldr	q0, [x21, #0x60]
100e21520:     	stur	q0, [x29, #-0xc0]
100e21524:     	ldr	x8, [x21, #0x70]
100e21528:     	stur	x8, [x29, #-0xb0]
100e2152c:     	stp	xzr, xzr, [x21, #0x68]
100e21530:     	stur	xzr, [x21, #0x60]
100e21534:     	add	x0, sp, #0xc0
100e21538:     	bl	0x100e1cd3c <_RELEASE_ERROR_OCCURRED_STATE>
100e2153c:     	mov	w20, #0x96              ; =150
100e21540:     	b	0x100e212cc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x19d8>
100e21544:     	ldr	x0, [sp, #0x68]
100e21548:     	ldr	x8, [x0, #0x8]
100e2154c:     	ldr	x8, [x8, #0x30]
100e21550:     	blr	x8
100e21554:     	ldr	x9, [sp, #0x50]
100e21558:     	ldr	x8, [x9]
100e2155c:     	subs	x8, x8, #0x1
100e21560:     	str	x8, [x9]
100e21564:     	b.ne	0x100e21418 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1b24>
100e21568:     	ldr	x0, [sp, #0x50]
100e2156c:     	ldr	x8, [x0, #0x8]
100e21570:     	ldr	x8, [x8, #0x30]
100e21574:     	blr	x8
100e21578:     	ldr	x9, [sp, #0x60]
100e2157c:     	ldr	x8, [x9]
100e21580:     	subs	x8, x8, #0x1
100e21584:     	str	x8, [x9]
100e21588:     	b.ne	0x100e2142c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1b38>
100e2158c:     	ldr	x0, [sp, #0x60]
100e21590:     	ldr	x8, [x0, #0x8]
100e21594:     	ldr	x8, [x8, #0x30]
100e21598:     	blr	x8
100e2159c:     	b	0x100e2142c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1b38>
100e215a0:     	ldr	x8, [x20, #0x8]
100e215a4:     	ldr	x8, [x8, #0x30]
100e215a8:     	mov	x0, x20
100e215ac:     	blr	x8
100e215b0:     	mov	w1, #0x9f               ; =159
100e215b4:     	b	0x100e20e74 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1580>
100e215b8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e215bc:     	ldr	x2, [x8, #0xa48]
100e215c0:     	sub	x1, x29, #0xc0
100e215c4:     	mov	x0, x21
100e215c8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e215cc:     	ldur	x8, [x29, #-0xc0]
100e215d0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e215d4:     	ldr	x9, [x9, #0x388]
100e215d8:     	cmp	x8, x9
100e215dc:     	b.eq	0x100e215fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d08>
100e215e0:     	cbz	x8, 0x100e215fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d08>
100e215e4:     	sub	x1, x29, #0xc0
100e215e8:     	sub	x8, x29, #0xc0
100e215ec:     	orr	x2, x8, #0x8
100e215f0:     	add	x3, x8, #0x10
100e215f4:     	mov	x0, x21
100e215f8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e215fc:     	ldur	x1, [x29, #-0xb8]
100e21600:     	ldr	x0, [x21, #0x140]
100e21604:     	bl	0x100e1dd50 <_CHAIN_EXCEPTION>
100e21608:     	mov	x28, #0x0               ; =0
100e2160c:     	mov	x27, #0x0               ; =0
100e21610:     	mov	w1, #0xaa               ; =170
100e21614:     	b	0x100e21704 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1e10>
100e21618:     	ldr	q0, [x21, #0x60]
100e2161c:     	stur	q0, [x29, #-0xc0]
100e21620:     	ldr	x8, [x21, #0x70]
100e21624:     	stur	x8, [x29, #-0xb0]
100e21628:     	stp	xzr, xzr, [x21, #0x68]
100e2162c:     	stur	xzr, [x21, #0x60]
100e21630:     	mov	w1, #0xaa               ; =170
100e21634:     	b	0x100e21700 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1e0c>
100e21638:     	ldr	q0, [x21, #0x60]
100e2163c:     	stur	q0, [x29, #-0xc0]
100e21640:     	ldr	x8, [x21, #0x70]
100e21644:     	stur	x8, [x29, #-0xb0]
100e21648:     	stp	xzr, xzr, [x21, #0x68]
100e2164c:     	stur	xzr, [x21, #0x60]
100e21650:     	mov	w8, #0xb9               ; =185
100e21654:     	str	w8, [sp, #0x58]
100e21658:     	ldur	q0, [x29, #-0xc0]
100e2165c:     	stur	q0, [x29, #-0x80]
100e21660:     	ldur	x8, [x29, #-0xb0]
100e21664:     	stur	x8, [x29, #-0x70]
100e21668:     	stp	xzr, xzr, [x29, #-0xb8]
100e2166c:     	stur	xzr, [x29, #-0xc0]
100e21670:     	ldr	x0, [x21, #0x140]
100e21674:     	str	x23, [x21, #0x140]
100e21678:     	cbz	x0, 0x100e21698 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1da4>
100e2167c:     	ldr	x8, [x0]
100e21680:     	subs	x8, x8, #0x1
100e21684:     	str	x8, [x0]
100e21688:     	b.ne	0x100e21698 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1da4>
100e2168c:     	ldr	x8, [x0, #0x8]
100e21690:     	ldr	x8, [x8, #0x30]
100e21694:     	blr	x8
100e21698:     	ldur	q0, [x29, #-0x80]
100e2169c:     	stur	q0, [x29, #-0xc0]
100e216a0:     	ldur	x8, [x29, #-0x70]
100e216a4:     	b	0x100e210c4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x17d0>
100e216a8:     	ldr	q0, [x21, #0x60]
100e216ac:     	stur	q0, [x29, #-0xc0]
100e216b0:     	ldr	x8, [x21, #0x70]
100e216b4:     	stur	x8, [x29, #-0xb0]
100e216b8:     	stp	xzr, xzr, [x21, #0x68]
100e216bc:     	stur	xzr, [x21, #0x60]
100e216c0:     	b	0x100e21610 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d1c>
100e216c4:     	ldr	q0, [x21, #0x60]
100e216c8:     	stur	q0, [x29, #-0xc0]
100e216cc:     	ldr	x8, [x21, #0x70]
100e216d0:     	stur	x8, [x29, #-0xb0]
100e216d4:     	stp	xzr, xzr, [x21, #0x68]
100e216d8:     	stur	xzr, [x21, #0x60]
100e216dc:     	ldr	x8, [x26]
100e216e0:     	subs	x8, x8, #0x1
100e216e4:     	str	x8, [x26]
100e216e8:     	b.ne	0x100e216fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1e08>
100e216ec:     	ldr	x8, [x26, #0x8]
100e216f0:     	ldr	x8, [x8, #0x30]
100e216f4:     	mov	x0, x26
100e216f8:     	blr	x8
100e216fc:     	mov	w1, #0xab               ; =171
100e21700:     	mov	x27, x23
100e21704:     	ldur	q0, [x29, #-0xc0]
100e21708:     	stur	q0, [x29, #-0x80]
100e2170c:     	ldur	x8, [x29, #-0xb0]
100e21710:     	stur	x8, [x29, #-0x70]
100e21714:     	stp	xzr, xzr, [x29, #-0xb8]
100e21718:     	stur	xzr, [x29, #-0xc0]
100e2171c:     	ldr	x8, [x21, #0x140]
100e21720:     	str	x8, [sp, #0x48]
100e21724:     	cbz	x8, 0x100e21738 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1e44>
100e21728:     	ldr	x9, [sp, #0x48]
100e2172c:     	ldr	x8, [x9]
100e21730:     	add	x8, x8, #0x1
100e21734:     	str	x8, [x9]
100e21738:     	ldur	x23, [x29, #-0x70]
100e2173c:     	mov	x0, x22
100e21740:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e21744:     	mov	x20, x0
100e21748:     	cbz	x23, 0x100e2175c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1e68>
100e2174c:     	str	x23, [x20, #0x10]
100e21750:     	ldr	x8, [x23]
100e21754:     	add	x8, x8, #0x1
100e21758:     	str	x8, [x23]
100e2175c:     	ldur	x0, [x29, #-0x70]
100e21760:     	cbz	x0, 0x100e21780 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1e8c>
100e21764:     	ldr	x8, [x0]
100e21768:     	subs	x8, x8, #0x1
100e2176c:     	str	x8, [x0]
100e21770:     	b.ne	0x100e21780 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1e8c>
100e21774:     	ldr	x8, [x0, #0x8]
100e21778:     	ldr	x8, [x8, #0x30]
100e2177c:     	blr	x8
100e21780:     	stur	x20, [x29, #-0x70]
100e21784:     	sub	x1, x29, #0x80
100e21788:     	mov	x0, x21
100e2178c:     	bl	0x100e1c170 <_PUBLISH_CURRENT_EXCEPTION>
100e21790:     	ldr	x8, [x21, #0x140]
100e21794:     	ldr	x20, [x8, #0x8]
100e21798:     	bl	0x100e196ac <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$queue>
100e2179c:     	cbz	x0, 0x100e21e0c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2518>
100e217a0:     	mov	x1, x0
100e217a4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e217a8:     	ldr	x2, [x8, #0xb58]
100e217ac:     	mov	x0, x21
100e217b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e217b4:     	cbz	x0, 0x100e217fc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1f08>
100e217b8:     	mov	x26, x0
100e217bc:     	mov	x0, x21
100e217c0:     	mov	x1, x20
100e217c4:     	mov	x2, x26
100e217c8:     	bl	0x100e1c2b0 <_EXCEPTION_MATCH_BOOL>
100e217cc:     	mov	x20, x0
100e217d0:     	ldr	x8, [x26]
100e217d4:     	subs	x8, x8, #0x1
100e217d8:     	str	x8, [x26]
100e217dc:     	b.ne	0x100e217f0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1efc>
100e217e0:     	ldr	x8, [x26, #0x8]
100e217e4:     	ldr	x8, [x8, #0x30]
100e217e8:     	mov	x0, x26
100e217ec:     	blr	x8
100e217f0:     	cbz	w20, 0x100e21820 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1f2c>
100e217f4:     	cmn	w20, #0x1
100e217f8:     	b.ne	0x100e21854 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1f60>
100e217fc:     	ldr	q0, [x21, #0x60]
100e21800:     	stur	q0, [x29, #-0xc0]
100e21804:     	ldr	x8, [x21, #0x70]
100e21808:     	stur	x8, [x29, #-0xb0]
100e2180c:     	stp	xzr, xzr, [x21, #0x68]
100e21810:     	stur	xzr, [x21, #0x60]
100e21814:     	mov	w8, #0xad               ; =173
100e21818:     	str	w8, [sp, #0x58]
100e2181c:     	b	0x100e21be0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x22ec>
100e21820:     	sub	x1, x29, #0xc0
100e21824:     	mov	x0, x21
100e21828:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e2182c:     	tbz	w0, #0x0, 0x100e21f90 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x269c>
100e21830:     	str	wzr, [sp, #0x58]
100e21834:     	ldur	x8, [x29, #-0xb0]
100e21838:     	cbz	x8, 0x100e21be0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x22ec>
100e2183c:     	ldr	x9, [x8, #0x18]
100e21840:     	cmp	x9, x22
100e21844:     	b.ne	0x100e21be0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x22ec>
100e21848:     	ldr	w8, [x8, #0x24]
100e2184c:     	str	w8, [x22, #0x28]
100e21850:     	b	0x100e21be0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x22ec>
100e21854:     	ldr	x20, [x21, #0x140]
100e21858:     	ldr	x8, [x20]
100e2185c:     	add	x8, x8, #0x1
100e21860:     	str	x8, [x20]
100e21864:     	ldr	x8, [sp, #0x70]
100e21868:     	cbz	x8, 0x100e21aa8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x21b4>
100e2186c:     	mov	w8, #0xae               ; =174
100e21870:     	str	w8, [x22, #0x28]
100e21874:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e21878:     	ldr	x2, [x8, #0xa30]
100e2187c:     	mov	x0, x21
100e21880:     	ldr	x1, [sp, #0x70]
100e21884:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e21888:     	cbz	x0, 0x100e21b78 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2284>
100e2188c:     	ldr	x8, [x0]
100e21890:     	subs	x8, x8, #0x1
100e21894:     	str	x8, [x0]
100e21898:     	b.ne	0x100e218a8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1fb4>
100e2189c:     	ldr	x8, [x0, #0x8]
100e218a0:     	ldr	x8, [x8, #0x30]
100e218a4:     	blr	x8
100e218a8:     	adrp	x23, 0x102622000 <__MergedGlobals.111+0x168>
100e218ac:     	add	x23, x23, #0x918
100e218b0:     	ldr	x26, [x23, #0x248]
100e218b4:     	mov	x0, x21
100e218b8:     	mov	w1, #0x3                ; =3
100e218bc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e218c0:     	ldr	x8, [x26]
100e218c4:     	add	x8, x8, #0x1
100e218c8:     	str	x8, [x26]
100e218cc:     	str	x0, [sp, #0x58]
100e218d0:     	str	x26, [x0, #0x18]
100e218d4:     	ldr	x2, [x23]
100e218d8:     	mov	x0, x21
100e218dc:     	ldr	x1, [sp, #0x70]
100e218e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e218e4:     	cbz	x0, 0x100e21b34 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2240>
100e218e8:     	mov	x26, x0
100e218ec:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e218f0:     	add	x8, x8, #0xf78
100e218f4:     	ldr	x2, [x8, #0x48]
100e218f8:     	mov	x0, x21
100e218fc:     	mov	x1, x26
100e21900:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e21904:     	str	x0, [sp, #0x40]
100e21908:     	ldr	x8, [x26]
100e2190c:     	subs	x8, x8, #0x1
100e21910:     	str	x8, [x26]
100e21914:     	b.ne	0x100e21928 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2034>
100e21918:     	ldr	x8, [x26, #0x8]
100e2191c:     	ldr	x8, [x8, #0x30]
100e21920:     	mov	x0, x26
100e21924:     	blr	x8
100e21928:     	ldr	x8, [sp, #0x40]
100e2192c:     	cbz	x8, 0x100e21b34 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2240>
100e21930:     	ldr	x23, [sp, #0x58]
100e21934:     	ldr	x8, [sp, #0x40]
100e21938:     	str	x8, [x23, #0x20]
100e2193c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e21940:     	ldr	x8, [x8, #0xb68]
100e21944:     	ldr	x9, [x8]
100e21948:     	add	x9, x9, #0x1
100e2194c:     	str	x9, [x8]
100e21950:     	str	x8, [x23, #0x28]
100e21954:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e21958:     	add	x8, x8, #0xf78
100e2195c:     	ldr	x0, [x8, #0x48]
100e21960:     	mov	x1, x23
100e21964:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e21968:     	str	x0, [sp, #0x40]
100e2196c:     	ldr	x8, [x23]
100e21970:     	subs	x8, x8, #0x1
100e21974:     	str	x8, [x23]
100e21978:     	b.ne	0x100e2198c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2098>
100e2197c:     	ldr	x0, [sp, #0x58]
100e21980:     	ldr	x8, [x0, #0x8]
100e21984:     	ldr	x8, [x8, #0x30]
100e21988:     	blr	x8
100e2198c:     	mov	w8, #0xaf               ; =175
100e21990:     	str	w8, [x22, #0x28]
100e21994:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e21998:     	ldr	x8, [x8, #0x1b8]
100e2199c:     	ldr	x1, [x8]
100e219a0:     	mov	x0, x21
100e219a4:     	ldr	x23, [sp, #0x40]
100e219a8:     	mov	x2, x23
100e219ac:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e219b0:     	mov	x26, x0
100e219b4:     	ldr	x8, [x23]
100e219b8:     	subs	x8, x8, #0x1
100e219bc:     	str	x8, [x23]
100e219c0:     	b.ne	0x100e219d4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x20e0>
100e219c4:     	ldr	x0, [sp, #0x40]
100e219c8:     	ldr	x8, [x0, #0x8]
100e219cc:     	ldr	x8, [x8, #0x30]
100e219d0:     	blr	x8
100e219d4:     	stur	x26, [x29, #-0xc0]
100e219d8:     	ldr	x8, [x20]
100e219dc:     	add	x8, x8, #0x1
100e219e0:     	str	x8, [x20]
100e219e4:     	sub	x1, x29, #0xc0
100e219e8:     	mov	x0, x21
100e219ec:     	mov	x2, x20
100e219f0:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
100e219f4:     	mov	w8, #0xb1               ; =177
100e219f8:     	b	0x100e21b94 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x22a0>
100e219fc:     	mov	w8, #0xb3               ; =179
100e21a00:     	str	w8, [x22, #0x28]
100e21a04:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e21a08:     	ldr	x2, [x8, #0xa30]
100e21a0c:     	mov	x0, x21
100e21a10:     	ldr	x1, [sp, #0x70]
100e21a14:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e21a18:     	cbz	x0, 0x100e21c28 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2334>
100e21a1c:     	ldr	x8, [x0]
100e21a20:     	subs	x8, x8, #0x1
100e21a24:     	str	x8, [x0]
100e21a28:     	b.ne	0x100e21a38 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2144>
100e21a2c:     	ldr	x8, [x0, #0x8]
100e21a30:     	ldr	x8, [x8, #0x30]
100e21a34:     	blr	x8
100e21a38:     	bl	0x100e1b584 <_module_var_accessor_backend$services$story_asset_local_extraction_worker_client$StoryAssetLocalWorkerUnavailable>
100e21a3c:     	cbz	x0, 0x100e22114 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2820>
100e21a40:     	mov	x1, x0
100e21a44:     	mov	w8, #0xb4               ; =180
100e21a48:     	str	w8, [x22, #0x28]
100e21a4c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e21a50:     	ldr	x2, [x8, #0xb70]
100e21a54:     	mov	x0, x21
100e21a58:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e21a5c:     	cbz	x0, 0x100e21c50 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x235c>
100e21a60:     	stur	x0, [x29, #-0xc0]
100e21a64:     	sub	x1, x29, #0xc0
100e21a68:     	mov	x0, x21
100e21a6c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e21a70:     	b	0x100e21c68 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2374>
100e21a74:     	sub	x1, x29, #0xc0
100e21a78:     	mov	x0, x21
100e21a7c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e21a80:     	tbz	w0, #0x0, 0x100e22100 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x280c>
100e21a84:     	str	wzr, [sp, #0x58]
100e21a88:     	ldur	x8, [x29, #-0xb0]
100e21a8c:     	cbz	x8, 0x100e21658 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d64>
100e21a90:     	ldr	x9, [x8, #0x18]
100e21a94:     	cmp	x9, x22
100e21a98:     	b.ne	0x100e21658 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d64>
100e21a9c:     	ldr	w8, [x8, #0x24]
100e21aa0:     	str	w8, [x22, #0x28]
100e21aa4:     	b	0x100e21658 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d64>
100e21aa8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e21aac:     	ldr	x2, [x8, #0xa48]
100e21ab0:     	sub	x1, x29, #0xc0
100e21ab4:     	mov	x0, x21
100e21ab8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e21abc:     	ldur	x8, [x29, #-0xc0]
100e21ac0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e21ac4:     	ldr	x9, [x9, #0x388]
100e21ac8:     	cmp	x8, x9
100e21acc:     	b.eq	0x100e21aec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x21f8>
100e21ad0:     	cbz	x8, 0x100e21aec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x21f8>
100e21ad4:     	sub	x1, x29, #0xc0
100e21ad8:     	sub	x8, x29, #0xc0
100e21adc:     	orr	x2, x8, #0x8
100e21ae0:     	add	x3, x8, #0x10
100e21ae4:     	mov	x0, x21
100e21ae8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e21aec:     	ldur	x1, [x29, #-0xb8]
100e21af0:     	ldr	x0, [x21, #0x140]
100e21af4:     	bl	0x100e1dd50 <_CHAIN_EXCEPTION>
100e21af8:     	mov	w8, #0xae               ; =174
100e21afc:     	b	0x100e21b94 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x22a0>
100e21b00:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e21b04:     	ldr	x2, [x8, #0xae8]
100e21b08:     	sub	x1, x29, #0xc0
100e21b0c:     	mov	x0, x21
100e21b10:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e21b14:     	mov	x28, #0x0               ; =0
100e21b18:     	mov	x27, #0x0               ; =0
100e21b1c:     	mov	x25, #0x0               ; =0
100e21b20:     	b	0x100e20d50 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x145c>
100e21b24:     	mov	w20, #0x96              ; =150
100e21b28:     	ldur	x8, [x29, #-0xb0]
100e21b2c:     	cbnz	x8, 0x100e21248 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1954>
100e21b30:     	b	0x100e2125c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1968>
100e21b34:     	ldr	q0, [x21, #0x60]
100e21b38:     	stur	q0, [x29, #-0xc0]
100e21b3c:     	ldr	x8, [x21, #0x70]
100e21b40:     	stur	x8, [x29, #-0xb0]
100e21b44:     	stp	xzr, xzr, [x21, #0x68]
100e21b48:     	stur	xzr, [x21, #0x60]
100e21b4c:     	ldr	x9, [sp, #0x58]
100e21b50:     	ldr	x8, [x9]
100e21b54:     	subs	x8, x8, #0x1
100e21b58:     	str	x8, [x9]
100e21b5c:     	b.ne	0x100e21b70 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x227c>
100e21b60:     	ldr	x0, [sp, #0x58]
100e21b64:     	ldr	x8, [x0, #0x8]
100e21b68:     	ldr	x8, [x8, #0x30]
100e21b6c:     	blr	x8
100e21b70:     	mov	w8, #0xb0               ; =176
100e21b74:     	b	0x100e21b94 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x22a0>
100e21b78:     	ldr	q0, [x21, #0x60]
100e21b7c:     	stur	q0, [x29, #-0xc0]
100e21b80:     	ldr	x8, [x21, #0x70]
100e21b84:     	stur	x8, [x29, #-0xb0]
100e21b88:     	stp	xzr, xzr, [x21, #0x68]
100e21b8c:     	stur	xzr, [x21, #0x60]
100e21b90:     	mov	w8, #0xae               ; =174
100e21b94:     	str	w8, [sp, #0x58]
100e21b98:     	ldur	q0, [x29, #-0xc0]
100e21b9c:     	stur	q0, [x29, #-0xe0]
100e21ba0:     	ldur	x8, [x29, #-0xb0]
100e21ba4:     	stur	x8, [x29, #-0xd0]
100e21ba8:     	stp	xzr, xzr, [x29, #-0xb8]
100e21bac:     	stur	xzr, [x29, #-0xc0]
100e21bb0:     	ldr	x8, [x20]
100e21bb4:     	subs	x8, x8, #0x1
100e21bb8:     	str	x8, [x20]
100e21bbc:     	b.ne	0x100e21bd0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x22dc>
100e21bc0:     	ldr	x8, [x20, #0x8]
100e21bc4:     	ldr	x8, [x8, #0x30]
100e21bc8:     	mov	x0, x20
100e21bcc:     	blr	x8
100e21bd0:     	ldur	q0, [x29, #-0xe0]
100e21bd4:     	stur	q0, [x29, #-0xc0]
100e21bd8:     	ldur	x8, [x29, #-0xd0]
100e21bdc:     	stur	x8, [x29, #-0xb0]
100e21be0:     	ldur	q0, [x29, #-0xc0]
100e21be4:     	stur	q0, [x29, #-0x100]
100e21be8:     	ldur	x8, [x29, #-0xb0]
100e21bec:     	stur	x8, [x29, #-0xf0]
100e21bf0:     	stp	xzr, xzr, [x29, #-0xb8]
100e21bf4:     	stur	xzr, [x29, #-0xc0]
100e21bf8:     	ldr	x0, [x21, #0x140]
100e21bfc:     	ldr	x8, [sp, #0x48]
100e21c00:     	str	x8, [x21, #0x140]
100e21c04:     	cbz	x0, 0x100e210b8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x17c4>
100e21c08:     	ldr	x8, [x0]
100e21c0c:     	subs	x8, x8, #0x1
100e21c10:     	str	x8, [x0]
100e21c14:     	b.ne	0x100e210b8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x17c4>
100e21c18:     	ldr	x8, [x0, #0x8]
100e21c1c:     	ldr	x8, [x8, #0x30]
100e21c20:     	blr	x8
100e21c24:     	b	0x100e210b8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x17c4>
100e21c28:     	ldr	q0, [x21, #0x60]
100e21c2c:     	stur	q0, [x29, #-0xc0]
100e21c30:     	ldr	x8, [x21, #0x70]
100e21c34:     	stur	x8, [x29, #-0xb0]
100e21c38:     	stp	xzr, xzr, [x21, #0x68]
100e21c3c:     	stur	xzr, [x21, #0x60]
100e21c40:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e21c44:     	ldr	x27, [x27, #0x388]
100e21c48:     	mov	w8, #0xb3               ; =179
100e21c4c:     	b	0x100e20d54 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1460>
100e21c50:     	ldr	q0, [x21, #0x60]
100e21c54:     	stur	q0, [x29, #-0xc0]
100e21c58:     	ldr	x8, [x21, #0x70]
100e21c5c:     	stur	x8, [x29, #-0xb0]
100e21c60:     	stp	xzr, xzr, [x21, #0x68]
100e21c64:     	stur	xzr, [x21, #0x60]
100e21c68:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e21c6c:     	ldr	x27, [x27, #0x388]
100e21c70:     	mov	w8, #0xb4               ; =180
100e21c74:     	b	0x100e20d54 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1460>
100e21c78:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e21c7c:     	ldr	x2, [x8, #0xb10]
100e21c80:     	sub	x1, x29, #0xc0
100e21c84:     	mov	x0, x21
100e21c88:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e21c8c:     	ldr	x8, [x20]
100e21c90:     	subs	x8, x8, #0x1
100e21c94:     	str	x8, [x20]
100e21c98:     	b.ne	0x100e20dc8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x14d4>
100e21c9c:     	b	0x100e20db8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x14c4>
100e21ca0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e21ca4:     	ldr	x2, [x8, #0x9e8]
100e21ca8:     	sub	x1, x29, #0xc0
100e21cac:     	mov	x0, x21
100e21cb0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e21cb4:     	b	0x100e21020 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x172c>
100e21cb8:     	mov	w8, #0x99               ; =153
100e21cbc:     	str	w8, [sp, #0x58]
100e21cc0:     	ldur	x8, [x29, #-0xb0]
100e21cc4:     	cbnz	x8, 0x100e20fd0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x16dc>
100e21cc8:     	b	0x100e21070 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x177c>
100e21ccc:     	cmn	w20, #0x1
100e21cd0:     	b.ne	0x100e21cfc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2408>
100e21cd4:     	ldr	q0, [x21, #0x60]
100e21cd8:     	stur	q0, [x29, #-0xc0]
100e21cdc:     	ldr	x8, [x21, #0x70]
100e21ce0:     	stur	x8, [x29, #-0xb0]
100e21ce4:     	stp	xzr, xzr, [x21, #0x68]
100e21ce8:     	stur	xzr, [x21, #0x60]
100e21cec:     	mov	w8, #0xbb               ; =187
100e21cf0:     	str	w8, [sp, #0x58]
100e21cf4:     	mov	x28, x26
100e21cf8:     	b	0x100e210c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x17d4>
100e21cfc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e21d00:     	add	x8, x8, #0xf78
100e21d04:     	ldr	x2, [x8, #0x160]
100e21d08:     	mov	x0, x21
100e21d0c:     	mov	x1, x26
100e21d10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e21d14:     	cbz	x0, 0x100e21d98 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x24a4>
100e21d18:     	mov	x28, x0
100e21d1c:     	mov	w8, #0xbd               ; =189
100e21d20:     	str	w8, [x22, #0x28]
100e21d24:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e21d28:     	ldr	x2, [x8, #0xb90]
100e21d2c:     	mov	x0, x21
100e21d30:     	mov	x1, x28
100e21d34:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e21d38:     	mov	x20, x0
100e21d3c:     	ldr	x8, [x28]
100e21d40:     	subs	x8, x8, #0x1
100e21d44:     	str	x8, [x28]
100e21d48:     	b.ne	0x100e21d5c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2468>
100e21d4c:     	ldr	x8, [x28, #0x8]
100e21d50:     	ldr	x8, [x8, #0x30]
100e21d54:     	mov	x0, x28
100e21d58:     	blr	x8
100e21d5c:     	cbz	x20, 0x100e21d98 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x24a4>
100e21d60:     	mov	x0, x20
100e21d64:     	bl	0x100e17d80 <_CHECK_IF_TRUE>
100e21d68:     	mov	x28, x0
100e21d6c:     	ldr	x8, [x20]
100e21d70:     	subs	x8, x8, #0x1
100e21d74:     	str	x8, [x20]
100e21d78:     	b.ne	0x100e21d8c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2498>
100e21d7c:     	ldr	x8, [x20, #0x8]
100e21d80:     	ldr	x8, [x8, #0x30]
100e21d84:     	mov	x0, x20
100e21d88:     	blr	x8
100e21d8c:     	cbz	w28, 0x100e21e24 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2530>
100e21d90:     	cmn	w28, #0x1
100e21d94:     	b.ne	0x100e21ed0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x25dc>
100e21d98:     	ldr	q0, [x21, #0x60]
100e21d9c:     	stur	q0, [x29, #-0xc0]
100e21da0:     	ldr	x8, [x21, #0x70]
100e21da4:     	stur	x8, [x29, #-0xb0]
100e21da8:     	stp	xzr, xzr, [x21, #0x68]
100e21dac:     	stur	xzr, [x21, #0x60]
100e21db0:     	mov	w8, #0xbd               ; =189
100e21db4:     	b	0x100e21cf0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x23fc>
100e21db8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e21dbc:     	ldr	x2, [x8, #0xb10]
100e21dc0:     	sub	x1, x29, #0xc0
100e21dc4:     	mov	x0, x21
100e21dc8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e21dcc:     	b	0x100e21650 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d5c>
100e21dd0:     	ldr	q0, [x21, #0x60]
100e21dd4:     	stur	q0, [x29, #-0xc0]
100e21dd8:     	ldr	x8, [x21, #0x70]
100e21ddc:     	stur	x8, [x29, #-0xb0]
100e21de0:     	stp	xzr, xzr, [x21, #0x68]
100e21de4:     	stur	xzr, [x21, #0x60]
100e21de8:     	ldr	x8, [x20]
100e21dec:     	subs	x8, x8, #0x1
100e21df0:     	str	x8, [x20]
100e21df4:     	b.ne	0x100e21cec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x23f8>
100e21df8:     	ldr	x8, [x20, #0x8]
100e21dfc:     	ldr	x8, [x8, #0x30]
100e21e00:     	mov	x0, x20
100e21e04:     	blr	x8
100e21e08:     	b	0x100e21cec <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x23f8>
100e21e0c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e21e10:     	ldr	x2, [x8, #0x950]
100e21e14:     	sub	x1, x29, #0xc0
100e21e18:     	mov	x0, x21
100e21e1c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e21e20:     	b	0x100e21814 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1f20>
100e21e24:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e21e28:     	add	x8, x8, #0xf78
100e21e2c:     	ldr	x2, [x8, #0x160]
100e21e30:     	mov	x0, x21
100e21e34:     	mov	x1, x26
100e21e38:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e21e3c:     	cbz	x0, 0x100e220e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x27ec>
100e21e40:     	mov	x28, x0
100e21e44:     	mov	w8, #0xbf               ; =191
100e21e48:     	str	w8, [x22, #0x28]
100e21e4c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e21e50:     	ldr	x2, [x8, #0xb98]
100e21e54:     	mov	x0, x21
100e21e58:     	mov	x1, x28
100e21e5c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e21e60:     	mov	x20, x0
100e21e64:     	ldr	x8, [x28]
100e21e68:     	subs	x8, x8, #0x1
100e21e6c:     	str	x8, [x28]
100e21e70:     	b.ne	0x100e21e84 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2590>
100e21e74:     	ldr	x8, [x28, #0x8]
100e21e78:     	ldr	x8, [x8, #0x30]
100e21e7c:     	mov	x0, x28
100e21e80:     	blr	x8
100e21e84:     	cbz	x20, 0x100e220e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x27ec>
100e21e88:     	mov	x0, x20
100e21e8c:     	bl	0x100e17d80 <_CHECK_IF_TRUE>
100e21e90:     	cmp	w0, #0x1
100e21e94:     	b.eq	0x100e22054 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2760>
100e21e98:     	cmn	w0, #0x1
100e21e9c:     	b.ne	0x100e22020 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x272c>
100e21ea0:     	ldr	q0, [x21, #0x60]
100e21ea4:     	stur	q0, [x29, #-0xc0]
100e21ea8:     	ldr	x8, [x21, #0x70]
100e21eac:     	stur	x8, [x29, #-0xb0]
100e21eb0:     	stp	xzr, xzr, [x21, #0x68]
100e21eb4:     	stur	xzr, [x21, #0x60]
100e21eb8:     	ldr	x8, [x20]
100e21ebc:     	subs	x8, x8, #0x1
100e21ec0:     	str	x8, [x20]
100e21ec4:     	b.eq	0x100e2212c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2838>
100e21ec8:     	mov	w8, #0xbf               ; =191
100e21ecc:     	b	0x100e21cf0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x23fc>
100e21ed0:     	ldr	x8, [x26]
100e21ed4:     	add	x8, x8, #0x1
100e21ed8:     	str	x8, [x26]
100e21edc:     	mov	w8, #0x96               ; =150
100e21ee0:     	str	w8, [x22, #0x28]
100e21ee4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e21ee8:     	ldr	x2, [x8, #0xa38]
100e21eec:     	mov	x0, x21
100e21ef0:     	ldr	x1, [sp, #0x60]
100e21ef4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100e21ef8:     	cbz	x0, 0x100e21f6c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2678>
100e21efc:     	ldr	x8, [x0]
100e21f00:     	subs	x8, x8, #0x1
100e21f04:     	str	x8, [x0]
100e21f08:     	b.eq	0x100e21fa4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x26b0>
100e21f0c:     	ldr	x9, [sp, #0x68]
100e21f10:     	ldr	x8, [x9]
100e21f14:     	subs	x8, x8, #0x1
100e21f18:     	str	x8, [x9]
100e21f1c:     	b.eq	0x100e21fc4 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x26d0>
100e21f20:     	ldr	x9, [sp, #0x50]
100e21f24:     	ldr	x8, [x9]
100e21f28:     	subs	x8, x8, #0x1
100e21f2c:     	str	x8, [x9]
100e21f30:     	b.eq	0x100e21fe8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x26f4>
100e21f34:     	ldr	x9, [sp, #0x60]
100e21f38:     	ldr	x8, [x9]
100e21f3c:     	subs	x8, x8, #0x1
100e21f40:     	str	x8, [x9]
100e21f44:     	b.eq	0x100e2200c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2718>
100e21f48:     	ldr	x0, [x21, #0x38]
100e21f4c:     	bl	0x100e18388 <_popFrameStack>
100e21f50:     	mov	x28, x26
100e21f54:     	ldr	x9, [sp, #0x78]
100e21f58:     	ldr	x8, [x9]
100e21f5c:     	subs	x8, x8, #0x1
100e21f60:     	str	x8, [x9]
100e21f64:     	b.ne	0x100e21464 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1b70>
100e21f68:     	b	0x100e21454 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1b60>
100e21f6c:     	ldr	q0, [x21, #0x60]
100e21f70:     	stur	q0, [x29, #-0xc0]
100e21f74:     	ldr	x8, [x21, #0x70]
100e21f78:     	stur	x8, [x29, #-0xb0]
100e21f7c:     	stp	xzr, xzr, [x21, #0x68]
100e21f80:     	stur	xzr, [x21, #0x60]
100e21f84:     	mov	w20, #0x96              ; =150
100e21f88:     	mov	x28, x26
100e21f8c:     	b	0x100e212cc <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x19d8>
100e21f90:     	mov	w8, #0xa9               ; =169
100e21f94:     	str	w8, [sp, #0x58]
100e21f98:     	ldur	x8, [x29, #-0xb0]
100e21f9c:     	cbnz	x8, 0x100e2183c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1f48>
100e21fa0:     	b	0x100e21be0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x22ec>
100e21fa4:     	ldr	x8, [x0, #0x8]
100e21fa8:     	ldr	x8, [x8, #0x30]
100e21fac:     	blr	x8
100e21fb0:     	ldr	x9, [sp, #0x68]
100e21fb4:     	ldr	x8, [x9]
100e21fb8:     	subs	x8, x8, #0x1
100e21fbc:     	str	x8, [x9]
100e21fc0:     	b.ne	0x100e21f20 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x262c>
100e21fc4:     	ldr	x0, [sp, #0x68]
100e21fc8:     	ldr	x8, [x0, #0x8]
100e21fcc:     	ldr	x8, [x8, #0x30]
100e21fd0:     	blr	x8
100e21fd4:     	ldr	x9, [sp, #0x50]
100e21fd8:     	ldr	x8, [x9]
100e21fdc:     	subs	x8, x8, #0x1
100e21fe0:     	str	x8, [x9]
100e21fe4:     	b.ne	0x100e21f34 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2640>
100e21fe8:     	ldr	x0, [sp, #0x50]
100e21fec:     	ldr	x8, [x0, #0x8]
100e21ff0:     	ldr	x8, [x8, #0x30]
100e21ff4:     	blr	x8
100e21ff8:     	ldr	x9, [sp, #0x60]
100e21ffc:     	ldr	x8, [x9]
100e22000:     	subs	x8, x8, #0x1
100e22004:     	str	x8, [x9]
100e22008:     	b.ne	0x100e21f48 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2654>
100e2200c:     	ldr	x0, [sp, #0x60]
100e22010:     	ldr	x8, [x0, #0x8]
100e22014:     	ldr	x8, [x8, #0x30]
100e22018:     	blr	x8
100e2201c:     	b	0x100e21f48 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2654>
100e22020:     	ldr	x8, [x20]
100e22024:     	subs	x8, x8, #0x1
100e22028:     	str	x8, [x20]
100e2202c:     	b.ne	0x100e22040 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x274c>
100e22030:     	ldr	x8, [x20, #0x8]
100e22034:     	ldr	x8, [x8, #0x30]
100e22038:     	mov	x0, x20
100e2203c:     	blr	x8
100e22040:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e22044:     	ldr	x20, [x8, #0xba0]
100e22048:     	ldr	x8, [x20]
100e2204c:     	add	x8, x8, #0x1
100e22050:     	str	x8, [x20]
100e22054:     	mov	x0, x20
100e22058:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e2205c:     	mov	x28, x0
100e22060:     	ldr	x8, [x20]
100e22064:     	subs	x8, x8, #0x1
100e22068:     	str	x8, [x20]
100e2206c:     	b.ne	0x100e22080 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x278c>
100e22070:     	ldr	x8, [x20, #0x8]
100e22074:     	ldr	x8, [x8, #0x30]
100e22078:     	mov	x0, x20
100e2207c:     	blr	x8
100e22080:     	cbz	x28, 0x100e220e0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x27ec>
100e22084:     	mov	w8, #0xbe               ; =190
100e22088:     	str	w8, [x22, #0x28]
100e2208c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e22090:     	ldr	x8, [x8, #0x188]
100e22094:     	ldr	x1, [x8]
100e22098:     	mov	x0, x21
100e2209c:     	mov	x2, x28
100e220a0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e220a4:     	mov	x20, x0
100e220a8:     	ldr	x8, [x28]
100e220ac:     	subs	x8, x8, #0x1
100e220b0:     	str	x8, [x28]
100e220b4:     	b.ne	0x100e220c8 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x27d4>
100e220b8:     	ldr	x8, [x28, #0x8]
100e220bc:     	ldr	x8, [x8, #0x30]
100e220c0:     	mov	x0, x28
100e220c4:     	blr	x8
100e220c8:     	stur	x20, [x29, #-0xc0]
100e220cc:     	sub	x1, x29, #0xc0
100e220d0:     	mov	x0, x21
100e220d4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e220d8:     	mov	w8, #0xbe               ; =190
100e220dc:     	b	0x100e21cf0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x23fc>
100e220e0:     	ldr	q0, [x21, #0x60]
100e220e4:     	stur	q0, [x29, #-0xc0]
100e220e8:     	ldr	x8, [x21, #0x70]
100e220ec:     	stur	x8, [x29, #-0xb0]
100e220f0:     	stp	xzr, xzr, [x21, #0x68]
100e220f4:     	stur	xzr, [x21, #0x60]
100e220f8:     	mov	w8, #0xbf               ; =191
100e220fc:     	b	0x100e21cf0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x23fc>
100e22100:     	mov	w8, #0xb7               ; =183
100e22104:     	str	w8, [sp, #0x58]
100e22108:     	ldur	x8, [x29, #-0xb0]
100e2210c:     	cbnz	x8, 0x100e21a90 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x219c>
100e22110:     	b	0x100e21658 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x1d64>
100e22114:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e22118:     	ldr	x2, [x8, #0x9e8]
100e2211c:     	sub	x1, x29, #0xc0
100e22120:     	mov	x0, x21
100e22124:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e22128:     	b	0x100e21c68 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x2374>
100e2212c:     	ldr	x8, [x20, #0x8]
100e22130:     	ldr	x8, [x8, #0x30]
100e22134:     	mov	x0, x20
100e22138:     	blr	x8
100e2213c:     	mov	w8, #0xbf               ; =191
100e22140:     	b	0x100e21cf0 <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__9_extract+0x23fc>

00000001024c229c <_impl_backend$services$story_asset_local_extraction_worker_client$$$function__1___init__.cold.1>:
1024c229c:     	stp	x29, x30, [sp, #-0x10]!
1024c22a0:     	mov	x29, sp
1024c22a4:     	mov	w0, #0x0                ; =0
1024c22a8:     	bl	0x102592964 <dyld_stub_binder+0x102592964>
1024c22ac:     	mov	w0, #0x1                ; =1
1024c22b0:     	bl	0x102592f4c <dyld_stub_binder+0x102592f4c>

