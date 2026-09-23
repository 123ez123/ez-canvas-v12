; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.document_errors
; NOT original source code.

00000001006ad66c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__>:
1006ad66c:     	sub	sp, sp, #0x100
1006ad670:     	stp	x28, x27, [sp, #0xa0]
1006ad674:     	stp	x26, x25, [sp, #0xb0]
1006ad678:     	stp	x24, x23, [sp, #0xc0]
1006ad67c:     	stp	x22, x21, [sp, #0xd0]
1006ad680:     	stp	x20, x19, [sp, #0xe0]
1006ad684:     	stp	x29, x30, [sp, #0xf0]
1006ad688:     	add	x29, sp, #0xf0
1006ad68c:     	mov	x27, x1
1006ad690:     	mov	x22, x0
1006ad694:     	ldp	x23, x21, [x2]
1006ad698:     	ldp	x20, x19, [x2, #0x10]
1006ad69c:     	stp	xzr, xzr, [x29, #-0x70]
1006ad6a0:     	stur	xzr, [x29, #-0x60]
1006ad6a4:     	adrp	x28, 0x1025fc000 <__MergedGlobals.124+0x580>
1006ad6a8:     	ldr	x25, [x28, #0xeb0]
1006ad6ac:     	cbz	x25, 0x1006ad6ec <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x80>
1006ad6b0:     	ldr	x8, [x25]
1006ad6b4:     	cmp	x8, #0x2
1006ad6b8:     	b.lt	0x1006ad6c8 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x5c>
1006ad6bc:     	sub	x8, x8, #0x1
1006ad6c0:     	str	x8, [x25]
1006ad6c4:     	b	0x1006ad6ec <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x80>
1006ad6c8:     	ldr	x9, [x25, #0x10]
1006ad6cc:     	cbz	x9, 0x1006ad714 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0xa8>
1006ad6d0:     	subs	x8, x8, #0x1
1006ad6d4:     	str	x8, [x25]
1006ad6d8:     	b.ne	0x1006ad6ec <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x80>
1006ad6dc:     	ldr	x8, [x25, #0x8]
1006ad6e0:     	ldr	x8, [x8, #0x30]
1006ad6e4:     	mov	x0, x25
1006ad6e8:     	blr	x8
1006ad6ec:     	adrp	x24, 0x1025fc000 <__MergedGlobals.124+0x580>
1006ad6f0:     	add	x24, x24, #0xea8
1006ad6f4:     	ldr	x1, [x24]
1006ad6f8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006ad6fc:     	ldr	x2, [x8, #0x940]
1006ad700:     	mov	x0, x22
1006ad704:     	mov	w3, #0x28               ; =40
1006ad708:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006ad70c:     	mov	x25, x0
1006ad710:     	str	x0, [x24, #0x8]
1006ad714:     	ldr	x9, [x22, #0x38]
1006ad718:     	add	x10, x25, #0x58
1006ad71c:     	ldr	x8, [x9, #0x8]
1006ad720:     	str	x8, [x25, #0x88]
1006ad724:     	str	x10, [x9, #0x8]
1006ad728:     	cbz	x8, 0x1006ad774 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x108>
1006ad72c:     	ldrb	w9, [x8, #0x45]
1006ad730:     	cmp	w9, #0x1
1006ad734:     	b.eq	0x1006ad754 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0xe8>
1006ad738:     	ldr	x9, [x8, #0x38]
1006ad73c:     	ldr	x10, [x8, #0x20]
1006ad740:     	ldrsw	x11, [x10, #0xa8]
1006ad744:     	add	x10, x10, x11, lsl #1
1006ad748:     	add	x10, x10, #0xb8
1006ad74c:     	cmp	x9, x10
1006ad750:     	b.lo	0x1006ad774 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x108>
1006ad754:     	ldr	x9, [x25, #0x80]
1006ad758:     	cbz	x9, 0x1006ad774 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x108>
1006ad75c:     	ldr	x8, [x8, #0x28]
1006ad760:     	str	x8, [x9, #0x10]
1006ad764:     	cbz	x8, 0x1006ad774 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x108>
1006ad768:     	ldr	x9, [x8]
1006ad76c:     	add	x9, x9, #0x1
1006ad770:     	str	x9, [x8]
1006ad774:     	str	wzr, [x25, #0x40]
1006ad778:     	ldr	x8, [x25]
1006ad77c:     	add	x8, x8, #0x1
1006ad780:     	str	x8, [x25]
1006ad784:     	ldr	x8, [x27, #0xd8]
1006ad788:     	ldr	x2, [x8, #0x10]
1006ad78c:     	cbz	x2, 0x1006ad91c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x2b0>
1006ad790:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006ad794:     	ldr	x1, [x8, #0x948]
1006ad798:     	mov	x0, x22
1006ad79c:     	mov	x3, x23
1006ad7a0:     	bl	0x10240d5c0 <_BUILTIN_SUPER0>
1006ad7a4:     	cbz	x0, 0x1006ada20 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x3b4>
1006ad7a8:     	mov	x26, x0
1006ad7ac:     	mov	w8, #0x4                ; =4
1006ad7b0:     	str	w8, [x25, #0x28]
1006ad7b4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006ad7b8:     	add	x8, x8, #0xf78
1006ad7bc:     	ldr	x2, [x8, #0xd0]
1006ad7c0:     	mov	x0, x22
1006ad7c4:     	mov	x1, x26
1006ad7c8:     	mov	x3, x20
1006ad7cc:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006ad7d0:     	ldr	x8, [x26]
1006ad7d4:     	subs	x8, x8, #0x1
1006ad7d8:     	str	x8, [x26]
1006ad7dc:     	b.eq	0x1006ada04 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x398>
1006ad7e0:     	cbz	x0, 0x1006ada20 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x3b4>
1006ad7e4:     	ldr	x8, [x0]
1006ad7e8:     	subs	x8, x8, #0x1
1006ad7ec:     	str	x8, [x0]
1006ad7f0:     	b.ne	0x1006ad800 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x194>
1006ad7f4:     	ldr	x8, [x0, #0x8]
1006ad7f8:     	ldr	x8, [x8, #0x30]
1006ad7fc:     	blr	x8
1006ad800:     	str	x27, [sp, #0x38]
1006ad804:     	mov	x0, x22
1006ad808:     	mov	w1, #0x2                ; =2
1006ad80c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006ad810:     	mov	x26, x0
1006ad814:     	ldr	x8, [x21]
1006ad818:     	add	x8, x8, #0x1
1006ad81c:     	str	x8, [x21]
1006ad820:     	str	x21, [x0, #0x18]
1006ad824:     	ldr	x8, [x19]
1006ad828:     	add	x8, x8, #0x1
1006ad82c:     	str	x8, [x19]
1006ad830:     	str	x19, [x0, #0x20]
1006ad834:     	ldr	x8, [x0, #0x8]
1006ad838:     	ldr	x8, [x8, #0xd8]
1006ad83c:     	cbz	x8, 0x1006ada74 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x408>
1006ad840:     	mov	x0, x26
1006ad844:     	blr	x8
1006ad848:     	mov	x27, x0
1006ad84c:     	ldr	x8, [x26]
1006ad850:     	subs	x8, x8, #0x1
1006ad854:     	str	x8, [x26]
1006ad858:     	b.ne	0x1006ad86c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x200>
1006ad85c:     	ldr	x8, [x26, #0x8]
1006ad860:     	ldr	x8, [x8, #0x30]
1006ad864:     	mov	x0, x26
1006ad868:     	blr	x8
1006ad86c:     	ldr	x8, [x27, #0x8]
1006ad870:     	ldr	x8, [x8, #0xe0]
1006ad874:     	mov	x0, x27
1006ad878:     	blr	x8
1006ad87c:     	mov	x28, x0
1006ad880:     	cbz	x0, 0x1006ae0ec <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0xa80>
1006ad884:     	ldr	x8, [x27, #0x8]
1006ad888:     	ldr	x8, [x8, #0xe0]
1006ad88c:     	mov	x0, x27
1006ad890:     	blr	x8
1006ad894:     	cbz	x0, 0x1006ae104 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0xa98>
1006ad898:     	mov	x26, x0
1006ad89c:     	ldr	x8, [x27, #0x8]
1006ad8a0:     	ldr	x8, [x8, #0xe0]
1006ad8a4:     	mov	x0, x27
1006ad8a8:     	blr	x8
1006ad8ac:     	cbnz	x0, 0x1006ae11c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0xab0>
1006ad8b0:     	mov	x24, x22
1006ad8b4:     	ldr	x0, [x24, #0x60]!
1006ad8b8:     	cbz	x0, 0x1006adc48 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x5dc>
1006ad8bc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ad8c0:     	ldr	x8, [x8, #0x198]
1006ad8c4:     	ldr	x1, [x8]
1006ad8c8:     	ldr	x8, [x0, #0x8]
1006ad8cc:     	ldrb	w9, [x8, #0xab]
1006ad8d0:     	tst	w9, #0x40
1006ad8d4:     	csel	x8, x0, x8, eq
1006ad8d8:     	cmp	x8, x1
1006ad8dc:     	b.eq	0x1006adbc8 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x55c>
1006ad8e0:     	ldr	x9, [x8, #0x8]
1006ad8e4:     	ldrb	w9, [x9, #0xab]
1006ad8e8:     	tbz	w9, #0x7, 0x1006adb34 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x4c8>
1006ad8ec:     	ldrb	w9, [x8, #0xab]
1006ad8f0:     	tbz	w9, #0x6, 0x1006adb34 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x4c8>
1006ad8f4:     	mov	x0, x8
1006ad8f8:     	bl	0x10240d00c <_Nuitka_Type_IsSubtype>
1006ad8fc:     	mov	x8, x0
1006ad900:     	ldr	x0, [x24]
1006ad904:     	cbz	w8, 0x1006adb34 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x4c8>
1006ad908:     	ldp	x10, x9, [x22, #0x68]
1006ad90c:     	stp	xzr, xzr, [x24]
1006ad910:     	str	xzr, [x24, #0x10]
1006ad914:     	cbnz	x0, 0x1006adbd4 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x568>
1006ad918:     	b	0x1006adbf8 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x58c>
1006ad91c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006ad920:     	add	x8, x8, #0xf78
1006ad924:     	ldr	x2, [x8, #0x60]
1006ad928:     	sub	x1, x29, #0x70
1006ad92c:     	mov	x0, x22
1006ad930:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1006ad934:     	ldur	x8, [x29, #-0x70]
1006ad938:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ad93c:     	ldr	x28, [x28, #0x388]
1006ad940:     	cmp	x8, x28
1006ad944:     	b.eq	0x1006ad964 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x2f8>
1006ad948:     	cbz	x8, 0x1006ad964 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x2f8>
1006ad94c:     	sub	x8, x29, #0x70
1006ad950:     	sub	x1, x29, #0x70
1006ad954:     	orr	x2, x8, #0x8
1006ad958:     	add	x3, x8, #0x10
1006ad95c:     	mov	x0, x22
1006ad960:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006ad964:     	ldur	x24, [x29, #-0x68]
1006ad968:     	ldr	x26, [x22, #0x140]
1006ad96c:     	mov	w1, #0x4                ; =4
1006ad970:     	cmp	x26, x24
1006ad974:     	b.eq	0x1006addfc <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x790>
1006ad978:     	cbz	x26, 0x1006addfc <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x790>
1006ad97c:     	cmp	x26, x28
1006ad980:     	adrp	x28, 0x1025fc000 <__MergedGlobals.124+0x580>
1006ad984:     	b.eq	0x1006ada3c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x3d0>
1006ad988:     	mov	x0, x26
1006ad98c:     	mov	x8, x0
1006ad990:     	ldr	x0, [x0, #0x30]
1006ad994:     	cbz	x0, 0x1006ad9c0 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x354>
1006ad998:     	cmp	x0, x24
1006ad99c:     	b.ne	0x1006ad98c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x320>
1006ad9a0:     	str	xzr, [x8, #0x30]
1006ad9a4:     	ldr	x8, [x0]
1006ad9a8:     	subs	x8, x8, #0x1
1006ad9ac:     	str	x8, [x0]
1006ad9b0:     	b.ne	0x1006ad9c0 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x354>
1006ad9b4:     	ldr	x8, [x0, #0x8]
1006ad9b8:     	ldr	x8, [x8, #0x30]
1006ad9bc:     	blr	x8
1006ad9c0:     	ldr	x8, [x26]
1006ad9c4:     	add	x8, x8, #0x1
1006ad9c8:     	str	x8, [x26]
1006ad9cc:     	ldr	x0, [x24, #0x30]
1006ad9d0:     	str	x26, [x24, #0x30]
1006ad9d4:     	cbz	x0, 0x1006ad9f4 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x388>
1006ad9d8:     	ldr	x8, [x0]
1006ad9dc:     	subs	x8, x8, #0x1
1006ad9e0:     	str	x8, [x0]
1006ad9e4:     	b.ne	0x1006ad9f4 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x388>
1006ad9e8:     	ldr	x8, [x0, #0x8]
1006ad9ec:     	ldr	x8, [x8, #0x30]
1006ad9f0:     	blr	x8
1006ad9f4:     	mov	w1, #0x4                ; =4
1006ad9f8:     	ldur	x24, [x29, #-0x60]
1006ad9fc:     	cbnz	x24, 0x1006ada44 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x3d8>
1006ada00:     	b	0x1006ade08 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x79c>
1006ada04:     	ldr	x8, [x26, #0x8]
1006ada08:     	ldr	x8, [x8, #0x30]
1006ada0c:     	mov	x24, x0
1006ada10:     	mov	x0, x26
1006ada14:     	blr	x8
1006ada18:     	mov	x0, x24
1006ada1c:     	cbnz	x24, 0x1006ad7e4 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x178>
1006ada20:     	ldr	q0, [x22, #0x60]
1006ada24:     	stur	q0, [x29, #-0x70]
1006ada28:     	ldr	x8, [x22, #0x70]
1006ada2c:     	stur	x8, [x29, #-0x60]
1006ada30:     	stp	xzr, xzr, [x22, #0x68]
1006ada34:     	str	xzr, [x22, #0x60]
1006ada38:     	mov	w1, #0x4                ; =4
1006ada3c:     	ldur	x24, [x29, #-0x60]
1006ada40:     	cbz	x24, 0x1006ade08 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x79c>
1006ada44:     	ldr	x8, [x24, #0x18]
1006ada48:     	cmp	x8, x25
1006ada4c:     	b.eq	0x1006ade44 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x7d8>
1006ada50:     	mov	x0, x25
1006ada54:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ada58:     	str	x24, [x0, #0x10]
1006ada5c:     	ldr	x8, [x24]
1006ada60:     	add	x8, x8, #0x1
1006ada64:     	str	x8, [x24]
1006ada68:     	ldur	x8, [x29, #-0x60]
1006ada6c:     	cbnz	x8, 0x1006ade18 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x7ac>
1006ada70:     	b	0x1006ade40 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x7d4>
1006ada74:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ada78:     	ldr	x24, [x24, #0x288]
1006ada7c:     	ldr	x8, [x24, #0xa8]
1006ada80:     	lsr	x9, x8, #10
1006ada84:     	and	x9, x9, #0x10
1006ada88:     	and	x8, x8, #0x10
1006ada8c:     	add	x27, x9, x8
1006ada90:     	ldr	x8, [x24, #0x20]
1006ada94:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1006ada98:     	add	x9, x9, #0x308
1006ada9c:     	ldr	x9, [x9]
1006adaa0:     	add	x1, x27, x8
1006adaa4:     	mov	x0, #0x0                ; =0
1006adaa8:     	blr	x9
1006adaac:     	add	x27, x0, x27
1006adab0:     	stp	xzr, xzr, [x0]
1006adab4:     	mov	x0, x27
1006adab8:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1006adabc:     	str	x24, [x27, #0x8]
1006adac0:     	ldrb	w8, [x24, #0xa9]
1006adac4:     	tbz	w8, #0x1, 0x1006adad4 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x468>
1006adac8:     	ldr	x8, [x24]
1006adacc:     	add	x8, x8, #0x1
1006adad0:     	str	x8, [x24]
1006adad4:     	mov	w8, #0x1                ; =1
1006adad8:     	str	x8, [x27]
1006adadc:     	str	xzr, [x27, #0x10]
1006adae0:     	ldr	x8, [x26]
1006adae4:     	add	x8, x8, #0x1
1006adae8:     	str	x8, [x26]
1006adaec:     	str	x26, [x27, #0x18]
1006adaf0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006adaf4:     	ldr	x9, [x9, #0x358]
1006adaf8:     	sub	x10, x27, #0x10
1006adafc:     	ldr	x9, [x9, #0x270]
1006adb00:     	ldr	x9, [x9, #0x10]
1006adb04:     	ldr	x9, [x9, #0x2e8]
1006adb08:     	ldr	x11, [x9, #0x8]
1006adb0c:     	str	x10, [x11]
1006adb10:     	ldur	x12, [x27, #-0x8]
1006adb14:     	and	x12, x12, #0x3
1006adb18:     	orr	x11, x12, x11
1006adb1c:     	stp	x9, x11, [x27, #-0x10]
1006adb20:     	str	x10, [x9, #0x8]
1006adb24:     	subs	x8, x8, #0x1
1006adb28:     	str	x8, [x26]
1006adb2c:     	b.ne	0x1006ad86c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x200>
1006adb30:     	b	0x1006ad85c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x1f0>
1006adb34:     	stur	x0, [x29, #-0x70]
1006adb38:     	ldur	q0, [x22, #0x68]
1006adb3c:     	stur	q0, [x29, #-0x68]
1006adb40:     	stp	xzr, xzr, [x24]
1006adb44:     	str	xzr, [x24, #0x10]
1006adb48:     	ldur	q0, [x29, #-0x70]
1006adb4c:     	str	q0, [sp, #0x60]
1006adb50:     	ldur	x8, [x29, #-0x60]
1006adb54:     	str	x8, [sp, #0x70]
1006adb58:     	stp	xzr, xzr, [x29, #-0x68]
1006adb5c:     	stur	xzr, [x29, #-0x70]
1006adb60:     	ldr	x8, [x27]
1006adb64:     	subs	x8, x8, #0x1
1006adb68:     	str	x8, [x27]
1006adb6c:     	b.ne	0x1006adb80 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x514>
1006adb70:     	ldr	x8, [x27, #0x8]
1006adb74:     	ldr	x8, [x8, #0x30]
1006adb78:     	mov	x0, x27
1006adb7c:     	blr	x8
1006adb80:     	ldr	q0, [sp, #0x60]
1006adb84:     	str	q0, [sp, #0x40]
1006adb88:     	ldr	x8, [sp, #0x70]
1006adb8c:     	str	x8, [sp, #0x50]
1006adb90:     	stp	xzr, xzr, [x29, #-0x68]
1006adb94:     	stur	xzr, [x29, #-0x70]
1006adb98:     	ldr	x27, [sp, #0x38]
1006adb9c:     	cbz	x28, 0x1006adbb0 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x544>
1006adba0:     	ldr	x8, [x28]
1006adba4:     	subs	x8, x8, #0x1
1006adba8:     	str	x8, [x28]
1006adbac:     	b.eq	0x1006add88 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x71c>
1006adbb0:     	cbz	x26, 0x1006adde8 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x77c>
1006adbb4:     	ldr	x8, [x26]
1006adbb8:     	subs	x8, x8, #0x1
1006adbbc:     	str	x8, [x26]
1006adbc0:     	b.ne	0x1006adde8 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x77c>
1006adbc4:     	b	0x1006addd8 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x76c>
1006adbc8:     	ldp	x10, x9, [x22, #0x68]
1006adbcc:     	stp	xzr, xzr, [x24]
1006adbd0:     	str	xzr, [x24, #0x10]
1006adbd4:     	ldr	x8, [x0]
1006adbd8:     	subs	x8, x8, #0x1
1006adbdc:     	str	x8, [x0]
1006adbe0:     	b.ne	0x1006adbf8 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x58c>
1006adbe4:     	ldr	x8, [x0, #0x8]
1006adbe8:     	ldr	x8, [x8, #0x30]
1006adbec:     	stp	x10, x9, [sp, #0x28]
1006adbf0:     	blr	x8
1006adbf4:     	ldp	x10, x9, [sp, #0x28]
1006adbf8:     	cbz	x10, 0x1006adc24 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x5b8>
1006adbfc:     	ldr	x8, [x10]
1006adc00:     	subs	x8, x8, #0x1
1006adc04:     	str	x8, [x10]
1006adc08:     	b.ne	0x1006adc24 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x5b8>
1006adc0c:     	ldr	x8, [x10, #0x8]
1006adc10:     	ldr	x8, [x8, #0x30]
1006adc14:     	mov	x0, x10
1006adc18:     	str	x9, [sp, #0x30]
1006adc1c:     	blr	x8
1006adc20:     	ldr	x9, [sp, #0x30]
1006adc24:     	cbz	x9, 0x1006adc48 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x5dc>
1006adc28:     	ldr	x8, [x9]
1006adc2c:     	subs	x8, x8, #0x1
1006adc30:     	str	x8, [x9]
1006adc34:     	b.ne	0x1006adc48 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x5dc>
1006adc38:     	ldr	x8, [x9, #0x8]
1006adc3c:     	ldr	x8, [x8, #0x30]
1006adc40:     	mov	x0, x9
1006adc44:     	blr	x8
1006adc48:     	ldr	x8, [x27]
1006adc4c:     	subs	x8, x8, #0x1
1006adc50:     	str	x8, [x27]
1006adc54:     	b.ne	0x1006adc68 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x5fc>
1006adc58:     	ldr	x8, [x27, #0x8]
1006adc5c:     	ldr	x8, [x8, #0x30]
1006adc60:     	mov	x0, x27
1006adc64:     	blr	x8
1006adc68:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006adc6c:     	ldr	x2, [x8, #0xeb8]
1006adc70:     	mov	x0, x22
1006adc74:     	mov	x1, x23
1006adc78:     	mov	x3, x28
1006adc7c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006adc80:     	tbz	w0, #0x0, 0x1006add4c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x6e0>
1006adc84:     	ldr	x8, [x28]
1006adc88:     	subs	x8, x8, #0x1
1006adc8c:     	str	x8, [x28]
1006adc90:     	ldr	x27, [sp, #0x38]
1006adc94:     	b.ne	0x1006adca8 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x63c>
1006adc98:     	ldr	x8, [x28, #0x8]
1006adc9c:     	ldr	x8, [x8, #0x30]
1006adca0:     	mov	x0, x28
1006adca4:     	blr	x8
1006adca8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006adcac:     	ldr	x2, [x8, #0xec0]
1006adcb0:     	mov	x0, x22
1006adcb4:     	mov	x1, x23
1006adcb8:     	mov	x3, x26
1006adcbc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006adcc0:     	tbz	w0, #0x0, 0x1006adda0 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x734>
1006adcc4:     	ldr	x0, [x22, #0x38]
1006adcc8:     	bl	0x1006ad574 <_popFrameStack>
1006adccc:     	ldr	x8, [x26]
1006adcd0:     	subs	x8, x8, #0x1
1006adcd4:     	str	x8, [x26]
1006adcd8:     	b.ne	0x1006adcec <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x680>
1006adcdc:     	ldr	x8, [x26, #0x8]
1006adce0:     	ldr	x8, [x8, #0x30]
1006adce4:     	mov	x0, x26
1006adce8:     	blr	x8
1006adcec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006adcf0:     	ldr	x8, [x8, #0x388]
1006adcf4:     	ldr	x9, [x8]
1006adcf8:     	add	x9, x9, #0x1
1006adcfc:     	str	x9, [x8]
1006add00:     	ldr	x8, [x23]
1006add04:     	subs	x8, x8, #0x1
1006add08:     	str	x8, [x23]
1006add0c:     	b.eq	0x1006ae070 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0xa04>
1006add10:     	ldr	x8, [x21]
1006add14:     	subs	x8, x8, #0x1
1006add18:     	str	x8, [x21]
1006add1c:     	b.eq	0x1006ae090 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0xa24>
1006add20:     	ldr	x8, [x20]
1006add24:     	subs	x8, x8, #0x1
1006add28:     	str	x8, [x20]
1006add2c:     	b.eq	0x1006ae0b0 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0xa44>
1006add30:     	ldr	x8, [x19]
1006add34:     	subs	x8, x8, #0x1
1006add38:     	str	x8, [x19]
1006add3c:     	b.eq	0x1006ae0d0 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0xa64>
1006add40:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006add44:     	ldr	x0, [x0, #0x388]
1006add48:     	b	0x1006adf9c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x930>
1006add4c:     	ldr	q0, [x22, #0x60]
1006add50:     	stur	q0, [x29, #-0x70]
1006add54:     	ldr	x8, [x22, #0x70]
1006add58:     	stp	xzr, xzr, [x24, #0x8]
1006add5c:     	str	xzr, [x24]
1006add60:     	str	x8, [sp, #0x50]
1006add64:     	ldur	q0, [x29, #-0x70]
1006add68:     	str	q0, [sp, #0x40]
1006add6c:     	stp	xzr, xzr, [x29, #-0x68]
1006add70:     	stur	xzr, [x29, #-0x70]
1006add74:     	ldr	x27, [sp, #0x38]
1006add78:     	ldr	x8, [x28]
1006add7c:     	subs	x8, x8, #0x1
1006add80:     	str	x8, [x28]
1006add84:     	b.ne	0x1006adbb0 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x544>
1006add88:     	ldr	x8, [x28, #0x8]
1006add8c:     	ldr	x8, [x8, #0x30]
1006add90:     	mov	x0, x28
1006add94:     	blr	x8
1006add98:     	cbnz	x26, 0x1006adbb4 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x548>
1006add9c:     	b	0x1006adde8 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x77c>
1006adda0:     	ldr	q0, [x22, #0x60]
1006adda4:     	stur	q0, [x29, #-0x70]
1006adda8:     	ldr	x8, [x22, #0x70]
1006addac:     	stp	xzr, xzr, [x24, #0x8]
1006addb0:     	str	xzr, [x24]
1006addb4:     	str	x8, [sp, #0x50]
1006addb8:     	ldur	q0, [x29, #-0x70]
1006addbc:     	str	q0, [sp, #0x40]
1006addc0:     	stp	xzr, xzr, [x29, #-0x68]
1006addc4:     	stur	xzr, [x29, #-0x70]
1006addc8:     	ldr	x8, [x26]
1006addcc:     	subs	x8, x8, #0x1
1006addd0:     	str	x8, [x26]
1006addd4:     	b.ne	0x1006adde8 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x77c>
1006addd8:     	ldr	x8, [x26, #0x8]
1006adddc:     	ldr	x8, [x8, #0x30]
1006adde0:     	mov	x0, x26
1006adde4:     	blr	x8
1006adde8:     	ldr	q0, [sp, #0x40]
1006addec:     	stur	q0, [x29, #-0x70]
1006addf0:     	ldr	x8, [sp, #0x50]
1006addf4:     	stur	x8, [x29, #-0x60]
1006addf8:     	mov	w1, #0x5                ; =5
1006addfc:     	adrp	x28, 0x1025fc000 <__MergedGlobals.124+0x580>
1006ade00:     	ldur	x24, [x29, #-0x60]
1006ade04:     	cbnz	x24, 0x1006ada44 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x3d8>
1006ade08:     	mov	x0, x25
1006ade0c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ade10:     	ldur	x8, [x29, #-0x60]
1006ade14:     	cbz	x8, 0x1006ade40 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x7d4>
1006ade18:     	ldr	x9, [x8]
1006ade1c:     	subs	x9, x9, #0x1
1006ade20:     	str	x9, [x8]
1006ade24:     	b.ne	0x1006ade40 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x7d4>
1006ade28:     	ldr	x9, [x8, #0x8]
1006ade2c:     	ldr	x9, [x9, #0x30]
1006ade30:     	mov	x24, x0
1006ade34:     	mov	x0, x8
1006ade38:     	blr	x9
1006ade3c:     	mov	x0, x24
1006ade40:     	stur	x0, [x29, #-0x60]
1006ade44:     	ldr	x8, [x27, #0xd8]
1006ade48:     	stp	x19, x8, [sp, #0x18]
1006ade4c:     	stp	x21, x20, [sp, #0x8]
1006ade50:     	str	x23, [sp]
1006ade54:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1006ade58:     	add	x1, x1, #0x257
1006ade5c:     	mov	x0, x25
1006ade60:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006ade64:     	ldr	x0, [x28, #0xeb0]
1006ade68:     	cmp	x25, x0
1006ade6c:     	b.ne	0x1006ade90 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x824>
1006ade70:     	ldr	x8, [x0]
1006ade74:     	subs	x8, x8, #0x1
1006ade78:     	str	x8, [x0]
1006ade7c:     	b.ne	0x1006ade8c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x820>
1006ade80:     	ldr	x8, [x0, #0x8]
1006ade84:     	ldr	x8, [x8, #0x30]
1006ade88:     	blr	x8
1006ade8c:     	str	xzr, [x28, #0xeb0]
1006ade90:     	ldr	x8, [x22, #0x38]
1006ade94:     	ldr	x9, [x8, #0x8]
1006ade98:     	ldp	x24, x9, [x9, #0x28]
1006ade9c:     	str	x9, [x8, #0x8]
1006adea0:     	mov	w8, #-0x1               ; =-1
1006adea4:     	str	w8, [x24, #0x40]
1006adea8:     	ldr	x0, [x24, #0x10]
1006adeac:     	cbz	x0, 0x1006adec4 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x858>
1006adeb0:     	str	xzr, [x24, #0x10]
1006adeb4:     	ldr	x8, [x0]
1006adeb8:     	subs	x8, x8, #0x1
1006adebc:     	str	x8, [x0]
1006adec0:     	b.eq	0x1006adfbc <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x950>
1006adec4:     	ldr	x8, [x24]
1006adec8:     	subs	x8, x8, #0x1
1006adecc:     	str	x8, [x24]
1006aded0:     	b.eq	0x1006adfd8 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x96c>
1006aded4:     	str	xzr, [x24, #0x88]
1006aded8:     	ldr	x8, [x23]
1006adedc:     	subs	x8, x8, #0x1
1006adee0:     	str	x8, [x23]
1006adee4:     	b.eq	0x1006adffc <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x990>
1006adee8:     	ldr	x8, [x21]
1006adeec:     	subs	x8, x8, #0x1
1006adef0:     	str	x8, [x21]
1006adef4:     	b.eq	0x1006ae01c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x9b0>
1006adef8:     	ldr	x8, [x20]
1006adefc:     	subs	x8, x8, #0x1
1006adf00:     	str	x8, [x20]
1006adf04:     	b.eq	0x1006ae03c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x9d0>
1006adf08:     	ldr	x8, [x19]
1006adf0c:     	subs	x8, x8, #0x1
1006adf10:     	str	x8, [x19]
1006adf14:     	b.eq	0x1006ae05c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x9f0>
1006adf18:     	ldur	x8, [x29, #-0x60]
1006adf1c:     	ldp	x0, x20, [x22, #0x60]
1006adf20:     	ldr	x19, [x22, #0x70]
1006adf24:     	ldur	q0, [x29, #-0x70]
1006adf28:     	str	q0, [x22, #0x60]
1006adf2c:     	str	x8, [x22, #0x70]
1006adf30:     	cbz	x0, 0x1006adf50 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x8e4>
1006adf34:     	ldr	x8, [x0]
1006adf38:     	subs	x8, x8, #0x1
1006adf3c:     	str	x8, [x0]
1006adf40:     	b.ne	0x1006adf50 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x8e4>
1006adf44:     	ldr	x8, [x0, #0x8]
1006adf48:     	ldr	x8, [x8, #0x30]
1006adf4c:     	blr	x8
1006adf50:     	cbz	x20, 0x1006adf74 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x908>
1006adf54:     	ldr	x8, [x20]
1006adf58:     	subs	x8, x8, #0x1
1006adf5c:     	str	x8, [x20]
1006adf60:     	b.ne	0x1006adf74 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x908>
1006adf64:     	ldr	x8, [x20, #0x8]
1006adf68:     	ldr	x8, [x8, #0x30]
1006adf6c:     	mov	x0, x20
1006adf70:     	blr	x8
1006adf74:     	cbz	x19, 0x1006adf98 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x92c>
1006adf78:     	ldr	x8, [x19]
1006adf7c:     	subs	x8, x8, #0x1
1006adf80:     	str	x8, [x19]
1006adf84:     	b.ne	0x1006adf98 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x92c>
1006adf88:     	ldr	x8, [x19, #0x8]
1006adf8c:     	ldr	x8, [x8, #0x30]
1006adf90:     	mov	x0, x19
1006adf94:     	blr	x8
1006adf98:     	mov	x0, #0x0                ; =0
1006adf9c:     	ldp	x29, x30, [sp, #0xf0]
1006adfa0:     	ldp	x20, x19, [sp, #0xe0]
1006adfa4:     	ldp	x22, x21, [sp, #0xd0]
1006adfa8:     	ldp	x24, x23, [sp, #0xc0]
1006adfac:     	ldp	x26, x25, [sp, #0xb0]
1006adfb0:     	ldp	x28, x27, [sp, #0xa0]
1006adfb4:     	add	sp, sp, #0x100
1006adfb8:     	ret
1006adfbc:     	ldr	x8, [x0, #0x8]
1006adfc0:     	ldr	x8, [x8, #0x30]
1006adfc4:     	blr	x8
1006adfc8:     	ldr	x8, [x24]
1006adfcc:     	subs	x8, x8, #0x1
1006adfd0:     	str	x8, [x24]
1006adfd4:     	b.ne	0x1006aded4 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x868>
1006adfd8:     	ldr	x8, [x24, #0x8]
1006adfdc:     	ldr	x8, [x8, #0x30]
1006adfe0:     	mov	x0, x24
1006adfe4:     	blr	x8
1006adfe8:     	str	xzr, [x24, #0x88]
1006adfec:     	ldr	x8, [x23]
1006adff0:     	subs	x8, x8, #0x1
1006adff4:     	str	x8, [x23]
1006adff8:     	b.ne	0x1006adee8 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x87c>
1006adffc:     	ldr	x8, [x23, #0x8]
1006ae000:     	ldr	x8, [x8, #0x30]
1006ae004:     	mov	x0, x23
1006ae008:     	blr	x8
1006ae00c:     	ldr	x8, [x21]
1006ae010:     	subs	x8, x8, #0x1
1006ae014:     	str	x8, [x21]
1006ae018:     	b.ne	0x1006adef8 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x88c>
1006ae01c:     	ldr	x8, [x21, #0x8]
1006ae020:     	ldr	x8, [x8, #0x30]
1006ae024:     	mov	x0, x21
1006ae028:     	blr	x8
1006ae02c:     	ldr	x8, [x20]
1006ae030:     	subs	x8, x8, #0x1
1006ae034:     	str	x8, [x20]
1006ae038:     	b.ne	0x1006adf08 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x89c>
1006ae03c:     	ldr	x8, [x20, #0x8]
1006ae040:     	ldr	x8, [x8, #0x30]
1006ae044:     	mov	x0, x20
1006ae048:     	blr	x8
1006ae04c:     	ldr	x8, [x19]
1006ae050:     	subs	x8, x8, #0x1
1006ae054:     	str	x8, [x19]
1006ae058:     	b.ne	0x1006adf18 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x8ac>
1006ae05c:     	ldr	x8, [x19, #0x8]
1006ae060:     	ldr	x8, [x8, #0x30]
1006ae064:     	mov	x0, x19
1006ae068:     	blr	x8
1006ae06c:     	b	0x1006adf18 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x8ac>
1006ae070:     	ldr	x8, [x23, #0x8]
1006ae074:     	ldr	x8, [x8, #0x30]
1006ae078:     	mov	x0, x23
1006ae07c:     	blr	x8
1006ae080:     	ldr	x8, [x21]
1006ae084:     	subs	x8, x8, #0x1
1006ae088:     	str	x8, [x21]
1006ae08c:     	b.ne	0x1006add20 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x6b4>
1006ae090:     	ldr	x8, [x21, #0x8]
1006ae094:     	ldr	x8, [x8, #0x30]
1006ae098:     	mov	x0, x21
1006ae09c:     	blr	x8
1006ae0a0:     	ldr	x8, [x20]
1006ae0a4:     	subs	x8, x8, #0x1
1006ae0a8:     	str	x8, [x20]
1006ae0ac:     	b.ne	0x1006add30 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x6c4>
1006ae0b0:     	ldr	x8, [x20, #0x8]
1006ae0b4:     	ldr	x8, [x8, #0x30]
1006ae0b8:     	mov	x0, x20
1006ae0bc:     	blr	x8
1006ae0c0:     	ldr	x8, [x19]
1006ae0c4:     	subs	x8, x8, #0x1
1006ae0c8:     	str	x8, [x19]
1006ae0cc:     	b.ne	0x1006add40 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x6d4>
1006ae0d0:     	ldr	x8, [x19, #0x8]
1006ae0d4:     	ldr	x8, [x8, #0x30]
1006ae0d8:     	mov	x0, x19
1006ae0dc:     	blr	x8
1006ae0e0:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ae0e4:     	ldr	x0, [x0, #0x388]
1006ae0e8:     	b	0x1006adf9c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x930>
1006ae0ec:     	sub	x1, x29, #0x70
1006ae0f0:     	add	x2, sp, #0x60
1006ae0f4:     	mov	x0, x22
1006ae0f8:     	bl	0x102495354 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__.cold.3>
1006ae0fc:     	ldr	x26, [sp, #0x60]
1006ae100:     	b	0x1006adb48 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x4dc>
1006ae104:     	sub	x1, x29, #0x70
1006ae108:     	add	x2, sp, #0x60
1006ae10c:     	mov	x0, x22
1006ae110:     	bl	0x1024952d8 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__.cold.2>
1006ae114:     	ldr	x26, [sp, #0x60]
1006ae118:     	b	0x1006adb48 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x4dc>
1006ae11c:     	sub	x1, x29, #0x70
1006ae120:     	bl	0x10249526c <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__.cold.1>
1006ae124:     	b	0x1006adb48 <_impl_backend$services$canvas_collaboration$document_errors$$$function__1___init__+0x4dc>

