; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.media_gateway
; NOT original source code.

00000001006f0898 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__>:
1006f0898:     	sub	sp, sp, #0x100
1006f089c:     	stp	x28, x27, [sp, #0xa0]
1006f08a0:     	stp	x26, x25, [sp, #0xb0]
1006f08a4:     	stp	x24, x23, [sp, #0xc0]
1006f08a8:     	stp	x22, x21, [sp, #0xd0]
1006f08ac:     	stp	x20, x19, [sp, #0xe0]
1006f08b0:     	stp	x29, x30, [sp, #0xf0]
1006f08b4:     	add	x29, sp, #0xf0
1006f08b8:     	mov	x22, x0
1006f08bc:     	ldp	x25, x24, [x2]
1006f08c0:     	ldp	x23, x21, [x2, #0x10]
1006f08c4:     	ldp	x20, x8, [x2, #0x20]
1006f08c8:     	str	x8, [sp, #0x38]
1006f08cc:     	stp	xzr, xzr, [x29, #-0x70]
1006f08d0:     	stur	xzr, [x29, #-0x60]
1006f08d4:     	mov	w1, #0x2                ; =2
1006f08d8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006f08dc:     	mov	x19, x0
1006f08e0:     	ldr	x8, [x24]
1006f08e4:     	add	x8, x8, #0x1
1006f08e8:     	str	x8, [x24]
1006f08ec:     	str	x24, [x0, #0x18]
1006f08f0:     	ldr	x8, [x23]
1006f08f4:     	add	x8, x8, #0x1
1006f08f8:     	str	x8, [x23]
1006f08fc:     	str	x23, [x0, #0x20]
1006f0900:     	ldr	x8, [x0, #0x8]
1006f0904:     	ldr	x8, [x8, #0xd8]
1006f0908:     	cbz	x8, 0x1006f0938 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xa0>
1006f090c:     	mov	x0, x19
1006f0910:     	blr	x8
1006f0914:     	mov	x27, x0
1006f0918:     	ldr	x8, [x19]
1006f091c:     	subs	x8, x8, #0x1
1006f0920:     	str	x8, [x19]
1006f0924:     	b.eq	0x1006f09f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x15c>
1006f0928:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f092c:     	ldr	x26, [x8, #0x848]
1006f0930:     	cbnz	x26, 0x1006f0a10 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x178>
1006f0934:     	b	0x1006f0a4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x1b4>
1006f0938:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f093c:     	ldr	x26, [x26, #0x288]
1006f0940:     	ldr	x8, [x26, #0xa8]
1006f0944:     	lsr	x9, x8, #10
1006f0948:     	and	x9, x9, #0x10
1006f094c:     	and	x8, x8, #0x10
1006f0950:     	add	x27, x9, x8
1006f0954:     	ldr	x8, [x26, #0x20]
1006f0958:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1006f095c:     	add	x9, x9, #0x308
1006f0960:     	ldr	x9, [x9]
1006f0964:     	add	x1, x27, x8
1006f0968:     	mov	x0, #0x0                ; =0
1006f096c:     	blr	x9
1006f0970:     	add	x27, x0, x27
1006f0974:     	stp	xzr, xzr, [x0]
1006f0978:     	mov	x0, x27
1006f097c:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1006f0980:     	str	x26, [x27, #0x8]
1006f0984:     	ldrb	w8, [x26, #0xa9]
1006f0988:     	tbz	w8, #0x1, 0x1006f0998 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x100>
1006f098c:     	ldr	x8, [x26]
1006f0990:     	add	x8, x8, #0x1
1006f0994:     	str	x8, [x26]
1006f0998:     	mov	w8, #0x1                ; =1
1006f099c:     	str	x8, [x27]
1006f09a0:     	str	xzr, [x27, #0x10]
1006f09a4:     	ldr	x8, [x19]
1006f09a8:     	add	x8, x8, #0x1
1006f09ac:     	str	x8, [x19]
1006f09b0:     	str	x19, [x27, #0x18]
1006f09b4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f09b8:     	ldr	x9, [x9, #0x358]
1006f09bc:     	sub	x10, x27, #0x10
1006f09c0:     	ldr	x9, [x9, #0x270]
1006f09c4:     	ldr	x9, [x9, #0x10]
1006f09c8:     	ldr	x9, [x9, #0x2e8]
1006f09cc:     	ldr	x11, [x9, #0x8]
1006f09d0:     	str	x10, [x11]
1006f09d4:     	ldur	x12, [x27, #-0x8]
1006f09d8:     	and	x12, x12, #0x3
1006f09dc:     	orr	x11, x12, x11
1006f09e0:     	stp	x9, x11, [x27, #-0x10]
1006f09e4:     	str	x10, [x9, #0x8]
1006f09e8:     	subs	x8, x8, #0x1
1006f09ec:     	str	x8, [x19]
1006f09f0:     	b.ne	0x1006f0928 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x90>
1006f09f4:     	ldr	x8, [x19, #0x8]
1006f09f8:     	ldr	x8, [x8, #0x30]
1006f09fc:     	mov	x0, x19
1006f0a00:     	blr	x8
1006f0a04:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f0a08:     	ldr	x26, [x8, #0x848]
1006f0a0c:     	cbz	x26, 0x1006f0a4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x1b4>
1006f0a10:     	ldr	x8, [x26]
1006f0a14:     	cmp	x8, #0x2
1006f0a18:     	b.lt	0x1006f0a28 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x190>
1006f0a1c:     	sub	x8, x8, #0x1
1006f0a20:     	str	x8, [x26]
1006f0a24:     	b	0x1006f0a4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x1b4>
1006f0a28:     	ldr	x9, [x26, #0x10]
1006f0a2c:     	cbz	x9, 0x1006f0a74 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x1dc>
1006f0a30:     	subs	x8, x8, #0x1
1006f0a34:     	str	x8, [x26]
1006f0a38:     	b.ne	0x1006f0a4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x1b4>
1006f0a3c:     	ldr	x8, [x26, #0x8]
1006f0a40:     	ldr	x8, [x8, #0x30]
1006f0a44:     	mov	x0, x26
1006f0a48:     	blr	x8
1006f0a4c:     	adrp	x19, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f0a50:     	add	x19, x19, #0x810
1006f0a54:     	ldr	x1, [x19]
1006f0a58:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006f0a5c:     	ldr	x2, [x8, #0x9d0]
1006f0a60:     	mov	x0, x22
1006f0a64:     	mov	w3, #0x30               ; =48
1006f0a68:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006f0a6c:     	mov	x26, x0
1006f0a70:     	str	x0, [x19, #0x38]
1006f0a74:     	ldr	x9, [x22, #0x38]
1006f0a78:     	add	x10, x26, #0x58
1006f0a7c:     	ldr	x8, [x9, #0x8]
1006f0a80:     	str	x8, [x26, #0x88]
1006f0a84:     	str	x10, [x9, #0x8]
1006f0a88:     	cbz	x8, 0x1006f0ad4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x23c>
1006f0a8c:     	ldrb	w9, [x8, #0x45]
1006f0a90:     	cmp	w9, #0x1
1006f0a94:     	b.eq	0x1006f0ab4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x21c>
1006f0a98:     	ldr	x9, [x8, #0x38]
1006f0a9c:     	ldr	x10, [x8, #0x20]
1006f0aa0:     	ldrsw	x11, [x10, #0xa8]
1006f0aa4:     	add	x10, x10, x11, lsl #1
1006f0aa8:     	add	x10, x10, #0xb8
1006f0aac:     	cmp	x9, x10
1006f0ab0:     	b.lo	0x1006f0ad4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x23c>
1006f0ab4:     	ldr	x9, [x26, #0x80]
1006f0ab8:     	cbz	x9, 0x1006f0ad4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x23c>
1006f0abc:     	ldr	x8, [x8, #0x28]
1006f0ac0:     	str	x8, [x9, #0x10]
1006f0ac4:     	cbz	x8, 0x1006f0ad4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x23c>
1006f0ac8:     	ldr	x9, [x8]
1006f0acc:     	add	x9, x9, #0x1
1006f0ad0:     	str	x9, [x8]
1006f0ad4:     	str	wzr, [x26, #0x40]
1006f0ad8:     	ldr	x8, [x26]
1006f0adc:     	add	x8, x8, #0x1
1006f0ae0:     	str	x8, [x26]
1006f0ae4:     	ldr	x8, [x27, #0x8]
1006f0ae8:     	ldr	x8, [x8, #0xe0]
1006f0aec:     	mov	x0, x27
1006f0af0:     	blr	x8
1006f0af4:     	mov	x19, x0
1006f0af8:     	cbz	x0, 0x1006f12b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xa18>
1006f0afc:     	ldr	x8, [x27, #0x8]
1006f0b00:     	ldr	x8, [x8, #0xe0]
1006f0b04:     	mov	x0, x27
1006f0b08:     	blr	x8
1006f0b0c:     	cbz	x0, 0x1006f12c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xa2c>
1006f0b10:     	mov	x28, x0
1006f0b14:     	sub	x1, x29, #0x70
1006f0b18:     	mov	x0, x22
1006f0b1c:     	mov	x2, x27
1006f0b20:     	mov	w3, #0x2                ; =2
1006f0b24:     	bl	0x1006f19a8 <_UNPACK_ITERATOR_CHECK>
1006f0b28:     	tbz	w0, #0x0, 0x1006f12d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xa40>
1006f0b2c:     	ldr	x8, [x27]
1006f0b30:     	subs	x8, x8, #0x1
1006f0b34:     	str	x8, [x27]
1006f0b38:     	b.ne	0x1006f0b4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x2b4>
1006f0b3c:     	ldr	x8, [x27, #0x8]
1006f0b40:     	ldr	x8, [x8, #0x30]
1006f0b44:     	mov	x0, x27
1006f0b48:     	blr	x8
1006f0b4c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f0b50:     	ldr	x2, [x8, #0x8f8]
1006f0b54:     	mov	x0, x22
1006f0b58:     	mov	x1, x25
1006f0b5c:     	mov	x3, x19
1006f0b60:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006f0b64:     	tbz	w0, #0x0, 0x1006f0ff0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x758>
1006f0b68:     	ldr	x8, [x19]
1006f0b6c:     	subs	x8, x8, #0x1
1006f0b70:     	str	x8, [x19]
1006f0b74:     	ldr	x27, [sp, #0x38]
1006f0b78:     	b.ne	0x1006f0b8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x2f4>
1006f0b7c:     	ldr	x8, [x19, #0x8]
1006f0b80:     	ldr	x8, [x8, #0x30]
1006f0b84:     	mov	x0, x19
1006f0b88:     	blr	x8
1006f0b8c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f0b90:     	ldr	x2, [x8, #0x900]
1006f0b94:     	mov	x0, x22
1006f0b98:     	mov	x1, x25
1006f0b9c:     	mov	x3, x28
1006f0ba0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006f0ba4:     	tbz	w0, #0x0, 0x1006f1020 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x788>
1006f0ba8:     	ldr	x8, [x28]
1006f0bac:     	subs	x8, x8, #0x1
1006f0bb0:     	str	x8, [x28]
1006f0bb4:     	b.ne	0x1006f0bc8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x330>
1006f0bb8:     	ldr	x8, [x28, #0x8]
1006f0bbc:     	ldr	x8, [x8, #0x30]
1006f0bc0:     	mov	x0, x28
1006f0bc4:     	blr	x8
1006f0bc8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f0bcc:     	ldr	x2, [x8, #0x908]
1006f0bd0:     	mov	x0, x22
1006f0bd4:     	mov	x1, x25
1006f0bd8:     	mov	x3, x21
1006f0bdc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006f0be0:     	tbz	w0, #0x0, 0x1006f104c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x7b4>
1006f0be4:     	mov	x0, x22
1006f0be8:     	mov	w1, #0x2                ; =2
1006f0bec:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006f0bf0:     	mov	x19, x0
1006f0bf4:     	ldr	x8, [x20]
1006f0bf8:     	add	x8, x8, #0x1
1006f0bfc:     	str	x8, [x20]
1006f0c00:     	str	x20, [x0, #0x18]
1006f0c04:     	ldr	x8, [x27]
1006f0c08:     	add	x8, x8, #0x1
1006f0c0c:     	str	x8, [x27]
1006f0c10:     	str	x27, [x0, #0x20]
1006f0c14:     	bl	0x1006f1848 <_MAKE_ITERATOR_INFALLIBLE>
1006f0c18:     	mov	x28, x0
1006f0c1c:     	ldr	x8, [x19]
1006f0c20:     	subs	x8, x8, #0x1
1006f0c24:     	str	x8, [x19]
1006f0c28:     	b.ne	0x1006f0c3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x3a4>
1006f0c2c:     	ldr	x8, [x19, #0x8]
1006f0c30:     	ldr	x8, [x8, #0x30]
1006f0c34:     	mov	x0, x19
1006f0c38:     	blr	x8
1006f0c3c:     	sub	x1, x29, #0x70
1006f0c40:     	mov	x0, x22
1006f0c44:     	mov	x2, x28
1006f0c48:     	mov	w3, #0x0                ; =0
1006f0c4c:     	mov	w4, #0x2                ; =2
1006f0c50:     	bl	0x1006f192c <_UNPACK_NEXT>
1006f0c54:     	mov	x19, x0
1006f0c58:     	cbz	x0, 0x1006f106c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x7d4>
1006f0c5c:     	sub	x1, x29, #0x70
1006f0c60:     	mov	x0, x22
1006f0c64:     	mov	x2, x28
1006f0c68:     	mov	w3, #0x1                ; =1
1006f0c6c:     	mov	w4, #0x2                ; =2
1006f0c70:     	bl	0x1006f192c <_UNPACK_NEXT>
1006f0c74:     	mov	x27, x0
1006f0c78:     	cbz	x0, 0x1006f1070 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x7d8>
1006f0c7c:     	sub	x1, x29, #0x70
1006f0c80:     	mov	x0, x22
1006f0c84:     	mov	x2, x28
1006f0c88:     	mov	w3, #0x2                ; =2
1006f0c8c:     	bl	0x1006f19a8 <_UNPACK_ITERATOR_CHECK>
1006f0c90:     	tbz	w0, #0x0, 0x1006f1070 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x7d8>
1006f0c94:     	ldr	x8, [x28]
1006f0c98:     	subs	x8, x8, #0x1
1006f0c9c:     	str	x8, [x28]
1006f0ca0:     	b.ne	0x1006f0cb4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x41c>
1006f0ca4:     	ldr	x8, [x28, #0x8]
1006f0ca8:     	ldr	x8, [x8, #0x30]
1006f0cac:     	mov	x0, x28
1006f0cb0:     	blr	x8
1006f0cb4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f0cb8:     	ldr	x2, [x8, #0x910]
1006f0cbc:     	mov	x0, x22
1006f0cc0:     	mov	x1, x25
1006f0cc4:     	mov	x3, x19
1006f0cc8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006f0ccc:     	tbz	w0, #0x0, 0x1006f10dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x844>
1006f0cd0:     	ldr	x8, [x19]
1006f0cd4:     	subs	x8, x8, #0x1
1006f0cd8:     	str	x8, [x19]
1006f0cdc:     	b.ne	0x1006f0cf0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x458>
1006f0ce0:     	ldr	x8, [x19, #0x8]
1006f0ce4:     	ldr	x8, [x8, #0x30]
1006f0ce8:     	mov	x0, x19
1006f0cec:     	blr	x8
1006f0cf0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f0cf4:     	ldr	x2, [x8, #0x918]
1006f0cf8:     	mov	x0, x22
1006f0cfc:     	mov	x1, x25
1006f0d00:     	mov	x3, x27
1006f0d04:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006f0d08:     	tbz	w0, #0x0, 0x1006f1164 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x8cc>
1006f0d0c:     	ldr	x8, [x27]
1006f0d10:     	subs	x8, x8, #0x1
1006f0d14:     	str	x8, [x27]
1006f0d18:     	b.ne	0x1006f0d2c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x494>
1006f0d1c:     	ldr	x8, [x27, #0x8]
1006f0d20:     	ldr	x8, [x8, #0x30]
1006f0d24:     	mov	x0, x27
1006f0d28:     	blr	x8
1006f0d2c:     	mov	x0, x22
1006f0d30:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006f0d34:     	mov	x27, x0
1006f0d38:     	mov	x0, x22
1006f0d3c:     	mov	w1, #0x2                ; =2
1006f0d40:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006f0d44:     	mov	x19, x0
1006f0d48:     	str	x27, [x0, #0x18]
1006f0d4c:     	bl	0x1006f1b3c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$threading>
1006f0d50:     	cbz	x0, 0x1006f17f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xf58>
1006f0d54:     	mov	x1, x0
1006f0d58:     	mov	w8, #0x17               ; =23
1006f0d5c:     	str	w8, [x26, #0x28]
1006f0d60:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f0d64:     	ldr	x2, [x8, #0x928]
1006f0d68:     	mov	x0, x22
1006f0d6c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006f0d70:     	cbz	x0, 0x1006f11a0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x908>
1006f0d74:     	str	x0, [x19, #0x20]
1006f0d78:     	mov	x0, x19
1006f0d7c:     	bl	0x1006f1848 <_MAKE_ITERATOR_INFALLIBLE>
1006f0d80:     	mov	x28, x0
1006f0d84:     	ldr	x8, [x19]
1006f0d88:     	subs	x8, x8, #0x1
1006f0d8c:     	str	x8, [x19]
1006f0d90:     	b.ne	0x1006f0da4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x50c>
1006f0d94:     	ldr	x8, [x19, #0x8]
1006f0d98:     	ldr	x8, [x8, #0x30]
1006f0d9c:     	mov	x0, x19
1006f0da0:     	blr	x8
1006f0da4:     	sub	x1, x29, #0x70
1006f0da8:     	mov	x0, x22
1006f0dac:     	mov	x2, x28
1006f0db0:     	mov	w3, #0x0                ; =0
1006f0db4:     	mov	w4, #0x2                ; =2
1006f0db8:     	bl	0x1006f192c <_UNPACK_NEXT>
1006f0dbc:     	mov	x19, x0
1006f0dc0:     	cbz	x0, 0x1006f11f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x960>
1006f0dc4:     	sub	x1, x29, #0x70
1006f0dc8:     	mov	x0, x22
1006f0dcc:     	mov	x2, x28
1006f0dd0:     	mov	w3, #0x1                ; =1
1006f0dd4:     	mov	w4, #0x2                ; =2
1006f0dd8:     	bl	0x1006f192c <_UNPACK_NEXT>
1006f0ddc:     	mov	x27, x0
1006f0de0:     	cbz	x0, 0x1006f11fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x964>
1006f0de4:     	sub	x1, x29, #0x70
1006f0de8:     	mov	x0, x22
1006f0dec:     	mov	x2, x28
1006f0df0:     	mov	w3, #0x2                ; =2
1006f0df4:     	bl	0x1006f19a8 <_UNPACK_ITERATOR_CHECK>
1006f0df8:     	tbz	w0, #0x0, 0x1006f11fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x964>
1006f0dfc:     	ldr	x8, [x28]
1006f0e00:     	subs	x8, x8, #0x1
1006f0e04:     	str	x8, [x28]
1006f0e08:     	b.ne	0x1006f0e1c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x584>
1006f0e0c:     	ldr	x8, [x28, #0x8]
1006f0e10:     	ldr	x8, [x8, #0x30]
1006f0e14:     	mov	x0, x28
1006f0e18:     	blr	x8
1006f0e1c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f0e20:     	ldr	x2, [x8, #0x930]
1006f0e24:     	mov	x0, x22
1006f0e28:     	mov	x1, x25
1006f0e2c:     	mov	x3, x19
1006f0e30:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006f0e34:     	tbz	w0, #0x0, 0x1006f1690 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xdf8>
1006f0e38:     	ldr	x8, [x19]
1006f0e3c:     	subs	x8, x8, #0x1
1006f0e40:     	str	x8, [x19]
1006f0e44:     	b.ne	0x1006f0e58 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x5c0>
1006f0e48:     	ldr	x8, [x19, #0x8]
1006f0e4c:     	ldr	x8, [x8, #0x30]
1006f0e50:     	mov	x0, x19
1006f0e54:     	blr	x8
1006f0e58:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f0e5c:     	ldr	x2, [x8, #0x938]
1006f0e60:     	mov	x0, x22
1006f0e64:     	mov	x1, x25
1006f0e68:     	mov	x3, x27
1006f0e6c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006f0e70:     	tbz	w0, #0x0, 0x1006f16cc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xe34>
1006f0e74:     	ldr	x8, [x27]
1006f0e78:     	subs	x8, x8, #0x1
1006f0e7c:     	str	x8, [x27]
1006f0e80:     	b.ne	0x1006f0e94 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x5fc>
1006f0e84:     	ldr	x8, [x27, #0x8]
1006f0e88:     	ldr	x8, [x8, #0x30]
1006f0e8c:     	mov	x0, x27
1006f0e90:     	blr	x8
1006f0e94:     	bl	0x1006f1b3c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$threading>
1006f0e98:     	cbz	x0, 0x1006f1818 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xf80>
1006f0e9c:     	mov	x1, x0
1006f0ea0:     	mov	w8, #0x18               ; =24
1006f0ea4:     	str	w8, [x26, #0x28]
1006f0ea8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f0eac:     	ldr	x2, [x8, #0x940]
1006f0eb0:     	mov	x0, x22
1006f0eb4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006f0eb8:     	cbz	x0, 0x1006f16e8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xe50>
1006f0ebc:     	mov	x19, x0
1006f0ec0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f0ec4:     	ldr	x2, [x8, #0x948]
1006f0ec8:     	mov	x0, x22
1006f0ecc:     	mov	x1, x25
1006f0ed0:     	mov	x3, x19
1006f0ed4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006f0ed8:     	mov	x27, x0
1006f0edc:     	ldr	x8, [x19]
1006f0ee0:     	subs	x8, x8, #0x1
1006f0ee4:     	str	x8, [x19]
1006f0ee8:     	b.ne	0x1006f0efc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x664>
1006f0eec:     	ldr	x8, [x19, #0x8]
1006f0ef0:     	ldr	x8, [x8, #0x30]
1006f0ef4:     	mov	x0, x19
1006f0ef8:     	blr	x8
1006f0efc:     	tbz	w27, #0x0, 0x1006f16e8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xe50>
1006f0f00:     	bl	0x1006f1c60 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$MediaBlocks>
1006f0f04:     	cbz	x0, 0x1006f1830 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xf98>
1006f0f08:     	mov	x1, x0
1006f0f0c:     	mov	w8, #0x19               ; =25
1006f0f10:     	str	w8, [x26, #0x28]
1006f0f14:     	mov	x0, x22
1006f0f18:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006f0f1c:     	cbz	x0, 0x1006f170c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xe74>
1006f0f20:     	mov	x19, x0
1006f0f24:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f0f28:     	ldr	x2, [x8, #0x958]
1006f0f2c:     	mov	x0, x22
1006f0f30:     	mov	x1, x25
1006f0f34:     	mov	x3, x19
1006f0f38:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006f0f3c:     	mov	x27, x0
1006f0f40:     	ldr	x8, [x19]
1006f0f44:     	subs	x8, x8, #0x1
1006f0f48:     	str	x8, [x19]
1006f0f4c:     	b.ne	0x1006f0f60 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x6c8>
1006f0f50:     	ldr	x8, [x19, #0x8]
1006f0f54:     	ldr	x8, [x8, #0x30]
1006f0f58:     	mov	x0, x19
1006f0f5c:     	blr	x8
1006f0f60:     	tbz	w27, #0x0, 0x1006f170c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xe74>
1006f0f64:     	ldr	x0, [x22, #0x38]
1006f0f68:     	bl	0x1006f0800 <_popFrameStack>
1006f0f6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f0f70:     	ldr	x8, [x8, #0x388]
1006f0f74:     	ldr	x9, [x8]
1006f0f78:     	add	x9, x9, #0x1
1006f0f7c:     	str	x9, [x8]
1006f0f80:     	ldr	x8, [x25]
1006f0f84:     	subs	x8, x8, #0x1
1006f0f88:     	str	x8, [x25]
1006f0f8c:     	b.eq	0x1006f1730 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xe98>
1006f0f90:     	ldr	x8, [x24]
1006f0f94:     	subs	x8, x8, #0x1
1006f0f98:     	str	x8, [x24]
1006f0f9c:     	b.eq	0x1006f1750 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xeb8>
1006f0fa0:     	ldr	x8, [x23]
1006f0fa4:     	subs	x8, x8, #0x1
1006f0fa8:     	str	x8, [x23]
1006f0fac:     	b.eq	0x1006f1770 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xed8>
1006f0fb0:     	ldr	x8, [x21]
1006f0fb4:     	subs	x8, x8, #0x1
1006f0fb8:     	str	x8, [x21]
1006f0fbc:     	b.eq	0x1006f1790 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xef8>
1006f0fc0:     	ldr	x8, [x20]
1006f0fc4:     	subs	x8, x8, #0x1
1006f0fc8:     	str	x8, [x20]
1006f0fcc:     	b.eq	0x1006f17b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xf18>
1006f0fd0:     	ldr	x9, [sp, #0x38]
1006f0fd4:     	ldr	x8, [x9]
1006f0fd8:     	subs	x8, x8, #0x1
1006f0fdc:     	str	x8, [x9]
1006f0fe0:     	b.eq	0x1006f17d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xf3c>
1006f0fe4:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f0fe8:     	ldr	x0, [x0, #0x388]
1006f0fec:     	b	0x1006f157c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xce4>
1006f0ff0:     	ldr	q0, [x22, #0x60]
1006f0ff4:     	stur	q0, [x29, #-0x70]
1006f0ff8:     	ldr	x8, [x22, #0x70]
1006f0ffc:     	stp	xzr, xzr, [x22, #0x68]
1006f1000:     	str	xzr, [x22, #0x60]
1006f1004:     	str	x8, [sp, #0x50]
1006f1008:     	ldur	q0, [x29, #-0x70]
1006f100c:     	str	q0, [sp, #0x40]
1006f1010:     	stp	xzr, xzr, [x29, #-0x68]
1006f1014:     	stur	xzr, [x29, #-0x70]
1006f1018:     	ldr	x27, [sp, #0x38]
1006f101c:     	b	0x1006f1330 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xa98>
1006f1020:     	ldr	q0, [x22, #0x60]
1006f1024:     	stur	q0, [x29, #-0x70]
1006f1028:     	ldr	x8, [x22, #0x70]
1006f102c:     	stp	xzr, xzr, [x22, #0x68]
1006f1030:     	str	xzr, [x22, #0x60]
1006f1034:     	str	x8, [sp, #0x50]
1006f1038:     	ldur	q0, [x29, #-0x70]
1006f103c:     	str	q0, [sp, #0x40]
1006f1040:     	stp	xzr, xzr, [x29, #-0x68]
1006f1044:     	stur	xzr, [x29, #-0x70]
1006f1048:     	b	0x1006f135c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xac4>
1006f104c:     	ldr	q0, [x22, #0x60]
1006f1050:     	stur	q0, [x29, #-0x70]
1006f1054:     	ldr	x8, [x22, #0x70]
1006f1058:     	stur	x8, [x29, #-0x60]
1006f105c:     	stp	xzr, xzr, [x22, #0x68]
1006f1060:     	str	xzr, [x22, #0x60]
1006f1064:     	mov	w1, #0x15               ; =21
1006f1068:     	b	0x1006f1390 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xaf8>
1006f106c:     	mov	x27, #0x0               ; =0
1006f1070:     	ldur	q0, [x29, #-0x70]
1006f1074:     	str	q0, [sp, #0x60]
1006f1078:     	ldur	x8, [x29, #-0x60]
1006f107c:     	str	x8, [sp, #0x70]
1006f1080:     	stp	xzr, xzr, [x29, #-0x68]
1006f1084:     	stur	xzr, [x29, #-0x70]
1006f1088:     	ldr	x8, [x28]
1006f108c:     	subs	x8, x8, #0x1
1006f1090:     	str	x8, [x28]
1006f1094:     	b.ne	0x1006f10a8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x810>
1006f1098:     	ldr	x8, [x28, #0x8]
1006f109c:     	ldr	x8, [x8, #0x30]
1006f10a0:     	mov	x0, x28
1006f10a4:     	blr	x8
1006f10a8:     	ldr	q0, [sp, #0x60]
1006f10ac:     	str	q0, [sp, #0x40]
1006f10b0:     	ldr	x8, [sp, #0x70]
1006f10b4:     	str	x8, [sp, #0x50]
1006f10b8:     	stp	xzr, xzr, [x29, #-0x68]
1006f10bc:     	stur	xzr, [x29, #-0x70]
1006f10c0:     	cbz	x19, 0x1006f10d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x83c>
1006f10c4:     	ldr	x8, [x19]
1006f10c8:     	subs	x8, x8, #0x1
1006f10cc:     	str	x8, [x19]
1006f10d0:     	b.eq	0x1006f1114 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x87c>
1006f10d4:     	cbnz	x27, 0x1006f1128 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x890>
1006f10d8:     	b	0x1006f1148 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x8b0>
1006f10dc:     	ldr	q0, [x22, #0x60]
1006f10e0:     	stur	q0, [x29, #-0x70]
1006f10e4:     	ldr	x8, [x22, #0x70]
1006f10e8:     	stp	xzr, xzr, [x22, #0x68]
1006f10ec:     	str	xzr, [x22, #0x60]
1006f10f0:     	str	x8, [sp, #0x50]
1006f10f4:     	ldur	q0, [x29, #-0x70]
1006f10f8:     	str	q0, [sp, #0x40]
1006f10fc:     	stp	xzr, xzr, [x29, #-0x68]
1006f1100:     	stur	xzr, [x29, #-0x70]
1006f1104:     	ldr	x8, [x19]
1006f1108:     	subs	x8, x8, #0x1
1006f110c:     	str	x8, [x19]
1006f1110:     	b.ne	0x1006f10d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x83c>
1006f1114:     	ldr	x8, [x19, #0x8]
1006f1118:     	ldr	x8, [x8, #0x30]
1006f111c:     	mov	x0, x19
1006f1120:     	blr	x8
1006f1124:     	cbz	x27, 0x1006f1148 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x8b0>
1006f1128:     	ldr	x8, [x27]
1006f112c:     	subs	x8, x8, #0x1
1006f1130:     	str	x8, [x27]
1006f1134:     	b.ne	0x1006f1148 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x8b0>
1006f1138:     	ldr	x8, [x27, #0x8]
1006f113c:     	ldr	x8, [x8, #0x30]
1006f1140:     	mov	x0, x27
1006f1144:     	blr	x8
1006f1148:     	ldr	q0, [sp, #0x40]
1006f114c:     	stur	q0, [x29, #-0x70]
1006f1150:     	ldr	x8, [sp, #0x50]
1006f1154:     	stur	x8, [x29, #-0x60]
1006f1158:     	mov	w1, #0x16               ; =22
1006f115c:     	ldr	x27, [sp, #0x38]
1006f1160:     	b	0x1006f1390 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xaf8>
1006f1164:     	ldr	q0, [x22, #0x60]
1006f1168:     	stur	q0, [x29, #-0x70]
1006f116c:     	ldr	x8, [x22, #0x70]
1006f1170:     	stp	xzr, xzr, [x22, #0x68]
1006f1174:     	str	xzr, [x22, #0x60]
1006f1178:     	str	x8, [sp, #0x50]
1006f117c:     	ldur	q0, [x29, #-0x70]
1006f1180:     	str	q0, [sp, #0x40]
1006f1184:     	stp	xzr, xzr, [x29, #-0x68]
1006f1188:     	stur	xzr, [x29, #-0x70]
1006f118c:     	ldr	x8, [x27]
1006f1190:     	subs	x8, x8, #0x1
1006f1194:     	str	x8, [x27]
1006f1198:     	b.ne	0x1006f1148 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x8b0>
1006f119c:     	b	0x1006f1138 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x8a0>
1006f11a0:     	ldr	q0, [x22, #0x60]
1006f11a4:     	stur	q0, [x29, #-0x70]
1006f11a8:     	ldr	x8, [x22, #0x70]
1006f11ac:     	stur	x8, [x29, #-0x60]
1006f11b0:     	stp	xzr, xzr, [x22, #0x68]
1006f11b4:     	str	xzr, [x22, #0x60]
1006f11b8:     	ldr	x8, [x19]
1006f11bc:     	subs	x8, x8, #0x1
1006f11c0:     	str	x8, [x19]
1006f11c4:     	b.ne	0x1006f11d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x940>
1006f11c8:     	ldr	x8, [x19, #0x8]
1006f11cc:     	ldr	x8, [x8, #0x30]
1006f11d0:     	mov	x0, x19
1006f11d4:     	blr	x8
1006f11d8:     	mov	x27, #0x0               ; =0
1006f11dc:     	ldur	q0, [x29, #-0x70]
1006f11e0:     	str	q0, [sp, #0x40]
1006f11e4:     	ldur	x8, [x29, #-0x60]
1006f11e8:     	str	x8, [sp, #0x50]
1006f11ec:     	stp	xzr, xzr, [x29, #-0x68]
1006f11f0:     	stur	xzr, [x29, #-0x70]
1006f11f4:     	b	0x1006f1270 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x9d8>
1006f11f8:     	mov	x27, #0x0               ; =0
1006f11fc:     	ldur	q0, [x29, #-0x70]
1006f1200:     	str	q0, [sp, #0x60]
1006f1204:     	ldur	x8, [x29, #-0x60]
1006f1208:     	str	x8, [sp, #0x70]
1006f120c:     	stp	xzr, xzr, [x29, #-0x68]
1006f1210:     	stur	xzr, [x29, #-0x70]
1006f1214:     	ldr	x8, [x28]
1006f1218:     	subs	x8, x8, #0x1
1006f121c:     	str	x8, [x28]
1006f1220:     	b.ne	0x1006f1234 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x99c>
1006f1224:     	ldr	x8, [x28, #0x8]
1006f1228:     	ldr	x8, [x8, #0x30]
1006f122c:     	mov	x0, x28
1006f1230:     	blr	x8
1006f1234:     	ldr	q0, [sp, #0x60]
1006f1238:     	str	q0, [sp, #0x40]
1006f123c:     	ldr	x8, [sp, #0x70]
1006f1240:     	str	x8, [sp, #0x50]
1006f1244:     	stp	xzr, xzr, [x29, #-0x68]
1006f1248:     	stur	xzr, [x29, #-0x70]
1006f124c:     	cbz	x19, 0x1006f1270 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x9d8>
1006f1250:     	ldr	x8, [x19]
1006f1254:     	subs	x8, x8, #0x1
1006f1258:     	str	x8, [x19]
1006f125c:     	b.ne	0x1006f1270 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x9d8>
1006f1260:     	ldr	x8, [x19, #0x8]
1006f1264:     	ldr	x8, [x8, #0x30]
1006f1268:     	mov	x0, x19
1006f126c:     	blr	x8
1006f1270:     	cbz	x27, 0x1006f1294 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x9fc>
1006f1274:     	ldr	x8, [x27]
1006f1278:     	subs	x8, x8, #0x1
1006f127c:     	str	x8, [x27]
1006f1280:     	b.ne	0x1006f1294 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x9fc>
1006f1284:     	ldr	x8, [x27, #0x8]
1006f1288:     	ldr	x8, [x8, #0x30]
1006f128c:     	mov	x0, x27
1006f1290:     	blr	x8
1006f1294:     	ldr	q0, [sp, #0x40]
1006f1298:     	stur	q0, [x29, #-0x70]
1006f129c:     	ldr	x8, [sp, #0x50]
1006f12a0:     	stur	x8, [x29, #-0x60]
1006f12a4:     	mov	w1, #0x17               ; =23
1006f12a8:     	ldr	x27, [sp, #0x38]
1006f12ac:     	b	0x1006f1390 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xaf8>
1006f12b0:     	sub	x1, x29, #0x70
1006f12b4:     	add	x2, sp, #0x60
1006f12b8:     	mov	x0, x22
1006f12bc:     	bl	0x102498164 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__.cold.2>
1006f12c0:     	b	0x1006f12d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xa3c>
1006f12c4:     	sub	x1, x29, #0x70
1006f12c8:     	add	x2, sp, #0x60
1006f12cc:     	mov	x0, x22
1006f12d0:     	bl	0x1024980fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__.cold.1>
1006f12d4:     	ldr	x28, [sp, #0x60]
1006f12d8:     	ldur	q0, [x29, #-0x70]
1006f12dc:     	str	q0, [sp, #0x60]
1006f12e0:     	ldur	x8, [x29, #-0x60]
1006f12e4:     	str	x8, [sp, #0x70]
1006f12e8:     	stp	xzr, xzr, [x29, #-0x68]
1006f12ec:     	stur	xzr, [x29, #-0x70]
1006f12f0:     	ldr	x8, [x27]
1006f12f4:     	subs	x8, x8, #0x1
1006f12f8:     	str	x8, [x27]
1006f12fc:     	b.ne	0x1006f1310 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xa78>
1006f1300:     	ldr	x8, [x27, #0x8]
1006f1304:     	ldr	x8, [x8, #0x30]
1006f1308:     	mov	x0, x27
1006f130c:     	blr	x8
1006f1310:     	ldr	q0, [sp, #0x60]
1006f1314:     	str	q0, [sp, #0x40]
1006f1318:     	ldr	x8, [sp, #0x70]
1006f131c:     	str	x8, [sp, #0x50]
1006f1320:     	stp	xzr, xzr, [x29, #-0x68]
1006f1324:     	stur	xzr, [x29, #-0x70]
1006f1328:     	ldr	x27, [sp, #0x38]
1006f132c:     	cbz	x19, 0x1006f1340 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xaa8>
1006f1330:     	ldr	x8, [x19]
1006f1334:     	subs	x8, x8, #0x1
1006f1338:     	str	x8, [x19]
1006f133c:     	b.eq	0x1006f1348 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xab0>
1006f1340:     	cbnz	x28, 0x1006f135c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xac4>
1006f1344:     	b	0x1006f137c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xae4>
1006f1348:     	ldr	x8, [x19, #0x8]
1006f134c:     	ldr	x8, [x8, #0x30]
1006f1350:     	mov	x0, x19
1006f1354:     	blr	x8
1006f1358:     	cbz	x28, 0x1006f137c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xae4>
1006f135c:     	ldr	x8, [x28]
1006f1360:     	subs	x8, x8, #0x1
1006f1364:     	str	x8, [x28]
1006f1368:     	b.ne	0x1006f137c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xae4>
1006f136c:     	ldr	x8, [x28, #0x8]
1006f1370:     	ldr	x8, [x8, #0x30]
1006f1374:     	mov	x0, x28
1006f1378:     	blr	x8
1006f137c:     	ldr	q0, [sp, #0x40]
1006f1380:     	stur	q0, [x29, #-0x70]
1006f1384:     	ldr	x8, [sp, #0x50]
1006f1388:     	stur	x8, [x29, #-0x60]
1006f138c:     	mov	w1, #0x14               ; =20
1006f1390:     	ldur	x19, [x29, #-0x60]
1006f1394:     	cbz	x19, 0x1006f13c8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xb30>
1006f1398:     	ldr	x8, [x19, #0x18]
1006f139c:     	cmp	x8, x26
1006f13a0:     	b.eq	0x1006f1404 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xb6c>
1006f13a4:     	mov	x0, x26
1006f13a8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006f13ac:     	str	x19, [x0, #0x10]
1006f13b0:     	ldr	x8, [x19]
1006f13b4:     	add	x8, x8, #0x1
1006f13b8:     	str	x8, [x19]
1006f13bc:     	ldur	x8, [x29, #-0x60]
1006f13c0:     	cbnz	x8, 0x1006f13d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xb40>
1006f13c4:     	b	0x1006f1400 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xb68>
1006f13c8:     	mov	x0, x26
1006f13cc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006f13d0:     	ldur	x8, [x29, #-0x60]
1006f13d4:     	cbz	x8, 0x1006f1400 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xb68>
1006f13d8:     	ldr	x9, [x8]
1006f13dc:     	subs	x9, x9, #0x1
1006f13e0:     	str	x9, [x8]
1006f13e4:     	b.ne	0x1006f1400 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xb68>
1006f13e8:     	ldr	x9, [x8, #0x8]
1006f13ec:     	ldr	x9, [x9, #0x30]
1006f13f0:     	mov	x19, x0
1006f13f4:     	mov	x0, x8
1006f13f8:     	blr	x9
1006f13fc:     	mov	x0, x19
1006f1400:     	stur	x0, [x29, #-0x60]
1006f1404:     	stp	x20, x27, [sp, #0x20]
1006f1408:     	stp	x23, x21, [sp, #0x10]
1006f140c:     	stp	x25, x24, [sp]
1006f1410:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006f1414:     	add	x1, x1, #0xd69
1006f1418:     	mov	x0, x26
1006f141c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006f1420:     	adrp	x19, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f1424:     	ldr	x0, [x19, #0x848]
1006f1428:     	cmp	x26, x0
1006f142c:     	b.ne	0x1006f1450 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xbb8>
1006f1430:     	ldr	x8, [x0]
1006f1434:     	subs	x8, x8, #0x1
1006f1438:     	str	x8, [x0]
1006f143c:     	b.ne	0x1006f144c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xbb4>
1006f1440:     	ldr	x8, [x0, #0x8]
1006f1444:     	ldr	x8, [x8, #0x30]
1006f1448:     	blr	x8
1006f144c:     	str	xzr, [x19, #0x848]
1006f1450:     	ldr	x8, [x22, #0x38]
1006f1454:     	ldr	x9, [x8, #0x8]
1006f1458:     	ldp	x19, x9, [x9, #0x28]
1006f145c:     	str	x9, [x8, #0x8]
1006f1460:     	mov	w8, #-0x1               ; =-1
1006f1464:     	str	w8, [x19, #0x40]
1006f1468:     	ldr	x0, [x19, #0x10]
1006f146c:     	cbz	x0, 0x1006f1484 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xbec>
1006f1470:     	str	xzr, [x19, #0x10]
1006f1474:     	ldr	x8, [x0]
1006f1478:     	subs	x8, x8, #0x1
1006f147c:     	str	x8, [x0]
1006f1480:     	b.eq	0x1006f159c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xd04>
1006f1484:     	ldr	x8, [x19]
1006f1488:     	subs	x8, x8, #0x1
1006f148c:     	str	x8, [x19]
1006f1490:     	b.eq	0x1006f15b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xd20>
1006f1494:     	str	xzr, [x19, #0x88]
1006f1498:     	ldr	x8, [x25]
1006f149c:     	subs	x8, x8, #0x1
1006f14a0:     	str	x8, [x25]
1006f14a4:     	b.eq	0x1006f15dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xd44>
1006f14a8:     	ldr	x8, [x24]
1006f14ac:     	subs	x8, x8, #0x1
1006f14b0:     	str	x8, [x24]
1006f14b4:     	b.eq	0x1006f15fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xd64>
1006f14b8:     	ldr	x8, [x23]
1006f14bc:     	subs	x8, x8, #0x1
1006f14c0:     	str	x8, [x23]
1006f14c4:     	b.eq	0x1006f161c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xd84>
1006f14c8:     	ldr	x8, [x21]
1006f14cc:     	subs	x8, x8, #0x1
1006f14d0:     	str	x8, [x21]
1006f14d4:     	b.eq	0x1006f163c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xda4>
1006f14d8:     	ldr	x8, [x20]
1006f14dc:     	subs	x8, x8, #0x1
1006f14e0:     	str	x8, [x20]
1006f14e4:     	b.eq	0x1006f165c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xdc4>
1006f14e8:     	ldr	x8, [x27]
1006f14ec:     	subs	x8, x8, #0x1
1006f14f0:     	str	x8, [x27]
1006f14f4:     	b.eq	0x1006f167c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xde4>
1006f14f8:     	ldur	x8, [x29, #-0x60]
1006f14fc:     	ldp	x0, x20, [x22, #0x60]
1006f1500:     	ldr	x19, [x22, #0x70]
1006f1504:     	ldur	q0, [x29, #-0x70]
1006f1508:     	str	q0, [x22, #0x60]
1006f150c:     	str	x8, [x22, #0x70]
1006f1510:     	cbz	x0, 0x1006f1530 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xc98>
1006f1514:     	ldr	x8, [x0]
1006f1518:     	subs	x8, x8, #0x1
1006f151c:     	str	x8, [x0]
1006f1520:     	b.ne	0x1006f1530 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xc98>
1006f1524:     	ldr	x8, [x0, #0x8]
1006f1528:     	ldr	x8, [x8, #0x30]
1006f152c:     	blr	x8
1006f1530:     	cbz	x20, 0x1006f1554 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xcbc>
1006f1534:     	ldr	x8, [x20]
1006f1538:     	subs	x8, x8, #0x1
1006f153c:     	str	x8, [x20]
1006f1540:     	b.ne	0x1006f1554 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xcbc>
1006f1544:     	ldr	x8, [x20, #0x8]
1006f1548:     	ldr	x8, [x8, #0x30]
1006f154c:     	mov	x0, x20
1006f1550:     	blr	x8
1006f1554:     	cbz	x19, 0x1006f1578 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xce0>
1006f1558:     	ldr	x8, [x19]
1006f155c:     	subs	x8, x8, #0x1
1006f1560:     	str	x8, [x19]
1006f1564:     	b.ne	0x1006f1578 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xce0>
1006f1568:     	ldr	x8, [x19, #0x8]
1006f156c:     	ldr	x8, [x8, #0x30]
1006f1570:     	mov	x0, x19
1006f1574:     	blr	x8
1006f1578:     	mov	x0, #0x0                ; =0
1006f157c:     	ldp	x29, x30, [sp, #0xf0]
1006f1580:     	ldp	x20, x19, [sp, #0xe0]
1006f1584:     	ldp	x22, x21, [sp, #0xd0]
1006f1588:     	ldp	x24, x23, [sp, #0xc0]
1006f158c:     	ldp	x26, x25, [sp, #0xb0]
1006f1590:     	ldp	x28, x27, [sp, #0xa0]
1006f1594:     	add	sp, sp, #0x100
1006f1598:     	ret
1006f159c:     	ldr	x8, [x0, #0x8]
1006f15a0:     	ldr	x8, [x8, #0x30]
1006f15a4:     	blr	x8
1006f15a8:     	ldr	x8, [x19]
1006f15ac:     	subs	x8, x8, #0x1
1006f15b0:     	str	x8, [x19]
1006f15b4:     	b.ne	0x1006f1494 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xbfc>
1006f15b8:     	ldr	x8, [x19, #0x8]
1006f15bc:     	ldr	x8, [x8, #0x30]
1006f15c0:     	mov	x0, x19
1006f15c4:     	blr	x8
1006f15c8:     	str	xzr, [x19, #0x88]
1006f15cc:     	ldr	x8, [x25]
1006f15d0:     	subs	x8, x8, #0x1
1006f15d4:     	str	x8, [x25]
1006f15d8:     	b.ne	0x1006f14a8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xc10>
1006f15dc:     	ldr	x8, [x25, #0x8]
1006f15e0:     	ldr	x8, [x8, #0x30]
1006f15e4:     	mov	x0, x25
1006f15e8:     	blr	x8
1006f15ec:     	ldr	x8, [x24]
1006f15f0:     	subs	x8, x8, #0x1
1006f15f4:     	str	x8, [x24]
1006f15f8:     	b.ne	0x1006f14b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xc20>
1006f15fc:     	ldr	x8, [x24, #0x8]
1006f1600:     	ldr	x8, [x8, #0x30]
1006f1604:     	mov	x0, x24
1006f1608:     	blr	x8
1006f160c:     	ldr	x8, [x23]
1006f1610:     	subs	x8, x8, #0x1
1006f1614:     	str	x8, [x23]
1006f1618:     	b.ne	0x1006f14c8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xc30>
1006f161c:     	ldr	x8, [x23, #0x8]
1006f1620:     	ldr	x8, [x8, #0x30]
1006f1624:     	mov	x0, x23
1006f1628:     	blr	x8
1006f162c:     	ldr	x8, [x21]
1006f1630:     	subs	x8, x8, #0x1
1006f1634:     	str	x8, [x21]
1006f1638:     	b.ne	0x1006f14d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xc40>
1006f163c:     	ldr	x8, [x21, #0x8]
1006f1640:     	ldr	x8, [x8, #0x30]
1006f1644:     	mov	x0, x21
1006f1648:     	blr	x8
1006f164c:     	ldr	x8, [x20]
1006f1650:     	subs	x8, x8, #0x1
1006f1654:     	str	x8, [x20]
1006f1658:     	b.ne	0x1006f14e8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xc50>
1006f165c:     	ldr	x8, [x20, #0x8]
1006f1660:     	ldr	x8, [x8, #0x30]
1006f1664:     	mov	x0, x20
1006f1668:     	blr	x8
1006f166c:     	ldr	x8, [x27]
1006f1670:     	subs	x8, x8, #0x1
1006f1674:     	str	x8, [x27]
1006f1678:     	b.ne	0x1006f14f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xc60>
1006f167c:     	ldr	x8, [x27, #0x8]
1006f1680:     	ldr	x8, [x8, #0x30]
1006f1684:     	mov	x0, x27
1006f1688:     	blr	x8
1006f168c:     	b	0x1006f14f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xc60>
1006f1690:     	ldr	q0, [x22, #0x60]
1006f1694:     	stur	q0, [x29, #-0x70]
1006f1698:     	ldr	x8, [x22, #0x70]
1006f169c:     	stp	xzr, xzr, [x22, #0x68]
1006f16a0:     	str	xzr, [x22, #0x60]
1006f16a4:     	str	x8, [sp, #0x50]
1006f16a8:     	ldur	q0, [x29, #-0x70]
1006f16ac:     	str	q0, [sp, #0x40]
1006f16b0:     	stp	xzr, xzr, [x29, #-0x68]
1006f16b4:     	stur	xzr, [x29, #-0x70]
1006f16b8:     	ldr	x8, [x19]
1006f16bc:     	subs	x8, x8, #0x1
1006f16c0:     	str	x8, [x19]
1006f16c4:     	b.ne	0x1006f1270 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x9d8>
1006f16c8:     	b	0x1006f1260 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x9c8>
1006f16cc:     	ldr	q0, [x22, #0x60]
1006f16d0:     	stur	q0, [x29, #-0x70]
1006f16d4:     	ldr	x8, [x22, #0x70]
1006f16d8:     	stur	x8, [x29, #-0x60]
1006f16dc:     	stp	xzr, xzr, [x22, #0x68]
1006f16e0:     	str	xzr, [x22, #0x60]
1006f16e4:     	b	0x1006f11dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x944>
1006f16e8:     	ldr	q0, [x22, #0x60]
1006f16ec:     	stur	q0, [x29, #-0x70]
1006f16f0:     	ldr	x8, [x22, #0x70]
1006f16f4:     	stur	x8, [x29, #-0x60]
1006f16f8:     	stp	xzr, xzr, [x22, #0x68]
1006f16fc:     	str	xzr, [x22, #0x60]
1006f1700:     	mov	w1, #0x18               ; =24
1006f1704:     	ldr	x27, [sp, #0x38]
1006f1708:     	b	0x1006f1390 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xaf8>
1006f170c:     	ldr	q0, [x22, #0x60]
1006f1710:     	stur	q0, [x29, #-0x70]
1006f1714:     	ldr	x8, [x22, #0x70]
1006f1718:     	stur	x8, [x29, #-0x60]
1006f171c:     	stp	xzr, xzr, [x22, #0x68]
1006f1720:     	str	xzr, [x22, #0x60]
1006f1724:     	mov	w1, #0x19               ; =25
1006f1728:     	ldr	x27, [sp, #0x38]
1006f172c:     	b	0x1006f1390 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xaf8>
1006f1730:     	ldr	x8, [x25, #0x8]
1006f1734:     	ldr	x8, [x8, #0x30]
1006f1738:     	mov	x0, x25
1006f173c:     	blr	x8
1006f1740:     	ldr	x8, [x24]
1006f1744:     	subs	x8, x8, #0x1
1006f1748:     	str	x8, [x24]
1006f174c:     	b.ne	0x1006f0fa0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x708>
1006f1750:     	ldr	x8, [x24, #0x8]
1006f1754:     	ldr	x8, [x8, #0x30]
1006f1758:     	mov	x0, x24
1006f175c:     	blr	x8
1006f1760:     	ldr	x8, [x23]
1006f1764:     	subs	x8, x8, #0x1
1006f1768:     	str	x8, [x23]
1006f176c:     	b.ne	0x1006f0fb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x718>
1006f1770:     	ldr	x8, [x23, #0x8]
1006f1774:     	ldr	x8, [x8, #0x30]
1006f1778:     	mov	x0, x23
1006f177c:     	blr	x8
1006f1780:     	ldr	x8, [x21]
1006f1784:     	subs	x8, x8, #0x1
1006f1788:     	str	x8, [x21]
1006f178c:     	b.ne	0x1006f0fc0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x728>
1006f1790:     	ldr	x8, [x21, #0x8]
1006f1794:     	ldr	x8, [x8, #0x30]
1006f1798:     	mov	x0, x21
1006f179c:     	blr	x8
1006f17a0:     	ldr	x8, [x20]
1006f17a4:     	subs	x8, x8, #0x1
1006f17a8:     	str	x8, [x20]
1006f17ac:     	b.ne	0x1006f0fd0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x738>
1006f17b0:     	ldr	x8, [x20, #0x8]
1006f17b4:     	ldr	x8, [x8, #0x30]
1006f17b8:     	mov	x0, x20
1006f17bc:     	blr	x8
1006f17c0:     	ldr	x9, [sp, #0x38]
1006f17c4:     	ldr	x8, [x9]
1006f17c8:     	subs	x8, x8, #0x1
1006f17cc:     	str	x8, [x9]
1006f17d0:     	b.ne	0x1006f0fe4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x74c>
1006f17d4:     	ldr	x0, [sp, #0x38]
1006f17d8:     	ldr	x8, [x0, #0x8]
1006f17dc:     	ldr	x8, [x8, #0x30]
1006f17e0:     	blr	x8
1006f17e4:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f17e8:     	ldr	x0, [x0, #0x388]
1006f17ec:     	b	0x1006f157c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xce4>
1006f17f0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f17f4:     	ldr	x2, [x8, #0x920]
1006f17f8:     	sub	x1, x29, #0x70
1006f17fc:     	mov	x0, x22
1006f1800:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f1804:     	ldr	x8, [x19]
1006f1808:     	subs	x8, x8, #0x1
1006f180c:     	str	x8, [x19]
1006f1810:     	b.ne	0x1006f11d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x940>
1006f1814:     	b	0x1006f11c8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0x930>
1006f1818:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f181c:     	ldr	x2, [x8, #0x920]
1006f1820:     	sub	x1, x29, #0x70
1006f1824:     	mov	x0, x22
1006f1828:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f182c:     	b	0x1006f1700 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xe68>
1006f1830:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f1834:     	ldr	x2, [x8, #0x950]
1006f1838:     	sub	x1, x29, #0x70
1006f183c:     	mov	x0, x22
1006f1840:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f1844:     	b	0x1006f1724 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__1___init__+0xe8c>

00000001006f1e68 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind>:
1006f1e68:     	stp	x28, x27, [sp, #-0x60]!
1006f1e6c:     	stp	x26, x25, [sp, #0x10]
1006f1e70:     	stp	x24, x23, [sp, #0x20]
1006f1e74:     	stp	x22, x21, [sp, #0x30]
1006f1e78:     	stp	x20, x19, [sp, #0x40]
1006f1e7c:     	stp	x29, x30, [sp, #0x50]
1006f1e80:     	add	x29, sp, #0x50
1006f1e84:     	sub	sp, sp, #0x210
1006f1e88:     	mov	x22, x0
1006f1e8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f1e90:     	ldr	x8, [x8, #0x10]
1006f1e94:     	ldr	x8, [x8]
1006f1e98:     	stur	x8, [x29, #-0x68]
1006f1e9c:     	ldp	x24, x21, [x2]
1006f1ea0:     	ldr	x19, [x2, #0x10]
1006f1ea4:     	stp	xzr, xzr, [x29, #-0xc0]
1006f1ea8:     	stur	xzr, [x29, #-0xb0]
1006f1eac:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f1eb0:     	ldr	x23, [x8, #0x860]
1006f1eb4:     	cbz	x23, 0x1006f1ef4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x8c>
1006f1eb8:     	ldr	x8, [x23]
1006f1ebc:     	cmp	x8, #0x2
1006f1ec0:     	b.lt	0x1006f1ed0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x68>
1006f1ec4:     	sub	x8, x8, #0x1
1006f1ec8:     	str	x8, [x23]
1006f1ecc:     	b	0x1006f1ef4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x8c>
1006f1ed0:     	ldr	x9, [x23, #0x10]
1006f1ed4:     	cbz	x9, 0x1006f1f1c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xb4>
1006f1ed8:     	subs	x8, x8, #0x1
1006f1edc:     	str	x8, [x23]
1006f1ee0:     	b.ne	0x1006f1ef4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x8c>
1006f1ee4:     	ldr	x8, [x23, #0x8]
1006f1ee8:     	ldr	x8, [x8, #0x30]
1006f1eec:     	mov	x0, x23
1006f1ef0:     	blr	x8
1006f1ef4:     	adrp	x20, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f1ef8:     	add	x20, x20, #0x818
1006f1efc:     	ldr	x1, [x20]
1006f1f00:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006f1f04:     	ldr	x2, [x8, #0x9d0]
1006f1f08:     	mov	x0, x22
1006f1f0c:     	mov	w3, #0x58               ; =88
1006f1f10:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006f1f14:     	mov	x23, x0
1006f1f18:     	str	x0, [x20, #0x48]
1006f1f1c:     	stp	x21, x24, [sp, #0xc0]
1006f1f20:     	ldr	x9, [x22, #0x38]
1006f1f24:     	add	x10, x23, #0x58
1006f1f28:     	ldr	x8, [x9, #0x8]
1006f1f2c:     	str	x8, [x23, #0x88]
1006f1f30:     	str	x10, [x9, #0x8]
1006f1f34:     	cbz	x8, 0x1006f1f80 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x118>
1006f1f38:     	ldrb	w9, [x8, #0x45]
1006f1f3c:     	cmp	w9, #0x1
1006f1f40:     	b.eq	0x1006f1f60 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xf8>
1006f1f44:     	ldr	x9, [x8, #0x38]
1006f1f48:     	ldr	x10, [x8, #0x20]
1006f1f4c:     	ldrsw	x11, [x10, #0xa8]
1006f1f50:     	add	x10, x10, x11, lsl #1
1006f1f54:     	add	x10, x10, #0xb8
1006f1f58:     	cmp	x9, x10
1006f1f5c:     	b.lo	0x1006f1f80 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x118>
1006f1f60:     	ldr	x9, [x23, #0x80]
1006f1f64:     	cbz	x9, 0x1006f1f80 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x118>
1006f1f68:     	ldr	x8, [x8, #0x28]
1006f1f6c:     	str	x8, [x9, #0x10]
1006f1f70:     	cbz	x8, 0x1006f1f80 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x118>
1006f1f74:     	ldr	x9, [x8]
1006f1f78:     	add	x9, x9, #0x1
1006f1f7c:     	str	x9, [x8]
1006f1f80:     	str	wzr, [x23, #0x40]
1006f1f84:     	ldr	x8, [x23]
1006f1f88:     	add	x8, x8, #0x1
1006f1f8c:     	str	x8, [x23]
1006f1f90:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006f1f94:     	add	x26, x26, #0xf78
1006f1f98:     	ldr	x2, [x26, #0x160]
1006f1f9c:     	mov	x0, x22
1006f1fa0:     	mov	x1, x19
1006f1fa4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f1fa8:     	stp	x19, x22, [sp, #0xd0]
1006f1fac:     	cbz	x0, 0x1006f21b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x350>
1006f1fb0:     	mov	x21, x0
1006f1fb4:     	mov	w8, #0x1c               ; =28
1006f1fb8:     	str	w8, [x23, #0x28]
1006f1fbc:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f1fc0:     	ldr	x2, [x8, #0x960]
1006f1fc4:     	mov	x0, x22
1006f1fc8:     	mov	x1, x21
1006f1fcc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006f1fd0:     	mov	x20, x0
1006f1fd4:     	ldr	x8, [x21]
1006f1fd8:     	subs	x8, x8, #0x1
1006f1fdc:     	str	x8, [x21]
1006f1fe0:     	b.eq	0x1006f21a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x33c>
1006f1fe4:     	cbz	x20, 0x1006f21b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x350>
1006f1fe8:     	mov	x0, x22
1006f1fec:     	mov	w1, #0x2                ; =2
1006f1ff0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006f1ff4:     	mov	x21, x0
1006f1ff8:     	str	x20, [x0, #0x18]
1006f1ffc:     	ldr	x2, [x26, #0x160]
1006f2000:     	mov	x0, x22
1006f2004:     	mov	x1, x19
1006f2008:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f200c:     	cbz	x0, 0x1006f2694 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x82c>
1006f2010:     	mov	x20, x0
1006f2014:     	mov	w8, #0x1c               ; =28
1006f2018:     	str	w8, [x23, #0x28]
1006f201c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f2020:     	ldr	x2, [x8, #0x968]
1006f2024:     	mov	x0, x22
1006f2028:     	mov	x1, x20
1006f202c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006f2030:     	mov	x24, x0
1006f2034:     	ldr	x8, [x20]
1006f2038:     	subs	x8, x8, #0x1
1006f203c:     	str	x8, [x20]
1006f2040:     	b.eq	0x1006f2680 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x818>
1006f2044:     	cbz	x24, 0x1006f2694 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x82c>
1006f2048:     	str	x24, [x21, #0x20]
1006f204c:     	ldr	x8, [x21, #0x8]
1006f2050:     	ldr	x8, [x8, #0xd8]
1006f2054:     	cbz	x8, 0x1006f2780 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x918>
1006f2058:     	mov	x0, x21
1006f205c:     	blr	x8
1006f2060:     	mov	x20, x0
1006f2064:     	ldr	x8, [x21]
1006f2068:     	subs	x8, x8, #0x1
1006f206c:     	str	x8, [x21]
1006f2070:     	b.ne	0x1006f2084 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x21c>
1006f2074:     	ldr	x8, [x21, #0x8]
1006f2078:     	ldr	x8, [x8, #0x30]
1006f207c:     	mov	x0, x21
1006f2080:     	blr	x8
1006f2084:     	ldr	x8, [x20, #0x8]
1006f2088:     	ldr	x8, [x8, #0xe0]
1006f208c:     	mov	x0, x20
1006f2090:     	blr	x8
1006f2094:     	str	x0, [sp, #0xa8]
1006f2098:     	cbz	x0, 0x1006f2ebc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1054>
1006f209c:     	ldr	x8, [x20, #0x8]
1006f20a0:     	ldr	x8, [x8, #0xe0]
1006f20a4:     	mov	x0, x20
1006f20a8:     	blr	x8
1006f20ac:     	str	x0, [sp, #0xa0]
1006f20b0:     	sub	x1, x29, #0xc0
1006f20b4:     	cbz	x0, 0x1006f2ed4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x106c>
1006f20b8:     	mov	x0, x22
1006f20bc:     	mov	x2, x20
1006f20c0:     	mov	w3, #0x2                ; =2
1006f20c4:     	bl	0x1006f19a8 <_UNPACK_ITERATOR_CHECK>
1006f20c8:     	tbz	w0, #0x0, 0x1006f26d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x868>
1006f20cc:     	ldr	x8, [x20]
1006f20d0:     	subs	x8, x8, #0x1
1006f20d4:     	str	x8, [x20]
1006f20d8:     	b.eq	0x1006f2840 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x9d8>
1006f20dc:     	ldr	x8, [sp, #0xa8]
1006f20e0:     	ldr	x8, [x8]
1006f20e4:     	cbz	x8, 0x1006f285c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x9f4>
1006f20e8:     	ldr	x8, [sp, #0xa0]
1006f20ec:     	ldr	x8, [x8]
1006f20f0:     	cbz	x8, 0x1006f2878 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xa10>
1006f20f4:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
1006f20f8:     	cbz	x0, 0x1006f2890 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xa28>
1006f20fc:     	mov	x20, x0
1006f2100:     	bl	0x1006f4680 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$valid_id>
1006f2104:     	cbz	x0, 0x1006f3228 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x13c0>
1006f2108:     	mov	x1, x0
1006f210c:     	mov	w8, #0x1d               ; =29
1006f2110:     	str	w8, [x23, #0x28]
1006f2114:     	mov	x0, x22
1006f2118:     	ldr	x2, [sp, #0xa8]
1006f211c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006f2120:     	mov	x21, x0
1006f2124:     	cbz	x0, 0x1006f2cd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xe70>
1006f2128:     	mov	x0, x21
1006f212c:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006f2130:     	cmp	w0, #0x1
1006f2134:     	b.eq	0x1006f289c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xa34>
1006f2138:     	cmn	w0, #0x1
1006f213c:     	b.ne	0x1006f28e4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xa7c>
1006f2140:     	ldr	q0, [x22, #0x60]
1006f2144:     	stur	q0, [x29, #-0xc0]
1006f2148:     	ldr	x8, [x22, #0x70]
1006f214c:     	stur	x8, [x29, #-0xb0]
1006f2150:     	stp	xzr, xzr, [x22, #0x68]
1006f2154:     	str	xzr, [x22, #0x60]
1006f2158:     	ldr	x8, [x21]
1006f215c:     	subs	x8, x8, #0x1
1006f2160:     	str	x8, [x21]
1006f2164:     	ldr	x10, [sp, #0xa8]
1006f2168:     	b.ne	0x1006f2180 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x318>
1006f216c:     	ldr	x8, [x21, #0x8]
1006f2170:     	ldr	x8, [x8, #0x30]
1006f2174:     	mov	x0, x21
1006f2178:     	blr	x8
1006f217c:     	ldr	x10, [sp, #0xa8]
1006f2180:     	mov	x21, #0x0               ; =0
1006f2184:     	mov	x11, #0x0               ; =0
1006f2188:     	mov	x12, #0x0               ; =0
1006f218c:     	mov	x13, #0x0               ; =0
1006f2190:     	mov	x28, #0x0               ; =0
1006f2194:     	mov	x27, #0x0               ; =0
1006f2198:     	mov	w1, #0x1d               ; =29
1006f219c:     	ldr	x9, [sp, #0xa0]
1006f21a0:     	b	0x1006f2214 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x3ac>
1006f21a4:     	ldr	x8, [x21, #0x8]
1006f21a8:     	ldr	x8, [x8, #0x30]
1006f21ac:     	mov	x0, x21
1006f21b0:     	blr	x8
1006f21b4:     	cbnz	x20, 0x1006f1fe8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x180>
1006f21b8:     	ldr	q0, [x22, #0x60]
1006f21bc:     	stur	q0, [x29, #-0xc0]
1006f21c0:     	ldr	x8, [x22, #0x70]
1006f21c4:     	stur	x8, [x29, #-0xb0]
1006f21c8:     	stp	xzr, xzr, [x22, #0x68]
1006f21cc:     	str	xzr, [x22, #0x60]
1006f21d0:     	ldur	q0, [x29, #-0xc0]
1006f21d4:     	stur	q0, [x29, #-0xe0]
1006f21d8:     	ldur	x8, [x29, #-0xb0]
1006f21dc:     	stur	x8, [x29, #-0xd0]
1006f21e0:     	mov	x21, #0x0               ; =0
1006f21e4:     	mov	x11, #0x0               ; =0
1006f21e8:     	mov	x12, #0x0               ; =0
1006f21ec:     	mov	x13, #0x0               ; =0
1006f21f0:     	mov	x28, #0x0               ; =0
1006f21f4:     	mov	x27, #0x0               ; =0
1006f21f8:     	mov	x9, #0x0                ; =0
1006f21fc:     	mov	x10, #0x0               ; =0
1006f2200:     	ldur	q0, [x29, #-0xe0]
1006f2204:     	stur	q0, [x29, #-0xc0]
1006f2208:     	ldur	x8, [x29, #-0xd0]
1006f220c:     	stur	x8, [x29, #-0xb0]
1006f2210:     	mov	w1, #0x1c               ; =28
1006f2214:     	ldur	x25, [x29, #-0xb0]
1006f2218:     	cbz	x25, 0x1006f226c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x404>
1006f221c:     	ldr	x8, [x25, #0x18]
1006f2220:     	cmp	x8, x23
1006f2224:     	b.eq	0x1006f22e8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x480>
1006f2228:     	mov	x20, x13
1006f222c:     	mov	x0, x23
1006f2230:     	mov	x26, x12
1006f2234:     	mov	x22, x11
1006f2238:     	mov	x24, x21
1006f223c:     	mov	x21, x28
1006f2240:     	mov	x19, x27
1006f2244:     	mov	x28, x10
1006f2248:     	mov	x27, x9
1006f224c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006f2250:     	str	x25, [x0, #0x10]
1006f2254:     	ldr	x8, [x25]
1006f2258:     	add	x8, x8, #0x1
1006f225c:     	str	x8, [x25]
1006f2260:     	ldur	x8, [x29, #-0xb0]
1006f2264:     	cbnz	x8, 0x1006f229c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x434>
1006f2268:     	b	0x1006f22c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x45c>
1006f226c:     	mov	x20, x13
1006f2270:     	mov	x0, x23
1006f2274:     	mov	x26, x12
1006f2278:     	mov	x22, x11
1006f227c:     	mov	x24, x21
1006f2280:     	mov	x21, x28
1006f2284:     	mov	x19, x27
1006f2288:     	mov	x28, x10
1006f228c:     	mov	x27, x9
1006f2290:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006f2294:     	ldur	x8, [x29, #-0xb0]
1006f2298:     	cbz	x8, 0x1006f22c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x45c>
1006f229c:     	ldr	x9, [x8]
1006f22a0:     	subs	x9, x9, #0x1
1006f22a4:     	str	x9, [x8]
1006f22a8:     	b.ne	0x1006f22c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x45c>
1006f22ac:     	ldr	x9, [x8, #0x8]
1006f22b0:     	ldr	x9, [x9, #0x30]
1006f22b4:     	mov	x25, x0
1006f22b8:     	mov	x0, x8
1006f22bc:     	blr	x9
1006f22c0:     	mov	x0, x25
1006f22c4:     	stur	x0, [x29, #-0xb0]
1006f22c8:     	mov	x9, x27
1006f22cc:     	mov	x10, x28
1006f22d0:     	mov	x27, x19
1006f22d4:     	mov	x28, x21
1006f22d8:     	mov	x21, x24
1006f22dc:     	mov	x11, x22
1006f22e0:     	mov	x12, x26
1006f22e4:     	mov	x13, x20
1006f22e8:     	mov	x24, x21
1006f22ec:     	stp	x11, x21, [sp, #0x48]
1006f22f0:     	stp	x12, x11, [sp, #0xb0]
1006f22f4:     	stp	x13, x12, [sp, #0x38]
1006f22f8:     	mov	x22, x13
1006f22fc:     	mov	x21, x28
1006f2300:     	stp	x27, x28, [sp, #0x28]
1006f2304:     	mov	x19, x27
1006f2308:     	mov	x27, x9
1006f230c:     	stp	x10, x9, [sp, #0x18]
1006f2310:     	mov	x28, x10
1006f2314:     	ldp	x26, x8, [sp, #0xc8]
1006f2318:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006f231c:     	add	x1, x1, #0xbc0
1006f2320:     	ldr	x25, [sp, #0xc0]
1006f2324:     	stp	x25, x8, [sp, #0x8]
1006f2328:     	str	x26, [sp]
1006f232c:     	mov	x0, x23
1006f2330:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006f2334:     	adrp	x9, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f2338:     	ldr	x0, [x9, #0x860]
1006f233c:     	cmp	x23, x0
1006f2340:     	b.ne	0x1006f2368 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x500>
1006f2344:     	ldr	x8, [x0]
1006f2348:     	subs	x8, x8, #0x1
1006f234c:     	str	x8, [x0]
1006f2350:     	b.ne	0x1006f2364 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x4fc>
1006f2354:     	ldr	x8, [x0, #0x8]
1006f2358:     	ldr	x8, [x8, #0x30]
1006f235c:     	blr	x8
1006f2360:     	adrp	x9, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f2364:     	str	xzr, [x9, #0x860]
1006f2368:     	ldr	x8, [sp, #0xd8]
1006f236c:     	ldr	x8, [x8, #0x38]
1006f2370:     	ldr	x9, [x8, #0x8]
1006f2374:     	ldp	x23, x9, [x9, #0x28]
1006f2378:     	str	x9, [x8, #0x8]
1006f237c:     	mov	w8, #-0x1               ; =-1
1006f2380:     	str	w8, [x23, #0x40]
1006f2384:     	ldr	x0, [x23, #0x10]
1006f2388:     	cbz	x0, 0x1006f23a0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x538>
1006f238c:     	str	xzr, [x23, #0x10]
1006f2390:     	ldr	x8, [x0]
1006f2394:     	subs	x8, x8, #0x1
1006f2398:     	str	x8, [x0]
1006f239c:     	b.eq	0x1006f2660 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x7f8>
1006f23a0:     	ldr	x8, [x23]
1006f23a4:     	subs	x8, x8, #0x1
1006f23a8:     	str	x8, [x23]
1006f23ac:     	b.ne	0x1006f23c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x558>
1006f23b0:     	ldr	x8, [x23, #0x8]
1006f23b4:     	ldr	x8, [x8, #0x30]
1006f23b8:     	mov	x0, x23
1006f23bc:     	blr	x8
1006f23c0:     	str	xzr, [x23, #0x88]
1006f23c4:     	ldur	q0, [x29, #-0xc0]
1006f23c8:     	str	q0, [sp, #0xe0]
1006f23cc:     	ldur	x8, [x29, #-0xb0]
1006f23d0:     	str	x8, [sp, #0xf0]
1006f23d4:     	stp	xzr, xzr, [x29, #-0xc0]
1006f23d8:     	stur	xzr, [x29, #-0xb0]
1006f23dc:     	cbz	x28, 0x1006f2400 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x598>
1006f23e0:     	ldr	x8, [x28]
1006f23e4:     	subs	x8, x8, #0x1
1006f23e8:     	str	x8, [x28]
1006f23ec:     	b.ne	0x1006f2400 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x598>
1006f23f0:     	ldr	x8, [x28, #0x8]
1006f23f4:     	ldr	x8, [x8, #0x30]
1006f23f8:     	mov	x0, x28
1006f23fc:     	blr	x8
1006f2400:     	mov	x23, x21
1006f2404:     	cbz	x27, 0x1006f2428 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x5c0>
1006f2408:     	ldr	x8, [x27]
1006f240c:     	subs	x8, x8, #0x1
1006f2410:     	str	x8, [x27]
1006f2414:     	b.ne	0x1006f2428 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x5c0>
1006f2418:     	ldr	x8, [x27, #0x8]
1006f241c:     	ldr	x8, [x8, #0x30]
1006f2420:     	mov	x0, x27
1006f2424:     	blr	x8
1006f2428:     	cbz	x19, 0x1006f244c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x5e4>
1006f242c:     	ldr	x8, [x19]
1006f2430:     	subs	x8, x8, #0x1
1006f2434:     	str	x8, [x19]
1006f2438:     	b.ne	0x1006f244c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x5e4>
1006f243c:     	ldr	x8, [x19, #0x8]
1006f2440:     	ldr	x8, [x8, #0x30]
1006f2444:     	mov	x0, x19
1006f2448:     	blr	x8
1006f244c:     	ldr	x19, [sp, #0xd0]
1006f2450:     	cbz	x23, 0x1006f2474 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x60c>
1006f2454:     	ldr	x8, [x23]
1006f2458:     	subs	x8, x8, #0x1
1006f245c:     	str	x8, [x23]
1006f2460:     	b.ne	0x1006f2474 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x60c>
1006f2464:     	ldr	x8, [x23, #0x8]
1006f2468:     	ldr	x8, [x8, #0x30]
1006f246c:     	mov	x0, x23
1006f2470:     	blr	x8
1006f2474:     	cbz	x22, 0x1006f2498 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x630>
1006f2478:     	ldr	x8, [x22]
1006f247c:     	subs	x8, x8, #0x1
1006f2480:     	str	x8, [x22]
1006f2484:     	b.ne	0x1006f2498 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x630>
1006f2488:     	ldr	x8, [x22, #0x8]
1006f248c:     	ldr	x8, [x8, #0x30]
1006f2490:     	mov	x0, x22
1006f2494:     	blr	x8
1006f2498:     	ldr	x0, [sp, #0xb0]
1006f249c:     	cbz	x0, 0x1006f24bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x654>
1006f24a0:     	ldr	x8, [x0]
1006f24a4:     	subs	x8, x8, #0x1
1006f24a8:     	str	x8, [x0]
1006f24ac:     	b.ne	0x1006f24bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x654>
1006f24b0:     	ldr	x8, [x0, #0x8]
1006f24b4:     	ldr	x8, [x8, #0x30]
1006f24b8:     	blr	x8
1006f24bc:     	ldr	x0, [sp, #0xb8]
1006f24c0:     	cbz	x0, 0x1006f24e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x678>
1006f24c4:     	ldr	x8, [x0]
1006f24c8:     	subs	x8, x8, #0x1
1006f24cc:     	str	x8, [x0]
1006f24d0:     	b.ne	0x1006f24e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x678>
1006f24d4:     	ldr	x8, [x0, #0x8]
1006f24d8:     	ldr	x8, [x8, #0x30]
1006f24dc:     	blr	x8
1006f24e0:     	ldr	x22, [sp, #0xd8]
1006f24e4:     	cbz	x24, 0x1006f2508 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x6a0>
1006f24e8:     	ldr	x8, [x24]
1006f24ec:     	subs	x8, x8, #0x1
1006f24f0:     	str	x8, [x24]
1006f24f4:     	b.ne	0x1006f2508 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x6a0>
1006f24f8:     	ldr	x8, [x24, #0x8]
1006f24fc:     	ldr	x8, [x8, #0x30]
1006f2500:     	mov	x0, x24
1006f2504:     	blr	x8
1006f2508:     	ldr	q0, [sp, #0xe0]
1006f250c:     	stur	q0, [x29, #-0xc0]
1006f2510:     	ldr	x8, [sp, #0xf0]
1006f2514:     	stur	x8, [x29, #-0xb0]
1006f2518:     	ldr	x8, [x26]
1006f251c:     	subs	x8, x8, #0x1
1006f2520:     	str	x8, [x26]
1006f2524:     	b.eq	0x1006f260c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x7a4>
1006f2528:     	ldr	x8, [x25]
1006f252c:     	subs	x8, x8, #0x1
1006f2530:     	str	x8, [x25]
1006f2534:     	b.eq	0x1006f262c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x7c4>
1006f2538:     	ldr	x8, [x19]
1006f253c:     	subs	x8, x8, #0x1
1006f2540:     	str	x8, [x19]
1006f2544:     	b.eq	0x1006f264c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x7e4>
1006f2548:     	ldur	x8, [x29, #-0xb0]
1006f254c:     	ldp	x0, x20, [x22, #0x60]
1006f2550:     	ldr	x19, [x22, #0x70]
1006f2554:     	ldur	q0, [x29, #-0xc0]
1006f2558:     	str	q0, [x22, #0x60]
1006f255c:     	str	x8, [x22, #0x70]
1006f2560:     	cbz	x0, 0x1006f2580 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x718>
1006f2564:     	ldr	x8, [x0]
1006f2568:     	subs	x8, x8, #0x1
1006f256c:     	str	x8, [x0]
1006f2570:     	b.ne	0x1006f2580 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x718>
1006f2574:     	ldr	x8, [x0, #0x8]
1006f2578:     	ldr	x8, [x8, #0x30]
1006f257c:     	blr	x8
1006f2580:     	cbz	x20, 0x1006f25a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x73c>
1006f2584:     	ldr	x8, [x20]
1006f2588:     	subs	x8, x8, #0x1
1006f258c:     	str	x8, [x20]
1006f2590:     	b.ne	0x1006f25a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x73c>
1006f2594:     	ldr	x8, [x20, #0x8]
1006f2598:     	ldr	x8, [x8, #0x30]
1006f259c:     	mov	x0, x20
1006f25a0:     	blr	x8
1006f25a4:     	mov	x0, #0x0                ; =0
1006f25a8:     	cbz	x19, 0x1006f25d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x76c>
1006f25ac:     	ldr	x8, [x19]
1006f25b0:     	subs	x8, x8, #0x1
1006f25b4:     	str	x8, [x19]
1006f25b8:     	b.ne	0x1006f25d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x76c>
1006f25bc:     	ldr	x8, [x19, #0x8]
1006f25c0:     	ldr	x8, [x8, #0x30]
1006f25c4:     	mov	x20, x0
1006f25c8:     	mov	x0, x19
1006f25cc:     	blr	x8
1006f25d0:     	mov	x0, x20
1006f25d4:     	ldur	x8, [x29, #-0x68]
1006f25d8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f25dc:     	ldr	x9, [x9, #0x10]
1006f25e0:     	ldr	x9, [x9]
1006f25e4:     	cmp	x9, x8
1006f25e8:     	b.ne	0x1006f3f20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x20b8>
1006f25ec:     	add	sp, sp, #0x210
1006f25f0:     	ldp	x29, x30, [sp, #0x50]
1006f25f4:     	ldp	x20, x19, [sp, #0x40]
1006f25f8:     	ldp	x22, x21, [sp, #0x30]
1006f25fc:     	ldp	x24, x23, [sp, #0x20]
1006f2600:     	ldp	x26, x25, [sp, #0x10]
1006f2604:     	ldp	x28, x27, [sp], #0x60
1006f2608:     	ret
1006f260c:     	ldr	x8, [x26, #0x8]
1006f2610:     	ldr	x8, [x8, #0x30]
1006f2614:     	mov	x0, x26
1006f2618:     	blr	x8
1006f261c:     	ldr	x8, [x25]
1006f2620:     	subs	x8, x8, #0x1
1006f2624:     	str	x8, [x25]
1006f2628:     	b.ne	0x1006f2538 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x6d0>
1006f262c:     	ldr	x8, [x25, #0x8]
1006f2630:     	ldr	x8, [x8, #0x30]
1006f2634:     	mov	x0, x25
1006f2638:     	blr	x8
1006f263c:     	ldr	x8, [x19]
1006f2640:     	subs	x8, x8, #0x1
1006f2644:     	str	x8, [x19]
1006f2648:     	b.ne	0x1006f2548 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x6e0>
1006f264c:     	ldr	x8, [x19, #0x8]
1006f2650:     	ldr	x8, [x8, #0x30]
1006f2654:     	mov	x0, x19
1006f2658:     	blr	x8
1006f265c:     	b	0x1006f2548 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x6e0>
1006f2660:     	ldr	x8, [x0, #0x8]
1006f2664:     	ldr	x8, [x8, #0x30]
1006f2668:     	blr	x8
1006f266c:     	ldr	x8, [x23]
1006f2670:     	subs	x8, x8, #0x1
1006f2674:     	str	x8, [x23]
1006f2678:     	b.ne	0x1006f23c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x558>
1006f267c:     	b	0x1006f23b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x548>
1006f2680:     	ldr	x8, [x20, #0x8]
1006f2684:     	ldr	x8, [x8, #0x30]
1006f2688:     	mov	x0, x20
1006f268c:     	blr	x8
1006f2690:     	cbnz	x24, 0x1006f2048 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1e0>
1006f2694:     	ldr	q0, [x22, #0x60]
1006f2698:     	stur	q0, [x29, #-0xc0]
1006f269c:     	ldr	x8, [x22, #0x70]
1006f26a0:     	stur	x8, [x29, #-0xb0]
1006f26a4:     	stp	xzr, xzr, [x22, #0x68]
1006f26a8:     	str	xzr, [x22, #0x60]
1006f26ac:     	ldr	x8, [x21]
1006f26b0:     	subs	x8, x8, #0x1
1006f26b4:     	str	x8, [x21]
1006f26b8:     	b.ne	0x1006f21d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x368>
1006f26bc:     	ldr	x8, [x21, #0x8]
1006f26c0:     	ldr	x8, [x8, #0x30]
1006f26c4:     	mov	x0, x21
1006f26c8:     	blr	x8
1006f26cc:     	b	0x1006f21d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x368>
1006f26d0:     	ldr	x0, [sp, #0xa0]
1006f26d4:     	ldur	q0, [x29, #-0xc0]
1006f26d8:     	stur	q0, [x29, #-0x80]
1006f26dc:     	ldur	x8, [x29, #-0xb0]
1006f26e0:     	stur	x8, [x29, #-0x70]
1006f26e4:     	stp	xzr, xzr, [x29, #-0xb8]
1006f26e8:     	stur	xzr, [x29, #-0xc0]
1006f26ec:     	ldr	x8, [x20]
1006f26f0:     	subs	x8, x8, #0x1
1006f26f4:     	str	x8, [x20]
1006f26f8:     	b.ne	0x1006f2714 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x8ac>
1006f26fc:     	ldr	x8, [x20, #0x8]
1006f2700:     	ldr	x8, [x8, #0x30]
1006f2704:     	mov	x21, x0
1006f2708:     	mov	x0, x20
1006f270c:     	blr	x8
1006f2710:     	mov	x0, x21
1006f2714:     	ldur	q0, [x29, #-0x80]
1006f2718:     	stur	q0, [x29, #-0xe0]
1006f271c:     	ldur	x8, [x29, #-0x70]
1006f2720:     	stur	x8, [x29, #-0xd0]
1006f2724:     	stp	xzr, xzr, [x29, #-0xb8]
1006f2728:     	stur	xzr, [x29, #-0xc0]
1006f272c:     	ldr	x9, [sp, #0xa8]
1006f2730:     	cbz	x9, 0x1006f275c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x8f4>
1006f2734:     	ldr	x8, [x9]
1006f2738:     	subs	x8, x8, #0x1
1006f273c:     	str	x8, [x9]
1006f2740:     	b.ne	0x1006f275c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x8f4>
1006f2744:     	ldr	x8, [x9, #0x8]
1006f2748:     	ldr	x8, [x8, #0x30]
1006f274c:     	mov	x20, x0
1006f2750:     	mov	x0, x9
1006f2754:     	blr	x8
1006f2758:     	mov	x0, x20
1006f275c:     	cbz	x0, 0x1006f21e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x378>
1006f2760:     	ldr	x8, [x0]
1006f2764:     	subs	x8, x8, #0x1
1006f2768:     	str	x8, [x0]
1006f276c:     	b.ne	0x1006f21e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x378>
1006f2770:     	ldr	x8, [x0, #0x8]
1006f2774:     	ldr	x8, [x8, #0x30]
1006f2778:     	blr	x8
1006f277c:     	b	0x1006f21e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x378>
1006f2780:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f2784:     	ldr	x24, [x24, #0x288]
1006f2788:     	ldr	x8, [x24, #0xa8]
1006f278c:     	lsr	x9, x8, #10
1006f2790:     	and	x9, x9, #0x10
1006f2794:     	and	x8, x8, #0x10
1006f2798:     	add	x20, x9, x8
1006f279c:     	ldr	x8, [x24, #0x20]
1006f27a0:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1006f27a4:     	add	x9, x9, #0x308
1006f27a8:     	ldr	x9, [x9]
1006f27ac:     	add	x1, x20, x8
1006f27b0:     	mov	x0, #0x0                ; =0
1006f27b4:     	blr	x9
1006f27b8:     	add	x20, x0, x20
1006f27bc:     	stp	xzr, xzr, [x0]
1006f27c0:     	mov	x0, x20
1006f27c4:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1006f27c8:     	str	x24, [x20, #0x8]
1006f27cc:     	ldrb	w8, [x24, #0xa9]
1006f27d0:     	tbz	w8, #0x1, 0x1006f27e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x978>
1006f27d4:     	ldr	x8, [x24]
1006f27d8:     	add	x8, x8, #0x1
1006f27dc:     	str	x8, [x24]
1006f27e0:     	mov	w8, #0x1                ; =1
1006f27e4:     	str	x8, [x20]
1006f27e8:     	str	xzr, [x20, #0x10]
1006f27ec:     	ldr	x8, [x21]
1006f27f0:     	add	x8, x8, #0x1
1006f27f4:     	str	x8, [x21]
1006f27f8:     	str	x21, [x20, #0x18]
1006f27fc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f2800:     	ldr	x9, [x9, #0x358]
1006f2804:     	sub	x10, x20, #0x10
1006f2808:     	ldr	x9, [x9, #0x270]
1006f280c:     	ldr	x9, [x9, #0x10]
1006f2810:     	ldr	x9, [x9, #0x2e8]
1006f2814:     	ldr	x11, [x9, #0x8]
1006f2818:     	str	x10, [x11]
1006f281c:     	ldur	x12, [x20, #-0x8]
1006f2820:     	and	x12, x12, #0x3
1006f2824:     	orr	x11, x12, x11
1006f2828:     	stp	x9, x11, [x20, #-0x10]
1006f282c:     	str	x10, [x9, #0x8]
1006f2830:     	subs	x8, x8, #0x1
1006f2834:     	str	x8, [x21]
1006f2838:     	b.ne	0x1006f2084 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x21c>
1006f283c:     	b	0x1006f2074 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x20c>
1006f2840:     	ldr	x8, [x20, #0x8]
1006f2844:     	ldr	x8, [x8, #0x30]
1006f2848:     	mov	x0, x20
1006f284c:     	blr	x8
1006f2850:     	ldr	x8, [sp, #0xa8]
1006f2854:     	ldr	x8, [x8]
1006f2858:     	cbnz	x8, 0x1006f20e8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x280>
1006f285c:     	ldr	x0, [sp, #0xa8]
1006f2860:     	ldr	x8, [x0, #0x8]
1006f2864:     	ldr	x8, [x8, #0x30]
1006f2868:     	blr	x8
1006f286c:     	ldr	x8, [sp, #0xa0]
1006f2870:     	ldr	x8, [x8]
1006f2874:     	cbnz	x8, 0x1006f20f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x28c>
1006f2878:     	ldr	x0, [sp, #0xa0]
1006f287c:     	ldr	x8, [x0, #0x8]
1006f2880:     	ldr	x8, [x8, #0x30]
1006f2884:     	blr	x8
1006f2888:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
1006f288c:     	cbnz	x0, 0x1006f20fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x294>
1006f2890:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f2894:     	ldr	x2, [x8, #0x970]
1006f2898:     	b	0x1006f3230 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x13c8>
1006f289c:     	ldr	x8, [x21]
1006f28a0:     	subs	x8, x8, #0x1
1006f28a4:     	str	x8, [x21]
1006f28a8:     	b.ne	0x1006f28bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xa54>
1006f28ac:     	ldr	x8, [x21, #0x8]
1006f28b0:     	ldr	x8, [x8, #0x30]
1006f28b4:     	mov	x0, x21
1006f28b8:     	blr	x8
1006f28bc:     	bl	0x1006f4680 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$valid_id>
1006f28c0:     	cbz	x0, 0x1006f3228 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x13c0>
1006f28c4:     	mov	x1, x0
1006f28c8:     	mov	w8, #0x1d               ; =29
1006f28cc:     	str	w8, [x23, #0x28]
1006f28d0:     	mov	x0, x22
1006f28d4:     	ldr	x2, [sp, #0xa0]
1006f28d8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006f28dc:     	mov	x21, x0
1006f28e0:     	cbz	x0, 0x1006f2cd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xe70>
1006f28e4:     	sub	x9, x29, #0x80
1006f28e8:     	mov	w8, #0x1d               ; =29
1006f28ec:     	str	w8, [x23, #0x28]
1006f28f0:     	stur	x21, [x29, #-0x80]
1006f28f4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f28f8:     	add	x8, x8, #0x980
1006f28fc:     	ldr	q0, [x8]
1006f2900:     	stur	q0, [x9, #0x8]
1006f2904:     	sub	x2, x29, #0x80
1006f2908:     	mov	x0, x22
1006f290c:     	mov	x1, x20
1006f2910:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006f2914:     	ldr	x8, [x21]
1006f2918:     	subs	x8, x8, #0x1
1006f291c:     	str	x8, [x21]
1006f2920:     	b.ne	0x1006f293c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xad4>
1006f2924:     	ldr	x8, [x21, #0x8]
1006f2928:     	ldr	x8, [x8, #0x30]
1006f292c:     	mov	x20, x0
1006f2930:     	mov	x0, x21
1006f2934:     	blr	x8
1006f2938:     	mov	x0, x20
1006f293c:     	cbz	x0, 0x1006f2cd4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xe6c>
1006f2940:     	ldr	x8, [x0]
1006f2944:     	subs	x8, x8, #0x1
1006f2948:     	str	x8, [x0]
1006f294c:     	b.ne	0x1006f295c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xaf4>
1006f2950:     	ldr	x8, [x0, #0x8]
1006f2954:     	ldr	x8, [x8, #0x30]
1006f2958:     	blr	x8
1006f295c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f2960:     	ldr	x2, [x8, #0x8f8]
1006f2964:     	mov	x0, x22
1006f2968:     	ldr	x1, [sp, #0xc8]
1006f296c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f2970:     	mov	x21, x0
1006f2974:     	cbz	x0, 0x1006f2d88 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xf20>
1006f2978:     	adrp	x25, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f297c:     	add	x25, x25, #0x990
1006f2980:     	ldp	x24, x27, [x25]
1006f2984:     	mov	w0, #0x4                ; =4
1006f2988:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006f298c:     	mov	x20, x0
1006f2990:     	mov	x1, x24
1006f2994:     	mov	x2, x27
1006f2998:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f299c:     	ldr	x1, [x25, #0x10]
1006f29a0:     	mov	x0, x20
1006f29a4:     	ldr	x2, [sp, #0xa8]
1006f29a8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f29ac:     	ldr	x1, [x25, #0x18]
1006f29b0:     	mov	x0, x20
1006f29b4:     	ldr	x2, [sp, #0xa0]
1006f29b8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f29bc:     	ldr	x24, [x25, #0x20]
1006f29c0:     	ldr	x2, [x26, #0x160]
1006f29c4:     	mov	x0, x22
1006f29c8:     	mov	x1, x19
1006f29cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f29d0:     	cbz	x0, 0x1006f2d10 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xea8>
1006f29d4:     	mov	x27, x0
1006f29d8:     	mov	w8, #0x1e               ; =30
1006f29dc:     	str	w8, [x23, #0x28]
1006f29e0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f29e4:     	ldr	x2, [x8, #0x9b8]
1006f29e8:     	mov	x0, x22
1006f29ec:     	mov	x1, x27
1006f29f0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006f29f4:     	mov	x28, x0
1006f29f8:     	ldr	x8, [x27]
1006f29fc:     	subs	x8, x8, #0x1
1006f2a00:     	str	x8, [x27]
1006f2a04:     	b.ne	0x1006f2a18 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xbb0>
1006f2a08:     	ldr	x8, [x27, #0x8]
1006f2a0c:     	ldr	x8, [x8, #0x30]
1006f2a10:     	mov	x0, x27
1006f2a14:     	blr	x8
1006f2a18:     	cbz	x28, 0x1006f2d10 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xea8>
1006f2a1c:     	mov	x0, x20
1006f2a20:     	mov	x1, x24
1006f2a24:     	mov	x2, x28
1006f2a28:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f2a2c:     	ldr	x8, [x28]
1006f2a30:     	subs	x8, x8, #0x1
1006f2a34:     	str	x8, [x28]
1006f2a38:     	b.ne	0x1006f2a4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xbe4>
1006f2a3c:     	ldr	x8, [x28, #0x8]
1006f2a40:     	ldr	x8, [x8, #0x30]
1006f2a44:     	mov	x0, x28
1006f2a48:     	blr	x8
1006f2a4c:     	mov	w8, #0x1e               ; =30
1006f2a50:     	str	w8, [x23, #0x28]
1006f2a54:     	ldr	x8, [sp, #0xc0]
1006f2a58:     	stp	x8, x20, [x29, #-0x80]
1006f2a5c:     	sub	x2, x29, #0x80
1006f2a60:     	mov	x0, x22
1006f2a64:     	mov	x1, x21
1006f2a68:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006f2a6c:     	mov	x27, x0
1006f2a70:     	ldr	x8, [x21]
1006f2a74:     	subs	x8, x8, #0x1
1006f2a78:     	str	x8, [x21]
1006f2a7c:     	b.eq	0x1006f2dbc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xf54>
1006f2a80:     	ldr	x8, [x20]
1006f2a84:     	subs	x8, x8, #0x1
1006f2a88:     	str	x8, [x20]
1006f2a8c:     	b.eq	0x1006f2ddc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xf74>
1006f2a90:     	cbz	x27, 0x1006f2df0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xf88>
1006f2a94:     	mov	x0, x22
1006f2a98:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006f2a9c:     	mov	x28, x0
1006f2aa0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f2aa4:     	ldr	x2, [x8, #0x938]
1006f2aa8:     	mov	x0, x22
1006f2aac:     	ldr	x1, [sp, #0xc8]
1006f2ab0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f2ab4:     	cbz	x0, 0x1006f2e08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xfa0>
1006f2ab8:     	mov	x25, x0
1006f2abc:     	ldr	x2, [x26, #0xb0]
1006f2ac0:     	mov	x0, x22
1006f2ac4:     	mov	x1, x25
1006f2ac8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006f2acc:     	cbz	x0, 0x1006f2e44 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xfdc>
1006f2ad0:     	mov	x20, x0
1006f2ad4:     	mov	w8, #0x20               ; =32
1006f2ad8:     	str	w8, [x23, #0x28]
1006f2adc:     	mov	x0, x22
1006f2ae0:     	mov	x1, x20
1006f2ae4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006f2ae8:     	mov	x24, x0
1006f2aec:     	ldr	x8, [x20]
1006f2af0:     	subs	x8, x8, #0x1
1006f2af4:     	str	x8, [x20]
1006f2af8:     	b.ne	0x1006f2b0c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xca4>
1006f2afc:     	ldr	x8, [x20, #0x8]
1006f2b00:     	ldr	x8, [x8, #0x30]
1006f2b04:     	mov	x0, x20
1006f2b08:     	blr	x8
1006f2b0c:     	cbz	x24, 0x1006f2e48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xfe0>
1006f2b10:     	ldr	x2, [x26, #0xb8]
1006f2b14:     	mov	x0, x22
1006f2b18:     	mov	x1, x25
1006f2b1c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006f2b20:     	cbz	x0, 0x1006f2e48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xfe0>
1006f2b24:     	mov	x20, x0
1006f2b28:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f2b2c:     	ldr	x2, [x8, #0x9c0]
1006f2b30:     	mov	x0, x22
1006f2b34:     	mov	x1, x27
1006f2b38:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f2b3c:     	str	x25, [sp, #0x88]
1006f2b40:     	cbnz	x0, 0x1006f3280 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1418>
1006f2b44:     	mov	x21, #0x0               ; =0
1006f2b48:     	mov	x9, #0x0                ; =0
1006f2b4c:     	mov	x10, #0x0               ; =0
1006f2b50:     	mov	x25, #0x0               ; =0
1006f2b54:     	ldr	q0, [x22, #0x60]
1006f2b58:     	stur	q0, [x29, #-0xc0]
1006f2b5c:     	ldr	x8, [x22, #0x70]
1006f2b60:     	stur	x8, [x29, #-0xb0]
1006f2b64:     	stp	xzr, xzr, [x22, #0x68]
1006f2b68:     	str	xzr, [x22, #0x60]
1006f2b6c:     	mov	w1, #0x21               ; =33
1006f2b70:     	str	x25, [sp, #0x90]
1006f2b74:     	stp	x10, x9, [sp, #0xb0]
1006f2b78:     	ldur	q0, [x29, #-0xc0]
1006f2b7c:     	str	q0, [sp, #0x140]
1006f2b80:     	ldur	x8, [x29, #-0xb0]
1006f2b84:     	str	x8, [sp, #0x150]
1006f2b88:     	stp	xzr, xzr, [x29, #-0xb8]
1006f2b8c:     	stur	xzr, [x29, #-0xc0]
1006f2b90:     	ldr	x9, [x22, #0x140]
1006f2b94:     	mov	x26, x20
1006f2b98:     	cbz	x9, 0x1006f2ba8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xd40>
1006f2b9c:     	ldr	x8, [x9]
1006f2ba0:     	add	x8, x8, #0x1
1006f2ba4:     	str	x8, [x9]
1006f2ba8:     	str	x9, [sp, #0x80]
1006f2bac:     	ldr	x25, [sp, #0x150]
1006f2bb0:     	mov	x0, x23
1006f2bb4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006f2bb8:     	cbz	x25, 0x1006f2bcc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xd64>
1006f2bbc:     	str	x25, [x0, #0x10]
1006f2bc0:     	ldr	x8, [x25]
1006f2bc4:     	add	x8, x8, #0x1
1006f2bc8:     	str	x8, [x25]
1006f2bcc:     	ldr	x8, [sp, #0x150]
1006f2bd0:     	cbz	x8, 0x1006f2bfc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xd94>
1006f2bd4:     	ldr	x9, [x8]
1006f2bd8:     	subs	x9, x9, #0x1
1006f2bdc:     	str	x9, [x8]
1006f2be0:     	b.ne	0x1006f2bfc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xd94>
1006f2be4:     	ldr	x9, [x8, #0x8]
1006f2be8:     	ldr	x9, [x9, #0x30]
1006f2bec:     	mov	x25, x0
1006f2bf0:     	mov	x0, x8
1006f2bf4:     	blr	x9
1006f2bf8:     	mov	x0, x25
1006f2bfc:     	str	x0, [sp, #0x150]
1006f2c00:     	add	x1, sp, #0x140
1006f2c04:     	mov	x0, x22
1006f2c08:     	bl	0x1006f5428 <_PUBLISH_CURRENT_EXCEPTION>
1006f2c0c:     	ldr	x8, [x22, #0x140]
1006f2c10:     	ldr	x1, [x8, #0x8]
1006f2c14:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f2c18:     	ldr	x8, [x8, #0xc0]
1006f2c1c:     	ldr	x2, [x8]
1006f2c20:     	mov	x0, x22
1006f2c24:     	bl	0x1006f5568 <_EXCEPTION_MATCH_BOOL>
1006f2c28:     	str	w0, [sp, #0x98]
1006f2c2c:     	cbz	w0, 0x1006f2e84 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x101c>
1006f2c30:     	ldr	x8, [x22, #0x140]
1006f2c34:     	ldr	x9, [x8, #0x8]
1006f2c38:     	ldr	x10, [x8, #0x28]
1006f2c3c:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f2c40:     	ldr	x11, [x11, #0x388]
1006f2c44:     	cmp	x10, #0x0
1006f2c48:     	csel	x10, x11, x10, eq
1006f2c4c:     	mov	w11, #0x20              ; =32
1006f2c50:     	str	w11, [x23, #0x28]
1006f2c54:     	stp	x9, x8, [x29, #-0xa0]
1006f2c58:     	stur	x10, [x29, #-0x90]
1006f2c5c:     	sub	x2, x29, #0xa0
1006f2c60:     	mov	x0, x22
1006f2c64:     	mov	x1, x26
1006f2c68:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006f2c6c:     	cbz	x0, 0x1006f2cac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xe44>
1006f2c70:     	mov	x26, x0
1006f2c74:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006f2c78:     	ldr	x8, [x26]
1006f2c7c:     	subs	x8, x8, #0x1
1006f2c80:     	str	x8, [x26]
1006f2c84:     	b.ne	0x1006f2ca0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xe38>
1006f2c88:     	ldr	x8, [x26, #0x8]
1006f2c8c:     	ldr	x8, [x8, #0x30]
1006f2c90:     	str	w0, [sp, #0x78]
1006f2c94:     	mov	x0, x26
1006f2c98:     	blr	x8
1006f2c9c:     	ldr	w0, [sp, #0x78]
1006f2ca0:     	cbz	w0, 0x1006f2ee8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1080>
1006f2ca4:     	cmn	w0, #0x1
1006f2ca8:     	b.ne	0x1006f3120 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x12b8>
1006f2cac:     	ldr	q0, [x22, #0x60]
1006f2cb0:     	stur	q0, [x29, #-0xc0]
1006f2cb4:     	ldr	x8, [x22, #0x70]
1006f2cb8:     	stur	x8, [x29, #-0xb0]
1006f2cbc:     	stp	xzr, xzr, [x22, #0x68]
1006f2cc0:     	str	xzr, [x22, #0x60]
1006f2cc4:     	mov	w1, #0x20               ; =32
1006f2cc8:     	ldr	x25, [sp, #0x88]
1006f2ccc:     	mov	x26, x20
1006f2cd0:     	b	0x1006f2f24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x10bc>
1006f2cd4:     	mov	x21, #0x0               ; =0
1006f2cd8:     	mov	x11, #0x0               ; =0
1006f2cdc:     	mov	x12, #0x0               ; =0
1006f2ce0:     	mov	x13, #0x0               ; =0
1006f2ce4:     	mov	x28, #0x0               ; =0
1006f2ce8:     	mov	x27, #0x0               ; =0
1006f2cec:     	ldr	q0, [x22, #0x60]
1006f2cf0:     	stur	q0, [x29, #-0xc0]
1006f2cf4:     	ldr	x8, [x22, #0x70]
1006f2cf8:     	stur	x8, [x29, #-0xb0]
1006f2cfc:     	stp	xzr, xzr, [x22, #0x68]
1006f2d00:     	str	xzr, [x22, #0x60]
1006f2d04:     	mov	w1, #0x1d               ; =29
1006f2d08:     	ldp	x9, x10, [sp, #0xa0]
1006f2d0c:     	b	0x1006f2214 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x3ac>
1006f2d10:     	ldr	q0, [x22, #0x60]
1006f2d14:     	stur	q0, [x29, #-0xc0]
1006f2d18:     	ldr	x8, [x22, #0x70]
1006f2d1c:     	stur	x8, [x29, #-0xb0]
1006f2d20:     	stp	xzr, xzr, [x22, #0x68]
1006f2d24:     	str	xzr, [x22, #0x60]
1006f2d28:     	ldr	x8, [x21]
1006f2d2c:     	subs	x8, x8, #0x1
1006f2d30:     	str	x8, [x21]
1006f2d34:     	b.ne	0x1006f2d48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xee0>
1006f2d38:     	ldr	x8, [x21, #0x8]
1006f2d3c:     	ldr	x8, [x8, #0x30]
1006f2d40:     	mov	x0, x21
1006f2d44:     	blr	x8
1006f2d48:     	ldr	x8, [x20]
1006f2d4c:     	subs	x8, x8, #0x1
1006f2d50:     	str	x8, [x20]
1006f2d54:     	b.ne	0x1006f2d68 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xf00>
1006f2d58:     	ldr	x8, [x20, #0x8]
1006f2d5c:     	ldr	x8, [x8, #0x30]
1006f2d60:     	mov	x0, x20
1006f2d64:     	blr	x8
1006f2d68:     	mov	x21, #0x0               ; =0
1006f2d6c:     	mov	x11, #0x0               ; =0
1006f2d70:     	mov	x12, #0x0               ; =0
1006f2d74:     	mov	x13, #0x0               ; =0
1006f2d78:     	mov	x28, #0x0               ; =0
1006f2d7c:     	mov	x27, #0x0               ; =0
1006f2d80:     	mov	w1, #0x1e               ; =30
1006f2d84:     	b	0x1006f2d08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xea0>
1006f2d88:     	mov	x11, #0x0               ; =0
1006f2d8c:     	mov	x12, #0x0               ; =0
1006f2d90:     	mov	x13, #0x0               ; =0
1006f2d94:     	mov	x28, #0x0               ; =0
1006f2d98:     	mov	x27, #0x0               ; =0
1006f2d9c:     	ldr	q0, [x22, #0x60]
1006f2da0:     	stur	q0, [x29, #-0xc0]
1006f2da4:     	ldr	x8, [x22, #0x70]
1006f2da8:     	stur	x8, [x29, #-0xb0]
1006f2dac:     	stp	xzr, xzr, [x22, #0x68]
1006f2db0:     	str	xzr, [x22, #0x60]
1006f2db4:     	mov	w1, #0x1e               ; =30
1006f2db8:     	b	0x1006f2d08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xea0>
1006f2dbc:     	ldr	x8, [x21, #0x8]
1006f2dc0:     	ldr	x8, [x8, #0x30]
1006f2dc4:     	mov	x0, x21
1006f2dc8:     	blr	x8
1006f2dcc:     	ldr	x8, [x20]
1006f2dd0:     	subs	x8, x8, #0x1
1006f2dd4:     	str	x8, [x20]
1006f2dd8:     	b.ne	0x1006f2a90 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xc28>
1006f2ddc:     	ldr	x8, [x20, #0x8]
1006f2de0:     	ldr	x8, [x8, #0x30]
1006f2de4:     	mov	x0, x20
1006f2de8:     	blr	x8
1006f2dec:     	cbnz	x27, 0x1006f2a94 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xc2c>
1006f2df0:     	mov	x21, #0x0               ; =0
1006f2df4:     	mov	x11, #0x0               ; =0
1006f2df8:     	mov	x12, #0x0               ; =0
1006f2dfc:     	mov	x13, #0x0               ; =0
1006f2e00:     	mov	x28, #0x0               ; =0
1006f2e04:     	b	0x1006f2d9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xf34>
1006f2e08:     	mov	x13, #0x0               ; =0
1006f2e0c:     	mov	x12, #0x0               ; =0
1006f2e10:     	mov	x11, #0x0               ; =0
1006f2e14:     	mov	x21, #0x0               ; =0
1006f2e18:     	ldr	q0, [x22, #0x60]
1006f2e1c:     	stur	q0, [x29, #-0xc0]
1006f2e20:     	ldr	x8, [x22, #0x70]
1006f2e24:     	stur	x8, [x29, #-0xb0]
1006f2e28:     	stp	xzr, xzr, [x22, #0x68]
1006f2e2c:     	str	xzr, [x22, #0x60]
1006f2e30:     	str	x8, [sp, #0x110]
1006f2e34:     	ldur	q0, [x29, #-0xc0]
1006f2e38:     	str	q0, [sp, #0x100]
1006f2e3c:     	mov	w1, #0x20               ; =32
1006f2e40:     	b	0x1006f30bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1254>
1006f2e44:     	mov	x24, #0x0               ; =0
1006f2e48:     	mov	x8, x22
1006f2e4c:     	ldr	x9, [x8, #0x60]!
1006f2e50:     	stur	x9, [x29, #-0xc0]
1006f2e54:     	mov	x13, #0x0               ; =0
1006f2e58:     	mov	x12, #0x0               ; =0
1006f2e5c:     	mov	x11, #0x0               ; =0
1006f2e60:     	mov	x21, #0x0               ; =0
1006f2e64:     	mov	x26, #0x0               ; =0
1006f2e68:     	ldp	x9, x10, [x22, #0x68]
1006f2e6c:     	stp	x9, x10, [x29, #-0xb8]
1006f2e70:     	stp	xzr, xzr, [x8, #0x8]
1006f2e74:     	str	xzr, [x8]
1006f2e78:     	mov	w1, #0x20               ; =32
1006f2e7c:     	ldp	x9, x10, [sp, #0xa0]
1006f2e80:     	b	0x1006f2fac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1144>
1006f2e84:     	sub	x1, x29, #0xc0
1006f2e88:     	mov	x0, x22
1006f2e8c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006f2e90:     	tbz	w0, #0x0, 0x1006f4334 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x24cc>
1006f2e94:     	mov	w1, #0x0                ; =0
1006f2e98:     	ldur	x8, [x29, #-0xb0]
1006f2e9c:     	cbz	x8, 0x1006f2eb4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x104c>
1006f2ea0:     	ldr	x9, [x8, #0x18]
1006f2ea4:     	cmp	x9, x23
1006f2ea8:     	b.ne	0x1006f2eb4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x104c>
1006f2eac:     	ldr	w8, [x8, #0x24]
1006f2eb0:     	str	w8, [x23, #0x28]
1006f2eb4:     	ldr	x25, [sp, #0x88]
1006f2eb8:     	b	0x1006f2f24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x10bc>
1006f2ebc:     	sub	x1, x29, #0xc0
1006f2ec0:     	sub	x2, x29, #0x80
1006f2ec4:     	mov	x0, x22
1006f2ec8:     	bl	0x102498344 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind.cold.2>
1006f2ecc:     	ldur	x0, [x29, #-0x80]
1006f2ed0:     	b	0x1006f26d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x86c>
1006f2ed4:     	sub	x2, x29, #0x80
1006f2ed8:     	mov	x0, x22
1006f2edc:     	bl	0x1024982dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind.cold.1>
1006f2ee0:     	ldur	x0, [x29, #-0x80]
1006f2ee4:     	b	0x1006f26d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x86c>
1006f2ee8:     	sub	x1, x29, #0xc0
1006f2eec:     	mov	x0, x22
1006f2ef0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006f2ef4:     	tbz	w0, #0x0, 0x1006f4384 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x251c>
1006f2ef8:     	mov	w1, #0x0                ; =0
1006f2efc:     	ldur	x8, [x29, #-0xb0]
1006f2f00:     	cbz	x8, 0x1006f2f18 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x10b0>
1006f2f04:     	ldr	x9, [x8, #0x18]
1006f2f08:     	cmp	x9, x23
1006f2f0c:     	b.ne	0x1006f2f18 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x10b0>
1006f2f10:     	ldr	w8, [x8, #0x24]
1006f2f14:     	str	w8, [x23, #0x28]
1006f2f18:     	ldr	x25, [sp, #0x88]
1006f2f1c:     	mov	x26, x20
1006f2f20:     	ldr	x22, [sp, #0xd8]
1006f2f24:     	ldr	x9, [sp, #0x80]
1006f2f28:     	ldur	q0, [x29, #-0xc0]
1006f2f2c:     	stur	q0, [x29, #-0xa0]
1006f2f30:     	ldur	x8, [x29, #-0xb0]
1006f2f34:     	stur	x8, [x29, #-0x90]
1006f2f38:     	stp	xzr, xzr, [x29, #-0xb8]
1006f2f3c:     	stur	xzr, [x29, #-0xc0]
1006f2f40:     	ldr	x0, [x22, #0x140]
1006f2f44:     	str	x9, [x22, #0x140]
1006f2f48:     	cbz	x0, 0x1006f2f70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1108>
1006f2f4c:     	ldr	x8, [x0]
1006f2f50:     	subs	x8, x8, #0x1
1006f2f54:     	str	x8, [x0]
1006f2f58:     	b.ne	0x1006f2f70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1108>
1006f2f5c:     	ldr	x8, [x0, #0x8]
1006f2f60:     	ldr	x8, [x8, #0x30]
1006f2f64:     	mov	x20, x1
1006f2f68:     	blr	x8
1006f2f6c:     	mov	x1, x20
1006f2f70:     	ldur	q0, [x29, #-0xa0]
1006f2f74:     	str	q0, [sp, #0x120]
1006f2f78:     	ldur	x8, [x29, #-0x90]
1006f2f7c:     	str	x8, [sp, #0x130]
1006f2f80:     	stp	xzr, xzr, [x29, #-0xb8]
1006f2f84:     	stur	xzr, [x29, #-0xc0]
1006f2f88:     	ldr	w8, [sp, #0x98]
1006f2f8c:     	cbz	w8, 0x1006f30d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x126c>
1006f2f90:     	ldur	q0, [x29, #-0xa0]
1006f2f94:     	stur	q0, [x29, #-0xc0]
1006f2f98:     	ldur	x8, [x29, #-0x90]
1006f2f9c:     	stur	x8, [x29, #-0xb0]
1006f2fa0:     	ldp	x9, x10, [sp, #0xa0]
1006f2fa4:     	ldp	x12, x11, [sp, #0xb0]
1006f2fa8:     	ldr	x13, [sp, #0x90]
1006f2fac:     	ldur	q0, [x29, #-0xc0]
1006f2fb0:     	str	q0, [sp, #0x100]
1006f2fb4:     	ldur	x8, [x29, #-0xb0]
1006f2fb8:     	str	x8, [sp, #0x110]
1006f2fbc:     	stp	xzr, xzr, [x29, #-0xb8]
1006f2fc0:     	stur	xzr, [x29, #-0xc0]
1006f2fc4:     	ldr	x8, [x25]
1006f2fc8:     	subs	x8, x8, #0x1
1006f2fcc:     	str	x8, [x25]
1006f2fd0:     	b.ne	0x1006f3020 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x11b8>
1006f2fd4:     	ldr	x8, [x25, #0x8]
1006f2fd8:     	ldr	x8, [x8, #0x30]
1006f2fdc:     	mov	x22, x11
1006f2fe0:     	str	x26, [sp, #0x98]
1006f2fe4:     	mov	x26, x23
1006f2fe8:     	mov	x23, x12
1006f2fec:     	mov	x20, x24
1006f2ff0:     	mov	x24, x13
1006f2ff4:     	mov	x0, x25
1006f2ff8:     	mov	x25, x1
1006f2ffc:     	blr	x8
1006f3000:     	mov	x1, x25
1006f3004:     	mov	x13, x24
1006f3008:     	mov	x24, x20
1006f300c:     	mov	x12, x23
1006f3010:     	mov	x23, x26
1006f3014:     	ldp	x26, x9, [sp, #0x98]
1006f3018:     	mov	x11, x22
1006f301c:     	ldr	x10, [sp, #0xa8]
1006f3020:     	cbz	x24, 0x1006f3070 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1208>
1006f3024:     	ldr	x8, [x24]
1006f3028:     	subs	x8, x8, #0x1
1006f302c:     	str	x8, [x24]
1006f3030:     	b.ne	0x1006f3070 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1208>
1006f3034:     	ldr	x8, [x24, #0x8]
1006f3038:     	ldr	x8, [x8, #0x30]
1006f303c:     	mov	x22, x11
1006f3040:     	mov	x25, x23
1006f3044:     	mov	x23, x12
1006f3048:     	mov	x0, x24
1006f304c:     	mov	x24, x13
1006f3050:     	mov	x20, x1
1006f3054:     	blr	x8
1006f3058:     	mov	x1, x20
1006f305c:     	mov	x13, x24
1006f3060:     	mov	x12, x23
1006f3064:     	mov	x23, x25
1006f3068:     	mov	x11, x22
1006f306c:     	ldp	x9, x10, [sp, #0xa0]
1006f3070:     	cbz	x26, 0x1006f30c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1258>
1006f3074:     	ldr	x8, [x26]
1006f3078:     	subs	x8, x8, #0x1
1006f307c:     	str	x8, [x26]
1006f3080:     	b.ne	0x1006f30c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1258>
1006f3084:     	ldr	x8, [x26, #0x8]
1006f3088:     	ldr	x8, [x8, #0x30]
1006f308c:     	mov	x22, x11
1006f3090:     	mov	x24, x23
1006f3094:     	mov	x23, x12
1006f3098:     	mov	x25, x13
1006f309c:     	mov	x0, x26
1006f30a0:     	mov	x20, x1
1006f30a4:     	blr	x8
1006f30a8:     	mov	x1, x20
1006f30ac:     	mov	x13, x25
1006f30b0:     	mov	x12, x23
1006f30b4:     	mov	x23, x24
1006f30b8:     	mov	x11, x22
1006f30bc:     	ldp	x9, x10, [sp, #0xa0]
1006f30c0:     	ldr	q0, [sp, #0x100]
1006f30c4:     	stur	q0, [x29, #-0xc0]
1006f30c8:     	ldr	x8, [sp, #0x110]
1006f30cc:     	stur	x8, [x29, #-0xb0]
1006f30d0:     	b	0x1006f2214 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x3ac>
1006f30d4:     	mov	x20, x1
1006f30d8:     	mov	w8, #0x20               ; =32
1006f30dc:     	str	w8, [x23, #0x28]
1006f30e0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f30e4:     	ldr	x2, [x8, #0xa50]
1006f30e8:     	mov	x0, x22
1006f30ec:     	mov	x1, x26
1006f30f0:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006f30f4:     	cbz	x0, 0x1006f3258 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x13f0>
1006f30f8:     	ldr	x8, [x0]
1006f30fc:     	subs	x8, x8, #0x1
1006f3100:     	str	x8, [x0]
1006f3104:     	mov	x1, x20
1006f3108:     	b.ne	0x1006f2f90 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1128>
1006f310c:     	ldr	x8, [x0, #0x8]
1006f3110:     	ldr	x8, [x8, #0x30]
1006f3114:     	blr	x8
1006f3118:     	mov	x1, x20
1006f311c:     	b	0x1006f2f90 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1128>
1006f3120:     	str	x20, [sp, #0x98]
1006f3124:     	stp	x24, x21, [sp, #0x68]
1006f3128:     	str	x28, [sp, #0x78]
1006f312c:     	str	x27, [sp, #0x60]
1006f3130:     	ldr	x0, [x22, #0x140]
1006f3134:     	ldr	x8, [sp, #0x80]
1006f3138:     	str	x8, [x22, #0x140]
1006f313c:     	cbz	x0, 0x1006f315c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x12f4>
1006f3140:     	ldr	x8, [x0]
1006f3144:     	subs	x8, x8, #0x1
1006f3148:     	str	x8, [x0]
1006f314c:     	b.ne	0x1006f315c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x12f4>
1006f3150:     	ldr	x8, [x0, #0x8]
1006f3154:     	ldr	x8, [x8, #0x30]
1006f3158:     	blr	x8
1006f315c:     	ldr	x9, [sp, #0x88]
1006f3160:     	ldr	x8, [x9]
1006f3164:     	subs	x8, x8, #0x1
1006f3168:     	str	x8, [x9]
1006f316c:     	b.eq	0x1006f3bf4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1d8c>
1006f3170:     	ldr	x9, [sp, #0x68]
1006f3174:     	ldr	x8, [x9]
1006f3178:     	subs	x8, x8, #0x1
1006f317c:     	str	x8, [x9]
1006f3180:     	b.eq	0x1006f3c18 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1db0>
1006f3184:     	ldr	x9, [sp, #0x98]
1006f3188:     	ldr	x8, [x9]
1006f318c:     	subs	x8, x8, #0x1
1006f3190:     	str	x8, [x9]
1006f3194:     	b.eq	0x1006f3c3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1dd4>
1006f3198:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f319c:     	ldr	x26, [x8, #0xa48]
1006f31a0:     	ldr	x8, [sp, #0x78]
1006f31a4:     	cbz	x8, 0x1006f3c5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1df4>
1006f31a8:     	mov	w0, #0x1                ; =1
1006f31ac:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006f31b0:     	mov	x23, x0
1006f31b4:     	mov	x1, x26
1006f31b8:     	ldr	x2, [sp, #0x78]
1006f31bc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f31c0:     	ldr	x8, [sp, #0xd8]
1006f31c4:     	ldr	x0, [x8, #0x38]
1006f31c8:     	bl	0x1006f0800 <_popFrameStack>
1006f31cc:     	ldr	x9, [sp, #0xa8]
1006f31d0:     	ldr	x8, [x9]
1006f31d4:     	subs	x8, x8, #0x1
1006f31d8:     	str	x8, [x9]
1006f31dc:     	b.eq	0x1006f3ccc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1e64>
1006f31e0:     	ldr	x9, [sp, #0xa0]
1006f31e4:     	ldr	x8, [x9]
1006f31e8:     	subs	x8, x8, #0x1
1006f31ec:     	str	x8, [x9]
1006f31f0:     	b.eq	0x1006f3cf0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1e88>
1006f31f4:     	ldr	x27, [sp, #0x60]
1006f31f8:     	ldr	x8, [x27]
1006f31fc:     	subs	x8, x8, #0x1
1006f3200:     	str	x8, [x27]
1006f3204:     	b.eq	0x1006f3d14 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1eac>
1006f3208:     	ldr	x25, [sp, #0x78]
1006f320c:     	ldr	x8, [x25]
1006f3210:     	subs	x8, x8, #0x1
1006f3214:     	str	x8, [x25]
1006f3218:     	b.eq	0x1006f3d38 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1ed0>
1006f321c:     	ldr	x8, [sp, #0x90]
1006f3220:     	cbnz	x8, 0x1006f3d50 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1ee8>
1006f3224:     	b	0x1006f3d74 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1f0c>
1006f3228:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f322c:     	ldr	x2, [x8, #0x978]
1006f3230:     	sub	x1, x29, #0xc0
1006f3234:     	mov	x0, x22
1006f3238:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f323c:     	mov	x21, #0x0               ; =0
1006f3240:     	mov	x11, #0x0               ; =0
1006f3244:     	mov	x12, #0x0               ; =0
1006f3248:     	mov	x13, #0x0               ; =0
1006f324c:     	mov	x28, #0x0               ; =0
1006f3250:     	mov	x27, #0x0               ; =0
1006f3254:     	b	0x1006f2d04 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xe9c>
1006f3258:     	ldr	q0, [x22, #0x60]
1006f325c:     	stur	q0, [x29, #-0xc0]
1006f3260:     	ldr	x8, [x22, #0x70]
1006f3264:     	stur	x8, [x29, #-0xb0]
1006f3268:     	stp	xzr, xzr, [x22, #0x68]
1006f326c:     	str	xzr, [x22, #0x60]
1006f3270:     	add	x0, sp, #0x120
1006f3274:     	bl	0x1006f569c <_RELEASE_ERROR_OCCURRED_STATE>
1006f3278:     	mov	w1, #0x20               ; =32
1006f327c:     	b	0x1006f2fa0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1138>
1006f3280:     	str	x20, [sp, #0x98]
1006f3284:     	stp	x27, x24, [sp, #0x60]
1006f3288:     	str	x28, [sp, #0x78]
1006f328c:     	mov	x20, x0
1006f3290:     	bl	0x102497c8c <_MAKE_ITERATOR>
1006f3294:     	str	x0, [sp, #0x80]
1006f3298:     	ldr	x8, [x20]
1006f329c:     	subs	x8, x8, #0x1
1006f32a0:     	str	x8, [x20]
1006f32a4:     	b.ne	0x1006f32b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1450>
1006f32a8:     	mov	x0, x20
1006f32ac:     	ldr	x8, [x20, #0x8]
1006f32b0:     	ldr	x8, [x8, #0x30]
1006f32b4:     	blr	x8
1006f32b8:     	ldr	x8, [sp, #0x80]
1006f32bc:     	cbz	x8, 0x1006f3e5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1ff4>
1006f32c0:     	str	xzr, [sp, #0x70]
1006f32c4:     	stp	xzr, xzr, [sp, #0xb0]
1006f32c8:     	str	xzr, [sp, #0x90]
1006f32cc:     	ldr	x8, [sp, #0x80]
1006f32d0:     	ldr	x8, [x8, #0x8]
1006f32d4:     	ldr	x8, [x8, #0xe0]
1006f32d8:     	cbz	x8, 0x1006f4394 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x252c>
1006f32dc:     	ldr	x0, [sp, #0x80]
1006f32e0:     	blr	x8
1006f32e4:     	cbz	x0, 0x1006f43a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x253c>
1006f32e8:     	mov	x28, x0
1006f32ec:     	ldr	x8, [sp, #0x90]
1006f32f0:     	cbz	x8, 0x1006f334c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x14e4>
1006f32f4:     	ldr	x9, [sp, #0x90]
1006f32f8:     	ldr	x8, [x9]
1006f32fc:     	subs	x8, x8, #0x1
1006f3300:     	str	x8, [x9]
1006f3304:     	b.ne	0x1006f3318 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x14b0>
1006f3308:     	ldr	x0, [sp, #0x90]
1006f330c:     	ldr	x8, [x0, #0x8]
1006f3310:     	ldr	x8, [x8, #0x30]
1006f3314:     	blr	x8
1006f3318:     	ldr	x8, [x28]
1006f331c:     	add	x8, x8, #0x1
1006f3320:     	str	x8, [x28]
1006f3324:     	ldr	x9, [sp, #0x90]
1006f3328:     	ldr	x8, [x9]
1006f332c:     	subs	x8, x8, #0x1
1006f3330:     	str	x8, [x9]
1006f3334:     	b.ne	0x1006f3358 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x14f0>
1006f3338:     	ldr	x0, [sp, #0x90]
1006f333c:     	ldr	x8, [x0, #0x8]
1006f3340:     	ldr	x8, [x8, #0x30]
1006f3344:     	blr	x8
1006f3348:     	b	0x1006f3358 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x14f0>
1006f334c:     	ldr	x8, [x28]
1006f3350:     	add	x8, x8, #0x1
1006f3354:     	str	x8, [x28]
1006f3358:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f335c:     	ldr	x2, [x8, #0x9c8]
1006f3360:     	ldr	x0, [sp, #0xd8]
1006f3364:     	mov	x1, x28
1006f3368:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f336c:     	cbz	x0, 0x1006f3f44 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x20dc>
1006f3370:     	mov	x24, x0
1006f3374:     	ldr	x20, [sp, #0xd8]
1006f3378:     	mov	x0, x20
1006f337c:     	mov	w1, #0x2                ; =2
1006f3380:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006f3384:     	mov	x19, x0
1006f3388:     	str	x24, [x0, #0x18]
1006f338c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f3390:     	ldr	x2, [x8, #0x9d0]
1006f3394:     	mov	x0, x20
1006f3398:     	mov	x1, x28
1006f339c:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f33a0:     	cbz	x0, 0x1006f3f64 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x20fc>
1006f33a4:     	str	x0, [x19, #0x20]
1006f33a8:     	mov	x0, x19
1006f33ac:     	bl	0x1006f1848 <_MAKE_ITERATOR_INFALLIBLE>
1006f33b0:     	mov	x24, x0
1006f33b4:     	ldr	x8, [x19]
1006f33b8:     	subs	x8, x8, #0x1
1006f33bc:     	str	x8, [x19]
1006f33c0:     	b.ne	0x1006f33d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x156c>
1006f33c4:     	ldr	x8, [x19, #0x8]
1006f33c8:     	ldr	x8, [x8, #0x30]
1006f33cc:     	mov	x0, x19
1006f33d0:     	blr	x8
1006f33d4:     	sub	x1, x29, #0xc0
1006f33d8:     	ldr	x0, [sp, #0xd8]
1006f33dc:     	mov	x2, x24
1006f33e0:     	mov	w3, #0x0                ; =0
1006f33e4:     	mov	w4, #0x2                ; =2
1006f33e8:     	bl	0x1006f192c <_UNPACK_NEXT>
1006f33ec:     	mov	x25, x0
1006f33f0:     	cbz	x0, 0x1006f3fb4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x214c>
1006f33f4:     	sub	x1, x29, #0xc0
1006f33f8:     	ldr	x0, [sp, #0xd8]
1006f33fc:     	mov	x2, x24
1006f3400:     	mov	w3, #0x1                ; =1
1006f3404:     	mov	w4, #0x2                ; =2
1006f3408:     	bl	0x1006f192c <_UNPACK_NEXT>
1006f340c:     	mov	x27, x0
1006f3410:     	cbz	x0, 0x1006f3fb8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2150>
1006f3414:     	sub	x1, x29, #0xc0
1006f3418:     	ldr	x0, [sp, #0xd8]
1006f341c:     	mov	x2, x24
1006f3420:     	mov	w3, #0x2                ; =2
1006f3424:     	bl	0x1006f19a8 <_UNPACK_ITERATOR_CHECK>
1006f3428:     	tbz	w0, #0x0, 0x1006f3fb8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2150>
1006f342c:     	ldr	x8, [x24]
1006f3430:     	subs	x8, x8, #0x1
1006f3434:     	str	x8, [x24]
1006f3438:     	b.ne	0x1006f344c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x15e4>
1006f343c:     	ldr	x8, [x24, #0x8]
1006f3440:     	ldr	x8, [x8, #0x30]
1006f3444:     	mov	x0, x24
1006f3448:     	blr	x8
1006f344c:     	ldr	x8, [x25]
1006f3450:     	add	x8, x8, #0x1
1006f3454:     	str	x8, [x25]
1006f3458:     	ldr	x8, [sp, #0xb0]
1006f345c:     	cbz	x8, 0x1006f3484 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x161c>
1006f3460:     	ldr	x9, [sp, #0xb0]
1006f3464:     	ldr	x8, [x9]
1006f3468:     	subs	x8, x8, #0x1
1006f346c:     	str	x8, [x9]
1006f3470:     	b.ne	0x1006f3484 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x161c>
1006f3474:     	ldr	x0, [sp, #0xb0]
1006f3478:     	ldr	x8, [x0, #0x8]
1006f347c:     	ldr	x8, [x8, #0x30]
1006f3480:     	blr	x8
1006f3484:     	ldr	x8, [x25]
1006f3488:     	subs	x8, x8, #0x1
1006f348c:     	str	x8, [x25]
1006f3490:     	b.ne	0x1006f34a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x163c>
1006f3494:     	mov	x0, x25
1006f3498:     	ldr	x8, [x25, #0x8]
1006f349c:     	ldr	x8, [x8, #0x30]
1006f34a0:     	blr	x8
1006f34a4:     	ldr	x8, [x27]
1006f34a8:     	add	x8, x8, #0x1
1006f34ac:     	str	x8, [x27]
1006f34b0:     	ldr	x8, [sp, #0xb8]
1006f34b4:     	cbz	x8, 0x1006f34dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1674>
1006f34b8:     	ldr	x9, [sp, #0xb8]
1006f34bc:     	ldr	x8, [x9]
1006f34c0:     	subs	x8, x8, #0x1
1006f34c4:     	str	x8, [x9]
1006f34c8:     	b.ne	0x1006f34dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1674>
1006f34cc:     	ldr	x0, [sp, #0xb8]
1006f34d0:     	ldr	x8, [x0, #0x8]
1006f34d4:     	ldr	x8, [x8, #0x30]
1006f34d8:     	blr	x8
1006f34dc:     	ldr	x8, [x27]
1006f34e0:     	subs	x8, x8, #0x1
1006f34e4:     	str	x8, [x27]
1006f34e8:     	b.ne	0x1006f34fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1694>
1006f34ec:     	mov	x0, x27
1006f34f0:     	ldr	x8, [x27, #0x8]
1006f34f4:     	ldr	x8, [x8, #0x30]
1006f34f8:     	blr	x8
1006f34fc:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
1006f3500:     	cbz	x0, 0x1006f44c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x265c>
1006f3504:     	mov	x20, x0
1006f3508:     	bl	0x1006f4be4 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$re>
1006f350c:     	cbz	x0, 0x1006f44d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2668>
1006f3510:     	mov	x1, x0
1006f3514:     	adrp	x9, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f3518:     	add	x9, x9, #0x9e0
1006f351c:     	ldr	x8, [x9, #0x8]
1006f3520:     	mov	w10, #0x23              ; =35
1006f3524:     	str	w10, [x23, #0x28]
1006f3528:     	stp	x8, x25, [x29, #-0x80]
1006f352c:     	ldr	x2, [x9]
1006f3530:     	sub	x3, x29, #0x80
1006f3534:     	ldr	x0, [sp, #0xd8]
1006f3538:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1006f353c:     	cbz	x0, 0x1006f3edc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2074>
1006f3540:     	mov	x21, x0
1006f3544:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006f3548:     	cmp	w0, #0x1
1006f354c:     	b.eq	0x1006f355c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x16f4>
1006f3550:     	cmn	w0, #0x1
1006f3554:     	b.ne	0x1006f364c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x17e4>
1006f3558:     	b	0x1006f426c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2404>
1006f355c:     	ldr	x8, [x21]
1006f3560:     	subs	x8, x8, #0x1
1006f3564:     	str	x8, [x21]
1006f3568:     	b.ne	0x1006f357c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1714>
1006f356c:     	ldr	x8, [x21, #0x8]
1006f3570:     	ldr	x8, [x8, #0x30]
1006f3574:     	mov	x0, x21
1006f3578:     	blr	x8
1006f357c:     	bl	0x1006f4d08 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$EXTENSIONS>
1006f3580:     	cbz	x0, 0x1006f4504 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x269c>
1006f3584:     	mov	x1, x27
1006f3588:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1006f358c:     	cmn	w0, #0x1
1006f3590:     	b.eq	0x1006f3edc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2074>
1006f3594:     	cmp	w0, #0x1
1006f3598:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f359c:     	ldr	x8, [x8, #0x380]
1006f35a0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f35a4:     	ldr	x9, [x9, #0x3a0]
1006f35a8:     	csel	x21, x9, x8, eq
1006f35ac:     	mov	x0, x21
1006f35b0:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006f35b4:     	cmp	w0, #0x1
1006f35b8:     	b.ne	0x1006f3640 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x17d8>
1006f35bc:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f35c0:     	ldr	x2, [x8, #0x9f8]
1006f35c4:     	ldr	x0, [sp, #0xd8]
1006f35c8:     	mov	x1, x28
1006f35cc:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f35d0:     	cbz	x0, 0x1006f3edc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2074>
1006f35d4:     	mov	x21, x0
1006f35d8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f35dc:     	ldr	x1, [x1, #0x238]
1006f35e0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006f35e4:     	mov	x24, x0
1006f35e8:     	ldr	x8, [x21]
1006f35ec:     	subs	x8, x8, #0x1
1006f35f0:     	str	x8, [x21]
1006f35f4:     	b.ne	0x1006f3608 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x17a0>
1006f35f8:     	ldr	x8, [x21, #0x8]
1006f35fc:     	ldr	x8, [x8, #0x30]
1006f3600:     	mov	x0, x21
1006f3604:     	blr	x8
1006f3608:     	cmn	w24, #0x1
1006f360c:     	b.eq	0x1006f3edc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2074>
1006f3610:     	cmp	w24, #0x0
1006f3614:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f3618:     	ldr	x8, [x8, #0x380]
1006f361c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f3620:     	ldr	x9, [x9, #0x3a0]
1006f3624:     	csel	x21, x8, x9, eq
1006f3628:     	mov	x0, x21
1006f362c:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006f3630:     	cmp	w0, #0x1
1006f3634:     	b.eq	0x1006f3b3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1cd4>
1006f3638:     	cmn	w0, #0x1
1006f363c:     	b.eq	0x1006f3edc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2074>
1006f3640:     	ldr	x8, [x21]
1006f3644:     	add	x8, x8, #0x1
1006f3648:     	str	x8, [x21]
1006f364c:     	mov	w8, #0x23               ; =35
1006f3650:     	str	w8, [x23, #0x28]
1006f3654:     	stur	x21, [x29, #-0x80]
1006f3658:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f365c:     	add	x8, x8, #0xa08
1006f3660:     	ldr	q0, [x8]
1006f3664:     	sub	x8, x29, #0x80
1006f3668:     	stur	q0, [x8, #0x8]
1006f366c:     	sub	x2, x29, #0x80
1006f3670:     	ldr	x0, [sp, #0xd8]
1006f3674:     	mov	x1, x20
1006f3678:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006f367c:     	mov	x20, x0
1006f3680:     	ldr	x8, [x21]
1006f3684:     	subs	x8, x8, #0x1
1006f3688:     	str	x8, [x21]
1006f368c:     	b.ne	0x1006f36a0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1838>
1006f3690:     	ldr	x8, [x21, #0x8]
1006f3694:     	ldr	x8, [x8, #0x30]
1006f3698:     	mov	x0, x21
1006f369c:     	blr	x8
1006f36a0:     	cbz	x20, 0x1006f3edc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2074>
1006f36a4:     	ldr	x8, [x20]
1006f36a8:     	subs	x8, x8, #0x1
1006f36ac:     	str	x8, [x20]
1006f36b0:     	b.ne	0x1006f36c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x185c>
1006f36b4:     	ldr	x8, [x20, #0x8]
1006f36b8:     	ldr	x8, [x8, #0x30]
1006f36bc:     	mov	x0, x20
1006f36c0:     	blr	x8
1006f36c4:     	ldr	x8, [sp, #0xc8]
1006f36c8:     	cbz	x8, 0x1006f4068 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2200>
1006f36cc:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f36d0:     	ldr	x2, [x8, #0x918]
1006f36d4:     	ldr	x0, [sp, #0xd8]
1006f36d8:     	ldr	x1, [sp, #0xc8]
1006f36dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f36e0:     	cbz	x0, 0x1006f3f00 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2098>
1006f36e4:     	mov	x21, x0
1006f36e8:     	ldr	x8, [sp, #0xc0]
1006f36ec:     	cbz	x8, 0x1006f4074 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x220c>
1006f36f0:     	mov	w8, #0x24               ; =36
1006f36f4:     	str	w8, [x23, #0x28]
1006f36f8:     	ldr	x0, [sp, #0xd8]
1006f36fc:     	mov	x1, x21
1006f3700:     	ldr	x2, [sp, #0xc0]
1006f3704:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006f3708:     	mov	x20, x0
1006f370c:     	ldr	x8, [x21]
1006f3710:     	subs	x8, x8, #0x1
1006f3714:     	str	x8, [x21]
1006f3718:     	b.ne	0x1006f372c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x18c4>
1006f371c:     	ldr	x8, [x21, #0x8]
1006f3720:     	ldr	x8, [x8, #0x30]
1006f3724:     	mov	x0, x21
1006f3728:     	blr	x8
1006f372c:     	cbz	x20, 0x1006f3f00 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2098>
1006f3730:     	mov	x0, x20
1006f3734:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006f3738:     	cmn	w0, #0x1
1006f373c:     	b.eq	0x1006f3e9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2034>
1006f3740:     	mov	x21, x0
1006f3744:     	ldr	x8, [x20]
1006f3748:     	subs	x8, x8, #0x1
1006f374c:     	str	x8, [x20]
1006f3750:     	b.ne	0x1006f3764 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x18fc>
1006f3754:     	ldr	x8, [x20, #0x8]
1006f3758:     	ldr	x8, [x8, #0x30]
1006f375c:     	mov	x0, x20
1006f3760:     	blr	x8
1006f3764:     	cbz	w21, 0x1006f3858 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x19f0>
1006f3768:     	bl	0x1006f5020 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$HOST_PREFIX>
1006f376c:     	cbz	x0, 0x1006f4520 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x26b8>
1006f3770:     	mov	x1, x0
1006f3774:     	ldr	x2, [x26, #0x48]
1006f3778:     	ldr	x0, [sp, #0xd8]
1006f377c:     	bl	0x10241882c <_BUILTIN_FORMAT>
1006f3780:     	cbz	x0, 0x1006f3f00 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2098>
1006f3784:     	mov	x21, x0
1006f3788:     	ldr	x22, [sp, #0xd8]
1006f378c:     	mov	x0, x22
1006f3790:     	mov	w1, #0x6                ; =6
1006f3794:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006f3798:     	mov	x20, x0
1006f379c:     	str	x21, [x0, #0x18]
1006f37a0:     	ldr	x2, [x26, #0x48]
1006f37a4:     	mov	x0, x22
1006f37a8:     	ldr	x1, [sp, #0xa8]
1006f37ac:     	bl	0x10241882c <_BUILTIN_FORMAT>
1006f37b0:     	cbz	x0, 0x1006f3e9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2034>
1006f37b4:     	str	x0, [x20, #0x20]
1006f37b8:     	ldr	x8, [x26, #0x1c0]
1006f37bc:     	ldr	x9, [x8]
1006f37c0:     	add	x9, x9, #0x1
1006f37c4:     	str	x9, [x8]
1006f37c8:     	str	x8, [x20, #0x28]
1006f37cc:     	ldr	x2, [x26, #0x48]
1006f37d0:     	ldr	x0, [sp, #0xd8]
1006f37d4:     	mov	x1, x25
1006f37d8:     	bl	0x10241882c <_BUILTIN_FORMAT>
1006f37dc:     	cbz	x0, 0x1006f3e9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2034>
1006f37e0:     	str	x0, [x20, #0x30]
1006f37e4:     	ldr	x8, [x26, #0x268]
1006f37e8:     	ldr	x9, [x8]
1006f37ec:     	add	x9, x9, #0x1
1006f37f0:     	str	x9, [x8]
1006f37f4:     	str	x8, [x20, #0x38]
1006f37f8:     	bl	0x1006f4d08 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$EXTENSIONS>
1006f37fc:     	cbz	x0, 0x1006f44dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2674>
1006f3800:     	mov	x1, x0
1006f3804:     	ldr	x0, [sp, #0xd8]
1006f3808:     	mov	x2, x27
1006f380c:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f3810:     	cbz	x0, 0x1006f3e9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2034>
1006f3814:     	mov	x21, x0
1006f3818:     	ldr	x2, [x26, #0x48]
1006f381c:     	ldr	x0, [sp, #0xd8]
1006f3820:     	mov	x1, x21
1006f3824:     	bl	0x10241882c <_BUILTIN_FORMAT>
1006f3828:     	mov	x24, x0
1006f382c:     	ldr	x8, [x21]
1006f3830:     	subs	x8, x8, #0x1
1006f3834:     	str	x8, [x21]
1006f3838:     	b.ne	0x1006f384c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x19e4>
1006f383c:     	ldr	x8, [x21, #0x8]
1006f3840:     	ldr	x8, [x8, #0x30]
1006f3844:     	mov	x0, x21
1006f3848:     	blr	x8
1006f384c:     	cbz	x24, 0x1006f3e9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2034>
1006f3850:     	str	x24, [x20, #0x40]
1006f3854:     	b	0x1006f3970 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1b08>
1006f3858:     	bl	0x1006f5144 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$PREFIX>
1006f385c:     	cbz	x0, 0x1006f452c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x26c4>
1006f3860:     	mov	x1, x0
1006f3864:     	ldr	x2, [x26, #0x48]
1006f3868:     	ldr	x0, [sp, #0xd8]
1006f386c:     	bl	0x10241882c <_BUILTIN_FORMAT>
1006f3870:     	cbz	x0, 0x1006f3f00 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2098>
1006f3874:     	mov	x21, x0
1006f3878:     	ldr	x22, [sp, #0xd8]
1006f387c:     	mov	x0, x22
1006f3880:     	mov	w1, #0x8                ; =8
1006f3884:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006f3888:     	mov	x20, x0
1006f388c:     	str	x21, [x0, #0x18]
1006f3890:     	ldr	x2, [x26, #0x48]
1006f3894:     	mov	x0, x22
1006f3898:     	ldr	x1, [sp, #0xc0]
1006f389c:     	bl	0x10241882c <_BUILTIN_FORMAT>
1006f38a0:     	cbz	x0, 0x1006f3e9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2034>
1006f38a4:     	str	x0, [x20, #0x20]
1006f38a8:     	ldr	x8, [x26, #0x1c0]
1006f38ac:     	ldr	x9, [x8]
1006f38b0:     	add	x9, x9, #0x1
1006f38b4:     	str	x9, [x8]
1006f38b8:     	str	x8, [x20, #0x28]
1006f38bc:     	ldr	x2, [x26, #0x48]
1006f38c0:     	ldr	x0, [sp, #0xd8]
1006f38c4:     	ldr	x1, [sp, #0xa8]
1006f38c8:     	bl	0x10241882c <_BUILTIN_FORMAT>
1006f38cc:     	cbz	x0, 0x1006f3e9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2034>
1006f38d0:     	str	x0, [x20, #0x30]
1006f38d4:     	ldr	x8, [x26, #0x1c0]
1006f38d8:     	ldr	x9, [x8]
1006f38dc:     	add	x9, x9, #0x1
1006f38e0:     	str	x9, [x8]
1006f38e4:     	str	x8, [x20, #0x38]
1006f38e8:     	ldr	x2, [x26, #0x48]
1006f38ec:     	ldr	x0, [sp, #0xd8]
1006f38f0:     	mov	x1, x25
1006f38f4:     	bl	0x10241882c <_BUILTIN_FORMAT>
1006f38f8:     	cbz	x0, 0x1006f3e9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2034>
1006f38fc:     	str	x0, [x20, #0x40]
1006f3900:     	ldr	x8, [x26, #0x268]
1006f3904:     	ldr	x9, [x8]
1006f3908:     	add	x9, x9, #0x1
1006f390c:     	str	x9, [x8]
1006f3910:     	str	x8, [x20, #0x48]
1006f3914:     	bl	0x1006f4d08 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$EXTENSIONS>
1006f3918:     	cbz	x0, 0x1006f44dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2674>
1006f391c:     	mov	x1, x0
1006f3920:     	ldr	x0, [sp, #0xd8]
1006f3924:     	mov	x2, x27
1006f3928:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f392c:     	cbz	x0, 0x1006f3e9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2034>
1006f3930:     	mov	x21, x0
1006f3934:     	ldr	x2, [x26, #0x48]
1006f3938:     	ldr	x0, [sp, #0xd8]
1006f393c:     	mov	x1, x21
1006f3940:     	bl	0x10241882c <_BUILTIN_FORMAT>
1006f3944:     	mov	x24, x0
1006f3948:     	ldr	x8, [x21]
1006f394c:     	subs	x8, x8, #0x1
1006f3950:     	str	x8, [x21]
1006f3954:     	b.ne	0x1006f3968 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1b00>
1006f3958:     	ldr	x8, [x21, #0x8]
1006f395c:     	ldr	x8, [x8, #0x30]
1006f3960:     	mov	x0, x21
1006f3964:     	blr	x8
1006f3968:     	cbz	x24, 0x1006f3e9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2034>
1006f396c:     	str	x24, [x20, #0x50]
1006f3970:     	ldr	x0, [x26, #0x48]
1006f3974:     	mov	x1, x20
1006f3978:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
1006f397c:     	str	x0, [sp, #0x58]
1006f3980:     	ldr	x8, [x20]
1006f3984:     	subs	x8, x8, #0x1
1006f3988:     	str	x8, [x20]
1006f398c:     	b.ne	0x1006f39a0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1b38>
1006f3990:     	ldr	x8, [x20, #0x8]
1006f3994:     	ldr	x8, [x8, #0x30]
1006f3998:     	mov	x0, x20
1006f399c:     	blr	x8
1006f39a0:     	ldr	x8, [sp, #0x70]
1006f39a4:     	cbz	x8, 0x1006f39cc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1b64>
1006f39a8:     	ldr	x9, [sp, #0x70]
1006f39ac:     	ldr	x8, [x9]
1006f39b0:     	subs	x8, x8, #0x1
1006f39b4:     	str	x8, [x9]
1006f39b8:     	b.ne	0x1006f39cc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1b64>
1006f39bc:     	ldr	x0, [sp, #0x70]
1006f39c0:     	ldr	x8, [x0, #0x8]
1006f39c4:     	ldr	x8, [x8, #0x30]
1006f39c8:     	blr	x8
1006f39cc:     	ldr	x22, [sp, #0xd8]
1006f39d0:     	mov	x0, x22
1006f39d4:     	mov	w1, #0x4                ; =4
1006f39d8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006f39dc:     	mov	x20, x0
1006f39e0:     	ldr	x8, [x28]
1006f39e4:     	add	x8, x8, #0x1
1006f39e8:     	str	x8, [x28]
1006f39ec:     	str	x28, [x0, #0x18]
1006f39f0:     	adrp	x19, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f39f4:     	add	x19, x19, #0x9a0
1006f39f8:     	ldr	x21, [x19, #0x80]
1006f39fc:     	mov	w0, #0x1                ; =1
1006f3a00:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006f3a04:     	mov	x24, x0
1006f3a08:     	mov	x1, x21
1006f3a0c:     	ldr	x2, [sp, #0xc0]
1006f3a10:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f3a14:     	str	x24, [x20, #0x20]
1006f3a18:     	ldr	x21, [x19]
1006f3a1c:     	mov	w0, #0x1                ; =1
1006f3a20:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006f3a24:     	mov	x24, x0
1006f3a28:     	mov	x1, x21
1006f3a2c:     	ldr	x2, [sp, #0xa8]
1006f3a30:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f3a34:     	str	x24, [x20, #0x28]
1006f3a38:     	ldr	x21, [x19, #0x8]
1006f3a3c:     	mov	w0, #0x1                ; =1
1006f3a40:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006f3a44:     	mov	x24, x0
1006f3a48:     	mov	x1, x21
1006f3a4c:     	ldr	x2, [sp, #0xa0]
1006f3a50:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f3a54:     	str	x24, [x20, #0x30]
1006f3a58:     	stur	x20, [x29, #-0x80]
1006f3a5c:     	sub	x1, x29, #0x80
1006f3a60:     	mov	x0, x22
1006f3a64:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
1006f3a68:     	cbz	x0, 0x1006f3f24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x20bc>
1006f3a6c:     	mov	x20, x0
1006f3a70:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f3a74:     	ldr	x2, [x8, #0x930]
1006f3a78:     	ldr	x0, [sp, #0xd8]
1006f3a7c:     	ldr	x1, [sp, #0xc8]
1006f3a80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f3a84:     	cbz	x0, 0x1006f40f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x228c>
1006f3a88:     	mov	x24, x0
1006f3a8c:     	ldr	x0, [sp, #0xd8]
1006f3a90:     	mov	x1, x24
1006f3a94:     	ldr	x2, [sp, #0x58]
1006f3a98:     	mov	x3, x20
1006f3a9c:     	bl	0x1006f5268 <_SET_SUBSCRIPT>
1006f3aa0:     	mov	x21, x0
1006f3aa4:     	ldr	x8, [x24]
1006f3aa8:     	subs	x8, x8, #0x1
1006f3aac:     	str	x8, [x24]
1006f3ab0:     	b.eq	0x1006f3acc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1c64>
1006f3ab4:     	ldr	x8, [x20]
1006f3ab8:     	subs	x8, x8, #0x1
1006f3abc:     	str	x8, [x20]
1006f3ac0:     	b.eq	0x1006f3aec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1c84>
1006f3ac4:     	tbnz	w21, #0x0, 0x1006f3b00 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1c98>
1006f3ac8:     	b	0x1006f3f24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x20bc>
1006f3acc:     	ldr	x8, [x24, #0x8]
1006f3ad0:     	ldr	x8, [x8, #0x30]
1006f3ad4:     	mov	x0, x24
1006f3ad8:     	blr	x8
1006f3adc:     	ldr	x8, [x20]
1006f3ae0:     	subs	x8, x8, #0x1
1006f3ae4:     	str	x8, [x20]
1006f3ae8:     	b.ne	0x1006f3ac4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1c5c>
1006f3aec:     	ldr	x8, [x20, #0x8]
1006f3af0:     	ldr	x8, [x8, #0x30]
1006f3af4:     	mov	x0, x20
1006f3af8:     	blr	x8
1006f3afc:     	tbz	w21, #0x0, 0x1006f3f24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x20bc>
1006f3b00:     	ldr	x8, [sp, #0x78]
1006f3b04:     	cbz	x8, 0x1006f4138 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x22d0>
1006f3b08:     	ldr	x0, [sp, #0x78]
1006f3b0c:     	mov	x1, x25
1006f3b10:     	ldr	x2, [sp, #0x58]
1006f3b14:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f3b18:     	cbnz	w0, 0x1006f4190 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2328>
1006f3b1c:     	ldr	x0, [sp, #0xd8]
1006f3b20:     	bl	0x1006f538c <_CONSIDER_THREADING>
1006f3b24:     	ldr	x8, [sp, #0x58]
1006f3b28:     	str	x8, [sp, #0x70]
1006f3b2c:     	stp	x25, x27, [sp, #0xb0]
1006f3b30:     	str	x28, [sp, #0x90]
1006f3b34:     	tbnz	w0, #0x0, 0x1006f32cc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1464>
1006f3b38:     	b	0x1006f41b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x234c>
1006f3b3c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f3b40:     	ldr	x2, [x8, #0x9f8]
1006f3b44:     	ldr	x0, [sp, #0xd8]
1006f3b48:     	mov	x1, x28
1006f3b4c:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f3b50:     	cbz	x0, 0x1006f4344 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x24dc>
1006f3b54:     	mov	x24, x0
1006f3b58:     	ldr	x0, [x26, #0x10]
1006f3b5c:     	mov	x1, x24
1006f3b60:     	bl	0x102436814 <_RICH_COMPARE_LT_OBJECT_LONG_OBJECT>
1006f3b64:     	mov	x19, x0
1006f3b68:     	cbz	x0, 0x1006f42a0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2438>
1006f3b6c:     	mov	x0, x19
1006f3b70:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006f3b74:     	cbz	w0, 0x1006f3ba0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1d38>
1006f3b78:     	cmn	w0, #0x1
1006f3b7c:     	b.eq	0x1006f42a0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2438>
1006f3b80:     	bl	0x1006f4e2c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$MAX_ASSET_BYTES>
1006f3b84:     	cbz	x0, 0x1006f4544 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x26dc>
1006f3b88:     	mov	x1, x0
1006f3b8c:     	mov	x0, x24
1006f3b90:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
1006f3b94:     	mov	x21, x0
1006f3b98:     	cbnz	x0, 0x1006f3bb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1d48>
1006f3b9c:     	b	0x1006f42a0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2438>
1006f3ba0:     	ldr	x8, [x19]
1006f3ba4:     	add	x8, x8, #0x1
1006f3ba8:     	str	x8, [x19]
1006f3bac:     	mov	x21, x19
1006f3bb0:     	ldr	x8, [x24]
1006f3bb4:     	subs	x8, x8, #0x1
1006f3bb8:     	str	x8, [x24]
1006f3bbc:     	b.ne	0x1006f3bd0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1d68>
1006f3bc0:     	ldr	x8, [x24, #0x8]
1006f3bc4:     	ldr	x8, [x8, #0x30]
1006f3bc8:     	mov	x0, x24
1006f3bcc:     	blr	x8
1006f3bd0:     	ldr	x8, [x19]
1006f3bd4:     	subs	x8, x8, #0x1
1006f3bd8:     	str	x8, [x19]
1006f3bdc:     	b.ne	0x1006f364c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x17e4>
1006f3be0:     	ldr	x8, [x19, #0x8]
1006f3be4:     	ldr	x8, [x8, #0x30]
1006f3be8:     	mov	x0, x19
1006f3bec:     	blr	x8
1006f3bf0:     	b	0x1006f364c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x17e4>
1006f3bf4:     	ldr	x0, [sp, #0x88]
1006f3bf8:     	ldr	x8, [x0, #0x8]
1006f3bfc:     	ldr	x8, [x8, #0x30]
1006f3c00:     	blr	x8
1006f3c04:     	ldr	x9, [sp, #0x68]
1006f3c08:     	ldr	x8, [x9]
1006f3c0c:     	subs	x8, x8, #0x1
1006f3c10:     	str	x8, [x9]
1006f3c14:     	b.ne	0x1006f3184 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x131c>
1006f3c18:     	mov	x0, x9
1006f3c1c:     	ldr	x8, [x9, #0x8]
1006f3c20:     	ldr	x8, [x8, #0x30]
1006f3c24:     	blr	x8
1006f3c28:     	ldr	x9, [sp, #0x98]
1006f3c2c:     	ldr	x8, [x9]
1006f3c30:     	subs	x8, x8, #0x1
1006f3c34:     	str	x8, [x9]
1006f3c38:     	b.ne	0x1006f3198 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1330>
1006f3c3c:     	mov	x0, x9
1006f3c40:     	ldr	x8, [x9, #0x8]
1006f3c44:     	ldr	x8, [x8, #0x30]
1006f3c48:     	blr	x8
1006f3c4c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f3c50:     	ldr	x26, [x8, #0xa48]
1006f3c54:     	ldr	x8, [sp, #0x78]
1006f3c58:     	cbnz	x8, 0x1006f31a8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1340>
1006f3c5c:     	sub	x1, x29, #0xc0
1006f3c60:     	ldr	x0, [sp, #0xd8]
1006f3c64:     	mov	x2, x26
1006f3c68:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006f3c6c:     	ldur	x8, [x29, #-0xc0]
1006f3c70:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f3c74:     	ldr	x9, [x9, #0x388]
1006f3c78:     	cmp	x8, x9
1006f3c7c:     	b.eq	0x1006f3c9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1e34>
1006f3c80:     	cbz	x8, 0x1006f3c9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1e34>
1006f3c84:     	sub	x8, x29, #0xc0
1006f3c88:     	sub	x1, x29, #0xc0
1006f3c8c:     	orr	x2, x8, #0x8
1006f3c90:     	add	x3, x8, #0x10
1006f3c94:     	ldr	x0, [sp, #0xd8]
1006f3c98:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006f3c9c:     	ldur	x1, [x29, #-0xb8]
1006f3ca0:     	ldr	x8, [sp, #0xd8]
1006f3ca4:     	ldr	x0, [x8, #0x140]
1006f3ca8:     	bl	0x1006f4f50 <_CHAIN_EXCEPTION>
1006f3cac:     	mov	x28, #0x0               ; =0
1006f3cb0:     	mov	w1, #0x27               ; =39
1006f3cb4:     	ldp	x9, x10, [sp, #0xa0]
1006f3cb8:     	ldr	x27, [sp, #0x60]
1006f3cbc:     	ldr	x21, [sp, #0x70]
1006f3cc0:     	ldp	x12, x11, [sp, #0xb0]
1006f3cc4:     	ldr	x13, [sp, #0x90]
1006f3cc8:     	b	0x1006f2214 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x3ac>
1006f3ccc:     	ldr	x0, [sp, #0xa8]
1006f3cd0:     	ldr	x8, [x0, #0x8]
1006f3cd4:     	ldr	x8, [x8, #0x30]
1006f3cd8:     	blr	x8
1006f3cdc:     	ldr	x9, [sp, #0xa0]
1006f3ce0:     	ldr	x8, [x9]
1006f3ce4:     	subs	x8, x8, #0x1
1006f3ce8:     	str	x8, [x9]
1006f3cec:     	b.ne	0x1006f31f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x138c>
1006f3cf0:     	ldr	x0, [sp, #0xa0]
1006f3cf4:     	ldr	x8, [x0, #0x8]
1006f3cf8:     	ldr	x8, [x8, #0x30]
1006f3cfc:     	blr	x8
1006f3d00:     	ldr	x27, [sp, #0x60]
1006f3d04:     	ldr	x8, [x27]
1006f3d08:     	subs	x8, x8, #0x1
1006f3d0c:     	str	x8, [x27]
1006f3d10:     	b.ne	0x1006f3208 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x13a0>
1006f3d14:     	mov	x0, x27
1006f3d18:     	ldr	x8, [x27, #0x8]
1006f3d1c:     	ldr	x8, [x8, #0x30]
1006f3d20:     	blr	x8
1006f3d24:     	ldr	x25, [sp, #0x78]
1006f3d28:     	ldr	x8, [x25]
1006f3d2c:     	subs	x8, x8, #0x1
1006f3d30:     	str	x8, [x25]
1006f3d34:     	b.ne	0x1006f321c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x13b4>
1006f3d38:     	mov	x0, x25
1006f3d3c:     	ldr	x8, [x25, #0x8]
1006f3d40:     	ldr	x8, [x8, #0x30]
1006f3d44:     	blr	x8
1006f3d48:     	ldr	x8, [sp, #0x90]
1006f3d4c:     	cbz	x8, 0x1006f3d74 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1f0c>
1006f3d50:     	ldr	x9, [sp, #0x90]
1006f3d54:     	ldr	x8, [x9]
1006f3d58:     	subs	x8, x8, #0x1
1006f3d5c:     	str	x8, [x9]
1006f3d60:     	b.ne	0x1006f3d74 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1f0c>
1006f3d64:     	ldr	x0, [sp, #0x90]
1006f3d68:     	ldr	x8, [x0, #0x8]
1006f3d6c:     	ldr	x8, [x8, #0x30]
1006f3d70:     	blr	x8
1006f3d74:     	ldr	x8, [sp, #0xb0]
1006f3d78:     	cbz	x8, 0x1006f3da0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1f38>
1006f3d7c:     	ldr	x9, [sp, #0xb0]
1006f3d80:     	ldr	x8, [x9]
1006f3d84:     	subs	x8, x8, #0x1
1006f3d88:     	str	x8, [x9]
1006f3d8c:     	b.ne	0x1006f3da0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1f38>
1006f3d90:     	ldr	x0, [sp, #0xb0]
1006f3d94:     	ldr	x8, [x0, #0x8]
1006f3d98:     	ldr	x8, [x8, #0x30]
1006f3d9c:     	blr	x8
1006f3da0:     	ldr	x8, [sp, #0xb8]
1006f3da4:     	cbz	x8, 0x1006f3dcc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1f64>
1006f3da8:     	ldr	x9, [sp, #0xb8]
1006f3dac:     	ldr	x8, [x9]
1006f3db0:     	subs	x8, x8, #0x1
1006f3db4:     	str	x8, [x9]
1006f3db8:     	b.ne	0x1006f3dcc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1f64>
1006f3dbc:     	ldr	x0, [sp, #0xb8]
1006f3dc0:     	ldr	x8, [x0, #0x8]
1006f3dc4:     	ldr	x8, [x8, #0x30]
1006f3dc8:     	blr	x8
1006f3dcc:     	ldr	x8, [sp, #0x70]
1006f3dd0:     	cbz	x8, 0x1006f3df8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1f90>
1006f3dd4:     	ldr	x9, [sp, #0x70]
1006f3dd8:     	ldr	x8, [x9]
1006f3ddc:     	subs	x8, x8, #0x1
1006f3de0:     	str	x8, [x9]
1006f3de4:     	b.ne	0x1006f3df8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1f90>
1006f3de8:     	ldr	x0, [sp, #0x70]
1006f3dec:     	ldr	x8, [x0, #0x8]
1006f3df0:     	ldr	x8, [x8, #0x30]
1006f3df4:     	blr	x8
1006f3df8:     	ldr	x9, [sp, #0xc8]
1006f3dfc:     	ldr	x8, [x9]
1006f3e00:     	subs	x8, x8, #0x1
1006f3e04:     	str	x8, [x9]
1006f3e08:     	b.ne	0x1006f3e1c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1fb4>
1006f3e0c:     	ldr	x0, [sp, #0xc8]
1006f3e10:     	ldr	x8, [x0, #0x8]
1006f3e14:     	ldr	x8, [x8, #0x30]
1006f3e18:     	blr	x8
1006f3e1c:     	ldr	x9, [sp, #0xc0]
1006f3e20:     	ldr	x8, [x9]
1006f3e24:     	subs	x8, x8, #0x1
1006f3e28:     	str	x8, [x9]
1006f3e2c:     	b.ne	0x1006f3e40 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1fd8>
1006f3e30:     	ldr	x0, [sp, #0xc0]
1006f3e34:     	ldr	x8, [x0, #0x8]
1006f3e38:     	ldr	x8, [x8, #0x30]
1006f3e3c:     	blr	x8
1006f3e40:     	ldr	x19, [sp, #0xd0]
1006f3e44:     	ldr	x8, [x19]
1006f3e48:     	subs	x8, x8, #0x1
1006f3e4c:     	str	x8, [x19]
1006f3e50:     	mov	x0, x23
1006f3e54:     	b.ne	0x1006f25d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x76c>
1006f3e58:     	b	0x1006f25bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x754>
1006f3e5c:     	mov	x21, #0x0               ; =0
1006f3e60:     	mov	x9, #0x0                ; =0
1006f3e64:     	mov	x10, #0x0               ; =0
1006f3e68:     	mov	x25, #0x0               ; =0
1006f3e6c:     	ldr	x22, [sp, #0xd8]
1006f3e70:     	ldr	q0, [x22, #0x60]
1006f3e74:     	stur	q0, [x29, #-0xc0]
1006f3e78:     	ldr	x8, [x22, #0x70]
1006f3e7c:     	stur	x8, [x29, #-0xb0]
1006f3e80:     	stp	xzr, xzr, [x22, #0x68]
1006f3e84:     	str	xzr, [x22, #0x60]
1006f3e88:     	mov	w1, #0x21               ; =33
1006f3e8c:     	ldp	x27, x24, [sp, #0x60]
1006f3e90:     	ldr	x28, [sp, #0x78]
1006f3e94:     	ldr	x20, [sp, #0x98]
1006f3e98:     	b	0x1006f2b70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xd08>
1006f3e9c:     	ldr	x9, [sp, #0xd8]
1006f3ea0:     	ldr	q0, [x9, #0x60]
1006f3ea4:     	stur	q0, [x29, #-0xc0]
1006f3ea8:     	ldr	x8, [x9, #0x70]
1006f3eac:     	stur	x8, [x29, #-0xb0]
1006f3eb0:     	stp	xzr, xzr, [x9, #0x68]
1006f3eb4:     	str	xzr, [x9, #0x60]
1006f3eb8:     	ldr	x8, [x20]
1006f3ebc:     	subs	x8, x8, #0x1
1006f3ec0:     	str	x8, [x20]
1006f3ec4:     	b.ne	0x1006f40ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2284>
1006f3ec8:     	ldr	x8, [x20, #0x8]
1006f3ecc:     	ldr	x8, [x8, #0x30]
1006f3ed0:     	mov	x0, x20
1006f3ed4:     	blr	x8
1006f3ed8:     	b	0x1006f40ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2284>
1006f3edc:     	ldr	x9, [sp, #0xd8]
1006f3ee0:     	ldr	q0, [x9, #0x60]
1006f3ee4:     	stur	q0, [x29, #-0xc0]
1006f3ee8:     	ldr	x8, [x9, #0x70]
1006f3eec:     	stur	x8, [x29, #-0xb0]
1006f3ef0:     	stp	xzr, xzr, [x9, #0x68]
1006f3ef4:     	str	xzr, [x9, #0x60]
1006f3ef8:     	mov	w26, #0x23              ; =35
1006f3efc:     	b	0x1006f41dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2374>
1006f3f00:     	ldr	x9, [sp, #0xd8]
1006f3f04:     	ldr	q0, [x9, #0x60]
1006f3f08:     	stur	q0, [x29, #-0xc0]
1006f3f0c:     	ldr	x8, [x9, #0x70]
1006f3f10:     	stur	x8, [x29, #-0xb0]
1006f3f14:     	stp	xzr, xzr, [x9, #0x68]
1006f3f18:     	str	xzr, [x9, #0x60]
1006f3f1c:     	b	0x1006f40ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2284>
1006f3f20:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1006f3f24:     	ldr	x9, [sp, #0xd8]
1006f3f28:     	ldr	q0, [x9, #0x60]
1006f3f2c:     	stur	q0, [x29, #-0xc0]
1006f3f30:     	ldr	x8, [x9, #0x70]
1006f3f34:     	stur	x8, [x29, #-0xb0]
1006f3f38:     	stp	xzr, xzr, [x9, #0x68]
1006f3f3c:     	str	xzr, [x9, #0x60]
1006f3f40:     	b	0x1006f4130 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x22c8>
1006f3f44:     	ldr	x9, [sp, #0xd8]
1006f3f48:     	ldr	q0, [x9, #0x60]
1006f3f4c:     	stur	q0, [x29, #-0xc0]
1006f3f50:     	ldr	x8, [x9, #0x70]
1006f3f54:     	stur	x8, [x29, #-0xb0]
1006f3f58:     	stp	xzr, xzr, [x9, #0x68]
1006f3f5c:     	str	xzr, [x9, #0x60]
1006f3f60:     	b	0x1006f3fa0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2138>
1006f3f64:     	ldr	x9, [sp, #0xd8]
1006f3f68:     	ldr	q0, [x9, #0x60]
1006f3f6c:     	stur	q0, [x29, #-0xc0]
1006f3f70:     	ldr	x8, [x9, #0x70]
1006f3f74:     	stur	x8, [x29, #-0xb0]
1006f3f78:     	stp	xzr, xzr, [x9, #0x68]
1006f3f7c:     	str	xzr, [x9, #0x60]
1006f3f80:     	ldr	x8, [x19]
1006f3f84:     	subs	x8, x8, #0x1
1006f3f88:     	str	x8, [x19]
1006f3f8c:     	b.ne	0x1006f3fa0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2138>
1006f3f90:     	ldr	x8, [x19, #0x8]
1006f3f94:     	ldr	x8, [x8, #0x30]
1006f3f98:     	mov	x0, x19
1006f3f9c:     	blr	x8
1006f3fa0:     	ldur	q0, [x29, #-0xc0]
1006f3fa4:     	stur	q0, [x29, #-0xe0]
1006f3fa8:     	ldur	x8, [x29, #-0xb0]
1006f3fac:     	stur	x8, [x29, #-0xd0]
1006f3fb0:     	b	0x1006f4050 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x21e8>
1006f3fb4:     	mov	x27, #0x0               ; =0
1006f3fb8:     	ldur	q0, [x29, #-0xc0]
1006f3fbc:     	stur	q0, [x29, #-0x80]
1006f3fc0:     	ldur	x8, [x29, #-0xb0]
1006f3fc4:     	stur	x8, [x29, #-0x70]
1006f3fc8:     	stp	xzr, xzr, [x29, #-0xb8]
1006f3fcc:     	stur	xzr, [x29, #-0xc0]
1006f3fd0:     	ldr	x8, [x24]
1006f3fd4:     	subs	x8, x8, #0x1
1006f3fd8:     	str	x8, [x24]
1006f3fdc:     	b.ne	0x1006f3ff0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2188>
1006f3fe0:     	ldr	x8, [x24, #0x8]
1006f3fe4:     	ldr	x8, [x8, #0x30]
1006f3fe8:     	mov	x0, x24
1006f3fec:     	blr	x8
1006f3ff0:     	ldur	q0, [x29, #-0x80]
1006f3ff4:     	stur	q0, [x29, #-0xe0]
1006f3ff8:     	ldur	x8, [x29, #-0x70]
1006f3ffc:     	stur	x8, [x29, #-0xd0]
1006f4000:     	stp	xzr, xzr, [x29, #-0xb8]
1006f4004:     	stur	xzr, [x29, #-0xc0]
1006f4008:     	cbz	x25, 0x1006f402c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x21c4>
1006f400c:     	ldr	x8, [x25]
1006f4010:     	subs	x8, x8, #0x1
1006f4014:     	str	x8, [x25]
1006f4018:     	b.ne	0x1006f402c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x21c4>
1006f401c:     	ldr	x8, [x25, #0x8]
1006f4020:     	ldr	x8, [x8, #0x30]
1006f4024:     	mov	x0, x25
1006f4028:     	blr	x8
1006f402c:     	cbz	x27, 0x1006f4050 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x21e8>
1006f4030:     	ldr	x8, [x27]
1006f4034:     	subs	x8, x8, #0x1
1006f4038:     	str	x8, [x27]
1006f403c:     	b.ne	0x1006f4050 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x21e8>
1006f4040:     	ldr	x8, [x27, #0x8]
1006f4044:     	ldr	x8, [x8, #0x30]
1006f4048:     	mov	x0, x27
1006f404c:     	blr	x8
1006f4050:     	ldur	q0, [x29, #-0xe0]
1006f4054:     	stur	q0, [x29, #-0xc0]
1006f4058:     	ldur	x8, [x29, #-0xd0]
1006f405c:     	stur	x8, [x29, #-0xb0]
1006f4060:     	mov	w26, #0x22              ; =34
1006f4064:     	b	0x1006f41e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2378>
1006f4068:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f406c:     	ldr	x2, [x8, #0xa18]
1006f4070:     	b	0x1006f409c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2234>
1006f4074:     	ldr	x8, [x21]
1006f4078:     	subs	x8, x8, #0x1
1006f407c:     	str	x8, [x21]
1006f4080:     	b.ne	0x1006f4094 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x222c>
1006f4084:     	ldr	x8, [x21, #0x8]
1006f4088:     	ldr	x8, [x8, #0x30]
1006f408c:     	mov	x0, x21
1006f4090:     	blr	x8
1006f4094:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f4098:     	ldr	x2, [x8, #0xa20]
1006f409c:     	sub	x1, x29, #0xc0
1006f40a0:     	ldr	x0, [sp, #0xd8]
1006f40a4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006f40a8:     	ldur	x8, [x29, #-0xc0]
1006f40ac:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f40b0:     	ldr	x9, [x9, #0x388]
1006f40b4:     	cmp	x8, x9
1006f40b8:     	b.eq	0x1006f40d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2270>
1006f40bc:     	cbz	x8, 0x1006f40d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2270>
1006f40c0:     	sub	x8, x29, #0xc0
1006f40c4:     	sub	x1, x29, #0xc0
1006f40c8:     	orr	x2, x8, #0x8
1006f40cc:     	add	x3, x8, #0x10
1006f40d0:     	ldr	x0, [sp, #0xd8]
1006f40d4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006f40d8:     	ldur	x1, [x29, #-0xb8]
1006f40dc:     	ldr	x8, [sp, #0xd8]
1006f40e0:     	ldr	x0, [x8, #0x140]
1006f40e4:     	bl	0x1006f4f50 <_CHAIN_EXCEPTION>
1006f40e8:     	str	xzr, [sp, #0x70]
1006f40ec:     	mov	w26, #0x24              ; =36
1006f40f0:     	b	0x1006f41dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2374>
1006f40f4:     	ldr	x9, [sp, #0xd8]
1006f40f8:     	ldr	q0, [x9, #0x60]
1006f40fc:     	stur	q0, [x29, #-0xc0]
1006f4100:     	ldr	x8, [x9, #0x70]
1006f4104:     	stur	x8, [x29, #-0xb0]
1006f4108:     	stp	xzr, xzr, [x9, #0x68]
1006f410c:     	str	xzr, [x9, #0x60]
1006f4110:     	ldr	x8, [x20]
1006f4114:     	subs	x8, x8, #0x1
1006f4118:     	str	x8, [x20]
1006f411c:     	b.ne	0x1006f4130 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x22c8>
1006f4120:     	ldr	x8, [x20, #0x8]
1006f4124:     	ldr	x8, [x8, #0x30]
1006f4128:     	mov	x0, x20
1006f412c:     	blr	x8
1006f4130:     	mov	w26, #0x25              ; =37
1006f4134:     	b	0x1006f41d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x236c>
1006f4138:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f413c:     	ldr	x2, [x8, #0xa48]
1006f4140:     	sub	x1, x29, #0xc0
1006f4144:     	ldr	x0, [sp, #0xd8]
1006f4148:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006f414c:     	ldur	x8, [x29, #-0xc0]
1006f4150:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f4154:     	ldr	x9, [x9, #0x388]
1006f4158:     	cmp	x8, x9
1006f415c:     	b.eq	0x1006f417c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2314>
1006f4160:     	cbz	x8, 0x1006f417c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2314>
1006f4164:     	sub	x8, x29, #0xc0
1006f4168:     	sub	x1, x29, #0xc0
1006f416c:     	orr	x2, x8, #0x8
1006f4170:     	add	x3, x8, #0x10
1006f4174:     	ldr	x0, [sp, #0xd8]
1006f4178:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006f417c:     	ldur	x1, [x29, #-0xb8]
1006f4180:     	ldr	x8, [sp, #0xd8]
1006f4184:     	ldr	x0, [x8, #0x140]
1006f4188:     	bl	0x1006f4f50 <_CHAIN_EXCEPTION>
1006f418c:     	b	0x1006f41ac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2344>
1006f4190:     	ldr	x9, [sp, #0xd8]
1006f4194:     	ldr	q0, [x9, #0x60]
1006f4198:     	stur	q0, [x29, #-0xc0]
1006f419c:     	ldr	x8, [x9, #0x70]
1006f41a0:     	stur	x8, [x29, #-0xb0]
1006f41a4:     	stp	xzr, xzr, [x9, #0x68]
1006f41a8:     	str	xzr, [x9, #0x60]
1006f41ac:     	mov	w26, #0x26              ; =38
1006f41b0:     	b	0x1006f41d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x236c>
1006f41b4:     	ldr	x9, [sp, #0xd8]
1006f41b8:     	ldr	q0, [x9, #0x60]
1006f41bc:     	stur	q0, [x29, #-0xc0]
1006f41c0:     	ldr	x8, [x9, #0x70]
1006f41c4:     	stur	x8, [x29, #-0xb0]
1006f41c8:     	stp	xzr, xzr, [x9, #0x68]
1006f41cc:     	str	xzr, [x9, #0x60]
1006f41d0:     	mov	w26, #0x21              ; =33
1006f41d4:     	ldr	x8, [sp, #0x58]
1006f41d8:     	str	x8, [sp, #0x70]
1006f41dc:     	stp	x25, x27, [sp, #0xb0]
1006f41e0:     	ldur	q0, [x29, #-0xc0]
1006f41e4:     	stur	q0, [x29, #-0x100]
1006f41e8:     	ldur	x8, [x29, #-0xb0]
1006f41ec:     	stur	x8, [x29, #-0xf0]
1006f41f0:     	stp	xzr, xzr, [x29, #-0xb8]
1006f41f4:     	stur	xzr, [x29, #-0xc0]
1006f41f8:     	ldr	x8, [x28]
1006f41fc:     	subs	x8, x8, #0x1
1006f4200:     	str	x8, [x28]
1006f4204:     	b.ne	0x1006f4218 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x23b0>
1006f4208:     	ldr	x8, [x28, #0x8]
1006f420c:     	ldr	x8, [x8, #0x30]
1006f4210:     	mov	x0, x28
1006f4214:     	blr	x8
1006f4218:     	mov	x25, x28
1006f421c:     	ldr	x9, [sp, #0x80]
1006f4220:     	ldr	x8, [x9]
1006f4224:     	subs	x8, x8, #0x1
1006f4228:     	str	x8, [x9]
1006f422c:     	b.ne	0x1006f4240 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x23d8>
1006f4230:     	ldr	x0, [sp, #0x80]
1006f4234:     	ldr	x8, [x0, #0x8]
1006f4238:     	ldr	x8, [x8, #0x30]
1006f423c:     	blr	x8
1006f4240:     	ldur	q0, [x29, #-0x100]
1006f4244:     	stur	q0, [x29, #-0xc0]
1006f4248:     	ldur	x8, [x29, #-0xf0]
1006f424c:     	stur	x8, [x29, #-0xb0]
1006f4250:     	mov	x1, x26
1006f4254:     	ldp	x27, x24, [sp, #0x60]
1006f4258:     	ldp	x21, x28, [sp, #0x70]
1006f425c:     	ldr	x20, [sp, #0x98]
1006f4260:     	ldp	x10, x9, [sp, #0xb0]
1006f4264:     	ldr	x22, [sp, #0xd8]
1006f4268:     	b	0x1006f2b70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0xd08>
1006f426c:     	ldr	x9, [sp, #0xd8]
1006f4270:     	ldr	q0, [x9, #0x60]
1006f4274:     	stur	q0, [x29, #-0xc0]
1006f4278:     	ldr	x8, [x9, #0x70]
1006f427c:     	stur	x8, [x29, #-0xb0]
1006f4280:     	stp	xzr, xzr, [x9, #0x68]
1006f4284:     	str	xzr, [x9, #0x60]
1006f4288:     	ldr	x8, [x21]
1006f428c:     	subs	x8, x8, #0x1
1006f4290:     	str	x8, [x21]
1006f4294:     	b.eq	0x1006f431c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x24b4>
1006f4298:     	mov	w26, #0x23              ; =35
1006f429c:     	b	0x1006f41dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2374>
1006f42a0:     	ldr	x9, [sp, #0xd8]
1006f42a4:     	ldr	q0, [x9, #0x60]
1006f42a8:     	stur	q0, [x29, #-0xc0]
1006f42ac:     	ldr	x8, [x9, #0x70]
1006f42b0:     	stur	x8, [x29, #-0xb0]
1006f42b4:     	stp	xzr, xzr, [x9, #0x68]
1006f42b8:     	str	xzr, [x9, #0x60]
1006f42bc:     	ldur	q0, [x29, #-0xc0]
1006f42c0:     	stur	q0, [x29, #-0x80]
1006f42c4:     	ldur	x8, [x29, #-0xb0]
1006f42c8:     	stur	x8, [x29, #-0x70]
1006f42cc:     	stp	xzr, xzr, [x29, #-0xb8]
1006f42d0:     	stur	xzr, [x29, #-0xc0]
1006f42d4:     	ldr	x8, [x24]
1006f42d8:     	subs	x8, x8, #0x1
1006f42dc:     	str	x8, [x24]
1006f42e0:     	b.ne	0x1006f42f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x248c>
1006f42e4:     	ldr	x8, [x24, #0x8]
1006f42e8:     	ldr	x8, [x8, #0x30]
1006f42ec:     	mov	x0, x24
1006f42f0:     	blr	x8
1006f42f4:     	cbz	x19, 0x1006f436c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2504>
1006f42f8:     	ldr	x8, [x19]
1006f42fc:     	subs	x8, x8, #0x1
1006f4300:     	str	x8, [x19]
1006f4304:     	b.ne	0x1006f436c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2504>
1006f4308:     	ldr	x8, [x19, #0x8]
1006f430c:     	ldr	x8, [x8, #0x30]
1006f4310:     	mov	x0, x19
1006f4314:     	blr	x8
1006f4318:     	b	0x1006f436c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2504>
1006f431c:     	ldr	x8, [x21, #0x8]
1006f4320:     	ldr	x8, [x8, #0x30]
1006f4324:     	mov	x0, x21
1006f4328:     	blr	x8
1006f432c:     	mov	w26, #0x23              ; =35
1006f4330:     	b	0x1006f41dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2374>
1006f4334:     	mov	w1, #0x20               ; =32
1006f4338:     	ldur	x8, [x29, #-0xb0]
1006f433c:     	cbnz	x8, 0x1006f2ea0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x1038>
1006f4340:     	b	0x1006f2eb4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x104c>
1006f4344:     	ldr	x9, [sp, #0xd8]
1006f4348:     	ldr	q0, [x9, #0x60]
1006f434c:     	stur	q0, [x29, #-0xc0]
1006f4350:     	ldr	x8, [x9, #0x70]
1006f4354:     	stur	x8, [x29, #-0xb0]
1006f4358:     	stp	xzr, xzr, [x9, #0x68]
1006f435c:     	str	xzr, [x9, #0x60]
1006f4360:     	stur	x8, [x29, #-0x70]
1006f4364:     	ldur	q0, [x29, #-0xc0]
1006f4368:     	stur	q0, [x29, #-0x80]
1006f436c:     	ldur	q0, [x29, #-0x80]
1006f4370:     	stur	q0, [x29, #-0xc0]
1006f4374:     	ldur	x8, [x29, #-0x70]
1006f4378:     	stur	x8, [x29, #-0xb0]
1006f437c:     	mov	w26, #0x23              ; =35
1006f4380:     	b	0x1006f41dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2374>
1006f4384:     	mov	w1, #0x20               ; =32
1006f4388:     	ldur	x8, [x29, #-0xb0]
1006f438c:     	cbnz	x8, 0x1006f2f04 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x109c>
1006f4390:     	b	0x1006f2f18 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x10b0>
1006f4394:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006f4398:     	add	x0, x0, #0x9c7
1006f439c:     	ldr	x1, [sp, #0x80]
1006f43a0:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1006f43a4:     	ldr	x0, [sp, #0xd8]
1006f43a8:     	bl	0x1006f4acc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006f43ac:     	tbz	w0, #0x0, 0x1006f4458 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x25f0>
1006f43b0:     	ldr	x8, [sp, #0x90]
1006f43b4:     	cbz	x8, 0x1006f43dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2574>
1006f43b8:     	ldr	x9, [sp, #0x90]
1006f43bc:     	ldr	x8, [x9]
1006f43c0:     	subs	x8, x8, #0x1
1006f43c4:     	str	x8, [x9]
1006f43c8:     	b.ne	0x1006f43dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2574>
1006f43cc:     	ldr	x0, [sp, #0x90]
1006f43d0:     	ldr	x8, [x0, #0x8]
1006f43d4:     	ldr	x8, [x8, #0x30]
1006f43d8:     	blr	x8
1006f43dc:     	ldr	x9, [sp, #0x80]
1006f43e0:     	ldr	x8, [x9]
1006f43e4:     	subs	x8, x8, #0x1
1006f43e8:     	str	x8, [x9]
1006f43ec:     	b.ne	0x1006f4400 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2598>
1006f43f0:     	ldr	x0, [sp, #0x80]
1006f43f4:     	ldr	x8, [x0, #0x8]
1006f43f8:     	ldr	x8, [x8, #0x30]
1006f43fc:     	blr	x8
1006f4400:     	mov	w8, #0x20               ; =32
1006f4404:     	str	w8, [x23, #0x28]
1006f4408:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f440c:     	ldr	x2, [x8, #0xa50]
1006f4410:     	ldr	x0, [sp, #0xd8]
1006f4414:     	ldr	x1, [sp, #0x98]
1006f4418:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006f441c:     	cbnz	x0, 0x1006f3140 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x12d8>
1006f4420:     	ldr	x9, [sp, #0xd8]
1006f4424:     	ldr	q0, [x9, #0x60]
1006f4428:     	stur	q0, [x29, #-0xc0]
1006f442c:     	ldr	x8, [x9, #0x70]
1006f4430:     	stur	x8, [x29, #-0xb0]
1006f4434:     	stp	xzr, xzr, [x9, #0x68]
1006f4438:     	str	xzr, [x9, #0x60]
1006f443c:     	mov	w1, #0x20               ; =32
1006f4440:     	ldp	x9, x10, [sp, #0xa0]
1006f4444:     	ldp	x27, x24, [sp, #0x60]
1006f4448:     	ldp	x21, x28, [sp, #0x70]
1006f444c:     	ldr	x25, [sp, #0x88]
1006f4450:     	ldr	x26, [sp, #0x98]
1006f4454:     	b	0x1006f2fa4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x113c>
1006f4458:     	ldr	x9, [sp, #0xd8]
1006f445c:     	ldr	q0, [x9, #0x60]
1006f4460:     	stur	q0, [x29, #-0xc0]
1006f4464:     	ldr	x8, [x9, #0x70]
1006f4468:     	stp	xzr, xzr, [x9, #0x68]
1006f446c:     	str	xzr, [x9, #0x60]
1006f4470:     	stur	x8, [x29, #-0xf0]
1006f4474:     	ldur	q0, [x29, #-0xc0]
1006f4478:     	stur	q0, [x29, #-0x100]
1006f447c:     	stp	xzr, xzr, [x29, #-0xb8]
1006f4480:     	stur	xzr, [x29, #-0xc0]
1006f4484:     	mov	w26, #0x21              ; =33
1006f4488:     	ldr	x8, [sp, #0x90]
1006f448c:     	cbz	x8, 0x1006f44a8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2640>
1006f4490:     	ldr	x28, [sp, #0x90]
1006f4494:     	ldr	x8, [x28]
1006f4498:     	subs	x8, x8, #0x1
1006f449c:     	str	x8, [x28]
1006f44a0:     	b.ne	0x1006f4218 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x23b0>
1006f44a4:     	b	0x1006f4208 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x23a0>
1006f44a8:     	mov	x25, #0x0               ; =0
1006f44ac:     	ldr	x9, [sp, #0x80]
1006f44b0:     	ldr	x8, [x9]
1006f44b4:     	subs	x8, x8, #0x1
1006f44b8:     	str	x8, [x9]
1006f44bc:     	b.ne	0x1006f4240 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x23d8>
1006f44c0:     	b	0x1006f4230 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x23c8>
1006f44c4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f44c8:     	ldr	x2, [x8, #0x970]
1006f44cc:     	b	0x1006f450c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x26a4>
1006f44d0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f44d4:     	ldr	x2, [x8, #0x9d8]
1006f44d8:     	b	0x1006f450c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x26a4>
1006f44dc:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f44e0:     	ldr	x2, [x8, #0x9f0]
1006f44e4:     	sub	x1, x29, #0xc0
1006f44e8:     	ldr	x0, [sp, #0xd8]
1006f44ec:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f44f0:     	ldr	x8, [x20]
1006f44f4:     	subs	x8, x8, #0x1
1006f44f8:     	str	x8, [x20]
1006f44fc:     	b.ne	0x1006f40ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2284>
1006f4500:     	b	0x1006f3ec8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2060>
1006f4504:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f4508:     	ldr	x2, [x8, #0x9f0]
1006f450c:     	sub	x1, x29, #0xc0
1006f4510:     	ldr	x0, [sp, #0xd8]
1006f4514:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f4518:     	mov	w26, #0x23              ; =35
1006f451c:     	b	0x1006f41dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2374>
1006f4520:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f4524:     	ldr	x2, [x8, #0xa28]
1006f4528:     	b	0x1006f4534 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x26cc>
1006f452c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f4530:     	ldr	x2, [x8, #0xa38]
1006f4534:     	sub	x1, x29, #0xc0
1006f4538:     	ldr	x0, [sp, #0xd8]
1006f453c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f4540:     	b	0x1006f40ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2284>
1006f4544:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f4548:     	ldr	x2, [x8, #0xa00]
1006f454c:     	sub	x1, x29, #0xc0
1006f4550:     	ldr	x0, [sp, #0xd8]
1006f4554:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f4558:     	b	0x1006f42bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__3_bind+0x2454>

00000001006f58b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard>:
1006f58b0:     	sub	sp, sp, #0x1e0
1006f58b4:     	stp	x28, x27, [sp, #0x180]
1006f58b8:     	stp	x26, x25, [sp, #0x190]
1006f58bc:     	stp	x24, x23, [sp, #0x1a0]
1006f58c0:     	stp	x22, x21, [sp, #0x1b0]
1006f58c4:     	stp	x20, x19, [sp, #0x1c0]
1006f58c8:     	stp	x29, x30, [sp, #0x1d0]
1006f58cc:     	add	x29, sp, #0x1d0
1006f58d0:     	mov	x21, x0
1006f58d4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f58d8:     	ldr	x8, [x8, #0x10]
1006f58dc:     	ldr	x8, [x8]
1006f58e0:     	stur	x8, [x29, #-0x60]
1006f58e4:     	ldp	x20, x19, [x2]
1006f58e8:     	stp	xzr, xzr, [x29, #-0xa0]
1006f58ec:     	stur	xzr, [x29, #-0x90]
1006f58f0:     	adrp	x27, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f58f4:     	ldr	x22, [x27, #0x8a0]
1006f58f8:     	cbz	x22, 0x1006f5938 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x88>
1006f58fc:     	ldr	x8, [x22]
1006f5900:     	cmp	x8, #0x2
1006f5904:     	b.lt	0x1006f5914 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x64>
1006f5908:     	sub	x8, x8, #0x1
1006f590c:     	str	x8, [x22]
1006f5910:     	b	0x1006f5938 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x88>
1006f5914:     	ldr	x9, [x22, #0x10]
1006f5918:     	cbz	x9, 0x1006f5960 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xb0>
1006f591c:     	subs	x8, x8, #0x1
1006f5920:     	str	x8, [x22]
1006f5924:     	b.ne	0x1006f5938 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x88>
1006f5928:     	ldr	x8, [x22, #0x8]
1006f592c:     	ldr	x8, [x8, #0x30]
1006f5930:     	mov	x0, x22
1006f5934:     	blr	x8
1006f5938:     	adrp	x23, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f593c:     	add	x23, x23, #0x828
1006f5940:     	ldr	x1, [x23]
1006f5944:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006f5948:     	ldr	x2, [x8, #0x9d0]
1006f594c:     	mov	x0, x21
1006f5950:     	mov	w3, #0x10               ; =16
1006f5954:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006f5958:     	mov	x22, x0
1006f595c:     	str	x0, [x23, #0x78]
1006f5960:     	ldr	x9, [x21, #0x38]
1006f5964:     	add	x10, x22, #0x58
1006f5968:     	ldr	x8, [x9, #0x8]
1006f596c:     	str	x8, [x22, #0x88]
1006f5970:     	str	x10, [x9, #0x8]
1006f5974:     	cbz	x8, 0x1006f59c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x110>
1006f5978:     	ldrb	w9, [x8, #0x45]
1006f597c:     	cmp	w9, #0x1
1006f5980:     	b.eq	0x1006f59a0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xf0>
1006f5984:     	ldr	x9, [x8, #0x38]
1006f5988:     	ldr	x10, [x8, #0x20]
1006f598c:     	ldrsw	x11, [x10, #0xa8]
1006f5990:     	add	x10, x10, x11, lsl #1
1006f5994:     	add	x10, x10, #0xb8
1006f5998:     	cmp	x9, x10
1006f599c:     	b.lo	0x1006f59c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x110>
1006f59a0:     	ldr	x9, [x22, #0x80]
1006f59a4:     	cbz	x9, 0x1006f59c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x110>
1006f59a8:     	ldr	x8, [x8, #0x28]
1006f59ac:     	str	x8, [x9, #0x10]
1006f59b0:     	cbz	x8, 0x1006f59c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x110>
1006f59b4:     	ldr	x9, [x8]
1006f59b8:     	add	x9, x9, #0x1
1006f59bc:     	str	x9, [x8]
1006f59c0:     	str	wzr, [x22, #0x40]
1006f59c4:     	ldr	x8, [x22]
1006f59c8:     	add	x8, x8, #0x1
1006f59cc:     	str	x8, [x22]
1006f59d0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f59d4:     	ldr	x2, [x8, #0x958]
1006f59d8:     	mov	x0, x21
1006f59dc:     	mov	x1, x20
1006f59e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f59e4:     	cbz	x0, 0x1006f5ab8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x208>
1006f59e8:     	mov	x23, x0
1006f59ec:     	mov	w8, #0x2a               ; =42
1006f59f0:     	str	w8, [x22, #0x28]
1006f59f4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f59f8:     	ldr	x2, [x8, #0xa58]
1006f59fc:     	mov	x0, x21
1006f5a00:     	mov	x1, x23
1006f5a04:     	mov	x3, x19
1006f5a08:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006f5a0c:     	ldr	x8, [x23]
1006f5a10:     	subs	x8, x8, #0x1
1006f5a14:     	str	x8, [x23]
1006f5a18:     	b.eq	0x1006f5a9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x1ec>
1006f5a1c:     	cbz	x0, 0x1006f5ab8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x208>
1006f5a20:     	ldr	x8, [x0]
1006f5a24:     	subs	x8, x8, #0x1
1006f5a28:     	str	x8, [x0]
1006f5a2c:     	b.eq	0x1006f5b08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x258>
1006f5a30:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f5a34:     	ldr	x2, [x8, #0x938]
1006f5a38:     	mov	x0, x21
1006f5a3c:     	mov	x1, x20
1006f5a40:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f5a44:     	cbz	x0, 0x1006f5b2c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x27c>
1006f5a48:     	mov	x24, x0
1006f5a4c:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006f5a50:     	add	x26, x26, #0xf78
1006f5a54:     	ldr	x2, [x26, #0xb0]
1006f5a58:     	mov	x0, x21
1006f5a5c:     	mov	x1, x24
1006f5a60:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006f5a64:     	cbz	x0, 0x1006f5b58 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x2a8>
1006f5a68:     	mov	x25, x0
1006f5a6c:     	mov	w8, #0x2b               ; =43
1006f5a70:     	str	w8, [x22, #0x28]
1006f5a74:     	mov	x0, x21
1006f5a78:     	mov	x1, x25
1006f5a7c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006f5a80:     	mov	x23, x0
1006f5a84:     	ldr	x8, [x25]
1006f5a88:     	subs	x8, x8, #0x1
1006f5a8c:     	str	x8, [x25]
1006f5a90:     	b.eq	0x1006f5b60 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x2b0>
1006f5a94:     	cbnz	x23, 0x1006f5b74 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x2c4>
1006f5a98:     	b	0x1006f5d94 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x4e4>
1006f5a9c:     	ldr	x8, [x23, #0x8]
1006f5aa0:     	ldr	x8, [x8, #0x30]
1006f5aa4:     	mov	x24, x0
1006f5aa8:     	mov	x0, x23
1006f5aac:     	blr	x8
1006f5ab0:     	mov	x0, x24
1006f5ab4:     	cbnz	x24, 0x1006f5a20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x170>
1006f5ab8:     	ldr	q0, [x21, #0x60]
1006f5abc:     	stur	q0, [x29, #-0xa0]
1006f5ac0:     	ldr	x23, [x21, #0x70]
1006f5ac4:     	stur	x23, [x29, #-0x90]
1006f5ac8:     	stp	xzr, xzr, [x21, #0x68]
1006f5acc:     	str	xzr, [x21, #0x60]
1006f5ad0:     	mov	w1, #0x2a               ; =42
1006f5ad4:     	cbz	x23, 0x1006f5e64 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x5b4>
1006f5ad8:     	ldr	x8, [x23, #0x18]
1006f5adc:     	cmp	x8, x22
1006f5ae0:     	b.eq	0x1006f5ea0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x5f0>
1006f5ae4:     	mov	x0, x22
1006f5ae8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006f5aec:     	str	x23, [x0, #0x10]
1006f5af0:     	ldr	x8, [x23]
1006f5af4:     	add	x8, x8, #0x1
1006f5af8:     	str	x8, [x23]
1006f5afc:     	ldur	x8, [x29, #-0x90]
1006f5b00:     	cbnz	x8, 0x1006f5e74 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x5c4>
1006f5b04:     	b	0x1006f5e9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x5ec>
1006f5b08:     	ldr	x8, [x0, #0x8]
1006f5b0c:     	ldr	x8, [x8, #0x30]
1006f5b10:     	blr	x8
1006f5b14:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f5b18:     	ldr	x2, [x8, #0x938]
1006f5b1c:     	mov	x0, x21
1006f5b20:     	mov	x1, x20
1006f5b24:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f5b28:     	cbnz	x0, 0x1006f5a48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x198>
1006f5b2c:     	ldr	q0, [x21, #0x60]
1006f5b30:     	stur	q0, [x29, #-0xa0]
1006f5b34:     	ldr	x8, [x21, #0x70]
1006f5b38:     	stur	x8, [x29, #-0x90]
1006f5b3c:     	stp	xzr, xzr, [x21, #0x68]
1006f5b40:     	str	xzr, [x21, #0x60]
1006f5b44:     	str	x8, [sp, #0x60]
1006f5b48:     	ldur	q0, [x29, #-0xa0]
1006f5b4c:     	str	q0, [sp, #0x50]
1006f5b50:     	mov	w1, #0x2b               ; =43
1006f5b54:     	b	0x1006f5e50 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x5a0>
1006f5b58:     	mov	x23, #0x0               ; =0
1006f5b5c:     	b	0x1006f5d94 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x4e4>
1006f5b60:     	ldr	x8, [x25, #0x8]
1006f5b64:     	ldr	x8, [x8, #0x30]
1006f5b68:     	mov	x0, x25
1006f5b6c:     	blr	x8
1006f5b70:     	cbz	x23, 0x1006f5d94 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x4e4>
1006f5b74:     	ldr	x2, [x26, #0xb8]
1006f5b78:     	mov	x0, x21
1006f5b7c:     	mov	x1, x24
1006f5b80:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006f5b84:     	cbz	x0, 0x1006f5d94 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x4e4>
1006f5b88:     	str	x0, [sp, #0x48]
1006f5b8c:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f5b90:     	ldr	x2, [x28, #0x930]
1006f5b94:     	mov	x0, x21
1006f5b98:     	mov	x1, x20
1006f5b9c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f5ba0:     	cbz	x0, 0x1006f5c20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x370>
1006f5ba4:     	mov	x27, x0
1006f5ba8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f5bac:     	ldr	x2, [x8, #0xa60]
1006f5bb0:     	mov	x0, x21
1006f5bb4:     	mov	x1, x27
1006f5bb8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f5bbc:     	mov	x26, x0
1006f5bc0:     	ldr	x8, [x27]
1006f5bc4:     	subs	x8, x8, #0x1
1006f5bc8:     	str	x8, [x27]
1006f5bcc:     	b.ne	0x1006f5be0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x330>
1006f5bd0:     	ldr	x8, [x27, #0x8]
1006f5bd4:     	ldr	x8, [x8, #0x30]
1006f5bd8:     	mov	x0, x27
1006f5bdc:     	blr	x8
1006f5be0:     	cbz	x26, 0x1006f5c20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x370>
1006f5be4:     	mov	w8, #0x2c               ; =44
1006f5be8:     	str	w8, [x22, #0x28]
1006f5bec:     	mov	x0, x21
1006f5bf0:     	mov	x1, x26
1006f5bf4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006f5bf8:     	mov	x27, x0
1006f5bfc:     	ldr	x8, [x26]
1006f5c00:     	subs	x8, x8, #0x1
1006f5c04:     	str	x8, [x26]
1006f5c08:     	b.ne	0x1006f5c1c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x36c>
1006f5c0c:     	ldr	x8, [x26, #0x8]
1006f5c10:     	ldr	x8, [x8, #0x30]
1006f5c14:     	mov	x0, x26
1006f5c18:     	blr	x8
1006f5c1c:     	cbnz	x27, 0x1006f62f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xa40>
1006f5c20:     	mov	x8, x21
1006f5c24:     	ldr	x11, [x8, #0x60]!
1006f5c28:     	ldp	x9, x10, [x21, #0x68]
1006f5c2c:     	stp	x11, x9, [x29, #-0xa0]
1006f5c30:     	stur	x10, [x29, #-0x90]
1006f5c34:     	stp	xzr, xzr, [x8, #0x8]
1006f5c38:     	str	xzr, [x8]
1006f5c3c:     	str	x10, [sp, #0xc0]
1006f5c40:     	ldur	q0, [x29, #-0xa0]
1006f5c44:     	str	q0, [sp, #0xb0]
1006f5c48:     	ldr	x28, [sp, #0x48]
1006f5c4c:     	ldr	q0, [sp, #0xb0]
1006f5c50:     	stur	q0, [x29, #-0xa0]
1006f5c54:     	ldr	x8, [sp, #0xc0]
1006f5c58:     	stur	x8, [x29, #-0x90]
1006f5c5c:     	ldur	q0, [x29, #-0xa0]
1006f5c60:     	str	q0, [sp, #0x90]
1006f5c64:     	ldur	x8, [x29, #-0x90]
1006f5c68:     	str	x8, [sp, #0xa0]
1006f5c6c:     	stp	xzr, xzr, [x29, #-0x98]
1006f5c70:     	stur	xzr, [x29, #-0xa0]
1006f5c74:     	ldr	x25, [x21, #0x140]
1006f5c78:     	cbz	x25, 0x1006f5c88 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x3d8>
1006f5c7c:     	ldr	x8, [x25]
1006f5c80:     	add	x8, x8, #0x1
1006f5c84:     	str	x8, [x25]
1006f5c88:     	ldr	x26, [sp, #0xa0]
1006f5c8c:     	mov	x0, x22
1006f5c90:     	mov	w1, #0x2c               ; =44
1006f5c94:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006f5c98:     	cbz	x26, 0x1006f5cc0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x410>
1006f5c9c:     	str	x26, [x0, #0x10]
1006f5ca0:     	ldr	x8, [x26]
1006f5ca4:     	cbnz	x8, 0x1006f5cc0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x410>
1006f5ca8:     	ldr	x8, [x26, #0x8]
1006f5cac:     	ldr	x8, [x8, #0x30]
1006f5cb0:     	mov	x27, x0
1006f5cb4:     	mov	x0, x26
1006f5cb8:     	blr	x8
1006f5cbc:     	mov	x0, x27
1006f5cc0:     	str	x0, [sp, #0xa0]
1006f5cc4:     	add	x1, sp, #0x90
1006f5cc8:     	mov	x0, x21
1006f5ccc:     	bl	0x1006f5428 <_PUBLISH_CURRENT_EXCEPTION>
1006f5cd0:     	ldr	x8, [x21, #0x140]
1006f5cd4:     	ldr	x1, [x8, #0x8]
1006f5cd8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f5cdc:     	ldr	x8, [x8, #0xc0]
1006f5ce0:     	ldr	x2, [x8]
1006f5ce4:     	mov	x0, x21
1006f5ce8:     	bl	0x1006f5568 <_EXCEPTION_MATCH_BOOL>
1006f5cec:     	mov	x26, x0
1006f5cf0:     	cbz	w0, 0x1006f6080 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x7d0>
1006f5cf4:     	ldr	x8, [x21, #0x140]
1006f5cf8:     	ldr	x9, [x8, #0x8]
1006f5cfc:     	ldr	x10, [x8, #0x28]
1006f5d00:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f5d04:     	ldr	x11, [x11, #0x388]
1006f5d08:     	cmp	x10, #0x0
1006f5d0c:     	csel	x10, x11, x10, eq
1006f5d10:     	mov	w11, #0x2b              ; =43
1006f5d14:     	str	w11, [x22, #0x28]
1006f5d18:     	stp	x9, x8, [x29, #-0x80]
1006f5d1c:     	stur	x10, [x29, #-0x70]
1006f5d20:     	sub	x2, x29, #0x80
1006f5d24:     	mov	x0, x21
1006f5d28:     	mov	x1, x28
1006f5d2c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006f5d30:     	cbz	x0, 0x1006f60a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x7f4>
1006f5d34:     	mov	x27, x0
1006f5d38:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006f5d3c:     	mov	x28, x0
1006f5d40:     	ldr	x8, [x27]
1006f5d44:     	subs	x8, x8, #0x1
1006f5d48:     	str	x8, [x27]
1006f5d4c:     	b.ne	0x1006f5d60 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x4b0>
1006f5d50:     	ldr	x8, [x27, #0x8]
1006f5d54:     	ldr	x8, [x8, #0x30]
1006f5d58:     	mov	x0, x27
1006f5d5c:     	blr	x8
1006f5d60:     	cbz	w28, 0x1006f60c8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x818>
1006f5d64:     	cmn	w28, #0x1
1006f5d68:     	adrp	x27, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f5d6c:     	b.ne	0x1006f61c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x914>
1006f5d70:     	ldr	q0, [x21, #0x60]
1006f5d74:     	stur	q0, [x29, #-0xa0]
1006f5d78:     	ldr	x8, [x21, #0x70]
1006f5d7c:     	stur	x8, [x29, #-0x90]
1006f5d80:     	stp	xzr, xzr, [x21, #0x68]
1006f5d84:     	str	xzr, [x21, #0x60]
1006f5d88:     	mov	w1, #0x2b               ; =43
1006f5d8c:     	ldr	x28, [sp, #0x48]
1006f5d90:     	b	0x1006f6100 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x850>
1006f5d94:     	mov	x8, x21
1006f5d98:     	ldr	x11, [x8, #0x60]!
1006f5d9c:     	mov	x28, #0x0               ; =0
1006f5da0:     	ldp	x9, x10, [x21, #0x68]
1006f5da4:     	stp	x11, x9, [x29, #-0xa0]
1006f5da8:     	stur	x10, [x29, #-0x90]
1006f5dac:     	stp	xzr, xzr, [x8, #0x8]
1006f5db0:     	str	xzr, [x8]
1006f5db4:     	mov	w1, #0x2b               ; =43
1006f5db8:     	ldur	q0, [x29, #-0xa0]
1006f5dbc:     	str	q0, [sp, #0x50]
1006f5dc0:     	ldur	x8, [x29, #-0x90]
1006f5dc4:     	str	x8, [sp, #0x60]
1006f5dc8:     	stp	xzr, xzr, [x29, #-0x98]
1006f5dcc:     	stur	xzr, [x29, #-0xa0]
1006f5dd0:     	ldr	x8, [x24]
1006f5dd4:     	subs	x8, x8, #0x1
1006f5dd8:     	str	x8, [x24]
1006f5ddc:     	b.ne	0x1006f5df8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x548>
1006f5de0:     	ldr	x8, [x24, #0x8]
1006f5de4:     	ldr	x8, [x8, #0x30]
1006f5de8:     	mov	x0, x24
1006f5dec:     	mov	x24, x1
1006f5df0:     	blr	x8
1006f5df4:     	mov	x1, x24
1006f5df8:     	cbz	x23, 0x1006f5e24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x574>
1006f5dfc:     	ldr	x8, [x23]
1006f5e00:     	subs	x8, x8, #0x1
1006f5e04:     	str	x8, [x23]
1006f5e08:     	b.ne	0x1006f5e24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x574>
1006f5e0c:     	ldr	x8, [x23, #0x8]
1006f5e10:     	ldr	x8, [x8, #0x30]
1006f5e14:     	mov	x0, x23
1006f5e18:     	mov	x23, x1
1006f5e1c:     	blr	x8
1006f5e20:     	mov	x1, x23
1006f5e24:     	cbz	x28, 0x1006f5e50 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x5a0>
1006f5e28:     	ldr	x8, [x28]
1006f5e2c:     	subs	x8, x8, #0x1
1006f5e30:     	str	x8, [x28]
1006f5e34:     	b.ne	0x1006f5e50 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x5a0>
1006f5e38:     	ldr	x8, [x28, #0x8]
1006f5e3c:     	ldr	x8, [x8, #0x30]
1006f5e40:     	mov	x0, x28
1006f5e44:     	mov	x23, x1
1006f5e48:     	blr	x8
1006f5e4c:     	mov	x1, x23
1006f5e50:     	ldr	q0, [sp, #0x50]
1006f5e54:     	stur	q0, [x29, #-0xa0]
1006f5e58:     	ldr	x23, [sp, #0x60]
1006f5e5c:     	stur	x23, [x29, #-0x90]
1006f5e60:     	cbnz	x23, 0x1006f5ad8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x228>
1006f5e64:     	mov	x0, x22
1006f5e68:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006f5e6c:     	ldur	x8, [x29, #-0x90]
1006f5e70:     	cbz	x8, 0x1006f5e9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x5ec>
1006f5e74:     	ldr	x9, [x8]
1006f5e78:     	subs	x9, x9, #0x1
1006f5e7c:     	str	x9, [x8]
1006f5e80:     	b.ne	0x1006f5e9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x5ec>
1006f5e84:     	ldr	x9, [x8, #0x8]
1006f5e88:     	ldr	x9, [x9, #0x30]
1006f5e8c:     	mov	x23, x0
1006f5e90:     	mov	x0, x8
1006f5e94:     	blr	x9
1006f5e98:     	mov	x0, x23
1006f5e9c:     	stur	x0, [x29, #-0x90]
1006f5ea0:     	stp	x20, x19, [sp]
1006f5ea4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006f5ea8:     	add	x1, x1, #0x9e6
1006f5eac:     	mov	x0, x22
1006f5eb0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006f5eb4:     	ldr	x0, [x27, #0x8a0]
1006f5eb8:     	cmp	x22, x0
1006f5ebc:     	b.ne	0x1006f5ee0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x630>
1006f5ec0:     	ldr	x8, [x0]
1006f5ec4:     	subs	x8, x8, #0x1
1006f5ec8:     	str	x8, [x0]
1006f5ecc:     	b.ne	0x1006f5edc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x62c>
1006f5ed0:     	ldr	x8, [x0, #0x8]
1006f5ed4:     	ldr	x8, [x8, #0x30]
1006f5ed8:     	blr	x8
1006f5edc:     	str	xzr, [x27, #0x8a0]
1006f5ee0:     	ldr	x8, [x21, #0x38]
1006f5ee4:     	ldr	x9, [x8, #0x8]
1006f5ee8:     	ldp	x22, x9, [x9, #0x28]
1006f5eec:     	str	x9, [x8, #0x8]
1006f5ef0:     	mov	w8, #-0x1               ; =-1
1006f5ef4:     	str	w8, [x22, #0x40]
1006f5ef8:     	ldr	x0, [x22, #0x10]
1006f5efc:     	cbz	x0, 0x1006f5f14 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x664>
1006f5f00:     	str	xzr, [x22, #0x10]
1006f5f04:     	ldr	x8, [x0]
1006f5f08:     	subs	x8, x8, #0x1
1006f5f0c:     	str	x8, [x0]
1006f5f10:     	b.eq	0x1006f600c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x75c>
1006f5f14:     	ldr	x8, [x22]
1006f5f18:     	subs	x8, x8, #0x1
1006f5f1c:     	str	x8, [x22]
1006f5f20:     	b.eq	0x1006f6028 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x778>
1006f5f24:     	str	xzr, [x22, #0x88]
1006f5f28:     	ldr	x8, [x20]
1006f5f2c:     	subs	x8, x8, #0x1
1006f5f30:     	str	x8, [x20]
1006f5f34:     	b.eq	0x1006f604c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x79c>
1006f5f38:     	ldr	x8, [x19]
1006f5f3c:     	subs	x8, x8, #0x1
1006f5f40:     	str	x8, [x19]
1006f5f44:     	b.eq	0x1006f606c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x7bc>
1006f5f48:     	ldur	x8, [x29, #-0x90]
1006f5f4c:     	ldp	x0, x20, [x21, #0x60]
1006f5f50:     	ldr	x19, [x21, #0x70]
1006f5f54:     	ldur	q0, [x29, #-0xa0]
1006f5f58:     	str	q0, [x21, #0x60]
1006f5f5c:     	str	x8, [x21, #0x70]
1006f5f60:     	cbz	x0, 0x1006f5f80 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x6d0>
1006f5f64:     	ldr	x8, [x0]
1006f5f68:     	subs	x8, x8, #0x1
1006f5f6c:     	str	x8, [x0]
1006f5f70:     	b.ne	0x1006f5f80 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x6d0>
1006f5f74:     	ldr	x8, [x0, #0x8]
1006f5f78:     	ldr	x8, [x8, #0x30]
1006f5f7c:     	blr	x8
1006f5f80:     	cbz	x20, 0x1006f5fa4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x6f4>
1006f5f84:     	ldr	x8, [x20]
1006f5f88:     	subs	x8, x8, #0x1
1006f5f8c:     	str	x8, [x20]
1006f5f90:     	b.ne	0x1006f5fa4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x6f4>
1006f5f94:     	ldr	x8, [x20, #0x8]
1006f5f98:     	ldr	x8, [x8, #0x30]
1006f5f9c:     	mov	x0, x20
1006f5fa0:     	blr	x8
1006f5fa4:     	mov	x0, #0x0                ; =0
1006f5fa8:     	cbz	x19, 0x1006f5fd4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x724>
1006f5fac:     	ldr	x8, [x19]
1006f5fb0:     	subs	x8, x8, #0x1
1006f5fb4:     	str	x8, [x19]
1006f5fb8:     	b.ne	0x1006f5fd4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x724>
1006f5fbc:     	ldr	x8, [x19, #0x8]
1006f5fc0:     	ldr	x8, [x8, #0x30]
1006f5fc4:     	mov	x20, x0
1006f5fc8:     	mov	x0, x19
1006f5fcc:     	blr	x8
1006f5fd0:     	mov	x0, x20
1006f5fd4:     	ldur	x8, [x29, #-0x60]
1006f5fd8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f5fdc:     	ldr	x9, [x9, #0x10]
1006f5fe0:     	ldr	x9, [x9]
1006f5fe4:     	cmp	x9, x8
1006f5fe8:     	b.ne	0x1006f6818 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xf68>
1006f5fec:     	ldp	x29, x30, [sp, #0x1d0]
1006f5ff0:     	ldp	x20, x19, [sp, #0x1c0]
1006f5ff4:     	ldp	x22, x21, [sp, #0x1b0]
1006f5ff8:     	ldp	x24, x23, [sp, #0x1a0]
1006f5ffc:     	ldp	x26, x25, [sp, #0x190]
1006f6000:     	ldp	x28, x27, [sp, #0x180]
1006f6004:     	add	sp, sp, #0x1e0
1006f6008:     	ret
1006f600c:     	ldr	x8, [x0, #0x8]
1006f6010:     	ldr	x8, [x8, #0x30]
1006f6014:     	blr	x8
1006f6018:     	ldr	x8, [x22]
1006f601c:     	subs	x8, x8, #0x1
1006f6020:     	str	x8, [x22]
1006f6024:     	b.ne	0x1006f5f24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x674>
1006f6028:     	ldr	x8, [x22, #0x8]
1006f602c:     	ldr	x8, [x8, #0x30]
1006f6030:     	mov	x0, x22
1006f6034:     	blr	x8
1006f6038:     	str	xzr, [x22, #0x88]
1006f603c:     	ldr	x8, [x20]
1006f6040:     	subs	x8, x8, #0x1
1006f6044:     	str	x8, [x20]
1006f6048:     	b.ne	0x1006f5f38 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x688>
1006f604c:     	ldr	x8, [x20, #0x8]
1006f6050:     	ldr	x8, [x8, #0x30]
1006f6054:     	mov	x0, x20
1006f6058:     	blr	x8
1006f605c:     	ldr	x8, [x19]
1006f6060:     	subs	x8, x8, #0x1
1006f6064:     	str	x8, [x19]
1006f6068:     	b.ne	0x1006f5f48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x698>
1006f606c:     	ldr	x8, [x19, #0x8]
1006f6070:     	ldr	x8, [x8, #0x30]
1006f6074:     	mov	x0, x19
1006f6078:     	blr	x8
1006f607c:     	b	0x1006f5f48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x698>
1006f6080:     	sub	x1, x29, #0xa0
1006f6084:     	mov	x0, x21
1006f6088:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006f608c:     	tbz	w0, #0x0, 0x1006f663c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xd8c>
1006f6090:     	mov	w1, #0x0                ; =0
1006f6094:     	adrp	x27, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6098:     	ldur	x8, [x29, #-0x90]
1006f609c:     	cbnz	x8, 0x1006f60ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x83c>
1006f60a0:     	b	0x1006f6100 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x850>
1006f60a4:     	ldr	q0, [x21, #0x60]
1006f60a8:     	stur	q0, [x29, #-0xa0]
1006f60ac:     	ldr	x8, [x21, #0x70]
1006f60b0:     	stur	x8, [x29, #-0x90]
1006f60b4:     	stp	xzr, xzr, [x21, #0x68]
1006f60b8:     	str	xzr, [x21, #0x60]
1006f60bc:     	mov	w1, #0x2b               ; =43
1006f60c0:     	adrp	x27, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f60c4:     	b	0x1006f6100 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x850>
1006f60c8:     	sub	x1, x29, #0xa0
1006f60cc:     	mov	x0, x21
1006f60d0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006f60d4:     	adrp	x27, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f60d8:     	tbz	w0, #0x0, 0x1006f6650 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xda0>
1006f60dc:     	mov	w1, #0x0                ; =0
1006f60e0:     	ldr	x28, [sp, #0x48]
1006f60e4:     	ldur	x8, [x29, #-0x90]
1006f60e8:     	cbz	x8, 0x1006f6100 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x850>
1006f60ec:     	ldr	x9, [x8, #0x18]
1006f60f0:     	cmp	x9, x22
1006f60f4:     	b.ne	0x1006f6100 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x850>
1006f60f8:     	ldr	w8, [x8, #0x24]
1006f60fc:     	str	w8, [x22, #0x28]
1006f6100:     	ldur	q0, [x29, #-0xa0]
1006f6104:     	stur	q0, [x29, #-0x80]
1006f6108:     	ldur	x8, [x29, #-0x90]
1006f610c:     	stur	x8, [x29, #-0x70]
1006f6110:     	stp	xzr, xzr, [x29, #-0x98]
1006f6114:     	stur	xzr, [x29, #-0xa0]
1006f6118:     	ldr	x0, [x21, #0x140]
1006f611c:     	str	x25, [x21, #0x140]
1006f6120:     	cbz	x0, 0x1006f6148 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x898>
1006f6124:     	ldr	x8, [x0]
1006f6128:     	subs	x8, x8, #0x1
1006f612c:     	str	x8, [x0]
1006f6130:     	b.ne	0x1006f6148 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x898>
1006f6134:     	ldr	x8, [x0, #0x8]
1006f6138:     	ldr	x8, [x8, #0x30]
1006f613c:     	mov	x25, x1
1006f6140:     	blr	x8
1006f6144:     	mov	x1, x25
1006f6148:     	ldur	q0, [x29, #-0x80]
1006f614c:     	str	q0, [sp, #0x70]
1006f6150:     	ldur	x8, [x29, #-0x70]
1006f6154:     	str	x8, [sp, #0x80]
1006f6158:     	stp	xzr, xzr, [x29, #-0x98]
1006f615c:     	stur	xzr, [x29, #-0xa0]
1006f6160:     	cbz	w26, 0x1006f6178 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x8c8>
1006f6164:     	ldur	q0, [x29, #-0x80]
1006f6168:     	stur	q0, [x29, #-0xa0]
1006f616c:     	ldur	x8, [x29, #-0x70]
1006f6170:     	stur	x8, [x29, #-0x90]
1006f6174:     	b	0x1006f5db8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x508>
1006f6178:     	mov	x25, x1
1006f617c:     	mov	w8, #0x2b               ; =43
1006f6180:     	str	w8, [x22, #0x28]
1006f6184:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6188:     	ldr	x2, [x8, #0xa50]
1006f618c:     	mov	x0, x21
1006f6190:     	mov	x1, x28
1006f6194:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006f6198:     	cbz	x0, 0x1006f6278 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x9c8>
1006f619c:     	ldr	x8, [x0]
1006f61a0:     	subs	x8, x8, #0x1
1006f61a4:     	str	x8, [x0]
1006f61a8:     	mov	x1, x25
1006f61ac:     	b.ne	0x1006f6164 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x8b4>
1006f61b0:     	ldr	x8, [x0, #0x8]
1006f61b4:     	ldr	x8, [x8, #0x30]
1006f61b8:     	blr	x8
1006f61bc:     	mov	x1, x25
1006f61c0:     	b	0x1006f6164 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x8b4>
1006f61c4:     	ldr	x0, [x21, #0x140]
1006f61c8:     	str	x25, [x21, #0x140]
1006f61cc:     	ldr	x28, [sp, #0x48]
1006f61d0:     	cbz	x0, 0x1006f61f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x940>
1006f61d4:     	ldr	x8, [x0]
1006f61d8:     	subs	x8, x8, #0x1
1006f61dc:     	str	x8, [x0]
1006f61e0:     	b.ne	0x1006f61f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x940>
1006f61e4:     	ldr	x8, [x0, #0x8]
1006f61e8:     	ldr	x8, [x8, #0x30]
1006f61ec:     	blr	x8
1006f61f0:     	ldr	x0, [x21, #0x38]
1006f61f4:     	bl	0x1006f0800 <_popFrameStack>
1006f61f8:     	ldr	x8, [x24]
1006f61fc:     	subs	x8, x8, #0x1
1006f6200:     	str	x8, [x24]
1006f6204:     	b.eq	0x1006f629c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x9ec>
1006f6208:     	ldr	x8, [x23]
1006f620c:     	subs	x8, x8, #0x1
1006f6210:     	str	x8, [x23]
1006f6214:     	b.eq	0x1006f62bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xa0c>
1006f6218:     	ldr	x8, [x28]
1006f621c:     	subs	x8, x8, #0x1
1006f6220:     	str	x8, [x28]
1006f6224:     	b.eq	0x1006f62dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xa2c>
1006f6228:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f622c:     	ldr	x8, [x8, #0x388]
1006f6230:     	ldr	x9, [x8]
1006f6234:     	add	x9, x9, #0x1
1006f6238:     	str	x9, [x8]
1006f623c:     	ldr	x8, [x20]
1006f6240:     	subs	x8, x8, #0x1
1006f6244:     	str	x8, [x20]
1006f6248:     	b.ne	0x1006f625c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x9ac>
1006f624c:     	ldr	x8, [x20, #0x8]
1006f6250:     	ldr	x8, [x8, #0x30]
1006f6254:     	mov	x0, x20
1006f6258:     	blr	x8
1006f625c:     	ldr	x8, [x19]
1006f6260:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f6264:     	ldr	x0, [x0, #0x388]
1006f6268:     	subs	x8, x8, #0x1
1006f626c:     	str	x8, [x19]
1006f6270:     	b.ne	0x1006f5fd4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x724>
1006f6274:     	b	0x1006f5fbc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x70c>
1006f6278:     	ldr	q0, [x21, #0x60]
1006f627c:     	stur	q0, [x29, #-0xa0]
1006f6280:     	ldr	x8, [x21, #0x70]
1006f6284:     	stur	x8, [x29, #-0x90]
1006f6288:     	stp	xzr, xzr, [x21, #0x68]
1006f628c:     	str	xzr, [x21, #0x60]
1006f6290:     	add	x0, sp, #0x70
1006f6294:     	bl	0x1006f569c <_RELEASE_ERROR_OCCURRED_STATE>
1006f6298:     	b	0x1006f5db4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x504>
1006f629c:     	ldr	x8, [x24, #0x8]
1006f62a0:     	ldr	x8, [x8, #0x30]
1006f62a4:     	mov	x0, x24
1006f62a8:     	blr	x8
1006f62ac:     	ldr	x8, [x23]
1006f62b0:     	subs	x8, x8, #0x1
1006f62b4:     	str	x8, [x23]
1006f62b8:     	b.ne	0x1006f6218 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x968>
1006f62bc:     	ldr	x8, [x23, #0x8]
1006f62c0:     	ldr	x8, [x8, #0x30]
1006f62c4:     	mov	x0, x23
1006f62c8:     	blr	x8
1006f62cc:     	ldr	x8, [x28]
1006f62d0:     	subs	x8, x8, #0x1
1006f62d4:     	str	x8, [x28]
1006f62d8:     	b.ne	0x1006f6228 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x978>
1006f62dc:     	ldr	x8, [x28, #0x8]
1006f62e0:     	ldr	x8, [x8, #0x30]
1006f62e4:     	mov	x0, x28
1006f62e8:     	blr	x8
1006f62ec:     	b	0x1006f6228 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x978>
1006f62f0:     	mov	x0, x27
1006f62f4:     	bl	0x102497c8c <_MAKE_ITERATOR>
1006f62f8:     	mov	x25, x0
1006f62fc:     	ldr	x8, [x27]
1006f6300:     	subs	x8, x8, #0x1
1006f6304:     	str	x8, [x27]
1006f6308:     	b.ne	0x1006f631c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xa6c>
1006f630c:     	ldr	x8, [x27, #0x8]
1006f6310:     	ldr	x8, [x8, #0x30]
1006f6314:     	mov	x0, x27
1006f6318:     	blr	x8
1006f631c:     	cbz	x25, 0x1006f5c20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x370>
1006f6320:     	mov	x27, x25
1006f6324:     	mov	x0, x21
1006f6328:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006f632c:     	mov	x25, x0
1006f6330:     	mov	x26, #0x0               ; =0
1006f6334:     	str	xzr, [sp, #0x30]
1006f6338:     	mov	x8, #0x0                ; =0
1006f633c:     	stp	x27, x0, [sp, #0x10]
1006f6340:     	str	x8, [sp, #0x38]
1006f6344:     	ldr	x8, [x27, #0x8]
1006f6348:     	ldr	x8, [x8, #0xe0]
1006f634c:     	cbz	x8, 0x1006f6664 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xdb4>
1006f6350:     	mov	x0, x27
1006f6354:     	blr	x8
1006f6358:     	cbz	x0, 0x1006f6674 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xdc4>
1006f635c:     	cbz	x26, 0x1006f638c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xadc>
1006f6360:     	ldr	x8, [x26]
1006f6364:     	subs	x8, x8, #0x1
1006f6368:     	str	x8, [x26]
1006f636c:     	b.ne	0x1006f638c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xadc>
1006f6370:     	ldr	x8, [x26, #0x8]
1006f6374:     	ldr	x8, [x8, #0x30]
1006f6378:     	mov	x25, x0
1006f637c:     	mov	x0, x26
1006f6380:     	blr	x8
1006f6384:     	mov	x0, x25
1006f6388:     	ldr	x25, [sp, #0x18]
1006f638c:     	str	x0, [sp, #0x20]
1006f6390:     	bl	0x102497d8c <_MAKE_UNPACK_ITERATOR>
1006f6394:     	cbz	x0, 0x1006f65bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xd0c>
1006f6398:     	mov	x26, x0
1006f639c:     	ldr	x8, [x0, #0x8]
1006f63a0:     	ldr	x8, [x8, #0xe0]
1006f63a4:     	blr	x8
1006f63a8:     	str	x0, [sp, #0x28]
1006f63ac:     	cbz	x0, 0x1006f681c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xf6c>
1006f63b0:     	mov	x27, x0
1006f63b4:     	ldr	x8, [x26, #0x8]
1006f63b8:     	ldr	x8, [x8, #0xe0]
1006f63bc:     	mov	x0, x26
1006f63c0:     	blr	x8
1006f63c4:     	str	x0, [sp, #0x40]
1006f63c8:     	cbz	x0, 0x1006f6834 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xf84>
1006f63cc:     	sub	x1, x29, #0xa0
1006f63d0:     	mov	x0, x21
1006f63d4:     	mov	x2, x26
1006f63d8:     	mov	w3, #0x2                ; =2
1006f63dc:     	bl	0x1006f19a8 <_UNPACK_ITERATOR_CHECK>
1006f63e0:     	tbz	w0, #0x0, 0x1006f6850 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xfa0>
1006f63e4:     	ldr	x8, [x26]
1006f63e8:     	subs	x8, x8, #0x1
1006f63ec:     	str	x8, [x26]
1006f63f0:     	b.ne	0x1006f6404 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xb54>
1006f63f4:     	ldr	x8, [x26, #0x8]
1006f63f8:     	ldr	x8, [x8, #0x30]
1006f63fc:     	mov	x0, x26
1006f6400:     	blr	x8
1006f6404:     	ldr	x8, [x27]
1006f6408:     	add	x8, x8, #0x1
1006f640c:     	str	x8, [x27]
1006f6410:     	ldr	x0, [sp, #0x38]
1006f6414:     	cbz	x0, 0x1006f6434 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xb84>
1006f6418:     	ldr	x8, [x0]
1006f641c:     	subs	x8, x8, #0x1
1006f6420:     	str	x8, [x0]
1006f6424:     	b.ne	0x1006f6434 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xb84>
1006f6428:     	ldr	x8, [x0, #0x8]
1006f642c:     	ldr	x8, [x8, #0x30]
1006f6430:     	blr	x8
1006f6434:     	ldr	x8, [x27]
1006f6438:     	subs	x8, x8, #0x1
1006f643c:     	str	x8, [x27]
1006f6440:     	ldr	x26, [sp, #0x30]
1006f6444:     	b.ne	0x1006f6458 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xba8>
1006f6448:     	ldr	x8, [x27, #0x8]
1006f644c:     	ldr	x8, [x8, #0x30]
1006f6450:     	mov	x0, x27
1006f6454:     	blr	x8
1006f6458:     	ldr	x27, [sp, #0x40]
1006f645c:     	ldr	x8, [x27]
1006f6460:     	add	x8, x8, #0x1
1006f6464:     	str	x8, [x27]
1006f6468:     	cbz	x26, 0x1006f648c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xbdc>
1006f646c:     	ldr	x8, [x26]
1006f6470:     	subs	x8, x8, #0x1
1006f6474:     	str	x8, [x26]
1006f6478:     	b.ne	0x1006f648c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xbdc>
1006f647c:     	ldr	x8, [x26, #0x8]
1006f6480:     	ldr	x8, [x8, #0x30]
1006f6484:     	mov	x0, x26
1006f6488:     	blr	x8
1006f648c:     	ldr	x8, [x27]
1006f6490:     	subs	x8, x8, #0x1
1006f6494:     	str	x8, [x27]
1006f6498:     	b.ne	0x1006f64ac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xbfc>
1006f649c:     	ldr	x8, [x27, #0x8]
1006f64a0:     	ldr	x8, [x8, #0x30]
1006f64a4:     	mov	x0, x27
1006f64a8:     	blr	x8
1006f64ac:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f64b0:     	ldr	x2, [x8, #0xa20]
1006f64b4:     	mov	x0, x21
1006f64b8:     	mov	x1, x27
1006f64bc:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f64c0:     	cbz	x0, 0x1006f65e4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xd34>
1006f64c4:     	mov	x26, x0
1006f64c8:     	mov	x1, x19
1006f64cc:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
1006f64d0:     	mov	x27, x0
1006f64d4:     	ldr	x8, [x26]
1006f64d8:     	subs	x8, x8, #0x1
1006f64dc:     	str	x8, [x26]
1006f64e0:     	b.ne	0x1006f64f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xc44>
1006f64e4:     	ldr	x8, [x26, #0x8]
1006f64e8:     	ldr	x8, [x8, #0x30]
1006f64ec:     	mov	x0, x26
1006f64f0:     	blr	x8
1006f64f4:     	cmp	w27, #0x1
1006f64f8:     	b.eq	0x1006f650c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xc5c>
1006f64fc:     	cmn	w27, #0x1
1006f6500:     	ldr	x27, [sp, #0x10]
1006f6504:     	b.ne	0x1006f6524 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xc74>
1006f6508:     	b	0x1006f6610 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xd60>
1006f650c:     	mov	x0, x25
1006f6510:     	ldr	x1, [sp, #0x28]
1006f6514:     	ldr	x2, [sp, #0x40]
1006f6518:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f651c:     	ldr	x27, [sp, #0x10]
1006f6520:     	cbnz	w0, 0x1006f6610 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xd60>
1006f6524:     	ldr	x25, [x21, #0x10]
1006f6528:     	ldr	x8, [x25, #0x28]
1006f652c:     	add	x8, x8, #0x160
1006f6530:     	ldar	w8, [x8]
1006f6534:     	cbnz	w8, 0x1006f6544 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xc94>
1006f6538:     	add	x8, x25, #0x78
1006f653c:     	ldar	w8, [x8]
1006f6540:     	cbz	w8, 0x1006f6554 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xca4>
1006f6544:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1006f6548:     	tbz	w0, #0x1f, 0x1006f6554 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xca4>
1006f654c:     	ldur	x8, [x21, #0x60]
1006f6550:     	cbnz	x8, 0x1006f6594 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xce4>
1006f6554:     	add	x8, x25, #0x68
1006f6558:     	ldar	w8, [x8]
1006f655c:     	cbz	w8, 0x1006f656c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xcbc>
1006f6560:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1006f6564:     	mov	x0, x21
1006f6568:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1006f656c:     	ldr	x1, [x21, #0x90]
1006f6570:     	ldr	x8, [sp, #0x40]
1006f6574:     	str	x8, [sp, #0x30]
1006f6578:     	ldp	x26, x8, [sp, #0x20]
1006f657c:     	ldr	x25, [sp, #0x18]
1006f6580:     	cbz	x1, 0x1006f6340 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xa90>
1006f6584:     	str	xzr, [x21, #0x90]
1006f6588:     	mov	x0, x21
1006f658c:     	bl	0x1006f5734 <_SET_CURRENT_EXCEPTION_TYPE0>
1006f6590:     	ldr	x8, [x21, #0x60]
1006f6594:     	stur	x8, [x29, #-0xa0]
1006f6598:     	ldur	q0, [x21, #0x68]
1006f659c:     	stur	q0, [x29, #-0x98]
1006f65a0:     	stp	xzr, xzr, [x21, #0x60]
1006f65a4:     	stur	xzr, [x21, #0x70]
1006f65a8:     	ldp	x26, x28, [sp, #0x40]
1006f65ac:     	ldr	x8, [sp, #0x28]
1006f65b0:     	str	x8, [sp, #0x38]
1006f65b4:     	ldp	x27, x25, [sp, #0x10]
1006f65b8:     	b	0x1006f6914 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x1064>
1006f65bc:     	ldr	q0, [x21, #0x60]
1006f65c0:     	stur	q0, [x29, #-0xa0]
1006f65c4:     	ldr	x8, [x21, #0x70]
1006f65c8:     	stur	x8, [x29, #-0x90]
1006f65cc:     	stp	xzr, xzr, [x21, #0x68]
1006f65d0:     	stur	xzr, [x21, #0x60]
1006f65d4:     	stur	x8, [x29, #-0xd0]
1006f65d8:     	ldur	q0, [x29, #-0xa0]
1006f65dc:     	stur	q0, [x29, #-0xe0]
1006f65e0:     	b	0x1006f68fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x104c>
1006f65e4:     	ldr	q0, [x21, #0x60]
1006f65e8:     	stur	q0, [x29, #-0xa0]
1006f65ec:     	ldr	x8, [x21, #0x70]
1006f65f0:     	stur	x8, [x29, #-0x90]
1006f65f4:     	stp	xzr, xzr, [x21, #0x68]
1006f65f8:     	stur	xzr, [x21, #0x60]
1006f65fc:     	ldp	x26, x28, [sp, #0x40]
1006f6600:     	ldr	x8, [sp, #0x28]
1006f6604:     	str	x8, [sp, #0x38]
1006f6608:     	ldr	x27, [sp, #0x10]
1006f660c:     	b	0x1006f6914 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x1064>
1006f6610:     	ldr	q0, [x21, #0x60]
1006f6614:     	stur	q0, [x29, #-0xa0]
1006f6618:     	ldr	x8, [x21, #0x70]
1006f661c:     	stur	x8, [x29, #-0x90]
1006f6620:     	stp	xzr, xzr, [x21, #0x68]
1006f6624:     	stur	xzr, [x21, #0x60]
1006f6628:     	ldp	x26, x28, [sp, #0x40]
1006f662c:     	ldr	x8, [sp, #0x28]
1006f6630:     	str	x8, [sp, #0x38]
1006f6634:     	ldr	x25, [sp, #0x18]
1006f6638:     	b	0x1006f6914 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x1064>
1006f663c:     	mov	w1, #0x2b               ; =43
1006f6640:     	adrp	x27, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6644:     	ldur	x8, [x29, #-0x90]
1006f6648:     	cbnz	x8, 0x1006f60ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x83c>
1006f664c:     	b	0x1006f6100 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x850>
1006f6650:     	mov	w1, #0x2b               ; =43
1006f6654:     	ldr	x28, [sp, #0x48]
1006f6658:     	ldur	x8, [x29, #-0x90]
1006f665c:     	cbnz	x8, 0x1006f60ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x83c>
1006f6660:     	b	0x1006f6100 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x850>
1006f6664:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006f6668:     	add	x0, x0, #0x9c7
1006f666c:     	mov	x1, x27
1006f6670:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1006f6674:     	mov	x0, x21
1006f6678:     	bl	0x1006f4acc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006f667c:     	tbz	w0, #0x0, 0x1006f66b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xe04>
1006f6680:     	ldr	x8, [x25]
1006f6684:     	add	x8, x8, #0x1
1006f6688:     	str	x8, [x25]
1006f668c:     	ldr	x8, [x27]
1006f6690:     	subs	x8, x8, #0x1
1006f6694:     	str	x8, [x27]
1006f6698:     	b.eq	0x1006f66dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xe2c>
1006f669c:     	ldr	x8, [x25]
1006f66a0:     	subs	x8, x8, #0x1
1006f66a4:     	str	x8, [x25]
1006f66a8:     	b.eq	0x1006f66fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xe4c>
1006f66ac:     	cbnz	x26, 0x1006f6710 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xe60>
1006f66b0:     	b	0x1006f6730 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xe80>
1006f66b4:     	ldr	q0, [x21, #0x60]
1006f66b8:     	stur	q0, [x29, #-0xa0]
1006f66bc:     	ldr	x8, [x21, #0x70]
1006f66c0:     	stur	x8, [x29, #-0x90]
1006f66c4:     	stp	xzr, xzr, [x21, #0x68]
1006f66c8:     	stur	xzr, [x21, #0x60]
1006f66cc:     	mov	x0, x26
1006f66d0:     	ldr	x28, [sp, #0x48]
1006f66d4:     	ldr	x26, [sp, #0x30]
1006f66d8:     	b	0x1006f6918 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x1068>
1006f66dc:     	ldr	x8, [x27, #0x8]
1006f66e0:     	ldr	x8, [x8, #0x30]
1006f66e4:     	mov	x0, x27
1006f66e8:     	blr	x8
1006f66ec:     	ldr	x8, [x25]
1006f66f0:     	subs	x8, x8, #0x1
1006f66f4:     	str	x8, [x25]
1006f66f8:     	b.ne	0x1006f66ac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xdfc>
1006f66fc:     	ldr	x8, [x25, #0x8]
1006f6700:     	ldr	x8, [x8, #0x30]
1006f6704:     	mov	x0, x25
1006f6708:     	blr	x8
1006f670c:     	cbz	x26, 0x1006f6730 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xe80>
1006f6710:     	ldr	x8, [x26]
1006f6714:     	subs	x8, x8, #0x1
1006f6718:     	str	x8, [x26]
1006f671c:     	b.ne	0x1006f6730 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xe80>
1006f6720:     	ldr	x8, [x26, #0x8]
1006f6724:     	ldr	x8, [x8, #0x30]
1006f6728:     	mov	x0, x26
1006f672c:     	blr	x8
1006f6730:     	ldr	x0, [sp, #0x38]
1006f6734:     	cbz	x0, 0x1006f6754 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xea4>
1006f6738:     	ldr	x8, [x0]
1006f673c:     	subs	x8, x8, #0x1
1006f6740:     	str	x8, [x0]
1006f6744:     	b.ne	0x1006f6754 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xea4>
1006f6748:     	ldr	x8, [x0, #0x8]
1006f674c:     	ldr	x8, [x8, #0x30]
1006f6750:     	blr	x8
1006f6754:     	ldr	x0, [sp, #0x30]
1006f6758:     	cbz	x0, 0x1006f6778 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xec8>
1006f675c:     	ldr	x8, [x0]
1006f6760:     	subs	x8, x8, #0x1
1006f6764:     	str	x8, [x0]
1006f6768:     	b.ne	0x1006f6778 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xec8>
1006f676c:     	ldr	x8, [x0, #0x8]
1006f6770:     	ldr	x8, [x8, #0x30]
1006f6774:     	blr	x8
1006f6778:     	ldr	x2, [x28, #0x930]
1006f677c:     	mov	x0, x21
1006f6780:     	mov	x1, x20
1006f6784:     	mov	x3, x25
1006f6788:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006f678c:     	mov	x26, x0
1006f6790:     	ldr	x8, [x25]
1006f6794:     	subs	x8, x8, #0x1
1006f6798:     	str	x8, [x25]
1006f679c:     	b.ne	0x1006f67b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xf00>
1006f67a0:     	ldr	x8, [x25, #0x8]
1006f67a4:     	ldr	x8, [x8, #0x30]
1006f67a8:     	mov	x0, x25
1006f67ac:     	blr	x8
1006f67b0:     	ldr	x28, [sp, #0x48]
1006f67b4:     	tbz	w26, #0x0, 0x1006f67fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xf4c>
1006f67b8:     	mov	w8, #0x2b               ; =43
1006f67bc:     	str	w8, [x22, #0x28]
1006f67c0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f67c4:     	ldr	x2, [x8, #0xa50]
1006f67c8:     	mov	x0, x21
1006f67cc:     	mov	x1, x28
1006f67d0:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006f67d4:     	cbnz	x0, 0x1006f61d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x924>
1006f67d8:     	ldr	q0, [x21, #0x60]
1006f67dc:     	stur	q0, [x29, #-0xa0]
1006f67e0:     	ldr	x8, [x21, #0x70]
1006f67e4:     	stur	x8, [x29, #-0x90]
1006f67e8:     	stp	xzr, xzr, [x21, #0x68]
1006f67ec:     	stur	xzr, [x21, #0x60]
1006f67f0:     	mov	w1, #0x2b               ; =43
1006f67f4:     	adrp	x27, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f67f8:     	b	0x1006f5db8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x508>
1006f67fc:     	ldr	q0, [x21, #0x60]
1006f6800:     	stur	q0, [x29, #-0xa0]
1006f6804:     	ldr	x8, [x21, #0x70]
1006f6808:     	stur	x8, [x29, #-0x90]
1006f680c:     	stp	xzr, xzr, [x21, #0x68]
1006f6810:     	stur	xzr, [x21, #0x60]
1006f6814:     	b	0x1006f5c5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x3ac>
1006f6818:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1006f681c:     	add	x0, x21, #0x60
1006f6820:     	sub	x1, x29, #0xa0
1006f6824:     	sub	x3, x29, #0xc0
1006f6828:     	mov	x2, x21
1006f682c:     	bl	0x10249844c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard.cold.2>
1006f6830:     	b	0x1006f6848 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xf98>
1006f6834:     	add	x0, x21, #0x60
1006f6838:     	sub	x1, x29, #0xa0
1006f683c:     	sub	x3, x29, #0xc0
1006f6840:     	mov	x2, x21
1006f6844:     	bl	0x1024983e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard.cold.1>
1006f6848:     	ldur	x8, [x29, #-0xc0]
1006f684c:     	str	x8, [sp, #0x40]
1006f6850:     	ldur	q0, [x29, #-0xa0]
1006f6854:     	stur	q0, [x29, #-0xc0]
1006f6858:     	ldur	x8, [x29, #-0x90]
1006f685c:     	stur	x8, [x29, #-0xb0]
1006f6860:     	stp	xzr, xzr, [x29, #-0x98]
1006f6864:     	stur	xzr, [x29, #-0xa0]
1006f6868:     	ldr	x8, [x26]
1006f686c:     	subs	x8, x8, #0x1
1006f6870:     	str	x8, [x26]
1006f6874:     	b.ne	0x1006f6888 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0xfd8>
1006f6878:     	ldr	x8, [x26, #0x8]
1006f687c:     	ldr	x8, [x8, #0x30]
1006f6880:     	mov	x0, x26
1006f6884:     	blr	x8
1006f6888:     	ldur	q0, [x29, #-0xc0]
1006f688c:     	stur	q0, [x29, #-0xe0]
1006f6890:     	ldur	x8, [x29, #-0xb0]
1006f6894:     	stur	x8, [x29, #-0xd0]
1006f6898:     	stp	xzr, xzr, [x29, #-0x98]
1006f689c:     	stur	xzr, [x29, #-0xa0]
1006f68a0:     	ldr	x8, [sp, #0x28]
1006f68a4:     	cbz	x8, 0x1006f68cc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x101c>
1006f68a8:     	ldr	x9, [sp, #0x28]
1006f68ac:     	ldr	x8, [x9]
1006f68b0:     	subs	x8, x8, #0x1
1006f68b4:     	str	x8, [x9]
1006f68b8:     	b.ne	0x1006f68cc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x101c>
1006f68bc:     	ldr	x0, [sp, #0x28]
1006f68c0:     	ldr	x8, [x0, #0x8]
1006f68c4:     	ldr	x8, [x8, #0x30]
1006f68c8:     	blr	x8
1006f68cc:     	ldr	x27, [sp, #0x10]
1006f68d0:     	ldr	x8, [sp, #0x40]
1006f68d4:     	cbz	x8, 0x1006f68fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x104c>
1006f68d8:     	ldr	x9, [sp, #0x40]
1006f68dc:     	ldr	x8, [x9]
1006f68e0:     	subs	x8, x8, #0x1
1006f68e4:     	str	x8, [x9]
1006f68e8:     	b.ne	0x1006f68fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x104c>
1006f68ec:     	ldr	x0, [sp, #0x40]
1006f68f0:     	ldr	x8, [x0, #0x8]
1006f68f4:     	ldr	x8, [x8, #0x30]
1006f68f8:     	blr	x8
1006f68fc:     	ldur	q0, [x29, #-0xe0]
1006f6900:     	stur	q0, [x29, #-0xa0]
1006f6904:     	ldur	x8, [x29, #-0xd0]
1006f6908:     	stur	x8, [x29, #-0x90]
1006f690c:     	ldr	x28, [sp, #0x48]
1006f6910:     	ldr	x26, [sp, #0x30]
1006f6914:     	ldr	x0, [sp, #0x20]
1006f6918:     	ldur	q0, [x29, #-0xa0]
1006f691c:     	str	q0, [sp, #0xd0]
1006f6920:     	ldur	x8, [x29, #-0x90]
1006f6924:     	str	x8, [sp, #0xe0]
1006f6928:     	stp	xzr, xzr, [x29, #-0x98]
1006f692c:     	stur	xzr, [x29, #-0xa0]
1006f6930:     	ldr	x8, [x27]
1006f6934:     	subs	x8, x8, #0x1
1006f6938:     	str	x8, [x27]
1006f693c:     	b.eq	0x1006f6958 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x10a8>
1006f6940:     	ldr	x8, [x25]
1006f6944:     	subs	x8, x8, #0x1
1006f6948:     	str	x8, [x25]
1006f694c:     	b.eq	0x1006f6984 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x10d4>
1006f6950:     	cbnz	x0, 0x1006f69a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x10f4>
1006f6954:     	b	0x1006f69c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x1110>
1006f6958:     	ldr	x8, [x27, #0x8]
1006f695c:     	ldr	x8, [x8, #0x30]
1006f6960:     	mov	x25, x0
1006f6964:     	mov	x0, x27
1006f6968:     	blr	x8
1006f696c:     	mov	x0, x25
1006f6970:     	ldr	x25, [sp, #0x18]
1006f6974:     	ldr	x8, [x25]
1006f6978:     	subs	x8, x8, #0x1
1006f697c:     	str	x8, [x25]
1006f6980:     	b.ne	0x1006f6950 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x10a0>
1006f6984:     	ldr	x8, [x25, #0x8]
1006f6988:     	ldr	x8, [x8, #0x30]
1006f698c:     	mov	x9, x25
1006f6990:     	mov	x25, x0
1006f6994:     	mov	x0, x9
1006f6998:     	blr	x8
1006f699c:     	mov	x0, x25
1006f69a0:     	cbz	x25, 0x1006f69c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x1110>
1006f69a4:     	ldr	x8, [x0]
1006f69a8:     	subs	x8, x8, #0x1
1006f69ac:     	str	x8, [x0]
1006f69b0:     	b.ne	0x1006f69c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x1110>
1006f69b4:     	ldr	x8, [x0, #0x8]
1006f69b8:     	ldr	x8, [x8, #0x30]
1006f69bc:     	blr	x8
1006f69c0:     	ldr	q0, [sp, #0xd0]
1006f69c4:     	str	q0, [sp, #0xb0]
1006f69c8:     	ldr	x8, [sp, #0xe0]
1006f69cc:     	str	x8, [sp, #0xc0]
1006f69d0:     	stp	xzr, xzr, [x29, #-0x98]
1006f69d4:     	stur	xzr, [x29, #-0xa0]
1006f69d8:     	ldr	x0, [sp, #0x38]
1006f69dc:     	cbz	x0, 0x1006f69fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x114c>
1006f69e0:     	ldr	x8, [x0]
1006f69e4:     	subs	x8, x8, #0x1
1006f69e8:     	str	x8, [x0]
1006f69ec:     	b.ne	0x1006f69fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x114c>
1006f69f0:     	ldr	x8, [x0, #0x8]
1006f69f4:     	ldr	x8, [x8, #0x30]
1006f69f8:     	blr	x8
1006f69fc:     	cbz	x26, 0x1006f5c4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x39c>
1006f6a00:     	ldr	x8, [x26]
1006f6a04:     	subs	x8, x8, #0x1
1006f6a08:     	str	x8, [x26]
1006f6a0c:     	b.ne	0x1006f5c4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x39c>
1006f6a10:     	ldr	x8, [x26, #0x8]
1006f6a14:     	ldr	x8, [x8, #0x30]
1006f6a18:     	mov	x0, x26
1006f6a1c:     	blr	x8
1006f6a20:     	b	0x1006f5c4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__4_discard+0x39c>

00000001006f6a24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info>:
1006f6a24:     	sub	sp, sp, #0x1a0
1006f6a28:     	stp	x28, x27, [sp, #0x140]
1006f6a2c:     	stp	x26, x25, [sp, #0x150]
1006f6a30:     	stp	x24, x23, [sp, #0x160]
1006f6a34:     	stp	x22, x21, [sp, #0x170]
1006f6a38:     	stp	x20, x19, [sp, #0x180]
1006f6a3c:     	stp	x29, x30, [sp, #0x190]
1006f6a40:     	add	x29, sp, #0x190
1006f6a44:     	mov	x21, x0
1006f6a48:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f6a4c:     	ldr	x8, [x8, #0x10]
1006f6a50:     	ldr	x8, [x8]
1006f6a54:     	stur	x8, [x29, #-0x68]
1006f6a58:     	ldp	x20, x19, [x2]
1006f6a5c:     	stp	xzr, xzr, [x29, #-0xb0]
1006f6a60:     	stur	xzr, [x29, #-0xa0]
1006f6a64:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6a68:     	ldr	x22, [x28, #0x8a8]
1006f6a6c:     	cbz	x22, 0x1006f6aac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x88>
1006f6a70:     	ldr	x8, [x22]
1006f6a74:     	cmp	x8, #0x2
1006f6a78:     	b.lt	0x1006f6a88 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x64>
1006f6a7c:     	sub	x8, x8, #0x1
1006f6a80:     	str	x8, [x22]
1006f6a84:     	b	0x1006f6aac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x88>
1006f6a88:     	ldr	x9, [x22, #0x10]
1006f6a8c:     	cbz	x9, 0x1006f6ad4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb0>
1006f6a90:     	subs	x8, x8, #0x1
1006f6a94:     	str	x8, [x22]
1006f6a98:     	b.ne	0x1006f6aac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x88>
1006f6a9c:     	ldr	x8, [x22, #0x8]
1006f6aa0:     	ldr	x8, [x8, #0x30]
1006f6aa4:     	mov	x0, x22
1006f6aa8:     	blr	x8
1006f6aac:     	adrp	x23, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6ab0:     	add	x23, x23, #0x838
1006f6ab4:     	ldr	x1, [x23]
1006f6ab8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006f6abc:     	ldr	x2, [x8, #0x9d0]
1006f6ac0:     	mov	x0, x21
1006f6ac4:     	mov	w3, #0x38               ; =56
1006f6ac8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006f6acc:     	mov	x22, x0
1006f6ad0:     	str	x0, [x23, #0x70]
1006f6ad4:     	ldr	x9, [x21, #0x38]
1006f6ad8:     	add	x10, x22, #0x58
1006f6adc:     	ldr	x8, [x9, #0x8]
1006f6ae0:     	str	x8, [x22, #0x88]
1006f6ae4:     	str	x10, [x9, #0x8]
1006f6ae8:     	cbz	x8, 0x1006f6b34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x110>
1006f6aec:     	ldrb	w9, [x8, #0x45]
1006f6af0:     	cmp	w9, #0x1
1006f6af4:     	b.eq	0x1006f6b14 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xf0>
1006f6af8:     	ldr	x9, [x8, #0x38]
1006f6afc:     	ldr	x10, [x8, #0x20]
1006f6b00:     	ldrsw	x11, [x10, #0xa8]
1006f6b04:     	add	x10, x10, x11, lsl #1
1006f6b08:     	add	x10, x10, #0xb8
1006f6b0c:     	cmp	x9, x10
1006f6b10:     	b.lo	0x1006f6b34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x110>
1006f6b14:     	ldr	x9, [x22, #0x80]
1006f6b18:     	cbz	x9, 0x1006f6b34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x110>
1006f6b1c:     	ldr	x8, [x8, #0x28]
1006f6b20:     	str	x8, [x9, #0x10]
1006f6b24:     	cbz	x8, 0x1006f6b34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x110>
1006f6b28:     	ldr	x9, [x8]
1006f6b2c:     	add	x9, x9, #0x1
1006f6b30:     	str	x9, [x8]
1006f6b34:     	str	wzr, [x22, #0x40]
1006f6b38:     	ldr	x8, [x22]
1006f6b3c:     	add	x8, x8, #0x1
1006f6b40:     	str	x8, [x22]
1006f6b44:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6b48:     	ldr	x2, [x8, #0xa68]
1006f6b4c:     	mov	x0, x21
1006f6b50:     	mov	x1, x19
1006f6b54:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f6b58:     	mov	x24, x0
1006f6b5c:     	cbz	x0, 0x1006f6bf8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1d4>
1006f6b60:     	bl	0x1006f5020 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$HOST_PREFIX>
1006f6b64:     	cbz	x0, 0x1006f83c8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x19a4>
1006f6b68:     	mov	x2, x0
1006f6b6c:     	mov	w8, #0x2f               ; =47
1006f6b70:     	str	w8, [x22, #0x28]
1006f6b74:     	mov	x0, x21
1006f6b78:     	mov	x1, x24
1006f6b7c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006f6b80:     	mov	x23, x0
1006f6b84:     	ldr	x8, [x24]
1006f6b88:     	subs	x8, x8, #0x1
1006f6b8c:     	str	x8, [x24]
1006f6b90:     	b.eq	0x1006f6c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1e4>
1006f6b94:     	cbz	x23, 0x1006f6c1c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1f8>
1006f6b98:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f6b9c:     	ldr	x8, [x8, #0x3a0]
1006f6ba0:     	cmp	x23, x8
1006f6ba4:     	b.eq	0x1006f6c8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x268>
1006f6ba8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f6bac:     	ldr	x8, [x8, #0x380]
1006f6bb0:     	mov	w24, #0x1               ; =1
1006f6bb4:     	cmp	x23, x8
1006f6bb8:     	b.eq	0x1006f6c90 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x26c>
1006f6bbc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f6bc0:     	ldr	x8, [x8, #0x388]
1006f6bc4:     	cmp	x23, x8
1006f6bc8:     	b.eq	0x1006f6c90 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x26c>
1006f6bcc:     	ldr	x8, [x23, #0x8]
1006f6bd0:     	ldr	x9, [x8, #0x60]
1006f6bd4:     	cbz	x9, 0x1006f6c48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x224>
1006f6bd8:     	ldr	x9, [x9, #0x48]
1006f6bdc:     	cbz	x9, 0x1006f6c48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x224>
1006f6be0:     	mov	x0, x23
1006f6be4:     	blr	x9
1006f6be8:     	sxtw	x0, w0
1006f6bec:     	cmp	x0, #0x0
1006f6bf0:     	b.gt	0x1006f6c8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x268>
1006f6bf4:     	b	0x1006f755c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb38>
1006f6bf8:     	mov	x26, #0x0               ; =0
1006f6bfc:     	mov	x25, #0x0               ; =0
1006f6c00:     	mov	x23, #0x0               ; =0
1006f6c04:     	b	0x1006f6c28 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x204>
1006f6c08:     	ldr	x8, [x24, #0x8]
1006f6c0c:     	ldr	x8, [x8, #0x30]
1006f6c10:     	mov	x0, x24
1006f6c14:     	blr	x8
1006f6c18:     	cbnz	x23, 0x1006f6b98 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x174>
1006f6c1c:     	mov	x26, #0x0               ; =0
1006f6c20:     	mov	x24, #0x0               ; =0
1006f6c24:     	mov	x25, #0x0               ; =0
1006f6c28:     	ldr	q0, [x21, #0x60]
1006f6c2c:     	stur	q0, [x29, #-0xb0]
1006f6c30:     	ldr	x8, [x21, #0x70]
1006f6c34:     	stur	x8, [x29, #-0xa0]
1006f6c38:     	stp	xzr, xzr, [x21, #0x68]
1006f6c3c:     	str	xzr, [x21, #0x60]
1006f6c40:     	mov	w1, #0x2f               ; =47
1006f6c44:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f6c48:     	ldr	x9, [x8, #0x70]
1006f6c4c:     	cbz	x9, 0x1006f6c6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x248>
1006f6c50:     	ldr	x9, [x9]
1006f6c54:     	cbz	x9, 0x1006f6c6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x248>
1006f6c58:     	mov	x0, x23
1006f6c5c:     	blr	x9
1006f6c60:     	cmp	x0, #0x0
1006f6c64:     	b.gt	0x1006f6c8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x268>
1006f6c68:     	b	0x1006f755c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb38>
1006f6c6c:     	ldr	x8, [x8, #0x68]
1006f6c70:     	cbz	x8, 0x1006f6c8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x268>
1006f6c74:     	ldr	x8, [x8]
1006f6c78:     	cbz	x8, 0x1006f6c8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x268>
1006f6c7c:     	mov	x0, x23
1006f6c80:     	blr	x8
1006f6c84:     	cmp	x0, #0x0
1006f6c88:     	b.le	0x1006f755c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb38>
1006f6c8c:     	mov	w24, #0x0               ; =0
1006f6c90:     	ldr	x8, [x23]
1006f6c94:     	subs	x8, x8, #0x1
1006f6c98:     	str	x8, [x23]
1006f6c9c:     	b.eq	0x1006f727c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x858>
1006f6ca0:     	tbz	w24, #0x0, 0x1006f7290 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x86c>
1006f6ca4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6ca8:     	ldr	x2, [x8, #0x938]
1006f6cac:     	mov	x0, x21
1006f6cb0:     	mov	x1, x20
1006f6cb4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f6cb8:     	cbz	x0, 0x1006f733c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x918>
1006f6cbc:     	mov	x25, x0
1006f6cc0:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006f6cc4:     	add	x27, x27, #0xf78
1006f6cc8:     	ldr	x2, [x27, #0xb0]
1006f6ccc:     	mov	x0, x21
1006f6cd0:     	mov	x1, x25
1006f6cd4:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006f6cd8:     	mov	x23, x0
1006f6cdc:     	cbz	x0, 0x1006f7398 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x974>
1006f6ce0:     	mov	w8, #0x35               ; =53
1006f6ce4:     	str	w8, [x22, #0x28]
1006f6ce8:     	mov	x0, x21
1006f6cec:     	mov	x1, x23
1006f6cf0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006f6cf4:     	mov	x26, x0
1006f6cf8:     	ldr	x8, [x23]
1006f6cfc:     	subs	x8, x8, #0x1
1006f6d00:     	str	x8, [x23]
1006f6d04:     	b.ne	0x1006f6d18 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2f4>
1006f6d08:     	ldr	x8, [x23, #0x8]
1006f6d0c:     	ldr	x8, [x8, #0x30]
1006f6d10:     	mov	x0, x23
1006f6d14:     	blr	x8
1006f6d18:     	cbz	x26, 0x1006f75b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb8c>
1006f6d1c:     	ldr	x2, [x27, #0xb8]
1006f6d20:     	mov	x0, x21
1006f6d24:     	mov	x1, x25
1006f6d28:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006f6d2c:     	mov	x23, x0
1006f6d30:     	cbz	x0, 0x1006f75b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb90>
1006f6d34:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6d38:     	ldr	x2, [x8, #0x930]
1006f6d3c:     	mov	x0, x21
1006f6d40:     	mov	x1, x20
1006f6d44:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f6d48:     	cbz	x0, 0x1006f7990 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xf6c>
1006f6d4c:     	mov	x24, x0
1006f6d50:     	ldr	x2, [x27, #0x160]
1006f6d54:     	mov	x0, x21
1006f6d58:     	mov	x1, x24
1006f6d5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f6d60:     	mov	x27, x0
1006f6d64:     	ldr	x8, [x24]
1006f6d68:     	subs	x8, x8, #0x1
1006f6d6c:     	str	x8, [x24]
1006f6d70:     	b.ne	0x1006f6d84 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x360>
1006f6d74:     	ldr	x8, [x24, #0x8]
1006f6d78:     	ldr	x8, [x8, #0x30]
1006f6d7c:     	mov	x0, x24
1006f6d80:     	blr	x8
1006f6d84:     	cbz	x27, 0x1006f7990 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xf6c>
1006f6d88:     	mov	w8, #0x36               ; =54
1006f6d8c:     	str	w8, [x22, #0x28]
1006f6d90:     	mov	x0, x21
1006f6d94:     	mov	x1, x27
1006f6d98:     	mov	x2, x19
1006f6d9c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006f6da0:     	mov	x24, x0
1006f6da4:     	ldr	x8, [x27]
1006f6da8:     	subs	x8, x8, #0x1
1006f6dac:     	str	x8, [x27]
1006f6db0:     	b.ne	0x1006f6dc4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x3a0>
1006f6db4:     	ldr	x8, [x27, #0x8]
1006f6db8:     	ldr	x8, [x8, #0x30]
1006f6dbc:     	mov	x0, x27
1006f6dc0:     	blr	x8
1006f6dc4:     	cbz	x24, 0x1006f7990 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xf6c>
1006f6dc8:     	mov	w8, #0x35               ; =53
1006f6dcc:     	str	w8, [x22, #0x28]
1006f6dd0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6dd4:     	ldr	x2, [x8, #0xa50]
1006f6dd8:     	mov	x0, x21
1006f6ddc:     	mov	x1, x23
1006f6de0:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006f6de4:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f6de8:     	ldr	x27, [x27, #0x3a0]
1006f6dec:     	cbz	x0, 0x1006f75b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb94>
1006f6df0:     	ldr	x8, [x0]
1006f6df4:     	subs	x8, x8, #0x1
1006f6df8:     	str	x8, [x0]
1006f6dfc:     	b.eq	0x1006f7fa4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1580>
1006f6e00:     	ldr	x8, [x25]
1006f6e04:     	subs	x8, x8, #0x1
1006f6e08:     	str	x8, [x25]
1006f6e0c:     	b.eq	0x1006f7d80 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x135c>
1006f6e10:     	ldr	x8, [x26]
1006f6e14:     	subs	x8, x8, #0x1
1006f6e18:     	str	x8, [x26]
1006f6e1c:     	b.eq	0x1006f7da0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x137c>
1006f6e20:     	ldr	x8, [x23]
1006f6e24:     	subs	x8, x8, #0x1
1006f6e28:     	str	x8, [x23]
1006f6e2c:     	b.eq	0x1006f7dc0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x139c>
1006f6e30:     	cbz	x24, 0x1006f7dd4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x13b0>
1006f6e34:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f6e38:     	ldr	x26, [x26, #0x388]
1006f6e3c:     	cmp	x24, x26
1006f6e40:     	b.eq	0x1006f7eb4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1490>
1006f6e44:     	mov	x25, #0x0               ; =0
1006f6e48:     	mov	x23, #0x0               ; =0
1006f6e4c:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
1006f6e50:     	cbz	x0, 0x1006f8e9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2478>
1006f6e54:     	mov	x1, x0
1006f6e58:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f6e5c:     	ldr	x8, [x8, #0x380]
1006f6e60:     	sub	x12, x29, #0x90
1006f6e64:     	cmp	x24, x26
1006f6e68:     	csel	x8, x8, x27, eq
1006f6e6c:     	adrp	x9, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6e70:     	add	x9, x9, #0xac8
1006f6e74:     	ldr	x10, [x9, #0x10]
1006f6e78:     	mov	w11, #0x43              ; =67
1006f6e7c:     	str	w11, [x22, #0x28]
1006f6e80:     	ldr	q0, [x9]
1006f6e84:     	stur	q0, [x12, #0x8]
1006f6e88:     	stur	x8, [x29, #-0x90]
1006f6e8c:     	stur	x10, [x29, #-0x78]
1006f6e90:     	sub	x2, x29, #0x90
1006f6e94:     	mov	x0, x21
1006f6e98:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1006f6e9c:     	cbz	x0, 0x1006f8224 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1800>
1006f6ea0:     	ldr	x8, [x0]
1006f6ea4:     	subs	x8, x8, #0x1
1006f6ea8:     	str	x8, [x0]
1006f6eac:     	b.ne	0x1006f6ebc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x498>
1006f6eb0:     	ldr	x8, [x0, #0x8]
1006f6eb4:     	ldr	x8, [x8, #0x30]
1006f6eb8:     	blr	x8
1006f6ebc:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6ec0:     	ldr	x2, [x8, #0x8f8]
1006f6ec4:     	mov	x0, x21
1006f6ec8:     	mov	x1, x20
1006f6ecc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f6ed0:     	mov	x26, x0
1006f6ed4:     	cbz	x0, 0x1006f86dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1cb8>
1006f6ed8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6edc:     	ldr	x2, [x8, #0xa20]
1006f6ee0:     	mov	x0, x21
1006f6ee4:     	mov	x1, x24
1006f6ee8:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f6eec:     	cbz	x0, 0x1006f8338 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1914>
1006f6ef0:     	stp	x26, x0, [sp, #0x48]
1006f6ef4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6ef8:     	add	x8, x8, #0x990
1006f6efc:     	ldp	x26, x27, [x8]
1006f6f00:     	mov	w0, #0x4                ; =4
1006f6f04:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006f6f08:     	mov	x28, x0
1006f6f0c:     	mov	x1, x26
1006f6f10:     	mov	x2, x27
1006f6f14:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f6f18:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6f1c:     	add	x8, x8, #0x990
1006f6f20:     	ldr	x27, [x8, #0x10]
1006f6f24:     	mov	x0, x21
1006f6f28:     	mov	x1, x24
1006f6f2c:     	mov	x2, x27
1006f6f30:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f6f34:     	str	x28, [sp, #0x58]
1006f6f38:     	cbz	x0, 0x1006f8430 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1a0c>
1006f6f3c:     	mov	x26, x0
1006f6f40:     	mov	x0, x28
1006f6f44:     	mov	x1, x27
1006f6f48:     	mov	x2, x26
1006f6f4c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f6f50:     	ldr	x8, [x26]
1006f6f54:     	subs	x8, x8, #0x1
1006f6f58:     	str	x8, [x26]
1006f6f5c:     	b.ne	0x1006f6f70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x54c>
1006f6f60:     	ldr	x8, [x26, #0x8]
1006f6f64:     	ldr	x8, [x8, #0x30]
1006f6f68:     	mov	x0, x26
1006f6f6c:     	blr	x8
1006f6f70:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6f74:     	ldr	x27, [x8, #0x9a8]
1006f6f78:     	mov	x0, x21
1006f6f7c:     	mov	x1, x24
1006f6f80:     	mov	x2, x27
1006f6f84:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f6f88:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6f8c:     	cbz	x0, 0x1006f8420 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x19fc>
1006f6f90:     	mov	x26, x0
1006f6f94:     	ldr	x0, [sp, #0x58]
1006f6f98:     	mov	x1, x27
1006f6f9c:     	mov	x2, x26
1006f6fa0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f6fa4:     	ldr	x8, [x26]
1006f6fa8:     	subs	x8, x8, #0x1
1006f6fac:     	str	x8, [x26]
1006f6fb0:     	b.ne	0x1006f6fc4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x5a0>
1006f6fb4:     	ldr	x8, [x26, #0x8]
1006f6fb8:     	ldr	x8, [x8, #0x30]
1006f6fbc:     	mov	x0, x26
1006f6fc0:     	blr	x8
1006f6fc4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f6fc8:     	add	x8, x8, #0x9b0
1006f6fcc:     	ldr	x9, [x8]
1006f6fd0:     	str	x9, [sp, #0x40]
1006f6fd4:     	ldr	x2, [x8, #0x18]
1006f6fd8:     	mov	x0, x21
1006f6fdc:     	mov	x1, x24
1006f6fe0:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f6fe4:     	cbz	x0, 0x1006f8420 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x19fc>
1006f6fe8:     	mov	x27, x0
1006f6fec:     	mov	x0, x21
1006f6ff0:     	mov	w1, #0x1                ; =1
1006f6ff4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1006f6ff8:     	mov	x26, x0
1006f6ffc:     	ldr	x8, [x0, #0x18]
1006f7000:     	str	x27, [x8]
1006f7004:     	ldr	x27, [sp, #0x58]
1006f7008:     	mov	x0, x27
1006f700c:     	ldr	x1, [sp, #0x40]
1006f7010:     	mov	x2, x26
1006f7014:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f7018:     	ldr	x8, [x26]
1006f701c:     	subs	x8, x8, #0x1
1006f7020:     	str	x8, [x26]
1006f7024:     	b.ne	0x1006f7038 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x614>
1006f7028:     	ldr	x8, [x26, #0x8]
1006f702c:     	ldr	x8, [x8, #0x30]
1006f7030:     	mov	x0, x26
1006f7034:     	blr	x8
1006f7038:     	mov	w8, #0x44               ; =68
1006f703c:     	str	w8, [x22, #0x28]
1006f7040:     	ldr	x8, [sp, #0x50]
1006f7044:     	stp	x8, x27, [x29, #-0x90]
1006f7048:     	sub	x2, x29, #0x90
1006f704c:     	mov	x0, x21
1006f7050:     	ldr	x27, [sp, #0x48]
1006f7054:     	mov	x1, x27
1006f7058:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006f705c:     	mov	x26, x0
1006f7060:     	ldr	x8, [x27]
1006f7064:     	subs	x8, x8, #0x1
1006f7068:     	str	x8, [x27]
1006f706c:     	b.eq	0x1006f8688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1c64>
1006f7070:     	ldr	x0, [sp, #0x50]
1006f7074:     	ldr	x8, [x0]
1006f7078:     	subs	x8, x8, #0x1
1006f707c:     	str	x8, [x0]
1006f7080:     	b.eq	0x1006f86ac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1c88>
1006f7084:     	ldr	x0, [sp, #0x58]
1006f7088:     	ldr	x8, [x0]
1006f708c:     	subs	x8, x8, #0x1
1006f7090:     	str	x8, [x0]
1006f7094:     	b.eq	0x1006f86cc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1ca8>
1006f7098:     	cbz	x26, 0x1006f86dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1cb8>
1006f709c:     	str	x20, [sp, #0x48]
1006f70a0:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
1006f70a4:     	str	x0, [sp, #0x38]
1006f70a8:     	cbz	x0, 0x1006f9008 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x25e4>
1006f70ac:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f70b0:     	ldr	x2, [x8, #0x9c0]
1006f70b4:     	mov	x0, x21
1006f70b8:     	mov	x1, x26
1006f70bc:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f70c0:     	str	x0, [sp, #0x40]
1006f70c4:     	cbz	x0, 0x1006f871c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1cf8>
1006f70c8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f70cc:     	ldr	x0, [x8, #0xae0]
1006f70d0:     	bl	0x1006f1848 <_MAKE_ITERATOR_INFALLIBLE>
1006f70d4:     	str	x0, [sp, #0x58]
1006f70d8:     	mov	x0, x21
1006f70dc:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006f70e0:     	str	x0, [sp, #0x50]
1006f70e4:     	mov	x28, #0x0               ; =0
1006f70e8:     	ldr	x0, [sp, #0x58]
1006f70ec:     	ldr	x8, [x0, #0x8]
1006f70f0:     	ldr	x8, [x8, #0xe0]
1006f70f4:     	blr	x8
1006f70f8:     	cbz	x0, 0x1006f87e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1dbc>
1006f70fc:     	mov	x27, x0
1006f7100:     	cbz	x28, 0x1006f7154 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x730>
1006f7104:     	ldr	x8, [x28]
1006f7108:     	subs	x8, x8, #0x1
1006f710c:     	str	x8, [x28]
1006f7110:     	b.ne	0x1006f7124 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x700>
1006f7114:     	ldr	x8, [x28, #0x8]
1006f7118:     	ldr	x8, [x8, #0x30]
1006f711c:     	mov	x0, x28
1006f7120:     	blr	x8
1006f7124:     	ldr	x8, [x27]
1006f7128:     	add	x8, x8, #0x1
1006f712c:     	str	x8, [x27]
1006f7130:     	ldr	x8, [x28]
1006f7134:     	subs	x8, x8, #0x1
1006f7138:     	str	x8, [x28]
1006f713c:     	b.ne	0x1006f7160 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x73c>
1006f7140:     	ldr	x8, [x28, #0x8]
1006f7144:     	ldr	x8, [x8, #0x30]
1006f7148:     	mov	x0, x28
1006f714c:     	blr	x8
1006f7150:     	b	0x1006f7160 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x73c>
1006f7154:     	ldr	x8, [x27]
1006f7158:     	add	x8, x8, #0x1
1006f715c:     	str	x8, [x27]
1006f7160:     	mov	x0, x21
1006f7164:     	mov	x1, x24
1006f7168:     	mov	x2, x27
1006f716c:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f7170:     	cbz	x0, 0x1006f71c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x7a0>
1006f7174:     	mov	x28, x0
1006f7178:     	ldr	x0, [sp, #0x50]
1006f717c:     	mov	x1, x27
1006f7180:     	mov	x2, x28
1006f7184:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006f7188:     	ldr	x8, [x28]
1006f718c:     	subs	x8, x8, #0x1
1006f7190:     	str	x8, [x28]
1006f7194:     	b.ne	0x1006f71b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x78c>
1006f7198:     	ldr	x8, [x28, #0x8]
1006f719c:     	ldr	x8, [x8, #0x30]
1006f71a0:     	mov	x20, x0
1006f71a4:     	mov	x0, x28
1006f71a8:     	blr	x8
1006f71ac:     	mov	x0, x20
1006f71b0:     	cbnz	w0, 0x1006f71c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x7a0>
1006f71b4:     	mov	x0, x21
1006f71b8:     	bl	0x1006f538c <_CONSIDER_THREADING>
1006f71bc:     	mov	x28, x27
1006f71c0:     	tbnz	w0, #0x0, 0x1006f70e8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x6c4>
1006f71c4:     	mov	x8, x21
1006f71c8:     	ldr	x9, [x8, #0x60]!
1006f71cc:     	stur	x9, [x29, #-0xb0]
1006f71d0:     	mov	x28, x27
1006f71d4:     	ldp	x9, x10, [x21, #0x68]
1006f71d8:     	stp	xzr, xzr, [x8, #0x8]
1006f71dc:     	str	xzr, [x8]
1006f71e0:     	stur	x10, [x29, #-0x80]
1006f71e4:     	stp	x9, xzr, [x29, #-0xa8]
1006f71e8:     	ldur	q0, [x29, #-0xb0]
1006f71ec:     	stur	q0, [x29, #-0x90]
1006f71f0:     	stp	xzr, xzr, [x29, #-0xb0]
1006f71f4:     	ldr	x9, [sp, #0x58]
1006f71f8:     	ldr	x8, [x9]
1006f71fc:     	subs	x8, x8, #0x1
1006f7200:     	str	x8, [x9]
1006f7204:     	b.eq	0x1006f8740 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1d1c>
1006f7208:     	ldr	x9, [sp, #0x50]
1006f720c:     	ldr	x8, [x9]
1006f7210:     	subs	x8, x8, #0x1
1006f7214:     	str	x8, [x9]
1006f7218:     	b.eq	0x1006f8764 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1d40>
1006f721c:     	cbz	x28, 0x1006f8778 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1d54>
1006f7220:     	ldr	x8, [x28]
1006f7224:     	subs	x8, x8, #0x1
1006f7228:     	str	x8, [x28]
1006f722c:     	b.ne	0x1006f7240 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x81c>
1006f7230:     	ldr	x8, [x28, #0x8]
1006f7234:     	ldr	x8, [x8, #0x30]
1006f7238:     	mov	x0, x28
1006f723c:     	blr	x8
1006f7240:     	ldur	q0, [x29, #-0x90]
1006f7244:     	str	q0, [sp, #0x80]
1006f7248:     	ldur	x8, [x29, #-0x80]
1006f724c:     	str	x8, [sp, #0x90]
1006f7250:     	stp	xzr, xzr, [x29, #-0xa8]
1006f7254:     	stur	xzr, [x29, #-0xb0]
1006f7258:     	ldr	x8, [x28]
1006f725c:     	subs	x8, x8, #0x1
1006f7260:     	str	x8, [x28]
1006f7264:     	b.ne	0x1006f8788 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1d64>
1006f7268:     	ldr	x8, [x28, #0x8]
1006f726c:     	ldr	x8, [x8, #0x30]
1006f7270:     	mov	x0, x28
1006f7274:     	blr	x8
1006f7278:     	b	0x1006f8788 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1d64>
1006f727c:     	ldr	x8, [x23, #0x8]
1006f7280:     	ldr	x8, [x8, #0x30]
1006f7284:     	mov	x0, x23
1006f7288:     	blr	x8
1006f728c:     	tbnz	w24, #0x0, 0x1006f6ca4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x280>
1006f7290:     	bl	0x1006f4be4 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$re>
1006f7294:     	cbz	x0, 0x1006f8508 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1ae4>
1006f7298:     	mov	x1, x0
1006f729c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f72a0:     	add	x8, x8, #0x9e0
1006f72a4:     	ldr	x9, [x8, #0x90]
1006f72a8:     	mov	w10, #0x30              ; =48
1006f72ac:     	str	w10, [x22, #0x28]
1006f72b0:     	stp	x9, x19, [x29, #-0x90]
1006f72b4:     	ldr	x2, [x8]
1006f72b8:     	sub	x3, x29, #0x90
1006f72bc:     	mov	x0, x21
1006f72c0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1006f72c4:     	mov	x23, x0
1006f72c8:     	cbz	x0, 0x1006f736c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x948>
1006f72cc:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
1006f72d0:     	mov	x24, x0
1006f72d4:     	cbz	x0, 0x1006f86fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1cd8>
1006f72d8:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f72dc:     	ldr	x27, [x27, #0x380]
1006f72e0:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f72e4:     	ldr	x25, [x25, #0x388]
1006f72e8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f72ec:     	cmp	x23, x25
1006f72f0:     	b.eq	0x1006f73a0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x97c>
1006f72f4:     	mov	x26, x8
1006f72f8:     	ldr	x2, [x8, #0x910]
1006f72fc:     	mov	x0, x21
1006f7300:     	mov	x1, x20
1006f7304:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f7308:     	cbz	x0, 0x1006f7530 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb0c>
1006f730c:     	cmp	x0, x25
1006f7310:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f7314:     	ldr	x8, [x8, #0x3a0]
1006f7318:     	csel	x27, x27, x8, eq
1006f731c:     	ldr	x8, [x0]
1006f7320:     	subs	x8, x8, #0x1
1006f7324:     	str	x8, [x0]
1006f7328:     	b.ne	0x1006f73a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x980>
1006f732c:     	ldr	x8, [x0, #0x8]
1006f7330:     	ldr	x8, [x8, #0x30]
1006f7334:     	blr	x8
1006f7338:     	b	0x1006f73a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x980>
1006f733c:     	mov	x24, #0x0               ; =0
1006f7340:     	ldr	q0, [x21, #0x60]
1006f7344:     	stur	q0, [x29, #-0xb0]
1006f7348:     	ldr	x8, [x21, #0x70]
1006f734c:     	stur	x8, [x29, #-0xa0]
1006f7350:     	stp	xzr, xzr, [x21, #0x68]
1006f7354:     	str	xzr, [x21, #0x60]
1006f7358:     	str	x8, [sp, #0x90]
1006f735c:     	ldur	q0, [x29, #-0xb0]
1006f7360:     	str	q0, [sp, #0x80]
1006f7364:     	mov	w1, #0x35               ; =53
1006f7368:     	b	0x1006f766c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc48>
1006f736c:     	mov	x26, #0x0               ; =0
1006f7370:     	mov	x24, #0x0               ; =0
1006f7374:     	mov	x25, #0x0               ; =0
1006f7378:     	ldr	q0, [x21, #0x60]
1006f737c:     	stur	q0, [x29, #-0xb0]
1006f7380:     	ldr	x8, [x21, #0x70]
1006f7384:     	stur	x8, [x29, #-0xa0]
1006f7388:     	stp	xzr, xzr, [x21, #0x68]
1006f738c:     	str	xzr, [x21, #0x60]
1006f7390:     	mov	w1, #0x30               ; =48
1006f7394:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f7398:     	mov	x26, #0x0               ; =0
1006f739c:     	b	0x1006f75b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb90>
1006f73a0:     	mov	x26, x8
1006f73a4:     	adrp	x25, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f73a8:     	add	x25, x25, #0xa08
1006f73ac:     	ldr	x8, [x25]
1006f73b0:     	mov	w9, #0x31               ; =49
1006f73b4:     	str	w9, [x22, #0x28]
1006f73b8:     	stp	x27, x8, [x29, #-0x90]
1006f73bc:     	ldr	q0, [x25, #0x70]
1006f73c0:     	stur	q0, [x29, #-0x80]
1006f73c4:     	sub	x2, x29, #0x90
1006f73c8:     	mov	x0, x21
1006f73cc:     	mov	x1, x24
1006f73d0:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1006f73d4:     	cbz	x0, 0x1006f7530 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb0c>
1006f73d8:     	ldr	x8, [x0]
1006f73dc:     	subs	x8, x8, #0x1
1006f73e0:     	str	x8, [x0]
1006f73e4:     	b.ne	0x1006f73f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x9d0>
1006f73e8:     	ldr	x8, [x0, #0x8]
1006f73ec:     	ldr	x8, [x8, #0x30]
1006f73f0:     	blr	x8
1006f73f4:     	ldr	x2, [x26, #0x910]
1006f73f8:     	mov	x0, x21
1006f73fc:     	mov	x1, x20
1006f7400:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f7404:     	mov	x24, x0
1006f7408:     	cbz	x0, 0x1006f7ad8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x10b4>
1006f740c:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006f7410:     	add	x28, x28, #0xf78
1006f7414:     	ldr	x2, [x28, #0x18]
1006f7418:     	mov	x0, x21
1006f741c:     	mov	x1, x23
1006f7420:     	mov	w3, #0x1                ; =1
1006f7424:     	bl	0x1006f9080 <_LOOKUP_SUBSCRIPT_CONST>
1006f7428:     	cbz	x0, 0x1006f7b00 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x10dc>
1006f742c:     	mov	x26, x0
1006f7430:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f7434:     	ldr	x2, [x8, #0xa88]
1006f7438:     	mov	x0, x21
1006f743c:     	mov	x1, x23
1006f7440:     	mov	w3, #0x2                ; =2
1006f7444:     	bl	0x1006f9080 <_LOOKUP_SUBSCRIPT_CONST>
1006f7448:     	cbz	x0, 0x1006f7bec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x11c8>
1006f744c:     	mov	x27, x0
1006f7450:     	mov	w8, #0x32               ; =50
1006f7454:     	str	w8, [x22, #0x28]
1006f7458:     	stp	x26, x0, [x29, #-0x90]
1006f745c:     	sub	x2, x29, #0x90
1006f7460:     	mov	x0, x21
1006f7464:     	mov	x1, x24
1006f7468:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006f746c:     	ldr	x8, [x24]
1006f7470:     	subs	x8, x8, #0x1
1006f7474:     	str	x8, [x24]
1006f7478:     	str	x0, [sp, #0x58]
1006f747c:     	b.eq	0x1006f7ca8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1284>
1006f7480:     	ldr	x8, [x26]
1006f7484:     	subs	x8, x8, #0x1
1006f7488:     	str	x8, [x26]
1006f748c:     	b.eq	0x1006f7ccc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x12a8>
1006f7490:     	ldr	x8, [x27]
1006f7494:     	subs	x8, x8, #0x1
1006f7498:     	str	x8, [x27]
1006f749c:     	b.eq	0x1006f7cf0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x12cc>
1006f74a0:     	cbz	x0, 0x1006f7d08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x12e4>
1006f74a4:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
1006f74a8:     	mov	x24, x0
1006f74ac:     	cbz	x0, 0x1006f8c00 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x21dc>
1006f74b0:     	bl	0x1006f4d08 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$EXTENSIONS>
1006f74b4:     	cbz	x0, 0x1006f8c1c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x21f8>
1006f74b8:     	mov	x1, x0
1006f74bc:     	ldr	x2, [x28, #0x160]
1006f74c0:     	mov	x0, x21
1006f74c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f74c8:     	cbz	x0, 0x1006f8308 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x18e4>
1006f74cc:     	mov	x27, x0
1006f74d0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f74d4:     	ldr	x2, [x8, #0x9d0]
1006f74d8:     	mov	x0, x21
1006f74dc:     	ldr	x1, [sp, #0x58]
1006f74e0:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f74e4:     	cbz	x0, 0x1006f7e64 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1440>
1006f74e8:     	mov	x28, x0
1006f74ec:     	mov	w8, #0x33               ; =51
1006f74f0:     	str	w8, [x22, #0x28]
1006f74f4:     	mov	x0, x21
1006f74f8:     	mov	x1, x27
1006f74fc:     	mov	x2, x28
1006f7500:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006f7504:     	mov	x26, x0
1006f7508:     	ldr	x8, [x27]
1006f750c:     	subs	x8, x8, #0x1
1006f7510:     	str	x8, [x27]
1006f7514:     	b.eq	0x1006f7fc4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x15a0>
1006f7518:     	ldr	x8, [x28]
1006f751c:     	subs	x8, x8, #0x1
1006f7520:     	str	x8, [x28]
1006f7524:     	b.eq	0x1006f7fe4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x15c0>
1006f7528:     	cbnz	x26, 0x1006f7ff8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x15d4>
1006f752c:     	b	0x1006f830c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x18e8>
1006f7530:     	mov	x26, #0x0               ; =0
1006f7534:     	mov	x24, #0x0               ; =0
1006f7538:     	mov	x25, #0x0               ; =0
1006f753c:     	ldr	q0, [x21, #0x60]
1006f7540:     	stur	q0, [x29, #-0xb0]
1006f7544:     	ldr	x8, [x21, #0x70]
1006f7548:     	stur	x8, [x29, #-0xa0]
1006f754c:     	stp	xzr, xzr, [x21, #0x68]
1006f7550:     	str	xzr, [x21, #0x60]
1006f7554:     	mov	w1, #0x31               ; =49
1006f7558:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f755c:     	cbz	x0, 0x1006f6c90 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x26c>
1006f7560:     	ldr	q0, [x21, #0x60]
1006f7564:     	stur	q0, [x29, #-0xb0]
1006f7568:     	ldr	x8, [x21, #0x70]
1006f756c:     	stur	x8, [x29, #-0xa0]
1006f7570:     	stp	xzr, xzr, [x21, #0x68]
1006f7574:     	str	xzr, [x21, #0x60]
1006f7578:     	ldr	x8, [x23]
1006f757c:     	subs	x8, x8, #0x1
1006f7580:     	str	x8, [x23]
1006f7584:     	b.ne	0x1006f7598 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb74>
1006f7588:     	ldr	x8, [x23, #0x8]
1006f758c:     	ldr	x8, [x8, #0x30]
1006f7590:     	mov	x0, x23
1006f7594:     	blr	x8
1006f7598:     	mov	x26, #0x0               ; =0
1006f759c:     	mov	x24, #0x0               ; =0
1006f75a0:     	mov	x25, #0x0               ; =0
1006f75a4:     	mov	x23, #0x0               ; =0
1006f75a8:     	mov	w1, #0x2f               ; =47
1006f75ac:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f75b0:     	mov	x23, #0x0               ; =0
1006f75b4:     	mov	x24, #0x0               ; =0
1006f75b8:     	ldr	q0, [x21, #0x60]
1006f75bc:     	stur	q0, [x29, #-0xb0]
1006f75c0:     	ldr	x8, [x21, #0x70]
1006f75c4:     	stur	x8, [x29, #-0xa0]
1006f75c8:     	stp	xzr, xzr, [x21, #0x68]
1006f75cc:     	str	xzr, [x21, #0x60]
1006f75d0:     	mov	w1, #0x35               ; =53
1006f75d4:     	ldur	q0, [x29, #-0xb0]
1006f75d8:     	str	q0, [sp, #0x80]
1006f75dc:     	ldur	x8, [x29, #-0xa0]
1006f75e0:     	str	x8, [sp, #0x90]
1006f75e4:     	stp	xzr, xzr, [x29, #-0xa8]
1006f75e8:     	stur	xzr, [x29, #-0xb0]
1006f75ec:     	ldr	x8, [x25]
1006f75f0:     	subs	x8, x8, #0x1
1006f75f4:     	str	x8, [x25]
1006f75f8:     	b.ne	0x1006f7614 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xbf0>
1006f75fc:     	ldr	x8, [x25, #0x8]
1006f7600:     	ldr	x8, [x8, #0x30]
1006f7604:     	mov	x0, x25
1006f7608:     	mov	x25, x1
1006f760c:     	blr	x8
1006f7610:     	mov	x1, x25
1006f7614:     	cbz	x26, 0x1006f7640 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc1c>
1006f7618:     	ldr	x8, [x26]
1006f761c:     	subs	x8, x8, #0x1
1006f7620:     	str	x8, [x26]
1006f7624:     	b.ne	0x1006f7640 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc1c>
1006f7628:     	ldr	x8, [x26, #0x8]
1006f762c:     	ldr	x8, [x8, #0x30]
1006f7630:     	mov	x0, x26
1006f7634:     	mov	x25, x1
1006f7638:     	blr	x8
1006f763c:     	mov	x1, x25
1006f7640:     	cbz	x23, 0x1006f766c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc48>
1006f7644:     	ldr	x8, [x23]
1006f7648:     	subs	x8, x8, #0x1
1006f764c:     	str	x8, [x23]
1006f7650:     	b.ne	0x1006f766c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc48>
1006f7654:     	ldr	x8, [x23, #0x8]
1006f7658:     	ldr	x8, [x8, #0x30]
1006f765c:     	mov	x0, x23
1006f7660:     	mov	x23, x1
1006f7664:     	blr	x8
1006f7668:     	mov	x1, x23
1006f766c:     	mov	x26, #0x0               ; =0
1006f7670:     	mov	x25, #0x0               ; =0
1006f7674:     	mov	x23, #0x0               ; =0
1006f7678:     	ldr	q0, [sp, #0x80]
1006f767c:     	stur	q0, [x29, #-0xb0]
1006f7680:     	ldr	x8, [sp, #0x90]
1006f7684:     	stur	x8, [x29, #-0xa0]
1006f7688:     	ldur	x27, [x29, #-0xa0]
1006f768c:     	cbz	x27, 0x1006f76c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc9c>
1006f7690:     	ldr	x8, [x27, #0x18]
1006f7694:     	cmp	x8, x22
1006f7698:     	b.eq	0x1006f76fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xcd8>
1006f769c:     	mov	x0, x22
1006f76a0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006f76a4:     	str	x27, [x0, #0x10]
1006f76a8:     	ldr	x8, [x27]
1006f76ac:     	add	x8, x8, #0x1
1006f76b0:     	str	x8, [x27]
1006f76b4:     	ldur	x8, [x29, #-0xa0]
1006f76b8:     	cbnz	x8, 0x1006f76d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xcac>
1006f76bc:     	b	0x1006f76f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xcd4>
1006f76c0:     	mov	x0, x22
1006f76c4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006f76c8:     	ldur	x8, [x29, #-0xa0]
1006f76cc:     	cbz	x8, 0x1006f76f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xcd4>
1006f76d0:     	ldr	x9, [x8]
1006f76d4:     	subs	x9, x9, #0x1
1006f76d8:     	str	x9, [x8]
1006f76dc:     	b.ne	0x1006f76f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xcd4>
1006f76e0:     	ldr	x9, [x8, #0x8]
1006f76e4:     	ldr	x9, [x9, #0x30]
1006f76e8:     	mov	x27, x0
1006f76ec:     	mov	x0, x8
1006f76f0:     	blr	x9
1006f76f4:     	mov	x0, x27
1006f76f8:     	stur	x0, [x29, #-0xa0]
1006f76fc:     	stp	xzr, x26, [sp, #0x28]
1006f7700:     	stp	x25, x24, [sp, #0x18]
1006f7704:     	stp	x19, x23, [sp, #0x8]
1006f7708:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006f770c:     	add	x1, x1, #0xbb8
1006f7710:     	str	x20, [sp]
1006f7714:     	mov	x0, x22
1006f7718:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006f771c:     	ldr	x0, [x28, #0x8a8]
1006f7720:     	cmp	x22, x0
1006f7724:     	b.ne	0x1006f7748 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xd24>
1006f7728:     	ldr	x8, [x0]
1006f772c:     	subs	x8, x8, #0x1
1006f7730:     	str	x8, [x0]
1006f7734:     	b.ne	0x1006f7744 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xd20>
1006f7738:     	ldr	x8, [x0, #0x8]
1006f773c:     	ldr	x8, [x8, #0x30]
1006f7740:     	blr	x8
1006f7744:     	str	xzr, [x28, #0x8a8]
1006f7748:     	ldr	x8, [x21, #0x38]
1006f774c:     	ldr	x9, [x8, #0x8]
1006f7750:     	ldp	x22, x9, [x9, #0x28]
1006f7754:     	str	x9, [x8, #0x8]
1006f7758:     	mov	w8, #-0x1               ; =-1
1006f775c:     	str	w8, [x22, #0x40]
1006f7760:     	ldr	x0, [x22, #0x10]
1006f7764:     	cbz	x0, 0x1006f777c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xd58>
1006f7768:     	str	xzr, [x22, #0x10]
1006f776c:     	ldr	x8, [x0]
1006f7770:     	subs	x8, x8, #0x1
1006f7774:     	str	x8, [x0]
1006f7778:     	b.eq	0x1006f7970 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xf4c>
1006f777c:     	ldr	x8, [x22]
1006f7780:     	subs	x8, x8, #0x1
1006f7784:     	str	x8, [x22]
1006f7788:     	b.ne	0x1006f779c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xd78>
1006f778c:     	ldr	x8, [x22, #0x8]
1006f7790:     	ldr	x8, [x8, #0x30]
1006f7794:     	mov	x0, x22
1006f7798:     	blr	x8
1006f779c:     	str	xzr, [x22, #0x88]
1006f77a0:     	ldur	q0, [x29, #-0xb0]
1006f77a4:     	str	q0, [sp, #0x60]
1006f77a8:     	ldur	x8, [x29, #-0xa0]
1006f77ac:     	str	x8, [sp, #0x70]
1006f77b0:     	stp	xzr, xzr, [x29, #-0xb0]
1006f77b4:     	stur	xzr, [x29, #-0xa0]
1006f77b8:     	cbz	x23, 0x1006f77dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xdb8>
1006f77bc:     	ldr	x8, [x23]
1006f77c0:     	subs	x8, x8, #0x1
1006f77c4:     	str	x8, [x23]
1006f77c8:     	b.ne	0x1006f77dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xdb8>
1006f77cc:     	ldr	x8, [x23, #0x8]
1006f77d0:     	ldr	x8, [x8, #0x30]
1006f77d4:     	mov	x0, x23
1006f77d8:     	blr	x8
1006f77dc:     	cbz	x25, 0x1006f7800 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xddc>
1006f77e0:     	ldr	x8, [x25]
1006f77e4:     	subs	x8, x8, #0x1
1006f77e8:     	str	x8, [x25]
1006f77ec:     	b.ne	0x1006f7800 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xddc>
1006f77f0:     	ldr	x8, [x25, #0x8]
1006f77f4:     	ldr	x8, [x8, #0x30]
1006f77f8:     	mov	x0, x25
1006f77fc:     	blr	x8
1006f7800:     	cbz	x24, 0x1006f7824 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xe00>
1006f7804:     	ldr	x8, [x24]
1006f7808:     	subs	x8, x8, #0x1
1006f780c:     	str	x8, [x24]
1006f7810:     	b.ne	0x1006f7824 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xe00>
1006f7814:     	ldr	x8, [x24, #0x8]
1006f7818:     	ldr	x8, [x8, #0x30]
1006f781c:     	mov	x0, x24
1006f7820:     	blr	x8
1006f7824:     	cbz	x26, 0x1006f7848 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xe24>
1006f7828:     	ldr	x8, [x26]
1006f782c:     	subs	x8, x8, #0x1
1006f7830:     	str	x8, [x26]
1006f7834:     	b.ne	0x1006f7848 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xe24>
1006f7838:     	ldr	x8, [x26, #0x8]
1006f783c:     	ldr	x8, [x8, #0x30]
1006f7840:     	mov	x0, x26
1006f7844:     	blr	x8
1006f7848:     	ldr	q0, [sp, #0x60]
1006f784c:     	stur	q0, [x29, #-0xb0]
1006f7850:     	ldr	x8, [sp, #0x70]
1006f7854:     	stur	x8, [x29, #-0xa0]
1006f7858:     	ldr	x8, [x20]
1006f785c:     	subs	x8, x8, #0x1
1006f7860:     	str	x8, [x20]
1006f7864:     	b.eq	0x1006f793c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xf18>
1006f7868:     	ldr	x8, [x19]
1006f786c:     	subs	x8, x8, #0x1
1006f7870:     	str	x8, [x19]
1006f7874:     	b.eq	0x1006f795c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xf38>
1006f7878:     	ldur	x8, [x29, #-0xa0]
1006f787c:     	ldp	x0, x20, [x21, #0x60]
1006f7880:     	ldr	x19, [x21, #0x70]
1006f7884:     	ldur	q0, [x29, #-0xb0]
1006f7888:     	str	q0, [x21, #0x60]
1006f788c:     	str	x8, [x21, #0x70]
1006f7890:     	cbz	x0, 0x1006f78b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xe8c>
1006f7894:     	ldr	x8, [x0]
1006f7898:     	subs	x8, x8, #0x1
1006f789c:     	str	x8, [x0]
1006f78a0:     	b.ne	0x1006f78b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xe8c>
1006f78a4:     	ldr	x8, [x0, #0x8]
1006f78a8:     	ldr	x8, [x8, #0x30]
1006f78ac:     	blr	x8
1006f78b0:     	cbz	x20, 0x1006f78d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xeb0>
1006f78b4:     	ldr	x8, [x20]
1006f78b8:     	subs	x8, x8, #0x1
1006f78bc:     	str	x8, [x20]
1006f78c0:     	b.ne	0x1006f78d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xeb0>
1006f78c4:     	ldr	x8, [x20, #0x8]
1006f78c8:     	ldr	x8, [x8, #0x30]
1006f78cc:     	mov	x0, x20
1006f78d0:     	blr	x8
1006f78d4:     	mov	x0, #0x0                ; =0
1006f78d8:     	cbz	x19, 0x1006f7904 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xee0>
1006f78dc:     	ldr	x8, [x19]
1006f78e0:     	subs	x8, x8, #0x1
1006f78e4:     	str	x8, [x19]
1006f78e8:     	b.ne	0x1006f7904 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xee0>
1006f78ec:     	ldr	x8, [x19, #0x8]
1006f78f0:     	ldr	x8, [x8, #0x30]
1006f78f4:     	mov	x20, x0
1006f78f8:     	mov	x0, x19
1006f78fc:     	blr	x8
1006f7900:     	mov	x0, x20
1006f7904:     	ldur	x8, [x29, #-0x68]
1006f7908:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f790c:     	ldr	x9, [x9, #0x10]
1006f7910:     	ldr	x9, [x9]
1006f7914:     	cmp	x9, x8
1006f7918:     	b.ne	0x1006f8ef8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x24d4>
1006f791c:     	ldp	x29, x30, [sp, #0x190]
1006f7920:     	ldp	x20, x19, [sp, #0x180]
1006f7924:     	ldp	x22, x21, [sp, #0x170]
1006f7928:     	ldp	x24, x23, [sp, #0x160]
1006f792c:     	ldp	x26, x25, [sp, #0x150]
1006f7930:     	ldp	x28, x27, [sp, #0x140]
1006f7934:     	add	sp, sp, #0x1a0
1006f7938:     	ret
1006f793c:     	ldr	x8, [x20, #0x8]
1006f7940:     	ldr	x8, [x8, #0x30]
1006f7944:     	mov	x0, x20
1006f7948:     	blr	x8
1006f794c:     	ldr	x8, [x19]
1006f7950:     	subs	x8, x8, #0x1
1006f7954:     	str	x8, [x19]
1006f7958:     	b.ne	0x1006f7878 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xe54>
1006f795c:     	ldr	x8, [x19, #0x8]
1006f7960:     	ldr	x8, [x8, #0x30]
1006f7964:     	mov	x0, x19
1006f7968:     	blr	x8
1006f796c:     	b	0x1006f7878 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xe54>
1006f7970:     	ldr	x8, [x0, #0x8]
1006f7974:     	ldr	x8, [x8, #0x30]
1006f7978:     	blr	x8
1006f797c:     	ldr	x8, [x22]
1006f7980:     	subs	x8, x8, #0x1
1006f7984:     	str	x8, [x22]
1006f7988:     	b.ne	0x1006f779c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xd78>
1006f798c:     	b	0x1006f778c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xd68>
1006f7990:     	mov	x8, x21
1006f7994:     	ldr	x11, [x8, #0x60]!
1006f7998:     	ldp	x9, x10, [x21, #0x68]
1006f799c:     	stp	xzr, xzr, [x8, #0x8]
1006f79a0:     	str	xzr, [x8]
1006f79a4:     	str	x10, [sp, #0xd0]
1006f79a8:     	stp	x11, x9, [x29, #-0xb0]
1006f79ac:     	ldur	q0, [x29, #-0xb0]
1006f79b0:     	str	q0, [sp, #0xc0]
1006f79b4:     	stp	xzr, xzr, [x29, #-0xa8]
1006f79b8:     	stur	xzr, [x29, #-0xb0]
1006f79bc:     	ldr	x28, [x21, #0x140]
1006f79c0:     	cbz	x28, 0x1006f79d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xfac>
1006f79c4:     	ldr	x8, [x28]
1006f79c8:     	add	x8, x8, #0x1
1006f79cc:     	str	x8, [x28]
1006f79d0:     	ldr	x24, [sp, #0xd0]
1006f79d4:     	mov	x0, x22
1006f79d8:     	mov	w1, #0x36               ; =54
1006f79dc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006f79e0:     	cbz	x24, 0x1006f7a08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xfe4>
1006f79e4:     	str	x24, [x0, #0x10]
1006f79e8:     	ldr	x8, [x24]
1006f79ec:     	cbnz	x8, 0x1006f7a08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xfe4>
1006f79f0:     	ldr	x8, [x24, #0x8]
1006f79f4:     	ldr	x8, [x8, #0x30]
1006f79f8:     	mov	x27, x0
1006f79fc:     	mov	x0, x24
1006f7a00:     	blr	x8
1006f7a04:     	mov	x0, x27
1006f7a08:     	str	x0, [sp, #0xd0]
1006f7a0c:     	add	x1, sp, #0xc0
1006f7a10:     	mov	x0, x21
1006f7a14:     	bl	0x1006f5428 <_PUBLISH_CURRENT_EXCEPTION>
1006f7a18:     	ldr	x8, [x21, #0x140]
1006f7a1c:     	ldr	x1, [x8, #0x8]
1006f7a20:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f7a24:     	ldr	x8, [x8, #0xc0]
1006f7a28:     	ldr	x2, [x8]
1006f7a2c:     	mov	x0, x21
1006f7a30:     	bl	0x1006f5568 <_EXCEPTION_MATCH_BOOL>
1006f7a34:     	mov	x24, x0
1006f7a38:     	cbz	w0, 0x1006f7b3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1118>
1006f7a3c:     	ldr	x8, [x21, #0x140]
1006f7a40:     	ldr	x9, [x8, #0x8]
1006f7a44:     	ldr	x10, [x8, #0x28]
1006f7a48:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f7a4c:     	ldr	x11, [x11, #0x388]
1006f7a50:     	cmp	x10, #0x0
1006f7a54:     	csel	x10, x11, x10, eq
1006f7a58:     	mov	w11, #0x35              ; =53
1006f7a5c:     	str	w11, [x22, #0x28]
1006f7a60:     	stp	x9, x8, [x29, #-0x90]
1006f7a64:     	stur	x10, [x29, #-0x80]
1006f7a68:     	sub	x2, x29, #0x90
1006f7a6c:     	mov	x0, x21
1006f7a70:     	mov	x1, x23
1006f7a74:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006f7a78:     	cbz	x0, 0x1006f7ab8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1094>
1006f7a7c:     	mov	x27, x0
1006f7a80:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006f7a84:     	ldr	x8, [x27]
1006f7a88:     	subs	x8, x8, #0x1
1006f7a8c:     	str	x8, [x27]
1006f7a90:     	b.ne	0x1006f7aac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1088>
1006f7a94:     	ldr	x8, [x27, #0x8]
1006f7a98:     	ldr	x8, [x8, #0x30]
1006f7a9c:     	str	w0, [sp, #0x58]
1006f7aa0:     	mov	x0, x27
1006f7aa4:     	blr	x8
1006f7aa8:     	ldr	w0, [sp, #0x58]
1006f7aac:     	cbz	w0, 0x1006f7b3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1118>
1006f7ab0:     	cmn	w0, #0x1
1006f7ab4:     	b.ne	0x1006f7d38 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1314>
1006f7ab8:     	ldr	q0, [x21, #0x60]
1006f7abc:     	stur	q0, [x29, #-0xb0]
1006f7ac0:     	ldr	x8, [x21, #0x70]
1006f7ac4:     	stur	x8, [x29, #-0xa0]
1006f7ac8:     	stp	xzr, xzr, [x21, #0x68]
1006f7acc:     	str	xzr, [x21, #0x60]
1006f7ad0:     	mov	w1, #0x35               ; =53
1006f7ad4:     	b	0x1006f7b6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1148>
1006f7ad8:     	mov	x26, #0x0               ; =0
1006f7adc:     	mov	x25, #0x0               ; =0
1006f7ae0:     	ldr	q0, [x21, #0x60]
1006f7ae4:     	stur	q0, [x29, #-0xb0]
1006f7ae8:     	ldr	x8, [x21, #0x70]
1006f7aec:     	stur	x8, [x29, #-0xa0]
1006f7af0:     	stp	xzr, xzr, [x21, #0x68]
1006f7af4:     	str	xzr, [x21, #0x60]
1006f7af8:     	mov	w1, #0x32               ; =50
1006f7afc:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f7b00:     	ldr	q0, [x21, #0x60]
1006f7b04:     	stur	q0, [x29, #-0xb0]
1006f7b08:     	ldr	x8, [x21, #0x70]
1006f7b0c:     	stur	x8, [x29, #-0xa0]
1006f7b10:     	stp	xzr, xzr, [x21, #0x68]
1006f7b14:     	str	xzr, [x21, #0x60]
1006f7b18:     	ldr	x8, [x24]
1006f7b1c:     	subs	x8, x8, #0x1
1006f7b20:     	str	x8, [x24]
1006f7b24:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f7b28:     	b.ne	0x1006f7c48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1224>
1006f7b2c:     	ldr	x8, [x24, #0x8]
1006f7b30:     	ldr	x8, [x8, #0x30]
1006f7b34:     	mov	x0, x24
1006f7b38:     	b	0x1006f7c44 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1220>
1006f7b3c:     	sub	x1, x29, #0xb0
1006f7b40:     	mov	x0, x21
1006f7b44:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006f7b48:     	tbz	w0, #0x0, 0x1006f8bf0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x21cc>
1006f7b4c:     	mov	w1, #0x0                ; =0
1006f7b50:     	ldur	x8, [x29, #-0xa0]
1006f7b54:     	cbz	x8, 0x1006f7b6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1148>
1006f7b58:     	ldr	x9, [x8, #0x18]
1006f7b5c:     	cmp	x9, x22
1006f7b60:     	b.ne	0x1006f7b6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1148>
1006f7b64:     	ldr	w8, [x8, #0x24]
1006f7b68:     	str	w8, [x22, #0x28]
1006f7b6c:     	ldur	q0, [x29, #-0xb0]
1006f7b70:     	stur	q0, [x29, #-0x90]
1006f7b74:     	ldur	x8, [x29, #-0xa0]
1006f7b78:     	stur	x8, [x29, #-0x80]
1006f7b7c:     	stp	xzr, xzr, [x29, #-0xa8]
1006f7b80:     	stur	xzr, [x29, #-0xb0]
1006f7b84:     	ldr	x0, [x21, #0x140]
1006f7b88:     	str	x28, [x21, #0x140]
1006f7b8c:     	cbz	x0, 0x1006f7bb4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1190>
1006f7b90:     	ldr	x8, [x0]
1006f7b94:     	subs	x8, x8, #0x1
1006f7b98:     	str	x8, [x0]
1006f7b9c:     	b.ne	0x1006f7bb4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1190>
1006f7ba0:     	ldr	x8, [x0, #0x8]
1006f7ba4:     	ldr	x8, [x8, #0x30]
1006f7ba8:     	mov	x27, x1
1006f7bac:     	blr	x8
1006f7bb0:     	mov	x1, x27
1006f7bb4:     	ldur	q0, [x29, #-0x90]
1006f7bb8:     	str	q0, [sp, #0xa0]
1006f7bbc:     	ldur	x8, [x29, #-0x80]
1006f7bc0:     	str	x8, [sp, #0xb0]
1006f7bc4:     	stp	xzr, xzr, [x29, #-0xa8]
1006f7bc8:     	stur	xzr, [x29, #-0xb0]
1006f7bcc:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f7bd0:     	cbz	w24, 0x1006f7c5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1238>
1006f7bd4:     	mov	x24, #0x0               ; =0
1006f7bd8:     	ldur	q0, [x29, #-0x90]
1006f7bdc:     	stur	q0, [x29, #-0xb0]
1006f7be0:     	ldur	x8, [x29, #-0x80]
1006f7be4:     	stur	x8, [x29, #-0xa0]
1006f7be8:     	b	0x1006f75d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xbb0>
1006f7bec:     	ldr	q0, [x21, #0x60]
1006f7bf0:     	stur	q0, [x29, #-0xb0]
1006f7bf4:     	ldr	x8, [x21, #0x70]
1006f7bf8:     	stur	x8, [x29, #-0xa0]
1006f7bfc:     	stp	xzr, xzr, [x21, #0x68]
1006f7c00:     	str	xzr, [x21, #0x60]
1006f7c04:     	ldr	x8, [x24]
1006f7c08:     	subs	x8, x8, #0x1
1006f7c0c:     	str	x8, [x24]
1006f7c10:     	b.ne	0x1006f7c24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1200>
1006f7c14:     	ldr	x8, [x24, #0x8]
1006f7c18:     	ldr	x8, [x8, #0x30]
1006f7c1c:     	mov	x0, x24
1006f7c20:     	blr	x8
1006f7c24:     	ldr	x8, [x26]
1006f7c28:     	subs	x8, x8, #0x1
1006f7c2c:     	str	x8, [x26]
1006f7c30:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f7c34:     	b.ne	0x1006f7c48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1224>
1006f7c38:     	ldr	x8, [x26, #0x8]
1006f7c3c:     	ldr	x8, [x8, #0x30]
1006f7c40:     	mov	x0, x26
1006f7c44:     	blr	x8
1006f7c48:     	mov	x26, #0x0               ; =0
1006f7c4c:     	mov	x24, #0x0               ; =0
1006f7c50:     	mov	x25, #0x0               ; =0
1006f7c54:     	mov	w1, #0x32               ; =50
1006f7c58:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f7c5c:     	mov	x24, x1
1006f7c60:     	mov	w8, #0x35               ; =53
1006f7c64:     	str	w8, [x22, #0x28]
1006f7c68:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f7c6c:     	ldr	x2, [x8, #0xa50]
1006f7c70:     	mov	x0, x21
1006f7c74:     	mov	x1, x23
1006f7c78:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006f7c7c:     	cbz	x0, 0x1006f7e3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1418>
1006f7c80:     	ldr	x8, [x0]
1006f7c84:     	subs	x8, x8, #0x1
1006f7c88:     	str	x8, [x0]
1006f7c8c:     	mov	x1, x24
1006f7c90:     	b.ne	0x1006f7bd4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x11b0>
1006f7c94:     	ldr	x8, [x0, #0x8]
1006f7c98:     	ldr	x8, [x8, #0x30]
1006f7c9c:     	blr	x8
1006f7ca0:     	mov	x1, x24
1006f7ca4:     	b	0x1006f7bd4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x11b0>
1006f7ca8:     	ldr	x8, [x24, #0x8]
1006f7cac:     	ldr	x8, [x8, #0x30]
1006f7cb0:     	mov	x0, x24
1006f7cb4:     	blr	x8
1006f7cb8:     	ldr	x0, [sp, #0x58]
1006f7cbc:     	ldr	x8, [x26]
1006f7cc0:     	subs	x8, x8, #0x1
1006f7cc4:     	str	x8, [x26]
1006f7cc8:     	b.ne	0x1006f7490 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xa6c>
1006f7ccc:     	ldr	x8, [x26, #0x8]
1006f7cd0:     	ldr	x8, [x8, #0x30]
1006f7cd4:     	mov	x0, x26
1006f7cd8:     	blr	x8
1006f7cdc:     	ldr	x0, [sp, #0x58]
1006f7ce0:     	ldr	x8, [x27]
1006f7ce4:     	subs	x8, x8, #0x1
1006f7ce8:     	str	x8, [x27]
1006f7cec:     	b.ne	0x1006f74a0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xa7c>
1006f7cf0:     	ldr	x8, [x27, #0x8]
1006f7cf4:     	ldr	x8, [x8, #0x30]
1006f7cf8:     	mov	x0, x27
1006f7cfc:     	blr	x8
1006f7d00:     	ldr	x0, [sp, #0x58]
1006f7d04:     	cbnz	x0, 0x1006f74a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xa80>
1006f7d08:     	mov	x26, #0x0               ; =0
1006f7d0c:     	mov	x24, #0x0               ; =0
1006f7d10:     	mov	x25, #0x0               ; =0
1006f7d14:     	ldr	q0, [x21, #0x60]
1006f7d18:     	stur	q0, [x29, #-0xb0]
1006f7d1c:     	ldr	x8, [x21, #0x70]
1006f7d20:     	stur	x8, [x29, #-0xa0]
1006f7d24:     	stp	xzr, xzr, [x21, #0x68]
1006f7d28:     	str	xzr, [x21, #0x60]
1006f7d2c:     	mov	w1, #0x32               ; =50
1006f7d30:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f7d34:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f7d38:     	ldr	x0, [x21, #0x140]
1006f7d3c:     	str	x28, [x21, #0x140]
1006f7d40:     	cbz	x0, 0x1006f8248 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1824>
1006f7d44:     	ldr	x8, [x0]
1006f7d48:     	subs	x8, x8, #0x1
1006f7d4c:     	str	x8, [x0]
1006f7d50:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f7d54:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f7d58:     	ldr	x27, [x27, #0x3a0]
1006f7d5c:     	b.ne	0x1006f7d6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1348>
1006f7d60:     	ldr	x8, [x0, #0x8]
1006f7d64:     	ldr	x8, [x8, #0x30]
1006f7d68:     	blr	x8
1006f7d6c:     	mov	x24, #0x0               ; =0
1006f7d70:     	ldr	x8, [x25]
1006f7d74:     	subs	x8, x8, #0x1
1006f7d78:     	str	x8, [x25]
1006f7d7c:     	b.ne	0x1006f6e10 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x3ec>
1006f7d80:     	ldr	x8, [x25, #0x8]
1006f7d84:     	ldr	x8, [x8, #0x30]
1006f7d88:     	mov	x0, x25
1006f7d8c:     	blr	x8
1006f7d90:     	ldr	x8, [x26]
1006f7d94:     	subs	x8, x8, #0x1
1006f7d98:     	str	x8, [x26]
1006f7d9c:     	b.ne	0x1006f6e20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x3fc>
1006f7da0:     	ldr	x8, [x26, #0x8]
1006f7da4:     	ldr	x8, [x8, #0x30]
1006f7da8:     	mov	x0, x26
1006f7dac:     	blr	x8
1006f7db0:     	ldr	x8, [x23]
1006f7db4:     	subs	x8, x8, #0x1
1006f7db8:     	str	x8, [x23]
1006f7dbc:     	b.ne	0x1006f6e30 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x40c>
1006f7dc0:     	ldr	x8, [x23, #0x8]
1006f7dc4:     	ldr	x8, [x8, #0x30]
1006f7dc8:     	mov	x0, x23
1006f7dcc:     	blr	x8
1006f7dd0:     	cbnz	x24, 0x1006f6e34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x410>
1006f7dd4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f7dd8:     	ldr	x2, [x8, #0xaa0]
1006f7ddc:     	sub	x1, x29, #0xb0
1006f7de0:     	mov	x0, x21
1006f7de4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006f7de8:     	ldur	x8, [x29, #-0xb0]
1006f7dec:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f7df0:     	ldr	x9, [x9, #0x388]
1006f7df4:     	cmp	x8, x9
1006f7df8:     	b.eq	0x1006f7e18 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x13f4>
1006f7dfc:     	cbz	x8, 0x1006f7e18 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x13f4>
1006f7e00:     	sub	x8, x29, #0xb0
1006f7e04:     	sub	x1, x29, #0xb0
1006f7e08:     	orr	x2, x8, #0x8
1006f7e0c:     	add	x3, x8, #0x10
1006f7e10:     	mov	x0, x21
1006f7e14:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006f7e18:     	ldur	x1, [x29, #-0xa8]
1006f7e1c:     	ldr	x0, [x21, #0x140]
1006f7e20:     	bl	0x1006f4f50 <_CHAIN_EXCEPTION>
1006f7e24:     	mov	x26, #0x0               ; =0
1006f7e28:     	mov	x24, #0x0               ; =0
1006f7e2c:     	mov	x25, #0x0               ; =0
1006f7e30:     	mov	x23, #0x0               ; =0
1006f7e34:     	mov	w1, #0x37               ; =55
1006f7e38:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f7e3c:     	ldr	q0, [x21, #0x60]
1006f7e40:     	stur	q0, [x29, #-0xb0]
1006f7e44:     	ldr	x8, [x21, #0x70]
1006f7e48:     	stur	x8, [x29, #-0xa0]
1006f7e4c:     	stp	xzr, xzr, [x21, #0x68]
1006f7e50:     	str	xzr, [x21, #0x60]
1006f7e54:     	add	x0, sp, #0xa0
1006f7e58:     	bl	0x1006f569c <_RELEASE_ERROR_OCCURRED_STATE>
1006f7e5c:     	mov	x24, #0x0               ; =0
1006f7e60:     	b	0x1006f75d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xbac>
1006f7e64:     	ldr	q0, [x21, #0x60]
1006f7e68:     	stur	q0, [x29, #-0xb0]
1006f7e6c:     	ldr	x8, [x21, #0x70]
1006f7e70:     	stur	x8, [x29, #-0xa0]
1006f7e74:     	stp	xzr, xzr, [x21, #0x68]
1006f7e78:     	str	xzr, [x21, #0x60]
1006f7e7c:     	ldr	x8, [x27]
1006f7e80:     	subs	x8, x8, #0x1
1006f7e84:     	str	x8, [x27]
1006f7e88:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f7e8c:     	b.ne	0x1006f7ea0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x147c>
1006f7e90:     	ldr	x8, [x27, #0x8]
1006f7e94:     	ldr	x8, [x8, #0x30]
1006f7e98:     	mov	x0, x27
1006f7e9c:     	blr	x8
1006f7ea0:     	mov	x26, #0x0               ; =0
1006f7ea4:     	mov	x24, #0x0               ; =0
1006f7ea8:     	mov	w1, #0x33               ; =51
1006f7eac:     	ldr	x25, [sp, #0x58]
1006f7eb0:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f7eb4:     	adrp	x25, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f7eb8:     	ldr	x2, [x25, #0x910]
1006f7ebc:     	mov	x0, x21
1006f7ec0:     	mov	x1, x20
1006f7ec4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f7ec8:     	mov	x23, x0
1006f7ecc:     	cbz	x0, 0x1006f82b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x188c>
1006f7ed0:     	mov	x0, x23
1006f7ed4:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006f7ed8:     	cmn	w0, #0x1
1006f7edc:     	b.eq	0x1006f8374 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1950>
1006f7ee0:     	ldr	x8, [x23]
1006f7ee4:     	subs	x8, x8, #0x1
1006f7ee8:     	str	x8, [x23]
1006f7eec:     	b.ne	0x1006f7f20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x14fc>
1006f7ef0:     	ldr	x8, [x23, #0x8]
1006f7ef4:     	ldr	x8, [x8, #0x30]
1006f7ef8:     	mov	x26, x20
1006f7efc:     	mov	x20, x27
1006f7f00:     	mov	x27, x0
1006f7f04:     	mov	x0, x23
1006f7f08:     	blr	x8
1006f7f0c:     	mov	x0, x27
1006f7f10:     	mov	x27, x20
1006f7f14:     	mov	x20, x26
1006f7f18:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f7f1c:     	ldr	x26, [x26, #0x388]
1006f7f20:     	cbz	w0, 0x1006f6e44 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x420>
1006f7f24:     	bl	0x1006f4be4 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$re>
1006f7f28:     	cbz	x0, 0x1006f8fe4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x25c0>
1006f7f2c:     	mov	x1, x0
1006f7f30:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f7f34:     	add	x8, x8, #0x9e0
1006f7f38:     	ldr	x9, [x8, #0xc8]
1006f7f3c:     	mov	w10, #0x3a              ; =58
1006f7f40:     	str	w10, [x22, #0x28]
1006f7f44:     	stp	x9, x19, [x29, #-0x90]
1006f7f48:     	ldr	x2, [x8]
1006f7f4c:     	sub	x3, x29, #0x90
1006f7f50:     	mov	x0, x21
1006f7f54:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1006f7f58:     	mov	x23, x0
1006f7f5c:     	cbz	x0, 0x1006f84d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1ab4>
1006f7f60:     	mov	x0, x23
1006f7f64:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006f7f68:     	cbz	w0, 0x1006f8534 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1b10>
1006f7f6c:     	cmn	w0, #0x1
1006f7f70:     	b.ne	0x1006f853c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1b18>
1006f7f74:     	mov	x26, #0x0               ; =0
1006f7f78:     	mov	x25, #0x0               ; =0
1006f7f7c:     	ldr	q0, [x21, #0x60]
1006f7f80:     	stur	q0, [x29, #-0xb0]
1006f7f84:     	ldr	x8, [x21, #0x70]
1006f7f88:     	stur	x8, [x29, #-0xa0]
1006f7f8c:     	stp	xzr, xzr, [x21, #0x68]
1006f7f90:     	str	xzr, [x21, #0x60]
1006f7f94:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f7f98:     	ldr	x24, [x24, #0x388]
1006f7f9c:     	mov	w1, #0x3b               ; =59
1006f7fa0:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f7fa4:     	ldr	x8, [x0, #0x8]
1006f7fa8:     	ldr	x8, [x8, #0x30]
1006f7fac:     	blr	x8
1006f7fb0:     	ldr	x8, [x25]
1006f7fb4:     	subs	x8, x8, #0x1
1006f7fb8:     	str	x8, [x25]
1006f7fbc:     	b.ne	0x1006f6e10 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x3ec>
1006f7fc0:     	b	0x1006f7d80 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x135c>
1006f7fc4:     	ldr	x8, [x27, #0x8]
1006f7fc8:     	ldr	x8, [x8, #0x30]
1006f7fcc:     	mov	x0, x27
1006f7fd0:     	blr	x8
1006f7fd4:     	ldr	x8, [x28]
1006f7fd8:     	subs	x8, x8, #0x1
1006f7fdc:     	str	x8, [x28]
1006f7fe0:     	b.ne	0x1006f7528 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb04>
1006f7fe4:     	ldr	x8, [x28, #0x8]
1006f7fe8:     	ldr	x8, [x8, #0x30]
1006f7fec:     	mov	x0, x28
1006f7ff0:     	blr	x8
1006f7ff4:     	cbz	x26, 0x1006f830c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x18e8>
1006f7ff8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f7ffc:     	ldr	x2, [x8, #0xa90]
1006f8000:     	mov	x0, x21
1006f8004:     	mov	x1, x23
1006f8008:     	mov	w3, #0x3                ; =3
1006f800c:     	bl	0x1006f9080 <_LOOKUP_SUBSCRIPT_CONST>
1006f8010:     	cbz	x0, 0x1006f826c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1848>
1006f8014:     	mov	x27, x0
1006f8018:     	mov	x0, x26
1006f801c:     	mov	x1, x27
1006f8020:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
1006f8024:     	mov	x28, x0
1006f8028:     	ldr	x8, [x26]
1006f802c:     	subs	x8, x8, #0x1
1006f8030:     	str	x8, [x26]
1006f8034:     	b.eq	0x1006f82d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x18b0>
1006f8038:     	ldr	x8, [x27]
1006f803c:     	subs	x8, x8, #0x1
1006f8040:     	str	x8, [x27]
1006f8044:     	b.eq	0x1006f82f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x18d0>
1006f8048:     	cbz	x28, 0x1006f8308 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x18e4>
1006f804c:     	ldr	x8, [x25]
1006f8050:     	ldr	x9, [x25, #0x90]
1006f8054:     	ldr	x10, [x25, #0x78]
1006f8058:     	mov	w11, #0x33              ; =51
1006f805c:     	str	w11, [x22, #0x28]
1006f8060:     	stp	x28, x8, [x29, #-0x90]
1006f8064:     	stp	x9, x10, [x29, #-0x80]
1006f8068:     	sub	x2, x29, #0x90
1006f806c:     	mov	x0, x21
1006f8070:     	mov	x1, x24
1006f8074:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1006f8078:     	mov	x27, x0
1006f807c:     	ldr	x8, [x28]
1006f8080:     	subs	x8, x8, #0x1
1006f8084:     	str	x8, [x28]
1006f8088:     	b.ne	0x1006f809c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1678>
1006f808c:     	ldr	x8, [x28, #0x8]
1006f8090:     	ldr	x8, [x8, #0x30]
1006f8094:     	mov	x0, x28
1006f8098:     	blr	x8
1006f809c:     	ldr	x0, [sp, #0x58]
1006f80a0:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f80a4:     	mov	x26, #0x0               ; =0
1006f80a8:     	mov	x24, #0x0               ; =0
1006f80ac:     	cbz	x27, 0x1006f83fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x19d8>
1006f80b0:     	ldr	x8, [x27]
1006f80b4:     	mov	x25, x0
1006f80b8:     	subs	x8, x8, #0x1
1006f80bc:     	str	x8, [x27]
1006f80c0:     	b.ne	0x1006f80dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x16b8>
1006f80c4:     	ldr	x8, [x27, #0x8]
1006f80c8:     	ldr	x8, [x8, #0x30]
1006f80cc:     	mov	x22, x0
1006f80d0:     	mov	x0, x27
1006f80d4:     	blr	x8
1006f80d8:     	mov	x0, x22
1006f80dc:     	ldr	x8, [x0]
1006f80e0:     	add	x8, x8, #0x1
1006f80e4:     	str	x8, [x0]
1006f80e8:     	ldr	x8, [x21, #0x38]
1006f80ec:     	ldr	x9, [x8, #0x8]
1006f80f0:     	ldp	x21, x9, [x9, #0x28]
1006f80f4:     	str	x9, [x8, #0x8]
1006f80f8:     	mov	w8, #-0x1               ; =-1
1006f80fc:     	str	w8, [x21, #0x40]
1006f8100:     	ldr	x8, [x21, #0x10]
1006f8104:     	mov	x22, x0
1006f8108:     	cbz	x8, 0x1006f8134 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1710>
1006f810c:     	str	xzr, [x21, #0x10]
1006f8110:     	ldr	x9, [x8]
1006f8114:     	subs	x9, x9, #0x1
1006f8118:     	str	x9, [x8]
1006f811c:     	b.ne	0x1006f8134 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1710>
1006f8120:     	ldr	x9, [x8, #0x8]
1006f8124:     	ldr	x9, [x9, #0x30]
1006f8128:     	mov	x0, x8
1006f812c:     	blr	x9
1006f8130:     	mov	x0, x22
1006f8134:     	ldr	x8, [x21]
1006f8138:     	subs	x8, x8, #0x1
1006f813c:     	str	x8, [x21]
1006f8140:     	b.ne	0x1006f8158 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1734>
1006f8144:     	ldr	x8, [x21, #0x8]
1006f8148:     	ldr	x8, [x8, #0x30]
1006f814c:     	mov	x0, x21
1006f8150:     	blr	x8
1006f8154:     	mov	x0, x22
1006f8158:     	str	xzr, [x21, #0x88]
1006f815c:     	cbz	x23, 0x1006f8184 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1760>
1006f8160:     	ldr	x8, [x23]
1006f8164:     	subs	x8, x8, #0x1
1006f8168:     	str	x8, [x23]
1006f816c:     	b.ne	0x1006f8184 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1760>
1006f8170:     	ldr	x8, [x23, #0x8]
1006f8174:     	ldr	x8, [x8, #0x30]
1006f8178:     	mov	x0, x23
1006f817c:     	blr	x8
1006f8180:     	mov	x0, x22
1006f8184:     	cbz	x25, 0x1006f81ac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1788>
1006f8188:     	ldr	x8, [x25]
1006f818c:     	subs	x8, x8, #0x1
1006f8190:     	str	x8, [x25]
1006f8194:     	b.ne	0x1006f81ac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1788>
1006f8198:     	ldr	x8, [x25, #0x8]
1006f819c:     	ldr	x8, [x8, #0x30]
1006f81a0:     	mov	x0, x25
1006f81a4:     	blr	x8
1006f81a8:     	mov	x0, x22
1006f81ac:     	cbz	x24, 0x1006f81d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x17b0>
1006f81b0:     	ldr	x8, [x24]
1006f81b4:     	subs	x8, x8, #0x1
1006f81b8:     	str	x8, [x24]
1006f81bc:     	b.ne	0x1006f81d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x17b0>
1006f81c0:     	ldr	x8, [x24, #0x8]
1006f81c4:     	ldr	x8, [x8, #0x30]
1006f81c8:     	mov	x0, x24
1006f81cc:     	blr	x8
1006f81d0:     	mov	x0, x22
1006f81d4:     	cbz	x26, 0x1006f81fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x17d8>
1006f81d8:     	ldr	x8, [x26]
1006f81dc:     	subs	x8, x8, #0x1
1006f81e0:     	str	x8, [x26]
1006f81e4:     	b.ne	0x1006f81fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x17d8>
1006f81e8:     	ldr	x8, [x26, #0x8]
1006f81ec:     	ldr	x8, [x8, #0x30]
1006f81f0:     	mov	x0, x26
1006f81f4:     	blr	x8
1006f81f8:     	mov	x0, x22
1006f81fc:     	ldr	x8, [x20]
1006f8200:     	subs	x8, x8, #0x1
1006f8204:     	str	x8, [x20]
1006f8208:     	b.ne	0x1006f78dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xeb8>
1006f820c:     	ldr	x8, [x20, #0x8]
1006f8210:     	ldr	x8, [x8, #0x30]
1006f8214:     	mov	x0, x20
1006f8218:     	blr	x8
1006f821c:     	mov	x0, x22
1006f8220:     	b	0x1006f78dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xeb8>
1006f8224:     	mov	x26, #0x0               ; =0
1006f8228:     	ldr	q0, [x21, #0x60]
1006f822c:     	stur	q0, [x29, #-0xb0]
1006f8230:     	ldr	x8, [x21, #0x70]
1006f8234:     	stur	x8, [x29, #-0xa0]
1006f8238:     	stp	xzr, xzr, [x21, #0x68]
1006f823c:     	str	xzr, [x21, #0x60]
1006f8240:     	mov	w1, #0x43               ; =67
1006f8244:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f8248:     	mov	x24, #0x0               ; =0
1006f824c:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f8250:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f8254:     	ldr	x27, [x27, #0x3a0]
1006f8258:     	ldr	x8, [x25]
1006f825c:     	subs	x8, x8, #0x1
1006f8260:     	str	x8, [x25]
1006f8264:     	b.ne	0x1006f6e10 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x3ec>
1006f8268:     	b	0x1006f7d80 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x135c>
1006f826c:     	ldr	q0, [x21, #0x60]
1006f8270:     	stur	q0, [x29, #-0xb0]
1006f8274:     	ldr	x8, [x21, #0x70]
1006f8278:     	stur	x8, [x29, #-0xa0]
1006f827c:     	stp	xzr, xzr, [x21, #0x68]
1006f8280:     	str	xzr, [x21, #0x60]
1006f8284:     	ldr	x8, [x26]
1006f8288:     	subs	x8, x8, #0x1
1006f828c:     	str	x8, [x26]
1006f8290:     	b.ne	0x1006f82a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1880>
1006f8294:     	ldr	x8, [x26, #0x8]
1006f8298:     	ldr	x8, [x8, #0x30]
1006f829c:     	mov	x0, x26
1006f82a0:     	blr	x8
1006f82a4:     	mov	x26, #0x0               ; =0
1006f82a8:     	mov	x24, #0x0               ; =0
1006f82ac:     	b	0x1006f8328 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1904>
1006f82b0:     	mov	x26, #0x0               ; =0
1006f82b4:     	mov	x25, #0x0               ; =0
1006f82b8:     	ldr	q0, [x21, #0x60]
1006f82bc:     	stur	q0, [x29, #-0xb0]
1006f82c0:     	ldr	x8, [x21, #0x70]
1006f82c4:     	stur	x8, [x29, #-0xa0]
1006f82c8:     	stp	xzr, xzr, [x21, #0x68]
1006f82cc:     	str	xzr, [x21, #0x60]
1006f82d0:     	b	0x1006f83b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1994>
1006f82d4:     	ldr	x8, [x26, #0x8]
1006f82d8:     	ldr	x8, [x8, #0x30]
1006f82dc:     	mov	x0, x26
1006f82e0:     	blr	x8
1006f82e4:     	ldr	x8, [x27]
1006f82e8:     	subs	x8, x8, #0x1
1006f82ec:     	str	x8, [x27]
1006f82f0:     	b.ne	0x1006f8048 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1624>
1006f82f4:     	ldr	x8, [x27, #0x8]
1006f82f8:     	ldr	x8, [x8, #0x30]
1006f82fc:     	mov	x0, x27
1006f8300:     	blr	x8
1006f8304:     	cbnz	x28, 0x1006f804c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1628>
1006f8308:     	mov	x26, #0x0               ; =0
1006f830c:     	mov	x24, #0x0               ; =0
1006f8310:     	ldr	q0, [x21, #0x60]
1006f8314:     	stur	q0, [x29, #-0xb0]
1006f8318:     	ldr	x8, [x21, #0x70]
1006f831c:     	stur	x8, [x29, #-0xa0]
1006f8320:     	stp	xzr, xzr, [x21, #0x68]
1006f8324:     	str	xzr, [x21, #0x60]
1006f8328:     	mov	w1, #0x33               ; =51
1006f832c:     	ldr	x25, [sp, #0x58]
1006f8330:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f8334:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f8338:     	ldr	q0, [x21, #0x60]
1006f833c:     	stur	q0, [x29, #-0xb0]
1006f8340:     	ldr	x8, [x21, #0x70]
1006f8344:     	stur	x8, [x29, #-0xa0]
1006f8348:     	stp	xzr, xzr, [x21, #0x68]
1006f834c:     	str	xzr, [x21, #0x60]
1006f8350:     	ldr	x8, [x26]
1006f8354:     	subs	x8, x8, #0x1
1006f8358:     	str	x8, [x26]
1006f835c:     	b.ne	0x1006f848c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1a68>
1006f8360:     	ldr	x8, [x26, #0x8]
1006f8364:     	ldr	x8, [x8, #0x30]
1006f8368:     	mov	x0, x26
1006f836c:     	blr	x8
1006f8370:     	b	0x1006f848c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1a68>
1006f8374:     	ldr	q0, [x21, #0x60]
1006f8378:     	stur	q0, [x29, #-0xb0]
1006f837c:     	ldr	x8, [x21, #0x70]
1006f8380:     	stur	x8, [x29, #-0xa0]
1006f8384:     	stp	xzr, xzr, [x21, #0x68]
1006f8388:     	str	xzr, [x21, #0x60]
1006f838c:     	ldr	x8, [x23]
1006f8390:     	subs	x8, x8, #0x1
1006f8394:     	str	x8, [x23]
1006f8398:     	b.ne	0x1006f83ac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1988>
1006f839c:     	ldr	x8, [x23, #0x8]
1006f83a0:     	ldr	x8, [x8, #0x30]
1006f83a4:     	mov	x0, x23
1006f83a8:     	blr	x8
1006f83ac:     	mov	x26, #0x0               ; =0
1006f83b0:     	mov	x25, #0x0               ; =0
1006f83b4:     	mov	x23, #0x0               ; =0
1006f83b8:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f83bc:     	ldr	x24, [x24, #0x388]
1006f83c0:     	mov	w1, #0x37               ; =55
1006f83c4:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f83c8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f83cc:     	ldr	x2, [x8, #0xa28]
1006f83d0:     	sub	x1, x29, #0xb0
1006f83d4:     	mov	x0, x21
1006f83d8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f83dc:     	ldr	x8, [x24]
1006f83e0:     	subs	x8, x8, #0x1
1006f83e4:     	str	x8, [x24]
1006f83e8:     	b.ne	0x1006f7598 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb74>
1006f83ec:     	ldr	x8, [x24, #0x8]
1006f83f0:     	ldr	x8, [x8, #0x30]
1006f83f4:     	mov	x0, x24
1006f83f8:     	b	0x1006f7594 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb70>
1006f83fc:     	ldr	q0, [x21, #0x60]
1006f8400:     	stur	q0, [x29, #-0xb0]
1006f8404:     	ldr	x8, [x21, #0x70]
1006f8408:     	stur	x8, [x29, #-0xa0]
1006f840c:     	stp	xzr, xzr, [x21, #0x68]
1006f8410:     	str	xzr, [x21, #0x60]
1006f8414:     	mov	w1, #0x33               ; =51
1006f8418:     	mov	x25, x0
1006f841c:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f8420:     	mov	x8, x21
1006f8424:     	ldr	x9, [x8, #0x60]!
1006f8428:     	stur	x9, [x29, #-0xb0]
1006f842c:     	b	0x1006f8440 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1a1c>
1006f8430:     	mov	x8, x21
1006f8434:     	ldr	x9, [x8, #0x60]!
1006f8438:     	stur	x9, [x29, #-0xb0]
1006f843c:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f8440:     	ldp	x9, x10, [x21, #0x68]
1006f8444:     	stp	x9, x10, [x29, #-0xa8]
1006f8448:     	stp	xzr, xzr, [x8, #0x8]
1006f844c:     	str	xzr, [x8]
1006f8450:     	ldr	x0, [sp, #0x48]
1006f8454:     	ldr	x8, [x0]
1006f8458:     	subs	x8, x8, #0x1
1006f845c:     	str	x8, [x0]
1006f8460:     	ldr	x26, [sp, #0x58]
1006f8464:     	b.eq	0x1006f8498 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1a74>
1006f8468:     	ldr	x0, [sp, #0x50]
1006f846c:     	ldr	x8, [x0]
1006f8470:     	subs	x8, x8, #0x1
1006f8474:     	str	x8, [x0]
1006f8478:     	b.eq	0x1006f84b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1a94>
1006f847c:     	ldr	x8, [x26]
1006f8480:     	subs	x8, x8, #0x1
1006f8484:     	str	x8, [x26]
1006f8488:     	b.eq	0x1006f8360 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x193c>
1006f848c:     	mov	x26, #0x0               ; =0
1006f8490:     	mov	w1, #0x44               ; =68
1006f8494:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f8498:     	ldr	x8, [x0, #0x8]
1006f849c:     	ldr	x8, [x8, #0x30]
1006f84a0:     	blr	x8
1006f84a4:     	ldr	x0, [sp, #0x50]
1006f84a8:     	ldr	x8, [x0]
1006f84ac:     	subs	x8, x8, #0x1
1006f84b0:     	str	x8, [x0]
1006f84b4:     	b.ne	0x1006f847c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1a58>
1006f84b8:     	ldr	x8, [x0, #0x8]
1006f84bc:     	ldr	x8, [x8, #0x30]
1006f84c0:     	blr	x8
1006f84c4:     	ldr	x8, [x26]
1006f84c8:     	subs	x8, x8, #0x1
1006f84cc:     	str	x8, [x26]
1006f84d0:     	b.ne	0x1006f848c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1a68>
1006f84d4:     	b	0x1006f8360 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x193c>
1006f84d8:     	mov	x26, #0x0               ; =0
1006f84dc:     	mov	x25, #0x0               ; =0
1006f84e0:     	ldr	q0, [x21, #0x60]
1006f84e4:     	stur	q0, [x29, #-0xb0]
1006f84e8:     	ldr	x8, [x21, #0x70]
1006f84ec:     	stur	x8, [x29, #-0xa0]
1006f84f0:     	stp	xzr, xzr, [x21, #0x68]
1006f84f4:     	str	xzr, [x21, #0x60]
1006f84f8:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f84fc:     	ldr	x24, [x24, #0x388]
1006f8500:     	mov	w1, #0x3a               ; =58
1006f8504:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f8508:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f850c:     	ldr	x2, [x8, #0x9d8]
1006f8510:     	sub	x1, x29, #0xb0
1006f8514:     	mov	x0, x21
1006f8518:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f851c:     	mov	x26, #0x0               ; =0
1006f8520:     	mov	x24, #0x0               ; =0
1006f8524:     	mov	x25, #0x0               ; =0
1006f8528:     	mov	x23, #0x0               ; =0
1006f852c:     	mov	w1, #0x30               ; =48
1006f8530:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f8534:     	mov	x25, #0x0               ; =0
1006f8538:     	b	0x1006f6e4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x428>
1006f853c:     	ldr	x2, [x25, #0x910]
1006f8540:     	mov	x0, x21
1006f8544:     	str	x20, [sp, #0x48]
1006f8548:     	mov	x1, x20
1006f854c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f8550:     	mov	x25, x0
1006f8554:     	cbz	x0, 0x1006f88f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1ed0>
1006f8558:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006f855c:     	add	x8, x8, #0xf78
1006f8560:     	ldr	x2, [x8, #0x18]
1006f8564:     	mov	x0, x21
1006f8568:     	mov	x1, x23
1006f856c:     	mov	w3, #0x1                ; =1
1006f8570:     	bl	0x1006f9080 <_LOOKUP_SUBSCRIPT_CONST>
1006f8574:     	cbz	x0, 0x1006f87a8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1d84>
1006f8578:     	mov	x27, x0
1006f857c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f8580:     	ldr	x2, [x8, #0xa88]
1006f8584:     	mov	x0, x21
1006f8588:     	mov	x1, x23
1006f858c:     	mov	w3, #0x2                ; =2
1006f8590:     	bl	0x1006f9080 <_LOOKUP_SUBSCRIPT_CONST>
1006f8594:     	cbz	x0, 0x1006f8828 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1e04>
1006f8598:     	mov	x20, x0
1006f859c:     	mov	w8, #0x3d               ; =61
1006f85a0:     	str	w8, [x22, #0x28]
1006f85a4:     	stp	x27, x0, [x29, #-0x90]
1006f85a8:     	sub	x2, x29, #0x90
1006f85ac:     	mov	x0, x21
1006f85b0:     	mov	x1, x25
1006f85b4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006f85b8:     	str	x0, [sp, #0x58]
1006f85bc:     	ldr	x8, [x25]
1006f85c0:     	subs	x8, x8, #0x1
1006f85c4:     	str	x8, [x25]
1006f85c8:     	b.eq	0x1006f8898 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1e74>
1006f85cc:     	ldr	x8, [x27]
1006f85d0:     	subs	x8, x8, #0x1
1006f85d4:     	str	x8, [x27]
1006f85d8:     	b.eq	0x1006f88b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1e94>
1006f85dc:     	ldr	x8, [x20]
1006f85e0:     	subs	x8, x8, #0x1
1006f85e4:     	str	x8, [x20]
1006f85e8:     	b.eq	0x1006f88d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1eb4>
1006f85ec:     	ldr	x8, [sp, #0x58]
1006f85f0:     	cbz	x8, 0x1006f88f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1ecc>
1006f85f4:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
1006f85f8:     	cbz	x0, 0x1006f904c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2628>
1006f85fc:     	mov	x20, x0
1006f8600:     	bl	0x1006f4d08 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$EXTENSIONS>
1006f8604:     	cbz	x0, 0x1006f9058 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2634>
1006f8608:     	mov	x1, x0
1006f860c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006f8610:     	add	x8, x8, #0xf78
1006f8614:     	ldr	x2, [x8, #0x160]
1006f8618:     	mov	x0, x21
1006f861c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f8620:     	cbz	x0, 0x1006f8fc0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x259c>
1006f8624:     	mov	x25, x0
1006f8628:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f862c:     	ldr	x2, [x8, #0x9d0]
1006f8630:     	mov	x0, x21
1006f8634:     	ldr	x1, [sp, #0x58]
1006f8638:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006f863c:     	cbz	x0, 0x1006f8dd0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x23ac>
1006f8640:     	mov	x27, x0
1006f8644:     	mov	w8, #0x3e               ; =62
1006f8648:     	str	w8, [x22, #0x28]
1006f864c:     	mov	x0, x21
1006f8650:     	mov	x1, x25
1006f8654:     	mov	x2, x27
1006f8658:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006f865c:     	mov	x26, x0
1006f8660:     	ldr	x8, [x25]
1006f8664:     	subs	x8, x8, #0x1
1006f8668:     	str	x8, [x25]
1006f866c:     	b.eq	0x1006f8e0c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x23e8>
1006f8670:     	ldr	x8, [x27]
1006f8674:     	subs	x8, x8, #0x1
1006f8678:     	str	x8, [x27]
1006f867c:     	b.eq	0x1006f8e2c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2408>
1006f8680:     	cbnz	x26, 0x1006f8e40 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x241c>
1006f8684:     	b	0x1006f8fc0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x259c>
1006f8688:     	ldr	x8, [x27, #0x8]
1006f868c:     	ldr	x8, [x8, #0x30]
1006f8690:     	mov	x0, x27
1006f8694:     	blr	x8
1006f8698:     	ldr	x0, [sp, #0x50]
1006f869c:     	ldr	x8, [x0]
1006f86a0:     	subs	x8, x8, #0x1
1006f86a4:     	str	x8, [x0]
1006f86a8:     	b.ne	0x1006f7084 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x660>
1006f86ac:     	ldr	x8, [x0, #0x8]
1006f86b0:     	ldr	x8, [x8, #0x30]
1006f86b4:     	blr	x8
1006f86b8:     	ldr	x0, [sp, #0x58]
1006f86bc:     	ldr	x8, [x0]
1006f86c0:     	subs	x8, x8, #0x1
1006f86c4:     	str	x8, [x0]
1006f86c8:     	b.ne	0x1006f7098 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x674>
1006f86cc:     	ldr	x8, [x0, #0x8]
1006f86d0:     	ldr	x8, [x8, #0x30]
1006f86d4:     	blr	x8
1006f86d8:     	cbnz	x26, 0x1006f709c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x678>
1006f86dc:     	ldr	q0, [x21, #0x60]
1006f86e0:     	stur	q0, [x29, #-0xb0]
1006f86e4:     	ldr	x8, [x21, #0x70]
1006f86e8:     	stur	x8, [x29, #-0xa0]
1006f86ec:     	stp	xzr, xzr, [x21, #0x68]
1006f86f0:     	str	xzr, [x21, #0x60]
1006f86f4:     	mov	w1, #0x44               ; =68
1006f86f8:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f86fc:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f8700:     	ldr	x2, [x8, #0x970]
1006f8704:     	sub	x1, x29, #0xb0
1006f8708:     	mov	x0, x21
1006f870c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f8710:     	mov	x26, #0x0               ; =0
1006f8714:     	mov	x25, #0x0               ; =0
1006f8718:     	b	0x1006f7554 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xb30>
1006f871c:     	ldr	q0, [x21, #0x60]
1006f8720:     	stur	q0, [x29, #-0xb0]
1006f8724:     	ldr	x8, [x21, #0x70]
1006f8728:     	stur	x8, [x29, #-0xa0]
1006f872c:     	stp	xzr, xzr, [x21, #0x68]
1006f8730:     	str	xzr, [x21, #0x60]
1006f8734:     	mov	w1, #0x45               ; =69
1006f8738:     	ldr	x20, [sp, #0x48]
1006f873c:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f8740:     	ldr	x0, [sp, #0x58]
1006f8744:     	ldr	x8, [x0, #0x8]
1006f8748:     	ldr	x8, [x8, #0x30]
1006f874c:     	blr	x8
1006f8750:     	ldr	x9, [sp, #0x50]
1006f8754:     	ldr	x8, [x9]
1006f8758:     	subs	x8, x8, #0x1
1006f875c:     	str	x8, [x9]
1006f8760:     	b.ne	0x1006f721c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x7f8>
1006f8764:     	ldr	x0, [sp, #0x50]
1006f8768:     	ldr	x8, [x0, #0x8]
1006f876c:     	ldr	x8, [x8, #0x30]
1006f8770:     	blr	x8
1006f8774:     	cbnz	x28, 0x1006f7220 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x7fc>
1006f8778:     	ldur	q0, [x29, #-0x90]
1006f877c:     	str	q0, [sp, #0x80]
1006f8780:     	ldur	x8, [x29, #-0x80]
1006f8784:     	str	x8, [sp, #0x90]
1006f8788:     	ldr	q0, [sp, #0x80]
1006f878c:     	stur	q0, [x29, #-0xb0]
1006f8790:     	ldr	x8, [sp, #0x90]
1006f8794:     	stur	x8, [x29, #-0xa0]
1006f8798:     	mov	w1, #0x45               ; =69
1006f879c:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f87a0:     	ldr	x20, [sp, #0x48]
1006f87a4:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f87a8:     	ldr	q0, [x21, #0x60]
1006f87ac:     	stur	q0, [x29, #-0xb0]
1006f87b0:     	ldr	x8, [x21, #0x70]
1006f87b4:     	stur	x8, [x29, #-0xa0]
1006f87b8:     	stp	xzr, xzr, [x21, #0x68]
1006f87bc:     	str	xzr, [x21, #0x60]
1006f87c0:     	ldr	x8, [x25]
1006f87c4:     	subs	x8, x8, #0x1
1006f87c8:     	str	x8, [x25]
1006f87cc:     	b.ne	0x1006f8880 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1e5c>
1006f87d0:     	ldr	x8, [x25, #0x8]
1006f87d4:     	ldr	x8, [x8, #0x30]
1006f87d8:     	mov	x0, x25
1006f87dc:     	b	0x1006f887c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1e58>
1006f87e0:     	mov	x0, x21
1006f87e4:     	bl	0x1006f4acc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006f87e8:     	tbz	w0, #0x0, 0x1006f8888 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1e64>
1006f87ec:     	ldp	x10, x9, [sp, #0x50]
1006f87f0:     	ldr	x8, [x10]
1006f87f4:     	add	x8, x8, #0x1
1006f87f8:     	str	x8, [x10]
1006f87fc:     	ldr	x8, [x9]
1006f8800:     	subs	x8, x8, #0x1
1006f8804:     	str	x8, [x9]
1006f8808:     	b.eq	0x1006f8c34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2210>
1006f880c:     	ldr	x9, [sp, #0x50]
1006f8810:     	ldr	x8, [x9]
1006f8814:     	subs	x8, x8, #0x1
1006f8818:     	str	x8, [x9]
1006f881c:     	b.eq	0x1006f8c58 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2234>
1006f8820:     	cbnz	x28, 0x1006f8c6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2248>
1006f8824:     	b	0x1006f8cac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2288>
1006f8828:     	ldr	q0, [x21, #0x60]
1006f882c:     	stur	q0, [x29, #-0xb0]
1006f8830:     	ldr	x8, [x21, #0x70]
1006f8834:     	stur	x8, [x29, #-0xa0]
1006f8838:     	stp	xzr, xzr, [x21, #0x68]
1006f883c:     	str	xzr, [x21, #0x60]
1006f8840:     	ldr	x8, [x25]
1006f8844:     	subs	x8, x8, #0x1
1006f8848:     	str	x8, [x25]
1006f884c:     	b.ne	0x1006f8860 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1e3c>
1006f8850:     	ldr	x8, [x25, #0x8]
1006f8854:     	ldr	x8, [x8, #0x30]
1006f8858:     	mov	x0, x25
1006f885c:     	blr	x8
1006f8860:     	ldr	x8, [x27]
1006f8864:     	subs	x8, x8, #0x1
1006f8868:     	str	x8, [x27]
1006f886c:     	b.ne	0x1006f8880 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1e5c>
1006f8870:     	ldr	x8, [x27, #0x8]
1006f8874:     	ldr	x8, [x8, #0x30]
1006f8878:     	mov	x0, x27
1006f887c:     	blr	x8
1006f8880:     	mov	x25, #0x0               ; =0
1006f8884:     	b	0x1006f890c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1ee8>
1006f8888:     	mov	x8, x21
1006f888c:     	ldr	x9, [x8, #0x60]!
1006f8890:     	stur	x9, [x29, #-0xb0]
1006f8894:     	b	0x1006f71d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x7b0>
1006f8898:     	ldr	x8, [x25, #0x8]
1006f889c:     	ldr	x8, [x8, #0x30]
1006f88a0:     	mov	x0, x25
1006f88a4:     	blr	x8
1006f88a8:     	ldr	x8, [x27]
1006f88ac:     	subs	x8, x8, #0x1
1006f88b0:     	str	x8, [x27]
1006f88b4:     	b.ne	0x1006f85dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1bb8>
1006f88b8:     	ldr	x8, [x27, #0x8]
1006f88bc:     	ldr	x8, [x8, #0x30]
1006f88c0:     	mov	x0, x27
1006f88c4:     	blr	x8
1006f88c8:     	ldr	x8, [x20]
1006f88cc:     	subs	x8, x8, #0x1
1006f88d0:     	str	x8, [x20]
1006f88d4:     	b.ne	0x1006f85ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1bc8>
1006f88d8:     	ldr	x8, [x20, #0x8]
1006f88dc:     	ldr	x8, [x8, #0x30]
1006f88e0:     	mov	x0, x20
1006f88e4:     	blr	x8
1006f88e8:     	ldr	x8, [sp, #0x58]
1006f88ec:     	cbnz	x8, 0x1006f85f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1bd0>
1006f88f0:     	mov	x25, #0x0               ; =0
1006f88f4:     	ldr	q0, [x21, #0x60]
1006f88f8:     	stur	q0, [x29, #-0xb0]
1006f88fc:     	ldr	x8, [x21, #0x70]
1006f8900:     	stur	x8, [x29, #-0xa0]
1006f8904:     	stp	xzr, xzr, [x21, #0x68]
1006f8908:     	str	xzr, [x21, #0x60]
1006f890c:     	mov	w1, #0x3d               ; =61
1006f8910:     	ldur	q0, [x29, #-0xb0]
1006f8914:     	str	q0, [sp, #0xa0]
1006f8918:     	ldur	x8, [x29, #-0xa0]
1006f891c:     	str	x8, [sp, #0xb0]
1006f8920:     	stp	xzr, xzr, [x29, #-0xa8]
1006f8924:     	stur	xzr, [x29, #-0xb0]
1006f8928:     	ldr	x20, [x21, #0x140]
1006f892c:     	cbz	x20, 0x1006f893c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1f18>
1006f8930:     	ldr	x8, [x20]
1006f8934:     	add	x8, x8, #0x1
1006f8938:     	str	x8, [x20]
1006f893c:     	ldr	x27, [sp, #0xb0]
1006f8940:     	mov	x0, x22
1006f8944:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006f8948:     	cbz	x27, 0x1006f895c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1f38>
1006f894c:     	str	x27, [x0, #0x10]
1006f8950:     	ldr	x8, [x27]
1006f8954:     	add	x8, x8, #0x1
1006f8958:     	str	x8, [x27]
1006f895c:     	ldr	x8, [sp, #0xb0]
1006f8960:     	cbz	x8, 0x1006f898c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1f68>
1006f8964:     	ldr	x9, [x8]
1006f8968:     	subs	x9, x9, #0x1
1006f896c:     	str	x9, [x8]
1006f8970:     	b.ne	0x1006f898c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1f68>
1006f8974:     	ldr	x9, [x8, #0x8]
1006f8978:     	ldr	x9, [x9, #0x30]
1006f897c:     	mov	x27, x0
1006f8980:     	mov	x0, x8
1006f8984:     	blr	x9
1006f8988:     	mov	x0, x27
1006f898c:     	str	x0, [sp, #0xb0]
1006f8990:     	add	x1, sp, #0xa0
1006f8994:     	mov	x0, x21
1006f8998:     	bl	0x1006f5428 <_PUBLISH_CURRENT_EXCEPTION>
1006f899c:     	ldr	x8, [x21, #0x140]
1006f89a0:     	ldr	x27, [x8, #0x8]
1006f89a4:     	bl	0x1006f935c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$CollaborationError>
1006f89a8:     	cbz	x0, 0x1006f9020 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x25fc>
1006f89ac:     	mov	x2, x0
1006f89b0:     	mov	x0, x21
1006f89b4:     	mov	x1, x27
1006f89b8:     	bl	0x1006f5568 <_EXCEPTION_MATCH_BOOL>
1006f89bc:     	cbz	w0, 0x1006f89e8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1fc4>
1006f89c0:     	cmn	w0, #0x1
1006f89c4:     	b.ne	0x1006f8a1c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1ff8>
1006f89c8:     	ldr	q0, [x21, #0x60]
1006f89cc:     	stur	q0, [x29, #-0xb0]
1006f89d0:     	ldr	x8, [x21, #0x70]
1006f89d4:     	stur	x8, [x29, #-0xa0]
1006f89d8:     	stp	xzr, xzr, [x21, #0x68]
1006f89dc:     	str	xzr, [x21, #0x60]
1006f89e0:     	mov	w27, #0x40              ; =64
1006f89e4:     	b	0x1006f8af4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x20d0>
1006f89e8:     	sub	x1, x29, #0xb0
1006f89ec:     	mov	x0, x21
1006f89f0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006f89f4:     	tbz	w0, #0x0, 0x1006f903c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2618>
1006f89f8:     	mov	w27, #0x0               ; =0
1006f89fc:     	ldur	x8, [x29, #-0xa0]
1006f8a00:     	cbz	x8, 0x1006f8af4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x20d0>
1006f8a04:     	ldr	x9, [x8, #0x18]
1006f8a08:     	cmp	x9, x22
1006f8a0c:     	b.ne	0x1006f8af4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x20d0>
1006f8a10:     	ldr	w8, [x8, #0x24]
1006f8a14:     	str	w8, [x22, #0x28]
1006f8a18:     	b	0x1006f8af4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x20d0>
1006f8a1c:     	ldr	x1, [x21, #0x140]
1006f8a20:     	ldr	x8, [x1]
1006f8a24:     	add	x8, x8, #0x1
1006f8a28:     	str	x8, [x1]
1006f8a2c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f8a30:     	ldr	x2, [x8, #0xab8]
1006f8a34:     	mov	x0, x21
1006f8a38:     	mov	x26, x1
1006f8a3c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006f8a40:     	cbz	x0, 0x1006f8a90 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x206c>
1006f8a44:     	mov	x27, x0
1006f8a48:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f8a4c:     	ldr	x1, [x8, #0xac0]
1006f8a50:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
1006f8a54:     	str	w0, [sp, #0x58]
1006f8a58:     	ldr	x8, [x27]
1006f8a5c:     	subs	x8, x8, #0x1
1006f8a60:     	str	x8, [x27]
1006f8a64:     	b.ne	0x1006f8a78 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2054>
1006f8a68:     	ldr	x8, [x27, #0x8]
1006f8a6c:     	ldr	x8, [x8, #0x30]
1006f8a70:     	mov	x0, x27
1006f8a74:     	blr	x8
1006f8a78:     	ldr	w8, [sp, #0x58]
1006f8a7c:     	cmp	w8, #0x1
1006f8a80:     	b.eq	0x1006f8b5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2138>
1006f8a84:     	ldr	w8, [sp, #0x58]
1006f8a88:     	cmn	w8, #0x1
1006f8a8c:     	b.ne	0x1006f8b90 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x216c>
1006f8a90:     	ldr	q0, [x21, #0x60]
1006f8a94:     	stur	q0, [x29, #-0xb0]
1006f8a98:     	ldr	x8, [x21, #0x70]
1006f8a9c:     	stur	x8, [x29, #-0xa0]
1006f8aa0:     	stp	xzr, xzr, [x21, #0x68]
1006f8aa4:     	str	xzr, [x21, #0x60]
1006f8aa8:     	mov	w27, #0x41              ; =65
1006f8aac:     	ldur	q0, [x29, #-0xb0]
1006f8ab0:     	stur	q0, [x29, #-0x90]
1006f8ab4:     	ldur	x8, [x29, #-0xa0]
1006f8ab8:     	stur	x8, [x29, #-0x80]
1006f8abc:     	stp	xzr, xzr, [x29, #-0xa8]
1006f8ac0:     	stur	xzr, [x29, #-0xb0]
1006f8ac4:     	ldr	x8, [x26]
1006f8ac8:     	subs	x8, x8, #0x1
1006f8acc:     	str	x8, [x26]
1006f8ad0:     	b.ne	0x1006f8ae4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x20c0>
1006f8ad4:     	ldr	x8, [x26, #0x8]
1006f8ad8:     	ldr	x8, [x8, #0x30]
1006f8adc:     	mov	x0, x26
1006f8ae0:     	blr	x8
1006f8ae4:     	ldur	q0, [x29, #-0x90]
1006f8ae8:     	stur	q0, [x29, #-0xb0]
1006f8aec:     	ldur	x8, [x29, #-0x80]
1006f8af0:     	stur	x8, [x29, #-0xa0]
1006f8af4:     	ldur	q0, [x29, #-0xb0]
1006f8af8:     	str	q0, [sp, #0x80]
1006f8afc:     	ldur	x8, [x29, #-0xa0]
1006f8b00:     	str	x8, [sp, #0x90]
1006f8b04:     	stp	xzr, xzr, [x29, #-0xa8]
1006f8b08:     	stur	xzr, [x29, #-0xb0]
1006f8b0c:     	ldr	x0, [x21, #0x140]
1006f8b10:     	str	x20, [x21, #0x140]
1006f8b14:     	cbz	x0, 0x1006f8b34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2110>
1006f8b18:     	ldr	x8, [x0]
1006f8b1c:     	subs	x8, x8, #0x1
1006f8b20:     	str	x8, [x0]
1006f8b24:     	b.ne	0x1006f8b34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2110>
1006f8b28:     	ldr	x8, [x0, #0x8]
1006f8b2c:     	ldr	x8, [x8, #0x30]
1006f8b30:     	blr	x8
1006f8b34:     	mov	x26, #0x0               ; =0
1006f8b38:     	ldr	q0, [sp, #0x80]
1006f8b3c:     	stur	q0, [x29, #-0xb0]
1006f8b40:     	ldr	x8, [sp, #0x90]
1006f8b44:     	stur	x8, [x29, #-0xa0]
1006f8b48:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f8b4c:     	ldr	x24, [x24, #0x388]
1006f8b50:     	mov	x1, x27
1006f8b54:     	ldr	x20, [sp, #0x48]
1006f8b58:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f8b5c:     	sub	x1, x29, #0xb0
1006f8b60:     	mov	x0, x21
1006f8b64:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006f8b68:     	tbz	w0, #0x0, 0x1006f9070 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x264c>
1006f8b6c:     	mov	w27, #0x0               ; =0
1006f8b70:     	ldur	x8, [x29, #-0xa0]
1006f8b74:     	cbz	x8, 0x1006f8aac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2088>
1006f8b78:     	ldr	x9, [x8, #0x18]
1006f8b7c:     	cmp	x9, x22
1006f8b80:     	b.ne	0x1006f8aac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2088>
1006f8b84:     	ldr	w8, [x8, #0x24]
1006f8b88:     	str	w8, [x22, #0x28]
1006f8b8c:     	b	0x1006f8aac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2088>
1006f8b90:     	ldr	x8, [x26]
1006f8b94:     	subs	x8, x8, #0x1
1006f8b98:     	str	x8, [x26]
1006f8b9c:     	b.ne	0x1006f8bb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x218c>
1006f8ba0:     	ldr	x8, [x26, #0x8]
1006f8ba4:     	ldr	x8, [x8, #0x30]
1006f8ba8:     	mov	x0, x26
1006f8bac:     	blr	x8
1006f8bb0:     	ldr	x0, [x21, #0x140]
1006f8bb4:     	str	x20, [x21, #0x140]
1006f8bb8:     	cbz	x0, 0x1006f8bd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x21b4>
1006f8bbc:     	ldr	x8, [x0]
1006f8bc0:     	subs	x8, x8, #0x1
1006f8bc4:     	str	x8, [x0]
1006f8bc8:     	b.ne	0x1006f8bd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x21b4>
1006f8bcc:     	ldr	x8, [x0, #0x8]
1006f8bd0:     	ldr	x8, [x8, #0x30]
1006f8bd4:     	blr	x8
1006f8bd8:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f8bdc:     	ldr	x27, [x27, #0x3a0]
1006f8be0:     	ldr	x20, [sp, #0x48]
1006f8be4:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f8be8:     	ldr	x26, [x26, #0x388]
1006f8bec:     	b	0x1006f6e4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x428>
1006f8bf0:     	mov	w1, #0x35               ; =53
1006f8bf4:     	ldur	x8, [x29, #-0xa0]
1006f8bf8:     	cbnz	x8, 0x1006f7b58 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1134>
1006f8bfc:     	b	0x1006f7b6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1148>
1006f8c00:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f8c04:     	ldr	x2, [x8, #0x970]
1006f8c08:     	sub	x1, x29, #0xb0
1006f8c0c:     	mov	x0, x21
1006f8c10:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f8c14:     	mov	x26, #0x0               ; =0
1006f8c18:     	b	0x1006f8328 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1904>
1006f8c1c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f8c20:     	ldr	x2, [x8, #0x9f0]
1006f8c24:     	sub	x1, x29, #0xb0
1006f8c28:     	mov	x0, x21
1006f8c2c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f8c30:     	b	0x1006f82a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1880>
1006f8c34:     	ldr	x0, [sp, #0x58]
1006f8c38:     	ldr	x8, [x0, #0x8]
1006f8c3c:     	ldr	x8, [x8, #0x30]
1006f8c40:     	blr	x8
1006f8c44:     	ldr	x9, [sp, #0x50]
1006f8c48:     	ldr	x8, [x9]
1006f8c4c:     	subs	x8, x8, #0x1
1006f8c50:     	str	x8, [x9]
1006f8c54:     	b.ne	0x1006f8820 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1dfc>
1006f8c58:     	ldr	x0, [sp, #0x50]
1006f8c5c:     	ldr	x8, [x0, #0x8]
1006f8c60:     	ldr	x8, [x8, #0x30]
1006f8c64:     	blr	x8
1006f8c68:     	cbz	x28, 0x1006f8cac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2288>
1006f8c6c:     	ldr	x8, [x28]
1006f8c70:     	subs	x8, x8, #0x1
1006f8c74:     	str	x8, [x28]
1006f8c78:     	b.ne	0x1006f8c90 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x226c>
1006f8c7c:     	ldr	x8, [x28, #0x8]
1006f8c80:     	ldr	x8, [x8, #0x30]
1006f8c84:     	mov	x0, x28
1006f8c88:     	blr	x8
1006f8c8c:     	ldr	x8, [x28]
1006f8c90:     	subs	x8, x8, #0x1
1006f8c94:     	str	x8, [x28]
1006f8c98:     	b.ne	0x1006f8cac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2288>
1006f8c9c:     	ldr	x8, [x28, #0x8]
1006f8ca0:     	ldr	x8, [x8, #0x30]
1006f8ca4:     	mov	x0, x28
1006f8ca8:     	blr	x8
1006f8cac:     	mov	x0, x21
1006f8cb0:     	mov	w1, #0x1                ; =1
1006f8cb4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1006f8cb8:     	mov	x27, x0
1006f8cbc:     	ldr	x8, [x0, #0x18]
1006f8cc0:     	ldr	x9, [sp, #0x50]
1006f8cc4:     	str	x9, [x8]
1006f8cc8:     	ldr	x20, [sp, #0x40]
1006f8ccc:     	mov	x0, x20
1006f8cd0:     	mov	x1, x27
1006f8cd4:     	bl	0x1024328b8 <_RICH_COMPARE_EQ_OBJECT_OBJECT_LIST>
1006f8cd8:     	mov	x28, x0
1006f8cdc:     	ldr	x8, [x20]
1006f8ce0:     	subs	x8, x8, #0x1
1006f8ce4:     	str	x8, [x20]
1006f8ce8:     	b.eq	0x1006f8d04 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x22e0>
1006f8cec:     	ldr	x8, [x27]
1006f8cf0:     	subs	x8, x8, #0x1
1006f8cf4:     	str	x8, [x27]
1006f8cf8:     	b.eq	0x1006f8d24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2300>
1006f8cfc:     	cbnz	x28, 0x1006f8d38 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2314>
1006f8d00:     	b	0x1006f8db4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2390>
1006f8d04:     	ldr	x0, [sp, #0x40]
1006f8d08:     	ldr	x8, [x0, #0x8]
1006f8d0c:     	ldr	x8, [x8, #0x30]
1006f8d10:     	blr	x8
1006f8d14:     	ldr	x8, [x27]
1006f8d18:     	subs	x8, x8, #0x1
1006f8d1c:     	str	x8, [x27]
1006f8d20:     	b.ne	0x1006f8cfc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x22d8>
1006f8d24:     	ldr	x8, [x27, #0x8]
1006f8d28:     	ldr	x8, [x8, #0x30]
1006f8d2c:     	mov	x0, x27
1006f8d30:     	blr	x8
1006f8d34:     	cbz	x28, 0x1006f8db4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2390>
1006f8d38:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f8d3c:     	add	x8, x8, #0xae8
1006f8d40:     	ldr	x9, [x8, #0x10]
1006f8d44:     	mov	w10, #0x45              ; =69
1006f8d48:     	str	w10, [x22, #0x28]
1006f8d4c:     	ldr	q0, [x8]
1006f8d50:     	sub	x8, x29, #0x90
1006f8d54:     	stur	q0, [x8, #0x8]
1006f8d58:     	stur	x28, [x29, #-0x90]
1006f8d5c:     	stur	x9, [x29, #-0x78]
1006f8d60:     	sub	x2, x29, #0x90
1006f8d64:     	mov	x0, x21
1006f8d68:     	ldr	x1, [sp, #0x38]
1006f8d6c:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1006f8d70:     	mov	x27, x0
1006f8d74:     	ldr	x8, [x28]
1006f8d78:     	subs	x8, x8, #0x1
1006f8d7c:     	str	x8, [x28]
1006f8d80:     	b.ne	0x1006f8d94 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2370>
1006f8d84:     	ldr	x8, [x28, #0x8]
1006f8d88:     	ldr	x8, [x8, #0x30]
1006f8d8c:     	mov	x0, x28
1006f8d90:     	blr	x8
1006f8d94:     	cbz	x27, 0x1006f8db4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2390>
1006f8d98:     	ldr	x8, [x27]
1006f8d9c:     	mov	x0, x24
1006f8da0:     	subs	x8, x8, #0x1
1006f8da4:     	str	x8, [x27]
1006f8da8:     	ldr	x20, [sp, #0x48]
1006f8dac:     	b.ne	0x1006f80dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x16b8>
1006f8db0:     	b	0x1006f80c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x16a0>
1006f8db4:     	ldr	q0, [x21, #0x60]
1006f8db8:     	stur	q0, [x29, #-0xb0]
1006f8dbc:     	ldr	x8, [x21, #0x70]
1006f8dc0:     	stur	x8, [x29, #-0xa0]
1006f8dc4:     	stp	xzr, xzr, [x21, #0x68]
1006f8dc8:     	str	xzr, [x21, #0x60]
1006f8dcc:     	b	0x1006f8798 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1d74>
1006f8dd0:     	ldr	q0, [x21, #0x60]
1006f8dd4:     	stur	q0, [x29, #-0xb0]
1006f8dd8:     	ldr	x8, [x21, #0x70]
1006f8ddc:     	stur	x8, [x29, #-0xa0]
1006f8de0:     	stp	xzr, xzr, [x21, #0x68]
1006f8de4:     	str	xzr, [x21, #0x60]
1006f8de8:     	ldr	x8, [x25]
1006f8dec:     	subs	x8, x8, #0x1
1006f8df0:     	str	x8, [x25]
1006f8df4:     	b.ne	0x1006f8fd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x25b4>
1006f8df8:     	ldr	x8, [x25, #0x8]
1006f8dfc:     	ldr	x8, [x8, #0x30]
1006f8e00:     	mov	x0, x25
1006f8e04:     	blr	x8
1006f8e08:     	b	0x1006f8fd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x25b4>
1006f8e0c:     	ldr	x8, [x25, #0x8]
1006f8e10:     	ldr	x8, [x8, #0x30]
1006f8e14:     	mov	x0, x25
1006f8e18:     	blr	x8
1006f8e1c:     	ldr	x8, [x27]
1006f8e20:     	subs	x8, x8, #0x1
1006f8e24:     	str	x8, [x27]
1006f8e28:     	b.ne	0x1006f8680 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1c5c>
1006f8e2c:     	ldr	x8, [x27, #0x8]
1006f8e30:     	ldr	x8, [x8, #0x30]
1006f8e34:     	mov	x0, x27
1006f8e38:     	blr	x8
1006f8e3c:     	cbz	x26, 0x1006f8fc0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x259c>
1006f8e40:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f8e44:     	ldr	x2, [x8, #0xa90]
1006f8e48:     	mov	x0, x21
1006f8e4c:     	mov	x1, x23
1006f8e50:     	mov	w3, #0x3                ; =3
1006f8e54:     	bl	0x1006f9080 <_LOOKUP_SUBSCRIPT_CONST>
1006f8e58:     	cbz	x0, 0x1006f8ebc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2498>
1006f8e5c:     	mov	x25, x0
1006f8e60:     	mov	x0, x26
1006f8e64:     	mov	x1, x25
1006f8e68:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
1006f8e6c:     	str	x0, [sp, #0x50]
1006f8e70:     	ldr	x8, [x26]
1006f8e74:     	subs	x8, x8, #0x1
1006f8e78:     	str	x8, [x26]
1006f8e7c:     	b.eq	0x1006f8efc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x24d8>
1006f8e80:     	ldr	x8, [x25]
1006f8e84:     	subs	x8, x8, #0x1
1006f8e88:     	str	x8, [x25]
1006f8e8c:     	b.eq	0x1006f8f1c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x24f8>
1006f8e90:     	ldr	x8, [sp, #0x50]
1006f8e94:     	cbnz	x8, 0x1006f8f34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2510>
1006f8e98:     	b	0x1006f8fc0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x259c>
1006f8e9c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f8ea0:     	ldr	x2, [x8, #0x970]
1006f8ea4:     	sub	x1, x29, #0xb0
1006f8ea8:     	mov	x0, x21
1006f8eac:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f8eb0:     	mov	x26, #0x0               ; =0
1006f8eb4:     	mov	w1, #0x43               ; =67
1006f8eb8:     	b	0x1006f7688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0xc64>
1006f8ebc:     	ldr	q0, [x21, #0x60]
1006f8ec0:     	stur	q0, [x29, #-0xb0]
1006f8ec4:     	ldr	x8, [x21, #0x70]
1006f8ec8:     	stur	x8, [x29, #-0xa0]
1006f8ecc:     	stp	xzr, xzr, [x21, #0x68]
1006f8ed0:     	str	xzr, [x21, #0x60]
1006f8ed4:     	ldr	x8, [x26]
1006f8ed8:     	subs	x8, x8, #0x1
1006f8edc:     	str	x8, [x26]
1006f8ee0:     	b.ne	0x1006f8fd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x25b4>
1006f8ee4:     	ldr	x8, [x26, #0x8]
1006f8ee8:     	ldr	x8, [x8, #0x30]
1006f8eec:     	mov	x0, x26
1006f8ef0:     	blr	x8
1006f8ef4:     	b	0x1006f8fd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x25b4>
1006f8ef8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1006f8efc:     	ldr	x8, [x26, #0x8]
1006f8f00:     	ldr	x8, [x8, #0x30]
1006f8f04:     	mov	x0, x26
1006f8f08:     	blr	x8
1006f8f0c:     	ldr	x8, [x25]
1006f8f10:     	subs	x8, x8, #0x1
1006f8f14:     	str	x8, [x25]
1006f8f18:     	b.ne	0x1006f8e90 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x246c>
1006f8f1c:     	ldr	x8, [x25, #0x8]
1006f8f20:     	ldr	x8, [x8, #0x30]
1006f8f24:     	mov	x0, x25
1006f8f28:     	blr	x8
1006f8f2c:     	ldr	x8, [sp, #0x50]
1006f8f30:     	cbz	x8, 0x1006f8fc0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x259c>
1006f8f34:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f8f38:     	add	x8, x8, #0xa08
1006f8f3c:     	ldr	x9, [x8]
1006f8f40:     	ldr	x10, [x8, #0x90]
1006f8f44:     	ldr	x8, [x8, #0x78]
1006f8f48:     	mov	w11, #0x3e              ; =62
1006f8f4c:     	str	w11, [x22, #0x28]
1006f8f50:     	ldr	x25, [sp, #0x50]
1006f8f54:     	stp	x25, x9, [x29, #-0x90]
1006f8f58:     	stp	x10, x8, [x29, #-0x80]
1006f8f5c:     	sub	x2, x29, #0x90
1006f8f60:     	mov	x0, x21
1006f8f64:     	mov	x1, x20
1006f8f68:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1006f8f6c:     	mov	x27, x0
1006f8f70:     	ldr	x8, [x25]
1006f8f74:     	subs	x8, x8, #0x1
1006f8f78:     	str	x8, [x25]
1006f8f7c:     	b.ne	0x1006f8f90 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x256c>
1006f8f80:     	ldr	x0, [sp, #0x50]
1006f8f84:     	ldr	x8, [x0, #0x8]
1006f8f88:     	ldr	x8, [x8, #0x30]
1006f8f8c:     	blr	x8
1006f8f90:     	cbz	x27, 0x1006f8fc0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x259c>
1006f8f94:     	mov	x26, #0x0               ; =0
1006f8f98:     	ldr	x8, [x27]
1006f8f9c:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f8fa0:     	ldr	x24, [x24, #0x388]
1006f8fa4:     	ldr	x0, [sp, #0x58]
1006f8fa8:     	mov	x25, x0
1006f8fac:     	subs	x8, x8, #0x1
1006f8fb0:     	str	x8, [x27]
1006f8fb4:     	ldr	x20, [sp, #0x48]
1006f8fb8:     	b.ne	0x1006f80dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x16b8>
1006f8fbc:     	b	0x1006f80c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x16a0>
1006f8fc0:     	ldr	q0, [x21, #0x60]
1006f8fc4:     	stur	q0, [x29, #-0xb0]
1006f8fc8:     	ldr	x8, [x21, #0x70]
1006f8fcc:     	stur	x8, [x29, #-0xa0]
1006f8fd0:     	stp	xzr, xzr, [x21, #0x68]
1006f8fd4:     	str	xzr, [x21, #0x60]
1006f8fd8:     	mov	w1, #0x3e               ; =62
1006f8fdc:     	ldr	x25, [sp, #0x58]
1006f8fe0:     	b	0x1006f8910 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1eec>
1006f8fe4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f8fe8:     	ldr	x2, [x8, #0x9d8]
1006f8fec:     	sub	x1, x29, #0xb0
1006f8ff0:     	mov	x0, x21
1006f8ff4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f8ff8:     	mov	x26, #0x0               ; =0
1006f8ffc:     	mov	x25, #0x0               ; =0
1006f9000:     	mov	x23, #0x0               ; =0
1006f9004:     	b	0x1006f84f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1ad4>
1006f9008:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f900c:     	ldr	x2, [x8, #0x970]
1006f9010:     	sub	x1, x29, #0xb0
1006f9014:     	mov	x0, x21
1006f9018:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f901c:     	b	0x1006f8734 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1d10>
1006f9020:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f9024:     	ldr	x2, [x8, #0xab0]
1006f9028:     	sub	x1, x29, #0xb0
1006f902c:     	mov	x0, x21
1006f9030:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f9034:     	mov	w27, #0x40              ; =64
1006f9038:     	b	0x1006f8af4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x20d0>
1006f903c:     	mov	w27, #0x3c              ; =60
1006f9040:     	ldur	x8, [x29, #-0xa0]
1006f9044:     	cbnz	x8, 0x1006f8a04 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x1fe0>
1006f9048:     	b	0x1006f8af4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x20d0>
1006f904c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f9050:     	ldr	x2, [x8, #0x970]
1006f9054:     	b	0x1006f9060 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x263c>
1006f9058:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f905c:     	ldr	x2, [x8, #0x9f0]
1006f9060:     	sub	x1, x29, #0xb0
1006f9064:     	mov	x0, x21
1006f9068:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006f906c:     	b	0x1006f8fd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x25b4>
1006f9070:     	mov	w27, #0x42              ; =66
1006f9074:     	ldur	x8, [x29, #-0xa0]
1006f9078:     	cbnz	x8, 0x1006f8b78 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2154>
1006f907c:     	b	0x1006f8aac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x2088>

00000001006f9480 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__6_chunks>:
1006f9480:     	sub	sp, sp, #0x70
1006f9484:     	stp	x24, x23, [sp, #0x30]
1006f9488:     	stp	x22, x21, [sp, #0x40]
1006f948c:     	stp	x20, x19, [sp, #0x50]
1006f9490:     	stp	x29, x30, [sp, #0x60]
1006f9494:     	add	x29, sp, #0x60
1006f9498:     	mov	x19, x2
1006f949c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f94a0:     	ldr	x8, [x8, #0x10]
1006f94a4:     	ldr	x8, [x8]
1006f94a8:     	str	x8, [sp, #0x28]
1006f94ac:     	ldr	x0, [x2]
1006f94b0:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1006f94b4:     	mov	x22, x0
1006f94b8:     	ldr	x0, [x19, #0x8]
1006f94bc:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1006f94c0:     	mov	x21, x0
1006f94c4:     	ldr	x0, [x19, #0x10]
1006f94c8:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1006f94cc:     	mov	x20, x0
1006f94d0:     	ldr	x0, [x19, #0x18]
1006f94d4:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1006f94d8:     	mov	x19, x0
1006f94dc:     	ldr	x8, [x21]
1006f94e0:     	add	x8, x8, #0x1
1006f94e4:     	str	x8, [x21]
1006f94e8:     	stp	x21, x0, [sp, #0x8]
1006f94ec:     	ldr	x8, [x0]
1006f94f0:     	add	x8, x8, #0x1
1006f94f4:     	str	x8, [x0]
1006f94f8:     	ldr	x8, [x22]
1006f94fc:     	add	x8, x8, #0x1
1006f9500:     	str	x8, [x22]
1006f9504:     	stp	x22, x20, [sp, #0x18]
1006f9508:     	ldr	x8, [x20]
1006f950c:     	add	x8, x8, #0x1
1006f9510:     	str	x8, [x20]
1006f9514:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006f9518:     	ldr	x1, [x8, #0x9d0]
1006f951c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006f9520:     	add	x8, x8, #0x820
1006f9524:     	ldr	x2, [x8, #0x378]
1006f9528:     	ldr	x3, [x8, #0x380]
1006f952c:     	ldr	x4, [x8]
1006f9530:     	adrp	x0, 0x1006f9000 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__5_info+0x25dc>
1006f9534:     	add	x0, x0, #0x64c
1006f9538:     	add	x5, sp, #0x8
1006f953c:     	mov	w6, #0x4                ; =4
1006f9540:     	mov	w7, #0x148              ; =328
1006f9544:     	bl	0x102405f44 <_Nuitka_Generator_New>
1006f9548:     	mov	x23, x0
1006f954c:     	ldr	x8, [x22]
1006f9550:     	subs	x8, x8, #0x1
1006f9554:     	str	x8, [x22]
1006f9558:     	b.eq	0x1006f95c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__6_chunks+0x140>
1006f955c:     	ldr	x8, [x21]
1006f9560:     	subs	x8, x8, #0x1
1006f9564:     	str	x8, [x21]
1006f9568:     	b.eq	0x1006f95e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__6_chunks+0x160>
1006f956c:     	ldr	x8, [x20]
1006f9570:     	subs	x8, x8, #0x1
1006f9574:     	str	x8, [x20]
1006f9578:     	b.eq	0x1006f9600 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__6_chunks+0x180>
1006f957c:     	ldr	x8, [x19]
1006f9580:     	subs	x8, x8, #0x1
1006f9584:     	str	x8, [x19]
1006f9588:     	b.eq	0x1006f9620 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__6_chunks+0x1a0>
1006f958c:     	ldr	x8, [sp, #0x28]
1006f9590:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f9594:     	ldr	x9, [x9, #0x10]
1006f9598:     	ldr	x9, [x9]
1006f959c:     	cmp	x9, x8
1006f95a0:     	b.ne	0x1006f9648 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__6_chunks+0x1c8>
1006f95a4:     	mov	x0, x23
1006f95a8:     	ldp	x29, x30, [sp, #0x60]
1006f95ac:     	ldp	x20, x19, [sp, #0x50]
1006f95b0:     	ldp	x22, x21, [sp, #0x40]
1006f95b4:     	ldp	x24, x23, [sp, #0x30]
1006f95b8:     	add	sp, sp, #0x70
1006f95bc:     	ret
1006f95c0:     	ldr	x8, [x22, #0x8]
1006f95c4:     	ldr	x8, [x8, #0x30]
1006f95c8:     	mov	x0, x22
1006f95cc:     	blr	x8
1006f95d0:     	ldr	x8, [x21]
1006f95d4:     	subs	x8, x8, #0x1
1006f95d8:     	str	x8, [x21]
1006f95dc:     	b.ne	0x1006f956c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__6_chunks+0xec>
1006f95e0:     	ldr	x8, [x21, #0x8]
1006f95e4:     	ldr	x8, [x8, #0x30]
1006f95e8:     	mov	x0, x21
1006f95ec:     	blr	x8
1006f95f0:     	ldr	x8, [x20]
1006f95f4:     	subs	x8, x8, #0x1
1006f95f8:     	str	x8, [x20]
1006f95fc:     	b.ne	0x1006f957c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__6_chunks+0xfc>
1006f9600:     	ldr	x8, [x20, #0x8]
1006f9604:     	ldr	x8, [x8, #0x30]
1006f9608:     	mov	x0, x20
1006f960c:     	blr	x8
1006f9610:     	ldr	x8, [x19]
1006f9614:     	subs	x8, x8, #0x1
1006f9618:     	str	x8, [x19]
1006f961c:     	b.ne	0x1006f958c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__6_chunks+0x10c>
1006f9620:     	ldr	x8, [x19, #0x8]
1006f9624:     	ldr	x8, [x8, #0x30]
1006f9628:     	mov	x0, x19
1006f962c:     	blr	x8
1006f9630:     	ldr	x8, [sp, #0x28]
1006f9634:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006f9638:     	ldr	x9, [x9, #0x10]
1006f963c:     	ldr	x9, [x9]
1006f9640:     	cmp	x9, x8
1006f9644:     	b.eq	0x1006f95a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__6_chunks+0x124>
1006f9648:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001006fcfe8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize>:
1006fcfe8:     	stp	x28, x27, [sp, #-0x60]!
1006fcfec:     	stp	x26, x25, [sp, #0x10]
1006fcff0:     	stp	x24, x23, [sp, #0x20]
1006fcff4:     	stp	x22, x21, [sp, #0x30]
1006fcff8:     	stp	x20, x19, [sp, #0x40]
1006fcffc:     	stp	x29, x30, [sp, #0x50]
1006fd000:     	add	x29, sp, #0x50
1006fd004:     	sub	sp, sp, #0x240
1006fd008:     	mov	x21, x0
1006fd00c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006fd010:     	ldr	x8, [x8, #0x10]
1006fd014:     	ldr	x8, [x8]
1006fd018:     	stur	x8, [x29, #-0x60]
1006fd01c:     	ldp	x23, x28, [x2]
1006fd020:     	stp	xzr, xzr, [x29, #-0xe0]
1006fd024:     	stur	xzr, [x29, #-0xd0]
1006fd028:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fd02c:     	ldr	x19, [x8, #0x8d0]
1006fd030:     	cbz	x19, 0x1006fd070 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x88>
1006fd034:     	ldr	x8, [x19]
1006fd038:     	cmp	x8, #0x2
1006fd03c:     	b.lt	0x1006fd04c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x64>
1006fd040:     	sub	x8, x8, #0x1
1006fd044:     	str	x8, [x19]
1006fd048:     	b	0x1006fd070 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x88>
1006fd04c:     	ldr	x9, [x19, #0x10]
1006fd050:     	cbz	x9, 0x1006fd098 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xb0>
1006fd054:     	subs	x8, x8, #0x1
1006fd058:     	str	x8, [x19]
1006fd05c:     	b.ne	0x1006fd070 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x88>
1006fd060:     	ldr	x8, [x19, #0x8]
1006fd064:     	ldr	x8, [x8, #0x30]
1006fd068:     	mov	x0, x19
1006fd06c:     	blr	x8
1006fd070:     	adrp	x20, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fd074:     	add	x20, x20, #0x840
1006fd078:     	ldr	x1, [x20]
1006fd07c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006fd080:     	ldr	x2, [x8, #0x9d0]
1006fd084:     	mov	x0, x21
1006fd088:     	mov	w3, #0x40               ; =64
1006fd08c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006fd090:     	mov	x19, x0
1006fd094:     	str	x0, [x20, #0x90]
1006fd098:     	str	x23, [sp, #0x80]
1006fd09c:     	ldr	x9, [x21, #0x38]
1006fd0a0:     	add	x10, x19, #0x58
1006fd0a4:     	ldr	x8, [x9, #0x8]
1006fd0a8:     	str	x8, [x19, #0x88]
1006fd0ac:     	str	x10, [x9, #0x8]
1006fd0b0:     	cbz	x8, 0x1006fd0fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x114>
1006fd0b4:     	ldrb	w9, [x8, #0x45]
1006fd0b8:     	cmp	w9, #0x1
1006fd0bc:     	b.eq	0x1006fd0dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xf4>
1006fd0c0:     	ldr	x9, [x8, #0x38]
1006fd0c4:     	ldr	x10, [x8, #0x20]
1006fd0c8:     	ldrsw	x11, [x10, #0xa8]
1006fd0cc:     	add	x10, x10, x11, lsl #1
1006fd0d0:     	add	x10, x10, #0xb8
1006fd0d4:     	cmp	x9, x10
1006fd0d8:     	b.lo	0x1006fd0fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x114>
1006fd0dc:     	ldr	x9, [x19, #0x80]
1006fd0e0:     	cbz	x9, 0x1006fd0fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x114>
1006fd0e4:     	ldr	x8, [x8, #0x28]
1006fd0e8:     	str	x8, [x9, #0x10]
1006fd0ec:     	cbz	x8, 0x1006fd0fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x114>
1006fd0f0:     	ldr	x9, [x8]
1006fd0f4:     	add	x9, x9, #0x1
1006fd0f8:     	str	x9, [x8]
1006fd0fc:     	str	wzr, [x19, #0x40]
1006fd100:     	ldr	x8, [x19]
1006fd104:     	add	x8, x8, #0x1
1006fd108:     	str	x8, [x19]
1006fd10c:     	adrp	x25, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fd110:     	ldr	x2, [x25, #0xa68]
1006fd114:     	mov	x0, x21
1006fd118:     	mov	x1, x28
1006fd11c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006fd120:     	str	x28, [sp, #0x88]
1006fd124:     	cbz	x0, 0x1006fd1d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1f0>
1006fd128:     	mov	x23, x0
1006fd12c:     	bl	0x1006f5020 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$HOST_PREFIX>
1006fd130:     	cbz	x0, 0x1006fdf5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xf74>
1006fd134:     	mov	x2, x0
1006fd138:     	mov	w8, #0x64               ; =100
1006fd13c:     	str	w8, [x19, #0x28]
1006fd140:     	mov	x0, x21
1006fd144:     	mov	x1, x23
1006fd148:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006fd14c:     	mov	x20, x0
1006fd150:     	ldr	x8, [x23]
1006fd154:     	subs	x8, x8, #0x1
1006fd158:     	str	x8, [x23]
1006fd15c:     	b.eq	0x1006fd1c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1dc>
1006fd160:     	cbz	x20, 0x1006fd1d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1f0>
1006fd164:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006fd168:     	ldr	x24, [x24, #0x3a0]
1006fd16c:     	cmp	x20, x24
1006fd170:     	b.eq	0x1006fd614 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x62c>
1006fd174:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006fd178:     	ldr	x8, [x8, #0x380]
1006fd17c:     	mov	w23, #0x1               ; =1
1006fd180:     	cmp	x20, x8
1006fd184:     	b.eq	0x1006fd618 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x630>
1006fd188:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006fd18c:     	ldr	x8, [x8, #0x388]
1006fd190:     	cmp	x20, x8
1006fd194:     	b.eq	0x1006fd618 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x630>
1006fd198:     	ldr	x8, [x20, #0x8]
1006fd19c:     	ldr	x9, [x8, #0x60]
1006fd1a0:     	cbz	x9, 0x1006fd5d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x5e8>
1006fd1a4:     	ldr	x9, [x9, #0x48]
1006fd1a8:     	cbz	x9, 0x1006fd5d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x5e8>
1006fd1ac:     	mov	x0, x20
1006fd1b0:     	blr	x9
1006fd1b4:     	sxtw	x0, w0
1006fd1b8:     	cmp	x0, #0x0
1006fd1bc:     	b.gt	0x1006fd614 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x62c>
1006fd1c0:     	b	0x1006fd7b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x7cc>
1006fd1c4:     	ldr	x8, [x23, #0x8]
1006fd1c8:     	ldr	x8, [x8, #0x30]
1006fd1cc:     	mov	x0, x23
1006fd1d0:     	blr	x8
1006fd1d4:     	cbnz	x20, 0x1006fd164 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x17c>
1006fd1d8:     	mov	x28, #0x0               ; =0
1006fd1dc:     	mov	x25, #0x0               ; =0
1006fd1e0:     	mov	x11, #0x0               ; =0
1006fd1e4:     	mov	x12, #0x0               ; =0
1006fd1e8:     	mov	x24, #0x0               ; =0
1006fd1ec:     	mov	x9, #0x0                ; =0
1006fd1f0:     	ldr	q0, [x21, #0x60]
1006fd1f4:     	stur	q0, [x29, #-0xe0]
1006fd1f8:     	ldr	x8, [x21, #0x70]
1006fd1fc:     	stur	x8, [x29, #-0xd0]
1006fd200:     	stp	xzr, xzr, [x21, #0x68]
1006fd204:     	str	xzr, [x21, #0x60]
1006fd208:     	mov	w20, #0x64              ; =100
1006fd20c:     	ldur	x23, [x29, #-0xd0]
1006fd210:     	cbz	x23, 0x1006fd260 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x278>
1006fd214:     	ldr	x8, [x23, #0x18]
1006fd218:     	cmp	x8, x19
1006fd21c:     	b.eq	0x1006fd2d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2e8>
1006fd220:     	mov	x22, x28
1006fd224:     	mov	x28, x12
1006fd228:     	mov	x27, x11
1006fd22c:     	mov	x26, x25
1006fd230:     	mov	x25, x24
1006fd234:     	mov	x24, x9
1006fd238:     	mov	x0, x19
1006fd23c:     	mov	x1, x20
1006fd240:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006fd244:     	str	x23, [x0, #0x10]
1006fd248:     	ldr	x8, [x23]
1006fd24c:     	add	x8, x8, #0x1
1006fd250:     	str	x8, [x23]
1006fd254:     	ldur	x8, [x29, #-0xd0]
1006fd258:     	cbnz	x8, 0x1006fd28c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2a4>
1006fd25c:     	b	0x1006fd2b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2cc>
1006fd260:     	mov	x22, x28
1006fd264:     	mov	x28, x12
1006fd268:     	mov	x27, x11
1006fd26c:     	mov	x26, x25
1006fd270:     	mov	x25, x24
1006fd274:     	mov	x24, x9
1006fd278:     	mov	x0, x19
1006fd27c:     	mov	x1, x20
1006fd280:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006fd284:     	ldur	x8, [x29, #-0xd0]
1006fd288:     	cbz	x8, 0x1006fd2b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2cc>
1006fd28c:     	ldr	x9, [x8]
1006fd290:     	subs	x9, x9, #0x1
1006fd294:     	str	x9, [x8]
1006fd298:     	b.ne	0x1006fd2b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2cc>
1006fd29c:     	ldr	x9, [x8, #0x8]
1006fd2a0:     	ldr	x9, [x9, #0x30]
1006fd2a4:     	mov	x20, x0
1006fd2a8:     	mov	x0, x8
1006fd2ac:     	blr	x9
1006fd2b0:     	mov	x0, x20
1006fd2b4:     	stur	x0, [x29, #-0xd0]
1006fd2b8:     	mov	x9, x24
1006fd2bc:     	mov	x24, x25
1006fd2c0:     	mov	x25, x26
1006fd2c4:     	mov	x11, x27
1006fd2c8:     	mov	x12, x28
1006fd2cc:     	mov	x28, x22
1006fd2d0:     	mov	x22, x28
1006fd2d4:     	stp	x25, x28, [sp, #0x30]
1006fd2d8:     	mov	x26, x25
1006fd2dc:     	mov	x27, x11
1006fd2e0:     	stp	x12, x11, [sp, #0x20]
1006fd2e4:     	mov	x28, x12
1006fd2e8:     	mov	x25, x24
1006fd2ec:     	stp	x9, x24, [sp, #0x10]
1006fd2f0:     	mov	x24, x9
1006fd2f4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006fd2f8:     	add	x1, x1, #0xbd2
1006fd2fc:     	ldp	x23, x8, [sp, #0x80]
1006fd300:     	stp	x23, x8, [sp]
1006fd304:     	mov	x0, x19
1006fd308:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006fd30c:     	adrp	x20, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fd310:     	ldr	x0, [x20, #0x8d0]
1006fd314:     	cmp	x19, x0
1006fd318:     	b.ne	0x1006fd33c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x354>
1006fd31c:     	ldr	x8, [x0]
1006fd320:     	subs	x8, x8, #0x1
1006fd324:     	str	x8, [x0]
1006fd328:     	b.ne	0x1006fd338 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x350>
1006fd32c:     	ldr	x8, [x0, #0x8]
1006fd330:     	ldr	x8, [x8, #0x30]
1006fd334:     	blr	x8
1006fd338:     	str	xzr, [x20, #0x8d0]
1006fd33c:     	ldr	x8, [x21, #0x38]
1006fd340:     	ldr	x9, [x8, #0x8]
1006fd344:     	ldp	x20, x9, [x9, #0x28]
1006fd348:     	str	x9, [x8, #0x8]
1006fd34c:     	mov	w8, #-0x1               ; =-1
1006fd350:     	str	w8, [x20, #0x40]
1006fd354:     	ldr	x0, [x20, #0x10]
1006fd358:     	cbz	x0, 0x1006fd370 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x388>
1006fd35c:     	str	xzr, [x20, #0x10]
1006fd360:     	ldr	x8, [x0]
1006fd364:     	subs	x8, x8, #0x1
1006fd368:     	str	x8, [x0]
1006fd36c:     	b.eq	0x1006fd5b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x5c8>
1006fd370:     	ldr	x8, [x20]
1006fd374:     	subs	x8, x8, #0x1
1006fd378:     	str	x8, [x20]
1006fd37c:     	b.ne	0x1006fd390 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x3a8>
1006fd380:     	ldr	x8, [x20, #0x8]
1006fd384:     	ldr	x8, [x8, #0x30]
1006fd388:     	mov	x0, x20
1006fd38c:     	blr	x8
1006fd390:     	str	xzr, [x20, #0x88]
1006fd394:     	ldur	q0, [x29, #-0xe0]
1006fd398:     	str	q0, [sp, #0x90]
1006fd39c:     	ldur	x8, [x29, #-0xd0]
1006fd3a0:     	str	x8, [sp, #0xa0]
1006fd3a4:     	stp	xzr, xzr, [x29, #-0xe0]
1006fd3a8:     	stur	xzr, [x29, #-0xd0]
1006fd3ac:     	cbz	x24, 0x1006fd3d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x3e8>
1006fd3b0:     	ldr	x8, [x24]
1006fd3b4:     	subs	x8, x8, #0x1
1006fd3b8:     	str	x8, [x24]
1006fd3bc:     	b.ne	0x1006fd3d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x3e8>
1006fd3c0:     	ldr	x8, [x24, #0x8]
1006fd3c4:     	ldr	x8, [x8, #0x30]
1006fd3c8:     	mov	x0, x24
1006fd3cc:     	blr	x8
1006fd3d0:     	cbz	x25, 0x1006fd3f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x40c>
1006fd3d4:     	ldr	x8, [x25]
1006fd3d8:     	subs	x8, x8, #0x1
1006fd3dc:     	str	x8, [x25]
1006fd3e0:     	b.ne	0x1006fd3f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x40c>
1006fd3e4:     	ldr	x8, [x25, #0x8]
1006fd3e8:     	ldr	x8, [x8, #0x30]
1006fd3ec:     	mov	x0, x25
1006fd3f0:     	blr	x8
1006fd3f4:     	cbz	x28, 0x1006fd418 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x430>
1006fd3f8:     	ldr	x8, [x28]
1006fd3fc:     	subs	x8, x8, #0x1
1006fd400:     	str	x8, [x28]
1006fd404:     	b.ne	0x1006fd418 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x430>
1006fd408:     	ldr	x8, [x28, #0x8]
1006fd40c:     	ldr	x8, [x8, #0x30]
1006fd410:     	mov	x0, x28
1006fd414:     	blr	x8
1006fd418:     	ldr	x19, [sp, #0x88]
1006fd41c:     	cbz	x27, 0x1006fd440 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x458>
1006fd420:     	ldr	x8, [x27]
1006fd424:     	subs	x8, x8, #0x1
1006fd428:     	str	x8, [x27]
1006fd42c:     	b.ne	0x1006fd440 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x458>
1006fd430:     	ldr	x8, [x27, #0x8]
1006fd434:     	ldr	x8, [x8, #0x30]
1006fd438:     	mov	x0, x27
1006fd43c:     	blr	x8
1006fd440:     	cbz	x26, 0x1006fd464 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x47c>
1006fd444:     	ldr	x8, [x26]
1006fd448:     	subs	x8, x8, #0x1
1006fd44c:     	str	x8, [x26]
1006fd450:     	b.ne	0x1006fd464 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x47c>
1006fd454:     	ldr	x8, [x26, #0x8]
1006fd458:     	ldr	x8, [x8, #0x30]
1006fd45c:     	mov	x0, x26
1006fd460:     	blr	x8
1006fd464:     	cbz	x22, 0x1006fd488 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x4a0>
1006fd468:     	ldr	x8, [x22]
1006fd46c:     	subs	x8, x8, #0x1
1006fd470:     	str	x8, [x22]
1006fd474:     	b.ne	0x1006fd488 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x4a0>
1006fd478:     	ldr	x8, [x22, #0x8]
1006fd47c:     	ldr	x8, [x8, #0x30]
1006fd480:     	mov	x0, x22
1006fd484:     	blr	x8
1006fd488:     	ldr	q0, [sp, #0x90]
1006fd48c:     	stur	q0, [x29, #-0xe0]
1006fd490:     	ldr	x8, [sp, #0xa0]
1006fd494:     	stur	x8, [x29, #-0xd0]
1006fd498:     	ldr	x8, [x23]
1006fd49c:     	subs	x8, x8, #0x1
1006fd4a0:     	str	x8, [x23]
1006fd4a4:     	b.eq	0x1006fd57c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x594>
1006fd4a8:     	ldr	x8, [x19]
1006fd4ac:     	subs	x8, x8, #0x1
1006fd4b0:     	str	x8, [x19]
1006fd4b4:     	b.eq	0x1006fd59c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x5b4>
1006fd4b8:     	ldur	x8, [x29, #-0xd0]
1006fd4bc:     	ldp	x0, x20, [x21, #0x60]
1006fd4c0:     	ldr	x28, [x21, #0x70]
1006fd4c4:     	ldur	q0, [x29, #-0xe0]
1006fd4c8:     	str	q0, [x21, #0x60]
1006fd4cc:     	str	x8, [x21, #0x70]
1006fd4d0:     	cbz	x0, 0x1006fd4f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x508>
1006fd4d4:     	ldr	x8, [x0]
1006fd4d8:     	subs	x8, x8, #0x1
1006fd4dc:     	str	x8, [x0]
1006fd4e0:     	b.ne	0x1006fd4f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x508>
1006fd4e4:     	ldr	x8, [x0, #0x8]
1006fd4e8:     	ldr	x8, [x8, #0x30]
1006fd4ec:     	blr	x8
1006fd4f0:     	cbz	x20, 0x1006fd514 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x52c>
1006fd4f4:     	ldr	x8, [x20]
1006fd4f8:     	subs	x8, x8, #0x1
1006fd4fc:     	str	x8, [x20]
1006fd500:     	b.ne	0x1006fd514 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x52c>
1006fd504:     	ldr	x8, [x20, #0x8]
1006fd508:     	ldr	x8, [x8, #0x30]
1006fd50c:     	mov	x0, x20
1006fd510:     	blr	x8
1006fd514:     	mov	x0, #0x0                ; =0
1006fd518:     	cbz	x28, 0x1006fd544 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x55c>
1006fd51c:     	ldr	x8, [x28]
1006fd520:     	subs	x8, x8, #0x1
1006fd524:     	str	x8, [x28]
1006fd528:     	b.ne	0x1006fd544 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x55c>
1006fd52c:     	ldr	x8, [x28, #0x8]
1006fd530:     	ldr	x8, [x8, #0x30]
1006fd534:     	mov	x19, x0
1006fd538:     	mov	x0, x28
1006fd53c:     	blr	x8
1006fd540:     	mov	x0, x19
1006fd544:     	ldur	x8, [x29, #-0x60]
1006fd548:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006fd54c:     	ldr	x9, [x9, #0x10]
1006fd550:     	ldr	x9, [x9]
1006fd554:     	cmp	x9, x8
1006fd558:     	b.ne	0x1006fe8b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x18cc>
1006fd55c:     	add	sp, sp, #0x240
1006fd560:     	ldp	x29, x30, [sp, #0x50]
1006fd564:     	ldp	x20, x19, [sp, #0x40]
1006fd568:     	ldp	x22, x21, [sp, #0x30]
1006fd56c:     	ldp	x24, x23, [sp, #0x20]
1006fd570:     	ldp	x26, x25, [sp, #0x10]
1006fd574:     	ldp	x28, x27, [sp], #0x60
1006fd578:     	ret
1006fd57c:     	ldr	x8, [x23, #0x8]
1006fd580:     	ldr	x8, [x8, #0x30]
1006fd584:     	mov	x0, x23
1006fd588:     	blr	x8
1006fd58c:     	ldr	x8, [x19]
1006fd590:     	subs	x8, x8, #0x1
1006fd594:     	str	x8, [x19]
1006fd598:     	b.ne	0x1006fd4b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x4d0>
1006fd59c:     	ldr	x8, [x19, #0x8]
1006fd5a0:     	ldr	x8, [x8, #0x30]
1006fd5a4:     	mov	x0, x19
1006fd5a8:     	blr	x8
1006fd5ac:     	b	0x1006fd4b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x4d0>
1006fd5b0:     	ldr	x8, [x0, #0x8]
1006fd5b4:     	ldr	x8, [x8, #0x30]
1006fd5b8:     	blr	x8
1006fd5bc:     	ldr	x8, [x20]
1006fd5c0:     	subs	x8, x8, #0x1
1006fd5c4:     	str	x8, [x20]
1006fd5c8:     	b.ne	0x1006fd390 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x3a8>
1006fd5cc:     	b	0x1006fd380 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x398>
1006fd5d0:     	ldr	x9, [x8, #0x70]
1006fd5d4:     	cbz	x9, 0x1006fd5f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x60c>
1006fd5d8:     	ldr	x9, [x9]
1006fd5dc:     	cbz	x9, 0x1006fd5f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x60c>
1006fd5e0:     	mov	x0, x20
1006fd5e4:     	blr	x9
1006fd5e8:     	cmp	x0, #0x0
1006fd5ec:     	b.gt	0x1006fd614 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x62c>
1006fd5f0:     	b	0x1006fd7b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x7cc>
1006fd5f4:     	ldr	x8, [x8, #0x68]
1006fd5f8:     	cbz	x8, 0x1006fd614 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x62c>
1006fd5fc:     	ldr	x8, [x8]
1006fd600:     	cbz	x8, 0x1006fd614 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x62c>
1006fd604:     	mov	x0, x20
1006fd608:     	blr	x8
1006fd60c:     	cmp	x0, #0x0
1006fd610:     	b.le	0x1006fd7b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x7cc>
1006fd614:     	mov	w23, #0x0               ; =0
1006fd618:     	ldr	x8, [x20]
1006fd61c:     	subs	x8, x8, #0x1
1006fd620:     	str	x8, [x20]
1006fd624:     	b.eq	0x1006fd6dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x6f4>
1006fd628:     	tbz	w23, #0x0, 0x1006fd6f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x708>
1006fd62c:     	ldr	x2, [x25, #0xa68]
1006fd630:     	mov	x0, x21
1006fd634:     	mov	x1, x28
1006fd638:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006fd63c:     	cbz	x0, 0x1006fd878 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x890>
1006fd640:     	mov	x23, x0
1006fd644:     	bl	0x1006f5144 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$PREFIX>
1006fd648:     	cbz	x0, 0x1006fdfc0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xfd8>
1006fd64c:     	mov	x2, x0
1006fd650:     	mov	w8, #0x66               ; =102
1006fd654:     	str	w8, [x19, #0x28]
1006fd658:     	mov	x0, x21
1006fd65c:     	mov	x1, x23
1006fd660:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006fd664:     	mov	x20, x0
1006fd668:     	ldr	x8, [x23]
1006fd66c:     	subs	x8, x8, #0x1
1006fd670:     	str	x8, [x23]
1006fd674:     	b.ne	0x1006fd688 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x6a0>
1006fd678:     	ldr	x8, [x23, #0x8]
1006fd67c:     	ldr	x8, [x8, #0x30]
1006fd680:     	mov	x0, x23
1006fd684:     	blr	x8
1006fd688:     	cbz	x20, 0x1006fd878 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x890>
1006fd68c:     	cmp	x20, x24
1006fd690:     	b.eq	0x1006fd848 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x860>
1006fd694:     	mov	w23, #0x0               ; =0
1006fd698:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006fd69c:     	ldr	x8, [x8, #0x380]
1006fd6a0:     	cmp	x20, x8
1006fd6a4:     	b.eq	0x1006fd84c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x864>
1006fd6a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006fd6ac:     	ldr	x8, [x8, #0x388]
1006fd6b0:     	cmp	x20, x8
1006fd6b4:     	b.eq	0x1006fd84c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x864>
1006fd6b8:     	ldr	x8, [x20, #0x8]
1006fd6bc:     	ldr	x9, [x8, #0x60]
1006fd6c0:     	cbz	x9, 0x1006fd80c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x824>
1006fd6c4:     	ldr	x9, [x9, #0x48]
1006fd6c8:     	cbz	x9, 0x1006fd80c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x824>
1006fd6cc:     	mov	x0, x20
1006fd6d0:     	blr	x9
1006fd6d4:     	sxtw	x0, w0
1006fd6d8:     	b	0x1006fd840 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x858>
1006fd6dc:     	ldr	x8, [x20, #0x8]
1006fd6e0:     	ldr	x8, [x8, #0x30]
1006fd6e4:     	mov	x0, x20
1006fd6e8:     	blr	x8
1006fd6ec:     	tbnz	w23, #0x0, 0x1006fd62c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x644>
1006fd6f0:     	mov	w8, #0x65               ; =101
1006fd6f4:     	str	w8, [x19, #0x28]
1006fd6f8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fd6fc:     	ldr	x2, [x8, #0xba8]
1006fd700:     	mov	x0, x21
1006fd704:     	ldr	x23, [sp, #0x80]
1006fd708:     	mov	x1, x23
1006fd70c:     	mov	x3, x28
1006fd710:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006fd714:     	cbz	x0, 0x1006fd77c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x794>
1006fd718:     	mov	x20, x0
1006fd71c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006fd720:     	add	x8, x8, #0xf78
1006fd724:     	ldr	x2, [x8, #0x1d0]
1006fd728:     	mov	x0, x21
1006fd72c:     	mov	x1, x20
1006fd730:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006fd734:     	ldr	x8, [x20]
1006fd738:     	subs	x8, x8, #0x1
1006fd73c:     	str	x8, [x20]
1006fd740:     	b.ne	0x1006fd75c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x774>
1006fd744:     	ldr	x8, [x20, #0x8]
1006fd748:     	ldr	x8, [x8, #0x30]
1006fd74c:     	mov	x22, x0
1006fd750:     	mov	x0, x20
1006fd754:     	blr	x8
1006fd758:     	mov	x0, x22
1006fd75c:     	cbz	x0, 0x1006fd77c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x794>
1006fd760:     	mov	x27, x0
1006fd764:     	mov	x22, #0x0               ; =0
1006fd768:     	mov	x25, #0x0               ; =0
1006fd76c:     	mov	x26, #0x0               ; =0
1006fd770:     	stp	xzr, xzr, [sp, #0x70]
1006fd774:     	mov	x24, #0x0               ; =0
1006fd778:     	b	0x1006fd8e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x8f8>
1006fd77c:     	mov	x28, #0x0               ; =0
1006fd780:     	mov	x25, #0x0               ; =0
1006fd784:     	mov	x11, #0x0               ; =0
1006fd788:     	mov	x12, #0x0               ; =0
1006fd78c:     	mov	x24, #0x0               ; =0
1006fd790:     	mov	x9, #0x0                ; =0
1006fd794:     	ldr	q0, [x21, #0x60]
1006fd798:     	stur	q0, [x29, #-0xe0]
1006fd79c:     	ldr	x8, [x21, #0x70]
1006fd7a0:     	stur	x8, [x29, #-0xd0]
1006fd7a4:     	stp	xzr, xzr, [x21, #0x68]
1006fd7a8:     	str	xzr, [x21, #0x60]
1006fd7ac:     	mov	w20, #0x65              ; =101
1006fd7b0:     	b	0x1006fd20c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x224>
1006fd7b4:     	cbz	x0, 0x1006fd618 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x630>
1006fd7b8:     	ldr	q0, [x21, #0x60]
1006fd7bc:     	stur	q0, [x29, #-0xe0]
1006fd7c0:     	ldr	x8, [x21, #0x70]
1006fd7c4:     	stur	x8, [x29, #-0xd0]
1006fd7c8:     	stp	xzr, xzr, [x21, #0x68]
1006fd7cc:     	str	xzr, [x21, #0x60]
1006fd7d0:     	ldr	x8, [x20]
1006fd7d4:     	subs	x8, x8, #0x1
1006fd7d8:     	str	x8, [x20]
1006fd7dc:     	b.ne	0x1006fd7f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x808>
1006fd7e0:     	ldr	x8, [x20, #0x8]
1006fd7e4:     	ldr	x8, [x8, #0x30]
1006fd7e8:     	mov	x0, x20
1006fd7ec:     	blr	x8
1006fd7f0:     	mov	x28, #0x0               ; =0
1006fd7f4:     	mov	x25, #0x0               ; =0
1006fd7f8:     	mov	x11, #0x0               ; =0
1006fd7fc:     	mov	x12, #0x0               ; =0
1006fd800:     	mov	x24, #0x0               ; =0
1006fd804:     	mov	x9, #0x0                ; =0
1006fd808:     	b	0x1006fd208 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x220>
1006fd80c:     	ldr	x9, [x8, #0x70]
1006fd810:     	cbz	x9, 0x1006fd828 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x840>
1006fd814:     	ldr	x9, [x9]
1006fd818:     	cbz	x9, 0x1006fd828 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x840>
1006fd81c:     	mov	x0, x20
1006fd820:     	blr	x9
1006fd824:     	b	0x1006fd840 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x858>
1006fd828:     	ldr	x8, [x8, #0x68]
1006fd82c:     	cbz	x8, 0x1006fd848 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x860>
1006fd830:     	ldr	x8, [x8]
1006fd834:     	cbz	x8, 0x1006fd848 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x860>
1006fd838:     	mov	x0, x20
1006fd83c:     	blr	x8
1006fd840:     	cmp	x0, #0x0
1006fd844:     	b.le	0x1006fdbbc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xbd4>
1006fd848:     	mov	w23, #0x1               ; =1
1006fd84c:     	ldr	x8, [x20]
1006fd850:     	subs	x8, x8, #0x1
1006fd854:     	str	x8, [x20]
1006fd858:     	b.ne	0x1006fd86c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x884>
1006fd85c:     	ldr	x8, [x20, #0x8]
1006fd860:     	ldr	x8, [x8, #0x30]
1006fd864:     	mov	x0, x20
1006fd868:     	blr	x8
1006fd86c:     	cbz	w23, 0x1006fd8b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x8c8>
1006fd870:     	cmn	w23, #0x1
1006fd874:     	b.ne	0x1006fda6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xa84>
1006fd878:     	mov	x28, #0x0               ; =0
1006fd87c:     	mov	x25, #0x0               ; =0
1006fd880:     	mov	x11, #0x0               ; =0
1006fd884:     	mov	x12, #0x0               ; =0
1006fd888:     	mov	x24, #0x0               ; =0
1006fd88c:     	mov	x9, #0x0                ; =0
1006fd890:     	ldr	q0, [x21, #0x60]
1006fd894:     	stur	q0, [x29, #-0xe0]
1006fd898:     	ldr	x8, [x21, #0x70]
1006fd89c:     	stur	x8, [x29, #-0xd0]
1006fd8a0:     	stp	xzr, xzr, [x21, #0x68]
1006fd8a4:     	str	xzr, [x21, #0x60]
1006fd8a8:     	mov	w20, #0x66              ; =102
1006fd8ac:     	b	0x1006fd20c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x224>
1006fd8b0:     	mov	x22, #0x0               ; =0
1006fd8b4:     	mov	x25, #0x0               ; =0
1006fd8b8:     	mov	x26, #0x0               ; =0
1006fd8bc:     	stp	xzr, xzr, [sp, #0x70]
1006fd8c0:     	mov	x24, #0x0               ; =0
1006fd8c4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006fd8c8:     	ldr	x9, [x9, #0x388]
1006fd8cc:     	ldr	x8, [x9]
1006fd8d0:     	add	x8, x8, #0x1
1006fd8d4:     	mov	x27, x9
1006fd8d8:     	str	x8, [x9]
1006fd8dc:     	ldr	x23, [sp, #0x80]
1006fd8e0:     	ldr	x8, [x21, #0x38]
1006fd8e4:     	ldr	x9, [x8, #0x8]
1006fd8e8:     	ldp	x20, x9, [x9, #0x28]
1006fd8ec:     	str	x9, [x8, #0x8]
1006fd8f0:     	mov	w8, #-0x1               ; =-1
1006fd8f4:     	str	w8, [x20, #0x40]
1006fd8f8:     	ldr	x0, [x20, #0x10]
1006fd8fc:     	cbz	x0, 0x1006fd920 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x938>
1006fd900:     	str	xzr, [x20, #0x10]
1006fd904:     	ldr	x8, [x0]
1006fd908:     	subs	x8, x8, #0x1
1006fd90c:     	str	x8, [x0]
1006fd910:     	b.ne	0x1006fd920 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x938>
1006fd914:     	ldr	x8, [x0, #0x8]
1006fd918:     	ldr	x8, [x8, #0x30]
1006fd91c:     	blr	x8
1006fd920:     	ldr	x8, [x20]
1006fd924:     	subs	x8, x8, #0x1
1006fd928:     	str	x8, [x20]
1006fd92c:     	b.ne	0x1006fd940 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x958>
1006fd930:     	ldr	x8, [x20, #0x8]
1006fd934:     	ldr	x8, [x8, #0x30]
1006fd938:     	mov	x0, x20
1006fd93c:     	blr	x8
1006fd940:     	str	xzr, [x20, #0x88]
1006fd944:     	ldr	x0, [sp, #0x78]
1006fd948:     	cbz	x0, 0x1006fd968 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x980>
1006fd94c:     	ldr	x8, [x0]
1006fd950:     	subs	x8, x8, #0x1
1006fd954:     	str	x8, [x0]
1006fd958:     	b.ne	0x1006fd968 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x980>
1006fd95c:     	ldr	x8, [x0, #0x8]
1006fd960:     	ldr	x8, [x8, #0x30]
1006fd964:     	blr	x8
1006fd968:     	cbz	x24, 0x1006fd98c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x9a4>
1006fd96c:     	ldr	x8, [x24]
1006fd970:     	subs	x8, x8, #0x1
1006fd974:     	str	x8, [x24]
1006fd978:     	b.ne	0x1006fd98c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x9a4>
1006fd97c:     	ldr	x8, [x24, #0x8]
1006fd980:     	ldr	x8, [x8, #0x30]
1006fd984:     	mov	x0, x24
1006fd988:     	blr	x8
1006fd98c:     	ldr	x0, [sp, #0x70]
1006fd990:     	cbz	x0, 0x1006fd9b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x9c8>
1006fd994:     	ldr	x8, [x0]
1006fd998:     	subs	x8, x8, #0x1
1006fd99c:     	str	x8, [x0]
1006fd9a0:     	b.ne	0x1006fd9b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x9c8>
1006fd9a4:     	ldr	x8, [x0, #0x8]
1006fd9a8:     	ldr	x8, [x8, #0x30]
1006fd9ac:     	blr	x8
1006fd9b0:     	cbz	x26, 0x1006fd9d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x9ec>
1006fd9b4:     	ldr	x8, [x26]
1006fd9b8:     	subs	x8, x8, #0x1
1006fd9bc:     	str	x8, [x26]
1006fd9c0:     	b.ne	0x1006fd9d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x9ec>
1006fd9c4:     	ldr	x8, [x26, #0x8]
1006fd9c8:     	ldr	x8, [x8, #0x30]
1006fd9cc:     	mov	x0, x26
1006fd9d0:     	blr	x8
1006fd9d4:     	cbz	x25, 0x1006fd9f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xa10>
1006fd9d8:     	ldr	x8, [x25]
1006fd9dc:     	subs	x8, x8, #0x1
1006fd9e0:     	str	x8, [x25]
1006fd9e4:     	b.ne	0x1006fd9f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xa10>
1006fd9e8:     	ldr	x8, [x25, #0x8]
1006fd9ec:     	ldr	x8, [x8, #0x30]
1006fd9f0:     	mov	x0, x25
1006fd9f4:     	blr	x8
1006fd9f8:     	cbz	x22, 0x1006fda1c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xa34>
1006fd9fc:     	ldr	x8, [x22]
1006fda00:     	subs	x8, x8, #0x1
1006fda04:     	str	x8, [x22]
1006fda08:     	b.ne	0x1006fda1c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xa34>
1006fda0c:     	ldr	x8, [x22, #0x8]
1006fda10:     	ldr	x8, [x8, #0x30]
1006fda14:     	mov	x0, x22
1006fda18:     	blr	x8
1006fda1c:     	ldr	x8, [x23]
1006fda20:     	subs	x8, x8, #0x1
1006fda24:     	str	x8, [x23]
1006fda28:     	b.eq	0x1006fda44 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xa5c>
1006fda2c:     	ldr	x8, [x28]
1006fda30:     	subs	x8, x8, #0x1
1006fda34:     	str	x8, [x28]
1006fda38:     	mov	x0, x27
1006fda3c:     	b.ne	0x1006fd544 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x55c>
1006fda40:     	b	0x1006fd52c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x544>
1006fda44:     	ldr	x8, [x23, #0x8]
1006fda48:     	ldr	x8, [x8, #0x30]
1006fda4c:     	mov	x0, x23
1006fda50:     	blr	x8
1006fda54:     	ldr	x8, [x28]
1006fda58:     	subs	x8, x8, #0x1
1006fda5c:     	str	x8, [x28]
1006fda60:     	mov	x0, x27
1006fda64:     	b.ne	0x1006fd544 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x55c>
1006fda68:     	b	0x1006fd52c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x544>
1006fda6c:     	mov	w8, #0x68               ; =104
1006fda70:     	str	w8, [x19, #0x28]
1006fda74:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fda78:     	ldr	x2, [x8, #0x900]
1006fda7c:     	mov	x0, x21
1006fda80:     	ldr	x23, [sp, #0x80]
1006fda84:     	mov	x1, x23
1006fda88:     	mov	x3, x28
1006fda8c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006fda90:     	cbz	x0, 0x1006fdb84 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xb9c>
1006fda94:     	str	x0, [sp, #0x78]
1006fda98:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
1006fda9c:     	cbz	x0, 0x1006fe580 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1598>
1006fdaa0:     	mov	x1, x0
1006fdaa4:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006fdaa8:     	ldr	x22, [x22, #0x388]
1006fdaac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006fdab0:     	ldr	x8, [x8, #0x380]
1006fdab4:     	ldr	x9, [sp, #0x78]
1006fdab8:     	cmp	x9, x22
1006fdabc:     	csel	x8, x8, x24, eq
1006fdac0:     	adrp	x9, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fdac4:     	add	x9, x9, #0xa08
1006fdac8:     	ldr	x10, [x9]
1006fdacc:     	ldr	x9, [x9, #0x1a8]
1006fdad0:     	mov	w11, #0x69              ; =105
1006fdad4:     	str	w11, [x19, #0x28]
1006fdad8:     	stp	x8, x10, [x29, #-0x80]
1006fdadc:     	stur	x9, [x29, #-0x70]
1006fdae0:     	sub	x2, x29, #0x80
1006fdae4:     	mov	x0, x21
1006fdae8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006fdaec:     	cbz	x0, 0x1006fdbd4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xbec>
1006fdaf0:     	ldr	x8, [x0]
1006fdaf4:     	subs	x8, x8, #0x1
1006fdaf8:     	str	x8, [x0]
1006fdafc:     	b.ne	0x1006fdb0c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xb24>
1006fdb00:     	ldr	x8, [x0, #0x8]
1006fdb04:     	ldr	x8, [x8, #0x30]
1006fdb08:     	blr	x8
1006fdb0c:     	mov	x0, x21
1006fdb10:     	ldr	x1, [sp, #0x78]
1006fdb14:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
1006fdb18:     	cbz	x0, 0x1006fdc0c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xc24>
1006fdb1c:     	mov	x20, x0
1006fdb20:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006fdb24:     	cmn	w0, #0x1
1006fdb28:     	b.eq	0x1006fdc3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xc54>
1006fdb2c:     	ldr	x8, [x20]
1006fdb30:     	subs	x8, x8, #0x1
1006fdb34:     	str	x8, [x20]
1006fdb38:     	b.ne	0x1006fdb58 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xb70>
1006fdb3c:     	ldr	x8, [x20, #0x8]
1006fdb40:     	ldr	x8, [x8, #0x30]
1006fdb44:     	mov	x23, x0
1006fdb48:     	mov	x0, x20
1006fdb4c:     	blr	x8
1006fdb50:     	mov	x0, x23
1006fdb54:     	ldr	x23, [sp, #0x80]
1006fdb58:     	cbz	w0, 0x1006fdc94 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xcac>
1006fdb5c:     	mov	x22, #0x0               ; =0
1006fdb60:     	mov	x25, #0x0               ; =0
1006fdb64:     	mov	x26, #0x0               ; =0
1006fdb68:     	str	xzr, [sp, #0x70]
1006fdb6c:     	mov	x24, #0x0               ; =0
1006fdb70:     	ldr	x27, [sp, #0x78]
1006fdb74:     	ldr	x8, [x27]
1006fdb78:     	add	x8, x8, #0x1
1006fdb7c:     	str	x8, [x27]
1006fdb80:     	b	0x1006fd8e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x8f8>
1006fdb84:     	mov	x28, #0x0               ; =0
1006fdb88:     	mov	x25, #0x0               ; =0
1006fdb8c:     	mov	x11, #0x0               ; =0
1006fdb90:     	mov	x12, #0x0               ; =0
1006fdb94:     	mov	x24, #0x0               ; =0
1006fdb98:     	mov	x9, #0x0                ; =0
1006fdb9c:     	ldr	q0, [x21, #0x60]
1006fdba0:     	stur	q0, [x29, #-0xe0]
1006fdba4:     	ldr	x8, [x21, #0x70]
1006fdba8:     	stur	x8, [x29, #-0xd0]
1006fdbac:     	stp	xzr, xzr, [x21, #0x68]
1006fdbb0:     	str	xzr, [x21, #0x60]
1006fdbb4:     	mov	w20, #0x68              ; =104
1006fdbb8:     	b	0x1006fd20c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x224>
1006fdbbc:     	csetm	w23, ne
1006fdbc0:     	ldr	x8, [x20]
1006fdbc4:     	subs	x8, x8, #0x1
1006fdbc8:     	str	x8, [x20]
1006fdbcc:     	b.ne	0x1006fd86c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x884>
1006fdbd0:     	b	0x1006fd85c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x874>
1006fdbd4:     	mov	x28, #0x0               ; =0
1006fdbd8:     	mov	x25, #0x0               ; =0
1006fdbdc:     	mov	x11, #0x0               ; =0
1006fdbe0:     	mov	x12, #0x0               ; =0
1006fdbe4:     	mov	x24, #0x0               ; =0
1006fdbe8:     	ldr	q0, [x21, #0x60]
1006fdbec:     	stur	q0, [x29, #-0xe0]
1006fdbf0:     	ldr	x8, [x21, #0x70]
1006fdbf4:     	stur	x8, [x29, #-0xd0]
1006fdbf8:     	stp	xzr, xzr, [x21, #0x68]
1006fdbfc:     	str	xzr, [x21, #0x60]
1006fdc00:     	mov	w20, #0x69              ; =105
1006fdc04:     	ldr	x9, [sp, #0x78]
1006fdc08:     	b	0x1006fd20c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x224>
1006fdc0c:     	mov	x28, #0x0               ; =0
1006fdc10:     	mov	x25, #0x0               ; =0
1006fdc14:     	mov	x11, #0x0               ; =0
1006fdc18:     	mov	x12, #0x0               ; =0
1006fdc1c:     	mov	x24, #0x0               ; =0
1006fdc20:     	ldr	q0, [x21, #0x60]
1006fdc24:     	stur	q0, [x29, #-0xe0]
1006fdc28:     	ldr	x8, [x21, #0x70]
1006fdc2c:     	stur	x8, [x29, #-0xd0]
1006fdc30:     	stp	xzr, xzr, [x21, #0x68]
1006fdc34:     	str	xzr, [x21, #0x60]
1006fdc38:     	b	0x1006fdc88 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xca0>
1006fdc3c:     	ldr	q0, [x21, #0x60]
1006fdc40:     	stur	q0, [x29, #-0xe0]
1006fdc44:     	ldr	x8, [x21, #0x70]
1006fdc48:     	stur	x8, [x29, #-0xd0]
1006fdc4c:     	stp	xzr, xzr, [x21, #0x68]
1006fdc50:     	str	xzr, [x21, #0x60]
1006fdc54:     	ldr	x8, [x20]
1006fdc58:     	subs	x8, x8, #0x1
1006fdc5c:     	str	x8, [x20]
1006fdc60:     	b.ne	0x1006fdc74 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xc8c>
1006fdc64:     	ldr	x8, [x20, #0x8]
1006fdc68:     	ldr	x8, [x8, #0x30]
1006fdc6c:     	mov	x0, x20
1006fdc70:     	blr	x8
1006fdc74:     	mov	x28, #0x0               ; =0
1006fdc78:     	mov	x25, #0x0               ; =0
1006fdc7c:     	mov	x11, #0x0               ; =0
1006fdc80:     	mov	x12, #0x0               ; =0
1006fdc84:     	mov	x24, #0x0               ; =0
1006fdc88:     	mov	w20, #0x6b              ; =107
1006fdc8c:     	ldr	x9, [sp, #0x78]
1006fdc90:     	b	0x1006fd20c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x224>
1006fdc94:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fdc98:     	ldr	x2, [x8, #0x948]
1006fdc9c:     	mov	x0, x21
1006fdca0:     	mov	x1, x23
1006fdca4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006fdca8:     	cbz	x0, 0x1006fde0c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xe24>
1006fdcac:     	mov	x23, x0
1006fdcb0:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006fdcb4:     	add	x28, x28, #0xf78
1006fdcb8:     	ldr	x2, [x28, #0xb0]
1006fdcbc:     	mov	x0, x21
1006fdcc0:     	mov	x1, x23
1006fdcc4:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006fdcc8:     	cbz	x0, 0x1006fde4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xe64>
1006fdccc:     	mov	x20, x0
1006fdcd0:     	mov	w8, #0x6d               ; =109
1006fdcd4:     	str	w8, [x19, #0x28]
1006fdcd8:     	mov	x0, x21
1006fdcdc:     	mov	x1, x20
1006fdce0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006fdce4:     	mov	x27, x0
1006fdce8:     	ldr	x8, [x20]
1006fdcec:     	subs	x8, x8, #0x1
1006fdcf0:     	str	x8, [x20]
1006fdcf4:     	b.ne	0x1006fdd08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xd20>
1006fdcf8:     	ldr	x8, [x20, #0x8]
1006fdcfc:     	ldr	x8, [x8, #0x30]
1006fdd00:     	mov	x0, x20
1006fdd04:     	blr	x8
1006fdd08:     	cbz	x27, 0x1006fde50 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xe68>
1006fdd0c:     	ldr	x2, [x28, #0xb8]
1006fdd10:     	mov	x0, x21
1006fdd14:     	mov	x1, x23
1006fdd18:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006fdd1c:     	str	x0, [sp, #0x68]
1006fdd20:     	cbz	x0, 0x1006fde50 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xe68>
1006fdd24:     	mov	x0, x21
1006fdd28:     	ldr	x1, [sp, #0x78]
1006fdd2c:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
1006fdd30:     	stp	x23, x27, [sp, #0x58]
1006fdd34:     	cbz	x0, 0x1006fdf90 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xfa8>
1006fdd38:     	mov	x20, x0
1006fdd3c:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006fdd40:     	cmn	w0, #0x1
1006fdd44:     	b.eq	0x1006fe014 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x102c>
1006fdd48:     	mov	x24, x0
1006fdd4c:     	ldr	x8, [x20]
1006fdd50:     	subs	x8, x8, #0x1
1006fdd54:     	str	x8, [x20]
1006fdd58:     	b.ne	0x1006fdd6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xd84>
1006fdd5c:     	ldr	x8, [x20, #0x8]
1006fdd60:     	ldr	x8, [x8, #0x30]
1006fdd64:     	mov	x0, x20
1006fdd68:     	blr	x8
1006fdd6c:     	cbz	w24, 0x1006fe2b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x12c8>
1006fdd70:     	mov	x28, #0x0               ; =0
1006fdd74:     	mov	x25, #0x0               ; =0
1006fdd78:     	mov	x26, #0x0               ; =0
1006fdd7c:     	str	xzr, [sp, #0x70]
1006fdd80:     	mov	x24, #0x0               ; =0
1006fdd84:     	ldr	x27, [sp, #0x78]
1006fdd88:     	ldr	x8, [x27]
1006fdd8c:     	add	x8, x8, #0x1
1006fdd90:     	str	x8, [x27]
1006fdd94:     	mov	w8, #0x6d               ; =109
1006fdd98:     	str	w8, [x19, #0x28]
1006fdd9c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fdda0:     	ldr	x2, [x8, #0xa50]
1006fdda4:     	mov	x0, x21
1006fdda8:     	ldr	x1, [sp, #0x68]
1006fddac:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006fddb0:     	cbz	x0, 0x1006fe424 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x143c>
1006fddb4:     	ldr	x8, [x0]
1006fddb8:     	subs	x8, x8, #0x1
1006fddbc:     	str	x8, [x0]
1006fddc0:     	b.eq	0x1006fe478 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1490>
1006fddc4:     	ldr	x9, [sp, #0x58]
1006fddc8:     	ldr	x8, [x9]
1006fddcc:     	subs	x8, x8, #0x1
1006fddd0:     	str	x8, [x9]
1006fddd4:     	b.eq	0x1006fe498 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x14b0>
1006fddd8:     	ldr	x9, [sp, #0x60]
1006fdddc:     	ldr	x8, [x9]
1006fdde0:     	subs	x8, x8, #0x1
1006fdde4:     	str	x8, [x9]
1006fdde8:     	b.eq	0x1006fe4bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x14d4>
1006fddec:     	ldr	x9, [sp, #0x68]
1006fddf0:     	ldr	x8, [x9]
1006fddf4:     	subs	x8, x8, #0x1
1006fddf8:     	str	x8, [x9]
1006fddfc:     	b.eq	0x1006fe4e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x14f8>
1006fde00:     	mov	x22, x28
1006fde04:     	ldp	x23, x28, [sp, #0x80]
1006fde08:     	b	0x1006fd8e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x8f8>
1006fde0c:     	mov	x24, #0x0               ; =0
1006fde10:     	mov	x12, #0x0               ; =0
1006fde14:     	mov	x11, #0x0               ; =0
1006fde18:     	mov	x25, #0x0               ; =0
1006fde1c:     	mov	x28, #0x0               ; =0
1006fde20:     	ldr	q0, [x21, #0x60]
1006fde24:     	stur	q0, [x29, #-0xe0]
1006fde28:     	ldr	x8, [x21, #0x70]
1006fde2c:     	stur	x8, [x29, #-0xd0]
1006fde30:     	stp	xzr, xzr, [x21, #0x68]
1006fde34:     	str	xzr, [x21, #0x60]
1006fde38:     	str	x8, [sp, #0xc0]
1006fde3c:     	ldur	q0, [x29, #-0xe0]
1006fde40:     	str	q0, [sp, #0xb0]
1006fde44:     	mov	w20, #0x6d              ; =109
1006fde48:     	b	0x1006fdf44 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xf5c>
1006fde4c:     	mov	x27, #0x0               ; =0
1006fde50:     	mov	x8, x21
1006fde54:     	ldr	x9, [x8, #0x60]!
1006fde58:     	stur	x9, [x29, #-0xe0]
1006fde5c:     	mov	x24, #0x0               ; =0
1006fde60:     	mov	x12, #0x0               ; =0
1006fde64:     	mov	x11, #0x0               ; =0
1006fde68:     	mov	x25, #0x0               ; =0
1006fde6c:     	mov	x28, #0x0               ; =0
1006fde70:     	mov	x22, #0x0               ; =0
1006fde74:     	ldp	x9, x10, [x21, #0x68]
1006fde78:     	stp	x9, x10, [x29, #-0xd8]
1006fde7c:     	stp	xzr, xzr, [x8, #0x8]
1006fde80:     	str	xzr, [x8]
1006fde84:     	mov	w20, #0x6d              ; =109
1006fde88:     	ldr	x9, [sp, #0x78]
1006fde8c:     	ldur	q0, [x29, #-0xe0]
1006fde90:     	str	q0, [sp, #0xb0]
1006fde94:     	ldur	x8, [x29, #-0xd0]
1006fde98:     	str	x8, [sp, #0xc0]
1006fde9c:     	stp	xzr, xzr, [x29, #-0xd8]
1006fdea0:     	stur	xzr, [x29, #-0xe0]
1006fdea4:     	ldr	x8, [x23]
1006fdea8:     	subs	x8, x8, #0x1
1006fdeac:     	str	x8, [x23]
1006fdeb0:     	b.ne	0x1006fded8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xef0>
1006fdeb4:     	ldr	x8, [x23, #0x8]
1006fdeb8:     	ldr	x8, [x8, #0x30]
1006fdebc:     	mov	x0, x23
1006fdec0:     	mov	x23, x11
1006fdec4:     	mov	x26, x12
1006fdec8:     	blr	x8
1006fdecc:     	mov	x12, x26
1006fded0:     	mov	x11, x23
1006fded4:     	ldr	x9, [sp, #0x78]
1006fded8:     	cbz	x27, 0x1006fdf10 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xf28>
1006fdedc:     	ldr	x8, [x27]
1006fdee0:     	subs	x8, x8, #0x1
1006fdee4:     	str	x8, [x27]
1006fdee8:     	b.ne	0x1006fdf10 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xf28>
1006fdeec:     	ldr	x8, [x27, #0x8]
1006fdef0:     	ldr	x8, [x8, #0x30]
1006fdef4:     	mov	x23, x11
1006fdef8:     	mov	x26, x12
1006fdefc:     	mov	x0, x27
1006fdf00:     	blr	x8
1006fdf04:     	mov	x12, x26
1006fdf08:     	mov	x11, x23
1006fdf0c:     	ldr	x9, [sp, #0x78]
1006fdf10:     	cbz	x22, 0x1006fdf48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xf60>
1006fdf14:     	ldr	x8, [x22]
1006fdf18:     	subs	x8, x8, #0x1
1006fdf1c:     	str	x8, [x22]
1006fdf20:     	b.ne	0x1006fdf48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xf60>
1006fdf24:     	ldr	x8, [x22, #0x8]
1006fdf28:     	ldr	x8, [x8, #0x30]
1006fdf2c:     	mov	x23, x11
1006fdf30:     	mov	x26, x12
1006fdf34:     	mov	x0, x22
1006fdf38:     	blr	x8
1006fdf3c:     	mov	x12, x26
1006fdf40:     	mov	x11, x23
1006fdf44:     	ldr	x9, [sp, #0x78]
1006fdf48:     	ldr	q0, [sp, #0xb0]
1006fdf4c:     	stur	q0, [x29, #-0xe0]
1006fdf50:     	ldr	x8, [sp, #0xc0]
1006fdf54:     	stur	x8, [x29, #-0xd0]
1006fdf58:     	b	0x1006fd20c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x224>
1006fdf5c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fdf60:     	ldr	x2, [x8, #0xa28]
1006fdf64:     	sub	x1, x29, #0xe0
1006fdf68:     	mov	x0, x21
1006fdf6c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006fdf70:     	ldr	x8, [x23]
1006fdf74:     	subs	x8, x8, #0x1
1006fdf78:     	str	x8, [x23]
1006fdf7c:     	b.ne	0x1006fd7f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x808>
1006fdf80:     	ldr	x8, [x23, #0x8]
1006fdf84:     	ldr	x8, [x8, #0x30]
1006fdf88:     	mov	x0, x23
1006fdf8c:     	b	0x1006fd7ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x804>
1006fdf90:     	mov	x28, #0x0               ; =0
1006fdf94:     	mov	x25, #0x0               ; =0
1006fdf98:     	mov	x26, #0x0               ; =0
1006fdf9c:     	mov	x9, #0x0                ; =0
1006fdfa0:     	mov	x24, #0x0               ; =0
1006fdfa4:     	ldr	q0, [x21, #0x60]
1006fdfa8:     	stur	q0, [x29, #-0xe0]
1006fdfac:     	ldr	x8, [x21, #0x70]
1006fdfb0:     	stur	x8, [x29, #-0xd0]
1006fdfb4:     	stp	xzr, xzr, [x21, #0x68]
1006fdfb8:     	str	xzr, [x21, #0x60]
1006fdfbc:     	b	0x1006fe060 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1078>
1006fdfc0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fdfc4:     	ldr	x2, [x8, #0xa38]
1006fdfc8:     	sub	x1, x29, #0xe0
1006fdfcc:     	mov	x0, x21
1006fdfd0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006fdfd4:     	ldr	x8, [x23]
1006fdfd8:     	subs	x8, x8, #0x1
1006fdfdc:     	str	x8, [x23]
1006fdfe0:     	b.ne	0x1006fdff4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x100c>
1006fdfe4:     	ldr	x8, [x23, #0x8]
1006fdfe8:     	ldr	x8, [x8, #0x30]
1006fdfec:     	mov	x0, x23
1006fdff0:     	blr	x8
1006fdff4:     	mov	x28, #0x0               ; =0
1006fdff8:     	mov	x25, #0x0               ; =0
1006fdffc:     	mov	x11, #0x0               ; =0
1006fe000:     	mov	x12, #0x0               ; =0
1006fe004:     	mov	x24, #0x0               ; =0
1006fe008:     	mov	x9, #0x0                ; =0
1006fe00c:     	mov	w20, #0x66              ; =102
1006fe010:     	b	0x1006fd20c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x224>
1006fe014:     	ldr	q0, [x21, #0x60]
1006fe018:     	stur	q0, [x29, #-0xe0]
1006fe01c:     	ldr	x8, [x21, #0x70]
1006fe020:     	stur	x8, [x29, #-0xd0]
1006fe024:     	stp	xzr, xzr, [x21, #0x68]
1006fe028:     	str	xzr, [x21, #0x60]
1006fe02c:     	ldr	x8, [x20]
1006fe030:     	subs	x8, x8, #0x1
1006fe034:     	str	x8, [x20]
1006fe038:     	b.ne	0x1006fe04c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1064>
1006fe03c:     	ldr	x8, [x20, #0x8]
1006fe040:     	ldr	x8, [x8, #0x30]
1006fe044:     	mov	x0, x20
1006fe048:     	blr	x8
1006fe04c:     	mov	x28, #0x0               ; =0
1006fe050:     	mov	x25, #0x0               ; =0
1006fe054:     	mov	x26, #0x0               ; =0
1006fe058:     	mov	x9, #0x0                ; =0
1006fe05c:     	mov	x24, #0x0               ; =0
1006fe060:     	mov	w1, #0x6e               ; =110
1006fe064:     	ldur	q0, [x29, #-0xe0]
1006fe068:     	str	q0, [sp, #0xf0]
1006fe06c:     	ldur	x8, [x29, #-0xd0]
1006fe070:     	str	x8, [sp, #0x100]
1006fe074:     	stp	xzr, xzr, [x29, #-0xd8]
1006fe078:     	stur	xzr, [x29, #-0xe0]
1006fe07c:     	ldr	x27, [x21, #0x140]
1006fe080:     	cbz	x27, 0x1006fe090 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x10a8>
1006fe084:     	ldr	x8, [x27]
1006fe088:     	add	x8, x8, #0x1
1006fe08c:     	str	x8, [x27]
1006fe090:     	str	x9, [sp, #0x70]
1006fe094:     	ldr	x23, [sp, #0x100]
1006fe098:     	cbz	x23, 0x1006fe0c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x10d8>
1006fe09c:     	cbz	w1, 0x1006fe0f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x110c>
1006fe0a0:     	mov	x0, x19
1006fe0a4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006fe0a8:     	mov	x20, x0
1006fe0ac:     	str	x23, [x0, #0x10]
1006fe0b0:     	ldr	x8, [x23]
1006fe0b4:     	add	x8, x8, #0x1
1006fe0b8:     	str	x8, [x23]
1006fe0bc:     	b	0x1006fe0cc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x10e4>
1006fe0c0:     	mov	x0, x19
1006fe0c4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006fe0c8:     	mov	x20, x0
1006fe0cc:     	ldr	x0, [sp, #0x100]
1006fe0d0:     	cbz	x0, 0x1006fe0f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1108>
1006fe0d4:     	ldr	x8, [x0]
1006fe0d8:     	subs	x8, x8, #0x1
1006fe0dc:     	str	x8, [x0]
1006fe0e0:     	b.ne	0x1006fe0f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1108>
1006fe0e4:     	ldr	x8, [x0, #0x8]
1006fe0e8:     	ldr	x8, [x8, #0x30]
1006fe0ec:     	blr	x8
1006fe0f0:     	str	x20, [sp, #0x100]
1006fe0f4:     	add	x1, sp, #0xf0
1006fe0f8:     	mov	x0, x21
1006fe0fc:     	bl	0x1006f5428 <_PUBLISH_CURRENT_EXCEPTION>
1006fe100:     	ldr	x8, [x21, #0x140]
1006fe104:     	ldr	x1, [x8, #0x8]
1006fe108:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006fe10c:     	ldr	x8, [x8, #0xc0]
1006fe110:     	ldr	x2, [x8]
1006fe114:     	mov	x0, x21
1006fe118:     	bl	0x1006f5568 <_EXCEPTION_MATCH_BOOL>
1006fe11c:     	mov	x23, x0
1006fe120:     	cbz	w0, 0x1006fe1bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x11d4>
1006fe124:     	ldr	x8, [x21, #0x140]
1006fe128:     	ldr	x9, [x8, #0x8]
1006fe12c:     	ldr	x10, [x8, #0x28]
1006fe130:     	cmp	x10, #0x0
1006fe134:     	csel	x10, x22, x10, eq
1006fe138:     	mov	w11, #0x6d              ; =109
1006fe13c:     	str	w11, [x19, #0x28]
1006fe140:     	stp	x9, x8, [x29, #-0xc0]
1006fe144:     	stur	x10, [x29, #-0xb0]
1006fe148:     	sub	x2, x29, #0xc0
1006fe14c:     	mov	x0, x21
1006fe150:     	ldr	x1, [sp, #0x68]
1006fe154:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006fe158:     	cbz	x0, 0x1006fe19c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x11b4>
1006fe15c:     	mov	x20, x0
1006fe160:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006fe164:     	str	w0, [sp, #0x50]
1006fe168:     	ldr	x8, [x20]
1006fe16c:     	subs	x8, x8, #0x1
1006fe170:     	str	x8, [x20]
1006fe174:     	b.ne	0x1006fe188 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x11a0>
1006fe178:     	ldr	x8, [x20, #0x8]
1006fe17c:     	ldr	x8, [x8, #0x30]
1006fe180:     	mov	x0, x20
1006fe184:     	blr	x8
1006fe188:     	ldr	w8, [sp, #0x50]
1006fe18c:     	cbz	w8, 0x1006fe1bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x11d4>
1006fe190:     	ldr	w8, [sp, #0x50]
1006fe194:     	cmn	w8, #0x1
1006fe198:     	b.ne	0x1006fe394 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x13ac>
1006fe19c:     	ldr	q0, [x21, #0x60]
1006fe1a0:     	stur	q0, [x29, #-0xe0]
1006fe1a4:     	ldr	x8, [x21, #0x70]
1006fe1a8:     	stur	x8, [x29, #-0xd0]
1006fe1ac:     	stp	xzr, xzr, [x21, #0x68]
1006fe1b0:     	str	xzr, [x21, #0x60]
1006fe1b4:     	mov	w20, #0x6d              ; =109
1006fe1b8:     	b	0x1006fe1ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1204>
1006fe1bc:     	sub	x1, x29, #0xe0
1006fe1c0:     	mov	x0, x21
1006fe1c4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006fe1c8:     	tbz	w0, #0x0, 0x1006fea0c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1a24>
1006fe1cc:     	mov	w20, #0x0               ; =0
1006fe1d0:     	ldur	x8, [x29, #-0xd0]
1006fe1d4:     	cbz	x8, 0x1006fe1ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1204>
1006fe1d8:     	ldr	x9, [x8, #0x18]
1006fe1dc:     	cmp	x9, x19
1006fe1e0:     	b.ne	0x1006fe1ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1204>
1006fe1e4:     	ldr	w8, [x8, #0x24]
1006fe1e8:     	str	w8, [x19, #0x28]
1006fe1ec:     	ldur	q0, [x29, #-0xe0]
1006fe1f0:     	stur	q0, [x29, #-0xc0]
1006fe1f4:     	ldur	x8, [x29, #-0xd0]
1006fe1f8:     	stur	x8, [x29, #-0xb0]
1006fe1fc:     	stp	xzr, xzr, [x29, #-0xd8]
1006fe200:     	stur	xzr, [x29, #-0xe0]
1006fe204:     	ldr	x0, [x21, #0x140]
1006fe208:     	str	x27, [x21, #0x140]
1006fe20c:     	ldr	x22, [sp, #0x68]
1006fe210:     	cbz	x0, 0x1006fe230 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1248>
1006fe214:     	ldr	x8, [x0]
1006fe218:     	subs	x8, x8, #0x1
1006fe21c:     	str	x8, [x0]
1006fe220:     	b.ne	0x1006fe230 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1248>
1006fe224:     	ldr	x8, [x0, #0x8]
1006fe228:     	ldr	x8, [x8, #0x30]
1006fe22c:     	blr	x8
1006fe230:     	ldur	q0, [x29, #-0xc0]
1006fe234:     	str	q0, [sp, #0xd0]
1006fe238:     	ldur	x8, [x29, #-0xb0]
1006fe23c:     	str	x8, [sp, #0xe0]
1006fe240:     	stp	xzr, xzr, [x29, #-0xd8]
1006fe244:     	stur	xzr, [x29, #-0xe0]
1006fe248:     	cbz	w23, 0x1006fe26c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1284>
1006fe24c:     	ldur	q0, [x29, #-0xc0]
1006fe250:     	stur	q0, [x29, #-0xe0]
1006fe254:     	ldur	x8, [x29, #-0xb0]
1006fe258:     	stur	x8, [x29, #-0xd0]
1006fe25c:     	ldp	x12, x9, [sp, #0x70]
1006fe260:     	mov	x11, x26
1006fe264:     	ldp	x23, x27, [sp, #0x58]
1006fe268:     	b	0x1006fde8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xea4>
1006fe26c:     	mov	w8, #0x6d               ; =109
1006fe270:     	str	w8, [x19, #0x28]
1006fe274:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fe278:     	ldr	x2, [x8, #0xa50]
1006fe27c:     	mov	x0, x21
1006fe280:     	mov	x1, x22
1006fe284:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006fe288:     	cbz	x0, 0x1006fe440 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1458>
1006fe28c:     	ldr	x8, [x0]
1006fe290:     	subs	x8, x8, #0x1
1006fe294:     	str	x8, [x0]
1006fe298:     	ldr	x22, [sp, #0x68]
1006fe29c:     	b.ne	0x1006fe24c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1264>
1006fe2a0:     	ldr	x8, [x0, #0x8]
1006fe2a4:     	ldr	x8, [x8, #0x30]
1006fe2a8:     	blr	x8
1006fe2ac:     	b	0x1006fe24c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1264>
1006fe2b0:     	mov	w8, #0x70               ; =112
1006fe2b4:     	str	w8, [x19, #0x28]
1006fe2b8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fe2bc:     	ldr	x2, [x8, #0xba8]
1006fe2c0:     	mov	x0, x21
1006fe2c4:     	ldp	x1, x3, [sp, #0x80]
1006fe2c8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006fe2cc:     	mov	x24, x0
1006fe2d0:     	cbz	x0, 0x1006fe4f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x150c>
1006fe2d4:     	ldr	x2, [x28, #0x160]
1006fe2d8:     	mov	x0, x21
1006fe2dc:     	mov	x1, x24
1006fe2e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006fe2e4:     	mov	x25, x0
1006fe2e8:     	cbz	x0, 0x1006fe5ac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x15c4>
1006fe2ec:     	mov	w8, #0x71               ; =113
1006fe2f0:     	str	w8, [x19, #0x28]
1006fe2f4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fe2f8:     	ldr	x2, [x8, #0xb00]
1006fe2fc:     	mov	x0, x21
1006fe300:     	mov	x1, x25
1006fe304:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006fe308:     	mov	x20, x0
1006fe30c:     	ldr	x8, [x25]
1006fe310:     	subs	x8, x8, #0x1
1006fe314:     	str	x8, [x25]
1006fe318:     	b.ne	0x1006fe32c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1344>
1006fe31c:     	ldr	x8, [x25, #0x8]
1006fe320:     	ldr	x8, [x8, #0x30]
1006fe324:     	mov	x0, x25
1006fe328:     	blr	x8
1006fe32c:     	cbz	x20, 0x1006fe5b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x15cc>
1006fe330:     	mov	x0, x20
1006fe334:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006fe338:     	cmn	w0, #0x1
1006fe33c:     	b.eq	0x1006fe5e4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x15fc>
1006fe340:     	mov	x25, x0
1006fe344:     	ldr	x8, [x20]
1006fe348:     	subs	x8, x8, #0x1
1006fe34c:     	str	x8, [x20]
1006fe350:     	b.ne	0x1006fe364 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x137c>
1006fe354:     	ldr	x8, [x20, #0x8]
1006fe358:     	ldr	x8, [x8, #0x30]
1006fe35c:     	mov	x0, x20
1006fe360:     	blr	x8
1006fe364:     	cbz	w25, 0x1006fe634 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x164c>
1006fe368:     	ldr	x2, [x28, #0x1d0]
1006fe36c:     	mov	x0, x21
1006fe370:     	mov	x1, x24
1006fe374:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006fe378:     	mov	x28, #0x0               ; =0
1006fe37c:     	mov	x25, #0x0               ; =0
1006fe380:     	mov	x26, #0x0               ; =0
1006fe384:     	cbz	x0, 0x1006fe890 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x18a8>
1006fe388:     	str	xzr, [sp, #0x70]
1006fe38c:     	mov	x27, x0
1006fe390:     	b	0x1006fdd94 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xdac>
1006fe394:     	ldr	x0, [x21, #0x140]
1006fe398:     	str	x27, [x21, #0x140]
1006fe39c:     	cbz	x0, 0x1006fe3bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x13d4>
1006fe3a0:     	ldr	x8, [x0]
1006fe3a4:     	subs	x8, x8, #0x1
1006fe3a8:     	str	x8, [x0]
1006fe3ac:     	b.ne	0x1006fe3bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x13d4>
1006fe3b0:     	ldr	x8, [x0, #0x8]
1006fe3b4:     	ldr	x8, [x8, #0x30]
1006fe3b8:     	blr	x8
1006fe3bc:     	ldr	x0, [x21, #0x38]
1006fe3c0:     	bl	0x1006f0800 <_popFrameStack>
1006fe3c4:     	ldr	x9, [sp, #0x58]
1006fe3c8:     	ldr	x8, [x9]
1006fe3cc:     	subs	x8, x8, #0x1
1006fe3d0:     	str	x8, [x9]
1006fe3d4:     	b.eq	0x1006fe524 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x153c>
1006fe3d8:     	ldr	x9, [sp, #0x60]
1006fe3dc:     	ldr	x8, [x9]
1006fe3e0:     	subs	x8, x8, #0x1
1006fe3e4:     	str	x8, [x9]
1006fe3e8:     	b.eq	0x1006fe548 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1560>
1006fe3ec:     	ldr	x9, [sp, #0x68]
1006fe3f0:     	ldr	x8, [x9]
1006fe3f4:     	subs	x8, x8, #0x1
1006fe3f8:     	str	x8, [x9]
1006fe3fc:     	b.eq	0x1006fe56c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1584>
1006fe400:     	ldr	x8, [x22]
1006fe404:     	add	x8, x8, #0x1
1006fe408:     	mov	x27, x22
1006fe40c:     	str	x8, [x22]
1006fe410:     	mov	x22, x28
1006fe414:     	ldp	x23, x28, [sp, #0x80]
1006fe418:     	ldr	x0, [sp, #0x78]
1006fe41c:     	cbnz	x0, 0x1006fd94c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x964>
1006fe420:     	b	0x1006fd968 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x980>
1006fe424:     	ldr	q0, [x21, #0x60]
1006fe428:     	stur	q0, [x29, #-0xe0]
1006fe42c:     	ldr	x8, [x21, #0x70]
1006fe430:     	stur	x8, [x29, #-0xd0]
1006fe434:     	stp	xzr, xzr, [x21, #0x68]
1006fe438:     	str	xzr, [x21, #0x60]
1006fe43c:     	b	0x1006fe460 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1478>
1006fe440:     	ldr	q0, [x21, #0x60]
1006fe444:     	stur	q0, [x29, #-0xe0]
1006fe448:     	ldr	x8, [x21, #0x70]
1006fe44c:     	stur	x8, [x29, #-0xd0]
1006fe450:     	stp	xzr, xzr, [x21, #0x68]
1006fe454:     	str	xzr, [x21, #0x60]
1006fe458:     	add	x0, sp, #0xd0
1006fe45c:     	bl	0x1006f569c <_RELEASE_ERROR_OCCURRED_STATE>
1006fe460:     	mov	w20, #0x6d              ; =109
1006fe464:     	ldp	x12, x9, [sp, #0x70]
1006fe468:     	mov	x11, x26
1006fe46c:     	ldp	x23, x27, [sp, #0x58]
1006fe470:     	ldr	x22, [sp, #0x68]
1006fe474:     	b	0x1006fde8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xea4>
1006fe478:     	ldr	x8, [x0, #0x8]
1006fe47c:     	ldr	x8, [x8, #0x30]
1006fe480:     	blr	x8
1006fe484:     	ldr	x9, [sp, #0x58]
1006fe488:     	ldr	x8, [x9]
1006fe48c:     	subs	x8, x8, #0x1
1006fe490:     	str	x8, [x9]
1006fe494:     	b.ne	0x1006fddd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xdf0>
1006fe498:     	ldr	x0, [sp, #0x58]
1006fe49c:     	ldr	x8, [x0, #0x8]
1006fe4a0:     	ldr	x8, [x8, #0x30]
1006fe4a4:     	blr	x8
1006fe4a8:     	ldr	x9, [sp, #0x60]
1006fe4ac:     	ldr	x8, [x9]
1006fe4b0:     	subs	x8, x8, #0x1
1006fe4b4:     	str	x8, [x9]
1006fe4b8:     	b.ne	0x1006fddec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xe04>
1006fe4bc:     	ldr	x0, [sp, #0x60]
1006fe4c0:     	ldr	x8, [x0, #0x8]
1006fe4c4:     	ldr	x8, [x8, #0x30]
1006fe4c8:     	blr	x8
1006fe4cc:     	ldr	x9, [sp, #0x68]
1006fe4d0:     	ldr	x8, [x9]
1006fe4d4:     	subs	x8, x8, #0x1
1006fe4d8:     	str	x8, [x9]
1006fe4dc:     	b.ne	0x1006fde00 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xe18>
1006fe4e0:     	ldr	x0, [sp, #0x68]
1006fe4e4:     	ldr	x8, [x0, #0x8]
1006fe4e8:     	ldr	x8, [x8, #0x30]
1006fe4ec:     	blr	x8
1006fe4f0:     	b	0x1006fde00 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xe18>
1006fe4f4:     	mov	x28, #0x0               ; =0
1006fe4f8:     	mov	x25, #0x0               ; =0
1006fe4fc:     	mov	x26, #0x0               ; =0
1006fe500:     	mov	x9, #0x0                ; =0
1006fe504:     	ldr	q0, [x21, #0x60]
1006fe508:     	stur	q0, [x29, #-0xe0]
1006fe50c:     	ldr	x8, [x21, #0x70]
1006fe510:     	stur	x8, [x29, #-0xd0]
1006fe514:     	stp	xzr, xzr, [x21, #0x68]
1006fe518:     	str	xzr, [x21, #0x60]
1006fe51c:     	mov	w1, #0x70               ; =112
1006fe520:     	b	0x1006fe064 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x107c>
1006fe524:     	ldr	x0, [sp, #0x58]
1006fe528:     	ldr	x8, [x0, #0x8]
1006fe52c:     	ldr	x8, [x8, #0x30]
1006fe530:     	blr	x8
1006fe534:     	ldr	x9, [sp, #0x60]
1006fe538:     	ldr	x8, [x9]
1006fe53c:     	subs	x8, x8, #0x1
1006fe540:     	str	x8, [x9]
1006fe544:     	b.ne	0x1006fe3ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1404>
1006fe548:     	ldr	x0, [sp, #0x60]
1006fe54c:     	ldr	x8, [x0, #0x8]
1006fe550:     	ldr	x8, [x8, #0x30]
1006fe554:     	blr	x8
1006fe558:     	ldr	x9, [sp, #0x68]
1006fe55c:     	ldr	x8, [x9]
1006fe560:     	subs	x8, x8, #0x1
1006fe564:     	str	x8, [x9]
1006fe568:     	b.ne	0x1006fe400 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1418>
1006fe56c:     	ldr	x0, [sp, #0x68]
1006fe570:     	ldr	x8, [x0, #0x8]
1006fe574:     	ldr	x8, [x8, #0x30]
1006fe578:     	blr	x8
1006fe57c:     	b	0x1006fe400 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1418>
1006fe580:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fe584:     	ldr	x2, [x8, #0x970]
1006fe588:     	sub	x1, x29, #0xe0
1006fe58c:     	mov	x0, x21
1006fe590:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006fe594:     	mov	x28, #0x0               ; =0
1006fe598:     	mov	x25, #0x0               ; =0
1006fe59c:     	mov	x11, #0x0               ; =0
1006fe5a0:     	mov	x12, #0x0               ; =0
1006fe5a4:     	mov	x24, #0x0               ; =0
1006fe5a8:     	b	0x1006fdc00 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xc18>
1006fe5ac:     	mov	x28, #0x0               ; =0
1006fe5b0:     	b	0x1006fe5bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x15d4>
1006fe5b4:     	mov	x28, #0x0               ; =0
1006fe5b8:     	mov	x25, #0x0               ; =0
1006fe5bc:     	mov	x26, #0x0               ; =0
1006fe5c0:     	mov	x9, #0x0                ; =0
1006fe5c4:     	ldr	q0, [x21, #0x60]
1006fe5c8:     	stur	q0, [x29, #-0xe0]
1006fe5cc:     	ldr	x8, [x21, #0x70]
1006fe5d0:     	stur	x8, [x29, #-0xd0]
1006fe5d4:     	stp	xzr, xzr, [x21, #0x68]
1006fe5d8:     	str	xzr, [x21, #0x60]
1006fe5dc:     	mov	w1, #0x71               ; =113
1006fe5e0:     	b	0x1006fe064 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x107c>
1006fe5e4:     	ldr	q0, [x21, #0x60]
1006fe5e8:     	stur	q0, [x29, #-0xe0]
1006fe5ec:     	ldr	x8, [x21, #0x70]
1006fe5f0:     	stur	x8, [x29, #-0xd0]
1006fe5f4:     	stp	xzr, xzr, [x21, #0x68]
1006fe5f8:     	str	xzr, [x21, #0x60]
1006fe5fc:     	ldr	x8, [x20]
1006fe600:     	subs	x8, x8, #0x1
1006fe604:     	str	x8, [x20]
1006fe608:     	b.ne	0x1006fe61c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1634>
1006fe60c:     	ldr	x8, [x20, #0x8]
1006fe610:     	ldr	x8, [x8, #0x30]
1006fe614:     	mov	x0, x20
1006fe618:     	blr	x8
1006fe61c:     	mov	x28, #0x0               ; =0
1006fe620:     	mov	x25, #0x0               ; =0
1006fe624:     	mov	x26, #0x0               ; =0
1006fe628:     	mov	x9, #0x0                ; =0
1006fe62c:     	mov	w1, #0x71               ; =113
1006fe630:     	b	0x1006fe064 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x107c>
1006fe634:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1006fe638:     	mov	x1, x0
1006fe63c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fe640:     	ldr	x2, [x8, #0xbb8]
1006fe644:     	mov	x0, x21
1006fe648:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006fe64c:     	cbz	x0, 0x1006fe8b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x18d0>
1006fe650:     	mov	x20, x0
1006fe654:     	mov	x0, x21
1006fe658:     	ldr	x1, [sp, #0x78]
1006fe65c:     	bl	0x10256caac <_OS_PATH_DIRNAME>
1006fe660:     	cbz	x0, 0x1006fe8c8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x18e0>
1006fe664:     	mov	x25, x0
1006fe668:     	mov	w8, #0x73               ; =115
1006fe66c:     	str	w8, [x19, #0x28]
1006fe670:     	stur	x0, [x29, #-0x80]
1006fe674:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fe678:     	add	x8, x8, #0xb70
1006fe67c:     	ldr	x9, [x8]
1006fe680:     	ldr	x4, [x8, #0x50]
1006fe684:     	sub	x2, x29, #0x80
1006fe688:     	add	x3, x9, #0x18
1006fe68c:     	mov	x0, x21
1006fe690:     	mov	x1, x20
1006fe694:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
1006fe698:     	mov	x26, x0
1006fe69c:     	ldr	x8, [x20]
1006fe6a0:     	subs	x8, x8, #0x1
1006fe6a4:     	str	x8, [x20]
1006fe6a8:     	b.eq	0x1006fe918 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1930>
1006fe6ac:     	ldr	x8, [x25]
1006fe6b0:     	subs	x8, x8, #0x1
1006fe6b4:     	str	x8, [x25]
1006fe6b8:     	b.eq	0x1006fe938 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1950>
1006fe6bc:     	cbz	x26, 0x1006fe94c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1964>
1006fe6c0:     	ldr	x8, [x26]
1006fe6c4:     	subs	x8, x8, #0x1
1006fe6c8:     	str	x8, [x26]
1006fe6cc:     	b.ne	0x1006fe6e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x16f8>
1006fe6d0:     	ldr	x8, [x26, #0x8]
1006fe6d4:     	ldr	x8, [x8, #0x30]
1006fe6d8:     	mov	x0, x26
1006fe6dc:     	blr	x8
1006fe6e0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fe6e4:     	ldr	x1, [x8, #0xbc8]
1006fe6e8:     	ldr	x0, [sp, #0x78]
1006fe6ec:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
1006fe6f0:     	str	x0, [sp, #0x70]
1006fe6f4:     	cbz	x0, 0x1006fe978 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1990>
1006fe6f8:     	bl	0x1006ff82c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$hashlib>
1006fe6fc:     	cbz	x0, 0x1006ff5c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x25dc>
1006fe700:     	mov	x1, x0
1006fe704:     	mov	w8, #0x75               ; =117
1006fe708:     	str	w8, [x19, #0x28]
1006fe70c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fe710:     	ldr	x2, [x8, #0xbd8]
1006fe714:     	mov	x0, x21
1006fe718:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006fe71c:     	mov	x26, x0
1006fe720:     	cbz	x0, 0x1006fe9a8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x19c0>
1006fe724:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fe728:     	ldr	x2, [x8, #0xbe0]
1006fe72c:     	str	xzr, [sp]
1006fe730:     	mov	x0, x21
1006fe734:     	ldr	x1, [sp, #0x70]
1006fe738:     	mov	x3, #0x0                ; =0
1006fe73c:     	mov	x4, #0x0                ; =0
1006fe740:     	mov	x5, #0x0                ; =0
1006fe744:     	mov	x6, #0x0                ; =0
1006fe748:     	mov	x7, #0x0                ; =0
1006fe74c:     	bl	0x10240c868 <_BUILTIN_OPEN>
1006fe750:     	cbz	x0, 0x1006fe9d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x19ec>
1006fe754:     	mov	x27, x0
1006fe758:     	ldr	x2, [x28, #0xb0]
1006fe75c:     	mov	x0, x21
1006fe760:     	mov	x1, x27
1006fe764:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006fe768:     	cbz	x0, 0x1006fea1c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1a34>
1006fe76c:     	mov	x20, x0
1006fe770:     	mov	w8, #0x77               ; =119
1006fe774:     	str	w8, [x19, #0x28]
1006fe778:     	mov	x0, x21
1006fe77c:     	mov	x1, x20
1006fe780:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006fe784:     	mov	x25, x0
1006fe788:     	ldr	x8, [x20]
1006fe78c:     	subs	x8, x8, #0x1
1006fe790:     	str	x8, [x20]
1006fe794:     	b.ne	0x1006fe7a8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x17c0>
1006fe798:     	ldr	x8, [x20, #0x8]
1006fe79c:     	ldr	x8, [x8, #0x30]
1006fe7a0:     	mov	x0, x20
1006fe7a4:     	blr	x8
1006fe7a8:     	cbz	x25, 0x1006fea20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1a38>
1006fe7ac:     	ldr	x2, [x28, #0xb8]
1006fe7b0:     	mov	x0, x21
1006fe7b4:     	mov	x1, x27
1006fe7b8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006fe7bc:     	str	x0, [sp, #0x48]
1006fe7c0:     	cbz	x0, 0x1006fea20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1a38>
1006fe7c4:     	ldr	x8, [x25]
1006fe7c8:     	add	x8, x8, #0x1
1006fe7cc:     	str	x8, [x25]
1006fe7d0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fe7d4:     	ldr	x2, [x8, #0xb98]
1006fe7d8:     	mov	x0, x21
1006fe7dc:     	ldr	x1, [sp, #0x80]
1006fe7e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006fe7e4:     	cbz	x0, 0x1006feacc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1ae4>
1006fe7e8:     	mov	x23, x0
1006fe7ec:     	ldr	x8, [x28, #0x10]
1006fe7f0:     	str	x8, [sp, #0x50]
1006fe7f4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fe7f8:     	ldr	x2, [x8, #0x9f8]
1006fe7fc:     	mov	x0, x21
1006fe800:     	mov	x1, x24
1006fe804:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006fe808:     	cbz	x0, 0x1006fea58 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1a70>
1006fe80c:     	mov	x20, x0
1006fe810:     	ldr	x1, [x28, #0x18]
1006fe814:     	bl	0x102429ff4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_LONG>
1006fe818:     	mov	x28, x0
1006fe81c:     	ldr	x8, [x20]
1006fe820:     	subs	x8, x8, #0x1
1006fe824:     	str	x8, [x20]
1006fe828:     	b.ne	0x1006fe83c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1854>
1006fe82c:     	ldr	x8, [x20, #0x8]
1006fe830:     	ldr	x8, [x8, #0x30]
1006fe834:     	mov	x0, x20
1006fe838:     	blr	x8
1006fe83c:     	cbz	x28, 0x1006fea58 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1a70>
1006fe840:     	mov	w8, #0x78               ; =120
1006fe844:     	str	w8, [x19, #0x28]
1006fe848:     	ldr	x8, [sp, #0x50]
1006fe84c:     	stp	x24, x8, [x29, #-0x80]
1006fe850:     	stur	x28, [x29, #-0x70]
1006fe854:     	sub	x2, x29, #0x80
1006fe858:     	mov	x0, x21
1006fe85c:     	mov	x1, x23
1006fe860:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006fe864:     	mov	x20, x0
1006fe868:     	ldr	x8, [x23]
1006fe86c:     	subs	x8, x8, #0x1
1006fe870:     	str	x8, [x23]
1006fe874:     	b.eq	0x1006fea98 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1ab0>
1006fe878:     	ldr	x8, [x28]
1006fe87c:     	subs	x8, x8, #0x1
1006fe880:     	str	x8, [x28]
1006fe884:     	b.eq	0x1006feab8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1ad0>
1006fe888:     	cbz	x20, 0x1006feacc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1ae4>
1006fe88c:     	b	0x1006ff418 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2430>
1006fe890:     	mov	x9, #0x0                ; =0
1006fe894:     	ldr	q0, [x21, #0x60]
1006fe898:     	stur	q0, [x29, #-0xe0]
1006fe89c:     	ldr	x8, [x21, #0x70]
1006fe8a0:     	stur	x8, [x29, #-0xd0]
1006fe8a4:     	stp	xzr, xzr, [x21, #0x68]
1006fe8a8:     	str	xzr, [x21, #0x60]
1006fe8ac:     	mov	w1, #0x72               ; =114
1006fe8b0:     	b	0x1006fe064 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x107c>
1006fe8b4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1006fe8b8:     	mov	x28, #0x0               ; =0
1006fe8bc:     	mov	x25, #0x0               ; =0
1006fe8c0:     	mov	x26, #0x0               ; =0
1006fe8c4:     	b	0x1006fe954 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x196c>
1006fe8c8:     	ldr	q0, [x21, #0x60]
1006fe8cc:     	stur	q0, [x29, #-0xe0]
1006fe8d0:     	ldr	x8, [x21, #0x70]
1006fe8d4:     	stur	x8, [x29, #-0xd0]
1006fe8d8:     	stp	xzr, xzr, [x21, #0x68]
1006fe8dc:     	str	xzr, [x21, #0x60]
1006fe8e0:     	ldr	x8, [x20]
1006fe8e4:     	subs	x8, x8, #0x1
1006fe8e8:     	str	x8, [x20]
1006fe8ec:     	b.ne	0x1006fe900 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1918>
1006fe8f0:     	ldr	x8, [x20, #0x8]
1006fe8f4:     	ldr	x8, [x8, #0x30]
1006fe8f8:     	mov	x0, x20
1006fe8fc:     	blr	x8
1006fe900:     	mov	x28, #0x0               ; =0
1006fe904:     	mov	x25, #0x0               ; =0
1006fe908:     	mov	x26, #0x0               ; =0
1006fe90c:     	mov	x9, #0x0                ; =0
1006fe910:     	mov	w1, #0x73               ; =115
1006fe914:     	b	0x1006fe064 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x107c>
1006fe918:     	ldr	x8, [x20, #0x8]
1006fe91c:     	ldr	x8, [x8, #0x30]
1006fe920:     	mov	x0, x20
1006fe924:     	blr	x8
1006fe928:     	ldr	x8, [x25]
1006fe92c:     	subs	x8, x8, #0x1
1006fe930:     	str	x8, [x25]
1006fe934:     	b.ne	0x1006fe6bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x16d4>
1006fe938:     	ldr	x8, [x25, #0x8]
1006fe93c:     	ldr	x8, [x8, #0x30]
1006fe940:     	mov	x0, x25
1006fe944:     	blr	x8
1006fe948:     	cbnz	x26, 0x1006fe6c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x16d8>
1006fe94c:     	mov	x28, #0x0               ; =0
1006fe950:     	mov	x25, #0x0               ; =0
1006fe954:     	mov	x9, #0x0                ; =0
1006fe958:     	ldr	q0, [x21, #0x60]
1006fe95c:     	stur	q0, [x29, #-0xe0]
1006fe960:     	ldr	x8, [x21, #0x70]
1006fe964:     	stur	x8, [x29, #-0xd0]
1006fe968:     	stp	xzr, xzr, [x21, #0x68]
1006fe96c:     	str	xzr, [x21, #0x60]
1006fe970:     	mov	w1, #0x73               ; =115
1006fe974:     	b	0x1006fe064 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x107c>
1006fe978:     	mov	x28, #0x0               ; =0
1006fe97c:     	mov	x25, #0x0               ; =0
1006fe980:     	mov	x26, #0x0               ; =0
1006fe984:     	mov	x9, #0x0                ; =0
1006fe988:     	ldr	q0, [x21, #0x60]
1006fe98c:     	stur	q0, [x29, #-0xe0]
1006fe990:     	ldr	x8, [x21, #0x70]
1006fe994:     	stur	x8, [x29, #-0xd0]
1006fe998:     	stp	xzr, xzr, [x21, #0x68]
1006fe99c:     	str	xzr, [x21, #0x60]
1006fe9a0:     	mov	w1, #0x74               ; =116
1006fe9a4:     	b	0x1006fe064 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x107c>
1006fe9a8:     	mov	x28, #0x0               ; =0
1006fe9ac:     	mov	x25, #0x0               ; =0
1006fe9b0:     	ldr	q0, [x21, #0x60]
1006fe9b4:     	stur	q0, [x29, #-0xe0]
1006fe9b8:     	ldr	x8, [x21, #0x70]
1006fe9bc:     	stur	x8, [x29, #-0xd0]
1006fe9c0:     	stp	xzr, xzr, [x21, #0x68]
1006fe9c4:     	str	xzr, [x21, #0x60]
1006fe9c8:     	mov	w1, #0x75               ; =117
1006fe9cc:     	ldr	x9, [sp, #0x70]
1006fe9d0:     	b	0x1006fe064 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x107c>
1006fe9d4:     	mov	x25, #0x0               ; =0
1006fe9d8:     	mov	x28, #0x0               ; =0
1006fe9dc:     	ldr	q0, [x21, #0x60]
1006fe9e0:     	stur	q0, [x29, #-0xe0]
1006fe9e4:     	ldr	x8, [x21, #0x70]
1006fe9e8:     	stur	x8, [x29, #-0xd0]
1006fe9ec:     	stp	xzr, xzr, [x21, #0x68]
1006fe9f0:     	str	xzr, [x21, #0x60]
1006fe9f4:     	str	x8, [sp, #0x160]
1006fe9f8:     	ldur	q0, [x29, #-0xe0]
1006fe9fc:     	str	q0, [sp, #0x150]
1006fea00:     	mov	w8, #0x77               ; =119
1006fea04:     	str	w8, [sp, #0x50]
1006fea08:     	b	0x1006fed68 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1d80>
1006fea0c:     	mov	w20, #0x6d              ; =109
1006fea10:     	ldur	x8, [x29, #-0xd0]
1006fea14:     	cbnz	x8, 0x1006fe1d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x11f0>
1006fea18:     	b	0x1006fe1ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1204>
1006fea1c:     	mov	x25, #0x0               ; =0
1006fea20:     	mov	x8, x21
1006fea24:     	ldr	x11, [x8, #0x60]!
1006fea28:     	mov	x28, #0x0               ; =0
1006fea2c:     	str	xzr, [sp, #0x48]
1006fea30:     	mov	x20, x25
1006fea34:     	ldp	x9, x10, [x21, #0x68]
1006fea38:     	stp	x11, x9, [x29, #-0xe0]
1006fea3c:     	stur	x10, [x29, #-0xd0]
1006fea40:     	stp	xzr, xzr, [x8, #0x8]
1006fea44:     	str	xzr, [x8]
1006fea48:     	mov	w8, #0x77               ; =119
1006fea4c:     	str	w8, [sp, #0x50]
1006fea50:     	mov	x25, #0x0               ; =0
1006fea54:     	b	0x1006fece0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1cf8>
1006fea58:     	ldr	q0, [x21, #0x60]
1006fea5c:     	stur	q0, [x29, #-0xe0]
1006fea60:     	ldr	x8, [x21, #0x70]
1006fea64:     	stur	x8, [x29, #-0xd0]
1006fea68:     	stp	xzr, xzr, [x21, #0x68]
1006fea6c:     	str	xzr, [x21, #0x60]
1006fea70:     	ldr	x8, [x23]
1006fea74:     	subs	x8, x8, #0x1
1006fea78:     	str	x8, [x23]
1006fea7c:     	b.ne	0x1006fea90 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1aa8>
1006fea80:     	ldr	x8, [x23, #0x8]
1006fea84:     	ldr	x8, [x8, #0x30]
1006fea88:     	mov	x0, x23
1006fea8c:     	blr	x8
1006fea90:     	mov	x28, #0x0               ; =0
1006fea94:     	b	0x1006feae8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1b00>
1006fea98:     	ldr	x8, [x23, #0x8]
1006fea9c:     	ldr	x8, [x8, #0x30]
1006feaa0:     	mov	x0, x23
1006feaa4:     	blr	x8
1006feaa8:     	ldr	x8, [x28]
1006feaac:     	subs	x8, x8, #0x1
1006feab0:     	str	x8, [x28]
1006feab4:     	b.ne	0x1006fe888 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x18a0>
1006feab8:     	ldr	x8, [x28, #0x8]
1006feabc:     	ldr	x8, [x8, #0x30]
1006feac0:     	mov	x0, x28
1006feac4:     	blr	x8
1006feac8:     	cbnz	x20, 0x1006ff418 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2430>
1006feacc:     	mov	x28, #0x0               ; =0
1006fead0:     	ldr	q0, [x21, #0x60]
1006fead4:     	stur	q0, [x29, #-0xe0]
1006fead8:     	ldr	x8, [x21, #0x70]
1006feadc:     	stur	x8, [x29, #-0xd0]
1006feae0:     	stp	xzr, xzr, [x21, #0x68]
1006feae4:     	str	xzr, [x21, #0x60]
1006feae8:     	mov	w20, #0x78              ; =120
1006feaec:     	ldur	q0, [x29, #-0xe0]
1006feaf0:     	stur	q0, [x29, #-0x100]
1006feaf4:     	ldur	x8, [x29, #-0xd0]
1006feaf8:     	stur	x8, [x29, #-0xf0]
1006feafc:     	stp	xzr, xzr, [x29, #-0xd8]
1006feb00:     	stur	xzr, [x29, #-0xe0]
1006feb04:     	ldr	x8, [x21, #0x140]
1006feb08:     	str	x8, [sp, #0x40]
1006feb0c:     	cbz	x8, 0x1006feb20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1b38>
1006feb10:     	ldr	x9, [sp, #0x40]
1006feb14:     	ldr	x8, [x9]
1006feb18:     	add	x8, x8, #0x1
1006feb1c:     	str	x8, [x9]
1006feb20:     	ldur	x23, [x29, #-0xf0]
1006feb24:     	mov	x0, x19
1006feb28:     	mov	x1, x20
1006feb2c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006feb30:     	mov	x20, x0
1006feb34:     	cbz	x23, 0x1006feb48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1b60>
1006feb38:     	str	x23, [x20, #0x10]
1006feb3c:     	ldr	x8, [x23]
1006feb40:     	add	x8, x8, #0x1
1006feb44:     	str	x8, [x23]
1006feb48:     	ldur	x0, [x29, #-0xf0]
1006feb4c:     	cbz	x0, 0x1006feb6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1b84>
1006feb50:     	ldr	x8, [x0]
1006feb54:     	subs	x8, x8, #0x1
1006feb58:     	str	x8, [x0]
1006feb5c:     	b.ne	0x1006feb6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1b84>
1006feb60:     	ldr	x8, [x0, #0x8]
1006feb64:     	ldr	x8, [x8, #0x30]
1006feb68:     	blr	x8
1006feb6c:     	stur	x20, [x29, #-0xf0]
1006feb70:     	sub	x1, x29, #0x100
1006feb74:     	mov	x0, x21
1006feb78:     	bl	0x1006f5428 <_PUBLISH_CURRENT_EXCEPTION>
1006feb7c:     	ldr	x8, [x21, #0x140]
1006feb80:     	ldr	x1, [x8, #0x8]
1006feb84:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006feb88:     	ldr	x8, [x8, #0xc0]
1006feb8c:     	ldr	x2, [x8]
1006feb90:     	mov	x0, x21
1006feb94:     	bl	0x1006f5568 <_EXCEPTION_MATCH_BOOL>
1006feb98:     	mov	x23, x0
1006feb9c:     	cbz	w0, 0x1006fec3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1c54>
1006feba0:     	ldr	x8, [x21, #0x140]
1006feba4:     	ldr	x9, [x8, #0x8]
1006feba8:     	ldr	x10, [x8, #0x28]
1006febac:     	cmp	x10, #0x0
1006febb0:     	csel	x10, x22, x10, eq
1006febb4:     	mov	w11, #0x77              ; =119
1006febb8:     	str	w11, [x19, #0x28]
1006febbc:     	stp	x9, x8, [x29, #-0xa0]
1006febc0:     	stur	x10, [x29, #-0x90]
1006febc4:     	sub	x2, x29, #0xa0
1006febc8:     	mov	x0, x21
1006febcc:     	ldr	x1, [sp, #0x48]
1006febd0:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006febd4:     	cbz	x0, 0x1006fec18 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1c30>
1006febd8:     	mov	x20, x0
1006febdc:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006febe0:     	str	w0, [sp, #0x50]
1006febe4:     	ldr	x8, [x20]
1006febe8:     	subs	x8, x8, #0x1
1006febec:     	str	x8, [x20]
1006febf0:     	b.ne	0x1006fec04 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1c1c>
1006febf4:     	ldr	x8, [x20, #0x8]
1006febf8:     	ldr	x8, [x8, #0x30]
1006febfc:     	mov	x0, x20
1006fec00:     	blr	x8
1006fec04:     	ldr	w8, [sp, #0x50]
1006fec08:     	cbz	w8, 0x1006fec3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1c54>
1006fec0c:     	ldr	w8, [sp, #0x50]
1006fec10:     	cmn	w8, #0x1
1006fec14:     	b.ne	0x1006ff02c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2044>
1006fec18:     	ldr	q0, [x21, #0x60]
1006fec1c:     	stur	q0, [x29, #-0xe0]
1006fec20:     	ldr	x8, [x21, #0x70]
1006fec24:     	stur	x8, [x29, #-0xd0]
1006fec28:     	stp	xzr, xzr, [x21, #0x68]
1006fec2c:     	str	xzr, [x21, #0x60]
1006fec30:     	mov	w8, #0x77               ; =119
1006fec34:     	str	w8, [sp, #0x50]
1006fec38:     	b	0x1006fec6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1c84>
1006fec3c:     	sub	x1, x29, #0xe0
1006fec40:     	mov	x0, x21
1006fec44:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006fec48:     	tbz	w0, #0x0, 0x1006ff730 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2748>
1006fec4c:     	str	wzr, [sp, #0x50]
1006fec50:     	ldur	x8, [x29, #-0xd0]
1006fec54:     	cbz	x8, 0x1006fec6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1c84>
1006fec58:     	ldr	x9, [x8, #0x18]
1006fec5c:     	cmp	x9, x19
1006fec60:     	b.ne	0x1006fec6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1c84>
1006fec64:     	ldr	w8, [x8, #0x24]
1006fec68:     	str	w8, [x19, #0x28]
1006fec6c:     	ldur	q0, [x29, #-0xe0]
1006fec70:     	stur	q0, [x29, #-0xa0]
1006fec74:     	ldur	x8, [x29, #-0xd0]
1006fec78:     	stur	x8, [x29, #-0x90]
1006fec7c:     	stp	xzr, xzr, [x29, #-0xd8]
1006fec80:     	stur	xzr, [x29, #-0xe0]
1006fec84:     	ldr	x0, [x21, #0x140]
1006fec88:     	ldr	x8, [sp, #0x40]
1006fec8c:     	str	x8, [x21, #0x140]
1006fec90:     	cbz	x0, 0x1006fecb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1cc8>
1006fec94:     	ldr	x8, [x0]
1006fec98:     	subs	x8, x8, #0x1
1006fec9c:     	str	x8, [x0]
1006feca0:     	b.ne	0x1006fecb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1cc8>
1006feca4:     	ldr	x8, [x0, #0x8]
1006feca8:     	ldr	x8, [x8, #0x30]
1006fecac:     	blr	x8
1006fecb0:     	ldur	q0, [x29, #-0xa0]
1006fecb4:     	str	q0, [sp, #0x170]
1006fecb8:     	ldur	x8, [x29, #-0x90]
1006fecbc:     	str	x8, [sp, #0x180]
1006fecc0:     	stp	xzr, xzr, [x29, #-0xd8]
1006fecc4:     	stur	xzr, [x29, #-0xe0]
1006fecc8:     	cbz	w23, 0x1006fefec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2004>
1006feccc:     	ldur	q0, [x29, #-0xa0]
1006fecd0:     	stur	q0, [x29, #-0xe0]
1006fecd4:     	ldur	x8, [x29, #-0x90]
1006fecd8:     	stur	x8, [x29, #-0xd0]
1006fecdc:     	mov	x20, x25
1006fece0:     	ldur	q0, [x29, #-0xe0]
1006fece4:     	str	q0, [sp, #0x150]
1006fece8:     	ldur	x8, [x29, #-0xd0]
1006fecec:     	str	x8, [sp, #0x160]
1006fecf0:     	stp	xzr, xzr, [x29, #-0xd8]
1006fecf4:     	stur	xzr, [x29, #-0xe0]
1006fecf8:     	ldr	x8, [x27]
1006fecfc:     	subs	x8, x8, #0x1
1006fed00:     	str	x8, [x27]
1006fed04:     	b.ne	0x1006fed18 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1d30>
1006fed08:     	ldr	x8, [x27, #0x8]
1006fed0c:     	ldr	x8, [x8, #0x30]
1006fed10:     	mov	x0, x27
1006fed14:     	blr	x8
1006fed18:     	cbz	x20, 0x1006fed3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1d54>
1006fed1c:     	ldr	x8, [x20]
1006fed20:     	subs	x8, x8, #0x1
1006fed24:     	str	x8, [x20]
1006fed28:     	b.ne	0x1006fed3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1d54>
1006fed2c:     	ldr	x8, [x20, #0x8]
1006fed30:     	ldr	x8, [x8, #0x30]
1006fed34:     	mov	x0, x20
1006fed38:     	blr	x8
1006fed3c:     	ldr	x8, [sp, #0x48]
1006fed40:     	cbz	x8, 0x1006fed68 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1d80>
1006fed44:     	ldr	x9, [sp, #0x48]
1006fed48:     	ldr	x8, [x9]
1006fed4c:     	subs	x8, x8, #0x1
1006fed50:     	str	x8, [x9]
1006fed54:     	b.ne	0x1006fed68 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1d80>
1006fed58:     	ldr	x0, [sp, #0x48]
1006fed5c:     	ldr	x8, [x0, #0x8]
1006fed60:     	ldr	x8, [x8, #0x30]
1006fed64:     	blr	x8
1006fed68:     	ldr	q0, [sp, #0x150]
1006fed6c:     	stur	q0, [x29, #-0xe0]
1006fed70:     	ldr	x8, [sp, #0x160]
1006fed74:     	stur	x8, [x29, #-0xd0]
1006fed78:     	ldur	q0, [x29, #-0xe0]
1006fed7c:     	str	q0, [sp, #0x130]
1006fed80:     	ldur	x8, [x29, #-0xd0]
1006fed84:     	str	x8, [sp, #0x140]
1006fed88:     	stp	xzr, xzr, [x29, #-0xd8]
1006fed8c:     	stur	xzr, [x29, #-0xe0]
1006fed90:     	ldr	x27, [x21, #0x140]
1006fed94:     	cbz	x27, 0x1006feda4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1dbc>
1006fed98:     	ldr	x8, [x27]
1006fed9c:     	add	x8, x8, #0x1
1006feda0:     	str	x8, [x27]
1006feda4:     	ldr	x23, [sp, #0x140]
1006feda8:     	cbz	x23, 0x1006fedd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1df0>
1006fedac:     	ldr	w8, [sp, #0x50]
1006fedb0:     	cbz	w8, 0x1006fee10 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1e28>
1006fedb4:     	mov	x0, x19
1006fedb8:     	ldr	w1, [sp, #0x50]
1006fedbc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006fedc0:     	mov	x20, x0
1006fedc4:     	str	x23, [x0, #0x10]
1006fedc8:     	ldr	x8, [x23]
1006fedcc:     	add	x8, x8, #0x1
1006fedd0:     	str	x8, [x23]
1006fedd4:     	b	0x1006fede8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1e00>
1006fedd8:     	mov	x0, x19
1006feddc:     	ldr	w1, [sp, #0x50]
1006fede0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006fede4:     	mov	x20, x0
1006fede8:     	ldr	x0, [sp, #0x140]
1006fedec:     	cbz	x0, 0x1006fee0c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1e24>
1006fedf0:     	ldr	x8, [x0]
1006fedf4:     	subs	x8, x8, #0x1
1006fedf8:     	str	x8, [x0]
1006fedfc:     	b.ne	0x1006fee0c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1e24>
1006fee00:     	ldr	x8, [x0, #0x8]
1006fee04:     	ldr	x8, [x8, #0x30]
1006fee08:     	blr	x8
1006fee0c:     	str	x20, [sp, #0x140]
1006fee10:     	add	x1, sp, #0x130
1006fee14:     	mov	x0, x21
1006fee18:     	bl	0x1006f5428 <_PUBLISH_CURRENT_EXCEPTION>
1006fee1c:     	mov	x0, x21
1006fee20:     	ldr	x1, [sp, #0x70]
1006fee24:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
1006fee28:     	cbz	x0, 0x1006fef18 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1f30>
1006fee2c:     	mov	x20, x0
1006fee30:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006fee34:     	cmn	w0, #0x1
1006fee38:     	b.eq	0x1006fef34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1f4c>
1006fee3c:     	mov	x23, x0
1006fee40:     	ldr	x8, [x20]
1006fee44:     	subs	x8, x8, #0x1
1006fee48:     	str	x8, [x20]
1006fee4c:     	b.ne	0x1006fee60 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1e78>
1006fee50:     	ldr	x8, [x20, #0x8]
1006fee54:     	ldr	x8, [x8, #0x30]
1006fee58:     	mov	x0, x20
1006fee5c:     	blr	x8
1006fee60:     	cbz	w23, 0x1006feee4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1efc>
1006fee64:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1006fee68:     	mov	x1, x0
1006fee6c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006fee70:     	ldr	x2, [x8, #0xc28]
1006fee74:     	mov	x0, x21
1006fee78:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006fee7c:     	cbz	x0, 0x1006fefcc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1fe4>
1006fee80:     	mov	x20, x0
1006fee84:     	mov	w8, #0x7f               ; =127
1006fee88:     	str	w8, [x19, #0x28]
1006fee8c:     	mov	x0, x21
1006fee90:     	mov	x1, x20
1006fee94:     	ldr	x2, [sp, #0x70]
1006fee98:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006fee9c:     	mov	x23, x0
1006feea0:     	ldr	x8, [x20]
1006feea4:     	subs	x8, x8, #0x1
1006feea8:     	str	x8, [x20]
1006feeac:     	b.ne	0x1006feec0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1ed8>
1006feeb0:     	ldr	x8, [x20, #0x8]
1006feeb4:     	ldr	x8, [x8, #0x30]
1006feeb8:     	mov	x0, x20
1006feebc:     	blr	x8
1006feec0:     	cbz	x23, 0x1006fefcc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1fe4>
1006feec4:     	ldr	x8, [x23]
1006feec8:     	subs	x8, x8, #0x1
1006feecc:     	str	x8, [x23]
1006feed0:     	b.ne	0x1006feee4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1efc>
1006feed4:     	ldr	x8, [x23, #0x8]
1006feed8:     	ldr	x8, [x8, #0x30]
1006feedc:     	mov	x0, x23
1006feee0:     	blr	x8
1006feee4:     	sub	x1, x29, #0xe0
1006feee8:     	mov	x0, x21
1006feeec:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006feef0:     	tbz	w0, #0x0, 0x1006ff720 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2738>
1006feef4:     	mov	w20, #0x0               ; =0
1006feef8:     	ldur	x8, [x29, #-0xd0]
1006feefc:     	cbz	x8, 0x1006fef70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1f88>
1006fef00:     	ldr	x9, [x8, #0x18]
1006fef04:     	cmp	x9, x19
1006fef08:     	b.ne	0x1006fef70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1f88>
1006fef0c:     	ldr	w8, [x8, #0x24]
1006fef10:     	str	w8, [x19, #0x28]
1006fef14:     	b	0x1006fef70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1f88>
1006fef18:     	ldr	q0, [x21, #0x60]
1006fef1c:     	stur	q0, [x29, #-0xe0]
1006fef20:     	ldr	x8, [x21, #0x70]
1006fef24:     	stur	x8, [x29, #-0xd0]
1006fef28:     	stp	xzr, xzr, [x21, #0x68]
1006fef2c:     	str	xzr, [x21, #0x60]
1006fef30:     	b	0x1006fef6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1f84>
1006fef34:     	ldr	q0, [x21, #0x60]
1006fef38:     	stur	q0, [x29, #-0xe0]
1006fef3c:     	ldr	x8, [x21, #0x70]
1006fef40:     	stur	x8, [x29, #-0xd0]
1006fef44:     	stp	xzr, xzr, [x21, #0x68]
1006fef48:     	str	xzr, [x21, #0x60]
1006fef4c:     	ldr	x8, [x20]
1006fef50:     	subs	x8, x8, #0x1
1006fef54:     	str	x8, [x20]
1006fef58:     	b.ne	0x1006fef6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1f84>
1006fef5c:     	ldr	x8, [x20, #0x8]
1006fef60:     	ldr	x8, [x8, #0x30]
1006fef64:     	mov	x0, x20
1006fef68:     	blr	x8
1006fef6c:     	mov	w20, #0x7e              ; =126
1006fef70:     	ldur	q0, [x29, #-0xe0]
1006fef74:     	str	q0, [sp, #0x110]
1006fef78:     	ldur	x8, [x29, #-0xd0]
1006fef7c:     	str	x8, [sp, #0x120]
1006fef80:     	stp	xzr, xzr, [x29, #-0xd8]
1006fef84:     	stur	xzr, [x29, #-0xe0]
1006fef88:     	ldr	x0, [x21, #0x140]
1006fef8c:     	str	x27, [x21, #0x140]
1006fef90:     	cbz	x0, 0x1006fefb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1fc8>
1006fef94:     	ldr	x8, [x0]
1006fef98:     	subs	x8, x8, #0x1
1006fef9c:     	str	x8, [x0]
1006fefa0:     	b.ne	0x1006fefb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1fc8>
1006fefa4:     	ldr	x8, [x0, #0x8]
1006fefa8:     	ldr	x8, [x8, #0x30]
1006fefac:     	blr	x8
1006fefb0:     	ldr	q0, [sp, #0x110]
1006fefb4:     	stur	q0, [x29, #-0xe0]
1006fefb8:     	ldr	x8, [sp, #0x120]
1006fefbc:     	stur	x8, [x29, #-0xd0]
1006fefc0:     	mov	x1, x20
1006fefc4:     	ldr	x9, [sp, #0x70]
1006fefc8:     	b	0x1006fe064 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x107c>
1006fefcc:     	ldr	q0, [x21, #0x60]
1006fefd0:     	stur	q0, [x29, #-0xe0]
1006fefd4:     	ldr	x8, [x21, #0x70]
1006fefd8:     	stur	x8, [x29, #-0xd0]
1006fefdc:     	stp	xzr, xzr, [x21, #0x68]
1006fefe0:     	str	xzr, [x21, #0x60]
1006fefe4:     	mov	w20, #0x7f              ; =127
1006fefe8:     	b	0x1006fef70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1f88>
1006fefec:     	mov	w8, #0x77               ; =119
1006feff0:     	str	w8, [x19, #0x28]
1006feff4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006feff8:     	ldr	x2, [x8, #0xa50]
1006feffc:     	mov	x0, x21
1006ff000:     	ldr	x1, [sp, #0x48]
1006ff004:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006ff008:     	cbz	x0, 0x1006ff114 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x212c>
1006ff00c:     	ldr	x8, [x0]
1006ff010:     	subs	x8, x8, #0x1
1006ff014:     	str	x8, [x0]
1006ff018:     	b.ne	0x1006feccc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1ce4>
1006ff01c:     	ldr	x8, [x0, #0x8]
1006ff020:     	ldr	x8, [x8, #0x30]
1006ff024:     	blr	x8
1006ff028:     	b	0x1006feccc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1ce4>
1006ff02c:     	ldr	x0, [x21, #0x140]
1006ff030:     	ldr	x8, [sp, #0x40]
1006ff034:     	str	x8, [x21, #0x140]
1006ff038:     	cbz	x0, 0x1006ff058 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2070>
1006ff03c:     	ldr	x8, [x0]
1006ff040:     	subs	x8, x8, #0x1
1006ff044:     	str	x8, [x0]
1006ff048:     	b.ne	0x1006ff058 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2070>
1006ff04c:     	ldr	x8, [x0, #0x8]
1006ff050:     	ldr	x8, [x8, #0x30]
1006ff054:     	blr	x8
1006ff058:     	ldr	x8, [x27]
1006ff05c:     	subs	x8, x8, #0x1
1006ff060:     	str	x8, [x27]
1006ff064:     	b.eq	0x1006ff140 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2158>
1006ff068:     	ldr	x8, [x25]
1006ff06c:     	subs	x8, x8, #0x1
1006ff070:     	str	x8, [x25]
1006ff074:     	b.eq	0x1006ff160 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2178>
1006ff078:     	ldr	x9, [sp, #0x48]
1006ff07c:     	ldr	x8, [x9]
1006ff080:     	subs	x8, x8, #0x1
1006ff084:     	str	x8, [x9]
1006ff088:     	b.eq	0x1006ff184 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x219c>
1006ff08c:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
1006ff090:     	cbz	x0, 0x1006ff19c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x21b4>
1006ff094:     	mov	x23, x0
1006ff098:     	mov	w8, #0x7b               ; =123
1006ff09c:     	str	w8, [x19, #0x28]
1006ff0a0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ff0a4:     	ldr	x2, [x8, #0xc08]
1006ff0a8:     	mov	x0, x21
1006ff0ac:     	mov	x1, x26
1006ff0b0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006ff0b4:     	cbz	x0, 0x1006ff3f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x240c>
1006ff0b8:     	mov	x20, x0
1006ff0bc:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ff0c0:     	ldr	x2, [x8, #0x9c8]
1006ff0c4:     	mov	x0, x21
1006ff0c8:     	mov	x1, x24
1006ff0cc:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1006ff0d0:     	cbz	x0, 0x1006ff1b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x21cc>
1006ff0d4:     	mov	x27, x0
1006ff0d8:     	mov	x0, x20
1006ff0dc:     	mov	x1, x27
1006ff0e0:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
1006ff0e4:     	str	x0, [sp, #0x50]
1006ff0e8:     	ldr	x8, [x20]
1006ff0ec:     	subs	x8, x8, #0x1
1006ff0f0:     	str	x8, [x20]
1006ff0f4:     	b.eq	0x1006ff1f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2208>
1006ff0f8:     	ldr	x8, [x27]
1006ff0fc:     	subs	x8, x8, #0x1
1006ff100:     	str	x8, [x27]
1006ff104:     	b.eq	0x1006ff210 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2228>
1006ff108:     	ldr	x8, [sp, #0x50]
1006ff10c:     	cbnz	x8, 0x1006ff228 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2240>
1006ff110:     	b	0x1006ff3f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x240c>
1006ff114:     	ldr	q0, [x21, #0x60]
1006ff118:     	stur	q0, [x29, #-0xe0]
1006ff11c:     	ldr	x8, [x21, #0x70]
1006ff120:     	stur	x8, [x29, #-0xd0]
1006ff124:     	stp	xzr, xzr, [x21, #0x68]
1006ff128:     	str	xzr, [x21, #0x60]
1006ff12c:     	add	x0, sp, #0x170
1006ff130:     	bl	0x1006f569c <_RELEASE_ERROR_OCCURRED_STATE>
1006ff134:     	mov	w8, #0x77               ; =119
1006ff138:     	str	w8, [sp, #0x50]
1006ff13c:     	b	0x1006fecdc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1cf4>
1006ff140:     	ldr	x8, [x27, #0x8]
1006ff144:     	ldr	x8, [x8, #0x30]
1006ff148:     	mov	x0, x27
1006ff14c:     	blr	x8
1006ff150:     	ldr	x8, [x25]
1006ff154:     	subs	x8, x8, #0x1
1006ff158:     	str	x8, [x25]
1006ff15c:     	b.ne	0x1006ff078 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2090>
1006ff160:     	mov	x0, x25
1006ff164:     	ldr	x8, [x25, #0x8]
1006ff168:     	ldr	x8, [x8, #0x30]
1006ff16c:     	blr	x8
1006ff170:     	ldr	x9, [sp, #0x48]
1006ff174:     	ldr	x8, [x9]
1006ff178:     	subs	x8, x8, #0x1
1006ff17c:     	str	x8, [x9]
1006ff180:     	b.ne	0x1006ff08c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x20a4>
1006ff184:     	ldr	x0, [sp, #0x48]
1006ff188:     	ldr	x8, [x0, #0x8]
1006ff18c:     	ldr	x8, [x8, #0x30]
1006ff190:     	blr	x8
1006ff194:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
1006ff198:     	cbnz	x0, 0x1006ff094 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x20ac>
1006ff19c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ff1a0:     	ldr	x2, [x8, #0x970]
1006ff1a4:     	sub	x1, x29, #0xe0
1006ff1a8:     	mov	x0, x21
1006ff1ac:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006ff1b0:     	b	0x1006ff40c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2424>
1006ff1b4:     	ldr	q0, [x21, #0x60]
1006ff1b8:     	stur	q0, [x29, #-0xe0]
1006ff1bc:     	ldr	x8, [x21, #0x70]
1006ff1c0:     	stur	x8, [x29, #-0xd0]
1006ff1c4:     	stp	xzr, xzr, [x21, #0x68]
1006ff1c8:     	str	xzr, [x21, #0x60]
1006ff1cc:     	ldr	x8, [x20]
1006ff1d0:     	subs	x8, x8, #0x1
1006ff1d4:     	str	x8, [x20]
1006ff1d8:     	b.ne	0x1006ff40c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2424>
1006ff1dc:     	ldr	x8, [x20, #0x8]
1006ff1e0:     	ldr	x8, [x8, #0x30]
1006ff1e4:     	mov	x0, x20
1006ff1e8:     	blr	x8
1006ff1ec:     	b	0x1006ff40c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2424>
1006ff1f0:     	ldr	x8, [x20, #0x8]
1006ff1f4:     	ldr	x8, [x8, #0x30]
1006ff1f8:     	mov	x0, x20
1006ff1fc:     	blr	x8
1006ff200:     	ldr	x8, [x27]
1006ff204:     	subs	x8, x8, #0x1
1006ff208:     	str	x8, [x27]
1006ff20c:     	b.ne	0x1006ff108 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2120>
1006ff210:     	ldr	x8, [x27, #0x8]
1006ff214:     	ldr	x8, [x8, #0x30]
1006ff218:     	mov	x0, x27
1006ff21c:     	blr	x8
1006ff220:     	ldr	x8, [sp, #0x50]
1006ff224:     	cbz	x8, 0x1006ff3f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x240c>
1006ff228:     	mov	w8, #0x7b               ; =123
1006ff22c:     	str	w8, [x19, #0x28]
1006ff230:     	ldr	x27, [sp, #0x50]
1006ff234:     	stur	x27, [x29, #-0xa0]
1006ff238:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ff23c:     	add	x8, x8, #0xc10
1006ff240:     	ldr	q0, [x8]
1006ff244:     	stur	q0, [x29, #-0x98]
1006ff248:     	sub	x2, x29, #0xa0
1006ff24c:     	mov	x0, x21
1006ff250:     	mov	x1, x23
1006ff254:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006ff258:     	mov	x20, x0
1006ff25c:     	ldr	x8, [x27]
1006ff260:     	subs	x8, x8, #0x1
1006ff264:     	str	x8, [x27]
1006ff268:     	b.ne	0x1006ff27c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2294>
1006ff26c:     	ldr	x0, [sp, #0x50]
1006ff270:     	ldr	x8, [x0, #0x8]
1006ff274:     	ldr	x8, [x8, #0x30]
1006ff278:     	blr	x8
1006ff27c:     	cbz	x20, 0x1006ff3f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x240c>
1006ff280:     	ldr	x8, [x20]
1006ff284:     	subs	x8, x8, #0x1
1006ff288:     	str	x8, [x20]
1006ff28c:     	b.ne	0x1006ff2a0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x22b8>
1006ff290:     	ldr	x8, [x20, #0x8]
1006ff294:     	ldr	x8, [x8, #0x30]
1006ff298:     	mov	x0, x20
1006ff29c:     	blr	x8
1006ff2a0:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1006ff2a4:     	mov	x1, x0
1006ff2a8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ff2ac:     	ldr	x2, [x8, #0xc20]
1006ff2b0:     	mov	x0, x21
1006ff2b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ff2b8:     	cbz	x0, 0x1006ff5a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x25bc>
1006ff2bc:     	mov	x20, x0
1006ff2c0:     	mov	w8, #0x7c               ; =124
1006ff2c4:     	str	w8, [x19, #0x28]
1006ff2c8:     	ldp	x9, x8, [sp, #0x70]
1006ff2cc:     	stp	x9, x8, [x29, #-0xa0]
1006ff2d0:     	sub	x2, x29, #0xa0
1006ff2d4:     	mov	x0, x21
1006ff2d8:     	mov	x1, x20
1006ff2dc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006ff2e0:     	mov	x23, x0
1006ff2e4:     	ldr	x8, [x20]
1006ff2e8:     	subs	x8, x8, #0x1
1006ff2ec:     	str	x8, [x20]
1006ff2f0:     	b.ne	0x1006ff304 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x231c>
1006ff2f4:     	ldr	x8, [x20, #0x8]
1006ff2f8:     	ldr	x8, [x8, #0x30]
1006ff2fc:     	mov	x0, x20
1006ff300:     	blr	x8
1006ff304:     	cbz	x23, 0x1006ff5a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x25bc>
1006ff308:     	ldr	x8, [x23]
1006ff30c:     	subs	x8, x8, #0x1
1006ff310:     	str	x8, [x23]
1006ff314:     	b.ne	0x1006ff328 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2340>
1006ff318:     	ldr	x8, [x23, #0x8]
1006ff31c:     	ldr	x8, [x8, #0x30]
1006ff320:     	mov	x0, x23
1006ff324:     	blr	x8
1006ff328:     	mov	x0, x21
1006ff32c:     	ldr	x1, [sp, #0x70]
1006ff330:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
1006ff334:     	cbz	x0, 0x1006ff5fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2614>
1006ff338:     	mov	x20, x0
1006ff33c:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1006ff340:     	cmn	w0, #0x1
1006ff344:     	b.eq	0x1006ff618 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2630>
1006ff348:     	mov	x23, x0
1006ff34c:     	ldr	x8, [x20]
1006ff350:     	subs	x8, x8, #0x1
1006ff354:     	str	x8, [x20]
1006ff358:     	b.ne	0x1006ff36c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2384>
1006ff35c:     	ldr	x8, [x20, #0x8]
1006ff360:     	ldr	x8, [x8, #0x30]
1006ff364:     	mov	x0, x20
1006ff368:     	blr	x8
1006ff36c:     	cbz	w23, 0x1006fdd84 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xd9c>
1006ff370:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1006ff374:     	mov	x1, x0
1006ff378:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ff37c:     	ldr	x2, [x8, #0xc28]
1006ff380:     	mov	x0, x21
1006ff384:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ff388:     	cbz	x0, 0x1006ff6fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2714>
1006ff38c:     	mov	x20, x0
1006ff390:     	mov	w8, #0x7f               ; =127
1006ff394:     	str	w8, [x19, #0x28]
1006ff398:     	mov	x0, x21
1006ff39c:     	mov	x1, x20
1006ff3a0:     	ldr	x2, [sp, #0x70]
1006ff3a4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006ff3a8:     	mov	x23, x0
1006ff3ac:     	ldr	x8, [x20]
1006ff3b0:     	subs	x8, x8, #0x1
1006ff3b4:     	str	x8, [x20]
1006ff3b8:     	b.ne	0x1006ff3cc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x23e4>
1006ff3bc:     	ldr	x8, [x20, #0x8]
1006ff3c0:     	ldr	x8, [x8, #0x30]
1006ff3c4:     	mov	x0, x20
1006ff3c8:     	blr	x8
1006ff3cc:     	cbz	x23, 0x1006ff6fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2714>
1006ff3d0:     	ldr	x8, [x23]
1006ff3d4:     	subs	x8, x8, #0x1
1006ff3d8:     	str	x8, [x23]
1006ff3dc:     	b.ne	0x1006fdd84 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xd9c>
1006ff3e0:     	ldr	x8, [x23, #0x8]
1006ff3e4:     	ldr	x8, [x8, #0x30]
1006ff3e8:     	mov	x0, x23
1006ff3ec:     	blr	x8
1006ff3f0:     	b	0x1006fdd84 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0xd9c>
1006ff3f4:     	ldr	q0, [x21, #0x60]
1006ff3f8:     	stur	q0, [x29, #-0xe0]
1006ff3fc:     	ldr	x8, [x21, #0x70]
1006ff400:     	stur	x8, [x29, #-0xd0]
1006ff404:     	stp	xzr, xzr, [x21, #0x68]
1006ff408:     	str	xzr, [x21, #0x60]
1006ff40c:     	mov	w8, #0x7b               ; =123
1006ff410:     	str	w8, [sp, #0x50]
1006ff414:     	b	0x1006fed78 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1d90>
1006ff418:     	mov	x0, x20
1006ff41c:     	bl	0x102497c8c <_MAKE_ITERATOR>
1006ff420:     	str	x0, [sp, #0x50]
1006ff424:     	ldr	x8, [x20]
1006ff428:     	subs	x8, x8, #0x1
1006ff42c:     	str	x8, [x20]
1006ff430:     	b.ne	0x1006ff444 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x245c>
1006ff434:     	ldr	x8, [x20, #0x8]
1006ff438:     	ldr	x8, [x8, #0x30]
1006ff43c:     	mov	x0, x20
1006ff440:     	blr	x8
1006ff444:     	ldr	x8, [sp, #0x50]
1006ff448:     	cbz	x8, 0x1006feacc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1ae4>
1006ff44c:     	mov	x28, #0x0               ; =0
1006ff450:     	b	0x1006ff464 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x247c>
1006ff454:     	mov	x0, x21
1006ff458:     	bl	0x1006f538c <_CONSIDER_THREADING>
1006ff45c:     	mov	x28, x23
1006ff460:     	tbz	w0, #0x0, 0x1006ff670 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2688>
1006ff464:     	ldr	x8, [sp, #0x50]
1006ff468:     	ldr	x8, [x8, #0x8]
1006ff46c:     	ldr	x8, [x8, #0xe0]
1006ff470:     	cbz	x8, 0x1006ff744 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x275c>
1006ff474:     	ldr	x0, [sp, #0x50]
1006ff478:     	blr	x8
1006ff47c:     	cbz	x0, 0x1006ff754 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x276c>
1006ff480:     	mov	x23, x0
1006ff484:     	cbz	x28, 0x1006ff4d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x24f0>
1006ff488:     	ldr	x8, [x28]
1006ff48c:     	subs	x8, x8, #0x1
1006ff490:     	str	x8, [x28]
1006ff494:     	b.ne	0x1006ff4a8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x24c0>
1006ff498:     	mov	x0, x28
1006ff49c:     	ldr	x8, [x28, #0x8]
1006ff4a0:     	ldr	x8, [x8, #0x30]
1006ff4a4:     	blr	x8
1006ff4a8:     	ldr	x8, [x23]
1006ff4ac:     	add	x8, x8, #0x1
1006ff4b0:     	str	x8, [x23]
1006ff4b4:     	ldr	x8, [x28]
1006ff4b8:     	subs	x8, x8, #0x1
1006ff4bc:     	str	x8, [x28]
1006ff4c0:     	b.ne	0x1006ff4e4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x24fc>
1006ff4c4:     	mov	x0, x28
1006ff4c8:     	ldr	x8, [x28, #0x8]
1006ff4cc:     	ldr	x8, [x8, #0x30]
1006ff4d0:     	blr	x8
1006ff4d4:     	b	0x1006ff4e4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x24fc>
1006ff4d8:     	ldr	x8, [x23]
1006ff4dc:     	add	x8, x8, #0x1
1006ff4e0:     	str	x8, [x23]
1006ff4e4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ff4e8:     	ldr	x2, [x8, #0xbf0]
1006ff4ec:     	mov	x0, x21
1006ff4f0:     	mov	x1, x26
1006ff4f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ff4f8:     	cbz	x0, 0x1006ff5e8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2600>
1006ff4fc:     	mov	x28, x0
1006ff500:     	mov	w8, #0x79               ; =121
1006ff504:     	str	w8, [x19, #0x28]
1006ff508:     	mov	x0, x21
1006ff50c:     	mov	x1, x28
1006ff510:     	mov	x2, x23
1006ff514:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006ff518:     	mov	x20, x0
1006ff51c:     	ldr	x8, [x28]
1006ff520:     	subs	x8, x8, #0x1
1006ff524:     	str	x8, [x28]
1006ff528:     	b.ne	0x1006ff53c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2554>
1006ff52c:     	ldr	x8, [x28, #0x8]
1006ff530:     	ldr	x8, [x8, #0x30]
1006ff534:     	mov	x0, x28
1006ff538:     	blr	x8
1006ff53c:     	cbz	x20, 0x1006ff5e8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2600>
1006ff540:     	ldr	x8, [x20]
1006ff544:     	subs	x8, x8, #0x1
1006ff548:     	str	x8, [x20]
1006ff54c:     	b.ne	0x1006ff560 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2578>
1006ff550:     	ldr	x8, [x20, #0x8]
1006ff554:     	ldr	x8, [x8, #0x30]
1006ff558:     	mov	x0, x20
1006ff55c:     	blr	x8
1006ff560:     	mov	w8, #0x7a               ; =122
1006ff564:     	str	w8, [x19, #0x28]
1006ff568:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ff56c:     	ldr	x2, [x8, #0xc00]
1006ff570:     	mov	x0, x21
1006ff574:     	mov	x1, x25
1006ff578:     	mov	x3, x23
1006ff57c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006ff580:     	cbz	x0, 0x1006ff65c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2674>
1006ff584:     	ldr	x8, [x0]
1006ff588:     	subs	x8, x8, #0x1
1006ff58c:     	str	x8, [x0]
1006ff590:     	b.ne	0x1006ff454 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x246c>
1006ff594:     	ldr	x8, [x0, #0x8]
1006ff598:     	ldr	x8, [x8, #0x30]
1006ff59c:     	blr	x8
1006ff5a0:     	b	0x1006ff454 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x246c>
1006ff5a4:     	ldr	q0, [x21, #0x60]
1006ff5a8:     	stur	q0, [x29, #-0xe0]
1006ff5ac:     	ldr	x8, [x21, #0x70]
1006ff5b0:     	stur	x8, [x29, #-0xd0]
1006ff5b4:     	stp	xzr, xzr, [x21, #0x68]
1006ff5b8:     	str	xzr, [x21, #0x60]
1006ff5bc:     	mov	w8, #0x7c               ; =124
1006ff5c0:     	b	0x1006ff410 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2428>
1006ff5c4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ff5c8:     	ldr	x2, [x8, #0xbd0]
1006ff5cc:     	sub	x1, x29, #0xe0
1006ff5d0:     	mov	x0, x21
1006ff5d4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006ff5d8:     	mov	x28, #0x0               ; =0
1006ff5dc:     	mov	x25, #0x0               ; =0
1006ff5e0:     	mov	x26, #0x0               ; =0
1006ff5e4:     	b	0x1006fe9c8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x19e0>
1006ff5e8:     	mov	x8, x21
1006ff5ec:     	ldr	x9, [x8, #0x60]!
1006ff5f0:     	stur	x9, [x29, #-0xe0]
1006ff5f4:     	mov	w20, #0x79              ; =121
1006ff5f8:     	b	0x1006ff680 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2698>
1006ff5fc:     	ldr	q0, [x21, #0x60]
1006ff600:     	stur	q0, [x29, #-0xe0]
1006ff604:     	ldr	x8, [x21, #0x70]
1006ff608:     	stur	x8, [x29, #-0xd0]
1006ff60c:     	stp	xzr, xzr, [x21, #0x68]
1006ff610:     	str	xzr, [x21, #0x60]
1006ff614:     	b	0x1006ff650 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2668>
1006ff618:     	ldr	q0, [x21, #0x60]
1006ff61c:     	stur	q0, [x29, #-0xe0]
1006ff620:     	ldr	x8, [x21, #0x70]
1006ff624:     	stur	x8, [x29, #-0xd0]
1006ff628:     	stp	xzr, xzr, [x21, #0x68]
1006ff62c:     	str	xzr, [x21, #0x60]
1006ff630:     	ldr	x8, [x20]
1006ff634:     	subs	x8, x8, #0x1
1006ff638:     	str	x8, [x20]
1006ff63c:     	b.ne	0x1006ff650 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2668>
1006ff640:     	ldr	x8, [x20, #0x8]
1006ff644:     	ldr	x8, [x8, #0x30]
1006ff648:     	mov	x0, x20
1006ff64c:     	blr	x8
1006ff650:     	mov	w1, #0x7e               ; =126
1006ff654:     	ldr	x9, [sp, #0x70]
1006ff658:     	b	0x1006fe064 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x107c>
1006ff65c:     	mov	x8, x21
1006ff660:     	ldr	x9, [x8, #0x60]!
1006ff664:     	stur	x9, [x29, #-0xe0]
1006ff668:     	mov	w20, #0x7a              ; =122
1006ff66c:     	b	0x1006ff680 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2698>
1006ff670:     	mov	x8, x21
1006ff674:     	ldr	x9, [x8, #0x60]!
1006ff678:     	stur	x9, [x29, #-0xe0]
1006ff67c:     	mov	w20, #0x78              ; =120
1006ff680:     	ldp	x9, x10, [x21, #0x68]
1006ff684:     	stp	xzr, xzr, [x8, #0x8]
1006ff688:     	str	xzr, [x8]
1006ff68c:     	stur	x10, [x29, #-0x70]
1006ff690:     	stp	x9, xzr, [x29, #-0xd8]
1006ff694:     	ldur	q0, [x29, #-0xe0]
1006ff698:     	stur	q0, [x29, #-0x80]
1006ff69c:     	stp	xzr, xzr, [x29, #-0xe0]
1006ff6a0:     	ldr	x8, [x23]
1006ff6a4:     	subs	x8, x8, #0x1
1006ff6a8:     	str	x8, [x23]
1006ff6ac:     	b.ne	0x1006ff6c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x26d8>
1006ff6b0:     	ldr	x8, [x23, #0x8]
1006ff6b4:     	ldr	x8, [x8, #0x30]
1006ff6b8:     	mov	x0, x23
1006ff6bc:     	blr	x8
1006ff6c0:     	mov	x28, x23
1006ff6c4:     	ldr	x9, [sp, #0x50]
1006ff6c8:     	ldr	x8, [x9]
1006ff6cc:     	subs	x8, x8, #0x1
1006ff6d0:     	str	x8, [x9]
1006ff6d4:     	b.ne	0x1006ff6e8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2700>
1006ff6d8:     	ldr	x0, [sp, #0x50]
1006ff6dc:     	ldr	x8, [x0, #0x8]
1006ff6e0:     	ldr	x8, [x8, #0x30]
1006ff6e4:     	blr	x8
1006ff6e8:     	ldur	q0, [x29, #-0x80]
1006ff6ec:     	stur	q0, [x29, #-0xe0]
1006ff6f0:     	ldur	x8, [x29, #-0x70]
1006ff6f4:     	stur	x8, [x29, #-0xd0]
1006ff6f8:     	b	0x1006feaec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1b04>
1006ff6fc:     	ldr	q0, [x21, #0x60]
1006ff700:     	stur	q0, [x29, #-0xe0]
1006ff704:     	ldr	x8, [x21, #0x70]
1006ff708:     	stur	x8, [x29, #-0xd0]
1006ff70c:     	stp	xzr, xzr, [x21, #0x68]
1006ff710:     	str	xzr, [x21, #0x60]
1006ff714:     	mov	w1, #0x7f               ; =127
1006ff718:     	ldr	x9, [sp, #0x70]
1006ff71c:     	b	0x1006fe064 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x107c>
1006ff720:     	mov	w20, #0x76              ; =118
1006ff724:     	ldur	x8, [x29, #-0xd0]
1006ff728:     	cbnz	x8, 0x1006fef00 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1f18>
1006ff72c:     	b	0x1006fef70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1f88>
1006ff730:     	mov	w8, #0x77               ; =119
1006ff734:     	str	w8, [sp, #0x50]
1006ff738:     	ldur	x8, [x29, #-0xd0]
1006ff73c:     	cbnz	x8, 0x1006fec58 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1c70>
1006ff740:     	b	0x1006fec6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x1c84>
1006ff744:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006ff748:     	add	x0, x0, #0x9c7
1006ff74c:     	ldr	x1, [sp, #0x50]
1006ff750:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1006ff754:     	mov	x0, x21
1006ff758:     	bl	0x1006f4acc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006ff75c:     	tbz	w0, #0x0, 0x1006ff7e4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x27fc>
1006ff760:     	cbz	x28, 0x1006ff784 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x279c>
1006ff764:     	ldr	x8, [x28]
1006ff768:     	subs	x8, x8, #0x1
1006ff76c:     	str	x8, [x28]
1006ff770:     	b.ne	0x1006ff784 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x279c>
1006ff774:     	mov	x0, x28
1006ff778:     	ldr	x8, [x28, #0x8]
1006ff77c:     	ldr	x8, [x8, #0x30]
1006ff780:     	blr	x8
1006ff784:     	ldr	x9, [sp, #0x50]
1006ff788:     	ldr	x8, [x9]
1006ff78c:     	subs	x8, x8, #0x1
1006ff790:     	str	x8, [x9]
1006ff794:     	b.ne	0x1006ff7a8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x27c0>
1006ff798:     	ldr	x0, [sp, #0x50]
1006ff79c:     	ldr	x8, [x0, #0x8]
1006ff7a0:     	ldr	x8, [x8, #0x30]
1006ff7a4:     	blr	x8
1006ff7a8:     	mov	w8, #0x77               ; =119
1006ff7ac:     	str	w8, [x19, #0x28]
1006ff7b0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ff7b4:     	ldr	x2, [x8, #0xa50]
1006ff7b8:     	mov	x0, x21
1006ff7bc:     	ldr	x1, [sp, #0x48]
1006ff7c0:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006ff7c4:     	cbnz	x0, 0x1006ff03c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x2054>
1006ff7c8:     	ldr	q0, [x21, #0x60]
1006ff7cc:     	stur	q0, [x29, #-0xe0]
1006ff7d0:     	ldr	x8, [x21, #0x70]
1006ff7d4:     	stur	x8, [x29, #-0xd0]
1006ff7d8:     	stp	xzr, xzr, [x21, #0x68]
1006ff7dc:     	str	xzr, [x21, #0x60]
1006ff7e0:     	b	0x1006ff134 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x214c>
1006ff7e4:     	ldr	q0, [x21, #0x60]
1006ff7e8:     	stur	q0, [x29, #-0xe0]
1006ff7ec:     	ldr	x8, [x21, #0x70]
1006ff7f0:     	stp	xzr, xzr, [x21, #0x68]
1006ff7f4:     	str	xzr, [x21, #0x60]
1006ff7f8:     	stur	x8, [x29, #-0x70]
1006ff7fc:     	ldur	q0, [x29, #-0xe0]
1006ff800:     	stur	q0, [x29, #-0x80]
1006ff804:     	stp	xzr, xzr, [x29, #-0xd8]
1006ff808:     	stur	xzr, [x29, #-0xe0]
1006ff80c:     	mov	w20, #0x78              ; =120
1006ff810:     	cbz	x28, 0x1006ff6c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x26dc>
1006ff814:     	mov	x23, x28
1006ff818:     	ldr	x8, [x23]
1006ff81c:     	subs	x8, x8, #0x1
1006ff820:     	str	x8, [x23]
1006ff824:     	b.ne	0x1006ff6c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x26d8>
1006ff828:     	b	0x1006ff6b0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__7_materialize+0x26c8>

00000001006ff950 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get>:
1006ff950:     	stp	x28, x27, [sp, #-0x60]!
1006ff954:     	stp	x26, x25, [sp, #0x10]
1006ff958:     	stp	x24, x23, [sp, #0x20]
1006ff95c:     	stp	x22, x21, [sp, #0x30]
1006ff960:     	stp	x20, x19, [sp, #0x40]
1006ff964:     	stp	x29, x30, [sp, #0x50]
1006ff968:     	add	x29, sp, #0x50
1006ff96c:     	sub	sp, sp, #0x230
1006ff970:     	mov	x22, x0
1006ff974:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ff978:     	ldr	x8, [x8, #0x10]
1006ff97c:     	ldr	x8, [x8]
1006ff980:     	stur	x8, [x29, #-0x68]
1006ff984:     	ldp	x8, x21, [x2]
1006ff988:     	str	x8, [sp, #0x138]
1006ff98c:     	ldr	x19, [x2, #0x10]
1006ff990:     	stp	xzr, xzr, [x29, #-0xc0]
1006ff994:     	stur	xzr, [x29, #-0xb0]
1006ff998:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ff99c:     	ldr	x24, [x8, #0x8e0]
1006ff9a0:     	cbz	x24, 0x1006ff9e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x90>
1006ff9a4:     	ldr	x8, [x24]
1006ff9a8:     	cmp	x8, #0x2
1006ff9ac:     	b.lt	0x1006ff9bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x6c>
1006ff9b0:     	sub	x8, x8, #0x1
1006ff9b4:     	str	x8, [x24]
1006ff9b8:     	b	0x1006ff9e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x90>
1006ff9bc:     	ldr	x9, [x24, #0x10]
1006ff9c0:     	cbz	x9, 0x1006ffa08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xb8>
1006ff9c4:     	subs	x8, x8, #0x1
1006ff9c8:     	str	x8, [x24]
1006ff9cc:     	b.ne	0x1006ff9e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x90>
1006ff9d0:     	ldr	x8, [x24, #0x8]
1006ff9d4:     	ldr	x8, [x8, #0x30]
1006ff9d8:     	mov	x0, x24
1006ff9dc:     	blr	x8
1006ff9e0:     	adrp	x20, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ff9e4:     	add	x20, x20, #0x830
1006ff9e8:     	ldr	x1, [x20]
1006ff9ec:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006ff9f0:     	ldr	x2, [x8, #0x9d0]
1006ff9f4:     	mov	x0, x22
1006ff9f8:     	mov	w3, #0x8c               ; =140
1006ff9fc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006ffa00:     	mov	x24, x0
1006ffa04:     	str	x0, [x20, #0xb0]
1006ffa08:     	ldr	x9, [x22, #0x38]
1006ffa0c:     	add	x10, x24, #0x58
1006ffa10:     	ldr	x8, [x9, #0x8]
1006ffa14:     	str	x8, [x24, #0x88]
1006ffa18:     	str	x10, [x9, #0x8]
1006ffa1c:     	cbz	x8, 0x1006ffa68 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x118>
1006ffa20:     	ldrb	w9, [x8, #0x45]
1006ffa24:     	cmp	w9, #0x1
1006ffa28:     	b.eq	0x1006ffa48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xf8>
1006ffa2c:     	ldr	x9, [x8, #0x38]
1006ffa30:     	ldr	x10, [x8, #0x20]
1006ffa34:     	ldrsw	x11, [x10, #0xa8]
1006ffa38:     	add	x10, x10, x11, lsl #1
1006ffa3c:     	add	x10, x10, #0xb8
1006ffa40:     	cmp	x9, x10
1006ffa44:     	b.lo	0x1006ffa68 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x118>
1006ffa48:     	ldr	x9, [x24, #0x80]
1006ffa4c:     	cbz	x9, 0x1006ffa68 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x118>
1006ffa50:     	ldr	x8, [x8, #0x28]
1006ffa54:     	str	x8, [x9, #0x10]
1006ffa58:     	cbz	x8, 0x1006ffa68 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x118>
1006ffa5c:     	ldr	x9, [x8]
1006ffa60:     	add	x9, x9, #0x1
1006ffa64:     	str	x9, [x8]
1006ffa68:     	str	wzr, [x24, #0x40]
1006ffa6c:     	ldr	x8, [x24]
1006ffa70:     	add	x8, x8, #0x1
1006ffa74:     	str	x8, [x24]
1006ffa78:     	bl	0x100704000 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$urllib>
1006ffa7c:     	str	x21, [sp, #0xf8]
1006ffa80:     	str	x22, [sp, #0x130]
1006ffa84:     	cbz	x0, 0x1007011d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1880>
1006ffa88:     	mov	x1, x0
1006ffa8c:     	adrp	x27, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ffa90:     	ldr	x2, [x27, #0xc40]
1006ffa94:     	mov	x0, x22
1006ffa98:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ffa9c:     	cbz	x0, 0x1006ffc8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x33c>
1006ffaa0:     	mov	x20, x0
1006ffaa4:     	mov	w8, #0x83               ; =131
1006ffaa8:     	str	w8, [x24, #0x28]
1006ffaac:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ffab0:     	ldr	x2, [x8, #0xc48]
1006ffab4:     	mov	x0, x22
1006ffab8:     	mov	x1, x20
1006ffabc:     	mov	x3, x19
1006ffac0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006ffac4:     	mov	x21, x0
1006ffac8:     	ldr	x8, [x20]
1006ffacc:     	subs	x8, x8, #0x1
1006ffad0:     	str	x8, [x20]
1006ffad4:     	b.eq	0x1006ffb0c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1bc>
1006ffad8:     	cbz	x21, 0x1006ffb20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1d0>
1006ffadc:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ffae0:     	ldr	x2, [x8, #0xc50]
1006ffae4:     	mov	x0, x22
1006ffae8:     	mov	x1, x21
1006ffaec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ffaf0:     	mov	x20, x0
1006ffaf4:     	ldr	x8, [x21]
1006ffaf8:     	subs	x8, x8, #0x1
1006ffafc:     	str	x8, [x21]
1006ffb00:     	b.eq	0x1006ffb2c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1dc>
1006ffb04:     	cbnz	x20, 0x1006ffb40 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1f0>
1006ffb08:     	b	0x1006ffc8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x33c>
1006ffb0c:     	ldr	x8, [x20, #0x8]
1006ffb10:     	ldr	x8, [x8, #0x30]
1006ffb14:     	mov	x0, x20
1006ffb18:     	blr	x8
1006ffb1c:     	cbnz	x21, 0x1006ffadc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x18c>
1006ffb20:     	mov	x9, #0x0                ; =0
1006ffb24:     	mov	x16, #0x0               ; =0
1006ffb28:     	b	0x1006ffc98 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x348>
1006ffb2c:     	ldr	x8, [x21, #0x8]
1006ffb30:     	ldr	x8, [x8, #0x30]
1006ffb34:     	mov	x0, x21
1006ffb38:     	blr	x8
1006ffb3c:     	cbz	x20, 0x1006ffc8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x33c>
1006ffb40:     	mov	w8, #0x83               ; =131
1006ffb44:     	str	w8, [x24, #0x28]
1006ffb48:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ffb4c:     	ldr	x2, [x8, #0xc58]
1006ffb50:     	mov	x0, x22
1006ffb54:     	mov	x1, x20
1006ffb58:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006ffb5c:     	mov	x1, x0
1006ffb60:     	ldr	x8, [x20]
1006ffb64:     	subs	x8, x8, #0x1
1006ffb68:     	str	x8, [x20]
1006ffb6c:     	b.eq	0x1006ffc70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x320>
1006ffb70:     	cbz	x1, 0x1006ffc8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x33c>
1006ffb74:     	adrp	x26, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ffb78:     	ldr	x2, [x26, #0xa68]
1006ffb7c:     	mov	x0, x22
1006ffb80:     	str	x1, [sp, #0xd8]
1006ffb84:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ffb88:     	mov	x21, x0
1006ffb8c:     	cbz	x0, 0x10070023c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x8ec>
1006ffb90:     	bl	0x1006f5144 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$PREFIX>
1006ffb94:     	cbz	x0, 0x1007014b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1b68>
1006ffb98:     	mov	x20, x0
1006ffb9c:     	mov	x0, x22
1006ffba0:     	mov	w1, #0x2                ; =2
1006ffba4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006ffba8:     	mov	x23, x0
1006ffbac:     	ldr	x8, [x20]
1006ffbb0:     	add	x8, x8, #0x1
1006ffbb4:     	str	x8, [x20]
1006ffbb8:     	str	x20, [x0, #0x18]
1006ffbbc:     	bl	0x1006f5020 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$HOST_PREFIX>
1006ffbc0:     	cbz	x0, 0x1007014ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1b9c>
1006ffbc4:     	ldr	x8, [x0]
1006ffbc8:     	add	x8, x8, #0x1
1006ffbcc:     	str	x8, [x0]
1006ffbd0:     	str	x0, [x23, #0x20]
1006ffbd4:     	mov	w8, #0x84               ; =132
1006ffbd8:     	str	w8, [x24, #0x28]
1006ffbdc:     	mov	x0, x22
1006ffbe0:     	mov	x1, x21
1006ffbe4:     	mov	x2, x23
1006ffbe8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006ffbec:     	mov	x20, x0
1006ffbf0:     	ldr	x8, [x21]
1006ffbf4:     	subs	x8, x8, #0x1
1006ffbf8:     	str	x8, [x21]
1006ffbfc:     	b.eq	0x100700244 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x8f4>
1006ffc00:     	ldr	x8, [x23]
1006ffc04:     	subs	x8, x8, #0x1
1006ffc08:     	str	x8, [x23]
1006ffc0c:     	b.eq	0x100700264 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x914>
1006ffc10:     	cbz	x20, 0x100700278 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x928>
1006ffc14:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ffc18:     	ldr	x8, [x8, #0x3a0]
1006ffc1c:     	cmp	x20, x8
1006ffc20:     	ldr	x9, [sp, #0xd8]
1006ffc24:     	b.eq	0x100700310 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x9c0>
1006ffc28:     	mov	w21, #0x0               ; =0
1006ffc2c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ffc30:     	ldr	x8, [x8, #0x380]
1006ffc34:     	cmp	x20, x8
1006ffc38:     	b.eq	0x100700314 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x9c4>
1006ffc3c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ffc40:     	ldr	x8, [x8, #0x388]
1006ffc44:     	cmp	x20, x8
1006ffc48:     	b.eq	0x100700314 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x9c4>
1006ffc4c:     	ldr	x8, [x20, #0x8]
1006ffc50:     	ldr	x9, [x8, #0x60]
1006ffc54:     	cbz	x9, 0x1007002d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x980>
1006ffc58:     	ldr	x9, [x9, #0x48]
1006ffc5c:     	cbz	x9, 0x1007002d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x980>
1006ffc60:     	mov	x0, x20
1006ffc64:     	blr	x9
1006ffc68:     	sxtw	x0, w0
1006ffc6c:     	b	0x100700304 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x9b4>
1006ffc70:     	ldr	x8, [x20, #0x8]
1006ffc74:     	ldr	x8, [x8, #0x30]
1006ffc78:     	mov	x0, x20
1006ffc7c:     	mov	x20, x1
1006ffc80:     	blr	x8
1006ffc84:     	mov	x1, x20
1006ffc88:     	cbnz	x20, 0x1006ffb74 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x224>
1006ffc8c:     	mov	x9, #0x0                ; =0
1006ffc90:     	mov	x16, #0x0               ; =0
1006ffc94:     	mov	x21, #0x0               ; =0
1006ffc98:     	mov	x13, #0x0               ; =0
1006ffc9c:     	mov	x28, #0x0               ; =0
1006ffca0:     	mov	x10, #0x0               ; =0
1006ffca4:     	mov	x27, #0x0               ; =0
1006ffca8:     	mov	x14, #0x0               ; =0
1006ffcac:     	mov	x15, #0x0               ; =0
1006ffcb0:     	mov	x12, #0x0               ; =0
1006ffcb4:     	mov	x26, #0x0               ; =0
1006ffcb8:     	mov	x25, #0x0               ; =0
1006ffcbc:     	ldr	q0, [x22, #0x60]
1006ffcc0:     	stur	q0, [x29, #-0xc0]
1006ffcc4:     	ldr	x8, [x22, #0x70]
1006ffcc8:     	stur	x8, [x29, #-0xb0]
1006ffccc:     	stp	xzr, xzr, [x22, #0x68]
1006ffcd0:     	str	xzr, [x22, #0x60]
1006ffcd4:     	mov	x22, #0x0               ; =0
1006ffcd8:     	mov	w11, #0x2               ; =2
1006ffcdc:     	mov	w1, #0x83               ; =131
1006ffce0:     	stp	x14, x19, [sp, #0x120]
1006ffce4:     	ldur	x23, [x29, #-0xb0]
1006ffce8:     	stp	x13, x15, [sp, #0x110]
1006ffcec:     	str	x16, [sp, #0x108]
1006ffcf0:     	cbz	x23, 0x1006ffd48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3f8>
1006ffcf4:     	ldr	x8, [x23, #0x18]
1006ffcf8:     	cmp	x8, x24
1006ffcfc:     	b.eq	0x1006ffdd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x488>
1006ffd00:     	stp	x11, x12, [sp, #0xe0]
1006ffd04:     	mov	x20, x22
1006ffd08:     	mov	x0, x24
1006ffd0c:     	mov	x22, x10
1006ffd10:     	mov	x19, x21
1006ffd14:     	mov	x21, x28
1006ffd18:     	mov	x28, x27
1006ffd1c:     	mov	x27, x26
1006ffd20:     	mov	x26, x25
1006ffd24:     	mov	x25, x9
1006ffd28:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ffd2c:     	str	x23, [x0, #0x10]
1006ffd30:     	ldr	x8, [x23]
1006ffd34:     	add	x8, x8, #0x1
1006ffd38:     	str	x8, [x23]
1006ffd3c:     	ldur	x8, [x29, #-0xb0]
1006ffd40:     	cbnz	x8, 0x1006ffd7c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x42c>
1006ffd44:     	b	0x1006ffda4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x454>
1006ffd48:     	stp	x11, x12, [sp, #0xe0]
1006ffd4c:     	mov	x20, x22
1006ffd50:     	mov	x0, x24
1006ffd54:     	mov	x22, x10
1006ffd58:     	mov	x19, x21
1006ffd5c:     	mov	x21, x28
1006ffd60:     	mov	x28, x27
1006ffd64:     	mov	x27, x26
1006ffd68:     	mov	x26, x25
1006ffd6c:     	mov	x25, x9
1006ffd70:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ffd74:     	ldur	x8, [x29, #-0xb0]
1006ffd78:     	cbz	x8, 0x1006ffda4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x454>
1006ffd7c:     	ldr	x9, [x8]
1006ffd80:     	subs	x9, x9, #0x1
1006ffd84:     	str	x9, [x8]
1006ffd88:     	b.ne	0x1006ffda4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x454>
1006ffd8c:     	ldr	x9, [x8, #0x8]
1006ffd90:     	ldr	x9, [x9, #0x30]
1006ffd94:     	mov	x23, x0
1006ffd98:     	mov	x0, x8
1006ffd9c:     	blr	x9
1006ffda0:     	mov	x0, x23
1006ffda4:     	stur	x0, [x29, #-0xb0]
1006ffda8:     	mov	x9, x25
1006ffdac:     	mov	x25, x26
1006ffdb0:     	mov	x26, x27
1006ffdb4:     	mov	x27, x28
1006ffdb8:     	mov	x28, x21
1006ffdbc:     	mov	x21, x19
1006ffdc0:     	mov	x10, x22
1006ffdc4:     	mov	x22, x20
1006ffdc8:     	ldp	x11, x12, [sp, #0xe0]
1006ffdcc:     	ldp	x13, x15, [sp, #0x110]
1006ffdd0:     	ldr	x14, [sp, #0x120]
1006ffdd4:     	ldr	x16, [sp, #0x108]
1006ffdd8:     	stp	x16, xzr, [sp, #0x80]
1006ffddc:     	str	x21, [sp, #0xf0]
1006ffde0:     	stp	x13, x21, [sp, #0x70]
1006ffde4:     	mov	x21, x28
1006ffde8:     	stp	x10, x28, [sp, #0x60]
1006ffdec:     	str	x10, [sp, #0x100]
1006ffdf0:     	mov	x28, x27
1006ffdf4:     	stp	x14, x27, [sp, #0x50]
1006ffdf8:     	stp	x12, x15, [sp, #0x40]
1006ffdfc:     	mov	x19, x12
1006ffe00:     	stp	x26, x22, [sp, #0x30]
1006ffe04:     	mov	x27, x26
1006ffe08:     	mov	x26, x25
1006ffe0c:     	stp	x11, x25, [sp, #0x20]
1006ffe10:     	mov	x25, x9
1006ffe14:     	ldr	x8, [sp, #0x128]
1006ffe18:     	stp	x8, x9, [sp, #0x10]
1006ffe1c:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1006ffe20:     	add	x1, x1, #0x2f9
1006ffe24:     	ldr	x23, [sp, #0xf8]
1006ffe28:     	ldr	x8, [sp, #0x138]
1006ffe2c:     	stp	x8, x23, [sp]
1006ffe30:     	mov	x0, x24
1006ffe34:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006ffe38:     	adrp	x20, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ffe3c:     	ldr	x0, [x20, #0x8e0]
1006ffe40:     	cmp	x24, x0
1006ffe44:     	b.ne	0x1006ffe68 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x518>
1006ffe48:     	ldr	x8, [x0]
1006ffe4c:     	subs	x8, x8, #0x1
1006ffe50:     	str	x8, [x0]
1006ffe54:     	b.ne	0x1006ffe64 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x514>
1006ffe58:     	ldr	x8, [x0, #0x8]
1006ffe5c:     	ldr	x8, [x8, #0x30]
1006ffe60:     	blr	x8
1006ffe64:     	str	xzr, [x20, #0x8e0]
1006ffe68:     	ldr	x8, [sp, #0x130]
1006ffe6c:     	ldr	x8, [x8, #0x38]
1006ffe70:     	ldr	x9, [x8, #0x8]
1006ffe74:     	ldp	x20, x9, [x9, #0x28]
1006ffe78:     	str	x9, [x8, #0x8]
1006ffe7c:     	mov	w8, #-0x1               ; =-1
1006ffe80:     	str	w8, [x20, #0x40]
1006ffe84:     	ldr	x0, [x20, #0x10]
1006ffe88:     	cbz	x0, 0x1006ffea0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x550>
1006ffe8c:     	str	xzr, [x20, #0x10]
1006ffe90:     	ldr	x8, [x0]
1006ffe94:     	subs	x8, x8, #0x1
1006ffe98:     	str	x8, [x0]
1006ffe9c:     	b.eq	0x100700218 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x8c8>
1006ffea0:     	ldr	x8, [x20]
1006ffea4:     	subs	x8, x8, #0x1
1006ffea8:     	str	x8, [x20]
1006ffeac:     	ldr	x24, [sp, #0x138]
1006ffeb0:     	b.ne	0x1006ffec4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x574>
1006ffeb4:     	ldr	x8, [x20, #0x8]
1006ffeb8:     	ldr	x8, [x8, #0x30]
1006ffebc:     	mov	x0, x20
1006ffec0:     	blr	x8
1006ffec4:     	str	xzr, [x20, #0x88]
1006ffec8:     	ldur	q0, [x29, #-0xc0]
1006ffecc:     	str	q0, [sp, #0x140]
1006ffed0:     	ldur	x8, [x29, #-0xb0]
1006ffed4:     	str	x8, [sp, #0x150]
1006ffed8:     	stp	xzr, xzr, [x29, #-0xc0]
1006ffedc:     	stur	xzr, [x29, #-0xb0]
1006ffee0:     	cbz	x25, 0x1006fff04 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x5b4>
1006ffee4:     	ldr	x8, [x25]
1006ffee8:     	subs	x8, x8, #0x1
1006ffeec:     	str	x8, [x25]
1006ffef0:     	b.ne	0x1006fff04 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x5b4>
1006ffef4:     	ldr	x8, [x25, #0x8]
1006ffef8:     	ldr	x8, [x8, #0x30]
1006ffefc:     	mov	x0, x25
1006fff00:     	blr	x8
1006fff04:     	cbz	x26, 0x1006fff28 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x5d8>
1006fff08:     	ldr	x8, [x26]
1006fff0c:     	subs	x8, x8, #0x1
1006fff10:     	str	x8, [x26]
1006fff14:     	b.ne	0x1006fff28 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x5d8>
1006fff18:     	ldr	x8, [x26, #0x8]
1006fff1c:     	ldr	x8, [x8, #0x30]
1006fff20:     	mov	x0, x26
1006fff24:     	blr	x8
1006fff28:     	cbz	x27, 0x1006fff4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x5fc>
1006fff2c:     	ldr	x8, [x27]
1006fff30:     	subs	x8, x8, #0x1
1006fff34:     	str	x8, [x27]
1006fff38:     	b.ne	0x1006fff4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x5fc>
1006fff3c:     	ldr	x8, [x27, #0x8]
1006fff40:     	ldr	x8, [x8, #0x30]
1006fff44:     	mov	x0, x27
1006fff48:     	blr	x8
1006fff4c:     	cbz	x22, 0x1006fff70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x620>
1006fff50:     	ldr	x8, [x22]
1006fff54:     	subs	x8, x8, #0x1
1006fff58:     	str	x8, [x22]
1006fff5c:     	b.ne	0x1006fff70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x620>
1006fff60:     	ldr	x8, [x22, #0x8]
1006fff64:     	ldr	x8, [x8, #0x30]
1006fff68:     	mov	x0, x22
1006fff6c:     	blr	x8
1006fff70:     	mov	x25, x21
1006fff74:     	cbz	x19, 0x1006fff98 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x648>
1006fff78:     	ldr	x8, [x19]
1006fff7c:     	subs	x8, x8, #0x1
1006fff80:     	str	x8, [x19]
1006fff84:     	b.ne	0x1006fff98 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x648>
1006fff88:     	ldr	x8, [x19, #0x8]
1006fff8c:     	ldr	x8, [x8, #0x30]
1006fff90:     	mov	x0, x19
1006fff94:     	blr	x8
1006fff98:     	ldr	x21, [sp, #0xf0]
1006fff9c:     	ldr	x0, [sp, #0x118]
1006fffa0:     	cbz	x0, 0x1006fffc0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x670>
1006fffa4:     	ldr	x8, [x0]
1006fffa8:     	subs	x8, x8, #0x1
1006fffac:     	str	x8, [x0]
1006fffb0:     	b.ne	0x1006fffc0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x670>
1006fffb4:     	ldr	x8, [x0, #0x8]
1006fffb8:     	ldr	x8, [x8, #0x30]
1006fffbc:     	blr	x8
1006fffc0:     	ldp	x0, x19, [sp, #0x120]
1006fffc4:     	cbz	x0, 0x1006fffe4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x694>
1006fffc8:     	ldr	x8, [x0]
1006fffcc:     	subs	x8, x8, #0x1
1006fffd0:     	str	x8, [x0]
1006fffd4:     	b.ne	0x1006fffe4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x694>
1006fffd8:     	ldr	x8, [x0, #0x8]
1006fffdc:     	ldr	x8, [x8, #0x30]
1006fffe0:     	blr	x8
1006fffe4:     	ldr	x22, [sp, #0x130]
1006fffe8:     	cbz	x28, 0x10070000c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x6bc>
1006fffec:     	ldr	x8, [x28]
1006ffff0:     	subs	x8, x8, #0x1
1006ffff4:     	str	x8, [x28]
1006ffff8:     	b.ne	0x10070000c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x6bc>
1006ffffc:     	ldr	x8, [x28, #0x8]
100700000:     	ldr	x8, [x8, #0x30]
100700004:     	mov	x0, x28
100700008:     	blr	x8
10070000c:     	ldr	x0, [sp, #0x100]
100700010:     	cbz	x0, 0x100700030 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x6e0>
100700014:     	ldr	x8, [x0]
100700018:     	subs	x8, x8, #0x1
10070001c:     	str	x8, [x0]
100700020:     	b.ne	0x100700030 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x6e0>
100700024:     	ldr	x8, [x0, #0x8]
100700028:     	ldr	x8, [x8, #0x30]
10070002c:     	blr	x8
100700030:     	cbz	x25, 0x100700054 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x704>
100700034:     	ldr	x8, [x25]
100700038:     	subs	x8, x8, #0x1
10070003c:     	str	x8, [x25]
100700040:     	b.ne	0x100700054 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x704>
100700044:     	ldr	x8, [x25, #0x8]
100700048:     	ldr	x8, [x8, #0x30]
10070004c:     	mov	x0, x25
100700050:     	blr	x8
100700054:     	ldr	x0, [sp, #0x110]
100700058:     	cbz	x0, 0x100700078 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x728>
10070005c:     	ldr	x8, [x0]
100700060:     	subs	x8, x8, #0x1
100700064:     	str	x8, [x0]
100700068:     	b.ne	0x100700078 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x728>
10070006c:     	ldr	x8, [x0, #0x8]
100700070:     	ldr	x8, [x8, #0x30]
100700074:     	blr	x8
100700078:     	cbz	x21, 0x10070009c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x74c>
10070007c:     	ldr	x8, [x21]
100700080:     	subs	x8, x8, #0x1
100700084:     	str	x8, [x21]
100700088:     	b.ne	0x10070009c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x74c>
10070008c:     	ldr	x8, [x21, #0x8]
100700090:     	ldr	x8, [x8, #0x30]
100700094:     	mov	x0, x21
100700098:     	blr	x8
10070009c:     	ldr	x0, [sp, #0x108]
1007000a0:     	cbz	x0, 0x1007000c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x770>
1007000a4:     	ldr	x8, [x0]
1007000a8:     	subs	x8, x8, #0x1
1007000ac:     	str	x8, [x0]
1007000b0:     	b.ne	0x1007000c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x770>
1007000b4:     	ldr	x8, [x0, #0x8]
1007000b8:     	ldr	x8, [x8, #0x30]
1007000bc:     	blr	x8
1007000c0:     	ldr	q0, [sp, #0x140]
1007000c4:     	stur	q0, [x29, #-0xc0]
1007000c8:     	ldr	x8, [sp, #0x150]
1007000cc:     	stur	x8, [x29, #-0xb0]
1007000d0:     	ldr	x8, [x24]
1007000d4:     	subs	x8, x8, #0x1
1007000d8:     	str	x8, [x24]
1007000dc:     	b.eq	0x1007001c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x874>
1007000e0:     	ldr	x8, [x23]
1007000e4:     	subs	x8, x8, #0x1
1007000e8:     	str	x8, [x23]
1007000ec:     	b.eq	0x1007001e4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x894>
1007000f0:     	ldr	x8, [x19]
1007000f4:     	subs	x8, x8, #0x1
1007000f8:     	str	x8, [x19]
1007000fc:     	b.eq	0x100700204 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x8b4>
100700100:     	ldur	x8, [x29, #-0xb0]
100700104:     	ldp	x0, x20, [x22, #0x60]
100700108:     	ldr	x19, [x22, #0x70]
10070010c:     	ldur	q0, [x29, #-0xc0]
100700110:     	str	q0, [x22, #0x60]
100700114:     	str	x8, [x22, #0x70]
100700118:     	cbz	x0, 0x100700138 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x7e8>
10070011c:     	ldr	x8, [x0]
100700120:     	subs	x8, x8, #0x1
100700124:     	str	x8, [x0]
100700128:     	b.ne	0x100700138 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x7e8>
10070012c:     	ldr	x8, [x0, #0x8]
100700130:     	ldr	x8, [x8, #0x30]
100700134:     	blr	x8
100700138:     	cbz	x20, 0x10070015c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x80c>
10070013c:     	ldr	x8, [x20]
100700140:     	subs	x8, x8, #0x1
100700144:     	str	x8, [x20]
100700148:     	b.ne	0x10070015c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x80c>
10070014c:     	ldr	x8, [x20, #0x8]
100700150:     	ldr	x8, [x8, #0x30]
100700154:     	mov	x0, x20
100700158:     	blr	x8
10070015c:     	mov	x0, #0x0                ; =0
100700160:     	cbz	x19, 0x10070018c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x83c>
100700164:     	ldr	x8, [x19]
100700168:     	subs	x8, x8, #0x1
10070016c:     	str	x8, [x19]
100700170:     	b.ne	0x10070018c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x83c>
100700174:     	ldr	x8, [x19, #0x8]
100700178:     	ldr	x8, [x8, #0x30]
10070017c:     	mov	x20, x0
100700180:     	mov	x0, x19
100700184:     	blr	x8
100700188:     	mov	x0, x20
10070018c:     	ldur	x8, [x29, #-0x68]
100700190:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100700194:     	ldr	x9, [x9, #0x10]
100700198:     	ldr	x9, [x9]
10070019c:     	cmp	x9, x8
1007001a0:     	b.ne	0x100701e6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x251c>
1007001a4:     	add	sp, sp, #0x230
1007001a8:     	ldp	x29, x30, [sp, #0x50]
1007001ac:     	ldp	x20, x19, [sp, #0x40]
1007001b0:     	ldp	x22, x21, [sp, #0x30]
1007001b4:     	ldp	x24, x23, [sp, #0x20]
1007001b8:     	ldp	x26, x25, [sp, #0x10]
1007001bc:     	ldp	x28, x27, [sp], #0x60
1007001c0:     	ret
1007001c4:     	ldr	x8, [x24, #0x8]
1007001c8:     	ldr	x8, [x8, #0x30]
1007001cc:     	mov	x0, x24
1007001d0:     	blr	x8
1007001d4:     	ldr	x8, [x23]
1007001d8:     	subs	x8, x8, #0x1
1007001dc:     	str	x8, [x23]
1007001e0:     	b.ne	0x1007000f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x7a0>
1007001e4:     	ldr	x8, [x23, #0x8]
1007001e8:     	ldr	x8, [x8, #0x30]
1007001ec:     	mov	x0, x23
1007001f0:     	blr	x8
1007001f4:     	ldr	x8, [x19]
1007001f8:     	subs	x8, x8, #0x1
1007001fc:     	str	x8, [x19]
100700200:     	b.ne	0x100700100 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x7b0>
100700204:     	ldr	x8, [x19, #0x8]
100700208:     	ldr	x8, [x8, #0x30]
10070020c:     	mov	x0, x19
100700210:     	blr	x8
100700214:     	b	0x100700100 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x7b0>
100700218:     	ldr	x8, [x0, #0x8]
10070021c:     	ldr	x8, [x8, #0x30]
100700220:     	blr	x8
100700224:     	ldr	x8, [x20]
100700228:     	subs	x8, x8, #0x1
10070022c:     	str	x8, [x20]
100700230:     	ldr	x24, [sp, #0x138]
100700234:     	b.ne	0x1006ffec4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x574>
100700238:     	b	0x1006ffeb4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x564>
10070023c:     	mov	x16, #0x0               ; =0
100700240:     	b	0x100700280 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x930>
100700244:     	ldr	x8, [x21, #0x8]
100700248:     	ldr	x8, [x8, #0x30]
10070024c:     	mov	x0, x21
100700250:     	blr	x8
100700254:     	ldr	x8, [x23]
100700258:     	subs	x8, x8, #0x1
10070025c:     	str	x8, [x23]
100700260:     	b.ne	0x1006ffc10 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2c0>
100700264:     	ldr	x8, [x23, #0x8]
100700268:     	ldr	x8, [x8, #0x30]
10070026c:     	mov	x0, x23
100700270:     	blr	x8
100700274:     	cbnz	x20, 0x1006ffc14 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2c4>
100700278:     	mov	x16, #0x0               ; =0
10070027c:     	mov	x21, #0x0               ; =0
100700280:     	mov	x13, #0x0               ; =0
100700284:     	mov	x28, #0x0               ; =0
100700288:     	mov	x10, #0x0               ; =0
10070028c:     	mov	x27, #0x0               ; =0
100700290:     	mov	x14, #0x0               ; =0
100700294:     	mov	x15, #0x0               ; =0
100700298:     	mov	x12, #0x0               ; =0
10070029c:     	mov	x26, #0x0               ; =0
1007002a0:     	mov	x25, #0x0               ; =0
1007002a4:     	ldr	q0, [x22, #0x60]
1007002a8:     	stur	q0, [x29, #-0xc0]
1007002ac:     	ldr	x8, [x22, #0x70]
1007002b0:     	stur	x8, [x29, #-0xb0]
1007002b4:     	stp	xzr, xzr, [x22, #0x68]
1007002b8:     	str	xzr, [x22, #0x60]
1007002bc:     	mov	x22, #0x0               ; =0
1007002c0:     	mov	w11, #0x2               ; =2
1007002c4:     	mov	w1, #0x84               ; =132
1007002c8:     	ldr	x9, [sp, #0xd8]
1007002cc:     	b	0x1006ffce0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x390>
1007002d0:     	ldr	x9, [x8, #0x70]
1007002d4:     	cbz	x9, 0x1007002ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x99c>
1007002d8:     	ldr	x9, [x9]
1007002dc:     	cbz	x9, 0x1007002ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x99c>
1007002e0:     	mov	x0, x20
1007002e4:     	blr	x9
1007002e8:     	b	0x100700304 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x9b4>
1007002ec:     	ldr	x8, [x8, #0x68]
1007002f0:     	cbz	x8, 0x1007008d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xf80>
1007002f4:     	ldr	x8, [x8]
1007002f8:     	cbz	x8, 0x1007008d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xf80>
1007002fc:     	mov	x0, x20
100700300:     	blr	x8
100700304:     	cmp	x0, #0x0
100700308:     	ldr	x9, [sp, #0xd8]
10070030c:     	b.le	0x1007008c8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xf78>
100700310:     	mov	w21, #0x1               ; =1
100700314:     	ldr	x8, [x20]
100700318:     	subs	x8, x8, #0x1
10070031c:     	str	x8, [x20]
100700320:     	b.ne	0x100700338 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x9e8>
100700324:     	ldr	x8, [x20, #0x8]
100700328:     	ldr	x8, [x8, #0x30]
10070032c:     	mov	x0, x20
100700330:     	blr	x8
100700334:     	ldr	x9, [sp, #0xd8]
100700338:     	cbz	w21, 0x100700398 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xa48>
10070033c:     	cmn	w21, #0x1
100700340:     	b.ne	0x1007006b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xd68>
100700344:     	mov	x16, #0x0               ; =0
100700348:     	mov	x21, #0x0               ; =0
10070034c:     	mov	x13, #0x0               ; =0
100700350:     	mov	x28, #0x0               ; =0
100700354:     	mov	x10, #0x0               ; =0
100700358:     	mov	x27, #0x0               ; =0
10070035c:     	mov	x14, #0x0               ; =0
100700360:     	mov	x15, #0x0               ; =0
100700364:     	mov	x12, #0x0               ; =0
100700368:     	mov	x26, #0x0               ; =0
10070036c:     	mov	x25, #0x0               ; =0
100700370:     	ldr	q0, [x22, #0x60]
100700374:     	stur	q0, [x29, #-0xc0]
100700378:     	ldr	x8, [x22, #0x70]
10070037c:     	stur	x8, [x29, #-0xb0]
100700380:     	stp	xzr, xzr, [x22, #0x68]
100700384:     	str	xzr, [x22, #0x60]
100700388:     	mov	x22, #0x0               ; =0
10070038c:     	mov	w11, #0x2               ; =2
100700390:     	mov	w1, #0x84               ; =132
100700394:     	b	0x1006ffce0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x390>
100700398:     	mov	x26, #0x0               ; =0
10070039c:     	mov	x25, #0x0               ; =0
1007003a0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007003a4:     	ldr	x8, [x8, #0x380]
1007003a8:     	ldr	x9, [x8]
1007003ac:     	add	x9, x9, #0x1
1007003b0:     	str	x9, [x8]
1007003b4:     	ldr	x8, [x22, #0x38]
1007003b8:     	ldr	x9, [x8, #0x8]
1007003bc:     	ldp	x20, x9, [x9, #0x28]
1007003c0:     	str	x9, [x8, #0x8]
1007003c4:     	mov	w8, #-0x1               ; =-1
1007003c8:     	str	w8, [x20, #0x40]
1007003cc:     	ldr	x0, [x20, #0x10]
1007003d0:     	ldr	x23, [sp, #0xf8]
1007003d4:     	ldr	x24, [sp, #0x138]
1007003d8:     	cbz	x0, 0x1007003fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xaac>
1007003dc:     	str	xzr, [x20, #0x10]
1007003e0:     	ldr	x8, [x0]
1007003e4:     	subs	x8, x8, #0x1
1007003e8:     	str	x8, [x0]
1007003ec:     	b.ne	0x1007003fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xaac>
1007003f0:     	ldr	x8, [x0, #0x8]
1007003f4:     	ldr	x8, [x8, #0x30]
1007003f8:     	blr	x8
1007003fc:     	ldr	x8, [x20]
100700400:     	subs	x8, x8, #0x1
100700404:     	str	x8, [x20]
100700408:     	b.ne	0x10070041c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xacc>
10070040c:     	ldr	x8, [x20, #0x8]
100700410:     	ldr	x8, [x8, #0x30]
100700414:     	mov	x0, x20
100700418:     	blr	x8
10070041c:     	stp	xzr, xzr, [sp, #0x108]
100700420:     	mov	x21, #0x0               ; =0
100700424:     	mov	x28, #0x0               ; =0
100700428:     	str	xzr, [sp, #0x100]
10070042c:     	mov	x27, #0x0               ; =0
100700430:     	stp	xzr, xzr, [sp, #0x118]
100700434:     	str	xzr, [sp, #0xe8]
100700438:     	mov	x22, #0x0               ; =0
10070043c:     	str	xzr, [x20, #0x88]
100700440:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100700444:     	ldr	x0, [x0, #0x380]
100700448:     	ldr	x9, [sp, #0xd8]
10070044c:     	ldr	x8, [x9]
100700450:     	subs	x8, x8, #0x1
100700454:     	str	x8, [x9]
100700458:     	mov	x20, x0
10070045c:     	b.ne	0x100700474 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xb24>
100700460:     	ldr	x8, [x9, #0x8]
100700464:     	ldr	x8, [x8, #0x30]
100700468:     	mov	x0, x9
10070046c:     	blr	x8
100700470:     	mov	x0, x20
100700474:     	cbz	x25, 0x10070049c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xb4c>
100700478:     	ldr	x8, [x25]
10070047c:     	subs	x8, x8, #0x1
100700480:     	str	x8, [x25]
100700484:     	b.ne	0x10070049c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xb4c>
100700488:     	ldr	x8, [x25, #0x8]
10070048c:     	ldr	x8, [x8, #0x30]
100700490:     	mov	x0, x25
100700494:     	blr	x8
100700498:     	mov	x0, x20
10070049c:     	cbz	x26, 0x1007004c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xb74>
1007004a0:     	ldr	x8, [x26]
1007004a4:     	subs	x8, x8, #0x1
1007004a8:     	str	x8, [x26]
1007004ac:     	b.ne	0x1007004c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xb74>
1007004b0:     	ldr	x8, [x26, #0x8]
1007004b4:     	ldr	x8, [x8, #0x30]
1007004b8:     	mov	x0, x26
1007004bc:     	blr	x8
1007004c0:     	mov	x0, x20
1007004c4:     	cbz	x22, 0x1007004ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xb9c>
1007004c8:     	ldr	x8, [x22]
1007004cc:     	subs	x8, x8, #0x1
1007004d0:     	str	x8, [x22]
1007004d4:     	b.ne	0x1007004ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xb9c>
1007004d8:     	ldr	x8, [x22, #0x8]
1007004dc:     	ldr	x8, [x8, #0x30]
1007004e0:     	mov	x0, x22
1007004e4:     	blr	x8
1007004e8:     	mov	x0, x20
1007004ec:     	ldr	x9, [sp, #0xe8]
1007004f0:     	cbz	x9, 0x100700518 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xbc8>
1007004f4:     	ldr	x8, [x9]
1007004f8:     	subs	x8, x8, #0x1
1007004fc:     	str	x8, [x9]
100700500:     	b.ne	0x100700518 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xbc8>
100700504:     	ldr	x8, [x9, #0x8]
100700508:     	ldr	x8, [x8, #0x30]
10070050c:     	mov	x0, x9
100700510:     	blr	x8
100700514:     	mov	x0, x20
100700518:     	ldr	x9, [sp, #0x118]
10070051c:     	cbz	x9, 0x100700544 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xbf4>
100700520:     	ldr	x8, [x9]
100700524:     	subs	x8, x8, #0x1
100700528:     	str	x8, [x9]
10070052c:     	b.ne	0x100700544 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xbf4>
100700530:     	ldr	x8, [x9, #0x8]
100700534:     	ldr	x8, [x8, #0x30]
100700538:     	mov	x0, x9
10070053c:     	blr	x8
100700540:     	mov	x0, x20
100700544:     	ldr	x9, [sp, #0x120]
100700548:     	cbz	x9, 0x100700570 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xc20>
10070054c:     	ldr	x8, [x9]
100700550:     	subs	x8, x8, #0x1
100700554:     	str	x8, [x9]
100700558:     	b.ne	0x100700570 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xc20>
10070055c:     	ldr	x8, [x9, #0x8]
100700560:     	ldr	x8, [x8, #0x30]
100700564:     	mov	x0, x9
100700568:     	blr	x8
10070056c:     	mov	x0, x20
100700570:     	cbz	x27, 0x100700598 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xc48>
100700574:     	ldr	x8, [x27]
100700578:     	subs	x8, x8, #0x1
10070057c:     	str	x8, [x27]
100700580:     	b.ne	0x100700598 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xc48>
100700584:     	ldr	x8, [x27, #0x8]
100700588:     	ldr	x8, [x8, #0x30]
10070058c:     	mov	x0, x27
100700590:     	blr	x8
100700594:     	mov	x0, x20
100700598:     	ldr	x9, [sp, #0x100]
10070059c:     	cbz	x9, 0x1007005c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xc74>
1007005a0:     	ldr	x8, [x9]
1007005a4:     	subs	x8, x8, #0x1
1007005a8:     	str	x8, [x9]
1007005ac:     	b.ne	0x1007005c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xc74>
1007005b0:     	ldr	x8, [x9, #0x8]
1007005b4:     	ldr	x8, [x8, #0x30]
1007005b8:     	mov	x0, x9
1007005bc:     	blr	x8
1007005c0:     	mov	x0, x20
1007005c4:     	cbz	x28, 0x1007005ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xc9c>
1007005c8:     	ldr	x8, [x28]
1007005cc:     	subs	x8, x8, #0x1
1007005d0:     	str	x8, [x28]
1007005d4:     	b.ne	0x1007005ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xc9c>
1007005d8:     	ldr	x8, [x28, #0x8]
1007005dc:     	ldr	x8, [x8, #0x30]
1007005e0:     	mov	x0, x28
1007005e4:     	blr	x8
1007005e8:     	mov	x0, x20
1007005ec:     	ldr	x9, [sp, #0x110]
1007005f0:     	cbz	x9, 0x100700618 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xcc8>
1007005f4:     	ldr	x8, [x9]
1007005f8:     	subs	x8, x8, #0x1
1007005fc:     	str	x8, [x9]
100700600:     	b.ne	0x100700618 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xcc8>
100700604:     	ldr	x8, [x9, #0x8]
100700608:     	ldr	x8, [x8, #0x30]
10070060c:     	mov	x0, x9
100700610:     	blr	x8
100700614:     	mov	x0, x20
100700618:     	cbz	x21, 0x100700640 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xcf0>
10070061c:     	ldr	x8, [x21]
100700620:     	subs	x8, x8, #0x1
100700624:     	str	x8, [x21]
100700628:     	b.ne	0x100700640 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xcf0>
10070062c:     	ldr	x8, [x21, #0x8]
100700630:     	ldr	x8, [x8, #0x30]
100700634:     	mov	x0, x21
100700638:     	blr	x8
10070063c:     	mov	x0, x20
100700640:     	ldr	x9, [sp, #0x108]
100700644:     	cbz	x9, 0x10070066c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xd1c>
100700648:     	ldr	x8, [x9]
10070064c:     	subs	x8, x8, #0x1
100700650:     	str	x8, [x9]
100700654:     	b.ne	0x10070066c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xd1c>
100700658:     	ldr	x8, [x9, #0x8]
10070065c:     	ldr	x8, [x8, #0x30]
100700660:     	mov	x0, x9
100700664:     	blr	x8
100700668:     	mov	x0, x20
10070066c:     	ldr	x8, [x24]
100700670:     	subs	x8, x8, #0x1
100700674:     	str	x8, [x24]
100700678:     	b.ne	0x100700690 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xd40>
10070067c:     	ldr	x8, [x24, #0x8]
100700680:     	ldr	x8, [x8, #0x30]
100700684:     	mov	x0, x24
100700688:     	blr	x8
10070068c:     	mov	x0, x20
100700690:     	ldr	x8, [x23]
100700694:     	subs	x8, x8, #0x1
100700698:     	str	x8, [x23]
10070069c:     	b.ne	0x100700164 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x814>
1007006a0:     	ldr	x8, [x23, #0x8]
1007006a4:     	ldr	x8, [x8, #0x30]
1007006a8:     	mov	x0, x23
1007006ac:     	blr	x8
1007006b0:     	mov	x0, x20
1007006b4:     	b	0x100700164 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x814>
1007006b8:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
1007006bc:     	cbz	x0, 0x1007019d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2088>
1007006c0:     	mov	x20, x0
1007006c4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007006c8:     	ldr	x0, [x8, #0x9d8]
1007006cc:     	ldr	x21, [x0, #0x20]
1007006d0:     	ldrb	w8, [x21, #0xa]
1007006d4:     	cbz	w8, 0x100701a08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x20b8>
1007006d8:     	ldr	w8, [x21, #0xc]
1007006dc:     	cbnz	w8, 0x1007006f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xda4>
1007006e0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007006e4:     	ldr	w8, [x9, #0x828]
1007006e8:     	add	w10, w8, #0x1
1007006ec:     	str	w10, [x9, #0x828]
1007006f0:     	str	w8, [x21, #0xc]
1007006f4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007006f8:     	ldr	w10, [x9, #0x860]
1007006fc:     	cmp	w8, w10
100700700:     	b.ne	0x100700710 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xdc0>
100700704:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700708:     	ldr	x0, [x8, #0x8f0]
10070070c:     	b	0x100700730 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xde0>
100700710:     	str	w8, [x9, #0x860]
100700714:     	adrp	x23, 0x1025fe000 <__MergedGlobals.106+0x340>
100700718:     	add	x23, x23, #0x8f0
10070071c:     	ldr	x1, [x23, #0x370]
100700720:     	ldr	x2, [x1, #0x18]
100700724:     	mov	x0, x21
100700728:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10070072c:     	str	x0, [x23]
100700730:     	tbnz	x0, #0x3f, 0x100701aa8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2158>
100700734:     	ldrb	w8, [x21, #0x9]
100700738:     	mov	w9, #0x1                ; =1
10070073c:     	lsl	x8, x9, x8
100700740:     	add	x8, x21, x8
100700744:     	add	x23, x8, #0x20
100700748:     	add	x8, x23, x0, lsl #4
10070074c:     	ldr	x1, [x8, #0x8]
100700750:     	cbz	x1, 0x100701a7c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x212c>
100700754:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700758:     	ldr	x2, [x8, #0xc68]
10070075c:     	mov	x0, x22
100700760:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100700764:     	cbz	x0, 0x100700bb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1260>
100700768:     	mov	x21, x0
10070076c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700770:     	ldr	x2, [x8, #0xc70]
100700774:     	mov	x0, x22
100700778:     	ldr	x1, [sp, #0xf8]
10070077c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100700780:     	cbz	x0, 0x100700864 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xf14>
100700784:     	mov	x25, x0
100700788:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10070078c:     	add	x28, x28, #0xf78
100700790:     	ldr	x2, [x28, #0x10]
100700794:     	mov	x0, x22
100700798:     	mov	x1, x25
10070079c:     	mov	x3, #0x0                ; =0
1007007a0:     	bl	0x1006f9080 <_LOOKUP_SUBSCRIPT_CONST>
1007007a4:     	mov	x23, x0
1007007a8:     	ldr	x8, [x25]
1007007ac:     	subs	x8, x8, #0x1
1007007b0:     	str	x8, [x25]
1007007b4:     	b.ne	0x1007007c8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xe78>
1007007b8:     	ldr	x8, [x25, #0x8]
1007007bc:     	ldr	x8, [x8, #0x30]
1007007c0:     	mov	x0, x25
1007007c4:     	blr	x8
1007007c8:     	cbz	x23, 0x100700864 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xf14>
1007007cc:     	mov	w8, #0x88               ; =136
1007007d0:     	str	w8, [x24, #0x28]
1007007d4:     	mov	x0, x22
1007007d8:     	mov	x1, x21
1007007dc:     	mov	x2, x23
1007007e0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007007e4:     	mov	x25, x0
1007007e8:     	ldr	x8, [x21]
1007007ec:     	subs	x8, x8, #0x1
1007007f0:     	str	x8, [x21]
1007007f4:     	b.eq	0x1007008dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xf8c>
1007007f8:     	ldr	x8, [x23]
1007007fc:     	subs	x8, x8, #0x1
100700800:     	str	x8, [x23]
100700804:     	b.eq	0x1007008fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xfac>
100700808:     	cbz	x25, 0x100700910 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xfc0>
10070080c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700810:     	ldr	x2, [x8, #0xc78]
100700814:     	mov	x0, x22
100700818:     	mov	x1, x25
10070081c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100700820:     	mov	x21, x0
100700824:     	ldr	x8, [x25]
100700828:     	subs	x8, x8, #0x1
10070082c:     	str	x8, [x25]
100700830:     	b.ne	0x100700844 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xef4>
100700834:     	ldr	x8, [x25, #0x8]
100700838:     	ldr	x8, [x8, #0x30]
10070083c:     	mov	x0, x25
100700840:     	blr	x8
100700844:     	ldr	x23, [sp, #0xf8]
100700848:     	cbz	x21, 0x100700bb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1260>
10070084c:     	mov	x0, x21
100700850:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
100700854:     	cmp	w0, #0x1
100700858:     	b.eq	0x100700930 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xfe0>
10070085c:     	cmn	w0, #0x1
100700860:     	b.ne	0x100700a24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x10d4>
100700864:     	ldr	q0, [x22, #0x60]
100700868:     	stur	q0, [x29, #-0xc0]
10070086c:     	ldr	x8, [x22, #0x70]
100700870:     	stur	x8, [x29, #-0xb0]
100700874:     	stp	xzr, xzr, [x22, #0x68]
100700878:     	str	xzr, [x22, #0x60]
10070087c:     	ldr	x8, [x21]
100700880:     	subs	x8, x8, #0x1
100700884:     	str	x8, [x21]
100700888:     	b.ne	0x10070089c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xf4c>
10070088c:     	ldr	x8, [x21, #0x8]
100700890:     	ldr	x8, [x8, #0x30]
100700894:     	mov	x0, x21
100700898:     	blr	x8
10070089c:     	stp	xzr, xzr, [sp, #0x108]
1007008a0:     	stp	xzr, xzr, [sp, #0xe8]
1007008a4:     	mov	x28, #0x0               ; =0
1007008a8:     	str	xzr, [sp, #0x100]
1007008ac:     	mov	x27, #0x0               ; =0
1007008b0:     	stp	xzr, xzr, [sp, #0x118]
1007008b4:     	stp	xzr, xzr, [sp, #0xc8]
1007008b8:     	mov	x25, #0x0               ; =0
1007008bc:     	str	wzr, [sp, #0xb8]
1007008c0:     	str	xzr, [sp, #0xe0]
1007008c4:     	b	0x100700bf0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12a0>
1007008c8:     	csetm	w21, ne
1007008cc:     	b	0x100700314 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x9c4>
1007008d0:     	mov	w21, #0x1               ; =1
1007008d4:     	ldr	x9, [sp, #0xd8]
1007008d8:     	b	0x100700314 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x9c4>
1007008dc:     	ldr	x8, [x21, #0x8]
1007008e0:     	ldr	x8, [x8, #0x30]
1007008e4:     	mov	x0, x21
1007008e8:     	blr	x8
1007008ec:     	ldr	x8, [x23]
1007008f0:     	subs	x8, x8, #0x1
1007008f4:     	str	x8, [x23]
1007008f8:     	b.ne	0x100700808 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xeb8>
1007008fc:     	ldr	x8, [x23, #0x8]
100700900:     	ldr	x8, [x8, #0x30]
100700904:     	mov	x0, x23
100700908:     	blr	x8
10070090c:     	cbnz	x25, 0x10070080c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xebc>
100700910:     	stp	xzr, xzr, [sp, #0x108]
100700914:     	stp	xzr, xzr, [sp, #0xe8]
100700918:     	mov	x28, #0x0               ; =0
10070091c:     	str	xzr, [sp, #0x100]
100700920:     	mov	x27, #0x0               ; =0
100700924:     	stp	xzr, xzr, [sp, #0x118]
100700928:     	stp	xzr, xzr, [sp, #0xc8]
10070092c:     	b	0x100700bd0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1280>
100700930:     	ldr	x8, [x21]
100700934:     	subs	x8, x8, #0x1
100700938:     	str	x8, [x21]
10070093c:     	b.ne	0x100700950 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1000>
100700940:     	ldr	x8, [x21, #0x8]
100700944:     	ldr	x8, [x8, #0x30]
100700948:     	mov	x0, x21
10070094c:     	blr	x8
100700950:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700954:     	ldr	x2, [x8, #0xc80]
100700958:     	mov	x0, x22
10070095c:     	mov	x1, x23
100700960:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100700964:     	cbz	x0, 0x100700bb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1260>
100700968:     	mov	x23, x0
10070096c:     	ldr	x2, [x28, #0x160]
100700970:     	mov	x0, x22
100700974:     	mov	x1, x23
100700978:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070097c:     	mov	x21, x0
100700980:     	ldr	x8, [x23]
100700984:     	subs	x8, x8, #0x1
100700988:     	str	x8, [x23]
10070098c:     	b.ne	0x1007009a0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1050>
100700990:     	ldr	x8, [x23, #0x8]
100700994:     	ldr	x8, [x8, #0x30]
100700998:     	mov	x0, x23
10070099c:     	blr	x8
1007009a0:     	cbz	x21, 0x100700bb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1260>
1007009a4:     	mov	w8, #0x88               ; =136
1007009a8:     	str	w8, [x24, #0x28]
1007009ac:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007009b0:     	ldr	x2, [x8, #0xc88]
1007009b4:     	mov	x0, x22
1007009b8:     	mov	x1, x21
1007009bc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007009c0:     	mov	x23, x0
1007009c4:     	ldr	x8, [x21]
1007009c8:     	subs	x8, x8, #0x1
1007009cc:     	str	x8, [x21]
1007009d0:     	b.ne	0x1007009e4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1094>
1007009d4:     	ldr	x8, [x21, #0x8]
1007009d8:     	ldr	x8, [x8, #0x30]
1007009dc:     	mov	x0, x21
1007009e0:     	blr	x8
1007009e4:     	cbz	x23, 0x100700bb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1260>
1007009e8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007009ec:     	ldr	x1, [x8, #0xc90]
1007009f0:     	mov	x0, x23
1007009f4:     	bl	0x10243c8a8 <_RICH_COMPARE_NE_OBJECT_OBJECT_UNICODE>
1007009f8:     	mov	x21, x0
1007009fc:     	ldr	x8, [x23]
100700a00:     	subs	x8, x8, #0x1
100700a04:     	str	x8, [x23]
100700a08:     	b.ne	0x100700a1c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x10cc>
100700a0c:     	ldr	x8, [x23, #0x8]
100700a10:     	ldr	x8, [x8, #0x30]
100700a14:     	mov	x0, x23
100700a18:     	blr	x8
100700a1c:     	ldr	x23, [sp, #0xf8]
100700a20:     	cbz	x21, 0x100700bb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1260>
100700a24:     	sub	x10, x29, #0xa0
100700a28:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
100700a2c:     	add	x28, x28, #0xc98
100700a30:     	ldr	x8, [x28, #0x10]
100700a34:     	mov	w9, #0x88               ; =136
100700a38:     	str	w9, [x24, #0x28]
100700a3c:     	ldr	q0, [x28]
100700a40:     	stur	q0, [x10, #0x8]
100700a44:     	stur	x21, [x29, #-0xa0]
100700a48:     	stur	x8, [x29, #-0x88]
100700a4c:     	sub	x2, x29, #0xa0
100700a50:     	mov	x0, x22
100700a54:     	mov	x1, x20
100700a58:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100700a5c:     	ldr	x8, [x21]
100700a60:     	subs	x8, x8, #0x1
100700a64:     	str	x8, [x21]
100700a68:     	b.ne	0x100700a84 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1134>
100700a6c:     	ldr	x8, [x21, #0x8]
100700a70:     	ldr	x8, [x8, #0x30]
100700a74:     	mov	x20, x0
100700a78:     	mov	x0, x21
100700a7c:     	blr	x8
100700a80:     	mov	x0, x20
100700a84:     	cbz	x0, 0x100700bb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1260>
100700a88:     	ldr	x8, [x0]
100700a8c:     	subs	x8, x8, #0x1
100700a90:     	str	x8, [x0]
100700a94:     	b.ne	0x100700aa4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1154>
100700a98:     	ldr	x8, [x0, #0x8]
100700a9c:     	ldr	x8, [x8, #0x30]
100700aa0:     	blr	x8
100700aa4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700aa8:     	ldr	x2, [x8, #0xc80]
100700aac:     	mov	x0, x22
100700ab0:     	mov	x1, x23
100700ab4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100700ab8:     	cbz	x0, 0x100701334 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x19e4>
100700abc:     	mov	x21, x0
100700ac0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100700ac4:     	add	x8, x8, #0xf78
100700ac8:     	ldr	x2, [x8, #0x160]
100700acc:     	mov	x0, x22
100700ad0:     	mov	x1, x21
100700ad4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100700ad8:     	mov	x20, x0
100700adc:     	ldr	x8, [x21]
100700ae0:     	subs	x8, x8, #0x1
100700ae4:     	str	x8, [x21]
100700ae8:     	b.ne	0x100700afc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x11ac>
100700aec:     	ldr	x8, [x21, #0x8]
100700af0:     	ldr	x8, [x8, #0x30]
100700af4:     	mov	x0, x21
100700af8:     	blr	x8
100700afc:     	cbz	x20, 0x100701334 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x19e4>
100700b00:     	mov	w8, #0x89               ; =137
100700b04:     	str	w8, [x24, #0x28]
100700b08:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700b0c:     	ldr	x2, [x8, #0xcb0]
100700b10:     	mov	x0, x22
100700b14:     	mov	x1, x20
100700b18:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100700b1c:     	mov	x25, x0
100700b20:     	ldr	x8, [x20]
100700b24:     	subs	x8, x8, #0x1
100700b28:     	str	x8, [x20]
100700b2c:     	b.ne	0x100700b40 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x11f0>
100700b30:     	ldr	x8, [x20, #0x8]
100700b34:     	ldr	x8, [x8, #0x30]
100700b38:     	mov	x0, x20
100700b3c:     	blr	x8
100700b40:     	cbz	x25, 0x100701498 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1b48>
100700b44:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
100700b48:     	cbz	x0, 0x1007020f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x27a8>
100700b4c:     	mov	x20, x0
100700b50:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100700b54:     	ldr	x9, [x9, #0x380]
100700b58:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100700b5c:     	ldr	x8, [x8, #0x3a0]
100700b60:     	cmp	x25, x8
100700b64:     	b.eq	0x100701574 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c24>
100700b68:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100700b6c:     	ldr	x21, [x21, #0x3a0]
100700b70:     	mov	x22, x9
100700b74:     	cmp	x25, x9
100700b78:     	b.eq	0x1007015c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c74>
100700b7c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100700b80:     	ldr	x8, [x8, #0x388]
100700b84:     	cmp	x25, x8
100700b88:     	b.eq	0x1007015c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c74>
100700b8c:     	ldr	x8, [x25, #0x8]
100700b90:     	ldr	x9, [x8, #0x60]
100700b94:     	cbz	x9, 0x100701580 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c30>
100700b98:     	ldr	x9, [x9, #0x48]
100700b9c:     	cbz	x9, 0x100701580 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c30>
100700ba0:     	mov	x0, x25
100700ba4:     	blr	x9
100700ba8:     	sxtw	x0, w0
100700bac:     	b	0x1007015b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c64>
100700bb0:     	stp	xzr, xzr, [sp, #0x108]
100700bb4:     	stp	xzr, xzr, [sp, #0xe8]
100700bb8:     	mov	x28, #0x0               ; =0
100700bbc:     	str	xzr, [sp, #0x100]
100700bc0:     	mov	x27, #0x0               ; =0
100700bc4:     	stp	xzr, xzr, [sp, #0x118]
100700bc8:     	stp	xzr, xzr, [sp, #0xc8]
100700bcc:     	mov	x25, #0x0               ; =0
100700bd0:     	str	wzr, [sp, #0xb8]
100700bd4:     	str	xzr, [sp, #0xe0]
100700bd8:     	ldr	q0, [x22, #0x60]
100700bdc:     	stur	q0, [x29, #-0xc0]
100700be0:     	ldr	x8, [x22, #0x70]
100700be4:     	stur	x8, [x29, #-0xb0]
100700be8:     	stp	xzr, xzr, [x22, #0x68]
100700bec:     	str	xzr, [x22, #0x60]
100700bf0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100700bf4:     	ldr	x8, [x8, #0x380]
100700bf8:     	str	x8, [sp, #0xb0]
100700bfc:     	mov	w8, #0x1                ; =1
100700c00:     	str	w8, [sp, #0xa8]
100700c04:     	mov	w21, #0x88              ; =136
100700c08:     	ldur	q0, [x29, #-0xc0]
100700c0c:     	stur	q0, [x29, #-0x100]
100700c10:     	ldur	x8, [x29, #-0xb0]
100700c14:     	stur	x8, [x29, #-0xf0]
100700c18:     	stp	xzr, xzr, [x29, #-0xb8]
100700c1c:     	stur	xzr, [x29, #-0xc0]
100700c20:     	ldr	x22, [sp, #0x130]
100700c24:     	ldr	x9, [x22, #0x140]
100700c28:     	cbz	x9, 0x100700c38 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12e8>
100700c2c:     	ldr	x8, [x9]
100700c30:     	add	x8, x8, #0x1
100700c34:     	str	x8, [x9]
100700c38:     	str	x9, [sp, #0xc0]
100700c3c:     	ldur	x20, [x29, #-0xf0]
100700c40:     	mov	x0, x24
100700c44:     	mov	x1, x21
100700c48:     	bl	0x102443930 <_MAKE_TRACEBACK>
100700c4c:     	ldp	x21, x23, [sp, #0xf0]
100700c50:     	ldr	x26, [sp, #0xd0]
100700c54:     	cbz	x20, 0x100700c68 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1318>
100700c58:     	str	x20, [x0, #0x10]
100700c5c:     	ldr	x8, [x20]
100700c60:     	add	x8, x8, #0x1
100700c64:     	str	x8, [x20]
100700c68:     	ldur	x8, [x29, #-0xf0]
100700c6c:     	cbz	x8, 0x100700c98 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1348>
100700c70:     	ldr	x9, [x8]
100700c74:     	subs	x9, x9, #0x1
100700c78:     	str	x9, [x8]
100700c7c:     	b.ne	0x100700c98 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1348>
100700c80:     	ldr	x9, [x8, #0x8]
100700c84:     	ldr	x9, [x9, #0x30]
100700c88:     	mov	x20, x0
100700c8c:     	mov	x0, x8
100700c90:     	blr	x9
100700c94:     	mov	x0, x20
100700c98:     	stur	x0, [x29, #-0xf0]
100700c9c:     	sub	x1, x29, #0x100
100700ca0:     	mov	x0, x22
100700ca4:     	bl	0x1006f5428 <_PUBLISH_CURRENT_EXCEPTION>
100700ca8:     	ldr	x8, [x22, #0x140]
100700cac:     	ldr	x20, [x8, #0x8]
100700cb0:     	bl	0x1006f935c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$CollaborationError>
100700cb4:     	cbz	x0, 0x1007019f0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x20a0>
100700cb8:     	mov	x2, x0
100700cbc:     	mov	x0, x22
100700cc0:     	mov	x1, x20
100700cc4:     	bl	0x1006f5568 <_EXCEPTION_MATCH_BOOL>
100700cc8:     	cbz	w0, 0x100700cf4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x13a4>
100700ccc:     	cmn	w0, #0x1
100700cd0:     	b.ne	0x100700d40 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x13f0>
100700cd4:     	ldr	q0, [x22, #0x60]
100700cd8:     	stur	q0, [x29, #-0xc0]
100700cdc:     	ldr	x8, [x22, #0x70]
100700ce0:     	stur	x8, [x29, #-0xb0]
100700ce4:     	stp	xzr, xzr, [x22, #0x68]
100700ce8:     	str	xzr, [x22, #0x60]
100700cec:     	mov	w1, #0xb3               ; =179
100700cf0:     	b	0x100700d34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x13e4>
100700cf4:     	ldr	x8, [x22, #0x140]
100700cf8:     	ldr	x1, [x8, #0x8]
100700cfc:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700d00:     	ldr	x2, [x8, #0xe00]
100700d04:     	mov	x0, x22
100700d08:     	bl	0x1006f5568 <_EXCEPTION_MATCH_BOOL>
100700d0c:     	cbz	w0, 0x100700dcc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x147c>
100700d10:     	cmn	w0, #0x1
100700d14:     	b.ne	0x100700e04 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x14b4>
100700d18:     	ldr	q0, [x22, #0x60]
100700d1c:     	stur	q0, [x29, #-0xc0]
100700d20:     	ldr	x8, [x22, #0x70]
100700d24:     	stur	x8, [x29, #-0xb0]
100700d28:     	stp	xzr, xzr, [x22, #0x68]
100700d2c:     	str	xzr, [x22, #0x60]
100700d30:     	mov	w1, #0xb7               ; =183
100700d34:     	ldr	x9, [sp, #0xd8]
100700d38:     	ldr	x23, [sp, #0xc0]
100700d3c:     	b	0x1007012c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1970>
100700d40:     	ldr	x20, [x22, #0x140]
100700d44:     	ldr	x8, [x20]
100700d48:     	add	x8, x8, #0x1
100700d4c:     	str	x8, [x20]
100700d50:     	ldr	w8, [sp, #0xb8]
100700d54:     	tbz	w8, #0x0, 0x100700da0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1450>
100700d58:     	cbz	x23, 0x100700e6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x151c>
100700d5c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700d60:     	ldr	x2, [x8, #0xdf8]
100700d64:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100700d68:     	ldr	x3, [x3, #0x3a0]
100700d6c:     	mov	x0, x22
100700d70:     	mov	x1, x23
100700d74:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100700d78:     	tbz	w0, #0x0, 0x100700ec8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1578>
100700d7c:     	ldr	x8, [x20]
100700d80:     	subs	x8, x8, #0x1
100700d84:     	str	x8, [x20]
100700d88:     	b.ne	0x100700e38 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x14e8>
100700d8c:     	ldr	x8, [x20, #0x8]
100700d90:     	ldr	x8, [x8, #0x30]
100700d94:     	mov	x0, x20
100700d98:     	blr	x8
100700d9c:     	b	0x100700e38 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x14e8>
100700da0:     	ldr	w8, [sp, #0xa8]
100700da4:     	tbnz	w8, #0x0, 0x100700fb4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1664>
100700da8:     	ldr	x0, [sp, #0xb0]
100700dac:     	ldr	x8, [x0, #0x8]
100700db0:     	ldr	x9, [x8, #0x60]
100700db4:     	cbz	x9, 0x100700ef0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x15a0>
100700db8:     	ldr	x9, [x9, #0x48]
100700dbc:     	cbz	x9, 0x100700ef0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x15a0>
100700dc0:     	blr	x9
100700dc4:     	sxtw	x0, w0
100700dc8:     	b	0x100700fb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1660>
100700dcc:     	sub	x1, x29, #0xc0
100700dd0:     	mov	x0, x22
100700dd4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100700dd8:     	tbz	w0, #0x0, 0x100701e58 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2508>
100700ddc:     	mov	w1, #0x0                ; =0
100700de0:     	ldr	x23, [sp, #0xc0]
100700de4:     	ldur	x8, [x29, #-0xb0]
100700de8:     	cbz	x8, 0x1007012bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x196c>
100700dec:     	ldr	x9, [x8, #0x18]
100700df0:     	cmp	x9, x24
100700df4:     	b.ne	0x1007012bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x196c>
100700df8:     	ldr	w8, [x8, #0x24]
100700dfc:     	str	w8, [x24, #0x28]
100700e00:     	b	0x1007012bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x196c>
100700e04:     	ldr	x0, [sp, #0xb0]
100700e08:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
100700e0c:     	cbz	w0, 0x100700f08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x15b8>
100700e10:     	cbz	x23, 0x100701174 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1824>
100700e14:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700e18:     	ldr	x2, [x8, #0xdf8]
100700e1c:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100700e20:     	ldr	x3, [x3, #0x3a0]
100700e24:     	mov	x0, x22
100700e28:     	mov	x1, x23
100700e2c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100700e30:     	ldr	x9, [sp, #0xd8]
100700e34:     	tbz	w0, #0x0, 0x100701150 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1800>
100700e38:     	ldr	x0, [x22, #0x140]
100700e3c:     	ldr	x8, [sp, #0xc0]
100700e40:     	str	x8, [x22, #0x140]
100700e44:     	cbz	x0, 0x100700f58 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1608>
100700e48:     	ldr	x8, [x0]
100700e4c:     	subs	x8, x8, #0x1
100700e50:     	str	x8, [x0]
100700e54:     	ldr	x24, [sp, #0x138]
100700e58:     	b.ne	0x100700f5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x160c>
100700e5c:     	ldr	x8, [x0, #0x8]
100700e60:     	ldr	x8, [x8, #0x30]
100700e64:     	blr	x8
100700e68:     	b	0x100700f5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x160c>
100700e6c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700e70:     	ldr	x2, [x8, #0xdd0]
100700e74:     	sub	x1, x29, #0xc0
100700e78:     	mov	x0, x22
100700e7c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100700e80:     	ldur	x8, [x29, #-0xc0]
100700e84:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100700e88:     	ldr	x9, [x9, #0x388]
100700e8c:     	cmp	x8, x9
100700e90:     	ldr	x23, [sp, #0xc0]
100700e94:     	b.eq	0x100700eb4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1564>
100700e98:     	cbz	x8, 0x100700eb4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1564>
100700e9c:     	sub	x8, x29, #0xc0
100700ea0:     	sub	x1, x29, #0xc0
100700ea4:     	orr	x2, x8, #0x8
100700ea8:     	add	x3, x8, #0x10
100700eac:     	mov	x0, x22
100700eb0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100700eb4:     	ldur	x1, [x29, #-0xb8]
100700eb8:     	ldr	x0, [x22, #0x140]
100700ebc:     	bl	0x1006f4f50 <_CHAIN_EXCEPTION>
100700ec0:     	mov	w1, #0xb6               ; =182
100700ec4:     	b	0x1007010f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x17a4>
100700ec8:     	ldr	q0, [x22, #0x60]
100700ecc:     	stur	q0, [x29, #-0xc0]
100700ed0:     	ldr	x8, [x22, #0x70]
100700ed4:     	stur	x8, [x29, #-0xb0]
100700ed8:     	stp	xzr, xzr, [x22, #0x68]
100700edc:     	str	xzr, [x22, #0x60]
100700ee0:     	mov	w1, #0xb6               ; =182
100700ee4:     	ldr	x9, [sp, #0xd8]
100700ee8:     	ldr	x23, [sp, #0xc0]
100700eec:     	b	0x1007010f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x17a8>
100700ef0:     	ldr	x9, [x8, #0x70]
100700ef4:     	cbz	x9, 0x100700f98 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1648>
100700ef8:     	ldr	x9, [x9]
100700efc:     	cbz	x9, 0x100700f98 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1648>
100700f00:     	blr	x9
100700f04:     	b	0x100700fb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1660>
100700f08:     	cbz	x23, 0x100701264 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1914>
100700f0c:     	mov	w8, #0xb9               ; =185
100700f10:     	str	w8, [x24, #0x28]
100700f14:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700f18:     	add	x8, x8, #0xde8
100700f1c:     	ldr	x2, [x8]
100700f20:     	ldr	x8, [x8, #0x20]
100700f24:     	add	x3, x8, #0x18
100700f28:     	mov	x0, x22
100700f2c:     	mov	x1, x23
100700f30:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100700f34:     	cbz	x0, 0x1007013fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1aac>
100700f38:     	ldr	x8, [x0]
100700f3c:     	subs	x8, x8, #0x1
100700f40:     	str	x8, [x0]
100700f44:     	b.ne	0x100700e14 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x14c4>
100700f48:     	ldr	x8, [x0, #0x8]
100700f4c:     	ldr	x8, [x8, #0x30]
100700f50:     	blr	x8
100700f54:     	b	0x100700e14 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x14c4>
100700f58:     	ldr	x24, [sp, #0x138]
100700f5c:     	ldr	x0, [x22, #0x38]
100700f60:     	bl	0x1006f0800 <_popFrameStack>
100700f64:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100700f68:     	ldr	x0, [x0, #0x3a0]
100700f6c:     	ldr	x8, [x0]
100700f70:     	add	x8, x8, #0x1
100700f74:     	str	x8, [x0]
100700f78:     	ldr	x22, [sp, #0xc8]
100700f7c:     	ldr	x9, [sp, #0xd8]
100700f80:     	ldr	x8, [x9]
100700f84:     	subs	x8, x8, #0x1
100700f88:     	str	x8, [x9]
100700f8c:     	mov	x20, x0
100700f90:     	b.ne	0x100700474 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xb24>
100700f94:     	b	0x100700460 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xb10>
100700f98:     	ldr	x8, [x8, #0x68]
100700f9c:     	cbz	x8, 0x100700d58 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1408>
100700fa0:     	ldr	x8, [x8]
100700fa4:     	cbz	x8, 0x100700d58 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1408>
100700fa8:     	ldr	x0, [sp, #0xb0]
100700fac:     	blr	x8
100700fb0:     	cbnz	x0, 0x100700d58 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1408>
100700fb4:     	cbz	x23, 0x10070109c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x174c>
100700fb8:     	str	x20, [sp, #0xb8]
100700fbc:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700fc0:     	ldr	x2, [x8, #0xde8]
100700fc4:     	mov	x0, x22
100700fc8:     	mov	x1, x23
100700fcc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100700fd0:     	cbz	x0, 0x10070121c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x18cc>
100700fd4:     	str	x0, [sp, #0xb0]
100700fd8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700fdc:     	ldr	x2, [x8, #0xdf0]
100700fe0:     	mov	x0, x22
100700fe4:     	ldr	x20, [sp, #0xb8]
100700fe8:     	mov	x1, x20
100700fec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100700ff0:     	cbz	x0, 0x100701244 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x18f4>
100700ff4:     	str	x0, [sp, #0xa8]
100700ff8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100700ffc:     	ldr	x2, [x8, #0xab8]
100701000:     	mov	x0, x22
100701004:     	mov	x1, x20
100701008:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070100c:     	cbz	x0, 0x100701390 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1a40>
100701010:     	mov	w8, #0xb5               ; =181
100701014:     	str	w8, [x24, #0x28]
100701018:     	ldp	x8, x20, [sp, #0xa8]
10070101c:     	stp	x8, x0, [x29, #-0x80]
100701020:     	str	x0, [sp, #0xa0]
100701024:     	sub	x2, x29, #0x80
100701028:     	mov	x0, x22
10070102c:     	mov	x1, x20
100701030:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100701034:     	str	x0, [sp, #0x98]
100701038:     	ldr	x8, [x20]
10070103c:     	subs	x8, x8, #0x1
100701040:     	str	x8, [x20]
100701044:     	b.eq	0x10070141c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1acc>
100701048:     	ldr	x0, [sp, #0xa8]
10070104c:     	ldr	x8, [x0]
100701050:     	subs	x8, x8, #0x1
100701054:     	str	x8, [x0]
100701058:     	b.eq	0x100701440 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1af0>
10070105c:     	ldr	x0, [sp, #0xa0]
100701060:     	ldr	x8, [x0]
100701064:     	subs	x8, x8, #0x1
100701068:     	str	x8, [x0]
10070106c:     	ldr	x20, [sp, #0xb8]
100701070:     	b.eq	0x100701464 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1b14>
100701074:     	ldr	x0, [sp, #0x98]
100701078:     	cbz	x0, 0x100701478 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1b28>
10070107c:     	ldr	x8, [x0]
100701080:     	subs	x8, x8, #0x1
100701084:     	str	x8, [x0]
100701088:     	b.ne	0x100700d5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x140c>
10070108c:     	ldr	x8, [x0, #0x8]
100701090:     	ldr	x8, [x8, #0x30]
100701094:     	blr	x8
100701098:     	b	0x100700d5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x140c>
10070109c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007010a0:     	ldr	x2, [x8, #0xdd0]
1007010a4:     	sub	x1, x29, #0xc0
1007010a8:     	mov	x0, x22
1007010ac:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007010b0:     	ldur	x8, [x29, #-0xc0]
1007010b4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007010b8:     	ldr	x9, [x9, #0x388]
1007010bc:     	cmp	x8, x9
1007010c0:     	ldr	x23, [sp, #0xc0]
1007010c4:     	b.eq	0x1007010e4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1794>
1007010c8:     	cbz	x8, 0x1007010e4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1794>
1007010cc:     	sub	x8, x29, #0xc0
1007010d0:     	sub	x1, x29, #0xc0
1007010d4:     	orr	x2, x8, #0x8
1007010d8:     	add	x3, x8, #0x10
1007010dc:     	mov	x0, x22
1007010e0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007010e4:     	ldur	x1, [x29, #-0xb8]
1007010e8:     	ldr	x0, [x22, #0x140]
1007010ec:     	bl	0x1006f4f50 <_CHAIN_EXCEPTION>
1007010f0:     	mov	w1, #0xb5               ; =181
1007010f4:     	ldr	x9, [sp, #0xd8]
1007010f8:     	ldur	q0, [x29, #-0xc0]
1007010fc:     	stur	q0, [x29, #-0x80]
100701100:     	ldur	x8, [x29, #-0xb0]
100701104:     	stur	x8, [x29, #-0x70]
100701108:     	stp	xzr, xzr, [x29, #-0xb8]
10070110c:     	stur	xzr, [x29, #-0xc0]
100701110:     	ldr	x8, [x20]
100701114:     	subs	x8, x8, #0x1
100701118:     	str	x8, [x20]
10070111c:     	b.ne	0x10070113c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x17ec>
100701120:     	ldr	x8, [x20, #0x8]
100701124:     	ldr	x8, [x8, #0x30]
100701128:     	mov	x0, x20
10070112c:     	mov	x20, x1
100701130:     	blr	x8
100701134:     	mov	x1, x20
100701138:     	ldr	x9, [sp, #0xd8]
10070113c:     	ldur	q0, [x29, #-0x80]
100701140:     	stur	q0, [x29, #-0xc0]
100701144:     	ldur	x8, [x29, #-0x70]
100701148:     	stur	x8, [x29, #-0xb0]
10070114c:     	b	0x1007012c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1970>
100701150:     	ldr	q0, [x22, #0x60]
100701154:     	stur	q0, [x29, #-0xc0]
100701158:     	ldr	x8, [x22, #0x70]
10070115c:     	stur	x8, [x29, #-0xb0]
100701160:     	stp	xzr, xzr, [x22, #0x68]
100701164:     	str	xzr, [x22, #0x60]
100701168:     	mov	w1, #0xba               ; =186
10070116c:     	ldr	x23, [sp, #0xc0]
100701170:     	b	0x1007012c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1970>
100701174:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100701178:     	ldr	x2, [x8, #0xdd0]
10070117c:     	sub	x1, x29, #0xc0
100701180:     	mov	x0, x22
100701184:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100701188:     	ldur	x8, [x29, #-0xc0]
10070118c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100701190:     	ldr	x9, [x9, #0x388]
100701194:     	cmp	x8, x9
100701198:     	ldr	x23, [sp, #0xc0]
10070119c:     	b.eq	0x1007011bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x186c>
1007011a0:     	cbz	x8, 0x1007011bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x186c>
1007011a4:     	sub	x8, x29, #0xc0
1007011a8:     	sub	x1, x29, #0xc0
1007011ac:     	orr	x2, x8, #0x8
1007011b0:     	add	x3, x8, #0x10
1007011b4:     	mov	x0, x22
1007011b8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007011bc:     	ldur	x1, [x29, #-0xb8]
1007011c0:     	ldr	x0, [x22, #0x140]
1007011c4:     	bl	0x1006f4f50 <_CHAIN_EXCEPTION>
1007011c8:     	mov	w1, #0xba               ; =186
1007011cc:     	b	0x1007012bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x196c>
1007011d0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007011d4:     	ldr	x2, [x8, #0xc38]
1007011d8:     	sub	x1, x29, #0xc0
1007011dc:     	mov	x0, x22
1007011e0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007011e4:     	mov	x9, #0x0                ; =0
1007011e8:     	mov	x16, #0x0               ; =0
1007011ec:     	mov	x21, #0x0               ; =0
1007011f0:     	mov	x13, #0x0               ; =0
1007011f4:     	mov	x28, #0x0               ; =0
1007011f8:     	mov	x10, #0x0               ; =0
1007011fc:     	mov	x27, #0x0               ; =0
100701200:     	mov	x14, #0x0               ; =0
100701204:     	mov	x15, #0x0               ; =0
100701208:     	mov	x12, #0x0               ; =0
10070120c:     	mov	x22, #0x0               ; =0
100701210:     	mov	x26, #0x0               ; =0
100701214:     	mov	x25, #0x0               ; =0
100701218:     	b	0x1006ffcd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x388>
10070121c:     	ldr	q0, [x22, #0x60]
100701220:     	stur	q0, [x29, #-0xc0]
100701224:     	ldr	x8, [x22, #0x70]
100701228:     	stur	x8, [x29, #-0xb0]
10070122c:     	stp	xzr, xzr, [x22, #0x68]
100701230:     	str	xzr, [x22, #0x60]
100701234:     	mov	w1, #0xb5               ; =181
100701238:     	ldr	x9, [sp, #0xd8]
10070123c:     	ldp	x20, x23, [sp, #0xb8]
100701240:     	b	0x1007010f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x17a8>
100701244:     	ldr	q0, [x22, #0x60]
100701248:     	stur	q0, [x29, #-0xc0]
10070124c:     	ldr	x8, [x22, #0x70]
100701250:     	stur	x8, [x29, #-0xb0]
100701254:     	stp	xzr, xzr, [x22, #0x68]
100701258:     	str	xzr, [x22, #0x60]
10070125c:     	ldr	x0, [sp, #0xb0]
100701260:     	b	0x1007013cc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1a7c>
100701264:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100701268:     	ldr	x2, [x8, #0xdd0]
10070126c:     	sub	x1, x29, #0xc0
100701270:     	mov	x0, x22
100701274:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100701278:     	ldur	x8, [x29, #-0xc0]
10070127c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100701280:     	ldr	x9, [x9, #0x388]
100701284:     	cmp	x8, x9
100701288:     	ldr	x23, [sp, #0xc0]
10070128c:     	b.eq	0x1007012ac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x195c>
100701290:     	cbz	x8, 0x1007012ac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x195c>
100701294:     	sub	x8, x29, #0xc0
100701298:     	sub	x1, x29, #0xc0
10070129c:     	orr	x2, x8, #0x8
1007012a0:     	add	x3, x8, #0x10
1007012a4:     	mov	x0, x22
1007012a8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007012ac:     	ldur	x1, [x29, #-0xb8]
1007012b0:     	ldr	x0, [x22, #0x140]
1007012b4:     	bl	0x1006f4f50 <_CHAIN_EXCEPTION>
1007012b8:     	mov	w1, #0xb9               ; =185
1007012bc:     	ldr	x9, [sp, #0xd8]
1007012c0:     	ldur	q0, [x29, #-0xc0]
1007012c4:     	str	q0, [sp, #0x160]
1007012c8:     	ldur	x8, [x29, #-0xb0]
1007012cc:     	str	x8, [sp, #0x170]
1007012d0:     	stp	xzr, xzr, [x29, #-0xb8]
1007012d4:     	stur	xzr, [x29, #-0xc0]
1007012d8:     	ldr	x0, [x22, #0x140]
1007012dc:     	str	x23, [x22, #0x140]
1007012e0:     	cbz	x0, 0x10070130c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x19bc>
1007012e4:     	ldr	x8, [x0]
1007012e8:     	subs	x8, x8, #0x1
1007012ec:     	str	x8, [x0]
1007012f0:     	b.ne	0x10070130c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x19bc>
1007012f4:     	ldr	x8, [x0, #0x8]
1007012f8:     	ldr	x8, [x8, #0x30]
1007012fc:     	mov	x20, x1
100701300:     	blr	x8
100701304:     	mov	x1, x20
100701308:     	ldr	x9, [sp, #0xd8]
10070130c:     	ldr	q0, [sp, #0x160]
100701310:     	stur	q0, [x29, #-0xc0]
100701314:     	ldr	x8, [sp, #0x170]
100701318:     	stur	x8, [x29, #-0xb0]
10070131c:     	ldp	x10, x16, [sp, #0x100]
100701320:     	ldr	x22, [sp, #0xc8]
100701324:     	ldp	x11, x12, [sp, #0xe0]
100701328:     	ldp	x13, x15, [sp, #0x110]
10070132c:     	ldr	x14, [sp, #0x120]
100701330:     	b	0x1006ffce0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x390>
100701334:     	stp	xzr, xzr, [sp, #0x108]
100701338:     	stp	xzr, xzr, [sp, #0xe8]
10070133c:     	mov	x28, #0x0               ; =0
100701340:     	str	xzr, [sp, #0x100]
100701344:     	mov	x27, #0x0               ; =0
100701348:     	stp	xzr, xzr, [sp, #0x118]
10070134c:     	stp	xzr, xzr, [sp, #0xc8]
100701350:     	mov	x25, #0x0               ; =0
100701354:     	str	wzr, [sp, #0xb8]
100701358:     	str	xzr, [sp, #0xe0]
10070135c:     	ldr	q0, [x22, #0x60]
100701360:     	stur	q0, [x29, #-0xc0]
100701364:     	ldr	x8, [x22, #0x70]
100701368:     	stur	x8, [x29, #-0xb0]
10070136c:     	stp	xzr, xzr, [x22, #0x68]
100701370:     	str	xzr, [x22, #0x60]
100701374:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100701378:     	ldr	x8, [x8, #0x380]
10070137c:     	str	x8, [sp, #0xb0]
100701380:     	mov	w8, #0x1                ; =1
100701384:     	str	w8, [sp, #0xa8]
100701388:     	mov	w21, #0x89              ; =137
10070138c:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100701390:     	ldr	q0, [x22, #0x60]
100701394:     	stur	q0, [x29, #-0xc0]
100701398:     	ldr	x8, [x22, #0x70]
10070139c:     	stur	x8, [x29, #-0xb0]
1007013a0:     	stp	xzr, xzr, [x22, #0x68]
1007013a4:     	str	xzr, [x22, #0x60]
1007013a8:     	ldr	x0, [sp, #0xb0]
1007013ac:     	ldr	x8, [x0]
1007013b0:     	subs	x8, x8, #0x1
1007013b4:     	str	x8, [x0]
1007013b8:     	b.ne	0x1007013c8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1a78>
1007013bc:     	ldr	x8, [x0, #0x8]
1007013c0:     	ldr	x8, [x8, #0x30]
1007013c4:     	blr	x8
1007013c8:     	ldr	x0, [sp, #0xa8]
1007013cc:     	ldr	x8, [x0]
1007013d0:     	subs	x8, x8, #0x1
1007013d4:     	str	x8, [x0]
1007013d8:     	ldr	x23, [sp, #0xc0]
1007013dc:     	b.ne	0x1007013ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1a9c>
1007013e0:     	ldr	x8, [x0, #0x8]
1007013e4:     	ldr	x8, [x8, #0x30]
1007013e8:     	blr	x8
1007013ec:     	mov	w1, #0xb5               ; =181
1007013f0:     	ldr	x9, [sp, #0xd8]
1007013f4:     	ldr	x20, [sp, #0xb8]
1007013f8:     	b	0x1007010f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x17a8>
1007013fc:     	ldr	q0, [x22, #0x60]
100701400:     	stur	q0, [x29, #-0xc0]
100701404:     	ldr	x8, [x22, #0x70]
100701408:     	stur	x8, [x29, #-0xb0]
10070140c:     	stp	xzr, xzr, [x22, #0x68]
100701410:     	str	xzr, [x22, #0x60]
100701414:     	mov	w1, #0xb9               ; =185
100701418:     	b	0x100700d34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x13e4>
10070141c:     	ldr	x8, [x20, #0x8]
100701420:     	ldr	x8, [x8, #0x30]
100701424:     	mov	x0, x20
100701428:     	blr	x8
10070142c:     	ldr	x0, [sp, #0xa8]
100701430:     	ldr	x8, [x0]
100701434:     	subs	x8, x8, #0x1
100701438:     	str	x8, [x0]
10070143c:     	b.ne	0x10070105c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x170c>
100701440:     	ldr	x8, [x0, #0x8]
100701444:     	ldr	x8, [x8, #0x30]
100701448:     	blr	x8
10070144c:     	ldr	x0, [sp, #0xa0]
100701450:     	ldr	x8, [x0]
100701454:     	subs	x8, x8, #0x1
100701458:     	str	x8, [x0]
10070145c:     	ldr	x20, [sp, #0xb8]
100701460:     	b.ne	0x100701074 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1724>
100701464:     	ldr	x8, [x0, #0x8]
100701468:     	ldr	x8, [x8, #0x30]
10070146c:     	blr	x8
100701470:     	ldr	x0, [sp, #0x98]
100701474:     	cbnz	x0, 0x10070107c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x172c>
100701478:     	ldr	q0, [x22, #0x60]
10070147c:     	stur	q0, [x29, #-0xc0]
100701480:     	ldr	x8, [x22, #0x70]
100701484:     	stur	x8, [x29, #-0xb0]
100701488:     	stp	xzr, xzr, [x22, #0x68]
10070148c:     	str	xzr, [x22, #0x60]
100701490:     	mov	w1, #0xb5               ; =181
100701494:     	b	0x100700ee4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1594>
100701498:     	stp	xzr, xzr, [sp, #0x108]
10070149c:     	stp	xzr, xzr, [sp, #0xe8]
1007014a0:     	mov	x28, #0x0               ; =0
1007014a4:     	str	xzr, [sp, #0x100]
1007014a8:     	mov	x27, #0x0               ; =0
1007014ac:     	stp	xzr, xzr, [sp, #0x118]
1007014b0:     	stp	xzr, xzr, [sp, #0xc8]
1007014b4:     	b	0x100701354 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1a04>
1007014b8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007014bc:     	ldr	x2, [x8, #0xa38]
1007014c0:     	sub	x1, x29, #0xc0
1007014c4:     	mov	x0, x22
1007014c8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007014cc:     	ldr	x8, [x21]
1007014d0:     	subs	x8, x8, #0x1
1007014d4:     	str	x8, [x21]
1007014d8:     	b.ne	0x100701540 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1bf0>
1007014dc:     	ldr	x8, [x21, #0x8]
1007014e0:     	ldr	x8, [x8, #0x30]
1007014e4:     	mov	x0, x21
1007014e8:     	b	0x10070153c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1bec>
1007014ec:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007014f0:     	ldr	x2, [x8, #0xa28]
1007014f4:     	sub	x1, x29, #0xc0
1007014f8:     	mov	x0, x22
1007014fc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100701500:     	ldr	x8, [x21]
100701504:     	subs	x8, x8, #0x1
100701508:     	str	x8, [x21]
10070150c:     	b.ne	0x100701520 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1bd0>
100701510:     	ldr	x8, [x21, #0x8]
100701514:     	ldr	x8, [x8, #0x30]
100701518:     	mov	x0, x21
10070151c:     	blr	x8
100701520:     	ldr	x8, [x23]
100701524:     	subs	x8, x8, #0x1
100701528:     	str	x8, [x23]
10070152c:     	b.ne	0x100701540 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1bf0>
100701530:     	ldr	x8, [x23, #0x8]
100701534:     	ldr	x8, [x8, #0x30]
100701538:     	mov	x0, x23
10070153c:     	blr	x8
100701540:     	mov	x16, #0x0               ; =0
100701544:     	mov	x21, #0x0               ; =0
100701548:     	mov	x13, #0x0               ; =0
10070154c:     	mov	x28, #0x0               ; =0
100701550:     	mov	x10, #0x0               ; =0
100701554:     	mov	x27, #0x0               ; =0
100701558:     	mov	x14, #0x0               ; =0
10070155c:     	mov	x15, #0x0               ; =0
100701560:     	mov	x12, #0x0               ; =0
100701564:     	mov	x22, #0x0               ; =0
100701568:     	mov	x26, #0x0               ; =0
10070156c:     	mov	x25, #0x0               ; =0
100701570:     	b	0x1007002c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x970>
100701574:     	mov	x22, x9
100701578:     	mov	x21, x9
10070157c:     	b	0x1007015c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c74>
100701580:     	ldr	x9, [x8, #0x70]
100701584:     	cbz	x9, 0x10070159c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c4c>
100701588:     	ldr	x9, [x9]
10070158c:     	cbz	x9, 0x10070159c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c4c>
100701590:     	mov	x0, x25
100701594:     	blr	x9
100701598:     	b	0x1007015b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c64>
10070159c:     	ldr	x8, [x8, #0x68]
1007015a0:     	cbz	x8, 0x1007015bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c6c>
1007015a4:     	ldr	x8, [x8]
1007015a8:     	cbz	x8, 0x1007015bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c6c>
1007015ac:     	mov	x0, x25
1007015b0:     	blr	x8
1007015b4:     	cmp	x0, #0x0
1007015b8:     	b.le	0x100701a1c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x20cc>
1007015bc:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007015c0:     	ldr	x21, [x21, #0x380]
1007015c4:     	mov	x0, x21
1007015c8:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1007015cc:     	cmp	w0, #0x1
1007015d0:     	b.ne	0x1007017d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1e88>
1007015d4:     	ldr	x8, [x21]
1007015d8:     	add	x8, x8, #0x1
1007015dc:     	str	x8, [x21]
1007015e0:     	ldr	x8, [x28]
1007015e4:     	ldr	x9, [x28, #0x40]
1007015e8:     	ldr	x10, [x28, #0x10]
1007015ec:     	mov	w11, #0x8a              ; =138
1007015f0:     	str	w11, [x24, #0x28]
1007015f4:     	stp	x21, x8, [x29, #-0xa0]
1007015f8:     	stp	x9, x10, [x29, #-0x90]
1007015fc:     	sub	x2, x29, #0xa0
100701600:     	ldr	x0, [sp, #0x130]
100701604:     	mov	x1, x20
100701608:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10070160c:     	mov	x20, x0
100701610:     	ldr	x8, [x21]
100701614:     	subs	x8, x8, #0x1
100701618:     	str	x8, [x21]
10070161c:     	b.ne	0x100701630 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1ce0>
100701620:     	ldr	x8, [x21, #0x8]
100701624:     	ldr	x8, [x8, #0x30]
100701628:     	mov	x0, x21
10070162c:     	blr	x8
100701630:     	cbz	x20, 0x100701a20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x20d0>
100701634:     	ldr	x8, [x20]
100701638:     	subs	x8, x8, #0x1
10070163c:     	str	x8, [x20]
100701640:     	b.ne	0x100701654 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1d04>
100701644:     	ldr	x8, [x20, #0x8]
100701648:     	ldr	x8, [x8, #0x30]
10070164c:     	mov	x0, x20
100701650:     	blr	x8
100701654:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
100701658:     	cbz	x0, 0x100702110 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x27c0>
10070165c:     	mov	x20, x0
100701660:     	bl	0x1006f4be4 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$re>
100701664:     	cbz	x0, 0x10070211c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x27cc>
100701668:     	mov	x1, x0
10070166c:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
100701670:     	add	x28, x28, #0x9e0
100701674:     	ldr	x9, [x28, #0x300]
100701678:     	mov	w23, #0x8c              ; =140
10070167c:     	str	w23, [x24, #0x28]
100701680:     	ldr	x8, [sp, #0xd8]
100701684:     	stp	x9, x8, [x29, #-0xa0]
100701688:     	ldr	x2, [x28]
10070168c:     	sub	x3, x29, #0xa0
100701690:     	ldr	x0, [sp, #0x130]
100701694:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100701698:     	cbz	x0, 0x100701868 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1f18>
10070169c:     	mov	x21, x0
1007016a0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007016a4:     	add	x8, x8, #0xa08
1007016a8:     	ldr	x9, [x8]
1007016ac:     	ldr	x10, [x8, #0x2e0]
1007016b0:     	ldr	x8, [x8, #0x78]
1007016b4:     	str	w23, [x24, #0x28]
1007016b8:     	stp	x0, x9, [x29, #-0xa0]
1007016bc:     	stp	x10, x8, [x29, #-0x90]
1007016c0:     	sub	x2, x29, #0xa0
1007016c4:     	ldr	x0, [sp, #0x130]
1007016c8:     	mov	x1, x20
1007016cc:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1007016d0:     	mov	x20, x0
1007016d4:     	ldr	x8, [x21]
1007016d8:     	subs	x8, x8, #0x1
1007016dc:     	str	x8, [x21]
1007016e0:     	b.ne	0x1007016f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1da4>
1007016e4:     	ldr	x8, [x21, #0x8]
1007016e8:     	ldr	x8, [x8, #0x30]
1007016ec:     	mov	x0, x21
1007016f0:     	blr	x8
1007016f4:     	cbz	x20, 0x100701868 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1f18>
1007016f8:     	ldr	x8, [x20]
1007016fc:     	subs	x8, x8, #0x1
100701700:     	str	x8, [x20]
100701704:     	b.ne	0x100701718 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1dc8>
100701708:     	ldr	x8, [x20, #0x8]
10070170c:     	ldr	x8, [x8, #0x30]
100701710:     	mov	x0, x20
100701714:     	blr	x8
100701718:     	mov	w8, #0x8d               ; =141
10070171c:     	str	w8, [x24, #0x28]
100701720:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100701724:     	ldr	x2, [x8, #0x900]
100701728:     	ldp	x0, x1, [sp, #0x130]
10070172c:     	ldr	x3, [sp, #0xd8]
100701730:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100701734:     	str	x0, [sp, #0xd0]
100701738:     	cbz	x0, 0x100701ac4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2174>
10070173c:     	ldr	x2, [x26, #0xa68]
100701740:     	ldr	x0, [sp, #0x130]
100701744:     	ldr	x1, [sp, #0xd8]
100701748:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10070174c:     	cbz	x0, 0x100701c70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2320>
100701750:     	mov	x20, x0
100701754:     	bl	0x1006f5020 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$HOST_PREFIX>
100701758:     	cbz	x0, 0x100702860 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2f10>
10070175c:     	mov	x2, x0
100701760:     	mov	w8, #0x8e               ; =142
100701764:     	str	w8, [x24, #0x28]
100701768:     	ldr	x0, [sp, #0x130]
10070176c:     	mov	x1, x20
100701770:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100701774:     	mov	x21, x0
100701778:     	ldr	x8, [x20]
10070177c:     	subs	x8, x8, #0x1
100701780:     	str	x8, [x20]
100701784:     	b.ne	0x100701798 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1e48>
100701788:     	ldr	x8, [x20, #0x8]
10070178c:     	ldr	x8, [x8, #0x30]
100701790:     	mov	x0, x20
100701794:     	blr	x8
100701798:     	cbz	x21, 0x100701c70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2320>
10070179c:     	mov	x0, x21
1007017a0:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1007017a4:     	mov	x20, x0
1007017a8:     	ldr	x8, [x21]
1007017ac:     	subs	x8, x8, #0x1
1007017b0:     	str	x8, [x21]
1007017b4:     	b.ne	0x1007017c8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1e78>
1007017b8:     	ldr	x8, [x21, #0x8]
1007017bc:     	ldr	x8, [x8, #0x30]
1007017c0:     	mov	x0, x21
1007017c4:     	blr	x8
1007017c8:     	cbz	w20, 0x100701b20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x21d0>
1007017cc:     	cmn	w20, #0x1
1007017d0:     	b.eq	0x100701c70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2320>
1007017d4:     	b	0x100701ccc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x237c>
1007017d8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007017dc:     	ldr	x1, [x8, #0xcb8]
1007017e0:     	mov	x0, x25
1007017e4:     	bl	0x102430d3c <_RICH_COMPARE_EQ_OBJECT_OBJECT_UNICODE>
1007017e8:     	cbz	x0, 0x100701a20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x20d0>
1007017ec:     	mov	x21, x0
1007017f0:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1007017f4:     	cmp	w0, #0x1
1007017f8:     	b.eq	0x1007015e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c90>
1007017fc:     	cmn	w0, #0x1
100701800:     	b.ne	0x1007018c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1f74>
100701804:     	ldr	x9, [sp, #0x130]
100701808:     	ldr	q0, [x9, #0x60]
10070180c:     	stur	q0, [x29, #-0xc0]
100701810:     	ldr	x8, [x9, #0x70]
100701814:     	stur	x8, [x29, #-0xb0]
100701818:     	stp	xzr, xzr, [x9, #0x68]
10070181c:     	str	xzr, [x9, #0x60]
100701820:     	ldr	x8, [x21]
100701824:     	subs	x8, x8, #0x1
100701828:     	str	x8, [x21]
10070182c:     	b.ne	0x100701840 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1ef0>
100701830:     	ldr	x8, [x21, #0x8]
100701834:     	ldr	x8, [x8, #0x30]
100701838:     	mov	x0, x21
10070183c:     	blr	x8
100701840:     	stp	xzr, xzr, [sp, #0x108]
100701844:     	stp	xzr, xzr, [sp, #0xe8]
100701848:     	mov	x28, #0x0               ; =0
10070184c:     	str	xzr, [sp, #0x100]
100701850:     	mov	x27, #0x0               ; =0
100701854:     	stp	xzr, xzr, [sp, #0x118]
100701858:     	stp	xzr, xzr, [sp, #0xc8]
10070185c:     	str	wzr, [sp, #0xb8]
100701860:     	str	xzr, [sp, #0xe0]
100701864:     	b	0x100701a60 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2110>
100701868:     	stp	xzr, xzr, [sp, #0x108]
10070186c:     	stp	xzr, xzr, [sp, #0xe8]
100701870:     	mov	x28, #0x0               ; =0
100701874:     	str	xzr, [sp, #0x100]
100701878:     	mov	x27, #0x0               ; =0
10070187c:     	stp	xzr, xzr, [sp, #0x118]
100701880:     	stp	xzr, xzr, [sp, #0xc8]
100701884:     	str	wzr, [sp, #0xb8]
100701888:     	str	xzr, [sp, #0xe0]
10070188c:     	ldr	x9, [sp, #0x130]
100701890:     	ldr	q0, [x9, #0x60]
100701894:     	stur	q0, [x29, #-0xc0]
100701898:     	ldr	x8, [x9, #0x70]
10070189c:     	stur	x8, [x29, #-0xb0]
1007018a0:     	stp	xzr, xzr, [x9, #0x68]
1007018a4:     	str	xzr, [x9, #0x60]
1007018a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007018ac:     	ldr	x8, [x8, #0x380]
1007018b0:     	str	x8, [sp, #0xb0]
1007018b4:     	mov	w8, #0x1                ; =1
1007018b8:     	str	w8, [sp, #0xa8]
1007018bc:     	mov	w21, #0x8c              ; =140
1007018c0:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
1007018c4:     	ldr	x8, [x21]
1007018c8:     	subs	x8, x8, #0x1
1007018cc:     	str	x8, [x21]
1007018d0:     	b.ne	0x1007018e4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1f94>
1007018d4:     	ldr	x8, [x21, #0x8]
1007018d8:     	ldr	x8, [x8, #0x30]
1007018dc:     	mov	x0, x21
1007018e0:     	blr	x8
1007018e4:     	bl	0x100704000 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$urllib>
1007018e8:     	cbz	x0, 0x1007023b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2a68>
1007018ec:     	mov	x1, x0
1007018f0:     	ldr	x2, [x27, #0xc40]
1007018f4:     	ldr	x0, [sp, #0x130]
1007018f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007018fc:     	cbz	x0, 0x100701a20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x20d0>
100701900:     	mov	x23, x0
100701904:     	mov	w8, #0x8a               ; =138
100701908:     	str	w8, [x24, #0x28]
10070190c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100701910:     	ldr	x2, [x8, #0xcc0]
100701914:     	ldr	x0, [sp, #0x130]
100701918:     	mov	x1, x23
10070191c:     	mov	x3, x25
100701920:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100701924:     	mov	x21, x0
100701928:     	ldr	x8, [x23]
10070192c:     	subs	x8, x8, #0x1
100701930:     	str	x8, [x23]
100701934:     	b.ne	0x100701948 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1ff8>
100701938:     	ldr	x8, [x23, #0x8]
10070193c:     	ldr	x8, [x8, #0x30]
100701940:     	mov	x0, x23
100701944:     	blr	x8
100701948:     	cbz	x21, 0x100701a20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x20d0>
10070194c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100701950:     	ldr	x2, [x8, #0xcc8]
100701954:     	ldr	x0, [sp, #0x130]
100701958:     	mov	x1, x21
10070195c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100701960:     	mov	x23, x0
100701964:     	ldr	x8, [x21]
100701968:     	subs	x8, x8, #0x1
10070196c:     	str	x8, [x21]
100701970:     	b.ne	0x100701984 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2034>
100701974:     	ldr	x8, [x21, #0x8]
100701978:     	ldr	x8, [x8, #0x30]
10070197c:     	mov	x0, x21
100701980:     	blr	x8
100701984:     	cbz	x23, 0x100701a20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x20d0>
100701988:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
10070198c:     	ldr	x0, [x8, #0xcd0]
100701990:     	mov	x1, x23
100701994:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
100701998:     	mov	x21, x0
10070199c:     	ldr	x8, [x23]
1007019a0:     	subs	x8, x8, #0x1
1007019a4:     	str	x8, [x23]
1007019a8:     	b.ne	0x1007019bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x206c>
1007019ac:     	ldr	x8, [x23, #0x8]
1007019b0:     	ldr	x8, [x8, #0x30]
1007019b4:     	mov	x0, x23
1007019b8:     	blr	x8
1007019bc:     	cmn	w21, #0x1
1007019c0:     	b.eq	0x100701a20 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x20d0>
1007019c4:     	cmp	w21, #0x1
1007019c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007019cc:     	ldr	x8, [x8, #0x3a0]
1007019d0:     	csel	x21, x8, x22, eq
1007019d4:     	b	0x1007015d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c84>
1007019d8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007019dc:     	ldr	x2, [x8, #0x970]
1007019e0:     	sub	x1, x29, #0xc0
1007019e4:     	mov	x0, x22
1007019e8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007019ec:     	b	0x10070089c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xf4c>
1007019f0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007019f4:     	ldr	x2, [x8, #0xab0]
1007019f8:     	sub	x1, x29, #0xc0
1007019fc:     	mov	x0, x22
100701a00:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100701a04:     	b	0x100700cec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x139c>
100701a08:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100701a0c:     	ldr	x1, [x8, #0xc60]
100701a10:     	bl	0x1006f0278 <_GET_STRING_DICT_VALUE>
100701a14:     	mov	x1, x0
100701a18:     	b	0x100701aa4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2154>
100701a1c:     	cbz	x0, 0x1007015c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1c74>
100701a20:     	stp	xzr, xzr, [sp, #0x108]
100701a24:     	stp	xzr, xzr, [sp, #0xe8]
100701a28:     	mov	x28, #0x0               ; =0
100701a2c:     	str	xzr, [sp, #0x100]
100701a30:     	mov	x27, #0x0               ; =0
100701a34:     	stp	xzr, xzr, [sp, #0x118]
100701a38:     	stp	xzr, xzr, [sp, #0xc8]
100701a3c:     	str	wzr, [sp, #0xb8]
100701a40:     	str	xzr, [sp, #0xe0]
100701a44:     	ldr	x9, [sp, #0x130]
100701a48:     	ldr	q0, [x9, #0x60]
100701a4c:     	stur	q0, [x29, #-0xc0]
100701a50:     	ldr	x8, [x9, #0x70]
100701a54:     	stur	x8, [x29, #-0xb0]
100701a58:     	stp	xzr, xzr, [x9, #0x68]
100701a5c:     	str	xzr, [x9, #0x60]
100701a60:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100701a64:     	ldr	x8, [x8, #0x380]
100701a68:     	str	x8, [sp, #0xb0]
100701a6c:     	mov	w8, #0x1                ; =1
100701a70:     	str	w8, [sp, #0xa8]
100701a74:     	mov	w21, #0x8a              ; =138
100701a78:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100701a7c:     	adrp	x25, 0x1025fe000 <__MergedGlobals.106+0x340>
100701a80:     	add	x25, x25, #0x8f0
100701a84:     	ldr	x1, [x25, #0x370]
100701a88:     	ldr	x2, [x1, #0x18]
100701a8c:     	mov	x0, x21
100701a90:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100701a94:     	str	x0, [x25]
100701a98:     	tbnz	x0, #0x3f, 0x100701aa8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2158>
100701a9c:     	add	x8, x23, x0, lsl #4
100701aa0:     	ldr	x1, [x8, #0x8]
100701aa4:     	cbnz	x1, 0x100700754 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xe04>
100701aa8:     	sub	x1, x29, #0xc0
100701aac:     	sub	x2, x29, #0xa0
100701ab0:     	mov	x0, x22
100701ab4:     	bl	0x102498604 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get.cold.1>
100701ab8:     	tbnz	w0, #0x0, 0x10070089c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xf4c>
100701abc:     	ldur	x1, [x29, #-0xa0]
100701ac0:     	b	0x100700754 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xe04>
100701ac4:     	stp	xzr, xzr, [sp, #0x108]
100701ac8:     	stp	xzr, xzr, [sp, #0xe8]
100701acc:     	mov	x28, #0x0               ; =0
100701ad0:     	str	xzr, [sp, #0x100]
100701ad4:     	mov	x27, #0x0               ; =0
100701ad8:     	stp	xzr, xzr, [sp, #0x118]
100701adc:     	stp	xzr, xzr, [sp, #0xc8]
100701ae0:     	str	wzr, [sp, #0xb8]
100701ae4:     	str	xzr, [sp, #0xe0]
100701ae8:     	ldr	x9, [sp, #0x130]
100701aec:     	ldr	q0, [x9, #0x60]
100701af0:     	stur	q0, [x29, #-0xc0]
100701af4:     	ldr	x8, [x9, #0x70]
100701af8:     	stur	x8, [x29, #-0xb0]
100701afc:     	stp	xzr, xzr, [x9, #0x68]
100701b00:     	str	xzr, [x9, #0x60]
100701b04:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100701b08:     	ldr	x8, [x8, #0x380]
100701b0c:     	str	x8, [sp, #0xb0]
100701b10:     	mov	w8, #0x1                ; =1
100701b14:     	str	w8, [sp, #0xa8]
100701b18:     	mov	w21, #0x8d              ; =141
100701b1c:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100701b20:     	ldr	x0, [sp, #0xd0]
100701b24:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
100701b28:     	cbz	w0, 0x100701ccc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x237c>
100701b2c:     	cmn	w0, #0x1
100701b30:     	b.eq	0x100701c70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2320>
100701b34:     	ldr	x0, [sp, #0x130]
100701b38:     	ldr	x1, [sp, #0xd0]
100701b3c:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100701b40:     	cbz	x0, 0x100701c70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2320>
100701b44:     	mov	x20, x0
100701b48:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
100701b4c:     	cmn	w0, #0x1
100701b50:     	b.eq	0x100702094 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2744>
100701b54:     	mov	x21, x0
100701b58:     	ldr	x8, [x20]
100701b5c:     	subs	x8, x8, #0x1
100701b60:     	str	x8, [x20]
100701b64:     	b.ne	0x100701b78 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2228>
100701b68:     	ldr	x8, [x20, #0x8]
100701b6c:     	ldr	x8, [x8, #0x30]
100701b70:     	mov	x0, x20
100701b74:     	blr	x8
100701b78:     	cbz	w21, 0x100701ccc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x237c>
100701b7c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100701b80:     	ldr	x2, [x8, #0xcf0]
100701b84:     	ldr	x0, [sp, #0x130]
100701b88:     	ldr	x1, [sp, #0xd8]
100701b8c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100701b90:     	cbz	x0, 0x100701c14 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x22c4>
100701b94:     	mov	x21, x0
100701b98:     	mov	w8, #0x8f               ; =143
100701b9c:     	str	w8, [x24, #0x28]
100701ba0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100701ba4:     	ldr	x2, [x8, #0xcf8]
100701ba8:     	ldr	x0, [sp, #0x130]
100701bac:     	mov	x1, x21
100701bb0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100701bb4:     	mov	x20, x0
100701bb8:     	ldr	x8, [x21]
100701bbc:     	subs	x8, x8, #0x1
100701bc0:     	str	x8, [x21]
100701bc4:     	b.ne	0x100701bd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2288>
100701bc8:     	ldr	x8, [x21, #0x8]
100701bcc:     	ldr	x8, [x8, #0x30]
100701bd0:     	mov	x0, x21
100701bd4:     	blr	x8
100701bd8:     	cbz	x20, 0x100701c14 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x22c4>
100701bdc:     	mov	x0, x20
100701be0:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
100701be4:     	mov	x21, x0
100701be8:     	ldr	x8, [x20]
100701bec:     	subs	x8, x8, #0x1
100701bf0:     	str	x8, [x20]
100701bf4:     	b.ne	0x100701c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x22b8>
100701bf8:     	ldr	x8, [x20, #0x8]
100701bfc:     	ldr	x8, [x8, #0x30]
100701c00:     	mov	x0, x20
100701c04:     	blr	x8
100701c08:     	cbz	w21, 0x100702304 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x29b4>
100701c0c:     	cmn	w21, #0x1
100701c10:     	b.ne	0x100702310 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x29c0>
100701c14:     	stp	xzr, xzr, [sp, #0x108]
100701c18:     	stp	xzr, xzr, [sp, #0xe8]
100701c1c:     	mov	x28, #0x0               ; =0
100701c20:     	str	xzr, [sp, #0x100]
100701c24:     	mov	x27, #0x0               ; =0
100701c28:     	stp	xzr, xzr, [sp, #0x118]
100701c2c:     	str	xzr, [sp, #0xc8]
100701c30:     	str	wzr, [sp, #0xb8]
100701c34:     	str	xzr, [sp, #0xe0]
100701c38:     	ldr	x9, [sp, #0x130]
100701c3c:     	ldr	q0, [x9, #0x60]
100701c40:     	stur	q0, [x29, #-0xc0]
100701c44:     	ldr	x8, [x9, #0x70]
100701c48:     	stur	x8, [x29, #-0xb0]
100701c4c:     	stp	xzr, xzr, [x9, #0x68]
100701c50:     	str	xzr, [x9, #0x60]
100701c54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100701c58:     	ldr	x8, [x8, #0x380]
100701c5c:     	str	x8, [sp, #0xb0]
100701c60:     	mov	w8, #0x1                ; =1
100701c64:     	str	w8, [sp, #0xa8]
100701c68:     	mov	w21, #0x8f              ; =143
100701c6c:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100701c70:     	stp	xzr, xzr, [sp, #0x108]
100701c74:     	stp	xzr, xzr, [sp, #0xe8]
100701c78:     	mov	x28, #0x0               ; =0
100701c7c:     	str	xzr, [sp, #0x100]
100701c80:     	mov	x27, #0x0               ; =0
100701c84:     	stp	xzr, xzr, [sp, #0x118]
100701c88:     	str	xzr, [sp, #0xc8]
100701c8c:     	str	wzr, [sp, #0xb8]
100701c90:     	str	xzr, [sp, #0xe0]
100701c94:     	ldr	x9, [sp, #0x130]
100701c98:     	ldr	q0, [x9, #0x60]
100701c9c:     	stur	q0, [x29, #-0xc0]
100701ca0:     	ldr	x8, [x9, #0x70]
100701ca4:     	stur	x8, [x29, #-0xb0]
100701ca8:     	stp	xzr, xzr, [x9, #0x68]
100701cac:     	str	xzr, [x9, #0x60]
100701cb0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100701cb4:     	ldr	x8, [x8, #0x380]
100701cb8:     	str	x8, [sp, #0xb0]
100701cbc:     	mov	w8, #0x1                ; =1
100701cc0:     	str	w8, [sp, #0xa8]
100701cc4:     	mov	w21, #0x8e              ; =142
100701cc8:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100701ccc:     	mov	w8, #0x94               ; =148
100701cd0:     	str	w8, [x24, #0x28]
100701cd4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100701cd8:     	ldr	x2, [x8, #0xba8]
100701cdc:     	ldp	x0, x1, [sp, #0x130]
100701ce0:     	ldr	x3, [sp, #0xd8]
100701ce4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100701ce8:     	str	x0, [sp, #0xc8]
100701cec:     	cbz	x0, 0x100701e70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2520>
100701cf0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100701cf4:     	ldr	x2, [x8, #0x9f8]
100701cf8:     	ldr	x0, [sp, #0x130]
100701cfc:     	ldr	x1, [sp, #0xc8]
100701d00:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
100701d04:     	str	x0, [sp, #0xe8]
100701d08:     	cbz	x0, 0x100701ecc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x257c>
100701d0c:     	adrp	x23, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100701d10:     	add	x23, x23, #0xf78
100701d14:     	ldr	x20, [x23, #0x10]
100701d18:     	ldr	x0, [sp, #0x130]
100701d1c:     	mov	w1, #0x3                ; =3
100701d20:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100701d24:     	mov	x21, x0
100701d28:     	ldr	x8, [x20]
100701d2c:     	add	x8, x8, #0x1
100701d30:     	str	x8, [x20]
100701d34:     	str	x20, [x0, #0x18]
100701d38:     	mov	x26, x23
100701d3c:     	ldr	x1, [x23, #0x18]
100701d40:     	ldr	x0, [sp, #0xe8]
100701d44:     	bl	0x102429ff4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_LONG>
100701d48:     	cbz	x0, 0x100701ffc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x26ac>
100701d4c:     	str	x0, [x21, #0x20]
100701d50:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100701d54:     	ldr	x8, [x8, #0xd10]
100701d58:     	ldr	x9, [x8]
100701d5c:     	add	x9, x9, #0x1
100701d60:     	str	x9, [x8]
100701d64:     	str	x8, [x21, #0x28]
100701d68:     	mov	x0, x21
100701d6c:     	bl	0x1006f1848 <_MAKE_ITERATOR_INFALLIBLE>
100701d70:     	mov	x20, x0
100701d74:     	ldr	x8, [x21]
100701d78:     	subs	x8, x8, #0x1
100701d7c:     	str	x8, [x21]
100701d80:     	b.ne	0x100701d94 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2444>
100701d84:     	ldr	x8, [x21, #0x8]
100701d88:     	ldr	x8, [x8, #0x30]
100701d8c:     	mov	x0, x21
100701d90:     	blr	x8
100701d94:     	sub	x1, x29, #0xc0
100701d98:     	ldr	x0, [sp, #0x130]
100701d9c:     	mov	x2, x20
100701da0:     	mov	w3, #0x0                ; =0
100701da4:     	mov	w4, #0x3                ; =3
100701da8:     	bl	0x1006f192c <_UNPACK_NEXT>
100701dac:     	str	x0, [sp, #0x118]
100701db0:     	cbz	x0, 0x100701f24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x25d4>
100701db4:     	sub	x1, x29, #0xc0
100701db8:     	ldr	x0, [sp, #0x130]
100701dbc:     	mov	x2, x20
100701dc0:     	mov	w3, #0x1                ; =1
100701dc4:     	mov	w4, #0x3                ; =3
100701dc8:     	bl	0x1006f192c <_UNPACK_NEXT>
100701dcc:     	str	x0, [sp, #0x120]
100701dd0:     	cbz	x0, 0x100701f24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x25d4>
100701dd4:     	sub	x1, x29, #0xc0
100701dd8:     	ldr	x0, [sp, #0x130]
100701ddc:     	mov	x2, x20
100701de0:     	mov	w3, #0x2                ; =2
100701de4:     	mov	w4, #0x3                ; =3
100701de8:     	bl	0x1006f192c <_UNPACK_NEXT>
100701dec:     	mov	x27, x0
100701df0:     	cbz	x0, 0x100701f2c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x25dc>
100701df4:     	sub	x1, x29, #0xc0
100701df8:     	ldr	x0, [sp, #0x130]
100701dfc:     	mov	x2, x20
100701e00:     	mov	w3, #0x3                ; =3
100701e04:     	bl	0x1006f19a8 <_UNPACK_ITERATOR_CHECK>
100701e08:     	tbz	w0, #0x0, 0x100701f2c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x25dc>
100701e0c:     	ldr	x8, [x20]
100701e10:     	subs	x8, x8, #0x1
100701e14:     	str	x8, [x20]
100701e18:     	b.eq	0x100702158 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2808>
100701e1c:     	ldr	x8, [sp, #0x118]
100701e20:     	ldr	x8, [x8]
100701e24:     	cbz	x8, 0x100702174 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2824>
100701e28:     	ldr	x8, [sp, #0x120]
100701e2c:     	ldr	x8, [x8]
100701e30:     	cbz	x8, 0x100702190 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2840>
100701e34:     	ldr	x8, [x27]
100701e38:     	cbz	x8, 0x1007021a8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2858>
100701e3c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100701e40:     	ldr	x2, [x8, #0xc80]
100701e44:     	ldr	x0, [sp, #0x130]
100701e48:     	ldr	x1, [sp, #0xf8]
100701e4c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100701e50:     	cbnz	x0, 0x1007021d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2880>
100701e54:     	b	0x1007022b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2964>
100701e58:     	mov	w1, #0x87               ; =135
100701e5c:     	ldr	x23, [sp, #0xc0]
100701e60:     	ldur	x8, [x29, #-0xb0]
100701e64:     	cbnz	x8, 0x100700dec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x149c>
100701e68:     	b	0x1007012bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x196c>
100701e6c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100701e70:     	stp	xzr, xzr, [sp, #0x108]
100701e74:     	stp	xzr, xzr, [sp, #0xe8]
100701e78:     	mov	x28, #0x0               ; =0
100701e7c:     	str	xzr, [sp, #0x100]
100701e80:     	mov	x27, #0x0               ; =0
100701e84:     	stp	xzr, xzr, [sp, #0x118]
100701e88:     	str	xzr, [sp, #0xc8]
100701e8c:     	str	wzr, [sp, #0xb8]
100701e90:     	str	xzr, [sp, #0xe0]
100701e94:     	ldr	x9, [sp, #0x130]
100701e98:     	ldr	q0, [x9, #0x60]
100701e9c:     	stur	q0, [x29, #-0xc0]
100701ea0:     	ldr	x8, [x9, #0x70]
100701ea4:     	stur	x8, [x29, #-0xb0]
100701ea8:     	stp	xzr, xzr, [x9, #0x68]
100701eac:     	str	xzr, [x9, #0x60]
100701eb0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100701eb4:     	ldr	x8, [x8, #0x380]
100701eb8:     	str	x8, [sp, #0xb0]
100701ebc:     	mov	w8, #0x1                ; =1
100701ec0:     	str	w8, [sp, #0xa8]
100701ec4:     	mov	w21, #0x94              ; =148
100701ec8:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100701ecc:     	stp	xzr, xzr, [sp, #0x108]
100701ed0:     	stp	xzr, xzr, [sp, #0xe8]
100701ed4:     	mov	x28, #0x0               ; =0
100701ed8:     	str	xzr, [sp, #0x100]
100701edc:     	mov	x27, #0x0               ; =0
100701ee0:     	stp	xzr, xzr, [sp, #0x118]
100701ee4:     	str	wzr, [sp, #0xb8]
100701ee8:     	str	xzr, [sp, #0xe0]
100701eec:     	ldr	x9, [sp, #0x130]
100701ef0:     	ldr	q0, [x9, #0x60]
100701ef4:     	stur	q0, [x29, #-0xc0]
100701ef8:     	ldr	x8, [x9, #0x70]
100701efc:     	stur	x8, [x29, #-0xb0]
100701f00:     	stp	xzr, xzr, [x9, #0x68]
100701f04:     	str	xzr, [x9, #0x60]
100701f08:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100701f0c:     	ldr	x8, [x8, #0x380]
100701f10:     	str	x8, [sp, #0xb0]
100701f14:     	mov	w8, #0x1                ; =1
100701f18:     	str	w8, [sp, #0xa8]
100701f1c:     	mov	w21, #0x95              ; =149
100701f20:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100701f24:     	mov	x27, #0x0               ; =0
100701f28:     	str	xzr, [sp, #0x120]
100701f2c:     	ldur	q0, [x29, #-0xc0]
100701f30:     	stur	q0, [x29, #-0xa0]
100701f34:     	ldur	x8, [x29, #-0xb0]
100701f38:     	stur	x8, [x29, #-0x90]
100701f3c:     	stp	xzr, xzr, [x29, #-0xb8]
100701f40:     	stur	xzr, [x29, #-0xc0]
100701f44:     	ldr	x8, [x20]
100701f48:     	subs	x8, x8, #0x1
100701f4c:     	str	x8, [x20]
100701f50:     	b.ne	0x100701f64 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2614>
100701f54:     	ldr	x8, [x20, #0x8]
100701f58:     	ldr	x8, [x8, #0x30]
100701f5c:     	mov	x0, x20
100701f60:     	blr	x8
100701f64:     	ldur	q0, [x29, #-0xa0]
100701f68:     	stur	q0, [x29, #-0xe0]
100701f6c:     	ldur	x8, [x29, #-0x90]
100701f70:     	stur	x8, [x29, #-0xd0]
100701f74:     	stp	xzr, xzr, [x29, #-0xb8]
100701f78:     	stur	xzr, [x29, #-0xc0]
100701f7c:     	ldr	x8, [sp, #0x118]
100701f80:     	cbz	x8, 0x100701fa8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2658>
100701f84:     	ldr	x9, [sp, #0x118]
100701f88:     	ldr	x8, [x9]
100701f8c:     	subs	x8, x8, #0x1
100701f90:     	str	x8, [x9]
100701f94:     	b.ne	0x100701fa8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2658>
100701f98:     	ldr	x0, [sp, #0x118]
100701f9c:     	ldr	x8, [x0, #0x8]
100701fa0:     	ldr	x8, [x8, #0x30]
100701fa4:     	blr	x8
100701fa8:     	ldr	x8, [sp, #0x120]
100701fac:     	cbz	x8, 0x100701fd4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2684>
100701fb0:     	ldr	x9, [sp, #0x120]
100701fb4:     	ldr	x8, [x9]
100701fb8:     	subs	x8, x8, #0x1
100701fbc:     	str	x8, [x9]
100701fc0:     	b.ne	0x100701fd4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2684>
100701fc4:     	ldr	x0, [sp, #0x120]
100701fc8:     	ldr	x8, [x0, #0x8]
100701fcc:     	ldr	x8, [x8, #0x30]
100701fd0:     	blr	x8
100701fd4:     	cbz	x27, 0x100702048 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x26f8>
100701fd8:     	ldr	x8, [x27]
100701fdc:     	subs	x8, x8, #0x1
100701fe0:     	str	x8, [x27]
100701fe4:     	b.ne	0x100702048 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x26f8>
100701fe8:     	ldr	x8, [x27, #0x8]
100701fec:     	ldr	x8, [x8, #0x30]
100701ff0:     	mov	x0, x27
100701ff4:     	blr	x8
100701ff8:     	b	0x100702048 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x26f8>
100701ffc:     	ldr	x9, [sp, #0x130]
100702000:     	ldr	q0, [x9, #0x60]
100702004:     	stur	q0, [x29, #-0xc0]
100702008:     	ldr	x8, [x9, #0x70]
10070200c:     	stur	x8, [x29, #-0xb0]
100702010:     	stp	xzr, xzr, [x9, #0x68]
100702014:     	str	xzr, [x9, #0x60]
100702018:     	ldr	x8, [x21]
10070201c:     	subs	x8, x8, #0x1
100702020:     	str	x8, [x21]
100702024:     	b.ne	0x100702038 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x26e8>
100702028:     	ldr	x8, [x21, #0x8]
10070202c:     	ldr	x8, [x8, #0x30]
100702030:     	mov	x0, x21
100702034:     	blr	x8
100702038:     	ldur	q0, [x29, #-0xc0]
10070203c:     	stur	q0, [x29, #-0xe0]
100702040:     	ldur	x8, [x29, #-0xb0]
100702044:     	stur	x8, [x29, #-0xd0]
100702048:     	stp	xzr, xzr, [sp, #0x108]
10070204c:     	str	xzr, [sp, #0xf0]
100702050:     	mov	x28, #0x0               ; =0
100702054:     	str	xzr, [sp, #0x100]
100702058:     	mov	x27, #0x0               ; =0
10070205c:     	stp	xzr, xzr, [sp, #0x118]
100702060:     	str	wzr, [sp, #0xb8]
100702064:     	str	xzr, [sp, #0xe0]
100702068:     	ldur	q0, [x29, #-0xe0]
10070206c:     	stur	q0, [x29, #-0xc0]
100702070:     	ldur	x8, [x29, #-0xd0]
100702074:     	stur	x8, [x29, #-0xb0]
100702078:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070207c:     	ldr	x8, [x8, #0x380]
100702080:     	str	x8, [sp, #0xb0]
100702084:     	mov	w8, #0x1                ; =1
100702088:     	str	w8, [sp, #0xa8]
10070208c:     	mov	w21, #0x96              ; =150
100702090:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100702094:     	ldr	x9, [sp, #0x130]
100702098:     	ldr	q0, [x9, #0x60]
10070209c:     	stur	q0, [x29, #-0xc0]
1007020a0:     	ldr	x8, [x9, #0x70]
1007020a4:     	stur	x8, [x29, #-0xb0]
1007020a8:     	stp	xzr, xzr, [x9, #0x68]
1007020ac:     	str	xzr, [x9, #0x60]
1007020b0:     	ldr	x8, [x20]
1007020b4:     	subs	x8, x8, #0x1
1007020b8:     	str	x8, [x20]
1007020bc:     	b.ne	0x1007020d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2780>
1007020c0:     	ldr	x8, [x20, #0x8]
1007020c4:     	ldr	x8, [x8, #0x30]
1007020c8:     	mov	x0, x20
1007020cc:     	blr	x8
1007020d0:     	stp	xzr, xzr, [sp, #0x108]
1007020d4:     	stp	xzr, xzr, [sp, #0xe8]
1007020d8:     	mov	x28, #0x0               ; =0
1007020dc:     	str	xzr, [sp, #0x100]
1007020e0:     	mov	x27, #0x0               ; =0
1007020e4:     	stp	xzr, xzr, [sp, #0x118]
1007020e8:     	str	xzr, [sp, #0xc8]
1007020ec:     	str	wzr, [sp, #0xb8]
1007020f0:     	str	xzr, [sp, #0xe0]
1007020f4:     	b	0x100701cb0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2360>
1007020f8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007020fc:     	ldr	x2, [x8, #0x970]
100702100:     	sub	x1, x29, #0xc0
100702104:     	ldr	x0, [sp, #0x130]
100702108:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10070210c:     	b	0x100701840 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1ef0>
100702110:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100702114:     	ldr	x2, [x8, #0x970]
100702118:     	b	0x100702124 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x27d4>
10070211c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100702120:     	ldr	x2, [x8, #0x9d8]
100702124:     	sub	x1, x29, #0xc0
100702128:     	ldr	x0, [sp, #0x130]
10070212c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100702130:     	stp	xzr, xzr, [sp, #0x108]
100702134:     	stp	xzr, xzr, [sp, #0xe8]
100702138:     	mov	x28, #0x0               ; =0
10070213c:     	str	xzr, [sp, #0x100]
100702140:     	mov	x27, #0x0               ; =0
100702144:     	stp	xzr, xzr, [sp, #0x118]
100702148:     	stp	xzr, xzr, [sp, #0xc8]
10070214c:     	str	wzr, [sp, #0xb8]
100702150:     	str	xzr, [sp, #0xe0]
100702154:     	b	0x1007018a8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x1f58>
100702158:     	ldr	x8, [x20, #0x8]
10070215c:     	ldr	x8, [x8, #0x30]
100702160:     	mov	x0, x20
100702164:     	blr	x8
100702168:     	ldr	x8, [sp, #0x118]
10070216c:     	ldr	x8, [x8]
100702170:     	cbnz	x8, 0x100701e28 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x24d8>
100702174:     	ldr	x0, [sp, #0x118]
100702178:     	ldr	x8, [x0, #0x8]
10070217c:     	ldr	x8, [x8, #0x30]
100702180:     	blr	x8
100702184:     	ldr	x8, [sp, #0x120]
100702188:     	ldr	x8, [x8]
10070218c:     	cbnz	x8, 0x100701e34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x24e4>
100702190:     	ldr	x0, [sp, #0x120]
100702194:     	ldr	x8, [x0, #0x8]
100702198:     	ldr	x8, [x8, #0x30]
10070219c:     	blr	x8
1007021a0:     	ldr	x8, [x27]
1007021a4:     	cbnz	x8, 0x100701e3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x24ec>
1007021a8:     	mov	x0, x27
1007021ac:     	ldr	x8, [x27, #0x8]
1007021b0:     	ldr	x8, [x8, #0x30]
1007021b4:     	blr	x8
1007021b8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007021bc:     	ldr	x2, [x8, #0xc80]
1007021c0:     	ldr	x0, [sp, #0x130]
1007021c4:     	ldr	x1, [sp, #0xf8]
1007021c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007021cc:     	cbz	x0, 0x1007022b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2964>
1007021d0:     	mov	x21, x0
1007021d4:     	ldr	x2, [x26, #0x160]
1007021d8:     	ldr	x0, [sp, #0x130]
1007021dc:     	mov	x1, x21
1007021e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007021e4:     	mov	x20, x0
1007021e8:     	ldr	x8, [x21]
1007021ec:     	subs	x8, x8, #0x1
1007021f0:     	str	x8, [x21]
1007021f4:     	b.ne	0x100702208 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x28b8>
1007021f8:     	ldr	x8, [x21, #0x8]
1007021fc:     	ldr	x8, [x8, #0x30]
100702200:     	mov	x0, x21
100702204:     	blr	x8
100702208:     	cbz	x20, 0x1007022b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2964>
10070220c:     	mov	w8, #0x97               ; =151
100702210:     	str	w8, [x24, #0x28]
100702214:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100702218:     	ldr	x2, [x8, #0xd18]
10070221c:     	ldr	x0, [sp, #0x130]
100702220:     	mov	x1, x20
100702224:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100702228:     	str	x0, [sp, #0x100]
10070222c:     	ldr	x8, [x20]
100702230:     	subs	x8, x8, #0x1
100702234:     	str	x8, [x20]
100702238:     	b.ne	0x10070224c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x28fc>
10070223c:     	ldr	x8, [x20, #0x8]
100702240:     	ldr	x8, [x8, #0x30]
100702244:     	mov	x0, x20
100702248:     	blr	x8
10070224c:     	ldr	x8, [sp, #0x100]
100702250:     	cbz	x8, 0x1007022b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2964>
100702254:     	ldr	x0, [sp, #0x100]
100702258:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
10070225c:     	cbz	w0, 0x100702444 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2af4>
100702260:     	cmn	w0, #0x1
100702264:     	b.ne	0x100702798 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2e48>
100702268:     	stp	xzr, xzr, [sp, #0x108]
10070226c:     	str	xzr, [sp, #0xf0]
100702270:     	mov	x28, #0x0               ; =0
100702274:     	str	wzr, [sp, #0xb8]
100702278:     	str	xzr, [sp, #0xe0]
10070227c:     	ldr	x9, [sp, #0x130]
100702280:     	ldr	q0, [x9, #0x60]
100702284:     	stur	q0, [x29, #-0xc0]
100702288:     	ldr	x8, [x9, #0x70]
10070228c:     	stur	x8, [x29, #-0xb0]
100702290:     	stp	xzr, xzr, [x9, #0x68]
100702294:     	str	xzr, [x9, #0x60]
100702298:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070229c:     	ldr	x8, [x8, #0x380]
1007022a0:     	str	x8, [sp, #0xb0]
1007022a4:     	mov	w8, #0x1                ; =1
1007022a8:     	str	w8, [sp, #0xa8]
1007022ac:     	mov	w21, #0x98              ; =152
1007022b0:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
1007022b4:     	stp	xzr, xzr, [sp, #0x108]
1007022b8:     	str	xzr, [sp, #0xf0]
1007022bc:     	mov	x28, #0x0               ; =0
1007022c0:     	str	xzr, [sp, #0x100]
1007022c4:     	str	wzr, [sp, #0xb8]
1007022c8:     	str	xzr, [sp, #0xe0]
1007022cc:     	ldr	x9, [sp, #0x130]
1007022d0:     	ldr	q0, [x9, #0x60]
1007022d4:     	stur	q0, [x29, #-0xc0]
1007022d8:     	ldr	x8, [x9, #0x70]
1007022dc:     	stur	x8, [x29, #-0xb0]
1007022e0:     	stp	xzr, xzr, [x9, #0x68]
1007022e4:     	str	xzr, [x9, #0x60]
1007022e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007022ec:     	ldr	x8, [x8, #0x380]
1007022f0:     	str	x8, [sp, #0xb0]
1007022f4:     	mov	w8, #0x1                ; =1
1007022f8:     	str	w8, [sp, #0xa8]
1007022fc:     	mov	w21, #0x97              ; =151
100702300:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100702304:     	ldr	x26, [sp, #0xd0]
100702308:     	ldr	x22, [sp, #0x130]
10070230c:     	b	0x1007003a0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0xa50>
100702310:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100702314:     	add	x8, x8, #0xf78
100702318:     	ldr	x20, [x8, #0x1d0]
10070231c:     	mov	w0, #0x3                ; =3
100702320:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100702324:     	str	x0, [sp, #0xc8]
100702328:     	mov	x1, x20
10070232c:     	ldr	x23, [sp, #0xd0]
100702330:     	mov	x2, x23
100702334:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100702338:     	adrp	x21, 0x1025fe000 <__MergedGlobals.106+0x340>
10070233c:     	add	x21, x21, #0x9f8
100702340:     	ldr	x20, [x21]
100702344:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100702348:     	mov	x1, x0
10070234c:     	mov	w8, #0x92               ; =146
100702350:     	str	w8, [x24, #0x28]
100702354:     	ldr	x2, [x21, #0x308]
100702358:     	ldr	x0, [sp, #0x130]
10070235c:     	mov	x3, x23
100702360:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100702364:     	cbz	x0, 0x1007023c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2a74>
100702368:     	mov	x21, x0
10070236c:     	ldr	x0, [sp, #0xc8]
100702370:     	mov	x1, x20
100702374:     	mov	x2, x21
100702378:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10070237c:     	ldr	x8, [x21]
100702380:     	subs	x8, x8, #0x1
100702384:     	str	x8, [x21]
100702388:     	b.ne	0x10070239c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2a4c>
10070238c:     	ldr	x8, [x21, #0x8]
100702390:     	ldr	x8, [x8, #0x30]
100702394:     	mov	x0, x21
100702398:     	blr	x8
10070239c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007023a0:     	add	x8, x8, #0x9d0
1007023a4:     	ldr	x1, [x8]
1007023a8:     	ldr	x2, [x8, #0x338]
1007023ac:     	ldr	x0, [sp, #0xc8]
1007023b0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007023b4:     	b	0x100701cf0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x23a0>
1007023b8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007023bc:     	ldr	x2, [x8, #0xc38]
1007023c0:     	b	0x100702100 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x27b0>
1007023c4:     	ldr	x9, [sp, #0x130]
1007023c8:     	ldr	q0, [x9, #0x60]
1007023cc:     	stur	q0, [x29, #-0xc0]
1007023d0:     	ldr	x8, [x9, #0x70]
1007023d4:     	stur	x8, [x29, #-0xb0]
1007023d8:     	stp	xzr, xzr, [x9, #0x68]
1007023dc:     	str	xzr, [x9, #0x60]
1007023e0:     	ldr	x9, [sp, #0xc8]
1007023e4:     	ldr	x8, [x9]
1007023e8:     	subs	x8, x8, #0x1
1007023ec:     	str	x8, [x9]
1007023f0:     	b.ne	0x100702404 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2ab4>
1007023f4:     	ldr	x0, [sp, #0xc8]
1007023f8:     	ldr	x8, [x0, #0x8]
1007023fc:     	ldr	x8, [x8, #0x30]
100702400:     	blr	x8
100702404:     	stp	xzr, xzr, [sp, #0x108]
100702408:     	stp	xzr, xzr, [sp, #0xe8]
10070240c:     	mov	x28, #0x0               ; =0
100702410:     	str	xzr, [sp, #0x100]
100702414:     	mov	x27, #0x0               ; =0
100702418:     	stp	xzr, xzr, [sp, #0x118]
10070241c:     	str	xzr, [sp, #0xc8]
100702420:     	str	wzr, [sp, #0xb8]
100702424:     	str	xzr, [sp, #0xe0]
100702428:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070242c:     	ldr	x8, [x8, #0x380]
100702430:     	str	x8, [sp, #0xb0]
100702434:     	mov	w8, #0x1                ; =1
100702438:     	str	w8, [sp, #0xa8]
10070243c:     	mov	w21, #0x92              ; =146
100702440:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100702444:     	str	xzr, [sp, #0xf0]
100702448:     	str	xzr, [sp, #0x110]
10070244c:     	mov	x28, #0x0               ; =0
100702450:     	mov	w8, #0xa3               ; =163
100702454:     	str	w8, [x24, #0x28]
100702458:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
10070245c:     	ldr	x2, [x8, #0xd60]
100702460:     	ldr	x0, [sp, #0x130]
100702464:     	ldr	x1, [sp, #0xf8]
100702468:     	mov	x3, x27
10070246c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100702470:     	cbz	x0, 0x100702888 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2f38>
100702474:     	ldr	x8, [x0]
100702478:     	subs	x8, x8, #0x1
10070247c:     	str	x8, [x0]
100702480:     	b.ne	0x100702490 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2b40>
100702484:     	ldr	x8, [x0, #0x8]
100702488:     	ldr	x8, [x8, #0x30]
10070248c:     	blr	x8
100702490:     	adrp	x22, 0x1025fe000 <__MergedGlobals.106+0x340>
100702494:     	ldr	x2, [x22, #0xd68]
100702498:     	ldr	x0, [sp, #0x130]
10070249c:     	ldr	x1, [sp, #0xf8]
1007024a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007024a4:     	cbz	x0, 0x100702af0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x31a0>
1007024a8:     	mov	x20, x0
1007024ac:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007024b0:     	add	x8, x8, #0x9d0
1007024b4:     	ldr	x23, [x8, #0x3a0]
1007024b8:     	ldr	x2, [x8]
1007024bc:     	ldr	x0, [sp, #0x130]
1007024c0:     	ldr	x1, [sp, #0xc8]
1007024c4:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
1007024c8:     	cbz	x0, 0x100702a70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3120>
1007024cc:     	mov	x21, x0
1007024d0:     	mov	w8, #0xa4               ; =164
1007024d4:     	str	w8, [x24, #0x28]
1007024d8:     	stp	x23, x0, [x29, #-0xa0]
1007024dc:     	sub	x2, x29, #0xa0
1007024e0:     	ldr	x0, [sp, #0x130]
1007024e4:     	mov	x1, x20
1007024e8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007024ec:     	mov	x23, x0
1007024f0:     	ldr	x8, [x20]
1007024f4:     	subs	x8, x8, #0x1
1007024f8:     	str	x8, [x20]
1007024fc:     	b.eq	0x100702abc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x316c>
100702500:     	ldr	x8, [x21]
100702504:     	subs	x8, x8, #0x1
100702508:     	str	x8, [x21]
10070250c:     	b.eq	0x100702adc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x318c>
100702510:     	cbz	x23, 0x100702af0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x31a0>
100702514:     	ldr	x8, [x23]
100702518:     	subs	x8, x8, #0x1
10070251c:     	str	x8, [x23]
100702520:     	b.ne	0x100702534 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2be4>
100702524:     	ldr	x8, [x23, #0x8]
100702528:     	ldr	x8, [x8, #0x30]
10070252c:     	mov	x0, x23
100702530:     	blr	x8
100702534:     	ldr	x2, [x22, #0xd68]
100702538:     	ldr	x0, [sp, #0x130]
10070253c:     	ldr	x1, [sp, #0xf8]
100702540:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100702544:     	cbz	x0, 0x100702c8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x333c>
100702548:     	mov	x23, x0
10070254c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100702550:     	ldr	x8, [x8, #0xd78]
100702554:     	str	x8, [sp, #0x108]
100702558:     	ldp	x1, x0, [sp, #0x118]
10070255c:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
100702560:     	cbz	x0, 0x100702b34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x31e4>
100702564:     	mov	x20, x0
100702568:     	ldr	x1, [x26, #0x18]
10070256c:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
100702570:     	mov	x21, x0
100702574:     	ldr	x8, [x20]
100702578:     	subs	x8, x8, #0x1
10070257c:     	str	x8, [x20]
100702580:     	b.ne	0x100702594 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2c44>
100702584:     	ldr	x8, [x20, #0x8]
100702588:     	ldr	x8, [x8, #0x30]
10070258c:     	mov	x0, x20
100702590:     	blr	x8
100702594:     	cbz	x21, 0x100702b34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x31e4>
100702598:     	mov	x0, x21
10070259c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007025a0:     	mov	x20, x0
1007025a4:     	ldr	x8, [x21]
1007025a8:     	subs	x8, x8, #0x1
1007025ac:     	str	x8, [x21]
1007025b0:     	b.ne	0x1007025c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2c74>
1007025b4:     	ldr	x8, [x21, #0x8]
1007025b8:     	ldr	x8, [x8, #0x30]
1007025bc:     	mov	x0, x21
1007025c0:     	blr	x8
1007025c4:     	cbz	x20, 0x100702b34 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x31e4>
1007025c8:     	mov	w8, #0xa5               ; =165
1007025cc:     	str	w8, [x24, #0x28]
1007025d0:     	ldr	x8, [sp, #0x108]
1007025d4:     	stp	x8, x20, [x29, #-0xa0]
1007025d8:     	sub	x2, x29, #0xa0
1007025dc:     	ldr	x0, [sp, #0x130]
1007025e0:     	mov	x1, x23
1007025e4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007025e8:     	mov	x21, x0
1007025ec:     	ldr	x8, [x23]
1007025f0:     	subs	x8, x8, #0x1
1007025f4:     	str	x8, [x23]
1007025f8:     	b.eq	0x100702c58 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3308>
1007025fc:     	ldr	x8, [x20]
100702600:     	subs	x8, x8, #0x1
100702604:     	str	x8, [x20]
100702608:     	b.eq	0x100702c78 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3328>
10070260c:     	cbz	x21, 0x100702c8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x333c>
100702610:     	ldr	x8, [x21]
100702614:     	subs	x8, x8, #0x1
100702618:     	str	x8, [x21]
10070261c:     	b.ne	0x100702630 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2ce0>
100702620:     	ldr	x8, [x21, #0x8]
100702624:     	ldr	x8, [x8, #0x30]
100702628:     	mov	x0, x21
10070262c:     	blr	x8
100702630:     	mov	w8, #0xa6               ; =166
100702634:     	str	w8, [x24, #0x28]
100702638:     	adrp	x21, 0x1025fe000 <__MergedGlobals.106+0x340>
10070263c:     	add	x21, x21, #0xd68
100702640:     	ldr	x2, [x21]
100702644:     	ldr	x8, [x21, #0x18]
100702648:     	add	x3, x8, #0x18
10070264c:     	ldr	x0, [sp, #0x130]
100702650:     	ldr	x1, [sp, #0xf8]
100702654:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100702658:     	cbz	x0, 0x100702d80 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3430>
10070265c:     	ldr	x8, [x0]
100702660:     	subs	x8, x8, #0x1
100702664:     	str	x8, [x0]
100702668:     	b.ne	0x100702678 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2d28>
10070266c:     	ldr	x8, [x0, #0x8]
100702670:     	ldr	x8, [x8, #0x30]
100702674:     	blr	x8
100702678:     	mov	w8, #0xa7               ; =167
10070267c:     	str	w8, [x24, #0x28]
100702680:     	ldr	x2, [x21]
100702684:     	ldr	x8, [x21, #0x20]
100702688:     	add	x3, x8, #0x18
10070268c:     	ldr	x0, [sp, #0x130]
100702690:     	ldr	x1, [sp, #0xf8]
100702694:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100702698:     	cbz	x0, 0x100702dc4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3474>
10070269c:     	ldr	x8, [x0]
1007026a0:     	subs	x8, x8, #0x1
1007026a4:     	str	x8, [x0]
1007026a8:     	b.ne	0x1007026b8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2d68>
1007026ac:     	ldr	x8, [x0, #0x8]
1007026b0:     	ldr	x8, [x8, #0x30]
1007026b4:     	blr	x8
1007026b8:     	mov	w8, #0xa8               ; =168
1007026bc:     	str	w8, [x24, #0x28]
1007026c0:     	ldr	x2, [x21]
1007026c4:     	ldr	x8, [x21, #0x28]
1007026c8:     	add	x3, x8, #0x18
1007026cc:     	ldr	x0, [sp, #0x130]
1007026d0:     	ldr	x1, [sp, #0xf8]
1007026d4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007026d8:     	cbz	x0, 0x100702e08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x34b8>
1007026dc:     	ldr	x8, [x0]
1007026e0:     	subs	x8, x8, #0x1
1007026e4:     	str	x8, [x0]
1007026e8:     	b.ne	0x1007026f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2da8>
1007026ec:     	ldr	x8, [x0, #0x8]
1007026f0:     	ldr	x8, [x8, #0x30]
1007026f4:     	blr	x8
1007026f8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007026fc:     	ldr	x2, [x8, #0x9d0]
100702700:     	ldr	x0, [sp, #0x130]
100702704:     	ldr	x1, [sp, #0xc8]
100702708:     	bl	0x1006f4864 <_LOOKUP_SUBSCRIPT>
10070270c:     	cbz	x0, 0x100702754 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2e04>
100702710:     	mov	x20, x0
100702714:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100702718:     	ldr	x1, [x8, #0xd08]
10070271c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100702720:     	mov	x23, x0
100702724:     	ldr	x8, [x20]
100702728:     	subs	x8, x8, #0x1
10070272c:     	str	x8, [x20]
100702730:     	b.ne	0x100702744 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2df4>
100702734:     	ldr	x8, [x20, #0x8]
100702738:     	ldr	x8, [x8, #0x30]
10070273c:     	mov	x0, x20
100702740:     	blr	x8
100702744:     	cmp	w23, #0x1
100702748:     	b.eq	0x100702e4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x34fc>
10070274c:     	cmn	w23, #0x1
100702750:     	b.ne	0x100702e8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x353c>
100702754:     	str	xzr, [sp, #0x108]
100702758:     	str	wzr, [sp, #0xb8]
10070275c:     	str	xzr, [sp, #0xe0]
100702760:     	ldr	x9, [sp, #0x130]
100702764:     	ldr	q0, [x9, #0x60]
100702768:     	stur	q0, [x29, #-0xc0]
10070276c:     	ldr	x8, [x9, #0x70]
100702770:     	stur	x8, [x29, #-0xb0]
100702774:     	stp	xzr, xzr, [x9, #0x68]
100702778:     	str	xzr, [x9, #0x60]
10070277c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100702780:     	ldr	x8, [x8, #0x380]
100702784:     	str	x8, [sp, #0xb0]
100702788:     	mov	w8, #0x1                ; =1
10070278c:     	str	w8, [sp, #0xa8]
100702790:     	mov	w21, #0xa9              ; =169
100702794:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100702798:     	bl	0x1006f4be4 <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$re>
10070279c:     	cbz	x0, 0x10070313c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x37ec>
1007027a0:     	mov	x1, x0
1007027a4:     	ldr	x10, [x28, #0x340]
1007027a8:     	mov	w9, #0x99               ; =153
1007027ac:     	str	w9, [x24, #0x28]
1007027b0:     	ldr	x8, [sp, #0x100]
1007027b4:     	stp	x10, x8, [x29, #-0xa0]
1007027b8:     	ldr	x2, [x28]
1007027bc:     	sub	x3, x29, #0xa0
1007027c0:     	ldr	x0, [sp, #0x130]
1007027c4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007027c8:     	mov	x28, x0
1007027cc:     	cbz	x0, 0x1007028cc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2f7c>
1007027d0:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
1007027d4:     	cbz	x0, 0x100703398 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3a48>
1007027d8:     	mov	x20, x0
1007027dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007027e0:     	ldr	x8, [x8, #0x388]
1007027e4:     	cmp	x28, x8
1007027e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007027ec:     	ldr	x8, [x8, #0x3a0]
1007027f0:     	csel	x21, x22, x8, eq
1007027f4:     	mov	x0, x21
1007027f8:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1007027fc:     	cmp	w0, #0x1
100702800:     	b.ne	0x100702914 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2fc4>
100702804:     	mov	w8, #0x9a               ; =154
100702808:     	str	w8, [x24, #0x28]
10070280c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100702810:     	ldr	x2, [x8, #0xd28]
100702814:     	ldr	x0, [sp, #0x130]
100702818:     	mov	x1, x28
10070281c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100702820:     	cbz	x0, 0x100702a28 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x30d8>
100702824:     	mov	x22, x0
100702828:     	ldr	x0, [sp, #0x130]
10070282c:     	mov	x1, x22
100702830:     	bl	0x10256facc <_BUILTIN_ANY>
100702834:     	mov	x21, x0
100702838:     	ldr	x8, [x22]
10070283c:     	subs	x8, x8, #0x1
100702840:     	str	x8, [x22]
100702844:     	b.ne	0x100702858 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2f08>
100702848:     	ldr	x8, [x22, #0x8]
10070284c:     	ldr	x8, [x8, #0x30]
100702850:     	mov	x0, x22
100702854:     	blr	x8
100702858:     	cbnz	x21, 0x100702920 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2fd0>
10070285c:     	b	0x100702a28 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x30d8>
100702860:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100702864:     	ldr	x2, [x8, #0xa28]
100702868:     	sub	x1, x29, #0xc0
10070286c:     	ldr	x0, [sp, #0x130]
100702870:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100702874:     	ldr	x8, [x20]
100702878:     	subs	x8, x8, #0x1
10070287c:     	str	x8, [x20]
100702880:     	b.ne	0x1007020d0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2780>
100702884:     	b	0x1007020c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2770>
100702888:     	str	xzr, [sp, #0x108]
10070288c:     	str	wzr, [sp, #0xb8]
100702890:     	str	xzr, [sp, #0xe0]
100702894:     	ldr	x9, [sp, #0x130]
100702898:     	ldr	q0, [x9, #0x60]
10070289c:     	stur	q0, [x29, #-0xc0]
1007028a0:     	ldr	x8, [x9, #0x70]
1007028a4:     	stur	x8, [x29, #-0xb0]
1007028a8:     	stp	xzr, xzr, [x9, #0x68]
1007028ac:     	str	xzr, [x9, #0x60]
1007028b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007028b4:     	ldr	x8, [x8, #0x380]
1007028b8:     	str	x8, [sp, #0xb0]
1007028bc:     	mov	w8, #0x1                ; =1
1007028c0:     	str	w8, [sp, #0xa8]
1007028c4:     	mov	w21, #0xa3              ; =163
1007028c8:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
1007028cc:     	stp	xzr, xzr, [sp, #0x108]
1007028d0:     	str	xzr, [sp, #0xf0]
1007028d4:     	str	wzr, [sp, #0xb8]
1007028d8:     	str	xzr, [sp, #0xe0]
1007028dc:     	ldr	x9, [sp, #0x130]
1007028e0:     	ldr	q0, [x9, #0x60]
1007028e4:     	stur	q0, [x29, #-0xc0]
1007028e8:     	ldr	x8, [x9, #0x70]
1007028ec:     	stur	x8, [x29, #-0xb0]
1007028f0:     	stp	xzr, xzr, [x9, #0x68]
1007028f4:     	str	xzr, [x9, #0x60]
1007028f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007028fc:     	ldr	x8, [x8, #0x380]
100702900:     	str	x8, [sp, #0xb0]
100702904:     	mov	w8, #0x1                ; =1
100702908:     	str	w8, [sp, #0xa8]
10070290c:     	mov	w21, #0x99              ; =153
100702910:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100702914:     	ldr	x8, [x21]
100702918:     	add	x8, x8, #0x1
10070291c:     	str	x8, [x21]
100702920:     	adrp	x10, 0x1025fe000 <__MergedGlobals.106+0x340>
100702924:     	add	x10, x10, #0xd30
100702928:     	ldr	x8, [x10, #0x10]
10070292c:     	mov	w9, #0x9a               ; =154
100702930:     	str	w9, [x24, #0x28]
100702934:     	mov	x23, x10
100702938:     	ldr	q0, [x10]
10070293c:     	sub	x9, x29, #0xa0
100702940:     	stur	q0, [x9, #0x8]
100702944:     	stur	x21, [x29, #-0xa0]
100702948:     	stur	x8, [x29, #-0x88]
10070294c:     	sub	x2, x29, #0xa0
100702950:     	ldr	x0, [sp, #0x130]
100702954:     	mov	x1, x20
100702958:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10070295c:     	mov	x20, x0
100702960:     	ldr	x8, [x21]
100702964:     	subs	x8, x8, #0x1
100702968:     	str	x8, [x21]
10070296c:     	b.ne	0x100702980 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3030>
100702970:     	ldr	x8, [x21, #0x8]
100702974:     	ldr	x8, [x8, #0x30]
100702978:     	mov	x0, x21
10070297c:     	blr	x8
100702980:     	cbz	x20, 0x100702a28 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x30d8>
100702984:     	ldr	x8, [x20]
100702988:     	subs	x8, x8, #0x1
10070298c:     	str	x8, [x20]
100702990:     	b.ne	0x1007029a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3054>
100702994:     	ldr	x8, [x20, #0x8]
100702998:     	ldr	x8, [x8, #0x30]
10070299c:     	mov	x0, x20
1007029a0:     	blr	x8
1007029a4:     	mov	w8, #0x9b               ; =155
1007029a8:     	str	w8, [x24, #0x28]
1007029ac:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007029b0:     	ldr	x2, [x8, #0xd28]
1007029b4:     	ldr	x0, [sp, #0x130]
1007029b8:     	mov	x1, x28
1007029bc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007029c0:     	cbnz	x0, 0x100702b80 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3230>
1007029c4:     	ldr	x9, [sp, #0x130]
1007029c8:     	ldr	q0, [x9, #0x60]
1007029cc:     	stur	q0, [x29, #-0xc0]
1007029d0:     	ldr	x8, [x9, #0x70]
1007029d4:     	stur	x8, [x29, #-0xb0]
1007029d8:     	stp	xzr, xzr, [x9, #0x68]
1007029dc:     	str	xzr, [x9, #0x60]
1007029e0:     	stur	x8, [x29, #-0xd0]
1007029e4:     	ldur	q0, [x29, #-0xc0]
1007029e8:     	stur	q0, [x29, #-0xe0]
1007029ec:     	stp	xzr, xzr, [sp, #0x108]
1007029f0:     	str	xzr, [sp, #0xf0]
1007029f4:     	str	wzr, [sp, #0xb8]
1007029f8:     	str	xzr, [sp, #0xe0]
1007029fc:     	ldur	q0, [x29, #-0xe0]
100702a00:     	stur	q0, [x29, #-0xc0]
100702a04:     	ldur	x8, [x29, #-0xd0]
100702a08:     	stur	x8, [x29, #-0xb0]
100702a0c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100702a10:     	ldr	x8, [x8, #0x380]
100702a14:     	str	x8, [sp, #0xb0]
100702a18:     	mov	w8, #0x1                ; =1
100702a1c:     	str	w8, [sp, #0xa8]
100702a20:     	mov	w21, #0x9b              ; =155
100702a24:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100702a28:     	stp	xzr, xzr, [sp, #0x108]
100702a2c:     	str	xzr, [sp, #0xf0]
100702a30:     	str	wzr, [sp, #0xb8]
100702a34:     	str	xzr, [sp, #0xe0]
100702a38:     	ldr	x9, [sp, #0x130]
100702a3c:     	ldr	q0, [x9, #0x60]
100702a40:     	stur	q0, [x29, #-0xc0]
100702a44:     	ldr	x8, [x9, #0x70]
100702a48:     	stur	x8, [x29, #-0xb0]
100702a4c:     	stp	xzr, xzr, [x9, #0x68]
100702a50:     	str	xzr, [x9, #0x60]
100702a54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100702a58:     	ldr	x8, [x8, #0x380]
100702a5c:     	str	x8, [sp, #0xb0]
100702a60:     	mov	w8, #0x1                ; =1
100702a64:     	str	w8, [sp, #0xa8]
100702a68:     	mov	w21, #0x9a              ; =154
100702a6c:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100702a70:     	ldr	x9, [sp, #0x130]
100702a74:     	ldr	q0, [x9, #0x60]
100702a78:     	stur	q0, [x29, #-0xc0]
100702a7c:     	ldr	x8, [x9, #0x70]
100702a80:     	stur	x8, [x29, #-0xb0]
100702a84:     	stp	xzr, xzr, [x9, #0x68]
100702a88:     	str	xzr, [x9, #0x60]
100702a8c:     	ldr	x8, [x20]
100702a90:     	subs	x8, x8, #0x1
100702a94:     	str	x8, [x20]
100702a98:     	b.ne	0x100702aac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x315c>
100702a9c:     	ldr	x8, [x20, #0x8]
100702aa0:     	ldr	x8, [x8, #0x30]
100702aa4:     	mov	x0, x20
100702aa8:     	blr	x8
100702aac:     	str	xzr, [sp, #0x108]
100702ab0:     	str	wzr, [sp, #0xb8]
100702ab4:     	str	xzr, [sp, #0xe0]
100702ab8:     	b	0x100702b18 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x31c8>
100702abc:     	ldr	x8, [x20, #0x8]
100702ac0:     	ldr	x8, [x8, #0x30]
100702ac4:     	mov	x0, x20
100702ac8:     	blr	x8
100702acc:     	ldr	x8, [x21]
100702ad0:     	subs	x8, x8, #0x1
100702ad4:     	str	x8, [x21]
100702ad8:     	b.ne	0x100702510 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2bc0>
100702adc:     	ldr	x8, [x21, #0x8]
100702ae0:     	ldr	x8, [x8, #0x30]
100702ae4:     	mov	x0, x21
100702ae8:     	blr	x8
100702aec:     	cbnz	x23, 0x100702514 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2bc4>
100702af0:     	str	xzr, [sp, #0x108]
100702af4:     	str	wzr, [sp, #0xb8]
100702af8:     	str	xzr, [sp, #0xe0]
100702afc:     	ldr	x9, [sp, #0x130]
100702b00:     	ldr	q0, [x9, #0x60]
100702b04:     	stur	q0, [x29, #-0xc0]
100702b08:     	ldr	x8, [x9, #0x70]
100702b0c:     	stur	x8, [x29, #-0xb0]
100702b10:     	stp	xzr, xzr, [x9, #0x68]
100702b14:     	str	xzr, [x9, #0x60]
100702b18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100702b1c:     	ldr	x8, [x8, #0x380]
100702b20:     	str	x8, [sp, #0xb0]
100702b24:     	mov	w8, #0x1                ; =1
100702b28:     	str	w8, [sp, #0xa8]
100702b2c:     	mov	w21, #0xa4              ; =164
100702b30:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100702b34:     	ldr	x9, [sp, #0x130]
100702b38:     	ldr	q0, [x9, #0x60]
100702b3c:     	stur	q0, [x29, #-0xc0]
100702b40:     	ldr	x8, [x9, #0x70]
100702b44:     	stur	x8, [x29, #-0xb0]
100702b48:     	stp	xzr, xzr, [x9, #0x68]
100702b4c:     	str	xzr, [x9, #0x60]
100702b50:     	ldr	x8, [x23]
100702b54:     	subs	x8, x8, #0x1
100702b58:     	str	x8, [x23]
100702b5c:     	b.ne	0x100702b70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3220>
100702b60:     	ldr	x8, [x23, #0x8]
100702b64:     	ldr	x8, [x8, #0x30]
100702b68:     	mov	x0, x23
100702b6c:     	blr	x8
100702b70:     	str	xzr, [sp, #0x108]
100702b74:     	str	wzr, [sp, #0xb8]
100702b78:     	str	xzr, [sp, #0xe0]
100702b7c:     	b	0x100702cb4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3364>
100702b80:     	mov	x21, x0
100702b84:     	bl	0x102497d8c <_MAKE_UNPACK_ITERATOR>
100702b88:     	mov	x20, x0
100702b8c:     	ldr	x8, [x21]
100702b90:     	subs	x8, x8, #0x1
100702b94:     	str	x8, [x21]
100702b98:     	b.ne	0x100702bac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x325c>
100702b9c:     	ldr	x8, [x21, #0x8]
100702ba0:     	ldr	x8, [x8, #0x30]
100702ba4:     	mov	x0, x21
100702ba8:     	blr	x8
100702bac:     	cbz	x20, 0x1007029c4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3074>
100702bb0:     	sub	x1, x29, #0xc0
100702bb4:     	ldr	x0, [sp, #0x130]
100702bb8:     	mov	x2, x20
100702bbc:     	mov	w3, #0x0                ; =0
100702bc0:     	mov	w4, #0x2                ; =2
100702bc4:     	bl	0x1006f192c <_UNPACK_NEXT>
100702bc8:     	str	x0, [sp, #0x110]
100702bcc:     	cbz	x0, 0x100702cd0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3380>
100702bd0:     	sub	x1, x29, #0xc0
100702bd4:     	ldr	x0, [sp, #0x130]
100702bd8:     	mov	x2, x20
100702bdc:     	mov	w3, #0x1                ; =1
100702be0:     	mov	w4, #0x2                ; =2
100702be4:     	bl	0x1006f192c <_UNPACK_NEXT>
100702be8:     	str	x0, [sp, #0xf0]
100702bec:     	cbz	x0, 0x100702cd0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3380>
100702bf0:     	sub	x1, x29, #0xc0
100702bf4:     	ldr	x0, [sp, #0x130]
100702bf8:     	mov	x2, x20
100702bfc:     	mov	w3, #0x2                ; =2
100702c00:     	bl	0x1006f19a8 <_UNPACK_ITERATOR_CHECK>
100702c04:     	tbz	w0, #0x0, 0x100702cd4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3384>
100702c08:     	ldr	x8, [x20]
100702c0c:     	subs	x8, x8, #0x1
100702c10:     	str	x8, [x20]
100702c14:     	b.eq	0x100702ef0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x35a0>
100702c18:     	ldr	x8, [sp, #0x110]
100702c1c:     	ldr	x8, [x8]
100702c20:     	cbz	x8, 0x100702f0c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x35bc>
100702c24:     	ldr	x8, [sp, #0xf0]
100702c28:     	ldr	x8, [x8]
100702c2c:     	cbz	x8, 0x100702f28 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x35d8>
100702c30:     	ldr	x0, [sp, #0x110]
100702c34:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
100702c38:     	cbz	w0, 0x100702f44 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x35f4>
100702c3c:     	cmn	w0, #0x1
100702c40:     	b.eq	0x1007030f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x37a8>
100702c44:     	ldr	x0, [sp, #0x110]
100702c48:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100702c4c:     	str	x0, [sp, #0xc0]
100702c50:     	cbnz	x0, 0x100702fec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x369c>
100702c54:     	b	0x1007030f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x37a8>
100702c58:     	ldr	x8, [x23, #0x8]
100702c5c:     	ldr	x8, [x8, #0x30]
100702c60:     	mov	x0, x23
100702c64:     	blr	x8
100702c68:     	ldr	x8, [x20]
100702c6c:     	subs	x8, x8, #0x1
100702c70:     	str	x8, [x20]
100702c74:     	b.ne	0x10070260c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2cbc>
100702c78:     	ldr	x8, [x20, #0x8]
100702c7c:     	ldr	x8, [x8, #0x30]
100702c80:     	mov	x0, x20
100702c84:     	blr	x8
100702c88:     	cbnz	x21, 0x100702610 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2cc0>
100702c8c:     	str	xzr, [sp, #0x108]
100702c90:     	str	wzr, [sp, #0xb8]
100702c94:     	str	xzr, [sp, #0xe0]
100702c98:     	ldr	x9, [sp, #0x130]
100702c9c:     	ldr	q0, [x9, #0x60]
100702ca0:     	stur	q0, [x29, #-0xc0]
100702ca4:     	ldr	x8, [x9, #0x70]
100702ca8:     	stur	x8, [x29, #-0xb0]
100702cac:     	stp	xzr, xzr, [x9, #0x68]
100702cb0:     	str	xzr, [x9, #0x60]
100702cb4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100702cb8:     	ldr	x8, [x8, #0x380]
100702cbc:     	str	x8, [sp, #0xb0]
100702cc0:     	mov	w8, #0x1                ; =1
100702cc4:     	str	w8, [sp, #0xa8]
100702cc8:     	mov	w21, #0xa5              ; =165
100702ccc:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100702cd0:     	str	xzr, [sp, #0xf0]
100702cd4:     	ldur	q0, [x29, #-0xc0]
100702cd8:     	stur	q0, [x29, #-0xa0]
100702cdc:     	ldur	x8, [x29, #-0xb0]
100702ce0:     	stur	x8, [x29, #-0x90]
100702ce4:     	stp	xzr, xzr, [x29, #-0xb8]
100702ce8:     	stur	xzr, [x29, #-0xc0]
100702cec:     	ldr	x8, [x20]
100702cf0:     	subs	x8, x8, #0x1
100702cf4:     	str	x8, [x20]
100702cf8:     	b.ne	0x100702d0c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x33bc>
100702cfc:     	ldr	x8, [x20, #0x8]
100702d00:     	ldr	x8, [x8, #0x30]
100702d04:     	mov	x0, x20
100702d08:     	blr	x8
100702d0c:     	ldur	q0, [x29, #-0xa0]
100702d10:     	stur	q0, [x29, #-0xe0]
100702d14:     	ldur	x8, [x29, #-0x90]
100702d18:     	stur	x8, [x29, #-0xd0]
100702d1c:     	stp	xzr, xzr, [x29, #-0xb8]
100702d20:     	stur	xzr, [x29, #-0xc0]
100702d24:     	ldr	x8, [sp, #0x110]
100702d28:     	cbz	x8, 0x100702d50 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3400>
100702d2c:     	ldr	x9, [sp, #0x110]
100702d30:     	ldr	x8, [x9]
100702d34:     	subs	x8, x8, #0x1
100702d38:     	str	x8, [x9]
100702d3c:     	b.ne	0x100702d50 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3400>
100702d40:     	ldr	x0, [sp, #0x110]
100702d44:     	ldr	x8, [x0, #0x8]
100702d48:     	ldr	x8, [x8, #0x30]
100702d4c:     	blr	x8
100702d50:     	ldr	x8, [sp, #0xf0]
100702d54:     	cbz	x8, 0x1007029ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x309c>
100702d58:     	ldr	x9, [sp, #0xf0]
100702d5c:     	ldr	x8, [x9]
100702d60:     	subs	x8, x8, #0x1
100702d64:     	str	x8, [x9]
100702d68:     	b.ne	0x1007029ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x309c>
100702d6c:     	ldr	x0, [sp, #0xf0]
100702d70:     	ldr	x8, [x0, #0x8]
100702d74:     	ldr	x8, [x8, #0x30]
100702d78:     	blr	x8
100702d7c:     	b	0x1007029ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x309c>
100702d80:     	str	xzr, [sp, #0x108]
100702d84:     	str	wzr, [sp, #0xb8]
100702d88:     	str	xzr, [sp, #0xe0]
100702d8c:     	ldr	x9, [sp, #0x130]
100702d90:     	ldr	q0, [x9, #0x60]
100702d94:     	stur	q0, [x29, #-0xc0]
100702d98:     	ldr	x8, [x9, #0x70]
100702d9c:     	stur	x8, [x29, #-0xb0]
100702da0:     	stp	xzr, xzr, [x9, #0x68]
100702da4:     	str	xzr, [x9, #0x60]
100702da8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100702dac:     	ldr	x8, [x8, #0x380]
100702db0:     	str	x8, [sp, #0xb0]
100702db4:     	mov	w8, #0x1                ; =1
100702db8:     	str	w8, [sp, #0xa8]
100702dbc:     	mov	w21, #0xa6              ; =166
100702dc0:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100702dc4:     	str	xzr, [sp, #0x108]
100702dc8:     	str	wzr, [sp, #0xb8]
100702dcc:     	str	xzr, [sp, #0xe0]
100702dd0:     	ldr	x9, [sp, #0x130]
100702dd4:     	ldr	q0, [x9, #0x60]
100702dd8:     	stur	q0, [x29, #-0xc0]
100702ddc:     	ldr	x8, [x9, #0x70]
100702de0:     	stur	x8, [x29, #-0xb0]
100702de4:     	stp	xzr, xzr, [x9, #0x68]
100702de8:     	str	xzr, [x9, #0x60]
100702dec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100702df0:     	ldr	x8, [x8, #0x380]
100702df4:     	str	x8, [sp, #0xb0]
100702df8:     	mov	w8, #0x1                ; =1
100702dfc:     	str	w8, [sp, #0xa8]
100702e00:     	mov	w21, #0xa7              ; =167
100702e04:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100702e08:     	str	xzr, [sp, #0x108]
100702e0c:     	str	wzr, [sp, #0xb8]
100702e10:     	str	xzr, [sp, #0xe0]
100702e14:     	ldr	x9, [sp, #0x130]
100702e18:     	ldr	q0, [x9, #0x60]
100702e1c:     	stur	q0, [x29, #-0xc0]
100702e20:     	ldr	x8, [x9, #0x70]
100702e24:     	stur	x8, [x29, #-0xb0]
100702e28:     	stp	xzr, xzr, [x9, #0x68]
100702e2c:     	str	xzr, [x9, #0x60]
100702e30:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100702e34:     	ldr	x8, [x8, #0x380]
100702e38:     	str	x8, [sp, #0xb0]
100702e3c:     	mov	w8, #0x1                ; =1
100702e40:     	str	w8, [sp, #0xa8]
100702e44:     	mov	w21, #0xa8              ; =168
100702e48:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100702e4c:     	mov	w8, #0xaa               ; =170
100702e50:     	str	w8, [x24, #0x28]
100702e54:     	ldr	x2, [x21]
100702e58:     	ldr	x8, [x21, #0x30]
100702e5c:     	add	x3, x8, #0x18
100702e60:     	ldr	x0, [sp, #0x130]
100702e64:     	ldr	x1, [sp, #0xf8]
100702e68:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100702e6c:     	cbz	x0, 0x1007033d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3a88>
100702e70:     	ldr	x8, [x0]
100702e74:     	subs	x8, x8, #0x1
100702e78:     	str	x8, [x0]
100702e7c:     	b.ne	0x100702e8c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x353c>
100702e80:     	ldr	x8, [x0, #0x8]
100702e84:     	ldr	x8, [x8, #0x30]
100702e88:     	blr	x8
100702e8c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100702e90:     	ldr	x1, [x8, #0xd58]
100702e94:     	mov	x0, x27
100702e98:     	bl	0x10257fa44 <_RICH_COMPARE_EQ_NBOOL_OBJECT_LONG>
100702e9c:     	cmp	w0, #0x1
100702ea0:     	b.eq	0x100703168 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3818>
100702ea4:     	cmn	w0, #0x1
100702ea8:     	b.ne	0x1007032c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3970>
100702eac:     	str	xzr, [sp, #0x108]
100702eb0:     	str	wzr, [sp, #0xb8]
100702eb4:     	str	xzr, [sp, #0xe0]
100702eb8:     	ldr	x9, [sp, #0x130]
100702ebc:     	ldr	q0, [x9, #0x60]
100702ec0:     	stur	q0, [x29, #-0xc0]
100702ec4:     	ldr	x8, [x9, #0x70]
100702ec8:     	stur	x8, [x29, #-0xb0]
100702ecc:     	stp	xzr, xzr, [x9, #0x68]
100702ed0:     	str	xzr, [x9, #0x60]
100702ed4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100702ed8:     	ldr	x8, [x8, #0x380]
100702edc:     	str	x8, [sp, #0xb0]
100702ee0:     	mov	w8, #0x1                ; =1
100702ee4:     	str	w8, [sp, #0xa8]
100702ee8:     	mov	w21, #0xab              ; =171
100702eec:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100702ef0:     	ldr	x8, [x20, #0x8]
100702ef4:     	ldr	x8, [x8, #0x30]
100702ef8:     	mov	x0, x20
100702efc:     	blr	x8
100702f00:     	ldr	x8, [sp, #0x110]
100702f04:     	ldr	x8, [x8]
100702f08:     	cbnz	x8, 0x100702c24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x32d4>
100702f0c:     	ldr	x0, [sp, #0x110]
100702f10:     	ldr	x8, [x0, #0x8]
100702f14:     	ldr	x8, [x8, #0x30]
100702f18:     	blr	x8
100702f1c:     	ldr	x8, [sp, #0xf0]
100702f20:     	ldr	x8, [x8]
100702f24:     	cbnz	x8, 0x100702c30 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x32e0>
100702f28:     	ldr	x0, [sp, #0xf0]
100702f2c:     	ldr	x8, [x0, #0x8]
100702f30:     	ldr	x8, [x8, #0x30]
100702f34:     	blr	x8
100702f38:     	ldr	x0, [sp, #0x110]
100702f3c:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
100702f40:     	cbnz	w0, 0x100702c3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x32ec>
100702f44:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100702f48:     	ldr	x0, [x8, #0xd48]
100702f4c:     	bl	0x1006fcd04 <_LOOKUP_BUILTIN>
100702f50:     	mov	x22, x0
100702f54:     	ldr	x8, [x26, #0x10]
100702f58:     	str	x8, [sp, #0x108]
100702f5c:     	ldr	x0, [sp, #0xf0]
100702f60:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100702f64:     	cbz	x0, 0x1007030f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x37a8>
100702f68:     	mov	x20, x0
100702f6c:     	ldr	x0, [sp, #0xe8]
100702f70:     	mov	x1, x20
100702f74:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
100702f78:     	mov	x21, x0
100702f7c:     	ldr	x8, [x20]
100702f80:     	subs	x8, x8, #0x1
100702f84:     	str	x8, [x20]
100702f88:     	b.ne	0x100702f9c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x364c>
100702f8c:     	ldr	x8, [x20, #0x8]
100702f90:     	ldr	x8, [x8, #0x30]
100702f94:     	mov	x0, x20
100702f98:     	blr	x8
100702f9c:     	cbz	x21, 0x1007030f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x37a8>
100702fa0:     	mov	w8, #0x9c               ; =156
100702fa4:     	str	w8, [x24, #0x28]
100702fa8:     	ldr	x8, [sp, #0x108]
100702fac:     	stp	x8, x21, [x29, #-0xa0]
100702fb0:     	sub	x2, x29, #0xa0
100702fb4:     	ldr	x0, [sp, #0x130]
100702fb8:     	mov	x1, x22
100702fbc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100702fc0:     	str	x0, [sp, #0xc0]
100702fc4:     	ldr	x8, [x21]
100702fc8:     	subs	x8, x8, #0x1
100702fcc:     	str	x8, [x21]
100702fd0:     	b.ne	0x100702fe4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3694>
100702fd4:     	ldr	x8, [x21, #0x8]
100702fd8:     	ldr	x8, [x8, #0x30]
100702fdc:     	mov	x0, x21
100702fe0:     	blr	x8
100702fe4:     	ldr	x8, [sp, #0xc0]
100702fe8:     	cbz	x8, 0x1007030f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x37a8>
100702fec:     	ldr	x9, [sp, #0x118]
100702ff0:     	ldr	x8, [x9]
100702ff4:     	subs	x8, x8, #0x1
100702ff8:     	str	x8, [x9]
100702ffc:     	b.ne	0x100703010 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x36c0>
100703000:     	ldr	x0, [sp, #0x118]
100703004:     	ldr	x8, [x0, #0x8]
100703008:     	ldr	x8, [x8, #0x30]
10070300c:     	blr	x8
100703010:     	ldr	x0, [sp, #0x110]
100703014:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
100703018:     	cbz	w0, 0x10070341c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3acc>
10070301c:     	cmn	w0, #0x1
100703020:     	b.eq	0x1007030b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3764>
100703024:     	ldr	x0, [sp, #0xf0]
100703028:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
10070302c:     	cbz	w0, 0x10070341c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3acc>
100703030:     	cmn	w0, #0x1
100703034:     	b.eq	0x1007030b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3764>
100703038:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
10070303c:     	ldr	x0, [x8, #0xb28]
100703040:     	bl	0x1006fcd04 <_LOOKUP_BUILTIN>
100703044:     	mov	x22, x0
100703048:     	ldr	x1, [x26, #0x18]
10070304c:     	ldr	x0, [sp, #0xe8]
100703050:     	bl	0x102429ff4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_LONG>
100703054:     	cbz	x0, 0x1007030b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3764>
100703058:     	mov	x20, x0
10070305c:     	ldr	x0, [sp, #0xf0]
100703060:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100703064:     	cbz	x0, 0x10070398c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x403c>
100703068:     	mov	x21, x0
10070306c:     	mov	w8, #0x9d               ; =157
100703070:     	str	w8, [x24, #0x28]
100703074:     	stp	x20, x0, [x29, #-0xa0]
100703078:     	sub	x2, x29, #0xa0
10070307c:     	ldr	x0, [sp, #0x130]
100703080:     	mov	x1, x22
100703084:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100703088:     	str	x0, [sp, #0x118]
10070308c:     	ldr	x8, [x20]
100703090:     	subs	x8, x8, #0x1
100703094:     	str	x8, [x20]
100703098:     	b.eq	0x100703a4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x40fc>
10070309c:     	ldr	x8, [x21]
1007030a0:     	subs	x8, x8, #0x1
1007030a4:     	str	x8, [x21]
1007030a8:     	b.eq	0x100703a6c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x411c>
1007030ac:     	ldr	x8, [sp, #0x118]
1007030b0:     	cbnz	x8, 0x100703430 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3ae0>
1007030b4:     	str	xzr, [sp, #0x108]
1007030b8:     	str	wzr, [sp, #0xb8]
1007030bc:     	str	xzr, [sp, #0xe0]
1007030c0:     	ldr	x9, [sp, #0x130]
1007030c4:     	ldr	q0, [x9, #0x60]
1007030c8:     	stur	q0, [x29, #-0xc0]
1007030cc:     	ldr	x8, [x9, #0x70]
1007030d0:     	stur	x8, [x29, #-0xb0]
1007030d4:     	stp	xzr, xzr, [x9, #0x68]
1007030d8:     	str	xzr, [x9, #0x60]
1007030dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007030e0:     	ldr	x8, [x8, #0x380]
1007030e4:     	str	x8, [sp, #0xb0]
1007030e8:     	mov	w8, #0x1                ; =1
1007030ec:     	str	w8, [sp, #0xa8]
1007030f0:     	mov	w21, #0x9d              ; =157
1007030f4:     	b	0x100703570 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3c20>
1007030f8:     	str	xzr, [sp, #0x108]
1007030fc:     	str	wzr, [sp, #0xb8]
100703100:     	str	xzr, [sp, #0xe0]
100703104:     	ldr	x9, [sp, #0x130]
100703108:     	ldr	q0, [x9, #0x60]
10070310c:     	stur	q0, [x29, #-0xc0]
100703110:     	ldr	x8, [x9, #0x70]
100703114:     	stur	x8, [x29, #-0xb0]
100703118:     	stp	xzr, xzr, [x9, #0x68]
10070311c:     	str	xzr, [x9, #0x60]
100703120:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100703124:     	ldr	x8, [x8, #0x380]
100703128:     	str	x8, [sp, #0xb0]
10070312c:     	mov	w8, #0x1                ; =1
100703130:     	str	w8, [sp, #0xa8]
100703134:     	mov	w21, #0x9c              ; =156
100703138:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
10070313c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100703140:     	ldr	x2, [x8, #0x9d8]
100703144:     	sub	x1, x29, #0xc0
100703148:     	ldr	x0, [sp, #0x130]
10070314c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100703150:     	stp	xzr, xzr, [sp, #0x108]
100703154:     	str	xzr, [sp, #0xf0]
100703158:     	mov	x28, #0x0               ; =0
10070315c:     	str	wzr, [sp, #0xb8]
100703160:     	str	xzr, [sp, #0xe0]
100703164:     	b	0x1007028f8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2fa8>
100703168:     	ldr	x2, [x22, #0xd68]
10070316c:     	ldr	x0, [sp, #0x130]
100703170:     	ldr	x1, [sp, #0xf8]
100703174:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100703178:     	cbz	x0, 0x100703910 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3fc0>
10070317c:     	mov	x20, x0
100703180:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100703184:     	add	x8, x8, #0xda0
100703188:     	ldp	x9, x23, [x8]
10070318c:     	str	x9, [sp, #0x108]
100703190:     	ldr	x22, [sp, #0x130]
100703194:     	mov	x0, x22
100703198:     	mov	w1, #0x6                ; =6
10070319c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007031a0:     	mov	x21, x0
1007031a4:     	ldr	x8, [x23]
1007031a8:     	add	x8, x8, #0x1
1007031ac:     	str	x8, [x23]
1007031b0:     	str	x23, [x0, #0x18]
1007031b4:     	ldr	x2, [x26, #0x48]
1007031b8:     	mov	x0, x22
1007031bc:     	ldr	x1, [sp, #0x118]
1007031c0:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007031c4:     	cbz	x0, 0x10070357c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3c2c>
1007031c8:     	str	x0, [x21, #0x20]
1007031cc:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007031d0:     	ldr	x8, [x8, #0xdb0]
1007031d4:     	ldr	x9, [x8]
1007031d8:     	add	x9, x9, #0x1
1007031dc:     	str	x9, [x8]
1007031e0:     	str	x8, [x21, #0x28]
1007031e4:     	ldr	x2, [x26, #0x48]
1007031e8:     	ldr	x0, [sp, #0x130]
1007031ec:     	ldr	x1, [sp, #0x120]
1007031f0:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007031f4:     	cbz	x0, 0x10070357c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3c2c>
1007031f8:     	str	x0, [x21, #0x30]
1007031fc:     	ldr	x8, [x26, #0x1c0]
100703200:     	ldr	x9, [x8]
100703204:     	add	x9, x9, #0x1
100703208:     	str	x9, [x8]
10070320c:     	str	x8, [x21, #0x38]
100703210:     	ldr	x2, [x26, #0x48]
100703214:     	ldr	x0, [sp, #0x130]
100703218:     	ldr	x1, [sp, #0xe8]
10070321c:     	bl	0x10241882c <_BUILTIN_FORMAT>
100703220:     	cbz	x0, 0x10070357c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3c2c>
100703224:     	str	x0, [x21, #0x40]
100703228:     	ldr	x0, [x26, #0x48]
10070322c:     	mov	x1, x21
100703230:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100703234:     	mov	x22, x0
100703238:     	ldr	x8, [x21]
10070323c:     	subs	x8, x8, #0x1
100703240:     	str	x8, [x21]
100703244:     	b.ne	0x100703258 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3908>
100703248:     	ldr	x8, [x21, #0x8]
10070324c:     	ldr	x8, [x8, #0x30]
100703250:     	mov	x0, x21
100703254:     	blr	x8
100703258:     	mov	w8, #0xac               ; =172
10070325c:     	str	w8, [x24, #0x28]
100703260:     	ldr	x8, [sp, #0x108]
100703264:     	stp	x8, x22, [x29, #-0xa0]
100703268:     	sub	x2, x29, #0xa0
10070326c:     	ldr	x0, [sp, #0x130]
100703270:     	mov	x1, x20
100703274:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100703278:     	mov	x21, x0
10070327c:     	ldr	x8, [x20]
100703280:     	subs	x8, x8, #0x1
100703284:     	str	x8, [x20]
100703288:     	b.eq	0x1007038dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3f8c>
10070328c:     	ldr	x8, [x22]
100703290:     	subs	x8, x8, #0x1
100703294:     	str	x8, [x22]
100703298:     	b.eq	0x1007038fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3fac>
10070329c:     	cbz	x21, 0x100703910 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3fc0>
1007032a0:     	ldr	x8, [x21]
1007032a4:     	subs	x8, x8, #0x1
1007032a8:     	str	x8, [x21]
1007032ac:     	b.ne	0x1007032c0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3970>
1007032b0:     	ldr	x8, [x21, #0x8]
1007032b4:     	ldr	x8, [x8, #0x30]
1007032b8:     	mov	x0, x21
1007032bc:     	blr	x8
1007032c0:     	mov	w8, #0xad               ; =173
1007032c4:     	str	w8, [x24, #0x28]
1007032c8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007032cc:     	ldr	x2, [x8, #0xdb8]
1007032d0:     	ldr	x0, [sp, #0x130]
1007032d4:     	ldr	x1, [sp, #0xf8]
1007032d8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007032dc:     	cbz	x0, 0x1007035ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3c9c>
1007032e0:     	ldr	x8, [x0]
1007032e4:     	subs	x8, x8, #0x1
1007032e8:     	str	x8, [x0]
1007032ec:     	b.ne	0x1007032fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x39ac>
1007032f0:     	ldr	x8, [x0, #0x8]
1007032f4:     	ldr	x8, [x8, #0x30]
1007032f8:     	blr	x8
1007032fc:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100703300:     	ldr	x2, [x8, #0xdc0]
100703304:     	ldr	x0, [sp, #0x130]
100703308:     	ldr	x1, [sp, #0xf8]
10070330c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100703310:     	cbz	x0, 0x100703358 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3a08>
100703314:     	mov	x20, x0
100703318:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
10070331c:     	ldr	x1, [x8, #0xdc8]
100703320:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
100703324:     	mov	x21, x0
100703328:     	ldr	x8, [x20]
10070332c:     	subs	x8, x8, #0x1
100703330:     	str	x8, [x20]
100703334:     	b.ne	0x100703348 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x39f8>
100703338:     	ldr	x8, [x20, #0x8]
10070333c:     	ldr	x8, [x8, #0x30]
100703340:     	mov	x0, x20
100703344:     	blr	x8
100703348:     	cmp	w21, #0x1
10070334c:     	b.eq	0x100703630 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3ce0>
100703350:     	cmn	w21, #0x1
100703354:     	b.ne	0x1007036e0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3d90>
100703358:     	str	xzr, [sp, #0x108]
10070335c:     	str	wzr, [sp, #0xa8]
100703360:     	ldr	x9, [sp, #0x130]
100703364:     	ldr	q0, [x9, #0x60]
100703368:     	stur	q0, [x29, #-0xc0]
10070336c:     	ldr	x8, [x9, #0x70]
100703370:     	stur	x8, [x29, #-0xb0]
100703374:     	stp	xzr, xzr, [x9, #0x68]
100703378:     	str	xzr, [x9, #0x60]
10070337c:     	mov	w8, #0x1                ; =1
100703380:     	str	w8, [sp, #0xb8]
100703384:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100703388:     	ldr	x8, [x8, #0x3a0]
10070338c:     	str	x8, [sp, #0xb0]
100703390:     	mov	w21, #0xaf              ; =175
100703394:     	b	0x1007036d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3d84>
100703398:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
10070339c:     	ldr	x2, [x8, #0x970]
1007033a0:     	sub	x1, x29, #0xc0
1007033a4:     	ldr	x0, [sp, #0x130]
1007033a8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007033ac:     	stp	xzr, xzr, [sp, #0x108]
1007033b0:     	str	xzr, [sp, #0xf0]
1007033b4:     	str	wzr, [sp, #0xb8]
1007033b8:     	str	xzr, [sp, #0xe0]
1007033bc:     	mov	w8, #0x1                ; =1
1007033c0:     	str	w8, [sp, #0xa8]
1007033c4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007033c8:     	ldr	x8, [x8, #0x380]
1007033cc:     	str	x8, [sp, #0xb0]
1007033d0:     	mov	w21, #0x9a              ; =154
1007033d4:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
1007033d8:     	str	xzr, [sp, #0x108]
1007033dc:     	str	wzr, [sp, #0xb8]
1007033e0:     	str	xzr, [sp, #0xe0]
1007033e4:     	ldr	x9, [sp, #0x130]
1007033e8:     	ldr	q0, [x9, #0x60]
1007033ec:     	stur	q0, [x29, #-0xc0]
1007033f0:     	ldr	x8, [x9, #0x70]
1007033f4:     	stur	x8, [x29, #-0xb0]
1007033f8:     	stp	xzr, xzr, [x9, #0x68]
1007033fc:     	str	xzr, [x9, #0x60]
100703400:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100703404:     	ldr	x8, [x8, #0x380]
100703408:     	str	x8, [sp, #0xb0]
10070340c:     	mov	w8, #0x1                ; =1
100703410:     	str	w8, [sp, #0xa8]
100703414:     	mov	w21, #0xaa              ; =170
100703418:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
10070341c:     	ldr	x1, [x26, #0x18]
100703420:     	ldr	x0, [sp, #0xe8]
100703424:     	bl	0x102429ff4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_LONG>
100703428:     	str	x0, [sp, #0x118]
10070342c:     	cbz	x0, 0x1007030b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3764>
100703430:     	ldr	x9, [sp, #0x120]
100703434:     	ldr	x8, [x9]
100703438:     	subs	x8, x8, #0x1
10070343c:     	str	x8, [x9]
100703440:     	b.ne	0x100703454 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3b04>
100703444:     	ldr	x0, [sp, #0x120]
100703448:     	ldr	x8, [x0, #0x8]
10070344c:     	ldr	x8, [x8, #0x30]
100703450:     	blr	x8
100703454:     	bl	0x1006f455c <_module_var_accessor_backend$services$canvas_collaboration$media_gateway$require>
100703458:     	cbz	x0, 0x100703f08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x45b8>
10070345c:     	mov	x21, x0
100703460:     	ldr	x1, [sp, #0xc0]
100703464:     	ldr	x8, [x1]
100703468:     	add	x8, x8, #0x1
10070346c:     	str	x8, [x1]
100703470:     	ldr	x0, [x26, #0x10]
100703474:     	bl	0x10243412c <_RICH_COMPARE_LE_OBJECT_LONG_OBJECT>
100703478:     	mov	x20, x0
10070347c:     	cbz	x0, 0x100703494 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3b44>
100703480:     	mov	x0, x20
100703484:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
100703488:     	cbz	w0, 0x1007036f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3da4>
10070348c:     	cmn	w0, #0x1
100703490:     	b.ne	0x100703858 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3f08>
100703494:     	mov	x21, #0x0               ; =0
100703498:     	ldr	x8, [sp, #0x130]
10070349c:     	ldr	x9, [x8, #0x60]!
1007034a0:     	stur	x9, [x29, #-0xc0]
1007034a4:     	ldr	x10, [sp, #0x130]
1007034a8:     	ldp	x9, x10, [x10, #0x68]
1007034ac:     	stp	xzr, xzr, [x8, #0x8]
1007034b0:     	str	xzr, [x8]
1007034b4:     	stur	x10, [x29, #-0x90]
1007034b8:     	stp	x9, xzr, [x29, #-0xb8]
1007034bc:     	ldur	q0, [x29, #-0xc0]
1007034c0:     	stur	q0, [x29, #-0xa0]
1007034c4:     	stp	xzr, xzr, [x29, #-0xc0]
1007034c8:     	ldr	x9, [sp, #0xc0]
1007034cc:     	ldr	x8, [x9]
1007034d0:     	subs	x8, x8, #0x1
1007034d4:     	str	x8, [x9]
1007034d8:     	b.ne	0x1007034ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3b9c>
1007034dc:     	ldr	x0, [sp, #0xc0]
1007034e0:     	ldr	x8, [x0, #0x8]
1007034e4:     	ldr	x8, [x8, #0x30]
1007034e8:     	blr	x8
1007034ec:     	cbz	x21, 0x100703510 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3bc0>
1007034f0:     	ldr	x8, [x21]
1007034f4:     	subs	x8, x8, #0x1
1007034f8:     	str	x8, [x21]
1007034fc:     	b.ne	0x100703510 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3bc0>
100703500:     	ldr	x8, [x21, #0x8]
100703504:     	ldr	x8, [x8, #0x30]
100703508:     	mov	x0, x21
10070350c:     	blr	x8
100703510:     	cbz	x20, 0x100703534 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3be4>
100703514:     	ldr	x8, [x20]
100703518:     	subs	x8, x8, #0x1
10070351c:     	str	x8, [x20]
100703520:     	b.ne	0x100703534 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3be4>
100703524:     	ldr	x8, [x20, #0x8]
100703528:     	ldr	x8, [x8, #0x30]
10070352c:     	mov	x0, x20
100703530:     	blr	x8
100703534:     	str	xzr, [sp, #0x108]
100703538:     	str	wzr, [sp, #0xb8]
10070353c:     	str	xzr, [sp, #0xe0]
100703540:     	ldur	q0, [x29, #-0xa0]
100703544:     	stur	q0, [x29, #-0xc0]
100703548:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070354c:     	ldr	x8, [x8, #0x380]
100703550:     	str	x8, [sp, #0xb0]
100703554:     	ldur	x8, [x29, #-0x90]
100703558:     	stur	x8, [x29, #-0xb0]
10070355c:     	mov	w8, #0x1                ; =1
100703560:     	str	w8, [sp, #0xa8]
100703564:     	mov	w21, #0x9e              ; =158
100703568:     	ldr	x8, [sp, #0x118]
10070356c:     	str	x8, [sp, #0x120]
100703570:     	ldr	x8, [sp, #0xc0]
100703574:     	str	x8, [sp, #0x118]
100703578:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
10070357c:     	ldr	x8, [sp, #0x130]
100703580:     	ldr	x11, [x8, #0x60]!
100703584:     	ldr	x10, [sp, #0x130]
100703588:     	ldp	x9, x10, [x10, #0x68]
10070358c:     	stp	x11, x9, [x29, #-0xc0]
100703590:     	stur	x10, [x29, #-0xb0]
100703594:     	stp	xzr, xzr, [x8, #0x8]
100703598:     	str	xzr, [x8]
10070359c:     	ldr	x8, [x20]
1007035a0:     	subs	x8, x8, #0x1
1007035a4:     	str	x8, [x20]
1007035a8:     	b.ne	0x1007035bc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3c6c>
1007035ac:     	ldr	x8, [x20, #0x8]
1007035b0:     	ldr	x8, [x8, #0x30]
1007035b4:     	mov	x0, x20
1007035b8:     	blr	x8
1007035bc:     	ldr	x8, [x21]
1007035c0:     	subs	x8, x8, #0x1
1007035c4:     	str	x8, [x21]
1007035c8:     	b.ne	0x1007035dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3c8c>
1007035cc:     	ldr	x8, [x21, #0x8]
1007035d0:     	ldr	x8, [x8, #0x30]
1007035d4:     	mov	x0, x21
1007035d8:     	blr	x8
1007035dc:     	str	xzr, [sp, #0x108]
1007035e0:     	str	wzr, [sp, #0xb8]
1007035e4:     	str	xzr, [sp, #0xe0]
1007035e8:     	b	0x100703938 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3fe8>
1007035ec:     	str	xzr, [sp, #0x108]
1007035f0:     	str	wzr, [sp, #0xb8]
1007035f4:     	str	xzr, [sp, #0xe0]
1007035f8:     	ldr	x9, [sp, #0x130]
1007035fc:     	ldr	q0, [x9, #0x60]
100703600:     	stur	q0, [x29, #-0xc0]
100703604:     	ldr	x8, [x9, #0x70]
100703608:     	stur	x8, [x29, #-0xb0]
10070360c:     	stp	xzr, xzr, [x9, #0x68]
100703610:     	str	xzr, [x9, #0x60]
100703614:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100703618:     	ldr	x8, [x8, #0x380]
10070361c:     	str	x8, [sp, #0xb0]
100703620:     	mov	w8, #0x1                ; =1
100703624:     	str	w8, [sp, #0xa8]
100703628:     	mov	w21, #0xad              ; =173
10070362c:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100703630:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100703634:     	ldr	x2, [x8, #0xb98]
100703638:     	ldp	x0, x1, [sp, #0x130]
10070363c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100703640:     	cbz	x0, 0x100703698 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3d48>
100703644:     	mov	x21, x0
100703648:     	mov	w8, #0xb0               ; =176
10070364c:     	str	w8, [x24, #0x28]
100703650:     	ldr	x9, [sp, #0xc8]
100703654:     	ldp	x10, x8, [sp, #0x118]
100703658:     	stp	x9, x10, [x29, #-0xa0]
10070365c:     	stur	x8, [x29, #-0x90]
100703660:     	sub	x2, x29, #0xa0
100703664:     	ldr	x0, [sp, #0x130]
100703668:     	mov	x1, x21
10070366c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100703670:     	mov	x20, x0
100703674:     	ldr	x8, [x21]
100703678:     	subs	x8, x8, #0x1
10070367c:     	str	x8, [x21]
100703680:     	b.ne	0x100703694 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3d44>
100703684:     	ldr	x8, [x21, #0x8]
100703688:     	ldr	x8, [x8, #0x30]
10070368c:     	mov	x0, x21
100703690:     	blr	x8
100703694:     	cbnz	x20, 0x100703ba0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4250>
100703698:     	str	xzr, [sp, #0x108]
10070369c:     	str	wzr, [sp, #0xa8]
1007036a0:     	ldr	x9, [sp, #0x130]
1007036a4:     	ldr	q0, [x9, #0x60]
1007036a8:     	stur	q0, [x29, #-0xc0]
1007036ac:     	ldr	x8, [x9, #0x70]
1007036b0:     	stur	x8, [x29, #-0xb0]
1007036b4:     	stp	xzr, xzr, [x9, #0x68]
1007036b8:     	str	xzr, [x9, #0x60]
1007036bc:     	mov	w8, #0x1                ; =1
1007036c0:     	str	w8, [sp, #0xb8]
1007036c4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007036c8:     	ldr	x8, [x8, #0x3a0]
1007036cc:     	str	x8, [sp, #0xb0]
1007036d0:     	mov	w21, #0xb0              ; =176
1007036d4:     	mov	w8, #0x1                ; =1
1007036d8:     	str	x8, [sp, #0xe0]
1007036dc:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
1007036e0:     	str	xzr, [sp, #0x108]
1007036e4:     	ldp	x21, x23, [sp, #0xf0]
1007036e8:     	ldp	x22, x24, [sp, #0x130]
1007036ec:     	ldr	x26, [sp, #0xd0]
1007036f0:     	b	0x100700f5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x160c>
1007036f4:     	mov	x22, #0x0               ; =0
1007036f8:     	str	x20, [sp, #0x120]
1007036fc:     	ldr	x8, [x20]
100703700:     	add	x8, x8, #0x1
100703704:     	str	x8, [x20]
100703708:     	ldr	x9, [sp, #0xc0]
10070370c:     	ldr	x8, [x9]
100703710:     	subs	x8, x8, #0x1
100703714:     	str	x8, [x9]
100703718:     	b.ne	0x10070372c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3ddc>
10070371c:     	ldr	x0, [sp, #0xc0]
100703720:     	ldr	x8, [x0, #0x8]
100703724:     	ldr	x8, [x8, #0x30]
100703728:     	blr	x8
10070372c:     	cbz	x22, 0x100703750 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3e00>
100703730:     	ldr	x8, [x22]
100703734:     	subs	x8, x8, #0x1
100703738:     	str	x8, [x22]
10070373c:     	b.ne	0x100703750 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3e00>
100703740:     	ldr	x8, [x22, #0x8]
100703744:     	ldr	x8, [x8, #0x30]
100703748:     	mov	x0, x22
10070374c:     	blr	x8
100703750:     	ldr	x9, [sp, #0x120]
100703754:     	ldr	x8, [x9]
100703758:     	subs	x8, x8, #0x1
10070375c:     	str	x8, [x9]
100703760:     	b.ne	0x100703774 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3e24>
100703764:     	ldr	x0, [sp, #0x120]
100703768:     	ldr	x8, [x0, #0x8]
10070376c:     	ldr	x8, [x8, #0x30]
100703770:     	blr	x8
100703774:     	ldr	x8, [x23, #0x10]
100703778:     	mov	w9, #0x9e               ; =158
10070377c:     	str	w9, [x24, #0x28]
100703780:     	ldr	q0, [x23]
100703784:     	sub	x9, x29, #0xa0
100703788:     	stur	q0, [x9, #0x8]
10070378c:     	stur	x20, [x29, #-0xa0]
100703790:     	stur	x8, [x29, #-0x88]
100703794:     	sub	x2, x29, #0xa0
100703798:     	ldr	x0, [sp, #0x130]
10070379c:     	mov	x1, x21
1007037a0:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1007037a4:     	mov	x21, x0
1007037a8:     	ldr	x8, [x20]
1007037ac:     	subs	x8, x8, #0x1
1007037b0:     	str	x8, [x20]
1007037b4:     	b.ne	0x1007037c8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3e78>
1007037b8:     	ldr	x8, [x20, #0x8]
1007037bc:     	ldr	x8, [x8, #0x30]
1007037c0:     	mov	x0, x20
1007037c4:     	blr	x8
1007037c8:     	cbz	x21, 0x100703954 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4004>
1007037cc:     	ldr	x8, [x21]
1007037d0:     	subs	x8, x8, #0x1
1007037d4:     	str	x8, [x21]
1007037d8:     	b.ne	0x1007037ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3e9c>
1007037dc:     	ldr	x8, [x21, #0x8]
1007037e0:     	ldr	x8, [x8, #0x30]
1007037e4:     	mov	x0, x21
1007037e8:     	blr	x8
1007037ec:     	ldr	x0, [sp, #0x110]
1007037f0:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1007037f4:     	cbz	w0, 0x1007039ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x409c>
1007037f8:     	cmn	w0, #0x1
1007037fc:     	b.eq	0x100703814 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3ec4>
100703800:     	ldr	x0, [sp, #0xf0]
100703804:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
100703808:     	cbz	w0, 0x100703a90 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4140>
10070380c:     	cmn	w0, #0x1
100703810:     	b.ne	0x1007039ec <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x409c>
100703814:     	str	xzr, [sp, #0x108]
100703818:     	str	wzr, [sp, #0xb8]
10070381c:     	str	xzr, [sp, #0xe0]
100703820:     	ldr	x9, [sp, #0x130]
100703824:     	ldr	q0, [x9, #0x60]
100703828:     	stur	q0, [x29, #-0xc0]
10070382c:     	ldr	x8, [x9, #0x70]
100703830:     	stur	x8, [x29, #-0xb0]
100703834:     	str	xzr, [x9, #0x70]
100703838:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070383c:     	ldr	x8, [x8, #0x380]
100703840:     	str	x8, [sp, #0xb0]
100703844:     	stp	xzr, xzr, [x9, #0x60]
100703848:     	mov	w8, #0x1                ; =1
10070384c:     	str	w8, [sp, #0xa8]
100703850:     	mov	w21, #0xa0              ; =160
100703854:     	b	0x100703568 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3c18>
100703858:     	ldr	x1, [sp, #0x118]
10070385c:     	ldr	x8, [x1]
100703860:     	add	x8, x8, #0x1
100703864:     	str	x8, [x1]
100703868:     	ldr	x0, [sp, #0xc0]
10070386c:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
100703870:     	str	x0, [sp, #0x120]
100703874:     	cbz	x0, 0x1007039d8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4088>
100703878:     	ldr	x8, [x20]
10070387c:     	subs	x8, x8, #0x1
100703880:     	str	x8, [x20]
100703884:     	b.ne	0x100703898 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3f48>
100703888:     	ldr	x8, [x20, #0x8]
10070388c:     	ldr	x8, [x8, #0x30]
100703890:     	mov	x0, x20
100703894:     	blr	x8
100703898:     	ldr	x0, [sp, #0x120]
10070389c:     	bl	0x1006f47a4 <_CHECK_IF_TRUE>
1007038a0:     	cbz	w0, 0x100703a88 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4138>
1007038a4:     	cmn	w0, #0x1
1007038a8:     	b.eq	0x100703a38 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x40e8>
1007038ac:     	ldr	x0, [sp, #0x118]
1007038b0:     	ldr	x1, [sp, #0xe8]
1007038b4:     	bl	0x10243582c <_RICH_COMPARE_LT_OBJECT_OBJECT_OBJECT>
1007038b8:     	cbz	x0, 0x100703a38 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x40e8>
1007038bc:     	mov	x20, x0
1007038c0:     	ldr	x22, [sp, #0x118]
1007038c4:     	ldr	x9, [sp, #0xc0]
1007038c8:     	ldr	x8, [x9]
1007038cc:     	subs	x8, x8, #0x1
1007038d0:     	str	x8, [x9]
1007038d4:     	b.ne	0x10070372c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3ddc>
1007038d8:     	b	0x10070371c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3dcc>
1007038dc:     	ldr	x8, [x20, #0x8]
1007038e0:     	ldr	x8, [x8, #0x30]
1007038e4:     	mov	x0, x20
1007038e8:     	blr	x8
1007038ec:     	ldr	x8, [x22]
1007038f0:     	subs	x8, x8, #0x1
1007038f4:     	str	x8, [x22]
1007038f8:     	b.ne	0x10070329c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x394c>
1007038fc:     	ldr	x8, [x22, #0x8]
100703900:     	ldr	x8, [x8, #0x30]
100703904:     	mov	x0, x22
100703908:     	blr	x8
10070390c:     	cbnz	x21, 0x1007032a0 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3950>
100703910:     	str	xzr, [sp, #0x108]
100703914:     	str	wzr, [sp, #0xb8]
100703918:     	str	xzr, [sp, #0xe0]
10070391c:     	ldr	x9, [sp, #0x130]
100703920:     	ldr	q0, [x9, #0x60]
100703924:     	stur	q0, [x29, #-0xc0]
100703928:     	ldr	x8, [x9, #0x70]
10070392c:     	stur	x8, [x29, #-0xb0]
100703930:     	stp	xzr, xzr, [x9, #0x68]
100703934:     	str	xzr, [x9, #0x60]
100703938:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070393c:     	ldr	x8, [x8, #0x380]
100703940:     	str	x8, [sp, #0xb0]
100703944:     	mov	w8, #0x1                ; =1
100703948:     	str	w8, [sp, #0xa8]
10070394c:     	mov	w21, #0xac              ; =172
100703950:     	b	0x100700c08 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x12b8>
100703954:     	str	xzr, [sp, #0x108]
100703958:     	str	wzr, [sp, #0xb8]
10070395c:     	str	xzr, [sp, #0xe0]
100703960:     	ldr	x9, [sp, #0x130]
100703964:     	ldr	q0, [x9, #0x60]
100703968:     	stur	q0, [x29, #-0xc0]
10070396c:     	ldr	x8, [x9, #0x70]
100703970:     	stur	x8, [x29, #-0xb0]
100703974:     	str	xzr, [x9, #0x70]
100703978:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10070397c:     	ldr	x8, [x8, #0x380]
100703980:     	str	x8, [sp, #0xb0]
100703984:     	stp	xzr, xzr, [x9, #0x60]
100703988:     	b	0x10070355c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3c0c>
10070398c:     	ldr	x9, [sp, #0x130]
100703990:     	ldr	q0, [x9, #0x60]
100703994:     	stur	q0, [x29, #-0xc0]
100703998:     	ldr	x8, [x9, #0x70]
10070399c:     	stur	x8, [x29, #-0xb0]
1007039a0:     	stp	xzr, xzr, [x9, #0x68]
1007039a4:     	str	xzr, [x9, #0x60]
1007039a8:     	ldr	x8, [x20]
1007039ac:     	subs	x8, x8, #0x1
1007039b0:     	str	x8, [x20]
1007039b4:     	b.ne	0x1007039c8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4078>
1007039b8:     	ldr	x8, [x20, #0x8]
1007039bc:     	ldr	x8, [x8, #0x30]
1007039c0:     	mov	x0, x20
1007039c4:     	blr	x8
1007039c8:     	str	xzr, [sp, #0x108]
1007039cc:     	str	wzr, [sp, #0xb8]
1007039d0:     	str	xzr, [sp, #0xe0]
1007039d4:     	b	0x1007030dc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x378c>
1007039d8:     	ldr	x8, [sp, #0x130]
1007039dc:     	ldr	x9, [x8, #0x60]!
1007039e0:     	stur	x9, [x29, #-0xc0]
1007039e4:     	ldr	x21, [sp, #0x118]
1007039e8:     	b	0x1007034a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3b54>
1007039ec:     	ldr	x8, [sp, #0x118]
1007039f0:     	str	x8, [sp, #0x120]
1007039f4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1007039f8:     	ldr	x20, [x8, #0xd58]
1007039fc:     	ldr	x8, [x20]
100703a00:     	add	x8, x8, #0x1
100703a04:     	str	x8, [x20]
100703a08:     	ldr	x8, [x27]
100703a0c:     	subs	x8, x8, #0x1
100703a10:     	str	x8, [x27]
100703a14:     	b.ne	0x100703a28 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x40d8>
100703a18:     	ldr	x8, [x27, #0x8]
100703a1c:     	ldr	x8, [x8, #0x30]
100703a20:     	mov	x0, x27
100703a24:     	blr	x8
100703a28:     	mov	x27, x20
100703a2c:     	ldr	x8, [sp, #0xc0]
100703a30:     	str	x8, [sp, #0x118]
100703a34:     	b	0x100702450 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x2b00>
100703a38:     	ldr	x8, [sp, #0x130]
100703a3c:     	ldr	x9, [x8, #0x60]!
100703a40:     	stur	x9, [x29, #-0xc0]
100703a44:     	ldp	x21, x20, [sp, #0x118]
100703a48:     	b	0x1007034a4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3b54>
100703a4c:     	ldr	x8, [x20, #0x8]
100703a50:     	ldr	x8, [x8, #0x30]
100703a54:     	mov	x0, x20
100703a58:     	blr	x8
100703a5c:     	ldr	x8, [x21]
100703a60:     	subs	x8, x8, #0x1
100703a64:     	str	x8, [x21]
100703a68:     	b.ne	0x1007030ac <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x375c>
100703a6c:     	ldr	x8, [x21, #0x8]
100703a70:     	ldr	x8, [x8, #0x30]
100703a74:     	mov	x0, x21
100703a78:     	blr	x8
100703a7c:     	ldr	x8, [sp, #0x118]
100703a80:     	cbnz	x8, 0x100703430 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3ae0>
100703a84:     	b	0x1007030b4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3764>
100703a88:     	ldp	x22, x20, [sp, #0x118]
100703a8c:     	b	0x1007036fc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3dac>
100703a90:     	adrp	x21, 0x1025fe000 <__MergedGlobals.106+0x340>
100703a94:     	add	x21, x21, #0xb28
100703a98:     	ldr	x0, [x21]
100703a9c:     	bl	0x1006fcd04 <_LOOKUP_BUILTIN>
100703aa0:     	mov	x20, x0
100703aa4:     	ldr	x1, [x21, #0x228]
100703aa8:     	ldr	x0, [sp, #0xc0]
100703aac:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
100703ab0:     	cbz	x0, 0x100703b5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x420c>
100703ab4:     	mov	x23, x0
100703ab8:     	ldr	x1, [x26, #0x18]
100703abc:     	bl	0x102429ff4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_LONG>
100703ac0:     	mov	x21, x0
100703ac4:     	ldr	x8, [x23]
100703ac8:     	subs	x8, x8, #0x1
100703acc:     	str	x8, [x23]
100703ad0:     	b.ne	0x100703ae4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4194>
100703ad4:     	ldr	x8, [x23, #0x8]
100703ad8:     	ldr	x8, [x8, #0x30]
100703adc:     	mov	x0, x23
100703ae0:     	blr	x8
100703ae4:     	cbz	x21, 0x100703b5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x420c>
100703ae8:     	mov	w8, #0xa1               ; =161
100703aec:     	str	w8, [x24, #0x28]
100703af0:     	ldr	x8, [sp, #0x118]
100703af4:     	stp	x8, x21, [x29, #-0xa0]
100703af8:     	sub	x2, x29, #0xa0
100703afc:     	ldr	x0, [sp, #0x130]
100703b00:     	mov	x1, x20
100703b04:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100703b08:     	str	x0, [sp, #0x120]
100703b0c:     	ldr	x8, [x21]
100703b10:     	subs	x8, x8, #0x1
100703b14:     	str	x8, [x21]
100703b18:     	b.ne	0x100703b2c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x41dc>
100703b1c:     	ldr	x8, [x21, #0x8]
100703b20:     	ldr	x8, [x8, #0x30]
100703b24:     	mov	x0, x21
100703b28:     	blr	x8
100703b2c:     	ldr	x8, [sp, #0x120]
100703b30:     	cbz	x8, 0x100703b5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x420c>
100703b34:     	ldr	x9, [sp, #0x118]
100703b38:     	ldr	x8, [x9]
100703b3c:     	subs	x8, x8, #0x1
100703b40:     	str	x8, [x9]
100703b44:     	b.ne	0x1007039f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x40a4>
100703b48:     	ldr	x0, [sp, #0x118]
100703b4c:     	ldr	x8, [x0, #0x8]
100703b50:     	ldr	x8, [x8, #0x30]
100703b54:     	blr	x8
100703b58:     	b	0x1007039f4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x40a4>
100703b5c:     	str	xzr, [sp, #0x108]
100703b60:     	str	wzr, [sp, #0xb8]
100703b64:     	str	xzr, [sp, #0xe0]
100703b68:     	ldr	x9, [sp, #0x130]
100703b6c:     	ldr	q0, [x9, #0x60]
100703b70:     	stur	q0, [x29, #-0xc0]
100703b74:     	ldr	x8, [x9, #0x70]
100703b78:     	stur	x8, [x29, #-0xb0]
100703b7c:     	str	xzr, [x9, #0x70]
100703b80:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100703b84:     	ldr	x8, [x8, #0x380]
100703b88:     	str	x8, [sp, #0xb0]
100703b8c:     	stp	xzr, xzr, [x9, #0x60]
100703b90:     	mov	w8, #0x1                ; =1
100703b94:     	str	w8, [sp, #0xa8]
100703b98:     	mov	w21, #0xa1              ; =161
100703b9c:     	b	0x100703568 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3c18>
100703ba0:     	mov	x0, x20
100703ba4:     	bl	0x102497c8c <_MAKE_ITERATOR>
100703ba8:     	mov	x22, x0
100703bac:     	ldr	x8, [x20]
100703bb0:     	subs	x8, x8, #0x1
100703bb4:     	str	x8, [x20]
100703bb8:     	b.ne	0x100703bcc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x427c>
100703bbc:     	ldr	x8, [x20, #0x8]
100703bc0:     	ldr	x8, [x8, #0x30]
100703bc4:     	mov	x0, x20
100703bc8:     	blr	x8
100703bcc:     	cbz	x22, 0x100703698 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3d48>
100703bd0:     	ldr	x8, [sp, #0xf8]
100703bd4:     	cbz	x8, 0x100703d7c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x442c>
100703bd8:     	str	xzr, [sp, #0x108]
100703bdc:     	adrp	x26, 0x1025fe000 <__MergedGlobals.106+0x340>
100703be0:     	b	0x100703bf4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x42a4>
100703be4:     	ldr	x0, [sp, #0x130]
100703be8:     	bl	0x1006f538c <_CONSIDER_THREADING>
100703bec:     	str	x23, [sp, #0x108]
100703bf0:     	tbz	w0, #0x0, 0x100703e5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x450c>
100703bf4:     	ldr	x8, [x22, #0x8]
100703bf8:     	ldr	x8, [x8, #0xe0]
100703bfc:     	cbz	x8, 0x100703f3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x45ec>
100703c00:     	mov	x0, x22
100703c04:     	blr	x8
100703c08:     	cbz	x0, 0x100703f4c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x45fc>
100703c0c:     	mov	x23, x0
100703c10:     	ldr	x8, [sp, #0x108]
100703c14:     	cbz	x8, 0x100703c70 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4320>
100703c18:     	ldr	x9, [sp, #0x108]
100703c1c:     	ldr	x8, [x9]
100703c20:     	subs	x8, x8, #0x1
100703c24:     	str	x8, [x9]
100703c28:     	b.ne	0x100703c3c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x42ec>
100703c2c:     	ldr	x0, [sp, #0x108]
100703c30:     	ldr	x8, [x0, #0x8]
100703c34:     	ldr	x8, [x8, #0x30]
100703c38:     	blr	x8
100703c3c:     	ldr	x8, [x23]
100703c40:     	add	x8, x8, #0x1
100703c44:     	str	x8, [x23]
100703c48:     	ldr	x9, [sp, #0x108]
100703c4c:     	ldr	x8, [x9]
100703c50:     	subs	x8, x8, #0x1
100703c54:     	str	x8, [x9]
100703c58:     	b.ne	0x100703c7c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x432c>
100703c5c:     	ldr	x0, [sp, #0x108]
100703c60:     	ldr	x8, [x0, #0x8]
100703c64:     	ldr	x8, [x8, #0x30]
100703c68:     	blr	x8
100703c6c:     	b	0x100703c7c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x432c>
100703c70:     	ldr	x8, [x23]
100703c74:     	add	x8, x8, #0x1
100703c78:     	str	x8, [x23]
100703c7c:     	ldr	x2, [x26, #0xdd8]
100703c80:     	ldr	x0, [sp, #0x130]
100703c84:     	ldr	x1, [sp, #0xf8]
100703c88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100703c8c:     	cbz	x0, 0x100703e00 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x44b0>
100703c90:     	mov	x20, x0
100703c94:     	mov	w8, #0xb1               ; =177
100703c98:     	str	w8, [x24, #0x28]
100703c9c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100703ca0:     	ldr	x2, [x8, #0xc00]
100703ca4:     	ldr	x0, [sp, #0x130]
100703ca8:     	mov	x1, x20
100703cac:     	mov	x3, x23
100703cb0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100703cb4:     	mov	x21, x0
100703cb8:     	ldr	x8, [x20]
100703cbc:     	subs	x8, x8, #0x1
100703cc0:     	str	x8, [x20]
100703cc4:     	b.ne	0x100703cd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4388>
100703cc8:     	ldr	x8, [x20, #0x8]
100703ccc:     	ldr	x8, [x8, #0x30]
100703cd0:     	mov	x0, x20
100703cd4:     	blr	x8
100703cd8:     	cbz	x21, 0x100703e00 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x44b0>
100703cdc:     	ldr	x8, [x21]
100703ce0:     	subs	x8, x8, #0x1
100703ce4:     	str	x8, [x21]
100703ce8:     	b.ne	0x100703cfc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x43ac>
100703cec:     	ldr	x8, [x21, #0x8]
100703cf0:     	ldr	x8, [x8, #0x30]
100703cf4:     	mov	x0, x21
100703cf8:     	blr	x8
100703cfc:     	ldr	x2, [x26, #0xdd8]
100703d00:     	ldr	x0, [sp, #0x130]
100703d04:     	ldr	x1, [sp, #0xf8]
100703d08:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100703d0c:     	cbz	x0, 0x100703e24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x44d4>
100703d10:     	mov	x20, x0
100703d14:     	mov	w8, #0xb2               ; =178
100703d18:     	str	w8, [x24, #0x28]
100703d1c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100703d20:     	ldr	x2, [x8, #0xde0]
100703d24:     	ldr	x0, [sp, #0x130]
100703d28:     	mov	x1, x20
100703d2c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100703d30:     	mov	x21, x0
100703d34:     	ldr	x8, [x20]
100703d38:     	subs	x8, x8, #0x1
100703d3c:     	str	x8, [x20]
100703d40:     	b.ne	0x100703d54 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4404>
100703d44:     	ldr	x8, [x20, #0x8]
100703d48:     	ldr	x8, [x8, #0x30]
100703d4c:     	mov	x0, x20
100703d50:     	blr	x8
100703d54:     	cbz	x21, 0x100703e24 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x44d4>
100703d58:     	ldr	x8, [x21]
100703d5c:     	subs	x8, x8, #0x1
100703d60:     	str	x8, [x21]
100703d64:     	b.ne	0x100703be4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4294>
100703d68:     	ldr	x8, [x21, #0x8]
100703d6c:     	ldr	x8, [x8, #0x30]
100703d70:     	mov	x0, x21
100703d74:     	blr	x8
100703d78:     	b	0x100703be4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4294>
100703d7c:     	ldr	x8, [x22, #0x8]
100703d80:     	ldr	x8, [x8, #0xe0]
100703d84:     	cbz	x8, 0x100703f38 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x45e8>
100703d88:     	mov	x0, x22
100703d8c:     	blr	x8
100703d90:     	cbz	x0, 0x100703e48 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x44f8>
100703d94:     	mov	x23, x0
100703d98:     	ldr	x8, [x0]
100703d9c:     	add	x8, x8, #0x1
100703da0:     	str	x8, [x0]
100703da4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100703da8:     	ldr	x2, [x8, #0xdd0]
100703dac:     	sub	x1, x29, #0xc0
100703db0:     	ldr	x0, [sp, #0x130]
100703db4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100703db8:     	ldur	x8, [x29, #-0xc0]
100703dbc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100703dc0:     	ldr	x9, [x9, #0x388]
100703dc4:     	cmp	x8, x9
100703dc8:     	b.eq	0x100703de8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4498>
100703dcc:     	cbz	x8, 0x100703de8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4498>
100703dd0:     	sub	x8, x29, #0xc0
100703dd4:     	sub	x1, x29, #0xc0
100703dd8:     	orr	x2, x8, #0x8
100703ddc:     	add	x3, x8, #0x10
100703de0:     	ldr	x0, [sp, #0x130]
100703de4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100703de8:     	ldur	x1, [x29, #-0xb8]
100703dec:     	ldr	x8, [sp, #0x130]
100703df0:     	ldr	x0, [x8, #0x140]
100703df4:     	bl	0x1006f4f50 <_CHAIN_EXCEPTION>
100703df8:     	mov	w21, #0xb1              ; =177
100703dfc:     	b	0x100703e7c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x452c>
100703e00:     	ldr	x9, [sp, #0x130]
100703e04:     	ldr	q0, [x9, #0x60]
100703e08:     	stur	q0, [x29, #-0xc0]
100703e0c:     	ldr	x8, [x9, #0x70]
100703e10:     	stur	x8, [x29, #-0xb0]
100703e14:     	stp	xzr, xzr, [x9, #0x68]
100703e18:     	str	xzr, [x9, #0x60]
100703e1c:     	mov	w21, #0xb1              ; =177
100703e20:     	b	0x100703e7c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x452c>
100703e24:     	ldr	x9, [sp, #0x130]
100703e28:     	ldr	q0, [x9, #0x60]
100703e2c:     	stur	q0, [x29, #-0xc0]
100703e30:     	ldr	x8, [x9, #0x70]
100703e34:     	stur	x8, [x29, #-0xb0]
100703e38:     	stp	xzr, xzr, [x9, #0x68]
100703e3c:     	str	xzr, [x9, #0x60]
100703e40:     	mov	w21, #0xb2              ; =178
100703e44:     	b	0x100703e7c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x452c>
100703e48:     	ldr	x0, [sp, #0x130]
100703e4c:     	bl	0x1006f4acc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100703e50:     	str	xzr, [sp, #0x108]
100703e54:     	tbnz	w0, #0x0, 0x100703fdc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x468c>
100703e58:     	b	0x100703f88 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4638>
100703e5c:     	ldr	x9, [sp, #0x130]
100703e60:     	ldr	q0, [x9, #0x60]
100703e64:     	stur	q0, [x29, #-0xc0]
100703e68:     	ldr	x8, [x9, #0x70]
100703e6c:     	stur	x8, [x29, #-0xb0]
100703e70:     	stp	xzr, xzr, [x9, #0x68]
100703e74:     	str	xzr, [x9, #0x60]
100703e78:     	mov	w21, #0xb0              ; =176
100703e7c:     	ldur	q0, [x29, #-0xc0]
100703e80:     	stur	q0, [x29, #-0xa0]
100703e84:     	ldur	x8, [x29, #-0xb0]
100703e88:     	stur	x8, [x29, #-0x90]
100703e8c:     	stp	xzr, xzr, [x29, #-0xb8]
100703e90:     	stur	xzr, [x29, #-0xc0]
100703e94:     	str	x23, [sp, #0x108]
100703e98:     	ldr	x9, [sp, #0x108]
100703e9c:     	ldr	x8, [x9]
100703ea0:     	subs	x8, x8, #0x1
100703ea4:     	str	x8, [x9]
100703ea8:     	b.ne	0x100703ebc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x456c>
100703eac:     	ldr	x0, [sp, #0x108]
100703eb0:     	ldr	x8, [x0, #0x8]
100703eb4:     	ldr	x8, [x8, #0x30]
100703eb8:     	blr	x8
100703ebc:     	ldr	x8, [x22]
100703ec0:     	subs	x8, x8, #0x1
100703ec4:     	str	x8, [x22]
100703ec8:     	b.ne	0x100703edc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x458c>
100703ecc:     	ldr	x8, [x22, #0x8]
100703ed0:     	ldr	x8, [x8, #0x30]
100703ed4:     	mov	x0, x22
100703ed8:     	blr	x8
100703edc:     	str	wzr, [sp, #0xa8]
100703ee0:     	ldur	q0, [x29, #-0xa0]
100703ee4:     	stur	q0, [x29, #-0xc0]
100703ee8:     	ldur	x8, [x29, #-0x90]
100703eec:     	stur	x8, [x29, #-0xb0]
100703ef0:     	mov	w8, #0x1                ; =1
100703ef4:     	str	w8, [sp, #0xb8]
100703ef8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100703efc:     	ldr	x8, [x8, #0x3a0]
100703f00:     	str	x8, [sp, #0xb0]
100703f04:     	b	0x1007036d4 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3d84>
100703f08:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
100703f0c:     	ldr	x2, [x8, #0x970]
100703f10:     	sub	x1, x29, #0xc0
100703f14:     	ldr	x0, [sp, #0x130]
100703f18:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100703f1c:     	str	xzr, [sp, #0x108]
100703f20:     	str	wzr, [sp, #0xb8]
100703f24:     	str	xzr, [sp, #0xe0]
100703f28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100703f2c:     	ldr	x8, [x8, #0x380]
100703f30:     	str	x8, [sp, #0xb0]
100703f34:     	b	0x10070355c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x3c0c>
100703f38:     	str	xzr, [sp, #0x108]
100703f3c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100703f40:     	add	x0, x0, #0x9c7
100703f44:     	mov	x1, x22
100703f48:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100703f4c:     	ldr	x0, [sp, #0x130]
100703f50:     	bl	0x1006f4acc <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100703f54:     	tbz	w0, #0x0, 0x100703f88 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4638>
100703f58:     	ldr	x8, [sp, #0x108]
100703f5c:     	cbz	x8, 0x100703fd8 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4688>
100703f60:     	ldr	x9, [sp, #0x108]
100703f64:     	ldr	x8, [x9]
100703f68:     	subs	x8, x8, #0x1
100703f6c:     	str	x8, [x9]
100703f70:     	b.ne	0x100703fdc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x468c>
100703f74:     	ldr	x0, [sp, #0x108]
100703f78:     	ldr	x8, [x0, #0x8]
100703f7c:     	ldr	x8, [x8, #0x30]
100703f80:     	blr	x8
100703f84:     	b	0x100703fdc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x468c>
100703f88:     	ldr	x9, [sp, #0x130]
100703f8c:     	ldr	q0, [x9, #0x60]
100703f90:     	stur	q0, [x29, #-0xc0]
100703f94:     	ldr	x8, [x9, #0x70]
100703f98:     	stp	xzr, xzr, [x9, #0x68]
100703f9c:     	str	xzr, [x9, #0x60]
100703fa0:     	stur	x8, [x29, #-0x90]
100703fa4:     	ldur	q0, [x29, #-0xc0]
100703fa8:     	stur	q0, [x29, #-0xa0]
100703fac:     	stp	xzr, xzr, [x29, #-0xb8]
100703fb0:     	stur	xzr, [x29, #-0xc0]
100703fb4:     	mov	w21, #0xb0              ; =176
100703fb8:     	ldr	x8, [sp, #0x108]
100703fbc:     	cbnz	x8, 0x100703e98 <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x4548>
100703fc0:     	str	xzr, [sp, #0x108]
100703fc4:     	ldr	x8, [x22]
100703fc8:     	subs	x8, x8, #0x1
100703fcc:     	str	x8, [x22]
100703fd0:     	b.ne	0x100703edc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x458c>
100703fd4:     	b	0x100703ecc <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x457c>
100703fd8:     	str	xzr, [sp, #0x108]
100703fdc:     	mov	x0, x22
100703fe0:     	ldr	x8, [x22]
100703fe4:     	subs	x8, x8, #0x1
100703fe8:     	str	x8, [x22]
100703fec:     	ldp	x21, x23, [sp, #0xf0]
100703ff0:     	ldp	x22, x24, [sp, #0x130]
100703ff4:     	ldr	x26, [sp, #0xd0]
100703ff8:     	b.ne	0x100700f5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x160c>
100703ffc:     	b	0x100700e5c <_impl_backend$services$canvas_collaboration$media_gateway$$$function__8_handle_get+0x150c>

