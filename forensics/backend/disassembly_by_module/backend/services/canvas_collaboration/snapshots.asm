; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.snapshots
; NOT original source code.

000000010074cc28 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__>:
10074cc28:     	sub	sp, sp, #0xc0
10074cc2c:     	stp	x26, x25, [sp, #0x70]
10074cc30:     	stp	x24, x23, [sp, #0x80]
10074cc34:     	stp	x22, x21, [sp, #0x90]
10074cc38:     	stp	x20, x19, [sp, #0xa0]
10074cc3c:     	stp	x29, x30, [sp, #0xb0]
10074cc40:     	add	x29, sp, #0xb0
10074cc44:     	mov	x20, x0
10074cc48:     	ldr	x19, [x2]
10074cc4c:     	stp	xzr, xzr, [sp, #0x50]
10074cc50:     	str	xzr, [sp, #0x60]
10074cc54:     	adrp	x25, 0x102600000 <__MergedGlobals.136+0xa38>
10074cc58:     	ldr	x21, [x25, #0x520]
10074cc5c:     	cbz	x21, 0x10074cc9c <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x74>
10074cc60:     	ldr	x8, [x21]
10074cc64:     	cmp	x8, #0x2
10074cc68:     	b.lt	0x10074cc78 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x50>
10074cc6c:     	sub	x8, x8, #0x1
10074cc70:     	str	x8, [x21]
10074cc74:     	b	0x10074cc9c <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x74>
10074cc78:     	ldr	x9, [x21, #0x10]
10074cc7c:     	cbz	x9, 0x10074ccc4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x9c>
10074cc80:     	subs	x8, x8, #0x1
10074cc84:     	str	x8, [x21]
10074cc88:     	b.ne	0x10074cc9c <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x74>
10074cc8c:     	ldr	x8, [x21, #0x8]
10074cc90:     	ldr	x8, [x8, #0x30]
10074cc94:     	mov	x0, x21
10074cc98:     	blr	x8
10074cc9c:     	adrp	x22, 0x102600000 <__MergedGlobals.136+0xa38>
10074cca0:     	add	x22, x22, #0x508
10074cca4:     	ldr	x1, [x22]
10074cca8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10074ccac:     	ldr	x2, [x8, #0xa00]
10074ccb0:     	mov	x0, x20
10074ccb4:     	mov	w3, #0x8                ; =8
10074ccb8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10074ccbc:     	mov	x21, x0
10074ccc0:     	str	x0, [x22, #0x18]
10074ccc4:     	ldr	x9, [x20, #0x38]
10074ccc8:     	add	x10, x21, #0x58
10074cccc:     	ldr	x8, [x9, #0x8]
10074ccd0:     	str	x8, [x21, #0x88]
10074ccd4:     	str	x10, [x9, #0x8]
10074ccd8:     	cbz	x8, 0x10074cd24 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0xfc>
10074ccdc:     	ldrb	w9, [x8, #0x45]
10074cce0:     	cmp	w9, #0x1
10074cce4:     	b.eq	0x10074cd04 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0xdc>
10074cce8:     	ldr	x9, [x8, #0x38]
10074ccec:     	ldr	x10, [x8, #0x20]
10074ccf0:     	ldrsw	x11, [x10, #0xa8]
10074ccf4:     	add	x10, x10, x11, lsl #1
10074ccf8:     	add	x10, x10, #0xb8
10074ccfc:     	cmp	x9, x10
10074cd00:     	b.lo	0x10074cd24 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0xfc>
10074cd04:     	ldr	x9, [x21, #0x80]
10074cd08:     	cbz	x9, 0x10074cd24 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0xfc>
10074cd0c:     	ldr	x8, [x8, #0x28]
10074cd10:     	str	x8, [x9, #0x10]
10074cd14:     	cbz	x8, 0x10074cd24 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0xfc>
10074cd18:     	ldr	x9, [x8]
10074cd1c:     	add	x9, x9, #0x1
10074cd20:     	str	x9, [x8]
10074cd24:     	str	wzr, [x21, #0x40]
10074cd28:     	ldr	x8, [x21]
10074cd2c:     	add	x8, x8, #0x1
10074cd30:     	str	x8, [x21]
10074cd34:     	mov	x0, x20
10074cd38:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10074cd3c:     	mov	x23, x0
10074cd40:     	mov	x0, x20
10074cd44:     	mov	w1, #0x2                ; =2
10074cd48:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10074cd4c:     	mov	x22, x0
10074cd50:     	str	x23, [x0, #0x18]
10074cd54:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10074cd58:     	ldr	x0, [x8, #0xa08]
10074cd5c:     	ldr	x23, [x0, #0x20]
10074cd60:     	ldrb	w8, [x23, #0xa]
10074cd64:     	cbz	w8, 0x10074d0b8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x490>
10074cd68:     	ldr	w8, [x23, #0xc]
10074cd6c:     	cbz	w8, 0x10074cd90 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x168>
10074cd70:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10074cd74:     	ldr	w10, [x9, #0x914]
10074cd78:     	cmp	w8, w10
10074cd7c:     	b.ne	0x10074cdb4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x18c>
10074cd80:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074cd84:     	ldr	x0, [x8, #0x528]
10074cd88:     	tbz	x0, #0x3f, 0x10074cdd8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x1b0>
10074cd8c:     	b	0x10074d0f8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x4d0>
10074cd90:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10074cd94:     	ldr	w8, [x9, #0x918]
10074cd98:     	add	w10, w8, #0x1
10074cd9c:     	str	w10, [x9, #0x918]
10074cda0:     	str	w8, [x23, #0xc]
10074cda4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10074cda8:     	ldr	w10, [x9, #0x914]
10074cdac:     	cmp	w8, w10
10074cdb0:     	b.eq	0x10074cd80 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x158>
10074cdb4:     	str	w8, [x9, #0x914]
10074cdb8:     	adrp	x24, 0x102600000 <__MergedGlobals.136+0xa38>
10074cdbc:     	add	x24, x24, #0x528
10074cdc0:     	ldr	x1, [x24, #0x40]
10074cdc4:     	ldr	x2, [x1, #0x18]
10074cdc8:     	mov	x0, x23
10074cdcc:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10074cdd0:     	str	x0, [x24]
10074cdd4:     	tbnz	x0, #0x3f, 0x10074d0f8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x4d0>
10074cdd8:     	ldrb	w8, [x23, #0x9]
10074cddc:     	mov	w9, #0x1                ; =1
10074cde0:     	lsl	x8, x9, x8
10074cde4:     	add	x8, x23, x8
10074cde8:     	add	x24, x8, #0x20
10074cdec:     	add	x8, x24, x0, lsl #4
10074cdf0:     	ldr	x1, [x8, #0x8]
10074cdf4:     	cbz	x1, 0x10074d0cc <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x4a4>
10074cdf8:     	mov	w8, #0xb                ; =11
10074cdfc:     	str	w8, [x21, #0x28]
10074ce00:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074ce04:     	ldr	x2, [x8, #0x570]
10074ce08:     	mov	x0, x20
10074ce0c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10074ce10:     	cbz	x0, 0x10074cf4c <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x324>
10074ce14:     	str	x0, [x22, #0x20]
10074ce18:     	ldr	x8, [x22, #0x8]
10074ce1c:     	ldr	x8, [x8, #0xd8]
10074ce20:     	cbz	x8, 0x10074cf7c <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x354>
10074ce24:     	mov	x0, x22
10074ce28:     	blr	x8
10074ce2c:     	mov	x23, x0
10074ce30:     	ldr	x8, [x22]
10074ce34:     	subs	x8, x8, #0x1
10074ce38:     	str	x8, [x22]
10074ce3c:     	b.ne	0x10074ce50 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x228>
10074ce40:     	ldr	x8, [x22, #0x8]
10074ce44:     	ldr	x8, [x8, #0x30]
10074ce48:     	mov	x0, x22
10074ce4c:     	blr	x8
10074ce50:     	ldr	x8, [x23, #0x8]
10074ce54:     	ldr	x8, [x8, #0xe0]
10074ce58:     	mov	x0, x23
10074ce5c:     	blr	x8
10074ce60:     	mov	x24, x0
10074ce64:     	cbz	x0, 0x10074d114 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x4ec>
10074ce68:     	ldr	x8, [x23, #0x8]
10074ce6c:     	ldr	x8, [x8, #0xe0]
10074ce70:     	mov	x0, x23
10074ce74:     	blr	x8
10074ce78:     	cbz	x0, 0x10074d128 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x500>
10074ce7c:     	mov	x22, x0
10074ce80:     	add	x1, sp, #0x50
10074ce84:     	mov	x0, x20
10074ce88:     	mov	x2, x23
10074ce8c:     	bl	0x10074d474 <_UNPACK_ITERATOR_CHECK>
10074ce90:     	tbz	w0, #0x0, 0x10074d13c <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x514>
10074ce94:     	ldr	x8, [x23]
10074ce98:     	subs	x8, x8, #0x1
10074ce9c:     	str	x8, [x23]
10074cea0:     	b.ne	0x10074ceb4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x28c>
10074cea4:     	ldr	x8, [x23, #0x8]
10074cea8:     	ldr	x8, [x8, #0x30]
10074ceac:     	mov	x0, x23
10074ceb0:     	blr	x8
10074ceb4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074ceb8:     	ldr	x2, [x8, #0x578]
10074cebc:     	mov	x0, x20
10074cec0:     	mov	x1, x19
10074cec4:     	mov	x3, x24
10074cec8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10074cecc:     	tbz	w0, #0x0, 0x10074d03c <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x414>
10074ced0:     	ldr	x8, [x24]
10074ced4:     	subs	x8, x8, #0x1
10074ced8:     	str	x8, [x24]
10074cedc:     	b.ne	0x10074cef0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x2c8>
10074cee0:     	ldr	x8, [x24, #0x8]
10074cee4:     	ldr	x8, [x8, #0x30]
10074cee8:     	mov	x0, x24
10074ceec:     	blr	x8
10074cef0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074cef4:     	ldr	x2, [x8, #0x580]
10074cef8:     	mov	x0, x20
10074cefc:     	mov	x1, x19
10074cf00:     	mov	x3, x22
10074cf04:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10074cf08:     	tbz	w0, #0x0, 0x10074d080 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x458>
10074cf0c:     	ldr	x0, [x20, #0x38]
10074cf10:     	bl	0x10074cb90 <_popFrameStack>
10074cf14:     	ldr	x8, [x22]
10074cf18:     	subs	x8, x8, #0x1
10074cf1c:     	str	x8, [x22]
10074cf20:     	b.ne	0x10074cf34 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x30c>
10074cf24:     	ldr	x8, [x22, #0x8]
10074cf28:     	ldr	x8, [x8, #0x30]
10074cf2c:     	mov	x0, x22
10074cf30:     	blr	x8
10074cf34:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10074cf38:     	ldr	x0, [x0, #0x388]
10074cf3c:     	ldr	x8, [x0]
10074cf40:     	add	x8, x8, #0x1
10074cf44:     	str	x8, [x0]
10074cf48:     	b	0x10074d35c <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x734>
10074cf4c:     	ldr	q0, [x20, #0x60]
10074cf50:     	str	q0, [sp, #0x50]
10074cf54:     	ldr	x8, [x20, #0x70]
10074cf58:     	str	x8, [sp, #0x60]
10074cf5c:     	stp	xzr, xzr, [x20, #0x68]
10074cf60:     	str	xzr, [x20, #0x60]
10074cf64:     	ldr	x8, [x22]
10074cf68:     	subs	x8, x8, #0x1
10074cf6c:     	str	x8, [x22]
10074cf70:     	b.eq	0x10074d068 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x440>
10074cf74:     	mov	x22, #0x0               ; =0
10074cf78:     	b	0x10074d098 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x470>
10074cf7c:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10074cf80:     	ldr	x24, [x24, #0x288]
10074cf84:     	ldr	x8, [x24, #0xa8]
10074cf88:     	lsr	x9, x8, #10
10074cf8c:     	and	x9, x9, #0x10
10074cf90:     	and	x8, x8, #0x10
10074cf94:     	add	x23, x9, x8
10074cf98:     	ldr	x8, [x24, #0x20]
10074cf9c:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
10074cfa0:     	add	x9, x9, #0x308
10074cfa4:     	ldr	x9, [x9]
10074cfa8:     	add	x1, x23, x8
10074cfac:     	mov	x0, #0x0                ; =0
10074cfb0:     	blr	x9
10074cfb4:     	add	x23, x0, x23
10074cfb8:     	stp	xzr, xzr, [x0]
10074cfbc:     	mov	x0, x23
10074cfc0:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
10074cfc4:     	str	x24, [x23, #0x8]
10074cfc8:     	ldrb	w8, [x24, #0xa9]
10074cfcc:     	tbz	w8, #0x1, 0x10074cfdc <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x3b4>
10074cfd0:     	ldr	x8, [x24]
10074cfd4:     	add	x8, x8, #0x1
10074cfd8:     	str	x8, [x24]
10074cfdc:     	mov	w8, #0x1                ; =1
10074cfe0:     	str	x8, [x23]
10074cfe4:     	str	xzr, [x23, #0x10]
10074cfe8:     	ldr	x8, [x22]
10074cfec:     	add	x8, x8, #0x1
10074cff0:     	str	x8, [x22]
10074cff4:     	str	x22, [x23, #0x18]
10074cff8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10074cffc:     	ldr	x9, [x9, #0x358]
10074d000:     	sub	x10, x23, #0x10
10074d004:     	ldr	x9, [x9, #0x270]
10074d008:     	ldr	x9, [x9, #0x10]
10074d00c:     	ldr	x9, [x9, #0x2e8]
10074d010:     	ldr	x11, [x9, #0x8]
10074d014:     	str	x10, [x11]
10074d018:     	ldur	x12, [x23, #-0x8]
10074d01c:     	and	x12, x12, #0x3
10074d020:     	orr	x11, x12, x11
10074d024:     	stp	x9, x11, [x23, #-0x10]
10074d028:     	str	x10, [x9, #0x8]
10074d02c:     	subs	x8, x8, #0x1
10074d030:     	str	x8, [x22]
10074d034:     	b.ne	0x10074ce50 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x228>
10074d038:     	b	0x10074ce40 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x218>
10074d03c:     	ldr	q0, [x20, #0x60]
10074d040:     	str	q0, [sp, #0x50]
10074d044:     	ldr	x8, [x20, #0x70]
10074d048:     	stp	xzr, xzr, [x20, #0x68]
10074d04c:     	str	xzr, [x20, #0x60]
10074d050:     	str	x8, [sp, #0x20]
10074d054:     	ldr	q0, [sp, #0x50]
10074d058:     	str	q0, [sp, #0x10]
10074d05c:     	stp	xzr, xzr, [sp, #0x58]
10074d060:     	str	xzr, [sp, #0x50]
10074d064:     	b	0x10074d190 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x568>
10074d068:     	ldr	x8, [x22, #0x8]
10074d06c:     	ldr	x8, [x8, #0x30]
10074d070:     	mov	x0, x22
10074d074:     	blr	x8
10074d078:     	mov	x22, #0x0               ; =0
10074d07c:     	b	0x10074d098 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x470>
10074d080:     	ldr	q0, [x20, #0x60]
10074d084:     	str	q0, [sp, #0x50]
10074d088:     	ldr	x8, [x20, #0x70]
10074d08c:     	str	x8, [sp, #0x60]
10074d090:     	stp	xzr, xzr, [x20, #0x68]
10074d094:     	str	xzr, [x20, #0x60]
10074d098:     	ldr	q0, [sp, #0x50]
10074d09c:     	str	q0, [sp, #0x10]
10074d0a0:     	ldr	x8, [sp, #0x60]
10074d0a4:     	str	x8, [sp, #0x20]
10074d0a8:     	stp	xzr, xzr, [sp, #0x58]
10074d0ac:     	str	xzr, [sp, #0x50]
10074d0b0:     	cbnz	x22, 0x10074d1a4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x57c>
10074d0b4:     	b	0x10074d1b4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x58c>
10074d0b8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074d0bc:     	ldr	x1, [x8, #0x568]
10074d0c0:     	bl	0x10074c7b8 <_GET_STRING_DICT_VALUE>
10074d0c4:     	mov	x1, x0
10074d0c8:     	b	0x10074d0f4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x4cc>
10074d0cc:     	adrp	x26, 0x102600000 <__MergedGlobals.136+0xa38>
10074d0d0:     	add	x26, x26, #0x528
10074d0d4:     	ldr	x1, [x26, #0x40]
10074d0d8:     	ldr	x2, [x1, #0x18]
10074d0dc:     	mov	x0, x23
10074d0e0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10074d0e4:     	str	x0, [x26]
10074d0e8:     	tbnz	x0, #0x3f, 0x10074d0f8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x4d0>
10074d0ec:     	add	x8, x24, x0, lsl #4
10074d0f0:     	ldr	x1, [x8, #0x8]
10074d0f4:     	cbnz	x1, 0x10074cdf8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x1d0>
10074d0f8:     	add	x1, sp, #0x50
10074d0fc:     	add	x2, sp, #0x30
10074d100:     	mov	x0, x20
10074d104:     	bl	0x102499ed8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__.cold.1>
10074d108:     	tbnz	w0, #0x0, 0x10074cf64 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x33c>
10074d10c:     	ldr	x1, [sp, #0x30]
10074d110:     	b	0x10074cdf8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x1d0>
10074d114:     	add	x1, sp, #0x50
10074d118:     	add	x2, sp, #0x30
10074d11c:     	mov	x0, x20
10074d120:     	bl	0x10249a004 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__.cold.3>
10074d124:     	b	0x10074d138 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x510>
10074d128:     	add	x1, sp, #0x50
10074d12c:     	add	x2, sp, #0x30
10074d130:     	mov	x0, x20
10074d134:     	bl	0x102499f84 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__.cold.2>
10074d138:     	ldr	x22, [sp, #0x30]
10074d13c:     	ldr	q0, [sp, #0x50]
10074d140:     	str	q0, [sp, #0x30]
10074d144:     	ldr	x8, [sp, #0x60]
10074d148:     	str	x8, [sp, #0x40]
10074d14c:     	stp	xzr, xzr, [sp, #0x58]
10074d150:     	str	xzr, [sp, #0x50]
10074d154:     	ldr	x8, [x23]
10074d158:     	subs	x8, x8, #0x1
10074d15c:     	str	x8, [x23]
10074d160:     	b.ne	0x10074d174 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x54c>
10074d164:     	ldr	x8, [x23, #0x8]
10074d168:     	ldr	x8, [x8, #0x30]
10074d16c:     	mov	x0, x23
10074d170:     	blr	x8
10074d174:     	ldr	q0, [sp, #0x30]
10074d178:     	str	q0, [sp, #0x10]
10074d17c:     	ldr	x8, [sp, #0x40]
10074d180:     	str	x8, [sp, #0x20]
10074d184:     	stp	xzr, xzr, [sp, #0x58]
10074d188:     	str	xzr, [sp, #0x50]
10074d18c:     	cbz	x24, 0x10074d1a0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x578>
10074d190:     	ldr	x8, [x24]
10074d194:     	subs	x8, x8, #0x1
10074d198:     	str	x8, [x24]
10074d19c:     	b.eq	0x10074d3f4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x7cc>
10074d1a0:     	cbz	x22, 0x10074d1b4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x58c>
10074d1a4:     	ldr	x8, [x22]
10074d1a8:     	subs	x8, x8, #0x1
10074d1ac:     	str	x8, [x22]
10074d1b0:     	b.eq	0x10074d1fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x5d4>
10074d1b4:     	ldr	q0, [sp, #0x10]
10074d1b8:     	str	q0, [sp, #0x50]
10074d1bc:     	ldr	x22, [sp, #0x20]
10074d1c0:     	str	x22, [sp, #0x60]
10074d1c4:     	cbz	x22, 0x10074d220 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x5f8>
10074d1c8:     	ldr	x8, [x22, #0x18]
10074d1cc:     	cmp	x8, x21
10074d1d0:     	b.eq	0x10074d260 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x638>
10074d1d4:     	mov	x0, x21
10074d1d8:     	mov	w1, #0xb                ; =11
10074d1dc:     	bl	0x102443930 <_MAKE_TRACEBACK>
10074d1e0:     	str	x22, [x0, #0x10]
10074d1e4:     	ldr	x8, [x22]
10074d1e8:     	add	x8, x8, #0x1
10074d1ec:     	str	x8, [x22]
10074d1f0:     	ldr	x8, [sp, #0x60]
10074d1f4:     	cbnz	x8, 0x10074d234 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x60c>
10074d1f8:     	b	0x10074d25c <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x634>
10074d1fc:     	ldr	x8, [x22, #0x8]
10074d200:     	ldr	x8, [x8, #0x30]
10074d204:     	mov	x0, x22
10074d208:     	blr	x8
10074d20c:     	ldr	q0, [sp, #0x10]
10074d210:     	str	q0, [sp, #0x50]
10074d214:     	ldr	x22, [sp, #0x20]
10074d218:     	str	x22, [sp, #0x60]
10074d21c:     	cbnz	x22, 0x10074d1c8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x5a0>
10074d220:     	mov	x0, x21
10074d224:     	mov	w1, #0xb                ; =11
10074d228:     	bl	0x102443930 <_MAKE_TRACEBACK>
10074d22c:     	ldr	x8, [sp, #0x60]
10074d230:     	cbz	x8, 0x10074d25c <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x634>
10074d234:     	ldr	x9, [x8]
10074d238:     	subs	x9, x9, #0x1
10074d23c:     	str	x9, [x8]
10074d240:     	b.ne	0x10074d25c <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x634>
10074d244:     	ldr	x9, [x8, #0x8]
10074d248:     	ldr	x9, [x9, #0x30]
10074d24c:     	mov	x22, x0
10074d250:     	mov	x0, x8
10074d254:     	blr	x9
10074d258:     	mov	x0, x22
10074d25c:     	str	x0, [sp, #0x60]
10074d260:     	str	x19, [sp]
10074d264:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10074d268:     	add	x1, x1, #0xb26
10074d26c:     	mov	x0, x21
10074d270:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10074d274:     	ldr	x0, [x25, #0x520]
10074d278:     	cmp	x21, x0
10074d27c:     	b.ne	0x10074d2a0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x678>
10074d280:     	ldr	x8, [x0]
10074d284:     	subs	x8, x8, #0x1
10074d288:     	str	x8, [x0]
10074d28c:     	b.ne	0x10074d29c <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x674>
10074d290:     	ldr	x8, [x0, #0x8]
10074d294:     	ldr	x8, [x8, #0x30]
10074d298:     	blr	x8
10074d29c:     	str	xzr, [x25, #0x520]
10074d2a0:     	ldr	x8, [x20, #0x38]
10074d2a4:     	ldr	x9, [x8, #0x8]
10074d2a8:     	ldp	x21, x9, [x9, #0x28]
10074d2ac:     	str	x9, [x8, #0x8]
10074d2b0:     	mov	w8, #-0x1               ; =-1
10074d2b4:     	str	w8, [x21, #0x40]
10074d2b8:     	ldr	x0, [x21, #0x10]
10074d2bc:     	cbz	x0, 0x10074d2d4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x6ac>
10074d2c0:     	str	xzr, [x21, #0x10]
10074d2c4:     	ldr	x8, [x0]
10074d2c8:     	subs	x8, x8, #0x1
10074d2cc:     	str	x8, [x0]
10074d2d0:     	b.eq	0x10074d3a0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x778>
10074d2d4:     	ldr	x8, [x21]
10074d2d8:     	subs	x8, x8, #0x1
10074d2dc:     	str	x8, [x21]
10074d2e0:     	b.eq	0x10074d3bc <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x794>
10074d2e4:     	str	xzr, [x21, #0x88]
10074d2e8:     	ldr	x8, [x19]
10074d2ec:     	subs	x8, x8, #0x1
10074d2f0:     	str	x8, [x19]
10074d2f4:     	b.eq	0x10074d3e0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x7b8>
10074d2f8:     	ldr	x8, [sp, #0x60]
10074d2fc:     	ldp	x0, x21, [x20, #0x60]
10074d300:     	ldr	x19, [x20, #0x70]
10074d304:     	ldr	q0, [sp, #0x50]
10074d308:     	str	q0, [x20, #0x60]
10074d30c:     	str	x8, [x20, #0x70]
10074d310:     	cbz	x0, 0x10074d330 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x708>
10074d314:     	ldr	x8, [x0]
10074d318:     	subs	x8, x8, #0x1
10074d31c:     	str	x8, [x0]
10074d320:     	b.ne	0x10074d330 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x708>
10074d324:     	ldr	x8, [x0, #0x8]
10074d328:     	ldr	x8, [x8, #0x30]
10074d32c:     	blr	x8
10074d330:     	cbz	x21, 0x10074d354 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x72c>
10074d334:     	ldr	x8, [x21]
10074d338:     	subs	x8, x8, #0x1
10074d33c:     	str	x8, [x21]
10074d340:     	b.ne	0x10074d354 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x72c>
10074d344:     	ldr	x8, [x21, #0x8]
10074d348:     	ldr	x8, [x8, #0x30]
10074d34c:     	mov	x0, x21
10074d350:     	blr	x8
10074d354:     	mov	x0, #0x0                ; =0
10074d358:     	cbz	x19, 0x10074d384 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x75c>
10074d35c:     	ldr	x8, [x19]
10074d360:     	subs	x8, x8, #0x1
10074d364:     	str	x8, [x19]
10074d368:     	b.ne	0x10074d384 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x75c>
10074d36c:     	ldr	x8, [x19, #0x8]
10074d370:     	ldr	x8, [x8, #0x30]
10074d374:     	mov	x20, x0
10074d378:     	mov	x0, x19
10074d37c:     	blr	x8
10074d380:     	mov	x0, x20
10074d384:     	ldp	x29, x30, [sp, #0xb0]
10074d388:     	ldp	x20, x19, [sp, #0xa0]
10074d38c:     	ldp	x22, x21, [sp, #0x90]
10074d390:     	ldp	x24, x23, [sp, #0x80]
10074d394:     	ldp	x26, x25, [sp, #0x70]
10074d398:     	add	sp, sp, #0xc0
10074d39c:     	ret
10074d3a0:     	ldr	x8, [x0, #0x8]
10074d3a4:     	ldr	x8, [x8, #0x30]
10074d3a8:     	blr	x8
10074d3ac:     	ldr	x8, [x21]
10074d3b0:     	subs	x8, x8, #0x1
10074d3b4:     	str	x8, [x21]
10074d3b8:     	b.ne	0x10074d2e4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x6bc>
10074d3bc:     	ldr	x8, [x21, #0x8]
10074d3c0:     	ldr	x8, [x8, #0x30]
10074d3c4:     	mov	x0, x21
10074d3c8:     	blr	x8
10074d3cc:     	str	xzr, [x21, #0x88]
10074d3d0:     	ldr	x8, [x19]
10074d3d4:     	subs	x8, x8, #0x1
10074d3d8:     	str	x8, [x19]
10074d3dc:     	b.ne	0x10074d2f8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x6d0>
10074d3e0:     	ldr	x8, [x19, #0x8]
10074d3e4:     	ldr	x8, [x8, #0x30]
10074d3e8:     	mov	x0, x19
10074d3ec:     	blr	x8
10074d3f0:     	b	0x10074d2f8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x6d0>
10074d3f4:     	ldr	x8, [x24, #0x8]
10074d3f8:     	ldr	x8, [x8, #0x30]
10074d3fc:     	mov	x0, x24
10074d400:     	blr	x8
10074d404:     	cbnz	x22, 0x10074d1a4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x57c>
10074d408:     	b	0x10074d1b4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__1___init__+0x58c>

000000010074d6e4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create>:
10074d6e4:     	stp	x28, x27, [sp, #-0x60]!
10074d6e8:     	stp	x26, x25, [sp, #0x10]
10074d6ec:     	stp	x24, x23, [sp, #0x20]
10074d6f0:     	stp	x22, x21, [sp, #0x30]
10074d6f4:     	stp	x20, x19, [sp, #0x40]
10074d6f8:     	stp	x29, x30, [sp, #0x50]
10074d6fc:     	add	x29, sp, #0x50
10074d700:     	sub	sp, sp, #0x200
10074d704:     	mov	x23, x0
10074d708:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10074d70c:     	ldr	x8, [x8, #0x10]
10074d710:     	ldr	x8, [x8]
10074d714:     	stur	x8, [x29, #-0x60]
10074d718:     	ldp	x25, x27, [x2]
10074d71c:     	ldp	x22, x21, [x2, #0x10]
10074d720:     	ldp	x24, x19, [x2, #0x20]
10074d724:     	stp	xzr, xzr, [x29, #-0xc0]
10074d728:     	stur	xzr, [x29, #-0xb0]
10074d72c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074d730:     	ldr	x26, [x8, #0x530]
10074d734:     	cbz	x26, 0x10074d774 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x90>
10074d738:     	ldr	x8, [x26]
10074d73c:     	cmp	x8, #0x2
10074d740:     	b.lt	0x10074d750 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x6c>
10074d744:     	sub	x8, x8, #0x1
10074d748:     	str	x8, [x26]
10074d74c:     	b	0x10074d774 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x90>
10074d750:     	ldr	x9, [x26, #0x10]
10074d754:     	cbz	x9, 0x10074d79c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xb8>
10074d758:     	subs	x8, x8, #0x1
10074d75c:     	str	x8, [x26]
10074d760:     	b.ne	0x10074d774 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x90>
10074d764:     	ldr	x8, [x26, #0x8]
10074d768:     	ldr	x8, [x8, #0x30]
10074d76c:     	mov	x0, x26
10074d770:     	blr	x8
10074d774:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
10074d778:     	add	x20, x20, #0x510
10074d77c:     	ldr	x1, [x20]
10074d780:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10074d784:     	ldr	x2, [x8, #0xa00]
10074d788:     	mov	x0, x23
10074d78c:     	mov	w3, #0x48               ; =72
10074d790:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10074d794:     	mov	x26, x0
10074d798:     	str	x0, [x20, #0x20]
10074d79c:     	ldr	x9, [x23, #0x38]
10074d7a0:     	add	x10, x26, #0x58
10074d7a4:     	ldr	x8, [x9, #0x8]
10074d7a8:     	str	x8, [x26, #0x88]
10074d7ac:     	str	x10, [x9, #0x8]
10074d7b0:     	cbz	x8, 0x10074d7fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x118>
10074d7b4:     	ldrb	w9, [x8, #0x45]
10074d7b8:     	cmp	w9, #0x1
10074d7bc:     	b.eq	0x10074d7dc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xf8>
10074d7c0:     	ldr	x9, [x8, #0x38]
10074d7c4:     	ldr	x10, [x8, #0x20]
10074d7c8:     	ldrsw	x11, [x10, #0xa8]
10074d7cc:     	add	x10, x10, x11, lsl #1
10074d7d0:     	add	x10, x10, #0xb8
10074d7d4:     	cmp	x9, x10
10074d7d8:     	b.lo	0x10074d7fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x118>
10074d7dc:     	ldr	x9, [x26, #0x80]
10074d7e0:     	cbz	x9, 0x10074d7fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x118>
10074d7e4:     	ldr	x8, [x8, #0x28]
10074d7e8:     	str	x8, [x9, #0x10]
10074d7ec:     	cbz	x8, 0x10074d7fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x118>
10074d7f0:     	ldr	x9, [x8]
10074d7f4:     	add	x9, x9, #0x1
10074d7f8:     	str	x9, [x8]
10074d7fc:     	str	wzr, [x26, #0x40]
10074d800:     	ldr	x8, [x26]
10074d804:     	add	x8, x8, #0x1
10074d808:     	str	x8, [x26]
10074d80c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10074d810:     	ldr	x0, [x8, #0xa08]
10074d814:     	ldr	x20, [x0, #0x20]
10074d818:     	ldrb	w8, [x20, #0xa]
10074d81c:     	stp	x21, x27, [sp, #0x98]
10074d820:     	str	x22, [sp, #0xa8]
10074d824:     	cbz	w8, 0x10074e0d8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x9f4>
10074d828:     	ldr	w8, [x20, #0xc]
10074d82c:     	cbz	w8, 0x10074d850 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x16c>
10074d830:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10074d834:     	ldr	w10, [x9, #0x91c]
10074d838:     	cmp	w8, w10
10074d83c:     	b.ne	0x10074d874 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x190>
10074d840:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074d844:     	ldr	x0, [x8, #0x538]
10074d848:     	tbz	x0, #0x3f, 0x10074d898 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1b4>
10074d84c:     	b	0x10074e118 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xa34>
10074d850:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10074d854:     	ldr	w8, [x9, #0x918]
10074d858:     	add	w10, w8, #0x1
10074d85c:     	str	w10, [x9, #0x918]
10074d860:     	str	w8, [x20, #0xc]
10074d864:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10074d868:     	ldr	w10, [x9, #0x91c]
10074d86c:     	cmp	w8, w10
10074d870:     	b.eq	0x10074d840 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x15c>
10074d874:     	str	w8, [x9, #0x91c]
10074d878:     	adrp	x21, 0x102600000 <__MergedGlobals.136+0xa38>
10074d87c:     	add	x21, x21, #0x538
10074d880:     	ldr	x1, [x21, #0x50]
10074d884:     	ldr	x2, [x1, #0x18]
10074d888:     	mov	x0, x20
10074d88c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10074d890:     	str	x0, [x21]
10074d894:     	tbnz	x0, #0x3f, 0x10074e118 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xa34>
10074d898:     	ldrb	w8, [x20, #0x9]
10074d89c:     	mov	w9, #0x1                ; =1
10074d8a0:     	lsl	x8, x9, x8
10074d8a4:     	add	x8, x20, x8
10074d8a8:     	add	x21, x8, #0x20
10074d8ac:     	add	x8, x21, x0, lsl #4
10074d8b0:     	ldr	x1, [x8, #0x8]
10074d8b4:     	cbz	x1, 0x10074e0ec <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xa08>
10074d8b8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074d8bc:     	ldr	x2, [x8, #0x590]
10074d8c0:     	mov	x0, x23
10074d8c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10074d8c8:     	mov	x20, x0
10074d8cc:     	cbz	x0, 0x10074d98c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2a8>
10074d8d0:     	mov	w8, #0xe                ; =14
10074d8d4:     	str	w8, [x26, #0x28]
10074d8d8:     	stur	x19, [x29, #-0xa0]
10074d8dc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074d8e0:     	add	x8, x8, #0x598
10074d8e4:     	ldp	x9, x4, [x8]
10074d8e8:     	sub	x2, x29, #0xa0
10074d8ec:     	add	x3, x9, #0x18
10074d8f0:     	mov	x0, x23
10074d8f4:     	mov	x1, x20
10074d8f8:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
10074d8fc:     	mov	x27, x0
10074d900:     	ldr	x8, [x20]
10074d904:     	subs	x8, x8, #0x1
10074d908:     	str	x8, [x20]
10074d90c:     	b.eq	0x10074d994 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2b0>
10074d910:     	cbz	x27, 0x10074d9a8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2c4>
10074d914:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10074d918:     	add	x8, x8, #0xf78
10074d91c:     	ldr	x20, [x8, #0x10]
10074d920:     	mov	x0, x23
10074d924:     	mov	x1, x27
10074d928:     	bl	0x10256fa2c <_BUILTIN_LEN>
10074d92c:     	cbz	x0, 0x10074d9d0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2ec>
10074d930:     	mov	x21, x0
10074d934:     	str	x24, [sp, #0x90]
10074d938:     	adrp	x24, 0x102600000 <__MergedGlobals.136+0xa38>
10074d93c:     	ldr	x3, [x24, #0x5a8]
10074d940:     	mov	x0, x23
10074d944:     	mov	x1, x20
10074d948:     	mov	x2, x21
10074d94c:     	bl	0x10256f8e8 <_BUILTIN_XRANGE3>
10074d950:     	mov	x20, x0
10074d954:     	ldr	x8, [x21]
10074d958:     	subs	x8, x8, #0x1
10074d95c:     	str	x8, [x21]
10074d960:     	b.ne	0x10074d974 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x290>
10074d964:     	ldr	x8, [x21, #0x8]
10074d968:     	ldr	x8, [x8, #0x30]
10074d96c:     	mov	x0, x21
10074d970:     	blr	x8
10074d974:     	cbnz	x20, 0x10074ddd4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x6f0>
10074d978:     	mov	x8, x23
10074d97c:     	ldr	x9, [x8, #0x60]!
10074d980:     	stur	x9, [x29, #-0xc0]
10074d984:     	ldr	x24, [sp, #0x90]
10074d988:     	b	0x10074d9dc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2f8>
10074d98c:     	mov	x27, #0x0               ; =0
10074d990:     	b	0x10074d9ac <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2c8>
10074d994:     	ldr	x8, [x20, #0x8]
10074d998:     	ldr	x8, [x8, #0x30]
10074d99c:     	mov	x0, x20
10074d9a0:     	blr	x8
10074d9a4:     	cbnz	x27, 0x10074d914 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x230>
10074d9a8:     	mov	x20, #0x0               ; =0
10074d9ac:     	mov	x28, #0x0               ; =0
10074d9b0:     	ldr	q0, [x23, #0x60]
10074d9b4:     	stur	q0, [x29, #-0xc0]
10074d9b8:     	ldr	x8, [x23, #0x70]
10074d9bc:     	stur	x8, [x29, #-0xb0]
10074d9c0:     	stp	xzr, xzr, [x23, #0x68]
10074d9c4:     	str	xzr, [x23, #0x60]
10074d9c8:     	mov	w21, #0xe               ; =14
10074d9cc:     	b	0x10074da14 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x330>
10074d9d0:     	mov	x8, x23
10074d9d4:     	ldr	x9, [x8, #0x60]!
10074d9d8:     	stur	x9, [x29, #-0xc0]
10074d9dc:     	ldp	x9, x10, [x23, #0x68]
10074d9e0:     	stp	x9, x10, [x29, #-0xb8]
10074d9e4:     	stp	xzr, xzr, [x8, #0x8]
10074d9e8:     	str	xzr, [x8]
10074d9ec:     	stur	x10, [x29, #-0xd0]
10074d9f0:     	ldur	q0, [x29, #-0xc0]
10074d9f4:     	stur	q0, [x29, #-0xe0]
10074d9f8:     	mov	x20, #0x0               ; =0
10074d9fc:     	mov	x28, #0x0               ; =0
10074da00:     	ldur	q0, [x29, #-0xe0]
10074da04:     	stur	q0, [x29, #-0xc0]
10074da08:     	ldur	x8, [x29, #-0xd0]
10074da0c:     	stur	x8, [x29, #-0xb0]
10074da10:     	mov	w21, #0xf               ; =15
10074da14:     	ldur	x22, [x29, #-0xb0]
10074da18:     	cbz	x22, 0x10074da50 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x36c>
10074da1c:     	ldr	x8, [x22, #0x18]
10074da20:     	cmp	x8, x26
10074da24:     	b.eq	0x10074da90 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x3ac>
10074da28:     	mov	x0, x26
10074da2c:     	mov	x1, x21
10074da30:     	bl	0x102443930 <_MAKE_TRACEBACK>
10074da34:     	str	x22, [x0, #0x10]
10074da38:     	ldr	x8, [x22]
10074da3c:     	add	x8, x8, #0x1
10074da40:     	str	x8, [x22]
10074da44:     	ldur	x8, [x29, #-0xb0]
10074da48:     	cbnz	x8, 0x10074da64 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x380>
10074da4c:     	b	0x10074da8c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x3a8>
10074da50:     	mov	x0, x26
10074da54:     	mov	x1, x21
10074da58:     	bl	0x102443930 <_MAKE_TRACEBACK>
10074da5c:     	ldur	x8, [x29, #-0xb0]
10074da60:     	cbz	x8, 0x10074da8c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x3a8>
10074da64:     	ldr	x9, [x8]
10074da68:     	subs	x9, x9, #0x1
10074da6c:     	str	x9, [x8]
10074da70:     	b.ne	0x10074da8c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x3a8>
10074da74:     	ldr	x9, [x8, #0x8]
10074da78:     	ldr	x9, [x9, #0x30]
10074da7c:     	mov	x21, x0
10074da80:     	mov	x0, x8
10074da84:     	blr	x9
10074da88:     	mov	x0, x21
10074da8c:     	stur	x0, [x29, #-0xb0]
10074da90:     	stp	x28, x20, [sp, #0x38]
10074da94:     	stp	x19, x27, [sp, #0x28]
10074da98:     	ldr	x22, [sp, #0x98]
10074da9c:     	stp	x22, x24, [sp, #0x18]
10074daa0:     	ldp	x8, x9, [sp, #0xa0]
10074daa4:     	stp	x8, x9, [sp, #0x8]
10074daa8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10074daac:     	add	x1, x1, #0xba9
10074dab0:     	str	x25, [sp]
10074dab4:     	mov	x0, x26
10074dab8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10074dabc:     	adrp	x21, 0x102600000 <__MergedGlobals.136+0xa38>
10074dac0:     	ldr	x0, [x21, #0x530]
10074dac4:     	cmp	x26, x0
10074dac8:     	b.ne	0x10074daec <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x408>
10074dacc:     	ldr	x8, [x0]
10074dad0:     	subs	x8, x8, #0x1
10074dad4:     	str	x8, [x0]
10074dad8:     	b.ne	0x10074dae8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x404>
10074dadc:     	ldr	x8, [x0, #0x8]
10074dae0:     	ldr	x8, [x8, #0x30]
10074dae4:     	blr	x8
10074dae8:     	str	xzr, [x21, #0x530]
10074daec:     	ldr	x8, [x23, #0x38]
10074daf0:     	ldr	x9, [x8, #0x8]
10074daf4:     	ldp	x21, x9, [x9, #0x28]
10074daf8:     	str	x9, [x8, #0x8]
10074dafc:     	mov	w8, #-0x1               ; =-1
10074db00:     	str	w8, [x21, #0x40]
10074db04:     	ldr	x0, [x21, #0x10]
10074db08:     	cbz	x0, 0x10074db20 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x43c>
10074db0c:     	str	xzr, [x21, #0x10]
10074db10:     	ldr	x8, [x0]
10074db14:     	subs	x8, x8, #0x1
10074db18:     	str	x8, [x0]
10074db1c:     	b.eq	0x10074ddb4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x6d0>
10074db20:     	ldr	x8, [x21]
10074db24:     	subs	x8, x8, #0x1
10074db28:     	str	x8, [x21]
10074db2c:     	b.ne	0x10074db40 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x45c>
10074db30:     	ldr	x8, [x21, #0x8]
10074db34:     	ldr	x8, [x8, #0x30]
10074db38:     	mov	x0, x21
10074db3c:     	blr	x8
10074db40:     	str	xzr, [x21, #0x88]
10074db44:     	ldur	q0, [x29, #-0xc0]
10074db48:     	str	q0, [sp, #0xb0]
10074db4c:     	ldur	x8, [x29, #-0xb0]
10074db50:     	str	x8, [sp, #0xc0]
10074db54:     	stp	xzr, xzr, [x29, #-0xc0]
10074db58:     	stur	xzr, [x29, #-0xb0]
10074db5c:     	cbz	x27, 0x10074db80 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x49c>
10074db60:     	ldr	x8, [x27]
10074db64:     	subs	x8, x8, #0x1
10074db68:     	str	x8, [x27]
10074db6c:     	b.ne	0x10074db80 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x49c>
10074db70:     	ldr	x8, [x27, #0x8]
10074db74:     	ldr	x8, [x8, #0x30]
10074db78:     	mov	x0, x27
10074db7c:     	blr	x8
10074db80:     	cbz	x28, 0x10074dba4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x4c0>
10074db84:     	ldr	x8, [x28]
10074db88:     	subs	x8, x8, #0x1
10074db8c:     	str	x8, [x28]
10074db90:     	b.ne	0x10074dba4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x4c0>
10074db94:     	ldr	x8, [x28, #0x8]
10074db98:     	ldr	x8, [x8, #0x30]
10074db9c:     	mov	x0, x28
10074dba0:     	blr	x8
10074dba4:     	cbz	x20, 0x10074dbc8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x4e4>
10074dba8:     	ldr	x8, [x20]
10074dbac:     	subs	x8, x8, #0x1
10074dbb0:     	str	x8, [x20]
10074dbb4:     	b.ne	0x10074dbc8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x4e4>
10074dbb8:     	ldr	x8, [x20, #0x8]
10074dbbc:     	ldr	x8, [x8, #0x30]
10074dbc0:     	mov	x0, x20
10074dbc4:     	blr	x8
10074dbc8:     	ldr	q0, [sp, #0xb0]
10074dbcc:     	stur	q0, [x29, #-0xc0]
10074dbd0:     	ldr	x8, [sp, #0xc0]
10074dbd4:     	stur	x8, [x29, #-0xb0]
10074dbd8:     	ldr	x8, [x25]
10074dbdc:     	subs	x8, x8, #0x1
10074dbe0:     	str	x8, [x25]
10074dbe4:     	ldp	x21, x20, [sp, #0xa0]
10074dbe8:     	b.eq	0x10074dd00 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x61c>
10074dbec:     	ldr	x8, [x21]
10074dbf0:     	subs	x8, x8, #0x1
10074dbf4:     	str	x8, [x21]
10074dbf8:     	b.eq	0x10074dd20 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x63c>
10074dbfc:     	ldr	x8, [x20]
10074dc00:     	subs	x8, x8, #0x1
10074dc04:     	str	x8, [x20]
10074dc08:     	b.eq	0x10074dd40 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x65c>
10074dc0c:     	ldr	x8, [x22]
10074dc10:     	subs	x8, x8, #0x1
10074dc14:     	str	x8, [x22]
10074dc18:     	b.eq	0x10074dd60 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x67c>
10074dc1c:     	ldr	x8, [x24]
10074dc20:     	subs	x8, x8, #0x1
10074dc24:     	str	x8, [x24]
10074dc28:     	b.eq	0x10074dd80 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x69c>
10074dc2c:     	ldr	x8, [x19]
10074dc30:     	subs	x8, x8, #0x1
10074dc34:     	str	x8, [x19]
10074dc38:     	b.eq	0x10074dda0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x6bc>
10074dc3c:     	ldur	x8, [x29, #-0xb0]
10074dc40:     	ldp	x0, x20, [x23, #0x60]
10074dc44:     	ldr	x19, [x23, #0x70]
10074dc48:     	ldur	q0, [x29, #-0xc0]
10074dc4c:     	str	q0, [x23, #0x60]
10074dc50:     	str	x8, [x23, #0x70]
10074dc54:     	cbz	x0, 0x10074dc74 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x590>
10074dc58:     	ldr	x8, [x0]
10074dc5c:     	subs	x8, x8, #0x1
10074dc60:     	str	x8, [x0]
10074dc64:     	b.ne	0x10074dc74 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x590>
10074dc68:     	ldr	x8, [x0, #0x8]
10074dc6c:     	ldr	x8, [x8, #0x30]
10074dc70:     	blr	x8
10074dc74:     	cbz	x20, 0x10074dc98 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x5b4>
10074dc78:     	ldr	x8, [x20]
10074dc7c:     	subs	x8, x8, #0x1
10074dc80:     	str	x8, [x20]
10074dc84:     	b.ne	0x10074dc98 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x5b4>
10074dc88:     	ldr	x8, [x20, #0x8]
10074dc8c:     	ldr	x8, [x8, #0x30]
10074dc90:     	mov	x0, x20
10074dc94:     	blr	x8
10074dc98:     	mov	x0, #0x0                ; =0
10074dc9c:     	cbz	x19, 0x10074dcc8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x5e4>
10074dca0:     	ldr	x8, [x19]
10074dca4:     	subs	x8, x8, #0x1
10074dca8:     	str	x8, [x19]
10074dcac:     	b.ne	0x10074dcc8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x5e4>
10074dcb0:     	ldr	x8, [x19, #0x8]
10074dcb4:     	ldr	x8, [x8, #0x30]
10074dcb8:     	mov	x20, x0
10074dcbc:     	mov	x0, x19
10074dcc0:     	blr	x8
10074dcc4:     	mov	x0, x20
10074dcc8:     	ldur	x8, [x29, #-0x60]
10074dccc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10074dcd0:     	ldr	x9, [x9, #0x10]
10074dcd4:     	ldr	x9, [x9]
10074dcd8:     	cmp	x9, x8
10074dcdc:     	b.ne	0x10074ee00 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x171c>
10074dce0:     	add	sp, sp, #0x200
10074dce4:     	ldp	x29, x30, [sp, #0x50]
10074dce8:     	ldp	x20, x19, [sp, #0x40]
10074dcec:     	ldp	x22, x21, [sp, #0x30]
10074dcf0:     	ldp	x24, x23, [sp, #0x20]
10074dcf4:     	ldp	x26, x25, [sp, #0x10]
10074dcf8:     	ldp	x28, x27, [sp], #0x60
10074dcfc:     	ret
10074dd00:     	ldr	x8, [x25, #0x8]
10074dd04:     	ldr	x8, [x8, #0x30]
10074dd08:     	mov	x0, x25
10074dd0c:     	blr	x8
10074dd10:     	ldr	x8, [x21]
10074dd14:     	subs	x8, x8, #0x1
10074dd18:     	str	x8, [x21]
10074dd1c:     	b.ne	0x10074dbfc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x518>
10074dd20:     	ldr	x8, [x21, #0x8]
10074dd24:     	ldr	x8, [x8, #0x30]
10074dd28:     	mov	x0, x21
10074dd2c:     	blr	x8
10074dd30:     	ldr	x8, [x20]
10074dd34:     	subs	x8, x8, #0x1
10074dd38:     	str	x8, [x20]
10074dd3c:     	b.ne	0x10074dc0c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x528>
10074dd40:     	ldr	x8, [x20, #0x8]
10074dd44:     	ldr	x8, [x8, #0x30]
10074dd48:     	mov	x0, x20
10074dd4c:     	blr	x8
10074dd50:     	ldr	x8, [x22]
10074dd54:     	subs	x8, x8, #0x1
10074dd58:     	str	x8, [x22]
10074dd5c:     	b.ne	0x10074dc1c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x538>
10074dd60:     	ldr	x8, [x22, #0x8]
10074dd64:     	ldr	x8, [x8, #0x30]
10074dd68:     	mov	x0, x22
10074dd6c:     	blr	x8
10074dd70:     	ldr	x8, [x24]
10074dd74:     	subs	x8, x8, #0x1
10074dd78:     	str	x8, [x24]
10074dd7c:     	b.ne	0x10074dc2c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x548>
10074dd80:     	ldr	x8, [x24, #0x8]
10074dd84:     	ldr	x8, [x8, #0x30]
10074dd88:     	mov	x0, x24
10074dd8c:     	blr	x8
10074dd90:     	ldr	x8, [x19]
10074dd94:     	subs	x8, x8, #0x1
10074dd98:     	str	x8, [x19]
10074dd9c:     	b.ne	0x10074dc3c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x558>
10074dda0:     	ldr	x8, [x19, #0x8]
10074dda4:     	ldr	x8, [x8, #0x30]
10074dda8:     	mov	x0, x19
10074ddac:     	blr	x8
10074ddb0:     	b	0x10074dc3c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x558>
10074ddb4:     	ldr	x8, [x0, #0x8]
10074ddb8:     	ldr	x8, [x8, #0x30]
10074ddbc:     	blr	x8
10074ddc0:     	ldr	x8, [x21]
10074ddc4:     	subs	x8, x8, #0x1
10074ddc8:     	str	x8, [x21]
10074ddcc:     	b.ne	0x10074db40 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x45c>
10074ddd0:     	b	0x10074db30 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x44c>
10074ddd4:     	mov	x0, x20
10074ddd8:     	bl	0x102499a5c <_MAKE_ITERATOR>
10074dddc:     	mov	x22, x0
10074dde0:     	ldr	x8, [x20]
10074dde4:     	subs	x8, x8, #0x1
10074dde8:     	str	x8, [x20]
10074ddec:     	b.ne	0x10074de00 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x71c>
10074ddf0:     	ldr	x8, [x20, #0x8]
10074ddf4:     	ldr	x8, [x8, #0x30]
10074ddf8:     	mov	x0, x20
10074ddfc:     	blr	x8
10074de00:     	cbz	x22, 0x10074d978 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x294>
10074de04:     	mov	x0, x23
10074de08:     	mov	x1, #0x0                ; =0
10074de0c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10074de10:     	mov	x28, x0
10074de14:     	mov	x21, #0x0               ; =0
10074de18:     	str	x22, [sp, #0x88]
10074de1c:     	b	0x10074de2c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x748>
10074de20:     	ldr	x1, [x23, #0x90]
10074de24:     	mov	x21, x20
10074de28:     	cbnz	x1, 0x10074e65c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xf78>
10074de2c:     	ldr	x8, [x22, #0x8]
10074de30:     	ldr	x8, [x8, #0xe0]
10074de34:     	mov	x0, x22
10074de38:     	blr	x8
10074de3c:     	cbz	x0, 0x10074e080 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x99c>
10074de40:     	mov	x20, x0
10074de44:     	cbz	x21, 0x10074de98 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x7b4>
10074de48:     	ldr	x8, [x21]
10074de4c:     	subs	x8, x8, #0x1
10074de50:     	str	x8, [x21]
10074de54:     	b.ne	0x10074de68 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x784>
10074de58:     	ldr	x8, [x21, #0x8]
10074de5c:     	ldr	x8, [x8, #0x30]
10074de60:     	mov	x0, x21
10074de64:     	blr	x8
10074de68:     	ldr	x8, [x20]
10074de6c:     	add	x8, x8, #0x1
10074de70:     	str	x8, [x20]
10074de74:     	ldr	x8, [x21]
10074de78:     	subs	x8, x8, #0x1
10074de7c:     	str	x8, [x21]
10074de80:     	b.ne	0x10074dea4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x7c0>
10074de84:     	ldr	x8, [x21, #0x8]
10074de88:     	ldr	x8, [x8, #0x30]
10074de8c:     	mov	x0, x21
10074de90:     	blr	x8
10074de94:     	b	0x10074dea4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x7c0>
10074de98:     	ldr	x8, [x20]
10074de9c:     	add	x8, x8, #0x1
10074dea0:     	str	x8, [x20]
10074dea4:     	ldr	x1, [x24, #0x5a8]
10074dea8:     	mov	x0, x20
10074deac:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
10074deb0:     	cbz	x0, 0x10074df8c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x8a8>
10074deb4:     	mov	x22, x0
10074deb8:     	mov	x0, x23
10074debc:     	mov	x1, x20
10074dec0:     	mov	x2, x22
10074dec4:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10074dec8:     	ldr	x3, [x3, #0x388]
10074decc:     	bl	0x102414da4 <_Nuitka_Slice_New>
10074ded0:     	mov	x21, x0
10074ded4:     	ldr	x8, [x22]
10074ded8:     	subs	x8, x8, #0x1
10074dedc:     	str	x8, [x22]
10074dee0:     	b.ne	0x10074def4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x810>
10074dee4:     	ldr	x8, [x22, #0x8]
10074dee8:     	ldr	x8, [x8, #0x30]
10074deec:     	mov	x0, x22
10074def0:     	blr	x8
10074def4:     	mov	x0, x23
10074def8:     	mov	x1, x27
10074defc:     	mov	x2, x21
10074df00:     	bl	0x100750188 <_LOOKUP_SUBSCRIPT>
10074df04:     	mov	x22, x0
10074df08:     	ldr	x8, [x21]
10074df0c:     	subs	x8, x8, #0x1
10074df10:     	str	x8, [x21]
10074df14:     	b.ne	0x10074df28 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x844>
10074df18:     	ldr	x8, [x21, #0x8]
10074df1c:     	ldr	x8, [x8, #0x30]
10074df20:     	mov	x0, x21
10074df24:     	blr	x8
10074df28:     	cbz	x22, 0x10074df8c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x8a8>
10074df2c:     	mov	x0, x28
10074df30:     	mov	x1, x22
10074df34:     	bl	0x10241197c <_LIST_APPEND1>
10074df38:     	tbz	w0, #0x0, 0x10074df8c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x8a8>
10074df3c:     	ldr	x21, [x23, #0x10]
10074df40:     	ldr	x8, [x21, #0x28]
10074df44:     	add	x8, x8, #0x160
10074df48:     	ldar	w8, [x8]
10074df4c:     	ldr	x22, [sp, #0x88]
10074df50:     	cbnz	w8, 0x10074df60 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x87c>
10074df54:     	add	x8, x21, #0x78
10074df58:     	ldar	w8, [x8]
10074df5c:     	cbz	w8, 0x10074df70 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x88c>
10074df60:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10074df64:     	tbz	w0, #0x1f, 0x10074df70 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x88c>
10074df68:     	ldur	x8, [x23, #0x60]
10074df6c:     	cbnz	x8, 0x10074e66c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xf88>
10074df70:     	add	x8, x21, #0x68
10074df74:     	ldar	w8, [x8]
10074df78:     	cbz	w8, 0x10074de20 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x73c>
10074df7c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10074df80:     	mov	x0, x23
10074df84:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10074df88:     	b	0x10074de20 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x73c>
10074df8c:     	ldur	x8, [x23, #0x60]
10074df90:     	stur	x8, [x29, #-0xc0]
10074df94:     	ldp	x22, x24, [sp, #0x88]
10074df98:     	ldp	x8, x9, [x23, #0x68]
10074df9c:     	stur	x9, [x29, #-0x90]
10074dfa0:     	stp	xzr, xzr, [x23, #0x68]
10074dfa4:     	stur	xzr, [x23, #0x60]
10074dfa8:     	stp	x8, xzr, [x29, #-0xb8]
10074dfac:     	ldur	q0, [x29, #-0xc0]
10074dfb0:     	stur	q0, [x29, #-0xa0]
10074dfb4:     	stp	xzr, xzr, [x29, #-0xc0]
10074dfb8:     	ldr	x8, [x22]
10074dfbc:     	subs	x8, x8, #0x1
10074dfc0:     	str	x8, [x22]
10074dfc4:     	b.eq	0x10074e038 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x954>
10074dfc8:     	ldr	x8, [x28]
10074dfcc:     	subs	x8, x8, #0x1
10074dfd0:     	str	x8, [x28]
10074dfd4:     	b.eq	0x10074e058 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x974>
10074dfd8:     	cbz	x20, 0x10074e06c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x988>
10074dfdc:     	ldr	x8, [x20]
10074dfe0:     	subs	x8, x8, #0x1
10074dfe4:     	str	x8, [x20]
10074dfe8:     	b.ne	0x10074dffc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x918>
10074dfec:     	ldr	x8, [x20, #0x8]
10074dff0:     	ldr	x8, [x8, #0x30]
10074dff4:     	mov	x0, x20
10074dff8:     	blr	x8
10074dffc:     	ldur	q0, [x29, #-0xa0]
10074e000:     	stur	q0, [x29, #-0xe0]
10074e004:     	ldur	x8, [x29, #-0x90]
10074e008:     	stur	x8, [x29, #-0xd0]
10074e00c:     	stp	xzr, xzr, [x29, #-0xb8]
10074e010:     	stur	xzr, [x29, #-0xc0]
10074e014:     	ldr	x8, [x20]
10074e018:     	subs	x8, x8, #0x1
10074e01c:     	str	x8, [x20]
10074e020:     	b.ne	0x10074d9f8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x314>
10074e024:     	ldr	x8, [x20, #0x8]
10074e028:     	ldr	x8, [x8, #0x30]
10074e02c:     	mov	x0, x20
10074e030:     	blr	x8
10074e034:     	b	0x10074d9f8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x314>
10074e038:     	ldr	x8, [x22, #0x8]
10074e03c:     	ldr	x8, [x8, #0x30]
10074e040:     	mov	x0, x22
10074e044:     	blr	x8
10074e048:     	ldr	x8, [x28]
10074e04c:     	subs	x8, x8, #0x1
10074e050:     	str	x8, [x28]
10074e054:     	b.ne	0x10074dfd8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x8f4>
10074e058:     	ldr	x8, [x28, #0x8]
10074e05c:     	ldr	x8, [x8, #0x30]
10074e060:     	mov	x0, x28
10074e064:     	blr	x8
10074e068:     	cbnz	x20, 0x10074dfdc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x8f8>
10074e06c:     	ldur	q0, [x29, #-0xa0]
10074e070:     	stur	q0, [x29, #-0xe0]
10074e074:     	ldur	x8, [x29, #-0x90]
10074e078:     	stur	x8, [x29, #-0xd0]
10074e07c:     	b	0x10074d9f8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x314>
10074e080:     	mov	x0, x23
10074e084:     	bl	0x100750070 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10074e088:     	tbz	w0, #0x0, 0x10074e0c4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x9e0>
10074e08c:     	ldr	x8, [x28]
10074e090:     	add	x8, x8, #0x1
10074e094:     	str	x8, [x28]
10074e098:     	ldr	x8, [x22]
10074e09c:     	subs	x8, x8, #0x1
10074e0a0:     	str	x8, [x22]
10074e0a4:     	ldr	x24, [sp, #0x90]
10074e0a8:     	b.eq	0x10074e144 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xa60>
10074e0ac:     	ldr	x8, [x28]
10074e0b0:     	subs	x8, x8, #0x1
10074e0b4:     	str	x8, [x28]
10074e0b8:     	b.eq	0x10074e164 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xa80>
10074e0bc:     	cbnz	x21, 0x10074e178 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xa94>
10074e0c0:     	b	0x10074e1b8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xad4>
10074e0c4:     	ldur	x8, [x23, #0x60]
10074e0c8:     	stur	x8, [x29, #-0xc0]
10074e0cc:     	mov	x20, x21
10074e0d0:     	ldr	x24, [sp, #0x90]
10074e0d4:     	b	0x10074df98 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x8b4>
10074e0d8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074e0dc:     	ldr	x1, [x8, #0x588]
10074e0e0:     	bl	0x10074c7b8 <_GET_STRING_DICT_VALUE>
10074e0e4:     	mov	x1, x0
10074e0e8:     	b	0x10074e114 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xa30>
10074e0ec:     	adrp	x22, 0x102600000 <__MergedGlobals.136+0xa38>
10074e0f0:     	add	x22, x22, #0x538
10074e0f4:     	ldr	x1, [x22, #0x50]
10074e0f8:     	ldr	x2, [x1, #0x18]
10074e0fc:     	mov	x0, x20
10074e100:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10074e104:     	str	x0, [x22]
10074e108:     	tbnz	x0, #0x3f, 0x10074e118 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xa34>
10074e10c:     	add	x8, x21, x0, lsl #4
10074e110:     	ldr	x1, [x8, #0x8]
10074e114:     	cbnz	x1, 0x10074d8b8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1d4>
10074e118:     	sub	x1, x29, #0xc0
10074e11c:     	sub	x2, x29, #0xa0
10074e120:     	mov	x0, x23
10074e124:     	bl	0x10249a180 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create.cold.1>
10074e128:     	tbz	w0, #0x0, 0x10074e13c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xa58>
10074e12c:     	mov	x27, #0x0               ; =0
10074e130:     	mov	x20, #0x0               ; =0
10074e134:     	mov	x28, #0x0               ; =0
10074e138:     	b	0x10074d9c8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2e4>
10074e13c:     	ldur	x1, [x29, #-0xa0]
10074e140:     	b	0x10074d8b8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1d4>
10074e144:     	ldr	x8, [x22, #0x8]
10074e148:     	ldr	x8, [x8, #0x30]
10074e14c:     	mov	x0, x22
10074e150:     	blr	x8
10074e154:     	ldr	x8, [x28]
10074e158:     	subs	x8, x8, #0x1
10074e15c:     	str	x8, [x28]
10074e160:     	b.ne	0x10074e0bc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x9d8>
10074e164:     	ldr	x8, [x28, #0x8]
10074e168:     	ldr	x8, [x8, #0x30]
10074e16c:     	mov	x0, x28
10074e170:     	blr	x8
10074e174:     	cbz	x21, 0x10074e1b8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xad4>
10074e178:     	ldr	x8, [x21]
10074e17c:     	subs	x8, x8, #0x1
10074e180:     	str	x8, [x21]
10074e184:     	b.ne	0x10074e19c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xab8>
10074e188:     	ldr	x8, [x21, #0x8]
10074e18c:     	ldr	x8, [x8, #0x30]
10074e190:     	mov	x0, x21
10074e194:     	blr	x8
10074e198:     	ldr	x8, [x21]
10074e19c:     	subs	x8, x8, #0x1
10074e1a0:     	str	x8, [x21]
10074e1a4:     	b.ne	0x10074e1b8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xad4>
10074e1a8:     	ldr	x8, [x21, #0x8]
10074e1ac:     	ldr	x8, [x8, #0x30]
10074e1b0:     	mov	x0, x21
10074e1b4:     	blr	x8
10074e1b8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074e1bc:     	ldr	x2, [x8, #0x580]
10074e1c0:     	mov	x0, x23
10074e1c4:     	mov	x1, x25
10074e1c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10074e1cc:     	cbz	x0, 0x10074e474 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xd90>
10074e1d0:     	mov	x8, x0
10074e1d4:     	adrp	x9, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10074e1d8:     	add	x9, x9, #0xf78
10074e1dc:     	ldr	x2, [x9, #0xb0]
10074e1e0:     	mov	x0, x23
10074e1e4:     	str	x8, [sp, #0x88]
10074e1e8:     	mov	x1, x8
10074e1ec:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10074e1f0:     	cbz	x0, 0x10074e4a4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xdc0>
10074e1f4:     	mov	x20, x0
10074e1f8:     	mov	w8, #0x10               ; =16
10074e1fc:     	str	w8, [x26, #0x28]
10074e200:     	mov	x0, x23
10074e204:     	mov	x1, x20
10074e208:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10074e20c:     	mov	x22, x0
10074e210:     	ldr	x8, [x20]
10074e214:     	subs	x8, x8, #0x1
10074e218:     	str	x8, [x20]
10074e21c:     	b.ne	0x10074e230 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xb4c>
10074e220:     	ldr	x8, [x20, #0x8]
10074e224:     	ldr	x8, [x8, #0x30]
10074e228:     	mov	x0, x20
10074e22c:     	blr	x8
10074e230:     	cbz	x22, 0x10074e4a8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xdc4>
10074e234:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10074e238:     	add	x8, x8, #0xf78
10074e23c:     	ldr	x2, [x8, #0xb8]
10074e240:     	mov	x0, x23
10074e244:     	ldr	x1, [sp, #0x88]
10074e248:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10074e24c:     	str	x0, [sp, #0x80]
10074e250:     	cbz	x0, 0x10074e4a8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xdc4>
10074e254:     	str	x22, [sp, #0x78]
10074e258:     	adrp	x24, 0x102600000 <__MergedGlobals.136+0xa38>
10074e25c:     	ldr	x2, [x24, #0x578]
10074e260:     	mov	x0, x23
10074e264:     	mov	x1, x25
10074e268:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10074e26c:     	cbz	x0, 0x10074e2ec <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc08>
10074e270:     	mov	x21, x0
10074e274:     	adrp	x22, 0x102600000 <__MergedGlobals.136+0xa38>
10074e278:     	ldr	x2, [x22, #0x5b0]
10074e27c:     	mov	x0, x23
10074e280:     	mov	x1, x21
10074e284:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10074e288:     	mov	x20, x0
10074e28c:     	ldr	x8, [x21]
10074e290:     	subs	x8, x8, #0x1
10074e294:     	str	x8, [x21]
10074e298:     	b.ne	0x10074e2ac <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xbc8>
10074e29c:     	ldr	x8, [x21, #0x8]
10074e2a0:     	ldr	x8, [x8, #0x30]
10074e2a4:     	mov	x0, x21
10074e2a8:     	blr	x8
10074e2ac:     	cbz	x20, 0x10074e2ec <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc08>
10074e2b0:     	mov	w8, #0x11               ; =17
10074e2b4:     	str	w8, [x26, #0x28]
10074e2b8:     	mov	x0, x23
10074e2bc:     	mov	x1, x20
10074e2c0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10074e2c4:     	mov	x21, x0
10074e2c8:     	ldr	x8, [x20]
10074e2cc:     	subs	x8, x8, #0x1
10074e2d0:     	str	x8, [x20]
10074e2d4:     	b.ne	0x10074e2e8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc04>
10074e2d8:     	ldr	x8, [x20, #0x8]
10074e2dc:     	ldr	x8, [x8, #0x30]
10074e2e0:     	mov	x0, x20
10074e2e4:     	blr	x8
10074e2e8:     	cbnz	x21, 0x10074e9d8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x12f4>
10074e2ec:     	ldp	x9, x8, [x23, #0x60]
10074e2f0:     	stp	x9, x8, [x29, #-0xc0]
10074e2f4:     	ldr	x9, [x23, #0x70]
10074e2f8:     	stur	x9, [x29, #-0xb0]
10074e2fc:     	stp	xzr, xzr, [x23, #0x68]
10074e300:     	stur	xzr, [x23, #0x60]
10074e304:     	str	x9, [sp, #0x140]
10074e308:     	ldur	q0, [x29, #-0xc0]
10074e30c:     	str	q0, [sp, #0x130]
10074e310:     	mov	x20, #0x0               ; =0
10074e314:     	ldr	q0, [sp, #0x130]
10074e318:     	stur	q0, [x29, #-0xc0]
10074e31c:     	ldr	x8, [sp, #0x140]
10074e320:     	stur	x8, [x29, #-0xb0]
10074e324:     	mov	w1, #0x11               ; =17
10074e328:     	ldur	q0, [x29, #-0xc0]
10074e32c:     	str	q0, [sp, #0x110]
10074e330:     	ldur	x8, [x29, #-0xb0]
10074e334:     	str	x8, [sp, #0x120]
10074e338:     	stp	xzr, xzr, [x29, #-0xb8]
10074e33c:     	stur	xzr, [x29, #-0xc0]
10074e340:     	ldr	x24, [x23, #0x140]
10074e344:     	cbz	x24, 0x10074e354 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc70>
10074e348:     	ldr	x8, [x24]
10074e34c:     	add	x8, x8, #0x1
10074e350:     	str	x8, [x24]
10074e354:     	ldr	x21, [sp, #0x120]
10074e358:     	mov	x0, x26
10074e35c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10074e360:     	cbz	x21, 0x10074e374 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc90>
10074e364:     	str	x21, [x0, #0x10]
10074e368:     	ldr	x8, [x21]
10074e36c:     	add	x8, x8, #0x1
10074e370:     	str	x8, [x21]
10074e374:     	ldr	x8, [sp, #0x120]
10074e378:     	cbz	x8, 0x10074e3a4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xcc0>
10074e37c:     	ldr	x9, [x8]
10074e380:     	subs	x9, x9, #0x1
10074e384:     	str	x9, [x8]
10074e388:     	b.ne	0x10074e3a4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xcc0>
10074e38c:     	ldr	x9, [x8, #0x8]
10074e390:     	ldr	x9, [x9, #0x30]
10074e394:     	mov	x21, x0
10074e398:     	mov	x0, x8
10074e39c:     	blr	x9
10074e3a0:     	mov	x0, x21
10074e3a4:     	str	x0, [sp, #0x120]
10074e3a8:     	add	x1, sp, #0x110
10074e3ac:     	mov	x0, x23
10074e3b0:     	bl	0x10075094c <_PUBLISH_CURRENT_EXCEPTION>
10074e3b4:     	ldr	x8, [x23, #0x140]
10074e3b8:     	ldr	x1, [x8, #0x8]
10074e3bc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10074e3c0:     	ldr	x8, [x8, #0xc0]
10074e3c4:     	ldr	x2, [x8]
10074e3c8:     	mov	x0, x23
10074e3cc:     	bl	0x100750a8c <_EXCEPTION_MATCH_BOOL>
10074e3d0:     	cbz	w0, 0x10074e4d4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xdf0>
10074e3d4:     	str	w0, [sp, #0x70]
10074e3d8:     	ldr	x8, [x23, #0x140]
10074e3dc:     	ldr	x9, [x8, #0x8]
10074e3e0:     	ldr	x10, [x8, #0x28]
10074e3e4:     	cmp	x10, #0x0
10074e3e8:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10074e3ec:     	ldr	x11, [x11, #0x388]
10074e3f0:     	csel	x10, x11, x10, eq
10074e3f4:     	mov	w11, #0x10              ; =16
10074e3f8:     	str	w11, [x26, #0x28]
10074e3fc:     	stp	x9, x8, [x29, #-0x80]
10074e400:     	stur	x10, [x29, #-0x70]
10074e404:     	sub	x2, x29, #0x80
10074e408:     	mov	x0, x23
10074e40c:     	ldr	x1, [sp, #0x80]
10074e410:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10074e414:     	cbz	x0, 0x10074e450 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xd6c>
10074e418:     	mov	x21, x0
10074e41c:     	bl	0x100750bb0 <_CHECK_IF_TRUE>
10074e420:     	mov	x22, x0
10074e424:     	ldr	x8, [x21]
10074e428:     	subs	x8, x8, #0x1
10074e42c:     	str	x8, [x21]
10074e430:     	b.ne	0x10074e444 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xd60>
10074e434:     	ldr	x8, [x21, #0x8]
10074e438:     	ldr	x8, [x8, #0x30]
10074e43c:     	mov	x0, x21
10074e440:     	blr	x8
10074e444:     	cbz	w22, 0x10074e678 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xf94>
10074e448:     	cmn	w22, #0x1
10074e44c:     	b.ne	0x10074e6ac <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xfc8>
10074e450:     	ldr	q0, [x23, #0x60]
10074e454:     	stur	q0, [x29, #-0xc0]
10074e458:     	ldr	x8, [x23, #0x70]
10074e45c:     	stur	x8, [x29, #-0xb0]
10074e460:     	stp	xzr, xzr, [x23, #0x68]
10074e464:     	stur	xzr, [x23, #0x60]
10074e468:     	mov	w21, #0x10              ; =16
10074e46c:     	ldr	w22, [sp, #0x70]
10074e470:     	b	0x10074e508 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xe24>
10074e474:     	mov	x20, #0x0               ; =0
10074e478:     	ldr	q0, [x23, #0x60]
10074e47c:     	stur	q0, [x29, #-0xc0]
10074e480:     	ldr	x8, [x23, #0x70]
10074e484:     	stur	x8, [x29, #-0xb0]
10074e488:     	stp	xzr, xzr, [x23, #0x68]
10074e48c:     	stur	xzr, [x23, #0x60]
10074e490:     	str	x8, [sp, #0xe0]
10074e494:     	ldur	q0, [x29, #-0xc0]
10074e498:     	str	q0, [sp, #0xd0]
10074e49c:     	mov	w21, #0x10              ; =16
10074e4a0:     	b	0x10074e608 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xf24>
10074e4a4:     	mov	x22, #0x0               ; =0
10074e4a8:     	ldp	x9, x8, [x23, #0x60]
10074e4ac:     	stp	x9, x8, [x29, #-0xc0]
10074e4b0:     	ldr	x0, [sp, #0x88]
10074e4b4:     	mov	x20, #0x0               ; =0
10074e4b8:     	mov	x10, #0x0               ; =0
10074e4bc:     	ldr	x9, [x23, #0x70]
10074e4c0:     	stur	x9, [x29, #-0xb0]
10074e4c4:     	stp	xzr, xzr, [x23, #0x68]
10074e4c8:     	stur	xzr, [x23, #0x60]
10074e4cc:     	mov	w21, #0x10              ; =16
10074e4d0:     	b	0x10074e57c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xe98>
10074e4d4:     	mov	x22, x0
10074e4d8:     	sub	x1, x29, #0xc0
10074e4dc:     	mov	x0, x23
10074e4e0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10074e4e4:     	tbz	w0, #0x0, 0x10074ef28 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1844>
10074e4e8:     	mov	w21, #0x0               ; =0
10074e4ec:     	ldur	x8, [x29, #-0xb0]
10074e4f0:     	cbz	x8, 0x10074e508 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xe24>
10074e4f4:     	ldr	x9, [x8, #0x18]
10074e4f8:     	cmp	x9, x26
10074e4fc:     	b.ne	0x10074e508 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xe24>
10074e500:     	ldr	w8, [x8, #0x24]
10074e504:     	str	w8, [x26, #0x28]
10074e508:     	ldur	q0, [x29, #-0xc0]
10074e50c:     	stur	q0, [x29, #-0x80]
10074e510:     	ldur	x8, [x29, #-0xb0]
10074e514:     	stur	x8, [x29, #-0x70]
10074e518:     	stp	xzr, xzr, [x29, #-0xb8]
10074e51c:     	stur	xzr, [x29, #-0xc0]
10074e520:     	ldr	x0, [x23, #0x140]
10074e524:     	str	x24, [x23, #0x140]
10074e528:     	cbz	x0, 0x10074e548 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xe64>
10074e52c:     	ldr	x8, [x0]
10074e530:     	subs	x8, x8, #0x1
10074e534:     	str	x8, [x0]
10074e538:     	b.ne	0x10074e548 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xe64>
10074e53c:     	ldr	x8, [x0, #0x8]
10074e540:     	ldr	x8, [x8, #0x30]
10074e544:     	blr	x8
10074e548:     	ldur	q0, [x29, #-0x80]
10074e54c:     	str	q0, [sp, #0xf0]
10074e550:     	ldur	x8, [x29, #-0x70]
10074e554:     	str	x8, [sp, #0x100]
10074e558:     	stp	xzr, xzr, [x29, #-0xb8]
10074e55c:     	stur	xzr, [x29, #-0xc0]
10074e560:     	cbz	w22, 0x10074e61c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xf38>
10074e564:     	ldur	q0, [x29, #-0x80]
10074e568:     	stur	q0, [x29, #-0xc0]
10074e56c:     	ldur	x8, [x29, #-0x70]
10074e570:     	stur	x8, [x29, #-0xb0]
10074e574:     	ldp	x0, x24, [sp, #0x88]
10074e578:     	ldp	x22, x10, [sp, #0x78]
10074e57c:     	ldur	q0, [x29, #-0xc0]
10074e580:     	str	q0, [sp, #0xd0]
10074e584:     	ldur	x8, [x29, #-0xb0]
10074e588:     	str	x8, [sp, #0xe0]
10074e58c:     	stp	xzr, xzr, [x29, #-0xb8]
10074e590:     	stur	xzr, [x29, #-0xc0]
10074e594:     	ldr	x8, [x0]
10074e598:     	subs	x8, x8, #0x1
10074e59c:     	str	x8, [x0]
10074e5a0:     	b.ne	0x10074e5b8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xed4>
10074e5a4:     	ldr	x8, [x0, #0x8]
10074e5a8:     	ldr	x8, [x8, #0x30]
10074e5ac:     	str	x10, [sp, #0x80]
10074e5b0:     	blr	x8
10074e5b4:     	ldr	x10, [sp, #0x80]
10074e5b8:     	cbz	x22, 0x10074e5e4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xf00>
10074e5bc:     	ldr	x8, [x22]
10074e5c0:     	subs	x8, x8, #0x1
10074e5c4:     	str	x8, [x22]
10074e5c8:     	b.ne	0x10074e5e4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xf00>
10074e5cc:     	ldr	x8, [x22, #0x8]
10074e5d0:     	ldr	x8, [x8, #0x30]
10074e5d4:     	mov	x0, x22
10074e5d8:     	mov	x22, x10
10074e5dc:     	blr	x8
10074e5e0:     	mov	x10, x22
10074e5e4:     	cbz	x10, 0x10074e608 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xf24>
10074e5e8:     	ldr	x8, [x10]
10074e5ec:     	subs	x8, x8, #0x1
10074e5f0:     	str	x8, [x10]
10074e5f4:     	b.ne	0x10074e608 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xf24>
10074e5f8:     	ldr	x8, [x10, #0x8]
10074e5fc:     	ldr	x8, [x8, #0x30]
10074e600:     	mov	x0, x10
10074e604:     	blr	x8
10074e608:     	ldr	q0, [sp, #0xd0]
10074e60c:     	stur	q0, [x29, #-0xc0]
10074e610:     	ldr	x8, [sp, #0xe0]
10074e614:     	stur	x8, [x29, #-0xb0]
10074e618:     	b	0x10074da14 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x330>
10074e61c:     	mov	w8, #0x10               ; =16
10074e620:     	str	w8, [x26, #0x28]
10074e624:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074e628:     	ldr	x2, [x8, #0x638]
10074e62c:     	mov	x0, x23
10074e630:     	ldr	x1, [sp, #0x80]
10074e634:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10074e638:     	cbz	x0, 0x10074e8b4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x11d0>
10074e63c:     	ldr	x8, [x0]
10074e640:     	subs	x8, x8, #0x1
10074e644:     	str	x8, [x0]
10074e648:     	b.ne	0x10074e564 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xe80>
10074e64c:     	ldr	x8, [x0, #0x8]
10074e650:     	ldr	x8, [x8, #0x30]
10074e654:     	blr	x8
10074e658:     	b	0x10074e564 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xe80>
10074e65c:     	str	xzr, [x23, #0x90]
10074e660:     	mov	x0, x23
10074e664:     	bl	0x100750dd8 <_SET_CURRENT_EXCEPTION_TYPE0>
10074e668:     	ldr	x8, [x23, #0x60]
10074e66c:     	ldr	x24, [sp, #0x90]
10074e670:     	stur	x8, [x29, #-0xc0]
10074e674:     	b	0x10074df98 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x8b4>
10074e678:     	sub	x1, x29, #0xc0
10074e67c:     	mov	x0, x23
10074e680:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10074e684:     	tbz	w0, #0x0, 0x10074ef38 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1854>
10074e688:     	mov	w21, #0x0               ; =0
10074e68c:     	ldur	x8, [x29, #-0xb0]
10074e690:     	cbz	x8, 0x10074e46c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xd88>
10074e694:     	ldr	x9, [x8, #0x18]
10074e698:     	cmp	x9, x26
10074e69c:     	b.ne	0x10074e46c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xd88>
10074e6a0:     	ldr	w8, [x8, #0x24]
10074e6a4:     	str	w8, [x26, #0x28]
10074e6a8:     	b	0x10074e46c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xd88>
10074e6ac:     	ldr	x0, [x23, #0x140]
10074e6b0:     	str	x24, [x23, #0x140]
10074e6b4:     	cbz	x0, 0x10074e6d4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xff0>
10074e6b8:     	ldr	x8, [x0]
10074e6bc:     	subs	x8, x8, #0x1
10074e6c0:     	str	x8, [x0]
10074e6c4:     	b.ne	0x10074e6d4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xff0>
10074e6c8:     	ldr	x8, [x0, #0x8]
10074e6cc:     	ldr	x8, [x8, #0x30]
10074e6d0:     	blr	x8
10074e6d4:     	ldr	x9, [sp, #0x88]
10074e6d8:     	ldr	x8, [x9]
10074e6dc:     	subs	x8, x8, #0x1
10074e6e0:     	str	x8, [x9]
10074e6e4:     	b.eq	0x10074e91c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1238>
10074e6e8:     	ldr	x9, [sp, #0x78]
10074e6ec:     	ldr	x8, [x9]
10074e6f0:     	subs	x8, x8, #0x1
10074e6f4:     	str	x8, [x9]
10074e6f8:     	b.eq	0x10074e940 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x125c>
10074e6fc:     	ldr	x9, [sp, #0x80]
10074e700:     	ldr	x8, [x9]
10074e704:     	subs	x8, x8, #0x1
10074e708:     	str	x8, [x9]
10074e70c:     	b.eq	0x10074e964 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1280>
10074e710:     	cbz	x20, 0x10074e978 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1294>
10074e714:     	adrp	x22, 0x102600000 <__MergedGlobals.136+0xa38>
10074e718:     	add	x22, x22, #0x628
10074e71c:     	ldr	x21, [x22, #0x18]
10074e720:     	mov	w0, #0x4                ; =4
10074e724:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10074e728:     	str	x0, [sp, #0x88]
10074e72c:     	mov	x1, x21
10074e730:     	mov	x2, x20
10074e734:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10074e738:     	ldr	x22, [x22]
10074e73c:     	mov	x0, x23
10074e740:     	mov	x1, x28
10074e744:     	bl	0x10256fa2c <_BUILTIN_LEN>
10074e748:     	cbz	x0, 0x10074e8dc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x11f8>
10074e74c:     	mov	x21, x0
10074e750:     	ldr	x0, [sp, #0x88]
10074e754:     	mov	x1, x22
10074e758:     	mov	x2, x21
10074e75c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10074e760:     	ldr	x8, [x21]
10074e764:     	subs	x8, x8, #0x1
10074e768:     	str	x8, [x21]
10074e76c:     	b.ne	0x10074e780 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x109c>
10074e770:     	ldr	x8, [x21, #0x8]
10074e774:     	ldr	x8, [x8, #0x30]
10074e778:     	mov	x0, x21
10074e77c:     	blr	x8
10074e780:     	adrp	x21, 0x102600000 <__MergedGlobals.136+0xa38>
10074e784:     	add	x21, x21, #0x650
10074e788:     	ldr	x1, [x21]
10074e78c:     	ldp	x0, x2, [sp, #0x88]
10074e790:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10074e794:     	ldr	x24, [x21, #0x8]
10074e798:     	mov	x0, x23
10074e79c:     	mov	x1, x19
10074e7a0:     	mov	x2, x24
10074e7a4:     	bl	0x100750188 <_LOOKUP_SUBSCRIPT>
10074e7a8:     	cbz	x0, 0x10074e8dc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x11f8>
10074e7ac:     	mov	x22, x0
10074e7b0:     	mov	x0, x23
10074e7b4:     	mov	x1, x22
10074e7b8:     	bl	0x10256fa2c <_BUILTIN_LEN>
10074e7bc:     	mov	x21, x0
10074e7c0:     	ldr	x8, [x22]
10074e7c4:     	subs	x8, x8, #0x1
10074e7c8:     	str	x8, [x22]
10074e7cc:     	b.ne	0x10074e7e0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x10fc>
10074e7d0:     	ldr	x8, [x22, #0x8]
10074e7d4:     	ldr	x8, [x8, #0x30]
10074e7d8:     	mov	x0, x22
10074e7dc:     	blr	x8
10074e7e0:     	cbz	x21, 0x10074e8dc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x11f8>
10074e7e4:     	ldr	x0, [sp, #0x88]
10074e7e8:     	mov	x1, x24
10074e7ec:     	mov	x2, x21
10074e7f0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10074e7f4:     	ldr	x8, [x21]
10074e7f8:     	subs	x8, x8, #0x1
10074e7fc:     	str	x8, [x21]
10074e800:     	b.eq	0x10074ecc0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x15dc>
10074e804:     	ldr	x0, [x23, #0x38]
10074e808:     	bl	0x10074cb90 <_popFrameStack>
10074e80c:     	ldr	x8, [x27]
10074e810:     	subs	x8, x8, #0x1
10074e814:     	str	x8, [x27]
10074e818:     	b.eq	0x10074ece8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1604>
10074e81c:     	ldr	x8, [x28]
10074e820:     	subs	x8, x8, #0x1
10074e824:     	str	x8, [x28]
10074e828:     	b.eq	0x10074ed08 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1624>
10074e82c:     	ldr	x8, [x20]
10074e830:     	subs	x8, x8, #0x1
10074e834:     	str	x8, [x20]
10074e838:     	b.eq	0x10074ed28 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1644>
10074e83c:     	ldr	x8, [x25]
10074e840:     	subs	x8, x8, #0x1
10074e844:     	str	x8, [x25]
10074e848:     	b.eq	0x10074ed48 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1664>
10074e84c:     	ldr	x9, [sp, #0xa0]
10074e850:     	ldr	x8, [x9]
10074e854:     	subs	x8, x8, #0x1
10074e858:     	str	x8, [x9]
10074e85c:     	b.eq	0x10074ed6c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1688>
10074e860:     	ldr	x9, [sp, #0xa8]
10074e864:     	ldr	x8, [x9]
10074e868:     	subs	x8, x8, #0x1
10074e86c:     	str	x8, [x9]
10074e870:     	b.eq	0x10074ed90 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x16ac>
10074e874:     	ldr	x9, [sp, #0x98]
10074e878:     	ldr	x8, [x9]
10074e87c:     	subs	x8, x8, #0x1
10074e880:     	str	x8, [x9]
10074e884:     	b.eq	0x10074edb4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x16d0>
10074e888:     	ldr	x9, [sp, #0x90]
10074e88c:     	ldr	x8, [x9]
10074e890:     	subs	x8, x8, #0x1
10074e894:     	str	x8, [x9]
10074e898:     	b.eq	0x10074edd8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x16f4>
10074e89c:     	ldr	x8, [x19]
10074e8a0:     	subs	x8, x8, #0x1
10074e8a4:     	str	x8, [x19]
10074e8a8:     	ldr	x0, [sp, #0x88]
10074e8ac:     	b.ne	0x10074dcc8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x5e4>
10074e8b0:     	b	0x10074dcb0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x5cc>
10074e8b4:     	ldr	q0, [x23, #0x60]
10074e8b8:     	stur	q0, [x29, #-0xc0]
10074e8bc:     	ldr	x8, [x23, #0x70]
10074e8c0:     	stur	x8, [x29, #-0xb0]
10074e8c4:     	stp	xzr, xzr, [x23, #0x68]
10074e8c8:     	stur	xzr, [x23, #0x60]
10074e8cc:     	add	x0, sp, #0xf0
10074e8d0:     	bl	0x100750c70 <_RELEASE_ERROR_OCCURRED_STATE>
10074e8d4:     	mov	w21, #0x10              ; =16
10074e8d8:     	b	0x10074e574 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xe90>
10074e8dc:     	ldp	x9, x8, [x23, #0x60]
10074e8e0:     	stp	x9, x8, [x29, #-0xc0]
10074e8e4:     	ldr	x9, [x23, #0x70]
10074e8e8:     	stur	x9, [x29, #-0xb0]
10074e8ec:     	stp	xzr, xzr, [x23, #0x68]
10074e8f0:     	stur	xzr, [x23, #0x60]
10074e8f4:     	ldr	x8, [sp, #0x88]
10074e8f8:     	ldr	x9, [x8]
10074e8fc:     	subs	x9, x9, #0x1
10074e900:     	str	x9, [x8]
10074e904:     	b.ne	0x10074e9cc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x12e8>
10074e908:     	ldr	x0, [sp, #0x88]
10074e90c:     	ldr	x8, [x0, #0x8]
10074e910:     	ldr	x8, [x8, #0x30]
10074e914:     	blr	x8
10074e918:     	b	0x10074e9cc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x12e8>
10074e91c:     	ldr	x0, [sp, #0x88]
10074e920:     	ldr	x8, [x0, #0x8]
10074e924:     	ldr	x8, [x8, #0x30]
10074e928:     	blr	x8
10074e92c:     	ldr	x9, [sp, #0x78]
10074e930:     	ldr	x8, [x9]
10074e934:     	subs	x8, x8, #0x1
10074e938:     	str	x8, [x9]
10074e93c:     	b.ne	0x10074e6fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1018>
10074e940:     	ldr	x0, [sp, #0x78]
10074e944:     	ldr	x8, [x0, #0x8]
10074e948:     	ldr	x8, [x8, #0x30]
10074e94c:     	blr	x8
10074e950:     	ldr	x9, [sp, #0x80]
10074e954:     	ldr	x8, [x9]
10074e958:     	subs	x8, x8, #0x1
10074e95c:     	str	x8, [x9]
10074e960:     	b.ne	0x10074e710 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x102c>
10074e964:     	ldr	x0, [sp, #0x80]
10074e968:     	ldr	x8, [x0, #0x8]
10074e96c:     	ldr	x8, [x8, #0x30]
10074e970:     	blr	x8
10074e974:     	cbnz	x20, 0x10074e714 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1030>
10074e978:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074e97c:     	ldr	x2, [x8, #0x648]
10074e980:     	sub	x1, x29, #0xc0
10074e984:     	mov	x0, x23
10074e988:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10074e98c:     	ldur	x8, [x29, #-0xc0]
10074e990:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10074e994:     	ldr	x9, [x9, #0x388]
10074e998:     	cmp	x8, x9
10074e99c:     	b.eq	0x10074e9bc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x12d8>
10074e9a0:     	cbz	x8, 0x10074e9bc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x12d8>
10074e9a4:     	sub	x8, x29, #0xc0
10074e9a8:     	sub	x1, x29, #0xc0
10074e9ac:     	orr	x2, x8, #0x8
10074e9b0:     	add	x3, x8, #0x10
10074e9b4:     	mov	x0, x23
10074e9b8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10074e9bc:     	ldur	x1, [x29, #-0xb8]
10074e9c0:     	ldr	x0, [x23, #0x140]
10074e9c4:     	bl	0x100750d08 <_CHAIN_EXCEPTION>
10074e9c8:     	mov	x20, #0x0               ; =0
10074e9cc:     	mov	w21, #0x18              ; =24
10074e9d0:     	ldr	x24, [sp, #0x90]
10074e9d4:     	b	0x10074da14 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x330>
10074e9d8:     	mov	x0, x21
10074e9dc:     	bl	0x102499a5c <_MAKE_ITERATOR>
10074e9e0:     	str	x0, [sp, #0x70]
10074e9e4:     	ldr	x8, [x21]
10074e9e8:     	subs	x8, x8, #0x1
10074e9ec:     	str	x8, [x21]
10074e9f0:     	b.ne	0x10074ea04 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1320>
10074e9f4:     	ldr	x8, [x21, #0x8]
10074e9f8:     	ldr	x8, [x8, #0x30]
10074e9fc:     	mov	x0, x21
10074ea00:     	blr	x8
10074ea04:     	ldr	x8, [sp, #0x70]
10074ea08:     	cbz	x8, 0x10074e2ec <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc08>
10074ea0c:     	mov	x0, x23
10074ea10:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10074ea14:     	str	x0, [sp, #0x48]
10074ea18:     	mov	x21, #0x0               ; =0
10074ea1c:     	mov	x20, #0x0               ; =0
10074ea20:     	str	xzr, [sp, #0x60]
10074ea24:     	ldr	x8, [sp, #0x70]
10074ea28:     	ldr	x8, [x8, #0x8]
10074ea2c:     	ldr	x8, [x8, #0xe0]
10074ea30:     	cbz	x8, 0x10074ef48 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1864>
10074ea34:     	ldr	x0, [sp, #0x70]
10074ea38:     	blr	x8
10074ea3c:     	str	x0, [sp, #0x50]
10074ea40:     	cbz	x0, 0x10074ef58 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1874>
10074ea44:     	cbz	x21, 0x10074ea68 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1384>
10074ea48:     	ldr	x8, [x21]
10074ea4c:     	subs	x8, x8, #0x1
10074ea50:     	str	x8, [x21]
10074ea54:     	b.ne	0x10074ea68 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1384>
10074ea58:     	ldr	x8, [x21, #0x8]
10074ea5c:     	ldr	x8, [x8, #0x30]
10074ea60:     	mov	x0, x21
10074ea64:     	blr	x8
10074ea68:     	ldr	x0, [sp, #0x50]
10074ea6c:     	bl	0x102499b5c <_MAKE_UNPACK_ITERATOR>
10074ea70:     	cbz	x0, 0x10074eeb4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x17d0>
10074ea74:     	mov	x21, x0
10074ea78:     	sub	x1, x29, #0xc0
10074ea7c:     	mov	x0, x23
10074ea80:     	mov	x2, x21
10074ea84:     	mov	w3, #0x0                ; =0
10074ea88:     	bl	0x10074d40c <_UNPACK_NEXT>
10074ea8c:     	str	x0, [sp, #0x58]
10074ea90:     	cbz	x0, 0x10074ee04 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1720>
10074ea94:     	sub	x1, x29, #0xc0
10074ea98:     	mov	x0, x23
10074ea9c:     	mov	x2, x21
10074eaa0:     	mov	w3, #0x1                ; =1
10074eaa4:     	bl	0x10074d40c <_UNPACK_NEXT>
10074eaa8:     	str	x0, [sp, #0x68]
10074eaac:     	cbz	x0, 0x10074ee04 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1720>
10074eab0:     	sub	x1, x29, #0xc0
10074eab4:     	mov	x0, x23
10074eab8:     	mov	x2, x21
10074eabc:     	bl	0x10074d474 <_UNPACK_ITERATOR_CHECK>
10074eac0:     	tbz	w0, #0x0, 0x10074ee08 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1724>
10074eac4:     	ldr	x8, [x21]
10074eac8:     	subs	x8, x8, #0x1
10074eacc:     	str	x8, [x21]
10074ead0:     	b.ne	0x10074eae4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1400>
10074ead4:     	ldr	x8, [x21, #0x8]
10074ead8:     	ldr	x8, [x8, #0x30]
10074eadc:     	mov	x0, x21
10074eae0:     	blr	x8
10074eae4:     	ldr	x9, [sp, #0x58]
10074eae8:     	ldr	x8, [x9]
10074eaec:     	add	x8, x8, #0x1
10074eaf0:     	str	x8, [x9]
10074eaf4:     	ldr	x8, [sp, #0x60]
10074eaf8:     	cbz	x8, 0x10074eb20 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x143c>
10074eafc:     	ldr	x9, [sp, #0x60]
10074eb00:     	ldr	x8, [x9]
10074eb04:     	subs	x8, x8, #0x1
10074eb08:     	str	x8, [x9]
10074eb0c:     	b.ne	0x10074eb20 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x143c>
10074eb10:     	ldr	x0, [sp, #0x60]
10074eb14:     	ldr	x8, [x0, #0x8]
10074eb18:     	ldr	x8, [x8, #0x30]
10074eb1c:     	blr	x8
10074eb20:     	ldr	x9, [sp, #0x58]
10074eb24:     	ldr	x8, [x9]
10074eb28:     	subs	x8, x8, #0x1
10074eb2c:     	str	x8, [x9]
10074eb30:     	b.ne	0x10074eb44 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1460>
10074eb34:     	ldr	x0, [sp, #0x58]
10074eb38:     	ldr	x8, [x0, #0x8]
10074eb3c:     	ldr	x8, [x8, #0x30]
10074eb40:     	blr	x8
10074eb44:     	ldr	x9, [sp, #0x68]
10074eb48:     	ldr	x8, [x9]
10074eb4c:     	add	x8, x8, #0x1
10074eb50:     	str	x8, [x9]
10074eb54:     	cbz	x20, 0x10074eb78 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1494>
10074eb58:     	ldr	x8, [x20]
10074eb5c:     	subs	x8, x8, #0x1
10074eb60:     	str	x8, [x20]
10074eb64:     	b.ne	0x10074eb78 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1494>
10074eb68:     	ldr	x8, [x20, #0x8]
10074eb6c:     	ldr	x8, [x8, #0x30]
10074eb70:     	mov	x0, x20
10074eb74:     	blr	x8
10074eb78:     	ldr	x9, [sp, #0x68]
10074eb7c:     	ldr	x8, [x9]
10074eb80:     	subs	x8, x8, #0x1
10074eb84:     	str	x8, [x9]
10074eb88:     	b.ne	0x10074eb9c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x14b8>
10074eb8c:     	ldr	x0, [sp, #0x68]
10074eb90:     	ldr	x8, [x0, #0x8]
10074eb94:     	ldr	x8, [x8, #0x30]
10074eb98:     	blr	x8
10074eb9c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074eba0:     	ldr	x2, [x8, #0x5b8]
10074eba4:     	mov	x0, x23
10074eba8:     	ldr	x1, [sp, #0x68]
10074ebac:     	bl	0x100750188 <_LOOKUP_SUBSCRIPT>
10074ebb0:     	cbz	x0, 0x10074ec98 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x15b4>
10074ebb4:     	mov	x21, x0
10074ebb8:     	bl	0x10075048c <_module_var_accessor_backend$services$canvas_collaboration$snapshots$time>
10074ebbc:     	cbz	x0, 0x10074f5a8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1ec4>
10074ebc0:     	mov	x1, x0
10074ebc4:     	mov	w8, #0x11               ; =17
10074ebc8:     	str	w8, [x26, #0x28]
10074ebcc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074ebd0:     	ldr	x2, [x8, #0x5c8]
10074ebd4:     	mov	x0, x23
10074ebd8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10074ebdc:     	cbz	x0, 0x10074eeec <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1808>
10074ebe0:     	mov	x20, x0
10074ebe4:     	mov	x0, x21
10074ebe8:     	mov	x1, x20
10074ebec:     	bl	0x102587508 <_RICH_COMPARE_GT_NBOOL_OBJECT_OBJECT>
10074ebf0:     	str	w0, [sp, #0x60]
10074ebf4:     	ldr	x8, [x21]
10074ebf8:     	subs	x8, x8, #0x1
10074ebfc:     	str	x8, [x21]
10074ec00:     	b.eq	0x10074ec30 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x154c>
10074ec04:     	ldr	x8, [x20]
10074ec08:     	subs	x8, x8, #0x1
10074ec0c:     	str	x8, [x20]
10074ec10:     	b.eq	0x10074ec50 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x156c>
10074ec14:     	ldr	w8, [sp, #0x60]
10074ec18:     	cmp	w8, #0x1
10074ec1c:     	b.eq	0x10074ec6c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1588>
10074ec20:     	ldr	w8, [sp, #0x60]
10074ec24:     	cmn	w8, #0x1
10074ec28:     	b.ne	0x10074ec80 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x159c>
10074ec2c:     	b	0x10074ec98 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x15b4>
10074ec30:     	ldr	x8, [x21, #0x8]
10074ec34:     	ldr	x8, [x8, #0x30]
10074ec38:     	mov	x0, x21
10074ec3c:     	blr	x8
10074ec40:     	ldr	x8, [x20]
10074ec44:     	subs	x8, x8, #0x1
10074ec48:     	str	x8, [x20]
10074ec4c:     	b.ne	0x10074ec14 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1530>
10074ec50:     	ldr	x8, [x20, #0x8]
10074ec54:     	ldr	x8, [x8, #0x30]
10074ec58:     	mov	x0, x20
10074ec5c:     	blr	x8
10074ec60:     	ldr	w8, [sp, #0x60]
10074ec64:     	cmp	w8, #0x1
10074ec68:     	b.ne	0x10074ec20 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x153c>
10074ec6c:     	ldr	x0, [sp, #0x48]
10074ec70:     	ldr	x1, [sp, #0x58]
10074ec74:     	ldr	x2, [sp, #0x68]
10074ec78:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10074ec7c:     	cbnz	w0, 0x10074ec98 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x15b4>
10074ec80:     	mov	x0, x23
10074ec84:     	bl	0x1007503f0 <_CONSIDER_THREADING>
10074ec88:     	ldp	x21, x8, [sp, #0x50]
10074ec8c:     	ldr	x20, [sp, #0x68]
10074ec90:     	str	x8, [sp, #0x60]
10074ec94:     	tbnz	w0, #0x0, 0x10074ea24 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1340>
10074ec98:     	ldr	q0, [x23, #0x60]
10074ec9c:     	stur	q0, [x29, #-0xc0]
10074eca0:     	ldr	x8, [x23, #0x70]
10074eca4:     	stur	x8, [x29, #-0xb0]
10074eca8:     	stp	xzr, xzr, [x23, #0x68]
10074ecac:     	stur	xzr, [x23, #0x60]
10074ecb0:     	ldr	x20, [sp, #0x68]
10074ecb4:     	ldr	x8, [sp, #0x58]
10074ecb8:     	str	x8, [sp, #0x60]
10074ecbc:     	b	0x10074efc0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x18dc>
10074ecc0:     	ldr	x8, [x21, #0x8]
10074ecc4:     	ldr	x8, [x8, #0x30]
10074ecc8:     	mov	x0, x21
10074eccc:     	blr	x8
10074ecd0:     	ldr	x0, [x23, #0x38]
10074ecd4:     	bl	0x10074cb90 <_popFrameStack>
10074ecd8:     	ldr	x8, [x27]
10074ecdc:     	subs	x8, x8, #0x1
10074ece0:     	str	x8, [x27]
10074ece4:     	b.ne	0x10074e81c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1138>
10074ece8:     	ldr	x8, [x27, #0x8]
10074ecec:     	ldr	x8, [x8, #0x30]
10074ecf0:     	mov	x0, x27
10074ecf4:     	blr	x8
10074ecf8:     	ldr	x8, [x28]
10074ecfc:     	subs	x8, x8, #0x1
10074ed00:     	str	x8, [x28]
10074ed04:     	b.ne	0x10074e82c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1148>
10074ed08:     	ldr	x8, [x28, #0x8]
10074ed0c:     	ldr	x8, [x8, #0x30]
10074ed10:     	mov	x0, x28
10074ed14:     	blr	x8
10074ed18:     	ldr	x8, [x20]
10074ed1c:     	subs	x8, x8, #0x1
10074ed20:     	str	x8, [x20]
10074ed24:     	b.ne	0x10074e83c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1158>
10074ed28:     	ldr	x8, [x20, #0x8]
10074ed2c:     	ldr	x8, [x8, #0x30]
10074ed30:     	mov	x0, x20
10074ed34:     	blr	x8
10074ed38:     	ldr	x8, [x25]
10074ed3c:     	subs	x8, x8, #0x1
10074ed40:     	str	x8, [x25]
10074ed44:     	b.ne	0x10074e84c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1168>
10074ed48:     	ldr	x8, [x25, #0x8]
10074ed4c:     	ldr	x8, [x8, #0x30]
10074ed50:     	mov	x0, x25
10074ed54:     	blr	x8
10074ed58:     	ldr	x9, [sp, #0xa0]
10074ed5c:     	ldr	x8, [x9]
10074ed60:     	subs	x8, x8, #0x1
10074ed64:     	str	x8, [x9]
10074ed68:     	b.ne	0x10074e860 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x117c>
10074ed6c:     	ldr	x0, [sp, #0xa0]
10074ed70:     	ldr	x8, [x0, #0x8]
10074ed74:     	ldr	x8, [x8, #0x30]
10074ed78:     	blr	x8
10074ed7c:     	ldr	x9, [sp, #0xa8]
10074ed80:     	ldr	x8, [x9]
10074ed84:     	subs	x8, x8, #0x1
10074ed88:     	str	x8, [x9]
10074ed8c:     	b.ne	0x10074e874 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1190>
10074ed90:     	ldr	x0, [sp, #0xa8]
10074ed94:     	ldr	x8, [x0, #0x8]
10074ed98:     	ldr	x8, [x8, #0x30]
10074ed9c:     	blr	x8
10074eda0:     	ldr	x9, [sp, #0x98]
10074eda4:     	ldr	x8, [x9]
10074eda8:     	subs	x8, x8, #0x1
10074edac:     	str	x8, [x9]
10074edb0:     	b.ne	0x10074e888 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x11a4>
10074edb4:     	ldr	x0, [sp, #0x98]
10074edb8:     	ldr	x8, [x0, #0x8]
10074edbc:     	ldr	x8, [x8, #0x30]
10074edc0:     	blr	x8
10074edc4:     	ldr	x9, [sp, #0x90]
10074edc8:     	ldr	x8, [x9]
10074edcc:     	subs	x8, x8, #0x1
10074edd0:     	str	x8, [x9]
10074edd4:     	b.ne	0x10074e89c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x11b8>
10074edd8:     	ldr	x0, [sp, #0x90]
10074eddc:     	ldr	x8, [x0, #0x8]
10074ede0:     	ldr	x8, [x8, #0x30]
10074ede4:     	blr	x8
10074ede8:     	ldr	x8, [x19]
10074edec:     	subs	x8, x8, #0x1
10074edf0:     	str	x8, [x19]
10074edf4:     	ldr	x0, [sp, #0x88]
10074edf8:     	b.ne	0x10074dcc8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x5e4>
10074edfc:     	b	0x10074dcb0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x5cc>
10074ee00:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10074ee04:     	str	xzr, [sp, #0x68]
10074ee08:     	ldur	q0, [x29, #-0xc0]
10074ee0c:     	stur	q0, [x29, #-0xa0]
10074ee10:     	ldur	x8, [x29, #-0xb0]
10074ee14:     	stur	x8, [x29, #-0x90]
10074ee18:     	stp	xzr, xzr, [x29, #-0xb8]
10074ee1c:     	stur	xzr, [x29, #-0xc0]
10074ee20:     	ldr	x8, [x21]
10074ee24:     	subs	x8, x8, #0x1
10074ee28:     	str	x8, [x21]
10074ee2c:     	b.ne	0x10074ee40 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x175c>
10074ee30:     	ldr	x8, [x21, #0x8]
10074ee34:     	ldr	x8, [x8, #0x30]
10074ee38:     	mov	x0, x21
10074ee3c:     	blr	x8
10074ee40:     	ldur	q0, [x29, #-0xa0]
10074ee44:     	stur	q0, [x29, #-0xe0]
10074ee48:     	ldur	x8, [x29, #-0x90]
10074ee4c:     	stur	x8, [x29, #-0xd0]
10074ee50:     	stp	xzr, xzr, [x29, #-0xb8]
10074ee54:     	stur	xzr, [x29, #-0xc0]
10074ee58:     	ldr	x8, [sp, #0x58]
10074ee5c:     	cbz	x8, 0x10074ee84 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x17a0>
10074ee60:     	ldr	x9, [sp, #0x58]
10074ee64:     	ldr	x8, [x9]
10074ee68:     	subs	x8, x8, #0x1
10074ee6c:     	str	x8, [x9]
10074ee70:     	b.ne	0x10074ee84 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x17a0>
10074ee74:     	ldr	x0, [sp, #0x58]
10074ee78:     	ldr	x8, [x0, #0x8]
10074ee7c:     	ldr	x8, [x8, #0x30]
10074ee80:     	blr	x8
10074ee84:     	ldr	x8, [sp, #0x68]
10074ee88:     	cbz	x8, 0x10074eed8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x17f4>
10074ee8c:     	ldr	x9, [sp, #0x68]
10074ee90:     	ldr	x8, [x9]
10074ee94:     	subs	x8, x8, #0x1
10074ee98:     	str	x8, [x9]
10074ee9c:     	b.ne	0x10074eed8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x17f4>
10074eea0:     	ldr	x0, [sp, #0x68]
10074eea4:     	ldr	x8, [x0, #0x8]
10074eea8:     	ldr	x8, [x8, #0x30]
10074eeac:     	blr	x8
10074eeb0:     	b	0x10074eed8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x17f4>
10074eeb4:     	ldr	q0, [x23, #0x60]
10074eeb8:     	stur	q0, [x29, #-0xc0]
10074eebc:     	ldr	x8, [x23, #0x70]
10074eec0:     	stur	x8, [x29, #-0xb0]
10074eec4:     	stp	xzr, xzr, [x23, #0x68]
10074eec8:     	stur	xzr, [x23, #0x60]
10074eecc:     	stur	x8, [x29, #-0xd0]
10074eed0:     	ldur	q0, [x29, #-0xc0]
10074eed4:     	stur	q0, [x29, #-0xe0]
10074eed8:     	ldur	q0, [x29, #-0xe0]
10074eedc:     	stur	q0, [x29, #-0xc0]
10074eee0:     	ldur	x8, [x29, #-0xd0]
10074eee4:     	stur	x8, [x29, #-0xb0]
10074eee8:     	b	0x10074efc0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x18dc>
10074eeec:     	ldr	q0, [x23, #0x60]
10074eef0:     	stur	q0, [x29, #-0xc0]
10074eef4:     	ldr	x8, [x23, #0x70]
10074eef8:     	stur	x8, [x29, #-0xb0]
10074eefc:     	stp	xzr, xzr, [x23, #0x68]
10074ef00:     	stur	xzr, [x23, #0x60]
10074ef04:     	ldr	x8, [x21]
10074ef08:     	subs	x8, x8, #0x1
10074ef0c:     	str	x8, [x21]
10074ef10:     	b.ne	0x10074ecb0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x15cc>
10074ef14:     	ldr	x8, [x21, #0x8]
10074ef18:     	ldr	x8, [x8, #0x30]
10074ef1c:     	mov	x0, x21
10074ef20:     	blr	x8
10074ef24:     	b	0x10074ecb0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x15cc>
10074ef28:     	mov	w21, #0x10              ; =16
10074ef2c:     	ldur	x8, [x29, #-0xb0]
10074ef30:     	cbnz	x8, 0x10074e4f4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xe10>
10074ef34:     	b	0x10074e508 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xe24>
10074ef38:     	mov	w21, #0x10              ; =16
10074ef3c:     	ldur	x8, [x29, #-0xb0]
10074ef40:     	cbnz	x8, 0x10074e694 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xfb0>
10074ef44:     	b	0x10074e46c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xd88>
10074ef48:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10074ef4c:     	add	x0, x0, #0x9c7
10074ef50:     	ldr	x1, [sp, #0x70]
10074ef54:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10074ef58:     	mov	x0, x23
10074ef5c:     	bl	0x100750070 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10074ef60:     	tbz	w0, #0x0, 0x10074efa4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x18c0>
10074ef64:     	ldr	x9, [sp, #0x48]
10074ef68:     	ldr	x8, [x9]
10074ef6c:     	add	x8, x8, #0x1
10074ef70:     	str	x8, [x9]
10074ef74:     	ldr	x9, [sp, #0x70]
10074ef78:     	ldr	x8, [x9]
10074ef7c:     	subs	x8, x8, #0x1
10074ef80:     	str	x8, [x9]
10074ef84:     	b.eq	0x10074f0d8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x19f4>
10074ef88:     	ldr	x9, [sp, #0x48]
10074ef8c:     	ldr	x8, [x9]
10074ef90:     	subs	x8, x8, #0x1
10074ef94:     	str	x8, [x9]
10074ef98:     	b.eq	0x10074f0fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1a18>
10074ef9c:     	cbnz	x21, 0x10074f110 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1a2c>
10074efa0:     	b	0x10074f130 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1a4c>
10074efa4:     	ldr	q0, [x23, #0x60]
10074efa8:     	stur	q0, [x29, #-0xc0]
10074efac:     	ldr	x8, [x23, #0x70]
10074efb0:     	stur	x8, [x29, #-0xb0]
10074efb4:     	stp	xzr, xzr, [x23, #0x68]
10074efb8:     	stur	xzr, [x23, #0x60]
10074efbc:     	str	x21, [sp, #0x50]
10074efc0:     	ldur	q0, [x29, #-0xc0]
10074efc4:     	stur	q0, [x29, #-0x100]
10074efc8:     	ldur	x8, [x29, #-0xb0]
10074efcc:     	stur	x8, [x29, #-0xf0]
10074efd0:     	stp	xzr, xzr, [x29, #-0xb8]
10074efd4:     	stur	xzr, [x29, #-0xc0]
10074efd8:     	ldr	x9, [sp, #0x70]
10074efdc:     	ldr	x8, [x9]
10074efe0:     	subs	x8, x8, #0x1
10074efe4:     	str	x8, [x9]
10074efe8:     	b.eq	0x10074f00c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1928>
10074efec:     	ldr	x9, [sp, #0x48]
10074eff0:     	ldr	x8, [x9]
10074eff4:     	subs	x8, x8, #0x1
10074eff8:     	str	x8, [x9]
10074effc:     	b.eq	0x10074f030 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x194c>
10074f000:     	ldr	x8, [sp, #0x50]
10074f004:     	cbnz	x8, 0x10074f048 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1964>
10074f008:     	b	0x10074f06c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1988>
10074f00c:     	ldr	x0, [sp, #0x70]
10074f010:     	ldr	x8, [x0, #0x8]
10074f014:     	ldr	x8, [x8, #0x30]
10074f018:     	blr	x8
10074f01c:     	ldr	x9, [sp, #0x48]
10074f020:     	ldr	x8, [x9]
10074f024:     	subs	x8, x8, #0x1
10074f028:     	str	x8, [x9]
10074f02c:     	b.ne	0x10074f000 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x191c>
10074f030:     	ldr	x0, [sp, #0x48]
10074f034:     	ldr	x8, [x0, #0x8]
10074f038:     	ldr	x8, [x8, #0x30]
10074f03c:     	blr	x8
10074f040:     	ldr	x8, [sp, #0x50]
10074f044:     	cbz	x8, 0x10074f06c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1988>
10074f048:     	ldr	x9, [sp, #0x50]
10074f04c:     	ldr	x8, [x9]
10074f050:     	subs	x8, x8, #0x1
10074f054:     	str	x8, [x9]
10074f058:     	b.ne	0x10074f06c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1988>
10074f05c:     	ldr	x0, [sp, #0x50]
10074f060:     	ldr	x8, [x0, #0x8]
10074f064:     	ldr	x8, [x8, #0x30]
10074f068:     	blr	x8
10074f06c:     	ldur	q0, [x29, #-0x100]
10074f070:     	str	q0, [sp, #0x130]
10074f074:     	ldur	x8, [x29, #-0xf0]
10074f078:     	str	x8, [sp, #0x140]
10074f07c:     	stp	xzr, xzr, [x29, #-0xb8]
10074f080:     	stur	xzr, [x29, #-0xc0]
10074f084:     	ldr	x8, [sp, #0x60]
10074f088:     	cbz	x8, 0x10074f0b0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x19cc>
10074f08c:     	ldr	x9, [sp, #0x60]
10074f090:     	ldr	x8, [x9]
10074f094:     	subs	x8, x8, #0x1
10074f098:     	str	x8, [x9]
10074f09c:     	b.ne	0x10074f0b0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x19cc>
10074f0a0:     	ldr	x0, [sp, #0x60]
10074f0a4:     	ldr	x8, [x0, #0x8]
10074f0a8:     	ldr	x8, [x8, #0x30]
10074f0ac:     	blr	x8
10074f0b0:     	cbz	x20, 0x10074e310 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc2c>
10074f0b4:     	ldr	x8, [x20]
10074f0b8:     	subs	x8, x8, #0x1
10074f0bc:     	str	x8, [x20]
10074f0c0:     	b.ne	0x10074e310 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc2c>
10074f0c4:     	ldr	x8, [x20, #0x8]
10074f0c8:     	ldr	x8, [x8, #0x30]
10074f0cc:     	mov	x0, x20
10074f0d0:     	blr	x8
10074f0d4:     	b	0x10074e310 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc2c>
10074f0d8:     	ldr	x0, [sp, #0x70]
10074f0dc:     	ldr	x8, [x0, #0x8]
10074f0e0:     	ldr	x8, [x8, #0x30]
10074f0e4:     	blr	x8
10074f0e8:     	ldr	x9, [sp, #0x48]
10074f0ec:     	ldr	x8, [x9]
10074f0f0:     	subs	x8, x8, #0x1
10074f0f4:     	str	x8, [x9]
10074f0f8:     	b.ne	0x10074ef9c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x18b8>
10074f0fc:     	ldr	x0, [sp, #0x48]
10074f100:     	ldr	x8, [x0, #0x8]
10074f104:     	ldr	x8, [x8, #0x30]
10074f108:     	blr	x8
10074f10c:     	cbz	x21, 0x10074f130 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1a4c>
10074f110:     	ldr	x8, [x21]
10074f114:     	subs	x8, x8, #0x1
10074f118:     	str	x8, [x21]
10074f11c:     	b.ne	0x10074f130 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1a4c>
10074f120:     	ldr	x8, [x21, #0x8]
10074f124:     	ldr	x8, [x8, #0x30]
10074f128:     	mov	x0, x21
10074f12c:     	blr	x8
10074f130:     	ldr	x8, [sp, #0x60]
10074f134:     	cbz	x8, 0x10074f15c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1a78>
10074f138:     	ldr	x9, [sp, #0x60]
10074f13c:     	ldr	x8, [x9]
10074f140:     	subs	x8, x8, #0x1
10074f144:     	str	x8, [x9]
10074f148:     	b.ne	0x10074f15c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1a78>
10074f14c:     	ldr	x0, [sp, #0x60]
10074f150:     	ldr	x8, [x0, #0x8]
10074f154:     	ldr	x8, [x8, #0x30]
10074f158:     	blr	x8
10074f15c:     	cbz	x20, 0x10074f180 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1a9c>
10074f160:     	ldr	x8, [x20]
10074f164:     	subs	x8, x8, #0x1
10074f168:     	str	x8, [x20]
10074f16c:     	b.ne	0x10074f180 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1a9c>
10074f170:     	ldr	x8, [x20, #0x8]
10074f174:     	ldr	x8, [x8, #0x30]
10074f178:     	mov	x0, x20
10074f17c:     	blr	x8
10074f180:     	ldr	x2, [x24, #0x578]
10074f184:     	mov	x0, x23
10074f188:     	mov	x1, x25
10074f18c:     	ldr	x21, [sp, #0x48]
10074f190:     	mov	x3, x21
10074f194:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10074f198:     	mov	x20, x0
10074f19c:     	ldr	x8, [x21]
10074f1a0:     	subs	x8, x8, #0x1
10074f1a4:     	str	x8, [x21]
10074f1a8:     	b.ne	0x10074f1bc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1ad8>
10074f1ac:     	ldr	x0, [sp, #0x48]
10074f1b0:     	ldr	x8, [x0, #0x8]
10074f1b4:     	ldr	x8, [x8, #0x30]
10074f1b8:     	blr	x8
10074f1bc:     	tbz	w20, #0x0, 0x10074f28c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1ba8>
10074f1c0:     	ldr	x2, [x24, #0x578]
10074f1c4:     	mov	x0, x23
10074f1c8:     	mov	x1, x25
10074f1cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10074f1d0:     	cbz	x0, 0x10074f24c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1b68>
10074f1d4:     	mov	x21, x0
10074f1d8:     	ldr	x2, [x22, #0x5b0]
10074f1dc:     	mov	x0, x23
10074f1e0:     	mov	x1, x21
10074f1e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10074f1e8:     	mov	x20, x0
10074f1ec:     	ldr	x8, [x21]
10074f1f0:     	subs	x8, x8, #0x1
10074f1f4:     	str	x8, [x21]
10074f1f8:     	b.ne	0x10074f20c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1b28>
10074f1fc:     	ldr	x8, [x21, #0x8]
10074f200:     	ldr	x8, [x8, #0x30]
10074f204:     	mov	x0, x21
10074f208:     	blr	x8
10074f20c:     	cbz	x20, 0x10074f24c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1b68>
10074f210:     	mov	w8, #0x13               ; =19
10074f214:     	str	w8, [x26, #0x28]
10074f218:     	mov	x0, x23
10074f21c:     	mov	x1, x20
10074f220:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10074f224:     	mov	x21, x0
10074f228:     	ldr	x8, [x20]
10074f22c:     	subs	x8, x8, #0x1
10074f230:     	str	x8, [x20]
10074f234:     	b.ne	0x10074f248 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1b64>
10074f238:     	ldr	x8, [x20, #0x8]
10074f23c:     	ldr	x8, [x8, #0x30]
10074f240:     	mov	x0, x20
10074f244:     	blr	x8
10074f248:     	cbnz	x21, 0x10074f2ac <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1bc8>
10074f24c:     	ldp	x9, x8, [x23, #0x60]
10074f250:     	stp	x9, x8, [x29, #-0xc0]
10074f254:     	ldr	x9, [x23, #0x70]
10074f258:     	stur	x9, [x29, #-0xb0]
10074f25c:     	stp	xzr, xzr, [x23, #0x68]
10074f260:     	stur	xzr, [x23, #0x60]
10074f264:     	str	x9, [sp, #0x140]
10074f268:     	ldur	q0, [x29, #-0xc0]
10074f26c:     	str	q0, [sp, #0x130]
10074f270:     	mov	x20, #0x0               ; =0
10074f274:     	ldr	q0, [sp, #0x130]
10074f278:     	stur	q0, [x29, #-0xc0]
10074f27c:     	ldr	x8, [sp, #0x140]
10074f280:     	stur	x8, [x29, #-0xb0]
10074f284:     	mov	w1, #0x13               ; =19
10074f288:     	b	0x10074e328 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc44>
10074f28c:     	mov	x20, #0x0               ; =0
10074f290:     	ldr	q0, [x23, #0x60]
10074f294:     	stur	q0, [x29, #-0xc0]
10074f298:     	ldr	x8, [x23, #0x70]
10074f29c:     	stur	x8, [x29, #-0xb0]
10074f2a0:     	stp	xzr, xzr, [x23, #0x68]
10074f2a4:     	stur	xzr, [x23, #0x60]
10074f2a8:     	b	0x10074e324 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc40>
10074f2ac:     	mov	x0, x21
10074f2b0:     	bl	0x102499a5c <_MAKE_ITERATOR>
10074f2b4:     	str	x0, [sp, #0x70]
10074f2b8:     	ldr	x8, [x21]
10074f2bc:     	subs	x8, x8, #0x1
10074f2c0:     	str	x8, [x21]
10074f2c4:     	b.ne	0x10074f2d8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1bf4>
10074f2c8:     	ldr	x8, [x21, #0x8]
10074f2cc:     	ldr	x8, [x8, #0x30]
10074f2d0:     	mov	x0, x21
10074f2d4:     	blr	x8
10074f2d8:     	ldr	x8, [sp, #0x70]
10074f2dc:     	cbz	x8, 0x10074f24c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1b68>
10074f2e0:     	mov	x0, x23
10074f2e4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10074f2e8:     	str	x0, [sp, #0x50]
10074f2ec:     	mov	x21, #0x0               ; =0
10074f2f0:     	mov	x20, #0x0               ; =0
10074f2f4:     	str	xzr, [sp, #0x68]
10074f2f8:     	ldr	x8, [sp, #0x70]
10074f2fc:     	ldr	x8, [x8, #0x8]
10074f300:     	ldr	x8, [x8, #0xe0]
10074f304:     	cbz	x8, 0x10074f6b0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1fcc>
10074f308:     	ldr	x0, [sp, #0x70]
10074f30c:     	blr	x8
10074f310:     	str	x0, [sp, #0x58]
10074f314:     	cbz	x0, 0x10074f6c0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1fdc>
10074f318:     	cbz	x21, 0x10074f33c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1c58>
10074f31c:     	ldr	x8, [x21]
10074f320:     	subs	x8, x8, #0x1
10074f324:     	str	x8, [x21]
10074f328:     	b.ne	0x10074f33c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1c58>
10074f32c:     	ldr	x8, [x21, #0x8]
10074f330:     	ldr	x8, [x8, #0x30]
10074f334:     	mov	x0, x21
10074f338:     	blr	x8
10074f33c:     	ldr	x0, [sp, #0x58]
10074f340:     	bl	0x102499b5c <_MAKE_UNPACK_ITERATOR>
10074f344:     	cbz	x0, 0x10074f5d0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1eec>
10074f348:     	mov	x21, x0
10074f34c:     	sub	x1, x29, #0xc0
10074f350:     	mov	x0, x23
10074f354:     	mov	x2, x21
10074f358:     	mov	w3, #0x0                ; =0
10074f35c:     	bl	0x10074d40c <_UNPACK_NEXT>
10074f360:     	str	x0, [sp, #0x60]
10074f364:     	cbz	x0, 0x10074f5f8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1f14>
10074f368:     	sub	x1, x29, #0xc0
10074f36c:     	mov	x0, x23
10074f370:     	mov	x2, x21
10074f374:     	mov	w3, #0x1                ; =1
10074f378:     	bl	0x10074d40c <_UNPACK_NEXT>
10074f37c:     	mov	x22, x0
10074f380:     	cbz	x0, 0x10074f5fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1f18>
10074f384:     	sub	x1, x29, #0xc0
10074f388:     	mov	x0, x23
10074f38c:     	mov	x2, x21
10074f390:     	bl	0x10074d474 <_UNPACK_ITERATOR_CHECK>
10074f394:     	tbz	w0, #0x0, 0x10074f5fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1f18>
10074f398:     	ldr	x8, [x21]
10074f39c:     	subs	x8, x8, #0x1
10074f3a0:     	str	x8, [x21]
10074f3a4:     	b.ne	0x10074f3b8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1cd4>
10074f3a8:     	ldr	x8, [x21, #0x8]
10074f3ac:     	ldr	x8, [x8, #0x30]
10074f3b0:     	mov	x0, x21
10074f3b4:     	blr	x8
10074f3b8:     	ldr	x9, [sp, #0x60]
10074f3bc:     	ldr	x8, [x9]
10074f3c0:     	add	x8, x8, #0x1
10074f3c4:     	str	x8, [x9]
10074f3c8:     	ldr	x8, [sp, #0x68]
10074f3cc:     	cbz	x8, 0x10074f3f4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1d10>
10074f3d0:     	ldr	x9, [sp, #0x68]
10074f3d4:     	ldr	x8, [x9]
10074f3d8:     	subs	x8, x8, #0x1
10074f3dc:     	str	x8, [x9]
10074f3e0:     	b.ne	0x10074f3f4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1d10>
10074f3e4:     	ldr	x0, [sp, #0x68]
10074f3e8:     	ldr	x8, [x0, #0x8]
10074f3ec:     	ldr	x8, [x8, #0x30]
10074f3f0:     	blr	x8
10074f3f4:     	ldr	x9, [sp, #0x60]
10074f3f8:     	ldr	x8, [x9]
10074f3fc:     	subs	x8, x8, #0x1
10074f400:     	str	x8, [x9]
10074f404:     	b.ne	0x10074f418 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1d34>
10074f408:     	ldr	x0, [sp, #0x60]
10074f40c:     	ldr	x8, [x0, #0x8]
10074f410:     	ldr	x8, [x8, #0x30]
10074f414:     	blr	x8
10074f418:     	ldr	x8, [x22]
10074f41c:     	add	x8, x8, #0x1
10074f420:     	str	x8, [x22]
10074f424:     	cbz	x20, 0x10074f448 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1d64>
10074f428:     	ldr	x8, [x20]
10074f42c:     	subs	x8, x8, #0x1
10074f430:     	str	x8, [x20]
10074f434:     	b.ne	0x10074f448 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1d64>
10074f438:     	ldr	x8, [x20, #0x8]
10074f43c:     	ldr	x8, [x8, #0x30]
10074f440:     	mov	x0, x20
10074f444:     	blr	x8
10074f448:     	ldr	x8, [x22]
10074f44c:     	subs	x8, x8, #0x1
10074f450:     	str	x8, [x22]
10074f454:     	b.ne	0x10074f468 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1d84>
10074f458:     	mov	x0, x22
10074f45c:     	ldr	x8, [x22, #0x8]
10074f460:     	ldr	x8, [x8, #0x30]
10074f464:     	blr	x8
10074f468:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074f46c:     	ldr	x2, [x8, #0x5d0]
10074f470:     	mov	x0, x23
10074f474:     	mov	x1, x22
10074f478:     	bl	0x100750188 <_LOOKUP_SUBSCRIPT>
10074f47c:     	cbz	x0, 0x10074f580 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1e9c>
10074f480:     	mov	x20, x0
10074f484:     	mov	x0, x23
10074f488:     	mov	w1, #0x3                ; =3
10074f48c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10074f490:     	mov	x21, x0
10074f494:     	ldp	x10, x9, [sp, #0xa0]
10074f498:     	ldr	x8, [x10]
10074f49c:     	add	x8, x8, #0x1
10074f4a0:     	str	x8, [x10]
10074f4a4:     	str	x10, [x0, #0x18]
10074f4a8:     	ldr	x8, [x9]
10074f4ac:     	add	x8, x8, #0x1
10074f4b0:     	str	x8, [x9]
10074f4b4:     	str	x9, [x0, #0x20]
10074f4b8:     	ldr	x9, [sp, #0x98]
10074f4bc:     	ldr	x8, [x9]
10074f4c0:     	add	x8, x8, #0x1
10074f4c4:     	str	x8, [x9]
10074f4c8:     	str	x9, [x0, #0x28]
10074f4cc:     	mov	x0, x20
10074f4d0:     	mov	x1, x21
10074f4d4:     	bl	0x10258a9e0 <_RICH_COMPARE_NE_NBOOL_OBJECT_TUPLE>
10074f4d8:     	str	w0, [sp, #0x68]
10074f4dc:     	ldr	x8, [x20]
10074f4e0:     	subs	x8, x8, #0x1
10074f4e4:     	str	x8, [x20]
10074f4e8:     	b.eq	0x10074f518 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1e34>
10074f4ec:     	ldr	x8, [x21]
10074f4f0:     	subs	x8, x8, #0x1
10074f4f4:     	str	x8, [x21]
10074f4f8:     	b.eq	0x10074f538 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1e54>
10074f4fc:     	ldr	w8, [sp, #0x68]
10074f500:     	cmp	w8, #0x1
10074f504:     	b.eq	0x10074f554 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1e70>
10074f508:     	ldr	w8, [sp, #0x68]
10074f50c:     	cmn	w8, #0x1
10074f510:     	b.ne	0x10074f568 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1e84>
10074f514:     	b	0x10074f580 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1e9c>
10074f518:     	ldr	x8, [x20, #0x8]
10074f51c:     	ldr	x8, [x8, #0x30]
10074f520:     	mov	x0, x20
10074f524:     	blr	x8
10074f528:     	ldr	x8, [x21]
10074f52c:     	subs	x8, x8, #0x1
10074f530:     	str	x8, [x21]
10074f534:     	b.ne	0x10074f4fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1e18>
10074f538:     	ldr	x8, [x21, #0x8]
10074f53c:     	ldr	x8, [x8, #0x30]
10074f540:     	mov	x0, x21
10074f544:     	blr	x8
10074f548:     	ldr	w8, [sp, #0x68]
10074f54c:     	cmp	w8, #0x1
10074f550:     	b.ne	0x10074f508 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1e24>
10074f554:     	ldr	x0, [sp, #0x50]
10074f558:     	ldr	x1, [sp, #0x60]
10074f55c:     	mov	x2, x22
10074f560:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10074f564:     	cbnz	w0, 0x10074f580 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1e9c>
10074f568:     	mov	x0, x23
10074f56c:     	bl	0x1007503f0 <_CONSIDER_THREADING>
10074f570:     	ldp	x21, x8, [sp, #0x58]
10074f574:     	mov	x20, x22
10074f578:     	str	x8, [sp, #0x68]
10074f57c:     	tbnz	w0, #0x0, 0x10074f2f8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1c14>
10074f580:     	ldr	q0, [x23, #0x60]
10074f584:     	stur	q0, [x29, #-0xc0]
10074f588:     	ldr	x8, [x23, #0x70]
10074f58c:     	stur	x8, [x29, #-0xb0]
10074f590:     	stp	xzr, xzr, [x23, #0x68]
10074f594:     	stur	xzr, [x23, #0x60]
10074f598:     	mov	x20, x22
10074f59c:     	ldr	x8, [sp, #0x60]
10074f5a0:     	str	x8, [sp, #0x68]
10074f5a4:     	b	0x10074f728 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2044>
10074f5a8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074f5ac:     	ldr	x2, [x8, #0x5c0]
10074f5b0:     	sub	x1, x29, #0xc0
10074f5b4:     	mov	x0, x23
10074f5b8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10074f5bc:     	ldr	x8, [x21]
10074f5c0:     	subs	x8, x8, #0x1
10074f5c4:     	str	x8, [x21]
10074f5c8:     	b.ne	0x10074ecb0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x15cc>
10074f5cc:     	b	0x10074ef14 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1830>
10074f5d0:     	ldr	q0, [x23, #0x60]
10074f5d4:     	stur	q0, [x29, #-0xc0]
10074f5d8:     	ldr	x8, [x23, #0x70]
10074f5dc:     	stur	x8, [x29, #-0xb0]
10074f5e0:     	stp	xzr, xzr, [x23, #0x68]
10074f5e4:     	stur	xzr, [x23, #0x60]
10074f5e8:     	stur	x8, [x29, #-0xd0]
10074f5ec:     	ldur	q0, [x29, #-0xc0]
10074f5f0:     	stur	q0, [x29, #-0xe0]
10074f5f4:     	b	0x10074f69c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1fb8>
10074f5f8:     	mov	x22, #0x0               ; =0
10074f5fc:     	ldur	q0, [x29, #-0xc0]
10074f600:     	stur	q0, [x29, #-0xa0]
10074f604:     	ldur	x8, [x29, #-0xb0]
10074f608:     	stur	x8, [x29, #-0x90]
10074f60c:     	stp	xzr, xzr, [x29, #-0xb8]
10074f610:     	stur	xzr, [x29, #-0xc0]
10074f614:     	ldr	x8, [x21]
10074f618:     	subs	x8, x8, #0x1
10074f61c:     	str	x8, [x21]
10074f620:     	b.ne	0x10074f634 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1f50>
10074f624:     	ldr	x8, [x21, #0x8]
10074f628:     	ldr	x8, [x8, #0x30]
10074f62c:     	mov	x0, x21
10074f630:     	blr	x8
10074f634:     	ldur	q0, [x29, #-0xa0]
10074f638:     	stur	q0, [x29, #-0xe0]
10074f63c:     	ldur	x8, [x29, #-0x90]
10074f640:     	stur	x8, [x29, #-0xd0]
10074f644:     	stp	xzr, xzr, [x29, #-0xb8]
10074f648:     	stur	xzr, [x29, #-0xc0]
10074f64c:     	ldr	x8, [sp, #0x60]
10074f650:     	cbz	x8, 0x10074f678 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1f94>
10074f654:     	ldr	x9, [sp, #0x60]
10074f658:     	ldr	x8, [x9]
10074f65c:     	subs	x8, x8, #0x1
10074f660:     	str	x8, [x9]
10074f664:     	b.ne	0x10074f678 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1f94>
10074f668:     	ldr	x0, [sp, #0x60]
10074f66c:     	ldr	x8, [x0, #0x8]
10074f670:     	ldr	x8, [x8, #0x30]
10074f674:     	blr	x8
10074f678:     	cbz	x22, 0x10074f69c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1fb8>
10074f67c:     	ldr	x8, [x22]
10074f680:     	subs	x8, x8, #0x1
10074f684:     	str	x8, [x22]
10074f688:     	b.ne	0x10074f69c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1fb8>
10074f68c:     	ldr	x8, [x22, #0x8]
10074f690:     	ldr	x8, [x8, #0x30]
10074f694:     	mov	x0, x22
10074f698:     	blr	x8
10074f69c:     	ldur	q0, [x29, #-0xe0]
10074f6a0:     	stur	q0, [x29, #-0xc0]
10074f6a4:     	ldur	x8, [x29, #-0xd0]
10074f6a8:     	stur	x8, [x29, #-0xb0]
10074f6ac:     	b	0x10074f728 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2044>
10074f6b0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10074f6b4:     	add	x0, x0, #0x9c7
10074f6b8:     	ldr	x1, [sp, #0x70]
10074f6bc:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10074f6c0:     	mov	x0, x23
10074f6c4:     	bl	0x100750070 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10074f6c8:     	tbz	w0, #0x0, 0x10074f70c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2028>
10074f6cc:     	ldr	x9, [sp, #0x50]
10074f6d0:     	ldr	x8, [x9]
10074f6d4:     	add	x8, x8, #0x1
10074f6d8:     	str	x8, [x9]
10074f6dc:     	ldr	x9, [sp, #0x70]
10074f6e0:     	ldr	x8, [x9]
10074f6e4:     	subs	x8, x8, #0x1
10074f6e8:     	str	x8, [x9]
10074f6ec:     	b.eq	0x10074f840 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x215c>
10074f6f0:     	ldr	x9, [sp, #0x50]
10074f6f4:     	ldr	x8, [x9]
10074f6f8:     	subs	x8, x8, #0x1
10074f6fc:     	str	x8, [x9]
10074f700:     	b.eq	0x10074f864 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2180>
10074f704:     	cbnz	x21, 0x10074f878 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2194>
10074f708:     	b	0x10074f898 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x21b4>
10074f70c:     	ldr	q0, [x23, #0x60]
10074f710:     	stur	q0, [x29, #-0xc0]
10074f714:     	ldr	x8, [x23, #0x70]
10074f718:     	stur	x8, [x29, #-0xb0]
10074f71c:     	stp	xzr, xzr, [x23, #0x68]
10074f720:     	stur	xzr, [x23, #0x60]
10074f724:     	str	x21, [sp, #0x58]
10074f728:     	ldur	q0, [x29, #-0xc0]
10074f72c:     	stur	q0, [x29, #-0x100]
10074f730:     	ldur	x8, [x29, #-0xb0]
10074f734:     	stur	x8, [x29, #-0xf0]
10074f738:     	stp	xzr, xzr, [x29, #-0xb8]
10074f73c:     	stur	xzr, [x29, #-0xc0]
10074f740:     	ldr	x9, [sp, #0x70]
10074f744:     	ldr	x8, [x9]
10074f748:     	subs	x8, x8, #0x1
10074f74c:     	str	x8, [x9]
10074f750:     	b.eq	0x10074f774 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2090>
10074f754:     	ldr	x9, [sp, #0x50]
10074f758:     	ldr	x8, [x9]
10074f75c:     	subs	x8, x8, #0x1
10074f760:     	str	x8, [x9]
10074f764:     	b.eq	0x10074f798 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x20b4>
10074f768:     	ldr	x8, [sp, #0x58]
10074f76c:     	cbnz	x8, 0x10074f7b0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x20cc>
10074f770:     	b	0x10074f7d4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x20f0>
10074f774:     	ldr	x0, [sp, #0x70]
10074f778:     	ldr	x8, [x0, #0x8]
10074f77c:     	ldr	x8, [x8, #0x30]
10074f780:     	blr	x8
10074f784:     	ldr	x9, [sp, #0x50]
10074f788:     	ldr	x8, [x9]
10074f78c:     	subs	x8, x8, #0x1
10074f790:     	str	x8, [x9]
10074f794:     	b.ne	0x10074f768 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2084>
10074f798:     	ldr	x0, [sp, #0x50]
10074f79c:     	ldr	x8, [x0, #0x8]
10074f7a0:     	ldr	x8, [x8, #0x30]
10074f7a4:     	blr	x8
10074f7a8:     	ldr	x8, [sp, #0x58]
10074f7ac:     	cbz	x8, 0x10074f7d4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x20f0>
10074f7b0:     	ldr	x9, [sp, #0x58]
10074f7b4:     	ldr	x8, [x9]
10074f7b8:     	subs	x8, x8, #0x1
10074f7bc:     	str	x8, [x9]
10074f7c0:     	b.ne	0x10074f7d4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x20f0>
10074f7c4:     	ldr	x0, [sp, #0x58]
10074f7c8:     	ldr	x8, [x0, #0x8]
10074f7cc:     	ldr	x8, [x8, #0x30]
10074f7d0:     	blr	x8
10074f7d4:     	ldur	q0, [x29, #-0x100]
10074f7d8:     	str	q0, [sp, #0x130]
10074f7dc:     	ldur	x8, [x29, #-0xf0]
10074f7e0:     	str	x8, [sp, #0x140]
10074f7e4:     	stp	xzr, xzr, [x29, #-0xb8]
10074f7e8:     	stur	xzr, [x29, #-0xc0]
10074f7ec:     	ldr	x8, [sp, #0x68]
10074f7f0:     	cbz	x8, 0x10074f818 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2134>
10074f7f4:     	ldr	x9, [sp, #0x68]
10074f7f8:     	ldr	x8, [x9]
10074f7fc:     	subs	x8, x8, #0x1
10074f800:     	str	x8, [x9]
10074f804:     	b.ne	0x10074f818 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2134>
10074f808:     	ldr	x0, [sp, #0x68]
10074f80c:     	ldr	x8, [x0, #0x8]
10074f810:     	ldr	x8, [x8, #0x30]
10074f814:     	blr	x8
10074f818:     	cbz	x20, 0x10074f270 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1b8c>
10074f81c:     	ldr	x8, [x20]
10074f820:     	subs	x8, x8, #0x1
10074f824:     	str	x8, [x20]
10074f828:     	b.ne	0x10074f270 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1b8c>
10074f82c:     	ldr	x8, [x20, #0x8]
10074f830:     	ldr	x8, [x8, #0x30]
10074f834:     	mov	x0, x20
10074f838:     	blr	x8
10074f83c:     	b	0x10074f270 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x1b8c>
10074f840:     	ldr	x0, [sp, #0x70]
10074f844:     	ldr	x8, [x0, #0x8]
10074f848:     	ldr	x8, [x8, #0x30]
10074f84c:     	blr	x8
10074f850:     	ldr	x9, [sp, #0x50]
10074f854:     	ldr	x8, [x9]
10074f858:     	subs	x8, x8, #0x1
10074f85c:     	str	x8, [x9]
10074f860:     	b.ne	0x10074f704 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2020>
10074f864:     	ldr	x0, [sp, #0x50]
10074f868:     	ldr	x8, [x0, #0x8]
10074f86c:     	ldr	x8, [x8, #0x30]
10074f870:     	blr	x8
10074f874:     	cbz	x21, 0x10074f898 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x21b4>
10074f878:     	ldr	x8, [x21]
10074f87c:     	subs	x8, x8, #0x1
10074f880:     	str	x8, [x21]
10074f884:     	b.ne	0x10074f898 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x21b4>
10074f888:     	ldr	x8, [x21, #0x8]
10074f88c:     	ldr	x8, [x8, #0x30]
10074f890:     	mov	x0, x21
10074f894:     	blr	x8
10074f898:     	ldr	x8, [sp, #0x68]
10074f89c:     	cbz	x8, 0x10074f8c4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x21e0>
10074f8a0:     	ldr	x9, [sp, #0x68]
10074f8a4:     	ldr	x8, [x9]
10074f8a8:     	subs	x8, x8, #0x1
10074f8ac:     	str	x8, [x9]
10074f8b0:     	b.ne	0x10074f8c4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x21e0>
10074f8b4:     	ldr	x0, [sp, #0x68]
10074f8b8:     	ldr	x8, [x0, #0x8]
10074f8bc:     	ldr	x8, [x8, #0x30]
10074f8c0:     	blr	x8
10074f8c4:     	cbz	x20, 0x10074f8e8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2204>
10074f8c8:     	ldr	x8, [x20]
10074f8cc:     	subs	x8, x8, #0x1
10074f8d0:     	str	x8, [x20]
10074f8d4:     	b.ne	0x10074f8e8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2204>
10074f8d8:     	ldr	x8, [x20, #0x8]
10074f8dc:     	ldr	x8, [x8, #0x30]
10074f8e0:     	mov	x0, x20
10074f8e4:     	blr	x8
10074f8e8:     	ldr	x2, [x24, #0x578]
10074f8ec:     	mov	x0, x23
10074f8f0:     	mov	x1, x25
10074f8f4:     	ldr	x21, [sp, #0x50]
10074f8f8:     	mov	x3, x21
10074f8fc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10074f900:     	mov	x20, x0
10074f904:     	ldr	x8, [x21]
10074f908:     	subs	x8, x8, #0x1
10074f90c:     	str	x8, [x21]
10074f910:     	b.ne	0x10074f924 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2240>
10074f914:     	ldr	x0, [sp, #0x50]
10074f918:     	ldr	x8, [x0, #0x8]
10074f91c:     	ldr	x8, [x8, #0x30]
10074f920:     	blr	x8
10074f924:     	tbz	w20, #0x0, 0x10074fba0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x24bc>
10074f928:     	bl	0x1007505b0 <_module_var_accessor_backend$services$canvas_collaboration$snapshots$require>
10074f92c:     	cbz	x0, 0x10074ff2c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2848>
10074f930:     	mov	x22, x0
10074f934:     	ldr	x2, [x24, #0x578]
10074f938:     	mov	x0, x23
10074f93c:     	mov	x1, x25
10074f940:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10074f944:     	mov	x20, x0
10074f948:     	cbz	x0, 0x10074fbc8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x24e4>
10074f94c:     	mov	x0, x23
10074f950:     	mov	x1, x20
10074f954:     	bl	0x10256fa2c <_BUILTIN_LEN>
10074f958:     	mov	x21, x0
10074f95c:     	ldr	x8, [x20]
10074f960:     	subs	x8, x8, #0x1
10074f964:     	str	x8, [x20]
10074f968:     	b.ne	0x10074f97c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2298>
10074f96c:     	ldr	x8, [x20, #0x8]
10074f970:     	ldr	x8, [x8, #0x30]
10074f974:     	mov	x0, x20
10074f978:     	blr	x8
10074f97c:     	cbz	x21, 0x10074fbc4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x24e0>
10074f980:     	mov	x0, x21
10074f984:     	mov	w1, #0x18               ; =24
10074f988:     	bl	0x102437e6c <_RICH_COMPARE_LT_CBOOL_LONG_DIGIT>
10074f98c:     	mov	x20, x0
10074f990:     	ldr	x8, [x21]
10074f994:     	subs	x8, x8, #0x1
10074f998:     	str	x8, [x21]
10074f99c:     	b.ne	0x10074f9b0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x22cc>
10074f9a0:     	ldr	x8, [x21, #0x8]
10074f9a4:     	ldr	x8, [x8, #0x30]
10074f9a8:     	mov	x0, x21
10074f9ac:     	blr	x8
10074f9b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10074f9b4:     	ldr	x8, [x8, #0x380]
10074f9b8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10074f9bc:     	ldr	x9, [x9, #0x3a0]
10074f9c0:     	cmp	w20, #0x0
10074f9c4:     	csel	x8, x9, x8, ne
10074f9c8:     	adrp	x11, 0x102600000 <__MergedGlobals.136+0xa38>
10074f9cc:     	add	x11, x11, #0x5e0
10074f9d0:     	ldr	x9, [x11, #0x10]
10074f9d4:     	mov	w10, #0x14              ; =20
10074f9d8:     	str	w10, [x26, #0x28]
10074f9dc:     	stur	x8, [x29, #-0xa0]
10074f9e0:     	ldr	q0, [x11]
10074f9e4:     	stur	q0, [x29, #-0x98]
10074f9e8:     	stur	x9, [x29, #-0x88]
10074f9ec:     	sub	x2, x29, #0xa0
10074f9f0:     	mov	x0, x23
10074f9f4:     	mov	x1, x22
10074f9f8:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10074f9fc:     	cbz	x0, 0x10074fbc4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x24e0>
10074fa00:     	ldr	x8, [x0]
10074fa04:     	subs	x8, x8, #0x1
10074fa08:     	str	x8, [x0]
10074fa0c:     	b.ne	0x10074fa1c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2338>
10074fa10:     	ldr	x8, [x0, #0x8]
10074fa14:     	ldr	x8, [x8, #0x30]
10074fa18:     	blr	x8
10074fa1c:     	bl	0x1007505b0 <_module_var_accessor_backend$services$canvas_collaboration$snapshots$require>
10074fa20:     	str	x0, [sp, #0x70]
10074fa24:     	cbz	x0, 0x10074ffac <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x28c8>
10074fa28:     	ldr	x2, [x24, #0x578]
10074fa2c:     	mov	x0, x23
10074fa30:     	mov	x1, x25
10074fa34:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10074fa38:     	mov	x20, x0
10074fa3c:     	cbz	x0, 0x10074ff0c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2828>
10074fa40:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074fa44:     	ldr	x2, [x8, #0x5f8]
10074fa48:     	mov	x0, x23
10074fa4c:     	mov	x1, x20
10074fa50:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10074fa54:     	mov	x21, x0
10074fa58:     	ldr	x8, [x20]
10074fa5c:     	subs	x8, x8, #0x1
10074fa60:     	str	x8, [x20]
10074fa64:     	b.ne	0x10074fa78 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2394>
10074fa68:     	ldr	x8, [x20, #0x8]
10074fa6c:     	ldr	x8, [x8, #0x30]
10074fa70:     	mov	x0, x20
10074fa74:     	blr	x8
10074fa78:     	cbz	x21, 0x10074ff08 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2824>
10074fa7c:     	mov	w8, #0x15               ; =21
10074fa80:     	str	w8, [x26, #0x28]
10074fa84:     	mov	x0, x23
10074fa88:     	mov	x1, x21
10074fa8c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10074fa90:     	mov	x20, x0
10074fa94:     	ldr	x8, [x21]
10074fa98:     	subs	x8, x8, #0x1
10074fa9c:     	str	x8, [x21]
10074faa0:     	b.ne	0x10074fab4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x23d0>
10074faa4:     	ldr	x8, [x21, #0x8]
10074faa8:     	ldr	x8, [x8, #0x30]
10074faac:     	mov	x0, x21
10074fab0:     	blr	x8
10074fab4:     	cbz	x20, 0x10074ff0c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2828>
10074fab8:     	mov	x0, x20
10074fabc:     	bl	0x102499a5c <_MAKE_ITERATOR>
10074fac0:     	mov	x21, x0
10074fac4:     	ldr	x8, [x20]
10074fac8:     	subs	x8, x8, #0x1
10074facc:     	str	x8, [x20]
10074fad0:     	b.ne	0x10074fae4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2400>
10074fad4:     	ldr	x8, [x20, #0x8]
10074fad8:     	ldr	x8, [x8, #0x30]
10074fadc:     	mov	x0, x20
10074fae0:     	blr	x8
10074fae4:     	cbz	x21, 0x10074ff08 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2824>
10074fae8:     	mov	x0, x21
10074faec:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
10074faf0:     	stur	x0, [x29, #-0xa0]
10074faf4:     	sub	x0, x29, #0xa0
10074faf8:     	bl	0x1007506d4 <_MAKE_GENERATOR_backend$services$canvas_collaboration$snapshots$$$function__2_create$$$genexpr__1_genexpr>
10074fafc:     	mov	x20, x0
10074fb00:     	ldr	x8, [x21]
10074fb04:     	subs	x8, x8, #0x1
10074fb08:     	str	x8, [x21]
10074fb0c:     	b.ne	0x10074fb20 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x243c>
10074fb10:     	ldr	x8, [x21, #0x8]
10074fb14:     	ldr	x8, [x8, #0x30]
10074fb18:     	mov	x0, x21
10074fb1c:     	blr	x8
10074fb20:     	mov	x0, x23
10074fb24:     	mov	x1, x20
10074fb28:     	bl	0x10256fca0 <_BUILTIN_SUM1>
10074fb2c:     	mov	x21, x0
10074fb30:     	ldr	x8, [x20]
10074fb34:     	subs	x8, x8, #0x1
10074fb38:     	str	x8, [x20]
10074fb3c:     	b.ne	0x10074fb50 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x246c>
10074fb40:     	ldr	x8, [x20, #0x8]
10074fb44:     	ldr	x8, [x8, #0x30]
10074fb48:     	mov	x0, x20
10074fb4c:     	blr	x8
10074fb50:     	cbz	x21, 0x10074ff08 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2824>
10074fb54:     	mov	x0, x23
10074fb58:     	mov	x1, x27
10074fb5c:     	bl	0x10256fa2c <_BUILTIN_LEN>
10074fb60:     	cbz	x0, 0x10074fbe8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2504>
10074fb64:     	mov	x22, x0
10074fb68:     	mov	x0, x21
10074fb6c:     	mov	x1, x22
10074fb70:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
10074fb74:     	mov	x20, x0
10074fb78:     	ldr	x8, [x21]
10074fb7c:     	subs	x8, x8, #0x1
10074fb80:     	str	x8, [x21]
10074fb84:     	b.eq	0x10074fc24 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2540>
10074fb88:     	ldr	x8, [x22]
10074fb8c:     	subs	x8, x8, #0x1
10074fb90:     	str	x8, [x22]
10074fb94:     	b.eq	0x10074fc44 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2560>
10074fb98:     	cbnz	x20, 0x10074fc58 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2574>
10074fb9c:     	b	0x10074ff0c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2828>
10074fba0:     	mov	x20, #0x0               ; =0
10074fba4:     	ldr	q0, [x23, #0x60]
10074fba8:     	stur	q0, [x29, #-0xc0]
10074fbac:     	ldr	x8, [x23, #0x70]
10074fbb0:     	stur	x8, [x29, #-0xb0]
10074fbb4:     	stp	xzr, xzr, [x23, #0x68]
10074fbb8:     	stur	xzr, [x23, #0x60]
10074fbbc:     	mov	w1, #0x13               ; =19
10074fbc0:     	b	0x10074e328 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc44>
10074fbc4:     	mov	x20, #0x0               ; =0
10074fbc8:     	ldr	q0, [x23, #0x60]
10074fbcc:     	stur	q0, [x29, #-0xc0]
10074fbd0:     	ldr	x8, [x23, #0x70]
10074fbd4:     	stur	x8, [x29, #-0xb0]
10074fbd8:     	stp	xzr, xzr, [x23, #0x68]
10074fbdc:     	stur	xzr, [x23, #0x60]
10074fbe0:     	mov	w1, #0x14               ; =20
10074fbe4:     	b	0x10074e328 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc44>
10074fbe8:     	ldr	q0, [x23, #0x60]
10074fbec:     	stur	q0, [x29, #-0xc0]
10074fbf0:     	ldr	x8, [x23, #0x70]
10074fbf4:     	stur	x8, [x29, #-0xb0]
10074fbf8:     	stp	xzr, xzr, [x23, #0x68]
10074fbfc:     	stur	xzr, [x23, #0x60]
10074fc00:     	ldr	x8, [x21]
10074fc04:     	subs	x8, x8, #0x1
10074fc08:     	str	x8, [x21]
10074fc0c:     	b.ne	0x10074ffc0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x28dc>
10074fc10:     	ldr	x8, [x21, #0x8]
10074fc14:     	ldr	x8, [x8, #0x30]
10074fc18:     	mov	x0, x21
10074fc1c:     	blr	x8
10074fc20:     	b	0x10074ffc0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x28dc>
10074fc24:     	ldr	x8, [x21, #0x8]
10074fc28:     	ldr	x8, [x8, #0x30]
10074fc2c:     	mov	x0, x21
10074fc30:     	blr	x8
10074fc34:     	ldr	x8, [x22]
10074fc38:     	subs	x8, x8, #0x1
10074fc3c:     	str	x8, [x22]
10074fc40:     	b.ne	0x10074fb98 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x24b4>
10074fc44:     	ldr	x8, [x22, #0x8]
10074fc48:     	ldr	x8, [x8, #0x30]
10074fc4c:     	mov	x0, x22
10074fc50:     	blr	x8
10074fc54:     	cbz	x20, 0x10074ff0c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2828>
10074fc58:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074fc5c:     	ldr	x1, [x8, #0x600]
10074fc60:     	mov	x0, x20
10074fc64:     	bl	0x102433eb0 <_RICH_COMPARE_LE_OBJECT_OBJECT_LONG>
10074fc68:     	mov	x21, x0
10074fc6c:     	ldr	x8, [x20]
10074fc70:     	subs	x8, x8, #0x1
10074fc74:     	str	x8, [x20]
10074fc78:     	b.ne	0x10074fc8c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x25a8>
10074fc7c:     	ldr	x8, [x20, #0x8]
10074fc80:     	ldr	x8, [x8, #0x30]
10074fc84:     	mov	x0, x20
10074fc88:     	blr	x8
10074fc8c:     	cbz	x21, 0x10074ff08 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2824>
10074fc90:     	adrp	x10, 0x102600000 <__MergedGlobals.136+0xa38>
10074fc94:     	add	x10, x10, #0x5e0
10074fc98:     	ldr	x8, [x10]
10074fc9c:     	ldr	x9, [x10, #0x28]
10074fca0:     	ldr	x10, [x10, #0x10]
10074fca4:     	mov	w11, #0x15              ; =21
10074fca8:     	str	w11, [x26, #0x28]
10074fcac:     	stp	x21, x8, [x29, #-0xa0]
10074fcb0:     	stp	x9, x10, [x29, #-0x90]
10074fcb4:     	sub	x2, x29, #0xa0
10074fcb8:     	mov	x0, x23
10074fcbc:     	ldr	x1, [sp, #0x70]
10074fcc0:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10074fcc4:     	mov	x20, x0
10074fcc8:     	ldr	x8, [x21]
10074fccc:     	subs	x8, x8, #0x1
10074fcd0:     	str	x8, [x21]
10074fcd4:     	b.ne	0x10074fce8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2604>
10074fcd8:     	ldr	x8, [x21, #0x8]
10074fcdc:     	ldr	x8, [x8, #0x30]
10074fce0:     	mov	x0, x21
10074fce4:     	blr	x8
10074fce8:     	cbz	x20, 0x10074ff0c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2828>
10074fcec:     	ldr	x8, [x20]
10074fcf0:     	subs	x8, x8, #0x1
10074fcf4:     	str	x8, [x20]
10074fcf8:     	b.ne	0x10074fd0c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2628>
10074fcfc:     	ldr	x8, [x20, #0x8]
10074fd00:     	ldr	x8, [x8, #0x30]
10074fd04:     	mov	x0, x20
10074fd08:     	blr	x8
10074fd0c:     	bl	0x100750704 <_module_var_accessor_backend$services$canvas_collaboration$snapshots$secrets>
10074fd10:     	cbz	x0, 0x100750024 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2940>
10074fd14:     	mov	x1, x0
10074fd18:     	mov	w8, #0x16               ; =22
10074fd1c:     	str	w8, [x26, #0x28]
10074fd20:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074fd24:     	add	x8, x8, #0x618
10074fd28:     	ldp	x2, x8, [x8]
10074fd2c:     	ldr	x3, [x8, #0x18]
10074fd30:     	mov	x0, x23
10074fd34:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10074fd38:     	mov	x20, x0
10074fd3c:     	cbz	x0, 0x10074ff8c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x28a8>
10074fd40:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074fd44:     	ldr	x22, [x8, #0x5d0]
10074fd48:     	mov	x0, x23
10074fd4c:     	mov	w1, #0x3                ; =3
10074fd50:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10074fd54:     	mov	x21, x0
10074fd58:     	ldp	x10, x9, [sp, #0xa0]
10074fd5c:     	ldr	x8, [x10]
10074fd60:     	add	x8, x8, #0x1
10074fd64:     	str	x8, [x10]
10074fd68:     	str	x10, [x0, #0x18]
10074fd6c:     	ldr	x8, [x9]
10074fd70:     	add	x8, x8, #0x1
10074fd74:     	str	x8, [x9]
10074fd78:     	str	x9, [x0, #0x20]
10074fd7c:     	ldr	x9, [sp, #0x98]
10074fd80:     	ldr	x8, [x9]
10074fd84:     	add	x8, x8, #0x1
10074fd88:     	str	x8, [x9]
10074fd8c:     	str	x9, [x0, #0x28]
10074fd90:     	mov	w0, #0x3                ; =3
10074fd94:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10074fd98:     	str	x0, [sp, #0x70]
10074fd9c:     	mov	x1, x22
10074fda0:     	mov	x2, x21
10074fda4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10074fda8:     	ldr	x8, [x21]
10074fdac:     	subs	x8, x8, #0x1
10074fdb0:     	str	x8, [x21]
10074fdb4:     	b.ne	0x10074fdc8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x26e4>
10074fdb8:     	ldr	x8, [x21, #0x8]
10074fdbc:     	ldr	x8, [x8, #0x30]
10074fdc0:     	mov	x0, x21
10074fdc4:     	blr	x8
10074fdc8:     	adrp	x21, 0x102600000 <__MergedGlobals.136+0xa38>
10074fdcc:     	add	x21, x21, #0x5b8
10074fdd0:     	ldr	x1, [x21, #0x70]
10074fdd4:     	ldr	x0, [sp, #0x70]
10074fdd8:     	mov	x2, x28
10074fddc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10074fde0:     	ldr	x8, [x21]
10074fde4:     	str	x8, [sp, #0x68]
10074fde8:     	bl	0x10075048c <_module_var_accessor_backend$services$canvas_collaboration$snapshots$time>
10074fdec:     	cbz	x0, 0x100750044 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2960>
10074fdf0:     	mov	x1, x0
10074fdf4:     	mov	w8, #0x17               ; =23
10074fdf8:     	str	w8, [x26, #0x28]
10074fdfc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074fe00:     	ldr	x2, [x8, #0x5c8]
10074fe04:     	mov	x0, x23
10074fe08:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10074fe0c:     	cbz	x0, 0x10074ff4c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2868>
10074fe10:     	mov	x21, x0
10074fe14:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074fe18:     	ldr	x1, [x8, #0x630]
10074fe1c:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
10074fe20:     	mov	x22, x0
10074fe24:     	ldr	x8, [x21]
10074fe28:     	subs	x8, x8, #0x1
10074fe2c:     	str	x8, [x21]
10074fe30:     	b.ne	0x10074fe44 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2760>
10074fe34:     	ldr	x8, [x21, #0x8]
10074fe38:     	ldr	x8, [x8, #0x30]
10074fe3c:     	mov	x0, x21
10074fe40:     	blr	x8
10074fe44:     	cbz	x22, 0x10074ff4c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2868>
10074fe48:     	ldp	x1, x0, [sp, #0x68]
10074fe4c:     	mov	x2, x22
10074fe50:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10074fe54:     	ldr	x8, [x22]
10074fe58:     	subs	x8, x8, #0x1
10074fe5c:     	str	x8, [x22]
10074fe60:     	b.ne	0x10074fe74 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2790>
10074fe64:     	ldr	x8, [x22, #0x8]
10074fe68:     	ldr	x8, [x8, #0x30]
10074fe6c:     	mov	x0, x22
10074fe70:     	blr	x8
10074fe74:     	ldr	x2, [x24, #0x578]
10074fe78:     	mov	x0, x23
10074fe7c:     	mov	x1, x25
10074fe80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10074fe84:     	cbz	x0, 0x10074ff4c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2868>
10074fe88:     	mov	x22, x0
10074fe8c:     	mov	x0, x23
10074fe90:     	mov	x1, x22
10074fe94:     	mov	x2, x20
10074fe98:     	ldr	x3, [sp, #0x70]
10074fe9c:     	bl	0x100750828 <_SET_SUBSCRIPT>
10074fea0:     	mov	x21, x0
10074fea4:     	ldr	x8, [x22]
10074fea8:     	subs	x8, x8, #0x1
10074feac:     	str	x8, [x22]
10074feb0:     	b.eq	0x10074ffcc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x28e8>
10074feb4:     	ldr	x9, [sp, #0x70]
10074feb8:     	ldr	x8, [x9]
10074febc:     	subs	x8, x8, #0x1
10074fec0:     	str	x8, [x9]
10074fec4:     	b.eq	0x10074fff0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x290c>
10074fec8:     	tbz	w21, #0x0, 0x100750004 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2920>
10074fecc:     	mov	w8, #0x10               ; =16
10074fed0:     	str	w8, [x26, #0x28]
10074fed4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074fed8:     	ldr	x2, [x8, #0x638]
10074fedc:     	mov	x0, x23
10074fee0:     	ldr	x1, [sp, #0x80]
10074fee4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10074fee8:     	cbnz	x0, 0x10074e6b8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xfd4>
10074feec:     	ldr	q0, [x23, #0x60]
10074fef0:     	stur	q0, [x29, #-0xc0]
10074fef4:     	ldr	x8, [x23, #0x70]
10074fef8:     	stur	x8, [x29, #-0xb0]
10074fefc:     	stp	xzr, xzr, [x23, #0x68]
10074ff00:     	stur	xzr, [x23, #0x60]
10074ff04:     	b	0x10074e8d4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x11f0>
10074ff08:     	mov	x20, #0x0               ; =0
10074ff0c:     	ldr	q0, [x23, #0x60]
10074ff10:     	stur	q0, [x29, #-0xc0]
10074ff14:     	ldr	x8, [x23, #0x70]
10074ff18:     	stur	x8, [x29, #-0xb0]
10074ff1c:     	stp	xzr, xzr, [x23, #0x68]
10074ff20:     	stur	xzr, [x23, #0x60]
10074ff24:     	mov	w1, #0x15               ; =21
10074ff28:     	b	0x10074e328 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc44>
10074ff2c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074ff30:     	ldr	x2, [x8, #0x5d8]
10074ff34:     	sub	x1, x29, #0xc0
10074ff38:     	mov	x0, x23
10074ff3c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10074ff40:     	mov	x20, #0x0               ; =0
10074ff44:     	mov	w1, #0x14               ; =20
10074ff48:     	b	0x10074e328 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc44>
10074ff4c:     	ldr	q0, [x23, #0x60]
10074ff50:     	stur	q0, [x29, #-0xc0]
10074ff54:     	ldr	x8, [x23, #0x70]
10074ff58:     	stur	x8, [x29, #-0xb0]
10074ff5c:     	stp	xzr, xzr, [x23, #0x68]
10074ff60:     	stur	xzr, [x23, #0x60]
10074ff64:     	ldr	x9, [sp, #0x70]
10074ff68:     	ldr	x8, [x9]
10074ff6c:     	subs	x8, x8, #0x1
10074ff70:     	str	x8, [x9]
10074ff74:     	b.ne	0x10075001c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2938>
10074ff78:     	ldr	x0, [sp, #0x70]
10074ff7c:     	ldr	x8, [x0, #0x8]
10074ff80:     	ldr	x8, [x8, #0x30]
10074ff84:     	blr	x8
10074ff88:     	b	0x10075001c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2938>
10074ff8c:     	ldr	q0, [x23, #0x60]
10074ff90:     	stur	q0, [x29, #-0xc0]
10074ff94:     	ldr	x8, [x23, #0x70]
10074ff98:     	stur	x8, [x29, #-0xb0]
10074ff9c:     	stp	xzr, xzr, [x23, #0x68]
10074ffa0:     	stur	xzr, [x23, #0x60]
10074ffa4:     	mov	w1, #0x16               ; =22
10074ffa8:     	b	0x10074e328 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc44>
10074ffac:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10074ffb0:     	ldr	x2, [x8, #0x5d8]
10074ffb4:     	sub	x1, x29, #0xc0
10074ffb8:     	mov	x0, x23
10074ffbc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10074ffc0:     	mov	x20, #0x0               ; =0
10074ffc4:     	mov	w1, #0x15               ; =21
10074ffc8:     	b	0x10074e328 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc44>
10074ffcc:     	ldr	x8, [x22, #0x8]
10074ffd0:     	ldr	x8, [x8, #0x30]
10074ffd4:     	mov	x0, x22
10074ffd8:     	blr	x8
10074ffdc:     	ldr	x9, [sp, #0x70]
10074ffe0:     	ldr	x8, [x9]
10074ffe4:     	subs	x8, x8, #0x1
10074ffe8:     	str	x8, [x9]
10074ffec:     	b.ne	0x10074fec8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x27e4>
10074fff0:     	ldr	x0, [sp, #0x70]
10074fff4:     	ldr	x8, [x0, #0x8]
10074fff8:     	ldr	x8, [x8, #0x30]
10074fffc:     	blr	x8
100750000:     	tbnz	w21, #0x0, 0x10074fecc <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x27e8>
100750004:     	ldr	q0, [x23, #0x60]
100750008:     	stur	q0, [x29, #-0xc0]
10075000c:     	ldr	x8, [x23, #0x70]
100750010:     	stur	x8, [x29, #-0xb0]
100750014:     	stp	xzr, xzr, [x23, #0x68]
100750018:     	stur	xzr, [x23, #0x60]
10075001c:     	mov	w1, #0x17               ; =23
100750020:     	b	0x10074e328 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc44>
100750024:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100750028:     	ldr	x2, [x8, #0x610]
10075002c:     	sub	x1, x29, #0xc0
100750030:     	mov	x0, x23
100750034:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100750038:     	mov	x20, #0x0               ; =0
10075003c:     	mov	w1, #0x16               ; =22
100750040:     	b	0x10074e328 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0xc44>
100750044:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100750048:     	ldr	x2, [x8, #0x5c0]
10075004c:     	sub	x1, x29, #0xc0
100750050:     	mov	x0, x23
100750054:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100750058:     	ldr	x9, [sp, #0x70]
10075005c:     	ldr	x8, [x9]
100750060:     	subs	x8, x8, #0x1
100750064:     	str	x8, [x9]
100750068:     	b.ne	0x10075001c <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2938>
10075006c:     	b	0x10074ff78 <_impl_backend$services$canvas_collaboration$snapshots$$$function__2_create+0x2894>

0000000100751864 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read>:
100751864:     	sub	sp, sp, #0x1a0
100751868:     	stp	x28, x27, [sp, #0x140]
10075186c:     	stp	x26, x25, [sp, #0x150]
100751870:     	stp	x24, x23, [sp, #0x160]
100751874:     	stp	x22, x21, [sp, #0x170]
100751878:     	stp	x20, x19, [sp, #0x180]
10075187c:     	stp	x29, x30, [sp, #0x190]
100751880:     	add	x29, sp, #0x190
100751884:     	mov	x22, x0
100751888:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075188c:     	ldr	x8, [x8, #0x10]
100751890:     	ldr	x8, [x8]
100751894:     	stur	x8, [x29, #-0x68]
100751898:     	ldp	x21, x26, [x2]
10075189c:     	ldr	x19, [x2, #0x10]
1007518a0:     	stp	xzr, xzr, [x29, #-0xc0]
1007518a4:     	stur	xzr, [x29, #-0xb0]
1007518a8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007518ac:     	ldr	x23, [x8, #0x560]
1007518b0:     	cbz	x23, 0x1007518f0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x8c>
1007518b4:     	ldr	x8, [x23]
1007518b8:     	cmp	x8, #0x2
1007518bc:     	b.lt	0x1007518cc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x68>
1007518c0:     	sub	x8, x8, #0x1
1007518c4:     	str	x8, [x23]
1007518c8:     	b	0x1007518f0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x8c>
1007518cc:     	ldr	x9, [x23, #0x10]
1007518d0:     	cbz	x9, 0x100751918 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xb4>
1007518d4:     	subs	x8, x8, #0x1
1007518d8:     	str	x8, [x23]
1007518dc:     	b.ne	0x1007518f0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x8c>
1007518e0:     	ldr	x8, [x23, #0x8]
1007518e4:     	ldr	x8, [x8, #0x30]
1007518e8:     	mov	x0, x23
1007518ec:     	blr	x8
1007518f0:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
1007518f4:     	add	x20, x20, #0x518
1007518f8:     	ldr	x1, [x20]
1007518fc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100751900:     	ldr	x2, [x8, #0xa00]
100751904:     	mov	x0, x22
100751908:     	mov	w3, #0x28               ; =40
10075190c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100751910:     	mov	x23, x0
100751914:     	str	x0, [x20, #0x48]
100751918:     	ldr	x9, [x22, #0x38]
10075191c:     	add	x10, x23, #0x58
100751920:     	ldr	x8, [x9, #0x8]
100751924:     	str	x8, [x23, #0x88]
100751928:     	str	x10, [x9, #0x8]
10075192c:     	cbz	x8, 0x100751978 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x114>
100751930:     	ldrb	w9, [x8, #0x45]
100751934:     	cmp	w9, #0x1
100751938:     	b.eq	0x100751958 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xf4>
10075193c:     	ldr	x9, [x8, #0x38]
100751940:     	ldr	x10, [x8, #0x20]
100751944:     	ldrsw	x11, [x10, #0xa8]
100751948:     	add	x10, x10, x11, lsl #1
10075194c:     	add	x10, x10, #0xb8
100751950:     	cmp	x9, x10
100751954:     	b.lo	0x100751978 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x114>
100751958:     	ldr	x9, [x23, #0x80]
10075195c:     	cbz	x9, 0x100751978 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x114>
100751960:     	ldr	x8, [x8, #0x28]
100751964:     	str	x8, [x9, #0x10]
100751968:     	cbz	x8, 0x100751978 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x114>
10075196c:     	ldr	x9, [x8]
100751970:     	add	x9, x9, #0x1
100751974:     	str	x9, [x8]
100751978:     	str	wzr, [x23, #0x40]
10075197c:     	ldr	x8, [x23]
100751980:     	add	x8, x8, #0x1
100751984:     	str	x8, [x23]
100751988:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075198c:     	ldr	x2, [x8, #0x580]
100751990:     	mov	x0, x22
100751994:     	mov	x1, x21
100751998:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10075199c:     	cbz	x0, 0x100751b64 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x300>
1007519a0:     	mov	x27, x0
1007519a4:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007519a8:     	add	x28, x28, #0xf78
1007519ac:     	ldr	x2, [x28, #0xb0]
1007519b0:     	mov	x0, x22
1007519b4:     	mov	x1, x27
1007519b8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1007519bc:     	mov	x24, x0
1007519c0:     	cbz	x0, 0x100751bc0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x35c>
1007519c4:     	mov	w8, #0x1b               ; =27
1007519c8:     	str	w8, [x23, #0x28]
1007519cc:     	mov	x0, x22
1007519d0:     	mov	x1, x24
1007519d4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007519d8:     	ldr	x8, [x24]
1007519dc:     	subs	x8, x8, #0x1
1007519e0:     	str	x8, [x24]
1007519e4:     	str	x0, [sp, #0x48]
1007519e8:     	b.eq	0x100751bcc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x368>
1007519ec:     	cbz	x0, 0x100751be4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x380>
1007519f0:     	ldr	x2, [x28, #0xb8]
1007519f4:     	mov	x0, x22
1007519f8:     	mov	x1, x27
1007519fc:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100751a00:     	mov	x20, x0
100751a04:     	cbz	x0, 0x100751c10 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x3ac>
100751a08:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100751a0c:     	ldr	x2, [x8, #0x578]
100751a10:     	mov	x0, x22
100751a14:     	mov	x1, x21
100751a18:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100751a1c:     	mov	x24, x0
100751a20:     	str	x20, [sp, #0x40]
100751a24:     	cbz	x0, 0x100751c3c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x3d8>
100751a28:     	ldr	x2, [x28, #0x160]
100751a2c:     	mov	x0, x22
100751a30:     	mov	x1, x24
100751a34:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100751a38:     	mov	x25, x0
100751a3c:     	ldr	x8, [x24]
100751a40:     	subs	x8, x8, #0x1
100751a44:     	str	x8, [x24]
100751a48:     	b.ne	0x100751a5c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1f8>
100751a4c:     	ldr	x8, [x24, #0x8]
100751a50:     	ldr	x8, [x8, #0x30]
100751a54:     	mov	x0, x24
100751a58:     	blr	x8
100751a5c:     	cbz	x25, 0x100751c38 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x3d4>
100751a60:     	ldr	x2, [x28, #0x160]
100751a64:     	mov	x0, x22
100751a68:     	mov	x1, x19
100751a6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100751a70:     	cbz	x0, 0x100751c60 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x3fc>
100751a74:     	mov	x24, x0
100751a78:     	str	x26, [sp, #0x28]
100751a7c:     	mov	w8, #0x1c               ; =28
100751a80:     	str	w8, [x23, #0x28]
100751a84:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100751a88:     	ldr	x2, [x8, #0x670]
100751a8c:     	mov	x0, x22
100751a90:     	mov	x1, x24
100751a94:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100751a98:     	mov	x26, x0
100751a9c:     	ldr	x8, [x24]
100751aa0:     	subs	x8, x8, #0x1
100751aa4:     	str	x8, [x24]
100751aa8:     	b.ne	0x100751abc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x258>
100751aac:     	ldr	x8, [x24, #0x8]
100751ab0:     	ldr	x8, [x8, #0x30]
100751ab4:     	mov	x0, x24
100751ab8:     	blr	x8
100751abc:     	cbz	x26, 0x100751ca8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x444>
100751ac0:     	mov	w8, #0x1c               ; =28
100751ac4:     	str	w8, [x23, #0x28]
100751ac8:     	mov	x0, x22
100751acc:     	mov	x1, x25
100751ad0:     	mov	x2, x26
100751ad4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100751ad8:     	mov	x24, x0
100751adc:     	ldr	x8, [x25]
100751ae0:     	subs	x8, x8, #0x1
100751ae4:     	str	x8, [x25]
100751ae8:     	b.eq	0x100751cec <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x488>
100751aec:     	ldr	x8, [x26]
100751af0:     	subs	x8, x8, #0x1
100751af4:     	str	x8, [x26]
100751af8:     	b.eq	0x100751d0c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x4a8>
100751afc:     	cbz	x24, 0x100751d20 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x4bc>
100751b00:     	bl	0x1007505b0 <_module_var_accessor_backend$services$canvas_collaboration$snapshots$require>
100751b04:     	ldr	x26, [sp, #0x28]
100751b08:     	cbz	x0, 0x100753010 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x17ac>
100751b0c:     	mov	x25, x0
100751b10:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100751b14:     	ldr	x8, [x8, #0x3a0]
100751b18:     	cmp	x24, x8
100751b1c:     	b.eq	0x100751d84 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x520>
100751b20:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100751b24:     	ldr	x8, [x8, #0x380]
100751b28:     	cmp	x24, x8
100751b2c:     	b.eq	0x100751f58 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x6f4>
100751b30:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100751b34:     	ldr	x8, [x8, #0x388]
100751b38:     	cmp	x24, x8
100751b3c:     	b.eq	0x100751f58 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x6f4>
100751b40:     	ldr	x8, [x24, #0x8]
100751b44:     	ldr	x9, [x8, #0x60]
100751b48:     	cbz	x9, 0x100751d48 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x4e4>
100751b4c:     	ldr	x9, [x9, #0x48]
100751b50:     	cbz	x9, 0x100751d48 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x4e4>
100751b54:     	mov	x0, x24
100751b58:     	blr	x9
100751b5c:     	sxtw	x0, w0
100751b60:     	b	0x100751d7c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x518>
100751b64:     	mov	x24, #0x0               ; =0
100751b68:     	mov	x28, #0x0               ; =0
100751b6c:     	ldr	q0, [x22, #0x60]
100751b70:     	stur	q0, [x29, #-0xc0]
100751b74:     	ldr	x8, [x22, #0x70]
100751b78:     	stur	x8, [x29, #-0xb0]
100751b7c:     	stp	xzr, xzr, [x22, #0x68]
100751b80:     	str	xzr, [x22, #0x60]
100751b84:     	str	x8, [sp, #0x80]
100751b88:     	ldur	q0, [x29, #-0xc0]
100751b8c:     	str	q0, [sp, #0x70]
100751b90:     	mov	w25, #0x1b              ; =27
100751b94:     	ldr	q0, [sp, #0x70]
100751b98:     	stur	q0, [x29, #-0xc0]
100751b9c:     	mov	x20, x8
100751ba0:     	stur	x8, [x29, #-0xb0]
100751ba4:     	cbnz	x8, 0x100752a80 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x121c>
100751ba8:     	mov	x0, x23
100751bac:     	mov	x1, x25
100751bb0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100751bb4:     	ldur	x8, [x29, #-0xb0]
100751bb8:     	cbnz	x8, 0x100752ab0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x124c>
100751bbc:     	b	0x100752ad8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1274>
100751bc0:     	mov	x20, #0x0               ; =0
100751bc4:     	mov	x28, #0x0               ; =0
100751bc8:     	b	0x100751bf0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x38c>
100751bcc:     	ldr	x8, [x24, #0x8]
100751bd0:     	ldr	x8, [x8, #0x30]
100751bd4:     	mov	x0, x24
100751bd8:     	blr	x8
100751bdc:     	ldr	x0, [sp, #0x48]
100751be0:     	cbnz	x0, 0x1007519f0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x18c>
100751be4:     	mov	x20, #0x0               ; =0
100751be8:     	mov	x28, #0x0               ; =0
100751bec:     	mov	x24, #0x0               ; =0
100751bf0:     	ldr	q0, [x22, #0x60]
100751bf4:     	stur	q0, [x29, #-0xc0]
100751bf8:     	ldr	x8, [x22, #0x70]
100751bfc:     	stur	x8, [x29, #-0xb0]
100751c00:     	stp	xzr, xzr, [x22, #0x68]
100751c04:     	str	xzr, [x22, #0x60]
100751c08:     	mov	w25, #0x1b              ; =27
100751c0c:     	b	0x1007529f8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1194>
100751c10:     	mov	x28, #0x0               ; =0
100751c14:     	mov	x24, #0x0               ; =0
100751c18:     	ldr	q0, [x22, #0x60]
100751c1c:     	stur	q0, [x29, #-0xc0]
100751c20:     	ldr	x8, [x22, #0x70]
100751c24:     	stur	x8, [x29, #-0xb0]
100751c28:     	stp	xzr, xzr, [x22, #0x68]
100751c2c:     	str	xzr, [x22, #0x60]
100751c30:     	mov	w25, #0x1b              ; =27
100751c34:     	b	0x1007529f4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1190>
100751c38:     	mov	x24, #0x0               ; =0
100751c3c:     	mov	x28, #0x0               ; =0
100751c40:     	ldr	q0, [x22, #0x60]
100751c44:     	stur	q0, [x29, #-0xc0]
100751c48:     	ldr	x8, [x22, #0x70]
100751c4c:     	stur	x8, [x29, #-0xb0]
100751c50:     	stp	xzr, xzr, [x22, #0x68]
100751c54:     	str	xzr, [x22, #0x60]
100751c58:     	mov	w1, #0x1c               ; =28
100751c5c:     	b	0x10075271c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xeb8>
100751c60:     	ldr	q0, [x22, #0x60]
100751c64:     	stur	q0, [x29, #-0xc0]
100751c68:     	ldr	x8, [x22, #0x70]
100751c6c:     	stur	x8, [x29, #-0xb0]
100751c70:     	stp	xzr, xzr, [x22, #0x68]
100751c74:     	str	xzr, [x22, #0x60]
100751c78:     	ldr	x8, [x25]
100751c7c:     	subs	x8, x8, #0x1
100751c80:     	str	x8, [x25]
100751c84:     	b.ne	0x100751c98 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x434>
100751c88:     	ldr	x8, [x25, #0x8]
100751c8c:     	ldr	x8, [x8, #0x30]
100751c90:     	mov	x0, x25
100751c94:     	blr	x8
100751c98:     	mov	x24, #0x0               ; =0
100751c9c:     	mov	x28, #0x0               ; =0
100751ca0:     	mov	w1, #0x1c               ; =28
100751ca4:     	b	0x10075271c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xeb8>
100751ca8:     	ldr	q0, [x22, #0x60]
100751cac:     	stur	q0, [x29, #-0xc0]
100751cb0:     	ldr	x8, [x22, #0x70]
100751cb4:     	stur	x8, [x29, #-0xb0]
100751cb8:     	stp	xzr, xzr, [x22, #0x68]
100751cbc:     	str	xzr, [x22, #0x60]
100751cc0:     	ldr	x8, [x25]
100751cc4:     	subs	x8, x8, #0x1
100751cc8:     	str	x8, [x25]
100751ccc:     	b.ne	0x100751ce0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x47c>
100751cd0:     	ldr	x8, [x25, #0x8]
100751cd4:     	ldr	x8, [x8, #0x30]
100751cd8:     	mov	x0, x25
100751cdc:     	blr	x8
100751ce0:     	mov	x24, #0x0               ; =0
100751ce4:     	mov	x28, #0x0               ; =0
100751ce8:     	b	0x100751d3c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x4d8>
100751cec:     	ldr	x8, [x25, #0x8]
100751cf0:     	ldr	x8, [x8, #0x30]
100751cf4:     	mov	x0, x25
100751cf8:     	blr	x8
100751cfc:     	ldr	x8, [x26]
100751d00:     	subs	x8, x8, #0x1
100751d04:     	str	x8, [x26]
100751d08:     	b.ne	0x100751afc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x298>
100751d0c:     	ldr	x8, [x26, #0x8]
100751d10:     	ldr	x8, [x8, #0x30]
100751d14:     	mov	x0, x26
100751d18:     	blr	x8
100751d1c:     	cbnz	x24, 0x100751b00 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x29c>
100751d20:     	mov	x28, #0x0               ; =0
100751d24:     	ldr	q0, [x22, #0x60]
100751d28:     	stur	q0, [x29, #-0xc0]
100751d2c:     	ldr	x8, [x22, #0x70]
100751d30:     	stur	x8, [x29, #-0xb0]
100751d34:     	stp	xzr, xzr, [x22, #0x68]
100751d38:     	str	xzr, [x22, #0x60]
100751d3c:     	mov	w1, #0x1c               ; =28
100751d40:     	ldr	x26, [sp, #0x28]
100751d44:     	b	0x10075271c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xeb8>
100751d48:     	ldr	x9, [x8, #0x70]
100751d4c:     	cbz	x9, 0x100751d64 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x500>
100751d50:     	ldr	x9, [x9]
100751d54:     	cbz	x9, 0x100751d64 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x500>
100751d58:     	mov	x0, x24
100751d5c:     	blr	x9
100751d60:     	b	0x100751d7c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x518>
100751d64:     	ldr	x8, [x8, #0x68]
100751d68:     	cbz	x8, 0x100751d84 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x520>
100751d6c:     	ldr	x8, [x8]
100751d70:     	cbz	x8, 0x100751d84 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x520>
100751d74:     	mov	x0, x24
100751d78:     	blr	x8
100751d7c:     	cmp	x0, #0x0
100751d80:     	b.le	0x100751f54 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x6f0>
100751d84:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100751d88:     	ldr	x2, [x8, #0x5d0]
100751d8c:     	mov	x0, x22
100751d90:     	mov	x1, x24
100751d94:     	bl	0x100750188 <_LOOKUP_SUBSCRIPT>
100751d98:     	mov	x28, x0
100751d9c:     	cbz	x0, 0x100752700 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xe9c>
100751da0:     	str	x25, [sp, #0x38]
100751da4:     	mov	x0, x22
100751da8:     	mov	w1, #0x3                ; =3
100751dac:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100751db0:     	ldr	x8, [x26]
100751db4:     	add	x8, x8, #0x1
100751db8:     	str	x8, [x26]
100751dbc:     	mov	x20, x0
100751dc0:     	str	x26, [x0, #0x18]
100751dc4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100751dc8:     	add	x8, x8, #0xf78
100751dcc:     	ldr	x2, [x8, #0x160]
100751dd0:     	mov	x0, x22
100751dd4:     	mov	x1, x19
100751dd8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100751ddc:     	cbz	x0, 0x100751edc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x678>
100751de0:     	mov	x25, x0
100751de4:     	mov	w8, #0x1d               ; =29
100751de8:     	str	w8, [x23, #0x28]
100751dec:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100751df0:     	ldr	x2, [x8, #0x678]
100751df4:     	mov	x0, x22
100751df8:     	mov	x1, x25
100751dfc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100751e00:     	mov	x26, x0
100751e04:     	ldr	x8, [x25]
100751e08:     	subs	x8, x8, #0x1
100751e0c:     	str	x8, [x25]
100751e10:     	b.ne	0x100751e24 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x5c0>
100751e14:     	ldr	x8, [x25, #0x8]
100751e18:     	ldr	x8, [x8, #0x30]
100751e1c:     	mov	x0, x25
100751e20:     	blr	x8
100751e24:     	cbz	x26, 0x100751eec <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x688>
100751e28:     	str	x26, [x20, #0x20]
100751e2c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100751e30:     	add	x8, x8, #0xf78
100751e34:     	ldr	x2, [x8, #0x160]
100751e38:     	mov	x0, x22
100751e3c:     	mov	x1, x19
100751e40:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100751e44:     	cbz	x0, 0x100751eec <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x688>
100751e48:     	mov	x25, x0
100751e4c:     	mov	w8, #0x1d               ; =29
100751e50:     	str	w8, [x23, #0x28]
100751e54:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100751e58:     	ldr	x2, [x8, #0x680]
100751e5c:     	mov	x0, x22
100751e60:     	mov	x1, x25
100751e64:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100751e68:     	ldr	x8, [x25]
100751e6c:     	subs	x8, x8, #0x1
100751e70:     	str	x8, [x25]
100751e74:     	b.ne	0x100751e90 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x62c>
100751e78:     	ldr	x8, [x25, #0x8]
100751e7c:     	ldr	x8, [x8, #0x30]
100751e80:     	mov	x26, x0
100751e84:     	mov	x0, x25
100751e88:     	blr	x8
100751e8c:     	mov	x0, x26
100751e90:     	ldr	x26, [sp, #0x28]
100751e94:     	cbz	x0, 0x100751edc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x678>
100751e98:     	str	x0, [x20, #0x28]
100751e9c:     	mov	x0, x28
100751ea0:     	mov	x1, x20
100751ea4:     	bl	0x102432224 <_RICH_COMPARE_EQ_OBJECT_OBJECT_TUPLE>
100751ea8:     	mov	x25, x0
100751eac:     	ldr	x8, [x28]
100751eb0:     	subs	x8, x8, #0x1
100751eb4:     	str	x8, [x28]
100751eb8:     	b.eq	0x100752108 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x8a4>
100751ebc:     	ldr	x8, [x20]
100751ec0:     	subs	x8, x8, #0x1
100751ec4:     	str	x8, [x20]
100751ec8:     	b.eq	0x100752128 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x8c4>
100751ecc:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100751ed0:     	add	x28, x28, #0xf78
100751ed4:     	cbnz	x25, 0x100752144 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x8e0>
100751ed8:     	b	0x1007526fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xe98>
100751edc:     	mov	x8, x22
100751ee0:     	ldr	x9, [x8, #0x60]!
100751ee4:     	stur	x9, [x29, #-0xc0]
100751ee8:     	b	0x100751efc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x698>
100751eec:     	mov	x8, x22
100751ef0:     	ldr	x9, [x8, #0x60]!
100751ef4:     	stur	x9, [x29, #-0xc0]
100751ef8:     	ldr	x26, [sp, #0x28]
100751efc:     	ldp	x9, x10, [x22, #0x68]
100751f00:     	stp	x9, x10, [x29, #-0xb8]
100751f04:     	stp	xzr, xzr, [x8, #0x8]
100751f08:     	str	xzr, [x8]
100751f0c:     	ldr	x8, [x28]
100751f10:     	subs	x8, x8, #0x1
100751f14:     	str	x8, [x28]
100751f18:     	b.ne	0x100751f2c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x6c8>
100751f1c:     	ldr	x8, [x28, #0x8]
100751f20:     	ldr	x8, [x8, #0x30]
100751f24:     	mov	x0, x28
100751f28:     	blr	x8
100751f2c:     	ldr	x8, [x20]
100751f30:     	subs	x8, x8, #0x1
100751f34:     	str	x8, [x20]
100751f38:     	b.ne	0x100751f4c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x6e8>
100751f3c:     	ldr	x8, [x20, #0x8]
100751f40:     	ldr	x8, [x8, #0x30]
100751f44:     	mov	x0, x20
100751f48:     	blr	x8
100751f4c:     	mov	x28, #0x0               ; =0
100751f50:     	b	0x100752718 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xeb4>
100751f54:     	cbnz	x0, 0x1007526fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xe98>
100751f58:     	str	x25, [sp, #0x38]
100751f5c:     	ldr	x8, [x24]
100751f60:     	add	x8, x8, #0x1
100751f64:     	str	x8, [x24]
100751f68:     	mov	x25, x24
100751f6c:     	sub	x11, x29, #0xa0
100751f70:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100751f74:     	add	x8, x8, #0x688
100751f78:     	ldr	x9, [x8, #0x10]
100751f7c:     	mov	w10, #0x1d              ; =29
100751f80:     	str	w10, [x23, #0x28]
100751f84:     	ldr	q0, [x8]
100751f88:     	stur	q0, [x11, #0x8]
100751f8c:     	stur	x25, [x29, #-0xa0]
100751f90:     	stur	x9, [x29, #-0x88]
100751f94:     	sub	x2, x29, #0xa0
100751f98:     	mov	x0, x22
100751f9c:     	ldr	x1, [sp, #0x38]
100751fa0:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100751fa4:     	ldr	x8, [x25]
100751fa8:     	subs	x8, x8, #0x1
100751fac:     	str	x8, [x25]
100751fb0:     	b.ne	0x100751fd0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x76c>
100751fb4:     	ldr	x8, [x25, #0x8]
100751fb8:     	ldr	x8, [x8, #0x30]
100751fbc:     	mov	x26, x0
100751fc0:     	mov	x0, x25
100751fc4:     	blr	x8
100751fc8:     	mov	x0, x26
100751fcc:     	ldr	x26, [sp, #0x28]
100751fd0:     	cbz	x0, 0x1007526fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xe98>
100751fd4:     	ldr	x8, [x0]
100751fd8:     	subs	x8, x8, #0x1
100751fdc:     	str	x8, [x0]
100751fe0:     	b.ne	0x100751ff0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x78c>
100751fe4:     	ldr	x8, [x0, #0x8]
100751fe8:     	ldr	x8, [x8, #0x30]
100751fec:     	blr	x8
100751ff0:     	ldr	x2, [x28, #0x160]
100751ff4:     	mov	x0, x22
100751ff8:     	mov	x1, x19
100751ffc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100752000:     	cbz	x0, 0x1007520c4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x860>
100752004:     	mov	x25, x0
100752008:     	mov	x26, x28
10075200c:     	mov	w8, #0x1e               ; =30
100752010:     	str	w8, [x23, #0x28]
100752014:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100752018:     	ldr	x2, [x8, #0x6a0]
10075201c:     	mov	x0, x22
100752020:     	mov	x1, x25
100752024:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100752028:     	mov	x28, x0
10075202c:     	ldr	x8, [x25]
100752030:     	subs	x8, x8, #0x1
100752034:     	str	x8, [x25]
100752038:     	b.ne	0x10075204c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x7e8>
10075203c:     	ldr	x8, [x25, #0x8]
100752040:     	ldr	x8, [x8, #0x30]
100752044:     	mov	x0, x25
100752048:     	blr	x8
10075204c:     	cbz	x28, 0x1007520e8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x884>
100752050:     	bl	0x1007505b0 <_module_var_accessor_backend$services$canvas_collaboration$snapshots$require>
100752054:     	cbz	x0, 0x10075302c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x17c8>
100752058:     	mov	x20, x0
10075205c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100752060:     	ldr	x1, [x1, #0x238]
100752064:     	mov	x0, x28
100752068:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10075206c:     	cmn	w0, #0x1
100752070:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100752074:     	ldr	x9, [x9, #0x3a0]
100752078:     	b.eq	0x1007520a4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x840>
10075207c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100752080:     	ldr	x8, [x8, #0x380]
100752084:     	cmp	w0, #0x0
100752088:     	csel	x25, x8, x9, eq
10075208c:     	mov	x0, x25
100752090:     	bl	0x100750bb0 <_CHECK_IF_TRUE>
100752094:     	cmp	w0, #0x1
100752098:     	b.eq	0x100752194 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x930>
10075209c:     	cmn	w0, #0x1
1007520a0:     	b.ne	0x1007521e0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x97c>
1007520a4:     	ldr	q0, [x22, #0x60]
1007520a8:     	stur	q0, [x29, #-0xc0]
1007520ac:     	ldr	x8, [x22, #0x70]
1007520b0:     	stur	x8, [x29, #-0xb0]
1007520b4:     	stp	xzr, xzr, [x22, #0x68]
1007520b8:     	str	xzr, [x22, #0x60]
1007520bc:     	mov	w1, #0x1f               ; =31
1007520c0:     	b	0x100751d40 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x4dc>
1007520c4:     	mov	x28, #0x0               ; =0
1007520c8:     	ldr	q0, [x22, #0x60]
1007520cc:     	stur	q0, [x29, #-0xc0]
1007520d0:     	ldr	x8, [x22, #0x70]
1007520d4:     	stur	x8, [x29, #-0xb0]
1007520d8:     	stp	xzr, xzr, [x22, #0x68]
1007520dc:     	str	xzr, [x22, #0x60]
1007520e0:     	mov	w1, #0x1e               ; =30
1007520e4:     	b	0x10075271c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xeb8>
1007520e8:     	ldr	q0, [x22, #0x60]
1007520ec:     	stur	q0, [x29, #-0xc0]
1007520f0:     	ldr	x8, [x22, #0x70]
1007520f4:     	stur	x8, [x29, #-0xb0]
1007520f8:     	stp	xzr, xzr, [x22, #0x68]
1007520fc:     	str	xzr, [x22, #0x60]
100752100:     	mov	w1, #0x1e               ; =30
100752104:     	b	0x100751d40 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x4dc>
100752108:     	ldr	x8, [x28, #0x8]
10075210c:     	ldr	x8, [x8, #0x30]
100752110:     	mov	x0, x28
100752114:     	blr	x8
100752118:     	ldr	x8, [x20]
10075211c:     	subs	x8, x8, #0x1
100752120:     	str	x8, [x20]
100752124:     	b.ne	0x100751ecc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x668>
100752128:     	ldr	x8, [x20, #0x8]
10075212c:     	ldr	x8, [x8, #0x30]
100752130:     	mov	x0, x20
100752134:     	blr	x8
100752138:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10075213c:     	add	x28, x28, #0xf78
100752140:     	cbz	x25, 0x1007526fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xe98>
100752144:     	mov	x0, x25
100752148:     	bl	0x100750bb0 <_CHECK_IF_TRUE>
10075214c:     	cmp	w0, #0x1
100752150:     	b.eq	0x1007521f0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x98c>
100752154:     	cmn	w0, #0x1
100752158:     	b.ne	0x100751f6c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x708>
10075215c:     	ldr	q0, [x22, #0x60]
100752160:     	stur	q0, [x29, #-0xc0]
100752164:     	ldr	x8, [x22, #0x70]
100752168:     	stur	x8, [x29, #-0xb0]
10075216c:     	stp	xzr, xzr, [x22, #0x68]
100752170:     	str	xzr, [x22, #0x60]
100752174:     	ldr	x8, [x25]
100752178:     	subs	x8, x8, #0x1
10075217c:     	str	x8, [x25]
100752180:     	b.ne	0x100751f4c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x6e8>
100752184:     	ldr	x8, [x25, #0x8]
100752188:     	ldr	x8, [x8, #0x30]
10075218c:     	mov	x0, x25
100752190:     	b	0x100751f48 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x6e4>
100752194:     	ldr	x8, [x28]
100752198:     	add	x8, x8, #0x1
10075219c:     	str	x8, [x28]
1007521a0:     	ldr	x0, [x26, #0x10]
1007521a4:     	mov	x1, x28
1007521a8:     	bl	0x10243412c <_RICH_COMPARE_LE_OBJECT_LONG_OBJECT>
1007521ac:     	mov	x25, x0
1007521b0:     	cbz	x0, 0x10075229c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xa38>
1007521b4:     	mov	x0, x25
1007521b8:     	bl	0x100750bb0 <_CHECK_IF_TRUE>
1007521bc:     	str	x25, [sp, #0x38]
1007521c0:     	cbz	w0, 0x1007522d4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xa70>
1007521c4:     	cmn	w0, #0x1
1007521c8:     	b.ne	0x100752538 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xcd4>
1007521cc:     	mov	x8, x22
1007521d0:     	ldr	x9, [x8, #0x60]!
1007521d4:     	stur	x9, [x29, #-0xc0]
1007521d8:     	ldr	x26, [sp, #0x28]
1007521dc:     	b	0x1007525d0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xd6c>
1007521e0:     	ldr	x8, [x25]
1007521e4:     	add	x8, x8, #0x1
1007521e8:     	str	x8, [x25]
1007521ec:     	b	0x10075232c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xac8>
1007521f0:     	ldr	x8, [x25]
1007521f4:     	subs	x8, x8, #0x1
1007521f8:     	str	x8, [x25]
1007521fc:     	b.ne	0x100752210 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x9ac>
100752200:     	ldr	x8, [x25, #0x8]
100752204:     	ldr	x8, [x8, #0x30]
100752208:     	mov	x0, x25
10075220c:     	blr	x8
100752210:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100752214:     	ldr	x2, [x8, #0x5b8]
100752218:     	mov	x0, x22
10075221c:     	mov	x1, x24
100752220:     	bl	0x100750188 <_LOOKUP_SUBSCRIPT>
100752224:     	cbz	x0, 0x1007522b0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xa4c>
100752228:     	mov	x26, x0
10075222c:     	bl	0x10075048c <_module_var_accessor_backend$services$canvas_collaboration$snapshots$time>
100752230:     	cbz	x0, 0x100753048 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x17e4>
100752234:     	mov	x1, x0
100752238:     	mov	w8, #0x1d               ; =29
10075223c:     	str	w8, [x23, #0x28]
100752240:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100752244:     	ldr	x2, [x8, #0x5c8]
100752248:     	mov	x0, x22
10075224c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100752250:     	cbz	x0, 0x100752650 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xdec>
100752254:     	mov	x28, x0
100752258:     	mov	x0, x26
10075225c:     	mov	x1, x28
100752260:     	bl	0x10243a300 <_RICH_COMPARE_GT_OBJECT_OBJECT_OBJECT>
100752264:     	mov	x25, x0
100752268:     	ldr	x8, [x26]
10075226c:     	subs	x8, x8, #0x1
100752270:     	str	x8, [x26]
100752274:     	b.eq	0x1007526bc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xe58>
100752278:     	ldr	x8, [x28]
10075227c:     	subs	x8, x8, #0x1
100752280:     	str	x8, [x28]
100752284:     	b.eq	0x1007526dc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xe78>
100752288:     	ldr	x26, [sp, #0x28]
10075228c:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100752290:     	add	x28, x28, #0xf78
100752294:     	cbnz	x25, 0x100751f6c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x708>
100752298:     	b	0x1007526fc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xe98>
10075229c:     	mov	x8, x22
1007522a0:     	ldr	x9, [x8, #0x60]!
1007522a4:     	stur	x9, [x29, #-0xc0]
1007522a8:     	ldr	x26, [sp, #0x28]
1007522ac:     	b	0x1007525d4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xd70>
1007522b0:     	mov	x28, #0x0               ; =0
1007522b4:     	ldr	q0, [x22, #0x60]
1007522b8:     	stur	q0, [x29, #-0xc0]
1007522bc:     	ldr	x8, [x22, #0x70]
1007522c0:     	stur	x8, [x29, #-0xb0]
1007522c4:     	stp	xzr, xzr, [x22, #0x68]
1007522c8:     	str	xzr, [x22, #0x60]
1007522cc:     	mov	w1, #0x1d               ; =29
1007522d0:     	b	0x100751d40 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x4dc>
1007522d4:     	str	x24, [sp, #0x30]
1007522d8:     	ldr	x8, [x25]
1007522dc:     	add	x8, x8, #0x1
1007522e0:     	str	x8, [x25]
1007522e4:     	ldr	x8, [x28]
1007522e8:     	subs	x8, x8, #0x1
1007522ec:     	str	x8, [x28]
1007522f0:     	b.ne	0x100752304 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xaa0>
1007522f4:     	ldr	x8, [x28, #0x8]
1007522f8:     	ldr	x8, [x8, #0x30]
1007522fc:     	mov	x0, x28
100752300:     	blr	x8
100752304:     	ldr	x9, [sp, #0x38]
100752308:     	ldr	x8, [x9]
10075230c:     	subs	x8, x8, #0x1
100752310:     	str	x8, [x9]
100752314:     	b.ne	0x100752328 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xac4>
100752318:     	ldr	x0, [sp, #0x38]
10075231c:     	ldr	x8, [x0, #0x8]
100752320:     	ldr	x8, [x8, #0x30]
100752324:     	blr	x8
100752328:     	ldr	x24, [sp, #0x30]
10075232c:     	mov	w8, #0x1f               ; =31
100752330:     	str	w8, [x23, #0x28]
100752334:     	stur	x25, [x29, #-0xa0]
100752338:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075233c:     	add	x8, x8, #0x6a8
100752340:     	ldr	q0, [x8]
100752344:     	sub	x8, x29, #0xa0
100752348:     	stur	q0, [x8, #0x8]
10075234c:     	sub	x2, x29, #0xa0
100752350:     	mov	x0, x22
100752354:     	mov	x1, x20
100752358:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10075235c:     	ldr	x8, [x25]
100752360:     	subs	x8, x8, #0x1
100752364:     	str	x8, [x25]
100752368:     	b.ne	0x100752384 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xb20>
10075236c:     	ldr	x8, [x25, #0x8]
100752370:     	ldr	x8, [x8, #0x30]
100752374:     	mov	x26, x0
100752378:     	mov	x0, x25
10075237c:     	blr	x8
100752380:     	mov	x0, x26
100752384:     	ldr	x26, [sp, #0x28]
100752388:     	cbz	x0, 0x100752518 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xcb4>
10075238c:     	ldr	x8, [x0]
100752390:     	subs	x8, x8, #0x1
100752394:     	str	x8, [x0]
100752398:     	b.ne	0x1007523a8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xb44>
10075239c:     	ldr	x8, [x0, #0x8]
1007523a0:     	ldr	x8, [x8, #0x30]
1007523a4:     	blr	x8
1007523a8:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
1007523ac:     	add	x20, x20, #0x628
1007523b0:     	ldr	x26, [x20, #0x90]
1007523b4:     	mov	w0, #0x2                ; =2
1007523b8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007523bc:     	mov	x25, x0
1007523c0:     	mov	x1, x26
1007523c4:     	mov	x2, x28
1007523c8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007523cc:     	mov	x8, x20
1007523d0:     	ldr	x20, [x20, #0x98]
1007523d4:     	ldr	x2, [x8]
1007523d8:     	mov	x0, x22
1007523dc:     	mov	x1, x24
1007523e0:     	bl	0x100750188 <_LOOKUP_SUBSCRIPT>
1007523e4:     	cbz	x0, 0x1007524d8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xc74>
1007523e8:     	mov	x26, x0
1007523ec:     	mov	x0, x22
1007523f0:     	mov	x1, x26
1007523f4:     	mov	x2, x28
1007523f8:     	bl	0x100750188 <_LOOKUP_SUBSCRIPT>
1007523fc:     	mov	x9, x0
100752400:     	ldr	x8, [x26]
100752404:     	subs	x8, x8, #0x1
100752408:     	str	x8, [x26]
10075240c:     	b.ne	0x100752428 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xbc4>
100752410:     	ldr	x8, [x26, #0x8]
100752414:     	ldr	x8, [x8, #0x30]
100752418:     	mov	x0, x26
10075241c:     	mov	x26, x9
100752420:     	blr	x8
100752424:     	mov	x9, x26
100752428:     	cbz	x9, 0x1007524d8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xc74>
10075242c:     	mov	x0, x25
100752430:     	mov	x1, x20
100752434:     	mov	x20, x9
100752438:     	mov	x2, x9
10075243c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100752440:     	ldr	x8, [x20]
100752444:     	subs	x8, x8, #0x1
100752448:     	str	x8, [x20]
10075244c:     	b.ne	0x100752460 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xbfc>
100752450:     	mov	x0, x20
100752454:     	ldr	x8, [x20, #0x8]
100752458:     	ldr	x8, [x8, #0x30]
10075245c:     	blr	x8
100752460:     	mov	w8, #0x1b               ; =27
100752464:     	str	w8, [x23, #0x28]
100752468:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075246c:     	ldr	x2, [x8, #0x638]
100752470:     	mov	x0, x22
100752474:     	ldr	x1, [sp, #0x40]
100752478:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10075247c:     	cbz	x0, 0x100752694 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xe30>
100752480:     	ldr	x8, [x0]
100752484:     	subs	x8, x8, #0x1
100752488:     	str	x8, [x0]
10075248c:     	b.eq	0x100752f84 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1720>
100752490:     	ldr	x8, [x27]
100752494:     	subs	x8, x8, #0x1
100752498:     	str	x8, [x27]
10075249c:     	b.eq	0x100752fa0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x173c>
1007524a0:     	ldr	x9, [sp, #0x48]
1007524a4:     	ldr	x8, [x9]
1007524a8:     	subs	x8, x8, #0x1
1007524ac:     	str	x8, [x9]
1007524b0:     	b.eq	0x100752fc4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1760>
1007524b4:     	ldr	x9, [sp, #0x40]
1007524b8:     	ldr	x8, [x9]
1007524bc:     	subs	x8, x8, #0x1
1007524c0:     	str	x8, [x9]
1007524c4:     	b.eq	0x100752fe8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1784>
1007524c8:     	ldr	x0, [x22, #0x38]
1007524cc:     	bl	0x10074cb90 <_popFrameStack>
1007524d0:     	ldr	x26, [sp, #0x28]
1007524d4:     	b	0x100752ed4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1670>
1007524d8:     	ldr	q0, [x22, #0x60]
1007524dc:     	stur	q0, [x29, #-0xc0]
1007524e0:     	ldr	x8, [x22, #0x70]
1007524e4:     	stur	x8, [x29, #-0xb0]
1007524e8:     	stp	xzr, xzr, [x22, #0x68]
1007524ec:     	str	xzr, [x22, #0x60]
1007524f0:     	ldr	x8, [x25]
1007524f4:     	subs	x8, x8, #0x1
1007524f8:     	str	x8, [x25]
1007524fc:     	b.ne	0x100752510 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xcac>
100752500:     	ldr	x8, [x25, #0x8]
100752504:     	ldr	x8, [x8, #0x30]
100752508:     	mov	x0, x25
10075250c:     	blr	x8
100752510:     	mov	w1, #0x20               ; =32
100752514:     	b	0x100751d40 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x4dc>
100752518:     	ldr	q0, [x22, #0x60]
10075251c:     	stur	q0, [x29, #-0xc0]
100752520:     	ldr	x8, [x22, #0x70]
100752524:     	stur	x8, [x29, #-0xb0]
100752528:     	stp	xzr, xzr, [x22, #0x68]
10075252c:     	str	xzr, [x22, #0x60]
100752530:     	mov	w1, #0x1f               ; =31
100752534:     	b	0x10075271c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xeb8>
100752538:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075253c:     	ldr	x2, [x8, #0x628]
100752540:     	mov	x0, x22
100752544:     	str	x24, [sp, #0x30]
100752548:     	mov	x1, x24
10075254c:     	bl	0x100750188 <_LOOKUP_SUBSCRIPT>
100752550:     	cbz	x0, 0x1007525c0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xd5c>
100752554:     	mov	x25, x0
100752558:     	mov	x0, x22
10075255c:     	mov	x1, x25
100752560:     	bl	0x10256fa2c <_BUILTIN_LEN>
100752564:     	mov	x24, x0
100752568:     	ldr	x8, [x25]
10075256c:     	subs	x8, x8, #0x1
100752570:     	str	x8, [x25]
100752574:     	b.ne	0x100752588 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xd24>
100752578:     	ldr	x8, [x25, #0x8]
10075257c:     	ldr	x8, [x8, #0x30]
100752580:     	mov	x0, x25
100752584:     	blr	x8
100752588:     	cbz	x24, 0x1007525c0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xd5c>
10075258c:     	mov	x0, x28
100752590:     	mov	x1, x24
100752594:     	bl	0x102436590 <_RICH_COMPARE_LT_OBJECT_OBJECT_LONG>
100752598:     	mov	x25, x0
10075259c:     	ldr	x8, [x24]
1007525a0:     	subs	x8, x8, #0x1
1007525a4:     	str	x8, [x24]
1007525a8:     	b.ne	0x1007525bc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xd58>
1007525ac:     	ldr	x8, [x24, #0x8]
1007525b0:     	ldr	x8, [x8, #0x30]
1007525b4:     	mov	x0, x24
1007525b8:     	blr	x8
1007525bc:     	cbnz	x25, 0x1007522e4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xa80>
1007525c0:     	mov	x8, x22
1007525c4:     	ldr	x9, [x8, #0x60]!
1007525c8:     	stur	x9, [x29, #-0xc0]
1007525cc:     	ldp	x26, x24, [sp, #0x28]
1007525d0:     	ldr	x25, [sp, #0x38]
1007525d4:     	ldp	x9, x10, [x22, #0x68]
1007525d8:     	stp	xzr, xzr, [x8, #0x8]
1007525dc:     	str	xzr, [x8]
1007525e0:     	stur	x10, [x29, #-0x90]
1007525e4:     	stp	x9, xzr, [x29, #-0xb8]
1007525e8:     	ldur	q0, [x29, #-0xc0]
1007525ec:     	stur	q0, [x29, #-0xa0]
1007525f0:     	stp	xzr, xzr, [x29, #-0xc0]
1007525f4:     	ldr	x8, [x28]
1007525f8:     	subs	x8, x8, #0x1
1007525fc:     	str	x8, [x28]
100752600:     	b.ne	0x100752614 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xdb0>
100752604:     	ldr	x8, [x28, #0x8]
100752608:     	ldr	x8, [x8, #0x30]
10075260c:     	mov	x0, x28
100752610:     	blr	x8
100752614:     	cbz	x25, 0x100752638 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xdd4>
100752618:     	ldr	x8, [x25]
10075261c:     	subs	x8, x8, #0x1
100752620:     	str	x8, [x25]
100752624:     	b.ne	0x100752638 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xdd4>
100752628:     	ldr	x8, [x25, #0x8]
10075262c:     	ldr	x8, [x8, #0x30]
100752630:     	mov	x0, x25
100752634:     	blr	x8
100752638:     	ldur	q0, [x29, #-0xa0]
10075263c:     	stur	q0, [x29, #-0xc0]
100752640:     	ldur	x8, [x29, #-0x90]
100752644:     	stur	x8, [x29, #-0xb0]
100752648:     	mov	w1, #0x1f               ; =31
10075264c:     	b	0x10075271c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xeb8>
100752650:     	ldr	q0, [x22, #0x60]
100752654:     	stur	q0, [x29, #-0xc0]
100752658:     	ldr	x8, [x22, #0x70]
10075265c:     	stur	x8, [x29, #-0xb0]
100752660:     	stp	xzr, xzr, [x22, #0x68]
100752664:     	str	xzr, [x22, #0x60]
100752668:     	ldr	x8, [x26]
10075266c:     	subs	x8, x8, #0x1
100752670:     	str	x8, [x26]
100752674:     	b.ne	0x100752688 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xe24>
100752678:     	ldr	x8, [x26, #0x8]
10075267c:     	ldr	x8, [x8, #0x30]
100752680:     	mov	x0, x26
100752684:     	blr	x8
100752688:     	mov	x28, #0x0               ; =0
10075268c:     	mov	w1, #0x1d               ; =29
100752690:     	b	0x100751d40 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x4dc>
100752694:     	ldr	q0, [x22, #0x60]
100752698:     	stur	q0, [x29, #-0xc0]
10075269c:     	ldr	x8, [x22, #0x70]
1007526a0:     	stur	x8, [x29, #-0xb0]
1007526a4:     	stp	xzr, xzr, [x22, #0x68]
1007526a8:     	str	xzr, [x22, #0x60]
1007526ac:     	mov	w25, #0x1b              ; =27
1007526b0:     	ldr	x26, [sp, #0x28]
1007526b4:     	ldr	x20, [sp, #0x40]
1007526b8:     	b	0x1007529f4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1190>
1007526bc:     	ldr	x8, [x26, #0x8]
1007526c0:     	ldr	x8, [x8, #0x30]
1007526c4:     	mov	x0, x26
1007526c8:     	blr	x8
1007526cc:     	ldr	x8, [x28]
1007526d0:     	subs	x8, x8, #0x1
1007526d4:     	str	x8, [x28]
1007526d8:     	b.ne	0x100752288 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xa24>
1007526dc:     	ldr	x8, [x28, #0x8]
1007526e0:     	ldr	x8, [x8, #0x30]
1007526e4:     	mov	x0, x28
1007526e8:     	blr	x8
1007526ec:     	ldr	x26, [sp, #0x28]
1007526f0:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007526f4:     	add	x28, x28, #0xf78
1007526f8:     	cbnz	x25, 0x100751f6c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x708>
1007526fc:     	mov	x28, #0x0               ; =0
100752700:     	ldr	q0, [x22, #0x60]
100752704:     	stur	q0, [x29, #-0xc0]
100752708:     	ldr	x8, [x22, #0x70]
10075270c:     	stur	x8, [x29, #-0xb0]
100752710:     	stp	xzr, xzr, [x22, #0x68]
100752714:     	str	xzr, [x22, #0x60]
100752718:     	mov	w1, #0x1d               ; =29
10075271c:     	ldur	q0, [x29, #-0xc0]
100752720:     	str	q0, [sp, #0xb0]
100752724:     	ldur	x8, [x29, #-0xb0]
100752728:     	str	x8, [sp, #0xc0]
10075272c:     	stp	xzr, xzr, [x29, #-0xb8]
100752730:     	stur	xzr, [x29, #-0xc0]
100752734:     	ldr	x9, [x22, #0x140]
100752738:     	cbz	x9, 0x100752748 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xee4>
10075273c:     	ldr	x8, [x9]
100752740:     	add	x8, x8, #0x1
100752744:     	str	x8, [x9]
100752748:     	str	x9, [sp, #0x38]
10075274c:     	ldr	x20, [sp, #0xc0]
100752750:     	mov	x0, x23
100752754:     	bl	0x102443930 <_MAKE_TRACEBACK>
100752758:     	cbz	x20, 0x10075276c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xf08>
10075275c:     	str	x20, [x0, #0x10]
100752760:     	ldr	x8, [x20]
100752764:     	add	x8, x8, #0x1
100752768:     	str	x8, [x20]
10075276c:     	ldr	x8, [sp, #0xc0]
100752770:     	cbz	x8, 0x10075279c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xf38>
100752774:     	ldr	x9, [x8]
100752778:     	subs	x9, x9, #0x1
10075277c:     	str	x9, [x8]
100752780:     	b.ne	0x10075279c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xf38>
100752784:     	ldr	x9, [x8, #0x8]
100752788:     	ldr	x9, [x9, #0x30]
10075278c:     	mov	x20, x0
100752790:     	mov	x0, x8
100752794:     	blr	x9
100752798:     	mov	x0, x20
10075279c:     	str	x0, [sp, #0xc0]
1007527a0:     	add	x1, sp, #0xb0
1007527a4:     	mov	x0, x22
1007527a8:     	bl	0x10075094c <_PUBLISH_CURRENT_EXCEPTION>
1007527ac:     	ldr	x8, [x22, #0x140]
1007527b0:     	ldr	x1, [x8, #0x8]
1007527b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007527b8:     	ldr	x8, [x8, #0xc0]
1007527bc:     	ldr	x2, [x8]
1007527c0:     	mov	x0, x22
1007527c4:     	bl	0x100750a8c <_EXCEPTION_MATCH_BOOL>
1007527c8:     	str	w0, [sp, #0x30]
1007527cc:     	cbz	w0, 0x10075286c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1008>
1007527d0:     	str	x26, [sp, #0x28]
1007527d4:     	ldr	x8, [x22, #0x140]
1007527d8:     	ldr	x9, [x8, #0x8]
1007527dc:     	ldr	x10, [x8, #0x28]
1007527e0:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007527e4:     	ldr	x25, [x25, #0x388]
1007527e8:     	cmp	x10, #0x0
1007527ec:     	csel	x10, x25, x10, eq
1007527f0:     	mov	w11, #0x1b              ; =27
1007527f4:     	str	w11, [x23, #0x28]
1007527f8:     	stp	x9, x8, [x29, #-0x80]
1007527fc:     	stur	x10, [x29, #-0x70]
100752800:     	sub	x2, x29, #0x80
100752804:     	mov	x0, x22
100752808:     	ldr	x20, [sp, #0x40]
10075280c:     	mov	x1, x20
100752810:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100752814:     	cbz	x0, 0x100752890 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x102c>
100752818:     	mov	x26, x0
10075281c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100752820:     	ldr	x8, [x8, #0x3a0]
100752824:     	cmp	x0, x8
100752828:     	b.eq	0x1007528f0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x108c>
10075282c:     	mov	w20, #0x0               ; =0
100752830:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100752834:     	ldr	x8, [x8, #0x380]
100752838:     	cmp	x26, x8
10075283c:     	b.eq	0x1007528f4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1090>
100752840:     	cmp	x26, x25
100752844:     	b.eq	0x1007528f4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1090>
100752848:     	ldr	x8, [x26, #0x8]
10075284c:     	ldr	x9, [x8, #0x60]
100752850:     	cbz	x9, 0x1007528b4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1050>
100752854:     	ldr	x9, [x9, #0x48]
100752858:     	cbz	x9, 0x1007528b4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1050>
10075285c:     	mov	x0, x26
100752860:     	blr	x9
100752864:     	sxtw	x0, w0
100752868:     	b	0x1007528e8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1084>
10075286c:     	sub	x1, x29, #0xc0
100752870:     	mov	x0, x22
100752874:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100752878:     	ldr	x20, [sp, #0x40]
10075287c:     	tbz	w0, #0x0, 0x100752f74 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1710>
100752880:     	mov	w25, #0x0               ; =0
100752884:     	ldur	x8, [x29, #-0xb0]
100752888:     	cbnz	x8, 0x10075296c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1108>
10075288c:     	b	0x100752980 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x111c>
100752890:     	ldr	q0, [x22, #0x60]
100752894:     	stur	q0, [x29, #-0xc0]
100752898:     	ldr	x8, [x22, #0x70]
10075289c:     	stur	x8, [x29, #-0xb0]
1007528a0:     	stp	xzr, xzr, [x22, #0x68]
1007528a4:     	str	xzr, [x22, #0x60]
1007528a8:     	mov	w25, #0x1b              ; =27
1007528ac:     	ldr	x26, [sp, #0x28]
1007528b0:     	b	0x100752980 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x111c>
1007528b4:     	ldr	x9, [x8, #0x70]
1007528b8:     	cbz	x9, 0x1007528d0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x106c>
1007528bc:     	ldr	x9, [x9]
1007528c0:     	cbz	x9, 0x1007528d0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x106c>
1007528c4:     	mov	x0, x26
1007528c8:     	blr	x9
1007528cc:     	b	0x1007528e8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1084>
1007528d0:     	ldr	x8, [x8, #0x68]
1007528d4:     	cbz	x8, 0x1007528f0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x108c>
1007528d8:     	ldr	x8, [x8]
1007528dc:     	cbz	x8, 0x1007528f0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x108c>
1007528e0:     	mov	x0, x26
1007528e4:     	blr	x8
1007528e8:     	cmp	x0, #0x0
1007528ec:     	b.le	0x100752f5c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x16f8>
1007528f0:     	mov	w20, #0x1               ; =1
1007528f4:     	ldr	x8, [x26]
1007528f8:     	subs	x8, x8, #0x1
1007528fc:     	str	x8, [x26]
100752900:     	b.ne	0x100752914 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x10b0>
100752904:     	ldr	x8, [x26, #0x8]
100752908:     	ldr	x8, [x8, #0x30]
10075290c:     	mov	x0, x26
100752910:     	blr	x8
100752914:     	cbz	w20, 0x100752948 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x10e4>
100752918:     	cmn	w20, #0x1
10075291c:     	ldr	x26, [sp, #0x28]
100752920:     	b.ne	0x100752dd0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x156c>
100752924:     	ldr	q0, [x22, #0x60]
100752928:     	stur	q0, [x29, #-0xc0]
10075292c:     	ldr	x8, [x22, #0x70]
100752930:     	stur	x8, [x29, #-0xb0]
100752934:     	stp	xzr, xzr, [x22, #0x68]
100752938:     	str	xzr, [x22, #0x60]
10075293c:     	mov	w25, #0x1b              ; =27
100752940:     	ldr	x20, [sp, #0x40]
100752944:     	b	0x100752980 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x111c>
100752948:     	sub	x1, x29, #0xc0
10075294c:     	mov	x0, x22
100752950:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100752954:     	ldr	x26, [sp, #0x28]
100752958:     	tbz	w0, #0x0, 0x100752ffc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1798>
10075295c:     	mov	w25, #0x0               ; =0
100752960:     	ldr	x20, [sp, #0x40]
100752964:     	ldur	x8, [x29, #-0xb0]
100752968:     	cbz	x8, 0x100752980 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x111c>
10075296c:     	ldr	x9, [x8, #0x18]
100752970:     	cmp	x9, x23
100752974:     	b.ne	0x100752980 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x111c>
100752978:     	ldr	w8, [x8, #0x24]
10075297c:     	str	w8, [x23, #0x28]
100752980:     	ldur	q0, [x29, #-0xc0]
100752984:     	stur	q0, [x29, #-0x80]
100752988:     	ldur	x8, [x29, #-0xb0]
10075298c:     	stur	x8, [x29, #-0x70]
100752990:     	stp	xzr, xzr, [x29, #-0xb8]
100752994:     	stur	xzr, [x29, #-0xc0]
100752998:     	ldr	x0, [x22, #0x140]
10075299c:     	ldr	x8, [sp, #0x38]
1007529a0:     	str	x8, [x22, #0x140]
1007529a4:     	cbz	x0, 0x1007529c4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1160>
1007529a8:     	ldr	x8, [x0]
1007529ac:     	subs	x8, x8, #0x1
1007529b0:     	str	x8, [x0]
1007529b4:     	b.ne	0x1007529c4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1160>
1007529b8:     	ldr	x8, [x0, #0x8]
1007529bc:     	ldr	x8, [x8, #0x30]
1007529c0:     	blr	x8
1007529c4:     	ldur	q0, [x29, #-0x80]
1007529c8:     	str	q0, [sp, #0x90]
1007529cc:     	ldur	x8, [x29, #-0x70]
1007529d0:     	str	x8, [sp, #0xa0]
1007529d4:     	stp	xzr, xzr, [x29, #-0xb8]
1007529d8:     	stur	xzr, [x29, #-0xc0]
1007529dc:     	ldr	w8, [sp, #0x30]
1007529e0:     	cbz	w8, 0x100752d90 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x152c>
1007529e4:     	ldur	q0, [x29, #-0x80]
1007529e8:     	stur	q0, [x29, #-0xc0]
1007529ec:     	ldur	x8, [x29, #-0x70]
1007529f0:     	stur	x8, [x29, #-0xb0]
1007529f4:     	ldr	x0, [sp, #0x48]
1007529f8:     	ldur	q0, [x29, #-0xc0]
1007529fc:     	str	q0, [sp, #0x70]
100752a00:     	ldur	x8, [x29, #-0xb0]
100752a04:     	str	x8, [sp, #0x80]
100752a08:     	stp	xzr, xzr, [x29, #-0xb8]
100752a0c:     	stur	xzr, [x29, #-0xc0]
100752a10:     	ldr	x8, [x27]
100752a14:     	subs	x8, x8, #0x1
100752a18:     	str	x8, [x27]
100752a1c:     	b.ne	0x100752a44 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x11e0>
100752a20:     	ldr	x8, [x27, #0x8]
100752a24:     	ldr	x8, [x8, #0x30]
100752a28:     	mov	x9, x27
100752a2c:     	mov	x27, x24
100752a30:     	mov	x24, x0
100752a34:     	mov	x0, x9
100752a38:     	blr	x8
100752a3c:     	mov	x0, x24
100752a40:     	mov	x24, x27
100752a44:     	cbz	x0, 0x100752a58 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x11f4>
100752a48:     	ldr	x8, [x0]
100752a4c:     	subs	x8, x8, #0x1
100752a50:     	str	x8, [x0]
100752a54:     	b.eq	0x100752d54 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x14f0>
100752a58:     	cbz	x20, 0x100752a6c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1208>
100752a5c:     	ldr	x8, [x20]
100752a60:     	subs	x8, x8, #0x1
100752a64:     	str	x8, [x20]
100752a68:     	b.eq	0x100752d68 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1504>
100752a6c:     	ldr	q0, [sp, #0x70]
100752a70:     	stur	q0, [x29, #-0xc0]
100752a74:     	ldr	x20, [sp, #0x80]
100752a78:     	stur	x20, [x29, #-0xb0]
100752a7c:     	cbz	x20, 0x100751ba8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x344>
100752a80:     	ldr	x8, [x20, #0x18]
100752a84:     	cmp	x8, x23
100752a88:     	b.eq	0x100752adc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1278>
100752a8c:     	mov	x0, x23
100752a90:     	mov	x1, x25
100752a94:     	bl	0x102443930 <_MAKE_TRACEBACK>
100752a98:     	str	x20, [x0, #0x10]
100752a9c:     	ldr	x8, [x20]
100752aa0:     	add	x8, x8, #0x1
100752aa4:     	str	x8, [x20]
100752aa8:     	ldur	x8, [x29, #-0xb0]
100752aac:     	cbz	x8, 0x100752ad8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1274>
100752ab0:     	ldr	x9, [x8]
100752ab4:     	subs	x9, x9, #0x1
100752ab8:     	str	x9, [x8]
100752abc:     	b.ne	0x100752ad8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1274>
100752ac0:     	ldr	x9, [x8, #0x8]
100752ac4:     	ldr	x9, [x9, #0x30]
100752ac8:     	mov	x20, x0
100752acc:     	mov	x0, x8
100752ad0:     	blr	x9
100752ad4:     	mov	x0, x20
100752ad8:     	stur	x0, [x29, #-0xb0]
100752adc:     	stp	x24, x28, [sp, #0x18]
100752ae0:     	stp	x26, x19, [sp, #0x8]
100752ae4:     	str	x21, [sp]
100752ae8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100752aec:     	add	x1, x1, #0xbcc
100752af0:     	mov	x0, x23
100752af4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100752af8:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
100752afc:     	ldr	x0, [x20, #0x560]
100752b00:     	cmp	x23, x0
100752b04:     	b.ne	0x100752b28 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x12c4>
100752b08:     	ldr	x8, [x0]
100752b0c:     	subs	x8, x8, #0x1
100752b10:     	str	x8, [x0]
100752b14:     	b.ne	0x100752b24 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x12c0>
100752b18:     	ldr	x8, [x0, #0x8]
100752b1c:     	ldr	x8, [x8, #0x30]
100752b20:     	blr	x8
100752b24:     	str	xzr, [x20, #0x560]
100752b28:     	ldr	x8, [x22, #0x38]
100752b2c:     	ldr	x9, [x8, #0x8]
100752b30:     	ldp	x23, x9, [x9, #0x28]
100752b34:     	str	x9, [x8, #0x8]
100752b38:     	mov	w8, #-0x1               ; =-1
100752b3c:     	str	w8, [x23, #0x40]
100752b40:     	ldr	x0, [x23, #0x10]
100752b44:     	cbz	x0, 0x100752b5c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x12f8>
100752b48:     	str	xzr, [x23, #0x10]
100752b4c:     	ldr	x8, [x0]
100752b50:     	subs	x8, x8, #0x1
100752b54:     	str	x8, [x0]
100752b58:     	b.eq	0x100752d34 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x14d0>
100752b5c:     	ldr	x8, [x23]
100752b60:     	subs	x8, x8, #0x1
100752b64:     	str	x8, [x23]
100752b68:     	b.ne	0x100752b7c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1318>
100752b6c:     	ldr	x8, [x23, #0x8]
100752b70:     	ldr	x8, [x8, #0x30]
100752b74:     	mov	x0, x23
100752b78:     	blr	x8
100752b7c:     	str	xzr, [x23, #0x88]
100752b80:     	ldur	q0, [x29, #-0xc0]
100752b84:     	str	q0, [sp, #0x50]
100752b88:     	ldur	x8, [x29, #-0xb0]
100752b8c:     	str	x8, [sp, #0x60]
100752b90:     	stp	xzr, xzr, [x29, #-0xc0]
100752b94:     	stur	xzr, [x29, #-0xb0]
100752b98:     	cbz	x24, 0x100752bbc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1358>
100752b9c:     	ldr	x8, [x24]
100752ba0:     	subs	x8, x8, #0x1
100752ba4:     	str	x8, [x24]
100752ba8:     	b.ne	0x100752bbc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1358>
100752bac:     	ldr	x8, [x24, #0x8]
100752bb0:     	ldr	x8, [x8, #0x30]
100752bb4:     	mov	x0, x24
100752bb8:     	blr	x8
100752bbc:     	cbz	x28, 0x100752be0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x137c>
100752bc0:     	ldr	x8, [x28]
100752bc4:     	subs	x8, x8, #0x1
100752bc8:     	str	x8, [x28]
100752bcc:     	b.ne	0x100752be0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x137c>
100752bd0:     	ldr	x8, [x28, #0x8]
100752bd4:     	ldr	x8, [x8, #0x30]
100752bd8:     	mov	x0, x28
100752bdc:     	blr	x8
100752be0:     	ldr	q0, [sp, #0x50]
100752be4:     	stur	q0, [x29, #-0xc0]
100752be8:     	ldr	x8, [sp, #0x60]
100752bec:     	stur	x8, [x29, #-0xb0]
100752bf0:     	ldr	x8, [x21]
100752bf4:     	subs	x8, x8, #0x1
100752bf8:     	str	x8, [x21]
100752bfc:     	b.eq	0x100752ce0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x147c>
100752c00:     	ldr	x8, [x26]
100752c04:     	subs	x8, x8, #0x1
100752c08:     	str	x8, [x26]
100752c0c:     	b.eq	0x100752d00 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x149c>
100752c10:     	ldr	x8, [x19]
100752c14:     	subs	x8, x8, #0x1
100752c18:     	str	x8, [x19]
100752c1c:     	b.eq	0x100752d20 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x14bc>
100752c20:     	ldur	x8, [x29, #-0xb0]
100752c24:     	ldp	x0, x20, [x22, #0x60]
100752c28:     	ldr	x19, [x22, #0x70]
100752c2c:     	ldur	q0, [x29, #-0xc0]
100752c30:     	str	q0, [x22, #0x60]
100752c34:     	str	x8, [x22, #0x70]
100752c38:     	cbz	x0, 0x100752c58 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x13f4>
100752c3c:     	ldr	x8, [x0]
100752c40:     	subs	x8, x8, #0x1
100752c44:     	str	x8, [x0]
100752c48:     	b.ne	0x100752c58 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x13f4>
100752c4c:     	ldr	x8, [x0, #0x8]
100752c50:     	ldr	x8, [x8, #0x30]
100752c54:     	blr	x8
100752c58:     	cbz	x20, 0x100752c7c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1418>
100752c5c:     	ldr	x8, [x20]
100752c60:     	subs	x8, x8, #0x1
100752c64:     	str	x8, [x20]
100752c68:     	b.ne	0x100752c7c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1418>
100752c6c:     	ldr	x8, [x20, #0x8]
100752c70:     	ldr	x8, [x8, #0x30]
100752c74:     	mov	x0, x20
100752c78:     	blr	x8
100752c7c:     	mov	x25, #0x0               ; =0
100752c80:     	cbz	x19, 0x100752ca4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1440>
100752c84:     	ldr	x8, [x19]
100752c88:     	subs	x8, x8, #0x1
100752c8c:     	str	x8, [x19]
100752c90:     	b.ne	0x100752ca4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1440>
100752c94:     	ldr	x8, [x19, #0x8]
100752c98:     	ldr	x8, [x8, #0x30]
100752c9c:     	mov	x0, x19
100752ca0:     	blr	x8
100752ca4:     	ldur	x8, [x29, #-0x68]
100752ca8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100752cac:     	ldr	x9, [x9, #0x10]
100752cb0:     	ldr	x9, [x9]
100752cb4:     	cmp	x9, x8
100752cb8:     	b.ne	0x100753028 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x17c4>
100752cbc:     	mov	x0, x25
100752cc0:     	ldp	x29, x30, [sp, #0x190]
100752cc4:     	ldp	x20, x19, [sp, #0x180]
100752cc8:     	ldp	x22, x21, [sp, #0x170]
100752ccc:     	ldp	x24, x23, [sp, #0x160]
100752cd0:     	ldp	x26, x25, [sp, #0x150]
100752cd4:     	ldp	x28, x27, [sp, #0x140]
100752cd8:     	add	sp, sp, #0x1a0
100752cdc:     	ret
100752ce0:     	ldr	x8, [x21, #0x8]
100752ce4:     	ldr	x8, [x8, #0x30]
100752ce8:     	mov	x0, x21
100752cec:     	blr	x8
100752cf0:     	ldr	x8, [x26]
100752cf4:     	subs	x8, x8, #0x1
100752cf8:     	str	x8, [x26]
100752cfc:     	b.ne	0x100752c10 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x13ac>
100752d00:     	ldr	x8, [x26, #0x8]
100752d04:     	ldr	x8, [x8, #0x30]
100752d08:     	mov	x0, x26
100752d0c:     	blr	x8
100752d10:     	ldr	x8, [x19]
100752d14:     	subs	x8, x8, #0x1
100752d18:     	str	x8, [x19]
100752d1c:     	b.ne	0x100752c20 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x13bc>
100752d20:     	ldr	x8, [x19, #0x8]
100752d24:     	ldr	x8, [x8, #0x30]
100752d28:     	mov	x0, x19
100752d2c:     	blr	x8
100752d30:     	b	0x100752c20 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x13bc>
100752d34:     	ldr	x8, [x0, #0x8]
100752d38:     	ldr	x8, [x8, #0x30]
100752d3c:     	blr	x8
100752d40:     	ldr	x8, [x23]
100752d44:     	subs	x8, x8, #0x1
100752d48:     	str	x8, [x23]
100752d4c:     	b.ne	0x100752b7c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1318>
100752d50:     	b	0x100752b6c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1308>
100752d54:     	ldr	x8, [x0, #0x8]
100752d58:     	ldr	x8, [x8, #0x30]
100752d5c:     	blr	x8
100752d60:     	cbnz	x20, 0x100752a5c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x11f8>
100752d64:     	b	0x100752a6c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1208>
100752d68:     	ldr	x8, [x20, #0x8]
100752d6c:     	ldr	x8, [x8, #0x30]
100752d70:     	mov	x0, x20
100752d74:     	blr	x8
100752d78:     	ldr	q0, [sp, #0x70]
100752d7c:     	stur	q0, [x29, #-0xc0]
100752d80:     	ldr	x20, [sp, #0x80]
100752d84:     	stur	x20, [x29, #-0xb0]
100752d88:     	cbnz	x20, 0x100752a80 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x121c>
100752d8c:     	b	0x100751ba8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x344>
100752d90:     	mov	w8, #0x1b               ; =27
100752d94:     	str	w8, [x23, #0x28]
100752d98:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100752d9c:     	ldr	x2, [x8, #0x638]
100752da0:     	mov	x0, x22
100752da4:     	mov	x1, x20
100752da8:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100752dac:     	cbz	x0, 0x100752e4c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x15e8>
100752db0:     	ldr	x8, [x0]
100752db4:     	subs	x8, x8, #0x1
100752db8:     	str	x8, [x0]
100752dbc:     	b.ne	0x1007529e4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1180>
100752dc0:     	ldr	x8, [x0, #0x8]
100752dc4:     	ldr	x8, [x8, #0x30]
100752dc8:     	blr	x8
100752dcc:     	b	0x1007529e4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1180>
100752dd0:     	ldr	x0, [x22, #0x140]
100752dd4:     	ldp	x8, x20, [sp, #0x38]
100752dd8:     	str	x8, [x22, #0x140]
100752ddc:     	cbz	x0, 0x100752dfc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1598>
100752de0:     	ldr	x8, [x0]
100752de4:     	subs	x8, x8, #0x1
100752de8:     	str	x8, [x0]
100752dec:     	b.ne	0x100752dfc <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1598>
100752df0:     	ldr	x8, [x0, #0x8]
100752df4:     	ldr	x8, [x8, #0x30]
100752df8:     	blr	x8
100752dfc:     	ldr	x0, [x22, #0x38]
100752e00:     	bl	0x10074cb90 <_popFrameStack>
100752e04:     	ldr	x8, [x27]
100752e08:     	subs	x8, x8, #0x1
100752e0c:     	str	x8, [x27]
100752e10:     	b.eq	0x100752e74 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1610>
100752e14:     	ldr	x0, [sp, #0x48]
100752e18:     	ldr	x8, [x0]
100752e1c:     	subs	x8, x8, #0x1
100752e20:     	str	x8, [x0]
100752e24:     	b.eq	0x100752e98 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1634>
100752e28:     	ldr	x8, [x20]
100752e2c:     	subs	x8, x8, #0x1
100752e30:     	str	x8, [x20]
100752e34:     	b.eq	0x100752eb4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1650>
100752e38:     	ldr	x8, [x25]
100752e3c:     	add	x8, x8, #0x1
100752e40:     	str	x8, [x25]
100752e44:     	cbnz	x24, 0x100752ed4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1670>
100752e48:     	b	0x100752ef4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1690>
100752e4c:     	ldr	q0, [x22, #0x60]
100752e50:     	stur	q0, [x29, #-0xc0]
100752e54:     	ldr	x8, [x22, #0x70]
100752e58:     	stur	x8, [x29, #-0xb0]
100752e5c:     	stp	xzr, xzr, [x22, #0x68]
100752e60:     	str	xzr, [x22, #0x60]
100752e64:     	add	x0, sp, #0x90
100752e68:     	bl	0x100750c70 <_RELEASE_ERROR_OCCURRED_STATE>
100752e6c:     	mov	w25, #0x1b              ; =27
100752e70:     	b	0x1007529f4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1190>
100752e74:     	ldr	x8, [x27, #0x8]
100752e78:     	ldr	x8, [x8, #0x30]
100752e7c:     	mov	x0, x27
100752e80:     	blr	x8
100752e84:     	ldr	x0, [sp, #0x48]
100752e88:     	ldr	x8, [x0]
100752e8c:     	subs	x8, x8, #0x1
100752e90:     	str	x8, [x0]
100752e94:     	b.ne	0x100752e28 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x15c4>
100752e98:     	ldr	x8, [x0, #0x8]
100752e9c:     	ldr	x8, [x8, #0x30]
100752ea0:     	blr	x8
100752ea4:     	ldr	x8, [x20]
100752ea8:     	subs	x8, x8, #0x1
100752eac:     	str	x8, [x20]
100752eb0:     	b.ne	0x100752e38 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x15d4>
100752eb4:     	ldr	x8, [x20, #0x8]
100752eb8:     	ldr	x8, [x8, #0x30]
100752ebc:     	mov	x0, x20
100752ec0:     	blr	x8
100752ec4:     	ldr	x8, [x25]
100752ec8:     	add	x8, x8, #0x1
100752ecc:     	str	x8, [x25]
100752ed0:     	cbz	x24, 0x100752ef4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1690>
100752ed4:     	ldr	x8, [x24]
100752ed8:     	subs	x8, x8, #0x1
100752edc:     	str	x8, [x24]
100752ee0:     	b.ne	0x100752ef4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1690>
100752ee4:     	ldr	x8, [x24, #0x8]
100752ee8:     	ldr	x8, [x8, #0x30]
100752eec:     	mov	x0, x24
100752ef0:     	blr	x8
100752ef4:     	cbz	x28, 0x100752f18 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x16b4>
100752ef8:     	ldr	x8, [x28]
100752efc:     	subs	x8, x8, #0x1
100752f00:     	str	x8, [x28]
100752f04:     	b.ne	0x100752f18 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x16b4>
100752f08:     	ldr	x8, [x28, #0x8]
100752f0c:     	ldr	x8, [x8, #0x30]
100752f10:     	mov	x0, x28
100752f14:     	blr	x8
100752f18:     	ldr	x8, [x21]
100752f1c:     	subs	x8, x8, #0x1
100752f20:     	str	x8, [x21]
100752f24:     	b.ne	0x100752f38 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x16d4>
100752f28:     	ldr	x8, [x21, #0x8]
100752f2c:     	ldr	x8, [x8, #0x30]
100752f30:     	mov	x0, x21
100752f34:     	blr	x8
100752f38:     	ldr	x8, [x26]
100752f3c:     	subs	x8, x8, #0x1
100752f40:     	str	x8, [x26]
100752f44:     	b.ne	0x100752c84 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1420>
100752f48:     	ldr	x8, [x26, #0x8]
100752f4c:     	ldr	x8, [x8, #0x30]
100752f50:     	mov	x0, x26
100752f54:     	blr	x8
100752f58:     	b	0x100752c84 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1420>
100752f5c:     	csetm	w20, ne
100752f60:     	ldr	x8, [x26]
100752f64:     	subs	x8, x8, #0x1
100752f68:     	str	x8, [x26]
100752f6c:     	b.ne	0x100752914 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x10b0>
100752f70:     	b	0x100752904 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x10a0>
100752f74:     	mov	w25, #0x1b              ; =27
100752f78:     	ldur	x8, [x29, #-0xb0]
100752f7c:     	cbnz	x8, 0x10075296c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1108>
100752f80:     	b	0x100752980 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x111c>
100752f84:     	ldr	x8, [x0, #0x8]
100752f88:     	ldr	x8, [x8, #0x30]
100752f8c:     	blr	x8
100752f90:     	ldr	x8, [x27]
100752f94:     	subs	x8, x8, #0x1
100752f98:     	str	x8, [x27]
100752f9c:     	b.ne	0x1007524a0 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xc3c>
100752fa0:     	ldr	x8, [x27, #0x8]
100752fa4:     	ldr	x8, [x8, #0x30]
100752fa8:     	mov	x0, x27
100752fac:     	blr	x8
100752fb0:     	ldr	x9, [sp, #0x48]
100752fb4:     	ldr	x8, [x9]
100752fb8:     	subs	x8, x8, #0x1
100752fbc:     	str	x8, [x9]
100752fc0:     	b.ne	0x1007524b4 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xc50>
100752fc4:     	ldr	x0, [sp, #0x48]
100752fc8:     	ldr	x8, [x0, #0x8]
100752fcc:     	ldr	x8, [x8, #0x30]
100752fd0:     	blr	x8
100752fd4:     	ldr	x9, [sp, #0x40]
100752fd8:     	ldr	x8, [x9]
100752fdc:     	subs	x8, x8, #0x1
100752fe0:     	str	x8, [x9]
100752fe4:     	b.ne	0x1007524c8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xc64>
100752fe8:     	ldr	x0, [sp, #0x40]
100752fec:     	ldr	x8, [x0, #0x8]
100752ff0:     	ldr	x8, [x8, #0x30]
100752ff4:     	blr	x8
100752ff8:     	b	0x1007524c8 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xc64>
100752ffc:     	mov	w25, #0x1b              ; =27
100753000:     	ldr	x20, [sp, #0x40]
100753004:     	ldur	x8, [x29, #-0xb0]
100753008:     	cbnz	x8, 0x10075296c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x1108>
10075300c:     	b	0x100752980 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x111c>
100753010:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100753014:     	ldr	x2, [x8, #0x5d8]
100753018:     	sub	x1, x29, #0xc0
10075301c:     	mov	x0, x22
100753020:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100753024:     	b	0x100751f4c <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x6e8>
100753028:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10075302c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100753030:     	ldr	x2, [x8, #0x5d8]
100753034:     	sub	x1, x29, #0xc0
100753038:     	mov	x0, x22
10075303c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100753040:     	mov	w1, #0x1f               ; =31
100753044:     	b	0x100751d40 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0x4dc>
100753048:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075304c:     	ldr	x2, [x8, #0x5c0]
100753050:     	sub	x1, x29, #0xc0
100753054:     	mov	x0, x22
100753058:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10075305c:     	ldr	x8, [x26]
100753060:     	subs	x8, x8, #0x1
100753064:     	str	x8, [x26]
100753068:     	b.ne	0x100752688 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xe24>
10075306c:     	b	0x100752678 <_impl_backend$services$canvas_collaboration$snapshots$$$function__3_read+0xe14>

