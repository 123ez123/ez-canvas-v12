; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.cli_providers.cli_image_inputs
; NOT original source code.

00000001007ededc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls>:
1007ededc:     	sub	sp, sp, #0x120
1007edee0:     	stp	x28, x27, [sp, #0xc0]
1007edee4:     	stp	x26, x25, [sp, #0xd0]
1007edee8:     	stp	x24, x23, [sp, #0xe0]
1007edeec:     	stp	x22, x21, [sp, #0xf0]
1007edef0:     	stp	x20, x19, [sp, #0x100]
1007edef4:     	stp	x29, x30, [sp, #0x110]
1007edef8:     	add	x29, sp, #0x110
1007edefc:     	mov	x21, x0
1007edf00:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007edf04:     	ldr	x8, [x8, #0x10]
1007edf08:     	ldr	x8, [x8]
1007edf0c:     	stur	x8, [x29, #-0x60]
1007edf10:     	ldp	x20, x19, [x2]
1007edf14:     	stp	xzr, xzr, [sp, #0x70]
1007edf18:     	str	xzr, [sp, #0x80]
1007edf1c:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
1007edf20:     	ldr	x23, [x26, #0x178]
1007edf24:     	cbz	x23, 0x1007edf64 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x88>
1007edf28:     	ldr	x8, [x23]
1007edf2c:     	cmp	x8, #0x2
1007edf30:     	b.lt	0x1007edf40 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x64>
1007edf34:     	sub	x8, x8, #0x1
1007edf38:     	str	x8, [x23]
1007edf3c:     	b	0x1007edf64 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x88>
1007edf40:     	ldr	x9, [x23, #0x10]
1007edf44:     	cbz	x9, 0x1007edf8c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xb0>
1007edf48:     	subs	x8, x8, #0x1
1007edf4c:     	str	x8, [x23]
1007edf50:     	b.ne	0x1007edf64 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x88>
1007edf54:     	ldr	x8, [x23, #0x8]
1007edf58:     	ldr	x8, [x8, #0x30]
1007edf5c:     	mov	x0, x23
1007edf60:     	blr	x8
1007edf64:     	adrp	x22, 0x102604000 <__MergedGlobals.83+0x480>
1007edf68:     	add	x22, x22, #0x160
1007edf6c:     	ldr	x1, [x22]
1007edf70:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007edf74:     	ldr	x2, [x8, #0xac0]
1007edf78:     	mov	x0, x21
1007edf7c:     	mov	w3, #0x18               ; =24
1007edf80:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007edf84:     	mov	x23, x0
1007edf88:     	str	x0, [x22, #0x18]
1007edf8c:     	ldr	x9, [x21, #0x38]
1007edf90:     	add	x10, x23, #0x58
1007edf94:     	ldr	x8, [x9, #0x8]
1007edf98:     	str	x8, [x23, #0x88]
1007edf9c:     	str	x10, [x9, #0x8]
1007edfa0:     	cbz	x8, 0x1007edfec <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x110>
1007edfa4:     	ldrb	w9, [x8, #0x45]
1007edfa8:     	cmp	w9, #0x1
1007edfac:     	b.eq	0x1007edfcc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xf0>
1007edfb0:     	ldr	x9, [x8, #0x38]
1007edfb4:     	ldr	x10, [x8, #0x20]
1007edfb8:     	ldrsw	x11, [x10, #0xa8]
1007edfbc:     	add	x10, x10, x11, lsl #1
1007edfc0:     	add	x10, x10, #0xb8
1007edfc4:     	cmp	x9, x10
1007edfc8:     	b.lo	0x1007edfec <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x110>
1007edfcc:     	ldr	x9, [x23, #0x80]
1007edfd0:     	cbz	x9, 0x1007edfec <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x110>
1007edfd4:     	ldr	x8, [x8, #0x28]
1007edfd8:     	str	x8, [x9, #0x10]
1007edfdc:     	cbz	x8, 0x1007edfec <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x110>
1007edfe0:     	ldr	x9, [x8]
1007edfe4:     	add	x9, x9, #0x1
1007edfe8:     	str	x9, [x8]
1007edfec:     	str	wzr, [x23, #0x40]
1007edff0:     	ldr	x8, [x23]
1007edff4:     	add	x8, x8, #0x1
1007edff8:     	str	x8, [x23]
1007edffc:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007ee000:     	add	x28, x28, #0xf78
1007ee004:     	ldr	x2, [x28, #0x160]
1007ee008:     	mov	x0, x21
1007ee00c:     	mov	x1, x20
1007ee010:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007ee014:     	cbz	x0, 0x1007ee050 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x174>
1007ee018:     	mov	x24, x0
1007ee01c:     	mov	w8, #0x14               ; =20
1007ee020:     	str	w8, [x23, #0x28]
1007ee024:     	mov	x0, x21
1007ee028:     	mov	x1, x24
1007ee02c:     	mov	x2, x19
1007ee030:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007ee034:     	mov	x22, x0
1007ee038:     	ldr	x8, [x24]
1007ee03c:     	subs	x8, x8, #0x1
1007ee040:     	str	x8, [x24]
1007ee044:     	b.eq	0x1007ee0a8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x1cc>
1007ee048:     	cbnz	x22, 0x1007ee0bc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x1e0>
1007ee04c:     	b	0x1007ee054 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x178>
1007ee050:     	mov	x22, #0x0               ; =0
1007ee054:     	ldr	q0, [x21, #0x60]
1007ee058:     	str	q0, [sp, #0x70]
1007ee05c:     	ldr	x8, [x21, #0x70]
1007ee060:     	str	x8, [sp, #0x80]
1007ee064:     	stp	xzr, xzr, [x21, #0x68]
1007ee068:     	str	xzr, [x21, #0x60]
1007ee06c:     	mov	w1, #0x14               ; =20
1007ee070:     	mov	x24, x8
1007ee074:     	cbz	x8, 0x1007ee224 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x348>
1007ee078:     	ldr	x8, [x24, #0x18]
1007ee07c:     	cmp	x8, x23
1007ee080:     	b.eq	0x1007ee260 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x384>
1007ee084:     	mov	x0, x23
1007ee088:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007ee08c:     	str	x24, [x0, #0x10]
1007ee090:     	ldr	x8, [x24]
1007ee094:     	add	x8, x8, #0x1
1007ee098:     	str	x8, [x24]
1007ee09c:     	ldr	x8, [sp, #0x80]
1007ee0a0:     	cbnz	x8, 0x1007ee234 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x358>
1007ee0a4:     	b	0x1007ee25c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x380>
1007ee0a8:     	ldr	x8, [x24, #0x8]
1007ee0ac:     	ldr	x8, [x8, #0x30]
1007ee0b0:     	mov	x0, x24
1007ee0b4:     	blr	x8
1007ee0b8:     	cbz	x22, 0x1007ee054 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x178>
1007ee0bc:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ee0c0:     	ldr	x27, [x27, #0x3a0]
1007ee0c4:     	cmp	x22, x27
1007ee0c8:     	b.eq	0x1007ee118 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x23c>
1007ee0cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ee0d0:     	ldr	x8, [x8, #0x380]
1007ee0d4:     	cmp	x22, x8
1007ee0d8:     	b.eq	0x1007ee1b4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x2d8>
1007ee0dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ee0e0:     	ldr	x8, [x8, #0x388]
1007ee0e4:     	cmp	x22, x8
1007ee0e8:     	b.eq	0x1007ee1b4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x2d8>
1007ee0ec:     	ldr	x8, [x22, #0x8]
1007ee0f0:     	ldr	x9, [x8, #0x60]
1007ee0f4:     	cbz	x9, 0x1007ee120 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x244>
1007ee0f8:     	ldr	x9, [x9, #0x48]
1007ee0fc:     	cbz	x9, 0x1007ee120 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x244>
1007ee100:     	mov	x0, x22
1007ee104:     	blr	x9
1007ee108:     	sxtw	x0, w0
1007ee10c:     	cmp	x0, #0x0
1007ee110:     	b.gt	0x1007ee1e4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x308>
1007ee114:     	b	0x1007ee164 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x288>
1007ee118:     	mov	x22, x27
1007ee11c:     	b	0x1007ee1e4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x308>
1007ee120:     	ldr	x9, [x8, #0x70]
1007ee124:     	cbz	x9, 0x1007ee144 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x268>
1007ee128:     	ldr	x9, [x9]
1007ee12c:     	cbz	x9, 0x1007ee144 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x268>
1007ee130:     	mov	x0, x22
1007ee134:     	blr	x9
1007ee138:     	cmp	x0, #0x0
1007ee13c:     	b.gt	0x1007ee1e4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x308>
1007ee140:     	b	0x1007ee164 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x288>
1007ee144:     	ldr	x8, [x8, #0x68]
1007ee148:     	cbz	x8, 0x1007ee1e4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x308>
1007ee14c:     	ldr	x8, [x8]
1007ee150:     	cbz	x8, 0x1007ee1e4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x308>
1007ee154:     	mov	x0, x22
1007ee158:     	blr	x8
1007ee15c:     	cmp	x0, #0x0
1007ee160:     	b.gt	0x1007ee1e4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x308>
1007ee164:     	cbz	x0, 0x1007ee1b4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x2d8>
1007ee168:     	ldr	q0, [x21, #0x60]
1007ee16c:     	str	q0, [sp, #0x70]
1007ee170:     	ldr	x8, [x21, #0x70]
1007ee174:     	str	x8, [sp, #0x80]
1007ee178:     	stp	xzr, xzr, [x21, #0x68]
1007ee17c:     	str	xzr, [x21, #0x60]
1007ee180:     	ldr	x8, [x22]
1007ee184:     	subs	x8, x8, #0x1
1007ee188:     	str	x8, [x22]
1007ee18c:     	b.ne	0x1007ee1a0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x2c4>
1007ee190:     	ldr	x8, [x22, #0x8]
1007ee194:     	ldr	x8, [x8, #0x30]
1007ee198:     	mov	x0, x22
1007ee19c:     	blr	x8
1007ee1a0:     	mov	x22, #0x0               ; =0
1007ee1a4:     	mov	w1, #0x14               ; =20
1007ee1a8:     	ldr	x24, [sp, #0x80]
1007ee1ac:     	cbnz	x24, 0x1007ee078 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x19c>
1007ee1b0:     	b	0x1007ee224 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x348>
1007ee1b4:     	ldr	x8, [x22]
1007ee1b8:     	subs	x8, x8, #0x1
1007ee1bc:     	str	x8, [x22]
1007ee1c0:     	b.ne	0x1007ee1d4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x2f8>
1007ee1c4:     	ldr	x8, [x22, #0x8]
1007ee1c8:     	ldr	x8, [x8, #0x30]
1007ee1cc:     	mov	x0, x22
1007ee1d0:     	blr	x8
1007ee1d4:     	mov	x0, x21
1007ee1d8:     	mov	x1, #0x0                ; =0
1007ee1dc:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1007ee1e0:     	mov	x22, x0
1007ee1e4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ee1e8:     	ldr	x1, [x1, #0x230]
1007ee1ec:     	mov	x0, x22
1007ee1f0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007ee1f4:     	cbz	w0, 0x1007ee5dc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x700>
1007ee1f8:     	cmn	w0, #0x1
1007ee1fc:     	b.ne	0x1007ee480 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x5a4>
1007ee200:     	ldr	q0, [x21, #0x60]
1007ee204:     	str	q0, [sp, #0x70]
1007ee208:     	ldr	x8, [x21, #0x70]
1007ee20c:     	str	x8, [sp, #0x80]
1007ee210:     	stp	xzr, xzr, [x21, #0x68]
1007ee214:     	str	xzr, [x21, #0x60]
1007ee218:     	mov	w1, #0x15               ; =21
1007ee21c:     	mov	x24, x8
1007ee220:     	cbnz	x8, 0x1007ee078 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x19c>
1007ee224:     	mov	x0, x23
1007ee228:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007ee22c:     	ldr	x8, [sp, #0x80]
1007ee230:     	cbz	x8, 0x1007ee25c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x380>
1007ee234:     	ldr	x9, [x8]
1007ee238:     	subs	x9, x9, #0x1
1007ee23c:     	str	x9, [x8]
1007ee240:     	b.ne	0x1007ee25c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x380>
1007ee244:     	ldr	x9, [x8, #0x8]
1007ee248:     	ldr	x9, [x9, #0x30]
1007ee24c:     	mov	x24, x0
1007ee250:     	mov	x0, x8
1007ee254:     	blr	x9
1007ee258:     	mov	x0, x24
1007ee25c:     	str	x0, [sp, #0x80]
1007ee260:     	stp	x19, x22, [sp, #0x8]
1007ee264:     	str	x20, [sp]
1007ee268:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007ee26c:     	add	x1, x1, #0x97d
1007ee270:     	mov	x0, x23
1007ee274:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007ee278:     	ldr	x0, [x26, #0x178]
1007ee27c:     	cmp	x23, x0
1007ee280:     	b.ne	0x1007ee2a4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x3c8>
1007ee284:     	ldr	x8, [x0]
1007ee288:     	subs	x8, x8, #0x1
1007ee28c:     	str	x8, [x0]
1007ee290:     	b.ne	0x1007ee2a0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x3c4>
1007ee294:     	ldr	x8, [x0, #0x8]
1007ee298:     	ldr	x8, [x8, #0x30]
1007ee29c:     	blr	x8
1007ee2a0:     	str	xzr, [x26, #0x178]
1007ee2a4:     	ldr	x8, [x21, #0x38]
1007ee2a8:     	ldr	x9, [x8, #0x8]
1007ee2ac:     	ldp	x23, x9, [x9, #0x28]
1007ee2b0:     	str	x9, [x8, #0x8]
1007ee2b4:     	mov	w8, #-0x1               ; =-1
1007ee2b8:     	str	w8, [x23, #0x40]
1007ee2bc:     	ldr	x0, [x23, #0x10]
1007ee2c0:     	cbz	x0, 0x1007ee2d8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x3fc>
1007ee2c4:     	str	xzr, [x23, #0x10]
1007ee2c8:     	ldr	x8, [x0]
1007ee2cc:     	subs	x8, x8, #0x1
1007ee2d0:     	str	x8, [x0]
1007ee2d4:     	b.eq	0x1007ee460 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x584>
1007ee2d8:     	ldr	x8, [x23]
1007ee2dc:     	subs	x8, x8, #0x1
1007ee2e0:     	str	x8, [x23]
1007ee2e4:     	b.ne	0x1007ee2f8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x41c>
1007ee2e8:     	ldr	x8, [x23, #0x8]
1007ee2ec:     	ldr	x8, [x8, #0x30]
1007ee2f0:     	mov	x0, x23
1007ee2f4:     	blr	x8
1007ee2f8:     	str	xzr, [x23, #0x88]
1007ee2fc:     	ldr	q0, [sp, #0x70]
1007ee300:     	str	q0, [sp, #0x30]
1007ee304:     	ldr	x8, [sp, #0x80]
1007ee308:     	str	x8, [sp, #0x40]
1007ee30c:     	stp	xzr, xzr, [sp, #0x70]
1007ee310:     	str	xzr, [sp, #0x80]
1007ee314:     	cbz	x22, 0x1007ee338 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x45c>
1007ee318:     	ldr	x8, [x22]
1007ee31c:     	subs	x8, x8, #0x1
1007ee320:     	str	x8, [x22]
1007ee324:     	b.ne	0x1007ee338 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x45c>
1007ee328:     	ldr	x8, [x22, #0x8]
1007ee32c:     	ldr	x8, [x8, #0x30]
1007ee330:     	mov	x0, x22
1007ee334:     	blr	x8
1007ee338:     	ldr	q0, [sp, #0x30]
1007ee33c:     	str	q0, [sp, #0x70]
1007ee340:     	ldr	x8, [sp, #0x40]
1007ee344:     	str	x8, [sp, #0x80]
1007ee348:     	ldr	x8, [x20]
1007ee34c:     	subs	x8, x8, #0x1
1007ee350:     	str	x8, [x20]
1007ee354:     	b.eq	0x1007ee42c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x550>
1007ee358:     	ldr	x8, [x19]
1007ee35c:     	subs	x8, x8, #0x1
1007ee360:     	str	x8, [x19]
1007ee364:     	b.eq	0x1007ee44c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x570>
1007ee368:     	ldr	x8, [sp, #0x80]
1007ee36c:     	ldp	x0, x20, [x21, #0x60]
1007ee370:     	ldr	x19, [x21, #0x70]
1007ee374:     	ldr	q0, [sp, #0x70]
1007ee378:     	str	q0, [x21, #0x60]
1007ee37c:     	str	x8, [x21, #0x70]
1007ee380:     	cbz	x0, 0x1007ee3a0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x4c4>
1007ee384:     	ldr	x8, [x0]
1007ee388:     	subs	x8, x8, #0x1
1007ee38c:     	str	x8, [x0]
1007ee390:     	b.ne	0x1007ee3a0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x4c4>
1007ee394:     	ldr	x8, [x0, #0x8]
1007ee398:     	ldr	x8, [x8, #0x30]
1007ee39c:     	blr	x8
1007ee3a0:     	cbz	x20, 0x1007ee3c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x4e8>
1007ee3a4:     	ldr	x8, [x20]
1007ee3a8:     	subs	x8, x8, #0x1
1007ee3ac:     	str	x8, [x20]
1007ee3b0:     	b.ne	0x1007ee3c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x4e8>
1007ee3b4:     	ldr	x8, [x20, #0x8]
1007ee3b8:     	ldr	x8, [x8, #0x30]
1007ee3bc:     	mov	x0, x20
1007ee3c0:     	blr	x8
1007ee3c4:     	mov	x0, #0x0                ; =0
1007ee3c8:     	cbz	x19, 0x1007ee3f4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x518>
1007ee3cc:     	ldr	x8, [x19]
1007ee3d0:     	subs	x8, x8, #0x1
1007ee3d4:     	str	x8, [x19]
1007ee3d8:     	b.ne	0x1007ee3f4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x518>
1007ee3dc:     	ldr	x8, [x19, #0x8]
1007ee3e0:     	ldr	x8, [x8, #0x30]
1007ee3e4:     	mov	x20, x0
1007ee3e8:     	mov	x0, x19
1007ee3ec:     	blr	x8
1007ee3f0:     	mov	x0, x20
1007ee3f4:     	ldur	x8, [x29, #-0x60]
1007ee3f8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ee3fc:     	ldr	x9, [x9, #0x10]
1007ee400:     	ldr	x9, [x9]
1007ee404:     	cmp	x9, x8
1007ee408:     	b.ne	0x1007eeb44 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xc68>
1007ee40c:     	ldp	x29, x30, [sp, #0x110]
1007ee410:     	ldp	x20, x19, [sp, #0x100]
1007ee414:     	ldp	x22, x21, [sp, #0xf0]
1007ee418:     	ldp	x24, x23, [sp, #0xe0]
1007ee41c:     	ldp	x26, x25, [sp, #0xd0]
1007ee420:     	ldp	x28, x27, [sp, #0xc0]
1007ee424:     	add	sp, sp, #0x120
1007ee428:     	ret
1007ee42c:     	ldr	x8, [x20, #0x8]
1007ee430:     	ldr	x8, [x8, #0x30]
1007ee434:     	mov	x0, x20
1007ee438:     	blr	x8
1007ee43c:     	ldr	x8, [x19]
1007ee440:     	subs	x8, x8, #0x1
1007ee444:     	str	x8, [x19]
1007ee448:     	b.ne	0x1007ee368 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x48c>
1007ee44c:     	ldr	x8, [x19, #0x8]
1007ee450:     	ldr	x8, [x8, #0x30]
1007ee454:     	mov	x0, x19
1007ee458:     	blr	x8
1007ee45c:     	b	0x1007ee368 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x48c>
1007ee460:     	ldr	x8, [x0, #0x8]
1007ee464:     	ldr	x8, [x8, #0x30]
1007ee468:     	blr	x8
1007ee46c:     	ldr	x8, [x23]
1007ee470:     	subs	x8, x8, #0x1
1007ee474:     	str	x8, [x23]
1007ee478:     	b.ne	0x1007ee2f8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x41c>
1007ee47c:     	b	0x1007ee2e8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x40c>
1007ee480:     	mov	x0, x22
1007ee484:     	bl	0x10249e704 <_MAKE_ITERATOR>
1007ee488:     	cbz	x0, 0x1007ee200 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x324>
1007ee48c:     	mov	x24, x0
1007ee490:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
1007ee494:     	stur	x0, [x29, #-0x80]
1007ee498:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007ee49c:     	ldr	x1, [x8, #0xac0]
1007ee4a0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ee4a4:     	add	x8, x8, #0x150
1007ee4a8:     	ldp	x2, x3, [x8, #0xb8]
1007ee4ac:     	ldr	x4, [x8]
1007ee4b0:     	adrp	x0, 0x1007ee000 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x124>
1007ee4b4:     	add	x0, x0, #0xec4
1007ee4b8:     	sub	x5, x29, #0x80
1007ee4bc:     	mov	w6, #0x1                ; =1
1007ee4c0:     	mov	w7, #0x478              ; =1144
1007ee4c4:     	bl	0x102405f44 <_Nuitka_Generator_New>
1007ee4c8:     	mov	x25, x0
1007ee4cc:     	ldr	x8, [x24]
1007ee4d0:     	subs	x8, x8, #0x1
1007ee4d4:     	str	x8, [x24]
1007ee4d8:     	b.ne	0x1007ee4ec <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x610>
1007ee4dc:     	ldr	x8, [x24, #0x8]
1007ee4e0:     	ldr	x8, [x8, #0x30]
1007ee4e4:     	mov	x0, x24
1007ee4e8:     	blr	x8
1007ee4ec:     	mov	x0, x21
1007ee4f0:     	mov	x1, x25
1007ee4f4:     	bl	0x10256facc <_BUILTIN_ANY>
1007ee4f8:     	mov	x24, x0
1007ee4fc:     	ldr	x8, [x25]
1007ee500:     	subs	x8, x8, #0x1
1007ee504:     	str	x8, [x25]
1007ee508:     	b.ne	0x1007ee51c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x640>
1007ee50c:     	ldr	x8, [x25, #0x8]
1007ee510:     	ldr	x8, [x8, #0x30]
1007ee514:     	mov	x0, x25
1007ee518:     	blr	x8
1007ee51c:     	cbz	x24, 0x1007ee200 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x324>
1007ee520:     	cmp	x24, x27
1007ee524:     	b.eq	0x1007ee5ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x6d0>
1007ee528:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ee52c:     	ldr	x8, [x8, #0x380]
1007ee530:     	cmp	x24, x8
1007ee534:     	b.eq	0x1007ee720 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x844>
1007ee538:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ee53c:     	ldr	x8, [x8, #0x388]
1007ee540:     	cmp	x24, x8
1007ee544:     	b.eq	0x1007ee720 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x844>
1007ee548:     	ldr	x8, [x24, #0x8]
1007ee54c:     	ldr	x9, [x8, #0x60]
1007ee550:     	cbz	x9, 0x1007ee56c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x690>
1007ee554:     	ldr	x9, [x9, #0x48]
1007ee558:     	cbz	x9, 0x1007ee56c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x690>
1007ee55c:     	mov	x0, x24
1007ee560:     	blr	x9
1007ee564:     	sxtw	x0, w0
1007ee568:     	b	0x1007ee5a0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x6c4>
1007ee56c:     	ldr	x9, [x8, #0x70]
1007ee570:     	cbz	x9, 0x1007ee588 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x6ac>
1007ee574:     	ldr	x9, [x9]
1007ee578:     	cbz	x9, 0x1007ee588 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x6ac>
1007ee57c:     	mov	x0, x24
1007ee580:     	blr	x9
1007ee584:     	b	0x1007ee5a0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x6c4>
1007ee588:     	ldr	x8, [x8, #0x68]
1007ee58c:     	cbz	x8, 0x1007ee5ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x6d0>
1007ee590:     	ldr	x8, [x8]
1007ee594:     	cbz	x8, 0x1007ee5ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x6d0>
1007ee598:     	mov	x0, x24
1007ee59c:     	blr	x8
1007ee5a0:     	cmp	x0, #0x0
1007ee5a4:     	cset	w25, gt
1007ee5a8:     	b	0x1007ee5b0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x6d4>
1007ee5ac:     	mov	w25, #0x1               ; =1
1007ee5b0:     	ldr	x8, [x24]
1007ee5b4:     	subs	x8, x8, #0x1
1007ee5b8:     	str	x8, [x24]
1007ee5bc:     	b.eq	0x1007ee5c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x6ec>
1007ee5c0:     	cbnz	w25, 0x1007ee5dc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x700>
1007ee5c4:     	b	0x1007ee740 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x864>
1007ee5c8:     	ldr	x8, [x24, #0x8]
1007ee5cc:     	ldr	x8, [x8, #0x30]
1007ee5d0:     	mov	x0, x24
1007ee5d4:     	blr	x8
1007ee5d8:     	tbz	w25, #0x0, 0x1007ee740 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x864>
1007ee5dc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ee5e0:     	ldr	x25, [x8, #0x1f0]
1007ee5e4:     	mov	x0, x21
1007ee5e8:     	mov	w1, #0x3                ; =3
1007ee5ec:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007ee5f0:     	mov	x24, x0
1007ee5f4:     	ldr	x8, [x25]
1007ee5f8:     	add	x8, x8, #0x1
1007ee5fc:     	str	x8, [x25]
1007ee600:     	str	x25, [x0, #0x18]
1007ee604:     	ldr	x2, [x28, #0x48]
1007ee608:     	mov	x0, x21
1007ee60c:     	mov	x1, x19
1007ee610:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007ee614:     	cbz	x0, 0x1007ee6c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x7ec>
1007ee618:     	str	x0, [x24, #0x20]
1007ee61c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ee620:     	ldr	x8, [x8, #0x1f8]
1007ee624:     	ldr	x9, [x8]
1007ee628:     	add	x9, x9, #0x1
1007ee62c:     	str	x9, [x8]
1007ee630:     	str	x8, [x24, #0x28]
1007ee634:     	ldr	x0, [x28, #0x48]
1007ee638:     	mov	x1, x24
1007ee63c:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
1007ee640:     	mov	x25, x0
1007ee644:     	ldr	x8, [x24]
1007ee648:     	subs	x8, x8, #0x1
1007ee64c:     	str	x8, [x24]
1007ee650:     	b.ne	0x1007ee664 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x788>
1007ee654:     	ldr	x8, [x24, #0x8]
1007ee658:     	ldr	x8, [x8, #0x30]
1007ee65c:     	mov	x0, x24
1007ee660:     	blr	x8
1007ee664:     	mov	w8, #0x16               ; =22
1007ee668:     	str	w8, [x23, #0x28]
1007ee66c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ee670:     	ldr	x8, [x8, #0x1e8]
1007ee674:     	ldr	x1, [x8]
1007ee678:     	mov	x0, x21
1007ee67c:     	mov	x2, x25
1007ee680:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007ee684:     	mov	x24, x0
1007ee688:     	ldr	x8, [x25]
1007ee68c:     	subs	x8, x8, #0x1
1007ee690:     	str	x8, [x25]
1007ee694:     	b.ne	0x1007ee6a8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x7cc>
1007ee698:     	ldr	x8, [x25, #0x8]
1007ee69c:     	ldr	x8, [x8, #0x30]
1007ee6a0:     	mov	x0, x25
1007ee6a4:     	blr	x8
1007ee6a8:     	str	x24, [sp, #0x70]
1007ee6ac:     	add	x1, sp, #0x70
1007ee6b0:     	mov	x0, x21
1007ee6b4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007ee6b8:     	mov	w1, #0x16               ; =22
1007ee6bc:     	ldr	x24, [sp, #0x80]
1007ee6c0:     	cbnz	x24, 0x1007ee078 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x19c>
1007ee6c4:     	b	0x1007ee224 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x348>
1007ee6c8:     	ldr	q0, [x21, #0x60]
1007ee6cc:     	str	q0, [sp, #0x70]
1007ee6d0:     	ldr	x8, [x21, #0x70]
1007ee6d4:     	str	x8, [sp, #0x80]
1007ee6d8:     	stp	xzr, xzr, [x21, #0x68]
1007ee6dc:     	str	xzr, [x21, #0x60]
1007ee6e0:     	ldr	x8, [x24]
1007ee6e4:     	subs	x8, x8, #0x1
1007ee6e8:     	str	x8, [x24]
1007ee6ec:     	b.eq	0x1007ee700 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x824>
1007ee6f0:     	mov	w1, #0x16               ; =22
1007ee6f4:     	ldr	x24, [sp, #0x80]
1007ee6f8:     	cbnz	x24, 0x1007ee078 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x19c>
1007ee6fc:     	b	0x1007ee224 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x348>
1007ee700:     	ldr	x8, [x24, #0x8]
1007ee704:     	ldr	x8, [x8, #0x30]
1007ee708:     	mov	x0, x24
1007ee70c:     	blr	x8
1007ee710:     	mov	w1, #0x16               ; =22
1007ee714:     	ldr	x24, [sp, #0x80]
1007ee718:     	cbnz	x24, 0x1007ee078 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x19c>
1007ee71c:     	b	0x1007ee224 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x348>
1007ee720:     	ldr	x8, [x24]
1007ee724:     	subs	x8, x8, #0x1
1007ee728:     	str	x8, [x24]
1007ee72c:     	b.ne	0x1007ee740 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x864>
1007ee730:     	ldr	x8, [x24, #0x8]
1007ee734:     	ldr	x8, [x8, #0x30]
1007ee738:     	mov	x0, x24
1007ee73c:     	blr	x8
1007ee740:     	mov	x0, x22
1007ee744:     	bl	0x10249e704 <_MAKE_ITERATOR>
1007ee748:     	cbz	x0, 0x1007eea7c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xba0>
1007ee74c:     	mov	x28, x0
1007ee750:     	mov	x0, x21
1007ee754:     	mov	x1, #0x0                ; =0
1007ee758:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1007ee75c:     	stp	x0, x28, [sp, #0x20]
1007ee760:     	mov	x25, #0x0               ; =0
1007ee764:     	b	0x1007ee774 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x898>
1007ee768:     	ldr	x1, [x21, #0x90]
1007ee76c:     	mov	x25, x24
1007ee770:     	cbnz	x1, 0x1007eecc4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xde8>
1007ee774:     	ldr	x8, [x28, #0x8]
1007ee778:     	ldr	x8, [x8, #0xe0]
1007ee77c:     	cbz	x8, 0x1007eeb48 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xc6c>
1007ee780:     	mov	x0, x28
1007ee784:     	blr	x8
1007ee788:     	cbz	x0, 0x1007eeb58 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xc7c>
1007ee78c:     	mov	x24, x0
1007ee790:     	cbz	x25, 0x1007ee7e4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x908>
1007ee794:     	ldr	x8, [x25]
1007ee798:     	subs	x8, x8, #0x1
1007ee79c:     	str	x8, [x25]
1007ee7a0:     	b.ne	0x1007ee7b4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x8d8>
1007ee7a4:     	ldr	x8, [x25, #0x8]
1007ee7a8:     	ldr	x8, [x8, #0x30]
1007ee7ac:     	mov	x0, x25
1007ee7b0:     	blr	x8
1007ee7b4:     	ldr	x8, [x24]
1007ee7b8:     	add	x8, x8, #0x1
1007ee7bc:     	str	x8, [x24]
1007ee7c0:     	ldr	x8, [x25]
1007ee7c4:     	subs	x8, x8, #0x1
1007ee7c8:     	str	x8, [x25]
1007ee7cc:     	b.ne	0x1007ee7f0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x914>
1007ee7d0:     	ldr	x8, [x25, #0x8]
1007ee7d4:     	ldr	x8, [x8, #0x30]
1007ee7d8:     	mov	x0, x25
1007ee7dc:     	blr	x8
1007ee7e0:     	b	0x1007ee7f0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x914>
1007ee7e4:     	ldr	x8, [x24]
1007ee7e8:     	add	x8, x8, #0x1
1007ee7ec:     	str	x8, [x24]
1007ee7f0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ee7f4:     	ldr	x2, [x8, #0x200]
1007ee7f8:     	mov	x0, x21
1007ee7fc:     	mov	x1, x24
1007ee800:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007ee804:     	cbz	x0, 0x1007ee9c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xaec>
1007ee808:     	mov	x28, x0
1007ee80c:     	mov	w8, #0x17               ; =23
1007ee810:     	str	w8, [x23, #0x28]
1007ee814:     	mov	x0, x21
1007ee818:     	mov	x1, x28
1007ee81c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007ee820:     	mov	x25, x0
1007ee824:     	ldr	x8, [x28]
1007ee828:     	subs	x8, x8, #0x1
1007ee82c:     	str	x8, [x28]
1007ee830:     	b.ne	0x1007ee844 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x968>
1007ee834:     	ldr	x8, [x28, #0x8]
1007ee838:     	ldr	x8, [x8, #0x30]
1007ee83c:     	mov	x0, x28
1007ee840:     	blr	x8
1007ee844:     	cbz	x25, 0x1007ee9c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xaec>
1007ee848:     	cmp	x25, x27
1007ee84c:     	b.eq	0x1007ee8cc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x9f0>
1007ee850:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ee854:     	ldr	x8, [x8, #0x380]
1007ee858:     	cmp	x25, x8
1007ee85c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ee860:     	ldr	x8, [x8, #0x388]
1007ee864:     	ccmp	x25, x8, #0x4, ne
1007ee868:     	b.eq	0x1007ee9b0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xad4>
1007ee86c:     	ldr	x8, [x25, #0x8]
1007ee870:     	ldr	x9, [x8, #0x60]
1007ee874:     	cbz	x9, 0x1007ee890 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x9b4>
1007ee878:     	ldr	x9, [x9, #0x48]
1007ee87c:     	cbz	x9, 0x1007ee890 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x9b4>
1007ee880:     	mov	x0, x25
1007ee884:     	blr	x9
1007ee888:     	sxtw	x0, w0
1007ee88c:     	b	0x1007ee8c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x9e8>
1007ee890:     	ldr	x9, [x8, #0x70]
1007ee894:     	cbz	x9, 0x1007ee8ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x9d0>
1007ee898:     	ldr	x9, [x9]
1007ee89c:     	cbz	x9, 0x1007ee8ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x9d0>
1007ee8a0:     	mov	x0, x25
1007ee8a4:     	blr	x9
1007ee8a8:     	b	0x1007ee8c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x9e8>
1007ee8ac:     	ldr	x8, [x8, #0x68]
1007ee8b0:     	cbz	x8, 0x1007ee8cc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x9f0>
1007ee8b4:     	ldr	x8, [x8]
1007ee8b8:     	cbz	x8, 0x1007ee8cc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x9f0>
1007ee8bc:     	mov	x0, x25
1007ee8c0:     	blr	x8
1007ee8c4:     	cmp	x0, #0x0
1007ee8c8:     	b.le	0x1007ee9ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xad0>
1007ee8cc:     	mov	w28, #0x0               ; =0
1007ee8d0:     	ldr	x8, [x25]
1007ee8d4:     	subs	x8, x8, #0x1
1007ee8d8:     	str	x8, [x25]
1007ee8dc:     	b.ne	0x1007ee8f0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xa14>
1007ee8e0:     	ldr	x8, [x25, #0x8]
1007ee8e4:     	ldr	x8, [x8, #0x30]
1007ee8e8:     	mov	x0, x25
1007ee8ec:     	blr	x8
1007ee8f0:     	tbnz	w28, #0x0, 0x1007ee95c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xa80>
1007ee8f4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ee8f8:     	ldr	x2, [x8, #0x200]
1007ee8fc:     	mov	x0, x21
1007ee900:     	mov	x1, x24
1007ee904:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007ee908:     	cbz	x0, 0x1007ee9c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xaec>
1007ee90c:     	mov	x25, x0
1007ee910:     	mov	w8, #0x17               ; =23
1007ee914:     	str	w8, [x23, #0x28]
1007ee918:     	mov	x0, x21
1007ee91c:     	mov	x1, x25
1007ee920:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007ee924:     	mov	x28, x0
1007ee928:     	ldr	x8, [x25]
1007ee92c:     	subs	x8, x8, #0x1
1007ee930:     	str	x8, [x25]
1007ee934:     	b.ne	0x1007ee948 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xa6c>
1007ee938:     	ldr	x8, [x25, #0x8]
1007ee93c:     	ldr	x8, [x8, #0x30]
1007ee940:     	mov	x0, x25
1007ee944:     	blr	x8
1007ee948:     	cbz	x28, 0x1007ee9c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xaec>
1007ee94c:     	ldr	x0, [sp, #0x20]
1007ee950:     	mov	x1, x28
1007ee954:     	bl	0x10241197c <_LIST_APPEND1>
1007ee958:     	tbz	w0, #0x0, 0x1007ee9c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xaec>
1007ee95c:     	ldr	x25, [x21, #0x10]
1007ee960:     	ldr	x8, [x25, #0x28]
1007ee964:     	add	x8, x8, #0x160
1007ee968:     	ldar	w8, [x8]
1007ee96c:     	cbnz	w8, 0x1007ee97c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xaa0>
1007ee970:     	add	x8, x25, #0x78
1007ee974:     	ldar	w8, [x8]
1007ee978:     	cbz	w8, 0x1007ee98c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xab0>
1007ee97c:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1007ee980:     	tbz	w0, #0x1f, 0x1007ee98c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xab0>
1007ee984:     	ldur	x8, [x21, #0x60]
1007ee988:     	cbnz	x8, 0x1007eecd4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xdf8>
1007ee98c:     	add	x8, x25, #0x68
1007ee990:     	ldar	w8, [x8]
1007ee994:     	ldr	x28, [sp, #0x28]
1007ee998:     	cbz	w8, 0x1007ee768 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x88c>
1007ee99c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1007ee9a0:     	mov	x0, x21
1007ee9a4:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1007ee9a8:     	b	0x1007ee768 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x88c>
1007ee9ac:     	cbnz	x0, 0x1007eeb08 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xc2c>
1007ee9b0:     	mov	w28, #0x1               ; =1
1007ee9b4:     	ldr	x8, [x25]
1007ee9b8:     	subs	x8, x8, #0x1
1007ee9bc:     	str	x8, [x25]
1007ee9c0:     	b.ne	0x1007ee8f0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xa14>
1007ee9c4:     	b	0x1007ee8e0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xa04>
1007ee9c8:     	ldr	q0, [x21, #0x60]
1007ee9cc:     	str	q0, [sp, #0x70]
1007ee9d0:     	ldr	x8, [x21, #0x70]
1007ee9d4:     	str	x8, [sp, #0x80]
1007ee9d8:     	stp	xzr, xzr, [x21, #0x68]
1007ee9dc:     	stur	xzr, [x21, #0x60]
1007ee9e0:     	ldp	x0, x9, [sp, #0x20]
1007ee9e4:     	ldr	q0, [sp, #0x70]
1007ee9e8:     	stur	q0, [x29, #-0x80]
1007ee9ec:     	ldr	x8, [sp, #0x80]
1007ee9f0:     	stur	x8, [x29, #-0x70]
1007ee9f4:     	stp	xzr, xzr, [sp, #0x78]
1007ee9f8:     	str	xzr, [sp, #0x70]
1007ee9fc:     	ldr	x8, [x9]
1007eea00:     	subs	x8, x8, #0x1
1007eea04:     	str	x8, [x9]
1007eea08:     	b.eq	0x1007eeaa4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xbc8>
1007eea0c:     	ldr	x8, [x0]
1007eea10:     	subs	x8, x8, #0x1
1007eea14:     	str	x8, [x0]
1007eea18:     	b.eq	0x1007eeac8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xbec>
1007eea1c:     	cbz	x24, 0x1007eead8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xbfc>
1007eea20:     	ldr	x8, [x24]
1007eea24:     	subs	x8, x8, #0x1
1007eea28:     	str	x8, [x24]
1007eea2c:     	b.ne	0x1007eea40 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xb64>
1007eea30:     	ldr	x8, [x24, #0x8]
1007eea34:     	ldr	x8, [x8, #0x30]
1007eea38:     	mov	x0, x24
1007eea3c:     	blr	x8
1007eea40:     	ldur	q0, [x29, #-0x80]
1007eea44:     	str	q0, [sp, #0x50]
1007eea48:     	ldur	x8, [x29, #-0x70]
1007eea4c:     	str	x8, [sp, #0x60]
1007eea50:     	stp	xzr, xzr, [sp, #0x78]
1007eea54:     	str	xzr, [sp, #0x70]
1007eea58:     	ldr	x8, [x24]
1007eea5c:     	subs	x8, x8, #0x1
1007eea60:     	str	x8, [x24]
1007eea64:     	b.ne	0x1007eeae8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xc0c>
1007eea68:     	ldr	x8, [x24, #0x8]
1007eea6c:     	ldr	x8, [x8, #0x30]
1007eea70:     	mov	x0, x24
1007eea74:     	blr	x8
1007eea78:     	b	0x1007eeae8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xc0c>
1007eea7c:     	ldr	q0, [x21, #0x60]
1007eea80:     	str	q0, [sp, #0x70]
1007eea84:     	ldr	x8, [x21, #0x70]
1007eea88:     	str	x8, [sp, #0x80]
1007eea8c:     	stp	xzr, xzr, [x21, #0x68]
1007eea90:     	str	xzr, [x21, #0x60]
1007eea94:     	str	x8, [sp, #0x60]
1007eea98:     	ldr	q0, [sp, #0x70]
1007eea9c:     	str	q0, [sp, #0x50]
1007eeaa0:     	b	0x1007eeae8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xc0c>
1007eeaa4:     	ldr	x8, [x9, #0x8]
1007eeaa8:     	ldr	x8, [x8, #0x30]
1007eeaac:     	mov	x0, x9
1007eeab0:     	blr	x8
1007eeab4:     	ldr	x0, [sp, #0x20]
1007eeab8:     	ldr	x8, [x0]
1007eeabc:     	subs	x8, x8, #0x1
1007eeac0:     	str	x8, [x0]
1007eeac4:     	b.ne	0x1007eea1c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xb40>
1007eeac8:     	ldr	x8, [x0, #0x8]
1007eeacc:     	ldr	x8, [x8, #0x30]
1007eead0:     	blr	x8
1007eead4:     	cbnz	x24, 0x1007eea20 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xb44>
1007eead8:     	ldur	q0, [x29, #-0x80]
1007eeadc:     	str	q0, [sp, #0x50]
1007eeae0:     	ldur	x8, [x29, #-0x70]
1007eeae4:     	str	x8, [sp, #0x60]
1007eeae8:     	ldr	q0, [sp, #0x50]
1007eeaec:     	str	q0, [sp, #0x70]
1007eeaf0:     	ldr	x8, [sp, #0x60]
1007eeaf4:     	str	x8, [sp, #0x80]
1007eeaf8:     	mov	w1, #0x17               ; =23
1007eeafc:     	mov	x24, x8
1007eeb00:     	cbnz	x8, 0x1007ee078 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x19c>
1007eeb04:     	b	0x1007ee224 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x348>
1007eeb08:     	ldr	q0, [x21, #0x60]
1007eeb0c:     	str	q0, [sp, #0x70]
1007eeb10:     	ldr	x8, [x21, #0x70]
1007eeb14:     	str	x8, [sp, #0x80]
1007eeb18:     	stp	xzr, xzr, [x21, #0x68]
1007eeb1c:     	stur	xzr, [x21, #0x60]
1007eeb20:     	ldr	x8, [x25]
1007eeb24:     	subs	x8, x8, #0x1
1007eeb28:     	str	x8, [x25]
1007eeb2c:     	b.ne	0x1007ee9e0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xb04>
1007eeb30:     	ldr	x8, [x25, #0x8]
1007eeb34:     	ldr	x8, [x8, #0x30]
1007eeb38:     	mov	x0, x25
1007eeb3c:     	blr	x8
1007eeb40:     	b	0x1007ee9e0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xb04>
1007eeb44:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1007eeb48:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1007eeb4c:     	add	x0, x0, #0x9c7
1007eeb50:     	mov	x1, x28
1007eeb54:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1007eeb58:     	mov	x0, x21
1007eeb5c:     	bl	0x1007eedac <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1007eeb60:     	tbz	w0, #0x0, 0x1007eeba4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xcc8>
1007eeb64:     	ldr	x8, [sp, #0x20]
1007eeb68:     	ldr	x9, [x8]
1007eeb6c:     	add	x9, x9, #0x1
1007eeb70:     	str	x9, [x8]
1007eeb74:     	ldr	x9, [sp, #0x28]
1007eeb78:     	ldr	x8, [x9]
1007eeb7c:     	subs	x8, x8, #0x1
1007eeb80:     	str	x8, [x9]
1007eeb84:     	b.eq	0x1007eebc4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xce8>
1007eeb88:     	ldr	x8, [sp, #0x20]
1007eeb8c:     	ldr	x9, [x8]
1007eeb90:     	subs	x9, x9, #0x1
1007eeb94:     	str	x9, [x8]
1007eeb98:     	b.eq	0x1007eebe8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xd0c>
1007eeb9c:     	cbnz	x25, 0x1007eebfc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xd20>
1007eeba0:     	b	0x1007eec3c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xd60>
1007eeba4:     	ldr	q0, [x21, #0x60]
1007eeba8:     	str	q0, [sp, #0x70]
1007eebac:     	ldr	x8, [x21, #0x70]
1007eebb0:     	str	x8, [sp, #0x80]
1007eebb4:     	stp	xzr, xzr, [x21, #0x68]
1007eebb8:     	stur	xzr, [x21, #0x60]
1007eebbc:     	mov	x24, x25
1007eebc0:     	b	0x1007ee9e0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xb04>
1007eebc4:     	ldr	x0, [sp, #0x28]
1007eebc8:     	ldr	x8, [x0, #0x8]
1007eebcc:     	ldr	x8, [x8, #0x30]
1007eebd0:     	blr	x8
1007eebd4:     	ldr	x8, [sp, #0x20]
1007eebd8:     	ldr	x9, [x8]
1007eebdc:     	subs	x9, x9, #0x1
1007eebe0:     	str	x9, [x8]
1007eebe4:     	b.ne	0x1007eeb9c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xcc0>
1007eebe8:     	ldr	x0, [sp, #0x20]
1007eebec:     	ldr	x8, [x0, #0x8]
1007eebf0:     	ldr	x8, [x8, #0x30]
1007eebf4:     	blr	x8
1007eebf8:     	cbz	x25, 0x1007eec3c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xd60>
1007eebfc:     	ldr	x8, [x25]
1007eec00:     	subs	x8, x8, #0x1
1007eec04:     	str	x8, [x25]
1007eec08:     	b.ne	0x1007eec20 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xd44>
1007eec0c:     	ldr	x8, [x25, #0x8]
1007eec10:     	ldr	x8, [x8, #0x30]
1007eec14:     	mov	x0, x25
1007eec18:     	blr	x8
1007eec1c:     	ldr	x8, [x25]
1007eec20:     	subs	x8, x8, #0x1
1007eec24:     	str	x8, [x25]
1007eec28:     	b.ne	0x1007eec3c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xd60>
1007eec2c:     	ldr	x8, [x25, #0x8]
1007eec30:     	ldr	x8, [x8, #0x30]
1007eec34:     	mov	x0, x25
1007eec38:     	blr	x8
1007eec3c:     	ldr	x0, [x21, #0x38]
1007eec40:     	bl	0x1007edd48 <_popFrameStack>
1007eec44:     	ldr	x8, [x22]
1007eec48:     	subs	x8, x8, #0x1
1007eec4c:     	str	x8, [x22]
1007eec50:     	b.eq	0x1007eec7c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xda0>
1007eec54:     	ldr	x8, [x20]
1007eec58:     	subs	x8, x8, #0x1
1007eec5c:     	str	x8, [x20]
1007eec60:     	b.eq	0x1007eec9c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xdc0>
1007eec64:     	ldr	x8, [x19]
1007eec68:     	subs	x8, x8, #0x1
1007eec6c:     	str	x8, [x19]
1007eec70:     	ldr	x0, [sp, #0x20]
1007eec74:     	b.ne	0x1007ee3f4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x518>
1007eec78:     	b	0x1007ee3dc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x500>
1007eec7c:     	ldr	x8, [x22, #0x8]
1007eec80:     	ldr	x8, [x8, #0x30]
1007eec84:     	mov	x0, x22
1007eec88:     	blr	x8
1007eec8c:     	ldr	x8, [x20]
1007eec90:     	subs	x8, x8, #0x1
1007eec94:     	str	x8, [x20]
1007eec98:     	b.ne	0x1007eec64 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xd88>
1007eec9c:     	ldr	x8, [x20, #0x8]
1007eeca0:     	ldr	x8, [x8, #0x30]
1007eeca4:     	mov	x0, x20
1007eeca8:     	blr	x8
1007eecac:     	ldr	x8, [x19]
1007eecb0:     	subs	x8, x8, #0x1
1007eecb4:     	str	x8, [x19]
1007eecb8:     	ldr	x0, [sp, #0x20]
1007eecbc:     	b.ne	0x1007ee3f4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x518>
1007eecc0:     	b	0x1007ee3dc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0x500>
1007eecc4:     	str	xzr, [x21, #0x90]
1007eecc8:     	mov	x0, x21
1007eeccc:     	bl	0x1007ef748 <_SET_CURRENT_EXCEPTION_TYPE0>
1007eecd0:     	ldr	x8, [x21, #0x60]
1007eecd4:     	str	x8, [sp, #0x70]
1007eecd8:     	ldur	q0, [x21, #0x68]
1007eecdc:     	stur	q0, [sp, #0x78]
1007eece0:     	stp	xzr, xzr, [x21, #0x60]
1007eece4:     	stur	xzr, [x21, #0x70]
1007eece8:     	b	0x1007ee9e0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__1__urls+0xb04>

00000001007ef7f8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls>:
1007ef7f8:     	sub	sp, sp, #0xa0
1007ef7fc:     	stp	x26, x25, [sp, #0x50]
1007ef800:     	stp	x24, x23, [sp, #0x60]
1007ef804:     	stp	x22, x21, [sp, #0x70]
1007ef808:     	stp	x20, x19, [sp, #0x80]
1007ef80c:     	stp	x29, x30, [sp, #0x90]
1007ef810:     	add	x29, sp, #0x90
1007ef814:     	mov	x20, x0
1007ef818:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ef81c:     	ldr	x8, [x8, #0x10]
1007ef820:     	ldr	x8, [x8]
1007ef824:     	str	x8, [sp, #0x48]
1007ef828:     	ldr	x19, [x2]
1007ef82c:     	stp	xzr, xzr, [sp, #0x10]
1007ef830:     	str	xzr, [sp, #0x20]
1007ef834:     	adrp	x25, 0x102604000 <__MergedGlobals.83+0x480>
1007ef838:     	ldr	x21, [x25, #0x188]
1007ef83c:     	cbz	x21, 0x1007ef87c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x84>
1007ef840:     	ldr	x8, [x21]
1007ef844:     	cmp	x8, #0x2
1007ef848:     	b.lt	0x1007ef858 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x60>
1007ef84c:     	sub	x8, x8, #0x1
1007ef850:     	str	x8, [x21]
1007ef854:     	b	0x1007ef87c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x84>
1007ef858:     	ldr	x9, [x21, #0x10]
1007ef85c:     	cbz	x9, 0x1007ef8a4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xac>
1007ef860:     	subs	x8, x8, #0x1
1007ef864:     	str	x8, [x21]
1007ef868:     	b.ne	0x1007ef87c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x84>
1007ef86c:     	ldr	x8, [x21, #0x8]
1007ef870:     	ldr	x8, [x8, #0x30]
1007ef874:     	mov	x0, x21
1007ef878:     	blr	x8
1007ef87c:     	adrp	x22, 0x102604000 <__MergedGlobals.83+0x480>
1007ef880:     	add	x22, x22, #0x170
1007ef884:     	ldr	x1, [x22]
1007ef888:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007ef88c:     	ldr	x2, [x8, #0xac0]
1007ef890:     	mov	x0, x20
1007ef894:     	mov	w3, #0x10               ; =16
1007ef898:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007ef89c:     	mov	x21, x0
1007ef8a0:     	str	x0, [x22, #0x18]
1007ef8a4:     	ldr	x9, [x20, #0x38]
1007ef8a8:     	add	x10, x21, #0x58
1007ef8ac:     	ldr	x8, [x9, #0x8]
1007ef8b0:     	str	x8, [x21, #0x88]
1007ef8b4:     	str	x10, [x9, #0x8]
1007ef8b8:     	cbz	x8, 0x1007ef904 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x10c>
1007ef8bc:     	ldrb	w9, [x8, #0x45]
1007ef8c0:     	cmp	w9, #0x1
1007ef8c4:     	b.eq	0x1007ef8e4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xec>
1007ef8c8:     	ldr	x9, [x8, #0x38]
1007ef8cc:     	ldr	x10, [x8, #0x20]
1007ef8d0:     	ldrsw	x11, [x10, #0xa8]
1007ef8d4:     	add	x10, x10, x11, lsl #1
1007ef8d8:     	add	x10, x10, #0xb8
1007ef8dc:     	cmp	x9, x10
1007ef8e0:     	b.lo	0x1007ef904 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x10c>
1007ef8e4:     	ldr	x9, [x21, #0x80]
1007ef8e8:     	cbz	x9, 0x1007ef904 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x10c>
1007ef8ec:     	ldr	x8, [x8, #0x28]
1007ef8f0:     	str	x8, [x9, #0x10]
1007ef8f4:     	cbz	x8, 0x1007ef904 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x10c>
1007ef8f8:     	ldr	x9, [x8]
1007ef8fc:     	add	x9, x9, #0x1
1007ef900:     	str	x9, [x8]
1007ef904:     	str	wzr, [x21, #0x40]
1007ef908:     	ldr	x8, [x21]
1007ef90c:     	add	x8, x8, #0x1
1007ef910:     	str	x8, [x21]
1007ef914:     	bl	0x1007f0380 <_module_var_accessor_backend$services$cli_providers$cli_image_inputs$_urls>
1007ef918:     	cbz	x0, 0x1007f0098 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x8a0>
1007ef91c:     	mov	x1, x0
1007ef920:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ef924:     	ldr	x8, [x8, #0x220]
1007ef928:     	mov	w9, #0x1b               ; =27
1007ef92c:     	str	w9, [x21, #0x28]
1007ef930:     	stp	x19, x8, [sp, #0x30]
1007ef934:     	add	x2, sp, #0x30
1007ef938:     	mov	x0, x20
1007ef93c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007ef940:     	cbz	x0, 0x1007efa14 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x21c>
1007ef944:     	mov	x23, x0
1007ef948:     	mov	x0, x20
1007ef94c:     	mov	w1, #0x2                ; =2
1007ef950:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007ef954:     	mov	x22, x0
1007ef958:     	str	x23, [x0, #0x18]
1007ef95c:     	bl	0x1007f0380 <_module_var_accessor_backend$services$cli_providers$cli_image_inputs$_urls>
1007ef960:     	cbz	x0, 0x1007f00b0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x8b8>
1007ef964:     	mov	x1, x0
1007ef968:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ef96c:     	ldr	x8, [x8, #0x228]
1007ef970:     	mov	w9, #0x1b               ; =27
1007ef974:     	str	w9, [x21, #0x28]
1007ef978:     	stp	x19, x8, [sp, #0x30]
1007ef97c:     	add	x2, sp, #0x30
1007ef980:     	mov	x0, x20
1007ef984:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007ef988:     	cbz	x0, 0x1007efa38 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x240>
1007ef98c:     	str	x0, [x22, #0x20]
1007ef990:     	str	x22, [sp, #0x30]
1007ef994:     	add	x1, sp, #0x30
1007ef998:     	mov	x0, x20
1007ef99c:     	bl	0x102489774 <_impl___main__$$$helper_function__unpack_list>
1007ef9a0:     	mov	x22, x0
1007ef9a4:     	cbz	x0, 0x1007efa18 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x220>
1007ef9a8:     	mov	w8, #0x1b               ; =27
1007ef9ac:     	str	w8, [x21, #0x28]
1007ef9b0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007ef9b4:     	add	x8, x8, #0x300
1007ef9b8:     	ldr	x1, [x8]
1007ef9bc:     	mov	x0, x20
1007ef9c0:     	mov	x2, x22
1007ef9c4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007ef9c8:     	mov	x23, x0
1007ef9cc:     	ldr	x8, [x22]
1007ef9d0:     	subs	x8, x8, #0x1
1007ef9d4:     	str	x8, [x22]
1007ef9d8:     	b.ne	0x1007ef9ec <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x1f4>
1007ef9dc:     	ldr	x8, [x22, #0x8]
1007ef9e0:     	ldr	x8, [x8, #0x30]
1007ef9e4:     	mov	x0, x22
1007ef9e8:     	blr	x8
1007ef9ec:     	mov	x0, x20
1007ef9f0:     	mov	x1, x23
1007ef9f4:     	bl	0x102412794 <_MAKE_LIST>
1007ef9f8:     	mov	x22, x0
1007ef9fc:     	ldr	x8, [x23]
1007efa00:     	subs	x8, x8, #0x1
1007efa04:     	str	x8, [x23]
1007efa08:     	b.eq	0x1007efa7c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x284>
1007efa0c:     	cbnz	x22, 0x1007efa90 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x298>
1007efa10:     	b	0x1007efa18 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x220>
1007efa14:     	mov	x22, #0x0               ; =0
1007efa18:     	ldr	q0, [x20, #0x60]
1007efa1c:     	str	q0, [sp, #0x10]
1007efa20:     	ldr	x8, [x20, #0x70]
1007efa24:     	str	x8, [sp, #0x20]
1007efa28:     	stp	xzr, xzr, [x20, #0x68]
1007efa2c:     	str	xzr, [x20, #0x60]
1007efa30:     	mov	w1, #0x1b               ; =27
1007efa34:     	b	0x1007efe44 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x64c>
1007efa38:     	ldr	q0, [x20, #0x60]
1007efa3c:     	str	q0, [sp, #0x10]
1007efa40:     	ldr	x8, [x20, #0x70]
1007efa44:     	str	x8, [sp, #0x20]
1007efa48:     	stp	xzr, xzr, [x20, #0x68]
1007efa4c:     	str	xzr, [x20, #0x60]
1007efa50:     	ldr	x8, [x22]
1007efa54:     	subs	x8, x8, #0x1
1007efa58:     	str	x8, [x22]
1007efa5c:     	b.ne	0x1007efa70 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x278>
1007efa60:     	ldr	x8, [x22, #0x8]
1007efa64:     	ldr	x8, [x8, #0x30]
1007efa68:     	mov	x0, x22
1007efa6c:     	blr	x8
1007efa70:     	mov	x22, #0x0               ; =0
1007efa74:     	mov	w1, #0x1b               ; =27
1007efa78:     	b	0x1007efe44 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x64c>
1007efa7c:     	ldr	x8, [x23, #0x8]
1007efa80:     	ldr	x8, [x8, #0x30]
1007efa84:     	mov	x0, x23
1007efa88:     	blr	x8
1007efa8c:     	cbz	x22, 0x1007efa18 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x220>
1007efa90:     	bl	0x1007f0380 <_module_var_accessor_backend$services$cli_providers$cli_image_inputs$_urls>
1007efa94:     	cbz	x0, 0x1007f00d8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x8e0>
1007efa98:     	mov	x1, x0
1007efa9c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007efaa0:     	ldr	x8, [x8, #0x230]
1007efaa4:     	mov	w9, #0x1c               ; =28
1007efaa8:     	str	w9, [x21, #0x28]
1007efaac:     	stp	x19, x8, [sp, #0x30]
1007efab0:     	add	x2, sp, #0x30
1007efab4:     	mov	x0, x20
1007efab8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007efabc:     	cbz	x0, 0x1007efe28 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x630>
1007efac0:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007efac4:     	ldr	x23, [x23, #0x3a0]
1007efac8:     	cmp	x0, x23
1007efacc:     	b.eq	0x1007efb64 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x36c>
1007efad0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007efad4:     	ldr	x8, [x8, #0x380]
1007efad8:     	mov	w24, #0x1               ; =1
1007efadc:     	cmp	x0, x8
1007efae0:     	b.eq	0x1007efb68 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x370>
1007efae4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007efae8:     	ldr	x8, [x8, #0x388]
1007efaec:     	cmp	x0, x8
1007efaf0:     	b.eq	0x1007efb68 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x370>
1007efaf4:     	ldr	x8, [x0, #0x8]
1007efaf8:     	ldr	x9, [x8, #0x60]
1007efafc:     	cbz	x9, 0x1007efb18 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x320>
1007efb00:     	ldr	x9, [x9, #0x48]
1007efb04:     	cbz	x9, 0x1007efb18 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x320>
1007efb08:     	mov	x26, x0
1007efb0c:     	blr	x9
1007efb10:     	sxtw	x8, w0
1007efb14:     	b	0x1007efb50 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x358>
1007efb18:     	ldr	x9, [x8, #0x70]
1007efb1c:     	cbz	x9, 0x1007efb34 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x33c>
1007efb20:     	ldr	x9, [x9]
1007efb24:     	cbz	x9, 0x1007efb34 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x33c>
1007efb28:     	mov	x26, x0
1007efb2c:     	blr	x9
1007efb30:     	b	0x1007efb4c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x354>
1007efb34:     	ldr	x8, [x8, #0x68]
1007efb38:     	cbz	x8, 0x1007efb64 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x36c>
1007efb3c:     	ldr	x8, [x8]
1007efb40:     	cbz	x8, 0x1007efb64 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x36c>
1007efb44:     	mov	x26, x0
1007efb48:     	blr	x8
1007efb4c:     	mov	x8, x0
1007efb50:     	cmp	x8, #0x0
1007efb54:     	b.le	0x1007efc10 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x418>
1007efb58:     	mov	w24, #0x0               ; =0
1007efb5c:     	mov	x0, x26
1007efb60:     	b	0x1007efb68 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x370>
1007efb64:     	mov	w24, #0x0               ; =0
1007efb68:     	ldr	x8, [x0]
1007efb6c:     	subs	x8, x8, #0x1
1007efb70:     	str	x8, [x0]
1007efb74:     	b.eq	0x1007efb80 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x388>
1007efb78:     	cbnz	w24, 0x1007efb90 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x398>
1007efb7c:     	b	0x1007efc8c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x494>
1007efb80:     	ldr	x8, [x0, #0x8]
1007efb84:     	ldr	x8, [x8, #0x30]
1007efb88:     	blr	x8
1007efb8c:     	cbz	w24, 0x1007efc8c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x494>
1007efb90:     	bl	0x1007f0380 <_module_var_accessor_backend$services$cli_providers$cli_image_inputs$_urls>
1007efb94:     	cbz	x0, 0x1007f00d8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x8e0>
1007efb98:     	mov	x1, x0
1007efb9c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007efba0:     	ldr	x8, [x8, #0x238]
1007efba4:     	mov	w9, #0x1c               ; =28
1007efba8:     	str	w9, [x21, #0x28]
1007efbac:     	stp	x19, x8, [sp, #0x30]
1007efbb0:     	add	x2, sp, #0x30
1007efbb4:     	mov	x0, x20
1007efbb8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007efbbc:     	cbz	x0, 0x1007efe28 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x630>
1007efbc0:     	cmp	x0, x23
1007efbc4:     	b.eq	0x1007efc68 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x470>
1007efbc8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007efbcc:     	ldr	x8, [x8, #0x380]
1007efbd0:     	mov	w23, #0x1               ; =1
1007efbd4:     	cmp	x0, x8
1007efbd8:     	b.eq	0x1007efc6c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x474>
1007efbdc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007efbe0:     	ldr	x8, [x8, #0x388]
1007efbe4:     	cmp	x0, x8
1007efbe8:     	b.eq	0x1007efc6c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x474>
1007efbec:     	ldr	x8, [x0, #0x8]
1007efbf0:     	ldr	x9, [x8, #0x60]
1007efbf4:     	cbz	x9, 0x1007efc1c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x424>
1007efbf8:     	ldr	x9, [x9, #0x48]
1007efbfc:     	cbz	x9, 0x1007efc1c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x424>
1007efc00:     	mov	x24, x0
1007efc04:     	blr	x9
1007efc08:     	sxtw	x8, w0
1007efc0c:     	b	0x1007efc54 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x45c>
1007efc10:     	mov	x0, x26
1007efc14:     	cbnz	x8, 0x1007efcd0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x4d8>
1007efc18:     	b	0x1007efb68 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x370>
1007efc1c:     	ldr	x9, [x8, #0x70]
1007efc20:     	cbz	x9, 0x1007efc38 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x440>
1007efc24:     	ldr	x9, [x9]
1007efc28:     	cbz	x9, 0x1007efc38 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x440>
1007efc2c:     	mov	x24, x0
1007efc30:     	blr	x9
1007efc34:     	b	0x1007efc50 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x458>
1007efc38:     	ldr	x8, [x8, #0x68]
1007efc3c:     	cbz	x8, 0x1007efc68 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x470>
1007efc40:     	ldr	x8, [x8]
1007efc44:     	cbz	x8, 0x1007efc68 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x470>
1007efc48:     	mov	x24, x0
1007efc4c:     	blr	x8
1007efc50:     	mov	x8, x0
1007efc54:     	cmp	x8, #0x0
1007efc58:     	b.le	0x1007efcc8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x4d0>
1007efc5c:     	mov	w23, #0x0               ; =0
1007efc60:     	mov	x0, x24
1007efc64:     	b	0x1007efc6c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x474>
1007efc68:     	mov	w23, #0x0               ; =0
1007efc6c:     	ldr	x8, [x0]
1007efc70:     	subs	x8, x8, #0x1
1007efc74:     	str	x8, [x0]
1007efc78:     	b.ne	0x1007efc88 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x490>
1007efc7c:     	ldr	x8, [x0, #0x8]
1007efc80:     	ldr	x8, [x8, #0x30]
1007efc84:     	blr	x8
1007efc88:     	cbnz	w23, 0x1007efd08 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x510>
1007efc8c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007efc90:     	ldr	x2, [x8, #0x240]
1007efc94:     	mov	w8, #0x1f               ; =31
1007efc98:     	str	w8, [x21, #0x28]
1007efc9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007efca0:     	ldr	x8, [x8, #0x1e8]
1007efca4:     	ldr	x1, [x8]
1007efca8:     	mov	x0, x20
1007efcac:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007efcb0:     	str	x0, [sp, #0x10]
1007efcb4:     	add	x1, sp, #0x10
1007efcb8:     	mov	x0, x20
1007efcbc:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007efcc0:     	mov	w1, #0x1f               ; =31
1007efcc4:     	b	0x1007efe44 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x64c>
1007efcc8:     	mov	x0, x24
1007efccc:     	cbz	x8, 0x1007efc6c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x474>
1007efcd0:     	ldr	q0, [x20, #0x60]
1007efcd4:     	str	q0, [sp, #0x10]
1007efcd8:     	ldr	x8, [x20, #0x70]
1007efcdc:     	str	x8, [sp, #0x20]
1007efce0:     	stp	xzr, xzr, [x20, #0x68]
1007efce4:     	str	xzr, [x20, #0x60]
1007efce8:     	ldr	x8, [x0]
1007efcec:     	subs	x8, x8, #0x1
1007efcf0:     	str	x8, [x0]
1007efcf4:     	b.ne	0x1007efe40 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x648>
1007efcf8:     	ldr	x8, [x0, #0x8]
1007efcfc:     	ldr	x8, [x8, #0x30]
1007efd00:     	blr	x8
1007efd04:     	b	0x1007efe40 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x648>
1007efd08:     	mov	x0, x22
1007efd0c:     	bl	0x10249e704 <_MAKE_ITERATOR>
1007efd10:     	cbz	x0, 0x1007efe28 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x630>
1007efd14:     	mov	x23, x0
1007efd18:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
1007efd1c:     	str	x0, [sp, #0x30]
1007efd20:     	add	x0, sp, #0x30
1007efd24:     	bl	0x1007f04a4 <_MAKE_GENERATOR_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls$$$genexpr__1_genexpr>
1007efd28:     	mov	x24, x0
1007efd2c:     	ldr	x8, [x23]
1007efd30:     	subs	x8, x8, #0x1
1007efd34:     	str	x8, [x23]
1007efd38:     	b.ne	0x1007efd4c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x554>
1007efd3c:     	ldr	x8, [x23, #0x8]
1007efd40:     	ldr	x8, [x8, #0x30]
1007efd44:     	mov	x0, x23
1007efd48:     	blr	x8
1007efd4c:     	mov	x0, x20
1007efd50:     	mov	x1, x24
1007efd54:     	bl	0x10256facc <_BUILTIN_ANY>
1007efd58:     	mov	x23, x0
1007efd5c:     	ldr	x8, [x24]
1007efd60:     	subs	x8, x8, #0x1
1007efd64:     	str	x8, [x24]
1007efd68:     	b.ne	0x1007efd7c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x584>
1007efd6c:     	ldr	x8, [x24, #0x8]
1007efd70:     	ldr	x8, [x8, #0x30]
1007efd74:     	mov	x0, x24
1007efd78:     	blr	x8
1007efd7c:     	cbz	x23, 0x1007efe28 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x630>
1007efd80:     	mov	x0, x23
1007efd84:     	bl	0x1007eecec <_CHECK_IF_TRUE>
1007efd88:     	mov	x24, x0
1007efd8c:     	ldr	x8, [x23]
1007efd90:     	subs	x8, x8, #0x1
1007efd94:     	str	x8, [x23]
1007efd98:     	b.ne	0x1007efdac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x5b4>
1007efd9c:     	ldr	x8, [x23, #0x8]
1007efda0:     	ldr	x8, [x8, #0x30]
1007efda4:     	mov	x0, x23
1007efda8:     	blr	x8
1007efdac:     	cbnz	w24, 0x1007efc8c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x494>
1007efdb0:     	mov	x0, x20
1007efdb4:     	mov	x1, x22
1007efdb8:     	bl	0x10256fa2c <_BUILTIN_LEN>
1007efdbc:     	mov	x23, x0
1007efdc0:     	bl	0x1007f04d8 <_module_var_accessor_backend$services$cli_providers$cli_image_inputs$MAX_REFERENCE_IMAGES>
1007efdc4:     	cbz	x0, 0x1007f0314 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xb1c>
1007efdc8:     	mov	x1, x0
1007efdcc:     	mov	x0, x23
1007efdd0:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
1007efdd4:     	mov	x24, x0
1007efdd8:     	ldr	x8, [x23]
1007efddc:     	subs	x8, x8, #0x1
1007efde0:     	str	x8, [x23]
1007efde4:     	b.ne	0x1007efdf8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x600>
1007efde8:     	ldr	x8, [x23, #0x8]
1007efdec:     	ldr	x8, [x8, #0x30]
1007efdf0:     	mov	x0, x23
1007efdf4:     	blr	x8
1007efdf8:     	cmp	w24, #0x1
1007efdfc:     	b.eq	0x1007f00f0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x8f8>
1007efe00:     	cmn	w24, #0x1
1007efe04:     	b.ne	0x1007f024c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xa54>
1007efe08:     	ldr	q0, [x20, #0x60]
1007efe0c:     	str	q0, [sp, #0x10]
1007efe10:     	ldr	x8, [x20, #0x70]
1007efe14:     	str	x8, [sp, #0x20]
1007efe18:     	stp	xzr, xzr, [x20, #0x68]
1007efe1c:     	str	xzr, [x20, #0x60]
1007efe20:     	mov	w1, #0x20               ; =32
1007efe24:     	b	0x1007efe44 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x64c>
1007efe28:     	ldr	q0, [x20, #0x60]
1007efe2c:     	str	q0, [sp, #0x10]
1007efe30:     	ldr	x8, [x20, #0x70]
1007efe34:     	str	x8, [sp, #0x20]
1007efe38:     	stp	xzr, xzr, [x20, #0x68]
1007efe3c:     	str	xzr, [x20, #0x60]
1007efe40:     	mov	w1, #0x1c               ; =28
1007efe44:     	ldr	x23, [sp, #0x20]
1007efe48:     	cbz	x23, 0x1007efe7c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x684>
1007efe4c:     	ldr	x8, [x23, #0x18]
1007efe50:     	cmp	x8, x21
1007efe54:     	b.eq	0x1007efeb8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x6c0>
1007efe58:     	mov	x0, x21
1007efe5c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007efe60:     	str	x23, [x0, #0x10]
1007efe64:     	ldr	x8, [x23]
1007efe68:     	add	x8, x8, #0x1
1007efe6c:     	str	x8, [x23]
1007efe70:     	ldr	x8, [sp, #0x20]
1007efe74:     	cbnz	x8, 0x1007efe8c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x694>
1007efe78:     	b	0x1007efeb4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x6bc>
1007efe7c:     	mov	x0, x21
1007efe80:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007efe84:     	ldr	x8, [sp, #0x20]
1007efe88:     	cbz	x8, 0x1007efeb4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x6bc>
1007efe8c:     	ldr	x9, [x8]
1007efe90:     	subs	x9, x9, #0x1
1007efe94:     	str	x9, [x8]
1007efe98:     	b.ne	0x1007efeb4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x6bc>
1007efe9c:     	ldr	x9, [x8, #0x8]
1007efea0:     	ldr	x9, [x9, #0x30]
1007efea4:     	mov	x23, x0
1007efea8:     	mov	x0, x8
1007efeac:     	blr	x9
1007efeb0:     	mov	x0, x23
1007efeb4:     	str	x0, [sp, #0x20]
1007efeb8:     	stp	x19, x22, [sp]
1007efebc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007efec0:     	add	x1, x1, #0x9e6
1007efec4:     	mov	x0, x21
1007efec8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007efecc:     	ldr	x0, [x25, #0x188]
1007efed0:     	cmp	x21, x0
1007efed4:     	b.ne	0x1007efef8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x700>
1007efed8:     	ldr	x8, [x0]
1007efedc:     	subs	x8, x8, #0x1
1007efee0:     	str	x8, [x0]
1007efee4:     	b.ne	0x1007efef4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x6fc>
1007efee8:     	ldr	x8, [x0, #0x8]
1007efeec:     	ldr	x8, [x8, #0x30]
1007efef0:     	blr	x8
1007efef4:     	str	xzr, [x25, #0x188]
1007efef8:     	ldr	x8, [x20, #0x38]
1007efefc:     	ldr	x9, [x8, #0x8]
1007eff00:     	ldp	x21, x9, [x9, #0x28]
1007eff04:     	str	x9, [x8, #0x8]
1007eff08:     	mov	w8, #-0x1               ; =-1
1007eff0c:     	str	w8, [x21, #0x40]
1007eff10:     	ldr	x0, [x21, #0x10]
1007eff14:     	cbz	x0, 0x1007eff2c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x734>
1007eff18:     	str	xzr, [x21, #0x10]
1007eff1c:     	ldr	x8, [x0]
1007eff20:     	subs	x8, x8, #0x1
1007eff24:     	str	x8, [x0]
1007eff28:     	b.eq	0x1007f0078 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x880>
1007eff2c:     	ldr	x8, [x21]
1007eff30:     	subs	x8, x8, #0x1
1007eff34:     	str	x8, [x21]
1007eff38:     	b.ne	0x1007eff4c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x754>
1007eff3c:     	ldr	x8, [x21, #0x8]
1007eff40:     	ldr	x8, [x8, #0x30]
1007eff44:     	mov	x0, x21
1007eff48:     	blr	x8
1007eff4c:     	str	xzr, [x21, #0x88]
1007eff50:     	ldr	q0, [sp, #0x10]
1007eff54:     	str	q0, [sp, #0x30]
1007eff58:     	ldr	x8, [sp, #0x20]
1007eff5c:     	str	x8, [sp, #0x40]
1007eff60:     	stp	xzr, xzr, [sp, #0x10]
1007eff64:     	str	xzr, [sp, #0x20]
1007eff68:     	cbz	x22, 0x1007eff8c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x794>
1007eff6c:     	ldr	x8, [x22]
1007eff70:     	subs	x8, x8, #0x1
1007eff74:     	str	x8, [x22]
1007eff78:     	b.ne	0x1007eff8c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x794>
1007eff7c:     	ldr	x8, [x22, #0x8]
1007eff80:     	ldr	x8, [x8, #0x30]
1007eff84:     	mov	x0, x22
1007eff88:     	blr	x8
1007eff8c:     	ldr	q0, [sp, #0x30]
1007eff90:     	str	q0, [sp, #0x10]
1007eff94:     	ldr	x8, [sp, #0x40]
1007eff98:     	str	x8, [sp, #0x20]
1007eff9c:     	ldr	x8, [x19]
1007effa0:     	subs	x8, x8, #0x1
1007effa4:     	str	x8, [x19]
1007effa8:     	b.ne	0x1007effbc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x7c4>
1007effac:     	ldr	x8, [x19, #0x8]
1007effb0:     	ldr	x8, [x8, #0x30]
1007effb4:     	mov	x0, x19
1007effb8:     	blr	x8
1007effbc:     	ldr	x8, [sp, #0x20]
1007effc0:     	ldp	x0, x21, [x20, #0x60]
1007effc4:     	ldr	x19, [x20, #0x70]
1007effc8:     	ldr	q0, [sp, #0x10]
1007effcc:     	str	q0, [x20, #0x60]
1007effd0:     	str	x8, [x20, #0x70]
1007effd4:     	cbz	x0, 0x1007efff4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x7fc>
1007effd8:     	ldr	x8, [x0]
1007effdc:     	subs	x8, x8, #0x1
1007effe0:     	str	x8, [x0]
1007effe4:     	b.ne	0x1007efff4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x7fc>
1007effe8:     	ldr	x8, [x0, #0x8]
1007effec:     	ldr	x8, [x8, #0x30]
1007efff0:     	blr	x8
1007efff4:     	cbz	x21, 0x1007f0018 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x820>
1007efff8:     	ldr	x8, [x21]
1007efffc:     	subs	x8, x8, #0x1
1007f0000:     	str	x8, [x21]
1007f0004:     	b.ne	0x1007f0018 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x820>
1007f0008:     	ldr	x8, [x21, #0x8]
1007f000c:     	ldr	x8, [x8, #0x30]
1007f0010:     	mov	x0, x21
1007f0014:     	blr	x8
1007f0018:     	mov	x22, #0x0               ; =0
1007f001c:     	cbz	x19, 0x1007f0040 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x848>
1007f0020:     	ldr	x8, [x19]
1007f0024:     	subs	x8, x8, #0x1
1007f0028:     	str	x8, [x19]
1007f002c:     	b.ne	0x1007f0040 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x848>
1007f0030:     	ldr	x8, [x19, #0x8]
1007f0034:     	ldr	x8, [x8, #0x30]
1007f0038:     	mov	x0, x19
1007f003c:     	blr	x8
1007f0040:     	ldr	x8, [sp, #0x48]
1007f0044:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f0048:     	ldr	x9, [x9, #0x10]
1007f004c:     	ldr	x9, [x9]
1007f0050:     	cmp	x9, x8
1007f0054:     	b.ne	0x1007f0310 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xb18>
1007f0058:     	mov	x0, x22
1007f005c:     	ldp	x29, x30, [sp, #0x90]
1007f0060:     	ldp	x20, x19, [sp, #0x80]
1007f0064:     	ldp	x22, x21, [sp, #0x70]
1007f0068:     	ldp	x24, x23, [sp, #0x60]
1007f006c:     	ldp	x26, x25, [sp, #0x50]
1007f0070:     	add	sp, sp, #0xa0
1007f0074:     	ret
1007f0078:     	ldr	x8, [x0, #0x8]
1007f007c:     	ldr	x8, [x8, #0x30]
1007f0080:     	blr	x8
1007f0084:     	ldr	x8, [x21]
1007f0088:     	subs	x8, x8, #0x1
1007f008c:     	str	x8, [x21]
1007f0090:     	b.ne	0x1007eff4c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x754>
1007f0094:     	b	0x1007eff3c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x744>
1007f0098:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f009c:     	ldr	x2, [x8, #0x218]
1007f00a0:     	add	x1, sp, #0x10
1007f00a4:     	mov	x0, x20
1007f00a8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007f00ac:     	b	0x1007efa70 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x278>
1007f00b0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f00b4:     	ldr	x2, [x8, #0x218]
1007f00b8:     	add	x1, sp, #0x10
1007f00bc:     	mov	x0, x20
1007f00c0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007f00c4:     	ldr	x8, [x22]
1007f00c8:     	subs	x8, x8, #0x1
1007f00cc:     	str	x8, [x22]
1007f00d0:     	b.ne	0x1007efa70 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x278>
1007f00d4:     	b	0x1007efa60 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x268>
1007f00d8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f00dc:     	ldr	x2, [x8, #0x218]
1007f00e0:     	add	x1, sp, #0x10
1007f00e4:     	mov	x0, x20
1007f00e8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007f00ec:     	b	0x1007efe40 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x648>
1007f00f0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f00f4:     	ldr	x24, [x8, #0x250]
1007f00f8:     	mov	x0, x20
1007f00fc:     	mov	w1, #0x5                ; =5
1007f0100:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007f0104:     	mov	x23, x0
1007f0108:     	ldr	x8, [x24]
1007f010c:     	add	x8, x8, #0x1
1007f0110:     	str	x8, [x24]
1007f0114:     	str	x24, [x0, #0x18]
1007f0118:     	bl	0x1007f04d8 <_module_var_accessor_backend$services$cli_providers$cli_image_inputs$MAX_REFERENCE_IMAGES>
1007f011c:     	cbz	x0, 0x1007f0358 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xb60>
1007f0120:     	mov	x1, x0
1007f0124:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007f0128:     	add	x25, x25, #0xf78
1007f012c:     	ldr	x2, [x25, #0x48]
1007f0130:     	mov	x0, x20
1007f0134:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007f0138:     	cbz	x0, 0x1007f02cc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xad4>
1007f013c:     	str	x0, [x23, #0x20]
1007f0140:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f0144:     	ldr	x8, [x8, #0x258]
1007f0148:     	ldr	x9, [x8]
1007f014c:     	add	x9, x9, #0x1
1007f0150:     	str	x9, [x8]
1007f0154:     	str	x8, [x23, #0x28]
1007f0158:     	mov	x0, x20
1007f015c:     	mov	x1, x22
1007f0160:     	bl	0x10256fa2c <_BUILTIN_LEN>
1007f0164:     	mov	x24, x0
1007f0168:     	ldr	x2, [x25, #0x48]
1007f016c:     	mov	x0, x20
1007f0170:     	mov	x1, x24
1007f0174:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007f0178:     	mov	x25, x0
1007f017c:     	ldr	x8, [x24]
1007f0180:     	subs	x8, x8, #0x1
1007f0184:     	str	x8, [x24]
1007f0188:     	b.ne	0x1007f019c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x9a4>
1007f018c:     	ldr	x8, [x24, #0x8]
1007f0190:     	ldr	x8, [x8, #0x30]
1007f0194:     	mov	x0, x24
1007f0198:     	blr	x8
1007f019c:     	cbz	x25, 0x1007f02cc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xad4>
1007f01a0:     	str	x25, [x23, #0x30]
1007f01a4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f01a8:     	ldr	x8, [x8, #0x260]
1007f01ac:     	ldr	x9, [x8]
1007f01b0:     	add	x9, x9, #0x1
1007f01b4:     	str	x9, [x8]
1007f01b8:     	str	x8, [x23, #0x38]
1007f01bc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007f01c0:     	add	x8, x8, #0xf78
1007f01c4:     	ldr	x0, [x8, #0x48]
1007f01c8:     	mov	x1, x23
1007f01cc:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
1007f01d0:     	mov	x24, x0
1007f01d4:     	ldr	x8, [x23]
1007f01d8:     	subs	x8, x8, #0x1
1007f01dc:     	str	x8, [x23]
1007f01e0:     	b.ne	0x1007f01f4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x9fc>
1007f01e4:     	ldr	x8, [x23, #0x8]
1007f01e8:     	ldr	x8, [x8, #0x30]
1007f01ec:     	mov	x0, x23
1007f01f0:     	blr	x8
1007f01f4:     	mov	w8, #0x21               ; =33
1007f01f8:     	str	w8, [x21, #0x28]
1007f01fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f0200:     	ldr	x8, [x8, #0x1e8]
1007f0204:     	ldr	x1, [x8]
1007f0208:     	mov	x0, x20
1007f020c:     	mov	x2, x24
1007f0210:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f0214:     	mov	x23, x0
1007f0218:     	ldr	x8, [x24]
1007f021c:     	subs	x8, x8, #0x1
1007f0220:     	str	x8, [x24]
1007f0224:     	b.ne	0x1007f0238 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xa40>
1007f0228:     	ldr	x8, [x24, #0x8]
1007f022c:     	ldr	x8, [x8, #0x30]
1007f0230:     	mov	x0, x24
1007f0234:     	blr	x8
1007f0238:     	str	x23, [sp, #0x10]
1007f023c:     	add	x1, sp, #0x10
1007f0240:     	mov	x0, x20
1007f0244:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007f0248:     	b	0x1007f0304 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xb0c>
1007f024c:     	ldr	x8, [x20, #0x38]
1007f0250:     	ldr	x9, [x8, #0x8]
1007f0254:     	ldp	x20, x9, [x9, #0x28]
1007f0258:     	str	x9, [x8, #0x8]
1007f025c:     	mov	w8, #-0x1               ; =-1
1007f0260:     	str	w8, [x20, #0x40]
1007f0264:     	ldr	x0, [x20, #0x10]
1007f0268:     	cbz	x0, 0x1007f028c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xa94>
1007f026c:     	str	xzr, [x20, #0x10]
1007f0270:     	ldr	x8, [x0]
1007f0274:     	subs	x8, x8, #0x1
1007f0278:     	str	x8, [x0]
1007f027c:     	b.ne	0x1007f028c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xa94>
1007f0280:     	ldr	x8, [x0, #0x8]
1007f0284:     	ldr	x8, [x8, #0x30]
1007f0288:     	blr	x8
1007f028c:     	ldr	x8, [x20]
1007f0290:     	subs	x8, x8, #0x1
1007f0294:     	str	x8, [x20]
1007f0298:     	b.ne	0x1007f02ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xab4>
1007f029c:     	ldr	x8, [x20, #0x8]
1007f02a0:     	ldr	x8, [x8, #0x30]
1007f02a4:     	mov	x0, x20
1007f02a8:     	blr	x8
1007f02ac:     	str	xzr, [x20, #0x88]
1007f02b0:     	ldr	x8, [x22]
1007f02b4:     	cbnz	x8, 0x1007f0020 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x828>
1007f02b8:     	ldr	x8, [x22, #0x8]
1007f02bc:     	ldr	x8, [x8, #0x30]
1007f02c0:     	mov	x0, x22
1007f02c4:     	blr	x8
1007f02c8:     	b	0x1007f0020 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x828>
1007f02cc:     	ldr	q0, [x20, #0x60]
1007f02d0:     	str	q0, [sp, #0x10]
1007f02d4:     	ldr	x8, [x20, #0x70]
1007f02d8:     	str	x8, [sp, #0x20]
1007f02dc:     	stp	xzr, xzr, [x20, #0x68]
1007f02e0:     	str	xzr, [x20, #0x60]
1007f02e4:     	ldr	x8, [x23]
1007f02e8:     	subs	x8, x8, #0x1
1007f02ec:     	str	x8, [x23]
1007f02f0:     	b.ne	0x1007f0304 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xb0c>
1007f02f4:     	ldr	x8, [x23, #0x8]
1007f02f8:     	ldr	x8, [x8, #0x30]
1007f02fc:     	mov	x0, x23
1007f0300:     	blr	x8
1007f0304:     	mov	w1, #0x21               ; =33
1007f0308:     	adrp	x25, 0x102604000 <__MergedGlobals.83+0x480>
1007f030c:     	b	0x1007efe44 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x64c>
1007f0310:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1007f0314:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f0318:     	ldr	x2, [x8, #0x248]
1007f031c:     	add	x1, sp, #0x10
1007f0320:     	mov	x0, x20
1007f0324:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007f0328:     	ldr	x8, [x23]
1007f032c:     	subs	x8, x8, #0x1
1007f0330:     	str	x8, [x23]
1007f0334:     	b.eq	0x1007f0340 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xb48>
1007f0338:     	mov	w1, #0x20               ; =32
1007f033c:     	b	0x1007efe44 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x64c>
1007f0340:     	ldr	x8, [x23, #0x8]
1007f0344:     	ldr	x8, [x8, #0x30]
1007f0348:     	mov	x0, x23
1007f034c:     	blr	x8
1007f0350:     	mov	w1, #0x20               ; =32
1007f0354:     	b	0x1007efe44 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0x64c>
1007f0358:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f035c:     	ldr	x2, [x8, #0x248]
1007f0360:     	add	x1, sp, #0x10
1007f0364:     	mov	x0, x20
1007f0368:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007f036c:     	ldr	x8, [x23]
1007f0370:     	subs	x8, x8, #0x1
1007f0374:     	str	x8, [x23]
1007f0378:     	b.ne	0x1007f0304 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xb0c>
1007f037c:     	b	0x1007f02f4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__2_text_image_urls+0xafc>

00000001007f1054 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images>:
1007f1054:     	stp	x28, x27, [sp, #-0x60]!
1007f1058:     	stp	x26, x25, [sp, #0x10]
1007f105c:     	stp	x24, x23, [sp, #0x20]
1007f1060:     	stp	x22, x21, [sp, #0x30]
1007f1064:     	stp	x20, x19, [sp, #0x40]
1007f1068:     	stp	x29, x30, [sp, #0x50]
1007f106c:     	add	x29, sp, #0x50
1007f1070:     	sub	sp, sp, #0x200
1007f1074:     	mov	x22, x0
1007f1078:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f107c:     	ldr	x8, [x8, #0x10]
1007f1080:     	ldr	x8, [x8]
1007f1084:     	stur	x8, [x29, #-0x60]
1007f1088:     	ldp	x25, x24, [x2]
1007f108c:     	ldr	x19, [x2, #0x10]
1007f1090:     	stp	xzr, xzr, [x29, #-0xa0]
1007f1094:     	stur	xzr, [x29, #-0x90]
1007f1098:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
1007f109c:     	ldr	x23, [x26, #0x1b0]
1007f10a0:     	cbz	x23, 0x1007f10e0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x8c>
1007f10a4:     	ldr	x8, [x23]
1007f10a8:     	cmp	x8, #0x2
1007f10ac:     	b.lt	0x1007f10bc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x68>
1007f10b0:     	sub	x8, x8, #0x1
1007f10b4:     	str	x8, [x23]
1007f10b8:     	b	0x1007f10e0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x8c>
1007f10bc:     	ldr	x9, [x23, #0x10]
1007f10c0:     	cbz	x9, 0x1007f1108 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xb4>
1007f10c4:     	subs	x8, x8, #0x1
1007f10c8:     	str	x8, [x23]
1007f10cc:     	b.ne	0x1007f10e0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x8c>
1007f10d0:     	ldr	x8, [x23, #0x8]
1007f10d4:     	ldr	x8, [x8, #0x30]
1007f10d8:     	mov	x0, x23
1007f10dc:     	blr	x8
1007f10e0:     	adrp	x20, 0x102604000 <__MergedGlobals.83+0x480>
1007f10e4:     	add	x20, x20, #0x168
1007f10e8:     	ldr	x1, [x20]
1007f10ec:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007f10f0:     	ldr	x2, [x8, #0xac0]
1007f10f4:     	mov	x0, x22
1007f10f8:     	mov	w3, #0x78               ; =120
1007f10fc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007f1100:     	mov	x23, x0
1007f1104:     	str	x0, [x20, #0x48]
1007f1108:     	ldr	x9, [x22, #0x38]
1007f110c:     	add	x10, x23, #0x58
1007f1110:     	ldr	x8, [x9, #0x8]
1007f1114:     	str	x8, [x23, #0x88]
1007f1118:     	str	x10, [x9, #0x8]
1007f111c:     	cbz	x8, 0x1007f1168 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x114>
1007f1120:     	ldrb	w9, [x8, #0x45]
1007f1124:     	cmp	w9, #0x1
1007f1128:     	b.eq	0x1007f1148 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xf4>
1007f112c:     	ldr	x9, [x8, #0x38]
1007f1130:     	ldr	x10, [x8, #0x20]
1007f1134:     	ldrsw	x11, [x10, #0xa8]
1007f1138:     	add	x10, x10, x11, lsl #1
1007f113c:     	add	x10, x10, #0xb8
1007f1140:     	cmp	x9, x10
1007f1144:     	b.lo	0x1007f1168 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x114>
1007f1148:     	ldr	x9, [x23, #0x80]
1007f114c:     	cbz	x9, 0x1007f1168 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x114>
1007f1150:     	ldr	x8, [x8, #0x28]
1007f1154:     	str	x8, [x9, #0x10]
1007f1158:     	cbz	x8, 0x1007f1168 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x114>
1007f115c:     	ldr	x9, [x8]
1007f1160:     	add	x9, x9, #0x1
1007f1164:     	str	x9, [x8]
1007f1168:     	str	wzr, [x23, #0x40]
1007f116c:     	ldr	x8, [x23]
1007f1170:     	add	x8, x8, #0x1
1007f1174:     	str	x8, [x23]
1007f1178:     	mov	x0, x22
1007f117c:     	mov	x1, x25
1007f1180:     	bl	0x10256fa2c <_BUILTIN_LEN>
1007f1184:     	str	x22, [sp, #0x128]
1007f1188:     	cbz	x0, 0x1007f11c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x174>
1007f118c:     	mov	x20, x0
1007f1190:     	bl	0x1007f04d8 <_module_var_accessor_backend$services$cli_providers$cli_image_inputs$MAX_REFERENCE_IMAGES>
1007f1194:     	cbz	x0, 0x1007f2ef4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1ea0>
1007f1198:     	mov	x1, x0
1007f119c:     	mov	x0, x20
1007f11a0:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
1007f11a4:     	mov	x21, x0
1007f11a8:     	ldr	x8, [x20]
1007f11ac:     	subs	x8, x8, #0x1
1007f11b0:     	str	x8, [x20]
1007f11b4:     	b.eq	0x1007f1214 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1c0>
1007f11b8:     	cmp	w21, #0x1
1007f11bc:     	b.eq	0x1007f122c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1d8>
1007f11c0:     	cmn	w21, #0x1
1007f11c4:     	b.ne	0x1007f13cc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x378>
1007f11c8:     	mov	x12, #0x0               ; =0
1007f11cc:     	mov	x28, #0x0               ; =0
1007f11d0:     	str	xzr, [sp, #0xf8]
1007f11d4:     	mov	x9, #0x0                ; =0
1007f11d8:     	mov	x10, #0x0               ; =0
1007f11dc:     	mov	x13, #0x0               ; =0
1007f11e0:     	mov	x14, #0x0               ; =0
1007f11e4:     	mov	x15, #0x0               ; =0
1007f11e8:     	mov	x16, #0x0               ; =0
1007f11ec:     	mov	x17, #0x0               ; =0
1007f11f0:     	mov	x11, #0x0               ; =0
1007f11f4:     	ldr	q0, [x22, #0x60]
1007f11f8:     	stur	q0, [x29, #-0xa0]
1007f11fc:     	ldr	x8, [x22, #0x70]
1007f1200:     	stur	x8, [x29, #-0x90]
1007f1204:     	stp	xzr, xzr, [x22, #0x68]
1007f1208:     	str	xzr, [x22, #0x60]
1007f120c:     	mov	w1, #0x26               ; =38
1007f1210:     	b	0x1007f14c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x474>
1007f1214:     	ldr	x8, [x20, #0x8]
1007f1218:     	ldr	x8, [x8, #0x30]
1007f121c:     	mov	x0, x20
1007f1220:     	blr	x8
1007f1224:     	cmp	w21, #0x1
1007f1228:     	b.ne	0x1007f11c0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x16c>
1007f122c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f1230:     	ldr	x21, [x8, #0x250]
1007f1234:     	mov	x0, x22
1007f1238:     	mov	w1, #0x5                ; =5
1007f123c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007f1240:     	mov	x20, x0
1007f1244:     	ldr	x8, [x21]
1007f1248:     	add	x8, x8, #0x1
1007f124c:     	str	x8, [x21]
1007f1250:     	str	x21, [x0, #0x18]
1007f1254:     	bl	0x1007f04d8 <_module_var_accessor_backend$services$cli_providers$cli_image_inputs$MAX_REFERENCE_IMAGES>
1007f1258:     	cbz	x0, 0x1007f3084 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2030>
1007f125c:     	mov	x1, x0
1007f1260:     	mov	x27, x25
1007f1264:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007f1268:     	add	x25, x25, #0xf78
1007f126c:     	ldr	x2, [x25, #0x48]
1007f1270:     	mov	x0, x22
1007f1274:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007f1278:     	cbz	x0, 0x1007f145c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x408>
1007f127c:     	str	x0, [x20, #0x20]
1007f1280:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f1284:     	ldr	x8, [x8, #0x258]
1007f1288:     	ldr	x9, [x8]
1007f128c:     	add	x9, x9, #0x1
1007f1290:     	str	x9, [x8]
1007f1294:     	str	x8, [x20, #0x28]
1007f1298:     	mov	x0, x22
1007f129c:     	mov	x1, x27
1007f12a0:     	bl	0x10256fa2c <_BUILTIN_LEN>
1007f12a4:     	cbz	x0, 0x1007f145c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x408>
1007f12a8:     	mov	x21, x0
1007f12ac:     	mov	x26, x24
1007f12b0:     	ldr	x2, [x25, #0x48]
1007f12b4:     	mov	x0, x22
1007f12b8:     	mov	x1, x21
1007f12bc:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007f12c0:     	mov	x24, x0
1007f12c4:     	ldr	x8, [x21]
1007f12c8:     	subs	x8, x8, #0x1
1007f12cc:     	str	x8, [x21]
1007f12d0:     	b.ne	0x1007f12e4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x290>
1007f12d4:     	ldr	x8, [x21, #0x8]
1007f12d8:     	ldr	x8, [x8, #0x30]
1007f12dc:     	mov	x0, x21
1007f12e0:     	blr	x8
1007f12e4:     	cbz	x24, 0x1007f19d0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x97c>
1007f12e8:     	str	x24, [x20, #0x30]
1007f12ec:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f12f0:     	ldr	x8, [x8, #0x260]
1007f12f4:     	ldr	x9, [x8]
1007f12f8:     	add	x9, x9, #0x1
1007f12fc:     	str	x9, [x8]
1007f1300:     	str	x8, [x20, #0x38]
1007f1304:     	ldr	x0, [x25, #0x48]
1007f1308:     	mov	x1, x20
1007f130c:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
1007f1310:     	mov	x21, x0
1007f1314:     	ldr	x8, [x20]
1007f1318:     	subs	x8, x8, #0x1
1007f131c:     	str	x8, [x20]
1007f1320:     	b.ne	0x1007f1334 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2e0>
1007f1324:     	ldr	x8, [x20, #0x8]
1007f1328:     	ldr	x8, [x8, #0x30]
1007f132c:     	mov	x0, x20
1007f1330:     	blr	x8
1007f1334:     	mov	w8, #0x27               ; =39
1007f1338:     	str	w8, [x23, #0x28]
1007f133c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f1340:     	ldr	x8, [x8, #0x1e8]
1007f1344:     	ldr	x1, [x8]
1007f1348:     	mov	x0, x22
1007f134c:     	mov	x2, x21
1007f1350:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f1354:     	ldr	x8, [x21]
1007f1358:     	subs	x8, x8, #0x1
1007f135c:     	str	x8, [x21]
1007f1360:     	mov	x24, x26
1007f1364:     	mov	x25, x27
1007f1368:     	b.ne	0x1007f1384 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x330>
1007f136c:     	ldr	x8, [x21, #0x8]
1007f1370:     	ldr	x8, [x8, #0x30]
1007f1374:     	mov	x20, x0
1007f1378:     	mov	x0, x21
1007f137c:     	blr	x8
1007f1380:     	mov	x0, x20
1007f1384:     	stur	x0, [x29, #-0xa0]
1007f1388:     	sub	x1, x29, #0xa0
1007f138c:     	mov	x0, x22
1007f1390:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007f1394:     	mov	x12, #0x0               ; =0
1007f1398:     	mov	x28, #0x0               ; =0
1007f139c:     	str	xzr, [sp, #0xf8]
1007f13a0:     	mov	x9, #0x0                ; =0
1007f13a4:     	mov	x10, #0x0               ; =0
1007f13a8:     	mov	x13, #0x0               ; =0
1007f13ac:     	mov	x14, #0x0               ; =0
1007f13b0:     	mov	x15, #0x0               ; =0
1007f13b4:     	mov	x16, #0x0               ; =0
1007f13b8:     	mov	x17, #0x0               ; =0
1007f13bc:     	mov	x11, #0x0               ; =0
1007f13c0:     	mov	w1, #0x27               ; =39
1007f13c4:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
1007f13c8:     	b	0x1007f14c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x474>
1007f13cc:     	mov	x0, x22
1007f13d0:     	mov	x1, #0x0                ; =0
1007f13d4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1007f13d8:     	mov	x27, x0
1007f13dc:     	mov	w8, #0x29               ; =41
1007f13e0:     	str	w8, [x23, #0x28]
1007f13e4:     	stur	x25, [x29, #-0x80]
1007f13e8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f13ec:     	add	x8, x8, #0x290
1007f13f0:     	ldp	x9, x4, [x8]
1007f13f4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f13f8:     	ldr	x1, [x1, #0xa8]
1007f13fc:     	sub	x2, x29, #0x80
1007f1400:     	add	x3, x9, #0x18
1007f1404:     	mov	x0, x22
1007f1408:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
1007f140c:     	cbnz	x0, 0x1007f19f8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x9a4>
1007f1410:     	mov	x12, #0x0               ; =0
1007f1414:     	mov	x28, #0x0               ; =0
1007f1418:     	str	xzr, [sp, #0xf8]
1007f141c:     	mov	x9, #0x0                ; =0
1007f1420:     	mov	x10, #0x0               ; =0
1007f1424:     	mov	x13, #0x0               ; =0
1007f1428:     	mov	x14, #0x0               ; =0
1007f142c:     	mov	x15, #0x0               ; =0
1007f1430:     	mov	x16, #0x0               ; =0
1007f1434:     	mov	x17, #0x0               ; =0
1007f1438:     	ldr	q0, [x22, #0x60]
1007f143c:     	stur	q0, [x29, #-0xa0]
1007f1440:     	ldr	x8, [x22, #0x70]
1007f1444:     	stur	x8, [x29, #-0x90]
1007f1448:     	stp	xzr, xzr, [x22, #0x68]
1007f144c:     	str	xzr, [x22, #0x60]
1007f1450:     	mov	w1, #0x29               ; =41
1007f1454:     	mov	x11, x27
1007f1458:     	b	0x1007f14c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x474>
1007f145c:     	ldr	q0, [x22, #0x60]
1007f1460:     	stur	q0, [x29, #-0xa0]
1007f1464:     	ldr	x8, [x22, #0x70]
1007f1468:     	stur	x8, [x29, #-0x90]
1007f146c:     	stp	xzr, xzr, [x22, #0x68]
1007f1470:     	str	xzr, [x22, #0x60]
1007f1474:     	mov	x25, x27
1007f1478:     	ldr	x8, [x20]
1007f147c:     	subs	x8, x8, #0x1
1007f1480:     	str	x8, [x20]
1007f1484:     	b.ne	0x1007f1498 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x444>
1007f1488:     	ldr	x8, [x20, #0x8]
1007f148c:     	ldr	x8, [x8, #0x30]
1007f1490:     	mov	x0, x20
1007f1494:     	blr	x8
1007f1498:     	mov	x12, #0x0               ; =0
1007f149c:     	mov	x28, #0x0               ; =0
1007f14a0:     	str	xzr, [sp, #0xf8]
1007f14a4:     	mov	x9, #0x0                ; =0
1007f14a8:     	mov	x10, #0x0               ; =0
1007f14ac:     	mov	x13, #0x0               ; =0
1007f14b0:     	mov	x14, #0x0               ; =0
1007f14b4:     	mov	x15, #0x0               ; =0
1007f14b8:     	mov	x16, #0x0               ; =0
1007f14bc:     	mov	x17, #0x0               ; =0
1007f14c0:     	mov	x11, #0x0               ; =0
1007f14c4:     	mov	w1, #0x27               ; =39
1007f14c8:     	ldur	x20, [x29, #-0x90]
1007f14cc:     	stp	x9, x12, [sp, #0x108]
1007f14d0:     	stp	x10, x13, [sp, #0x118]
1007f14d4:     	cbz	x20, 0x1007f152c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x4d8>
1007f14d8:     	ldr	x8, [x20, #0x18]
1007f14dc:     	cmp	x8, x23
1007f14e0:     	b.eq	0x1007f15a8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x554>
1007f14e4:     	stp	x14, x17, [sp, #0xe8]
1007f14e8:     	str	x16, [sp, #0x100]
1007f14ec:     	str	x15, [sp, #0xe0]
1007f14f0:     	mov	x0, x23
1007f14f4:     	mov	x22, x11
1007f14f8:     	mov	x27, x26
1007f14fc:     	mov	x26, x19
1007f1500:     	mov	x19, x25
1007f1504:     	mov	x25, x24
1007f1508:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007f150c:     	mov	x24, x0
1007f1510:     	str	x20, [x0, #0x10]
1007f1514:     	ldr	x8, [x20]
1007f1518:     	add	x8, x8, #0x1
1007f151c:     	str	x8, [x20]
1007f1520:     	ldur	x0, [x29, #-0x90]
1007f1524:     	cbnz	x0, 0x1007f1560 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x50c>
1007f1528:     	b	0x1007f157c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x528>
1007f152c:     	stp	x14, x17, [sp, #0xe8]
1007f1530:     	str	x16, [sp, #0x100]
1007f1534:     	str	x15, [sp, #0xe0]
1007f1538:     	mov	x0, x23
1007f153c:     	mov	x22, x11
1007f1540:     	mov	x27, x26
1007f1544:     	mov	x26, x19
1007f1548:     	mov	x19, x25
1007f154c:     	mov	x25, x24
1007f1550:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007f1554:     	mov	x24, x0
1007f1558:     	ldur	x0, [x29, #-0x90]
1007f155c:     	cbz	x0, 0x1007f157c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x528>
1007f1560:     	ldr	x8, [x0]
1007f1564:     	subs	x8, x8, #0x1
1007f1568:     	str	x8, [x0]
1007f156c:     	b.ne	0x1007f157c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x528>
1007f1570:     	ldr	x8, [x0, #0x8]
1007f1574:     	ldr	x8, [x8, #0x30]
1007f1578:     	blr	x8
1007f157c:     	stur	x24, [x29, #-0x90]
1007f1580:     	mov	x24, x25
1007f1584:     	mov	x25, x19
1007f1588:     	mov	x19, x26
1007f158c:     	mov	x26, x27
1007f1590:     	mov	x11, x22
1007f1594:     	ldp	x9, x12, [sp, #0x108]
1007f1598:     	ldp	x10, x13, [sp, #0x118]
1007f159c:     	ldp	x15, x14, [sp, #0xe0]
1007f15a0:     	ldr	x16, [sp, #0x100]
1007f15a4:     	ldr	x17, [sp, #0xf0]
1007f15a8:     	stp	x28, x12, [sp, #0x68]
1007f15ac:     	str	x28, [sp, #0x100]
1007f15b0:     	ldr	x20, [sp, #0xf8]
1007f15b4:     	stp	xzr, x20, [sp, #0x58]
1007f15b8:     	stp	x10, x9, [sp, #0x48]
1007f15bc:     	mov	x8, x25
1007f15c0:     	stp	x14, x13, [sp, #0x38]
1007f15c4:     	mov	x28, x14
1007f15c8:     	mov	x27, x15
1007f15cc:     	stp	x16, x15, [sp, #0x28]
1007f15d0:     	mov	x21, x16
1007f15d4:     	mov	x22, x17
1007f15d8:     	stp	x11, x17, [sp, #0x18]
1007f15dc:     	mov	x9, x19
1007f15e0:     	mov	x19, x11
1007f15e4:     	mov	x10, x24
1007f15e8:     	mov	x24, x9
1007f15ec:     	stp	x10, x9, [sp, #0x8]
1007f15f0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007f15f4:     	add	x1, x1, #0xc4c
1007f15f8:     	mov	x25, x10
1007f15fc:     	str	x8, [sp, #0xf0]
1007f1600:     	str	x8, [sp]
1007f1604:     	mov	x0, x23
1007f1608:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007f160c:     	ldr	x0, [x26, #0x1b0]
1007f1610:     	cmp	x23, x0
1007f1614:     	b.ne	0x1007f1638 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x5e4>
1007f1618:     	ldr	x8, [x0]
1007f161c:     	subs	x8, x8, #0x1
1007f1620:     	str	x8, [x0]
1007f1624:     	b.ne	0x1007f1634 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x5e0>
1007f1628:     	ldr	x8, [x0, #0x8]
1007f162c:     	ldr	x8, [x8, #0x30]
1007f1630:     	blr	x8
1007f1634:     	str	xzr, [x26, #0x1b0]
1007f1638:     	ldr	x8, [sp, #0x128]
1007f163c:     	ldr	x8, [x8, #0x38]
1007f1640:     	ldr	x9, [x8, #0x8]
1007f1644:     	ldp	x23, x9, [x9, #0x28]
1007f1648:     	str	x9, [x8, #0x8]
1007f164c:     	mov	w8, #-0x1               ; =-1
1007f1650:     	str	w8, [x23, #0x40]
1007f1654:     	ldr	x0, [x23, #0x10]
1007f1658:     	mov	x9, x19
1007f165c:     	cbz	x0, 0x1007f1674 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x620>
1007f1660:     	str	xzr, [x23, #0x10]
1007f1664:     	ldr	x8, [x0]
1007f1668:     	subs	x8, x8, #0x1
1007f166c:     	str	x8, [x0]
1007f1670:     	b.eq	0x1007f19ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x958>
1007f1674:     	ldr	x8, [x23]
1007f1678:     	subs	x8, x8, #0x1
1007f167c:     	str	x8, [x23]
1007f1680:     	b.ne	0x1007f1698 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x644>
1007f1684:     	ldr	x8, [x23, #0x8]
1007f1688:     	ldr	x8, [x8, #0x30]
1007f168c:     	mov	x0, x23
1007f1690:     	blr	x8
1007f1694:     	mov	x9, x19
1007f1698:     	str	xzr, [x23, #0x88]
1007f169c:     	ldur	q0, [x29, #-0xa0]
1007f16a0:     	str	q0, [sp, #0x130]
1007f16a4:     	ldur	x8, [x29, #-0x90]
1007f16a8:     	str	x8, [sp, #0x140]
1007f16ac:     	stp	xzr, xzr, [x29, #-0xa0]
1007f16b0:     	stur	xzr, [x29, #-0x90]
1007f16b4:     	cbz	x9, 0x1007f16d8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x684>
1007f16b8:     	ldr	x8, [x9]
1007f16bc:     	subs	x8, x8, #0x1
1007f16c0:     	str	x8, [x9]
1007f16c4:     	b.ne	0x1007f16d8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x684>
1007f16c8:     	ldr	x8, [x9, #0x8]
1007f16cc:     	ldr	x8, [x8, #0x30]
1007f16d0:     	mov	x0, x9
1007f16d4:     	blr	x8
1007f16d8:     	mov	x19, x24
1007f16dc:     	cbz	x22, 0x1007f1700 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x6ac>
1007f16e0:     	ldr	x8, [x22]
1007f16e4:     	subs	x8, x8, #0x1
1007f16e8:     	str	x8, [x22]
1007f16ec:     	b.ne	0x1007f1700 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x6ac>
1007f16f0:     	ldr	x8, [x22, #0x8]
1007f16f4:     	ldr	x8, [x8, #0x30]
1007f16f8:     	mov	x0, x22
1007f16fc:     	blr	x8
1007f1700:     	cbz	x21, 0x1007f1724 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x6d0>
1007f1704:     	ldr	x8, [x21]
1007f1708:     	subs	x8, x8, #0x1
1007f170c:     	str	x8, [x21]
1007f1710:     	b.ne	0x1007f1724 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x6d0>
1007f1714:     	ldr	x8, [x21, #0x8]
1007f1718:     	ldr	x8, [x8, #0x30]
1007f171c:     	mov	x0, x21
1007f1720:     	blr	x8
1007f1724:     	ldr	x21, [sp, #0x100]
1007f1728:     	cbz	x27, 0x1007f174c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x6f8>
1007f172c:     	ldr	x8, [x27]
1007f1730:     	subs	x8, x8, #0x1
1007f1734:     	str	x8, [x27]
1007f1738:     	b.ne	0x1007f174c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x6f8>
1007f173c:     	ldr	x8, [x27, #0x8]
1007f1740:     	ldr	x8, [x8, #0x30]
1007f1744:     	mov	x0, x27
1007f1748:     	blr	x8
1007f174c:     	cbz	x28, 0x1007f1770 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x71c>
1007f1750:     	ldr	x8, [x28]
1007f1754:     	subs	x8, x8, #0x1
1007f1758:     	str	x8, [x28]
1007f175c:     	b.ne	0x1007f1770 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x71c>
1007f1760:     	ldr	x8, [x28, #0x8]
1007f1764:     	ldr	x8, [x8, #0x30]
1007f1768:     	mov	x0, x28
1007f176c:     	blr	x8
1007f1770:     	ldr	x0, [sp, #0x120]
1007f1774:     	cbz	x0, 0x1007f1794 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x740>
1007f1778:     	ldr	x8, [x0]
1007f177c:     	subs	x8, x8, #0x1
1007f1780:     	str	x8, [x0]
1007f1784:     	b.ne	0x1007f1794 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x740>
1007f1788:     	ldr	x8, [x0, #0x8]
1007f178c:     	ldr	x8, [x8, #0x30]
1007f1790:     	blr	x8
1007f1794:     	ldr	x0, [sp, #0x118]
1007f1798:     	cbz	x0, 0x1007f17b8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x764>
1007f179c:     	ldr	x8, [x0]
1007f17a0:     	subs	x8, x8, #0x1
1007f17a4:     	str	x8, [x0]
1007f17a8:     	b.ne	0x1007f17b8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x764>
1007f17ac:     	ldr	x8, [x0, #0x8]
1007f17b0:     	ldr	x8, [x8, #0x30]
1007f17b4:     	blr	x8
1007f17b8:     	ldr	x0, [sp, #0x108]
1007f17bc:     	ldr	x23, [sp, #0xf0]
1007f17c0:     	cbz	x0, 0x1007f17e0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x78c>
1007f17c4:     	ldr	x8, [x0]
1007f17c8:     	subs	x8, x8, #0x1
1007f17cc:     	str	x8, [x0]
1007f17d0:     	b.ne	0x1007f17e0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x78c>
1007f17d4:     	ldr	x8, [x0, #0x8]
1007f17d8:     	ldr	x8, [x8, #0x30]
1007f17dc:     	blr	x8
1007f17e0:     	cbz	x20, 0x1007f1804 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x7b0>
1007f17e4:     	ldr	x8, [x20]
1007f17e8:     	subs	x8, x8, #0x1
1007f17ec:     	str	x8, [x20]
1007f17f0:     	b.ne	0x1007f1804 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x7b0>
1007f17f4:     	ldr	x8, [x20, #0x8]
1007f17f8:     	ldr	x8, [x8, #0x30]
1007f17fc:     	mov	x0, x20
1007f1800:     	blr	x8
1007f1804:     	cbz	x21, 0x1007f1828 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x7d4>
1007f1808:     	ldr	x8, [x21]
1007f180c:     	subs	x8, x8, #0x1
1007f1810:     	str	x8, [x21]
1007f1814:     	b.ne	0x1007f1828 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x7d4>
1007f1818:     	ldr	x8, [x21, #0x8]
1007f181c:     	ldr	x8, [x8, #0x30]
1007f1820:     	mov	x0, x21
1007f1824:     	blr	x8
1007f1828:     	ldr	x0, [sp, #0x110]
1007f182c:     	cbz	x0, 0x1007f184c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x7f8>
1007f1830:     	ldr	x8, [x0]
1007f1834:     	subs	x8, x8, #0x1
1007f1838:     	str	x8, [x0]
1007f183c:     	b.ne	0x1007f184c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x7f8>
1007f1840:     	ldr	x8, [x0, #0x8]
1007f1844:     	ldr	x8, [x8, #0x30]
1007f1848:     	blr	x8
1007f184c:     	ldr	q0, [sp, #0x130]
1007f1850:     	stur	q0, [x29, #-0xa0]
1007f1854:     	ldr	x8, [sp, #0x140]
1007f1858:     	stur	x8, [x29, #-0x90]
1007f185c:     	ldr	x8, [x23]
1007f1860:     	subs	x8, x8, #0x1
1007f1864:     	str	x8, [x23]
1007f1868:     	ldr	x22, [sp, #0x128]
1007f186c:     	b.eq	0x1007f1958 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x904>
1007f1870:     	ldr	x8, [x25]
1007f1874:     	subs	x8, x8, #0x1
1007f1878:     	str	x8, [x25]
1007f187c:     	b.eq	0x1007f1978 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x924>
1007f1880:     	ldr	x8, [x19]
1007f1884:     	subs	x8, x8, #0x1
1007f1888:     	str	x8, [x19]
1007f188c:     	b.eq	0x1007f1998 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x944>
1007f1890:     	ldur	x8, [x29, #-0x90]
1007f1894:     	ldp	x0, x20, [x22, #0x60]
1007f1898:     	ldr	x19, [x22, #0x70]
1007f189c:     	ldur	q0, [x29, #-0xa0]
1007f18a0:     	str	q0, [x22, #0x60]
1007f18a4:     	str	x8, [x22, #0x70]
1007f18a8:     	cbz	x0, 0x1007f18c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x874>
1007f18ac:     	ldr	x8, [x0]
1007f18b0:     	subs	x8, x8, #0x1
1007f18b4:     	str	x8, [x0]
1007f18b8:     	b.ne	0x1007f18c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x874>
1007f18bc:     	ldr	x8, [x0, #0x8]
1007f18c0:     	ldr	x8, [x8, #0x30]
1007f18c4:     	blr	x8
1007f18c8:     	cbz	x20, 0x1007f18ec <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x898>
1007f18cc:     	ldr	x8, [x20]
1007f18d0:     	subs	x8, x8, #0x1
1007f18d4:     	str	x8, [x20]
1007f18d8:     	b.ne	0x1007f18ec <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x898>
1007f18dc:     	ldr	x8, [x20, #0x8]
1007f18e0:     	ldr	x8, [x8, #0x30]
1007f18e4:     	mov	x0, x20
1007f18e8:     	blr	x8
1007f18ec:     	mov	x0, #0x0                ; =0
1007f18f0:     	cbz	x19, 0x1007f1920 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x8cc>
1007f18f4:     	ldr	x8, [x19]
1007f18f8:     	subs	x8, x8, #0x1
1007f18fc:     	str	x8, [x19]
1007f1900:     	b.ne	0x1007f1920 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x8cc>
1007f1904:     	ldr	x8, [x19, #0x8]
1007f1908:     	ldr	x8, [x8, #0x30]
1007f190c:     	mov	x9, x19
1007f1910:     	mov	x19, x0
1007f1914:     	mov	x0, x9
1007f1918:     	blr	x8
1007f191c:     	mov	x0, x19
1007f1920:     	ldur	x8, [x29, #-0x60]
1007f1924:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f1928:     	ldr	x9, [x9, #0x10]
1007f192c:     	ldr	x9, [x9]
1007f1930:     	cmp	x9, x8
1007f1934:     	b.ne	0x1007f44e4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3490>
1007f1938:     	add	sp, sp, #0x200
1007f193c:     	ldp	x29, x30, [sp, #0x50]
1007f1940:     	ldp	x20, x19, [sp, #0x40]
1007f1944:     	ldp	x22, x21, [sp, #0x30]
1007f1948:     	ldp	x24, x23, [sp, #0x20]
1007f194c:     	ldp	x26, x25, [sp, #0x10]
1007f1950:     	ldp	x28, x27, [sp], #0x60
1007f1954:     	ret
1007f1958:     	ldr	x8, [x23, #0x8]
1007f195c:     	ldr	x8, [x8, #0x30]
1007f1960:     	mov	x0, x23
1007f1964:     	blr	x8
1007f1968:     	ldr	x8, [x25]
1007f196c:     	subs	x8, x8, #0x1
1007f1970:     	str	x8, [x25]
1007f1974:     	b.ne	0x1007f1880 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x82c>
1007f1978:     	ldr	x8, [x25, #0x8]
1007f197c:     	ldr	x8, [x8, #0x30]
1007f1980:     	mov	x0, x25
1007f1984:     	blr	x8
1007f1988:     	ldr	x8, [x19]
1007f198c:     	subs	x8, x8, #0x1
1007f1990:     	str	x8, [x19]
1007f1994:     	b.ne	0x1007f1890 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x83c>
1007f1998:     	ldr	x8, [x19, #0x8]
1007f199c:     	ldr	x8, [x8, #0x30]
1007f19a0:     	mov	x0, x19
1007f19a4:     	blr	x8
1007f19a8:     	b	0x1007f1890 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x83c>
1007f19ac:     	ldr	x8, [x0, #0x8]
1007f19b0:     	ldr	x8, [x8, #0x30]
1007f19b4:     	blr	x8
1007f19b8:     	mov	x9, x19
1007f19bc:     	ldr	x8, [x23]
1007f19c0:     	subs	x8, x8, #0x1
1007f19c4:     	str	x8, [x23]
1007f19c8:     	b.ne	0x1007f1698 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x644>
1007f19cc:     	b	0x1007f1684 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x630>
1007f19d0:     	ldr	q0, [x22, #0x60]
1007f19d4:     	stur	q0, [x29, #-0xa0]
1007f19d8:     	ldr	x8, [x22, #0x70]
1007f19dc:     	stur	x8, [x29, #-0x90]
1007f19e0:     	stp	xzr, xzr, [x22, #0x68]
1007f19e4:     	str	xzr, [x22, #0x60]
1007f19e8:     	mov	x24, x26
1007f19ec:     	mov	x25, x27
1007f19f0:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
1007f19f4:     	b	0x1007f1478 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x424>
1007f19f8:     	mov	x20, x0
1007f19fc:     	bl	0x10249e704 <_MAKE_ITERATOR>
1007f1a00:     	mov	x9, x0
1007f1a04:     	ldr	x8, [x20]
1007f1a08:     	subs	x8, x8, #0x1
1007f1a0c:     	str	x8, [x20]
1007f1a10:     	str	x0, [sp, #0xd0]
1007f1a14:     	b.ne	0x1007f1a2c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x9d8>
1007f1a18:     	ldr	x8, [x20, #0x8]
1007f1a1c:     	ldr	x8, [x8, #0x30]
1007f1a20:     	mov	x0, x20
1007f1a24:     	blr	x8
1007f1a28:     	ldr	x9, [sp, #0xd0]
1007f1a2c:     	cbz	x9, 0x1007f2e8c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1e38>
1007f1a30:     	mov	x26, #0x0               ; =0
1007f1a34:     	mov	x11, #0x0               ; =0
1007f1a38:     	mov	x17, #0x0               ; =0
1007f1a3c:     	str	xzr, [sp, #0xf8]
1007f1a40:     	mov	x8, #0x0                ; =0
1007f1a44:     	mov	x10, #0x0               ; =0
1007f1a48:     	mov	x12, #0x0               ; =0
1007f1a4c:     	mov	x13, #0x0               ; =0
1007f1a50:     	mov	x14, #0x0               ; =0
1007f1a54:     	mov	x20, #0x0               ; =0
1007f1a58:     	mov	x16, #0x0               ; =0
1007f1a5c:     	stp	x17, x8, [sp, #0x100]
1007f1a60:     	stp	x13, x16, [sp, #0xe8]
1007f1a64:     	str	x14, [sp, #0xe0]
1007f1a68:     	stp	x10, x12, [sp, #0x118]
1007f1a6c:     	str	x11, [sp, #0x110]
1007f1a70:     	ldr	x8, [x9, #0x8]
1007f1a74:     	ldr	x8, [x8, #0xe0]
1007f1a78:     	cbz	x8, 0x1007f3f40 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2eec>
1007f1a7c:     	mov	x0, x9
1007f1a80:     	blr	x8
1007f1a84:     	cbz	x0, 0x1007f3f50 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2efc>
1007f1a88:     	mov	x21, x0
1007f1a8c:     	cbz	x26, 0x1007f1ab0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xa5c>
1007f1a90:     	ldr	x8, [x26]
1007f1a94:     	subs	x8, x8, #0x1
1007f1a98:     	str	x8, [x26]
1007f1a9c:     	b.ne	0x1007f1ab0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xa5c>
1007f1aa0:     	ldr	x8, [x26, #0x8]
1007f1aa4:     	ldr	x8, [x8, #0x30]
1007f1aa8:     	mov	x0, x26
1007f1aac:     	blr	x8
1007f1ab0:     	mov	x0, x21
1007f1ab4:     	bl	0x10249e804 <_MAKE_UNPACK_ITERATOR>
1007f1ab8:     	cbz	x0, 0x1007f2f6c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1f18>
1007f1abc:     	mov	x28, x0
1007f1ac0:     	ldr	x8, [x0, #0x8]
1007f1ac4:     	ldr	x8, [x8, #0xe0]
1007f1ac8:     	blr	x8
1007f1acc:     	str	x0, [sp, #0xc8]
1007f1ad0:     	cbz	x0, 0x1007f42c0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x326c>
1007f1ad4:     	ldr	x8, [x28, #0x8]
1007f1ad8:     	ldr	x8, [x8, #0xe0]
1007f1adc:     	mov	x0, x28
1007f1ae0:     	blr	x8
1007f1ae4:     	str	x0, [sp, #0xd8]
1007f1ae8:     	cbz	x0, 0x1007f42d8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3284>
1007f1aec:     	sub	x1, x29, #0xa0
1007f1af0:     	mov	x0, x22
1007f1af4:     	mov	x2, x28
1007f1af8:     	mov	w3, #0x2                ; =2
1007f1afc:     	bl	0x1007f47a4 <_UNPACK_ITERATOR_CHECK>
1007f1b00:     	tbz	w0, #0x0, 0x1007f42f4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x32a0>
1007f1b04:     	ldr	x8, [x28]
1007f1b08:     	subs	x8, x8, #0x1
1007f1b0c:     	str	x8, [x28]
1007f1b10:     	b.ne	0x1007f1b24 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xad0>
1007f1b14:     	ldr	x8, [x28, #0x8]
1007f1b18:     	ldr	x8, [x8, #0x30]
1007f1b1c:     	mov	x0, x28
1007f1b20:     	blr	x8
1007f1b24:     	ldr	x9, [sp, #0xc8]
1007f1b28:     	ldr	x8, [x9]
1007f1b2c:     	add	x8, x8, #0x1
1007f1b30:     	str	x8, [x9]
1007f1b34:     	ldr	x0, [sp, #0xf0]
1007f1b38:     	cbz	x0, 0x1007f1b5c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xb08>
1007f1b3c:     	ldr	x8, [x0]
1007f1b40:     	subs	x8, x8, #0x1
1007f1b44:     	str	x8, [x0]
1007f1b48:     	b.ne	0x1007f1b5c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xb08>
1007f1b4c:     	ldr	x8, [x0, #0x8]
1007f1b50:     	ldr	x8, [x8, #0x30]
1007f1b54:     	blr	x8
1007f1b58:     	ldr	x9, [sp, #0xc8]
1007f1b5c:     	ldr	x8, [x9]
1007f1b60:     	subs	x8, x8, #0x1
1007f1b64:     	str	x8, [x9]
1007f1b68:     	b.ne	0x1007f1b7c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xb28>
1007f1b6c:     	ldr	x8, [x9, #0x8]
1007f1b70:     	ldr	x8, [x8, #0x30]
1007f1b74:     	ldr	x0, [sp, #0xc8]
1007f1b78:     	blr	x8
1007f1b7c:     	ldr	x9, [sp, #0xd8]
1007f1b80:     	ldr	x8, [x9]
1007f1b84:     	add	x8, x8, #0x1
1007f1b88:     	str	x8, [x9]
1007f1b8c:     	cbz	x20, 0x1007f1bb0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xb5c>
1007f1b90:     	ldr	x8, [x20]
1007f1b94:     	subs	x8, x8, #0x1
1007f1b98:     	str	x8, [x20]
1007f1b9c:     	b.ne	0x1007f1bb0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xb5c>
1007f1ba0:     	ldr	x8, [x20, #0x8]
1007f1ba4:     	ldr	x8, [x8, #0x30]
1007f1ba8:     	mov	x0, x20
1007f1bac:     	blr	x8
1007f1bb0:     	stp	x21, x24, [sp, #0xb8]
1007f1bb4:     	ldr	x9, [sp, #0xd8]
1007f1bb8:     	ldr	x8, [x9]
1007f1bbc:     	subs	x8, x8, #0x1
1007f1bc0:     	str	x8, [x9]
1007f1bc4:     	b.ne	0x1007f1bd8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xb84>
1007f1bc8:     	ldr	x0, [sp, #0xd8]
1007f1bcc:     	ldr	x8, [x0, #0x8]
1007f1bd0:     	ldr	x8, [x8, #0x30]
1007f1bd4:     	blr	x8
1007f1bd8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f1bdc:     	ldr	x2, [x8, #0x278]
1007f1be0:     	mov	x0, x22
1007f1be4:     	ldr	x1, [sp, #0xd8]
1007f1be8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f1bec:     	cbz	x0, 0x1007f2f9c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1f48>
1007f1bf0:     	mov	x24, x0
1007f1bf4:     	mov	w8, #0x2a               ; =42
1007f1bf8:     	str	w8, [x23, #0x28]
1007f1bfc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f1c00:     	ldr	x2, [x8, #0x2a0]
1007f1c04:     	mov	x0, x22
1007f1c08:     	mov	x1, x24
1007f1c0c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007f1c10:     	mov	x21, x0
1007f1c14:     	ldr	x8, [x24]
1007f1c18:     	subs	x8, x8, #0x1
1007f1c1c:     	str	x8, [x24]
1007f1c20:     	b.ne	0x1007f1c34 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xbe0>
1007f1c24:     	ldr	x8, [x24, #0x8]
1007f1c28:     	ldr	x8, [x8, #0x30]
1007f1c2c:     	mov	x0, x24
1007f1c30:     	blr	x8
1007f1c34:     	ldr	x24, [sp, #0xc0]
1007f1c38:     	ldr	x0, [sp, #0xd0]
1007f1c3c:     	mov	x11, x27
1007f1c40:     	cbz	x21, 0x1007f2fc8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1f74>
1007f1c44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f1c48:     	ldr	x8, [x8, #0x3a0]
1007f1c4c:     	cmp	x21, x8
1007f1c50:     	b.eq	0x1007f1cd4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xc80>
1007f1c54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f1c58:     	ldr	x8, [x8, #0x380]
1007f1c5c:     	cmp	x21, x8
1007f1c60:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f1c64:     	ldr	x8, [x8, #0x388]
1007f1c68:     	ccmp	x21, x8, #0x4, ne
1007f1c6c:     	b.eq	0x1007f258c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1538>
1007f1c70:     	ldr	x8, [x21, #0x8]
1007f1c74:     	ldr	x9, [x8, #0x60]
1007f1c78:     	cbz	x9, 0x1007f1c94 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xc40>
1007f1c7c:     	ldr	x9, [x9, #0x48]
1007f1c80:     	cbz	x9, 0x1007f1c94 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xc40>
1007f1c84:     	mov	x0, x21
1007f1c88:     	blr	x9
1007f1c8c:     	sxtw	x0, w0
1007f1c90:     	b	0x1007f1cc8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xc74>
1007f1c94:     	ldr	x9, [x8, #0x70]
1007f1c98:     	cbz	x9, 0x1007f1cb0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xc5c>
1007f1c9c:     	ldr	x9, [x9]
1007f1ca0:     	cbz	x9, 0x1007f1cb0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xc5c>
1007f1ca4:     	mov	x0, x21
1007f1ca8:     	blr	x9
1007f1cac:     	b	0x1007f1cc8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xc74>
1007f1cb0:     	ldr	x8, [x8, #0x68]
1007f1cb4:     	cbz	x8, 0x1007f1cd4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xc80>
1007f1cb8:     	ldr	x8, [x8]
1007f1cbc:     	cbz	x8, 0x1007f1cd4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xc80>
1007f1cc0:     	mov	x0, x21
1007f1cc4:     	blr	x8
1007f1cc8:     	cmp	x0, #0x0
1007f1ccc:     	mov	x11, x27
1007f1cd0:     	b.le	0x1007f2588 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1534>
1007f1cd4:     	mov	w24, #0x0               ; =0
1007f1cd8:     	ldr	x8, [x21]
1007f1cdc:     	subs	x8, x8, #0x1
1007f1ce0:     	str	x8, [x21]
1007f1ce4:     	b.ne	0x1007f1cfc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xca8>
1007f1ce8:     	ldr	x8, [x21, #0x8]
1007f1cec:     	ldr	x8, [x8, #0x30]
1007f1cf0:     	mov	x0, x21
1007f1cf4:     	blr	x8
1007f1cf8:     	mov	x11, x27
1007f1cfc:     	tbz	w24, #0x0, 0x1007f1f0c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xeb8>
1007f1d00:     	cbz	x19, 0x1007f309c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2048>
1007f1d04:     	mov	w8, #0x3b               ; =59
1007f1d08:     	str	w8, [x23, #0x28]
1007f1d0c:     	mov	x0, x22
1007f1d10:     	mov	x1, x19
1007f1d14:     	ldr	x2, [sp, #0xd8]
1007f1d18:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f1d1c:     	ldr	x24, [sp, #0xc0]
1007f1d20:     	cbz	x0, 0x1007f318c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2138>
1007f1d24:     	mov	x21, x0
1007f1d28:     	ldr	x0, [sp, #0x110]
1007f1d2c:     	cbz	x0, 0x1007f1d4c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xcf8>
1007f1d30:     	ldr	x8, [x0]
1007f1d34:     	subs	x8, x8, #0x1
1007f1d38:     	str	x8, [x0]
1007f1d3c:     	b.ne	0x1007f1d4c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xcf8>
1007f1d40:     	ldr	x8, [x0, #0x8]
1007f1d44:     	ldr	x8, [x8, #0x30]
1007f1d48:     	blr	x8
1007f1d4c:     	bl	0x1007f504c <_module_var_accessor_backend$services$cli_providers$cli_image_inputs$Path>
1007f1d50:     	cbz	x0, 0x1007f44a4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3450>
1007f1d54:     	str	x21, [sp, #0xb0]
1007f1d58:     	cbz	x24, 0x1007f31b8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2164>
1007f1d5c:     	mov	x1, x0
1007f1d60:     	mov	w8, #0x3c               ; =60
1007f1d64:     	str	w8, [x23, #0x28]
1007f1d68:     	mov	x0, x22
1007f1d6c:     	mov	x2, x24
1007f1d70:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f1d74:     	cbz	x0, 0x1007f33f4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x23a0>
1007f1d78:     	mov	x26, x0
1007f1d7c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f1d80:     	ldr	x20, [x8, #0x378]
1007f1d84:     	mov	x0, x22
1007f1d88:     	mov	w1, #0x3                ; =3
1007f1d8c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007f1d90:     	mov	x28, x0
1007f1d94:     	ldr	x8, [x20]
1007f1d98:     	add	x8, x8, #0x1
1007f1d9c:     	str	x8, [x20]
1007f1da0:     	str	x20, [x0, #0x18]
1007f1da4:     	adrp	x20, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007f1da8:     	add	x20, x20, #0xf78
1007f1dac:     	ldr	x2, [x20, #0x48]
1007f1db0:     	mov	x0, x22
1007f1db4:     	ldr	x1, [sp, #0xc8]
1007f1db8:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007f1dbc:     	cbz	x0, 0x1007f35c0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x256c>
1007f1dc0:     	str	x0, [x28, #0x20]
1007f1dc4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f1dc8:     	ldr	x2, [x8, #0x390]
1007f1dcc:     	mov	x0, x22
1007f1dd0:     	mov	x1, x21
1007f1dd4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f1dd8:     	cbz	x0, 0x1007f2f5c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1f08>
1007f1ddc:     	mov	x24, x0
1007f1de0:     	ldr	x2, [x20, #0x1b8]
1007f1de4:     	mov	x0, x22
1007f1de8:     	mov	x1, x24
1007f1dec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f1df0:     	mov	x21, x0
1007f1df4:     	ldr	x8, [x24]
1007f1df8:     	subs	x8, x8, #0x1
1007f1dfc:     	str	x8, [x24]
1007f1e00:     	b.ne	0x1007f1e14 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xdc0>
1007f1e04:     	ldr	x8, [x24, #0x8]
1007f1e08:     	ldr	x8, [x8, #0x30]
1007f1e0c:     	mov	x0, x24
1007f1e10:     	blr	x8
1007f1e14:     	cbz	x21, 0x1007f2f5c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1f08>
1007f1e18:     	mov	w8, #0x3c               ; =60
1007f1e1c:     	str	w8, [x23, #0x28]
1007f1e20:     	mov	x0, x22
1007f1e24:     	mov	x1, x21
1007f1e28:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007f1e2c:     	mov	x24, x0
1007f1e30:     	ldr	x8, [x21]
1007f1e34:     	subs	x8, x8, #0x1
1007f1e38:     	str	x8, [x21]
1007f1e3c:     	b.ne	0x1007f1e50 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xdfc>
1007f1e40:     	ldr	x8, [x21, #0x8]
1007f1e44:     	ldr	x8, [x8, #0x30]
1007f1e48:     	mov	x0, x21
1007f1e4c:     	blr	x8
1007f1e50:     	cbz	x24, 0x1007f2f5c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1f08>
1007f1e54:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007f1e58:     	add	x8, x8, #0xf78
1007f1e5c:     	ldr	x2, [x8, #0x48]
1007f1e60:     	mov	x0, x22
1007f1e64:     	mov	x1, x24
1007f1e68:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007f1e6c:     	mov	x21, x0
1007f1e70:     	ldr	x8, [x24]
1007f1e74:     	subs	x8, x8, #0x1
1007f1e78:     	str	x8, [x24]
1007f1e7c:     	b.ne	0x1007f1e90 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xe3c>
1007f1e80:     	ldr	x8, [x24, #0x8]
1007f1e84:     	ldr	x8, [x8, #0x30]
1007f1e88:     	mov	x0, x24
1007f1e8c:     	blr	x8
1007f1e90:     	cbz	x21, 0x1007f2f5c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1f08>
1007f1e94:     	str	x21, [x28, #0x28]
1007f1e98:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007f1e9c:     	add	x8, x8, #0xf78
1007f1ea0:     	ldr	x0, [x8, #0x48]
1007f1ea4:     	mov	x1, x28
1007f1ea8:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
1007f1eac:     	mov	x24, x0
1007f1eb0:     	ldr	x8, [x28]
1007f1eb4:     	subs	x8, x8, #0x1
1007f1eb8:     	str	x8, [x28]
1007f1ebc:     	b.ne	0x1007f1ed0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xe7c>
1007f1ec0:     	ldr	x8, [x28, #0x8]
1007f1ec4:     	ldr	x8, [x8, #0x30]
1007f1ec8:     	mov	x0, x28
1007f1ecc:     	blr	x8
1007f1ed0:     	mov	x0, x26
1007f1ed4:     	mov	x1, x24
1007f1ed8:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
1007f1edc:     	mov	x21, x0
1007f1ee0:     	ldr	x8, [x26]
1007f1ee4:     	subs	x8, x8, #0x1
1007f1ee8:     	str	x8, [x26]
1007f1eec:     	ldr	x20, [sp, #0x100]
1007f1ef0:     	b.eq	0x1007f2290 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x123c>
1007f1ef4:     	ldr	x8, [x24]
1007f1ef8:     	subs	x8, x8, #0x1
1007f1efc:     	str	x8, [x24]
1007f1f00:     	b.eq	0x1007f22b0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x125c>
1007f1f04:     	cbnz	x21, 0x1007f22c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1270>
1007f1f08:     	b	0x1007f3700 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x26ac>
1007f1f0c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f1f10:     	ldr	x2, [x8, #0x2a8]
1007f1f14:     	mov	x0, x22
1007f1f18:     	ldr	x1, [sp, #0xd8]
1007f1f1c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f1f20:     	cbz	x0, 0x1007f2e9c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1e48>
1007f1f24:     	mov	x21, x0
1007f1f28:     	mov	w8, #0x2b               ; =43
1007f1f2c:     	str	w8, [x23, #0x28]
1007f1f30:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f1f34:     	ldr	x2, [x8, #0x2b0]
1007f1f38:     	mov	x0, x22
1007f1f3c:     	mov	x1, x21
1007f1f40:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007f1f44:     	mov	x24, x0
1007f1f48:     	ldr	x8, [x21]
1007f1f4c:     	subs	x8, x8, #0x1
1007f1f50:     	str	x8, [x21]
1007f1f54:     	b.ne	0x1007f1f68 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xf14>
1007f1f58:     	ldr	x8, [x21, #0x8]
1007f1f5c:     	ldr	x8, [x8, #0x30]
1007f1f60:     	mov	x0, x21
1007f1f64:     	blr	x8
1007f1f68:     	cbz	x24, 0x1007f2e9c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1e48>
1007f1f6c:     	mov	x0, x24
1007f1f70:     	bl	0x10249e804 <_MAKE_UNPACK_ITERATOR>
1007f1f74:     	mov	x21, x0
1007f1f78:     	ldr	x8, [x24]
1007f1f7c:     	subs	x8, x8, #0x1
1007f1f80:     	str	x8, [x24]
1007f1f84:     	b.ne	0x1007f1f98 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xf44>
1007f1f88:     	ldr	x8, [x24, #0x8]
1007f1f8c:     	ldr	x8, [x8, #0x30]
1007f1f90:     	mov	x0, x24
1007f1f94:     	blr	x8
1007f1f98:     	cbz	x21, 0x1007f2e9c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1e48>
1007f1f9c:     	ldr	x8, [x21, #0x8]
1007f1fa0:     	ldr	x8, [x8, #0xe0]
1007f1fa4:     	mov	x0, x21
1007f1fa8:     	blr	x8
1007f1fac:     	str	x0, [sp, #0xa8]
1007f1fb0:     	cbz	x0, 0x1007f44e8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3494>
1007f1fb4:     	mov	x24, x0
1007f1fb8:     	ldr	x8, [x21, #0x8]
1007f1fbc:     	ldr	x8, [x8, #0xe0]
1007f1fc0:     	mov	x0, x21
1007f1fc4:     	blr	x8
1007f1fc8:     	str	x0, [sp, #0x90]
1007f1fcc:     	cbz	x0, 0x1007f451c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x34c8>
1007f1fd0:     	ldr	x8, [x21, #0x8]
1007f1fd4:     	ldr	x8, [x8, #0xe0]
1007f1fd8:     	mov	x0, x21
1007f1fdc:     	blr	x8
1007f1fe0:     	str	x0, [sp, #0xb0]
1007f1fe4:     	cbz	x0, 0x1007f4568 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3514>
1007f1fe8:     	sub	x1, x29, #0xa0
1007f1fec:     	mov	x0, x22
1007f1ff0:     	mov	x2, x21
1007f1ff4:     	mov	w3, #0x3                ; =3
1007f1ff8:     	bl	0x1007f47a4 <_UNPACK_ITERATOR_CHECK>
1007f1ffc:     	tbz	w0, #0x0, 0x1007f4688 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3634>
1007f2000:     	ldr	x8, [x21]
1007f2004:     	subs	x8, x8, #0x1
1007f2008:     	str	x8, [x21]
1007f200c:     	b.ne	0x1007f2020 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xfcc>
1007f2010:     	ldr	x8, [x21, #0x8]
1007f2014:     	ldr	x8, [x8, #0x30]
1007f2018:     	mov	x0, x21
1007f201c:     	blr	x8
1007f2020:     	ldr	x8, [x24]
1007f2024:     	add	x8, x8, #0x1
1007f2028:     	str	x8, [x24]
1007f202c:     	ldr	x0, [sp, #0xe0]
1007f2030:     	cbz	x0, 0x1007f2050 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xffc>
1007f2034:     	ldr	x8, [x0]
1007f2038:     	subs	x8, x8, #0x1
1007f203c:     	str	x8, [x0]
1007f2040:     	b.ne	0x1007f2050 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xffc>
1007f2044:     	ldr	x8, [x0, #0x8]
1007f2048:     	ldr	x8, [x8, #0x30]
1007f204c:     	blr	x8
1007f2050:     	ldr	x8, [x24]
1007f2054:     	subs	x8, x8, #0x1
1007f2058:     	str	x8, [x24]
1007f205c:     	b.ne	0x1007f2070 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x101c>
1007f2060:     	ldr	x8, [x24, #0x8]
1007f2064:     	ldr	x8, [x8, #0x30]
1007f2068:     	mov	x0, x24
1007f206c:     	blr	x8
1007f2070:     	ldr	x24, [sp, #0x90]
1007f2074:     	ldr	x8, [x24]
1007f2078:     	add	x8, x8, #0x1
1007f207c:     	str	x8, [x24]
1007f2080:     	ldr	x0, [sp, #0xe8]
1007f2084:     	cbz	x0, 0x1007f20a4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1050>
1007f2088:     	ldr	x8, [x0]
1007f208c:     	subs	x8, x8, #0x1
1007f2090:     	str	x8, [x0]
1007f2094:     	b.ne	0x1007f20a4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1050>
1007f2098:     	ldr	x8, [x0, #0x8]
1007f209c:     	ldr	x8, [x8, #0x30]
1007f20a0:     	blr	x8
1007f20a4:     	ldr	x8, [x24]
1007f20a8:     	subs	x8, x8, #0x1
1007f20ac:     	str	x8, [x24]
1007f20b0:     	ldr	x21, [sp, #0xb0]
1007f20b4:     	b.ne	0x1007f20c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1074>
1007f20b8:     	ldr	x8, [x24, #0x8]
1007f20bc:     	ldr	x8, [x8, #0x30]
1007f20c0:     	mov	x0, x24
1007f20c4:     	blr	x8
1007f20c8:     	ldr	x8, [x21]
1007f20cc:     	add	x8, x8, #0x1
1007f20d0:     	str	x8, [x21]
1007f20d4:     	ldr	x0, [sp, #0x120]
1007f20d8:     	cbz	x0, 0x1007f20f8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x10a4>
1007f20dc:     	ldr	x8, [x0]
1007f20e0:     	subs	x8, x8, #0x1
1007f20e4:     	str	x8, [x0]
1007f20e8:     	b.ne	0x1007f20f8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x10a4>
1007f20ec:     	ldr	x8, [x0, #0x8]
1007f20f0:     	ldr	x8, [x8, #0x30]
1007f20f4:     	blr	x8
1007f20f8:     	ldr	x8, [x21]
1007f20fc:     	subs	x8, x8, #0x1
1007f2100:     	str	x8, [x21]
1007f2104:     	adrp	x24, 0x1025c9000 <__MergedGlobals+0x9c>
1007f2108:     	b.ne	0x1007f211c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x10c8>
1007f210c:     	ldr	x8, [x21, #0x8]
1007f2110:     	ldr	x8, [x8, #0x30]
1007f2114:     	mov	x0, x21
1007f2118:     	blr	x8
1007f211c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007f2120:     	ldr	x0, [x8, #0xac8]
1007f2124:     	ldr	x21, [x0, #0x20]
1007f2128:     	ldrb	w8, [x21, #0xa]
1007f212c:     	cbz	w8, 0x1007f2dc8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1d74>
1007f2130:     	ldr	w8, [x21, #0xc]
1007f2134:     	cbnz	w8, 0x1007f214c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x10f8>
1007f2138:     	adrp	x10, 0x1025c9000 <__MergedGlobals+0x9c>
1007f213c:     	ldr	w8, [x10, #0xaa0]
1007f2140:     	add	w9, w8, #0x1
1007f2144:     	str	w9, [x10, #0xaa0]
1007f2148:     	str	w8, [x21, #0xc]
1007f214c:     	ldr	w9, [x24, #0xaac]
1007f2150:     	cmp	w8, w9
1007f2154:     	b.ne	0x1007f2164 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1110>
1007f2158:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f215c:     	ldr	x0, [x8, #0x1b8]
1007f2160:     	b	0x1007f2184 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1130>
1007f2164:     	str	w8, [x24, #0xaac]
1007f2168:     	adrp	x24, 0x102604000 <__MergedGlobals.83+0x480>
1007f216c:     	add	x24, x24, #0x1b8
1007f2170:     	ldr	x1, [x24, #0x100]
1007f2174:     	ldr	x2, [x1, #0x18]
1007f2178:     	mov	x0, x21
1007f217c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007f2180:     	str	x0, [x24]
1007f2184:     	tbnz	x0, #0x3f, 0x1007f2e08 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1db4>
1007f2188:     	ldrb	w8, [x21, #0x9]
1007f218c:     	mov	w9, #0x1                ; =1
1007f2190:     	lsl	x8, x9, x8
1007f2194:     	add	x8, x21, x8
1007f2198:     	add	x24, x8, #0x20
1007f219c:     	add	x8, x24, x0, lsl #4
1007f21a0:     	ldr	x1, [x8, #0x8]
1007f21a4:     	cbz	x1, 0x1007f2ddc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1d88>
1007f21a8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007f21ac:     	add	x8, x8, #0xf78
1007f21b0:     	ldr	x2, [x8, #0x160]
1007f21b4:     	mov	x0, x22
1007f21b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f21bc:     	cbz	x0, 0x1007f3768 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2714>
1007f21c0:     	mov	x21, x0
1007f21c4:     	mov	w8, #0x2c               ; =44
1007f21c8:     	str	w8, [x23, #0x28]
1007f21cc:     	mov	x0, x22
1007f21d0:     	mov	x1, x21
1007f21d4:     	ldr	x24, [sp, #0xa8]
1007f21d8:     	mov	x2, x24
1007f21dc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f21e0:     	mov	x10, x0
1007f21e4:     	ldr	x8, [x21]
1007f21e8:     	subs	x8, x8, #0x1
1007f21ec:     	str	x8, [x21]
1007f21f0:     	str	x0, [sp, #0xa0]
1007f21f4:     	b.ne	0x1007f220c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x11b8>
1007f21f8:     	ldr	x8, [x21, #0x8]
1007f21fc:     	ldr	x8, [x8, #0x30]
1007f2200:     	mov	x0, x21
1007f2204:     	blr	x8
1007f2208:     	ldr	x10, [sp, #0xa0]
1007f220c:     	cbz	x10, 0x1007f3804 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x27b0>
1007f2210:     	ldr	x0, [sp, #0x118]
1007f2214:     	cbz	x0, 0x1007f2238 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x11e4>
1007f2218:     	ldr	x8, [x0]
1007f221c:     	subs	x8, x8, #0x1
1007f2220:     	str	x8, [x0]
1007f2224:     	b.ne	0x1007f2238 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x11e4>
1007f2228:     	ldr	x8, [x0, #0x8]
1007f222c:     	ldr	x8, [x8, #0x30]
1007f2230:     	blr	x8
1007f2234:     	ldr	x10, [sp, #0xa0]
1007f2238:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f223c:     	ldr	x8, [x8, #0x3a0]
1007f2240:     	cmp	x10, x8
1007f2244:     	b.eq	0x1007f25c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1574>
1007f2248:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f224c:     	ldr	x8, [x8, #0x380]
1007f2250:     	cmp	x10, x8
1007f2254:     	b.eq	0x1007f3c08 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2bb4>
1007f2258:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f225c:     	ldr	x8, [x8, #0x388]
1007f2260:     	cmp	x10, x8
1007f2264:     	b.eq	0x1007f3c08 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2bb4>
1007f2268:     	ldr	x8, [x10, #0x8]
1007f226c:     	ldr	x9, [x8, #0x60]
1007f2270:     	cbz	x9, 0x1007f2568 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1514>
1007f2274:     	ldr	x9, [x9, #0x48]
1007f2278:     	cbz	x9, 0x1007f2568 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1514>
1007f227c:     	mov	x0, x10
1007f2280:     	blr	x9
1007f2284:     	sxtw	x0, w0
1007f2288:     	ldr	x24, [sp, #0xa8]
1007f228c:     	b	0x1007f25bc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1568>
1007f2290:     	ldr	x8, [x26, #0x8]
1007f2294:     	ldr	x8, [x8, #0x30]
1007f2298:     	mov	x0, x26
1007f229c:     	blr	x8
1007f22a0:     	ldr	x8, [x24]
1007f22a4:     	subs	x8, x8, #0x1
1007f22a8:     	str	x8, [x24]
1007f22ac:     	b.ne	0x1007f1f04 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xeb0>
1007f22b0:     	ldr	x8, [x24, #0x8]
1007f22b4:     	ldr	x8, [x8, #0x30]
1007f22b8:     	mov	x0, x24
1007f22bc:     	blr	x8
1007f22c0:     	cbz	x21, 0x1007f3700 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x26ac>
1007f22c4:     	str	x21, [sp, #0xa8]
1007f22c8:     	adrp	x24, 0x1025c9000 <__MergedGlobals+0x9c>
1007f22cc:     	cbz	x20, 0x1007f22f0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x129c>
1007f22d0:     	ldr	x8, [x20]
1007f22d4:     	subs	x8, x8, #0x1
1007f22d8:     	str	x8, [x20]
1007f22dc:     	b.ne	0x1007f22f0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x129c>
1007f22e0:     	ldr	x8, [x20, #0x8]
1007f22e4:     	ldr	x8, [x8, #0x30]
1007f22e8:     	mov	x0, x20
1007f22ec:     	blr	x8
1007f22f0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007f22f4:     	ldr	x0, [x8, #0xac8]
1007f22f8:     	ldr	x21, [x0, #0x20]
1007f22fc:     	ldrb	w8, [x21, #0xa]
1007f2300:     	cbz	w8, 0x1007f2d6c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1d18>
1007f2304:     	ldr	w8, [x21, #0xc]
1007f2308:     	cbnz	w8, 0x1007f2320 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x12cc>
1007f230c:     	adrp	x10, 0x1025c9000 <__MergedGlobals+0x9c>
1007f2310:     	ldr	w8, [x10, #0xaa0]
1007f2314:     	add	w9, w8, #0x1
1007f2318:     	str	w9, [x10, #0xaa0]
1007f231c:     	str	w8, [x21, #0xc]
1007f2320:     	ldr	w9, [x24, #0xac0]
1007f2324:     	cmp	w8, w9
1007f2328:     	b.ne	0x1007f2338 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x12e4>
1007f232c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2330:     	ldr	x0, [x8, #0x1e0]
1007f2334:     	b	0x1007f2358 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1304>
1007f2338:     	str	w8, [x24, #0xac0]
1007f233c:     	adrp	x24, 0x102604000 <__MergedGlobals.83+0x480>
1007f2340:     	add	x24, x24, #0x1e0
1007f2344:     	ldr	x1, [x24, #0x1b8]
1007f2348:     	ldr	x2, [x1, #0x18]
1007f234c:     	mov	x0, x21
1007f2350:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007f2354:     	str	x0, [x24]
1007f2358:     	tbnz	x0, #0x3f, 0x1007f2dac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1d58>
1007f235c:     	ldrb	w8, [x21, #0x9]
1007f2360:     	mov	w9, #0x1                ; =1
1007f2364:     	lsl	x8, x9, x8
1007f2368:     	add	x8, x21, x8
1007f236c:     	add	x24, x8, #0x20
1007f2370:     	add	x8, x24, x0, lsl #4
1007f2374:     	ldr	x1, [x8, #0x8]
1007f2378:     	cbz	x1, 0x1007f2d80 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1d2c>
1007f237c:     	mov	w8, #0x3d               ; =61
1007f2380:     	str	w8, [x23, #0x28]
1007f2384:     	ldp	x28, x21, [sp, #0xa8]
1007f2388:     	stp	x21, x28, [x29, #-0x80]
1007f238c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2390:     	ldr	x2, [x8, #0x3a0]
1007f2394:     	sub	x3, x29, #0x80
1007f2398:     	mov	x0, x22
1007f239c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007f23a0:     	cbz	x0, 0x1007f3734 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x26e0>
1007f23a4:     	str	x21, [sp, #0x110]
1007f23a8:     	ldr	x8, [x0]
1007f23ac:     	ldr	x11, [sp, #0xf8]
1007f23b0:     	ldr	x24, [sp, #0x108]
1007f23b4:     	ldp	x9, x20, [sp, #0x118]
1007f23b8:     	ldp	x12, x26, [sp, #0xe0]
1007f23bc:     	mov	x10, x28
1007f23c0:     	subs	x8, x8, #0x1
1007f23c4:     	str	x8, [x0]
1007f23c8:     	mov	x21, x28
1007f23cc:     	b.ne	0x1007f2404 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x13b0>
1007f23d0:     	stp	x12, x20, [sp, #0xa8]
1007f23d4:     	ldr	x8, [x0, #0x8]
1007f23d8:     	ldr	x8, [x8, #0x30]
1007f23dc:     	mov	x20, x24
1007f23e0:     	mov	x28, x9
1007f23e4:     	mov	x24, x11
1007f23e8:     	blr	x8
1007f23ec:     	mov	x10, x21
1007f23f0:     	str	x24, [sp, #0xf8]
1007f23f4:     	str	x20, [sp, #0x108]
1007f23f8:     	ldp	x8, x9, [sp, #0xa8]
1007f23fc:     	stp	x28, x9, [sp, #0x118]
1007f2400:     	stp	x8, x26, [sp, #0xe0]
1007f2404:     	str	x10, [sp, #0x100]
1007f2408:     	cbz	x27, 0x1007f32c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2270>
1007f240c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007f2410:     	ldr	x0, [x8, #0xac8]
1007f2414:     	ldr	x21, [x0, #0x20]
1007f2418:     	ldrb	w8, [x21, #0xa]
1007f241c:     	adrp	x11, 0x1025c9000 <__MergedGlobals+0x9c>
1007f2420:     	cbz	w8, 0x1007f2d04 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1cb0>
1007f2424:     	ldr	w8, [x21, #0xc]
1007f2428:     	cbnz	w8, 0x1007f2440 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x13ec>
1007f242c:     	adrp	x10, 0x1025c9000 <__MergedGlobals+0x9c>
1007f2430:     	ldr	w8, [x10, #0xaa0]
1007f2434:     	add	w9, w8, #0x1
1007f2438:     	str	w9, [x10, #0xaa0]
1007f243c:     	str	w8, [x21, #0xc]
1007f2440:     	ldr	w9, [x11, #0xac4]
1007f2444:     	cmp	w8, w9
1007f2448:     	b.ne	0x1007f2458 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1404>
1007f244c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2450:     	ldr	x0, [x8, #0x1e8]
1007f2454:     	b	0x1007f2478 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1424>
1007f2458:     	str	w8, [x11, #0xac4]
1007f245c:     	adrp	x24, 0x102604000 <__MergedGlobals.83+0x480>
1007f2460:     	add	x24, x24, #0x1e8
1007f2464:     	ldr	x1, [x24, #0x1c8]
1007f2468:     	ldr	x2, [x1, #0x18]
1007f246c:     	mov	x0, x21
1007f2470:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007f2474:     	str	x0, [x24]
1007f2478:     	tbnz	x0, #0x3f, 0x1007f2d50 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1cfc>
1007f247c:     	ldrb	w8, [x21, #0x9]
1007f2480:     	mov	w9, #0x1                ; =1
1007f2484:     	lsl	x8, x9, x8
1007f2488:     	add	x8, x21, x8
1007f248c:     	add	x24, x8, #0x20
1007f2490:     	add	x8, x24, x0, lsl #4
1007f2494:     	ldr	x1, [x8, #0x8]
1007f2498:     	cbz	x1, 0x1007f2d1c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1cc8>
1007f249c:     	mov	w8, #0x3e               ; =62
1007f24a0:     	str	w8, [x23, #0x28]
1007f24a4:     	mov	x0, x22
1007f24a8:     	ldr	x2, [sp, #0x100]
1007f24ac:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f24b0:     	cbz	x0, 0x1007f2ff4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1fa0>
1007f24b4:     	mov	x24, x0
1007f24b8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007f24bc:     	mov	x21, x0
1007f24c0:     	ldr	x8, [x24]
1007f24c4:     	subs	x8, x8, #0x1
1007f24c8:     	str	x8, [x24]
1007f24cc:     	b.ne	0x1007f24e0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x148c>
1007f24d0:     	ldr	x8, [x24, #0x8]
1007f24d4:     	ldr	x8, [x8, #0x30]
1007f24d8:     	mov	x0, x24
1007f24dc:     	blr	x8
1007f24e0:     	cbz	x21, 0x1007f2ff4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1fa0>
1007f24e4:     	mov	x0, x27
1007f24e8:     	mov	x1, x21
1007f24ec:     	bl	0x10241197c <_LIST_APPEND1>
1007f24f0:     	ldr	x21, [x22, #0x10]
1007f24f4:     	ldr	x8, [x21, #0x28]
1007f24f8:     	add	x8, x8, #0x160
1007f24fc:     	ldar	w8, [x8]
1007f2500:     	ldr	x24, [sp, #0xc0]
1007f2504:     	cbnz	w8, 0x1007f2514 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x14c0>
1007f2508:     	add	x8, x21, #0x78
1007f250c:     	ldar	w8, [x8]
1007f2510:     	cbz	w8, 0x1007f2524 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x14d0>
1007f2514:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1007f2518:     	tbz	w0, #0x1f, 0x1007f2524 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x14d0>
1007f251c:     	ldur	x8, [x22, #0x60]
1007f2520:     	cbnz	x8, 0x1007f3b94 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2b40>
1007f2524:     	add	x8, x21, #0x68
1007f2528:     	ldar	w8, [x8]
1007f252c:     	cbz	w8, 0x1007f253c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x14e8>
1007f2530:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1007f2534:     	mov	x0, x22
1007f2538:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1007f253c:     	ldr	x1, [x22, #0x90]
1007f2540:     	ldr	x26, [sp, #0xb8]
1007f2544:     	ldp	x9, x20, [sp, #0xd0]
1007f2548:     	ldr	x15, [sp, #0xc8]
1007f254c:     	mov	x16, x15
1007f2550:     	ldp	x17, x8, [sp, #0x100]
1007f2554:     	ldp	x11, x10, [sp, #0x110]
1007f2558:     	ldr	x12, [sp, #0x120]
1007f255c:     	ldp	x14, x13, [sp, #0xe0]
1007f2560:     	cbz	x1, 0x1007f1a5c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xa08>
1007f2564:     	b	0x1007f44bc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3468>
1007f2568:     	ldr	x9, [x8, #0x70]
1007f256c:     	ldr	x24, [sp, #0xa8]
1007f2570:     	cbz	x9, 0x1007f25a4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1550>
1007f2574:     	ldr	x9, [x9]
1007f2578:     	cbz	x9, 0x1007f25a4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1550>
1007f257c:     	mov	x0, x10
1007f2580:     	blr	x9
1007f2584:     	b	0x1007f25bc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1568>
1007f2588:     	cbnz	x0, 0x1007f3e2c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2dd8>
1007f258c:     	mov	w24, #0x1               ; =1
1007f2590:     	ldr	x8, [x21]
1007f2594:     	subs	x8, x8, #0x1
1007f2598:     	str	x8, [x21]
1007f259c:     	b.ne	0x1007f1cfc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xca8>
1007f25a0:     	b	0x1007f1ce8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0xc94>
1007f25a4:     	ldr	x8, [x8, #0x68]
1007f25a8:     	cbz	x8, 0x1007f25c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1574>
1007f25ac:     	ldr	x8, [x8]
1007f25b0:     	cbz	x8, 0x1007f25c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1574>
1007f25b4:     	mov	x0, x10
1007f25b8:     	blr	x8
1007f25bc:     	cmp	x0, #0x0
1007f25c0:     	ldr	x10, [sp, #0xa0]
1007f25c4:     	b.le	0x1007f3bc4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2b70>
1007f25c8:     	mov	x0, x22
1007f25cc:     	ldr	x1, [sp, #0xb0]
1007f25d0:     	bl	0x10256fa2c <_BUILTIN_LEN>
1007f25d4:     	cbz	x0, 0x1007f3844 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x27f0>
1007f25d8:     	mov	x20, x0
1007f25dc:     	bl	0x1007f4938 <_module_var_accessor_backend$services$cli_providers$cli_image_inputs$MAX_INLINE_BYTES>
1007f25e0:     	cbz	x0, 0x1007f45d0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x357c>
1007f25e4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f25e8:     	ldr	x1, [x8, #0x2c8]
1007f25ec:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
1007f25f0:     	cbz	x0, 0x1007f3020 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1fcc>
1007f25f4:     	mov	x21, x0
1007f25f8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f25fc:     	ldr	x1, [x8, #0x2d0]
1007f2600:     	bl	0x102424cbc <_BINARY_OPERATION_FLOORDIV_OBJECT_OBJECT_LONG>
1007f2604:     	mov	x24, x0
1007f2608:     	ldr	x8, [x21]
1007f260c:     	subs	x8, x8, #0x1
1007f2610:     	str	x8, [x21]
1007f2614:     	b.ne	0x1007f2628 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x15d4>
1007f2618:     	ldr	x8, [x21, #0x8]
1007f261c:     	ldr	x8, [x8, #0x30]
1007f2620:     	mov	x0, x21
1007f2624:     	blr	x8
1007f2628:     	cbz	x24, 0x1007f3020 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1fcc>
1007f262c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2630:     	ldr	x1, [x8, #0x2d8]
1007f2634:     	mov	x0, x24
1007f2638:     	bl	0x102426d4c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_LONG>
1007f263c:     	mov	x21, x0
1007f2640:     	ldr	x8, [x24]
1007f2644:     	subs	x8, x8, #0x1
1007f2648:     	str	x8, [x24]
1007f264c:     	b.ne	0x1007f2660 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x160c>
1007f2650:     	ldr	x8, [x24, #0x8]
1007f2654:     	ldr	x8, [x8, #0x30]
1007f2658:     	mov	x0, x24
1007f265c:     	blr	x8
1007f2660:     	cbz	x21, 0x1007f3020 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1fcc>
1007f2664:     	mov	x0, x20
1007f2668:     	mov	x1, x21
1007f266c:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
1007f2670:     	mov	x24, x0
1007f2674:     	ldr	x8, [x20]
1007f2678:     	subs	x8, x8, #0x1
1007f267c:     	str	x8, [x20]
1007f2680:     	b.eq	0x1007f26a4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1650>
1007f2684:     	ldr	x8, [x21]
1007f2688:     	subs	x8, x8, #0x1
1007f268c:     	str	x8, [x21]
1007f2690:     	b.eq	0x1007f26c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1670>
1007f2694:     	cmp	w24, #0x1
1007f2698:     	ldr	x10, [sp, #0xa0]
1007f269c:     	b.ne	0x1007f26e0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x168c>
1007f26a0:     	b	0x1007f3c08 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2bb4>
1007f26a4:     	ldr	x8, [x20, #0x8]
1007f26a8:     	ldr	x8, [x8, #0x30]
1007f26ac:     	mov	x0, x20
1007f26b0:     	blr	x8
1007f26b4:     	ldr	x8, [x21]
1007f26b8:     	subs	x8, x8, #0x1
1007f26bc:     	str	x8, [x21]
1007f26c0:     	b.ne	0x1007f2694 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1640>
1007f26c4:     	ldr	x8, [x21, #0x8]
1007f26c8:     	ldr	x8, [x8, #0x30]
1007f26cc:     	mov	x0, x21
1007f26d0:     	blr	x8
1007f26d4:     	cmp	w24, #0x1
1007f26d8:     	ldr	x10, [sp, #0xa0]
1007f26dc:     	b.eq	0x1007f3c08 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2bb4>
1007f26e0:     	cmn	w24, #0x1
1007f26e4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007f26e8:     	b.eq	0x1007f39d4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2980>
1007f26ec:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007f26f0:     	ldr	x0, [x8, #0xac8]
1007f26f4:     	ldr	x20, [x0, #0x20]
1007f26f8:     	ldrb	w8, [x20, #0xa]
1007f26fc:     	ldr	x24, [sp, #0xb0]
1007f2700:     	cbz	w8, 0x1007f2e24 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1dd0>
1007f2704:     	ldr	w8, [x20, #0xc]
1007f2708:     	cbnz	w8, 0x1007f2724 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x16d0>
1007f270c:     	adrp	x10, 0x1025c9000 <__MergedGlobals+0x9c>
1007f2710:     	ldr	w8, [x10, #0xaa0]
1007f2714:     	add	w9, w8, #0x1
1007f2718:     	str	w9, [x10, #0xaa0]
1007f271c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007f2720:     	str	w8, [x20, #0xc]
1007f2724:     	mov	x10, x9
1007f2728:     	ldr	w9, [x9, #0xab4]
1007f272c:     	cmp	w8, w9
1007f2730:     	b.ne	0x1007f2740 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x16ec>
1007f2734:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2738:     	ldr	x0, [x8, #0x1c8]
1007f273c:     	b	0x1007f2760 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x170c>
1007f2740:     	str	w8, [x10, #0xab4]
1007f2744:     	adrp	x21, 0x102604000 <__MergedGlobals.83+0x480>
1007f2748:     	add	x21, x21, #0x1c8
1007f274c:     	ldr	x1, [x21, #0x120]
1007f2750:     	ldr	x2, [x1, #0x18]
1007f2754:     	mov	x0, x20
1007f2758:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007f275c:     	str	x0, [x21]
1007f2760:     	tbnz	x0, #0x3f, 0x1007f2e68 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1e14>
1007f2764:     	ldrb	w8, [x20, #0x9]
1007f2768:     	mov	w9, #0x1                ; =1
1007f276c:     	lsl	x8, x9, x8
1007f2770:     	add	x8, x20, x8
1007f2774:     	add	x21, x8, #0x20
1007f2778:     	add	x8, x21, x0, lsl #4
1007f277c:     	ldr	x1, [x8, #0x8]
1007f2780:     	cbz	x1, 0x1007f2e38 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1de4>
1007f2784:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2788:     	ldr	x2, [x8, #0x2f0]
1007f278c:     	mov	x0, x22
1007f2790:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f2794:     	cbz	x0, 0x1007f3444 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x23f0>
1007f2798:     	mov	x20, x0
1007f279c:     	mov	w8, #0x30               ; =48
1007f27a0:     	str	w8, [x23, #0x28]
1007f27a4:     	stur	x24, [x29, #-0x80]
1007f27a8:     	adrp	x9, 0x102604000 <__MergedGlobals.83+0x480>
1007f27ac:     	add	x9, x9, #0x2f8
1007f27b0:     	ldp	x8, x4, [x9]
1007f27b4:     	sub	x2, x29, #0x80
1007f27b8:     	add	x3, x8, #0x18
1007f27bc:     	mov	x0, x22
1007f27c0:     	mov	x1, x20
1007f27c4:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
1007f27c8:     	mov	x21, x0
1007f27cc:     	ldr	x8, [x20]
1007f27d0:     	subs	x8, x8, #0x1
1007f27d4:     	str	x8, [x20]
1007f27d8:     	b.ne	0x1007f27ec <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1798>
1007f27dc:     	ldr	x8, [x20, #0x8]
1007f27e0:     	ldr	x8, [x8, #0x30]
1007f27e4:     	mov	x0, x20
1007f27e8:     	blr	x8
1007f27ec:     	cbz	x21, 0x1007f3444 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x23f0>
1007f27f0:     	ldr	x0, [sp, #0x108]
1007f27f4:     	cbz	x0, 0x1007f2814 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x17c0>
1007f27f8:     	ldr	x8, [x0]
1007f27fc:     	subs	x8, x8, #0x1
1007f2800:     	str	x8, [x0]
1007f2804:     	b.ne	0x1007f2814 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x17c0>
1007f2808:     	ldr	x8, [x0, #0x8]
1007f280c:     	ldr	x8, [x8, #0x30]
1007f2810:     	blr	x8
1007f2814:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2818:     	add	x8, x8, #0x278
1007f281c:     	ldr	x20, [x8, #0xa8]
1007f2820:     	ldr	x2, [x8]
1007f2824:     	mov	x0, x22
1007f2828:     	str	x21, [sp, #0x98]
1007f282c:     	mov	x1, x21
1007f2830:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f2834:     	cbz	x0, 0x1007f3640 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x25ec>
1007f2838:     	mov	x24, x0
1007f283c:     	mov	w8, #0x33               ; =51
1007f2840:     	str	w8, [x23, #0x28]
1007f2844:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2848:     	ldr	x2, [x8, #0x328]
1007f284c:     	mov	x0, x22
1007f2850:     	mov	x1, x24
1007f2854:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007f2858:     	mov	x21, x0
1007f285c:     	ldr	x8, [x24]
1007f2860:     	subs	x8, x8, #0x1
1007f2864:     	str	x8, [x24]
1007f2868:     	b.ne	0x1007f287c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1828>
1007f286c:     	ldr	x8, [x24, #0x8]
1007f2870:     	ldr	x8, [x8, #0x30]
1007f2874:     	mov	x0, x24
1007f2878:     	blr	x8
1007f287c:     	cbz	x21, 0x1007f3640 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x25ec>
1007f2880:     	mov	w0, #0x3                ; =3
1007f2884:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007f2888:     	str	x0, [sp, #0x88]
1007f288c:     	mov	x1, x20
1007f2890:     	mov	x2, x21
1007f2894:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007f2898:     	ldr	x8, [x21]
1007f289c:     	subs	x8, x8, #0x1
1007f28a0:     	str	x8, [x21]
1007f28a4:     	ldr	x24, [sp, #0x98]
1007f28a8:     	b.ne	0x1007f28bc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1868>
1007f28ac:     	ldr	x8, [x21, #0x8]
1007f28b0:     	ldr	x8, [x8, #0x30]
1007f28b4:     	mov	x0, x21
1007f28b8:     	blr	x8
1007f28bc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f28c0:     	add	x8, x8, #0x278
1007f28c4:     	ldr	x20, [x8, #0xb8]
1007f28c8:     	ldr	x2, [x8]
1007f28cc:     	mov	x0, x22
1007f28d0:     	mov	x1, x24
1007f28d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f28d8:     	cbz	x0, 0x1007f3688 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2634>
1007f28dc:     	mov	x24, x0
1007f28e0:     	mov	w8, #0x34               ; =52
1007f28e4:     	str	w8, [x23, #0x28]
1007f28e8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f28ec:     	ldr	x2, [x8, #0x338]
1007f28f0:     	mov	x0, x22
1007f28f4:     	mov	x1, x24
1007f28f8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007f28fc:     	mov	x21, x0
1007f2900:     	ldr	x8, [x24]
1007f2904:     	subs	x8, x8, #0x1
1007f2908:     	str	x8, [x24]
1007f290c:     	b.ne	0x1007f2920 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x18cc>
1007f2910:     	ldr	x8, [x24, #0x8]
1007f2914:     	ldr	x8, [x8, #0x30]
1007f2918:     	mov	x0, x24
1007f291c:     	blr	x8
1007f2920:     	cbz	x21, 0x1007f3688 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2634>
1007f2924:     	ldr	x0, [sp, #0x88]
1007f2928:     	mov	x1, x20
1007f292c:     	mov	x2, x21
1007f2930:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007f2934:     	ldr	x8, [x21]
1007f2938:     	subs	x8, x8, #0x1
1007f293c:     	str	x8, [x21]
1007f2940:     	ldr	x24, [sp, #0x98]
1007f2944:     	b.ne	0x1007f2958 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1904>
1007f2948:     	ldr	x8, [x21, #0x8]
1007f294c:     	ldr	x8, [x8, #0x30]
1007f2950:     	mov	x0, x21
1007f2954:     	blr	x8
1007f2958:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f295c:     	add	x8, x8, #0x278
1007f2960:     	ldr	x20, [x8, #0xc8]
1007f2964:     	ldr	x2, [x8]
1007f2968:     	mov	x0, x22
1007f296c:     	mov	x1, x24
1007f2970:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f2974:     	cbz	x0, 0x1007f3424 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x23d0>
1007f2978:     	mov	x24, x0
1007f297c:     	mov	w8, #0x35               ; =53
1007f2980:     	str	w8, [x23, #0x28]
1007f2984:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2988:     	ldr	x2, [x8, #0x348]
1007f298c:     	mov	x0, x22
1007f2990:     	mov	x1, x24
1007f2994:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007f2998:     	mov	x21, x0
1007f299c:     	ldr	x8, [x24]
1007f29a0:     	subs	x8, x8, #0x1
1007f29a4:     	str	x8, [x24]
1007f29a8:     	b.ne	0x1007f29bc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1968>
1007f29ac:     	ldr	x8, [x24, #0x8]
1007f29b0:     	ldr	x8, [x8, #0x30]
1007f29b4:     	mov	x0, x24
1007f29b8:     	blr	x8
1007f29bc:     	cbz	x21, 0x1007f3424 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x23d0>
1007f29c0:     	mov	x0, x21
1007f29c4:     	bl	0x1007eecec <_CHECK_IF_TRUE>
1007f29c8:     	cmp	w0, #0x1
1007f29cc:     	ldr	x24, [sp, #0xc0]
1007f29d0:     	b.eq	0x1007f29e4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1990>
1007f29d4:     	cmn	w0, #0x1
1007f29d8:     	ldr	x0, [sp, #0x88]
1007f29dc:     	b.ne	0x1007f2a5c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1a08>
1007f29e0:     	b	0x1007f3e90 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2e3c>
1007f29e4:     	ldr	x8, [x21]
1007f29e8:     	subs	x8, x8, #0x1
1007f29ec:     	str	x8, [x21]
1007f29f0:     	b.ne	0x1007f2a04 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x19b0>
1007f29f4:     	ldr	x8, [x21, #0x8]
1007f29f8:     	ldr	x8, [x8, #0x30]
1007f29fc:     	mov	x0, x21
1007f2a00:     	blr	x8
1007f2a04:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2a08:     	ldr	x2, [x8, #0x350]
1007f2a0c:     	mov	x0, x22
1007f2a10:     	ldr	x1, [sp, #0x98]
1007f2a14:     	bl	0x1007f4de4 <_LOOKUP_SUBSCRIPT>
1007f2a18:     	cbz	x0, 0x1007f3424 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x23d0>
1007f2a1c:     	mov	x24, x0
1007f2a20:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2a24:     	ldr	x1, [x8, #0x358]
1007f2a28:     	bl	0x1024313a4 <_RICH_COMPARE_EQ_OBJECT_OBJECT_BYTES>
1007f2a2c:     	mov	x21, x0
1007f2a30:     	ldr	x8, [x24]
1007f2a34:     	subs	x8, x8, #0x1
1007f2a38:     	str	x8, [x24]
1007f2a3c:     	b.ne	0x1007f2a50 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x19fc>
1007f2a40:     	ldr	x8, [x24, #0x8]
1007f2a44:     	ldr	x8, [x8, #0x30]
1007f2a48:     	mov	x0, x24
1007f2a4c:     	blr	x8
1007f2a50:     	ldr	x24, [sp, #0xc0]
1007f2a54:     	ldr	x0, [sp, #0x88]
1007f2a58:     	cbz	x21, 0x1007f3ecc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2e78>
1007f2a5c:     	mov	x1, x20
1007f2a60:     	mov	x2, x21
1007f2a64:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007f2a68:     	ldr	x8, [x21]
1007f2a6c:     	subs	x8, x8, #0x1
1007f2a70:     	str	x8, [x21]
1007f2a74:     	b.ne	0x1007f2a88 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1a34>
1007f2a78:     	ldr	x8, [x21, #0x8]
1007f2a7c:     	ldr	x8, [x8, #0x30]
1007f2a80:     	mov	x0, x21
1007f2a84:     	blr	x8
1007f2a88:     	ldr	x0, [sp, #0xf8]
1007f2a8c:     	cbz	x0, 0x1007f2aac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1a58>
1007f2a90:     	ldr	x8, [x0]
1007f2a94:     	subs	x8, x8, #0x1
1007f2a98:     	str	x8, [x0]
1007f2a9c:     	b.ne	0x1007f2aac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1a58>
1007f2aa0:     	ldr	x8, [x0, #0x8]
1007f2aa4:     	ldr	x8, [x8, #0x30]
1007f2aa8:     	blr	x8
1007f2aac:     	mov	x0, x22
1007f2ab0:     	ldr	x1, [sp, #0x98]
1007f2ab4:     	bl	0x10256fa2c <_BUILTIN_LEN>
1007f2ab8:     	cbz	x0, 0x1007f33bc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2368>
1007f2abc:     	mov	x20, x0
1007f2ac0:     	bl	0x1007f4938 <_module_var_accessor_backend$services$cli_providers$cli_image_inputs$MAX_INLINE_BYTES>
1007f2ac4:     	cbz	x0, 0x1007f460c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x35b8>
1007f2ac8:     	mov	x1, x0
1007f2acc:     	mov	x0, x20
1007f2ad0:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
1007f2ad4:     	ldr	x8, [x20]
1007f2ad8:     	subs	x8, x8, #0x1
1007f2adc:     	str	x8, [x20]
1007f2ae0:     	b.ne	0x1007f2afc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1aa8>
1007f2ae4:     	ldr	x8, [x20, #0x8]
1007f2ae8:     	ldr	x8, [x8, #0x30]
1007f2aec:     	mov	x21, x0
1007f2af0:     	mov	x0, x20
1007f2af4:     	blr	x8
1007f2af8:     	mov	x0, x21
1007f2afc:     	cmp	w0, #0x1
1007f2b00:     	b.eq	0x1007f379c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2748>
1007f2b04:     	cmn	w0, #0x1
1007f2b08:     	ldr	x1, [sp, #0x88]
1007f2b0c:     	b.eq	0x1007f3a28 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x29d4>
1007f2b10:     	mov	x0, x22
1007f2b14:     	ldr	x2, [sp, #0xa0]
1007f2b18:     	bl	0x10256bf8c <_DICT_GET_ITEM_WITH_ERROR>
1007f2b1c:     	cbz	x0, 0x1007f33bc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2368>
1007f2b20:     	mov	x20, x0
1007f2b24:     	bl	0x1007eecec <_CHECK_IF_TRUE>
1007f2b28:     	mov	x21, x0
1007f2b2c:     	ldr	x8, [x20]
1007f2b30:     	subs	x8, x8, #0x1
1007f2b34:     	str	x8, [x20]
1007f2b38:     	b.ne	0x1007f2b4c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1af8>
1007f2b3c:     	ldr	x8, [x20, #0x8]
1007f2b40:     	ldr	x8, [x8, #0x30]
1007f2b44:     	mov	x0, x20
1007f2b48:     	blr	x8
1007f2b4c:     	cbz	w21, 0x1007f379c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2748>
1007f2b50:     	cmn	w21, #0x1
1007f2b54:     	b.eq	0x1007f33bc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2368>
1007f2b58:     	bl	0x1007f504c <_module_var_accessor_backend$services$cli_providers$cli_image_inputs$Path>
1007f2b5c:     	cbz	x0, 0x1007f4650 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x35fc>
1007f2b60:     	cbz	x24, 0x1007f3a74 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2a20>
1007f2b64:     	mov	x1, x0
1007f2b68:     	mov	w8, #0x38               ; =56
1007f2b6c:     	str	w8, [x23, #0x28]
1007f2b70:     	mov	x0, x22
1007f2b74:     	mov	x2, x24
1007f2b78:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f2b7c:     	cbz	x0, 0x1007f3884 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2830>
1007f2b80:     	mov	x20, x0
1007f2b84:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2b88:     	ldr	x24, [x8, #0x378]
1007f2b8c:     	mov	x0, x22
1007f2b90:     	mov	w1, #0x3                ; =3
1007f2b94:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007f2b98:     	mov	x21, x0
1007f2b9c:     	ldr	x8, [x24]
1007f2ba0:     	add	x8, x8, #0x1
1007f2ba4:     	str	x8, [x24]
1007f2ba8:     	str	x24, [x0, #0x18]
1007f2bac:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007f2bb0:     	add	x24, x24, #0xf78
1007f2bb4:     	ldr	x2, [x24, #0x48]
1007f2bb8:     	mov	x0, x22
1007f2bbc:     	ldr	x1, [sp, #0xc8]
1007f2bc0:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007f2bc4:     	cbz	x0, 0x1007f38cc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2878>
1007f2bc8:     	str	x0, [x21, #0x20]
1007f2bcc:     	ldr	x2, [x24, #0x48]
1007f2bd0:     	mov	x0, x22
1007f2bd4:     	ldr	x1, [sp, #0xa0]
1007f2bd8:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007f2bdc:     	cbz	x0, 0x1007f38cc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2878>
1007f2be0:     	str	x0, [x21, #0x28]
1007f2be4:     	ldr	x0, [x24, #0x48]
1007f2be8:     	mov	x1, x21
1007f2bec:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
1007f2bf0:     	mov	x24, x0
1007f2bf4:     	ldr	x8, [x21]
1007f2bf8:     	subs	x8, x8, #0x1
1007f2bfc:     	str	x8, [x21]
1007f2c00:     	b.ne	0x1007f2c14 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1bc0>
1007f2c04:     	ldr	x8, [x21, #0x8]
1007f2c08:     	ldr	x8, [x8, #0x30]
1007f2c0c:     	mov	x0, x21
1007f2c10:     	blr	x8
1007f2c14:     	mov	x0, x20
1007f2c18:     	mov	x1, x24
1007f2c1c:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
1007f2c20:     	mov	x21, x0
1007f2c24:     	ldr	x8, [x20]
1007f2c28:     	subs	x8, x8, #0x1
1007f2c2c:     	str	x8, [x20]
1007f2c30:     	b.eq	0x1007f2c4c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1bf8>
1007f2c34:     	ldr	x8, [x24]
1007f2c38:     	subs	x8, x8, #0x1
1007f2c3c:     	str	x8, [x24]
1007f2c40:     	b.eq	0x1007f2c6c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1c18>
1007f2c44:     	cbnz	x21, 0x1007f2c80 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1c2c>
1007f2c48:     	b	0x1007f3884 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2830>
1007f2c4c:     	ldr	x8, [x20, #0x8]
1007f2c50:     	ldr	x8, [x8, #0x30]
1007f2c54:     	mov	x0, x20
1007f2c58:     	blr	x8
1007f2c5c:     	ldr	x8, [x24]
1007f2c60:     	subs	x8, x8, #0x1
1007f2c64:     	str	x8, [x24]
1007f2c68:     	b.ne	0x1007f2c44 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1bf0>
1007f2c6c:     	ldr	x8, [x24, #0x8]
1007f2c70:     	ldr	x8, [x8, #0x30]
1007f2c74:     	mov	x0, x24
1007f2c78:     	blr	x8
1007f2c7c:     	cbz	x21, 0x1007f3884 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2830>
1007f2c80:     	ldp	x28, x20, [sp, #0xa8]
1007f2c84:     	ldr	x0, [sp, #0x100]
1007f2c88:     	ldr	x24, [sp, #0x98]
1007f2c8c:     	cbz	x0, 0x1007f2cac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1c58>
1007f2c90:     	ldr	x8, [x0]
1007f2c94:     	subs	x8, x8, #0x1
1007f2c98:     	str	x8, [x0]
1007f2c9c:     	b.ne	0x1007f2cac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1c58>
1007f2ca0:     	ldr	x8, [x0, #0x8]
1007f2ca4:     	ldr	x8, [x8, #0x30]
1007f2ca8:     	blr	x8
1007f2cac:     	mov	w8, #0x39               ; =57
1007f2cb0:     	str	w8, [x23, #0x28]
1007f2cb4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2cb8:     	ldr	x2, [x8, #0x380]
1007f2cbc:     	mov	x0, x22
1007f2cc0:     	mov	x1, x21
1007f2cc4:     	mov	x3, x24
1007f2cc8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007f2ccc:     	cbz	x0, 0x1007f3c7c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2c28>
1007f2cd0:     	ldr	x8, [x0]
1007f2cd4:     	mov	x10, x21
1007f2cd8:     	ldp	x11, x26, [sp, #0x88]
1007f2cdc:     	str	x11, [sp, #0xf8]
1007f2ce0:     	str	x24, [sp, #0x108]
1007f2ce4:     	ldr	x9, [sp, #0xa0]
1007f2ce8:     	stp	x9, x20, [sp, #0x118]
1007f2cec:     	stp	x28, x26, [sp, #0xe0]
1007f2cf0:     	mov	x12, x28
1007f2cf4:     	subs	x8, x8, #0x1
1007f2cf8:     	str	x8, [x0]
1007f2cfc:     	b.ne	0x1007f2404 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x13b0>
1007f2d00:     	b	0x1007f23d0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x137c>
1007f2d04:     	ldr	x28, [sp, #0x110]
1007f2d08:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2d0c:     	ldr	x1, [x8, #0x3b0]
1007f2d10:     	bl	0x1007edacc <_GET_STRING_DICT_VALUE>
1007f2d14:     	mov	x1, x0
1007f2d18:     	b	0x1007f2d48 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1cf4>
1007f2d1c:     	adrp	x20, 0x102604000 <__MergedGlobals.83+0x480>
1007f2d20:     	add	x20, x20, #0x1e8
1007f2d24:     	ldr	x1, [x20, #0x1c8]
1007f2d28:     	ldr	x2, [x1, #0x18]
1007f2d2c:     	mov	x0, x21
1007f2d30:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007f2d34:     	str	x0, [x20]
1007f2d38:     	tbnz	x0, #0x3f, 0x1007f2d50 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1cfc>
1007f2d3c:     	ldr	x28, [sp, #0x110]
1007f2d40:     	add	x8, x24, x0, lsl #4
1007f2d44:     	ldr	x1, [x8, #0x8]
1007f2d48:     	str	x28, [sp, #0x110]
1007f2d4c:     	cbnz	x1, 0x1007f249c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1448>
1007f2d50:     	sub	x1, x29, #0xa0
1007f2d54:     	sub	x2, x29, #0x80
1007f2d58:     	mov	x0, x22
1007f2d5c:     	bl	0x10249ec18 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images.cold.4>
1007f2d60:     	tbnz	w0, #0x0, 0x1007f300c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1fb8>
1007f2d64:     	ldur	x1, [x29, #-0x80]
1007f2d68:     	b	0x1007f249c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1448>
1007f2d6c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2d70:     	ldr	x1, [x8, #0x398]
1007f2d74:     	bl	0x1007edacc <_GET_STRING_DICT_VALUE>
1007f2d78:     	mov	x1, x0
1007f2d7c:     	b	0x1007f2da8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1d54>
1007f2d80:     	adrp	x20, 0x102604000 <__MergedGlobals.83+0x480>
1007f2d84:     	add	x20, x20, #0x1e0
1007f2d88:     	ldr	x1, [x20, #0x1b8]
1007f2d8c:     	ldr	x2, [x1, #0x18]
1007f2d90:     	mov	x0, x21
1007f2d94:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007f2d98:     	str	x0, [x20]
1007f2d9c:     	tbnz	x0, #0x3f, 0x1007f2dac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1d58>
1007f2da0:     	add	x8, x24, x0, lsl #4
1007f2da4:     	ldr	x1, [x8, #0x8]
1007f2da8:     	cbnz	x1, 0x1007f237c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1328>
1007f2dac:     	sub	x1, x29, #0xa0
1007f2db0:     	sub	x2, x29, #0x80
1007f2db4:     	mov	x0, x22
1007f2db8:     	bl	0x10249eb84 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images.cold.3>
1007f2dbc:     	tbnz	w0, #0x0, 0x1007f42a4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3250>
1007f2dc0:     	ldur	x1, [x29, #-0x80]
1007f2dc4:     	b	0x1007f237c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1328>
1007f2dc8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2dcc:     	ldr	x1, [x8, #0x2b8]
1007f2dd0:     	bl	0x1007edacc <_GET_STRING_DICT_VALUE>
1007f2dd4:     	mov	x1, x0
1007f2dd8:     	b	0x1007f2e04 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1db0>
1007f2ddc:     	adrp	x20, 0x102604000 <__MergedGlobals.83+0x480>
1007f2de0:     	add	x20, x20, #0x1b8
1007f2de4:     	ldr	x1, [x20, #0x100]
1007f2de8:     	ldr	x2, [x1, #0x18]
1007f2dec:     	mov	x0, x21
1007f2df0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007f2df4:     	str	x0, [x20]
1007f2df8:     	tbnz	x0, #0x3f, 0x1007f2e08 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1db4>
1007f2dfc:     	add	x8, x24, x0, lsl #4
1007f2e00:     	ldr	x1, [x8, #0x8]
1007f2e04:     	cbnz	x1, 0x1007f21a8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1154>
1007f2e08:     	sub	x1, x29, #0xa0
1007f2e0c:     	sub	x2, x29, #0x80
1007f2e10:     	mov	x0, x22
1007f2e14:     	bl	0x10249ea5c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images.cold.1>
1007f2e18:     	tbnz	w0, #0x0, 0x1007f4494 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3440>
1007f2e1c:     	ldur	x1, [x29, #-0x80]
1007f2e20:     	b	0x1007f21a8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1154>
1007f2e24:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2e28:     	ldr	x1, [x8, #0x2e8]
1007f2e2c:     	bl	0x1007edacc <_GET_STRING_DICT_VALUE>
1007f2e30:     	mov	x1, x0
1007f2e34:     	b	0x1007f2e60 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1e0c>
1007f2e38:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
1007f2e3c:     	add	x26, x26, #0x1c8
1007f2e40:     	ldr	x1, [x26, #0x120]
1007f2e44:     	ldr	x2, [x1, #0x18]
1007f2e48:     	mov	x0, x20
1007f2e4c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007f2e50:     	str	x0, [x26]
1007f2e54:     	tbnz	x0, #0x3f, 0x1007f2e68 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1e14>
1007f2e58:     	add	x8, x21, x0, lsl #4
1007f2e5c:     	ldr	x1, [x8, #0x8]
1007f2e60:     	ldr	x24, [sp, #0xb0]
1007f2e64:     	cbnz	x1, 0x1007f2784 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1730>
1007f2e68:     	ldr	x26, [sp, #0xc8]
1007f2e6c:     	ldr	x28, [sp, #0xd8]
1007f2e70:     	sub	x1, x29, #0xa0
1007f2e74:     	sub	x2, x29, #0x80
1007f2e78:     	mov	x0, x22
1007f2e7c:     	bl	0x10249eaf0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images.cold.2>
1007f2e80:     	tbnz	w0, #0x0, 0x1007f3464 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2410>
1007f2e84:     	ldur	x1, [x29, #-0x80]
1007f2e88:     	b	0x1007f2784 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1730>
1007f2e8c:     	mov	x12, #0x0               ; =0
1007f2e90:     	mov	x28, #0x0               ; =0
1007f2e94:     	str	xzr, [sp, #0xf8]
1007f2e98:     	b	0x1007f1420 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3cc>
1007f2e9c:     	ldp	x9, x8, [x22, #0x60]
1007f2ea0:     	stp	x9, x8, [x29, #-0xa0]
1007f2ea4:     	ldr	x0, [sp, #0xd0]
1007f2ea8:     	mov	x11, x27
1007f2eac:     	ldp	x21, x24, [sp, #0xb8]
1007f2eb0:     	ldr	x26, [sp, #0xf8]
1007f2eb4:     	ldr	x9, [x22, #0x70]
1007f2eb8:     	stur	x9, [x29, #-0x90]
1007f2ebc:     	stp	xzr, xzr, [x22, #0x68]
1007f2ec0:     	stur	xzr, [x22, #0x60]
1007f2ec4:     	stur	x9, [x29, #-0xb0]
1007f2ec8:     	ldur	q0, [x29, #-0xa0]
1007f2ecc:     	stur	q0, [x29, #-0xc0]
1007f2ed0:     	ldur	q0, [x29, #-0xc0]
1007f2ed4:     	stur	q0, [x29, #-0xa0]
1007f2ed8:     	ldur	x8, [x29, #-0xb0]
1007f2edc:     	stur	x8, [x29, #-0x90]
1007f2ee0:     	mov	w1, #0x2b               ; =43
1007f2ee4:     	ldr	x8, [sp, #0xc8]
1007f2ee8:     	str	x8, [sp, #0xf0]
1007f2eec:     	ldr	x20, [sp, #0xd8]
1007f2ef0:     	b	0x1007f43c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3370>
1007f2ef4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f2ef8:     	ldr	x2, [x8, #0x248]
1007f2efc:     	sub	x1, x29, #0xa0
1007f2f00:     	mov	x0, x22
1007f2f04:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007f2f08:     	ldr	x8, [x20]
1007f2f0c:     	subs	x8, x8, #0x1
1007f2f10:     	str	x8, [x20]
1007f2f14:     	b.ne	0x1007f2f28 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1ed4>
1007f2f18:     	ldr	x8, [x20, #0x8]
1007f2f1c:     	ldr	x8, [x8, #0x30]
1007f2f20:     	mov	x0, x20
1007f2f24:     	blr	x8
1007f2f28:     	mov	x12, #0x0               ; =0
1007f2f2c:     	mov	x28, #0x0               ; =0
1007f2f30:     	str	xzr, [sp, #0xf8]
1007f2f34:     	mov	x9, #0x0                ; =0
1007f2f38:     	mov	x10, #0x0               ; =0
1007f2f3c:     	mov	x13, #0x0               ; =0
1007f2f40:     	mov	x14, #0x0               ; =0
1007f2f44:     	mov	x15, #0x0               ; =0
1007f2f48:     	mov	x16, #0x0               ; =0
1007f2f4c:     	mov	x17, #0x0               ; =0
1007f2f50:     	mov	x11, #0x0               ; =0
1007f2f54:     	mov	w1, #0x26               ; =38
1007f2f58:     	b	0x1007f14c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x474>
1007f2f5c:     	ldur	x8, [x22, #0x60]
1007f2f60:     	stur	x8, [x29, #-0xa0]
1007f2f64:     	ldr	x24, [sp, #0xc0]
1007f2f68:     	b	0x1007f35c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2574>
1007f2f6c:     	ldr	q0, [x22, #0x60]
1007f2f70:     	stur	q0, [x29, #-0xa0]
1007f2f74:     	ldr	x8, [x22, #0x70]
1007f2f78:     	stur	x8, [x29, #-0x90]
1007f2f7c:     	stp	xzr, xzr, [x22, #0x68]
1007f2f80:     	stur	xzr, [x22, #0x60]
1007f2f84:     	stur	x8, [x29, #-0xb0]
1007f2f88:     	ldur	q0, [x29, #-0xa0]
1007f2f8c:     	stur	q0, [x29, #-0xc0]
1007f2f90:     	ldr	x0, [sp, #0xd0]
1007f2f94:     	ldr	x26, [sp, #0xf8]
1007f2f98:     	b	0x1007f43ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3358>
1007f2f9c:     	ldr	q0, [x22, #0x60]
1007f2fa0:     	stur	q0, [x29, #-0xa0]
1007f2fa4:     	ldr	x8, [x22, #0x70]
1007f2fa8:     	stur	x8, [x29, #-0x90]
1007f2fac:     	stp	xzr, xzr, [x22, #0x68]
1007f2fb0:     	stur	xzr, [x22, #0x60]
1007f2fb4:     	mov	w1, #0x2a               ; =42
1007f2fb8:     	ldr	x8, [sp, #0xc8]
1007f2fbc:     	str	x8, [sp, #0xf0]
1007f2fc0:     	ldr	x20, [sp, #0xd8]
1007f2fc4:     	b	0x1007f3c64 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2c10>
1007f2fc8:     	ldr	q0, [x22, #0x60]
1007f2fcc:     	stur	q0, [x29, #-0xa0]
1007f2fd0:     	ldr	x8, [x22, #0x70]
1007f2fd4:     	stur	x8, [x29, #-0x90]
1007f2fd8:     	stp	xzr, xzr, [x22, #0x68]
1007f2fdc:     	stur	xzr, [x22, #0x60]
1007f2fe0:     	mov	w1, #0x2a               ; =42
1007f2fe4:     	ldr	x8, [sp, #0xc8]
1007f2fe8:     	str	x8, [sp, #0xf0]
1007f2fec:     	ldr	x20, [sp, #0xd8]
1007f2ff0:     	b	0x1007f3c70 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2c1c>
1007f2ff4:     	ldr	q0, [x22, #0x60]
1007f2ff8:     	stur	q0, [x29, #-0xa0]
1007f2ffc:     	ldr	x8, [x22, #0x70]
1007f3000:     	stur	x8, [x29, #-0x90]
1007f3004:     	stp	xzr, xzr, [x22, #0x68]
1007f3008:     	stur	xzr, [x22, #0x60]
1007f300c:     	mov	w1, #0x3e               ; =62
1007f3010:     	ldr	x8, [sp, #0xc8]
1007f3014:     	str	x8, [sp, #0xf0]
1007f3018:     	ldr	x20, [sp, #0xd8]
1007f301c:     	b	0x1007f3a10 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x29bc>
1007f3020:     	ldr	x26, [sp, #0xc8]
1007f3024:     	ldr	x24, [sp, #0xd8]
1007f3028:     	ldr	q0, [x22, #0x60]
1007f302c:     	stur	q0, [x29, #-0xa0]
1007f3030:     	ldr	x8, [x22, #0x70]
1007f3034:     	stur	x8, [x29, #-0x90]
1007f3038:     	stp	xzr, xzr, [x22, #0x68]
1007f303c:     	stur	xzr, [x22, #0x60]
1007f3040:     	ldr	x8, [x20]
1007f3044:     	subs	x8, x8, #0x1
1007f3048:     	str	x8, [x20]
1007f304c:     	b.ne	0x1007f3060 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x200c>
1007f3050:     	ldr	x8, [x20, #0x8]
1007f3054:     	ldr	x8, [x8, #0x30]
1007f3058:     	mov	x0, x20
1007f305c:     	blr	x8
1007f3060:     	mov	w1, #0x2d               ; =45
1007f3064:     	mov	x20, x24
1007f3068:     	ldp	x8, x9, [sp, #0xa8]
1007f306c:     	str	x8, [sp, #0xe0]
1007f3070:     	ldr	x8, [sp, #0x90]
1007f3074:     	stp	x8, x26, [sp, #0xe8]
1007f3078:     	ldr	x8, [sp, #0xa0]
1007f307c:     	stp	x8, x9, [sp, #0x118]
1007f3080:     	b	0x1007f3e78 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2e24>
1007f3084:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f3088:     	ldr	x2, [x8, #0x248]
1007f308c:     	sub	x1, x29, #0xa0
1007f3090:     	mov	x0, x22
1007f3094:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007f3098:     	b	0x1007f1478 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x424>
1007f309c:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f30a0:     	ldr	x20, [x20, #0x388]
1007f30a4:     	ldr	x26, [sp, #0xc8]
1007f30a8:     	ldr	x28, [sp, #0xd8]
1007f30ac:     	str	x23, [sp, #0x98]
1007f30b0:     	mov	x23, x11
1007f30b4:     	str	x19, [sp, #0x80]
1007f30b8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f30bc:     	ldr	x2, [x8, #0x388]
1007f30c0:     	sub	x1, x29, #0xa0
1007f30c4:     	mov	x0, x22
1007f30c8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007f30cc:     	ldur	x8, [x29, #-0xa0]
1007f30d0:     	mov	x19, x20
1007f30d4:     	cmp	x8, x20
1007f30d8:     	b.eq	0x1007f30f8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x20a4>
1007f30dc:     	cbz	x8, 0x1007f30f8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x20a4>
1007f30e0:     	sub	x8, x29, #0xa0
1007f30e4:     	sub	x1, x29, #0xa0
1007f30e8:     	orr	x2, x8, #0x8
1007f30ec:     	add	x3, x8, #0x10
1007f30f0:     	mov	x0, x22
1007f30f4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007f30f8:     	ldur	x21, [x29, #-0x98]
1007f30fc:     	ldr	x24, [x22, #0x140]
1007f3100:     	cmp	x24, x21
1007f3104:     	b.eq	0x1007f3960 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x290c>
1007f3108:     	cbz	x24, 0x1007f3960 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x290c>
1007f310c:     	cmp	x24, x19
1007f3110:     	b.eq	0x1007f3960 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x290c>
1007f3114:     	mov	x0, x24
1007f3118:     	mov	x8, x0
1007f311c:     	ldr	x0, [x0, #0x30]
1007f3120:     	cbz	x0, 0x1007f314c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x20f8>
1007f3124:     	cmp	x0, x21
1007f3128:     	b.ne	0x1007f3118 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x20c4>
1007f312c:     	str	xzr, [x8, #0x30]
1007f3130:     	ldr	x8, [x0]
1007f3134:     	subs	x8, x8, #0x1
1007f3138:     	str	x8, [x0]
1007f313c:     	b.ne	0x1007f314c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x20f8>
1007f3140:     	ldr	x8, [x0, #0x8]
1007f3144:     	ldr	x8, [x8, #0x30]
1007f3148:     	blr	x8
1007f314c:     	ldr	x8, [x24]
1007f3150:     	add	x8, x8, #0x1
1007f3154:     	str	x8, [x24]
1007f3158:     	ldr	x0, [x21, #0x30]
1007f315c:     	str	x24, [x21, #0x30]
1007f3160:     	cbz	x0, 0x1007f3180 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x212c>
1007f3164:     	ldr	x8, [x0]
1007f3168:     	subs	x8, x8, #0x1
1007f316c:     	str	x8, [x0]
1007f3170:     	b.ne	0x1007f3180 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x212c>
1007f3174:     	ldr	x8, [x0, #0x8]
1007f3178:     	ldr	x8, [x8, #0x30]
1007f317c:     	blr	x8
1007f3180:     	mov	w1, #0x3b               ; =59
1007f3184:     	ldr	x10, [sp, #0xb8]
1007f3188:     	b	0x1007f32a8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2254>
1007f318c:     	ldr	q0, [x22, #0x60]
1007f3190:     	stur	q0, [x29, #-0xa0]
1007f3194:     	ldr	x8, [x22, #0x70]
1007f3198:     	stur	x8, [x29, #-0x90]
1007f319c:     	stp	xzr, xzr, [x22, #0x68]
1007f31a0:     	stur	xzr, [x22, #0x60]
1007f31a4:     	mov	w1, #0x3b               ; =59
1007f31a8:     	ldr	x8, [sp, #0xc8]
1007f31ac:     	str	x8, [sp, #0xf0]
1007f31b0:     	ldr	x20, [sp, #0xd8]
1007f31b4:     	b	0x1007f3c68 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2c14>
1007f31b8:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f31bc:     	ldr	x20, [x20, #0x388]
1007f31c0:     	ldr	x26, [sp, #0xc8]
1007f31c4:     	ldr	x28, [sp, #0xd8]
1007f31c8:     	str	x23, [sp, #0x98]
1007f31cc:     	mov	x23, x27
1007f31d0:     	str	x19, [sp, #0x80]
1007f31d4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f31d8:     	ldr	x2, [x8, #0x370]
1007f31dc:     	sub	x1, x29, #0xa0
1007f31e0:     	mov	x0, x22
1007f31e4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007f31e8:     	ldur	x8, [x29, #-0xa0]
1007f31ec:     	mov	x19, x20
1007f31f0:     	cmp	x8, x20
1007f31f4:     	b.eq	0x1007f3214 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x21c0>
1007f31f8:     	cbz	x8, 0x1007f3214 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x21c0>
1007f31fc:     	sub	x8, x29, #0xa0
1007f3200:     	sub	x1, x29, #0xa0
1007f3204:     	orr	x2, x8, #0x8
1007f3208:     	add	x3, x8, #0x10
1007f320c:     	mov	x0, x22
1007f3210:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007f3214:     	ldur	x21, [x29, #-0x98]
1007f3218:     	ldr	x24, [x22, #0x140]
1007f321c:     	cmp	x24, x21
1007f3220:     	b.eq	0x1007f3988 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2934>
1007f3224:     	cbz	x24, 0x1007f3988 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2934>
1007f3228:     	cmp	x24, x19
1007f322c:     	b.eq	0x1007f3988 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2934>
1007f3230:     	mov	x0, x24
1007f3234:     	mov	x8, x0
1007f3238:     	ldr	x0, [x0, #0x30]
1007f323c:     	cbz	x0, 0x1007f3268 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2214>
1007f3240:     	cmp	x0, x21
1007f3244:     	b.ne	0x1007f3234 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x21e0>
1007f3248:     	str	xzr, [x8, #0x30]
1007f324c:     	ldr	x8, [x0]
1007f3250:     	subs	x8, x8, #0x1
1007f3254:     	str	x8, [x0]
1007f3258:     	b.ne	0x1007f3268 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2214>
1007f325c:     	ldr	x8, [x0, #0x8]
1007f3260:     	ldr	x8, [x8, #0x30]
1007f3264:     	blr	x8
1007f3268:     	ldr	x8, [x24]
1007f326c:     	add	x8, x8, #0x1
1007f3270:     	str	x8, [x24]
1007f3274:     	ldr	x0, [x21, #0x30]
1007f3278:     	str	x24, [x21, #0x30]
1007f327c:     	cbz	x0, 0x1007f329c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2248>
1007f3280:     	ldr	x8, [x0]
1007f3284:     	subs	x8, x8, #0x1
1007f3288:     	str	x8, [x0]
1007f328c:     	b.ne	0x1007f329c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2248>
1007f3290:     	ldr	x8, [x0, #0x8]
1007f3294:     	ldr	x8, [x8, #0x30]
1007f3298:     	blr	x8
1007f329c:     	mov	w1, #0x3c               ; =60
1007f32a0:     	ldp	x8, x10, [sp, #0xb0]
1007f32a4:     	str	x8, [sp, #0x110]
1007f32a8:     	mov	x20, x28
1007f32ac:     	str	x26, [sp, #0xf0]
1007f32b0:     	ldr	x24, [sp, #0xc0]
1007f32b4:     	ldr	x19, [sp, #0x80]
1007f32b8:     	mov	x11, x23
1007f32bc:     	ldr	x23, [sp, #0x98]
1007f32c0:     	b	0x1007f33b0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x235c>
1007f32c4:     	ldr	x26, [sp, #0xc8]
1007f32c8:     	ldr	x20, [sp, #0xd8]
1007f32cc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f32d0:     	ldr	x2, [x8, #0x3a8]
1007f32d4:     	sub	x1, x29, #0xa0
1007f32d8:     	mov	x0, x22
1007f32dc:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007f32e0:     	ldur	x8, [x29, #-0xa0]
1007f32e4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f32e8:     	ldr	x9, [x9, #0x388]
1007f32ec:     	cmp	x8, x9
1007f32f0:     	b.eq	0x1007f3310 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x22bc>
1007f32f4:     	cbz	x8, 0x1007f3310 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x22bc>
1007f32f8:     	sub	x8, x29, #0xa0
1007f32fc:     	sub	x1, x29, #0xa0
1007f3300:     	orr	x2, x8, #0x8
1007f3304:     	add	x3, x8, #0x10
1007f3308:     	mov	x0, x22
1007f330c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007f3310:     	ldur	x21, [x29, #-0x98]
1007f3314:     	ldr	x24, [x22, #0x140]
1007f3318:     	cmp	x24, x21
1007f331c:     	b.eq	0x1007f39b8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2964>
1007f3320:     	cbz	x24, 0x1007f39b8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2964>
1007f3324:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f3328:     	ldr	x8, [x8, #0x388]
1007f332c:     	cmp	x24, x8
1007f3330:     	b.eq	0x1007f39b8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2964>
1007f3334:     	mov	x0, x24
1007f3338:     	mov	x8, x0
1007f333c:     	ldr	x0, [x0, #0x30]
1007f3340:     	cbz	x0, 0x1007f336c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2318>
1007f3344:     	cmp	x0, x21
1007f3348:     	b.ne	0x1007f3338 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x22e4>
1007f334c:     	str	xzr, [x8, #0x30]
1007f3350:     	ldr	x8, [x0]
1007f3354:     	subs	x8, x8, #0x1
1007f3358:     	str	x8, [x0]
1007f335c:     	b.ne	0x1007f336c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2318>
1007f3360:     	ldr	x8, [x0, #0x8]
1007f3364:     	ldr	x8, [x8, #0x30]
1007f3368:     	blr	x8
1007f336c:     	ldr	x8, [x24]
1007f3370:     	add	x8, x8, #0x1
1007f3374:     	str	x8, [x24]
1007f3378:     	ldr	x0, [x21, #0x30]
1007f337c:     	str	x24, [x21, #0x30]
1007f3380:     	cbz	x0, 0x1007f33a0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x234c>
1007f3384:     	ldr	x8, [x0]
1007f3388:     	subs	x8, x8, #0x1
1007f338c:     	str	x8, [x0]
1007f3390:     	b.ne	0x1007f33a0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x234c>
1007f3394:     	ldr	x8, [x0, #0x8]
1007f3398:     	ldr	x8, [x8, #0x30]
1007f339c:     	blr	x8
1007f33a0:     	mov	w1, #0x3e               ; =62
1007f33a4:     	ldp	x10, x24, [sp, #0xb8]
1007f33a8:     	str	x26, [sp, #0xf0]
1007f33ac:     	mov	x11, x27
1007f33b0:     	ldr	x26, [sp, #0xf8]
1007f33b4:     	ldr	x0, [sp, #0xd0]
1007f33b8:     	b	0x1007f4228 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x31d4>
1007f33bc:     	ldr	q0, [x22, #0x60]
1007f33c0:     	ldr	x8, [x22, #0x70]
1007f33c4:     	stur	x8, [x29, #-0x90]
1007f33c8:     	mov	w1, #0x36               ; =54
1007f33cc:     	stur	q0, [x29, #-0xa0]
1007f33d0:     	stp	xzr, xzr, [x22, #0x68]
1007f33d4:     	ldr	x9, [sp, #0xc8]
1007f33d8:     	ldr	x20, [sp, #0xd8]
1007f33dc:     	ldr	x8, [sp, #0xa8]
1007f33e0:     	str	x8, [sp, #0xe0]
1007f33e4:     	ldr	x8, [sp, #0x90]
1007f33e8:     	stp	x8, x9, [sp, #0xe8]
1007f33ec:     	stur	xzr, [x22, #0x60]
1007f33f0:     	b	0x1007f37ec <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2798>
1007f33f4:     	ldr	q0, [x22, #0x60]
1007f33f8:     	stur	q0, [x29, #-0xa0]
1007f33fc:     	ldr	x8, [x22, #0x70]
1007f3400:     	stur	x8, [x29, #-0x90]
1007f3404:     	stp	xzr, xzr, [x22, #0x68]
1007f3408:     	stur	xzr, [x22, #0x60]
1007f340c:     	mov	w1, #0x3c               ; =60
1007f3410:     	ldr	x8, [sp, #0xc8]
1007f3414:     	str	x8, [sp, #0xf0]
1007f3418:     	ldr	x20, [sp, #0xd8]
1007f341c:     	str	x21, [sp, #0x110]
1007f3420:     	b	0x1007f3c68 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2c14>
1007f3424:     	ldr	q0, [x22, #0x60]
1007f3428:     	stur	q0, [x29, #-0xa0]
1007f342c:     	ldr	x8, [x22, #0x70]
1007f3430:     	stur	x8, [x29, #-0x90]
1007f3434:     	stp	xzr, xzr, [x22, #0x68]
1007f3438:     	stur	xzr, [x22, #0x60]
1007f343c:     	mov	w1, #0x35               ; =53
1007f3440:     	b	0x1007f36a4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2650>
1007f3444:     	ldr	x26, [sp, #0xc8]
1007f3448:     	ldr	x28, [sp, #0xd8]
1007f344c:     	ldur	q0, [x22, #0x60]
1007f3450:     	stur	q0, [x29, #-0xa0]
1007f3454:     	ldr	x8, [x22, #0x70]
1007f3458:     	stur	x8, [x29, #-0x90]
1007f345c:     	stp	xzr, xzr, [x22, #0x60]
1007f3460:     	stur	xzr, [x22, #0x70]
1007f3464:     	stp	x27, x19, [sp, #0x78]
1007f3468:     	ldur	q0, [x29, #-0xa0]
1007f346c:     	stur	q0, [x29, #-0x80]
1007f3470:     	ldur	x8, [x29, #-0x90]
1007f3474:     	stur	x8, [x29, #-0x70]
1007f3478:     	stp	xzr, xzr, [x29, #-0x98]
1007f347c:     	stur	xzr, [x29, #-0xa0]
1007f3480:     	ldr	x19, [x22, #0x140]
1007f3484:     	cbz	x19, 0x1007f3494 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2440>
1007f3488:     	ldr	x8, [x19]
1007f348c:     	add	x8, x8, #0x1
1007f3490:     	str	x8, [x19]
1007f3494:     	ldur	x20, [x29, #-0x70]
1007f3498:     	str	x23, [sp, #0x98]
1007f349c:     	mov	x0, x23
1007f34a0:     	mov	w1, #0x30               ; =48
1007f34a4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007f34a8:     	cbz	x20, 0x1007f34bc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2468>
1007f34ac:     	str	x20, [x0, #0x10]
1007f34b0:     	ldr	x8, [x20]
1007f34b4:     	add	x8, x8, #0x1
1007f34b8:     	str	x8, [x20]
1007f34bc:     	ldur	x8, [x29, #-0x70]
1007f34c0:     	cbz	x8, 0x1007f34ec <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2498>
1007f34c4:     	ldr	x9, [x8]
1007f34c8:     	subs	x9, x9, #0x1
1007f34cc:     	str	x9, [x8]
1007f34d0:     	b.ne	0x1007f34ec <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2498>
1007f34d4:     	ldr	x9, [x8, #0x8]
1007f34d8:     	ldr	x9, [x9, #0x30]
1007f34dc:     	mov	x20, x0
1007f34e0:     	mov	x0, x8
1007f34e4:     	blr	x9
1007f34e8:     	mov	x0, x20
1007f34ec:     	stur	x0, [x29, #-0x70]
1007f34f0:     	sub	x1, x29, #0x80
1007f34f4:     	ldr	x22, [sp, #0x128]
1007f34f8:     	mov	x0, x22
1007f34fc:     	bl	0x1007f4a5c <_PUBLISH_CURRENT_EXCEPTION>
1007f3500:     	ldr	x8, [x22, #0x140]
1007f3504:     	ldr	x20, [x8, #0x8]
1007f3508:     	bl	0x1007f4b9c <_module_var_accessor_backend$services$cli_providers$cli_image_inputs$binascii>
1007f350c:     	cbz	x0, 0x1007f4778 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3724>
1007f3510:     	mov	x1, x0
1007f3514:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f3518:     	ldr	x2, [x8, #0x310]
1007f351c:     	mov	x0, x22
1007f3520:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f3524:     	cbz	x0, 0x1007f35a0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x254c>
1007f3528:     	mov	x24, x0
1007f352c:     	mov	x0, x22
1007f3530:     	mov	w1, #0x2                ; =2
1007f3534:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007f3538:     	mov	x21, x0
1007f353c:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f3540:     	ldr	x23, [x23, #0x1e8]
1007f3544:     	str	x24, [x0, #0x18]
1007f3548:     	ldr	x8, [x23]
1007f354c:     	ldr	x9, [x8]
1007f3550:     	add	x9, x9, #0x1
1007f3554:     	str	x9, [x8]
1007f3558:     	str	x8, [x0, #0x20]
1007f355c:     	mov	x0, x22
1007f3560:     	mov	x1, x20
1007f3564:     	mov	x2, x21
1007f3568:     	bl	0x1007f4cc0 <_EXCEPTION_MATCH_BOOL>
1007f356c:     	mov	x20, x0
1007f3570:     	ldr	x8, [x21]
1007f3574:     	subs	x8, x8, #0x1
1007f3578:     	str	x8, [x21]
1007f357c:     	b.ne	0x1007f3590 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x253c>
1007f3580:     	ldr	x8, [x21, #0x8]
1007f3584:     	ldr	x8, [x8, #0x30]
1007f3588:     	mov	x0, x21
1007f358c:     	blr	x8
1007f3590:     	cbz	w20, 0x1007f3cc4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2c70>
1007f3594:     	cmn	w20, #0x1
1007f3598:     	b.ne	0x1007f3d00 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2cac>
1007f359c:     	ldr	x22, [sp, #0x128]
1007f35a0:     	ldr	q0, [x22, #0x60]
1007f35a4:     	stur	q0, [x29, #-0xa0]
1007f35a8:     	ldr	x8, [x22, #0x70]
1007f35ac:     	stur	x8, [x29, #-0x90]
1007f35b0:     	stp	xzr, xzr, [x22, #0x68]
1007f35b4:     	stur	xzr, [x22, #0x60]
1007f35b8:     	mov	w27, #0x31              ; =49
1007f35bc:     	b	0x1007f3da4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2d50>
1007f35c0:     	ldur	x8, [x22, #0x60]
1007f35c4:     	stur	x8, [x29, #-0xa0]
1007f35c8:     	ldr	x21, [sp, #0xb8]
1007f35cc:     	ldp	x8, x9, [x22, #0x68]
1007f35d0:     	stp	x8, x9, [x29, #-0x98]
1007f35d4:     	stp	xzr, xzr, [x22, #0x68]
1007f35d8:     	stur	xzr, [x22, #0x60]
1007f35dc:     	ldr	x8, [x26]
1007f35e0:     	subs	x8, x8, #0x1
1007f35e4:     	str	x8, [x26]
1007f35e8:     	b.ne	0x1007f35fc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x25a8>
1007f35ec:     	ldr	x8, [x26, #0x8]
1007f35f0:     	ldr	x8, [x8, #0x30]
1007f35f4:     	mov	x0, x26
1007f35f8:     	blr	x8
1007f35fc:     	ldr	x8, [x28]
1007f3600:     	subs	x8, x8, #0x1
1007f3604:     	str	x8, [x28]
1007f3608:     	b.ne	0x1007f361c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x25c8>
1007f360c:     	ldr	x8, [x28, #0x8]
1007f3610:     	ldr	x8, [x8, #0x30]
1007f3614:     	mov	x0, x28
1007f3618:     	blr	x8
1007f361c:     	mov	w1, #0x3c               ; =60
1007f3620:     	ldp	x8, x0, [sp, #0xc8]
1007f3624:     	str	x8, [sp, #0xf0]
1007f3628:     	ldr	x20, [sp, #0xd8]
1007f362c:     	ldr	x8, [sp, #0xb0]
1007f3630:     	str	x8, [sp, #0x110]
1007f3634:     	mov	x11, x27
1007f3638:     	ldr	x26, [sp, #0xf8]
1007f363c:     	b	0x1007f43c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3370>
1007f3640:     	ldr	q0, [x22, #0x60]
1007f3644:     	stur	q0, [x29, #-0xa0]
1007f3648:     	ldr	x8, [x22, #0x70]
1007f364c:     	stur	x8, [x29, #-0x90]
1007f3650:     	stp	xzr, xzr, [x22, #0x68]
1007f3654:     	mov	w1, #0x33               ; =51
1007f3658:     	ldr	x9, [sp, #0xc8]
1007f365c:     	ldr	x20, [sp, #0xd8]
1007f3660:     	ldr	x8, [sp, #0xa8]
1007f3664:     	str	x8, [sp, #0xe0]
1007f3668:     	stur	xzr, [x22, #0x60]
1007f366c:     	ldr	x8, [sp, #0x90]
1007f3670:     	stp	x8, x9, [sp, #0xe8]
1007f3674:     	ldr	x9, [sp, #0xb0]
1007f3678:     	ldp	x8, x10, [sp, #0x98]
1007f367c:     	stp	x10, x9, [sp, #0x118]
1007f3680:     	str	x8, [sp, #0x108]
1007f3684:     	b	0x1007f3a10 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x29bc>
1007f3688:     	ldr	q0, [x22, #0x60]
1007f368c:     	stur	q0, [x29, #-0xa0]
1007f3690:     	ldr	x8, [x22, #0x70]
1007f3694:     	stur	x8, [x29, #-0x90]
1007f3698:     	stp	xzr, xzr, [x22, #0x68]
1007f369c:     	stur	xzr, [x22, #0x60]
1007f36a0:     	mov	w1, #0x34               ; =52
1007f36a4:     	ldp	x21, x24, [sp, #0xb8]
1007f36a8:     	ldr	x26, [sp, #0xf8]
1007f36ac:     	ldr	x0, [sp, #0x88]
1007f36b0:     	ldr	x8, [x0]
1007f36b4:     	subs	x8, x8, #0x1
1007f36b8:     	str	x8, [x0]
1007f36bc:     	b.ne	0x1007f36d4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2680>
1007f36c0:     	ldr	x8, [x0, #0x8]
1007f36c4:     	ldr	x8, [x8, #0x30]
1007f36c8:     	mov	x20, x1
1007f36cc:     	blr	x8
1007f36d0:     	mov	x1, x20
1007f36d4:     	ldp	x9, x0, [sp, #0xc8]
1007f36d8:     	ldr	x20, [sp, #0xd8]
1007f36dc:     	ldr	x8, [sp, #0xa8]
1007f36e0:     	str	x8, [sp, #0xe0]
1007f36e4:     	ldr	x8, [sp, #0x90]
1007f36e8:     	stp	x8, x9, [sp, #0xe8]
1007f36ec:     	ldr	x9, [sp, #0xb0]
1007f36f0:     	ldp	x8, x10, [sp, #0x98]
1007f36f4:     	stp	x10, x9, [sp, #0x118]
1007f36f8:     	str	x8, [sp, #0x108]
1007f36fc:     	b	0x1007f43c0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x336c>
1007f3700:     	ldr	q0, [x22, #0x60]
1007f3704:     	stur	q0, [x29, #-0xa0]
1007f3708:     	ldr	x8, [x22, #0x70]
1007f370c:     	stur	x8, [x29, #-0x90]
1007f3710:     	stp	xzr, xzr, [x22, #0x68]
1007f3714:     	stur	xzr, [x22, #0x60]
1007f3718:     	mov	w1, #0x3c               ; =60
1007f371c:     	ldr	x8, [sp, #0xc8]
1007f3720:     	str	x8, [sp, #0xf0]
1007f3724:     	ldr	x20, [sp, #0xd8]
1007f3728:     	ldr	x8, [sp, #0xb0]
1007f372c:     	str	x8, [sp, #0x110]
1007f3730:     	b	0x1007f3c64 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2c10>
1007f3734:     	ldr	q0, [x22, #0x60]
1007f3738:     	stur	q0, [x29, #-0xa0]
1007f373c:     	ldr	x8, [x22, #0x70]
1007f3740:     	stur	x8, [x29, #-0x90]
1007f3744:     	stp	xzr, xzr, [x22, #0x68]
1007f3748:     	mov	w1, #0x3d               ; =61
1007f374c:     	stur	xzr, [x22, #0x60]
1007f3750:     	ldr	x8, [sp, #0xc8]
1007f3754:     	str	x8, [sp, #0xf0]
1007f3758:     	ldr	x20, [sp, #0xd8]
1007f375c:     	str	x28, [sp, #0x100]
1007f3760:     	str	x21, [sp, #0x110]
1007f3764:     	b	0x1007f3c64 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2c10>
1007f3768:     	ldr	q0, [x22, #0x60]
1007f376c:     	stur	q0, [x29, #-0xa0]
1007f3770:     	ldr	x8, [x22, #0x70]
1007f3774:     	stur	x8, [x29, #-0x90]
1007f3778:     	stp	xzr, xzr, [x22, #0x68]
1007f377c:     	mov	w1, #0x2c               ; =44
1007f3780:     	ldr	x8, [sp, #0xc8]
1007f3784:     	str	x8, [sp, #0xf0]
1007f3788:     	stur	xzr, [x22, #0x60]
1007f378c:     	ldr	x20, [sp, #0xd8]
1007f3790:     	ldr	x8, [sp, #0xa8]
1007f3794:     	str	x8, [sp, #0xe0]
1007f3798:     	b	0x1007f3830 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x27dc>
1007f379c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f37a0:     	ldr	x2, [x8, #0x360]
1007f37a4:     	mov	w8, #0x37               ; =55
1007f37a8:     	str	w8, [x23, #0x28]
1007f37ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f37b0:     	ldr	x8, [x8, #0x1e8]
1007f37b4:     	ldr	x1, [x8]
1007f37b8:     	mov	x0, x22
1007f37bc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f37c0:     	stur	x0, [x29, #-0xa0]
1007f37c4:     	sub	x1, x29, #0xa0
1007f37c8:     	mov	x0, x22
1007f37cc:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007f37d0:     	mov	w1, #0x37               ; =55
1007f37d4:     	ldr	x9, [sp, #0xc8]
1007f37d8:     	ldr	x20, [sp, #0xd8]
1007f37dc:     	ldr	x8, [sp, #0xa8]
1007f37e0:     	str	x8, [sp, #0xe0]
1007f37e4:     	ldr	x8, [sp, #0x90]
1007f37e8:     	stp	x8, x9, [sp, #0xe8]
1007f37ec:     	ldr	x9, [sp, #0xb0]
1007f37f0:     	ldp	x8, x10, [sp, #0x98]
1007f37f4:     	stp	x10, x9, [sp, #0x118]
1007f37f8:     	str	x8, [sp, #0x108]
1007f37fc:     	ldr	x26, [sp, #0x88]
1007f3800:     	b	0x1007f3a18 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x29c4>
1007f3804:     	ldr	q0, [x22, #0x60]
1007f3808:     	stur	q0, [x29, #-0xa0]
1007f380c:     	ldr	x8, [x22, #0x70]
1007f3810:     	stur	x8, [x29, #-0x90]
1007f3814:     	stp	xzr, xzr, [x22, #0x68]
1007f3818:     	mov	w1, #0x2c               ; =44
1007f381c:     	ldr	x8, [sp, #0xc8]
1007f3820:     	str	x8, [sp, #0xf0]
1007f3824:     	stur	xzr, [x22, #0x60]
1007f3828:     	ldr	x20, [sp, #0xd8]
1007f382c:     	str	x24, [sp, #0xe0]
1007f3830:     	ldr	x8, [sp, #0x90]
1007f3834:     	str	x8, [sp, #0xe8]
1007f3838:     	ldr	x8, [sp, #0xb0]
1007f383c:     	str	x8, [sp, #0x120]
1007f3840:     	b	0x1007f3c64 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2c10>
1007f3844:     	ldr	q0, [x22, #0x60]
1007f3848:     	stur	q0, [x29, #-0xa0]
1007f384c:     	ldr	x8, [x22, #0x70]
1007f3850:     	stur	x8, [x29, #-0x90]
1007f3854:     	stp	xzr, xzr, [x22, #0x68]
1007f3858:     	mov	w1, #0x2d               ; =45
1007f385c:     	ldr	x9, [sp, #0xc8]
1007f3860:     	ldr	x20, [sp, #0xd8]
1007f3864:     	stur	xzr, [x22, #0x60]
1007f3868:     	str	x24, [sp, #0xe0]
1007f386c:     	ldr	x8, [sp, #0x90]
1007f3870:     	stp	x8, x9, [sp, #0xe8]
1007f3874:     	ldr	x9, [sp, #0xb0]
1007f3878:     	ldr	x8, [sp, #0xa0]
1007f387c:     	stp	x8, x9, [sp, #0x118]
1007f3880:     	b	0x1007f3a10 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x29bc>
1007f3884:     	ldr	q0, [x22, #0x60]
1007f3888:     	ldr	x8, [x22, #0x70]
1007f388c:     	stur	x8, [x29, #-0x90]
1007f3890:     	mov	w1, #0x38               ; =56
1007f3894:     	stur	q0, [x29, #-0xa0]
1007f3898:     	stp	xzr, xzr, [x22, #0x68]
1007f389c:     	ldr	x9, [sp, #0xc8]
1007f38a0:     	ldr	x20, [sp, #0xd8]
1007f38a4:     	ldr	x8, [sp, #0xa8]
1007f38a8:     	str	x8, [sp, #0xe0]
1007f38ac:     	ldp	x26, x8, [sp, #0x88]
1007f38b0:     	stp	x8, x9, [sp, #0xe8]
1007f38b4:     	stur	xzr, [x22, #0x60]
1007f38b8:     	ldr	x9, [sp, #0xb0]
1007f38bc:     	ldp	x8, x10, [sp, #0x98]
1007f38c0:     	stp	x10, x9, [sp, #0x118]
1007f38c4:     	str	x8, [sp, #0x108]
1007f38c8:     	b	0x1007f3cbc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2c68>
1007f38cc:     	ldr	x26, [sp, #0xc8]
1007f38d0:     	ldr	x24, [sp, #0xd8]
1007f38d4:     	ldr	q0, [x22, #0x60]
1007f38d8:     	stur	q0, [x29, #-0xa0]
1007f38dc:     	ldr	x8, [x22, #0x70]
1007f38e0:     	stur	x8, [x29, #-0x90]
1007f38e4:     	stp	xzr, xzr, [x22, #0x68]
1007f38e8:     	stur	xzr, [x22, #0x60]
1007f38ec:     	ldr	x8, [x20]
1007f38f0:     	subs	x8, x8, #0x1
1007f38f4:     	str	x8, [x20]
1007f38f8:     	b.ne	0x1007f390c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x28b8>
1007f38fc:     	ldr	x8, [x20, #0x8]
1007f3900:     	ldr	x8, [x8, #0x30]
1007f3904:     	mov	x0, x20
1007f3908:     	blr	x8
1007f390c:     	ldr	x8, [x21]
1007f3910:     	subs	x8, x8, #0x1
1007f3914:     	str	x8, [x21]
1007f3918:     	b.ne	0x1007f392c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x28d8>
1007f391c:     	ldr	x8, [x21, #0x8]
1007f3920:     	ldr	x8, [x8, #0x30]
1007f3924:     	mov	x0, x21
1007f3928:     	blr	x8
1007f392c:     	mov	w1, #0x38               ; =56
1007f3930:     	mov	x20, x24
1007f3934:     	ldp	x8, x9, [sp, #0xa8]
1007f3938:     	str	x8, [sp, #0xe0]
1007f393c:     	ldr	x8, [sp, #0x90]
1007f3940:     	stp	x8, x26, [sp, #0xe8]
1007f3944:     	ldp	x8, x10, [sp, #0x98]
1007f3948:     	stp	x10, x9, [sp, #0x118]
1007f394c:     	str	x8, [sp, #0x108]
1007f3950:     	ldr	x26, [sp, #0x88]
1007f3954:     	ldr	x24, [sp, #0xc0]
1007f3958:     	mov	x11, x27
1007f395c:     	b	0x1007f3e84 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2e30>
1007f3960:     	str	x26, [sp, #0xf0]
1007f3964:     	mov	x20, x28
1007f3968:     	ldp	x21, x24, [sp, #0xb8]
1007f396c:     	ldr	x19, [sp, #0x80]
1007f3970:     	mov	x11, x23
1007f3974:     	ldr	x23, [sp, #0x98]
1007f3978:     	ldr	x26, [sp, #0xf8]
1007f397c:     	ldr	x0, [sp, #0xd0]
1007f3980:     	mov	w1, #0x3b               ; =59
1007f3984:     	b	0x1007f43c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3370>
1007f3988:     	str	x26, [sp, #0xf0]
1007f398c:     	mov	x20, x28
1007f3990:     	ldp	x8, x21, [sp, #0xb0]
1007f3994:     	str	x8, [sp, #0x110]
1007f3998:     	ldr	x24, [sp, #0xc0]
1007f399c:     	ldr	x19, [sp, #0x80]
1007f39a0:     	mov	x11, x23
1007f39a4:     	ldr	x23, [sp, #0x98]
1007f39a8:     	ldr	x26, [sp, #0xf8]
1007f39ac:     	ldr	x0, [sp, #0xd0]
1007f39b0:     	mov	w1, #0x3c               ; =60
1007f39b4:     	b	0x1007f43c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3370>
1007f39b8:     	str	x26, [sp, #0xf0]
1007f39bc:     	ldp	x21, x24, [sp, #0xb8]
1007f39c0:     	mov	x11, x27
1007f39c4:     	ldr	x26, [sp, #0xf8]
1007f39c8:     	ldr	x0, [sp, #0xd0]
1007f39cc:     	mov	w1, #0x3e               ; =62
1007f39d0:     	b	0x1007f43c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3370>
1007f39d4:     	ldr	q0, [x22, #0x60]
1007f39d8:     	stur	q0, [x29, #-0xa0]
1007f39dc:     	ldr	x8, [x22, #0x70]
1007f39e0:     	stur	x8, [x29, #-0x90]
1007f39e4:     	stp	xzr, xzr, [x22, #0x68]
1007f39e8:     	mov	w1, #0x2d               ; =45
1007f39ec:     	ldr	x9, [sp, #0xc8]
1007f39f0:     	ldr	x20, [sp, #0xd8]
1007f39f4:     	stur	xzr, [x22, #0x60]
1007f39f8:     	ldr	x8, [sp, #0xa8]
1007f39fc:     	str	x8, [sp, #0xe0]
1007f3a00:     	ldr	x8, [sp, #0x90]
1007f3a04:     	stp	x8, x9, [sp, #0xe8]
1007f3a08:     	ldr	x8, [sp, #0xb0]
1007f3a0c:     	stp	x10, x8, [sp, #0x118]
1007f3a10:     	ldr	x24, [sp, #0xc0]
1007f3a14:     	ldr	x26, [sp, #0xf8]
1007f3a18:     	ldr	x0, [sp, #0xd0]
1007f3a1c:     	mov	x11, x27
1007f3a20:     	ldr	x21, [sp, #0xb8]
1007f3a24:     	b	0x1007f43c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3370>
1007f3a28:     	ldr	q0, [x22, #0x60]
1007f3a2c:     	ldr	x8, [x22, #0x70]
1007f3a30:     	stur	x8, [x29, #-0x90]
1007f3a34:     	mov	x26, x1
1007f3a38:     	mov	w1, #0x36               ; =54
1007f3a3c:     	stur	q0, [x29, #-0xa0]
1007f3a40:     	stp	xzr, xzr, [x22, #0x68]
1007f3a44:     	ldr	x9, [sp, #0xc8]
1007f3a48:     	ldr	x20, [sp, #0xd8]
1007f3a4c:     	ldr	x8, [sp, #0xa8]
1007f3a50:     	str	x8, [sp, #0xe0]
1007f3a54:     	ldr	x8, [sp, #0x90]
1007f3a58:     	stp	x8, x9, [sp, #0xe8]
1007f3a5c:     	stur	xzr, [x22, #0x60]
1007f3a60:     	ldr	x9, [sp, #0xb0]
1007f3a64:     	ldp	x8, x10, [sp, #0x98]
1007f3a68:     	stp	x10, x9, [sp, #0x118]
1007f3a6c:     	str	x8, [sp, #0x108]
1007f3a70:     	b	0x1007f3a18 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x29c4>
1007f3a74:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f3a78:     	ldr	x20, [x20, #0x388]
1007f3a7c:     	ldr	x26, [sp, #0xc8]
1007f3a80:     	ldr	x24, [sp, #0xd8]
1007f3a84:     	ldr	x28, [sp, #0xb8]
1007f3a88:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f3a8c:     	ldr	x2, [x8, #0x370]
1007f3a90:     	sub	x1, x29, #0xa0
1007f3a94:     	mov	x0, x22
1007f3a98:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007f3a9c:     	ldur	x8, [x29, #-0xa0]
1007f3aa0:     	mov	x22, x20
1007f3aa4:     	cmp	x8, x20
1007f3aa8:     	b.eq	0x1007f3ac8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2a74>
1007f3aac:     	cbz	x8, 0x1007f3ac8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2a74>
1007f3ab0:     	sub	x8, x29, #0xa0
1007f3ab4:     	sub	x1, x29, #0xa0
1007f3ab8:     	orr	x2, x8, #0x8
1007f3abc:     	add	x3, x8, #0x10
1007f3ac0:     	ldr	x0, [sp, #0x128]
1007f3ac4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007f3ac8:     	ldur	x20, [x29, #-0x98]
1007f3acc:     	ldr	x8, [sp, #0x128]
1007f3ad0:     	ldr	x21, [x8, #0x140]
1007f3ad4:     	cmp	x21, x20
1007f3ad8:     	b.eq	0x1007f3f04 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2eb0>
1007f3adc:     	cbz	x21, 0x1007f3f04 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2eb0>
1007f3ae0:     	cmp	x21, x22
1007f3ae4:     	b.eq	0x1007f3f04 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2eb0>
1007f3ae8:     	mov	x0, x21
1007f3aec:     	mov	x8, x0
1007f3af0:     	ldr	x0, [x0, #0x30]
1007f3af4:     	cbz	x0, 0x1007f3b20 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2acc>
1007f3af8:     	cmp	x0, x20
1007f3afc:     	b.ne	0x1007f3aec <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2a98>
1007f3b00:     	str	xzr, [x8, #0x30]
1007f3b04:     	ldr	x8, [x0]
1007f3b08:     	subs	x8, x8, #0x1
1007f3b0c:     	str	x8, [x0]
1007f3b10:     	b.ne	0x1007f3b20 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2acc>
1007f3b14:     	ldr	x8, [x0, #0x8]
1007f3b18:     	ldr	x8, [x8, #0x30]
1007f3b1c:     	blr	x8
1007f3b20:     	ldr	x8, [x21]
1007f3b24:     	add	x8, x8, #0x1
1007f3b28:     	str	x8, [x21]
1007f3b2c:     	ldr	x0, [x20, #0x30]
1007f3b30:     	str	x21, [x20, #0x30]
1007f3b34:     	cbz	x0, 0x1007f3b54 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2b00>
1007f3b38:     	ldr	x8, [x0]
1007f3b3c:     	subs	x8, x8, #0x1
1007f3b40:     	str	x8, [x0]
1007f3b44:     	b.ne	0x1007f3b54 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2b00>
1007f3b48:     	ldr	x8, [x0, #0x8]
1007f3b4c:     	ldr	x8, [x8, #0x30]
1007f3b50:     	blr	x8
1007f3b54:     	mov	w1, #0x38               ; =56
1007f3b58:     	mov	x10, x28
1007f3b5c:     	ldp	x11, x9, [sp, #0x98]
1007f3b60:     	str	x11, [sp, #0x108]
1007f3b64:     	ldr	x8, [sp, #0xb0]
1007f3b68:     	stp	x9, x8, [sp, #0x118]
1007f3b6c:     	ldp	x9, x11, [sp, #0x88]
1007f3b70:     	ldr	x8, [sp, #0xa8]
1007f3b74:     	stp	x8, x11, [sp, #0xe0]
1007f3b78:     	mov	x20, x24
1007f3b7c:     	str	x26, [sp, #0xf0]
1007f3b80:     	mov	x26, x9
1007f3b84:     	ldr	x24, [sp, #0xc0]
1007f3b88:     	mov	x11, x27
1007f3b8c:     	ldr	x0, [sp, #0xd0]
1007f3b90:     	b	0x1007f4228 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x31d4>
1007f3b94:     	ldr	x26, [sp, #0xc8]
1007f3b98:     	ldr	x20, [sp, #0xd8]
1007f3b9c:     	mov	x9, x22
1007f3ba0:     	ldr	x22, [sp, #0x110]
1007f3ba4:     	str	x22, [sp, #0x110]
1007f3ba8:     	stur	x8, [x29, #-0xa0]
1007f3bac:     	ldur	q0, [x9, #0x68]
1007f3bb0:     	stur	q0, [x29, #-0x98]
1007f3bb4:     	stp	xzr, xzr, [x9, #0x60]
1007f3bb8:     	stur	xzr, [x9, #0x70]
1007f3bbc:     	mov	w1, #0x29               ; =41
1007f3bc0:     	b	0x1007f3e74 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2e20>
1007f3bc4:     	cbz	x0, 0x1007f3c08 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2bb4>
1007f3bc8:     	ldr	q0, [x22, #0x60]
1007f3bcc:     	stur	q0, [x29, #-0xa0]
1007f3bd0:     	ldr	x8, [x22, #0x70]
1007f3bd4:     	stur	x8, [x29, #-0x90]
1007f3bd8:     	stp	xzr, xzr, [x22, #0x68]
1007f3bdc:     	mov	w1, #0x2d               ; =45
1007f3be0:     	ldr	x9, [sp, #0xc8]
1007f3be4:     	ldr	x20, [sp, #0xd8]
1007f3be8:     	stur	xzr, [x22, #0x60]
1007f3bec:     	ldr	x8, [sp, #0xa8]
1007f3bf0:     	str	x8, [sp, #0xe0]
1007f3bf4:     	ldr	x8, [sp, #0x90]
1007f3bf8:     	stp	x8, x9, [sp, #0xe8]
1007f3bfc:     	ldr	x8, [sp, #0xb0]
1007f3c00:     	stp	x10, x8, [sp, #0x118]
1007f3c04:     	b	0x1007f3c64 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2c10>
1007f3c08:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f3c0c:     	ldr	x2, [x8, #0x2e0]
1007f3c10:     	mov	w8, #0x2e               ; =46
1007f3c14:     	str	w8, [x23, #0x28]
1007f3c18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f3c1c:     	ldr	x8, [x8, #0x1e8]
1007f3c20:     	mov	x21, x10
1007f3c24:     	ldr	x1, [x8]
1007f3c28:     	mov	x0, x22
1007f3c2c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f3c30:     	stur	x0, [x29, #-0xa0]
1007f3c34:     	sub	x1, x29, #0xa0
1007f3c38:     	mov	x0, x22
1007f3c3c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007f3c40:     	mov	w1, #0x2e               ; =46
1007f3c44:     	ldr	x9, [sp, #0xc8]
1007f3c48:     	ldr	x20, [sp, #0xd8]
1007f3c4c:     	ldr	x8, [sp, #0xa8]
1007f3c50:     	str	x8, [sp, #0xe0]
1007f3c54:     	ldr	x8, [sp, #0x90]
1007f3c58:     	stp	x8, x9, [sp, #0xe8]
1007f3c5c:     	ldr	x8, [sp, #0xb0]
1007f3c60:     	stp	x21, x8, [sp, #0x118]
1007f3c64:     	ldr	x24, [sp, #0xc0]
1007f3c68:     	ldr	x0, [sp, #0xd0]
1007f3c6c:     	mov	x11, x27
1007f3c70:     	ldr	x21, [sp, #0xb8]
1007f3c74:     	ldr	x26, [sp, #0xf8]
1007f3c78:     	b	0x1007f43c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3370>
1007f3c7c:     	ldr	q0, [x22, #0x60]
1007f3c80:     	ldr	x8, [x22, #0x70]
1007f3c84:     	stur	x8, [x29, #-0x90]
1007f3c88:     	mov	w1, #0x39               ; =57
1007f3c8c:     	ldr	x10, [sp, #0xc8]
1007f3c90:     	stur	q0, [x29, #-0xa0]
1007f3c94:     	stp	xzr, xzr, [x22, #0x68]
1007f3c98:     	mov	x9, x20
1007f3c9c:     	ldr	x20, [sp, #0xd8]
1007f3ca0:     	str	x28, [sp, #0xe0]
1007f3ca4:     	ldp	x26, x8, [sp, #0x88]
1007f3ca8:     	stp	x8, x10, [sp, #0xe8]
1007f3cac:     	stur	xzr, [x22, #0x60]
1007f3cb0:     	ldr	x8, [sp, #0xa0]
1007f3cb4:     	stp	x8, x9, [sp, #0x118]
1007f3cb8:     	stp	x21, x24, [sp, #0x100]
1007f3cbc:     	ldr	x24, [sp, #0xc0]
1007f3cc0:     	b	0x1007f3a18 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x29c4>
1007f3cc4:     	sub	x1, x29, #0xa0
1007f3cc8:     	ldr	x0, [sp, #0x128]
1007f3ccc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007f3cd0:     	tbz	w0, #0x0, 0x1007f4794 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3740>
1007f3cd4:     	mov	w27, #0x0               ; =0
1007f3cd8:     	ldur	x8, [x29, #-0x90]
1007f3cdc:     	cbz	x8, 0x1007f3da0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2d4c>
1007f3ce0:     	ldr	x9, [x8, #0x18]
1007f3ce4:     	ldr	x10, [sp, #0x98]
1007f3ce8:     	cmp	x9, x10
1007f3cec:     	b.ne	0x1007f3da0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2d4c>
1007f3cf0:     	ldr	w8, [x8, #0x24]
1007f3cf4:     	ldr	x9, [sp, #0x98]
1007f3cf8:     	str	w8, [x9, #0x28]
1007f3cfc:     	b	0x1007f3da0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2d4c>
1007f3d00:     	ldr	x21, [sp, #0x128]
1007f3d04:     	ldr	x20, [x21, #0x140]
1007f3d08:     	ldr	x8, [x20]
1007f3d0c:     	add	x8, x8, #0x1
1007f3d10:     	str	x8, [x20]
1007f3d14:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f3d18:     	ldr	x2, [x8, #0x318]
1007f3d1c:     	mov	w8, #0x32               ; =50
1007f3d20:     	ldr	x9, [sp, #0x98]
1007f3d24:     	str	w8, [x9, #0x28]
1007f3d28:     	ldr	x1, [x23]
1007f3d2c:     	mov	x0, x21
1007f3d30:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f3d34:     	stur	x0, [x29, #-0xa0]
1007f3d38:     	ldr	x8, [x20]
1007f3d3c:     	add	x8, x8, #0x1
1007f3d40:     	str	x8, [x20]
1007f3d44:     	sub	x1, x29, #0xa0
1007f3d48:     	mov	x0, x21
1007f3d4c:     	mov	x2, x20
1007f3d50:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
1007f3d54:     	ldur	q0, [x29, #-0xa0]
1007f3d58:     	stur	q0, [x29, #-0xc0]
1007f3d5c:     	ldur	x8, [x29, #-0x90]
1007f3d60:     	stur	x8, [x29, #-0xb0]
1007f3d64:     	stp	xzr, xzr, [x29, #-0x98]
1007f3d68:     	stur	xzr, [x29, #-0xa0]
1007f3d6c:     	ldr	x8, [x20]
1007f3d70:     	subs	x8, x8, #0x1
1007f3d74:     	str	x8, [x20]
1007f3d78:     	b.ne	0x1007f3d8c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2d38>
1007f3d7c:     	ldr	x8, [x20, #0x8]
1007f3d80:     	ldr	x8, [x8, #0x30]
1007f3d84:     	mov	x0, x20
1007f3d88:     	blr	x8
1007f3d8c:     	ldur	q0, [x29, #-0xc0]
1007f3d90:     	stur	q0, [x29, #-0xa0]
1007f3d94:     	ldur	x8, [x29, #-0xb0]
1007f3d98:     	stur	x8, [x29, #-0x90]
1007f3d9c:     	mov	w27, #0x32              ; =50
1007f3da0:     	ldr	x22, [sp, #0x128]
1007f3da4:     	ldur	q0, [x29, #-0xa0]
1007f3da8:     	stur	q0, [x29, #-0xe0]
1007f3dac:     	ldur	x8, [x29, #-0x90]
1007f3db0:     	stur	x8, [x29, #-0xd0]
1007f3db4:     	stp	xzr, xzr, [x29, #-0x98]
1007f3db8:     	stur	xzr, [x29, #-0xa0]
1007f3dbc:     	ldr	x0, [x22, #0x140]
1007f3dc0:     	str	x19, [x22, #0x140]
1007f3dc4:     	cbz	x0, 0x1007f3de4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2d90>
1007f3dc8:     	ldr	x8, [x0]
1007f3dcc:     	subs	x8, x8, #0x1
1007f3dd0:     	str	x8, [x0]
1007f3dd4:     	b.ne	0x1007f3de4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2d90>
1007f3dd8:     	ldr	x8, [x0, #0x8]
1007f3ddc:     	ldr	x8, [x8, #0x30]
1007f3de0:     	blr	x8
1007f3de4:     	ldur	q0, [x29, #-0xe0]
1007f3de8:     	stur	q0, [x29, #-0xa0]
1007f3dec:     	mov	x20, x28
1007f3df0:     	ldur	x8, [x29, #-0xd0]
1007f3df4:     	stur	x8, [x29, #-0x90]
1007f3df8:     	ldr	x8, [sp, #0xa8]
1007f3dfc:     	str	x8, [sp, #0xe0]
1007f3e00:     	ldp	x8, x23, [sp, #0x90]
1007f3e04:     	stp	x8, x26, [sp, #0xe8]
1007f3e08:     	ldp	x9, x21, [sp, #0xb0]
1007f3e0c:     	ldr	x8, [sp, #0xa0]
1007f3e10:     	stp	x8, x9, [sp, #0x118]
1007f3e14:     	ldr	x24, [sp, #0xc0]
1007f3e18:     	ldp	x11, x19, [sp, #0x78]
1007f3e1c:     	ldr	x26, [sp, #0xf8]
1007f3e20:     	ldr	x0, [sp, #0xd0]
1007f3e24:     	mov	x1, x27
1007f3e28:     	b	0x1007f43c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3370>
1007f3e2c:     	ldr	x26, [sp, #0xc8]
1007f3e30:     	ldr	x20, [sp, #0xd8]
1007f3e34:     	mov	x27, x11
1007f3e38:     	ldr	q0, [x22, #0x60]
1007f3e3c:     	stur	q0, [x29, #-0xa0]
1007f3e40:     	ldr	x8, [x22, #0x70]
1007f3e44:     	stur	x8, [x29, #-0x90]
1007f3e48:     	stp	xzr, xzr, [x22, #0x68]
1007f3e4c:     	stur	xzr, [x22, #0x60]
1007f3e50:     	ldr	x8, [x21]
1007f3e54:     	subs	x8, x8, #0x1
1007f3e58:     	str	x8, [x21]
1007f3e5c:     	b.ne	0x1007f3e70 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2e1c>
1007f3e60:     	ldr	x8, [x21, #0x8]
1007f3e64:     	ldr	x8, [x8, #0x30]
1007f3e68:     	mov	x0, x21
1007f3e6c:     	blr	x8
1007f3e70:     	mov	w1, #0x2a               ; =42
1007f3e74:     	str	x26, [sp, #0xf0]
1007f3e78:     	ldr	x24, [sp, #0xc0]
1007f3e7c:     	mov	x11, x27
1007f3e80:     	ldr	x26, [sp, #0xf8]
1007f3e84:     	ldr	x0, [sp, #0xd0]
1007f3e88:     	ldr	x21, [sp, #0xb8]
1007f3e8c:     	b	0x1007f43c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3370>
1007f3e90:     	ldr	q0, [x22, #0x60]
1007f3e94:     	stur	q0, [x29, #-0xa0]
1007f3e98:     	ldr	x8, [x22, #0x70]
1007f3e9c:     	stur	x8, [x29, #-0x90]
1007f3ea0:     	stp	xzr, xzr, [x22, #0x68]
1007f3ea4:     	stur	xzr, [x22, #0x60]
1007f3ea8:     	ldr	x8, [x21]
1007f3eac:     	subs	x8, x8, #0x1
1007f3eb0:     	str	x8, [x21]
1007f3eb4:     	b.ne	0x1007f343c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x23e8>
1007f3eb8:     	ldr	x8, [x21, #0x8]
1007f3ebc:     	ldr	x8, [x8, #0x30]
1007f3ec0:     	mov	x0, x21
1007f3ec4:     	blr	x8
1007f3ec8:     	b	0x1007f343c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x23e8>
1007f3ecc:     	ldr	q0, [x22, #0x60]
1007f3ed0:     	stur	q0, [x29, #-0xa0]
1007f3ed4:     	ldr	x8, [x22, #0x70]
1007f3ed8:     	stur	x8, [x29, #-0x90]
1007f3edc:     	stp	xzr, xzr, [x22, #0x68]
1007f3ee0:     	stur	xzr, [x22, #0x60]
1007f3ee4:     	mov	w1, #0x35               ; =53
1007f3ee8:     	ldr	x26, [sp, #0xf8]
1007f3eec:     	ldr	x21, [sp, #0xb8]
1007f3ef0:     	ldr	x8, [x0]
1007f3ef4:     	subs	x8, x8, #0x1
1007f3ef8:     	str	x8, [x0]
1007f3efc:     	b.ne	0x1007f36d4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2680>
1007f3f00:     	b	0x1007f36c0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x266c>
1007f3f04:     	mov	x20, x24
1007f3f08:     	ldp	x8, x9, [sp, #0xa8]
1007f3f0c:     	str	x8, [sp, #0xe0]
1007f3f10:     	ldr	x8, [sp, #0x90]
1007f3f14:     	stp	x8, x26, [sp, #0xe8]
1007f3f18:     	ldp	x8, x10, [sp, #0x98]
1007f3f1c:     	stp	x10, x9, [sp, #0x118]
1007f3f20:     	str	x8, [sp, #0x108]
1007f3f24:     	ldr	x26, [sp, #0x88]
1007f3f28:     	ldr	x24, [sp, #0xc0]
1007f3f2c:     	mov	x11, x27
1007f3f30:     	ldr	x0, [sp, #0xd0]
1007f3f34:     	mov	x21, x28
1007f3f38:     	mov	w1, #0x38               ; =56
1007f3f3c:     	b	0x1007f43c4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3370>
1007f3f40:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1007f3f44:     	add	x0, x0, #0x9c7
1007f3f48:     	mov	x1, x9
1007f3f4c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1007f3f50:     	mov	x0, x22
1007f3f54:     	bl	0x1007eedac <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1007f3f58:     	tbz	w0, #0x0, 0x1007f41f8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x31a4>
1007f3f5c:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f3f60:     	ldr	x21, [x21, #0x388]
1007f3f64:     	ldr	x28, [sp, #0xf8]
1007f3f68:     	ldr	x0, [sp, #0xd0]
1007f3f6c:     	mov	x9, x27
1007f3f70:     	cbz	x26, 0x1007f3f9c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2f48>
1007f3f74:     	ldr	x8, [x26]
1007f3f78:     	subs	x8, x8, #0x1
1007f3f7c:     	str	x8, [x26]
1007f3f80:     	b.ne	0x1007f3f9c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2f48>
1007f3f84:     	ldr	x8, [x26, #0x8]
1007f3f88:     	ldr	x8, [x8, #0x30]
1007f3f8c:     	mov	x0, x26
1007f3f90:     	blr	x8
1007f3f94:     	mov	x9, x27
1007f3f98:     	ldr	x0, [sp, #0xd0]
1007f3f9c:     	ldr	x8, [x0]
1007f3fa0:     	subs	x8, x8, #0x1
1007f3fa4:     	str	x8, [x0]
1007f3fa8:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
1007f3fac:     	b.ne	0x1007f3fc0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2f6c>
1007f3fb0:     	ldr	x8, [x0, #0x8]
1007f3fb4:     	ldr	x8, [x8, #0x30]
1007f3fb8:     	blr	x8
1007f3fbc:     	mov	x9, x27
1007f3fc0:     	cbz	x9, 0x1007f424c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x31f8>
1007f3fc4:     	ldr	x8, [x9]
1007f3fc8:     	add	x8, x8, #0x1
1007f3fcc:     	str	x8, [x9]
1007f3fd0:     	ldr	x0, [x22, #0x38]
1007f3fd4:     	bl	0x1007edd48 <_popFrameStack>
1007f3fd8:     	mov	x0, x27
1007f3fdc:     	ldr	x8, [x27]
1007f3fe0:     	subs	x8, x8, #0x1
1007f3fe4:     	str	x8, [x27]
1007f3fe8:     	b.ne	0x1007f3ffc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2fa8>
1007f3fec:     	ldr	x8, [x0, #0x8]
1007f3ff0:     	ldr	x8, [x8, #0x30]
1007f3ff4:     	blr	x8
1007f3ff8:     	mov	x0, x27
1007f3ffc:     	ldr	x9, [sp, #0xf0]
1007f4000:     	ldr	x21, [sp, #0x100]
1007f4004:     	cbz	x9, 0x1007f402c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2fd8>
1007f4008:     	ldr	x8, [x9]
1007f400c:     	subs	x8, x8, #0x1
1007f4010:     	str	x8, [x9]
1007f4014:     	b.ne	0x1007f402c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2fd8>
1007f4018:     	ldr	x8, [x9, #0x8]
1007f401c:     	ldr	x8, [x8, #0x30]
1007f4020:     	mov	x0, x9
1007f4024:     	blr	x8
1007f4028:     	mov	x0, x27
1007f402c:     	cbz	x20, 0x1007f4054 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3000>
1007f4030:     	ldr	x8, [x20]
1007f4034:     	subs	x8, x8, #0x1
1007f4038:     	str	x8, [x20]
1007f403c:     	b.ne	0x1007f4054 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3000>
1007f4040:     	ldr	x8, [x20, #0x8]
1007f4044:     	ldr	x8, [x8, #0x30]
1007f4048:     	mov	x0, x20
1007f404c:     	blr	x8
1007f4050:     	mov	x0, x27
1007f4054:     	ldr	x9, [sp, #0xe0]
1007f4058:     	cbz	x9, 0x1007f4080 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x302c>
1007f405c:     	ldr	x8, [x9]
1007f4060:     	subs	x8, x8, #0x1
1007f4064:     	str	x8, [x9]
1007f4068:     	b.ne	0x1007f4080 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x302c>
1007f406c:     	ldr	x8, [x9, #0x8]
1007f4070:     	ldr	x8, [x8, #0x30]
1007f4074:     	mov	x0, x9
1007f4078:     	blr	x8
1007f407c:     	mov	x0, x27
1007f4080:     	ldr	x9, [sp, #0xe8]
1007f4084:     	cbz	x9, 0x1007f40ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3058>
1007f4088:     	ldr	x8, [x9]
1007f408c:     	subs	x8, x8, #0x1
1007f4090:     	str	x8, [x9]
1007f4094:     	b.ne	0x1007f40ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3058>
1007f4098:     	ldr	x8, [x9, #0x8]
1007f409c:     	ldr	x8, [x8, #0x30]
1007f40a0:     	mov	x0, x9
1007f40a4:     	blr	x8
1007f40a8:     	mov	x0, x27
1007f40ac:     	ldr	x9, [sp, #0x120]
1007f40b0:     	cbz	x9, 0x1007f40d8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3084>
1007f40b4:     	ldr	x8, [x9]
1007f40b8:     	subs	x8, x8, #0x1
1007f40bc:     	str	x8, [x9]
1007f40c0:     	b.ne	0x1007f40d8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3084>
1007f40c4:     	ldr	x8, [x9, #0x8]
1007f40c8:     	ldr	x8, [x8, #0x30]
1007f40cc:     	mov	x0, x9
1007f40d0:     	blr	x8
1007f40d4:     	mov	x0, x27
1007f40d8:     	mov	x9, x0
1007f40dc:     	ldr	x0, [sp, #0x118]
1007f40e0:     	cbz	x0, 0x1007f4104 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x30b0>
1007f40e4:     	ldr	x8, [x0]
1007f40e8:     	subs	x8, x8, #0x1
1007f40ec:     	str	x8, [x0]
1007f40f0:     	b.ne	0x1007f4104 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x30b0>
1007f40f4:     	ldr	x8, [x0, #0x8]
1007f40f8:     	ldr	x8, [x8, #0x30]
1007f40fc:     	blr	x8
1007f4100:     	mov	x9, x27
1007f4104:     	ldr	x0, [sp, #0x108]
1007f4108:     	cbz	x0, 0x1007f412c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x30d8>
1007f410c:     	ldr	x8, [x0]
1007f4110:     	subs	x8, x8, #0x1
1007f4114:     	str	x8, [x0]
1007f4118:     	b.ne	0x1007f412c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x30d8>
1007f411c:     	ldr	x8, [x0, #0x8]
1007f4120:     	ldr	x8, [x8, #0x30]
1007f4124:     	blr	x8
1007f4128:     	mov	x9, x27
1007f412c:     	mov	x0, x9
1007f4130:     	cbz	x28, 0x1007f4158 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3104>
1007f4134:     	ldr	x8, [x28]
1007f4138:     	subs	x8, x8, #0x1
1007f413c:     	str	x8, [x28]
1007f4140:     	b.ne	0x1007f4158 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3104>
1007f4144:     	ldr	x8, [x28, #0x8]
1007f4148:     	ldr	x8, [x8, #0x30]
1007f414c:     	mov	x0, x28
1007f4150:     	blr	x8
1007f4154:     	mov	x0, x27
1007f4158:     	cbz	x21, 0x1007f4180 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x312c>
1007f415c:     	ldr	x8, [x21]
1007f4160:     	subs	x8, x8, #0x1
1007f4164:     	str	x8, [x21]
1007f4168:     	b.ne	0x1007f4180 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x312c>
1007f416c:     	ldr	x8, [x21, #0x8]
1007f4170:     	ldr	x8, [x8, #0x30]
1007f4174:     	mov	x0, x21
1007f4178:     	blr	x8
1007f417c:     	mov	x0, x27
1007f4180:     	ldr	x9, [sp, #0x110]
1007f4184:     	cbz	x9, 0x1007f41ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3158>
1007f4188:     	ldr	x8, [x9]
1007f418c:     	subs	x8, x8, #0x1
1007f4190:     	str	x8, [x9]
1007f4194:     	b.ne	0x1007f41ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3158>
1007f4198:     	ldr	x8, [x9, #0x8]
1007f419c:     	ldr	x8, [x8, #0x30]
1007f41a0:     	mov	x0, x9
1007f41a4:     	blr	x8
1007f41a8:     	mov	x0, x27
1007f41ac:     	ldr	x8, [x25]
1007f41b0:     	subs	x8, x8, #0x1
1007f41b4:     	str	x8, [x25]
1007f41b8:     	b.ne	0x1007f41d0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x317c>
1007f41bc:     	ldr	x8, [x25, #0x8]
1007f41c0:     	ldr	x8, [x8, #0x30]
1007f41c4:     	mov	x0, x25
1007f41c8:     	blr	x8
1007f41cc:     	mov	x0, x27
1007f41d0:     	ldr	x8, [x24]
1007f41d4:     	subs	x8, x8, #0x1
1007f41d8:     	str	x8, [x24]
1007f41dc:     	b.ne	0x1007f18f4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x8a0>
1007f41e0:     	ldr	x8, [x24, #0x8]
1007f41e4:     	ldr	x8, [x8, #0x30]
1007f41e8:     	mov	x0, x24
1007f41ec:     	blr	x8
1007f41f0:     	mov	x0, x27
1007f41f4:     	b	0x1007f18f4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x8a0>
1007f41f8:     	ldr	q0, [x22, #0x60]
1007f41fc:     	stur	q0, [x29, #-0xa0]
1007f4200:     	ldr	x8, [x22, #0x70]
1007f4204:     	stur	x8, [x29, #-0x90]
1007f4208:     	stp	xzr, xzr, [x22, #0x68]
1007f420c:     	stur	xzr, [x22, #0x60]
1007f4210:     	mov	w1, #0x29               ; =41
1007f4214:     	ldr	x8, [sp, #0xf8]
1007f4218:     	ldr	x0, [sp, #0xd0]
1007f421c:     	mov	x11, x27
1007f4220:     	mov	x10, x26
1007f4224:     	mov	x26, x8
1007f4228:     	ldur	q0, [x29, #-0xa0]
1007f422c:     	stur	q0, [x29, #-0x100]
1007f4230:     	ldur	x8, [x29, #-0x90]
1007f4234:     	stur	x8, [x29, #-0xf0]
1007f4238:     	stp	xzr, xzr, [x29, #-0x98]
1007f423c:     	stur	xzr, [x29, #-0xa0]
1007f4240:     	mov	x21, x10
1007f4244:     	cbnz	x10, 0x1007f43dc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3388>
1007f4248:     	b	0x1007f4420 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x33cc>
1007f424c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f4250:     	ldr	x2, [x8, #0x3a8]
1007f4254:     	sub	x1, x29, #0xa0
1007f4258:     	mov	x0, x22
1007f425c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007f4260:     	ldur	x8, [x29, #-0xa0]
1007f4264:     	cmp	x8, x21
1007f4268:     	b.eq	0x1007f4288 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3234>
1007f426c:     	cbz	x8, 0x1007f4288 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3234>
1007f4270:     	sub	x8, x29, #0xa0
1007f4274:     	sub	x1, x29, #0xa0
1007f4278:     	orr	x2, x8, #0x8
1007f427c:     	add	x3, x8, #0x10
1007f4280:     	mov	x0, x22
1007f4284:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007f4288:     	ldur	x1, [x29, #-0x98]
1007f428c:     	ldr	x0, [x22, #0x140]
1007f4290:     	bl	0x1007f5170 <_CHAIN_EXCEPTION>
1007f4294:     	mov	x11, #0x0               ; =0
1007f4298:     	mov	w1, #0x3f               ; =63
1007f429c:     	ldr	x9, [sp, #0x108]
1007f42a0:     	b	0x1007f4478 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3424>
1007f42a4:     	mov	w1, #0x3d               ; =61
1007f42a8:     	ldr	x8, [sp, #0xc8]
1007f42ac:     	str	x8, [sp, #0xf0]
1007f42b0:     	ldr	x20, [sp, #0xd8]
1007f42b4:     	ldr	x8, [sp, #0xa8]
1007f42b8:     	str	x8, [sp, #0x100]
1007f42bc:     	b	0x1007f3728 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x26d4>
1007f42c0:     	add	x0, x22, #0x60
1007f42c4:     	sub	x1, x29, #0xa0
1007f42c8:     	sub	x3, x29, #0x80
1007f42cc:     	mov	x2, x22
1007f42d0:     	bl	0x10249ed2c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images.cold.6>
1007f42d4:     	b	0x1007f42ec <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3298>
1007f42d8:     	add	x0, x22, #0x60
1007f42dc:     	sub	x1, x29, #0xa0
1007f42e0:     	sub	x3, x29, #0x80
1007f42e4:     	mov	x2, x22
1007f42e8:     	bl	0x10249ecac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images.cold.5>
1007f42ec:     	ldur	x8, [x29, #-0x80]
1007f42f0:     	str	x8, [sp, #0xd8]
1007f42f4:     	ldr	x0, [sp, #0xd0]
1007f42f8:     	ldur	q0, [x29, #-0xa0]
1007f42fc:     	stur	q0, [x29, #-0x80]
1007f4300:     	ldur	x8, [x29, #-0x90]
1007f4304:     	stur	x8, [x29, #-0x70]
1007f4308:     	stp	xzr, xzr, [x29, #-0x98]
1007f430c:     	stur	xzr, [x29, #-0xa0]
1007f4310:     	ldr	x8, [x28]
1007f4314:     	subs	x8, x8, #0x1
1007f4318:     	str	x8, [x28]
1007f431c:     	ldr	x26, [sp, #0xf8]
1007f4320:     	b.ne	0x1007f4338 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x32e4>
1007f4324:     	ldr	x8, [x28, #0x8]
1007f4328:     	ldr	x8, [x8, #0x30]
1007f432c:     	mov	x0, x28
1007f4330:     	blr	x8
1007f4334:     	ldr	x0, [sp, #0xd0]
1007f4338:     	ldur	q0, [x29, #-0x80]
1007f433c:     	stur	q0, [x29, #-0xc0]
1007f4340:     	ldur	x8, [x29, #-0x70]
1007f4344:     	stur	x8, [x29, #-0xb0]
1007f4348:     	stp	xzr, xzr, [x29, #-0x98]
1007f434c:     	stur	xzr, [x29, #-0xa0]
1007f4350:     	ldr	x9, [sp, #0xc8]
1007f4354:     	cbz	x9, 0x1007f437c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3328>
1007f4358:     	ldr	x8, [x9]
1007f435c:     	subs	x8, x8, #0x1
1007f4360:     	str	x8, [x9]
1007f4364:     	b.ne	0x1007f437c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3328>
1007f4368:     	ldr	x8, [x9, #0x8]
1007f436c:     	ldr	x8, [x8, #0x30]
1007f4370:     	mov	x0, x9
1007f4374:     	blr	x8
1007f4378:     	ldr	x0, [sp, #0xd0]
1007f437c:     	ldr	x8, [sp, #0xd8]
1007f4380:     	cbz	x8, 0x1007f43ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3358>
1007f4384:     	ldr	x9, [sp, #0xd8]
1007f4388:     	ldr	x8, [x9]
1007f438c:     	subs	x8, x8, #0x1
1007f4390:     	str	x8, [x9]
1007f4394:     	b.ne	0x1007f43ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3358>
1007f4398:     	ldr	x0, [sp, #0xd8]
1007f439c:     	ldr	x8, [x0, #0x8]
1007f43a0:     	ldr	x8, [x8, #0x30]
1007f43a4:     	blr	x8
1007f43a8:     	ldr	x0, [sp, #0xd0]
1007f43ac:     	ldur	q0, [x29, #-0xc0]
1007f43b0:     	stur	q0, [x29, #-0xa0]
1007f43b4:     	ldur	x8, [x29, #-0xb0]
1007f43b8:     	stur	x8, [x29, #-0x90]
1007f43bc:     	mov	w1, #0x29               ; =41
1007f43c0:     	mov	x11, x27
1007f43c4:     	ldur	q0, [x29, #-0xa0]
1007f43c8:     	stur	q0, [x29, #-0x100]
1007f43cc:     	ldur	x8, [x29, #-0x90]
1007f43d0:     	stur	x8, [x29, #-0xf0]
1007f43d4:     	stp	xzr, xzr, [x29, #-0x98]
1007f43d8:     	stur	xzr, [x29, #-0xa0]
1007f43dc:     	ldr	x8, [x21]
1007f43e0:     	subs	x8, x8, #0x1
1007f43e4:     	str	x8, [x21]
1007f43e8:     	b.ne	0x1007f4420 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x33cc>
1007f43ec:     	ldr	x8, [x21, #0x8]
1007f43f0:     	ldr	x8, [x8, #0x30]
1007f43f4:     	mov	x0, x21
1007f43f8:     	mov	x21, x24
1007f43fc:     	mov	x24, x19
1007f4400:     	mov	x19, x11
1007f4404:     	mov	x27, x1
1007f4408:     	blr	x8
1007f440c:     	mov	x1, x27
1007f4410:     	mov	x11, x19
1007f4414:     	mov	x19, x24
1007f4418:     	mov	x24, x21
1007f441c:     	ldr	x0, [sp, #0xd0]
1007f4420:     	ldr	x8, [x0]
1007f4424:     	subs	x8, x8, #0x1
1007f4428:     	str	x8, [x0]
1007f442c:     	b.ne	0x1007f445c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3408>
1007f4430:     	ldr	x8, [x0, #0x8]
1007f4434:     	ldr	x8, [x8, #0x30]
1007f4438:     	mov	x21, x24
1007f443c:     	mov	x24, x19
1007f4440:     	mov	x19, x11
1007f4444:     	mov	x27, x1
1007f4448:     	blr	x8
1007f444c:     	mov	x1, x27
1007f4450:     	mov	x11, x19
1007f4454:     	mov	x19, x24
1007f4458:     	mov	x24, x21
1007f445c:     	str	x26, [sp, #0xf8]
1007f4460:     	ldur	q0, [x29, #-0x100]
1007f4464:     	stur	q0, [x29, #-0xa0]
1007f4468:     	ldur	x8, [x29, #-0xf0]
1007f446c:     	stur	x8, [x29, #-0x90]
1007f4470:     	ldr	x9, [sp, #0x108]
1007f4474:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
1007f4478:     	ldp	x12, x10, [sp, #0x110]
1007f447c:     	ldr	x13, [sp, #0x120]
1007f4480:     	ldp	x15, x14, [sp, #0xe0]
1007f4484:     	mov	x16, x20
1007f4488:     	ldr	x17, [sp, #0xf0]
1007f448c:     	ldr	x28, [sp, #0x100]
1007f4490:     	b	0x1007f14c8 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x474>
1007f4494:     	mov	w1, #0x2c               ; =44
1007f4498:     	ldr	x8, [sp, #0xc8]
1007f449c:     	str	x8, [sp, #0xf0]
1007f44a0:     	b	0x1007f378c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2738>
1007f44a4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f44a8:     	ldr	x2, [x8, #0x368]
1007f44ac:     	sub	x1, x29, #0xa0
1007f44b0:     	mov	x0, x22
1007f44b4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007f44b8:     	b	0x1007f340c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x23b8>
1007f44bc:     	mov	x26, x15
1007f44c0:     	ldr	x20, [sp, #0xd8]
1007f44c4:     	mov	x24, x22
1007f44c8:     	mov	x22, x11
1007f44cc:     	str	xzr, [x24, #0x90]
1007f44d0:     	mov	x0, x24
1007f44d4:     	bl	0x1007ef748 <_SET_CURRENT_EXCEPTION_TYPE0>
1007f44d8:     	mov	x9, x24
1007f44dc:     	ldr	x8, [x24, #0x60]
1007f44e0:     	b	0x1007f3ba4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2b50>
1007f44e4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1007f44e8:     	ldur	x0, [x22, #0x60]
1007f44ec:     	cbz	x0, 0x1007f4510 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x34bc>
1007f44f0:     	mov	x20, x22
1007f44f4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f44f8:     	ldr	x8, [x8, #0x198]
1007f44fc:     	ldr	x1, [x8]
1007f4500:     	bl	0x1007ef708 <_EXCEPTION_MATCH_BOOL_SINGLE>
1007f4504:     	cbz	w0, 0x1007f4600 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x35ac>
1007f4508:     	mov	x0, x20
1007f450c:     	bl	0x1007f5240 <_CLEAR_ERROR_OCCURRED>
1007f4510:     	mov	w8, #0x3                ; =3
1007f4514:     	stp	x8, xzr, [sp]
1007f4518:     	b	0x1007f4550 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x34fc>
1007f451c:     	ldur	x0, [x22, #0x60]
1007f4520:     	cbz	x0, 0x1007f4544 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x34f0>
1007f4524:     	mov	x20, x22
1007f4528:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f452c:     	ldr	x8, [x8, #0x198]
1007f4530:     	ldr	x1, [x8]
1007f4534:     	bl	0x1007ef708 <_EXCEPTION_MATCH_BOOL_SINGLE>
1007f4538:     	cbz	w0, 0x1007f4600 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x35ac>
1007f453c:     	mov	x0, x20
1007f4540:     	bl	0x1007f5240 <_CLEAR_ERROR_OCCURRED>
1007f4544:     	mov	w8, #0x1                ; =1
1007f4548:     	mov	w9, #0x3                ; =3
1007f454c:     	stp	x9, x8, [sp]
1007f4550:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1007f4554:     	add	x0, x0, #0xa98
1007f4558:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1007f455c:     	str	xzr, [sp, #0xb0]
1007f4560:     	str	xzr, [sp, #0x90]
1007f4564:     	b	0x1007f45ac <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3558>
1007f4568:     	ldur	x0, [x22, #0x60]
1007f456c:     	cbz	x0, 0x1007f4590 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x353c>
1007f4570:     	mov	x20, x22
1007f4574:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f4578:     	ldr	x8, [x8, #0x198]
1007f457c:     	ldr	x1, [x8]
1007f4580:     	bl	0x1007ef708 <_EXCEPTION_MATCH_BOOL_SINGLE>
1007f4584:     	cbz	w0, 0x1007f466c <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3618>
1007f4588:     	mov	x0, x20
1007f458c:     	bl	0x1007f5240 <_CLEAR_ERROR_OCCURRED>
1007f4590:     	mov	w8, #0x2                ; =2
1007f4594:     	mov	w9, #0x3                ; =3
1007f4598:     	stp	x9, x8, [sp]
1007f459c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1007f45a0:     	add	x0, x0, #0xa98
1007f45a4:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1007f45a8:     	str	xzr, [sp, #0xb0]
1007f45ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f45b0:     	ldr	x8, [x8, #0x1e8]
1007f45b4:     	ldr	x8, [x8]
1007f45b8:     	ldr	x9, [x8]
1007f45bc:     	add	x9, x9, #0x1
1007f45c0:     	str	x9, [x8]
1007f45c4:     	stp	x8, x0, [x29, #-0xa0]
1007f45c8:     	stur	xzr, [x29, #-0x90]
1007f45cc:     	b	0x1007f4688 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x3634>
1007f45d0:     	ldr	x26, [sp, #0xc8]
1007f45d4:     	ldr	x24, [sp, #0xd8]
1007f45d8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f45dc:     	ldr	x2, [x8, #0x2c0]
1007f45e0:     	sub	x1, x29, #0xa0
1007f45e4:     	mov	x0, x22
1007f45e8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007f45ec:     	ldr	x8, [x20]
1007f45f0:     	subs	x8, x8, #0x1
1007f45f4:     	str	x8, [x20]
1007f45f8:     	b.ne	0x1007f3060 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x200c>
1007f45fc:     	b	0x1007f3050 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1ffc>
1007f4600:     	str	xzr, [sp, #0xb0]
1007f4604:     	str	xzr, [sp, #0x90]
1007f4608:     	b	0x1007f4670 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x361c>
1007f460c:     	ldr	x26, [sp, #0xc8]
1007f4610:     	ldr	x24, [sp, #0xd8]
1007f4614:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f4618:     	ldr	x2, [x8, #0x2c0]
1007f461c:     	sub	x1, x29, #0xa0
1007f4620:     	mov	x0, x22
1007f4624:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007f4628:     	ldr	x8, [x20]
1007f462c:     	subs	x8, x8, #0x1
1007f4630:     	str	x8, [x20]
1007f4634:     	b.ne	0x1007f4648 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x35f4>
1007f4638:     	ldr	x8, [x20, #0x8]
1007f463c:     	ldr	x8, [x8, #0x30]
1007f4640:     	mov	x0, x20
1007f4644:     	blr	x8
1007f4648:     	mov	w1, #0x36               ; =54
1007f464c:     	b	0x1007f3930 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x28dc>
1007f4650:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f4654:     	ldr	x2, [x8, #0x368]
1007f4658:     	sub	x1, x29, #0xa0
1007f465c:     	mov	x0, x22
1007f4660:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007f4664:     	mov	w1, #0x38               ; =56
1007f4668:     	b	0x1007f37d4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2780>
1007f466c:     	str	xzr, [sp, #0xb0]
1007f4670:     	ldr	q0, [x20, #0x60]
1007f4674:     	stur	q0, [x29, #-0xa0]
1007f4678:     	ldr	x8, [x20, #0x70]
1007f467c:     	stur	x8, [x29, #-0x90]
1007f4680:     	stp	xzr, xzr, [x20, #0x68]
1007f4684:     	stur	xzr, [x20, #0x60]
1007f4688:     	ldur	q0, [x29, #-0xa0]
1007f468c:     	stur	q0, [x29, #-0x80]
1007f4690:     	ldur	x8, [x29, #-0x90]
1007f4694:     	stur	x8, [x29, #-0x70]
1007f4698:     	stp	xzr, xzr, [x29, #-0x98]
1007f469c:     	stur	xzr, [x29, #-0xa0]
1007f46a0:     	ldr	x8, [x21]
1007f46a4:     	subs	x8, x8, #0x1
1007f46a8:     	str	x8, [x21]
1007f46ac:     	b.ne	0x1007f46c0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x366c>
1007f46b0:     	ldr	x8, [x21, #0x8]
1007f46b4:     	ldr	x8, [x8, #0x30]
1007f46b8:     	mov	x0, x21
1007f46bc:     	blr	x8
1007f46c0:     	ldur	q0, [x29, #-0x80]
1007f46c4:     	stur	q0, [x29, #-0xc0]
1007f46c8:     	ldur	x8, [x29, #-0x70]
1007f46cc:     	stur	x8, [x29, #-0xb0]
1007f46d0:     	stp	xzr, xzr, [x29, #-0x98]
1007f46d4:     	stur	xzr, [x29, #-0xa0]
1007f46d8:     	ldr	x0, [sp, #0xa8]
1007f46dc:     	cbz	x0, 0x1007f46fc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x36a8>
1007f46e0:     	ldr	x8, [x0]
1007f46e4:     	subs	x8, x8, #0x1
1007f46e8:     	str	x8, [x0]
1007f46ec:     	b.ne	0x1007f46fc <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x36a8>
1007f46f0:     	ldr	x8, [x0, #0x8]
1007f46f4:     	ldr	x8, [x8, #0x30]
1007f46f8:     	blr	x8
1007f46fc:     	ldr	x0, [sp, #0x90]
1007f4700:     	cbz	x0, 0x1007f4720 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x36cc>
1007f4704:     	ldr	x8, [x0]
1007f4708:     	subs	x8, x8, #0x1
1007f470c:     	str	x8, [x0]
1007f4710:     	b.ne	0x1007f4720 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x36cc>
1007f4714:     	ldr	x8, [x0, #0x8]
1007f4718:     	ldr	x8, [x8, #0x30]
1007f471c:     	blr	x8
1007f4720:     	ldp	x21, x24, [sp, #0xb8]
1007f4724:     	mov	x11, x27
1007f4728:     	ldr	x26, [sp, #0xf8]
1007f472c:     	ldr	x0, [sp, #0xd0]
1007f4730:     	ldr	x9, [sp, #0xb0]
1007f4734:     	cbz	x9, 0x1007f2ed0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1e7c>
1007f4738:     	ldr	x8, [x9]
1007f473c:     	subs	x8, x8, #0x1
1007f4740:     	str	x8, [x9]
1007f4744:     	b.ne	0x1007f2ed0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1e7c>
1007f4748:     	ldr	x8, [x9, #0x8]
1007f474c:     	ldr	x8, [x8, #0x30]
1007f4750:     	mov	x0, x9
1007f4754:     	mov	x27, x24
1007f4758:     	mov	x24, x19
1007f475c:     	mov	x19, x11
1007f4760:     	blr	x8
1007f4764:     	mov	x11, x19
1007f4768:     	mov	x19, x24
1007f476c:     	mov	x24, x27
1007f4770:     	ldr	x0, [sp, #0xd0]
1007f4774:     	b	0x1007f2ed0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x1e7c>
1007f4778:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f477c:     	ldr	x2, [x8, #0x308]
1007f4780:     	sub	x1, x29, #0xa0
1007f4784:     	mov	x0, x22
1007f4788:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007f478c:     	mov	w27, #0x31              ; =49
1007f4790:     	b	0x1007f3da4 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2d50>
1007f4794:     	mov	w27, #0x2f              ; =47
1007f4798:     	ldur	x8, [x29, #-0x90]
1007f479c:     	cbnz	x8, 0x1007f3ce0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2c8c>
1007f47a0:     	b	0x1007f3da0 <_impl_backend$services$cli_providers$cli_image_inputs$$$function__3_prepare_reference_images+0x2d4c>

