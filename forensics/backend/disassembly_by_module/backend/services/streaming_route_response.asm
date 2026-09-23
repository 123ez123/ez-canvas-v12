; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.streaming_route_response
; NOT original source code.

0000000100e6084c <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response>:
100e6084c:     	sub	sp, sp, #0xb0
100e60850:     	stp	x28, x27, [sp, #0x50]
100e60854:     	stp	x26, x25, [sp, #0x60]
100e60858:     	stp	x24, x23, [sp, #0x70]
100e6085c:     	stp	x22, x21, [sp, #0x80]
100e60860:     	stp	x20, x19, [sp, #0x90]
100e60864:     	stp	x29, x30, [sp, #0xa0]
100e60868:     	add	x29, sp, #0xa0
100e6086c:     	mov	x19, x2
100e60870:     	mov	x22, x0
100e60874:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e60878:     	ldr	x8, [x8, #0x10]
100e6087c:     	ldr	x8, [x8]
100e60880:     	str	x8, [sp, #0x48]
100e60884:     	ldr	x0, [x2]
100e60888:     	bl	0x102408a88 <_Nuitka_Cell_New1>
100e6088c:     	mov	x21, x0
100e60890:     	ldr	x0, [x19, #0x8]
100e60894:     	bl	0x102408a88 <_Nuitka_Cell_New1>
100e60898:     	mov	x20, x0
100e6089c:     	ldr	x8, [x21]
100e608a0:     	add	x8, x8, #0x1
100e608a4:     	str	x8, [x21]
100e608a8:     	stp	x21, x0, [sp, #0x38]
100e608ac:     	ldr	x8, [x0]
100e608b0:     	add	x8, x8, #0x1
100e608b4:     	adrp	x23, 0x102624000 <_mod_consts+0x998>
100e608b8:     	add	x23, x23, #0x818
100e608bc:     	str	x8, [x0]
100e608c0:     	ldp	x1, x2, [x23, #0x38]
100e608c4:     	ldr	x3, [x23]
100e608c8:     	adrp	x24, 0x1025d1000 <_global_constants+0x88>
100e608cc:     	ldr	x7, [x24, #0xe00]
100e608d0:     	mov	w8, #0x2                ; =2
100e608d4:     	stp	x8, xzr, [sp, #0x10]
100e608d8:     	add	x8, sp, #0x38
100e608dc:     	stp	xzr, x8, [sp]
100e608e0:     	adrp	x0, 0x100e61000 <_CHECK_IF_TRUE+0xb8>
100e608e4:     	add	x0, x0, #0x8
100e608e8:     	mov	x4, #0x0                ; =0
100e608ec:     	mov	x5, #0x0                ; =0
100e608f0:     	mov	x6, #0x0                ; =0
100e608f4:     	bl	0x102401f44 <_Nuitka_Function_New>
100e608f8:     	mov	x19, x0
100e608fc:     	ldr	x23, [x23, #0x18]
100e60900:     	cbz	x23, 0x100e60940 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0xf4>
100e60904:     	ldr	x8, [x23]
100e60908:     	cmp	x8, #0x2
100e6090c:     	b.lt	0x100e6091c <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0xd0>
100e60910:     	sub	x8, x8, #0x1
100e60914:     	str	x8, [x23]
100e60918:     	b	0x100e60940 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0xf4>
100e6091c:     	ldr	x9, [x23, #0x10]
100e60920:     	cbz	x9, 0x100e60964 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x118>
100e60924:     	subs	x8, x8, #0x1
100e60928:     	str	x8, [x23]
100e6092c:     	b.ne	0x100e60940 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0xf4>
100e60930:     	ldr	x8, [x23, #0x8]
100e60934:     	ldr	x8, [x8, #0x30]
100e60938:     	mov	x0, x23
100e6093c:     	blr	x8
100e60940:     	adrp	x25, 0x102624000 <_mod_consts+0x998>
100e60944:     	add	x25, x25, #0x820
100e60948:     	ldr	x1, [x25]
100e6094c:     	ldr	x2, [x24, #0xe00]
100e60950:     	mov	x0, x22
100e60954:     	mov	w3, #0x18               ; =24
100e60958:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e6095c:     	mov	x23, x0
100e60960:     	str	x0, [x25, #0x10]
100e60964:     	ldr	x9, [x22, #0x38]
100e60968:     	add	x10, x23, #0x58
100e6096c:     	ldr	x8, [x9, #0x8]
100e60970:     	str	x8, [x23, #0x88]
100e60974:     	str	x10, [x9, #0x8]
100e60978:     	cbz	x8, 0x100e609c4 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x178>
100e6097c:     	ldrb	w9, [x8, #0x45]
100e60980:     	cmp	w9, #0x1
100e60984:     	b.eq	0x100e609a4 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x158>
100e60988:     	ldr	x9, [x8, #0x38]
100e6098c:     	ldr	x10, [x8, #0x20]
100e60990:     	ldrsw	x11, [x10, #0xa8]
100e60994:     	add	x10, x10, x11, lsl #1
100e60998:     	add	x10, x10, #0xb8
100e6099c:     	cmp	x9, x10
100e609a0:     	b.lo	0x100e609c4 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x178>
100e609a4:     	ldr	x9, [x23, #0x80]
100e609a8:     	cbz	x9, 0x100e609c4 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x178>
100e609ac:     	ldr	x8, [x8, #0x28]
100e609b0:     	str	x8, [x9, #0x10]
100e609b4:     	cbz	x8, 0x100e609c4 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x178>
100e609b8:     	ldr	x9, [x8]
100e609bc:     	add	x9, x9, #0x1
100e609c0:     	str	x9, [x8]
100e609c4:     	str	wzr, [x23, #0x40]
100e609c8:     	ldr	x8, [x23]
100e609cc:     	add	x8, x8, #0x1
100e609d0:     	str	x8, [x23]
100e609d4:     	adrp	x27, 0x102624000 <_mod_consts+0x998>
100e609d8:     	add	x27, x27, #0x860
100e609dc:     	ldp	x25, x26, [x27]
100e609e0:     	mov	w0, #0x4                ; =4
100e609e4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100e609e8:     	mov	x24, x0
100e609ec:     	mov	x1, x25
100e609f0:     	mov	x2, x26
100e609f4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e609f8:     	ldr	x25, [x27, #0x10]
100e609fc:     	ldr	x0, [x20, #0x10]
100e60a00:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e60a04:     	ldr	x8, [x8, #0x3a0]
100e60a08:     	mov	x2, x25
100e60a0c:     	cmp	x0, x8
100e60a10:     	b.eq	0x100e60acc <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x280>
100e60a14:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e60a18:     	ldr	x8, [x8, #0x380]
100e60a1c:     	cmp	x0, x8
100e60a20:     	b.eq	0x100e60aac <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x260>
100e60a24:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e60a28:     	ldr	x8, [x8, #0x388]
100e60a2c:     	cmp	x0, x8
100e60a30:     	b.eq	0x100e60aac <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x260>
100e60a34:     	ldr	x8, [x0, #0x8]
100e60a38:     	ldr	x9, [x8, #0x60]
100e60a3c:     	cbz	x9, 0x100e60a5c <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x210>
100e60a40:     	ldr	x9, [x9, #0x48]
100e60a44:     	cbz	x9, 0x100e60a5c <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x210>
100e60a48:     	blr	x9
100e60a4c:     	sxtw	x0, w0
100e60a50:     	cmp	x0, #0x1
100e60a54:     	b.ge	0x100e60a78 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x22c>
100e60a58:     	b	0x100e60aa8 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x25c>
100e60a5c:     	ldr	x9, [x8, #0x70]
100e60a60:     	cbz	x9, 0x100e60a84 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x238>
100e60a64:     	ldr	x9, [x9]
100e60a68:     	cbz	x9, 0x100e60a84 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x238>
100e60a6c:     	blr	x9
100e60a70:     	cmp	x0, #0x1
100e60a74:     	b.lt	0x100e60aa8 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x25c>
100e60a78:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e60a7c:     	ldr	x2, [x8, #0x870]
100e60a80:     	b	0x100e60acc <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x280>
100e60a84:     	ldr	x8, [x8, #0x68]
100e60a88:     	mov	x2, x25
100e60a8c:     	cbz	x8, 0x100e60acc <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x280>
100e60a90:     	ldr	x8, [x8]
100e60a94:     	mov	x2, x25
100e60a98:     	cbz	x8, 0x100e60acc <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x280>
100e60a9c:     	blr	x8
100e60aa0:     	cmp	x0, #0x1
100e60aa4:     	b.ge	0x100e60a78 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x22c>
100e60aa8:     	cbnz	x0, 0x100e60ac4 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x278>
100e60aac:     	ldr	x1, [x21, #0x10]
100e60ab0:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e60ab4:     	ldr	x2, [x8, #0x878]
100e60ab8:     	mov	x0, x22
100e60abc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e60ac0:     	cbnz	x0, 0x100e60adc <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x290>
100e60ac4:     	mov	w25, #0x15              ; =21
100e60ac8:     	b	0x100e60c34 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x3e8>
100e60acc:     	ldr	x1, [x21, #0x10]
100e60ad0:     	mov	x0, x22
100e60ad4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e60ad8:     	cbz	x0, 0x100e60ac4 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x278>
100e60adc:     	mov	x26, x0
100e60ae0:     	mov	x0, x24
100e60ae4:     	mov	x1, x25
100e60ae8:     	mov	x2, x26
100e60aec:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e60af0:     	ldr	x8, [x26]
100e60af4:     	subs	x8, x8, #0x1
100e60af8:     	str	x8, [x26]
100e60afc:     	b.ne	0x100e60b10 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x2c4>
100e60b00:     	ldr	x8, [x26, #0x8]
100e60b04:     	ldr	x8, [x8, #0x30]
100e60b08:     	mov	x0, x26
100e60b0c:     	blr	x8
100e60b10:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e60b14:     	ldr	x27, [x8, #0x850]
100e60b18:     	mov	w25, #0x16              ; =22
100e60b1c:     	str	w25, [x23, #0x28]
100e60b20:     	mov	x0, x22
100e60b24:     	mov	x1, x19
100e60b28:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e60b2c:     	cbz	x0, 0x100e60c34 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x3e8>
100e60b30:     	mov	x26, x0
100e60b34:     	mov	x0, x24
100e60b38:     	mov	x1, x27
100e60b3c:     	mov	x2, x26
100e60b40:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e60b44:     	ldr	x8, [x26]
100e60b48:     	subs	x8, x8, #0x1
100e60b4c:     	str	x8, [x26]
100e60b50:     	b.ne	0x100e60b64 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x318>
100e60b54:     	ldr	x8, [x26, #0x8]
100e60b58:     	ldr	x8, [x8, #0x30]
100e60b5c:     	mov	x0, x26
100e60b60:     	blr	x8
100e60b64:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e60b68:     	add	x8, x8, #0xf78
100e60b6c:     	ldr	x26, [x8, #0x230]
100e60b70:     	ldr	x1, [x21, #0x10]
100e60b74:     	mov	x0, x22
100e60b78:     	mov	x2, x26
100e60b7c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e60b80:     	cbz	x0, 0x100e60c30 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x3e4>
100e60b84:     	mov	x25, x0
100e60b88:     	mov	x0, x24
100e60b8c:     	mov	x1, x26
100e60b90:     	mov	x2, x25
100e60b94:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e60b98:     	ldr	x8, [x25]
100e60b9c:     	subs	x8, x8, #0x1
100e60ba0:     	str	x8, [x25]
100e60ba4:     	b.ne	0x100e60bb8 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x36c>
100e60ba8:     	ldr	x8, [x25, #0x8]
100e60bac:     	ldr	x8, [x8, #0x30]
100e60bb0:     	mov	x0, x25
100e60bb4:     	blr	x8
100e60bb8:     	ldr	x8, [x22, #0x38]
100e60bbc:     	ldr	x9, [x8, #0x8]
100e60bc0:     	ldp	x22, x9, [x9, #0x28]
100e60bc4:     	str	x9, [x8, #0x8]
100e60bc8:     	mov	w8, #-0x1               ; =-1
100e60bcc:     	str	w8, [x22, #0x40]
100e60bd0:     	ldr	x0, [x22, #0x10]
100e60bd4:     	cbz	x0, 0x100e60bf8 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x3ac>
100e60bd8:     	str	xzr, [x22, #0x10]
100e60bdc:     	ldr	x8, [x0]
100e60be0:     	subs	x8, x8, #0x1
100e60be4:     	str	x8, [x0]
100e60be8:     	b.ne	0x100e60bf8 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x3ac>
100e60bec:     	ldr	x8, [x0, #0x8]
100e60bf0:     	ldr	x8, [x8, #0x30]
100e60bf4:     	blr	x8
100e60bf8:     	ldr	x8, [x22]
100e60bfc:     	subs	x8, x8, #0x1
100e60c00:     	str	x8, [x22]
100e60c04:     	b.eq	0x100e60eec <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x6a0>
100e60c08:     	str	xzr, [x22, #0x88]
100e60c0c:     	ldr	x8, [x21]
100e60c10:     	subs	x8, x8, #0x1
100e60c14:     	str	x8, [x21]
100e60c18:     	b.eq	0x100e60f10 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x6c4>
100e60c1c:     	ldr	x8, [x20]
100e60c20:     	subs	x8, x8, #0x1
100e60c24:     	str	x8, [x20]
100e60c28:     	b.ne	0x100e60e90 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x644>
100e60c2c:     	b	0x100e60f30 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x6e4>
100e60c30:     	mov	w25, #0x17              ; =23
100e60c34:     	ldr	q0, [x22, #0x60]
100e60c38:     	str	q0, [sp, #0x20]
100e60c3c:     	ldr	x26, [x22, #0x70]
100e60c40:     	stp	xzr, xzr, [x22, #0x68]
100e60c44:     	str	xzr, [x22, #0x60]
100e60c48:     	ldr	x8, [x24]
100e60c4c:     	subs	x8, x8, #0x1
100e60c50:     	str	x8, [x24]
100e60c54:     	b.eq	0x100e60c98 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x44c>
100e60c58:     	cbz	x26, 0x100e60cac <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x460>
100e60c5c:     	ldr	x8, [x26, #0x18]
100e60c60:     	cmp	x8, x23
100e60c64:     	b.eq	0x100e60cc0 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x474>
100e60c68:     	mov	x0, x23
100e60c6c:     	mov	x1, x25
100e60c70:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e60c74:     	mov	x24, x0
100e60c78:     	str	x26, [x0, #0x10]
100e60c7c:     	ldr	x8, [x26]
100e60c80:     	cbnz	x8, 0x100e60cc4 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x478>
100e60c84:     	ldr	x8, [x26, #0x8]
100e60c88:     	ldr	x8, [x8, #0x30]
100e60c8c:     	mov	x0, x26
100e60c90:     	blr	x8
100e60c94:     	b	0x100e60cc4 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x478>
100e60c98:     	ldr	x8, [x24, #0x8]
100e60c9c:     	ldr	x8, [x8, #0x30]
100e60ca0:     	mov	x0, x24
100e60ca4:     	blr	x8
100e60ca8:     	cbnz	x26, 0x100e60c5c <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x410>
100e60cac:     	mov	x0, x23
100e60cb0:     	mov	x1, x25
100e60cb4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e60cb8:     	mov	x24, x0
100e60cbc:     	b	0x100e60cc4 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x478>
100e60cc0:     	mov	x24, x26
100e60cc4:     	stp	x20, x19, [sp, #0x8]
100e60cc8:     	str	x21, [sp]
100e60ccc:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100e60cd0:     	add	x1, x1, #0x2b7
100e60cd4:     	mov	x0, x23
100e60cd8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e60cdc:     	adrp	x25, 0x102624000 <_mod_consts+0x998>
100e60ce0:     	ldr	x0, [x25, #0x830]
100e60ce4:     	cmp	x23, x0
100e60ce8:     	b.ne	0x100e60d0c <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x4c0>
100e60cec:     	ldr	x8, [x0]
100e60cf0:     	subs	x8, x8, #0x1
100e60cf4:     	str	x8, [x0]
100e60cf8:     	b.ne	0x100e60d08 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x4bc>
100e60cfc:     	ldr	x8, [x0, #0x8]
100e60d00:     	ldr	x8, [x8, #0x30]
100e60d04:     	blr	x8
100e60d08:     	str	xzr, [x25, #0x830]
100e60d0c:     	ldr	x8, [x22, #0x38]
100e60d10:     	ldr	x9, [x8, #0x8]
100e60d14:     	ldp	x23, x9, [x9, #0x28]
100e60d18:     	str	x9, [x8, #0x8]
100e60d1c:     	mov	w8, #-0x1               ; =-1
100e60d20:     	str	w8, [x23, #0x40]
100e60d24:     	ldr	x0, [x23, #0x10]
100e60d28:     	cbz	x0, 0x100e60d40 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x4f4>
100e60d2c:     	str	xzr, [x23, #0x10]
100e60d30:     	ldr	x8, [x0]
100e60d34:     	subs	x8, x8, #0x1
100e60d38:     	str	x8, [x0]
100e60d3c:     	b.eq	0x100e60da0 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x554>
100e60d40:     	ldr	x8, [x23]
100e60d44:     	subs	x8, x8, #0x1
100e60d48:     	str	x8, [x23]
100e60d4c:     	b.eq	0x100e60dbc <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x570>
100e60d50:     	str	xzr, [x23, #0x88]
100e60d54:     	ldr	x8, [x21]
100e60d58:     	subs	x8, x8, #0x1
100e60d5c:     	str	x8, [x21]
100e60d60:     	b.eq	0x100e60de0 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x594>
100e60d64:     	ldr	x8, [x20]
100e60d68:     	subs	x8, x8, #0x1
100e60d6c:     	str	x8, [x20]
100e60d70:     	b.eq	0x100e60e00 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x5b4>
100e60d74:     	ldr	x8, [x19]
100e60d78:     	subs	x8, x8, #0x1
100e60d7c:     	str	x8, [x19]
100e60d80:     	b.eq	0x100e60e20 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x5d4>
100e60d84:     	ldp	x0, x20, [x22, #0x60]
100e60d88:     	ldr	x19, [x22, #0x70]
100e60d8c:     	ldr	q0, [sp, #0x20]
100e60d90:     	str	q0, [x22, #0x60]
100e60d94:     	str	x24, [x22, #0x70]
100e60d98:     	cbnz	x0, 0x100e60e48 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x5fc>
100e60d9c:     	b	0x100e60e64 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x618>
100e60da0:     	ldr	x8, [x0, #0x8]
100e60da4:     	ldr	x8, [x8, #0x30]
100e60da8:     	blr	x8
100e60dac:     	ldr	x8, [x23]
100e60db0:     	subs	x8, x8, #0x1
100e60db4:     	str	x8, [x23]
100e60db8:     	b.ne	0x100e60d50 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x504>
100e60dbc:     	ldr	x8, [x23, #0x8]
100e60dc0:     	ldr	x8, [x8, #0x30]
100e60dc4:     	mov	x0, x23
100e60dc8:     	blr	x8
100e60dcc:     	str	xzr, [x23, #0x88]
100e60dd0:     	ldr	x8, [x21]
100e60dd4:     	subs	x8, x8, #0x1
100e60dd8:     	str	x8, [x21]
100e60ddc:     	b.ne	0x100e60d64 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x518>
100e60de0:     	ldr	x8, [x21, #0x8]
100e60de4:     	ldr	x8, [x8, #0x30]
100e60de8:     	mov	x0, x21
100e60dec:     	blr	x8
100e60df0:     	ldr	x8, [x20]
100e60df4:     	subs	x8, x8, #0x1
100e60df8:     	str	x8, [x20]
100e60dfc:     	b.ne	0x100e60d74 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x528>
100e60e00:     	ldr	x8, [x20, #0x8]
100e60e04:     	ldr	x8, [x8, #0x30]
100e60e08:     	mov	x0, x20
100e60e0c:     	blr	x8
100e60e10:     	ldr	x8, [x19]
100e60e14:     	subs	x8, x8, #0x1
100e60e18:     	str	x8, [x19]
100e60e1c:     	b.ne	0x100e60d84 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x538>
100e60e20:     	ldr	x8, [x19, #0x8]
100e60e24:     	ldr	x8, [x8, #0x30]
100e60e28:     	mov	x0, x19
100e60e2c:     	blr	x8
100e60e30:     	ldp	x0, x20, [x22, #0x60]
100e60e34:     	ldr	x19, [x22, #0x70]
100e60e38:     	ldr	q0, [sp, #0x20]
100e60e3c:     	str	q0, [x22, #0x60]
100e60e40:     	str	x24, [x22, #0x70]
100e60e44:     	cbz	x0, 0x100e60e64 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x618>
100e60e48:     	ldr	x8, [x0]
100e60e4c:     	subs	x8, x8, #0x1
100e60e50:     	str	x8, [x0]
100e60e54:     	b.ne	0x100e60e64 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x618>
100e60e58:     	ldr	x8, [x0, #0x8]
100e60e5c:     	ldr	x8, [x8, #0x30]
100e60e60:     	blr	x8
100e60e64:     	cbz	x20, 0x100e60e88 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x63c>
100e60e68:     	ldr	x8, [x20]
100e60e6c:     	subs	x8, x8, #0x1
100e60e70:     	str	x8, [x20]
100e60e74:     	b.ne	0x100e60e88 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x63c>
100e60e78:     	ldr	x8, [x20, #0x8]
100e60e7c:     	ldr	x8, [x8, #0x30]
100e60e80:     	mov	x0, x20
100e60e84:     	blr	x8
100e60e88:     	mov	x24, #0x0               ; =0
100e60e8c:     	cbz	x19, 0x100e60eb0 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x664>
100e60e90:     	ldr	x8, [x19]
100e60e94:     	subs	x8, x8, #0x1
100e60e98:     	str	x8, [x19]
100e60e9c:     	b.ne	0x100e60eb0 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x664>
100e60ea0:     	ldr	x8, [x19, #0x8]
100e60ea4:     	ldr	x8, [x8, #0x30]
100e60ea8:     	mov	x0, x19
100e60eac:     	blr	x8
100e60eb0:     	ldr	x8, [sp, #0x48]
100e60eb4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e60eb8:     	ldr	x9, [x9, #0x10]
100e60ebc:     	ldr	x9, [x9]
100e60ec0:     	cmp	x9, x8
100e60ec4:     	b.ne	0x100e60f44 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x6f8>
100e60ec8:     	mov	x0, x24
100e60ecc:     	ldp	x29, x30, [sp, #0xa0]
100e60ed0:     	ldp	x20, x19, [sp, #0x90]
100e60ed4:     	ldp	x22, x21, [sp, #0x80]
100e60ed8:     	ldp	x24, x23, [sp, #0x70]
100e60edc:     	ldp	x26, x25, [sp, #0x60]
100e60ee0:     	ldp	x28, x27, [sp, #0x50]
100e60ee4:     	add	sp, sp, #0xb0
100e60ee8:     	ret
100e60eec:     	ldr	x8, [x22, #0x8]
100e60ef0:     	ldr	x8, [x8, #0x30]
100e60ef4:     	mov	x0, x22
100e60ef8:     	blr	x8
100e60efc:     	str	xzr, [x22, #0x88]
100e60f00:     	ldr	x8, [x21]
100e60f04:     	subs	x8, x8, #0x1
100e60f08:     	str	x8, [x21]
100e60f0c:     	b.ne	0x100e60c1c <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x3d0>
100e60f10:     	ldr	x8, [x21, #0x8]
100e60f14:     	ldr	x8, [x8, #0x30]
100e60f18:     	mov	x0, x21
100e60f1c:     	blr	x8
100e60f20:     	ldr	x8, [x20]
100e60f24:     	subs	x8, x8, #0x1
100e60f28:     	str	x8, [x20]
100e60f2c:     	b.ne	0x100e60e90 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x644>
100e60f30:     	ldr	x8, [x20, #0x8]
100e60f34:     	ldr	x8, [x8, #0x30]
100e60f38:     	mov	x0, x20
100e60f3c:     	blr	x8
100e60f40:     	b	0x100e60e90 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response+0x644>
100e60f44:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100e61008 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response$$$function__1_chunks>:
100e61008:     	sub	sp, sp, #0x30
100e6100c:     	stp	x29, x30, [sp, #0x20]
100e61010:     	add	x29, sp, #0x20
100e61014:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e61018:     	ldr	x8, [x8, #0x10]
100e6101c:     	ldr	x8, [x8]
100e61020:     	stur	x8, [x29, #-0x8]
100e61024:     	ldp	x8, x9, [x1, #0xd8]
100e61028:     	ldr	x10, [x8]
100e6102c:     	add	x10, x10, #0x1
100e61030:     	str	x10, [x8]
100e61034:     	stp	x8, x9, [sp, #0x8]
100e61038:     	ldr	x8, [x9]
100e6103c:     	add	x8, x8, #0x1
100e61040:     	str	x8, [x9]
100e61044:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e61048:     	ldr	x1, [x8, #0xe00]
100e6104c:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e61050:     	add	x8, x8, #0x818
100e61054:     	ldp	x2, x3, [x8, #0x38]
100e61058:     	ldr	x4, [x8]
100e6105c:     	adrp	x0, 0x100e61000 <_CHECK_IF_TRUE+0xb8>
100e61060:     	add	x0, x0, #0x9c
100e61064:     	add	x5, sp, #0x8
100e61068:     	mov	w6, #0x2                ; =2
100e6106c:     	mov	w7, #0x498              ; =1176
100e61070:     	bl	0x102405f44 <_Nuitka_Generator_New>
100e61074:     	ldur	x8, [x29, #-0x8]
100e61078:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e6107c:     	ldr	x9, [x9, #0x10]
100e61080:     	ldr	x9, [x9]
100e61084:     	cmp	x9, x8
100e61088:     	b.ne	0x100e61098 <_impl_backend$services$streaming_route_response$$$function__1_create_event_stream_response$$$function__1_chunks+0x90>
100e6108c:     	ldp	x29, x30, [sp, #0x20]
100e61090:     	add	sp, sp, #0x30
100e61094:     	ret
100e61098:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100e627a8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response>:
100e627a8:     	sub	sp, sp, #0x1d0
100e627ac:     	stp	x28, x27, [sp, #0x170]
100e627b0:     	stp	x26, x25, [sp, #0x180]
100e627b4:     	stp	x24, x23, [sp, #0x190]
100e627b8:     	stp	x22, x21, [sp, #0x1a0]
100e627bc:     	stp	x20, x19, [sp, #0x1b0]
100e627c0:     	stp	x29, x30, [sp, #0x1c0]
100e627c4:     	add	x29, sp, #0x1c0
100e627c8:     	mov	x22, x0
100e627cc:     	ldp	x21, x20, [x2]
100e627d0:     	ldr	x19, [x2, #0x10]
100e627d4:     	stp	xzr, xzr, [x29, #-0x70]
100e627d8:     	stur	xzr, [x29, #-0x60]
100e627dc:     	adrp	x28, 0x102624000 <_mod_consts+0x998>
100e627e0:     	ldr	x23, [x28, #0x840]
100e627e4:     	cbz	x23, 0x100e62824 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x7c>
100e627e8:     	ldr	x8, [x23]
100e627ec:     	cmp	x8, #0x2
100e627f0:     	b.lt	0x100e62800 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x58>
100e627f4:     	sub	x8, x8, #0x1
100e627f8:     	str	x8, [x23]
100e627fc:     	b	0x100e62824 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x7c>
100e62800:     	ldr	x9, [x23, #0x10]
100e62804:     	cbz	x9, 0x100e6284c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xa4>
100e62808:     	subs	x8, x8, #0x1
100e6280c:     	str	x8, [x23]
100e62810:     	b.ne	0x100e62824 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x7c>
100e62814:     	ldr	x8, [x23, #0x8]
100e62818:     	ldr	x8, [x8, #0x30]
100e6281c:     	mov	x0, x23
100e62820:     	blr	x8
100e62824:     	adrp	x24, 0x102624000 <_mod_consts+0x998>
100e62828:     	add	x24, x24, #0x828
100e6282c:     	ldr	x1, [x24]
100e62830:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e62834:     	ldr	x2, [x8, #0xe00]
100e62838:     	mov	x0, x22
100e6283c:     	mov	w3, #0x28               ; =40
100e62840:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e62844:     	mov	x23, x0
100e62848:     	str	x0, [x24, #0x18]
100e6284c:     	ldr	x9, [x22, #0x38]
100e62850:     	add	x10, x23, #0x58
100e62854:     	ldr	x8, [x9, #0x8]
100e62858:     	str	x8, [x23, #0x88]
100e6285c:     	str	x10, [x9, #0x8]
100e62860:     	cbz	x8, 0x100e628ac <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x104>
100e62864:     	ldrb	w9, [x8, #0x45]
100e62868:     	cmp	w9, #0x1
100e6286c:     	b.eq	0x100e6288c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xe4>
100e62870:     	ldr	x9, [x8, #0x38]
100e62874:     	ldr	x10, [x8, #0x20]
100e62878:     	ldrsw	x11, [x10, #0xa8]
100e6287c:     	add	x10, x10, x11, lsl #1
100e62880:     	add	x10, x10, #0xb8
100e62884:     	cmp	x9, x10
100e62888:     	b.lo	0x100e628ac <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x104>
100e6288c:     	ldr	x9, [x23, #0x80]
100e62890:     	cbz	x9, 0x100e628ac <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x104>
100e62894:     	ldr	x8, [x8, #0x28]
100e62898:     	str	x8, [x9, #0x10]
100e6289c:     	cbz	x8, 0x100e628ac <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x104>
100e628a0:     	ldr	x9, [x8]
100e628a4:     	add	x9, x9, #0x1
100e628a8:     	str	x9, [x8]
100e628ac:     	str	wzr, [x23, #0x40]
100e628b0:     	ldr	x8, [x23]
100e628b4:     	add	x8, x8, #0x1
100e628b8:     	str	x8, [x23]
100e628bc:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e628c0:     	ldr	x2, [x8, #0x8e0]
100e628c4:     	mov	x0, x22
100e628c8:     	mov	x1, x21
100e628cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e628d0:     	mov	x24, x0
100e628d4:     	adrp	x25, 0x102624000 <_mod_consts+0x998>
100e628d8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e628dc:     	add	x8, x8, #0xf78
100e628e0:     	cbz	x0, 0x100e62938 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x190>
100e628e4:     	ldr	x2, [x8, #0x160]
100e628e8:     	mov	x0, x22
100e628ec:     	mov	x1, x20
100e628f0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e628f4:     	cbz	x0, 0x100e6295c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1b4>
100e628f8:     	mov	x26, x0
100e628fc:     	mov	x27, x25
100e62900:     	mov	w8, #0x1d               ; =29
100e62904:     	str	w8, [x23, #0x28]
100e62908:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e6290c:     	ldr	x2, [x8, #0x8e8]
100e62910:     	mov	x0, x22
100e62914:     	mov	x1, x26
100e62918:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e6291c:     	mov	x25, x0
100e62920:     	ldr	x8, [x26]
100e62924:     	subs	x8, x8, #0x1
100e62928:     	str	x8, [x26]
100e6292c:     	b.eq	0x100e629a4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1fc>
100e62930:     	cbnz	x25, 0x100e629b8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x210>
100e62934:     	b	0x100e62e20 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x678>
100e62938:     	mov	x26, #0x0               ; =0
100e6293c:     	ldr	q0, [x22, #0x60]
100e62940:     	stur	q0, [x29, #-0x70]
100e62944:     	ldr	x8, [x22, #0x70]
100e62948:     	stur	x8, [x29, #-0x60]
100e6294c:     	stp	xzr, xzr, [x22, #0x68]
100e62950:     	str	xzr, [x22, #0x60]
100e62954:     	mov	w1, #0x1d               ; =29
100e62958:     	b	0x100e62e68 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6c0>
100e6295c:     	ldr	q0, [x22, #0x60]
100e62960:     	stur	q0, [x29, #-0x70]
100e62964:     	ldr	x8, [x22, #0x70]
100e62968:     	stur	x8, [x29, #-0x60]
100e6296c:     	stp	xzr, xzr, [x22, #0x68]
100e62970:     	str	xzr, [x22, #0x60]
100e62974:     	ldr	x8, [x24]
100e62978:     	subs	x8, x8, #0x1
100e6297c:     	str	x8, [x24]
100e62980:     	b.ne	0x100e62994 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ec>
100e62984:     	ldr	x8, [x24, #0x8]
100e62988:     	ldr	x8, [x8, #0x30]
100e6298c:     	mov	x0, x24
100e62990:     	blr	x8
100e62994:     	mov	x26, #0x0               ; =0
100e62998:     	mov	x24, #0x0               ; =0
100e6299c:     	mov	w1, #0x1d               ; =29
100e629a0:     	b	0x100e62e68 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6c0>
100e629a4:     	ldr	x8, [x26, #0x8]
100e629a8:     	ldr	x8, [x8, #0x30]
100e629ac:     	mov	x0, x26
100e629b0:     	blr	x8
100e629b4:     	cbz	x25, 0x100e62e20 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x678>
100e629b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e629bc:     	ldr	x8, [x8, #0x3a0]
100e629c0:     	cmp	x25, x8
100e629c4:     	b.eq	0x100e62a0c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x264>
100e629c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e629cc:     	ldr	x8, [x8, #0x380]
100e629d0:     	cmp	x25, x8
100e629d4:     	b.eq	0x100e62aac <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x304>
100e629d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e629dc:     	ldr	x8, [x8, #0x388]
100e629e0:     	cmp	x25, x8
100e629e4:     	b.eq	0x100e62aac <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x304>
100e629e8:     	ldr	x8, [x25, #0x8]
100e629ec:     	ldr	x9, [x8, #0x60]
100e629f0:     	cbz	x9, 0x100e62a14 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x26c>
100e629f4:     	ldr	x9, [x9, #0x48]
100e629f8:     	cbz	x9, 0x100e62a14 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x26c>
100e629fc:     	mov	x0, x25
100e62a00:     	blr	x9
100e62a04:     	sxtw	x0, w0
100e62a08:     	b	0x100e62a48 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x2a0>
100e62a0c:     	mov	x25, x8
100e62a10:     	b	0x100e62ae0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x338>
100e62a14:     	ldr	x9, [x8, #0x70]
100e62a18:     	cbz	x9, 0x100e62a30 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x288>
100e62a1c:     	ldr	x9, [x9]
100e62a20:     	cbz	x9, 0x100e62a30 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x288>
100e62a24:     	mov	x0, x25
100e62a28:     	blr	x9
100e62a2c:     	b	0x100e62a48 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x2a0>
100e62a30:     	ldr	x8, [x8, #0x68]
100e62a34:     	cbz	x8, 0x100e62ae0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x338>
100e62a38:     	ldr	x8, [x8]
100e62a3c:     	cbz	x8, 0x100e62ae0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x338>
100e62a40:     	mov	x0, x25
100e62a44:     	blr	x8
100e62a48:     	cmp	x0, #0x0
100e62a4c:     	b.gt	0x100e62ae0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x338>
100e62a50:     	cbz	x0, 0x100e62aac <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x304>
100e62a54:     	ldr	q0, [x22, #0x60]
100e62a58:     	stur	q0, [x29, #-0x70]
100e62a5c:     	ldr	x8, [x22, #0x70]
100e62a60:     	stur	x8, [x29, #-0x60]
100e62a64:     	stp	xzr, xzr, [x22, #0x68]
100e62a68:     	str	xzr, [x22, #0x60]
100e62a6c:     	ldr	x8, [x24]
100e62a70:     	subs	x8, x8, #0x1
100e62a74:     	str	x8, [x24]
100e62a78:     	b.ne	0x100e62a8c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x2e4>
100e62a7c:     	ldr	x8, [x24, #0x8]
100e62a80:     	ldr	x8, [x8, #0x30]
100e62a84:     	mov	x0, x24
100e62a88:     	blr	x8
100e62a8c:     	ldr	x8, [x25]
100e62a90:     	subs	x8, x8, #0x1
100e62a94:     	str	x8, [x25]
100e62a98:     	b.ne	0x100e62e58 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6b0>
100e62a9c:     	ldr	x8, [x25, #0x8]
100e62aa0:     	ldr	x8, [x8, #0x30]
100e62aa4:     	mov	x0, x25
100e62aa8:     	b	0x100e62e54 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6ac>
100e62aac:     	ldr	x8, [x25]
100e62ab0:     	subs	x8, x8, #0x1
100e62ab4:     	str	x8, [x25]
100e62ab8:     	b.ne	0x100e62acc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x324>
100e62abc:     	ldr	x8, [x25, #0x8]
100e62ac0:     	ldr	x8, [x8, #0x30]
100e62ac4:     	mov	x0, x25
100e62ac8:     	blr	x8
100e62acc:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e62ad0:     	ldr	x25, [x8, #0x8f0]
100e62ad4:     	ldr	x8, [x25]
100e62ad8:     	add	x8, x8, #0x1
100e62adc:     	str	x8, [x25]
100e62ae0:     	mov	x0, x25
100e62ae4:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100e62ae8:     	mov	x26, x0
100e62aec:     	ldr	x8, [x25]
100e62af0:     	subs	x8, x8, #0x1
100e62af4:     	str	x8, [x25]
100e62af8:     	b.eq	0x100e62e0c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x664>
100e62afc:     	cbz	x26, 0x100e62e20 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x678>
100e62b00:     	mov	w8, #0x1d               ; =29
100e62b04:     	str	w8, [x23, #0x28]
100e62b08:     	mov	x0, x22
100e62b0c:     	mov	x1, x24
100e62b10:     	mov	x2, x26
100e62b14:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e62b18:     	mov	x25, x0
100e62b1c:     	ldr	x8, [x24]
100e62b20:     	subs	x8, x8, #0x1
100e62b24:     	str	x8, [x24]
100e62b28:     	b.eq	0x100e637d0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1028>
100e62b2c:     	ldr	x8, [x26]
100e62b30:     	subs	x8, x8, #0x1
100e62b34:     	str	x8, [x26]
100e62b38:     	b.eq	0x100e637f0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1048>
100e62b3c:     	cbz	x25, 0x100e63804 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x105c>
100e62b40:     	ldr	x8, [x25]
100e62b44:     	subs	x8, x8, #0x1
100e62b48:     	str	x8, [x25]
100e62b4c:     	b.ne	0x100e62b60 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x3b8>
100e62b50:     	ldr	x8, [x25, #0x8]
100e62b54:     	ldr	x8, [x8, #0x30]
100e62b58:     	mov	x0, x25
100e62b5c:     	blr	x8
100e62b60:     	mov	w8, #0x1e               ; =30
100e62b64:     	str	w8, [x23, #0x28]
100e62b68:     	adrp	x24, 0x102624000 <_mod_consts+0x998>
100e62b6c:     	add	x24, x24, #0x8f8
100e62b70:     	ldp	x2, x8, [x24]
100e62b74:     	add	x3, x8, #0x18
100e62b78:     	mov	x0, x22
100e62b7c:     	mov	x1, x21
100e62b80:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100e62b84:     	mov	x25, x27
100e62b88:     	cbz	x0, 0x100e6386c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x10c4>
100e62b8c:     	ldr	x8, [x0]
100e62b90:     	subs	x8, x8, #0x1
100e62b94:     	str	x8, [x0]
100e62b98:     	b.ne	0x100e62ba8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x400>
100e62b9c:     	ldr	x8, [x0, #0x8]
100e62ba0:     	ldr	x8, [x8, #0x30]
100e62ba4:     	blr	x8
100e62ba8:     	mov	w8, #0x1f               ; =31
100e62bac:     	str	w8, [x23, #0x28]
100e62bb0:     	ldr	x2, [x24]
100e62bb4:     	ldr	x8, [x24, #0x10]
100e62bb8:     	add	x3, x8, #0x18
100e62bbc:     	mov	x0, x22
100e62bc0:     	mov	x1, x21
100e62bc4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100e62bc8:     	cbz	x0, 0x100e638b4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x110c>
100e62bcc:     	ldr	x8, [x0]
100e62bd0:     	subs	x8, x8, #0x1
100e62bd4:     	str	x8, [x0]
100e62bd8:     	b.ne	0x100e62be8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x440>
100e62bdc:     	ldr	x8, [x0, #0x8]
100e62be0:     	ldr	x8, [x8, #0x30]
100e62be4:     	blr	x8
100e62be8:     	mov	w8, #0x20               ; =32
100e62bec:     	str	w8, [x23, #0x28]
100e62bf0:     	ldr	x2, [x24]
100e62bf4:     	ldr	x8, [x24, #0x18]
100e62bf8:     	add	x3, x8, #0x18
100e62bfc:     	mov	x0, x22
100e62c00:     	mov	x1, x21
100e62c04:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100e62c08:     	cbz	x0, 0x100e638dc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1134>
100e62c0c:     	ldr	x8, [x0]
100e62c10:     	subs	x8, x8, #0x1
100e62c14:     	str	x8, [x0]
100e62c18:     	b.ne	0x100e62c28 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x480>
100e62c1c:     	ldr	x8, [x0, #0x8]
100e62c20:     	ldr	x8, [x8, #0x30]
100e62c24:     	blr	x8
100e62c28:     	mov	w8, #0x21               ; =33
100e62c2c:     	str	w8, [x23, #0x28]
100e62c30:     	ldr	x2, [x24]
100e62c34:     	ldr	x8, [x24, #0x20]
100e62c38:     	add	x3, x8, #0x18
100e62c3c:     	mov	x0, x22
100e62c40:     	mov	x1, x21
100e62c44:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100e62c48:     	cbz	x0, 0x100e63904 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x115c>
100e62c4c:     	ldr	x8, [x0]
100e62c50:     	subs	x8, x8, #0x1
100e62c54:     	str	x8, [x0]
100e62c58:     	b.ne	0x100e62c68 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x4c0>
100e62c5c:     	ldr	x8, [x0, #0x8]
100e62c60:     	ldr	x8, [x8, #0x30]
100e62c64:     	blr	x8
100e62c68:     	mov	w8, #0x22               ; =34
100e62c6c:     	str	w8, [x23, #0x28]
100e62c70:     	mov	x0, x22
100e62c74:     	mov	x1, x19
100e62c78:     	mov	x2, x21
100e62c7c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e62c80:     	cbz	x0, 0x100e6392c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1184>
100e62c84:     	ldr	x8, [x0]
100e62c88:     	subs	x8, x8, #0x1
100e62c8c:     	str	x8, [x0]
100e62c90:     	b.ne	0x100e62ca0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x4f8>
100e62c94:     	ldr	x8, [x0, #0x8]
100e62c98:     	ldr	x8, [x8, #0x30]
100e62c9c:     	blr	x8
100e62ca0:     	mov	w8, #0x23               ; =35
100e62ca4:     	str	w8, [x23, #0x28]
100e62ca8:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e62cac:     	ldr	x2, [x8, #0x920]
100e62cb0:     	mov	x0, x22
100e62cb4:     	mov	x1, x21
100e62cb8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e62cbc:     	cbz	x0, 0x100e63954 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x11ac>
100e62cc0:     	ldr	x8, [x0]
100e62cc4:     	subs	x8, x8, #0x1
100e62cc8:     	str	x8, [x0]
100e62ccc:     	b.ne	0x100e62cdc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x534>
100e62cd0:     	ldr	x8, [x0, #0x8]
100e62cd4:     	ldr	x8, [x8, #0x30]
100e62cd8:     	blr	x8
100e62cdc:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e62ce0:     	ldr	x2, [x8, #0x928]
100e62ce4:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e62ce8:     	ldr	x3, [x3, #0x3a0]
100e62cec:     	mov	x0, x22
100e62cf0:     	mov	x1, x21
100e62cf4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e62cf8:     	tbz	w0, #0x0, 0x100e6397c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x11d4>
100e62cfc:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e62d00:     	ldr	x2, [x8, #0x850]
100e62d04:     	mov	x0, x22
100e62d08:     	mov	x1, x20
100e62d0c:     	bl	0x100e6445c <_LOOKUP_SUBSCRIPT>
100e62d10:     	cbnz	x0, 0x100e63d14 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x156c>
100e62d14:     	mov	x24, #0x0               ; =0
100e62d18:     	ldr	q0, [x22, #0x60]
100e62d1c:     	stur	q0, [x29, #-0x70]
100e62d20:     	ldr	x8, [x22, #0x70]
100e62d24:     	stur	x8, [x29, #-0x60]
100e62d28:     	stp	xzr, xzr, [x22, #0x68]
100e62d2c:     	str	xzr, [x22, #0x60]
100e62d30:     	mov	w1, #0x26               ; =38
100e62d34:     	ldur	q0, [x29, #-0x70]
100e62d38:     	stur	q0, [x29, #-0xb0]
100e62d3c:     	ldur	x8, [x29, #-0x60]
100e62d40:     	stur	x8, [x29, #-0xa0]
100e62d44:     	stp	xzr, xzr, [x29, #-0x68]
100e62d48:     	stur	xzr, [x29, #-0x70]
100e62d4c:     	ldr	x26, [x22, #0x140]
100e62d50:     	cbz	x26, 0x100e62d60 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x5b8>
100e62d54:     	ldr	x8, [x26]
100e62d58:     	add	x8, x8, #0x1
100e62d5c:     	str	x8, [x26]
100e62d60:     	ldur	x25, [x29, #-0xa0]
100e62d64:     	mov	x0, x23
100e62d68:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e62d6c:     	cbz	x25, 0x100e62d80 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x5d8>
100e62d70:     	str	x25, [x0, #0x10]
100e62d74:     	ldr	x8, [x25]
100e62d78:     	add	x8, x8, #0x1
100e62d7c:     	str	x8, [x25]
100e62d80:     	ldur	x8, [x29, #-0xa0]
100e62d84:     	cbz	x8, 0x100e62db0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x608>
100e62d88:     	ldr	x9, [x8]
100e62d8c:     	subs	x9, x9, #0x1
100e62d90:     	str	x9, [x8]
100e62d94:     	b.ne	0x100e62db0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x608>
100e62d98:     	ldr	x9, [x8, #0x8]
100e62d9c:     	ldr	x9, [x9, #0x30]
100e62da0:     	mov	x25, x0
100e62da4:     	mov	x0, x8
100e62da8:     	blr	x9
100e62dac:     	mov	x0, x25
100e62db0:     	stur	x0, [x29, #-0xa0]
100e62db4:     	sub	x1, x29, #0xb0
100e62db8:     	mov	x0, x22
100e62dbc:     	bl	0x100e646c4 <_PUBLISH_CURRENT_EXCEPTION>
100e62dc0:     	ldr	x8, [x22, #0x140]
100e62dc4:     	ldr	x1, [x8, #0x8]
100e62dc8:     	mov	x25, x27
100e62dcc:     	ldr	x2, [x27, #0x950]
100e62dd0:     	mov	x0, x22
100e62dd4:     	bl	0x100e64804 <_EXCEPTION_MATCH_BOOL>
100e62dd8:     	cbz	w0, 0x100e639a4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x11fc>
100e62ddc:     	cmn	w0, #0x1
100e62de0:     	b.ne	0x100e63c80 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x14d8>
100e62de4:     	str	x26, [sp, #0x38]
100e62de8:     	mov	x26, #0x0               ; =0
100e62dec:     	ldr	q0, [x22, #0x60]
100e62df0:     	stur	q0, [x29, #-0x70]
100e62df4:     	ldr	x8, [x22, #0x70]
100e62df8:     	stur	x8, [x29, #-0x60]
100e62dfc:     	stp	xzr, xzr, [x22, #0x68]
100e62e00:     	str	xzr, [x22, #0x60]
100e62e04:     	mov	w1, #0x2a               ; =42
100e62e08:     	b	0x100e64278 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ad0>
100e62e0c:     	ldr	x8, [x25, #0x8]
100e62e10:     	ldr	x8, [x8, #0x30]
100e62e14:     	mov	x0, x25
100e62e18:     	blr	x8
100e62e1c:     	cbnz	x26, 0x100e62b00 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x358>
100e62e20:     	ldr	q0, [x22, #0x60]
100e62e24:     	stur	q0, [x29, #-0x70]
100e62e28:     	ldr	x8, [x22, #0x70]
100e62e2c:     	stur	x8, [x29, #-0x60]
100e62e30:     	stp	xzr, xzr, [x22, #0x68]
100e62e34:     	str	xzr, [x22, #0x60]
100e62e38:     	ldr	x8, [x24]
100e62e3c:     	subs	x8, x8, #0x1
100e62e40:     	str	x8, [x24]
100e62e44:     	b.ne	0x100e62e58 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6b0>
100e62e48:     	ldr	x8, [x24, #0x8]
100e62e4c:     	ldr	x8, [x8, #0x30]
100e62e50:     	mov	x0, x24
100e62e54:     	blr	x8
100e62e58:     	mov	x26, #0x0               ; =0
100e62e5c:     	mov	x24, #0x0               ; =0
100e62e60:     	mov	w1, #0x1d               ; =29
100e62e64:     	mov	x25, x27
100e62e68:     	str	x26, [sp, #0x48]
100e62e6c:     	ldur	q0, [x29, #-0x70]
100e62e70:     	str	q0, [sp, #0xd0]
100e62e74:     	ldur	x8, [x29, #-0x60]
100e62e78:     	str	x8, [sp, #0xe0]
100e62e7c:     	stp	xzr, xzr, [x29, #-0x68]
100e62e80:     	stur	xzr, [x29, #-0x70]
100e62e84:     	ldr	x27, [x22, #0x140]
100e62e88:     	cbz	x27, 0x100e62e98 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6f0>
100e62e8c:     	ldr	x8, [x27]
100e62e90:     	add	x8, x8, #0x1
100e62e94:     	str	x8, [x27]
100e62e98:     	ldr	x26, [sp, #0xe0]
100e62e9c:     	cbz	x26, 0x100e62ec8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x720>
100e62ea0:     	cbz	w1, 0x100e62f04 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x75c>
100e62ea4:     	mov	x0, x23
100e62ea8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e62eac:     	str	x26, [x0, #0x10]
100e62eb0:     	ldr	x8, [x26]
100e62eb4:     	add	x8, x8, #0x1
100e62eb8:     	str	x8, [x26]
100e62ebc:     	ldr	x8, [sp, #0xe0]
100e62ec0:     	cbnz	x8, 0x100e62ed8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x730>
100e62ec4:     	b	0x100e62f00 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x758>
100e62ec8:     	mov	x0, x23
100e62ecc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e62ed0:     	ldr	x8, [sp, #0xe0]
100e62ed4:     	cbz	x8, 0x100e62f00 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x758>
100e62ed8:     	ldr	x9, [x8]
100e62edc:     	subs	x9, x9, #0x1
100e62ee0:     	str	x9, [x8]
100e62ee4:     	b.ne	0x100e62f00 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x758>
100e62ee8:     	ldr	x9, [x8, #0x8]
100e62eec:     	ldr	x9, [x9, #0x30]
100e62ef0:     	mov	x26, x0
100e62ef4:     	mov	x0, x8
100e62ef8:     	blr	x9
100e62efc:     	mov	x0, x26
100e62f00:     	str	x0, [sp, #0xe0]
100e62f04:     	add	x1, sp, #0xd0
100e62f08:     	mov	x0, x22
100e62f0c:     	bl	0x100e646c4 <_PUBLISH_CURRENT_EXCEPTION>
100e62f10:     	ldr	x8, [x22, #0x140]
100e62f14:     	ldr	x1, [x8, #0x8]
100e62f18:     	ldr	x2, [x25, #0x950]
100e62f1c:     	mov	x0, x22
100e62f20:     	bl	0x100e64804 <_EXCEPTION_MATCH_BOOL>
100e62f24:     	cbz	w0, 0x100e62f50 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x7a8>
100e62f28:     	cmn	w0, #0x1
100e62f2c:     	b.ne	0x100e63024 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x87c>
100e62f30:     	ldr	q0, [x22, #0x60]
100e62f34:     	stur	q0, [x29, #-0x70]
100e62f38:     	ldr	x8, [x22, #0x70]
100e62f3c:     	stur	x8, [x29, #-0x60]
100e62f40:     	stp	xzr, xzr, [x22, #0x68]
100e62f44:     	str	xzr, [x22, #0x60]
100e62f48:     	mov	w1, #0x30               ; =48
100e62f4c:     	b	0x100e62f80 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x7d8>
100e62f50:     	sub	x1, x29, #0x70
100e62f54:     	mov	x0, x22
100e62f58:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e62f5c:     	tbz	w0, #0x0, 0x100e63d04 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x155c>
100e62f60:     	mov	w1, #0x0                ; =0
100e62f64:     	ldur	x8, [x29, #-0x60]
100e62f68:     	cbz	x8, 0x100e62f80 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x7d8>
100e62f6c:     	ldr	x9, [x8, #0x18]
100e62f70:     	cmp	x9, x23
100e62f74:     	b.ne	0x100e62f80 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x7d8>
100e62f78:     	ldr	w8, [x8, #0x24]
100e62f7c:     	str	w8, [x23, #0x28]
100e62f80:     	ldur	q0, [x29, #-0x70]
100e62f84:     	str	q0, [sp, #0xb0]
100e62f88:     	ldur	x8, [x29, #-0x60]
100e62f8c:     	str	x8, [sp, #0xc0]
100e62f90:     	stp	xzr, xzr, [x29, #-0x68]
100e62f94:     	stur	xzr, [x29, #-0x70]
100e62f98:     	ldr	x0, [x22, #0x140]
100e62f9c:     	str	x27, [x22, #0x140]
100e62fa0:     	cbz	x0, 0x100e62fcc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x824>
100e62fa4:     	ldr	x8, [x0]
100e62fa8:     	subs	x8, x8, #0x1
100e62fac:     	str	x8, [x0]
100e62fb0:     	b.ne	0x100e62fcc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x824>
100e62fb4:     	ldr	x8, [x0, #0x8]
100e62fb8:     	ldr	x8, [x8, #0x30]
100e62fbc:     	mov	x26, x1
100e62fc0:     	blr	x8
100e62fc4:     	mov	x1, x26
100e62fc8:     	ldr	x27, [x22, #0x140]
100e62fcc:     	ldr	q0, [sp, #0xb0]
100e62fd0:     	str	q0, [sp, #0x90]
100e62fd4:     	ldr	x8, [sp, #0xc0]
100e62fd8:     	str	x8, [sp, #0xa0]
100e62fdc:     	stp	xzr, xzr, [x29, #-0x68]
100e62fe0:     	stur	xzr, [x29, #-0x70]
100e62fe4:     	cbz	x27, 0x100e62ff4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x84c>
100e62fe8:     	ldr	x8, [x27]
100e62fec:     	add	x8, x8, #0x1
100e62ff0:     	str	x8, [x27]
100e62ff4:     	ldr	x26, [sp, #0xa0]
100e62ff8:     	cbz	x26, 0x100e6305c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x8b4>
100e62ffc:     	cbz	w1, 0x100e63098 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x8f0>
100e63000:     	mov	x0, x23
100e63004:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e63008:     	str	x26, [x0, #0x10]
100e6300c:     	ldr	x8, [x26]
100e63010:     	add	x8, x8, #0x1
100e63014:     	str	x8, [x26]
100e63018:     	ldr	x8, [sp, #0xa0]
100e6301c:     	cbnz	x8, 0x100e6306c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x8c4>
100e63020:     	b	0x100e63094 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x8ec>
100e63024:     	str	x24, [sp, #0x40]
100e63028:     	ldr	x0, [x22, #0x140]
100e6302c:     	str	x27, [x22, #0x140]
100e63030:     	cbz	x0, 0x100e6320c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xa64>
100e63034:     	ldr	x8, [x0]
100e63038:     	subs	x8, x8, #0x1
100e6303c:     	str	x8, [x0]
100e63040:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e63044:     	add	x24, x24, #0xf78
100e63048:     	b.ne	0x100e63214 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xa6c>
100e6304c:     	ldr	x8, [x0, #0x8]
100e63050:     	ldr	x8, [x8, #0x30]
100e63054:     	blr	x8
100e63058:     	b	0x100e63214 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xa6c>
100e6305c:     	mov	x0, x23
100e63060:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e63064:     	ldr	x8, [sp, #0xa0]
100e63068:     	cbz	x8, 0x100e63094 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x8ec>
100e6306c:     	ldr	x9, [x8]
100e63070:     	subs	x9, x9, #0x1
100e63074:     	str	x9, [x8]
100e63078:     	b.ne	0x100e63094 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x8ec>
100e6307c:     	ldr	x9, [x8, #0x8]
100e63080:     	ldr	x9, [x9, #0x30]
100e63084:     	mov	x26, x0
100e63088:     	mov	x0, x8
100e6308c:     	blr	x9
100e63090:     	mov	x0, x26
100e63094:     	str	x0, [sp, #0xa0]
100e63098:     	add	x1, sp, #0x90
100e6309c:     	mov	x0, x22
100e630a0:     	bl	0x100e646c4 <_PUBLISH_CURRENT_EXCEPTION>
100e630a4:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e630a8:     	ldr	x2, [x8, #0x850]
100e630ac:     	mov	x0, x22
100e630b0:     	mov	x1, x20
100e630b4:     	bl	0x100e6445c <_LOOKUP_SUBSCRIPT>
100e630b8:     	cbz	x0, 0x100e631ec <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xa44>
100e630bc:     	mov	x26, x0
100e630c0:     	mov	w8, #0x33               ; =51
100e630c4:     	str	w8, [x23, #0x28]
100e630c8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e630cc:     	add	x8, x8, #0xf78
100e630d0:     	ldr	x2, [x8, #0x230]
100e630d4:     	mov	x0, x22
100e630d8:     	mov	x1, x26
100e630dc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e630e0:     	ldr	x8, [x26]
100e630e4:     	subs	x8, x8, #0x1
100e630e8:     	str	x8, [x26]
100e630ec:     	b.eq	0x100e631a8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xa00>
100e630f0:     	cbz	x0, 0x100e631ec <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xa44>
100e630f4:     	ldr	x8, [x0]
100e630f8:     	subs	x8, x8, #0x1
100e630fc:     	str	x8, [x0]
100e63100:     	b.ne	0x100e63110 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x968>
100e63104:     	ldr	x8, [x0, #0x8]
100e63108:     	ldr	x8, [x8, #0x30]
100e6310c:     	blr	x8
100e63110:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e63114:     	add	x8, x8, #0xf78
100e63118:     	ldr	x2, [x8, #0x230]
100e6311c:     	mov	x0, x22
100e63120:     	mov	x1, x20
100e63124:     	bl	0x100e6445c <_LOOKUP_SUBSCRIPT>
100e63128:     	cbz	x0, 0x100e63488 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xce0>
100e6312c:     	mov	x26, x0
100e63130:     	mov	w8, #0x34               ; =52
100e63134:     	str	w8, [x23, #0x28]
100e63138:     	mov	x0, x22
100e6313c:     	mov	x1, x26
100e63140:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e63144:     	ldr	x8, [x26]
100e63148:     	subs	x8, x8, #0x1
100e6314c:     	str	x8, [x26]
100e63150:     	b.eq	0x100e63444 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xc9c>
100e63154:     	cbz	x0, 0x100e63488 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xce0>
100e63158:     	ldr	x8, [x0]
100e6315c:     	subs	x8, x8, #0x1
100e63160:     	str	x8, [x0]
100e63164:     	b.ne	0x100e63174 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x9cc>
100e63168:     	ldr	x8, [x0, #0x8]
100e6316c:     	ldr	x8, [x8, #0x30]
100e63170:     	blr	x8
100e63174:     	sub	x1, x29, #0x70
100e63178:     	mov	x0, x22
100e6317c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e63180:     	tbz	w0, #0x0, 0x100e63fb8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1810>
100e63184:     	mov	w1, #0x0                ; =0
100e63188:     	ldur	x8, [x29, #-0x60]
100e6318c:     	cbz	x8, 0x100e634a4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xcfc>
100e63190:     	ldr	x9, [x8, #0x18]
100e63194:     	cmp	x9, x23
100e63198:     	b.ne	0x100e634a4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xcfc>
100e6319c:     	ldr	w8, [x8, #0x24]
100e631a0:     	str	w8, [x23, #0x28]
100e631a4:     	b	0x100e634a4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xcfc>
100e631a8:     	ldr	x8, [x26, #0x8]
100e631ac:     	ldr	x8, [x8, #0x30]
100e631b0:     	mov	x25, x19
100e631b4:     	mov	x19, x24
100e631b8:     	mov	x24, x20
100e631bc:     	mov	x20, x21
100e631c0:     	mov	x21, x28
100e631c4:     	mov	x28, x0
100e631c8:     	mov	x0, x26
100e631cc:     	blr	x8
100e631d0:     	mov	x0, x28
100e631d4:     	mov	x28, x21
100e631d8:     	mov	x21, x20
100e631dc:     	mov	x20, x24
100e631e0:     	mov	x24, x19
100e631e4:     	mov	x19, x25
100e631e8:     	cbnz	x0, 0x100e630f4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x94c>
100e631ec:     	ldr	q0, [x22, #0x60]
100e631f0:     	stur	q0, [x29, #-0x70]
100e631f4:     	ldr	x8, [x22, #0x70]
100e631f8:     	stur	x8, [x29, #-0x60]
100e631fc:     	stp	xzr, xzr, [x22, #0x68]
100e63200:     	str	xzr, [x22, #0x60]
100e63204:     	mov	w1, #0x33               ; =51
100e63208:     	b	0x100e634a4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xcfc>
100e6320c:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e63210:     	add	x24, x24, #0xf78
100e63214:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e63218:     	ldr	x2, [x8, #0x850]
100e6321c:     	mov	x0, x22
100e63220:     	mov	x1, x20
100e63224:     	bl	0x100e6445c <_LOOKUP_SUBSCRIPT>
100e63228:     	cbz	x0, 0x100e63420 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xc78>
100e6322c:     	mov	x26, x0
100e63230:     	mov	w8, #0x33               ; =51
100e63234:     	str	w8, [x23, #0x28]
100e63238:     	ldr	x2, [x24, #0x230]
100e6323c:     	mov	x0, x22
100e63240:     	mov	x1, x26
100e63244:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e63248:     	ldr	x8, [x26]
100e6324c:     	subs	x8, x8, #0x1
100e63250:     	str	x8, [x26]
100e63254:     	b.eq	0x100e63404 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xc5c>
100e63258:     	cbz	x0, 0x100e63420 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xc78>
100e6325c:     	ldr	x8, [x0]
100e63260:     	subs	x8, x8, #0x1
100e63264:     	str	x8, [x0]
100e63268:     	b.eq	0x100e63828 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1080>
100e6326c:     	ldr	x2, [x24, #0x230]
100e63270:     	mov	x0, x22
100e63274:     	mov	x1, x20
100e63278:     	bl	0x100e6445c <_LOOKUP_SUBSCRIPT>
100e6327c:     	cbz	x0, 0x100e63848 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x10a0>
100e63280:     	mov	x26, x0
100e63284:     	mov	w8, #0x34               ; =52
100e63288:     	str	w8, [x23, #0x28]
100e6328c:     	mov	x0, x22
100e63290:     	mov	x1, x26
100e63294:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e63298:     	ldr	x8, [x26]
100e6329c:     	subs	x8, x8, #0x1
100e632a0:     	str	x8, [x26]
100e632a4:     	ldr	x24, [sp, #0x40]
100e632a8:     	b.ne	0x100e632c4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xb1c>
100e632ac:     	ldr	x8, [x26, #0x8]
100e632b0:     	ldr	x8, [x8, #0x30]
100e632b4:     	mov	x27, x0
100e632b8:     	mov	x0, x26
100e632bc:     	blr	x8
100e632c0:     	mov	x0, x27
100e632c4:     	cbz	x0, 0x100e63894 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x10ec>
100e632c8:     	ldr	x8, [x0]
100e632cc:     	subs	x8, x8, #0x1
100e632d0:     	str	x8, [x0]
100e632d4:     	b.ne	0x100e632e4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xb3c>
100e632d8:     	ldr	x8, [x0, #0x8]
100e632dc:     	ldr	x8, [x8, #0x30]
100e632e0:     	blr	x8
100e632e4:     	ldr	x8, [x22, #0x38]
100e632e8:     	ldr	x9, [x8, #0x8]
100e632ec:     	ldp	x22, x9, [x9, #0x28]
100e632f0:     	str	x9, [x8, #0x8]
100e632f4:     	mov	w8, #-0x1               ; =-1
100e632f8:     	str	w8, [x22, #0x40]
100e632fc:     	ldr	x0, [x22, #0x10]
100e63300:     	ldr	x23, [sp, #0x48]
100e63304:     	cbz	x0, 0x100e63328 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xb80>
100e63308:     	str	xzr, [x22, #0x10]
100e6330c:     	ldr	x8, [x0]
100e63310:     	subs	x8, x8, #0x1
100e63314:     	str	x8, [x0]
100e63318:     	b.ne	0x100e63328 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xb80>
100e6331c:     	ldr	x8, [x0, #0x8]
100e63320:     	ldr	x8, [x8, #0x30]
100e63324:     	blr	x8
100e63328:     	ldr	x8, [x22]
100e6332c:     	subs	x8, x8, #0x1
100e63330:     	str	x8, [x22]
100e63334:     	b.ne	0x100e63348 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xba0>
100e63338:     	ldr	x8, [x22, #0x8]
100e6333c:     	ldr	x8, [x8, #0x30]
100e63340:     	mov	x0, x22
100e63344:     	blr	x8
100e63348:     	str	xzr, [x22, #0x88]
100e6334c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e63350:     	ldr	x8, [x8, #0x388]
100e63354:     	ldr	x9, [x8]
100e63358:     	add	x9, x9, #0x1
100e6335c:     	str	x9, [x8]
100e63360:     	cbz	x24, 0x100e63384 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xbdc>
100e63364:     	ldr	x8, [x24]
100e63368:     	subs	x8, x8, #0x1
100e6336c:     	str	x8, [x24]
100e63370:     	b.ne	0x100e63384 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xbdc>
100e63374:     	ldr	x8, [x24, #0x8]
100e63378:     	ldr	x8, [x8, #0x30]
100e6337c:     	mov	x0, x24
100e63380:     	blr	x8
100e63384:     	cbz	x23, 0x100e633a8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xc00>
100e63388:     	ldr	x8, [x23]
100e6338c:     	subs	x8, x8, #0x1
100e63390:     	str	x8, [x23]
100e63394:     	b.ne	0x100e633a8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xc00>
100e63398:     	ldr	x8, [x23, #0x8]
100e6339c:     	ldr	x8, [x8, #0x30]
100e633a0:     	mov	x0, x23
100e633a4:     	blr	x8
100e633a8:     	ldr	x8, [x21]
100e633ac:     	subs	x8, x8, #0x1
100e633b0:     	str	x8, [x21]
100e633b4:     	b.ne	0x100e633c8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xc20>
100e633b8:     	ldr	x8, [x21, #0x8]
100e633bc:     	ldr	x8, [x8, #0x30]
100e633c0:     	mov	x0, x21
100e633c4:     	blr	x8
100e633c8:     	ldr	x8, [x20]
100e633cc:     	subs	x8, x8, #0x1
100e633d0:     	str	x8, [x20]
100e633d4:     	b.ne	0x100e633e8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xc40>
100e633d8:     	ldr	x8, [x20, #0x8]
100e633dc:     	ldr	x8, [x8, #0x30]
100e633e0:     	mov	x0, x20
100e633e4:     	blr	x8
100e633e8:     	ldr	x8, [x19]
100e633ec:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e633f0:     	ldr	x0, [x0, #0x388]
100e633f4:     	subs	x8, x8, #0x1
100e633f8:     	str	x8, [x19]
100e633fc:     	b.ne	0x100e6373c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xf94>
100e63400:     	b	0x100e63724 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xf7c>
100e63404:     	ldr	x8, [x26, #0x8]
100e63408:     	ldr	x8, [x8, #0x30]
100e6340c:     	mov	x27, x0
100e63410:     	mov	x0, x26
100e63414:     	blr	x8
100e63418:     	mov	x0, x27
100e6341c:     	cbnz	x27, 0x100e6325c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xab4>
100e63420:     	ldr	q0, [x22, #0x60]
100e63424:     	stur	q0, [x29, #-0x70]
100e63428:     	ldr	x26, [x22, #0x70]
100e6342c:     	stur	x26, [x29, #-0x60]
100e63430:     	stp	xzr, xzr, [x22, #0x68]
100e63434:     	str	xzr, [x22, #0x60]
100e63438:     	mov	w1, #0x33               ; =51
100e6343c:     	ldr	x24, [sp, #0x40]
100e63440:     	b	0x100e634fc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xd54>
100e63444:     	ldr	x8, [x26, #0x8]
100e63448:     	ldr	x8, [x8, #0x30]
100e6344c:     	mov	x25, x19
100e63450:     	mov	x19, x24
100e63454:     	mov	x24, x20
100e63458:     	mov	x20, x21
100e6345c:     	mov	x21, x28
100e63460:     	mov	x28, x0
100e63464:     	mov	x0, x26
100e63468:     	blr	x8
100e6346c:     	mov	x0, x28
100e63470:     	mov	x28, x21
100e63474:     	mov	x21, x20
100e63478:     	mov	x20, x24
100e6347c:     	mov	x24, x19
100e63480:     	mov	x19, x25
100e63484:     	cbnz	x0, 0x100e63158 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x9b0>
100e63488:     	ldr	q0, [x22, #0x60]
100e6348c:     	stur	q0, [x29, #-0x70]
100e63490:     	ldr	x8, [x22, #0x70]
100e63494:     	stur	x8, [x29, #-0x60]
100e63498:     	stp	xzr, xzr, [x22, #0x68]
100e6349c:     	str	xzr, [x22, #0x60]
100e634a0:     	mov	w1, #0x34               ; =52
100e634a4:     	ldur	q0, [x29, #-0x70]
100e634a8:     	str	q0, [sp, #0x70]
100e634ac:     	ldur	x8, [x29, #-0x60]
100e634b0:     	str	x8, [sp, #0x80]
100e634b4:     	stp	xzr, xzr, [x29, #-0x68]
100e634b8:     	stur	xzr, [x29, #-0x70]
100e634bc:     	ldr	x0, [x22, #0x140]
100e634c0:     	str	x27, [x22, #0x140]
100e634c4:     	cbz	x0, 0x100e634ec <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xd44>
100e634c8:     	ldr	x8, [x0]
100e634cc:     	subs	x8, x8, #0x1
100e634d0:     	str	x8, [x0]
100e634d4:     	b.ne	0x100e634ec <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xd44>
100e634d8:     	ldr	x8, [x0, #0x8]
100e634dc:     	ldr	x8, [x8, #0x30]
100e634e0:     	mov	x26, x1
100e634e4:     	blr	x8
100e634e8:     	mov	x1, x26
100e634ec:     	ldr	q0, [sp, #0x70]
100e634f0:     	stur	q0, [x29, #-0x70]
100e634f4:     	ldr	x26, [sp, #0x80]
100e634f8:     	stur	x26, [x29, #-0x60]
100e634fc:     	cbz	x26, 0x100e63530 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xd88>
100e63500:     	ldr	x8, [x26, #0x18]
100e63504:     	cmp	x8, x23
100e63508:     	b.eq	0x100e6356c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xdc4>
100e6350c:     	mov	x0, x23
100e63510:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e63514:     	str	x26, [x0, #0x10]
100e63518:     	ldr	x8, [x26]
100e6351c:     	add	x8, x8, #0x1
100e63520:     	str	x8, [x26]
100e63524:     	ldur	x8, [x29, #-0x60]
100e63528:     	cbnz	x8, 0x100e63540 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xd98>
100e6352c:     	b	0x100e63568 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xdc0>
100e63530:     	mov	x0, x23
100e63534:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e63538:     	ldur	x8, [x29, #-0x60]
100e6353c:     	cbz	x8, 0x100e63568 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xdc0>
100e63540:     	ldr	x9, [x8]
100e63544:     	subs	x9, x9, #0x1
100e63548:     	str	x9, [x8]
100e6354c:     	b.ne	0x100e63568 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xdc0>
100e63550:     	ldr	x9, [x8, #0x8]
100e63554:     	ldr	x9, [x9, #0x30]
100e63558:     	mov	x26, x0
100e6355c:     	mov	x0, x8
100e63560:     	blr	x9
100e63564:     	mov	x0, x26
100e63568:     	stur	x0, [x29, #-0x60]
100e6356c:     	ldr	x25, [sp, #0x48]
100e63570:     	stp	x24, x25, [sp, #0x18]
100e63574:     	stp	x20, x19, [sp, #0x8]
100e63578:     	str	x21, [sp]
100e6357c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e63580:     	add	x1, x1, #0xbcc
100e63584:     	mov	x0, x23
100e63588:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e6358c:     	ldr	x0, [x28, #0x840]
100e63590:     	cmp	x23, x0
100e63594:     	b.ne	0x100e635b8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xe10>
100e63598:     	ldr	x8, [x0]
100e6359c:     	subs	x8, x8, #0x1
100e635a0:     	str	x8, [x0]
100e635a4:     	b.ne	0x100e635b4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xe0c>
100e635a8:     	ldr	x8, [x0, #0x8]
100e635ac:     	ldr	x8, [x8, #0x30]
100e635b0:     	blr	x8
100e635b4:     	str	xzr, [x28, #0x840]
100e635b8:     	ldr	x8, [x22, #0x38]
100e635bc:     	ldr	x9, [x8, #0x8]
100e635c0:     	ldp	x23, x9, [x9, #0x28]
100e635c4:     	str	x9, [x8, #0x8]
100e635c8:     	mov	w8, #-0x1               ; =-1
100e635cc:     	str	w8, [x23, #0x40]
100e635d0:     	ldr	x0, [x23, #0x10]
100e635d4:     	cbz	x0, 0x100e635ec <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xe44>
100e635d8:     	str	xzr, [x23, #0x10]
100e635dc:     	ldr	x8, [x0]
100e635e0:     	subs	x8, x8, #0x1
100e635e4:     	str	x8, [x0]
100e635e8:     	b.eq	0x100e637b0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1008>
100e635ec:     	ldr	x8, [x23]
100e635f0:     	subs	x8, x8, #0x1
100e635f4:     	str	x8, [x23]
100e635f8:     	b.ne	0x100e6360c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xe64>
100e635fc:     	ldr	x8, [x23, #0x8]
100e63600:     	ldr	x8, [x8, #0x30]
100e63604:     	mov	x0, x23
100e63608:     	blr	x8
100e6360c:     	str	xzr, [x23, #0x88]
100e63610:     	ldur	q0, [x29, #-0x70]
100e63614:     	str	q0, [sp, #0x50]
100e63618:     	ldur	x8, [x29, #-0x60]
100e6361c:     	str	x8, [sp, #0x60]
100e63620:     	stp	xzr, xzr, [x29, #-0x70]
100e63624:     	stur	xzr, [x29, #-0x60]
100e63628:     	cbz	x24, 0x100e6364c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xea4>
100e6362c:     	ldr	x8, [x24]
100e63630:     	subs	x8, x8, #0x1
100e63634:     	str	x8, [x24]
100e63638:     	b.ne	0x100e6364c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xea4>
100e6363c:     	ldr	x8, [x24, #0x8]
100e63640:     	ldr	x8, [x8, #0x30]
100e63644:     	mov	x0, x24
100e63648:     	blr	x8
100e6364c:     	cbz	x25, 0x100e63670 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xec8>
100e63650:     	ldr	x8, [x25]
100e63654:     	subs	x8, x8, #0x1
100e63658:     	str	x8, [x25]
100e6365c:     	b.ne	0x100e63670 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xec8>
100e63660:     	ldr	x8, [x25, #0x8]
100e63664:     	ldr	x8, [x8, #0x30]
100e63668:     	mov	x0, x25
100e6366c:     	blr	x8
100e63670:     	ldr	q0, [sp, #0x50]
100e63674:     	stur	q0, [x29, #-0x70]
100e63678:     	ldr	x8, [sp, #0x60]
100e6367c:     	stur	x8, [x29, #-0x60]
100e63680:     	ldr	x8, [x21]
100e63684:     	subs	x8, x8, #0x1
100e63688:     	str	x8, [x21]
100e6368c:     	b.eq	0x100e6375c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xfb4>
100e63690:     	ldr	x8, [x20]
100e63694:     	subs	x8, x8, #0x1
100e63698:     	str	x8, [x20]
100e6369c:     	b.eq	0x100e6377c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xfd4>
100e636a0:     	ldr	x8, [x19]
100e636a4:     	subs	x8, x8, #0x1
100e636a8:     	str	x8, [x19]
100e636ac:     	b.eq	0x100e6379c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xff4>
100e636b0:     	ldur	x8, [x29, #-0x60]
100e636b4:     	ldp	x0, x20, [x22, #0x60]
100e636b8:     	ldr	x19, [x22, #0x70]
100e636bc:     	ldur	q0, [x29, #-0x70]
100e636c0:     	str	q0, [x22, #0x60]
100e636c4:     	str	x8, [x22, #0x70]
100e636c8:     	cbz	x0, 0x100e636e8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xf40>
100e636cc:     	ldr	x8, [x0]
100e636d0:     	subs	x8, x8, #0x1
100e636d4:     	str	x8, [x0]
100e636d8:     	b.ne	0x100e636e8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xf40>
100e636dc:     	ldr	x8, [x0, #0x8]
100e636e0:     	ldr	x8, [x8, #0x30]
100e636e4:     	blr	x8
100e636e8:     	cbz	x20, 0x100e6370c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xf64>
100e636ec:     	ldr	x8, [x20]
100e636f0:     	subs	x8, x8, #0x1
100e636f4:     	str	x8, [x20]
100e636f8:     	b.ne	0x100e6370c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xf64>
100e636fc:     	ldr	x8, [x20, #0x8]
100e63700:     	ldr	x8, [x8, #0x30]
100e63704:     	mov	x0, x20
100e63708:     	blr	x8
100e6370c:     	mov	x0, #0x0                ; =0
100e63710:     	cbz	x19, 0x100e6373c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xf94>
100e63714:     	ldr	x8, [x19]
100e63718:     	subs	x8, x8, #0x1
100e6371c:     	str	x8, [x19]
100e63720:     	b.ne	0x100e6373c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xf94>
100e63724:     	ldr	x8, [x19, #0x8]
100e63728:     	ldr	x8, [x8, #0x30]
100e6372c:     	mov	x20, x0
100e63730:     	mov	x0, x19
100e63734:     	blr	x8
100e63738:     	mov	x0, x20
100e6373c:     	ldp	x29, x30, [sp, #0x1c0]
100e63740:     	ldp	x20, x19, [sp, #0x1b0]
100e63744:     	ldp	x22, x21, [sp, #0x1a0]
100e63748:     	ldp	x24, x23, [sp, #0x190]
100e6374c:     	ldp	x26, x25, [sp, #0x180]
100e63750:     	ldp	x28, x27, [sp, #0x170]
100e63754:     	add	sp, sp, #0x1d0
100e63758:     	ret
100e6375c:     	ldr	x8, [x21, #0x8]
100e63760:     	ldr	x8, [x8, #0x30]
100e63764:     	mov	x0, x21
100e63768:     	blr	x8
100e6376c:     	ldr	x8, [x20]
100e63770:     	subs	x8, x8, #0x1
100e63774:     	str	x8, [x20]
100e63778:     	b.ne	0x100e636a0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xef8>
100e6377c:     	ldr	x8, [x20, #0x8]
100e63780:     	ldr	x8, [x8, #0x30]
100e63784:     	mov	x0, x20
100e63788:     	blr	x8
100e6378c:     	ldr	x8, [x19]
100e63790:     	subs	x8, x8, #0x1
100e63794:     	str	x8, [x19]
100e63798:     	b.ne	0x100e636b0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xf08>
100e6379c:     	ldr	x8, [x19, #0x8]
100e637a0:     	ldr	x8, [x8, #0x30]
100e637a4:     	mov	x0, x19
100e637a8:     	blr	x8
100e637ac:     	b	0x100e636b0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xf08>
100e637b0:     	ldr	x8, [x0, #0x8]
100e637b4:     	ldr	x8, [x8, #0x30]
100e637b8:     	blr	x8
100e637bc:     	ldr	x8, [x23]
100e637c0:     	subs	x8, x8, #0x1
100e637c4:     	str	x8, [x23]
100e637c8:     	b.ne	0x100e6360c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xe64>
100e637cc:     	b	0x100e635fc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xe54>
100e637d0:     	ldr	x8, [x24, #0x8]
100e637d4:     	ldr	x8, [x8, #0x30]
100e637d8:     	mov	x0, x24
100e637dc:     	blr	x8
100e637e0:     	ldr	x8, [x26]
100e637e4:     	subs	x8, x8, #0x1
100e637e8:     	str	x8, [x26]
100e637ec:     	b.ne	0x100e62b3c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x394>
100e637f0:     	ldr	x8, [x26, #0x8]
100e637f4:     	ldr	x8, [x8, #0x30]
100e637f8:     	mov	x0, x26
100e637fc:     	blr	x8
100e63800:     	cbnz	x25, 0x100e62b40 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x398>
100e63804:     	mov	x26, #0x0               ; =0
100e63808:     	mov	x24, #0x0               ; =0
100e6380c:     	ldr	q0, [x22, #0x60]
100e63810:     	stur	q0, [x29, #-0x70]
100e63814:     	ldr	x8, [x22, #0x70]
100e63818:     	stur	x8, [x29, #-0x60]
100e6381c:     	stp	xzr, xzr, [x22, #0x68]
100e63820:     	str	xzr, [x22, #0x60]
100e63824:     	b	0x100e62e60 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6b8>
100e63828:     	ldr	x8, [x0, #0x8]
100e6382c:     	ldr	x8, [x8, #0x30]
100e63830:     	blr	x8
100e63834:     	ldr	x2, [x24, #0x230]
100e63838:     	mov	x0, x22
100e6383c:     	mov	x1, x20
100e63840:     	bl	0x100e6445c <_LOOKUP_SUBSCRIPT>
100e63844:     	cbnz	x0, 0x100e63280 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xad8>
100e63848:     	ldr	q0, [x22, #0x60]
100e6384c:     	stur	q0, [x29, #-0x70]
100e63850:     	ldr	x26, [x22, #0x70]
100e63854:     	stur	x26, [x29, #-0x60]
100e63858:     	stp	xzr, xzr, [x22, #0x68]
100e6385c:     	str	xzr, [x22, #0x60]
100e63860:     	mov	w1, #0x34               ; =52
100e63864:     	ldr	x24, [sp, #0x40]
100e63868:     	b	0x100e634fc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xd54>
100e6386c:     	mov	x26, #0x0               ; =0
100e63870:     	mov	x24, #0x0               ; =0
100e63874:     	ldr	q0, [x22, #0x60]
100e63878:     	stur	q0, [x29, #-0x70]
100e6387c:     	ldr	x8, [x22, #0x70]
100e63880:     	stur	x8, [x29, #-0x60]
100e63884:     	stp	xzr, xzr, [x22, #0x68]
100e63888:     	str	xzr, [x22, #0x60]
100e6388c:     	mov	w1, #0x1e               ; =30
100e63890:     	b	0x100e62e68 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6c0>
100e63894:     	ldr	q0, [x22, #0x60]
100e63898:     	stur	q0, [x29, #-0x70]
100e6389c:     	ldr	x26, [x22, #0x70]
100e638a0:     	stur	x26, [x29, #-0x60]
100e638a4:     	stp	xzr, xzr, [x22, #0x68]
100e638a8:     	str	xzr, [x22, #0x60]
100e638ac:     	mov	w1, #0x34               ; =52
100e638b0:     	b	0x100e634fc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xd54>
100e638b4:     	mov	x26, #0x0               ; =0
100e638b8:     	mov	x24, #0x0               ; =0
100e638bc:     	ldr	q0, [x22, #0x60]
100e638c0:     	stur	q0, [x29, #-0x70]
100e638c4:     	ldr	x8, [x22, #0x70]
100e638c8:     	stur	x8, [x29, #-0x60]
100e638cc:     	stp	xzr, xzr, [x22, #0x68]
100e638d0:     	str	xzr, [x22, #0x60]
100e638d4:     	mov	w1, #0x1f               ; =31
100e638d8:     	b	0x100e62e68 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6c0>
100e638dc:     	mov	x26, #0x0               ; =0
100e638e0:     	mov	x24, #0x0               ; =0
100e638e4:     	ldr	q0, [x22, #0x60]
100e638e8:     	stur	q0, [x29, #-0x70]
100e638ec:     	ldr	x8, [x22, #0x70]
100e638f0:     	stur	x8, [x29, #-0x60]
100e638f4:     	stp	xzr, xzr, [x22, #0x68]
100e638f8:     	str	xzr, [x22, #0x60]
100e638fc:     	mov	w1, #0x20               ; =32
100e63900:     	b	0x100e62e68 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6c0>
100e63904:     	mov	x26, #0x0               ; =0
100e63908:     	mov	x24, #0x0               ; =0
100e6390c:     	ldr	q0, [x22, #0x60]
100e63910:     	stur	q0, [x29, #-0x70]
100e63914:     	ldr	x8, [x22, #0x70]
100e63918:     	stur	x8, [x29, #-0x60]
100e6391c:     	stp	xzr, xzr, [x22, #0x68]
100e63920:     	str	xzr, [x22, #0x60]
100e63924:     	mov	w1, #0x21               ; =33
100e63928:     	b	0x100e62e68 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6c0>
100e6392c:     	mov	x26, #0x0               ; =0
100e63930:     	mov	x24, #0x0               ; =0
100e63934:     	ldr	q0, [x22, #0x60]
100e63938:     	stur	q0, [x29, #-0x70]
100e6393c:     	ldr	x8, [x22, #0x70]
100e63940:     	stur	x8, [x29, #-0x60]
100e63944:     	stp	xzr, xzr, [x22, #0x68]
100e63948:     	str	xzr, [x22, #0x60]
100e6394c:     	mov	w1, #0x22               ; =34
100e63950:     	b	0x100e62e68 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6c0>
100e63954:     	mov	x26, #0x0               ; =0
100e63958:     	mov	x24, #0x0               ; =0
100e6395c:     	ldr	q0, [x22, #0x60]
100e63960:     	stur	q0, [x29, #-0x70]
100e63964:     	ldr	x8, [x22, #0x70]
100e63968:     	stur	x8, [x29, #-0x60]
100e6396c:     	stp	xzr, xzr, [x22, #0x68]
100e63970:     	str	xzr, [x22, #0x60]
100e63974:     	mov	w1, #0x23               ; =35
100e63978:     	b	0x100e62e68 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6c0>
100e6397c:     	mov	x26, #0x0               ; =0
100e63980:     	mov	x24, #0x0               ; =0
100e63984:     	ldr	q0, [x22, #0x60]
100e63988:     	stur	q0, [x29, #-0x70]
100e6398c:     	ldr	x8, [x22, #0x70]
100e63990:     	stur	x8, [x29, #-0x60]
100e63994:     	stp	xzr, xzr, [x22, #0x68]
100e63998:     	str	xzr, [x22, #0x60]
100e6399c:     	mov	w1, #0x24               ; =36
100e639a0:     	b	0x100e62e68 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6c0>
100e639a4:     	ldr	x8, [x22, #0x140]
100e639a8:     	ldr	x1, [x8, #0x8]
100e639ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e639b0:     	ldr	x8, [x8, #0xe0]
100e639b4:     	ldr	x2, [x8]
100e639b8:     	mov	x0, x22
100e639bc:     	bl	0x100e64804 <_EXCEPTION_MATCH_BOOL>
100e639c0:     	str	x26, [sp, #0x38]
100e639c4:     	cbz	w0, 0x100e63cb4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x150c>
100e639c8:     	bl	0x100e64928 <_module_var_accessor_backend$services$streaming_route_response$json>
100e639cc:     	cbz	x0, 0x100e64428 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1c80>
100e639d0:     	mov	x25, x0
100e639d4:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e639d8:     	add	x8, x8, #0x960
100e639dc:     	ldr	x1, [x8, #0x8]
100e639e0:     	mov	x0, x22
100e639e4:     	bl	0x10240e5d4 <_DEEP_COPY_DICT>
100e639e8:     	mov	x26, x0
100e639ec:     	mov	w8, #0x2d               ; =45
100e639f0:     	str	w8, [x23, #0x28]
100e639f4:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e639f8:     	add	x8, x8, #0x960
100e639fc:     	ldr	x2, [x8]
100e63a00:     	mov	x0, x22
100e63a04:     	mov	x1, x25
100e63a08:     	mov	x3, x26
100e63a0c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e63a10:     	mov	x9, x0
100e63a14:     	ldr	x8, [x26]
100e63a18:     	subs	x8, x8, #0x1
100e63a1c:     	str	x8, [x26]
100e63a20:     	b.ne	0x100e63a3c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1294>
100e63a24:     	ldr	x8, [x26, #0x8]
100e63a28:     	ldr	x8, [x8, #0x30]
100e63a2c:     	mov	x0, x26
100e63a30:     	mov	x25, x9
100e63a34:     	blr	x8
100e63a38:     	mov	x9, x25
100e63a3c:     	mov	x25, x27
100e63a40:     	mov	x26, x9
100e63a44:     	cbz	x9, 0x100e63ce4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x153c>
100e63a48:     	cbz	x21, 0x100e63f04 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x175c>
100e63a4c:     	str	x26, [sp, #0x48]
100e63a50:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e63a54:     	ldr	x2, [x8, #0x938]
100e63a58:     	mov	x0, x22
100e63a5c:     	mov	x1, x21
100e63a60:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e63a64:     	cbz	x0, 0x100e63f5c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x17b4>
100e63a68:     	mov	x26, x0
100e63a6c:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e63a70:     	ldr	x2, [x8, #0x940]
100e63a74:     	mov	x0, x22
100e63a78:     	mov	x1, x26
100e63a7c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e63a80:     	mov	x28, x0
100e63a84:     	ldr	x8, [x26]
100e63a88:     	subs	x8, x8, #0x1
100e63a8c:     	str	x8, [x26]
100e63a90:     	b.ne	0x100e63aa4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x12fc>
100e63a94:     	ldr	x8, [x26, #0x8]
100e63a98:     	ldr	x8, [x8, #0x30]
100e63a9c:     	mov	x0, x26
100e63aa0:     	blr	x8
100e63aa4:     	str	x28, [sp, #0x30]
100e63aa8:     	cbz	x28, 0x100e63f90 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x17e8>
100e63aac:     	str	x24, [sp, #0x40]
100e63ab0:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e63ab4:     	ldr	x28, [x8, #0x970]
100e63ab8:     	mov	x0, x22
100e63abc:     	mov	w1, #0x3                ; =3
100e63ac0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e63ac4:     	mov	x26, x0
100e63ac8:     	ldr	x8, [x28]
100e63acc:     	add	x8, x8, #0x1
100e63ad0:     	str	x8, [x28]
100e63ad4:     	str	x28, [x0, #0x18]
100e63ad8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e63adc:     	add	x8, x8, #0xf78
100e63ae0:     	ldr	x2, [x8, #0x48]
100e63ae4:     	mov	x0, x22
100e63ae8:     	ldr	x1, [sp, #0x48]
100e63aec:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e63af0:     	cbz	x0, 0x100e64084 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x18dc>
100e63af4:     	str	x0, [x26, #0x20]
100e63af8:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e63afc:     	ldr	x8, [x8, #0x978]
100e63b00:     	ldr	x9, [x8]
100e63b04:     	add	x9, x9, #0x1
100e63b08:     	str	x9, [x8]
100e63b0c:     	str	x8, [x26, #0x28]
100e63b10:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e63b14:     	add	x8, x8, #0xf78
100e63b18:     	ldr	x0, [x8, #0x48]
100e63b1c:     	mov	x1, x26
100e63b20:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e63b24:     	mov	x24, x0
100e63b28:     	ldr	x8, [x26]
100e63b2c:     	subs	x8, x8, #0x1
100e63b30:     	str	x8, [x26]
100e63b34:     	b.ne	0x100e63b48 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x13a0>
100e63b38:     	ldr	x8, [x26, #0x8]
100e63b3c:     	ldr	x8, [x8, #0x30]
100e63b40:     	mov	x0, x26
100e63b44:     	blr	x8
100e63b48:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e63b4c:     	ldr	x2, [x8, #0x980]
100e63b50:     	mov	x0, x22
100e63b54:     	mov	x1, x24
100e63b58:     	bl	0x102409104 <_UNICODE_ENCODE2>
100e63b5c:     	mov	x26, x0
100e63b60:     	ldr	x8, [x24]
100e63b64:     	subs	x8, x8, #0x1
100e63b68:     	str	x8, [x24]
100e63b6c:     	b.ne	0x100e63b80 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x13d8>
100e63b70:     	ldr	x8, [x24, #0x8]
100e63b74:     	ldr	x8, [x8, #0x30]
100e63b78:     	mov	x0, x24
100e63b7c:     	blr	x8
100e63b80:     	cbz	x26, 0x100e64158 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x19b0>
100e63b84:     	mov	w8, #0x2e               ; =46
100e63b88:     	str	w8, [x23, #0x28]
100e63b8c:     	mov	x0, x22
100e63b90:     	ldr	x24, [sp, #0x30]
100e63b94:     	mov	x1, x24
100e63b98:     	mov	x2, x26
100e63b9c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e63ba0:     	mov	x25, x0
100e63ba4:     	ldr	x8, [x24]
100e63ba8:     	subs	x8, x8, #0x1
100e63bac:     	str	x8, [x24]
100e63bb0:     	b.eq	0x100e6421c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1a74>
100e63bb4:     	ldr	x8, [x26]
100e63bb8:     	subs	x8, x8, #0x1
100e63bbc:     	str	x8, [x26]
100e63bc0:     	b.eq	0x100e6423c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1a94>
100e63bc4:     	cbz	x25, 0x100e64250 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1aa8>
100e63bc8:     	ldr	x8, [x25]
100e63bcc:     	subs	x8, x8, #0x1
100e63bd0:     	str	x8, [x25]
100e63bd4:     	b.ne	0x100e63be8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1440>
100e63bd8:     	ldr	x8, [x25, #0x8]
100e63bdc:     	ldr	x8, [x8, #0x30]
100e63be0:     	mov	x0, x25
100e63be4:     	blr	x8
100e63be8:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e63bec:     	ldr	x2, [x8, #0x938]
100e63bf0:     	mov	x0, x22
100e63bf4:     	mov	x1, x21
100e63bf8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e63bfc:     	cbz	x0, 0x100e641fc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1a54>
100e63c00:     	mov	x26, x0
100e63c04:     	mov	w8, #0x2f               ; =47
100e63c08:     	str	w8, [x23, #0x28]
100e63c0c:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e63c10:     	ldr	x2, [x8, #0x948]
100e63c14:     	mov	x0, x22
100e63c18:     	mov	x1, x26
100e63c1c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e63c20:     	mov	x24, x0
100e63c24:     	ldr	x8, [x26]
100e63c28:     	subs	x8, x8, #0x1
100e63c2c:     	str	x8, [x26]
100e63c30:     	b.ne	0x100e63c44 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x149c>
100e63c34:     	ldr	x8, [x26, #0x8]
100e63c38:     	ldr	x8, [x8, #0x30]
100e63c3c:     	mov	x0, x26
100e63c40:     	blr	x8
100e63c44:     	cbz	x24, 0x100e641fc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1a54>
100e63c48:     	ldr	x8, [x24]
100e63c4c:     	subs	x8, x8, #0x1
100e63c50:     	str	x8, [x24]
100e63c54:     	b.ne	0x100e63c68 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x14c0>
100e63c58:     	ldr	x8, [x24, #0x8]
100e63c5c:     	ldr	x8, [x8, #0x30]
100e63c60:     	mov	x0, x24
100e63c64:     	blr	x8
100e63c68:     	adrp	x28, 0x102624000 <_mod_consts+0x998>
100e63c6c:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e63c70:     	add	x24, x24, #0xf78
100e63c74:     	ldr	x9, [sp, #0x48]
100e63c78:     	ldr	x26, [sp, #0x38]
100e63c7c:     	b	0x100e63c90 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x14e8>
100e63c80:     	str	x24, [sp, #0x40]
100e63c84:     	mov	x9, #0x0                ; =0
100e63c88:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e63c8c:     	add	x24, x24, #0xf78
100e63c90:     	ldr	x0, [x22, #0x140]
100e63c94:     	str	x26, [x22, #0x140]
100e63c98:     	str	x9, [sp, #0x48]
100e63c9c:     	cbz	x0, 0x100e63214 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xa6c>
100e63ca0:     	ldr	x8, [x0]
100e63ca4:     	subs	x8, x8, #0x1
100e63ca8:     	str	x8, [x0]
100e63cac:     	b.ne	0x100e63214 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xa6c>
100e63cb0:     	b	0x100e6304c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x8a4>
100e63cb4:     	sub	x1, x29, #0x70
100e63cb8:     	mov	x0, x22
100e63cbc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e63cc0:     	tbz	w0, #0x0, 0x100e6444c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ca4>
100e63cc4:     	mov	w1, #0x0                ; =0
100e63cc8:     	ldur	x8, [x29, #-0x60]
100e63ccc:     	cbz	x8, 0x100e63cdc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1534>
100e63cd0:     	ldr	x9, [x8, #0x18]
100e63cd4:     	cmp	x9, x23
100e63cd8:     	b.eq	0x100e63f80 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x17d8>
100e63cdc:     	mov	x26, #0x0               ; =0
100e63ce0:     	b	0x100e64278 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ad0>
100e63ce4:     	ldr	q0, [x22, #0x60]
100e63ce8:     	stur	q0, [x29, #-0x70]
100e63cec:     	ldr	x8, [x22, #0x70]
100e63cf0:     	stur	x8, [x29, #-0x60]
100e63cf4:     	stp	xzr, xzr, [x22, #0x68]
100e63cf8:     	str	xzr, [x22, #0x60]
100e63cfc:     	mov	w1, #0x2d               ; =45
100e63d00:     	b	0x100e64278 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ad0>
100e63d04:     	mov	w1, #0x1c               ; =28
100e63d08:     	ldur	x8, [x29, #-0x60]
100e63d0c:     	cbnz	x8, 0x100e62f6c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x7c4>
100e63d10:     	b	0x100e62f80 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x7d8>
100e63d14:     	mov	x24, x0
100e63d18:     	bl	0x1024c3a2c <_MAKE_ITERATOR>
100e63d1c:     	mov	x25, x0
100e63d20:     	ldr	x8, [x24]
100e63d24:     	subs	x8, x8, #0x1
100e63d28:     	str	x8, [x24]
100e63d2c:     	b.ne	0x100e63d40 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1598>
100e63d30:     	ldr	x8, [x24, #0x8]
100e63d34:     	ldr	x8, [x8, #0x30]
100e63d38:     	mov	x0, x24
100e63d3c:     	blr	x8
100e63d40:     	cbz	x25, 0x100e62d14 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x56c>
100e63d44:     	str	x19, [sp, #0x38]
100e63d48:     	cbz	x21, 0x100e63fc8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1820>
100e63d4c:     	mov	x26, #0x0               ; =0
100e63d50:     	adrp	x28, 0x102624000 <_mod_consts+0x998>
100e63d54:     	mov	x19, x28
100e63d58:     	b	0x100e63d68 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x15c0>
100e63d5c:     	mov	x0, x22
100e63d60:     	bl	0x100e62544 <_CONSIDER_THREADING>
100e63d64:     	tbz	w0, #0x0, 0x100e64064 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x18bc>
100e63d68:     	mov	x24, x26
100e63d6c:     	ldr	x8, [x25, #0x8]
100e63d70:     	ldr	x8, [x8, #0xe0]
100e63d74:     	cbz	x8, 0x100e643b0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1c08>
100e63d78:     	mov	x0, x25
100e63d7c:     	blr	x8
100e63d80:     	cbz	x0, 0x100e640e4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x193c>
100e63d84:     	mov	x26, x0
100e63d88:     	cbz	x24, 0x100e63ddc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1634>
100e63d8c:     	ldr	x8, [x24]
100e63d90:     	subs	x8, x8, #0x1
100e63d94:     	str	x8, [x24]
100e63d98:     	b.ne	0x100e63dac <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1604>
100e63d9c:     	ldr	x8, [x24, #0x8]
100e63da0:     	ldr	x8, [x8, #0x30]
100e63da4:     	mov	x0, x24
100e63da8:     	blr	x8
100e63dac:     	ldr	x8, [x26]
100e63db0:     	add	x8, x8, #0x1
100e63db4:     	str	x8, [x26]
100e63db8:     	ldr	x8, [x24]
100e63dbc:     	subs	x8, x8, #0x1
100e63dc0:     	str	x8, [x24]
100e63dc4:     	b.ne	0x100e63de8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1640>
100e63dc8:     	ldr	x8, [x24, #0x8]
100e63dcc:     	ldr	x8, [x8, #0x30]
100e63dd0:     	mov	x0, x24
100e63dd4:     	blr	x8
100e63dd8:     	b	0x100e63de8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1640>
100e63ddc:     	ldr	x8, [x26]
100e63de0:     	add	x8, x8, #0x1
100e63de4:     	str	x8, [x26]
100e63de8:     	mov	x0, x26
100e63dec:     	bl	0x100e60f48 <_CHECK_IF_TRUE>
100e63df0:     	cbz	w0, 0x100e63d5c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x15b4>
100e63df4:     	cmn	w0, #0x1
100e63df8:     	b.eq	0x100e641a0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x19f8>
100e63dfc:     	ldr	x2, [x28, #0x938]
100e63e00:     	mov	x0, x22
100e63e04:     	mov	x1, x21
100e63e08:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e63e0c:     	cbz	x0, 0x100e641c0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1a18>
100e63e10:     	mov	x24, x0
100e63e14:     	mov	w8, #0x28               ; =40
100e63e18:     	str	w8, [x23, #0x28]
100e63e1c:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e63e20:     	ldr	x2, [x8, #0x940]
100e63e24:     	mov	x0, x22
100e63e28:     	mov	x1, x24
100e63e2c:     	mov	x3, x26
100e63e30:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e63e34:     	ldr	x8, [x24]
100e63e38:     	subs	x8, x8, #0x1
100e63e3c:     	str	x8, [x24]
100e63e40:     	b.ne	0x100e63e60 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x16b8>
100e63e44:     	ldr	x8, [x24, #0x8]
100e63e48:     	ldr	x8, [x8, #0x30]
100e63e4c:     	mov	x28, x0
100e63e50:     	mov	x0, x24
100e63e54:     	blr	x8
100e63e58:     	mov	x0, x28
100e63e5c:     	mov	x28, x19
100e63e60:     	cbz	x0, 0x100e641c0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1a18>
100e63e64:     	ldr	x8, [x0]
100e63e68:     	subs	x8, x8, #0x1
100e63e6c:     	str	x8, [x0]
100e63e70:     	b.ne	0x100e63e80 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x16d8>
100e63e74:     	ldr	x8, [x0, #0x8]
100e63e78:     	ldr	x8, [x8, #0x30]
100e63e7c:     	blr	x8
100e63e80:     	ldr	x2, [x28, #0x938]
100e63e84:     	mov	x0, x22
100e63e88:     	mov	x1, x21
100e63e8c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e63e90:     	cbz	x0, 0x100e641dc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1a34>
100e63e94:     	mov	x24, x0
100e63e98:     	mov	w8, #0x29               ; =41
100e63e9c:     	str	w8, [x23, #0x28]
100e63ea0:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e63ea4:     	ldr	x2, [x8, #0x948]
100e63ea8:     	mov	x0, x22
100e63eac:     	mov	x1, x24
100e63eb0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100e63eb4:     	ldr	x8, [x24]
100e63eb8:     	subs	x8, x8, #0x1
100e63ebc:     	str	x8, [x24]
100e63ec0:     	b.ne	0x100e63ee0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1738>
100e63ec4:     	ldr	x8, [x24, #0x8]
100e63ec8:     	ldr	x8, [x8, #0x30]
100e63ecc:     	mov	x28, x0
100e63ed0:     	mov	x0, x24
100e63ed4:     	blr	x8
100e63ed8:     	mov	x0, x28
100e63edc:     	mov	x28, x19
100e63ee0:     	cbz	x0, 0x100e641dc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1a34>
100e63ee4:     	ldr	x8, [x0]
100e63ee8:     	subs	x8, x8, #0x1
100e63eec:     	str	x8, [x0]
100e63ef0:     	b.ne	0x100e63d5c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x15b4>
100e63ef4:     	ldr	x8, [x0, #0x8]
100e63ef8:     	ldr	x8, [x8, #0x30]
100e63efc:     	blr	x8
100e63f00:     	b	0x100e63d5c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x15b4>
100e63f04:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e63f08:     	ldr	x2, [x8, #0x930]
100e63f0c:     	sub	x1, x29, #0x70
100e63f10:     	mov	x0, x22
100e63f14:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e63f18:     	ldur	x8, [x29, #-0x70]
100e63f1c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e63f20:     	ldr	x9, [x9, #0x388]
100e63f24:     	cmp	x8, x9
100e63f28:     	b.eq	0x100e63f48 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x17a0>
100e63f2c:     	cbz	x8, 0x100e63f48 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x17a0>
100e63f30:     	sub	x8, x29, #0x70
100e63f34:     	sub	x1, x29, #0x70
100e63f38:     	orr	x2, x8, #0x8
100e63f3c:     	add	x3, x8, #0x10
100e63f40:     	mov	x0, x22
100e63f44:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e63f48:     	ldur	x1, [x29, #-0x68]
100e63f4c:     	ldr	x0, [x22, #0x140]
100e63f50:     	bl	0x100e62474 <_CHAIN_EXCEPTION>
100e63f54:     	mov	w1, #0x2e               ; =46
100e63f58:     	b	0x100e64278 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ad0>
100e63f5c:     	ldr	q0, [x22, #0x60]
100e63f60:     	stur	q0, [x29, #-0x70]
100e63f64:     	ldr	x8, [x22, #0x70]
100e63f68:     	stur	x8, [x29, #-0x60]
100e63f6c:     	stp	xzr, xzr, [x22, #0x68]
100e63f70:     	str	xzr, [x22, #0x60]
100e63f74:     	mov	w1, #0x2e               ; =46
100e63f78:     	ldr	x26, [sp, #0x48]
100e63f7c:     	b	0x100e64278 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ad0>
100e63f80:     	mov	x26, #0x0               ; =0
100e63f84:     	ldr	w8, [x8, #0x24]
100e63f88:     	str	w8, [x23, #0x28]
100e63f8c:     	b	0x100e64278 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ad0>
100e63f90:     	ldr	q0, [x22, #0x60]
100e63f94:     	stur	q0, [x29, #-0x70]
100e63f98:     	ldr	x8, [x22, #0x70]
100e63f9c:     	stur	x8, [x29, #-0x60]
100e63fa0:     	stp	xzr, xzr, [x22, #0x68]
100e63fa4:     	str	xzr, [x22, #0x60]
100e63fa8:     	mov	w1, #0x2e               ; =46
100e63fac:     	adrp	x28, 0x102624000 <_mod_consts+0x998>
100e63fb0:     	ldr	x26, [sp, #0x48]
100e63fb4:     	b	0x100e64278 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ad0>
100e63fb8:     	mov	w1, #0x1c               ; =28
100e63fbc:     	ldur	x8, [x29, #-0x60]
100e63fc0:     	cbnz	x8, 0x100e63190 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x9e8>
100e63fc4:     	b	0x100e634a4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xcfc>
100e63fc8:     	mov	x24, #0x0               ; =0
100e63fcc:     	ldr	x8, [x25, #0x8]
100e63fd0:     	ldr	x8, [x8, #0xe0]
100e63fd4:     	cbz	x8, 0x100e643b0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1c08>
100e63fd8:     	mov	x0, x25
100e63fdc:     	blr	x8
100e63fe0:     	cbz	x0, 0x100e640e4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x193c>
100e63fe4:     	mov	x26, x0
100e63fe8:     	cbz	x24, 0x100e6403c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1894>
100e63fec:     	ldr	x8, [x24]
100e63ff0:     	subs	x8, x8, #0x1
100e63ff4:     	str	x8, [x24]
100e63ff8:     	b.ne	0x100e6400c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1864>
100e63ffc:     	ldr	x8, [x24, #0x8]
100e64000:     	ldr	x8, [x8, #0x30]
100e64004:     	mov	x0, x24
100e64008:     	blr	x8
100e6400c:     	ldr	x8, [x26]
100e64010:     	add	x8, x8, #0x1
100e64014:     	str	x8, [x26]
100e64018:     	ldr	x8, [x24]
100e6401c:     	subs	x8, x8, #0x1
100e64020:     	str	x8, [x24]
100e64024:     	b.ne	0x100e64048 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x18a0>
100e64028:     	ldr	x8, [x24, #0x8]
100e6402c:     	ldr	x8, [x8, #0x30]
100e64030:     	mov	x0, x24
100e64034:     	blr	x8
100e64038:     	b	0x100e64048 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x18a0>
100e6403c:     	ldr	x8, [x26]
100e64040:     	add	x8, x8, #0x1
100e64044:     	str	x8, [x26]
100e64048:     	mov	x0, x26
100e6404c:     	bl	0x100e60f48 <_CHECK_IF_TRUE>
100e64050:     	cbnz	w0, 0x100e64198 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x19f0>
100e64054:     	mov	x0, x22
100e64058:     	bl	0x100e62544 <_CONSIDER_THREADING>
100e6405c:     	mov	x24, x26
100e64060:     	tbnz	w0, #0x0, 0x100e63fcc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1824>
100e64064:     	ldr	q0, [x22, #0x60]
100e64068:     	stur	q0, [x29, #-0x70]
100e6406c:     	ldr	x8, [x22, #0x70]
100e64070:     	stur	x8, [x29, #-0x60]
100e64074:     	stp	xzr, xzr, [x22, #0x68]
100e64078:     	str	xzr, [x22, #0x60]
100e6407c:     	mov	w28, #0x26              ; =38
100e64080:     	b	0x100e64334 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1b8c>
100e64084:     	ldr	q0, [x22, #0x60]
100e64088:     	stur	q0, [x29, #-0x70]
100e6408c:     	ldr	x8, [x22, #0x70]
100e64090:     	stur	x8, [x29, #-0x60]
100e64094:     	stp	xzr, xzr, [x22, #0x68]
100e64098:     	str	xzr, [x22, #0x60]
100e6409c:     	ldr	x9, [sp, #0x30]
100e640a0:     	ldr	x8, [x9]
100e640a4:     	subs	x8, x8, #0x1
100e640a8:     	str	x8, [x9]
100e640ac:     	b.ne	0x100e640c0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1918>
100e640b0:     	ldr	x0, [sp, #0x30]
100e640b4:     	ldr	x8, [x0, #0x8]
100e640b8:     	ldr	x8, [x8, #0x30]
100e640bc:     	blr	x8
100e640c0:     	ldr	x8, [x26]
100e640c4:     	subs	x8, x8, #0x1
100e640c8:     	str	x8, [x26]
100e640cc:     	b.ne	0x100e64268 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ac0>
100e640d0:     	ldr	x8, [x26, #0x8]
100e640d4:     	ldr	x8, [x8, #0x30]
100e640d8:     	mov	x0, x26
100e640dc:     	blr	x8
100e640e0:     	b	0x100e64268 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ac0>
100e640e4:     	str	x24, [sp, #0x40]
100e640e8:     	mov	x0, x22
100e640ec:     	bl	0x100e625e0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e640f0:     	tbz	w0, #0x0, 0x100e643d0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1c28>
100e640f4:     	ldr	x8, [sp, #0x40]
100e640f8:     	cbz	x8, 0x100e64120 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1978>
100e640fc:     	ldr	x9, [sp, #0x40]
100e64100:     	ldr	x8, [x9]
100e64104:     	subs	x8, x8, #0x1
100e64108:     	str	x8, [x9]
100e6410c:     	b.ne	0x100e64120 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1978>
100e64110:     	ldr	x0, [sp, #0x40]
100e64114:     	ldr	x8, [x0, #0x8]
100e64118:     	ldr	x8, [x8, #0x30]
100e6411c:     	blr	x8
100e64120:     	ldr	x8, [x25]
100e64124:     	subs	x8, x8, #0x1
100e64128:     	str	x8, [x25]
100e6412c:     	b.ne	0x100e64140 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1998>
100e64130:     	ldr	x8, [x25, #0x8]
100e64134:     	ldr	x8, [x8, #0x30]
100e64138:     	mov	x0, x25
100e6413c:     	blr	x8
100e64140:     	str	xzr, [sp, #0x48]
100e64144:     	adrp	x28, 0x102624000 <_mod_consts+0x998>
100e64148:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e6414c:     	add	x24, x24, #0xf78
100e64150:     	ldr	x19, [sp, #0x38]
100e64154:     	b	0x100e63214 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0xa6c>
100e64158:     	ldr	q0, [x22, #0x60]
100e6415c:     	stur	q0, [x29, #-0x70]
100e64160:     	ldr	x8, [x22, #0x70]
100e64164:     	stur	x8, [x29, #-0x60]
100e64168:     	stp	xzr, xzr, [x22, #0x68]
100e6416c:     	str	xzr, [x22, #0x60]
100e64170:     	ldr	x9, [sp, #0x30]
100e64174:     	ldr	x8, [x9]
100e64178:     	subs	x8, x8, #0x1
100e6417c:     	str	x8, [x9]
100e64180:     	b.ne	0x100e64268 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ac0>
100e64184:     	ldr	x0, [sp, #0x30]
100e64188:     	ldr	x8, [x0, #0x8]
100e6418c:     	ldr	x8, [x8, #0x30]
100e64190:     	blr	x8
100e64194:     	b	0x100e64268 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ac0>
100e64198:     	cmn	w0, #0x1
100e6419c:     	b.ne	0x100e642e0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1b38>
100e641a0:     	ldr	q0, [x22, #0x60]
100e641a4:     	stur	q0, [x29, #-0x70]
100e641a8:     	ldr	x8, [x22, #0x70]
100e641ac:     	stur	x8, [x29, #-0x60]
100e641b0:     	stp	xzr, xzr, [x22, #0x68]
100e641b4:     	str	xzr, [x22, #0x60]
100e641b8:     	mov	w28, #0x27              ; =39
100e641bc:     	b	0x100e64334 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1b8c>
100e641c0:     	ldr	q0, [x22, #0x60]
100e641c4:     	stur	q0, [x29, #-0x70]
100e641c8:     	ldr	x8, [x22, #0x70]
100e641cc:     	stur	x8, [x29, #-0x60]
100e641d0:     	stp	xzr, xzr, [x22, #0x68]
100e641d4:     	str	xzr, [x22, #0x60]
100e641d8:     	b	0x100e64330 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1b88>
100e641dc:     	ldr	q0, [x22, #0x60]
100e641e0:     	stur	q0, [x29, #-0x70]
100e641e4:     	ldr	x8, [x22, #0x70]
100e641e8:     	stur	x8, [x29, #-0x60]
100e641ec:     	stp	xzr, xzr, [x22, #0x68]
100e641f0:     	str	xzr, [x22, #0x60]
100e641f4:     	mov	w28, #0x29              ; =41
100e641f8:     	b	0x100e64334 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1b8c>
100e641fc:     	ldr	q0, [x22, #0x60]
100e64200:     	stur	q0, [x29, #-0x70]
100e64204:     	ldr	x8, [x22, #0x70]
100e64208:     	stur	x8, [x29, #-0x60]
100e6420c:     	stp	xzr, xzr, [x22, #0x68]
100e64210:     	str	xzr, [x22, #0x60]
100e64214:     	mov	w1, #0x2f               ; =47
100e64218:     	b	0x100e6426c <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ac4>
100e6421c:     	ldr	x0, [sp, #0x30]
100e64220:     	ldr	x8, [x0, #0x8]
100e64224:     	ldr	x8, [x8, #0x30]
100e64228:     	blr	x8
100e6422c:     	ldr	x8, [x26]
100e64230:     	subs	x8, x8, #0x1
100e64234:     	str	x8, [x26]
100e64238:     	b.ne	0x100e63bc4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x141c>
100e6423c:     	ldr	x8, [x26, #0x8]
100e64240:     	ldr	x8, [x8, #0x30]
100e64244:     	mov	x0, x26
100e64248:     	blr	x8
100e6424c:     	cbnz	x25, 0x100e63bc8 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1420>
100e64250:     	ldr	q0, [x22, #0x60]
100e64254:     	stur	q0, [x29, #-0x70]
100e64258:     	ldr	x8, [x22, #0x70]
100e6425c:     	stur	x8, [x29, #-0x60]
100e64260:     	stp	xzr, xzr, [x22, #0x68]
100e64264:     	str	xzr, [x22, #0x60]
100e64268:     	mov	w1, #0x2e               ; =46
100e6426c:     	adrp	x28, 0x102624000 <_mod_consts+0x998>
100e64270:     	ldp	x24, x26, [sp, #0x40]
100e64274:     	mov	x25, x27
100e64278:     	ldur	q0, [x29, #-0x70]
100e6427c:     	stur	q0, [x29, #-0xd0]
100e64280:     	ldur	x8, [x29, #-0x60]
100e64284:     	stur	x8, [x29, #-0xc0]
100e64288:     	stp	xzr, xzr, [x29, #-0x68]
100e6428c:     	stur	xzr, [x29, #-0x70]
100e64290:     	ldr	x0, [x22, #0x140]
100e64294:     	ldr	x8, [sp, #0x38]
100e64298:     	str	x8, [x22, #0x140]
100e6429c:     	cbz	x0, 0x100e642cc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1b24>
100e642a0:     	ldr	x8, [x0]
100e642a4:     	subs	x8, x8, #0x1
100e642a8:     	str	x8, [x0]
100e642ac:     	b.ne	0x100e642cc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1b24>
100e642b0:     	ldr	x8, [x0, #0x8]
100e642b4:     	ldr	x8, [x8, #0x30]
100e642b8:     	mov	x27, x26
100e642bc:     	mov	x26, x1
100e642c0:     	blr	x8
100e642c4:     	mov	x1, x26
100e642c8:     	mov	x26, x27
100e642cc:     	ldur	q0, [x29, #-0xd0]
100e642d0:     	stur	q0, [x29, #-0x70]
100e642d4:     	ldur	x8, [x29, #-0xc0]
100e642d8:     	stur	x8, [x29, #-0x60]
100e642dc:     	b	0x100e62e68 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x6c0>
100e642e0:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e642e4:     	ldr	x2, [x8, #0x930]
100e642e8:     	sub	x1, x29, #0x70
100e642ec:     	mov	x0, x22
100e642f0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e642f4:     	ldur	x8, [x29, #-0x70]
100e642f8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e642fc:     	ldr	x9, [x9, #0x388]
100e64300:     	cmp	x8, x9
100e64304:     	b.eq	0x100e64324 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1b7c>
100e64308:     	cbz	x8, 0x100e64324 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1b7c>
100e6430c:     	sub	x8, x29, #0x70
100e64310:     	sub	x1, x29, #0x70
100e64314:     	orr	x2, x8, #0x8
100e64318:     	add	x3, x8, #0x10
100e6431c:     	mov	x0, x22
100e64320:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e64324:     	ldur	x1, [x29, #-0x68]
100e64328:     	ldr	x0, [x22, #0x140]
100e6432c:     	bl	0x100e62474 <_CHAIN_EXCEPTION>
100e64330:     	mov	w28, #0x28              ; =40
100e64334:     	ldur	q0, [x29, #-0x70]
100e64338:     	stur	q0, [x29, #-0x90]
100e6433c:     	ldur	x8, [x29, #-0x60]
100e64340:     	stur	x8, [x29, #-0x80]
100e64344:     	stp	xzr, xzr, [x29, #-0x68]
100e64348:     	stur	xzr, [x29, #-0x70]
100e6434c:     	ldr	x8, [x26]
100e64350:     	subs	x8, x8, #0x1
100e64354:     	mov	x24, x26
100e64358:     	str	x8, [x26]
100e6435c:     	b.ne	0x100e64370 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1bc8>
100e64360:     	mov	x0, x24
100e64364:     	ldr	x8, [x24, #0x8]
100e64368:     	ldr	x8, [x8, #0x30]
100e6436c:     	blr	x8
100e64370:     	ldr	x8, [x25]
100e64374:     	subs	x8, x8, #0x1
100e64378:     	str	x8, [x25]
100e6437c:     	b.ne	0x100e64390 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1be8>
100e64380:     	ldr	x8, [x25, #0x8]
100e64384:     	ldr	x8, [x8, #0x30]
100e64388:     	mov	x0, x25
100e6438c:     	blr	x8
100e64390:     	ldur	q0, [x29, #-0x90]
100e64394:     	stur	q0, [x29, #-0x70]
100e64398:     	ldur	x8, [x29, #-0x80]
100e6439c:     	stur	x8, [x29, #-0x60]
100e643a0:     	mov	x1, x28
100e643a4:     	adrp	x28, 0x102624000 <_mod_consts+0x998>
100e643a8:     	ldr	x19, [sp, #0x38]
100e643ac:     	b	0x100e62d34 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x58c>
100e643b0:     	str	x24, [sp, #0x40]
100e643b4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e643b8:     	add	x0, x0, #0x9c7
100e643bc:     	mov	x1, x25
100e643c0:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e643c4:     	mov	x0, x22
100e643c8:     	bl	0x100e625e0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e643cc:     	tbnz	w0, #0x0, 0x100e640f4 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x194c>
100e643d0:     	ldr	q0, [x22, #0x60]
100e643d4:     	stur	q0, [x29, #-0x70]
100e643d8:     	ldr	x8, [x22, #0x70]
100e643dc:     	stp	xzr, xzr, [x22, #0x68]
100e643e0:     	str	xzr, [x22, #0x60]
100e643e4:     	stur	x8, [x29, #-0x80]
100e643e8:     	ldur	q0, [x29, #-0x70]
100e643ec:     	stur	q0, [x29, #-0x90]
100e643f0:     	stp	xzr, xzr, [x29, #-0x68]
100e643f4:     	stur	xzr, [x29, #-0x70]
100e643f8:     	mov	w28, #0x26              ; =38
100e643fc:     	ldr	x8, [sp, #0x40]
100e64400:     	cbz	x8, 0x100e64420 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1c78>
100e64404:     	ldr	x26, [sp, #0x40]
100e64408:     	ldr	x8, [x26]
100e6440c:     	subs	x8, x8, #0x1
100e64410:     	mov	x24, x26
100e64414:     	str	x8, [x26]
100e64418:     	b.ne	0x100e64370 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1bc8>
100e6441c:     	b	0x100e64360 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1bb8>
100e64420:     	mov	x24, #0x0               ; =0
100e64424:     	b	0x100e64370 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1bc8>
100e64428:     	adrp	x8, 0x102624000 <_mod_consts+0x998>
100e6442c:     	ldr	x2, [x8, #0x958]
100e64430:     	sub	x1, x29, #0x70
100e64434:     	mov	x0, x22
100e64438:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e6443c:     	mov	x26, #0x0               ; =0
100e64440:     	mov	w1, #0x2d               ; =45
100e64444:     	mov	x25, x27
100e64448:     	b	0x100e64278 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1ad0>
100e6444c:     	mov	w1, #0x25               ; =37
100e64450:     	ldur	x8, [x29, #-0x60]
100e64454:     	cbnz	x8, 0x100e63cd0 <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1528>
100e64458:     	b	0x100e63cdc <_impl_backend$services$streaming_route_response$$$function__2_send_event_stream_response+0x1534>

