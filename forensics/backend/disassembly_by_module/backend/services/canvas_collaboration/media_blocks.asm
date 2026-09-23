; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.media_blocks
; NOT original source code.

00000001006ea038 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__>:
1006ea038:     	sub	sp, sp, #0xd0
1006ea03c:     	stp	x28, x27, [sp, #0x70]
1006ea040:     	stp	x26, x25, [sp, #0x80]
1006ea044:     	stp	x24, x23, [sp, #0x90]
1006ea048:     	stp	x22, x21, [sp, #0xa0]
1006ea04c:     	stp	x20, x19, [sp, #0xb0]
1006ea050:     	stp	x29, x30, [sp, #0xc0]
1006ea054:     	add	x29, sp, #0xc0
1006ea058:     	mov	x21, x0
1006ea05c:     	ldp	x20, x19, [x2]
1006ea060:     	stp	xzr, xzr, [sp, #0x50]
1006ea064:     	str	xzr, [sp, #0x60]
1006ea068:     	mov	w1, #0x2                ; =2
1006ea06c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006ea070:     	mov	x22, x0
1006ea074:     	ldr	x8, [x19]
1006ea078:     	add	x8, x8, #0x1
1006ea07c:     	str	x8, [x19]
1006ea080:     	str	x19, [x0, #0x18]
1006ea084:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006ea088:     	add	x27, x27, #0xf78
1006ea08c:     	ldr	x8, [x27, #0x10]
1006ea090:     	ldr	x9, [x8]
1006ea094:     	add	x9, x9, #0x1
1006ea098:     	str	x9, [x8]
1006ea09c:     	str	x8, [x0, #0x20]
1006ea0a0:     	ldr	x8, [x0, #0x8]
1006ea0a4:     	ldr	x8, [x8, #0xd8]
1006ea0a8:     	cbz	x8, 0x1006ea0d8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0xa0>
1006ea0ac:     	mov	x0, x22
1006ea0b0:     	blr	x8
1006ea0b4:     	mov	x23, x0
1006ea0b8:     	ldr	x8, [x22]
1006ea0bc:     	subs	x8, x8, #0x1
1006ea0c0:     	str	x8, [x22]
1006ea0c4:     	b.eq	0x1006ea194 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x15c>
1006ea0c8:     	adrp	x26, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ea0cc:     	ldr	x22, [x26, #0x6b0]
1006ea0d0:     	cbnz	x22, 0x1006ea1b0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x178>
1006ea0d4:     	b	0x1006ea1ec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x1b4>
1006ea0d8:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ea0dc:     	ldr	x24, [x24, #0x288]
1006ea0e0:     	ldr	x8, [x24, #0xa8]
1006ea0e4:     	lsr	x9, x8, #10
1006ea0e8:     	and	x9, x9, #0x10
1006ea0ec:     	and	x8, x8, #0x10
1006ea0f0:     	add	x23, x9, x8
1006ea0f4:     	ldr	x8, [x24, #0x20]
1006ea0f8:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1006ea0fc:     	add	x9, x9, #0x308
1006ea100:     	ldr	x9, [x9]
1006ea104:     	add	x1, x23, x8
1006ea108:     	mov	x0, #0x0                ; =0
1006ea10c:     	blr	x9
1006ea110:     	add	x23, x0, x23
1006ea114:     	stp	xzr, xzr, [x0]
1006ea118:     	mov	x0, x23
1006ea11c:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1006ea120:     	str	x24, [x23, #0x8]
1006ea124:     	ldrb	w8, [x24, #0xa9]
1006ea128:     	tbz	w8, #0x1, 0x1006ea138 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x100>
1006ea12c:     	ldr	x8, [x24]
1006ea130:     	add	x8, x8, #0x1
1006ea134:     	str	x8, [x24]
1006ea138:     	mov	w8, #0x1                ; =1
1006ea13c:     	str	x8, [x23]
1006ea140:     	str	xzr, [x23, #0x10]
1006ea144:     	ldr	x8, [x22]
1006ea148:     	add	x8, x8, #0x1
1006ea14c:     	str	x8, [x22]
1006ea150:     	str	x22, [x23, #0x18]
1006ea154:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ea158:     	ldr	x9, [x9, #0x358]
1006ea15c:     	sub	x10, x23, #0x10
1006ea160:     	ldr	x9, [x9, #0x270]
1006ea164:     	ldr	x9, [x9, #0x10]
1006ea168:     	ldr	x9, [x9, #0x2e8]
1006ea16c:     	ldr	x11, [x9, #0x8]
1006ea170:     	str	x10, [x11]
1006ea174:     	ldur	x12, [x23, #-0x8]
1006ea178:     	and	x12, x12, #0x3
1006ea17c:     	orr	x11, x12, x11
1006ea180:     	stp	x9, x11, [x23, #-0x10]
1006ea184:     	str	x10, [x9, #0x8]
1006ea188:     	subs	x8, x8, #0x1
1006ea18c:     	str	x8, [x22]
1006ea190:     	b.ne	0x1006ea0c8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x90>
1006ea194:     	ldr	x8, [x22, #0x8]
1006ea198:     	ldr	x8, [x8, #0x30]
1006ea19c:     	mov	x0, x22
1006ea1a0:     	blr	x8
1006ea1a4:     	adrp	x26, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ea1a8:     	ldr	x22, [x26, #0x6b0]
1006ea1ac:     	cbz	x22, 0x1006ea1ec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x1b4>
1006ea1b0:     	ldr	x8, [x22]
1006ea1b4:     	cmp	x8, #0x2
1006ea1b8:     	b.lt	0x1006ea1c8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x190>
1006ea1bc:     	sub	x8, x8, #0x1
1006ea1c0:     	str	x8, [x22]
1006ea1c4:     	b	0x1006ea1ec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x1b4>
1006ea1c8:     	ldr	x9, [x22, #0x10]
1006ea1cc:     	cbz	x9, 0x1006ea214 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x1dc>
1006ea1d0:     	subs	x8, x8, #0x1
1006ea1d4:     	str	x8, [x22]
1006ea1d8:     	b.ne	0x1006ea1ec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x1b4>
1006ea1dc:     	ldr	x8, [x22, #0x8]
1006ea1e0:     	ldr	x8, [x8, #0x30]
1006ea1e4:     	mov	x0, x22
1006ea1e8:     	blr	x8
1006ea1ec:     	adrp	x24, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ea1f0:     	add	x24, x24, #0x690
1006ea1f4:     	ldr	x1, [x24]
1006ea1f8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006ea1fc:     	ldr	x2, [x8, #0x9c0]
1006ea200:     	mov	x0, x21
1006ea204:     	mov	w3, #0x10               ; =16
1006ea208:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006ea20c:     	mov	x22, x0
1006ea210:     	str	x0, [x24, #0x20]
1006ea214:     	ldr	x9, [x21, #0x38]
1006ea218:     	add	x10, x22, #0x58
1006ea21c:     	ldr	x8, [x9, #0x8]
1006ea220:     	str	x8, [x22, #0x88]
1006ea224:     	str	x10, [x9, #0x8]
1006ea228:     	cbz	x8, 0x1006ea274 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x23c>
1006ea22c:     	ldrb	w9, [x8, #0x45]
1006ea230:     	cmp	w9, #0x1
1006ea234:     	b.eq	0x1006ea254 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x21c>
1006ea238:     	ldr	x9, [x8, #0x38]
1006ea23c:     	ldr	x10, [x8, #0x20]
1006ea240:     	ldrsw	x11, [x10, #0xa8]
1006ea244:     	add	x10, x10, x11, lsl #1
1006ea248:     	add	x10, x10, #0xb8
1006ea24c:     	cmp	x9, x10
1006ea250:     	b.lo	0x1006ea274 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x23c>
1006ea254:     	ldr	x9, [x22, #0x80]
1006ea258:     	cbz	x9, 0x1006ea274 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x23c>
1006ea25c:     	ldr	x8, [x8, #0x28]
1006ea260:     	str	x8, [x9, #0x10]
1006ea264:     	cbz	x8, 0x1006ea274 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x23c>
1006ea268:     	ldr	x9, [x8]
1006ea26c:     	add	x9, x9, #0x1
1006ea270:     	str	x9, [x8]
1006ea274:     	str	wzr, [x22, #0x40]
1006ea278:     	ldr	x8, [x22]
1006ea27c:     	add	x8, x8, #0x1
1006ea280:     	str	x8, [x22]
1006ea284:     	ldr	x8, [x23, #0x8]
1006ea288:     	ldr	x8, [x8, #0xe0]
1006ea28c:     	mov	x0, x23
1006ea290:     	blr	x8
1006ea294:     	mov	x25, x0
1006ea298:     	cbz	x0, 0x1006ea49c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x464>
1006ea29c:     	ldr	x8, [x23, #0x8]
1006ea2a0:     	ldr	x8, [x8, #0xe0]
1006ea2a4:     	mov	x0, x23
1006ea2a8:     	blr	x8
1006ea2ac:     	cbz	x0, 0x1006ea4b0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x478>
1006ea2b0:     	mov	x24, x0
1006ea2b4:     	add	x1, sp, #0x50
1006ea2b8:     	mov	x0, x21
1006ea2bc:     	mov	x2, x23
1006ea2c0:     	bl	0x1006eac9c <_UNPACK_ITERATOR_CHECK>
1006ea2c4:     	tbz	w0, #0x0, 0x1006ea4c4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x48c>
1006ea2c8:     	ldr	x8, [x23]
1006ea2cc:     	subs	x8, x8, #0x1
1006ea2d0:     	str	x8, [x23]
1006ea2d4:     	b.ne	0x1006ea2e8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x2b0>
1006ea2d8:     	ldr	x8, [x23, #0x8]
1006ea2dc:     	ldr	x8, [x8, #0x30]
1006ea2e0:     	mov	x0, x23
1006ea2e4:     	blr	x8
1006ea2e8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ea2ec:     	ldr	x2, [x8, #0x6e0]
1006ea2f0:     	mov	x0, x21
1006ea2f4:     	mov	x1, x20
1006ea2f8:     	mov	x3, x25
1006ea2fc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006ea300:     	tbz	w0, #0x0, 0x1006ea388 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x350>
1006ea304:     	ldr	x8, [x25]
1006ea308:     	subs	x8, x8, #0x1
1006ea30c:     	str	x8, [x25]
1006ea310:     	b.eq	0x1006ea3b4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x37c>
1006ea314:     	ldr	x2, [x27, #0x260]
1006ea318:     	mov	x0, x21
1006ea31c:     	mov	x1, x20
1006ea320:     	mov	x3, x24
1006ea324:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006ea328:     	tbz	w0, #0x0, 0x1006ea3dc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x3a4>
1006ea32c:     	ldr	x8, [x24]
1006ea330:     	subs	x8, x8, #0x1
1006ea334:     	str	x8, [x24]
1006ea338:     	b.ne	0x1006ea34c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x314>
1006ea33c:     	ldr	x8, [x24, #0x8]
1006ea340:     	ldr	x8, [x8, #0x30]
1006ea344:     	mov	x0, x24
1006ea348:     	blr	x8
1006ea34c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006ea350:     	ldr	x0, [x8, #0x9c8]
1006ea354:     	ldr	x23, [x0, #0x20]
1006ea358:     	ldrb	w8, [x23, #0xa]
1006ea35c:     	cbz	w8, 0x1006ea7a4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x76c>
1006ea360:     	ldr	w8, [x23, #0xc]
1006ea364:     	cbz	w8, 0x1006ea408 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x3d0>
1006ea368:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006ea36c:     	ldr	w10, [x9, #0x818]
1006ea370:     	cmp	w8, w10
1006ea374:     	b.ne	0x1006ea42c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x3f4>
1006ea378:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ea37c:     	ldr	x0, [x8, #0x6b8]
1006ea380:     	tbz	x0, #0x3f, 0x1006ea450 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x418>
1006ea384:     	b	0x1006ea7b8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x780>
1006ea388:     	ldr	q0, [x21, #0x60]
1006ea38c:     	str	q0, [sp, #0x50]
1006ea390:     	ldr	x8, [x21, #0x70]
1006ea394:     	stp	xzr, xzr, [x21, #0x68]
1006ea398:     	str	xzr, [x21, #0x60]
1006ea39c:     	str	x8, [sp, #0x20]
1006ea3a0:     	ldr	q0, [sp, #0x50]
1006ea3a4:     	str	q0, [sp, #0x10]
1006ea3a8:     	stp	xzr, xzr, [sp, #0x58]
1006ea3ac:     	str	xzr, [sp, #0x50]
1006ea3b0:     	b	0x1006ea518 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x4e0>
1006ea3b4:     	ldr	x8, [x25, #0x8]
1006ea3b8:     	ldr	x8, [x8, #0x30]
1006ea3bc:     	mov	x0, x25
1006ea3c0:     	blr	x8
1006ea3c4:     	ldr	x2, [x27, #0x260]
1006ea3c8:     	mov	x0, x21
1006ea3cc:     	mov	x1, x20
1006ea3d0:     	mov	x3, x24
1006ea3d4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006ea3d8:     	tbnz	w0, #0x0, 0x1006ea32c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x2f4>
1006ea3dc:     	ldr	q0, [x21, #0x60]
1006ea3e0:     	str	q0, [sp, #0x50]
1006ea3e4:     	ldr	x8, [x21, #0x70]
1006ea3e8:     	stp	xzr, xzr, [x21, #0x68]
1006ea3ec:     	str	xzr, [x21, #0x60]
1006ea3f0:     	str	x8, [sp, #0x20]
1006ea3f4:     	ldr	q0, [sp, #0x50]
1006ea3f8:     	str	q0, [sp, #0x10]
1006ea3fc:     	stp	xzr, xzr, [sp, #0x58]
1006ea400:     	str	xzr, [sp, #0x50]
1006ea404:     	b	0x1006ea53c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x504>
1006ea408:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006ea40c:     	ldr	w8, [x9, #0x81c]
1006ea410:     	add	w10, w8, #0x1
1006ea414:     	str	w10, [x9, #0x81c]
1006ea418:     	str	w8, [x23, #0xc]
1006ea41c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006ea420:     	ldr	w10, [x9, #0x818]
1006ea424:     	cmp	w8, w10
1006ea428:     	b.eq	0x1006ea378 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x340>
1006ea42c:     	str	w8, [x9, #0x818]
1006ea430:     	adrp	x24, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ea434:     	add	x24, x24, #0x6b8
1006ea438:     	ldr	x1, [x24, #0x30]
1006ea43c:     	ldr	x2, [x1, #0x18]
1006ea440:     	mov	x0, x23
1006ea444:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006ea448:     	str	x0, [x24]
1006ea44c:     	tbnz	x0, #0x3f, 0x1006ea7b8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x780>
1006ea450:     	ldrb	w8, [x23, #0x9]
1006ea454:     	mov	w9, #0x1                ; =1
1006ea458:     	lsl	x8, x9, x8
1006ea45c:     	add	x8, x23, x8
1006ea460:     	add	x24, x8, #0x20
1006ea464:     	add	x8, x24, x0, lsl #4
1006ea468:     	ldr	x1, [x8, #0x8]
1006ea46c:     	cbnz	x1, 0x1006ea7d8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x7a0>
1006ea470:     	adrp	x25, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ea474:     	add	x25, x25, #0x6b8
1006ea478:     	ldr	x1, [x25, #0x30]
1006ea47c:     	ldr	x2, [x1, #0x18]
1006ea480:     	mov	x0, x23
1006ea484:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1006ea488:     	str	x0, [x25]
1006ea48c:     	tbnz	x0, #0x3f, 0x1006ea7b8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x780>
1006ea490:     	add	x8, x24, x0, lsl #4
1006ea494:     	ldr	x1, [x8, #0x8]
1006ea498:     	b	0x1006ea7b4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x77c>
1006ea49c:     	add	x1, sp, #0x50
1006ea4a0:     	add	x2, sp, #0x30
1006ea4a4:     	mov	x0, x21
1006ea4a8:     	bl	0x102497ae0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__.cold.2>
1006ea4ac:     	b	0x1006ea4c0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x488>
1006ea4b0:     	add	x1, sp, #0x50
1006ea4b4:     	add	x2, sp, #0x30
1006ea4b8:     	mov	x0, x21
1006ea4bc:     	bl	0x102497a60 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__.cold.1>
1006ea4c0:     	ldr	x24, [sp, #0x30]
1006ea4c4:     	ldr	q0, [sp, #0x50]
1006ea4c8:     	str	q0, [sp, #0x30]
1006ea4cc:     	ldr	x8, [sp, #0x60]
1006ea4d0:     	str	x8, [sp, #0x40]
1006ea4d4:     	stp	xzr, xzr, [sp, #0x58]
1006ea4d8:     	str	xzr, [sp, #0x50]
1006ea4dc:     	ldr	x8, [x23]
1006ea4e0:     	subs	x8, x8, #0x1
1006ea4e4:     	str	x8, [x23]
1006ea4e8:     	b.ne	0x1006ea4fc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x4c4>
1006ea4ec:     	ldr	x8, [x23, #0x8]
1006ea4f0:     	ldr	x8, [x8, #0x30]
1006ea4f4:     	mov	x0, x23
1006ea4f8:     	blr	x8
1006ea4fc:     	ldr	q0, [sp, #0x30]
1006ea500:     	str	q0, [sp, #0x10]
1006ea504:     	ldr	x8, [sp, #0x40]
1006ea508:     	str	x8, [sp, #0x20]
1006ea50c:     	stp	xzr, xzr, [sp, #0x58]
1006ea510:     	str	xzr, [sp, #0x50]
1006ea514:     	cbz	x25, 0x1006ea538 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x500>
1006ea518:     	ldr	x8, [x25]
1006ea51c:     	subs	x8, x8, #0x1
1006ea520:     	str	x8, [x25]
1006ea524:     	b.ne	0x1006ea538 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x500>
1006ea528:     	ldr	x8, [x25, #0x8]
1006ea52c:     	ldr	x8, [x8, #0x30]
1006ea530:     	mov	x0, x25
1006ea534:     	blr	x8
1006ea538:     	cbz	x24, 0x1006ea55c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x524>
1006ea53c:     	ldr	x8, [x24]
1006ea540:     	subs	x8, x8, #0x1
1006ea544:     	str	x8, [x24]
1006ea548:     	b.ne	0x1006ea55c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x524>
1006ea54c:     	ldr	x8, [x24, #0x8]
1006ea550:     	ldr	x8, [x8, #0x30]
1006ea554:     	mov	x0, x24
1006ea558:     	blr	x8
1006ea55c:     	mov	w1, #0x8                ; =8
1006ea560:     	add	x8, sp, #0x10
1006ea564:     	ldr	q0, [x8]
1006ea568:     	str	q0, [sp, #0x50]
1006ea56c:     	ldr	x23, [x8, #0x10]
1006ea570:     	str	x23, [sp, #0x60]
1006ea574:     	cbz	x23, 0x1006ea5a8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x570>
1006ea578:     	ldr	x8, [x23, #0x18]
1006ea57c:     	cmp	x8, x22
1006ea580:     	b.eq	0x1006ea5e4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x5ac>
1006ea584:     	mov	x0, x22
1006ea588:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ea58c:     	str	x23, [x0, #0x10]
1006ea590:     	ldr	x8, [x23]
1006ea594:     	add	x8, x8, #0x1
1006ea598:     	str	x8, [x23]
1006ea59c:     	ldr	x8, [sp, #0x60]
1006ea5a0:     	cbnz	x8, 0x1006ea5b8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x580>
1006ea5a4:     	b	0x1006ea5e0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x5a8>
1006ea5a8:     	mov	x0, x22
1006ea5ac:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ea5b0:     	ldr	x8, [sp, #0x60]
1006ea5b4:     	cbz	x8, 0x1006ea5e0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x5a8>
1006ea5b8:     	ldr	x9, [x8]
1006ea5bc:     	subs	x9, x9, #0x1
1006ea5c0:     	str	x9, [x8]
1006ea5c4:     	b.ne	0x1006ea5e0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x5a8>
1006ea5c8:     	ldr	x9, [x8, #0x8]
1006ea5cc:     	ldr	x9, [x9, #0x30]
1006ea5d0:     	mov	x23, x0
1006ea5d4:     	mov	x0, x8
1006ea5d8:     	blr	x9
1006ea5dc:     	mov	x0, x23
1006ea5e0:     	str	x0, [sp, #0x60]
1006ea5e4:     	stp	x20, x19, [sp]
1006ea5e8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006ea5ec:     	add	x1, x1, #0x9e6
1006ea5f0:     	mov	x0, x22
1006ea5f4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006ea5f8:     	ldr	x0, [x26, #0x6b0]
1006ea5fc:     	cmp	x22, x0
1006ea600:     	b.ne	0x1006ea624 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x5ec>
1006ea604:     	ldr	x8, [x0]
1006ea608:     	subs	x8, x8, #0x1
1006ea60c:     	str	x8, [x0]
1006ea610:     	b.ne	0x1006ea620 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x5e8>
1006ea614:     	ldr	x8, [x0, #0x8]
1006ea618:     	ldr	x8, [x8, #0x30]
1006ea61c:     	blr	x8
1006ea620:     	str	xzr, [x26, #0x6b0]
1006ea624:     	ldr	x8, [x21, #0x38]
1006ea628:     	ldr	x9, [x8, #0x8]
1006ea62c:     	ldp	x22, x9, [x9, #0x28]
1006ea630:     	str	x9, [x8, #0x8]
1006ea634:     	mov	w8, #-0x1               ; =-1
1006ea638:     	str	w8, [x22, #0x40]
1006ea63c:     	ldr	x0, [x22, #0x10]
1006ea640:     	cbz	x0, 0x1006ea658 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x620>
1006ea644:     	str	xzr, [x22, #0x10]
1006ea648:     	ldr	x8, [x0]
1006ea64c:     	subs	x8, x8, #0x1
1006ea650:     	str	x8, [x0]
1006ea654:     	b.eq	0x1006ea730 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x6f8>
1006ea658:     	ldr	x8, [x22]
1006ea65c:     	subs	x8, x8, #0x1
1006ea660:     	str	x8, [x22]
1006ea664:     	b.eq	0x1006ea74c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x714>
1006ea668:     	str	xzr, [x22, #0x88]
1006ea66c:     	ldr	x8, [x20]
1006ea670:     	subs	x8, x8, #0x1
1006ea674:     	str	x8, [x20]
1006ea678:     	b.eq	0x1006ea770 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x738>
1006ea67c:     	ldr	x8, [x19]
1006ea680:     	subs	x8, x8, #0x1
1006ea684:     	str	x8, [x19]
1006ea688:     	b.eq	0x1006ea790 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x758>
1006ea68c:     	ldr	x8, [sp, #0x60]
1006ea690:     	ldp	x0, x20, [x21, #0x60]
1006ea694:     	ldr	x19, [x21, #0x70]
1006ea698:     	ldr	q0, [sp, #0x50]
1006ea69c:     	str	q0, [x21, #0x60]
1006ea6a0:     	str	x8, [x21, #0x70]
1006ea6a4:     	cbz	x0, 0x1006ea6c4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x68c>
1006ea6a8:     	ldr	x8, [x0]
1006ea6ac:     	subs	x8, x8, #0x1
1006ea6b0:     	str	x8, [x0]
1006ea6b4:     	b.ne	0x1006ea6c4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x68c>
1006ea6b8:     	ldr	x8, [x0, #0x8]
1006ea6bc:     	ldr	x8, [x8, #0x30]
1006ea6c0:     	blr	x8
1006ea6c4:     	cbz	x20, 0x1006ea6e8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x6b0>
1006ea6c8:     	ldr	x8, [x20]
1006ea6cc:     	subs	x8, x8, #0x1
1006ea6d0:     	str	x8, [x20]
1006ea6d4:     	b.ne	0x1006ea6e8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x6b0>
1006ea6d8:     	ldr	x8, [x20, #0x8]
1006ea6dc:     	ldr	x8, [x8, #0x30]
1006ea6e0:     	mov	x0, x20
1006ea6e4:     	blr	x8
1006ea6e8:     	cbz	x19, 0x1006ea70c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x6d4>
1006ea6ec:     	ldr	x8, [x19]
1006ea6f0:     	subs	x8, x8, #0x1
1006ea6f4:     	str	x8, [x19]
1006ea6f8:     	b.ne	0x1006ea70c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x6d4>
1006ea6fc:     	ldr	x8, [x19, #0x8]
1006ea700:     	ldr	x8, [x8, #0x30]
1006ea704:     	mov	x0, x19
1006ea708:     	blr	x8
1006ea70c:     	mov	x0, #0x0                ; =0
1006ea710:     	ldp	x29, x30, [sp, #0xc0]
1006ea714:     	ldp	x20, x19, [sp, #0xb0]
1006ea718:     	ldp	x22, x21, [sp, #0xa0]
1006ea71c:     	ldp	x24, x23, [sp, #0x90]
1006ea720:     	ldp	x26, x25, [sp, #0x80]
1006ea724:     	ldp	x28, x27, [sp, #0x70]
1006ea728:     	add	sp, sp, #0xd0
1006ea72c:     	ret
1006ea730:     	ldr	x8, [x0, #0x8]
1006ea734:     	ldr	x8, [x8, #0x30]
1006ea738:     	blr	x8
1006ea73c:     	ldr	x8, [x22]
1006ea740:     	subs	x8, x8, #0x1
1006ea744:     	str	x8, [x22]
1006ea748:     	b.ne	0x1006ea668 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x630>
1006ea74c:     	ldr	x8, [x22, #0x8]
1006ea750:     	ldr	x8, [x8, #0x30]
1006ea754:     	mov	x0, x22
1006ea758:     	blr	x8
1006ea75c:     	str	xzr, [x22, #0x88]
1006ea760:     	ldr	x8, [x20]
1006ea764:     	subs	x8, x8, #0x1
1006ea768:     	str	x8, [x20]
1006ea76c:     	b.ne	0x1006ea67c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x644>
1006ea770:     	ldr	x8, [x20, #0x8]
1006ea774:     	ldr	x8, [x8, #0x30]
1006ea778:     	mov	x0, x20
1006ea77c:     	blr	x8
1006ea780:     	ldr	x8, [x19]
1006ea784:     	subs	x8, x8, #0x1
1006ea788:     	str	x8, [x19]
1006ea78c:     	b.ne	0x1006ea68c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x654>
1006ea790:     	ldr	x8, [x19, #0x8]
1006ea794:     	ldr	x8, [x8, #0x30]
1006ea798:     	mov	x0, x19
1006ea79c:     	blr	x8
1006ea7a0:     	b	0x1006ea68c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x654>
1006ea7a4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ea7a8:     	ldr	x1, [x8, #0x6e8]
1006ea7ac:     	bl	0x1006e9dec <_GET_STRING_DICT_VALUE>
1006ea7b0:     	mov	x1, x0
1006ea7b4:     	cbnz	x1, 0x1006ea7d8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x7a0>
1006ea7b8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006ea7bc:     	add	x8, x8, #0x390
1006ea7c0:     	ldr	x0, [x8]
1006ea7c4:     	adrp	x23, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ea7c8:     	ldr	x1, [x23, #0x6e8]
1006ea7cc:     	bl	0x1006e9dec <_GET_STRING_DICT_VALUE>
1006ea7d0:     	mov	x1, x0
1006ea7d4:     	cbz	x0, 0x1006eab14 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0xadc>
1006ea7d8:     	mov	w8, #0x9                ; =9
1006ea7dc:     	str	w8, [x22, #0x28]
1006ea7e0:     	mov	x0, x21
1006ea7e4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006ea7e8:     	cbz	x0, 0x1006ea998 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x960>
1006ea7ec:     	mov	x24, x0
1006ea7f0:     	mov	x0, x21
1006ea7f4:     	mov	w1, #0x2                ; =2
1006ea7f8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006ea7fc:     	mov	x23, x0
1006ea800:     	str	x24, [x0, #0x18]
1006ea804:     	bl	0x1006eae28 <_module_var_accessor_backend$services$canvas_collaboration$media_blocks$threading>
1006ea808:     	cbz	x0, 0x1006eab28 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0xaf0>
1006ea80c:     	mov	x1, x0
1006ea810:     	mov	w8, #0x9                ; =9
1006ea814:     	str	w8, [x22, #0x28]
1006ea818:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ea81c:     	ldr	x2, [x8, #0x6f8]
1006ea820:     	mov	x0, x21
1006ea824:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006ea828:     	cbz	x0, 0x1006ea9b8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x980>
1006ea82c:     	str	x0, [x23, #0x20]
1006ea830:     	mov	x0, x23
1006ea834:     	bl	0x1006eab50 <_MAKE_ITERATOR_INFALLIBLE>
1006ea838:     	mov	x25, x0
1006ea83c:     	ldr	x8, [x23]
1006ea840:     	subs	x8, x8, #0x1
1006ea844:     	str	x8, [x23]
1006ea848:     	b.ne	0x1006ea85c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x824>
1006ea84c:     	ldr	x8, [x23, #0x8]
1006ea850:     	ldr	x8, [x8, #0x30]
1006ea854:     	mov	x0, x23
1006ea858:     	blr	x8
1006ea85c:     	add	x1, sp, #0x50
1006ea860:     	mov	x0, x21
1006ea864:     	mov	x2, x25
1006ea868:     	mov	w3, #0x0                ; =0
1006ea86c:     	bl	0x1006eac34 <_UNPACK_NEXT>
1006ea870:     	mov	x24, x0
1006ea874:     	cbz	x0, 0x1006eaa40 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0xa08>
1006ea878:     	add	x1, sp, #0x50
1006ea87c:     	mov	x0, x21
1006ea880:     	mov	x2, x25
1006ea884:     	mov	w3, #0x1                ; =1
1006ea888:     	bl	0x1006eac34 <_UNPACK_NEXT>
1006ea88c:     	mov	x23, x0
1006ea890:     	cbz	x0, 0x1006eaa44 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0xa0c>
1006ea894:     	add	x1, sp, #0x50
1006ea898:     	mov	x0, x21
1006ea89c:     	mov	x2, x25
1006ea8a0:     	bl	0x1006eac9c <_UNPACK_ITERATOR_CHECK>
1006ea8a4:     	tbz	w0, #0x0, 0x1006eaa44 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0xa0c>
1006ea8a8:     	ldr	x8, [x25]
1006ea8ac:     	subs	x8, x8, #0x1
1006ea8b0:     	str	x8, [x25]
1006ea8b4:     	b.ne	0x1006ea8c8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x890>
1006ea8b8:     	ldr	x8, [x25, #0x8]
1006ea8bc:     	ldr	x8, [x8, #0x30]
1006ea8c0:     	mov	x0, x25
1006ea8c4:     	blr	x8
1006ea8c8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ea8cc:     	ldr	x2, [x8, #0x700]
1006ea8d0:     	mov	x0, x21
1006ea8d4:     	mov	x1, x20
1006ea8d8:     	mov	x3, x24
1006ea8dc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006ea8e0:     	tbz	w0, #0x0, 0x1006eaabc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0xa84>
1006ea8e4:     	ldr	x8, [x24]
1006ea8e8:     	subs	x8, x8, #0x1
1006ea8ec:     	str	x8, [x24]
1006ea8f0:     	b.ne	0x1006ea904 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x8cc>
1006ea8f4:     	ldr	x8, [x24, #0x8]
1006ea8f8:     	ldr	x8, [x8, #0x30]
1006ea8fc:     	mov	x0, x24
1006ea900:     	blr	x8
1006ea904:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ea908:     	ldr	x2, [x8, #0x708]
1006ea90c:     	mov	x0, x21
1006ea910:     	mov	x1, x20
1006ea914:     	mov	x3, x23
1006ea918:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006ea91c:     	tbz	w0, #0x0, 0x1006ea99c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x964>
1006ea920:     	ldr	x0, [x21, #0x38]
1006ea924:     	bl	0x1006e9fa0 <_popFrameStack>
1006ea928:     	ldr	x8, [x23]
1006ea92c:     	subs	x8, x8, #0x1
1006ea930:     	str	x8, [x23]
1006ea934:     	b.ne	0x1006ea948 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x910>
1006ea938:     	ldr	x8, [x23, #0x8]
1006ea93c:     	ldr	x8, [x8, #0x30]
1006ea940:     	mov	x0, x23
1006ea944:     	blr	x8
1006ea948:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ea94c:     	ldr	x8, [x8, #0x388]
1006ea950:     	ldr	x9, [x8]
1006ea954:     	add	x9, x9, #0x1
1006ea958:     	str	x9, [x8]
1006ea95c:     	ldr	x8, [x20]
1006ea960:     	subs	x8, x8, #0x1
1006ea964:     	str	x8, [x20]
1006ea968:     	b.ne	0x1006ea97c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x944>
1006ea96c:     	ldr	x8, [x20, #0x8]
1006ea970:     	ldr	x8, [x8, #0x30]
1006ea974:     	mov	x0, x20
1006ea978:     	blr	x8
1006ea97c:     	ldr	x8, [x19]
1006ea980:     	subs	x8, x8, #0x1
1006ea984:     	str	x8, [x19]
1006ea988:     	b.eq	0x1006eaaf8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0xac0>
1006ea98c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ea990:     	ldr	x0, [x0, #0x388]
1006ea994:     	b	0x1006ea710 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x6d8>
1006ea998:     	mov	x23, #0x0               ; =0
1006ea99c:     	ldr	q0, [x21, #0x60]
1006ea9a0:     	str	q0, [sp, #0x50]
1006ea9a4:     	ldr	x8, [x21, #0x70]
1006ea9a8:     	str	x8, [sp, #0x60]
1006ea9ac:     	stp	xzr, xzr, [x21, #0x68]
1006ea9b0:     	str	xzr, [x21, #0x60]
1006ea9b4:     	b	0x1006ea9f4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x9bc>
1006ea9b8:     	ldr	q0, [x21, #0x60]
1006ea9bc:     	str	q0, [sp, #0x50]
1006ea9c0:     	ldr	x8, [x21, #0x70]
1006ea9c4:     	str	x8, [sp, #0x60]
1006ea9c8:     	stp	xzr, xzr, [x21, #0x68]
1006ea9cc:     	str	xzr, [x21, #0x60]
1006ea9d0:     	ldr	x8, [x23]
1006ea9d4:     	subs	x8, x8, #0x1
1006ea9d8:     	str	x8, [x23]
1006ea9dc:     	b.ne	0x1006ea9f0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x9b8>
1006ea9e0:     	ldr	x8, [x23, #0x8]
1006ea9e4:     	ldr	x8, [x8, #0x30]
1006ea9e8:     	mov	x0, x23
1006ea9ec:     	blr	x8
1006ea9f0:     	mov	x23, #0x0               ; =0
1006ea9f4:     	ldr	q0, [sp, #0x50]
1006ea9f8:     	str	q0, [sp, #0x10]
1006ea9fc:     	ldr	x8, [sp, #0x60]
1006eaa00:     	str	x8, [sp, #0x20]
1006eaa04:     	stp	xzr, xzr, [sp, #0x58]
1006eaa08:     	str	xzr, [sp, #0x50]
1006eaa0c:     	cbz	x23, 0x1006eaa20 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x9e8>
1006eaa10:     	ldr	x8, [x23]
1006eaa14:     	subs	x8, x8, #0x1
1006eaa18:     	str	x8, [x23]
1006eaa1c:     	b.eq	0x1006eaa28 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x9f0>
1006eaa20:     	mov	w1, #0x9                ; =9
1006eaa24:     	b	0x1006ea560 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x528>
1006eaa28:     	ldr	x8, [x23, #0x8]
1006eaa2c:     	ldr	x8, [x8, #0x30]
1006eaa30:     	mov	x0, x23
1006eaa34:     	blr	x8
1006eaa38:     	mov	w1, #0x9                ; =9
1006eaa3c:     	b	0x1006ea560 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x528>
1006eaa40:     	mov	x23, #0x0               ; =0
1006eaa44:     	ldr	q0, [sp, #0x50]
1006eaa48:     	str	q0, [sp, #0x30]
1006eaa4c:     	ldr	x8, [sp, #0x60]
1006eaa50:     	str	x8, [sp, #0x40]
1006eaa54:     	stp	xzr, xzr, [sp, #0x58]
1006eaa58:     	str	xzr, [sp, #0x50]
1006eaa5c:     	ldr	x8, [x25]
1006eaa60:     	subs	x8, x8, #0x1
1006eaa64:     	str	x8, [x25]
1006eaa68:     	b.ne	0x1006eaa7c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0xa44>
1006eaa6c:     	ldr	x8, [x25, #0x8]
1006eaa70:     	ldr	x8, [x8, #0x30]
1006eaa74:     	mov	x0, x25
1006eaa78:     	blr	x8
1006eaa7c:     	ldr	q0, [sp, #0x30]
1006eaa80:     	str	q0, [sp, #0x10]
1006eaa84:     	ldr	x8, [sp, #0x40]
1006eaa88:     	str	x8, [sp, #0x20]
1006eaa8c:     	stp	xzr, xzr, [sp, #0x58]
1006eaa90:     	str	xzr, [sp, #0x50]
1006eaa94:     	cbz	x24, 0x1006eaa0c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x9d4>
1006eaa98:     	ldr	x8, [x24]
1006eaa9c:     	subs	x8, x8, #0x1
1006eaaa0:     	str	x8, [x24]
1006eaaa4:     	b.ne	0x1006eaa0c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x9d4>
1006eaaa8:     	ldr	x8, [x24, #0x8]
1006eaaac:     	ldr	x8, [x8, #0x30]
1006eaab0:     	mov	x0, x24
1006eaab4:     	blr	x8
1006eaab8:     	b	0x1006eaa0c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x9d4>
1006eaabc:     	ldr	q0, [x21, #0x60]
1006eaac0:     	str	q0, [sp, #0x50]
1006eaac4:     	ldr	x8, [x21, #0x70]
1006eaac8:     	stp	xzr, xzr, [x21, #0x68]
1006eaacc:     	str	xzr, [x21, #0x60]
1006eaad0:     	str	x8, [sp, #0x20]
1006eaad4:     	ldr	q0, [sp, #0x50]
1006eaad8:     	str	q0, [sp, #0x10]
1006eaadc:     	stp	xzr, xzr, [sp, #0x58]
1006eaae0:     	str	xzr, [sp, #0x50]
1006eaae4:     	ldr	x8, [x24]
1006eaae8:     	subs	x8, x8, #0x1
1006eaaec:     	str	x8, [x24]
1006eaaf0:     	b.ne	0x1006eaa0c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x9d4>
1006eaaf4:     	b	0x1006eaaa8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0xa70>
1006eaaf8:     	ldr	x8, [x19, #0x8]
1006eaafc:     	ldr	x8, [x8, #0x30]
1006eab00:     	mov	x0, x19
1006eab04:     	blr	x8
1006eab08:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006eab0c:     	ldr	x0, [x0, #0x388]
1006eab10:     	b	0x1006ea710 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x6d8>
1006eab14:     	ldr	x2, [x23, #0x6e8]
1006eab18:     	add	x1, sp, #0x50
1006eab1c:     	mov	x0, x21
1006eab20:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006eab24:     	b	0x1006ea9f0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x9b8>
1006eab28:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006eab2c:     	ldr	x2, [x8, #0x6f0]
1006eab30:     	add	x1, sp, #0x50
1006eab34:     	mov	x0, x21
1006eab38:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006eab3c:     	ldr	x8, [x23]
1006eab40:     	subs	x8, x8, #0x1
1006eab44:     	str	x8, [x23]
1006eab48:     	b.ne	0x1006ea9f0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x9b8>
1006eab4c:     	b	0x1006ea9e0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__1___init__+0x9a8>

00000001006eb030 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get>:
1006eb030:     	sub	sp, sp, #0x160
1006eb034:     	stp	x28, x27, [sp, #0x100]
1006eb038:     	stp	x26, x25, [sp, #0x110]
1006eb03c:     	stp	x24, x23, [sp, #0x120]
1006eb040:     	stp	x22, x21, [sp, #0x130]
1006eb044:     	stp	x20, x19, [sp, #0x140]
1006eb048:     	stp	x29, x30, [sp, #0x150]
1006eb04c:     	add	x29, sp, #0x150
1006eb050:     	mov	x21, x0
1006eb054:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006eb058:     	ldr	x8, [x8, #0x10]
1006eb05c:     	ldr	x8, [x8]
1006eb060:     	stur	x8, [x29, #-0x60]
1006eb064:     	ldp	x20, x19, [x2]
1006eb068:     	stp	xzr, xzr, [x29, #-0xa0]
1006eb06c:     	stur	xzr, [x29, #-0x90]
1006eb070:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006eb074:     	ldr	x22, [x28, #0x6c8]
1006eb078:     	cbz	x22, 0x1006eb0b8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x88>
1006eb07c:     	ldr	x8, [x22]
1006eb080:     	cmp	x8, #0x2
1006eb084:     	b.lt	0x1006eb094 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x64>
1006eb088:     	sub	x8, x8, #0x1
1006eb08c:     	str	x8, [x22]
1006eb090:     	b	0x1006eb0b8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x88>
1006eb094:     	ldr	x9, [x22, #0x10]
1006eb098:     	cbz	x9, 0x1006eb0e0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xb0>
1006eb09c:     	subs	x8, x8, #0x1
1006eb0a0:     	str	x8, [x22]
1006eb0a4:     	b.ne	0x1006eb0b8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x88>
1006eb0a8:     	ldr	x8, [x22, #0x8]
1006eb0ac:     	ldr	x8, [x8, #0x30]
1006eb0b0:     	mov	x0, x22
1006eb0b4:     	blr	x8
1006eb0b8:     	adrp	x23, 0x1025fe000 <__MergedGlobals.106+0x340>
1006eb0bc:     	add	x23, x23, #0x6a0
1006eb0c0:     	ldr	x1, [x23]
1006eb0c4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006eb0c8:     	ldr	x2, [x8, #0x9c0]
1006eb0cc:     	mov	x0, x21
1006eb0d0:     	mov	w3, #0x18               ; =24
1006eb0d4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006eb0d8:     	mov	x22, x0
1006eb0dc:     	str	x0, [x23, #0x28]
1006eb0e0:     	ldr	x9, [x21, #0x38]
1006eb0e4:     	add	x10, x22, #0x58
1006eb0e8:     	ldr	x8, [x9, #0x8]
1006eb0ec:     	str	x8, [x22, #0x88]
1006eb0f0:     	str	x10, [x9, #0x8]
1006eb0f4:     	cbz	x8, 0x1006eb140 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x110>
1006eb0f8:     	ldrb	w9, [x8, #0x45]
1006eb0fc:     	cmp	w9, #0x1
1006eb100:     	b.eq	0x1006eb120 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xf0>
1006eb104:     	ldr	x9, [x8, #0x38]
1006eb108:     	ldr	x10, [x8, #0x20]
1006eb10c:     	ldrsw	x11, [x10, #0xa8]
1006eb110:     	add	x10, x10, x11, lsl #1
1006eb114:     	add	x10, x10, #0xb8
1006eb118:     	cmp	x9, x10
1006eb11c:     	b.lo	0x1006eb140 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x110>
1006eb120:     	ldr	x9, [x22, #0x80]
1006eb124:     	cbz	x9, 0x1006eb140 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x110>
1006eb128:     	ldr	x8, [x8, #0x28]
1006eb12c:     	str	x8, [x9, #0x10]
1006eb130:     	cbz	x8, 0x1006eb140 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x110>
1006eb134:     	ldr	x9, [x8]
1006eb138:     	add	x9, x9, #0x1
1006eb13c:     	str	x9, [x8]
1006eb140:     	str	wzr, [x22, #0x40]
1006eb144:     	ldr	x8, [x22]
1006eb148:     	add	x8, x8, #0x1
1006eb14c:     	str	x8, [x22]
1006eb150:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006eb154:     	ldr	x2, [x8, #0x708]
1006eb158:     	mov	x0, x21
1006eb15c:     	mov	x1, x20
1006eb160:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006eb164:     	cbz	x0, 0x1006eb384 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x354>
1006eb168:     	mov	x26, x0
1006eb16c:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006eb170:     	add	x24, x24, #0xf78
1006eb174:     	ldr	x2, [x24, #0xb0]
1006eb178:     	mov	x0, x21
1006eb17c:     	mov	x1, x26
1006eb180:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006eb184:     	mov	x23, x0
1006eb188:     	cbz	x0, 0x1006eb3dc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x3ac>
1006eb18c:     	mov	w8, #0xc                ; =12
1006eb190:     	str	w8, [x22, #0x28]
1006eb194:     	mov	x0, x21
1006eb198:     	mov	x1, x23
1006eb19c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006eb1a0:     	mov	x25, x0
1006eb1a4:     	ldr	x8, [x23]
1006eb1a8:     	subs	x8, x8, #0x1
1006eb1ac:     	str	x8, [x23]
1006eb1b0:     	b.eq	0x1006eb3e4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x3b4>
1006eb1b4:     	cbz	x25, 0x1006eb3f8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x3c8>
1006eb1b8:     	ldr	x2, [x24, #0xb8]
1006eb1bc:     	mov	x0, x21
1006eb1c0:     	mov	x1, x26
1006eb1c4:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006eb1c8:     	mov	x23, x0
1006eb1cc:     	cbz	x0, 0x1006eb3fc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x3cc>
1006eb1d0:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006eb1d4:     	ldr	x2, [x28, #0x700]
1006eb1d8:     	mov	x0, x21
1006eb1dc:     	mov	x1, x20
1006eb1e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006eb1e4:     	cbz	x0, 0x1006eb74c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x71c>
1006eb1e8:     	mov	x27, x0
1006eb1ec:     	ldr	x2, [x24, #0x160]
1006eb1f0:     	mov	x0, x21
1006eb1f4:     	mov	x1, x27
1006eb1f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006eb1fc:     	mov	x24, x0
1006eb200:     	ldr	x8, [x27]
1006eb204:     	subs	x8, x8, #0x1
1006eb208:     	str	x8, [x27]
1006eb20c:     	b.ne	0x1006eb220 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x1f0>
1006eb210:     	ldr	x8, [x27, #0x8]
1006eb214:     	ldr	x8, [x8, #0x30]
1006eb218:     	mov	x0, x27
1006eb21c:     	blr	x8
1006eb220:     	cbz	x24, 0x1006eb750 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x720>
1006eb224:     	mov	w8, #0xd                ; =13
1006eb228:     	str	w8, [x22, #0x28]
1006eb22c:     	mov	x0, x21
1006eb230:     	mov	x1, x24
1006eb234:     	mov	x2, x19
1006eb238:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006eb23c:     	ldr	x8, [x24]
1006eb240:     	subs	x8, x8, #0x1
1006eb244:     	str	x8, [x24]
1006eb248:     	b.ne	0x1006eb264 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x234>
1006eb24c:     	ldr	x8, [x24, #0x8]
1006eb250:     	ldr	x8, [x8, #0x30]
1006eb254:     	mov	x27, x0
1006eb258:     	mov	x0, x24
1006eb25c:     	blr	x8
1006eb260:     	mov	x0, x27
1006eb264:     	cbz	x0, 0x1006eb74c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x71c>
1006eb268:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006eb26c:     	ldr	x8, [x8, #0x388]
1006eb270:     	cmp	x0, x8
1006eb274:     	b.eq	0x1006eb304 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x2d4>
1006eb278:     	str	x0, [sp, #0x28]
1006eb27c:     	ldr	x2, [x28, #0x700]
1006eb280:     	mov	x0, x21
1006eb284:     	mov	x1, x20
1006eb288:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006eb28c:     	cbz	x0, 0x1006eba74 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xa44>
1006eb290:     	mov	x27, x0
1006eb294:     	mov	w8, #0xf                ; =15
1006eb298:     	str	w8, [x22, #0x28]
1006eb29c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006eb2a0:     	ldr	x2, [x8, #0x710]
1006eb2a4:     	mov	x0, x21
1006eb2a8:     	mov	x1, x27
1006eb2ac:     	mov	x3, x19
1006eb2b0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006eb2b4:     	mov	x24, x0
1006eb2b8:     	ldr	x8, [x27]
1006eb2bc:     	subs	x8, x8, #0x1
1006eb2c0:     	str	x8, [x27]
1006eb2c4:     	b.ne	0x1006eb2d8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x2a8>
1006eb2c8:     	ldr	x8, [x27, #0x8]
1006eb2cc:     	ldr	x8, [x8, #0x30]
1006eb2d0:     	mov	x0, x27
1006eb2d4:     	blr	x8
1006eb2d8:     	ldr	x0, [sp, #0x28]
1006eb2dc:     	cbz	x24, 0x1006ebb6c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xb3c>
1006eb2e0:     	ldr	x8, [x24]
1006eb2e4:     	subs	x8, x8, #0x1
1006eb2e8:     	str	x8, [x24]
1006eb2ec:     	b.ne	0x1006eb304 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x2d4>
1006eb2f0:     	ldr	x8, [x24, #0x8]
1006eb2f4:     	ldr	x8, [x8, #0x30]
1006eb2f8:     	mov	x0, x24
1006eb2fc:     	blr	x8
1006eb300:     	ldr	x0, [sp, #0x28]
1006eb304:     	ldr	x8, [x0]
1006eb308:     	add	x8, x8, #0x1
1006eb30c:     	mov	x24, x0
1006eb310:     	str	x8, [x0]
1006eb314:     	mov	w8, #0xc                ; =12
1006eb318:     	str	w8, [x22, #0x28]
1006eb31c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006eb320:     	ldr	x2, [x8, #0x718]
1006eb324:     	mov	x0, x21
1006eb328:     	mov	x1, x23
1006eb32c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006eb330:     	cbz	x0, 0x1006eba8c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xa5c>
1006eb334:     	ldr	x8, [x0]
1006eb338:     	subs	x8, x8, #0x1
1006eb33c:     	str	x8, [x0]
1006eb340:     	b.eq	0x1006ebb84 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xb54>
1006eb344:     	ldr	x8, [x26]
1006eb348:     	subs	x8, x8, #0x1
1006eb34c:     	str	x8, [x26]
1006eb350:     	b.eq	0x1006ebba0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xb70>
1006eb354:     	ldr	x8, [x25]
1006eb358:     	subs	x8, x8, #0x1
1006eb35c:     	str	x8, [x25]
1006eb360:     	b.eq	0x1006ebbc0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xb90>
1006eb364:     	ldr	x8, [x23]
1006eb368:     	subs	x8, x8, #0x1
1006eb36c:     	str	x8, [x23]
1006eb370:     	b.eq	0x1006ebbe0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xbb0>
1006eb374:     	ldr	x0, [x21, #0x38]
1006eb378:     	bl	0x1006e9fa0 <_popFrameStack>
1006eb37c:     	mov	x0, x24
1006eb380:     	b	0x1006ebb18 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xae8>
1006eb384:     	mov	x24, #0x0               ; =0
1006eb388:     	ldr	q0, [x21, #0x60]
1006eb38c:     	stur	q0, [x29, #-0xa0]
1006eb390:     	ldr	x8, [x21, #0x70]
1006eb394:     	stur	x8, [x29, #-0x90]
1006eb398:     	stp	xzr, xzr, [x21, #0x68]
1006eb39c:     	str	xzr, [x21, #0x60]
1006eb3a0:     	str	x8, [sp, #0x60]
1006eb3a4:     	ldur	q0, [x29, #-0xa0]
1006eb3a8:     	str	q0, [sp, #0x50]
1006eb3ac:     	mov	w27, #0xc               ; =12
1006eb3b0:     	ldr	q0, [sp, #0x50]
1006eb3b4:     	stur	q0, [x29, #-0xa0]
1006eb3b8:     	mov	x23, x8
1006eb3bc:     	stur	x8, [x29, #-0x90]
1006eb3c0:     	cbnz	x8, 0x1006eb490 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x460>
1006eb3c4:     	mov	x0, x22
1006eb3c8:     	mov	x1, x27
1006eb3cc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006eb3d0:     	ldur	x8, [x29, #-0x90]
1006eb3d4:     	cbnz	x8, 0x1006eb4c0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x490>
1006eb3d8:     	b	0x1006eb4e8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x4b8>
1006eb3dc:     	mov	x25, #0x0               ; =0
1006eb3e0:     	b	0x1006eb3fc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x3cc>
1006eb3e4:     	ldr	x8, [x23, #0x8]
1006eb3e8:     	ldr	x8, [x8, #0x30]
1006eb3ec:     	mov	x0, x23
1006eb3f0:     	blr	x8
1006eb3f4:     	cbnz	x25, 0x1006eb1b8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x188>
1006eb3f8:     	mov	x23, #0x0               ; =0
1006eb3fc:     	mov	x24, #0x0               ; =0
1006eb400:     	ldr	q0, [x21, #0x60]
1006eb404:     	stur	q0, [x29, #-0xa0]
1006eb408:     	ldr	x8, [x21, #0x70]
1006eb40c:     	stur	x8, [x29, #-0x90]
1006eb410:     	stp	xzr, xzr, [x21, #0x68]
1006eb414:     	str	xzr, [x21, #0x60]
1006eb418:     	mov	w27, #0xc               ; =12
1006eb41c:     	ldur	q0, [x29, #-0xa0]
1006eb420:     	str	q0, [sp, #0x50]
1006eb424:     	ldur	x8, [x29, #-0x90]
1006eb428:     	str	x8, [sp, #0x60]
1006eb42c:     	stp	xzr, xzr, [x29, #-0x98]
1006eb430:     	stur	xzr, [x29, #-0xa0]
1006eb434:     	ldr	x8, [x26]
1006eb438:     	subs	x8, x8, #0x1
1006eb43c:     	str	x8, [x26]
1006eb440:     	b.ne	0x1006eb454 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x424>
1006eb444:     	ldr	x8, [x26, #0x8]
1006eb448:     	ldr	x8, [x8, #0x30]
1006eb44c:     	mov	x0, x26
1006eb450:     	blr	x8
1006eb454:     	cbz	x25, 0x1006eb468 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x438>
1006eb458:     	ldr	x8, [x25]
1006eb45c:     	subs	x8, x8, #0x1
1006eb460:     	str	x8, [x25]
1006eb464:     	b.eq	0x1006eb70c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x6dc>
1006eb468:     	cbz	x23, 0x1006eb47c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x44c>
1006eb46c:     	ldr	x8, [x23]
1006eb470:     	subs	x8, x8, #0x1
1006eb474:     	str	x8, [x23]
1006eb478:     	b.eq	0x1006eb724 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x6f4>
1006eb47c:     	ldr	q0, [sp, #0x50]
1006eb480:     	stur	q0, [x29, #-0xa0]
1006eb484:     	ldr	x23, [sp, #0x60]
1006eb488:     	stur	x23, [x29, #-0x90]
1006eb48c:     	cbz	x23, 0x1006eb3c4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x394>
1006eb490:     	ldr	x8, [x23, #0x18]
1006eb494:     	cmp	x8, x22
1006eb498:     	b.eq	0x1006eb4ec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x4bc>
1006eb49c:     	mov	x0, x22
1006eb4a0:     	mov	x1, x27
1006eb4a4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006eb4a8:     	str	x23, [x0, #0x10]
1006eb4ac:     	ldr	x8, [x23]
1006eb4b0:     	add	x8, x8, #0x1
1006eb4b4:     	str	x8, [x23]
1006eb4b8:     	ldur	x8, [x29, #-0x90]
1006eb4bc:     	cbz	x8, 0x1006eb4e8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x4b8>
1006eb4c0:     	ldr	x9, [x8]
1006eb4c4:     	subs	x9, x9, #0x1
1006eb4c8:     	str	x9, [x8]
1006eb4cc:     	b.ne	0x1006eb4e8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x4b8>
1006eb4d0:     	ldr	x9, [x8, #0x8]
1006eb4d4:     	ldr	x9, [x9, #0x30]
1006eb4d8:     	mov	x23, x0
1006eb4dc:     	mov	x0, x8
1006eb4e0:     	blr	x9
1006eb4e4:     	mov	x0, x23
1006eb4e8:     	stur	x0, [x29, #-0x90]
1006eb4ec:     	stp	x19, x24, [sp, #0x8]
1006eb4f0:     	str	x20, [sp]
1006eb4f4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006eb4f8:     	add	x1, x1, #0x97d
1006eb4fc:     	mov	x0, x22
1006eb500:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006eb504:     	ldr	x0, [x28, #0x6c8]
1006eb508:     	cmp	x22, x0
1006eb50c:     	b.ne	0x1006eb530 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x500>
1006eb510:     	ldr	x8, [x0]
1006eb514:     	subs	x8, x8, #0x1
1006eb518:     	str	x8, [x0]
1006eb51c:     	b.ne	0x1006eb52c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x4fc>
1006eb520:     	ldr	x8, [x0, #0x8]
1006eb524:     	ldr	x8, [x8, #0x30]
1006eb528:     	blr	x8
1006eb52c:     	str	xzr, [x28, #0x6c8]
1006eb530:     	ldr	x8, [x21, #0x38]
1006eb534:     	ldr	x9, [x8, #0x8]
1006eb538:     	ldp	x22, x9, [x9, #0x28]
1006eb53c:     	str	x9, [x8, #0x8]
1006eb540:     	mov	w8, #-0x1               ; =-1
1006eb544:     	str	w8, [x22, #0x40]
1006eb548:     	ldr	x0, [x22, #0x10]
1006eb54c:     	cbz	x0, 0x1006eb564 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x534>
1006eb550:     	str	xzr, [x22, #0x10]
1006eb554:     	ldr	x8, [x0]
1006eb558:     	subs	x8, x8, #0x1
1006eb55c:     	str	x8, [x0]
1006eb560:     	b.eq	0x1006eb6ec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x6bc>
1006eb564:     	ldr	x8, [x22]
1006eb568:     	subs	x8, x8, #0x1
1006eb56c:     	str	x8, [x22]
1006eb570:     	b.ne	0x1006eb584 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x554>
1006eb574:     	ldr	x8, [x22, #0x8]
1006eb578:     	ldr	x8, [x8, #0x30]
1006eb57c:     	mov	x0, x22
1006eb580:     	blr	x8
1006eb584:     	str	xzr, [x22, #0x88]
1006eb588:     	ldur	q0, [x29, #-0xa0]
1006eb58c:     	str	q0, [sp, #0x30]
1006eb590:     	ldur	x8, [x29, #-0x90]
1006eb594:     	str	x8, [sp, #0x40]
1006eb598:     	stp	xzr, xzr, [x29, #-0xa0]
1006eb59c:     	stur	xzr, [x29, #-0x90]
1006eb5a0:     	cbz	x24, 0x1006eb5c4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x594>
1006eb5a4:     	ldr	x8, [x24]
1006eb5a8:     	subs	x8, x8, #0x1
1006eb5ac:     	str	x8, [x24]
1006eb5b0:     	b.ne	0x1006eb5c4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x594>
1006eb5b4:     	ldr	x8, [x24, #0x8]
1006eb5b8:     	ldr	x8, [x8, #0x30]
1006eb5bc:     	mov	x0, x24
1006eb5c0:     	blr	x8
1006eb5c4:     	ldr	q0, [sp, #0x30]
1006eb5c8:     	stur	q0, [x29, #-0xa0]
1006eb5cc:     	ldr	x8, [sp, #0x40]
1006eb5d0:     	stur	x8, [x29, #-0x90]
1006eb5d4:     	ldr	x8, [x20]
1006eb5d8:     	subs	x8, x8, #0x1
1006eb5dc:     	str	x8, [x20]
1006eb5e0:     	b.eq	0x1006eb6b8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x688>
1006eb5e4:     	ldr	x8, [x19]
1006eb5e8:     	subs	x8, x8, #0x1
1006eb5ec:     	str	x8, [x19]
1006eb5f0:     	b.eq	0x1006eb6d8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x6a8>
1006eb5f4:     	ldur	x8, [x29, #-0x90]
1006eb5f8:     	ldp	x0, x20, [x21, #0x60]
1006eb5fc:     	ldr	x19, [x21, #0x70]
1006eb600:     	ldur	q0, [x29, #-0xa0]
1006eb604:     	str	q0, [x21, #0x60]
1006eb608:     	str	x8, [x21, #0x70]
1006eb60c:     	cbz	x0, 0x1006eb62c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x5fc>
1006eb610:     	ldr	x8, [x0]
1006eb614:     	subs	x8, x8, #0x1
1006eb618:     	str	x8, [x0]
1006eb61c:     	b.ne	0x1006eb62c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x5fc>
1006eb620:     	ldr	x8, [x0, #0x8]
1006eb624:     	ldr	x8, [x8, #0x30]
1006eb628:     	blr	x8
1006eb62c:     	cbz	x20, 0x1006eb650 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x620>
1006eb630:     	ldr	x8, [x20]
1006eb634:     	subs	x8, x8, #0x1
1006eb638:     	str	x8, [x20]
1006eb63c:     	b.ne	0x1006eb650 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x620>
1006eb640:     	ldr	x8, [x20, #0x8]
1006eb644:     	ldr	x8, [x8, #0x30]
1006eb648:     	mov	x0, x20
1006eb64c:     	blr	x8
1006eb650:     	mov	x0, #0x0                ; =0
1006eb654:     	cbz	x19, 0x1006eb680 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x650>
1006eb658:     	ldr	x8, [x19]
1006eb65c:     	subs	x8, x8, #0x1
1006eb660:     	str	x8, [x19]
1006eb664:     	b.ne	0x1006eb680 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x650>
1006eb668:     	ldr	x8, [x19, #0x8]
1006eb66c:     	ldr	x8, [x8, #0x30]
1006eb670:     	mov	x20, x0
1006eb674:     	mov	x0, x19
1006eb678:     	blr	x8
1006eb67c:     	mov	x0, x20
1006eb680:     	ldur	x8, [x29, #-0x60]
1006eb684:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006eb688:     	ldr	x9, [x9, #0x10]
1006eb68c:     	ldr	x9, [x9]
1006eb690:     	cmp	x9, x8
1006eb694:     	b.ne	0x1006ebc18 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xbe8>
1006eb698:     	ldp	x29, x30, [sp, #0x150]
1006eb69c:     	ldp	x20, x19, [sp, #0x140]
1006eb6a0:     	ldp	x22, x21, [sp, #0x130]
1006eb6a4:     	ldp	x24, x23, [sp, #0x120]
1006eb6a8:     	ldp	x26, x25, [sp, #0x110]
1006eb6ac:     	ldp	x28, x27, [sp, #0x100]
1006eb6b0:     	add	sp, sp, #0x160
1006eb6b4:     	ret
1006eb6b8:     	ldr	x8, [x20, #0x8]
1006eb6bc:     	ldr	x8, [x8, #0x30]
1006eb6c0:     	mov	x0, x20
1006eb6c4:     	blr	x8
1006eb6c8:     	ldr	x8, [x19]
1006eb6cc:     	subs	x8, x8, #0x1
1006eb6d0:     	str	x8, [x19]
1006eb6d4:     	b.ne	0x1006eb5f4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x5c4>
1006eb6d8:     	ldr	x8, [x19, #0x8]
1006eb6dc:     	ldr	x8, [x8, #0x30]
1006eb6e0:     	mov	x0, x19
1006eb6e4:     	blr	x8
1006eb6e8:     	b	0x1006eb5f4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x5c4>
1006eb6ec:     	ldr	x8, [x0, #0x8]
1006eb6f0:     	ldr	x8, [x8, #0x30]
1006eb6f4:     	blr	x8
1006eb6f8:     	ldr	x8, [x22]
1006eb6fc:     	subs	x8, x8, #0x1
1006eb700:     	str	x8, [x22]
1006eb704:     	b.ne	0x1006eb584 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x554>
1006eb708:     	b	0x1006eb574 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x544>
1006eb70c:     	ldr	x8, [x25, #0x8]
1006eb710:     	ldr	x8, [x8, #0x30]
1006eb714:     	mov	x0, x25
1006eb718:     	blr	x8
1006eb71c:     	cbnz	x23, 0x1006eb46c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x43c>
1006eb720:     	b	0x1006eb47c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x44c>
1006eb724:     	ldr	x8, [x23, #0x8]
1006eb728:     	ldr	x8, [x8, #0x30]
1006eb72c:     	mov	x0, x23
1006eb730:     	blr	x8
1006eb734:     	ldr	q0, [sp, #0x50]
1006eb738:     	stur	q0, [x29, #-0xa0]
1006eb73c:     	ldr	x23, [sp, #0x60]
1006eb740:     	stur	x23, [x29, #-0x90]
1006eb744:     	cbnz	x23, 0x1006eb490 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x460>
1006eb748:     	b	0x1006eb3c4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x394>
1006eb74c:     	mov	x24, #0x0               ; =0
1006eb750:     	mov	x8, x21
1006eb754:     	ldr	x9, [x8, #0x60]!
1006eb758:     	stur	x9, [x29, #-0xa0]
1006eb75c:     	mov	w1, #0xd                ; =13
1006eb760:     	ldp	x9, x10, [x21, #0x68]
1006eb764:     	stp	xzr, xzr, [x8, #0x8]
1006eb768:     	str	xzr, [x8]
1006eb76c:     	str	x10, [sp, #0xa0]
1006eb770:     	stp	x9, xzr, [x29, #-0x98]
1006eb774:     	ldur	q0, [x29, #-0xa0]
1006eb778:     	str	q0, [sp, #0x90]
1006eb77c:     	stp	xzr, xzr, [x29, #-0xa0]
1006eb780:     	ldr	x9, [x21, #0x140]
1006eb784:     	cbz	x9, 0x1006eb794 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x764>
1006eb788:     	ldr	x8, [x9]
1006eb78c:     	add	x8, x8, #0x1
1006eb790:     	str	x8, [x9]
1006eb794:     	str	x9, [sp, #0x28]
1006eb798:     	ldr	x27, [sp, #0xa0]
1006eb79c:     	mov	x0, x22
1006eb7a0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006eb7a4:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006eb7a8:     	cbz	x27, 0x1006eb7d4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x7a4>
1006eb7ac:     	str	x27, [x0, #0x10]
1006eb7b0:     	ldr	x8, [x27]
1006eb7b4:     	cbnz	x8, 0x1006eb7d4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x7a4>
1006eb7b8:     	ldr	x8, [x27, #0x8]
1006eb7bc:     	ldr	x8, [x8, #0x30]
1006eb7c0:     	mov	x28, x0
1006eb7c4:     	mov	x0, x27
1006eb7c8:     	blr	x8
1006eb7cc:     	mov	x0, x28
1006eb7d0:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006eb7d4:     	str	x0, [sp, #0xa0]
1006eb7d8:     	add	x1, sp, #0x90
1006eb7dc:     	mov	x0, x21
1006eb7e0:     	bl	0x1006ebc1c <_PUBLISH_CURRENT_EXCEPTION>
1006eb7e4:     	ldr	x8, [x21, #0x140]
1006eb7e8:     	ldr	x1, [x8, #0x8]
1006eb7ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006eb7f0:     	ldr	x8, [x8, #0xc0]
1006eb7f4:     	ldr	x2, [x8]
1006eb7f8:     	mov	x0, x21
1006eb7fc:     	bl	0x1006ebd5c <_EXCEPTION_MATCH_BOOL>
1006eb800:     	str	w0, [sp, #0x24]
1006eb804:     	cbz	w0, 0x1006eb8a4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x874>
1006eb808:     	ldr	x8, [x21, #0x140]
1006eb80c:     	ldr	x9, [x8, #0x8]
1006eb810:     	ldr	x10, [x8, #0x28]
1006eb814:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006eb818:     	ldr	x11, [x11, #0x388]
1006eb81c:     	cmp	x10, #0x0
1006eb820:     	csel	x10, x11, x10, eq
1006eb824:     	mov	w11, #0xc               ; =12
1006eb828:     	str	w11, [x22, #0x28]
1006eb82c:     	stp	x9, x8, [x29, #-0x80]
1006eb830:     	stur	x10, [x29, #-0x70]
1006eb834:     	sub	x2, x29, #0x80
1006eb838:     	mov	x0, x21
1006eb83c:     	mov	x1, x23
1006eb840:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006eb844:     	cbz	x0, 0x1006eb8c4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x894>
1006eb848:     	mov	x27, x0
1006eb84c:     	bl	0x1006ebe90 <_CHECK_IF_TRUE>
1006eb850:     	mov	x28, x0
1006eb854:     	ldr	x8, [x27]
1006eb858:     	subs	x8, x8, #0x1
1006eb85c:     	str	x8, [x27]
1006eb860:     	b.ne	0x1006eb874 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x844>
1006eb864:     	ldr	x8, [x27, #0x8]
1006eb868:     	ldr	x8, [x8, #0x30]
1006eb86c:     	mov	x0, x27
1006eb870:     	blr	x8
1006eb874:     	cbz	w28, 0x1006eb8e4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x8b4>
1006eb878:     	cmn	w28, #0x1
1006eb87c:     	b.ne	0x1006eb9d0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x9a0>
1006eb880:     	ldr	q0, [x21, #0x60]
1006eb884:     	stur	q0, [x29, #-0xa0]
1006eb888:     	ldr	x8, [x21, #0x70]
1006eb88c:     	stur	x8, [x29, #-0x90]
1006eb890:     	stp	xzr, xzr, [x21, #0x68]
1006eb894:     	str	xzr, [x21, #0x60]
1006eb898:     	mov	w27, #0xc               ; =12
1006eb89c:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006eb8a0:     	b	0x1006eb918 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x8e8>
1006eb8a4:     	sub	x1, x29, #0xa0
1006eb8a8:     	mov	x0, x21
1006eb8ac:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006eb8b0:     	tbz	w0, #0x0, 0x1006ebbf4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xbc4>
1006eb8b4:     	mov	w27, #0x0               ; =0
1006eb8b8:     	ldur	x8, [x29, #-0x90]
1006eb8bc:     	cbnz	x8, 0x1006eb904 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x8d4>
1006eb8c0:     	b	0x1006eb918 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x8e8>
1006eb8c4:     	ldr	q0, [x21, #0x60]
1006eb8c8:     	stur	q0, [x29, #-0xa0]
1006eb8cc:     	ldr	x8, [x21, #0x70]
1006eb8d0:     	stur	x8, [x29, #-0x90]
1006eb8d4:     	stp	xzr, xzr, [x21, #0x68]
1006eb8d8:     	str	xzr, [x21, #0x60]
1006eb8dc:     	mov	w27, #0xc               ; =12
1006eb8e0:     	b	0x1006eb918 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x8e8>
1006eb8e4:     	sub	x1, x29, #0xa0
1006eb8e8:     	mov	x0, x21
1006eb8ec:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006eb8f0:     	tbz	w0, #0x0, 0x1006ebc04 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xbd4>
1006eb8f4:     	mov	w27, #0x0               ; =0
1006eb8f8:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006eb8fc:     	ldur	x8, [x29, #-0x90]
1006eb900:     	cbz	x8, 0x1006eb918 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x8e8>
1006eb904:     	ldr	x9, [x8, #0x18]
1006eb908:     	cmp	x9, x22
1006eb90c:     	b.ne	0x1006eb918 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x8e8>
1006eb910:     	ldr	w8, [x8, #0x24]
1006eb914:     	str	w8, [x22, #0x28]
1006eb918:     	ldur	q0, [x29, #-0xa0]
1006eb91c:     	stur	q0, [x29, #-0x80]
1006eb920:     	ldur	x8, [x29, #-0x90]
1006eb924:     	stur	x8, [x29, #-0x70]
1006eb928:     	stp	xzr, xzr, [x29, #-0x98]
1006eb92c:     	stur	xzr, [x29, #-0xa0]
1006eb930:     	ldr	x0, [x21, #0x140]
1006eb934:     	ldr	x8, [sp, #0x28]
1006eb938:     	str	x8, [x21, #0x140]
1006eb93c:     	cbz	x0, 0x1006eb95c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x92c>
1006eb940:     	ldr	x8, [x0]
1006eb944:     	subs	x8, x8, #0x1
1006eb948:     	str	x8, [x0]
1006eb94c:     	b.ne	0x1006eb95c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x92c>
1006eb950:     	ldr	x8, [x0, #0x8]
1006eb954:     	ldr	x8, [x8, #0x30]
1006eb958:     	blr	x8
1006eb95c:     	ldur	q0, [x29, #-0x80]
1006eb960:     	str	q0, [sp, #0x70]
1006eb964:     	ldur	x8, [x29, #-0x70]
1006eb968:     	str	x8, [sp, #0x80]
1006eb96c:     	stp	xzr, xzr, [x29, #-0x98]
1006eb970:     	stur	xzr, [x29, #-0xa0]
1006eb974:     	ldr	w8, [sp, #0x24]
1006eb978:     	cbz	w8, 0x1006eb990 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x960>
1006eb97c:     	ldur	q0, [x29, #-0x80]
1006eb980:     	stur	q0, [x29, #-0xa0]
1006eb984:     	ldur	x8, [x29, #-0x70]
1006eb988:     	stur	x8, [x29, #-0x90]
1006eb98c:     	b	0x1006eb41c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x3ec>
1006eb990:     	mov	w8, #0xc                ; =12
1006eb994:     	str	w8, [x22, #0x28]
1006eb998:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006eb99c:     	ldr	x2, [x8, #0x718]
1006eb9a0:     	mov	x0, x21
1006eb9a4:     	mov	x1, x23
1006eb9a8:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006eb9ac:     	cbz	x0, 0x1006eba50 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xa20>
1006eb9b0:     	ldr	x8, [x0]
1006eb9b4:     	subs	x8, x8, #0x1
1006eb9b8:     	str	x8, [x0]
1006eb9bc:     	b.ne	0x1006eb97c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x94c>
1006eb9c0:     	ldr	x8, [x0, #0x8]
1006eb9c4:     	ldr	x8, [x8, #0x30]
1006eb9c8:     	blr	x8
1006eb9cc:     	b	0x1006eb97c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x94c>
1006eb9d0:     	ldr	x0, [x21, #0x140]
1006eb9d4:     	ldr	x8, [sp, #0x28]
1006eb9d8:     	str	x8, [x21, #0x140]
1006eb9dc:     	cbz	x0, 0x1006eb9fc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x9cc>
1006eb9e0:     	ldr	x8, [x0]
1006eb9e4:     	subs	x8, x8, #0x1
1006eb9e8:     	str	x8, [x0]
1006eb9ec:     	b.ne	0x1006eb9fc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x9cc>
1006eb9f0:     	ldr	x8, [x0, #0x8]
1006eb9f4:     	ldr	x8, [x8, #0x30]
1006eb9f8:     	blr	x8
1006eb9fc:     	ldr	x0, [x21, #0x38]
1006eba00:     	bl	0x1006e9fa0 <_popFrameStack>
1006eba04:     	ldr	x8, [x26]
1006eba08:     	subs	x8, x8, #0x1
1006eba0c:     	str	x8, [x26]
1006eba10:     	b.eq	0x1006ebab0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xa80>
1006eba14:     	ldr	x8, [x25]
1006eba18:     	subs	x8, x8, #0x1
1006eba1c:     	str	x8, [x25]
1006eba20:     	b.eq	0x1006ebad0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xaa0>
1006eba24:     	ldr	x8, [x23]
1006eba28:     	subs	x8, x8, #0x1
1006eba2c:     	str	x8, [x23]
1006eba30:     	b.eq	0x1006ebaf0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xac0>
1006eba34:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006eba38:     	ldr	x0, [x0, #0x388]
1006eba3c:     	ldr	x8, [x0]
1006eba40:     	add	x8, x8, #0x1
1006eba44:     	str	x8, [x0]
1006eba48:     	cbnz	x24, 0x1006ebb18 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xae8>
1006eba4c:     	b	0x1006ebb40 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xb10>
1006eba50:     	ldr	q0, [x21, #0x60]
1006eba54:     	stur	q0, [x29, #-0xa0]
1006eba58:     	ldr	x8, [x21, #0x70]
1006eba5c:     	stur	x8, [x29, #-0x90]
1006eba60:     	stp	xzr, xzr, [x21, #0x68]
1006eba64:     	str	xzr, [x21, #0x60]
1006eba68:     	add	x0, sp, #0x70
1006eba6c:     	bl	0x1006ebf50 <_RELEASE_ERROR_OCCURRED_STATE>
1006eba70:     	b	0x1006eb418 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x3e8>
1006eba74:     	mov	x8, x21
1006eba78:     	ldr	x9, [x8, #0x60]!
1006eba7c:     	stur	x9, [x29, #-0xa0]
1006eba80:     	mov	w1, #0xf                ; =15
1006eba84:     	ldr	x24, [sp, #0x28]
1006eba88:     	b	0x1006eb760 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x730>
1006eba8c:     	ldr	q0, [x21, #0x60]
1006eba90:     	stur	q0, [x29, #-0xa0]
1006eba94:     	ldr	x8, [x21, #0x70]
1006eba98:     	stur	x8, [x29, #-0x90]
1006eba9c:     	stp	xzr, xzr, [x21, #0x68]
1006ebaa0:     	str	xzr, [x21, #0x60]
1006ebaa4:     	mov	w27, #0xc               ; =12
1006ebaa8:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ebaac:     	b	0x1006eb41c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x3ec>
1006ebab0:     	ldr	x8, [x26, #0x8]
1006ebab4:     	ldr	x8, [x8, #0x30]
1006ebab8:     	mov	x0, x26
1006ebabc:     	blr	x8
1006ebac0:     	ldr	x8, [x25]
1006ebac4:     	subs	x8, x8, #0x1
1006ebac8:     	str	x8, [x25]
1006ebacc:     	b.ne	0x1006eba24 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x9f4>
1006ebad0:     	ldr	x8, [x25, #0x8]
1006ebad4:     	ldr	x8, [x8, #0x30]
1006ebad8:     	mov	x0, x25
1006ebadc:     	blr	x8
1006ebae0:     	ldr	x8, [x23]
1006ebae4:     	subs	x8, x8, #0x1
1006ebae8:     	str	x8, [x23]
1006ebaec:     	b.ne	0x1006eba34 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xa04>
1006ebaf0:     	ldr	x8, [x23, #0x8]
1006ebaf4:     	ldr	x8, [x8, #0x30]
1006ebaf8:     	mov	x0, x23
1006ebafc:     	blr	x8
1006ebb00:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ebb04:     	ldr	x0, [x0, #0x388]
1006ebb08:     	ldr	x8, [x0]
1006ebb0c:     	add	x8, x8, #0x1
1006ebb10:     	str	x8, [x0]
1006ebb14:     	cbz	x24, 0x1006ebb40 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xb10>
1006ebb18:     	ldr	x8, [x24]
1006ebb1c:     	subs	x8, x8, #0x1
1006ebb20:     	str	x8, [x24]
1006ebb24:     	b.ne	0x1006ebb40 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0xb10>
1006ebb28:     	ldr	x8, [x24, #0x8]
1006ebb2c:     	ldr	x8, [x8, #0x30]
1006ebb30:     	mov	x21, x0
1006ebb34:     	mov	x0, x24
1006ebb38:     	blr	x8
1006ebb3c:     	mov	x0, x21
1006ebb40:     	ldr	x8, [x20]
1006ebb44:     	subs	x8, x8, #0x1
1006ebb48:     	str	x8, [x20]
1006ebb4c:     	b.ne	0x1006eb658 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x628>
1006ebb50:     	ldr	x8, [x20, #0x8]
1006ebb54:     	ldr	x8, [x8, #0x30]
1006ebb58:     	mov	x21, x0
1006ebb5c:     	mov	x0, x20
1006ebb60:     	blr	x8
1006ebb64:     	mov	x0, x21
1006ebb68:     	b	0x1006eb658 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x628>
1006ebb6c:     	mov	x8, x21
1006ebb70:     	ldr	x9, [x8, #0x60]!
1006ebb74:     	stur	x9, [x29, #-0xa0]
1006ebb78:     	mov	w1, #0xf                ; =15
1006ebb7c:     	mov	x24, x0
1006ebb80:     	b	0x1006eb760 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x730>
1006ebb84:     	ldr	x8, [x0, #0x8]
1006ebb88:     	ldr	x8, [x8, #0x30]
1006ebb8c:     	blr	x8
1006ebb90:     	ldr	x8, [x26]
1006ebb94:     	subs	x8, x8, #0x1
1006ebb98:     	str	x8, [x26]
1006ebb9c:     	b.ne	0x1006eb354 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x324>
1006ebba0:     	ldr	x8, [x26, #0x8]
1006ebba4:     	ldr	x8, [x8, #0x30]
1006ebba8:     	mov	x0, x26
1006ebbac:     	blr	x8
1006ebbb0:     	ldr	x8, [x25]
1006ebbb4:     	subs	x8, x8, #0x1
1006ebbb8:     	str	x8, [x25]
1006ebbbc:     	b.ne	0x1006eb364 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x334>
1006ebbc0:     	ldr	x8, [x25, #0x8]
1006ebbc4:     	ldr	x8, [x8, #0x30]
1006ebbc8:     	mov	x0, x25
1006ebbcc:     	blr	x8
1006ebbd0:     	ldr	x8, [x23]
1006ebbd4:     	subs	x8, x8, #0x1
1006ebbd8:     	str	x8, [x23]
1006ebbdc:     	b.ne	0x1006eb374 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x344>
1006ebbe0:     	ldr	x8, [x23, #0x8]
1006ebbe4:     	ldr	x8, [x8, #0x30]
1006ebbe8:     	mov	x0, x23
1006ebbec:     	blr	x8
1006ebbf0:     	b	0x1006eb374 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x344>
1006ebbf4:     	mov	w27, #0xc               ; =12
1006ebbf8:     	ldur	x8, [x29, #-0x90]
1006ebbfc:     	cbnz	x8, 0x1006eb904 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x8d4>
1006ebc00:     	b	0x1006eb918 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x8e8>
1006ebc04:     	mov	w27, #0xc               ; =12
1006ebc08:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ebc0c:     	ldur	x8, [x29, #-0x90]
1006ebc10:     	cbnz	x8, 0x1006eb904 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x8d4>
1006ebc14:     	b	0x1006eb918 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__2_get+0x8e8>
1006ebc18:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001006ec0b4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put>:
1006ec0b4:     	sub	sp, sp, #0x1d0
1006ec0b8:     	stp	x28, x27, [sp, #0x170]
1006ec0bc:     	stp	x26, x25, [sp, #0x180]
1006ec0c0:     	stp	x24, x23, [sp, #0x190]
1006ec0c4:     	stp	x22, x21, [sp, #0x1a0]
1006ec0c8:     	stp	x20, x19, [sp, #0x1b0]
1006ec0cc:     	stp	x29, x30, [sp, #0x1c0]
1006ec0d0:     	add	x29, sp, #0x1c0
1006ec0d4:     	mov	x22, x0
1006ec0d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ec0dc:     	ldr	x8, [x8, #0x10]
1006ec0e0:     	ldr	x8, [x8]
1006ec0e4:     	stur	x8, [x29, #-0x60]
1006ec0e8:     	ldp	x21, x20, [x2]
1006ec0ec:     	ldr	x19, [x2, #0x10]
1006ec0f0:     	stp	xzr, xzr, [x29, #-0xc0]
1006ec0f4:     	stur	xzr, [x29, #-0xb0]
1006ec0f8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ec0fc:     	ldr	x23, [x8, #0x6d0]
1006ec100:     	cbz	x23, 0x1006ec140 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8c>
1006ec104:     	ldr	x8, [x23]
1006ec108:     	cmp	x8, #0x2
1006ec10c:     	b.lt	0x1006ec11c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x68>
1006ec110:     	sub	x8, x8, #0x1
1006ec114:     	str	x8, [x23]
1006ec118:     	b	0x1006ec140 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8c>
1006ec11c:     	ldr	x9, [x23, #0x10]
1006ec120:     	cbz	x9, 0x1006ec168 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb4>
1006ec124:     	subs	x8, x8, #0x1
1006ec128:     	str	x8, [x23]
1006ec12c:     	b.ne	0x1006ec140 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8c>
1006ec130:     	ldr	x8, [x23, #0x8]
1006ec134:     	ldr	x8, [x8, #0x30]
1006ec138:     	mov	x0, x23
1006ec13c:     	blr	x8
1006ec140:     	adrp	x24, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ec144:     	add	x24, x24, #0x6a8
1006ec148:     	ldr	x1, [x24]
1006ec14c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006ec150:     	ldr	x2, [x8, #0x9c0]
1006ec154:     	mov	x0, x22
1006ec158:     	mov	w3, #0x30               ; =48
1006ec15c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006ec160:     	mov	x23, x0
1006ec164:     	str	x0, [x24, #0x28]
1006ec168:     	ldr	x9, [x22, #0x38]
1006ec16c:     	add	x10, x23, #0x58
1006ec170:     	ldr	x8, [x9, #0x8]
1006ec174:     	str	x8, [x23, #0x88]
1006ec178:     	str	x10, [x9, #0x8]
1006ec17c:     	cbz	x8, 0x1006ec1c8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x114>
1006ec180:     	ldrb	w9, [x8, #0x45]
1006ec184:     	cmp	w9, #0x1
1006ec188:     	b.eq	0x1006ec1a8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xf4>
1006ec18c:     	ldr	x9, [x8, #0x38]
1006ec190:     	ldr	x10, [x8, #0x20]
1006ec194:     	ldrsw	x11, [x10, #0xa8]
1006ec198:     	add	x10, x10, x11, lsl #1
1006ec19c:     	add	x10, x10, #0xb8
1006ec1a0:     	cmp	x9, x10
1006ec1a4:     	b.lo	0x1006ec1c8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x114>
1006ec1a8:     	ldr	x9, [x23, #0x80]
1006ec1ac:     	cbz	x9, 0x1006ec1c8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x114>
1006ec1b0:     	ldr	x8, [x8, #0x28]
1006ec1b4:     	str	x8, [x9, #0x10]
1006ec1b8:     	cbz	x8, 0x1006ec1c8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x114>
1006ec1bc:     	ldr	x9, [x8]
1006ec1c0:     	add	x9, x9, #0x1
1006ec1c4:     	str	x9, [x8]
1006ec1c8:     	str	wzr, [x23, #0x40]
1006ec1cc:     	ldr	x8, [x23]
1006ec1d0:     	add	x8, x8, #0x1
1006ec1d4:     	str	x8, [x23]
1006ec1d8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ec1dc:     	ldr	x2, [x8, #0x708]
1006ec1e0:     	mov	x0, x22
1006ec1e4:     	mov	x1, x21
1006ec1e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ec1ec:     	cbz	x0, 0x1006ec8ac <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x7f8>
1006ec1f0:     	mov	x26, x0
1006ec1f4:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006ec1f8:     	add	x27, x27, #0xf78
1006ec1fc:     	ldr	x2, [x27, #0xb0]
1006ec200:     	mov	x0, x22
1006ec204:     	mov	x1, x26
1006ec208:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006ec20c:     	cbz	x0, 0x1006ec928 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x874>
1006ec210:     	mov	x24, x0
1006ec214:     	mov	w8, #0x13               ; =19
1006ec218:     	str	w8, [x23, #0x28]
1006ec21c:     	mov	x0, x22
1006ec220:     	mov	x1, x24
1006ec224:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006ec228:     	ldr	x8, [x24]
1006ec22c:     	subs	x8, x8, #0x1
1006ec230:     	str	x8, [x24]
1006ec234:     	b.eq	0x1006ec90c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x858>
1006ec238:     	cbz	x0, 0x1006ec928 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x874>
1006ec23c:     	str	x0, [sp, #0x50]
1006ec240:     	ldr	x2, [x27, #0xb8]
1006ec244:     	mov	x0, x22
1006ec248:     	mov	x1, x26
1006ec24c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006ec250:     	cbz	x0, 0x1006ec95c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8a8>
1006ec254:     	str	x0, [sp, #0x58]
1006ec258:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ec25c:     	ldr	x2, [x8, #0x700]
1006ec260:     	mov	x0, x22
1006ec264:     	mov	x1, x21
1006ec268:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ec26c:     	mov	x24, x0
1006ec270:     	cbz	x0, 0x1006ec974 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8c0>
1006ec274:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ec278:     	ldr	x2, [x8, #0x720]
1006ec27c:     	mov	x0, x22
1006ec280:     	mov	x1, x24
1006ec284:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ec288:     	mov	x25, x0
1006ec28c:     	ldr	x8, [x24]
1006ec290:     	subs	x8, x8, #0x1
1006ec294:     	str	x8, [x24]
1006ec298:     	b.ne	0x1006ec2ac <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1f8>
1006ec29c:     	ldr	x8, [x24, #0x8]
1006ec2a0:     	ldr	x8, [x8, #0x30]
1006ec2a4:     	mov	x0, x24
1006ec2a8:     	blr	x8
1006ec2ac:     	cbz	x25, 0x1006ec970 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8bc>
1006ec2b0:     	ldr	x8, [x27, #0x50]
1006ec2b4:     	mov	w9, #0x14               ; =20
1006ec2b8:     	str	w9, [x23, #0x28]
1006ec2bc:     	stp	x20, x8, [x29, #-0x80]
1006ec2c0:     	sub	x2, x29, #0x80
1006ec2c4:     	mov	x0, x22
1006ec2c8:     	mov	x1, x25
1006ec2cc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006ec2d0:     	mov	x24, x0
1006ec2d4:     	ldr	x8, [x25]
1006ec2d8:     	subs	x8, x8, #0x1
1006ec2dc:     	str	x8, [x25]
1006ec2e0:     	b.ne	0x1006ec2f4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x240>
1006ec2e4:     	ldr	x8, [x25, #0x8]
1006ec2e8:     	ldr	x8, [x8, #0x30]
1006ec2ec:     	mov	x0, x25
1006ec2f0:     	blr	x8
1006ec2f4:     	cbz	x24, 0x1006ec974 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8c0>
1006ec2f8:     	ldr	x2, [x27, #0x260]
1006ec2fc:     	mov	x0, x22
1006ec300:     	mov	x1, x21
1006ec304:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ec308:     	cbz	x0, 0x1006ecb54 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xaa0>
1006ec30c:     	mov	x25, x0
1006ec310:     	stur	x0, [x29, #-0x80]
1006ec314:     	mov	x0, x22
1006ec318:     	mov	x1, x19
1006ec31c:     	bl	0x10256fa2c <_BUILTIN_LEN>
1006ec320:     	cbz	x0, 0x1006ecae4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xa30>
1006ec324:     	mov	x27, x0
1006ec328:     	mov	x0, x22
1006ec32c:     	mov	x1, x24
1006ec330:     	bl	0x10256fa2c <_BUILTIN_LEN>
1006ec334:     	cbz	x0, 0x1006ed29c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x11e8>
1006ec338:     	mov	x28, x0
1006ec33c:     	mov	x0, x27
1006ec340:     	mov	x1, x28
1006ec344:     	bl	0x102429c08 <_BINARY_OPERATION_SUB_OBJECT_LONG_LONG>
1006ec348:     	str	x0, [sp, #0x48]
1006ec34c:     	ldr	x8, [x27]
1006ec350:     	subs	x8, x8, #0x1
1006ec354:     	str	x8, [x27]
1006ec358:     	b.ne	0x1006ec36c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x2b8>
1006ec35c:     	ldr	x8, [x27, #0x8]
1006ec360:     	ldr	x8, [x8, #0x30]
1006ec364:     	mov	x0, x27
1006ec368:     	blr	x8
1006ec36c:     	ldr	x8, [x28]
1006ec370:     	subs	x8, x8, #0x1
1006ec374:     	str	x8, [x28]
1006ec378:     	b.ne	0x1006ec38c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x2d8>
1006ec37c:     	ldr	x8, [x28, #0x8]
1006ec380:     	ldr	x8, [x8, #0x30]
1006ec384:     	mov	x0, x28
1006ec388:     	blr	x8
1006ec38c:     	sub	x0, x29, #0x80
1006ec390:     	ldr	x28, [sp, #0x48]
1006ec394:     	mov	x1, x28
1006ec398:     	bl	0x102579a8c <_INPLACE_OPERATION_ADD_OBJECT_LONG>
1006ec39c:     	mov	x27, x0
1006ec3a0:     	ldr	x8, [x28]
1006ec3a4:     	subs	x8, x8, #0x1
1006ec3a8:     	str	x8, [x28]
1006ec3ac:     	b.ne	0x1006ec3c0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x30c>
1006ec3b0:     	ldr	x8, [x28, #0x8]
1006ec3b4:     	ldr	x8, [x8, #0x30]
1006ec3b8:     	mov	x0, x28
1006ec3bc:     	blr	x8
1006ec3c0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006ec3c4:     	add	x8, x8, #0xf78
1006ec3c8:     	adrp	x28, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ec3cc:     	tbz	w27, #0x0, 0x1006ecae4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xa30>
1006ec3d0:     	ldur	x25, [x29, #-0x80]
1006ec3d4:     	ldr	x2, [x8, #0x260]
1006ec3d8:     	mov	x0, x22
1006ec3dc:     	mov	x1, x21
1006ec3e0:     	mov	x3, x25
1006ec3e4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006ec3e8:     	tbz	w0, #0x0, 0x1006ecae4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xa30>
1006ec3ec:     	ldr	x8, [x25]
1006ec3f0:     	subs	x8, x8, #0x1
1006ec3f4:     	str	x8, [x25]
1006ec3f8:     	b.ne	0x1006ec40c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x358>
1006ec3fc:     	ldr	x8, [x25, #0x8]
1006ec400:     	ldr	x8, [x8, #0x30]
1006ec404:     	mov	x0, x25
1006ec408:     	blr	x8
1006ec40c:     	ldr	x2, [x28, #0x700]
1006ec410:     	mov	x0, x22
1006ec414:     	mov	x1, x21
1006ec418:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ec41c:     	cbz	x0, 0x1006ed2f4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1240>
1006ec420:     	mov	x25, x0
1006ec424:     	mov	x0, x22
1006ec428:     	mov	x1, x25
1006ec42c:     	mov	x2, x20
1006ec430:     	mov	x3, x19
1006ec434:     	bl	0x1006ed5e8 <_SET_SUBSCRIPT>
1006ec438:     	mov	x27, x0
1006ec43c:     	ldr	x8, [x25]
1006ec440:     	subs	x8, x8, #0x1
1006ec444:     	str	x8, [x25]
1006ec448:     	b.ne	0x1006ec45c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x3a8>
1006ec44c:     	ldr	x8, [x25, #0x8]
1006ec450:     	ldr	x8, [x8, #0x30]
1006ec454:     	mov	x0, x25
1006ec458:     	blr	x8
1006ec45c:     	cbz	w27, 0x1006ed2f4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1240>
1006ec460:     	cbz	x21, 0x1006ed31c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1268>
1006ec464:     	mov	x28, #0x0               ; =0
1006ec468:     	mov	x27, #0x0               ; =0
1006ec46c:     	adrp	x25, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ec470:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006ec474:     	add	x8, x8, #0xf78
1006ec478:     	ldr	x2, [x8, #0x260]
1006ec47c:     	mov	x0, x22
1006ec480:     	mov	x1, x21
1006ec484:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ec488:     	str	x0, [sp, #0x48]
1006ec48c:     	cbz	x0, 0x1006ed3bc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1308>
1006ec490:     	ldr	x2, [x25, #0x6e0]
1006ec494:     	mov	x0, x22
1006ec498:     	mov	x1, x21
1006ec49c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ec4a0:     	cbz	x0, 0x1006ed504 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1450>
1006ec4a4:     	mov	x25, x0
1006ec4a8:     	ldr	x0, [sp, #0x48]
1006ec4ac:     	mov	x1, x25
1006ec4b0:     	bl	0x10243a300 <_RICH_COMPARE_GT_OBJECT_OBJECT_OBJECT>
1006ec4b4:     	str	x0, [sp, #0x40]
1006ec4b8:     	ldr	x0, [sp, #0x48]
1006ec4bc:     	ldr	x8, [x0]
1006ec4c0:     	subs	x8, x8, #0x1
1006ec4c4:     	str	x8, [x0]
1006ec4c8:     	b.eq	0x1006ec4e8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x434>
1006ec4cc:     	ldr	x8, [x25]
1006ec4d0:     	subs	x8, x8, #0x1
1006ec4d4:     	str	x8, [x25]
1006ec4d8:     	b.eq	0x1006ec504 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x450>
1006ec4dc:     	ldr	x25, [sp, #0x40]
1006ec4e0:     	cbnz	x25, 0x1006ec51c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x468>
1006ec4e4:     	b	0x1006ed3bc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1308>
1006ec4e8:     	ldr	x8, [x0, #0x8]
1006ec4ec:     	ldr	x8, [x8, #0x30]
1006ec4f0:     	blr	x8
1006ec4f4:     	ldr	x8, [x25]
1006ec4f8:     	subs	x8, x8, #0x1
1006ec4fc:     	str	x8, [x25]
1006ec500:     	b.ne	0x1006ec4dc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x428>
1006ec504:     	ldr	x8, [x25, #0x8]
1006ec508:     	ldr	x8, [x8, #0x30]
1006ec50c:     	mov	x0, x25
1006ec510:     	blr	x8
1006ec514:     	ldr	x25, [sp, #0x40]
1006ec518:     	cbz	x25, 0x1006ed3bc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1308>
1006ec51c:     	mov	x0, x25
1006ec520:     	bl	0x1006ebe90 <_CHECK_IF_TRUE>
1006ec524:     	cmp	w0, #0x1
1006ec528:     	b.eq	0x1006ec538 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x484>
1006ec52c:     	cmn	w0, #0x1
1006ec530:     	b.ne	0x1006ec574 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x4c0>
1006ec534:     	b	0x1006ed574 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x14c0>
1006ec538:     	ldr	x8, [x25]
1006ec53c:     	subs	x8, x8, #0x1
1006ec540:     	str	x8, [x25]
1006ec544:     	b.ne	0x1006ec558 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x4a4>
1006ec548:     	ldr	x8, [x25, #0x8]
1006ec54c:     	ldr	x8, [x8, #0x30]
1006ec550:     	mov	x0, x25
1006ec554:     	blr	x8
1006ec558:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ec55c:     	ldr	x2, [x8, #0x700]
1006ec560:     	mov	x0, x22
1006ec564:     	mov	x1, x21
1006ec568:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ec56c:     	mov	x25, x0
1006ec570:     	cbz	x0, 0x1006ed3bc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1308>
1006ec574:     	mov	x0, x25
1006ec578:     	bl	0x1006ebe90 <_CHECK_IF_TRUE>
1006ec57c:     	mov	x9, x25
1006ec580:     	mov	x25, x0
1006ec584:     	ldr	x8, [x9]
1006ec588:     	subs	x8, x8, #0x1
1006ec58c:     	str	x8, [x9]
1006ec590:     	b.ne	0x1006ec5a4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x4f0>
1006ec594:     	ldr	x8, [x9, #0x8]
1006ec598:     	ldr	x8, [x8, #0x30]
1006ec59c:     	mov	x0, x9
1006ec5a0:     	blr	x8
1006ec5a4:     	cbz	w25, 0x1006ed538 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1484>
1006ec5a8:     	cmn	w25, #0x1
1006ec5ac:     	b.eq	0x1006ed3bc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1308>
1006ec5b0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ec5b4:     	ldr	x2, [x8, #0x700]
1006ec5b8:     	mov	x0, x22
1006ec5bc:     	mov	x1, x21
1006ec5c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ec5c4:     	cbz	x0, 0x1006ed37c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x12c8>
1006ec5c8:     	mov	x25, x0
1006ec5cc:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ec5d0:     	ldr	x2, [x8, #0x730]
1006ec5d4:     	mov	x0, x22
1006ec5d8:     	mov	x1, x25
1006ec5dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ec5e0:     	ldr	x8, [x25]
1006ec5e4:     	subs	x8, x8, #0x1
1006ec5e8:     	str	x8, [x25]
1006ec5ec:     	b.ne	0x1006ec608 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x554>
1006ec5f0:     	ldr	x8, [x25, #0x8]
1006ec5f4:     	ldr	x8, [x8, #0x30]
1006ec5f8:     	str	x0, [sp, #0x48]
1006ec5fc:     	mov	x0, x25
1006ec600:     	blr	x8
1006ec604:     	ldr	x0, [sp, #0x48]
1006ec608:     	cbz	x0, 0x1006ed37c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x12c8>
1006ec60c:     	mov	x25, x0
1006ec610:     	mov	w8, #0x18               ; =24
1006ec614:     	str	w8, [x23, #0x28]
1006ec618:     	adrp	x9, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ec61c:     	add	x9, x9, #0x738
1006ec620:     	ldp	x8, x3, [x9]
1006ec624:     	add	x2, x8, #0x18
1006ec628:     	mov	x0, x22
1006ec62c:     	mov	x1, x25
1006ec630:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
1006ec634:     	ldr	x8, [x25]
1006ec638:     	subs	x8, x8, #0x1
1006ec63c:     	str	x8, [x25]
1006ec640:     	b.ne	0x1006ec65c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x5a8>
1006ec644:     	ldr	x8, [x25, #0x8]
1006ec648:     	ldr	x8, [x8, #0x30]
1006ec64c:     	str	x0, [sp, #0x48]
1006ec650:     	mov	x0, x25
1006ec654:     	blr	x8
1006ec658:     	ldr	x0, [sp, #0x48]
1006ec65c:     	cbz	x0, 0x1006ed37c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x12c8>
1006ec660:     	mov	x25, x0
1006ec664:     	bl	0x102497674 <_MAKE_UNPACK_ITERATOR>
1006ec668:     	mov	x9, x0
1006ec66c:     	ldr	x8, [x25]
1006ec670:     	subs	x8, x8, #0x1
1006ec674:     	str	x8, [x25]
1006ec678:     	b.ne	0x1006ec694 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x5e0>
1006ec67c:     	ldr	x8, [x25, #0x8]
1006ec680:     	ldr	x8, [x8, #0x30]
1006ec684:     	mov	x0, x25
1006ec688:     	mov	x25, x9
1006ec68c:     	blr	x8
1006ec690:     	mov	x9, x25
1006ec694:     	cbz	x9, 0x1006ed37c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x12c8>
1006ec698:     	mov	x25, x9
1006ec69c:     	sub	x1, x29, #0xc0
1006ec6a0:     	mov	x0, x22
1006ec6a4:     	mov	x2, x9
1006ec6a8:     	mov	w3, #0x0                ; =0
1006ec6ac:     	bl	0x1006eac34 <_UNPACK_NEXT>
1006ec6b0:     	str	x0, [sp, #0x40]
1006ec6b4:     	cbz	x0, 0x1006ed454 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x13a0>
1006ec6b8:     	sub	x1, x29, #0xc0
1006ec6bc:     	mov	x0, x22
1006ec6c0:     	mov	x2, x25
1006ec6c4:     	mov	w3, #0x1                ; =1
1006ec6c8:     	bl	0x1006eac34 <_UNPACK_NEXT>
1006ec6cc:     	str	x0, [sp, #0x48]
1006ec6d0:     	cbz	x0, 0x1006ed454 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x13a0>
1006ec6d4:     	sub	x1, x29, #0xc0
1006ec6d8:     	mov	x0, x22
1006ec6dc:     	mov	x2, x25
1006ec6e0:     	bl	0x1006eac9c <_UNPACK_ITERATOR_CHECK>
1006ec6e4:     	tbz	w0, #0x0, 0x1006ed458 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x13a4>
1006ec6e8:     	ldr	x8, [x25]
1006ec6ec:     	subs	x8, x8, #0x1
1006ec6f0:     	str	x8, [x25]
1006ec6f4:     	b.ne	0x1006ec708 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x654>
1006ec6f8:     	ldr	x8, [x25, #0x8]
1006ec6fc:     	ldr	x8, [x8, #0x30]
1006ec700:     	mov	x0, x25
1006ec704:     	blr	x8
1006ec708:     	ldr	x25, [sp, #0x40]
1006ec70c:     	ldr	x8, [x25]
1006ec710:     	add	x8, x8, #0x1
1006ec714:     	str	x8, [x25]
1006ec718:     	cbz	x27, 0x1006ec73c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x688>
1006ec71c:     	ldr	x8, [x27]
1006ec720:     	subs	x8, x8, #0x1
1006ec724:     	str	x8, [x27]
1006ec728:     	b.ne	0x1006ec73c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x688>
1006ec72c:     	ldr	x8, [x27, #0x8]
1006ec730:     	ldr	x8, [x8, #0x30]
1006ec734:     	mov	x0, x27
1006ec738:     	blr	x8
1006ec73c:     	ldr	x8, [x25]
1006ec740:     	subs	x8, x8, #0x1
1006ec744:     	str	x8, [x25]
1006ec748:     	b.ne	0x1006ec75c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x6a8>
1006ec74c:     	ldr	x8, [x25, #0x8]
1006ec750:     	ldr	x8, [x8, #0x30]
1006ec754:     	mov	x0, x25
1006ec758:     	blr	x8
1006ec75c:     	ldr	x27, [sp, #0x48]
1006ec760:     	ldr	x8, [x27]
1006ec764:     	add	x8, x8, #0x1
1006ec768:     	str	x8, [x27]
1006ec76c:     	cbz	x28, 0x1006ec790 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x6dc>
1006ec770:     	ldr	x8, [x28]
1006ec774:     	subs	x8, x8, #0x1
1006ec778:     	str	x8, [x28]
1006ec77c:     	b.ne	0x1006ec790 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x6dc>
1006ec780:     	ldr	x8, [x28, #0x8]
1006ec784:     	ldr	x8, [x8, #0x30]
1006ec788:     	mov	x0, x28
1006ec78c:     	blr	x8
1006ec790:     	ldr	x8, [x27]
1006ec794:     	subs	x8, x8, #0x1
1006ec798:     	str	x8, [x27]
1006ec79c:     	b.ne	0x1006ec7b0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x6fc>
1006ec7a0:     	ldr	x8, [x27, #0x8]
1006ec7a4:     	ldr	x8, [x8, #0x30]
1006ec7a8:     	mov	x0, x27
1006ec7ac:     	blr	x8
1006ec7b0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006ec7b4:     	add	x8, x8, #0xf78
1006ec7b8:     	ldr	x2, [x8, #0x260]
1006ec7bc:     	mov	x0, x22
1006ec7c0:     	mov	x1, x21
1006ec7c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ec7c8:     	cbz	x0, 0x1006ed5a4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x14f0>
1006ec7cc:     	mov	x25, x0
1006ec7d0:     	stur	x0, [x29, #-0x80]
1006ec7d4:     	mov	x0, x22
1006ec7d8:     	mov	x1, x27
1006ec7dc:     	bl	0x10256fa2c <_BUILTIN_LEN>
1006ec7e0:     	cbz	x0, 0x1006ed3ec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1338>
1006ec7e4:     	mov	x27, x0
1006ec7e8:     	sub	x0, x29, #0x80
1006ec7ec:     	mov	x1, x27
1006ec7f0:     	bl	0x10257daf0 <_INPLACE_OPERATION_SUB_OBJECT_LONG>
1006ec7f4:     	mov	x28, x0
1006ec7f8:     	ldr	x8, [x27]
1006ec7fc:     	subs	x8, x8, #0x1
1006ec800:     	str	x8, [x27]
1006ec804:     	b.ne	0x1006ec818 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x764>
1006ec808:     	ldr	x8, [x27, #0x8]
1006ec80c:     	ldr	x8, [x8, #0x30]
1006ec810:     	mov	x0, x27
1006ec814:     	blr	x8
1006ec818:     	tbz	w28, #0x0, 0x1006ed3ec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1338>
1006ec81c:     	ldur	x25, [x29, #-0x80]
1006ec820:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006ec824:     	add	x8, x8, #0xf78
1006ec828:     	ldr	x2, [x8, #0x260]
1006ec82c:     	mov	x0, x22
1006ec830:     	mov	x1, x21
1006ec834:     	mov	x3, x25
1006ec838:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006ec83c:     	tbz	w0, #0x0, 0x1006ed3ec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1338>
1006ec840:     	ldr	x8, [x25]
1006ec844:     	subs	x8, x8, #0x1
1006ec848:     	str	x8, [x25]
1006ec84c:     	ldr	x27, [sp, #0x48]
1006ec850:     	b.ne	0x1006ec864 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x7b0>
1006ec854:     	ldr	x8, [x25, #0x8]
1006ec858:     	ldr	x8, [x8, #0x30]
1006ec85c:     	mov	x0, x25
1006ec860:     	blr	x8
1006ec864:     	mov	x0, x22
1006ec868:     	bl	0x1006ed7dc <_CONSIDER_THREADING>
1006ec86c:     	mov	x28, x27
1006ec870:     	ldr	x9, [sp, #0x40]
1006ec874:     	mov	x10, x27
1006ec878:     	mov	x27, x9
1006ec87c:     	adrp	x25, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ec880:     	tbnz	w0, #0x0, 0x1006ec470 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x3bc>
1006ec884:     	ldr	q0, [x22, #0x60]
1006ec888:     	stur	q0, [x29, #-0xc0]
1006ec88c:     	ldr	x8, [x22, #0x70]
1006ec890:     	stur	x8, [x29, #-0xb0]
1006ec894:     	stp	xzr, xzr, [x22, #0x68]
1006ec898:     	str	xzr, [x22, #0x60]
1006ec89c:     	mov	w1, #0x17               ; =23
1006ec8a0:     	mov	x28, x10
1006ec8a4:     	mov	x27, x9
1006ec8a8:     	b	0x1006ec998 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8e4>
1006ec8ac:     	mov	x24, #0x0               ; =0
1006ec8b0:     	mov	x27, #0x0               ; =0
1006ec8b4:     	mov	x28, #0x0               ; =0
1006ec8b8:     	ldr	q0, [x22, #0x60]
1006ec8bc:     	stur	q0, [x29, #-0xc0]
1006ec8c0:     	ldr	x8, [x22, #0x70]
1006ec8c4:     	stur	x8, [x29, #-0xb0]
1006ec8c8:     	stp	xzr, xzr, [x22, #0x68]
1006ec8cc:     	str	xzr, [x22, #0x60]
1006ec8d0:     	str	x8, [sp, #0x90]
1006ec8d4:     	ldur	q0, [x29, #-0xc0]
1006ec8d8:     	str	q0, [sp, #0x80]
1006ec8dc:     	mov	w25, #0x13              ; =19
1006ec8e0:     	ldr	q0, [sp, #0x80]
1006ec8e4:     	stur	q0, [x29, #-0xc0]
1006ec8e8:     	mov	x26, x8
1006ec8ec:     	stur	x8, [x29, #-0xb0]
1006ec8f0:     	cbnz	x8, 0x1006ecd48 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xc94>
1006ec8f4:     	mov	x0, x23
1006ec8f8:     	mov	x1, x25
1006ec8fc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ec900:     	ldur	x8, [x29, #-0xb0]
1006ec904:     	cbnz	x8, 0x1006ecd78 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xcc4>
1006ec908:     	b	0x1006ecda0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xcec>
1006ec90c:     	ldr	x8, [x24, #0x8]
1006ec910:     	ldr	x8, [x8, #0x30]
1006ec914:     	mov	x25, x0
1006ec918:     	mov	x0, x24
1006ec91c:     	blr	x8
1006ec920:     	mov	x0, x25
1006ec924:     	cbnz	x25, 0x1006ec23c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x188>
1006ec928:     	mov	x8, x22
1006ec92c:     	ldr	x9, [x8, #0x60]!
1006ec930:     	stur	x9, [x29, #-0xc0]
1006ec934:     	mov	x24, #0x0               ; =0
1006ec938:     	mov	x27, #0x0               ; =0
1006ec93c:     	mov	x28, #0x0               ; =0
1006ec940:     	str	xzr, [sp, #0x58]
1006ec944:     	ldp	x9, x10, [x22, #0x68]
1006ec948:     	stp	x9, x10, [x29, #-0xb8]
1006ec94c:     	stp	xzr, xzr, [x8, #0x8]
1006ec950:     	str	xzr, [x8]
1006ec954:     	mov	w25, #0x13              ; =19
1006ec958:     	b	0x1006eccb4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xc00>
1006ec95c:     	mov	x8, x22
1006ec960:     	ldr	x9, [x8, #0x60]!
1006ec964:     	stur	x9, [x29, #-0xc0]
1006ec968:     	ldr	x0, [sp, #0x50]
1006ec96c:     	b	0x1006ec934 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x880>
1006ec970:     	mov	x24, #0x0               ; =0
1006ec974:     	mov	x28, #0x0               ; =0
1006ec978:     	mov	x27, #0x0               ; =0
1006ec97c:     	ldr	q0, [x22, #0x60]
1006ec980:     	stur	q0, [x29, #-0xc0]
1006ec984:     	ldr	x8, [x22, #0x70]
1006ec988:     	stur	x8, [x29, #-0xb0]
1006ec98c:     	stp	xzr, xzr, [x22, #0x68]
1006ec990:     	str	xzr, [x22, #0x60]
1006ec994:     	mov	w1, #0x14               ; =20
1006ec998:     	ldur	q0, [x29, #-0xc0]
1006ec99c:     	str	q0, [sp, #0xc0]
1006ec9a0:     	ldur	x8, [x29, #-0xb0]
1006ec9a4:     	str	x8, [sp, #0xd0]
1006ec9a8:     	stp	xzr, xzr, [x29, #-0xb8]
1006ec9ac:     	stur	xzr, [x29, #-0xc0]
1006ec9b0:     	ldr	x9, [x22, #0x140]
1006ec9b4:     	cbz	x9, 0x1006ec9c4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x910>
1006ec9b8:     	ldr	x8, [x9]
1006ec9bc:     	add	x8, x8, #0x1
1006ec9c0:     	str	x8, [x9]
1006ec9c4:     	str	x9, [sp, #0x48]
1006ec9c8:     	ldr	x25, [sp, #0xd0]
1006ec9cc:     	mov	x0, x23
1006ec9d0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ec9d4:     	cbz	x25, 0x1006ec9e8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x934>
1006ec9d8:     	str	x25, [x0, #0x10]
1006ec9dc:     	ldr	x8, [x25]
1006ec9e0:     	add	x8, x8, #0x1
1006ec9e4:     	str	x8, [x25]
1006ec9e8:     	ldr	x8, [sp, #0xd0]
1006ec9ec:     	cbz	x8, 0x1006eca18 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x964>
1006ec9f0:     	ldr	x9, [x8]
1006ec9f4:     	subs	x9, x9, #0x1
1006ec9f8:     	str	x9, [x8]
1006ec9fc:     	b.ne	0x1006eca18 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x964>
1006eca00:     	ldr	x9, [x8, #0x8]
1006eca04:     	ldr	x9, [x9, #0x30]
1006eca08:     	mov	x25, x0
1006eca0c:     	mov	x0, x8
1006eca10:     	blr	x9
1006eca14:     	mov	x0, x25
1006eca18:     	str	x0, [sp, #0xd0]
1006eca1c:     	add	x1, sp, #0xc0
1006eca20:     	mov	x0, x22
1006eca24:     	bl	0x1006ebc1c <_PUBLISH_CURRENT_EXCEPTION>
1006eca28:     	ldr	x8, [x22, #0x140]
1006eca2c:     	ldr	x1, [x8, #0x8]
1006eca30:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006eca34:     	ldr	x8, [x8, #0xc0]
1006eca38:     	ldr	x2, [x8]
1006eca3c:     	mov	x0, x22
1006eca40:     	bl	0x1006ebd5c <_EXCEPTION_MATCH_BOOL>
1006eca44:     	str	w0, [sp, #0x40]
1006eca48:     	cbz	w0, 0x1006ecc0c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb58>
1006eca4c:     	ldr	x8, [x22, #0x140]
1006eca50:     	ldr	x9, [x8, #0x8]
1006eca54:     	ldr	x10, [x8, #0x28]
1006eca58:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006eca5c:     	ldr	x11, [x11, #0x388]
1006eca60:     	cmp	x10, #0x0
1006eca64:     	csel	x10, x11, x10, eq
1006eca68:     	mov	w11, #0x13              ; =19
1006eca6c:     	str	w11, [x23, #0x28]
1006eca70:     	stp	x9, x8, [x29, #-0xa0]
1006eca74:     	stur	x10, [x29, #-0x90]
1006eca78:     	sub	x2, x29, #0xa0
1006eca7c:     	mov	x0, x22
1006eca80:     	ldr	x1, [sp, #0x58]
1006eca84:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006eca88:     	cbz	x0, 0x1006ecbec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb38>
1006eca8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006eca90:     	ldr	x8, [x8, #0x3a0]
1006eca94:     	cmp	x0, x8
1006eca98:     	b.eq	0x1006ecbc0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb0c>
1006eca9c:     	mov	w25, #0x0               ; =0
1006ecaa0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ecaa4:     	ldr	x8, [x8, #0x380]
1006ecaa8:     	cmp	x0, x8
1006ecaac:     	b.eq	0x1006ecbc4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb10>
1006ecab0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ecab4:     	ldr	x8, [x8, #0x388]
1006ecab8:     	cmp	x0, x8
1006ecabc:     	b.eq	0x1006ecbc4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb10>
1006ecac0:     	ldr	x8, [x0, #0x8]
1006ecac4:     	ldr	x9, [x8, #0x60]
1006ecac8:     	cbz	x9, 0x1006ecb7c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xac8>
1006ecacc:     	ldr	x9, [x9, #0x48]
1006ecad0:     	cbz	x9, 0x1006ecb7c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xac8>
1006ecad4:     	str	x0, [sp, #0x38]
1006ecad8:     	blr	x9
1006ecadc:     	sxtw	x0, w0
1006ecae0:     	b	0x1006ecbb0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xafc>
1006ecae4:     	ldr	q0, [x22, #0x60]
1006ecae8:     	stur	q0, [x29, #-0xc0]
1006ecaec:     	ldr	x8, [x22, #0x70]
1006ecaf0:     	stur	x8, [x29, #-0xb0]
1006ecaf4:     	stp	xzr, xzr, [x22, #0x68]
1006ecaf8:     	str	xzr, [x22, #0x60]
1006ecafc:     	ldur	q0, [x29, #-0xc0]
1006ecb00:     	stur	q0, [x29, #-0x80]
1006ecb04:     	ldur	x8, [x29, #-0xb0]
1006ecb08:     	stur	x8, [x29, #-0x70]
1006ecb0c:     	stp	xzr, xzr, [x29, #-0xb8]
1006ecb10:     	stur	xzr, [x29, #-0xc0]
1006ecb14:     	ldr	x8, [x25]
1006ecb18:     	subs	x8, x8, #0x1
1006ecb1c:     	str	x8, [x25]
1006ecb20:     	b.ne	0x1006ecb34 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xa80>
1006ecb24:     	ldr	x8, [x25, #0x8]
1006ecb28:     	ldr	x8, [x8, #0x30]
1006ecb2c:     	mov	x0, x25
1006ecb30:     	blr	x8
1006ecb34:     	mov	x28, #0x0               ; =0
1006ecb38:     	mov	x27, #0x0               ; =0
1006ecb3c:     	ldur	q0, [x29, #-0x80]
1006ecb40:     	stur	q0, [x29, #-0xc0]
1006ecb44:     	ldur	x8, [x29, #-0x70]
1006ecb48:     	stur	x8, [x29, #-0xb0]
1006ecb4c:     	mov	w1, #0x15               ; =21
1006ecb50:     	b	0x1006ec998 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8e4>
1006ecb54:     	mov	x28, #0x0               ; =0
1006ecb58:     	mov	x27, #0x0               ; =0
1006ecb5c:     	ldr	q0, [x22, #0x60]
1006ecb60:     	stur	q0, [x29, #-0xc0]
1006ecb64:     	ldr	x8, [x22, #0x70]
1006ecb68:     	stur	x8, [x29, #-0xb0]
1006ecb6c:     	stp	xzr, xzr, [x22, #0x68]
1006ecb70:     	str	xzr, [x22, #0x60]
1006ecb74:     	mov	w1, #0x15               ; =21
1006ecb78:     	b	0x1006ec998 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8e4>
1006ecb7c:     	ldr	x9, [x8, #0x70]
1006ecb80:     	cbz	x9, 0x1006ecb98 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xae4>
1006ecb84:     	ldr	x9, [x9]
1006ecb88:     	cbz	x9, 0x1006ecb98 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xae4>
1006ecb8c:     	str	x0, [sp, #0x38]
1006ecb90:     	blr	x9
1006ecb94:     	b	0x1006ecbb0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xafc>
1006ecb98:     	ldr	x8, [x8, #0x68]
1006ecb9c:     	cbz	x8, 0x1006ecbc0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb0c>
1006ecba0:     	ldr	x8, [x8]
1006ecba4:     	cbz	x8, 0x1006ecbc0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb0c>
1006ecba8:     	str	x0, [sp, #0x38]
1006ecbac:     	blr	x8
1006ecbb0:     	cmp	x0, #0x0
1006ecbb4:     	b.le	0x1006ed2d8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1224>
1006ecbb8:     	mov	w25, #0x1               ; =1
1006ecbbc:     	b	0x1006ed2dc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1228>
1006ecbc0:     	mov	w25, #0x1               ; =1
1006ecbc4:     	ldr	x8, [x0]
1006ecbc8:     	subs	x8, x8, #0x1
1006ecbcc:     	str	x8, [x0]
1006ecbd0:     	b.ne	0x1006ecbe0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb2c>
1006ecbd4:     	ldr	x8, [x0, #0x8]
1006ecbd8:     	ldr	x8, [x8, #0x30]
1006ecbdc:     	blr	x8
1006ecbe0:     	cbz	w25, 0x1006ecc0c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb58>
1006ecbe4:     	cmn	w25, #0x1
1006ecbe8:     	b.ne	0x1006ed0c0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x100c>
1006ecbec:     	ldr	q0, [x22, #0x60]
1006ecbf0:     	stur	q0, [x29, #-0xc0]
1006ecbf4:     	ldr	x8, [x22, #0x70]
1006ecbf8:     	stur	x8, [x29, #-0xb0]
1006ecbfc:     	stp	xzr, xzr, [x22, #0x68]
1006ecc00:     	str	xzr, [x22, #0x60]
1006ecc04:     	mov	w25, #0x13              ; =19
1006ecc08:     	b	0x1006ecc3c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb88>
1006ecc0c:     	sub	x1, x29, #0xc0
1006ecc10:     	mov	x0, x22
1006ecc14:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006ecc18:     	tbz	w0, #0x0, 0x1006ed3dc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1328>
1006ecc1c:     	mov	w25, #0x0               ; =0
1006ecc20:     	ldur	x8, [x29, #-0xb0]
1006ecc24:     	cbz	x8, 0x1006ecc3c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb88>
1006ecc28:     	ldr	x9, [x8, #0x18]
1006ecc2c:     	cmp	x9, x23
1006ecc30:     	b.ne	0x1006ecc3c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb88>
1006ecc34:     	ldr	w8, [x8, #0x24]
1006ecc38:     	str	w8, [x23, #0x28]
1006ecc3c:     	ldur	q0, [x29, #-0xc0]
1006ecc40:     	stur	q0, [x29, #-0xa0]
1006ecc44:     	ldur	x8, [x29, #-0xb0]
1006ecc48:     	stur	x8, [x29, #-0x90]
1006ecc4c:     	stp	xzr, xzr, [x29, #-0xb8]
1006ecc50:     	stur	xzr, [x29, #-0xc0]
1006ecc54:     	ldr	x0, [x22, #0x140]
1006ecc58:     	ldr	x8, [sp, #0x48]
1006ecc5c:     	str	x8, [x22, #0x140]
1006ecc60:     	cbz	x0, 0x1006ecc80 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xbcc>
1006ecc64:     	ldr	x8, [x0]
1006ecc68:     	subs	x8, x8, #0x1
1006ecc6c:     	str	x8, [x0]
1006ecc70:     	b.ne	0x1006ecc80 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xbcc>
1006ecc74:     	ldr	x8, [x0, #0x8]
1006ecc78:     	ldr	x8, [x8, #0x30]
1006ecc7c:     	blr	x8
1006ecc80:     	ldur	q0, [x29, #-0xa0]
1006ecc84:     	str	q0, [sp, #0xa0]
1006ecc88:     	ldur	x8, [x29, #-0x90]
1006ecc8c:     	str	x8, [sp, #0xb0]
1006ecc90:     	stp	xzr, xzr, [x29, #-0xb8]
1006ecc94:     	stur	xzr, [x29, #-0xc0]
1006ecc98:     	ldr	w8, [sp, #0x40]
1006ecc9c:     	cbz	w8, 0x1006ed080 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xfcc>
1006ecca0:     	ldur	q0, [x29, #-0xa0]
1006ecca4:     	stur	q0, [x29, #-0xc0]
1006ecca8:     	ldur	x8, [x29, #-0x90]
1006eccac:     	stur	x8, [x29, #-0xb0]
1006eccb0:     	ldr	x0, [sp, #0x50]
1006eccb4:     	ldur	q0, [x29, #-0xc0]
1006eccb8:     	str	q0, [sp, #0x80]
1006eccbc:     	ldur	x8, [x29, #-0xb0]
1006eccc0:     	str	x8, [sp, #0x90]
1006eccc4:     	stp	xzr, xzr, [x29, #-0xb8]
1006eccc8:     	stur	xzr, [x29, #-0xc0]
1006ecccc:     	ldr	x8, [x26]
1006eccd0:     	subs	x8, x8, #0x1
1006eccd4:     	str	x8, [x26]
1006eccd8:     	b.ne	0x1006ecd08 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xc54>
1006eccdc:     	ldr	x8, [x26, #0x8]
1006ecce0:     	ldr	x8, [x8, #0x30]
1006ecce4:     	mov	x9, x26
1006ecce8:     	mov	x26, x24
1006eccec:     	mov	x24, x20
1006eccf0:     	mov	x20, x0
1006eccf4:     	mov	x0, x9
1006eccf8:     	blr	x8
1006eccfc:     	mov	x0, x20
1006ecd00:     	mov	x20, x24
1006ecd04:     	mov	x24, x26
1006ecd08:     	cbz	x0, 0x1006ecd1c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xc68>
1006ecd0c:     	ldr	x8, [x0]
1006ecd10:     	subs	x8, x8, #0x1
1006ecd14:     	str	x8, [x0]
1006ecd18:     	b.eq	0x1006ed044 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xf90>
1006ecd1c:     	ldr	x0, [sp, #0x58]
1006ecd20:     	cbz	x0, 0x1006ecd34 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xc80>
1006ecd24:     	ldr	x8, [x0]
1006ecd28:     	subs	x8, x8, #0x1
1006ecd2c:     	str	x8, [x0]
1006ecd30:     	b.eq	0x1006ed05c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xfa8>
1006ecd34:     	ldr	q0, [sp, #0x80]
1006ecd38:     	stur	q0, [x29, #-0xc0]
1006ecd3c:     	ldr	x26, [sp, #0x90]
1006ecd40:     	stur	x26, [x29, #-0xb0]
1006ecd44:     	cbz	x26, 0x1006ec8f4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x840>
1006ecd48:     	ldr	x8, [x26, #0x18]
1006ecd4c:     	cmp	x8, x23
1006ecd50:     	b.eq	0x1006ecda4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xcf0>
1006ecd54:     	mov	x0, x23
1006ecd58:     	mov	x1, x25
1006ecd5c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ecd60:     	str	x26, [x0, #0x10]
1006ecd64:     	ldr	x8, [x26]
1006ecd68:     	add	x8, x8, #0x1
1006ecd6c:     	str	x8, [x26]
1006ecd70:     	ldur	x8, [x29, #-0xb0]
1006ecd74:     	cbz	x8, 0x1006ecda0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xcec>
1006ecd78:     	ldr	x9, [x8]
1006ecd7c:     	subs	x9, x9, #0x1
1006ecd80:     	str	x9, [x8]
1006ecd84:     	b.ne	0x1006ecda0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xcec>
1006ecd88:     	ldr	x9, [x8, #0x8]
1006ecd8c:     	ldr	x9, [x9, #0x30]
1006ecd90:     	mov	x25, x0
1006ecd94:     	mov	x0, x8
1006ecd98:     	blr	x9
1006ecd9c:     	mov	x0, x25
1006ecda0:     	stur	x0, [x29, #-0xb0]
1006ecda4:     	stp	x27, x28, [sp, #0x20]
1006ecda8:     	stp	x19, x24, [sp, #0x10]
1006ecdac:     	stp	x21, x20, [sp]
1006ecdb0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006ecdb4:     	add	x1, x1, #0xd69
1006ecdb8:     	mov	x0, x23
1006ecdbc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006ecdc0:     	adrp	x25, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ecdc4:     	ldr	x0, [x25, #0x6d0]
1006ecdc8:     	cmp	x23, x0
1006ecdcc:     	b.ne	0x1006ecdf0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xd3c>
1006ecdd0:     	ldr	x8, [x0]
1006ecdd4:     	subs	x8, x8, #0x1
1006ecdd8:     	str	x8, [x0]
1006ecddc:     	b.ne	0x1006ecdec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xd38>
1006ecde0:     	ldr	x8, [x0, #0x8]
1006ecde4:     	ldr	x8, [x8, #0x30]
1006ecde8:     	blr	x8
1006ecdec:     	str	xzr, [x25, #0x6d0]
1006ecdf0:     	ldr	x8, [x22, #0x38]
1006ecdf4:     	ldr	x9, [x8, #0x8]
1006ecdf8:     	ldp	x23, x9, [x9, #0x28]
1006ecdfc:     	str	x9, [x8, #0x8]
1006ece00:     	mov	w8, #-0x1               ; =-1
1006ece04:     	str	w8, [x23, #0x40]
1006ece08:     	ldr	x0, [x23, #0x10]
1006ece0c:     	cbz	x0, 0x1006ece24 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xd70>
1006ece10:     	str	xzr, [x23, #0x10]
1006ece14:     	ldr	x8, [x0]
1006ece18:     	subs	x8, x8, #0x1
1006ece1c:     	str	x8, [x0]
1006ece20:     	b.eq	0x1006ed024 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xf70>
1006ece24:     	ldr	x8, [x23]
1006ece28:     	subs	x8, x8, #0x1
1006ece2c:     	str	x8, [x23]
1006ece30:     	b.ne	0x1006ece44 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xd90>
1006ece34:     	ldr	x8, [x23, #0x8]
1006ece38:     	ldr	x8, [x8, #0x30]
1006ece3c:     	mov	x0, x23
1006ece40:     	blr	x8
1006ece44:     	str	xzr, [x23, #0x88]
1006ece48:     	ldur	q0, [x29, #-0xc0]
1006ece4c:     	str	q0, [sp, #0x60]
1006ece50:     	ldur	x8, [x29, #-0xb0]
1006ece54:     	str	x8, [sp, #0x70]
1006ece58:     	stp	xzr, xzr, [x29, #-0xc0]
1006ece5c:     	stur	xzr, [x29, #-0xb0]
1006ece60:     	cbz	x24, 0x1006ece84 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xdd0>
1006ece64:     	ldr	x8, [x24]
1006ece68:     	subs	x8, x8, #0x1
1006ece6c:     	str	x8, [x24]
1006ece70:     	b.ne	0x1006ece84 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xdd0>
1006ece74:     	ldr	x8, [x24, #0x8]
1006ece78:     	ldr	x8, [x8, #0x30]
1006ece7c:     	mov	x0, x24
1006ece80:     	blr	x8
1006ece84:     	cbz	x27, 0x1006ecea8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xdf4>
1006ece88:     	ldr	x8, [x27]
1006ece8c:     	subs	x8, x8, #0x1
1006ece90:     	str	x8, [x27]
1006ece94:     	b.ne	0x1006ecea8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xdf4>
1006ece98:     	ldr	x8, [x27, #0x8]
1006ece9c:     	ldr	x8, [x8, #0x30]
1006ecea0:     	mov	x0, x27
1006ecea4:     	blr	x8
1006ecea8:     	cbz	x28, 0x1006ececc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xe18>
1006eceac:     	ldr	x8, [x28]
1006eceb0:     	subs	x8, x8, #0x1
1006eceb4:     	str	x8, [x28]
1006eceb8:     	b.ne	0x1006ececc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xe18>
1006ecebc:     	ldr	x8, [x28, #0x8]
1006ecec0:     	ldr	x8, [x8, #0x30]
1006ecec4:     	mov	x0, x28
1006ecec8:     	blr	x8
1006ececc:     	ldr	q0, [sp, #0x60]
1006eced0:     	stur	q0, [x29, #-0xc0]
1006eced4:     	ldr	x8, [sp, #0x70]
1006eced8:     	stur	x8, [x29, #-0xb0]
1006ecedc:     	ldr	x8, [x21]
1006ecee0:     	subs	x8, x8, #0x1
1006ecee4:     	str	x8, [x21]
1006ecee8:     	b.eq	0x1006ecfd0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xf1c>
1006eceec:     	ldr	x8, [x20]
1006ecef0:     	subs	x8, x8, #0x1
1006ecef4:     	str	x8, [x20]
1006ecef8:     	b.eq	0x1006ecff0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xf3c>
1006ecefc:     	ldr	x8, [x19]
1006ecf00:     	subs	x8, x8, #0x1
1006ecf04:     	str	x8, [x19]
1006ecf08:     	b.eq	0x1006ed010 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xf5c>
1006ecf0c:     	ldur	x8, [x29, #-0xb0]
1006ecf10:     	ldp	x0, x20, [x22, #0x60]
1006ecf14:     	ldr	x19, [x22, #0x70]
1006ecf18:     	ldur	q0, [x29, #-0xc0]
1006ecf1c:     	str	q0, [x22, #0x60]
1006ecf20:     	str	x8, [x22, #0x70]
1006ecf24:     	cbz	x0, 0x1006ecf44 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xe90>
1006ecf28:     	ldr	x8, [x0]
1006ecf2c:     	subs	x8, x8, #0x1
1006ecf30:     	str	x8, [x0]
1006ecf34:     	b.ne	0x1006ecf44 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xe90>
1006ecf38:     	ldr	x8, [x0, #0x8]
1006ecf3c:     	ldr	x8, [x8, #0x30]
1006ecf40:     	blr	x8
1006ecf44:     	cbz	x20, 0x1006ecf68 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xeb4>
1006ecf48:     	ldr	x8, [x20]
1006ecf4c:     	subs	x8, x8, #0x1
1006ecf50:     	str	x8, [x20]
1006ecf54:     	b.ne	0x1006ecf68 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xeb4>
1006ecf58:     	ldr	x8, [x20, #0x8]
1006ecf5c:     	ldr	x8, [x8, #0x30]
1006ecf60:     	mov	x0, x20
1006ecf64:     	blr	x8
1006ecf68:     	mov	x0, #0x0                ; =0
1006ecf6c:     	cbz	x19, 0x1006ecf98 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xee4>
1006ecf70:     	ldr	x8, [x19]
1006ecf74:     	subs	x8, x8, #0x1
1006ecf78:     	str	x8, [x19]
1006ecf7c:     	b.ne	0x1006ecf98 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xee4>
1006ecf80:     	ldr	x8, [x19, #0x8]
1006ecf84:     	ldr	x8, [x8, #0x30]
1006ecf88:     	mov	x20, x0
1006ecf8c:     	mov	x0, x19
1006ecf90:     	blr	x8
1006ecf94:     	mov	x0, x20
1006ecf98:     	ldur	x8, [x29, #-0x60]
1006ecf9c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ecfa0:     	ldr	x9, [x9, #0x10]
1006ecfa4:     	ldr	x9, [x9]
1006ecfa8:     	cmp	x9, x8
1006ecfac:     	b.ne	0x1006ed5e4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1530>
1006ecfb0:     	ldp	x29, x30, [sp, #0x1c0]
1006ecfb4:     	ldp	x20, x19, [sp, #0x1b0]
1006ecfb8:     	ldp	x22, x21, [sp, #0x1a0]
1006ecfbc:     	ldp	x24, x23, [sp, #0x190]
1006ecfc0:     	ldp	x26, x25, [sp, #0x180]
1006ecfc4:     	ldp	x28, x27, [sp, #0x170]
1006ecfc8:     	add	sp, sp, #0x1d0
1006ecfcc:     	ret
1006ecfd0:     	ldr	x8, [x21, #0x8]
1006ecfd4:     	ldr	x8, [x8, #0x30]
1006ecfd8:     	mov	x0, x21
1006ecfdc:     	blr	x8
1006ecfe0:     	ldr	x8, [x20]
1006ecfe4:     	subs	x8, x8, #0x1
1006ecfe8:     	str	x8, [x20]
1006ecfec:     	b.ne	0x1006ecefc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xe48>
1006ecff0:     	ldr	x8, [x20, #0x8]
1006ecff4:     	ldr	x8, [x8, #0x30]
1006ecff8:     	mov	x0, x20
1006ecffc:     	blr	x8
1006ed000:     	ldr	x8, [x19]
1006ed004:     	subs	x8, x8, #0x1
1006ed008:     	str	x8, [x19]
1006ed00c:     	b.ne	0x1006ecf0c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xe58>
1006ed010:     	ldr	x8, [x19, #0x8]
1006ed014:     	ldr	x8, [x8, #0x30]
1006ed018:     	mov	x0, x19
1006ed01c:     	blr	x8
1006ed020:     	b	0x1006ecf0c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xe58>
1006ed024:     	ldr	x8, [x0, #0x8]
1006ed028:     	ldr	x8, [x8, #0x30]
1006ed02c:     	blr	x8
1006ed030:     	ldr	x8, [x23]
1006ed034:     	subs	x8, x8, #0x1
1006ed038:     	str	x8, [x23]
1006ed03c:     	b.ne	0x1006ece44 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xd90>
1006ed040:     	b	0x1006ece34 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xd80>
1006ed044:     	ldr	x8, [x0, #0x8]
1006ed048:     	ldr	x8, [x8, #0x30]
1006ed04c:     	blr	x8
1006ed050:     	ldr	x0, [sp, #0x58]
1006ed054:     	cbnz	x0, 0x1006ecd24 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xc70>
1006ed058:     	b	0x1006ecd34 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xc80>
1006ed05c:     	ldr	x8, [x0, #0x8]
1006ed060:     	ldr	x8, [x8, #0x30]
1006ed064:     	blr	x8
1006ed068:     	ldr	q0, [sp, #0x80]
1006ed06c:     	stur	q0, [x29, #-0xc0]
1006ed070:     	ldr	x26, [sp, #0x90]
1006ed074:     	stur	x26, [x29, #-0xb0]
1006ed078:     	cbnz	x26, 0x1006ecd48 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xc94>
1006ed07c:     	b	0x1006ec8f4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x840>
1006ed080:     	mov	w8, #0x13               ; =19
1006ed084:     	str	w8, [x23, #0x28]
1006ed088:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ed08c:     	ldr	x2, [x8, #0x718]
1006ed090:     	mov	x0, x22
1006ed094:     	ldr	x1, [sp, #0x58]
1006ed098:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006ed09c:     	cbz	x0, 0x1006ed148 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1094>
1006ed0a0:     	ldr	x8, [x0]
1006ed0a4:     	subs	x8, x8, #0x1
1006ed0a8:     	str	x8, [x0]
1006ed0ac:     	b.ne	0x1006ecca0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xbec>
1006ed0b0:     	ldr	x8, [x0, #0x8]
1006ed0b4:     	ldr	x8, [x8, #0x30]
1006ed0b8:     	blr	x8
1006ed0bc:     	b	0x1006ecca0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xbec>
1006ed0c0:     	ldr	x0, [x22, #0x140]
1006ed0c4:     	ldr	x8, [sp, #0x48]
1006ed0c8:     	str	x8, [x22, #0x140]
1006ed0cc:     	cbz	x0, 0x1006ed0ec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1038>
1006ed0d0:     	ldr	x8, [x0]
1006ed0d4:     	subs	x8, x8, #0x1
1006ed0d8:     	str	x8, [x0]
1006ed0dc:     	b.ne	0x1006ed0ec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1038>
1006ed0e0:     	ldr	x8, [x0, #0x8]
1006ed0e4:     	ldr	x8, [x8, #0x30]
1006ed0e8:     	blr	x8
1006ed0ec:     	ldr	x0, [x22, #0x38]
1006ed0f0:     	bl	0x1006e9fa0 <_popFrameStack>
1006ed0f4:     	ldr	x8, [x26]
1006ed0f8:     	subs	x8, x8, #0x1
1006ed0fc:     	str	x8, [x26]
1006ed100:     	b.eq	0x1006ed170 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x10bc>
1006ed104:     	ldr	x0, [sp, #0x50]
1006ed108:     	ldr	x8, [x0]
1006ed10c:     	subs	x8, x8, #0x1
1006ed110:     	str	x8, [x0]
1006ed114:     	b.eq	0x1006ed194 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x10e0>
1006ed118:     	ldr	x0, [sp, #0x58]
1006ed11c:     	ldr	x8, [x0]
1006ed120:     	subs	x8, x8, #0x1
1006ed124:     	str	x8, [x0]
1006ed128:     	b.eq	0x1006ed1b4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1100>
1006ed12c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ed130:     	ldr	x8, [x8, #0x388]
1006ed134:     	ldr	x9, [x8]
1006ed138:     	add	x9, x9, #0x1
1006ed13c:     	str	x9, [x8]
1006ed140:     	cbnz	x24, 0x1006ed1d8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1124>
1006ed144:     	b	0x1006ed1f8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1144>
1006ed148:     	ldr	q0, [x22, #0x60]
1006ed14c:     	stur	q0, [x29, #-0xc0]
1006ed150:     	ldr	x8, [x22, #0x70]
1006ed154:     	stur	x8, [x29, #-0xb0]
1006ed158:     	stp	xzr, xzr, [x22, #0x68]
1006ed15c:     	str	xzr, [x22, #0x60]
1006ed160:     	add	x0, sp, #0xa0
1006ed164:     	bl	0x1006ebf50 <_RELEASE_ERROR_OCCURRED_STATE>
1006ed168:     	mov	w25, #0x13              ; =19
1006ed16c:     	b	0x1006eccb0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xbfc>
1006ed170:     	ldr	x8, [x26, #0x8]
1006ed174:     	ldr	x8, [x8, #0x30]
1006ed178:     	mov	x0, x26
1006ed17c:     	blr	x8
1006ed180:     	ldr	x0, [sp, #0x50]
1006ed184:     	ldr	x8, [x0]
1006ed188:     	subs	x8, x8, #0x1
1006ed18c:     	str	x8, [x0]
1006ed190:     	b.ne	0x1006ed118 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1064>
1006ed194:     	ldr	x8, [x0, #0x8]
1006ed198:     	ldr	x8, [x8, #0x30]
1006ed19c:     	blr	x8
1006ed1a0:     	ldr	x0, [sp, #0x58]
1006ed1a4:     	ldr	x8, [x0]
1006ed1a8:     	subs	x8, x8, #0x1
1006ed1ac:     	str	x8, [x0]
1006ed1b0:     	b.ne	0x1006ed12c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1078>
1006ed1b4:     	ldr	x8, [x0, #0x8]
1006ed1b8:     	ldr	x8, [x8, #0x30]
1006ed1bc:     	blr	x8
1006ed1c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ed1c4:     	ldr	x8, [x8, #0x388]
1006ed1c8:     	ldr	x9, [x8]
1006ed1cc:     	add	x9, x9, #0x1
1006ed1d0:     	str	x9, [x8]
1006ed1d4:     	cbz	x24, 0x1006ed1f8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1144>
1006ed1d8:     	ldr	x8, [x24]
1006ed1dc:     	subs	x8, x8, #0x1
1006ed1e0:     	str	x8, [x24]
1006ed1e4:     	b.ne	0x1006ed1f8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1144>
1006ed1e8:     	ldr	x8, [x24, #0x8]
1006ed1ec:     	ldr	x8, [x8, #0x30]
1006ed1f0:     	mov	x0, x24
1006ed1f4:     	blr	x8
1006ed1f8:     	cbz	x27, 0x1006ed21c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1168>
1006ed1fc:     	ldr	x8, [x27]
1006ed200:     	subs	x8, x8, #0x1
1006ed204:     	str	x8, [x27]
1006ed208:     	b.ne	0x1006ed21c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1168>
1006ed20c:     	ldr	x8, [x27, #0x8]
1006ed210:     	ldr	x8, [x8, #0x30]
1006ed214:     	mov	x0, x27
1006ed218:     	blr	x8
1006ed21c:     	cbz	x28, 0x1006ed240 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x118c>
1006ed220:     	ldr	x8, [x28]
1006ed224:     	subs	x8, x8, #0x1
1006ed228:     	str	x8, [x28]
1006ed22c:     	b.ne	0x1006ed240 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x118c>
1006ed230:     	ldr	x8, [x28, #0x8]
1006ed234:     	ldr	x8, [x8, #0x30]
1006ed238:     	mov	x0, x28
1006ed23c:     	blr	x8
1006ed240:     	ldr	x8, [x21]
1006ed244:     	subs	x8, x8, #0x1
1006ed248:     	str	x8, [x21]
1006ed24c:     	b.ne	0x1006ed260 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x11ac>
1006ed250:     	ldr	x8, [x21, #0x8]
1006ed254:     	ldr	x8, [x8, #0x30]
1006ed258:     	mov	x0, x21
1006ed25c:     	blr	x8
1006ed260:     	ldr	x8, [x20]
1006ed264:     	subs	x8, x8, #0x1
1006ed268:     	str	x8, [x20]
1006ed26c:     	b.ne	0x1006ed280 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x11cc>
1006ed270:     	ldr	x8, [x20, #0x8]
1006ed274:     	ldr	x8, [x8, #0x30]
1006ed278:     	mov	x0, x20
1006ed27c:     	blr	x8
1006ed280:     	ldr	x8, [x19]
1006ed284:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ed288:     	ldr	x0, [x0, #0x388]
1006ed28c:     	subs	x8, x8, #0x1
1006ed290:     	str	x8, [x19]
1006ed294:     	b.ne	0x1006ecf98 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xee4>
1006ed298:     	b	0x1006ecf80 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xecc>
1006ed29c:     	ldr	q0, [x22, #0x60]
1006ed2a0:     	stur	q0, [x29, #-0xc0]
1006ed2a4:     	ldr	x8, [x22, #0x70]
1006ed2a8:     	stur	x8, [x29, #-0xb0]
1006ed2ac:     	stp	xzr, xzr, [x22, #0x68]
1006ed2b0:     	str	xzr, [x22, #0x60]
1006ed2b4:     	ldr	x8, [x27]
1006ed2b8:     	subs	x8, x8, #0x1
1006ed2bc:     	str	x8, [x27]
1006ed2c0:     	b.ne	0x1006ecafc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xa48>
1006ed2c4:     	ldr	x8, [x27, #0x8]
1006ed2c8:     	ldr	x8, [x8, #0x30]
1006ed2cc:     	mov	x0, x27
1006ed2d0:     	blr	x8
1006ed2d4:     	b	0x1006ecafc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xa48>
1006ed2d8:     	csetm	w25, ne
1006ed2dc:     	ldr	x0, [sp, #0x38]
1006ed2e0:     	ldr	x8, [x0]
1006ed2e4:     	subs	x8, x8, #0x1
1006ed2e8:     	str	x8, [x0]
1006ed2ec:     	b.ne	0x1006ecbe0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb2c>
1006ed2f0:     	b	0x1006ecbd4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb20>
1006ed2f4:     	mov	x28, #0x0               ; =0
1006ed2f8:     	mov	x27, #0x0               ; =0
1006ed2fc:     	ldr	q0, [x22, #0x60]
1006ed300:     	stur	q0, [x29, #-0xc0]
1006ed304:     	ldr	x8, [x22, #0x70]
1006ed308:     	stur	x8, [x29, #-0xb0]
1006ed30c:     	stp	xzr, xzr, [x22, #0x68]
1006ed310:     	str	xzr, [x22, #0x60]
1006ed314:     	mov	w1, #0x16               ; =22
1006ed318:     	b	0x1006ec998 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8e4>
1006ed31c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ed320:     	ldr	x2, [x8, #0x728]
1006ed324:     	sub	x1, x29, #0xc0
1006ed328:     	mov	x0, x22
1006ed32c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006ed330:     	ldur	x8, [x29, #-0xc0]
1006ed334:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ed338:     	ldr	x9, [x9, #0x388]
1006ed33c:     	cmp	x8, x9
1006ed340:     	b.eq	0x1006ed360 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x12ac>
1006ed344:     	cbz	x8, 0x1006ed360 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x12ac>
1006ed348:     	sub	x8, x29, #0xc0
1006ed34c:     	sub	x1, x29, #0xc0
1006ed350:     	orr	x2, x8, #0x8
1006ed354:     	add	x3, x8, #0x10
1006ed358:     	mov	x0, x22
1006ed35c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006ed360:     	ldur	x1, [x29, #-0xb8]
1006ed364:     	ldr	x0, [x22, #0x140]
1006ed368:     	bl	0x1006ed70c <_CHAIN_EXCEPTION>
1006ed36c:     	mov	x28, #0x0               ; =0
1006ed370:     	mov	x27, #0x0               ; =0
1006ed374:     	mov	w1, #0x17               ; =23
1006ed378:     	b	0x1006ec998 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8e4>
1006ed37c:     	mov	x8, x22
1006ed380:     	ldr	x11, [x8, #0x60]!
1006ed384:     	ldp	x9, x10, [x22, #0x68]
1006ed388:     	stp	x11, x9, [x29, #-0xc0]
1006ed38c:     	stur	x10, [x29, #-0xb0]
1006ed390:     	stp	xzr, xzr, [x8, #0x8]
1006ed394:     	str	xzr, [x8]
1006ed398:     	str	x10, [sp, #0xf0]
1006ed39c:     	ldur	q0, [x29, #-0xc0]
1006ed3a0:     	str	q0, [sp, #0xe0]
1006ed3a4:     	ldr	q0, [sp, #0xe0]
1006ed3a8:     	stur	q0, [x29, #-0xc0]
1006ed3ac:     	ldr	x8, [sp, #0xf0]
1006ed3b0:     	stur	x8, [x29, #-0xb0]
1006ed3b4:     	mov	w1, #0x18               ; =24
1006ed3b8:     	b	0x1006ec998 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8e4>
1006ed3bc:     	ldr	q0, [x22, #0x60]
1006ed3c0:     	stur	q0, [x29, #-0xc0]
1006ed3c4:     	ldr	x8, [x22, #0x70]
1006ed3c8:     	stur	x8, [x29, #-0xb0]
1006ed3cc:     	stp	xzr, xzr, [x22, #0x68]
1006ed3d0:     	str	xzr, [x22, #0x60]
1006ed3d4:     	mov	w1, #0x17               ; =23
1006ed3d8:     	b	0x1006ec998 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8e4>
1006ed3dc:     	mov	w25, #0x13              ; =19
1006ed3e0:     	ldur	x8, [x29, #-0xb0]
1006ed3e4:     	cbnz	x8, 0x1006ecc28 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb74>
1006ed3e8:     	b	0x1006ecc3c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0xb88>
1006ed3ec:     	ldr	q0, [x22, #0x60]
1006ed3f0:     	stur	q0, [x29, #-0xc0]
1006ed3f4:     	ldr	x8, [x22, #0x70]
1006ed3f8:     	stur	x8, [x29, #-0xb0]
1006ed3fc:     	stp	xzr, xzr, [x22, #0x68]
1006ed400:     	str	xzr, [x22, #0x60]
1006ed404:     	ldur	q0, [x29, #-0xc0]
1006ed408:     	stur	q0, [x29, #-0x80]
1006ed40c:     	stur	x8, [x29, #-0x70]
1006ed410:     	stp	xzr, xzr, [x29, #-0xb8]
1006ed414:     	stur	xzr, [x29, #-0xc0]
1006ed418:     	ldr	x8, [x25]
1006ed41c:     	subs	x8, x8, #0x1
1006ed420:     	str	x8, [x25]
1006ed424:     	b.ne	0x1006ed438 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1384>
1006ed428:     	ldr	x8, [x25, #0x8]
1006ed42c:     	ldr	x8, [x8, #0x30]
1006ed430:     	mov	x0, x25
1006ed434:     	blr	x8
1006ed438:     	ldur	q0, [x29, #-0x80]
1006ed43c:     	stur	q0, [x29, #-0xc0]
1006ed440:     	ldur	x8, [x29, #-0x70]
1006ed444:     	stur	x8, [x29, #-0xb0]
1006ed448:     	mov	w1, #0x19               ; =25
1006ed44c:     	ldp	x27, x28, [sp, #0x40]
1006ed450:     	b	0x1006ec998 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8e4>
1006ed454:     	str	xzr, [sp, #0x48]
1006ed458:     	ldur	q0, [x29, #-0xc0]
1006ed45c:     	stur	q0, [x29, #-0x80]
1006ed460:     	ldur	x8, [x29, #-0xb0]
1006ed464:     	stur	x8, [x29, #-0x70]
1006ed468:     	stp	xzr, xzr, [x29, #-0xb8]
1006ed46c:     	stur	xzr, [x29, #-0xc0]
1006ed470:     	ldr	x8, [x25]
1006ed474:     	subs	x8, x8, #0x1
1006ed478:     	str	x8, [x25]
1006ed47c:     	b.ne	0x1006ed490 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x13dc>
1006ed480:     	mov	x0, x25
1006ed484:     	ldr	x8, [x25, #0x8]
1006ed488:     	ldr	x8, [x8, #0x30]
1006ed48c:     	blr	x8
1006ed490:     	ldur	q0, [x29, #-0x80]
1006ed494:     	str	q0, [sp, #0xe0]
1006ed498:     	ldur	x8, [x29, #-0x70]
1006ed49c:     	str	x8, [sp, #0xf0]
1006ed4a0:     	stp	xzr, xzr, [x29, #-0xb8]
1006ed4a4:     	stur	xzr, [x29, #-0xc0]
1006ed4a8:     	ldr	x8, [sp, #0x40]
1006ed4ac:     	cbz	x8, 0x1006ed4d4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1420>
1006ed4b0:     	ldr	x9, [sp, #0x40]
1006ed4b4:     	ldr	x8, [x9]
1006ed4b8:     	subs	x8, x8, #0x1
1006ed4bc:     	str	x8, [x9]
1006ed4c0:     	b.ne	0x1006ed4d4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1420>
1006ed4c4:     	ldr	x0, [sp, #0x40]
1006ed4c8:     	ldr	x8, [x0, #0x8]
1006ed4cc:     	ldr	x8, [x8, #0x30]
1006ed4d0:     	blr	x8
1006ed4d4:     	ldr	x8, [sp, #0x48]
1006ed4d8:     	cbz	x8, 0x1006ed3a4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x12f0>
1006ed4dc:     	ldr	x9, [sp, #0x48]
1006ed4e0:     	ldr	x8, [x9]
1006ed4e4:     	subs	x8, x8, #0x1
1006ed4e8:     	str	x8, [x9]
1006ed4ec:     	b.ne	0x1006ed3a4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x12f0>
1006ed4f0:     	ldr	x0, [sp, #0x48]
1006ed4f4:     	ldr	x8, [x0, #0x8]
1006ed4f8:     	ldr	x8, [x8, #0x30]
1006ed4fc:     	blr	x8
1006ed500:     	b	0x1006ed3a4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x12f0>
1006ed504:     	ldr	q0, [x22, #0x60]
1006ed508:     	stur	q0, [x29, #-0xc0]
1006ed50c:     	ldr	x8, [x22, #0x70]
1006ed510:     	stur	x8, [x29, #-0xb0]
1006ed514:     	stp	xzr, xzr, [x22, #0x68]
1006ed518:     	str	xzr, [x22, #0x60]
1006ed51c:     	ldr	x9, [sp, #0x48]
1006ed520:     	ldr	x8, [x9]
1006ed524:     	subs	x8, x8, #0x1
1006ed528:     	str	x8, [x9]
1006ed52c:     	b.ne	0x1006ed59c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x14e8>
1006ed530:     	ldr	x0, [sp, #0x48]
1006ed534:     	b	0x1006ed5d0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x151c>
1006ed538:     	mov	w8, #0x13               ; =19
1006ed53c:     	str	w8, [x23, #0x28]
1006ed540:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ed544:     	ldr	x2, [x8, #0x718]
1006ed548:     	mov	x0, x22
1006ed54c:     	ldr	x1, [sp, #0x58]
1006ed550:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006ed554:     	cbnz	x0, 0x1006ed0d0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x101c>
1006ed558:     	ldr	q0, [x22, #0x60]
1006ed55c:     	stur	q0, [x29, #-0xc0]
1006ed560:     	ldr	x8, [x22, #0x70]
1006ed564:     	stur	x8, [x29, #-0xb0]
1006ed568:     	stp	xzr, xzr, [x22, #0x68]
1006ed56c:     	str	xzr, [x22, #0x60]
1006ed570:     	b	0x1006ed168 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x10b4>
1006ed574:     	ldr	q0, [x22, #0x60]
1006ed578:     	stur	q0, [x29, #-0xc0]
1006ed57c:     	ldr	x8, [x22, #0x70]
1006ed580:     	stur	x8, [x29, #-0xb0]
1006ed584:     	stp	xzr, xzr, [x22, #0x68]
1006ed588:     	str	xzr, [x22, #0x60]
1006ed58c:     	ldr	x8, [x25]
1006ed590:     	subs	x8, x8, #0x1
1006ed594:     	str	x8, [x25]
1006ed598:     	b.eq	0x1006ed5cc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x1518>
1006ed59c:     	mov	w1, #0x17               ; =23
1006ed5a0:     	b	0x1006ec998 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8e4>
1006ed5a4:     	ldr	q0, [x22, #0x60]
1006ed5a8:     	stur	q0, [x29, #-0xc0]
1006ed5ac:     	ldr	x8, [x22, #0x70]
1006ed5b0:     	stur	x8, [x29, #-0xb0]
1006ed5b4:     	stp	xzr, xzr, [x22, #0x68]
1006ed5b8:     	str	xzr, [x22, #0x60]
1006ed5bc:     	mov	w1, #0x19               ; =25
1006ed5c0:     	mov	x28, x27
1006ed5c4:     	ldr	x27, [sp, #0x40]
1006ed5c8:     	b	0x1006ec998 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8e4>
1006ed5cc:     	ldr	x0, [sp, #0x40]
1006ed5d0:     	ldr	x8, [x0, #0x8]
1006ed5d4:     	ldr	x8, [x8, #0x30]
1006ed5d8:     	blr	x8
1006ed5dc:     	mov	w1, #0x17               ; =23
1006ed5e0:     	b	0x1006ec998 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__3_put+0x8e4>
1006ed5e4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001006ed928 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard>:
1006ed928:     	sub	sp, sp, #0x1b0
1006ed92c:     	stp	x28, x27, [sp, #0x150]
1006ed930:     	stp	x26, x25, [sp, #0x160]
1006ed934:     	stp	x24, x23, [sp, #0x170]
1006ed938:     	stp	x22, x21, [sp, #0x180]
1006ed93c:     	stp	x20, x19, [sp, #0x190]
1006ed940:     	stp	x29, x30, [sp, #0x1a0]
1006ed944:     	add	x29, sp, #0x1a0
1006ed948:     	mov	x21, x0
1006ed94c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ed950:     	ldr	x8, [x8, #0x10]
1006ed954:     	ldr	x8, [x8]
1006ed958:     	stur	x8, [x29, #-0x68]
1006ed95c:     	ldp	x20, x19, [x2]
1006ed960:     	stp	xzr, xzr, [x29, #-0xa0]
1006ed964:     	stur	xzr, [x29, #-0x90]
1006ed968:     	adrp	x26, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ed96c:     	ldr	x22, [x26, #0x6d8]
1006ed970:     	cbz	x22, 0x1006ed9b0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x88>
1006ed974:     	ldr	x8, [x22]
1006ed978:     	cmp	x8, #0x2
1006ed97c:     	b.lt	0x1006ed98c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x64>
1006ed980:     	sub	x8, x8, #0x1
1006ed984:     	str	x8, [x22]
1006ed988:     	b	0x1006ed9b0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x88>
1006ed98c:     	ldr	x9, [x22, #0x10]
1006ed990:     	cbz	x9, 0x1006ed9d8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xb0>
1006ed994:     	subs	x8, x8, #0x1
1006ed998:     	str	x8, [x22]
1006ed99c:     	b.ne	0x1006ed9b0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x88>
1006ed9a0:     	ldr	x8, [x22, #0x8]
1006ed9a4:     	ldr	x8, [x8, #0x30]
1006ed9a8:     	mov	x0, x22
1006ed9ac:     	blr	x8
1006ed9b0:     	adrp	x23, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ed9b4:     	add	x23, x23, #0x698
1006ed9b8:     	ldr	x1, [x23]
1006ed9bc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006ed9c0:     	ldr	x2, [x8, #0x9c0]
1006ed9c4:     	mov	x0, x21
1006ed9c8:     	mov	w3, #0x18               ; =24
1006ed9cc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006ed9d0:     	mov	x22, x0
1006ed9d4:     	str	x0, [x23, #0x40]
1006ed9d8:     	ldr	x9, [x21, #0x38]
1006ed9dc:     	add	x10, x22, #0x58
1006ed9e0:     	ldr	x8, [x9, #0x8]
1006ed9e4:     	str	x8, [x22, #0x88]
1006ed9e8:     	str	x10, [x9, #0x8]
1006ed9ec:     	cbz	x8, 0x1006eda38 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x110>
1006ed9f0:     	ldrb	w9, [x8, #0x45]
1006ed9f4:     	cmp	w9, #0x1
1006ed9f8:     	b.eq	0x1006eda18 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xf0>
1006ed9fc:     	ldr	x9, [x8, #0x38]
1006eda00:     	ldr	x10, [x8, #0x20]
1006eda04:     	ldrsw	x11, [x10, #0xa8]
1006eda08:     	add	x10, x10, x11, lsl #1
1006eda0c:     	add	x10, x10, #0xb8
1006eda10:     	cmp	x9, x10
1006eda14:     	b.lo	0x1006eda38 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x110>
1006eda18:     	ldr	x9, [x22, #0x80]
1006eda1c:     	cbz	x9, 0x1006eda38 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x110>
1006eda20:     	ldr	x8, [x8, #0x28]
1006eda24:     	str	x8, [x9, #0x10]
1006eda28:     	cbz	x8, 0x1006eda38 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x110>
1006eda2c:     	ldr	x9, [x8]
1006eda30:     	add	x9, x9, #0x1
1006eda34:     	str	x9, [x8]
1006eda38:     	str	wzr, [x22, #0x40]
1006eda3c:     	ldr	x8, [x22]
1006eda40:     	add	x8, x8, #0x1
1006eda44:     	str	x8, [x22]
1006eda48:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006eda4c:     	ldr	x2, [x8, #0x708]
1006eda50:     	mov	x0, x21
1006eda54:     	mov	x1, x20
1006eda58:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006eda5c:     	cbz	x0, 0x1006edab4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x18c>
1006eda60:     	mov	x24, x0
1006eda64:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006eda68:     	add	x27, x27, #0xf78
1006eda6c:     	ldr	x2, [x27, #0xb0]
1006eda70:     	mov	x0, x21
1006eda74:     	mov	x1, x24
1006eda78:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006eda7c:     	cbz	x0, 0x1006edb0c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1e4>
1006eda80:     	mov	x25, x0
1006eda84:     	mov	w8, #0x1c               ; =28
1006eda88:     	str	w8, [x22, #0x28]
1006eda8c:     	mov	x0, x21
1006eda90:     	mov	x1, x25
1006eda94:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006eda98:     	mov	x23, x0
1006eda9c:     	ldr	x8, [x25]
1006edaa0:     	subs	x8, x8, #0x1
1006edaa4:     	str	x8, [x25]
1006edaa8:     	b.eq	0x1006edb14 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1ec>
1006edaac:     	cbnz	x23, 0x1006edb28 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x200>
1006edab0:     	b	0x1006edbd8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x2b0>
1006edab4:     	mov	x27, #0x0               ; =0
1006edab8:     	ldr	q0, [x21, #0x60]
1006edabc:     	stur	q0, [x29, #-0xa0]
1006edac0:     	ldr	x8, [x21, #0x70]
1006edac4:     	stur	x8, [x29, #-0x90]
1006edac8:     	stp	xzr, xzr, [x21, #0x68]
1006edacc:     	str	xzr, [x21, #0x60]
1006edad0:     	str	x8, [sp, #0x70]
1006edad4:     	ldur	q0, [x29, #-0xa0]
1006edad8:     	str	q0, [sp, #0x60]
1006edadc:     	mov	w28, #0x1c              ; =28
1006edae0:     	ldr	q0, [sp, #0x60]
1006edae4:     	stur	q0, [x29, #-0xa0]
1006edae8:     	mov	x23, x8
1006edaec:     	stur	x8, [x29, #-0x90]
1006edaf0:     	cbnz	x8, 0x1006ee8f8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xfd0>
1006edaf4:     	mov	x0, x22
1006edaf8:     	mov	x1, x28
1006edafc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006edb00:     	ldur	x8, [x29, #-0x90]
1006edb04:     	cbnz	x8, 0x1006ee928 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1000>
1006edb08:     	b	0x1006ee950 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1028>
1006edb0c:     	mov	x23, #0x0               ; =0
1006edb10:     	b	0x1006edbd8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x2b0>
1006edb14:     	ldr	x8, [x25, #0x8]
1006edb18:     	ldr	x8, [x8, #0x30]
1006edb1c:     	mov	x0, x25
1006edb20:     	blr	x8
1006edb24:     	cbz	x23, 0x1006edbd8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x2b0>
1006edb28:     	ldr	x2, [x27, #0xb8]
1006edb2c:     	mov	x0, x21
1006edb30:     	mov	x1, x24
1006edb34:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006edb38:     	cbz	x0, 0x1006edbd8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x2b0>
1006edb3c:     	str	x0, [sp, #0x38]
1006edb40:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006edb44:     	ldr	x2, [x8, #0x700]
1006edb48:     	mov	x0, x21
1006edb4c:     	mov	x1, x20
1006edb50:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006edb54:     	str	x23, [sp, #0x30]
1006edb58:     	cbz	x0, 0x1006ee05c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x734>
1006edb5c:     	mov	x25, x0
1006edb60:     	mov	x0, x21
1006edb64:     	mov	x1, x25
1006edb68:     	bl	0x102412794 <_MAKE_LIST>
1006edb6c:     	mov	x26, x0
1006edb70:     	ldr	x8, [x25]
1006edb74:     	subs	x8, x8, #0x1
1006edb78:     	str	x8, [x25]
1006edb7c:     	b.ne	0x1006edb90 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x268>
1006edb80:     	ldr	x8, [x25, #0x8]
1006edb84:     	ldr	x8, [x8, #0x30]
1006edb88:     	mov	x0, x25
1006edb8c:     	blr	x8
1006edb90:     	cbz	x26, 0x1006ee080 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x758>
1006edb94:     	ldr	x8, [x26, #0x8]
1006edb98:     	ldr	x8, [x8, #0xd8]
1006edb9c:     	cbz	x8, 0x1006ee0a8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x780>
1006edba0:     	mov	x0, x26
1006edba4:     	blr	x8
1006edba8:     	mov	x28, x0
1006edbac:     	ldr	x8, [x26]
1006edbb0:     	subs	x8, x8, #0x1
1006edbb4:     	str	x8, [x26]
1006edbb8:     	b.ne	0x1006edbcc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x2a4>
1006edbbc:     	ldr	x8, [x26, #0x8]
1006edbc0:     	ldr	x8, [x8, #0x30]
1006edbc4:     	mov	x0, x26
1006edbc8:     	blr	x8
1006edbcc:     	mov	x26, #0x0               ; =0
1006edbd0:     	str	x28, [sp, #0x28]
1006edbd4:     	b	0x1006edc10 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x2e8>
1006edbd8:     	mov	x8, x21
1006edbdc:     	ldr	x11, [x8, #0x60]!
1006edbe0:     	mov	x27, #0x0               ; =0
1006edbe4:     	mov	x0, #0x0                ; =0
1006edbe8:     	ldp	x9, x10, [x21, #0x68]
1006edbec:     	stp	x11, x9, [x29, #-0xa0]
1006edbf0:     	stur	x10, [x29, #-0x90]
1006edbf4:     	stp	xzr, xzr, [x8, #0x8]
1006edbf8:     	str	xzr, [x8]
1006edbfc:     	mov	w28, #0x1c              ; =28
1006edc00:     	b	0x1006ee87c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xf54>
1006edc04:     	ldr	x1, [x21, #0x90]
1006edc08:     	mov	x26, x27
1006edc0c:     	cbnz	x1, 0x1006eeda8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1480>
1006edc10:     	ldr	x8, [x28, #0x8]
1006edc14:     	ldr	x8, [x8, #0xe0]
1006edc18:     	mov	x0, x28
1006edc1c:     	blr	x8
1006edc20:     	cbz	x0, 0x1006ee1d0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x8a8>
1006edc24:     	mov	x27, x0
1006edc28:     	cbz	x26, 0x1006edc78 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x350>
1006edc2c:     	ldr	x8, [x26]
1006edc30:     	subs	x8, x8, #0x1
1006edc34:     	str	x8, [x26]
1006edc38:     	b.ne	0x1006edc4c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x324>
1006edc3c:     	ldr	x8, [x26, #0x8]
1006edc40:     	ldr	x8, [x8, #0x30]
1006edc44:     	mov	x0, x26
1006edc48:     	blr	x8
1006edc4c:     	ldr	x8, [x27]
1006edc50:     	add	x8, x8, #0x1
1006edc54:     	str	x8, [x27]
1006edc58:     	ldr	x8, [x26]
1006edc5c:     	subs	x8, x8, #0x1
1006edc60:     	str	x8, [x26]
1006edc64:     	b.eq	0x1006edc94 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x36c>
1006edc68:     	ldr	x8, [x27, #0x8]
1006edc6c:     	ldr	x9, [x8, #0x70]
1006edc70:     	cbnz	x9, 0x1006edcb0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x388>
1006edc74:     	b	0x1006edcf0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x3c8>
1006edc78:     	ldr	x8, [x27]
1006edc7c:     	add	x8, x8, #0x1
1006edc80:     	str	x8, [x27]
1006edc84:     	ldr	x8, [x27, #0x8]
1006edc88:     	ldr	x9, [x8, #0x70]
1006edc8c:     	cbnz	x9, 0x1006edcb0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x388>
1006edc90:     	b	0x1006edcf0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x3c8>
1006edc94:     	ldr	x8, [x26, #0x8]
1006edc98:     	ldr	x8, [x8, #0x30]
1006edc9c:     	mov	x0, x26
1006edca0:     	blr	x8
1006edca4:     	ldr	x8, [x27, #0x8]
1006edca8:     	ldr	x9, [x8, #0x70]
1006edcac:     	cbz	x9, 0x1006edcf0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x3c8>
1006edcb0:     	ldr	x9, [x9, #0x8]
1006edcb4:     	cbz	x9, 0x1006edcf0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x3c8>
1006edcb8:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006edcbc:     	ldr	x10, [x10, #0x230]
1006edcc0:     	cmp	x8, x10
1006edcc4:     	b.eq	0x1006edd94 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x46c>
1006edcc8:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006edccc:     	ldr	x10, [x10, #0x2c0]
1006edcd0:     	cmp	x8, x10
1006edcd4:     	b.eq	0x1006eddfc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x4d4>
1006edcd8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006edcdc:     	add	x8, x8, #0xf78
1006edce0:     	ldr	x1, [x8, #0x10]
1006edce4:     	mov	x0, x27
1006edce8:     	blr	x9
1006edcec:     	b	0x1006ede10 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x4e8>
1006edcf0:     	ldr	x9, [x8, #0x68]
1006edcf4:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006edcf8:     	ldr	x26, [x26, #0x2b8]
1006edcfc:     	cbz	x9, 0x1006edd18 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x3f0>
1006edd00:     	ldr	x9, [x9, #0x18]
1006edd04:     	cbz	x9, 0x1006edd18 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x3f0>
1006edd08:     	mov	x0, x27
1006edd0c:     	mov	x1, #0x0                ; =0
1006edd10:     	blr	x9
1006edd14:     	b	0x1006ede10 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x4e8>
1006edd18:     	ldrb	w8, [x8, #0xab]
1006edd1c:     	tbz	w8, #0x7, 0x1006ee404 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xadc>
1006edd20:     	cmp	x27, x26
1006edd24:     	b.eq	0x1006eddb8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x490>
1006edd28:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006edd2c:     	add	x8, x8, #0xf78
1006edd30:     	ldr	x2, [x8, #0x310]
1006edd34:     	mov	x0, x21
1006edd38:     	mov	x1, x27
1006edd3c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006edd40:     	cbz	x0, 0x1006ee440 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xb18>
1006edd44:     	mov	x28, x0
1006edd48:     	mov	x0, #0x0                ; =0
1006edd4c:     	bl	0x102592a90 <dyld_stub_binder+0x102592a90>
1006edd50:     	mov	x25, x0
1006edd54:     	mov	x0, x21
1006edd58:     	mov	x1, x28
1006edd5c:     	mov	x2, x25
1006edd60:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006edd64:     	mov	x26, x0
1006edd68:     	ldr	x8, [x28]
1006edd6c:     	subs	x8, x8, #0x1
1006edd70:     	str	x8, [x28]
1006edd74:     	b.eq	0x1006ee020 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x6f8>
1006edd78:     	ldr	x8, [x25]
1006edd7c:     	subs	x8, x8, #0x1
1006edd80:     	str	x8, [x25]
1006edd84:     	b.eq	0x1006ee040 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x718>
1006edd88:     	ldr	x28, [sp, #0x28]
1006edd8c:     	cbnz	x26, 0x1006ede18 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x4f0>
1006edd90:     	b	0x1006ee500 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbd8>
1006edd94:     	ldr	x8, [x27, #0x10]
1006edd98:     	cmp	x8, #0x0
1006edd9c:     	b.le	0x1006ee460 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xb38>
1006edda0:     	ldr	x8, [x27, #0x18]
1006edda4:     	ldr	x26, [x8]
1006edda8:     	ldr	x8, [x26]
1006eddac:     	add	x8, x8, #0x1
1006eddb0:     	str	x8, [x26]
1006eddb4:     	b	0x1006ede18 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x4f0>
1006eddb8:     	mov	x0, #0x0                ; =0
1006eddbc:     	bl	0x102592a90 <dyld_stub_binder+0x102592a90>
1006eddc0:     	mov	x25, x0
1006eddc4:     	mov	x0, x26
1006eddc8:     	mov	x1, x25
1006eddcc:     	bl	0x102592f64 <dyld_stub_binder+0x102592f64>
1006eddd0:     	mov	x26, x0
1006eddd4:     	ldr	x8, [x25]
1006eddd8:     	subs	x8, x8, #0x1
1006edddc:     	str	x8, [x25]
1006edde0:     	b.ne	0x1006ede14 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x4ec>
1006edde4:     	ldr	x8, [x25, #0x8]
1006edde8:     	ldr	x8, [x8, #0x30]
1006eddec:     	mov	x0, x25
1006eddf0:     	blr	x8
1006eddf4:     	cbnz	x26, 0x1006ede18 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x4f0>
1006eddf8:     	b	0x1006ee500 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbd8>
1006eddfc:     	ldr	x8, [x10, #0x68]
1006ede00:     	ldr	x8, [x8, #0x18]
1006ede04:     	mov	x0, x27
1006ede08:     	mov	x1, #0x0                ; =0
1006ede0c:     	blr	x8
1006ede10:     	mov	x26, x0
1006ede14:     	cbz	x26, 0x1006ee500 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbd8>
1006ede18:     	mov	x0, x26
1006ede1c:     	mov	x1, x19
1006ede20:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
1006ede24:     	mov	x25, x0
1006ede28:     	ldr	x8, [x26]
1006ede2c:     	subs	x8, x8, #0x1
1006ede30:     	str	x8, [x26]
1006ede34:     	b.eq	0x1006ede4c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x524>
1006ede38:     	cmp	w25, #0x1
1006ede3c:     	b.eq	0x1006ede64 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x53c>
1006ede40:     	cmn	w25, #0x1
1006ede44:     	b.ne	0x1006edfd4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x6ac>
1006ede48:     	b	0x1006ee500 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbd8>
1006ede4c:     	ldr	x8, [x26, #0x8]
1006ede50:     	ldr	x8, [x8, #0x30]
1006ede54:     	mov	x0, x26
1006ede58:     	blr	x8
1006ede5c:     	cmp	w25, #0x1
1006ede60:     	b.ne	0x1006ede40 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x518>
1006ede64:     	cbz	x20, 0x1006ee2f8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x9d0>
1006ede68:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006ede6c:     	add	x8, x8, #0xf78
1006ede70:     	ldr	x2, [x8, #0x260]
1006ede74:     	mov	x0, x21
1006ede78:     	mov	x1, x20
1006ede7c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006ede80:     	cbz	x0, 0x1006ee3d0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xaa8>
1006ede84:     	mov	x26, x0
1006ede88:     	stur	x0, [x29, #-0xc0]
1006ede8c:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ede90:     	ldr	x2, [x8, #0x700]
1006ede94:     	mov	x0, x21
1006ede98:     	mov	x1, x20
1006ede9c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006edea0:     	cbz	x0, 0x1006ee168 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x840>
1006edea4:     	mov	x25, x0
1006edea8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006edeac:     	ldr	x2, [x8, #0x720]
1006edeb0:     	mov	x0, x21
1006edeb4:     	mov	x1, x25
1006edeb8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006edebc:     	mov	x28, x0
1006edec0:     	ldr	x8, [x25]
1006edec4:     	subs	x8, x8, #0x1
1006edec8:     	str	x8, [x25]
1006edecc:     	b.ne	0x1006edee0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x5b8>
1006eded0:     	ldr	x8, [x25, #0x8]
1006eded4:     	ldr	x8, [x8, #0x30]
1006eded8:     	mov	x0, x25
1006ededc:     	blr	x8
1006edee0:     	cbz	x28, 0x1006ee168 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x840>
1006edee4:     	mov	w8, #0x1f               ; =31
1006edee8:     	str	w8, [x22, #0x28]
1006edeec:     	mov	x0, x21
1006edef0:     	mov	x1, x28
1006edef4:     	mov	x2, x27
1006edef8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006edefc:     	mov	x25, x0
1006edf00:     	ldr	x8, [x28]
1006edf04:     	subs	x8, x8, #0x1
1006edf08:     	str	x8, [x28]
1006edf0c:     	b.ne	0x1006edf20 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x5f8>
1006edf10:     	ldr	x8, [x28, #0x8]
1006edf14:     	ldr	x8, [x8, #0x30]
1006edf18:     	mov	x0, x28
1006edf1c:     	blr	x8
1006edf20:     	cbz	x25, 0x1006ee168 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x840>
1006edf24:     	mov	x0, x21
1006edf28:     	mov	x1, x25
1006edf2c:     	bl	0x10256fa2c <_BUILTIN_LEN>
1006edf30:     	mov	x28, x0
1006edf34:     	ldr	x8, [x25]
1006edf38:     	subs	x8, x8, #0x1
1006edf3c:     	str	x8, [x25]
1006edf40:     	b.ne	0x1006edf54 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x62c>
1006edf44:     	ldr	x8, [x25, #0x8]
1006edf48:     	ldr	x8, [x8, #0x30]
1006edf4c:     	mov	x0, x25
1006edf50:     	blr	x8
1006edf54:     	cbz	x28, 0x1006ee168 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x840>
1006edf58:     	sub	x0, x29, #0xc0
1006edf5c:     	mov	x1, x28
1006edf60:     	bl	0x10257daf0 <_INPLACE_OPERATION_SUB_OBJECT_LONG>
1006edf64:     	mov	x25, x0
1006edf68:     	ldr	x8, [x28]
1006edf6c:     	subs	x8, x8, #0x1
1006edf70:     	str	x8, [x28]
1006edf74:     	b.ne	0x1006edf88 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x660>
1006edf78:     	ldr	x8, [x28, #0x8]
1006edf7c:     	ldr	x8, [x8, #0x30]
1006edf80:     	mov	x0, x28
1006edf84:     	blr	x8
1006edf88:     	tbz	w25, #0x0, 0x1006ee168 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x840>
1006edf8c:     	ldur	x26, [x29, #-0xc0]
1006edf90:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006edf94:     	add	x8, x8, #0xf78
1006edf98:     	ldr	x2, [x8, #0x260]
1006edf9c:     	mov	x0, x21
1006edfa0:     	mov	x1, x20
1006edfa4:     	mov	x3, x26
1006edfa8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1006edfac:     	ldr	x28, [sp, #0x28]
1006edfb0:     	tbz	w0, #0x0, 0x1006ee3f0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xac8>
1006edfb4:     	ldr	x8, [x26]
1006edfb8:     	subs	x8, x8, #0x1
1006edfbc:     	str	x8, [x26]
1006edfc0:     	b.ne	0x1006edfd4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x6ac>
1006edfc4:     	ldr	x8, [x26, #0x8]
1006edfc8:     	ldr	x8, [x8, #0x30]
1006edfcc:     	mov	x0, x26
1006edfd0:     	blr	x8
1006edfd4:     	ldr	x25, [x21, #0x10]
1006edfd8:     	ldr	x8, [x25, #0x28]
1006edfdc:     	add	x8, x8, #0x160
1006edfe0:     	ldar	w8, [x8]
1006edfe4:     	cbnz	w8, 0x1006edff4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x6cc>
1006edfe8:     	add	x8, x25, #0x78
1006edfec:     	ldar	w8, [x8]
1006edff0:     	cbz	w8, 0x1006ee004 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x6dc>
1006edff4:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1006edff8:     	tbz	w0, #0x1f, 0x1006ee004 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x6dc>
1006edffc:     	ldur	x8, [x21, #0x60]
1006ee000:     	cbnz	x8, 0x1006eedb8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1490>
1006ee004:     	add	x8, x25, #0x68
1006ee008:     	ldar	w8, [x8]
1006ee00c:     	cbz	w8, 0x1006edc04 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x2dc>
1006ee010:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1006ee014:     	mov	x0, x21
1006ee018:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1006ee01c:     	b	0x1006edc04 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x2dc>
1006ee020:     	ldr	x8, [x28, #0x8]
1006ee024:     	ldr	x8, [x8, #0x30]
1006ee028:     	mov	x0, x28
1006ee02c:     	blr	x8
1006ee030:     	ldr	x8, [x25]
1006ee034:     	subs	x8, x8, #0x1
1006ee038:     	str	x8, [x25]
1006ee03c:     	b.ne	0x1006edd88 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x460>
1006ee040:     	ldr	x8, [x25, #0x8]
1006ee044:     	ldr	x8, [x8, #0x30]
1006ee048:     	mov	x0, x25
1006ee04c:     	blr	x8
1006ee050:     	ldr	x28, [sp, #0x28]
1006ee054:     	cbnz	x26, 0x1006ede18 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x4f0>
1006ee058:     	b	0x1006ee500 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbd8>
1006ee05c:     	mov	x27, #0x0               ; =0
1006ee060:     	ldr	q0, [x21, #0x60]
1006ee064:     	stur	q0, [x29, #-0xa0]
1006ee068:     	ldr	x8, [x21, #0x70]
1006ee06c:     	stur	x8, [x29, #-0x90]
1006ee070:     	stp	xzr, xzr, [x21, #0x68]
1006ee074:     	str	xzr, [x21, #0x60]
1006ee078:     	mov	w28, #0x1d              ; =29
1006ee07c:     	b	0x1006ee58c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xc64>
1006ee080:     	mov	x27, #0x0               ; =0
1006ee084:     	ldr	q0, [x21, #0x60]
1006ee088:     	stur	q0, [x29, #-0xa0]
1006ee08c:     	ldr	x8, [x21, #0x70]
1006ee090:     	stur	x8, [x29, #-0x90]
1006ee094:     	stp	xzr, xzr, [x21, #0x68]
1006ee098:     	str	xzr, [x21, #0x60]
1006ee09c:     	mov	w28, #0x1d              ; =29
1006ee0a0:     	adrp	x26, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ee0a4:     	b	0x1006ee58c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xc64>
1006ee0a8:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ee0ac:     	ldr	x25, [x25, #0x288]
1006ee0b0:     	ldr	x8, [x25, #0xa8]
1006ee0b4:     	lsr	x9, x8, #10
1006ee0b8:     	and	x9, x9, #0x10
1006ee0bc:     	and	x8, x8, #0x10
1006ee0c0:     	add	x27, x9, x8
1006ee0c4:     	ldr	x8, [x25, #0x20]
1006ee0c8:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1006ee0cc:     	add	x9, x9, #0x308
1006ee0d0:     	ldr	x9, [x9]
1006ee0d4:     	add	x1, x27, x8
1006ee0d8:     	mov	x0, #0x0                ; =0
1006ee0dc:     	blr	x9
1006ee0e0:     	add	x28, x0, x27
1006ee0e4:     	stp	xzr, xzr, [x0]
1006ee0e8:     	mov	x0, x28
1006ee0ec:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1006ee0f0:     	str	x25, [x28, #0x8]
1006ee0f4:     	ldrb	w8, [x25, #0xa9]
1006ee0f8:     	tbz	w8, #0x1, 0x1006ee108 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x7e0>
1006ee0fc:     	ldr	x8, [x25]
1006ee100:     	add	x8, x8, #0x1
1006ee104:     	str	x8, [x25]
1006ee108:     	mov	w8, #0x1                ; =1
1006ee10c:     	str	x8, [x28]
1006ee110:     	str	xzr, [x28, #0x10]
1006ee114:     	ldr	x8, [x26]
1006ee118:     	add	x8, x8, #0x1
1006ee11c:     	str	x8, [x26]
1006ee120:     	str	x26, [x28, #0x18]
1006ee124:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ee128:     	ldr	x9, [x9, #0x358]
1006ee12c:     	sub	x10, x28, #0x10
1006ee130:     	ldr	x9, [x9, #0x270]
1006ee134:     	ldr	x9, [x9, #0x10]
1006ee138:     	ldr	x9, [x9, #0x2e8]
1006ee13c:     	ldr	x11, [x9, #0x8]
1006ee140:     	str	x10, [x11]
1006ee144:     	ldur	x12, [x28, #-0x8]
1006ee148:     	and	x12, x12, #0x3
1006ee14c:     	orr	x11, x12, x11
1006ee150:     	stp	x9, x11, [x28, #-0x10]
1006ee154:     	str	x10, [x9, #0x8]
1006ee158:     	subs	x8, x8, #0x1
1006ee15c:     	str	x8, [x26]
1006ee160:     	b.ne	0x1006edbcc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x2a4>
1006ee164:     	b	0x1006edbbc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x294>
1006ee168:     	ldp	x9, x8, [x21, #0x60]
1006ee16c:     	stp	x9, x8, [x29, #-0xa0]
1006ee170:     	ldr	x9, [x21, #0x70]
1006ee174:     	stur	x9, [x29, #-0x90]
1006ee178:     	stp	xzr, xzr, [x21, #0x68]
1006ee17c:     	stur	xzr, [x21, #0x60]
1006ee180:     	ldur	q0, [x29, #-0xa0]
1006ee184:     	stur	q0, [x29, #-0xc0]
1006ee188:     	ldur	x8, [x29, #-0x90]
1006ee18c:     	stur	x8, [x29, #-0xb0]
1006ee190:     	stp	xzr, xzr, [x29, #-0x98]
1006ee194:     	stur	xzr, [x29, #-0xa0]
1006ee198:     	ldr	x8, [x26]
1006ee19c:     	subs	x8, x8, #0x1
1006ee1a0:     	str	x8, [x26]
1006ee1a4:     	b.ne	0x1006ee1b8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x890>
1006ee1a8:     	ldr	x8, [x26, #0x8]
1006ee1ac:     	ldr	x8, [x8, #0x30]
1006ee1b0:     	mov	x0, x26
1006ee1b4:     	blr	x8
1006ee1b8:     	ldur	q0, [x29, #-0xc0]
1006ee1bc:     	stur	q0, [x29, #-0xa0]
1006ee1c0:     	ldur	x8, [x29, #-0xb0]
1006ee1c4:     	stur	x8, [x29, #-0x90]
1006ee1c8:     	mov	w28, #0x1f              ; =31
1006ee1cc:     	b	0x1006ee51c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbf4>
1006ee1d0:     	ldur	x27, [x21, #0x60]
1006ee1d4:     	cbz	x27, 0x1006ee288 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x960>
1006ee1d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ee1dc:     	ldr	x8, [x8, #0x198]
1006ee1e0:     	ldr	x1, [x8]
1006ee1e4:     	ldr	x8, [x27, #0x8]
1006ee1e8:     	ldrb	w9, [x8, #0xab]
1006ee1ec:     	tst	w9, #0x40
1006ee1f0:     	csel	x0, x27, x8, eq
1006ee1f4:     	cmp	x0, x1
1006ee1f8:     	b.eq	0x1006ee218 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x8f0>
1006ee1fc:     	ldr	x8, [x0, #0x8]
1006ee200:     	ldrb	w8, [x8, #0xab]
1006ee204:     	tbz	w8, #0x7, 0x1006eed84 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x145c>
1006ee208:     	ldrb	w8, [x0, #0xab]
1006ee20c:     	tbz	w8, #0x6, 0x1006eed84 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x145c>
1006ee210:     	bl	0x10240d00c <_Nuitka_Type_IsSubtype>
1006ee214:     	tbz	w0, #0x0, 0x1006eed80 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1458>
1006ee218:     	ldr	x8, [x27]
1006ee21c:     	subs	x8, x8, #0x1
1006ee220:     	str	x8, [x27]
1006ee224:     	b.ne	0x1006ee238 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x910>
1006ee228:     	ldr	x8, [x27, #0x8]
1006ee22c:     	ldr	x8, [x8, #0x30]
1006ee230:     	mov	x0, x27
1006ee234:     	blr	x8
1006ee238:     	ldp	x0, x27, [x21, #0x68]
1006ee23c:     	stp	xzr, xzr, [x21, #0x60]
1006ee240:     	str	xzr, [x21, #0x70]
1006ee244:     	cbz	x0, 0x1006ee264 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x93c>
1006ee248:     	ldr	x8, [x0]
1006ee24c:     	subs	x8, x8, #0x1
1006ee250:     	str	x8, [x0]
1006ee254:     	b.ne	0x1006ee264 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x93c>
1006ee258:     	ldr	x8, [x0, #0x8]
1006ee25c:     	ldr	x8, [x8, #0x30]
1006ee260:     	blr	x8
1006ee264:     	cbz	x27, 0x1006ee288 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x960>
1006ee268:     	ldr	x8, [x27]
1006ee26c:     	subs	x8, x8, #0x1
1006ee270:     	str	x8, [x27]
1006ee274:     	b.ne	0x1006ee288 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x960>
1006ee278:     	ldr	x8, [x27, #0x8]
1006ee27c:     	ldr	x8, [x8, #0x30]
1006ee280:     	mov	x0, x27
1006ee284:     	blr	x8
1006ee288:     	cbz	x26, 0x1006ee2ac <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x984>
1006ee28c:     	ldr	x8, [x26]
1006ee290:     	subs	x8, x8, #0x1
1006ee294:     	str	x8, [x26]
1006ee298:     	b.ne	0x1006ee2ac <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x984>
1006ee29c:     	ldr	x8, [x26, #0x8]
1006ee2a0:     	ldr	x8, [x8, #0x30]
1006ee2a4:     	mov	x0, x26
1006ee2a8:     	blr	x8
1006ee2ac:     	ldr	x8, [x28]
1006ee2b0:     	subs	x8, x8, #0x1
1006ee2b4:     	str	x8, [x28]
1006ee2b8:     	b.ne	0x1006ee2cc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x9a4>
1006ee2bc:     	ldr	x8, [x28, #0x8]
1006ee2c0:     	ldr	x8, [x8, #0x30]
1006ee2c4:     	mov	x0, x28
1006ee2c8:     	blr	x8
1006ee2cc:     	mov	w8, #0x1c               ; =28
1006ee2d0:     	str	w8, [x22, #0x28]
1006ee2d4:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ee2d8:     	ldr	x2, [x8, #0x718]
1006ee2dc:     	mov	x0, x21
1006ee2e0:     	ldr	x1, [sp, #0x38]
1006ee2e4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006ee2e8:     	cbz	x0, 0x1006ee418 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xaf0>
1006ee2ec:     	ldr	x8, [x0]
1006ee2f0:     	mov	x27, x26
1006ee2f4:     	b	0x1006eec08 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x12e0>
1006ee2f8:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ee2fc:     	ldr	x2, [x8, #0x728]
1006ee300:     	sub	x1, x29, #0xa0
1006ee304:     	mov	x0, x21
1006ee308:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006ee30c:     	ldur	x8, [x29, #-0xa0]
1006ee310:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ee314:     	ldr	x9, [x9, #0x388]
1006ee318:     	cmp	x8, x9
1006ee31c:     	b.eq	0x1006ee344 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xa1c>
1006ee320:     	cbz	x8, 0x1006ee344 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xa1c>
1006ee324:     	sub	x8, x29, #0xa0
1006ee328:     	sub	x1, x29, #0xa0
1006ee32c:     	orr	x2, x8, #0x8
1006ee330:     	add	x3, x8, #0x10
1006ee334:     	mov	x0, x21
1006ee338:     	mov	x25, x9
1006ee33c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006ee340:     	mov	x9, x25
1006ee344:     	ldur	x25, [x29, #-0x98]
1006ee348:     	ldr	x26, [x21, #0x140]
1006ee34c:     	mov	w28, #0x1f              ; =31
1006ee350:     	cmp	x26, x25
1006ee354:     	b.eq	0x1006ee51c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbf4>
1006ee358:     	cbz	x26, 0x1006ee51c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbf4>
1006ee35c:     	cmp	x26, x9
1006ee360:     	b.eq	0x1006ee51c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbf4>
1006ee364:     	mov	x0, x26
1006ee368:     	mov	x8, x0
1006ee36c:     	ldr	x0, [x0, #0x30]
1006ee370:     	cbz	x0, 0x1006ee39c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xa74>
1006ee374:     	cmp	x0, x25
1006ee378:     	b.ne	0x1006ee368 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xa40>
1006ee37c:     	str	xzr, [x8, #0x30]
1006ee380:     	ldr	x8, [x0]
1006ee384:     	subs	x8, x8, #0x1
1006ee388:     	str	x8, [x0]
1006ee38c:     	b.ne	0x1006ee39c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xa74>
1006ee390:     	ldr	x8, [x0, #0x8]
1006ee394:     	ldr	x8, [x8, #0x30]
1006ee398:     	blr	x8
1006ee39c:     	ldr	x8, [x26]
1006ee3a0:     	add	x8, x8, #0x1
1006ee3a4:     	str	x8, [x26]
1006ee3a8:     	ldr	x0, [x25, #0x30]
1006ee3ac:     	str	x26, [x25, #0x30]
1006ee3b0:     	cbz	x0, 0x1006eed64 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x143c>
1006ee3b4:     	ldr	x8, [x0]
1006ee3b8:     	subs	x8, x8, #0x1
1006ee3bc:     	str	x8, [x0]
1006ee3c0:     	adrp	x26, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ee3c4:     	b.eq	0x1006eed6c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1444>
1006ee3c8:     	mov	w28, #0x1f              ; =31
1006ee3cc:     	b	0x1006ee520 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbf8>
1006ee3d0:     	ldr	q0, [x21, #0x60]
1006ee3d4:     	stur	q0, [x29, #-0xa0]
1006ee3d8:     	ldr	x8, [x21, #0x70]
1006ee3dc:     	stur	x8, [x29, #-0x90]
1006ee3e0:     	stp	xzr, xzr, [x21, #0x68]
1006ee3e4:     	stur	xzr, [x21, #0x60]
1006ee3e8:     	mov	w28, #0x1f              ; =31
1006ee3ec:     	b	0x1006ee51c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbf4>
1006ee3f0:     	ldr	q0, [x21, #0x60]
1006ee3f4:     	stur	q0, [x29, #-0xa0]
1006ee3f8:     	ldr	x8, [x21, #0x70]
1006ee3fc:     	stur	x8, [x29, #-0x90]
1006ee400:     	b	0x1006ee178 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x850>
1006ee404:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006ee408:     	add	x0, x0, #0xa31
1006ee40c:     	mov	x1, x27
1006ee410:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1006ee414:     	b	0x1006ee500 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbd8>
1006ee418:     	ldr	q0, [x21, #0x60]
1006ee41c:     	stur	q0, [x29, #-0xa0]
1006ee420:     	ldr	x8, [x21, #0x70]
1006ee424:     	stur	x8, [x29, #-0x90]
1006ee428:     	stp	xzr, xzr, [x21, #0x68]
1006ee42c:     	stur	xzr, [x21, #0x60]
1006ee430:     	mov	w28, #0x1c              ; =28
1006ee434:     	mov	x27, x26
1006ee438:     	adrp	x26, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ee43c:     	b	0x1006ee878 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xf50>
1006ee440:     	ldr	x2, [x27, #0x18]
1006ee444:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ee448:     	ldr	x8, [x8, #0x1c0]
1006ee44c:     	ldr	x0, [x8]
1006ee450:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006ee454:     	add	x1, x1, #0xa12
1006ee458:     	bl	0x10240f270 <_SET_CURRENT_EXCEPTION_TYPE0_FORMAT1>
1006ee45c:     	b	0x1006ee500 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbd8>
1006ee460:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ee464:     	ldr	x8, [x8, #0x120]
1006ee468:     	ldr	x25, [x8]
1006ee46c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006ee470:     	add	x0, x0, #0xa52
1006ee474:     	bl	0x102592ea4 <dyld_stub_binder+0x102592ea4>
1006ee478:     	mov	x8, x0
1006ee47c:     	ldp	x0, x28, [x21, #0x60]
1006ee480:     	ldr	x26, [x21, #0x70]
1006ee484:     	str	x25, [x21, #0x60]
1006ee488:     	ldr	x9, [x25]
1006ee48c:     	add	x9, x9, #0x1
1006ee490:     	str	x9, [x25]
1006ee494:     	stp	x8, xzr, [x21, #0x68]
1006ee498:     	cbz	x0, 0x1006ee4b8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xb90>
1006ee49c:     	ldr	x8, [x0]
1006ee4a0:     	subs	x8, x8, #0x1
1006ee4a4:     	str	x8, [x0]
1006ee4a8:     	b.ne	0x1006ee4b8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xb90>
1006ee4ac:     	ldr	x8, [x0, #0x8]
1006ee4b0:     	ldr	x8, [x8, #0x30]
1006ee4b4:     	blr	x8
1006ee4b8:     	cbz	x28, 0x1006ee4dc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbb4>
1006ee4bc:     	ldr	x8, [x28]
1006ee4c0:     	subs	x8, x8, #0x1
1006ee4c4:     	str	x8, [x28]
1006ee4c8:     	b.ne	0x1006ee4dc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbb4>
1006ee4cc:     	ldr	x8, [x28, #0x8]
1006ee4d0:     	ldr	x8, [x8, #0x30]
1006ee4d4:     	mov	x0, x28
1006ee4d8:     	blr	x8
1006ee4dc:     	cbz	x26, 0x1006ee500 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbd8>
1006ee4e0:     	ldr	x8, [x26]
1006ee4e4:     	subs	x8, x8, #0x1
1006ee4e8:     	str	x8, [x26]
1006ee4ec:     	b.ne	0x1006ee500 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbd8>
1006ee4f0:     	ldr	x8, [x26, #0x8]
1006ee4f4:     	ldr	x8, [x8, #0x30]
1006ee4f8:     	mov	x0, x26
1006ee4fc:     	blr	x8
1006ee500:     	ldr	q0, [x21, #0x60]
1006ee504:     	stur	q0, [x29, #-0xa0]
1006ee508:     	ldr	x8, [x21, #0x70]
1006ee50c:     	stur	x8, [x29, #-0x90]
1006ee510:     	stp	xzr, xzr, [x21, #0x68]
1006ee514:     	stur	xzr, [x21, #0x60]
1006ee518:     	mov	w28, #0x1e              ; =30
1006ee51c:     	adrp	x26, 0x1025fe000 <__MergedGlobals.106+0x340>
1006ee520:     	ldur	q0, [x29, #-0xa0]
1006ee524:     	str	q0, [sp, #0xc0]
1006ee528:     	ldur	x8, [x29, #-0x90]
1006ee52c:     	str	x8, [sp, #0xd0]
1006ee530:     	stp	xzr, xzr, [x29, #-0x98]
1006ee534:     	stur	xzr, [x29, #-0xa0]
1006ee538:     	cbz	x27, 0x1006ee55c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xc34>
1006ee53c:     	ldr	x8, [x27]
1006ee540:     	subs	x8, x8, #0x1
1006ee544:     	str	x8, [x27]
1006ee548:     	b.ne	0x1006ee55c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xc34>
1006ee54c:     	ldr	x8, [x27, #0x8]
1006ee550:     	ldr	x8, [x8, #0x30]
1006ee554:     	mov	x0, x27
1006ee558:     	blr	x8
1006ee55c:     	ldr	x0, [sp, #0x28]
1006ee560:     	ldr	x8, [x0]
1006ee564:     	subs	x8, x8, #0x1
1006ee568:     	str	x8, [x0]
1006ee56c:     	b.ne	0x1006ee57c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xc54>
1006ee570:     	ldr	x8, [x0, #0x8]
1006ee574:     	ldr	x8, [x8, #0x30]
1006ee578:     	blr	x8
1006ee57c:     	ldr	q0, [sp, #0xc0]
1006ee580:     	stur	q0, [x29, #-0xa0]
1006ee584:     	ldr	x8, [sp, #0xd0]
1006ee588:     	stur	x8, [x29, #-0x90]
1006ee58c:     	mov	x23, x26
1006ee590:     	ldur	q0, [x29, #-0xa0]
1006ee594:     	str	q0, [sp, #0xa0]
1006ee598:     	ldur	x8, [x29, #-0x90]
1006ee59c:     	str	x8, [sp, #0xb0]
1006ee5a0:     	stp	xzr, xzr, [x29, #-0x98]
1006ee5a4:     	stur	xzr, [x29, #-0xa0]
1006ee5a8:     	ldr	x25, [x21, #0x140]
1006ee5ac:     	cbz	x25, 0x1006ee5bc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xc94>
1006ee5b0:     	ldr	x8, [x25]
1006ee5b4:     	add	x8, x8, #0x1
1006ee5b8:     	str	x8, [x25]
1006ee5bc:     	ldr	x26, [sp, #0xb0]
1006ee5c0:     	mov	x0, x22
1006ee5c4:     	mov	x1, x28
1006ee5c8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ee5cc:     	cbz	x26, 0x1006ee5e0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xcb8>
1006ee5d0:     	str	x26, [x0, #0x10]
1006ee5d4:     	ldr	x8, [x26]
1006ee5d8:     	add	x8, x8, #0x1
1006ee5dc:     	str	x8, [x26]
1006ee5e0:     	ldr	x8, [sp, #0xb0]
1006ee5e4:     	cbz	x8, 0x1006ee610 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xce8>
1006ee5e8:     	ldr	x9, [x8]
1006ee5ec:     	subs	x9, x9, #0x1
1006ee5f0:     	str	x9, [x8]
1006ee5f4:     	b.ne	0x1006ee610 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xce8>
1006ee5f8:     	ldr	x9, [x8, #0x8]
1006ee5fc:     	ldr	x9, [x9, #0x30]
1006ee600:     	mov	x26, x0
1006ee604:     	mov	x0, x8
1006ee608:     	blr	x9
1006ee60c:     	mov	x0, x26
1006ee610:     	str	x0, [sp, #0xb0]
1006ee614:     	add	x1, sp, #0xa0
1006ee618:     	mov	x0, x21
1006ee61c:     	bl	0x1006ebc1c <_PUBLISH_CURRENT_EXCEPTION>
1006ee620:     	ldr	x8, [x21, #0x140]
1006ee624:     	ldr	x1, [x8, #0x8]
1006ee628:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ee62c:     	ldr	x8, [x8, #0xc0]
1006ee630:     	ldr	x2, [x8]
1006ee634:     	mov	x0, x21
1006ee638:     	bl	0x1006ebd5c <_EXCEPTION_MATCH_BOOL>
1006ee63c:     	str	w0, [sp, #0x28]
1006ee640:     	cbz	w0, 0x1006ee6dc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xdb4>
1006ee644:     	ldr	x8, [x21, #0x140]
1006ee648:     	ldr	x9, [x8, #0x8]
1006ee64c:     	ldr	x10, [x8, #0x28]
1006ee650:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ee654:     	ldr	x26, [x26, #0x388]
1006ee658:     	cmp	x10, #0x0
1006ee65c:     	csel	x10, x26, x10, eq
1006ee660:     	mov	w11, #0x1c              ; =28
1006ee664:     	str	w11, [x22, #0x28]
1006ee668:     	stp	x9, x8, [x29, #-0x80]
1006ee66c:     	stur	x10, [x29, #-0x70]
1006ee670:     	sub	x2, x29, #0x80
1006ee674:     	mov	x0, x21
1006ee678:     	ldr	x1, [sp, #0x38]
1006ee67c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006ee680:     	cbz	x0, 0x1006ee704 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xddc>
1006ee684:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ee688:     	ldr	x8, [x8, #0x3a0]
1006ee68c:     	cmp	x0, x8
1006ee690:     	b.eq	0x1006ee72c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe04>
1006ee694:     	mov	w28, #0x0               ; =0
1006ee698:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006ee69c:     	ldr	x8, [x8, #0x380]
1006ee6a0:     	cmp	x0, x8
1006ee6a4:     	b.eq	0x1006ee730 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe08>
1006ee6a8:     	cmp	x0, x26
1006ee6ac:     	mov	x26, x23
1006ee6b0:     	ldr	x23, [sp, #0x30]
1006ee6b4:     	b.eq	0x1006ee790 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe68>
1006ee6b8:     	ldr	x8, [x0, #0x8]
1006ee6bc:     	ldr	x9, [x8, #0x60]
1006ee6c0:     	cbz	x9, 0x1006ee73c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe14>
1006ee6c4:     	ldr	x9, [x9, #0x48]
1006ee6c8:     	cbz	x9, 0x1006ee73c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe14>
1006ee6cc:     	str	x0, [sp, #0x20]
1006ee6d0:     	blr	x9
1006ee6d4:     	sxtw	x0, w0
1006ee6d8:     	b	0x1006ee770 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe48>
1006ee6dc:     	sub	x1, x29, #0xa0
1006ee6e0:     	mov	x0, x21
1006ee6e4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006ee6e8:     	tbz	w0, #0x0, 0x1006eedd8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x14b0>
1006ee6ec:     	mov	w28, #0x0               ; =0
1006ee6f0:     	mov	x26, x23
1006ee6f4:     	ldur	x8, [x29, #-0x90]
1006ee6f8:     	ldr	x23, [sp, #0x30]
1006ee6fc:     	cbnz	x8, 0x1006ee7f4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xecc>
1006ee700:     	b	0x1006ee808 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xee0>
1006ee704:     	ldr	q0, [x21, #0x60]
1006ee708:     	stur	q0, [x29, #-0xa0]
1006ee70c:     	ldr	x8, [x21, #0x70]
1006ee710:     	stur	x8, [x29, #-0x90]
1006ee714:     	stp	xzr, xzr, [x21, #0x68]
1006ee718:     	str	xzr, [x21, #0x60]
1006ee71c:     	mov	w28, #0x1c              ; =28
1006ee720:     	mov	x26, x23
1006ee724:     	ldr	x23, [sp, #0x30]
1006ee728:     	b	0x1006ee808 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xee0>
1006ee72c:     	mov	w28, #0x1               ; =1
1006ee730:     	mov	x26, x23
1006ee734:     	ldr	x23, [sp, #0x30]
1006ee738:     	b	0x1006ee790 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe68>
1006ee73c:     	ldr	x9, [x8, #0x70]
1006ee740:     	cbz	x9, 0x1006ee758 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe30>
1006ee744:     	ldr	x9, [x9]
1006ee748:     	cbz	x9, 0x1006ee758 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe30>
1006ee74c:     	str	x0, [sp, #0x20]
1006ee750:     	blr	x9
1006ee754:     	b	0x1006ee770 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe48>
1006ee758:     	ldr	x8, [x8, #0x68]
1006ee75c:     	cbz	x8, 0x1006ee78c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe64>
1006ee760:     	ldr	x8, [x8]
1006ee764:     	cbz	x8, 0x1006ee78c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe64>
1006ee768:     	str	x0, [sp, #0x20]
1006ee76c:     	blr	x8
1006ee770:     	cmp	x0, #0x0
1006ee774:     	b.le	0x1006ee780 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe58>
1006ee778:     	mov	w28, #0x1               ; =1
1006ee77c:     	b	0x1006ee784 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe5c>
1006ee780:     	csetm	w28, ne
1006ee784:     	ldr	x0, [sp, #0x20]
1006ee788:     	b	0x1006ee790 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe68>
1006ee78c:     	mov	w28, #0x1               ; =1
1006ee790:     	ldr	x8, [x0]
1006ee794:     	subs	x8, x8, #0x1
1006ee798:     	str	x8, [x0]
1006ee79c:     	b.ne	0x1006ee7ac <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xe84>
1006ee7a0:     	ldr	x8, [x0, #0x8]
1006ee7a4:     	ldr	x8, [x8, #0x30]
1006ee7a8:     	blr	x8
1006ee7ac:     	cbz	w28, 0x1006ee7d8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xeb0>
1006ee7b0:     	cmn	w28, #0x1
1006ee7b4:     	b.ne	0x1006eebf8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x12d0>
1006ee7b8:     	ldr	q0, [x21, #0x60]
1006ee7bc:     	stur	q0, [x29, #-0xa0]
1006ee7c0:     	ldr	x8, [x21, #0x70]
1006ee7c4:     	stur	x8, [x29, #-0x90]
1006ee7c8:     	stp	xzr, xzr, [x21, #0x68]
1006ee7cc:     	str	xzr, [x21, #0x60]
1006ee7d0:     	mov	w28, #0x1c              ; =28
1006ee7d4:     	b	0x1006ee808 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xee0>
1006ee7d8:     	sub	x1, x29, #0xa0
1006ee7dc:     	mov	x0, x21
1006ee7e0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006ee7e4:     	tbz	w0, #0x0, 0x1006eedf0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x14c8>
1006ee7e8:     	mov	w28, #0x0               ; =0
1006ee7ec:     	ldur	x8, [x29, #-0x90]
1006ee7f0:     	cbz	x8, 0x1006ee808 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xee0>
1006ee7f4:     	ldr	x9, [x8, #0x18]
1006ee7f8:     	cmp	x9, x22
1006ee7fc:     	b.ne	0x1006ee808 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xee0>
1006ee800:     	ldr	w8, [x8, #0x24]
1006ee804:     	str	w8, [x22, #0x28]
1006ee808:     	ldur	q0, [x29, #-0xa0]
1006ee80c:     	stur	q0, [x29, #-0x80]
1006ee810:     	ldur	x8, [x29, #-0x90]
1006ee814:     	stur	x8, [x29, #-0x70]
1006ee818:     	stp	xzr, xzr, [x29, #-0x98]
1006ee81c:     	stur	xzr, [x29, #-0xa0]
1006ee820:     	ldr	x0, [x21, #0x140]
1006ee824:     	str	x25, [x21, #0x140]
1006ee828:     	cbz	x0, 0x1006ee848 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xf20>
1006ee82c:     	ldr	x8, [x0]
1006ee830:     	subs	x8, x8, #0x1
1006ee834:     	str	x8, [x0]
1006ee838:     	b.ne	0x1006ee848 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xf20>
1006ee83c:     	ldr	x8, [x0, #0x8]
1006ee840:     	ldr	x8, [x8, #0x30]
1006ee844:     	blr	x8
1006ee848:     	ldur	q0, [x29, #-0x80]
1006ee84c:     	str	q0, [sp, #0x80]
1006ee850:     	ldur	x8, [x29, #-0x70]
1006ee854:     	str	x8, [sp, #0x90]
1006ee858:     	stp	xzr, xzr, [x29, #-0x98]
1006ee85c:     	stur	xzr, [x29, #-0xa0]
1006ee860:     	ldr	w8, [sp, #0x28]
1006ee864:     	cbz	w8, 0x1006eebb8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1290>
1006ee868:     	ldur	q0, [x29, #-0x80]
1006ee86c:     	stur	q0, [x29, #-0xa0]
1006ee870:     	ldur	x8, [x29, #-0x70]
1006ee874:     	stur	x8, [x29, #-0x90]
1006ee878:     	ldr	x0, [sp, #0x38]
1006ee87c:     	ldur	q0, [x29, #-0xa0]
1006ee880:     	str	q0, [sp, #0x60]
1006ee884:     	ldur	x8, [x29, #-0x90]
1006ee888:     	str	x8, [sp, #0x70]
1006ee88c:     	stp	xzr, xzr, [x29, #-0x98]
1006ee890:     	stur	xzr, [x29, #-0xa0]
1006ee894:     	ldr	x8, [x24]
1006ee898:     	subs	x8, x8, #0x1
1006ee89c:     	str	x8, [x24]
1006ee8a0:     	b.ne	0x1006ee8bc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xf94>
1006ee8a4:     	ldr	x8, [x24, #0x8]
1006ee8a8:     	ldr	x8, [x8, #0x30]
1006ee8ac:     	mov	x25, x0
1006ee8b0:     	mov	x0, x24
1006ee8b4:     	blr	x8
1006ee8b8:     	mov	x0, x25
1006ee8bc:     	cbz	x23, 0x1006ee8d0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xfa8>
1006ee8c0:     	ldr	x8, [x23]
1006ee8c4:     	subs	x8, x8, #0x1
1006ee8c8:     	str	x8, [x23]
1006ee8cc:     	b.eq	0x1006eeb74 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x124c>
1006ee8d0:     	cbz	x0, 0x1006ee8e4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xfbc>
1006ee8d4:     	ldr	x8, [x0]
1006ee8d8:     	subs	x8, x8, #0x1
1006ee8dc:     	str	x8, [x0]
1006ee8e0:     	b.eq	0x1006eeb94 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x126c>
1006ee8e4:     	ldr	q0, [sp, #0x60]
1006ee8e8:     	stur	q0, [x29, #-0xa0]
1006ee8ec:     	ldr	x23, [sp, #0x70]
1006ee8f0:     	stur	x23, [x29, #-0x90]
1006ee8f4:     	cbz	x23, 0x1006edaf4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1cc>
1006ee8f8:     	ldr	x8, [x23, #0x18]
1006ee8fc:     	cmp	x8, x22
1006ee900:     	b.eq	0x1006ee954 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x102c>
1006ee904:     	mov	x0, x22
1006ee908:     	mov	x1, x28
1006ee90c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006ee910:     	str	x23, [x0, #0x10]
1006ee914:     	ldr	x8, [x23]
1006ee918:     	add	x8, x8, #0x1
1006ee91c:     	str	x8, [x23]
1006ee920:     	ldur	x8, [x29, #-0x90]
1006ee924:     	cbz	x8, 0x1006ee950 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1028>
1006ee928:     	ldr	x9, [x8]
1006ee92c:     	subs	x9, x9, #0x1
1006ee930:     	str	x9, [x8]
1006ee934:     	b.ne	0x1006ee950 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1028>
1006ee938:     	ldr	x9, [x8, #0x8]
1006ee93c:     	ldr	x9, [x9, #0x30]
1006ee940:     	mov	x23, x0
1006ee944:     	mov	x0, x8
1006ee948:     	blr	x9
1006ee94c:     	mov	x0, x23
1006ee950:     	stur	x0, [x29, #-0x90]
1006ee954:     	stp	x19, x27, [sp, #0x8]
1006ee958:     	str	x20, [sp]
1006ee95c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006ee960:     	add	x1, x1, #0x97d
1006ee964:     	mov	x0, x22
1006ee968:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006ee96c:     	ldr	x0, [x26, #0x6d8]
1006ee970:     	cmp	x22, x0
1006ee974:     	b.ne	0x1006ee998 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1070>
1006ee978:     	ldr	x8, [x0]
1006ee97c:     	subs	x8, x8, #0x1
1006ee980:     	str	x8, [x0]
1006ee984:     	b.ne	0x1006ee994 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x106c>
1006ee988:     	ldr	x8, [x0, #0x8]
1006ee98c:     	ldr	x8, [x8, #0x30]
1006ee990:     	blr	x8
1006ee994:     	str	xzr, [x26, #0x6d8]
1006ee998:     	ldr	x8, [x21, #0x38]
1006ee99c:     	ldr	x9, [x8, #0x8]
1006ee9a0:     	ldp	x22, x9, [x9, #0x28]
1006ee9a4:     	str	x9, [x8, #0x8]
1006ee9a8:     	mov	w8, #-0x1               ; =-1
1006ee9ac:     	str	w8, [x22, #0x40]
1006ee9b0:     	ldr	x0, [x22, #0x10]
1006ee9b4:     	cbz	x0, 0x1006ee9cc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x10a4>
1006ee9b8:     	str	xzr, [x22, #0x10]
1006ee9bc:     	ldr	x8, [x0]
1006ee9c0:     	subs	x8, x8, #0x1
1006ee9c4:     	str	x8, [x0]
1006ee9c8:     	b.eq	0x1006eeb54 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x122c>
1006ee9cc:     	ldr	x8, [x22]
1006ee9d0:     	subs	x8, x8, #0x1
1006ee9d4:     	str	x8, [x22]
1006ee9d8:     	b.ne	0x1006ee9ec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x10c4>
1006ee9dc:     	ldr	x8, [x22, #0x8]
1006ee9e0:     	ldr	x8, [x8, #0x30]
1006ee9e4:     	mov	x0, x22
1006ee9e8:     	blr	x8
1006ee9ec:     	str	xzr, [x22, #0x88]
1006ee9f0:     	ldur	q0, [x29, #-0xa0]
1006ee9f4:     	str	q0, [sp, #0x40]
1006ee9f8:     	ldur	x8, [x29, #-0x90]
1006ee9fc:     	str	x8, [sp, #0x50]
1006eea00:     	stp	xzr, xzr, [x29, #-0xa0]
1006eea04:     	stur	xzr, [x29, #-0x90]
1006eea08:     	cbz	x27, 0x1006eea2c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1104>
1006eea0c:     	ldr	x8, [x27]
1006eea10:     	subs	x8, x8, #0x1
1006eea14:     	str	x8, [x27]
1006eea18:     	b.ne	0x1006eea2c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1104>
1006eea1c:     	ldr	x8, [x27, #0x8]
1006eea20:     	ldr	x8, [x8, #0x30]
1006eea24:     	mov	x0, x27
1006eea28:     	blr	x8
1006eea2c:     	ldr	q0, [sp, #0x40]
1006eea30:     	stur	q0, [x29, #-0xa0]
1006eea34:     	ldr	x8, [sp, #0x50]
1006eea38:     	stur	x8, [x29, #-0x90]
1006eea3c:     	ldr	x8, [x20]
1006eea40:     	subs	x8, x8, #0x1
1006eea44:     	str	x8, [x20]
1006eea48:     	b.eq	0x1006eeb20 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x11f8>
1006eea4c:     	ldr	x8, [x19]
1006eea50:     	subs	x8, x8, #0x1
1006eea54:     	str	x8, [x19]
1006eea58:     	b.eq	0x1006eeb40 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1218>
1006eea5c:     	ldur	x8, [x29, #-0x90]
1006eea60:     	ldp	x0, x20, [x21, #0x60]
1006eea64:     	ldr	x19, [x21, #0x70]
1006eea68:     	ldur	q0, [x29, #-0xa0]
1006eea6c:     	str	q0, [x21, #0x60]
1006eea70:     	str	x8, [x21, #0x70]
1006eea74:     	cbz	x0, 0x1006eea94 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x116c>
1006eea78:     	ldr	x8, [x0]
1006eea7c:     	subs	x8, x8, #0x1
1006eea80:     	str	x8, [x0]
1006eea84:     	b.ne	0x1006eea94 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x116c>
1006eea88:     	ldr	x8, [x0, #0x8]
1006eea8c:     	ldr	x8, [x8, #0x30]
1006eea90:     	blr	x8
1006eea94:     	cbz	x20, 0x1006eeab8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1190>
1006eea98:     	ldr	x8, [x20]
1006eea9c:     	subs	x8, x8, #0x1
1006eeaa0:     	str	x8, [x20]
1006eeaa4:     	b.ne	0x1006eeab8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1190>
1006eeaa8:     	ldr	x8, [x20, #0x8]
1006eeaac:     	ldr	x8, [x8, #0x30]
1006eeab0:     	mov	x0, x20
1006eeab4:     	blr	x8
1006eeab8:     	mov	x0, #0x0                ; =0
1006eeabc:     	cbz	x19, 0x1006eeae8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x11c0>
1006eeac0:     	ldr	x8, [x19]
1006eeac4:     	subs	x8, x8, #0x1
1006eeac8:     	str	x8, [x19]
1006eeacc:     	b.ne	0x1006eeae8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x11c0>
1006eead0:     	ldr	x8, [x19, #0x8]
1006eead4:     	ldr	x8, [x8, #0x30]
1006eead8:     	mov	x20, x0
1006eeadc:     	mov	x0, x19
1006eeae0:     	blr	x8
1006eeae4:     	mov	x0, x20
1006eeae8:     	ldur	x8, [x29, #-0x68]
1006eeaec:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006eeaf0:     	ldr	x9, [x9, #0x10]
1006eeaf4:     	ldr	x9, [x9]
1006eeaf8:     	cmp	x9, x8
1006eeafc:     	b.ne	0x1006eee00 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x14d8>
1006eeb00:     	ldp	x29, x30, [sp, #0x1a0]
1006eeb04:     	ldp	x20, x19, [sp, #0x190]
1006eeb08:     	ldp	x22, x21, [sp, #0x180]
1006eeb0c:     	ldp	x24, x23, [sp, #0x170]
1006eeb10:     	ldp	x26, x25, [sp, #0x160]
1006eeb14:     	ldp	x28, x27, [sp, #0x150]
1006eeb18:     	add	sp, sp, #0x1b0
1006eeb1c:     	ret
1006eeb20:     	ldr	x8, [x20, #0x8]
1006eeb24:     	ldr	x8, [x8, #0x30]
1006eeb28:     	mov	x0, x20
1006eeb2c:     	blr	x8
1006eeb30:     	ldr	x8, [x19]
1006eeb34:     	subs	x8, x8, #0x1
1006eeb38:     	str	x8, [x19]
1006eeb3c:     	b.ne	0x1006eea5c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1134>
1006eeb40:     	ldr	x8, [x19, #0x8]
1006eeb44:     	ldr	x8, [x8, #0x30]
1006eeb48:     	mov	x0, x19
1006eeb4c:     	blr	x8
1006eeb50:     	b	0x1006eea5c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1134>
1006eeb54:     	ldr	x8, [x0, #0x8]
1006eeb58:     	ldr	x8, [x8, #0x30]
1006eeb5c:     	blr	x8
1006eeb60:     	ldr	x8, [x22]
1006eeb64:     	subs	x8, x8, #0x1
1006eeb68:     	str	x8, [x22]
1006eeb6c:     	b.ne	0x1006ee9ec <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x10c4>
1006eeb70:     	b	0x1006ee9dc <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x10b4>
1006eeb74:     	ldr	x8, [x23, #0x8]
1006eeb78:     	ldr	x8, [x8, #0x30]
1006eeb7c:     	mov	x24, x0
1006eeb80:     	mov	x0, x23
1006eeb84:     	blr	x8
1006eeb88:     	mov	x0, x24
1006eeb8c:     	cbnz	x24, 0x1006ee8d4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xfac>
1006eeb90:     	b	0x1006ee8e4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xfbc>
1006eeb94:     	ldr	x8, [x0, #0x8]
1006eeb98:     	ldr	x8, [x8, #0x30]
1006eeb9c:     	blr	x8
1006eeba0:     	ldr	q0, [sp, #0x60]
1006eeba4:     	stur	q0, [x29, #-0xa0]
1006eeba8:     	ldr	x23, [sp, #0x70]
1006eebac:     	stur	x23, [x29, #-0x90]
1006eebb0:     	cbnz	x23, 0x1006ee8f8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xfd0>
1006eebb4:     	b	0x1006edaf4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1cc>
1006eebb8:     	mov	w8, #0x1c               ; =28
1006eebbc:     	str	w8, [x22, #0x28]
1006eebc0:     	adrp	x8, 0x1025fe000 <__MergedGlobals.106+0x340>
1006eebc4:     	ldr	x2, [x8, #0x718]
1006eebc8:     	mov	x0, x21
1006eebcc:     	ldr	x1, [sp, #0x38]
1006eebd0:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006eebd4:     	cbz	x0, 0x1006eec78 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1350>
1006eebd8:     	ldr	x8, [x0]
1006eebdc:     	subs	x8, x8, #0x1
1006eebe0:     	str	x8, [x0]
1006eebe4:     	b.ne	0x1006ee868 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xf40>
1006eebe8:     	ldr	x8, [x0, #0x8]
1006eebec:     	ldr	x8, [x8, #0x30]
1006eebf0:     	blr	x8
1006eebf4:     	b	0x1006ee868 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xf40>
1006eebf8:     	ldr	x0, [x21, #0x140]
1006eebfc:     	str	x25, [x21, #0x140]
1006eec00:     	cbz	x0, 0x1006eec20 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x12f8>
1006eec04:     	ldr	x8, [x0]
1006eec08:     	subs	x8, x8, #0x1
1006eec0c:     	str	x8, [x0]
1006eec10:     	b.ne	0x1006eec20 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x12f8>
1006eec14:     	ldr	x8, [x0, #0x8]
1006eec18:     	ldr	x8, [x8, #0x30]
1006eec1c:     	blr	x8
1006eec20:     	ldr	x0, [x21, #0x38]
1006eec24:     	bl	0x1006e9fa0 <_popFrameStack>
1006eec28:     	ldr	x8, [x24]
1006eec2c:     	subs	x8, x8, #0x1
1006eec30:     	str	x8, [x24]
1006eec34:     	b.eq	0x1006eeca0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1378>
1006eec38:     	ldr	x8, [x23]
1006eec3c:     	subs	x8, x8, #0x1
1006eec40:     	str	x8, [x23]
1006eec44:     	b.eq	0x1006eecc0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1398>
1006eec48:     	ldr	x0, [sp, #0x38]
1006eec4c:     	ldr	x8, [x0]
1006eec50:     	subs	x8, x8, #0x1
1006eec54:     	str	x8, [x0]
1006eec58:     	b.eq	0x1006eece4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x13bc>
1006eec5c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006eec60:     	ldr	x8, [x8, #0x388]
1006eec64:     	ldr	x9, [x8]
1006eec68:     	add	x9, x9, #0x1
1006eec6c:     	str	x9, [x8]
1006eec70:     	cbnz	x27, 0x1006eed08 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x13e0>
1006eec74:     	b	0x1006eed28 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1400>
1006eec78:     	ldr	q0, [x21, #0x60]
1006eec7c:     	stur	q0, [x29, #-0xa0]
1006eec80:     	ldr	x8, [x21, #0x70]
1006eec84:     	stur	x8, [x29, #-0x90]
1006eec88:     	stp	xzr, xzr, [x21, #0x68]
1006eec8c:     	str	xzr, [x21, #0x60]
1006eec90:     	add	x0, sp, #0x80
1006eec94:     	bl	0x1006ebf50 <_RELEASE_ERROR_OCCURRED_STATE>
1006eec98:     	mov	w28, #0x1c              ; =28
1006eec9c:     	b	0x1006ee878 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xf50>
1006eeca0:     	ldr	x8, [x24, #0x8]
1006eeca4:     	ldr	x8, [x8, #0x30]
1006eeca8:     	mov	x0, x24
1006eecac:     	blr	x8
1006eecb0:     	ldr	x8, [x23]
1006eecb4:     	subs	x8, x8, #0x1
1006eecb8:     	str	x8, [x23]
1006eecbc:     	b.ne	0x1006eec48 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1320>
1006eecc0:     	ldr	x8, [x23, #0x8]
1006eecc4:     	ldr	x8, [x8, #0x30]
1006eecc8:     	mov	x0, x23
1006eeccc:     	blr	x8
1006eecd0:     	ldr	x0, [sp, #0x38]
1006eecd4:     	ldr	x8, [x0]
1006eecd8:     	subs	x8, x8, #0x1
1006eecdc:     	str	x8, [x0]
1006eece0:     	b.ne	0x1006eec5c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1334>
1006eece4:     	ldr	x8, [x0, #0x8]
1006eece8:     	ldr	x8, [x8, #0x30]
1006eecec:     	blr	x8
1006eecf0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006eecf4:     	ldr	x8, [x8, #0x388]
1006eecf8:     	ldr	x9, [x8]
1006eecfc:     	add	x9, x9, #0x1
1006eed00:     	str	x9, [x8]
1006eed04:     	cbz	x27, 0x1006eed28 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1400>
1006eed08:     	ldr	x8, [x27]
1006eed0c:     	subs	x8, x8, #0x1
1006eed10:     	str	x8, [x27]
1006eed14:     	b.ne	0x1006eed28 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1400>
1006eed18:     	ldr	x8, [x27, #0x8]
1006eed1c:     	ldr	x8, [x8, #0x30]
1006eed20:     	mov	x0, x27
1006eed24:     	blr	x8
1006eed28:     	ldr	x8, [x20]
1006eed2c:     	subs	x8, x8, #0x1
1006eed30:     	str	x8, [x20]
1006eed34:     	b.ne	0x1006eed48 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x1420>
1006eed38:     	ldr	x8, [x20, #0x8]
1006eed3c:     	ldr	x8, [x8, #0x30]
1006eed40:     	mov	x0, x20
1006eed44:     	blr	x8
1006eed48:     	ldr	x8, [x19]
1006eed4c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006eed50:     	ldr	x0, [x0, #0x388]
1006eed54:     	subs	x8, x8, #0x1
1006eed58:     	str	x8, [x19]
1006eed5c:     	b.ne	0x1006eeae8 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x11c0>
1006eed60:     	b	0x1006eead0 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0x11a8>
1006eed64:     	mov	w28, #0x1f              ; =31
1006eed68:     	b	0x1006ee51c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbf4>
1006eed6c:     	ldr	x8, [x0, #0x8]
1006eed70:     	ldr	x8, [x8, #0x30]
1006eed74:     	blr	x8
1006eed78:     	mov	w28, #0x1f              ; =31
1006eed7c:     	b	0x1006ee520 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbf8>
1006eed80:     	ldur	x27, [x21, #0x60]
1006eed84:     	stur	x27, [x29, #-0xa0]
1006eed88:     	ldur	q0, [x21, #0x68]
1006eed8c:     	sub	x8, x29, #0xa0
1006eed90:     	stur	q0, [x8, #0x8]
1006eed94:     	stp	xzr, xzr, [x21, #0x60]
1006eed98:     	stur	xzr, [x21, #0x70]
1006eed9c:     	mov	w28, #0x1d              ; =29
1006eeda0:     	mov	x27, x26
1006eeda4:     	b	0x1006ee51c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbf4>
1006eeda8:     	str	xzr, [x21, #0x90]
1006eedac:     	mov	x0, x21
1006eedb0:     	bl	0x1006ed878 <_SET_CURRENT_EXCEPTION_TYPE0>
1006eedb4:     	ldr	x8, [x21, #0x60]
1006eedb8:     	stur	x8, [x29, #-0xa0]
1006eedbc:     	ldur	q0, [x21, #0x68]
1006eedc0:     	sub	x8, x29, #0xa0
1006eedc4:     	stur	q0, [x8, #0x8]
1006eedc8:     	stp	xzr, xzr, [x21, #0x60]
1006eedcc:     	stur	xzr, [x21, #0x70]
1006eedd0:     	mov	w28, #0x1d              ; =29
1006eedd4:     	b	0x1006ee51c <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xbf4>
1006eedd8:     	mov	w28, #0x1c              ; =28
1006eeddc:     	mov	x26, x23
1006eede0:     	ldur	x8, [x29, #-0x90]
1006eede4:     	ldr	x23, [sp, #0x30]
1006eede8:     	cbnz	x8, 0x1006ee7f4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xecc>
1006eedec:     	b	0x1006ee808 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xee0>
1006eedf0:     	mov	w28, #0x1c              ; =28
1006eedf4:     	ldur	x8, [x29, #-0x90]
1006eedf8:     	cbnz	x8, 0x1006ee7f4 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xecc>
1006eedfc:     	b	0x1006ee808 <_impl_backend$services$canvas_collaboration$media_blocks$$$function__4_discard+0xee0>
1006eee00:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

