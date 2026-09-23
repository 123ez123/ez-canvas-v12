; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.cli_providers.codex_text_stream_protocol
; NOT original source code.

000000010080d0b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__>:
10080d0b0:     	sub	sp, sp, #0x100
10080d0b4:     	stp	x28, x27, [sp, #0xa0]
10080d0b8:     	stp	x26, x25, [sp, #0xb0]
10080d0bc:     	stp	x24, x23, [sp, #0xc0]
10080d0c0:     	stp	x22, x21, [sp, #0xd0]
10080d0c4:     	stp	x20, x19, [sp, #0xe0]
10080d0c8:     	stp	x29, x30, [sp, #0xf0]
10080d0cc:     	add	x29, sp, #0xf0
10080d0d0:     	mov	x22, x0
10080d0d4:     	ldp	x25, x24, [x2]
10080d0d8:     	ldp	x23, x28, [x2, #0x10]
10080d0dc:     	ldp	x20, x19, [x2, #0x20]
10080d0e0:     	stp	xzr, xzr, [x29, #-0x70]
10080d0e4:     	stur	xzr, [x29, #-0x60]
10080d0e8:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
10080d0ec:     	ldr	x26, [x27, #0xf80]
10080d0f0:     	cbz	x26, 0x10080d130 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x80>
10080d0f4:     	ldr	x8, [x26]
10080d0f8:     	cmp	x8, #0x2
10080d0fc:     	b.lt	0x10080d10c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x5c>
10080d100:     	sub	x8, x8, #0x1
10080d104:     	str	x8, [x26]
10080d108:     	b	0x10080d130 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x80>
10080d10c:     	ldr	x9, [x26, #0x10]
10080d110:     	cbz	x9, 0x10080d158 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xa8>
10080d114:     	subs	x8, x8, #0x1
10080d118:     	str	x8, [x26]
10080d11c:     	b.ne	0x10080d130 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x80>
10080d120:     	ldr	x8, [x26, #0x8]
10080d124:     	ldr	x8, [x8, #0x30]
10080d128:     	mov	x0, x26
10080d12c:     	blr	x8
10080d130:     	adrp	x21, 0x102604000 <__MergedGlobals.83+0x480>
10080d134:     	add	x21, x21, #0xf48
10080d138:     	ldr	x1, [x21]
10080d13c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10080d140:     	ldr	x2, [x8, #0xaf0]
10080d144:     	mov	x0, x22
10080d148:     	mov	w3, #0x30               ; =48
10080d14c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10080d150:     	mov	x26, x0
10080d154:     	str	x0, [x21, #0x38]
10080d158:     	ldr	x9, [x22, #0x38]
10080d15c:     	add	x10, x26, #0x58
10080d160:     	ldr	x8, [x9, #0x8]
10080d164:     	str	x8, [x26, #0x88]
10080d168:     	str	x10, [x9, #0x8]
10080d16c:     	cbz	x8, 0x10080d1b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x108>
10080d170:     	ldrb	w9, [x8, #0x45]
10080d174:     	cmp	w9, #0x1
10080d178:     	b.eq	0x10080d198 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xe8>
10080d17c:     	ldr	x9, [x8, #0x38]
10080d180:     	ldr	x10, [x8, #0x20]
10080d184:     	ldrsw	x11, [x10, #0xa8]
10080d188:     	add	x10, x10, x11, lsl #1
10080d18c:     	add	x10, x10, #0xb8
10080d190:     	cmp	x9, x10
10080d194:     	b.lo	0x10080d1b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x108>
10080d198:     	ldr	x9, [x26, #0x80]
10080d19c:     	cbz	x9, 0x10080d1b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x108>
10080d1a0:     	ldr	x8, [x8, #0x28]
10080d1a4:     	str	x8, [x9, #0x10]
10080d1a8:     	cbz	x8, 0x10080d1b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x108>
10080d1ac:     	ldr	x9, [x8]
10080d1b0:     	add	x9, x9, #0x1
10080d1b4:     	str	x9, [x8]
10080d1b8:     	str	wzr, [x26, #0x40]
10080d1bc:     	ldr	x8, [x26]
10080d1c0:     	add	x8, x8, #0x1
10080d1c4:     	str	x8, [x26]
10080d1c8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080d1cc:     	ldr	x2, [x8, #0xfc8]
10080d1d0:     	mov	x0, x22
10080d1d4:     	mov	x1, x25
10080d1d8:     	mov	x3, x24
10080d1dc:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10080d1e0:     	tbz	w0, #0x0, 0x10080d2a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x1f0>
10080d1e4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080d1e8:     	ldr	x2, [x8, #0xfd0]
10080d1ec:     	mov	x0, x22
10080d1f0:     	mov	x1, x24
10080d1f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080d1f8:     	cbz	x0, 0x10080d2c0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x210>
10080d1fc:     	mov	x27, x0
10080d200:     	str	x28, [sp, #0x38]
10080d204:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080d208:     	add	x8, x8, #0xf78
10080d20c:     	ldr	x2, [x8, #0x160]
10080d210:     	mov	x0, x22
10080d214:     	mov	x1, x20
10080d218:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080d21c:     	cbz	x0, 0x10080d2e0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x230>
10080d220:     	mov	x28, x0
10080d224:     	mov	w8, #0x10               ; =16
10080d228:     	str	w8, [x26, #0x28]
10080d22c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080d230:     	ldr	x2, [x8, #0xfd8]
10080d234:     	mov	x0, x22
10080d238:     	mov	x1, x28
10080d23c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10080d240:     	mov	x21, x0
10080d244:     	ldr	x8, [x28]
10080d248:     	subs	x8, x8, #0x1
10080d24c:     	str	x8, [x28]
10080d250:     	b.eq	0x10080d328 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x278>
10080d254:     	cbz	x21, 0x10080d33c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x28c>
10080d258:     	mov	w8, #0x10               ; =16
10080d25c:     	str	w8, [x26, #0x28]
10080d260:     	mov	x0, x22
10080d264:     	mov	x1, x27
10080d268:     	mov	x2, x21
10080d26c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10080d270:     	mov	x28, x0
10080d274:     	ldr	x8, [x27]
10080d278:     	subs	x8, x8, #0x1
10080d27c:     	str	x8, [x27]
10080d280:     	b.eq	0x10080d384 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x2d4>
10080d284:     	ldr	x8, [x21]
10080d288:     	subs	x8, x8, #0x1
10080d28c:     	str	x8, [x21]
10080d290:     	b.eq	0x10080d3a4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x2f4>
10080d294:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
10080d298:     	cbnz	x28, 0x10080d3bc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x30c>
10080d29c:     	b	0x10080d4c4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x414>
10080d2a0:     	ldr	q0, [x22, #0x60]
10080d2a4:     	stur	q0, [x29, #-0x70]
10080d2a8:     	ldr	x21, [x22, #0x70]
10080d2ac:     	stur	x21, [x29, #-0x60]
10080d2b0:     	stp	xzr, xzr, [x22, #0x68]
10080d2b4:     	str	xzr, [x22, #0x60]
10080d2b8:     	mov	w1, #0xf                ; =15
10080d2bc:     	b	0x10080d4e4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x434>
10080d2c0:     	ldr	q0, [x22, #0x60]
10080d2c4:     	stur	q0, [x29, #-0x70]
10080d2c8:     	ldr	x21, [x22, #0x70]
10080d2cc:     	stur	x21, [x29, #-0x60]
10080d2d0:     	stp	xzr, xzr, [x22, #0x68]
10080d2d4:     	str	xzr, [x22, #0x60]
10080d2d8:     	mov	w1, #0x10               ; =16
10080d2dc:     	b	0x10080d4e4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x434>
10080d2e0:     	ldr	q0, [x22, #0x60]
10080d2e4:     	stur	q0, [x29, #-0x70]
10080d2e8:     	ldr	x21, [x22, #0x70]
10080d2ec:     	stur	x21, [x29, #-0x60]
10080d2f0:     	stp	xzr, xzr, [x22, #0x68]
10080d2f4:     	str	xzr, [x22, #0x60]
10080d2f8:     	ldr	x8, [x27]
10080d2fc:     	subs	x8, x8, #0x1
10080d300:     	str	x8, [x27]
10080d304:     	ldr	x28, [sp, #0x38]
10080d308:     	b.ne	0x10080d31c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x26c>
10080d30c:     	ldr	x8, [x27, #0x8]
10080d310:     	ldr	x8, [x8, #0x30]
10080d314:     	mov	x0, x27
10080d318:     	blr	x8
10080d31c:     	mov	w1, #0x10               ; =16
10080d320:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
10080d324:     	b	0x10080d4e4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x434>
10080d328:     	ldr	x8, [x28, #0x8]
10080d32c:     	ldr	x8, [x8, #0x30]
10080d330:     	mov	x0, x28
10080d334:     	blr	x8
10080d338:     	cbnz	x21, 0x10080d258 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x1a8>
10080d33c:     	ldr	q0, [x22, #0x60]
10080d340:     	stur	q0, [x29, #-0x70]
10080d344:     	ldr	x21, [x22, #0x70]
10080d348:     	stur	x21, [x29, #-0x60]
10080d34c:     	stp	xzr, xzr, [x22, #0x68]
10080d350:     	str	xzr, [x22, #0x60]
10080d354:     	ldr	x8, [x27]
10080d358:     	subs	x8, x8, #0x1
10080d35c:     	str	x8, [x27]
10080d360:     	b.ne	0x10080d374 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x2c4>
10080d364:     	ldr	x8, [x27, #0x8]
10080d368:     	ldr	x8, [x8, #0x30]
10080d36c:     	mov	x0, x27
10080d370:     	blr	x8
10080d374:     	mov	w1, #0x10               ; =16
10080d378:     	ldr	x28, [sp, #0x38]
10080d37c:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
10080d380:     	b	0x10080d4e4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x434>
10080d384:     	ldr	x8, [x27, #0x8]
10080d388:     	ldr	x8, [x8, #0x30]
10080d38c:     	mov	x0, x27
10080d390:     	blr	x8
10080d394:     	ldr	x8, [x21]
10080d398:     	subs	x8, x8, #0x1
10080d39c:     	str	x8, [x21]
10080d3a0:     	b.ne	0x10080d294 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x1e4>
10080d3a4:     	ldr	x8, [x21, #0x8]
10080d3a8:     	ldr	x8, [x8, #0x30]
10080d3ac:     	mov	x0, x21
10080d3b0:     	blr	x8
10080d3b4:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
10080d3b8:     	cbz	x28, 0x10080d4c4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x414>
10080d3bc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080d3c0:     	ldr	x2, [x8, #0xfe0]
10080d3c4:     	mov	x0, x22
10080d3c8:     	mov	x1, x25
10080d3cc:     	mov	x3, x28
10080d3d0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10080d3d4:     	mov	x21, x0
10080d3d8:     	ldr	x8, [x28]
10080d3dc:     	subs	x8, x8, #0x1
10080d3e0:     	str	x8, [x28]
10080d3e4:     	b.ne	0x10080d3f8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x348>
10080d3e8:     	ldr	x8, [x28, #0x8]
10080d3ec:     	ldr	x8, [x8, #0x30]
10080d3f0:     	mov	x0, x28
10080d3f4:     	blr	x8
10080d3f8:     	tbz	w21, #0x0, 0x10080d4c4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x414>
10080d3fc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080d400:     	ldr	x2, [x8, #0xfe8]
10080d404:     	mov	x0, x22
10080d408:     	mov	x1, x24
10080d40c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080d410:     	cbz	x0, 0x10080d938 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x888>
10080d414:     	mov	x27, x0
10080d418:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080d41c:     	add	x8, x8, #0xf78
10080d420:     	ldr	x2, [x8, #0x160]
10080d424:     	mov	x0, x22
10080d428:     	mov	x1, x20
10080d42c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080d430:     	cbz	x0, 0x10080d7e4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x734>
10080d434:     	mov	x28, x0
10080d438:     	mov	w8, #0x11               ; =17
10080d43c:     	str	w8, [x26, #0x28]
10080d440:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080d444:     	ldr	x2, [x8, #0xff0]
10080d448:     	mov	x0, x22
10080d44c:     	mov	x1, x28
10080d450:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10080d454:     	mov	x21, x0
10080d458:     	ldr	x8, [x28]
10080d45c:     	subs	x8, x8, #0x1
10080d460:     	str	x8, [x28]
10080d464:     	b.ne	0x10080d478 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x3c8>
10080d468:     	ldr	x8, [x28, #0x8]
10080d46c:     	ldr	x8, [x8, #0x30]
10080d470:     	mov	x0, x28
10080d474:     	blr	x8
10080d478:     	cbz	x21, 0x10080d82c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x77c>
10080d47c:     	mov	w8, #0x11               ; =17
10080d480:     	str	w8, [x26, #0x28]
10080d484:     	mov	x0, x22
10080d488:     	mov	x1, x27
10080d48c:     	mov	x2, x21
10080d490:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10080d494:     	mov	x28, x0
10080d498:     	ldr	x8, [x27]
10080d49c:     	subs	x8, x8, #0x1
10080d4a0:     	str	x8, [x27]
10080d4a4:     	b.eq	0x10080d85c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x7ac>
10080d4a8:     	ldr	x8, [x21]
10080d4ac:     	subs	x8, x8, #0x1
10080d4b0:     	str	x8, [x21]
10080d4b4:     	b.eq	0x10080d87c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x7cc>
10080d4b8:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
10080d4bc:     	cbnz	x28, 0x10080d894 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x7e4>
10080d4c0:     	b	0x10080d938 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x888>
10080d4c4:     	ldr	q0, [x22, #0x60]
10080d4c8:     	stur	q0, [x29, #-0x70]
10080d4cc:     	ldr	x21, [x22, #0x70]
10080d4d0:     	stur	x21, [x29, #-0x60]
10080d4d4:     	stp	xzr, xzr, [x22, #0x68]
10080d4d8:     	str	xzr, [x22, #0x60]
10080d4dc:     	mov	w1, #0x10               ; =16
10080d4e0:     	ldr	x28, [sp, #0x38]
10080d4e4:     	cbz	x21, 0x10080d518 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x468>
10080d4e8:     	ldr	x8, [x21, #0x18]
10080d4ec:     	cmp	x8, x26
10080d4f0:     	b.eq	0x10080d554 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x4a4>
10080d4f4:     	mov	x0, x26
10080d4f8:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080d4fc:     	str	x21, [x0, #0x10]
10080d500:     	ldr	x8, [x21]
10080d504:     	add	x8, x8, #0x1
10080d508:     	str	x8, [x21]
10080d50c:     	ldur	x8, [x29, #-0x60]
10080d510:     	cbnz	x8, 0x10080d528 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x478>
10080d514:     	b	0x10080d550 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x4a0>
10080d518:     	mov	x0, x26
10080d51c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080d520:     	ldur	x8, [x29, #-0x60]
10080d524:     	cbz	x8, 0x10080d550 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x4a0>
10080d528:     	ldr	x9, [x8]
10080d52c:     	subs	x9, x9, #0x1
10080d530:     	str	x9, [x8]
10080d534:     	b.ne	0x10080d550 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x4a0>
10080d538:     	ldr	x9, [x8, #0x8]
10080d53c:     	ldr	x9, [x9, #0x30]
10080d540:     	mov	x21, x0
10080d544:     	mov	x0, x8
10080d548:     	blr	x9
10080d54c:     	mov	x0, x21
10080d550:     	stur	x0, [x29, #-0x60]
10080d554:     	stp	x20, x19, [sp, #0x20]
10080d558:     	stp	x23, x28, [sp, #0x10]
10080d55c:     	stp	x25, x24, [sp]
10080d560:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10080d564:     	add	x1, x1, #0xd69
10080d568:     	mov	x0, x26
10080d56c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10080d570:     	ldr	x0, [x27, #0xf80]
10080d574:     	cmp	x26, x0
10080d578:     	b.ne	0x10080d59c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x4ec>
10080d57c:     	ldr	x8, [x0]
10080d580:     	subs	x8, x8, #0x1
10080d584:     	str	x8, [x0]
10080d588:     	b.ne	0x10080d598 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x4e8>
10080d58c:     	ldr	x8, [x0, #0x8]
10080d590:     	ldr	x8, [x8, #0x30]
10080d594:     	blr	x8
10080d598:     	str	xzr, [x27, #0xf80]
10080d59c:     	ldr	x8, [x22, #0x38]
10080d5a0:     	ldr	x9, [x8, #0x8]
10080d5a4:     	ldp	x21, x9, [x9, #0x28]
10080d5a8:     	str	x9, [x8, #0x8]
10080d5ac:     	mov	w8, #-0x1               ; =-1
10080d5b0:     	str	w8, [x21, #0x40]
10080d5b4:     	ldr	x0, [x21, #0x10]
10080d5b8:     	cbz	x0, 0x10080d5d0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x520>
10080d5bc:     	str	xzr, [x21, #0x10]
10080d5c0:     	ldr	x8, [x0]
10080d5c4:     	subs	x8, x8, #0x1
10080d5c8:     	str	x8, [x0]
10080d5cc:     	b.eq	0x10080d6f0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x640>
10080d5d0:     	ldr	x8, [x21]
10080d5d4:     	subs	x8, x8, #0x1
10080d5d8:     	str	x8, [x21]
10080d5dc:     	b.eq	0x10080d70c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x65c>
10080d5e0:     	str	xzr, [x21, #0x88]
10080d5e4:     	ldr	x8, [x25]
10080d5e8:     	subs	x8, x8, #0x1
10080d5ec:     	str	x8, [x25]
10080d5f0:     	b.eq	0x10080d730 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x680>
10080d5f4:     	ldr	x8, [x24]
10080d5f8:     	subs	x8, x8, #0x1
10080d5fc:     	str	x8, [x24]
10080d600:     	b.eq	0x10080d750 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x6a0>
10080d604:     	ldr	x8, [x23]
10080d608:     	subs	x8, x8, #0x1
10080d60c:     	str	x8, [x23]
10080d610:     	b.eq	0x10080d770 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x6c0>
10080d614:     	ldr	x8, [x28]
10080d618:     	subs	x8, x8, #0x1
10080d61c:     	str	x8, [x28]
10080d620:     	b.eq	0x10080d790 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x6e0>
10080d624:     	ldr	x8, [x20]
10080d628:     	subs	x8, x8, #0x1
10080d62c:     	str	x8, [x20]
10080d630:     	b.eq	0x10080d7b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x700>
10080d634:     	ldr	x8, [x19]
10080d638:     	subs	x8, x8, #0x1
10080d63c:     	str	x8, [x19]
10080d640:     	b.eq	0x10080d7d0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x720>
10080d644:     	ldur	x8, [x29, #-0x60]
10080d648:     	ldp	x0, x20, [x22, #0x60]
10080d64c:     	ldr	x19, [x22, #0x70]
10080d650:     	ldur	q0, [x29, #-0x70]
10080d654:     	str	q0, [x22, #0x60]
10080d658:     	str	x8, [x22, #0x70]
10080d65c:     	cbz	x0, 0x10080d67c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x5cc>
10080d660:     	ldr	x8, [x0]
10080d664:     	subs	x8, x8, #0x1
10080d668:     	str	x8, [x0]
10080d66c:     	b.ne	0x10080d67c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x5cc>
10080d670:     	ldr	x8, [x0, #0x8]
10080d674:     	ldr	x8, [x8, #0x30]
10080d678:     	blr	x8
10080d67c:     	cbz	x20, 0x10080d6a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x5f0>
10080d680:     	ldr	x8, [x20]
10080d684:     	subs	x8, x8, #0x1
10080d688:     	str	x8, [x20]
10080d68c:     	b.ne	0x10080d6a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x5f0>
10080d690:     	ldr	x8, [x20, #0x8]
10080d694:     	ldr	x8, [x8, #0x30]
10080d698:     	mov	x0, x20
10080d69c:     	blr	x8
10080d6a0:     	mov	x0, #0x0                ; =0
10080d6a4:     	cbz	x19, 0x10080d6d0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x620>
10080d6a8:     	ldr	x8, [x19]
10080d6ac:     	subs	x8, x8, #0x1
10080d6b0:     	str	x8, [x19]
10080d6b4:     	b.ne	0x10080d6d0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x620>
10080d6b8:     	ldr	x8, [x19, #0x8]
10080d6bc:     	ldr	x8, [x8, #0x30]
10080d6c0:     	mov	x20, x0
10080d6c4:     	mov	x0, x19
10080d6c8:     	blr	x8
10080d6cc:     	mov	x0, x20
10080d6d0:     	ldp	x29, x30, [sp, #0xf0]
10080d6d4:     	ldp	x20, x19, [sp, #0xe0]
10080d6d8:     	ldp	x22, x21, [sp, #0xd0]
10080d6dc:     	ldp	x24, x23, [sp, #0xc0]
10080d6e0:     	ldp	x26, x25, [sp, #0xb0]
10080d6e4:     	ldp	x28, x27, [sp, #0xa0]
10080d6e8:     	add	sp, sp, #0x100
10080d6ec:     	ret
10080d6f0:     	ldr	x8, [x0, #0x8]
10080d6f4:     	ldr	x8, [x8, #0x30]
10080d6f8:     	blr	x8
10080d6fc:     	ldr	x8, [x21]
10080d700:     	subs	x8, x8, #0x1
10080d704:     	str	x8, [x21]
10080d708:     	b.ne	0x10080d5e0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x530>
10080d70c:     	ldr	x8, [x21, #0x8]
10080d710:     	ldr	x8, [x8, #0x30]
10080d714:     	mov	x0, x21
10080d718:     	blr	x8
10080d71c:     	str	xzr, [x21, #0x88]
10080d720:     	ldr	x8, [x25]
10080d724:     	subs	x8, x8, #0x1
10080d728:     	str	x8, [x25]
10080d72c:     	b.ne	0x10080d5f4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x544>
10080d730:     	ldr	x8, [x25, #0x8]
10080d734:     	ldr	x8, [x8, #0x30]
10080d738:     	mov	x0, x25
10080d73c:     	blr	x8
10080d740:     	ldr	x8, [x24]
10080d744:     	subs	x8, x8, #0x1
10080d748:     	str	x8, [x24]
10080d74c:     	b.ne	0x10080d604 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x554>
10080d750:     	ldr	x8, [x24, #0x8]
10080d754:     	ldr	x8, [x8, #0x30]
10080d758:     	mov	x0, x24
10080d75c:     	blr	x8
10080d760:     	ldr	x8, [x23]
10080d764:     	subs	x8, x8, #0x1
10080d768:     	str	x8, [x23]
10080d76c:     	b.ne	0x10080d614 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x564>
10080d770:     	ldr	x8, [x23, #0x8]
10080d774:     	ldr	x8, [x8, #0x30]
10080d778:     	mov	x0, x23
10080d77c:     	blr	x8
10080d780:     	ldr	x8, [x28]
10080d784:     	subs	x8, x8, #0x1
10080d788:     	str	x8, [x28]
10080d78c:     	b.ne	0x10080d624 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x574>
10080d790:     	ldr	x8, [x28, #0x8]
10080d794:     	ldr	x8, [x8, #0x30]
10080d798:     	mov	x0, x28
10080d79c:     	blr	x8
10080d7a0:     	ldr	x8, [x20]
10080d7a4:     	subs	x8, x8, #0x1
10080d7a8:     	str	x8, [x20]
10080d7ac:     	b.ne	0x10080d634 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x584>
10080d7b0:     	ldr	x8, [x20, #0x8]
10080d7b4:     	ldr	x8, [x8, #0x30]
10080d7b8:     	mov	x0, x20
10080d7bc:     	blr	x8
10080d7c0:     	ldr	x8, [x19]
10080d7c4:     	subs	x8, x8, #0x1
10080d7c8:     	str	x8, [x19]
10080d7cc:     	b.ne	0x10080d644 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x594>
10080d7d0:     	ldr	x8, [x19, #0x8]
10080d7d4:     	ldr	x8, [x8, #0x30]
10080d7d8:     	mov	x0, x19
10080d7dc:     	blr	x8
10080d7e0:     	b	0x10080d644 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x594>
10080d7e4:     	ldr	q0, [x22, #0x60]
10080d7e8:     	stur	q0, [x29, #-0x70]
10080d7ec:     	ldr	x21, [x22, #0x70]
10080d7f0:     	stur	x21, [x29, #-0x60]
10080d7f4:     	stp	xzr, xzr, [x22, #0x68]
10080d7f8:     	str	xzr, [x22, #0x60]
10080d7fc:     	ldr	x8, [x27]
10080d800:     	subs	x8, x8, #0x1
10080d804:     	str	x8, [x27]
10080d808:     	ldr	x28, [sp, #0x38]
10080d80c:     	b.ne	0x10080d820 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x770>
10080d810:     	ldr	x8, [x27, #0x8]
10080d814:     	ldr	x8, [x8, #0x30]
10080d818:     	mov	x0, x27
10080d81c:     	blr	x8
10080d820:     	mov	w1, #0x11               ; =17
10080d824:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
10080d828:     	b	0x10080d4e4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x434>
10080d82c:     	ldr	q0, [x22, #0x60]
10080d830:     	stur	q0, [x29, #-0x70]
10080d834:     	ldr	x21, [x22, #0x70]
10080d838:     	stur	x21, [x29, #-0x60]
10080d83c:     	stp	xzr, xzr, [x22, #0x68]
10080d840:     	str	xzr, [x22, #0x60]
10080d844:     	ldr	x8, [x27]
10080d848:     	subs	x8, x8, #0x1
10080d84c:     	str	x8, [x27]
10080d850:     	b.eq	0x10080d958 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x8a8>
10080d854:     	mov	w1, #0x11               ; =17
10080d858:     	b	0x10080d378 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x2c8>
10080d85c:     	ldr	x8, [x27, #0x8]
10080d860:     	ldr	x8, [x8, #0x30]
10080d864:     	mov	x0, x27
10080d868:     	blr	x8
10080d86c:     	ldr	x8, [x21]
10080d870:     	subs	x8, x8, #0x1
10080d874:     	str	x8, [x21]
10080d878:     	b.ne	0x10080d4b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x408>
10080d87c:     	ldr	x8, [x21, #0x8]
10080d880:     	ldr	x8, [x8, #0x30]
10080d884:     	mov	x0, x21
10080d888:     	blr	x8
10080d88c:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
10080d890:     	cbz	x28, 0x10080d938 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x888>
10080d894:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080d898:     	ldr	x2, [x8, #0xff8]
10080d89c:     	mov	x0, x22
10080d8a0:     	mov	x1, x25
10080d8a4:     	mov	x3, x28
10080d8a8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10080d8ac:     	mov	x21, x0
10080d8b0:     	ldr	x8, [x28]
10080d8b4:     	subs	x8, x8, #0x1
10080d8b8:     	str	x8, [x28]
10080d8bc:     	b.ne	0x10080d8d0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x820>
10080d8c0:     	ldr	x8, [x28, #0x8]
10080d8c4:     	ldr	x8, [x8, #0x30]
10080d8c8:     	mov	x0, x28
10080d8cc:     	blr	x8
10080d8d0:     	tbz	w21, #0x0, 0x10080d938 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x888>
10080d8d4:     	mov	x0, x22
10080d8d8:     	mov	w1, #0x3                ; =3
10080d8dc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10080d8e0:     	mov	x27, x0
10080d8e4:     	ldr	x8, [x23]
10080d8e8:     	add	x8, x8, #0x1
10080d8ec:     	str	x8, [x23]
10080d8f0:     	str	x23, [x0, #0x18]
10080d8f4:     	ldr	x9, [sp, #0x38]
10080d8f8:     	ldr	x8, [x9]
10080d8fc:     	add	x8, x8, #0x1
10080d900:     	str	x8, [x9]
10080d904:     	str	x9, [x0, #0x20]
10080d908:     	ldr	x8, [x19]
10080d90c:     	add	x8, x8, #0x1
10080d910:     	str	x8, [x19]
10080d914:     	str	x19, [x0, #0x28]
10080d918:     	ldr	x8, [x0, #0x8]
10080d91c:     	ldr	x8, [x8, #0xd8]
10080d920:     	cbz	x8, 0x10080d970 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x8c0>
10080d924:     	mov	x0, x27
10080d928:     	blr	x8
10080d92c:     	mov	x28, x0
10080d930:     	ldr	x8, [x27]
10080d934:     	b	0x10080da20 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x970>
10080d938:     	ldr	q0, [x22, #0x60]
10080d93c:     	stur	q0, [x29, #-0x70]
10080d940:     	ldr	x21, [x22, #0x70]
10080d944:     	stur	x21, [x29, #-0x60]
10080d948:     	stp	xzr, xzr, [x22, #0x68]
10080d94c:     	str	xzr, [x22, #0x60]
10080d950:     	mov	w1, #0x11               ; =17
10080d954:     	b	0x10080d4e0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x430>
10080d958:     	ldr	x8, [x27, #0x8]
10080d95c:     	ldr	x8, [x8, #0x30]
10080d960:     	mov	x0, x27
10080d964:     	blr	x8
10080d968:     	mov	w1, #0x11               ; =17
10080d96c:     	b	0x10080d378 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x2c8>
10080d970:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080d974:     	ldr	x21, [x21, #0x288]
10080d978:     	ldr	x8, [x21, #0xa8]
10080d97c:     	lsr	x9, x8, #10
10080d980:     	and	x9, x9, #0x10
10080d984:     	and	x8, x8, #0x10
10080d988:     	add	x28, x9, x8
10080d98c:     	ldr	x8, [x21, #0x20]
10080d990:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
10080d994:     	add	x9, x9, #0x308
10080d998:     	ldr	x9, [x9]
10080d99c:     	add	x1, x28, x8
10080d9a0:     	mov	x0, #0x0                ; =0
10080d9a4:     	blr	x9
10080d9a8:     	add	x28, x0, x28
10080d9ac:     	stp	xzr, xzr, [x0]
10080d9b0:     	mov	x0, x28
10080d9b4:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
10080d9b8:     	str	x21, [x28, #0x8]
10080d9bc:     	ldrb	w8, [x21, #0xa9]
10080d9c0:     	tbz	w8, #0x1, 0x10080d9d0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x920>
10080d9c4:     	ldr	x8, [x21]
10080d9c8:     	add	x8, x8, #0x1
10080d9cc:     	str	x8, [x21]
10080d9d0:     	mov	w8, #0x1                ; =1
10080d9d4:     	str	x8, [x28]
10080d9d8:     	str	xzr, [x28, #0x10]
10080d9dc:     	ldr	x8, [x27]
10080d9e0:     	add	x8, x8, #0x1
10080d9e4:     	str	x8, [x27]
10080d9e8:     	str	x27, [x28, #0x18]
10080d9ec:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080d9f0:     	ldr	x9, [x9, #0x358]
10080d9f4:     	sub	x10, x28, #0x10
10080d9f8:     	ldr	x9, [x9, #0x270]
10080d9fc:     	ldr	x9, [x9, #0x10]
10080da00:     	ldr	x9, [x9, #0x2e8]
10080da04:     	ldr	x11, [x9, #0x8]
10080da08:     	str	x10, [x11]
10080da0c:     	ldur	x12, [x28, #-0x8]
10080da10:     	and	x12, x12, #0x3
10080da14:     	orr	x11, x12, x11
10080da18:     	stp	x9, x11, [x28, #-0x10]
10080da1c:     	str	x10, [x9, #0x8]
10080da20:     	subs	x8, x8, #0x1
10080da24:     	str	x8, [x27]
10080da28:     	b.ne	0x10080da3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x98c>
10080da2c:     	ldr	x8, [x27, #0x8]
10080da30:     	ldr	x8, [x8, #0x30]
10080da34:     	mov	x0, x27
10080da38:     	blr	x8
10080da3c:     	ldr	x8, [x28, #0x8]
10080da40:     	ldr	x8, [x8, #0xe0]
10080da44:     	mov	x0, x28
10080da48:     	blr	x8
10080da4c:     	mov	x27, x0
10080da50:     	cbz	x0, 0x10080de00 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xd50>
10080da54:     	ldr	x8, [x28, #0x8]
10080da58:     	ldr	x8, [x8, #0xe0]
10080da5c:     	mov	x0, x28
10080da60:     	blr	x8
10080da64:     	str	x0, [sp, #0x30]
10080da68:     	sub	x1, x29, #0x70
10080da6c:     	cbz	x0, 0x10080de18 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xd68>
10080da70:     	mov	x0, x22
10080da74:     	mov	x2, x28
10080da78:     	mov	w3, #0x2                ; =2
10080da7c:     	bl	0x10080dfa8 <_UNPACK_NEXT>
10080da80:     	mov	x21, x0
10080da84:     	cbz	x0, 0x10080de34 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xd84>
10080da88:     	sub	x1, x29, #0x70
10080da8c:     	mov	x0, x22
10080da90:     	mov	x2, x28
10080da94:     	bl	0x10080e010 <_UNPACK_ITERATOR_CHECK>
10080da98:     	tbz	w0, #0x0, 0x10080de34 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xd84>
10080da9c:     	ldr	x8, [x28]
10080daa0:     	subs	x8, x8, #0x1
10080daa4:     	str	x8, [x28]
10080daa8:     	b.ne	0x10080dabc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xa0c>
10080daac:     	ldr	x8, [x28, #0x8]
10080dab0:     	ldr	x8, [x8, #0x30]
10080dab4:     	mov	x0, x28
10080dab8:     	blr	x8
10080dabc:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080dac0:     	ldr	x2, [x8]
10080dac4:     	mov	x0, x22
10080dac8:     	mov	x1, x25
10080dacc:     	mov	x3, x27
10080dad0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10080dad4:     	tbz	w0, #0x0, 0x10080dd00 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xc50>
10080dad8:     	ldr	x8, [x27]
10080dadc:     	subs	x8, x8, #0x1
10080dae0:     	str	x8, [x27]
10080dae4:     	ldr	x28, [sp, #0x38]
10080dae8:     	b.ne	0x10080dafc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xa4c>
10080daec:     	ldr	x8, [x27, #0x8]
10080daf0:     	ldr	x8, [x8, #0x30]
10080daf4:     	mov	x0, x27
10080daf8:     	blr	x8
10080dafc:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080db00:     	ldr	x2, [x8, #0x8]
10080db04:     	mov	x0, x22
10080db08:     	mov	x1, x25
10080db0c:     	ldr	x27, [sp, #0x30]
10080db10:     	mov	x3, x27
10080db14:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10080db18:     	cbz	w0, 0x10080dd34 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xc84>
10080db1c:     	ldr	x8, [x27]
10080db20:     	subs	x8, x8, #0x1
10080db24:     	str	x8, [x27]
10080db28:     	b.ne	0x10080db3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xa8c>
10080db2c:     	ldr	x8, [x27, #0x8]
10080db30:     	ldr	x8, [x8, #0x30]
10080db34:     	mov	x0, x27
10080db38:     	blr	x8
10080db3c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080db40:     	ldr	x2, [x8, #0x10]
10080db44:     	mov	x0, x22
10080db48:     	mov	x1, x25
10080db4c:     	mov	x3, x21
10080db50:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10080db54:     	tbz	w0, #0x0, 0x10080dd30 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xc80>
10080db58:     	ldr	x8, [x21]
10080db5c:     	subs	x8, x8, #0x1
10080db60:     	str	x8, [x21]
10080db64:     	b.ne	0x10080db78 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xac8>
10080db68:     	ldr	x8, [x21, #0x8]
10080db6c:     	ldr	x8, [x8, #0x30]
10080db70:     	mov	x0, x21
10080db74:     	blr	x8
10080db78:     	adrp	x21, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080db7c:     	add	x21, x21, #0xf78
10080db80:     	ldr	x3, [x21, #0x48]
10080db84:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080db88:     	ldr	x2, [x8, #0x18]
10080db8c:     	mov	x0, x22
10080db90:     	mov	x1, x25
10080db94:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10080db98:     	tbz	w0, #0x0, 0x10080dd60 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xcb0>
10080db9c:     	ldr	x3, [x21, #0x48]
10080dba0:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080dba4:     	ldr	x2, [x8, #0x20]
10080dba8:     	mov	x0, x22
10080dbac:     	mov	x1, x25
10080dbb0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10080dbb4:     	tbz	w0, #0x0, 0x10080dd80 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xcd0>
10080dbb8:     	mov	x0, x22
10080dbbc:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10080dbc0:     	mov	x21, x0
10080dbc4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080dbc8:     	ldr	x2, [x8, #0x28]
10080dbcc:     	mov	x0, x22
10080dbd0:     	mov	x1, x25
10080dbd4:     	mov	x3, x21
10080dbd8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10080dbdc:     	mov	x27, x0
10080dbe0:     	ldr	x8, [x21]
10080dbe4:     	subs	x8, x8, #0x1
10080dbe8:     	str	x8, [x21]
10080dbec:     	b.ne	0x10080dc00 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xb50>
10080dbf0:     	ldr	x8, [x21, #0x8]
10080dbf4:     	ldr	x8, [x8, #0x30]
10080dbf8:     	mov	x0, x21
10080dbfc:     	blr	x8
10080dc00:     	tbz	w27, #0x0, 0x10080dda0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xcf0>
10080dc04:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080dc08:     	ldr	x2, [x8, #0x30]
10080dc0c:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080dc10:     	ldr	x3, [x3, #0x380]
10080dc14:     	mov	x0, x22
10080dc18:     	mov	x1, x25
10080dc1c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10080dc20:     	tbz	w0, #0x0, 0x10080ddc0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xd10>
10080dc24:     	mov	x0, x22
10080dc28:     	mov	x1, #0x0                ; =0
10080dc2c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10080dc30:     	mov	x21, x0
10080dc34:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080dc38:     	ldr	x2, [x8, #0x38]
10080dc3c:     	mov	x0, x22
10080dc40:     	mov	x1, x25
10080dc44:     	mov	x3, x21
10080dc48:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10080dc4c:     	mov	x27, x0
10080dc50:     	ldr	x8, [x21]
10080dc54:     	subs	x8, x8, #0x1
10080dc58:     	str	x8, [x21]
10080dc5c:     	b.ne	0x10080dc70 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xbc0>
10080dc60:     	ldr	x8, [x21, #0x8]
10080dc64:     	ldr	x8, [x8, #0x30]
10080dc68:     	mov	x0, x21
10080dc6c:     	blr	x8
10080dc70:     	tbz	w27, #0x0, 0x10080dde0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xd30>
10080dc74:     	ldr	x0, [x22, #0x38]
10080dc78:     	bl	0x10080d018 <_popFrameStack>
10080dc7c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080dc80:     	ldr	x8, [x8, #0x388]
10080dc84:     	ldr	x9, [x8]
10080dc88:     	add	x9, x9, #0x1
10080dc8c:     	str	x9, [x8]
10080dc90:     	ldr	x8, [x25]
10080dc94:     	subs	x8, x8, #0x1
10080dc98:     	str	x8, [x25]
10080dc9c:     	b.eq	0x10080df10 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xe60>
10080dca0:     	ldr	x8, [x24]
10080dca4:     	subs	x8, x8, #0x1
10080dca8:     	str	x8, [x24]
10080dcac:     	b.eq	0x10080df30 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xe80>
10080dcb0:     	ldr	x8, [x23]
10080dcb4:     	subs	x8, x8, #0x1
10080dcb8:     	str	x8, [x23]
10080dcbc:     	b.eq	0x10080df50 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xea0>
10080dcc0:     	ldr	x9, [sp, #0x38]
10080dcc4:     	ldr	x8, [x9]
10080dcc8:     	subs	x8, x8, #0x1
10080dccc:     	str	x8, [x9]
10080dcd0:     	b.eq	0x10080df74 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xec4>
10080dcd4:     	ldr	x8, [x20]
10080dcd8:     	subs	x8, x8, #0x1
10080dcdc:     	str	x8, [x20]
10080dce0:     	b.eq	0x10080df94 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xee4>
10080dce4:     	ldr	x8, [x19]
10080dce8:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080dcec:     	ldr	x0, [x0, #0x388]
10080dcf0:     	subs	x8, x8, #0x1
10080dcf4:     	str	x8, [x19]
10080dcf8:     	b.ne	0x10080d6d0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x620>
10080dcfc:     	b	0x10080d6b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x608>
10080dd00:     	ldr	q0, [x22, #0x60]
10080dd04:     	stur	q0, [x29, #-0x70]
10080dd08:     	ldr	x8, [x22, #0x70]
10080dd0c:     	stp	xzr, xzr, [x22, #0x68]
10080dd10:     	str	xzr, [x22, #0x60]
10080dd14:     	str	x8, [sp, #0x50]
10080dd18:     	ldur	q0, [x29, #-0x70]
10080dd1c:     	str	q0, [sp, #0x40]
10080dd20:     	stp	xzr, xzr, [x29, #-0x68]
10080dd24:     	stur	xzr, [x29, #-0x70]
10080dd28:     	ldr	x28, [sp, #0x38]
10080dd2c:     	b	0x10080de8c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xddc>
10080dd30:     	str	xzr, [sp, #0x30]
10080dd34:     	ldr	q0, [x22, #0x60]
10080dd38:     	stur	q0, [x29, #-0x70]
10080dd3c:     	ldr	x8, [x22, #0x70]
10080dd40:     	stp	xzr, xzr, [x22, #0x68]
10080dd44:     	str	xzr, [x22, #0x60]
10080dd48:     	str	x8, [sp, #0x50]
10080dd4c:     	ldur	q0, [x29, #-0x70]
10080dd50:     	str	q0, [sp, #0x40]
10080dd54:     	stp	xzr, xzr, [x29, #-0x68]
10080dd58:     	stur	xzr, [x29, #-0x70]
10080dd5c:     	b	0x10080deac <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xdfc>
10080dd60:     	ldr	q0, [x22, #0x60]
10080dd64:     	stur	q0, [x29, #-0x70]
10080dd68:     	ldr	x21, [x22, #0x70]
10080dd6c:     	stur	x21, [x29, #-0x60]
10080dd70:     	stp	xzr, xzr, [x22, #0x68]
10080dd74:     	str	xzr, [x22, #0x60]
10080dd78:     	mov	w1, #0x13               ; =19
10080dd7c:     	b	0x10080d378 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x2c8>
10080dd80:     	ldr	q0, [x22, #0x60]
10080dd84:     	stur	q0, [x29, #-0x70]
10080dd88:     	ldr	x21, [x22, #0x70]
10080dd8c:     	stur	x21, [x29, #-0x60]
10080dd90:     	stp	xzr, xzr, [x22, #0x68]
10080dd94:     	str	xzr, [x22, #0x60]
10080dd98:     	mov	w1, #0x14               ; =20
10080dd9c:     	b	0x10080d378 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x2c8>
10080dda0:     	ldr	q0, [x22, #0x60]
10080dda4:     	stur	q0, [x29, #-0x70]
10080dda8:     	ldr	x21, [x22, #0x70]
10080ddac:     	stur	x21, [x29, #-0x60]
10080ddb0:     	stp	xzr, xzr, [x22, #0x68]
10080ddb4:     	str	xzr, [x22, #0x60]
10080ddb8:     	mov	w1, #0x15               ; =21
10080ddbc:     	b	0x10080d378 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x2c8>
10080ddc0:     	ldr	q0, [x22, #0x60]
10080ddc4:     	stur	q0, [x29, #-0x70]
10080ddc8:     	ldr	x21, [x22, #0x70]
10080ddcc:     	stur	x21, [x29, #-0x60]
10080ddd0:     	stp	xzr, xzr, [x22, #0x68]
10080ddd4:     	str	xzr, [x22, #0x60]
10080ddd8:     	mov	w1, #0x16               ; =22
10080dddc:     	b	0x10080d378 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x2c8>
10080dde0:     	ldr	q0, [x22, #0x60]
10080dde4:     	stur	q0, [x29, #-0x70]
10080dde8:     	ldr	x21, [x22, #0x70]
10080ddec:     	stur	x21, [x29, #-0x60]
10080ddf0:     	stp	xzr, xzr, [x22, #0x68]
10080ddf4:     	str	xzr, [x22, #0x60]
10080ddf8:     	mov	w1, #0x17               ; =23
10080ddfc:     	b	0x10080d378 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x2c8>
10080de00:     	sub	x1, x29, #0x70
10080de04:     	add	x2, sp, #0x40
10080de08:     	add	x3, sp, #0x60
10080de0c:     	mov	x0, x22
10080de10:     	bl	0x10249fb40 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__.cold.2>
10080de14:     	b	0x10080de28 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xd78>
10080de18:     	add	x2, sp, #0x40
10080de1c:     	add	x3, sp, #0x60
10080de20:     	mov	x0, x22
10080de24:     	bl	0x10249fabc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__.cold.1>
10080de28:     	ldr	x21, [sp, #0x40]
10080de2c:     	ldr	x8, [sp, #0x60]
10080de30:     	str	x8, [sp, #0x30]
10080de34:     	ldur	q0, [x29, #-0x70]
10080de38:     	str	q0, [sp, #0x60]
10080de3c:     	ldur	x8, [x29, #-0x60]
10080de40:     	str	x8, [sp, #0x70]
10080de44:     	stp	xzr, xzr, [x29, #-0x68]
10080de48:     	stur	xzr, [x29, #-0x70]
10080de4c:     	ldr	x8, [x28]
10080de50:     	subs	x8, x8, #0x1
10080de54:     	str	x8, [x28]
10080de58:     	b.ne	0x10080de6c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xdbc>
10080de5c:     	ldr	x8, [x28, #0x8]
10080de60:     	ldr	x8, [x8, #0x30]
10080de64:     	mov	x0, x28
10080de68:     	blr	x8
10080de6c:     	ldr	q0, [sp, #0x60]
10080de70:     	str	q0, [sp, #0x40]
10080de74:     	ldr	x8, [sp, #0x70]
10080de78:     	str	x8, [sp, #0x50]
10080de7c:     	stp	xzr, xzr, [x29, #-0x68]
10080de80:     	stur	xzr, [x29, #-0x70]
10080de84:     	ldr	x28, [sp, #0x38]
10080de88:     	cbz	x27, 0x10080deac <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xdfc>
10080de8c:     	ldr	x8, [x27]
10080de90:     	subs	x8, x8, #0x1
10080de94:     	str	x8, [x27]
10080de98:     	b.ne	0x10080deac <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xdfc>
10080de9c:     	ldr	x8, [x27, #0x8]
10080dea0:     	ldr	x8, [x8, #0x30]
10080dea4:     	mov	x0, x27
10080dea8:     	blr	x8
10080deac:     	ldr	x0, [sp, #0x30]
10080deb0:     	cbz	x0, 0x10080ded0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xe20>
10080deb4:     	ldr	x8, [x0]
10080deb8:     	subs	x8, x8, #0x1
10080debc:     	str	x8, [x0]
10080dec0:     	b.ne	0x10080ded0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xe20>
10080dec4:     	ldr	x8, [x0, #0x8]
10080dec8:     	ldr	x8, [x8, #0x30]
10080decc:     	blr	x8
10080ded0:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
10080ded4:     	cbz	x21, 0x10080def8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xe48>
10080ded8:     	ldr	x8, [x21]
10080dedc:     	subs	x8, x8, #0x1
10080dee0:     	str	x8, [x21]
10080dee4:     	b.ne	0x10080def8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xe48>
10080dee8:     	ldr	x8, [x21, #0x8]
10080deec:     	ldr	x8, [x8, #0x30]
10080def0:     	mov	x0, x21
10080def4:     	blr	x8
10080def8:     	ldr	q0, [sp, #0x40]
10080defc:     	stur	q0, [x29, #-0x70]
10080df00:     	ldr	x21, [sp, #0x50]
10080df04:     	stur	x21, [x29, #-0x60]
10080df08:     	mov	w1, #0x12               ; =18
10080df0c:     	b	0x10080d4e4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0x434>
10080df10:     	ldr	x8, [x25, #0x8]
10080df14:     	ldr	x8, [x8, #0x30]
10080df18:     	mov	x0, x25
10080df1c:     	blr	x8
10080df20:     	ldr	x8, [x24]
10080df24:     	subs	x8, x8, #0x1
10080df28:     	str	x8, [x24]
10080df2c:     	b.ne	0x10080dcb0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xc00>
10080df30:     	ldr	x8, [x24, #0x8]
10080df34:     	ldr	x8, [x8, #0x30]
10080df38:     	mov	x0, x24
10080df3c:     	blr	x8
10080df40:     	ldr	x8, [x23]
10080df44:     	subs	x8, x8, #0x1
10080df48:     	str	x8, [x23]
10080df4c:     	b.ne	0x10080dcc0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xc10>
10080df50:     	ldr	x8, [x23, #0x8]
10080df54:     	ldr	x8, [x8, #0x30]
10080df58:     	mov	x0, x23
10080df5c:     	blr	x8
10080df60:     	ldr	x9, [sp, #0x38]
10080df64:     	ldr	x8, [x9]
10080df68:     	subs	x8, x8, #0x1
10080df6c:     	str	x8, [x9]
10080df70:     	b.ne	0x10080dcd4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xc24>
10080df74:     	ldr	x0, [sp, #0x38]
10080df78:     	ldr	x8, [x0, #0x8]
10080df7c:     	ldr	x8, [x8, #0x30]
10080df80:     	blr	x8
10080df84:     	ldr	x8, [x20]
10080df88:     	subs	x8, x8, #0x1
10080df8c:     	str	x8, [x20]
10080df90:     	b.ne	0x10080dce4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xc34>
10080df94:     	ldr	x8, [x20, #0x8]
10080df98:     	ldr	x8, [x8, #0x30]
10080df9c:     	mov	x0, x20
10080dfa0:     	blr	x8
10080dfa4:     	b	0x10080dce4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__1___init__+0xc34>

000000010080e280 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args>:
10080e280:     	sub	sp, sp, #0xe0
10080e284:     	stp	x28, x27, [sp, #0x80]
10080e288:     	stp	x26, x25, [sp, #0x90]
10080e28c:     	stp	x24, x23, [sp, #0xa0]
10080e290:     	stp	x22, x21, [sp, #0xb0]
10080e294:     	stp	x20, x19, [sp, #0xc0]
10080e298:     	stp	x29, x30, [sp, #0xd0]
10080e29c:     	add	x29, sp, #0xd0
10080e2a0:     	mov	x21, x0
10080e2a4:     	ldr	x19, [x2]
10080e2a8:     	stp	xzr, xzr, [sp, #0x60]
10080e2ac:     	str	xzr, [sp, #0x70]
10080e2b0:     	adrp	x22, 0x102604000 <__MergedGlobals.83+0x480>
10080e2b4:     	add	x22, x22, #0xf88
10080e2b8:     	ldp	x1, x2, [x22, #0xb8]
10080e2bc:     	bl	0x102412ae0 <_MAKE_LIST2>
10080e2c0:     	mov	x20, x0
10080e2c4:     	ldr	x22, [x22]
10080e2c8:     	cbz	x22, 0x10080e308 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x88>
10080e2cc:     	ldr	x8, [x22]
10080e2d0:     	cmp	x8, #0x2
10080e2d4:     	b.lt	0x10080e2e4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x64>
10080e2d8:     	sub	x8, x8, #0x1
10080e2dc:     	str	x8, [x22]
10080e2e0:     	b	0x10080e308 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x88>
10080e2e4:     	ldr	x9, [x22, #0x10]
10080e2e8:     	cbz	x9, 0x10080e330 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0xb0>
10080e2ec:     	subs	x8, x8, #0x1
10080e2f0:     	str	x8, [x22]
10080e2f4:     	b.ne	0x10080e308 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x88>
10080e2f8:     	ldr	x8, [x22, #0x8]
10080e2fc:     	ldr	x8, [x8, #0x30]
10080e300:     	mov	x0, x22
10080e304:     	blr	x8
10080e308:     	adrp	x23, 0x102604000 <__MergedGlobals.83+0x480>
10080e30c:     	add	x23, x23, #0xf50
10080e310:     	ldr	x1, [x23]
10080e314:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10080e318:     	ldr	x2, [x8, #0xaf0]
10080e31c:     	mov	x0, x21
10080e320:     	mov	w3, #0x18               ; =24
10080e324:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10080e328:     	mov	x22, x0
10080e32c:     	str	x0, [x23, #0x38]
10080e330:     	ldr	x9, [x21, #0x38]
10080e334:     	add	x10, x22, #0x58
10080e338:     	ldr	x8, [x9, #0x8]
10080e33c:     	str	x8, [x22, #0x88]
10080e340:     	str	x10, [x9, #0x8]
10080e344:     	cbz	x8, 0x10080e390 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x110>
10080e348:     	ldrb	w9, [x8, #0x45]
10080e34c:     	cmp	w9, #0x1
10080e350:     	b.eq	0x10080e370 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0xf0>
10080e354:     	ldr	x9, [x8, #0x38]
10080e358:     	ldr	x10, [x8, #0x20]
10080e35c:     	ldrsw	x11, [x10, #0xa8]
10080e360:     	add	x10, x10, x11, lsl #1
10080e364:     	add	x10, x10, #0xb8
10080e368:     	cmp	x9, x10
10080e36c:     	b.lo	0x10080e390 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x110>
10080e370:     	ldr	x9, [x22, #0x80]
10080e374:     	cbz	x9, 0x10080e390 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x110>
10080e378:     	ldr	x8, [x8, #0x28]
10080e37c:     	str	x8, [x9, #0x10]
10080e380:     	cbz	x8, 0x10080e390 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x110>
10080e384:     	ldr	x9, [x8]
10080e388:     	add	x9, x9, #0x1
10080e38c:     	str	x9, [x8]
10080e390:     	str	wzr, [x22, #0x40]
10080e394:     	ldr	x8, [x22]
10080e398:     	add	x8, x8, #0x1
10080e39c:     	str	x8, [x22]
10080e3a0:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080e3a4:     	ldr	x2, [x8, #0x50]
10080e3a8:     	mov	x0, x21
10080e3ac:     	mov	x1, x19
10080e3b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080e3b4:     	cbnz	x0, 0x10080e644 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x3c4>
10080e3b8:     	mov	x23, #0x0               ; =0
10080e3bc:     	ldr	q0, [x21, #0x60]
10080e3c0:     	str	q0, [sp, #0x60]
10080e3c4:     	ldr	x8, [x21, #0x70]
10080e3c8:     	str	x8, [sp, #0x70]
10080e3cc:     	stp	xzr, xzr, [x21, #0x68]
10080e3d0:     	str	xzr, [x21, #0x60]
10080e3d4:     	mov	w1, #0x1b               ; =27
10080e3d8:     	ldr	x24, [sp, #0x70]
10080e3dc:     	cbz	x24, 0x10080e410 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x190>
10080e3e0:     	ldr	x8, [x24, #0x18]
10080e3e4:     	cmp	x8, x22
10080e3e8:     	b.eq	0x10080e44c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x1cc>
10080e3ec:     	mov	x0, x22
10080e3f0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080e3f4:     	str	x24, [x0, #0x10]
10080e3f8:     	ldr	x8, [x24]
10080e3fc:     	add	x8, x8, #0x1
10080e400:     	str	x8, [x24]
10080e404:     	ldr	x8, [sp, #0x70]
10080e408:     	cbnz	x8, 0x10080e420 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x1a0>
10080e40c:     	b	0x10080e448 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x1c8>
10080e410:     	mov	x0, x22
10080e414:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080e418:     	ldr	x8, [sp, #0x70]
10080e41c:     	cbz	x8, 0x10080e448 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x1c8>
10080e420:     	ldr	x9, [x8]
10080e424:     	subs	x9, x9, #0x1
10080e428:     	str	x9, [x8]
10080e42c:     	b.ne	0x10080e448 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x1c8>
10080e430:     	ldr	x9, [x8, #0x8]
10080e434:     	ldr	x9, [x9, #0x30]
10080e438:     	mov	x24, x0
10080e43c:     	mov	x0, x8
10080e440:     	blr	x9
10080e444:     	mov	x0, x24
10080e448:     	str	x0, [sp, #0x70]
10080e44c:     	stp	x20, x23, [sp, #0x8]
10080e450:     	str	x19, [sp]
10080e454:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10080e458:     	add	x1, x1, #0x97d
10080e45c:     	mov	x0, x22
10080e460:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10080e464:     	adrp	x24, 0x102604000 <__MergedGlobals.83+0x480>
10080e468:     	ldr	x0, [x24, #0xf88]
10080e46c:     	cmp	x22, x0
10080e470:     	b.ne	0x10080e494 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x214>
10080e474:     	ldr	x8, [x0]
10080e478:     	subs	x8, x8, #0x1
10080e47c:     	str	x8, [x0]
10080e480:     	b.ne	0x10080e490 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x210>
10080e484:     	ldr	x8, [x0, #0x8]
10080e488:     	ldr	x8, [x8, #0x30]
10080e48c:     	blr	x8
10080e490:     	str	xzr, [x24, #0xf88]
10080e494:     	ldr	x8, [x21, #0x38]
10080e498:     	ldr	x9, [x8, #0x8]
10080e49c:     	ldp	x22, x9, [x9, #0x28]
10080e4a0:     	str	x9, [x8, #0x8]
10080e4a4:     	mov	w8, #-0x1               ; =-1
10080e4a8:     	str	w8, [x22, #0x40]
10080e4ac:     	ldr	x0, [x22, #0x10]
10080e4b0:     	cbz	x0, 0x10080e4c8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x248>
10080e4b4:     	str	xzr, [x22, #0x10]
10080e4b8:     	ldr	x8, [x0]
10080e4bc:     	subs	x8, x8, #0x1
10080e4c0:     	str	x8, [x0]
10080e4c4:     	b.eq	0x10080e624 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x3a4>
10080e4c8:     	ldr	x8, [x22]
10080e4cc:     	subs	x8, x8, #0x1
10080e4d0:     	str	x8, [x22]
10080e4d4:     	b.ne	0x10080e4e8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x268>
10080e4d8:     	ldr	x8, [x22, #0x8]
10080e4dc:     	ldr	x8, [x8, #0x30]
10080e4e0:     	mov	x0, x22
10080e4e4:     	blr	x8
10080e4e8:     	str	xzr, [x22, #0x88]
10080e4ec:     	ldr	q0, [sp, #0x60]
10080e4f0:     	str	q0, [sp, #0x20]
10080e4f4:     	ldr	x8, [sp, #0x70]
10080e4f8:     	str	x8, [sp, #0x30]
10080e4fc:     	stp	xzr, xzr, [sp, #0x60]
10080e500:     	str	xzr, [sp, #0x70]
10080e504:     	cbz	x20, 0x10080e528 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x2a8>
10080e508:     	ldr	x8, [x20]
10080e50c:     	subs	x8, x8, #0x1
10080e510:     	str	x8, [x20]
10080e514:     	b.ne	0x10080e528 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x2a8>
10080e518:     	ldr	x8, [x20, #0x8]
10080e51c:     	ldr	x8, [x8, #0x30]
10080e520:     	mov	x0, x20
10080e524:     	blr	x8
10080e528:     	cbz	x23, 0x10080e54c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x2cc>
10080e52c:     	ldr	x8, [x23]
10080e530:     	subs	x8, x8, #0x1
10080e534:     	str	x8, [x23]
10080e538:     	b.ne	0x10080e54c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x2cc>
10080e53c:     	ldr	x8, [x23, #0x8]
10080e540:     	ldr	x8, [x8, #0x30]
10080e544:     	mov	x0, x23
10080e548:     	blr	x8
10080e54c:     	ldr	q0, [sp, #0x20]
10080e550:     	str	q0, [sp, #0x60]
10080e554:     	ldr	x8, [sp, #0x30]
10080e558:     	str	x8, [sp, #0x70]
10080e55c:     	ldr	x8, [x19]
10080e560:     	subs	x8, x8, #0x1
10080e564:     	str	x8, [x19]
10080e568:     	b.ne	0x10080e57c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x2fc>
10080e56c:     	ldr	x8, [x19, #0x8]
10080e570:     	ldr	x8, [x8, #0x30]
10080e574:     	mov	x0, x19
10080e578:     	blr	x8
10080e57c:     	ldr	x8, [sp, #0x70]
10080e580:     	ldp	x0, x20, [x21, #0x60]
10080e584:     	ldr	x19, [x21, #0x70]
10080e588:     	ldr	q0, [sp, #0x60]
10080e58c:     	str	q0, [x21, #0x60]
10080e590:     	str	x8, [x21, #0x70]
10080e594:     	cbz	x0, 0x10080e5b4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x334>
10080e598:     	ldr	x8, [x0]
10080e59c:     	subs	x8, x8, #0x1
10080e5a0:     	str	x8, [x0]
10080e5a4:     	b.ne	0x10080e5b4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x334>
10080e5a8:     	ldr	x8, [x0, #0x8]
10080e5ac:     	ldr	x8, [x8, #0x30]
10080e5b0:     	blr	x8
10080e5b4:     	cbz	x20, 0x10080e5d8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x358>
10080e5b8:     	ldr	x8, [x20]
10080e5bc:     	subs	x8, x8, #0x1
10080e5c0:     	str	x8, [x20]
10080e5c4:     	b.ne	0x10080e5d8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x358>
10080e5c8:     	ldr	x8, [x20, #0x8]
10080e5cc:     	ldr	x8, [x8, #0x30]
10080e5d0:     	mov	x0, x20
10080e5d4:     	blr	x8
10080e5d8:     	cbz	x19, 0x10080e5fc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x37c>
10080e5dc:     	ldr	x8, [x19]
10080e5e0:     	subs	x8, x8, #0x1
10080e5e4:     	str	x8, [x19]
10080e5e8:     	b.ne	0x10080e5fc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x37c>
10080e5ec:     	ldr	x8, [x19, #0x8]
10080e5f0:     	ldr	x8, [x8, #0x30]
10080e5f4:     	mov	x0, x19
10080e5f8:     	blr	x8
10080e5fc:     	mov	x20, #0x0               ; =0
10080e600:     	mov	x0, x20
10080e604:     	ldp	x29, x30, [sp, #0xd0]
10080e608:     	ldp	x20, x19, [sp, #0xc0]
10080e60c:     	ldp	x22, x21, [sp, #0xb0]
10080e610:     	ldp	x24, x23, [sp, #0xa0]
10080e614:     	ldp	x26, x25, [sp, #0x90]
10080e618:     	ldp	x28, x27, [sp, #0x80]
10080e61c:     	add	sp, sp, #0xe0
10080e620:     	ret
10080e624:     	ldr	x8, [x0, #0x8]
10080e628:     	ldr	x8, [x8, #0x30]
10080e62c:     	blr	x8
10080e630:     	ldr	x8, [x22]
10080e634:     	subs	x8, x8, #0x1
10080e638:     	str	x8, [x22]
10080e63c:     	b.ne	0x10080e4e8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x268>
10080e640:     	b	0x10080e4d8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x258>
10080e644:     	mov	x23, x0
10080e648:     	bl	0x10249f6fc <_MAKE_ITERATOR>
10080e64c:     	mov	x24, x0
10080e650:     	ldr	x8, [x23]
10080e654:     	subs	x8, x8, #0x1
10080e658:     	str	x8, [x23]
10080e65c:     	b.ne	0x10080e670 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x3f0>
10080e660:     	ldr	x8, [x23, #0x8]
10080e664:     	ldr	x8, [x8, #0x30]
10080e668:     	mov	x0, x23
10080e66c:     	blr	x8
10080e670:     	cbz	x24, 0x10080e3b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x138>
10080e674:     	cbz	x20, 0x10080e858 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x5d8>
10080e678:     	mov	x23, #0x0               ; =0
10080e67c:     	adrp	x28, 0x102605000 <__MergedGlobals.78+0xd8>
10080e680:     	add	x28, x28, #0x58
10080e684:     	b	0x10080e694 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x414>
10080e688:     	ldr	x1, [x21, #0x90]
10080e68c:     	mov	x23, x25
10080e690:     	cbnz	x1, 0x10080e9f0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x770>
10080e694:     	ldr	x8, [x24, #0x8]
10080e698:     	ldr	x8, [x8, #0xe0]
10080e69c:     	cbz	x8, 0x10080ea38 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x7b8>
10080e6a0:     	mov	x0, x24
10080e6a4:     	blr	x8
10080e6a8:     	cbz	x0, 0x10080ea48 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x7c8>
10080e6ac:     	mov	x25, x0
10080e6b0:     	cbz	x23, 0x10080e704 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x484>
10080e6b4:     	ldr	x8, [x23]
10080e6b8:     	subs	x8, x8, #0x1
10080e6bc:     	str	x8, [x23]
10080e6c0:     	b.ne	0x10080e6d4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x454>
10080e6c4:     	ldr	x8, [x23, #0x8]
10080e6c8:     	ldr	x8, [x8, #0x30]
10080e6cc:     	mov	x0, x23
10080e6d0:     	blr	x8
10080e6d4:     	ldr	x8, [x25]
10080e6d8:     	add	x8, x8, #0x1
10080e6dc:     	str	x8, [x25]
10080e6e0:     	ldr	x8, [x23]
10080e6e4:     	subs	x8, x8, #0x1
10080e6e8:     	str	x8, [x23]
10080e6ec:     	b.ne	0x10080e710 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x490>
10080e6f0:     	ldr	x8, [x23, #0x8]
10080e6f4:     	ldr	x8, [x8, #0x30]
10080e6f8:     	mov	x0, x23
10080e6fc:     	blr	x8
10080e700:     	b	0x10080e710 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x490>
10080e704:     	ldr	x8, [x25]
10080e708:     	add	x8, x8, #0x1
10080e70c:     	str	x8, [x25]
10080e710:     	ldr	x26, [x28]
10080e714:     	mov	x0, x21
10080e718:     	mov	w1, #0x2                ; =2
10080e71c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10080e720:     	mov	x23, x0
10080e724:     	ldr	x8, [x26]
10080e728:     	add	x8, x8, #0x1
10080e72c:     	str	x8, [x26]
10080e730:     	ldr	x8, [x0, #0x18]
10080e734:     	str	x26, [x8]
10080e738:     	ldr	x27, [x28, #0x8]
10080e73c:     	mov	x0, x21
10080e740:     	mov	w1, #0x3                ; =3
10080e744:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10080e748:     	mov	x26, x0
10080e74c:     	ldr	x8, [x27]
10080e750:     	add	x8, x8, #0x1
10080e754:     	str	x8, [x27]
10080e758:     	str	x27, [x0, #0x18]
10080e75c:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080e760:     	add	x27, x27, #0xf78
10080e764:     	ldr	x2, [x27, #0x48]
10080e768:     	mov	x0, x21
10080e76c:     	mov	x1, x25
10080e770:     	bl	0x10241882c <_BUILTIN_FORMAT>
10080e774:     	cbz	x0, 0x10080e95c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x6dc>
10080e778:     	str	x0, [x26, #0x20]
10080e77c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080e780:     	ldr	x8, [x8, #0x68]
10080e784:     	ldr	x9, [x8]
10080e788:     	add	x9, x9, #0x1
10080e78c:     	str	x9, [x8]
10080e790:     	str	x8, [x26, #0x28]
10080e794:     	ldr	x0, [x27, #0x48]
10080e798:     	mov	x1, x26
10080e79c:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
10080e7a0:     	ldr	x8, [x26]
10080e7a4:     	subs	x8, x8, #0x1
10080e7a8:     	str	x8, [x26]
10080e7ac:     	b.ne	0x10080e7c8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x548>
10080e7b0:     	ldr	x8, [x26, #0x8]
10080e7b4:     	ldr	x8, [x8, #0x30]
10080e7b8:     	mov	x27, x0
10080e7bc:     	mov	x0, x26
10080e7c0:     	blr	x8
10080e7c4:     	mov	x0, x27
10080e7c8:     	ldr	x8, [x23, #0x18]
10080e7cc:     	str	x0, [x8, #0x8]
10080e7d0:     	mov	x0, x21
10080e7d4:     	mov	x1, x20
10080e7d8:     	mov	x2, x23
10080e7dc:     	bl	0x1024117d4 <_LIST_EXTEND_FROM_ITERABLE>
10080e7e0:     	ldr	x8, [x23]
10080e7e4:     	subs	x8, x8, #0x1
10080e7e8:     	str	x8, [x23]
10080e7ec:     	b.ne	0x10080e808 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x588>
10080e7f0:     	ldr	x8, [x23, #0x8]
10080e7f4:     	ldr	x8, [x8, #0x30]
10080e7f8:     	mov	x26, x0
10080e7fc:     	mov	x0, x23
10080e800:     	blr	x8
10080e804:     	mov	x0, x26
10080e808:     	tbz	w0, #0x0, 0x10080e9bc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x73c>
10080e80c:     	ldr	x23, [x21, #0x10]
10080e810:     	ldr	x8, [x23, #0x28]
10080e814:     	add	x8, x8, #0x160
10080e818:     	ldar	w8, [x8]
10080e81c:     	cbnz	w8, 0x10080e82c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x5ac>
10080e820:     	add	x8, x23, #0x78
10080e824:     	ldar	w8, [x8]
10080e828:     	cbz	w8, 0x10080e83c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x5bc>
10080e82c:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10080e830:     	tbz	w0, #0x1f, 0x10080e83c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x5bc>
10080e834:     	ldur	x8, [x21, #0x60]
10080e838:     	cbnz	x8, 0x10080ea00 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x780>
10080e83c:     	add	x8, x23, #0x68
10080e840:     	ldar	w8, [x8]
10080e844:     	cbz	w8, 0x10080e688 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x408>
10080e848:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10080e84c:     	mov	x0, x21
10080e850:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10080e854:     	b	0x10080e688 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x408>
10080e858:     	ldr	x8, [x24, #0x8]
10080e85c:     	ldr	x8, [x8, #0xe0]
10080e860:     	cbz	x8, 0x10080ea34 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x7b4>
10080e864:     	mov	x0, x24
10080e868:     	blr	x8
10080e86c:     	cbz	x0, 0x10080e9dc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x75c>
10080e870:     	mov	x25, x0
10080e874:     	ldr	x8, [x0]
10080e878:     	add	x8, x8, #0x1
10080e87c:     	str	x8, [x0]
10080e880:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080e884:     	add	x8, x8, #0xf78
10080e888:     	ldr	x2, [x8, #0x350]
10080e88c:     	add	x1, sp, #0x60
10080e890:     	mov	x0, x21
10080e894:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10080e898:     	ldr	x8, [sp, #0x60]
10080e89c:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080e8a0:     	ldr	x27, [x27, #0x388]
10080e8a4:     	cmp	x8, x27
10080e8a8:     	b.eq	0x10080e8c8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x648>
10080e8ac:     	cbz	x8, 0x10080e8c8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x648>
10080e8b0:     	add	x8, sp, #0x60
10080e8b4:     	add	x1, sp, #0x60
10080e8b8:     	orr	x2, x8, #0x8
10080e8bc:     	add	x3, x8, #0x10
10080e8c0:     	mov	x0, x21
10080e8c4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10080e8c8:     	ldr	x23, [sp, #0x68]
10080e8cc:     	ldr	x26, [x21, #0x140]
10080e8d0:     	mov	w1, #0x1c               ; =28
10080e8d4:     	cmp	x26, x23
10080e8d8:     	b.eq	0x10080ea18 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x798>
10080e8dc:     	cbz	x26, 0x10080ea18 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x798>
10080e8e0:     	cmp	x26, x27
10080e8e4:     	b.eq	0x10080ea18 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x798>
10080e8e8:     	mov	x0, x26
10080e8ec:     	mov	x8, x0
10080e8f0:     	ldr	x0, [x0, #0x30]
10080e8f4:     	cbz	x0, 0x10080e920 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x6a0>
10080e8f8:     	cmp	x0, x23
10080e8fc:     	b.ne	0x10080e8ec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x66c>
10080e900:     	str	xzr, [x8, #0x30]
10080e904:     	ldr	x8, [x0]
10080e908:     	subs	x8, x8, #0x1
10080e90c:     	str	x8, [x0]
10080e910:     	b.ne	0x10080e920 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x6a0>
10080e914:     	ldr	x8, [x0, #0x8]
10080e918:     	ldr	x8, [x8, #0x30]
10080e91c:     	blr	x8
10080e920:     	ldr	x8, [x26]
10080e924:     	add	x8, x8, #0x1
10080e928:     	str	x8, [x26]
10080e92c:     	ldr	x0, [x23, #0x30]
10080e930:     	str	x26, [x23, #0x30]
10080e934:     	cbz	x0, 0x10080e954 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x6d4>
10080e938:     	ldr	x8, [x0]
10080e93c:     	subs	x8, x8, #0x1
10080e940:     	str	x8, [x0]
10080e944:     	b.ne	0x10080e954 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x6d4>
10080e948:     	ldr	x8, [x0, #0x8]
10080e94c:     	ldr	x8, [x8, #0x30]
10080e950:     	blr	x8
10080e954:     	mov	w1, #0x1c               ; =28
10080e958:     	b	0x10080eaa0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x820>
10080e95c:     	ldr	q0, [x21, #0x60]
10080e960:     	str	q0, [sp, #0x60]
10080e964:     	ldr	x8, [x21, #0x70]
10080e968:     	str	x8, [sp, #0x70]
10080e96c:     	stp	xzr, xzr, [x21, #0x68]
10080e970:     	stur	xzr, [x21, #0x60]
10080e974:     	ldr	x8, [x26]
10080e978:     	subs	x8, x8, #0x1
10080e97c:     	str	x8, [x26]
10080e980:     	b.ne	0x10080e994 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x714>
10080e984:     	ldr	x8, [x26, #0x8]
10080e988:     	ldr	x8, [x8, #0x30]
10080e98c:     	mov	x0, x26
10080e990:     	blr	x8
10080e994:     	ldr	x8, [x23]
10080e998:     	subs	x8, x8, #0x1
10080e99c:     	str	x8, [x23]
10080e9a0:     	b.ne	0x10080e9b4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x734>
10080e9a4:     	ldr	x8, [x23, #0x8]
10080e9a8:     	ldr	x8, [x8, #0x30]
10080e9ac:     	mov	x0, x23
10080e9b0:     	blr	x8
10080e9b4:     	mov	w1, #0x1c               ; =28
10080e9b8:     	b	0x10080ea18 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x798>
10080e9bc:     	ldr	q0, [x21, #0x60]
10080e9c0:     	str	q0, [sp, #0x60]
10080e9c4:     	ldr	x8, [x21, #0x70]
10080e9c8:     	str	x8, [sp, #0x70]
10080e9cc:     	stp	xzr, xzr, [x21, #0x68]
10080e9d0:     	stur	xzr, [x21, #0x60]
10080e9d4:     	mov	w1, #0x1c               ; =28
10080e9d8:     	b	0x10080ea18 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x798>
10080e9dc:     	mov	x0, x21
10080e9e0:     	bl	0x10080ed24 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10080e9e4:     	mov	x23, #0x0               ; =0
10080e9e8:     	tbnz	w0, #0x0, 0x10080eb2c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x8ac>
10080e9ec:     	b	0x10080ea80 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x800>
10080e9f0:     	str	xzr, [x21, #0x90]
10080e9f4:     	mov	x0, x21
10080e9f8:     	bl	0x10080ee3c <_SET_CURRENT_EXCEPTION_TYPE0>
10080e9fc:     	ldr	x8, [x21, #0x60]
10080ea00:     	str	x8, [sp, #0x60]
10080ea04:     	ldur	q0, [x21, #0x68]
10080ea08:     	stur	q0, [sp, #0x68]
10080ea0c:     	stp	xzr, xzr, [x21, #0x60]
10080ea10:     	stur	xzr, [x21, #0x70]
10080ea14:     	mov	w1, #0x1b               ; =27
10080ea18:     	ldr	q0, [sp, #0x60]
10080ea1c:     	str	q0, [sp, #0x40]
10080ea20:     	ldr	x8, [sp, #0x70]
10080ea24:     	str	x8, [sp, #0x50]
10080ea28:     	stp	xzr, xzr, [sp, #0x68]
10080ea2c:     	str	xzr, [sp, #0x60]
10080ea30:     	b	0x10080eabc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x83c>
10080ea34:     	mov	x23, #0x0               ; =0
10080ea38:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10080ea3c:     	add	x0, x0, #0x9c7
10080ea40:     	mov	x1, x24
10080ea44:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10080ea48:     	mov	x0, x21
10080ea4c:     	bl	0x10080ed24 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10080ea50:     	tbz	w0, #0x0, 0x10080ea80 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x800>
10080ea54:     	cbz	x23, 0x10080eb2c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x8ac>
10080ea58:     	ldr	x8, [x23]
10080ea5c:     	subs	x8, x8, #0x1
10080ea60:     	str	x8, [x23]
10080ea64:     	b.ne	0x10080ea78 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x7f8>
10080ea68:     	ldr	x8, [x23, #0x8]
10080ea6c:     	ldr	x8, [x8, #0x30]
10080ea70:     	mov	x0, x23
10080ea74:     	blr	x8
10080ea78:     	mov	w25, #0x0               ; =0
10080ea7c:     	b	0x10080eb30 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x8b0>
10080ea80:     	ldr	q0, [x21, #0x60]
10080ea84:     	str	q0, [sp, #0x60]
10080ea88:     	ldr	x8, [x21, #0x70]
10080ea8c:     	str	x8, [sp, #0x70]
10080ea90:     	stp	xzr, xzr, [x21, #0x68]
10080ea94:     	stur	xzr, [x21, #0x60]
10080ea98:     	mov	w1, #0x1b               ; =27
10080ea9c:     	mov	x25, x23
10080eaa0:     	ldr	q0, [sp, #0x60]
10080eaa4:     	str	q0, [sp, #0x40]
10080eaa8:     	ldr	x8, [sp, #0x70]
10080eaac:     	str	x8, [sp, #0x50]
10080eab0:     	stp	xzr, xzr, [sp, #0x68]
10080eab4:     	str	xzr, [sp, #0x60]
10080eab8:     	cbz	x25, 0x10080eaec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x86c>
10080eabc:     	mov	x23, x25
10080eac0:     	ldr	x8, [x25]
10080eac4:     	subs	x8, x8, #0x1
10080eac8:     	str	x8, [x25]
10080eacc:     	b.ne	0x10080eaf0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x870>
10080ead0:     	ldr	x8, [x23, #0x8]
10080ead4:     	ldr	x8, [x8, #0x30]
10080ead8:     	mov	x0, x23
10080eadc:     	mov	x25, x1
10080eae0:     	blr	x8
10080eae4:     	mov	x1, x25
10080eae8:     	b	0x10080eaf0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x870>
10080eaec:     	mov	x23, #0x0               ; =0
10080eaf0:     	ldr	x8, [x24]
10080eaf4:     	subs	x8, x8, #0x1
10080eaf8:     	str	x8, [x24]
10080eafc:     	b.ne	0x10080eb18 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x898>
10080eb00:     	ldr	x8, [x24, #0x8]
10080eb04:     	ldr	x8, [x8, #0x30]
10080eb08:     	mov	x0, x24
10080eb0c:     	mov	x24, x1
10080eb10:     	blr	x8
10080eb14:     	mov	x1, x24
10080eb18:     	ldr	q0, [sp, #0x40]
10080eb1c:     	str	q0, [sp, #0x60]
10080eb20:     	ldr	x8, [sp, #0x50]
10080eb24:     	str	x8, [sp, #0x70]
10080eb28:     	b	0x10080e3d8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x158>
10080eb2c:     	mov	w25, #0x1               ; =1
10080eb30:     	ldr	x8, [x24]
10080eb34:     	subs	x8, x8, #0x1
10080eb38:     	str	x8, [x24]
10080eb3c:     	b.ne	0x10080eb50 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x8d0>
10080eb40:     	ldr	x8, [x24, #0x8]
10080eb44:     	ldr	x8, [x8, #0x30]
10080eb48:     	mov	x0, x24
10080eb4c:     	blr	x8
10080eb50:     	cbz	x20, 0x10080ebcc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x94c>
10080eb54:     	ldr	x8, [x20]
10080eb58:     	add	x8, x8, #0x1
10080eb5c:     	str	x8, [x20]
10080eb60:     	ldr	x8, [x21, #0x38]
10080eb64:     	ldr	x9, [x8, #0x8]
10080eb68:     	ldp	x21, x9, [x9, #0x28]
10080eb6c:     	str	x9, [x8, #0x8]
10080eb70:     	mov	w8, #-0x1               ; =-1
10080eb74:     	str	w8, [x21, #0x40]
10080eb78:     	ldr	x0, [x21, #0x10]
10080eb7c:     	cbz	x0, 0x10080eba0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x920>
10080eb80:     	str	xzr, [x21, #0x10]
10080eb84:     	ldr	x8, [x0]
10080eb88:     	subs	x8, x8, #0x1
10080eb8c:     	str	x8, [x0]
10080eb90:     	b.ne	0x10080eba0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x920>
10080eb94:     	ldr	x8, [x0, #0x8]
10080eb98:     	ldr	x8, [x8, #0x30]
10080eb9c:     	blr	x8
10080eba0:     	ldr	x8, [x21]
10080eba4:     	subs	x8, x8, #0x1
10080eba8:     	str	x8, [x21]
10080ebac:     	b.eq	0x10080eca8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0xa28>
10080ebb0:     	str	xzr, [x21, #0x88]
10080ebb4:     	ldr	x8, [x20]
10080ebb8:     	subs	x8, x8, #0x1
10080ebbc:     	str	x8, [x20]
10080ebc0:     	b.eq	0x10080eccc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0xa4c>
10080ebc4:     	tbz	w25, #0x0, 0x10080ece0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0xa60>
10080ebc8:     	b	0x10080ed00 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0xa80>
10080ebcc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080ebd0:     	add	x8, x8, #0xf78
10080ebd4:     	ldr	x2, [x8, #0x350]
10080ebd8:     	add	x1, sp, #0x60
10080ebdc:     	mov	x0, x21
10080ebe0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10080ebe4:     	ldr	x8, [sp, #0x60]
10080ebe8:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080ebec:     	ldr	x26, [x26, #0x388]
10080ebf0:     	cmp	x8, x26
10080ebf4:     	b.eq	0x10080ec14 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x994>
10080ebf8:     	cbz	x8, 0x10080ec14 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x994>
10080ebfc:     	add	x8, sp, #0x60
10080ec00:     	add	x1, sp, #0x60
10080ec04:     	orr	x2, x8, #0x8
10080ec08:     	add	x3, x8, #0x10
10080ec0c:     	mov	x0, x21
10080ec10:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10080ec14:     	ldr	x24, [sp, #0x68]
10080ec18:     	ldr	x25, [x21, #0x140]
10080ec1c:     	mov	w1, #0x1d               ; =29
10080ec20:     	cmp	x25, x24
10080ec24:     	b.eq	0x10080e3d8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x158>
10080ec28:     	cbz	x25, 0x10080e3d8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x158>
10080ec2c:     	cmp	x25, x26
10080ec30:     	b.eq	0x10080e3d8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x158>
10080ec34:     	mov	x0, x25
10080ec38:     	mov	x8, x0
10080ec3c:     	ldr	x0, [x0, #0x30]
10080ec40:     	cbz	x0, 0x10080ec6c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x9ec>
10080ec44:     	cmp	x0, x24
10080ec48:     	b.ne	0x10080ec38 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x9b8>
10080ec4c:     	str	xzr, [x8, #0x30]
10080ec50:     	ldr	x8, [x0]
10080ec54:     	subs	x8, x8, #0x1
10080ec58:     	str	x8, [x0]
10080ec5c:     	b.ne	0x10080ec6c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x9ec>
10080ec60:     	ldr	x8, [x0, #0x8]
10080ec64:     	ldr	x8, [x8, #0x30]
10080ec68:     	blr	x8
10080ec6c:     	ldr	x8, [x25]
10080ec70:     	add	x8, x8, #0x1
10080ec74:     	str	x8, [x25]
10080ec78:     	ldr	x0, [x24, #0x30]
10080ec7c:     	str	x25, [x24, #0x30]
10080ec80:     	cbz	x0, 0x10080eca0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0xa20>
10080ec84:     	ldr	x8, [x0]
10080ec88:     	subs	x8, x8, #0x1
10080ec8c:     	str	x8, [x0]
10080ec90:     	b.ne	0x10080eca0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0xa20>
10080ec94:     	ldr	x8, [x0, #0x8]
10080ec98:     	ldr	x8, [x8, #0x30]
10080ec9c:     	blr	x8
10080eca0:     	mov	w1, #0x1d               ; =29
10080eca4:     	b	0x10080e3d8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x158>
10080eca8:     	ldr	x8, [x21, #0x8]
10080ecac:     	ldr	x8, [x8, #0x30]
10080ecb0:     	mov	x0, x21
10080ecb4:     	blr	x8
10080ecb8:     	str	xzr, [x21, #0x88]
10080ecbc:     	ldr	x8, [x20]
10080ecc0:     	subs	x8, x8, #0x1
10080ecc4:     	str	x8, [x20]
10080ecc8:     	b.ne	0x10080ebc4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x944>
10080eccc:     	ldr	x8, [x20, #0x8]
10080ecd0:     	ldr	x8, [x8, #0x30]
10080ecd4:     	mov	x0, x20
10080ecd8:     	blr	x8
10080ecdc:     	tbnz	w25, #0x0, 0x10080ed00 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0xa80>
10080ece0:     	ldr	x8, [x23]
10080ece4:     	subs	x8, x8, #0x1
10080ece8:     	str	x8, [x23]
10080ecec:     	b.ne	0x10080ed00 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0xa80>
10080ecf0:     	ldr	x8, [x23, #0x8]
10080ecf4:     	ldr	x8, [x8, #0x30]
10080ecf8:     	mov	x0, x23
10080ecfc:     	blr	x8
10080ed00:     	ldr	x8, [x19]
10080ed04:     	subs	x8, x8, #0x1
10080ed08:     	str	x8, [x19]
10080ed0c:     	b.ne	0x10080e600 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x380>
10080ed10:     	ldr	x8, [x19, #0x8]
10080ed14:     	ldr	x8, [x8, #0x30]
10080ed18:     	mov	x0, x19
10080ed1c:     	blr	x8
10080ed20:     	b	0x10080e600 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__2_args+0x380>

000000010080eeec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize>:
10080eeec:     	sub	sp, sp, #0x70
10080eef0:     	stp	x26, x25, [sp, #0x20]
10080eef4:     	stp	x24, x23, [sp, #0x30]
10080eef8:     	stp	x22, x21, [sp, #0x40]
10080eefc:     	stp	x20, x19, [sp, #0x50]
10080ef00:     	stp	x29, x30, [sp, #0x60]
10080ef04:     	add	x29, sp, #0x60
10080ef08:     	mov	x20, x0
10080ef0c:     	ldr	x19, [x2]
10080ef10:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
10080ef14:     	ldr	x22, [x26, #0xf90]
10080ef18:     	cbz	x22, 0x10080ef58 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x6c>
10080ef1c:     	ldr	x8, [x22]
10080ef20:     	cmp	x8, #0x2
10080ef24:     	b.lt	0x10080ef34 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x48>
10080ef28:     	sub	x8, x8, #0x1
10080ef2c:     	str	x8, [x22]
10080ef30:     	b	0x10080ef58 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x6c>
10080ef34:     	ldr	x9, [x22, #0x10]
10080ef38:     	cbz	x9, 0x10080ef80 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x94>
10080ef3c:     	subs	x8, x8, #0x1
10080ef40:     	str	x8, [x22]
10080ef44:     	b.ne	0x10080ef58 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x6c>
10080ef48:     	ldr	x8, [x22, #0x8]
10080ef4c:     	ldr	x8, [x8, #0x30]
10080ef50:     	mov	x0, x22
10080ef54:     	blr	x8
10080ef58:     	adrp	x21, 0x102604000 <__MergedGlobals.83+0x480>
10080ef5c:     	add	x21, x21, #0xf68
10080ef60:     	ldr	x1, [x21]
10080ef64:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10080ef68:     	ldr	x2, [x8, #0xaf0]
10080ef6c:     	mov	x0, x20
10080ef70:     	mov	w3, #0x10               ; =16
10080ef74:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10080ef78:     	mov	x22, x0
10080ef7c:     	str	x0, [x21, #0x28]
10080ef80:     	ldr	x9, [x20, #0x38]
10080ef84:     	add	x10, x22, #0x58
10080ef88:     	ldr	x8, [x9, #0x8]
10080ef8c:     	str	x8, [x22, #0x88]
10080ef90:     	str	x10, [x9, #0x8]
10080ef94:     	cbz	x8, 0x10080efe0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0xf4>
10080ef98:     	ldrb	w9, [x8, #0x45]
10080ef9c:     	cmp	w9, #0x1
10080efa0:     	b.eq	0x10080efc0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0xd4>
10080efa4:     	ldr	x9, [x8, #0x38]
10080efa8:     	ldr	x10, [x8, #0x20]
10080efac:     	ldrsw	x11, [x10, #0xa8]
10080efb0:     	add	x10, x10, x11, lsl #1
10080efb4:     	add	x10, x10, #0xb8
10080efb8:     	cmp	x9, x10
10080efbc:     	b.lo	0x10080efe0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0xf4>
10080efc0:     	ldr	x9, [x22, #0x80]
10080efc4:     	cbz	x9, 0x10080efe0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0xf4>
10080efc8:     	ldr	x8, [x8, #0x28]
10080efcc:     	str	x8, [x9, #0x10]
10080efd0:     	cbz	x8, 0x10080efe0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0xf4>
10080efd4:     	ldr	x9, [x8]
10080efd8:     	add	x9, x9, #0x1
10080efdc:     	str	x9, [x8]
10080efe0:     	str	wzr, [x22, #0x40]
10080efe4:     	ldr	x8, [x22]
10080efe8:     	add	x8, x8, #0x1
10080efec:     	str	x8, [x22]
10080eff0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080eff4:     	ldr	x2, [x8, #0xfc8]
10080eff8:     	mov	x0, x20
10080effc:     	mov	x1, x19
10080f000:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080f004:     	cbz	x0, 0x10080f04c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x160>
10080f008:     	mov	x23, x0
10080f00c:     	mov	w8, #0x20               ; =32
10080f010:     	str	w8, [x22, #0x28]
10080f014:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080f018:     	add	x8, x8, #0x70
10080f01c:     	ldp	x2, x8, [x8]
10080f020:     	ldr	x3, [x8, #0x18]
10080f024:     	mov	x0, x20
10080f028:     	mov	x1, x23
10080f02c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10080f030:     	mov	x21, x0
10080f034:     	ldr	x8, [x23]
10080f038:     	subs	x8, x8, #0x1
10080f03c:     	str	x8, [x23]
10080f040:     	b.eq	0x10080f0a4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x1b8>
10080f044:     	cbnz	x21, 0x10080f0b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x1cc>
10080f048:     	b	0x10080f050 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x164>
10080f04c:     	mov	x21, #0x0               ; =0
10080f050:     	ldr	q0, [x20, #0x60]
10080f054:     	str	q0, [sp, #0x10]
10080f058:     	ldr	x24, [x20, #0x70]
10080f05c:     	str	xzr, [x20, #0x70]
10080f060:     	mov	w1, #0x20               ; =32
10080f064:     	stp	xzr, xzr, [x20, #0x60]
10080f068:     	cbz	x24, 0x10080f1ec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x300>
10080f06c:     	ldr	x8, [x24, #0x18]
10080f070:     	cmp	x8, x22
10080f074:     	b.eq	0x10080f1a8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x2bc>
10080f078:     	mov	x0, x22
10080f07c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080f080:     	mov	x23, x0
10080f084:     	str	x24, [x0, #0x10]
10080f088:     	ldr	x8, [x24]
10080f08c:     	cbnz	x8, 0x10080f1f8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x30c>
10080f090:     	ldr	x8, [x24, #0x8]
10080f094:     	ldr	x8, [x8, #0x30]
10080f098:     	mov	x0, x24
10080f09c:     	blr	x8
10080f0a0:     	b	0x10080f1f8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x30c>
10080f0a4:     	ldr	x8, [x23, #0x8]
10080f0a8:     	ldr	x8, [x8, #0x30]
10080f0ac:     	mov	x0, x23
10080f0b0:     	blr	x8
10080f0b4:     	cbz	x21, 0x10080f050 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x164>
10080f0b8:     	adrp	x24, 0x102605000 <__MergedGlobals.78+0xd8>
10080f0bc:     	add	x24, x24, #0x80
10080f0c0:     	ldr	x1, [x24]
10080f0c4:     	mov	x0, x20
10080f0c8:     	bl	0x10240e0dc <_DICT_COPY>
10080f0cc:     	mov	x23, x0
10080f0d0:     	ldr	x2, [x24, #0x8]
10080f0d4:     	mov	x0, x20
10080f0d8:     	mov	x1, x21
10080f0dc:     	bl	0x10080f3fc <_LOOKUP_SUBSCRIPT>
10080f0e0:     	cbz	x0, 0x10080f1b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x2c4>
10080f0e4:     	mov	x25, x0
10080f0e8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080f0ec:     	ldr	x2, [x8, #0x90]
10080f0f0:     	mov	x0, x20
10080f0f4:     	mov	x1, x25
10080f0f8:     	mov	x3, x23
10080f0fc:     	bl	0x10080f664 <_SET_SUBSCRIPT>
10080f100:     	mov	x24, x0
10080f104:     	ldr	x8, [x25]
10080f108:     	subs	x8, x8, #0x1
10080f10c:     	str	x8, [x25]
10080f110:     	b.eq	0x10080f3a8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x4bc>
10080f114:     	ldr	x8, [x23]
10080f118:     	subs	x8, x8, #0x1
10080f11c:     	str	x8, [x23]
10080f120:     	b.eq	0x10080f3c8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x4dc>
10080f124:     	tbz	w24, #0x0, 0x10080f3dc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x4f0>
10080f128:     	ldr	x8, [x20, #0x38]
10080f12c:     	ldr	x9, [x8, #0x8]
10080f130:     	ldp	x20, x9, [x9, #0x28]
10080f134:     	str	x9, [x8, #0x8]
10080f138:     	mov	w8, #-0x1               ; =-1
10080f13c:     	str	w8, [x20, #0x40]
10080f140:     	ldr	x0, [x20, #0x10]
10080f144:     	cbz	x0, 0x10080f168 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x27c>
10080f148:     	str	xzr, [x20, #0x10]
10080f14c:     	ldr	x8, [x0]
10080f150:     	subs	x8, x8, #0x1
10080f154:     	str	x8, [x0]
10080f158:     	b.ne	0x10080f168 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x27c>
10080f15c:     	ldr	x8, [x0, #0x8]
10080f160:     	ldr	x8, [x8, #0x30]
10080f164:     	blr	x8
10080f168:     	ldr	x8, [x20]
10080f16c:     	subs	x8, x8, #0x1
10080f170:     	str	x8, [x20]
10080f174:     	b.ne	0x10080f188 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x29c>
10080f178:     	ldr	x8, [x20, #0x8]
10080f17c:     	ldr	x8, [x8, #0x30]
10080f180:     	mov	x0, x20
10080f184:     	blr	x8
10080f188:     	str	xzr, [x20, #0x88]
10080f18c:     	ldr	x8, [x21]
10080f190:     	cbnz	x8, 0x10080f324 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x438>
10080f194:     	ldr	x8, [x21, #0x8]
10080f198:     	ldr	x8, [x8, #0x30]
10080f19c:     	mov	x0, x21
10080f1a0:     	blr	x8
10080f1a4:     	b	0x10080f324 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x438>
10080f1a8:     	mov	x23, x24
10080f1ac:     	b	0x10080f1f8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x30c>
10080f1b0:     	ldr	q0, [x20, #0x60]
10080f1b4:     	str	q0, [sp, #0x10]
10080f1b8:     	ldr	x24, [x20, #0x70]
10080f1bc:     	stp	xzr, xzr, [x20, #0x68]
10080f1c0:     	str	xzr, [x20, #0x60]
10080f1c4:     	ldr	x8, [x23]
10080f1c8:     	subs	x8, x8, #0x1
10080f1cc:     	str	x8, [x23]
10080f1d0:     	b.ne	0x10080f1e4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x2f8>
10080f1d4:     	ldr	x8, [x23, #0x8]
10080f1d8:     	ldr	x8, [x8, #0x30]
10080f1dc:     	mov	x0, x23
10080f1e0:     	blr	x8
10080f1e4:     	mov	w1, #0x21               ; =33
10080f1e8:     	cbnz	x24, 0x10080f06c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x180>
10080f1ec:     	mov	x0, x22
10080f1f0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080f1f4:     	mov	x23, x0
10080f1f8:     	stp	x19, x21, [sp]
10080f1fc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10080f200:     	add	x1, x1, #0x9e6
10080f204:     	mov	x0, x22
10080f208:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10080f20c:     	ldr	x0, [x26, #0xf90]
10080f210:     	cmp	x22, x0
10080f214:     	b.ne	0x10080f238 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x34c>
10080f218:     	ldr	x8, [x0]
10080f21c:     	subs	x8, x8, #0x1
10080f220:     	str	x8, [x0]
10080f224:     	b.ne	0x10080f234 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x348>
10080f228:     	ldr	x8, [x0, #0x8]
10080f22c:     	ldr	x8, [x8, #0x30]
10080f230:     	blr	x8
10080f234:     	str	xzr, [x26, #0xf90]
10080f238:     	ldr	x8, [x20, #0x38]
10080f23c:     	ldr	x9, [x8, #0x8]
10080f240:     	ldp	x22, x9, [x9, #0x28]
10080f244:     	str	x9, [x8, #0x8]
10080f248:     	mov	w8, #-0x1               ; =-1
10080f24c:     	str	w8, [x22, #0x40]
10080f250:     	ldr	x0, [x22, #0x10]
10080f254:     	cbz	x0, 0x10080f26c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x380>
10080f258:     	str	xzr, [x22, #0x10]
10080f25c:     	ldr	x8, [x0]
10080f260:     	subs	x8, x8, #0x1
10080f264:     	str	x8, [x0]
10080f268:     	b.eq	0x10080f364 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x478>
10080f26c:     	ldr	x8, [x22]
10080f270:     	subs	x8, x8, #0x1
10080f274:     	str	x8, [x22]
10080f278:     	b.ne	0x10080f28c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x3a0>
10080f27c:     	ldr	x8, [x22, #0x8]
10080f280:     	ldr	x8, [x8, #0x30]
10080f284:     	mov	x0, x22
10080f288:     	blr	x8
10080f28c:     	str	xzr, [x22, #0x88]
10080f290:     	cbz	x21, 0x10080f2a4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x3b8>
10080f294:     	ldr	x8, [x21]
10080f298:     	subs	x8, x8, #0x1
10080f29c:     	str	x8, [x21]
10080f2a0:     	b.eq	0x10080f384 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x498>
10080f2a4:     	ldr	x8, [x19]
10080f2a8:     	subs	x8, x8, #0x1
10080f2ac:     	str	x8, [x19]
10080f2b0:     	b.ne	0x10080f2c4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x3d8>
10080f2b4:     	ldr	x8, [x19, #0x8]
10080f2b8:     	ldr	x8, [x8, #0x30]
10080f2bc:     	mov	x0, x19
10080f2c0:     	blr	x8
10080f2c4:     	ldp	x0, x21, [x20, #0x60]
10080f2c8:     	ldr	x19, [x20, #0x70]
10080f2cc:     	ldr	q0, [sp, #0x10]
10080f2d0:     	str	q0, [x20, #0x60]
10080f2d4:     	str	x23, [x20, #0x70]
10080f2d8:     	cbz	x0, 0x10080f2f8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x40c>
10080f2dc:     	ldr	x8, [x0]
10080f2e0:     	subs	x8, x8, #0x1
10080f2e4:     	str	x8, [x0]
10080f2e8:     	b.ne	0x10080f2f8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x40c>
10080f2ec:     	ldr	x8, [x0, #0x8]
10080f2f0:     	ldr	x8, [x8, #0x30]
10080f2f4:     	blr	x8
10080f2f8:     	cbz	x21, 0x10080f31c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x430>
10080f2fc:     	ldr	x8, [x21]
10080f300:     	subs	x8, x8, #0x1
10080f304:     	str	x8, [x21]
10080f308:     	b.ne	0x10080f31c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x430>
10080f30c:     	ldr	x8, [x21, #0x8]
10080f310:     	ldr	x8, [x8, #0x30]
10080f314:     	mov	x0, x21
10080f318:     	blr	x8
10080f31c:     	mov	x21, #0x0               ; =0
10080f320:     	cbz	x19, 0x10080f344 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x458>
10080f324:     	ldr	x8, [x19]
10080f328:     	subs	x8, x8, #0x1
10080f32c:     	str	x8, [x19]
10080f330:     	b.ne	0x10080f344 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x458>
10080f334:     	ldr	x8, [x19, #0x8]
10080f338:     	ldr	x8, [x8, #0x30]
10080f33c:     	mov	x0, x19
10080f340:     	blr	x8
10080f344:     	mov	x0, x21
10080f348:     	ldp	x29, x30, [sp, #0x60]
10080f34c:     	ldp	x20, x19, [sp, #0x50]
10080f350:     	ldp	x22, x21, [sp, #0x40]
10080f354:     	ldp	x24, x23, [sp, #0x30]
10080f358:     	ldp	x26, x25, [sp, #0x20]
10080f35c:     	add	sp, sp, #0x70
10080f360:     	ret
10080f364:     	ldr	x8, [x0, #0x8]
10080f368:     	ldr	x8, [x8, #0x30]
10080f36c:     	blr	x8
10080f370:     	ldr	x8, [x22]
10080f374:     	subs	x8, x8, #0x1
10080f378:     	str	x8, [x22]
10080f37c:     	b.ne	0x10080f28c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x3a0>
10080f380:     	b	0x10080f27c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x390>
10080f384:     	ldr	x8, [x21, #0x8]
10080f388:     	ldr	x8, [x8, #0x30]
10080f38c:     	mov	x0, x21
10080f390:     	blr	x8
10080f394:     	ldr	x8, [x19]
10080f398:     	subs	x8, x8, #0x1
10080f39c:     	str	x8, [x19]
10080f3a0:     	b.ne	0x10080f2c4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x3d8>
10080f3a4:     	b	0x10080f2b4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x3c8>
10080f3a8:     	ldr	x8, [x25, #0x8]
10080f3ac:     	ldr	x8, [x8, #0x30]
10080f3b0:     	mov	x0, x25
10080f3b4:     	blr	x8
10080f3b8:     	ldr	x8, [x23]
10080f3bc:     	subs	x8, x8, #0x1
10080f3c0:     	str	x8, [x23]
10080f3c4:     	b.ne	0x10080f124 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x238>
10080f3c8:     	ldr	x8, [x23, #0x8]
10080f3cc:     	ldr	x8, [x8, #0x30]
10080f3d0:     	mov	x0, x23
10080f3d4:     	blr	x8
10080f3d8:     	tbnz	w24, #0x0, 0x10080f128 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x23c>
10080f3dc:     	ldr	q0, [x20, #0x60]
10080f3e0:     	str	q0, [sp, #0x10]
10080f3e4:     	ldr	x24, [x20, #0x70]
10080f3e8:     	str	xzr, [x20, #0x70]
10080f3ec:     	mov	w1, #0x21               ; =33
10080f3f0:     	stp	xzr, xzr, [x20, #0x60]
10080f3f4:     	cbnz	x24, 0x10080f06c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x180>
10080f3f8:     	b	0x10080f1ec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__3_initialize+0x300>

000000010080f788 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request>:
10080f788:     	sub	sp, sp, #0xd0
10080f78c:     	stp	x28, x27, [sp, #0x70]
10080f790:     	stp	x26, x25, [sp, #0x80]
10080f794:     	stp	x24, x23, [sp, #0x90]
10080f798:     	stp	x22, x21, [sp, #0xa0]
10080f79c:     	stp	x20, x19, [sp, #0xb0]
10080f7a0:     	stp	x29, x30, [sp, #0xc0]
10080f7a4:     	add	x29, sp, #0xc0
10080f7a8:     	mov	x22, x0
10080f7ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080f7b0:     	ldr	x8, [x8, #0x10]
10080f7b4:     	ldr	x8, [x8]
10080f7b8:     	stur	x8, [x29, #-0x58]
10080f7bc:     	ldp	x27, x23, [x2]
10080f7c0:     	ldr	x19, [x2, #0x10]
10080f7c4:     	adrp	x20, 0x102604000 <__MergedGlobals.83+0x480>
10080f7c8:     	ldr	x24, [x20, #0xf98]
10080f7cc:     	cbz	x24, 0x10080f80c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x84>
10080f7d0:     	ldr	x8, [x24]
10080f7d4:     	cmp	x8, #0x2
10080f7d8:     	b.lt	0x10080f7e8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x60>
10080f7dc:     	sub	x8, x8, #0x1
10080f7e0:     	str	x8, [x24]
10080f7e4:     	b	0x10080f80c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x84>
10080f7e8:     	ldr	x9, [x24, #0x10]
10080f7ec:     	cbz	x9, 0x10080f834 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xac>
10080f7f0:     	subs	x8, x8, #0x1
10080f7f4:     	str	x8, [x24]
10080f7f8:     	b.ne	0x10080f80c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x84>
10080f7fc:     	ldr	x8, [x24, #0x8]
10080f800:     	ldr	x8, [x8, #0x30]
10080f804:     	mov	x0, x24
10080f808:     	blr	x8
10080f80c:     	adrp	x21, 0x102604000 <__MergedGlobals.83+0x480>
10080f810:     	add	x21, x21, #0xf70
10080f814:     	ldr	x1, [x21]
10080f818:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10080f81c:     	ldr	x2, [x8, #0xaf0]
10080f820:     	mov	x0, x22
10080f824:     	mov	w3, #0x28               ; =40
10080f828:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10080f82c:     	mov	x24, x0
10080f830:     	str	x0, [x21, #0x28]
10080f834:     	ldr	x9, [x22, #0x38]
10080f838:     	add	x10, x24, #0x58
10080f83c:     	ldr	x8, [x9, #0x8]
10080f840:     	str	x8, [x24, #0x88]
10080f844:     	str	x10, [x9, #0x8]
10080f848:     	cbz	x8, 0x10080f894 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x10c>
10080f84c:     	ldrb	w9, [x8, #0x45]
10080f850:     	cmp	w9, #0x1
10080f854:     	b.eq	0x10080f874 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xec>
10080f858:     	ldr	x9, [x8, #0x38]
10080f85c:     	ldr	x10, [x8, #0x20]
10080f860:     	ldrsw	x11, [x10, #0xa8]
10080f864:     	add	x10, x10, x11, lsl #1
10080f868:     	add	x10, x10, #0xb8
10080f86c:     	cmp	x9, x10
10080f870:     	b.lo	0x10080f894 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x10c>
10080f874:     	ldr	x9, [x24, #0x80]
10080f878:     	cbz	x9, 0x10080f894 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x10c>
10080f87c:     	ldr	x8, [x8, #0x28]
10080f880:     	str	x8, [x9, #0x10]
10080f884:     	cbz	x8, 0x10080f894 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x10c>
10080f888:     	ldr	x9, [x8]
10080f88c:     	add	x9, x9, #0x1
10080f890:     	str	x9, [x8]
10080f894:     	str	wzr, [x24, #0x40]
10080f898:     	ldr	x8, [x24]
10080f89c:     	add	x8, x8, #0x1
10080f8a0:     	str	x8, [x24]
10080f8a4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080f8a8:     	add	x8, x8, #0xf78
10080f8ac:     	ldr	x2, [x8, #0x160]
10080f8b0:     	mov	x0, x22
10080f8b4:     	mov	x1, x23
10080f8b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080f8bc:     	str	x23, [sp, #0x58]
10080f8c0:     	cbz	x0, 0x10080f950 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x1c8>
10080f8c4:     	mov	x21, x0
10080f8c8:     	mov	w8, #0x25               ; =37
10080f8cc:     	str	w8, [x24, #0x28]
10080f8d0:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080f8d4:     	ldr	x2, [x8, #0x98]
10080f8d8:     	mov	x0, x22
10080f8dc:     	mov	x1, x21
10080f8e0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10080f8e4:     	mov	x23, x0
10080f8e8:     	ldr	x8, [x21]
10080f8ec:     	subs	x8, x8, #0x1
10080f8f0:     	str	x8, [x21]
10080f8f4:     	b.eq	0x10080f978 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x1f0>
10080f8f8:     	mov	x21, x20
10080f8fc:     	cbz	x23, 0x10080f990 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x208>
10080f900:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080f904:     	ldr	x20, [x20, #0x3a0]
10080f908:     	cmp	x23, x20
10080f90c:     	b.eq	0x10080fea4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x71c>
10080f910:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080f914:     	ldr	x8, [x8, #0x380]
10080f918:     	cmp	x23, x8
10080f91c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080f920:     	ldr	x8, [x8, #0x388]
10080f924:     	ccmp	x23, x8, #0x4, ne
10080f928:     	b.eq	0x10080fd08 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x580>
10080f92c:     	ldr	x8, [x23, #0x8]
10080f930:     	ldr	x9, [x8, #0x60]
10080f934:     	cbz	x9, 0x10080f9b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x228>
10080f938:     	ldr	x9, [x9, #0x48]
10080f93c:     	cbz	x9, 0x10080f9b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x228>
10080f940:     	mov	x0, x23
10080f944:     	blr	x9
10080f948:     	sxtw	x0, w0
10080f94c:     	b	0x10080f9e4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x25c>
10080f950:     	mov	x23, #0x0               ; =0
10080f954:     	mov	x25, #0x0               ; =0
10080f958:     	ldr	q0, [x22, #0x60]
10080f95c:     	str	q0, [sp, #0x40]
10080f960:     	ldr	x28, [x22, #0x70]
10080f964:     	stp	xzr, xzr, [x22, #0x68]
10080f968:     	mov	w26, #0x25              ; =37
10080f96c:     	str	xzr, [x22, #0x60]
10080f970:     	mov	x21, x20
10080f974:     	b	0x10080fa30 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x2a8>
10080f978:     	ldr	x8, [x21, #0x8]
10080f97c:     	ldr	x8, [x8, #0x30]
10080f980:     	mov	x0, x21
10080f984:     	blr	x8
10080f988:     	mov	x21, x20
10080f98c:     	cbnz	x23, 0x10080f900 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x178>
10080f990:     	mov	x25, #0x0               ; =0
10080f994:     	ldr	q0, [x22, #0x60]
10080f998:     	str	q0, [sp, #0x40]
10080f99c:     	ldr	x28, [x22, #0x70]
10080f9a0:     	stp	xzr, xzr, [x22, #0x68]
10080f9a4:     	mov	w26, #0x25              ; =37
10080f9a8:     	str	xzr, [x22, #0x60]
10080f9ac:     	b	0x10080fa30 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x2a8>
10080f9b0:     	ldr	x9, [x8, #0x70]
10080f9b4:     	cbz	x9, 0x10080f9cc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x244>
10080f9b8:     	ldr	x9, [x9]
10080f9bc:     	cbz	x9, 0x10080f9cc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x244>
10080f9c0:     	mov	x0, x23
10080f9c4:     	blr	x9
10080f9c8:     	b	0x10080f9e4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x25c>
10080f9cc:     	ldr	x8, [x8, #0x68]
10080f9d0:     	cbz	x8, 0x10080fd50 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x5c8>
10080f9d4:     	ldr	x8, [x8]
10080f9d8:     	cbz	x8, 0x10080fd50 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x5c8>
10080f9dc:     	mov	x0, x23
10080f9e0:     	blr	x8
10080f9e4:     	cmp	x0, #0x0
10080f9e8:     	b.gt	0x10080fd50 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x5c8>
10080f9ec:     	cbz	x0, 0x10080fd08 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x580>
10080f9f0:     	ldr	q0, [x22, #0x60]
10080f9f4:     	str	q0, [sp, #0x40]
10080f9f8:     	ldr	x28, [x22, #0x70]
10080f9fc:     	stp	xzr, xzr, [x22, #0x68]
10080fa00:     	str	xzr, [x22, #0x60]
10080fa04:     	ldr	x8, [x23]
10080fa08:     	subs	x8, x8, #0x1
10080fa0c:     	str	x8, [x23]
10080fa10:     	b.ne	0x10080fa24 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x29c>
10080fa14:     	ldr	x8, [x23, #0x8]
10080fa18:     	ldr	x8, [x8, #0x30]
10080fa1c:     	mov	x0, x23
10080fa20:     	blr	x8
10080fa24:     	mov	x23, #0x0               ; =0
10080fa28:     	mov	x25, #0x0               ; =0
10080fa2c:     	mov	w26, #0x25              ; =37
10080fa30:     	cbz	x28, 0x10080fa70 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x2e8>
10080fa34:     	ldr	x8, [x28, #0x18]
10080fa38:     	cmp	x8, x24
10080fa3c:     	b.eq	0x10080fa84 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x2fc>
10080fa40:     	mov	x0, x24
10080fa44:     	mov	x1, x26
10080fa48:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080fa4c:     	mov	x26, x0
10080fa50:     	str	x28, [x0, #0x10]
10080fa54:     	ldr	x8, [x28]
10080fa58:     	cbnz	x8, 0x10080fa88 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x300>
10080fa5c:     	ldr	x8, [x28, #0x8]
10080fa60:     	ldr	x8, [x8, #0x30]
10080fa64:     	mov	x0, x28
10080fa68:     	blr	x8
10080fa6c:     	b	0x10080fa88 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x300>
10080fa70:     	mov	x0, x24
10080fa74:     	mov	x1, x26
10080fa78:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080fa7c:     	mov	x26, x0
10080fa80:     	b	0x10080fa88 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x300>
10080fa84:     	mov	x26, x28
10080fa88:     	stp	x23, x25, [sp, #0x18]
10080fa8c:     	ldr	x20, [sp, #0x58]
10080fa90:     	stp	x20, x19, [sp, #0x8]
10080fa94:     	str	x27, [sp]
10080fa98:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10080fa9c:     	add	x1, x1, #0xbcc
10080faa0:     	mov	x0, x24
10080faa4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10080faa8:     	ldr	x0, [x21, #0xf98]
10080faac:     	cmp	x24, x0
10080fab0:     	b.ne	0x10080fad4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x34c>
10080fab4:     	ldr	x8, [x0]
10080fab8:     	subs	x8, x8, #0x1
10080fabc:     	str	x8, [x0]
10080fac0:     	b.ne	0x10080fad0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x348>
10080fac4:     	ldr	x8, [x0, #0x8]
10080fac8:     	ldr	x8, [x8, #0x30]
10080facc:     	blr	x8
10080fad0:     	str	xzr, [x21, #0xf98]
10080fad4:     	ldr	x8, [x22, #0x38]
10080fad8:     	ldr	x9, [x8, #0x8]
10080fadc:     	ldp	x21, x9, [x9, #0x28]
10080fae0:     	str	x9, [x8, #0x8]
10080fae4:     	mov	w8, #-0x1               ; =-1
10080fae8:     	str	w8, [x21, #0x40]
10080faec:     	ldr	x0, [x21, #0x10]
10080faf0:     	cbz	x0, 0x10080fb08 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x380>
10080faf4:     	str	xzr, [x21, #0x10]
10080faf8:     	ldr	x8, [x0]
10080fafc:     	subs	x8, x8, #0x1
10080fb00:     	str	x8, [x0]
10080fb04:     	b.eq	0x10080fba0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x418>
10080fb08:     	ldr	x8, [x21]
10080fb0c:     	subs	x8, x8, #0x1
10080fb10:     	str	x8, [x21]
10080fb14:     	b.ne	0x10080fb28 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x3a0>
10080fb18:     	ldr	x8, [x21, #0x8]
10080fb1c:     	ldr	x8, [x8, #0x30]
10080fb20:     	mov	x0, x21
10080fb24:     	blr	x8
10080fb28:     	str	xzr, [x21, #0x88]
10080fb2c:     	cbz	x23, 0x10080fb40 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x3b8>
10080fb30:     	ldr	x8, [x23]
10080fb34:     	subs	x8, x8, #0x1
10080fb38:     	str	x8, [x23]
10080fb3c:     	b.eq	0x10080fbc0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x438>
10080fb40:     	cbz	x25, 0x10080fb54 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x3cc>
10080fb44:     	ldr	x8, [x25]
10080fb48:     	subs	x8, x8, #0x1
10080fb4c:     	str	x8, [x25]
10080fb50:     	b.eq	0x10080fbd8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x450>
10080fb54:     	ldr	x8, [x27]
10080fb58:     	subs	x8, x8, #0x1
10080fb5c:     	str	x8, [x27]
10080fb60:     	b.eq	0x10080fbf8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x470>
10080fb64:     	ldr	x8, [x20]
10080fb68:     	subs	x8, x8, #0x1
10080fb6c:     	str	x8, [x20]
10080fb70:     	b.eq	0x10080fc18 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x490>
10080fb74:     	ldr	x8, [x19]
10080fb78:     	subs	x8, x8, #0x1
10080fb7c:     	str	x8, [x19]
10080fb80:     	b.eq	0x10080fc38 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x4b0>
10080fb84:     	ldp	x0, x20, [x22, #0x60]
10080fb88:     	ldr	x19, [x22, #0x70]
10080fb8c:     	ldr	q0, [sp, #0x40]
10080fb90:     	str	q0, [x22, #0x60]
10080fb94:     	str	x26, [x22, #0x70]
10080fb98:     	cbnz	x0, 0x10080fc60 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x4d8>
10080fb9c:     	b	0x10080fc7c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x4f4>
10080fba0:     	ldr	x8, [x0, #0x8]
10080fba4:     	ldr	x8, [x8, #0x30]
10080fba8:     	blr	x8
10080fbac:     	ldr	x8, [x21]
10080fbb0:     	subs	x8, x8, #0x1
10080fbb4:     	str	x8, [x21]
10080fbb8:     	b.ne	0x10080fb28 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x3a0>
10080fbbc:     	b	0x10080fb18 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x390>
10080fbc0:     	ldr	x8, [x23, #0x8]
10080fbc4:     	ldr	x8, [x8, #0x30]
10080fbc8:     	mov	x0, x23
10080fbcc:     	blr	x8
10080fbd0:     	cbnz	x25, 0x10080fb44 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x3bc>
10080fbd4:     	b	0x10080fb54 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x3cc>
10080fbd8:     	ldr	x8, [x25, #0x8]
10080fbdc:     	ldr	x8, [x8, #0x30]
10080fbe0:     	mov	x0, x25
10080fbe4:     	blr	x8
10080fbe8:     	ldr	x8, [x27]
10080fbec:     	subs	x8, x8, #0x1
10080fbf0:     	str	x8, [x27]
10080fbf4:     	b.ne	0x10080fb64 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x3dc>
10080fbf8:     	ldr	x8, [x27, #0x8]
10080fbfc:     	ldr	x8, [x8, #0x30]
10080fc00:     	mov	x0, x27
10080fc04:     	blr	x8
10080fc08:     	ldr	x8, [x20]
10080fc0c:     	subs	x8, x8, #0x1
10080fc10:     	str	x8, [x20]
10080fc14:     	b.ne	0x10080fb74 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x3ec>
10080fc18:     	ldr	x8, [x20, #0x8]
10080fc1c:     	ldr	x8, [x8, #0x30]
10080fc20:     	mov	x0, x20
10080fc24:     	blr	x8
10080fc28:     	ldr	x8, [x19]
10080fc2c:     	subs	x8, x8, #0x1
10080fc30:     	str	x8, [x19]
10080fc34:     	b.ne	0x10080fb84 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x3fc>
10080fc38:     	ldr	x8, [x19, #0x8]
10080fc3c:     	ldr	x8, [x8, #0x30]
10080fc40:     	mov	x0, x19
10080fc44:     	blr	x8
10080fc48:     	ldp	x0, x20, [x22, #0x60]
10080fc4c:     	ldr	x19, [x22, #0x70]
10080fc50:     	ldr	q0, [sp, #0x40]
10080fc54:     	str	q0, [x22, #0x60]
10080fc58:     	str	x26, [x22, #0x70]
10080fc5c:     	cbz	x0, 0x10080fc7c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x4f4>
10080fc60:     	ldr	x8, [x0]
10080fc64:     	subs	x8, x8, #0x1
10080fc68:     	str	x8, [x0]
10080fc6c:     	b.ne	0x10080fc7c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x4f4>
10080fc70:     	ldr	x8, [x0, #0x8]
10080fc74:     	ldr	x8, [x8, #0x30]
10080fc78:     	blr	x8
10080fc7c:     	cbz	x20, 0x10080fca0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x518>
10080fc80:     	ldr	x8, [x20]
10080fc84:     	subs	x8, x8, #0x1
10080fc88:     	str	x8, [x20]
10080fc8c:     	b.ne	0x10080fca0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x518>
10080fc90:     	ldr	x8, [x20, #0x8]
10080fc94:     	ldr	x8, [x8, #0x30]
10080fc98:     	mov	x0, x20
10080fc9c:     	blr	x8
10080fca0:     	mov	x0, #0x0                ; =0
10080fca4:     	cbz	x19, 0x10080fcd0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x548>
10080fca8:     	ldr	x8, [x19]
10080fcac:     	subs	x8, x8, #0x1
10080fcb0:     	str	x8, [x19]
10080fcb4:     	b.ne	0x10080fcd0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x548>
10080fcb8:     	ldr	x8, [x19, #0x8]
10080fcbc:     	ldr	x8, [x8, #0x30]
10080fcc0:     	mov	x20, x0
10080fcc4:     	mov	x0, x19
10080fcc8:     	blr	x8
10080fccc:     	mov	x0, x20
10080fcd0:     	ldur	x8, [x29, #-0x58]
10080fcd4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080fcd8:     	ldr	x9, [x9, #0x10]
10080fcdc:     	ldr	x9, [x9]
10080fce0:     	cmp	x9, x8
10080fce4:     	b.ne	0x100810788 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x1000>
10080fce8:     	ldp	x29, x30, [sp, #0xc0]
10080fcec:     	ldp	x20, x19, [sp, #0xb0]
10080fcf0:     	ldp	x22, x21, [sp, #0xa0]
10080fcf4:     	ldp	x24, x23, [sp, #0x90]
10080fcf8:     	ldp	x26, x25, [sp, #0x80]
10080fcfc:     	ldp	x28, x27, [sp, #0x70]
10080fd00:     	add	sp, sp, #0xd0
10080fd04:     	ret
10080fd08:     	str	x27, [sp, #0x38]
10080fd0c:     	ldr	x8, [x23]
10080fd10:     	subs	x8, x8, #0x1
10080fd14:     	str	x8, [x23]
10080fd18:     	b.ne	0x10080fd2c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x5a4>
10080fd1c:     	ldr	x8, [x23, #0x8]
10080fd20:     	ldr	x8, [x8, #0x30]
10080fd24:     	mov	x0, x23
10080fd28:     	blr	x8
10080fd2c:     	mov	x0, x22
10080fd30:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10080fd34:     	mov	x23, x0
10080fd38:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080fd3c:     	ldr	x26, [x8, #0xa0]
10080fd40:     	bl	0x10249f6fc <_MAKE_ITERATOR>
10080fd44:     	mov	x25, x0
10080fd48:     	cbnz	x0, 0x10080fd6c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x5e4>
10080fd4c:     	b	0x10080fec4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x73c>
10080fd50:     	str	x27, [sp, #0x38]
10080fd54:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080fd58:     	ldr	x26, [x8, #0xa0]
10080fd5c:     	mov	x0, x23
10080fd60:     	bl	0x10249f6fc <_MAKE_ITERATOR>
10080fd64:     	mov	x25, x0
10080fd68:     	cbz	x0, 0x10080fec4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x73c>
10080fd6c:     	str	x26, [sp, #0x40]
10080fd70:     	mov	x0, x22
10080fd74:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10080fd78:     	mov	x26, x0
10080fd7c:     	mov	x27, #0x0               ; =0
10080fd80:     	b	0x10080fd90 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x608>
10080fd84:     	ldr	x1, [x22, #0x90]
10080fd88:     	mov	x27, x21
10080fd8c:     	cbnz	x1, 0x100810458 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xcd0>
10080fd90:     	ldr	x8, [x25, #0x8]
10080fd94:     	ldr	x8, [x8, #0xe0]
10080fd98:     	cbz	x8, 0x10080fee4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x75c>
10080fd9c:     	mov	x0, x25
10080fda0:     	blr	x8
10080fda4:     	cbz	x0, 0x10080fef4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x76c>
10080fda8:     	mov	x21, x0
10080fdac:     	cbz	x27, 0x10080fe00 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x678>
10080fdb0:     	ldr	x8, [x27]
10080fdb4:     	subs	x8, x8, #0x1
10080fdb8:     	str	x8, [x27]
10080fdbc:     	b.ne	0x10080fdd0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x648>
10080fdc0:     	ldr	x8, [x27, #0x8]
10080fdc4:     	ldr	x8, [x8, #0x30]
10080fdc8:     	mov	x0, x27
10080fdcc:     	blr	x8
10080fdd0:     	ldr	x8, [x21]
10080fdd4:     	add	x8, x8, #0x1
10080fdd8:     	str	x8, [x21]
10080fddc:     	ldr	x8, [x27]
10080fde0:     	subs	x8, x8, #0x1
10080fde4:     	str	x8, [x27]
10080fde8:     	b.ne	0x10080fe0c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x684>
10080fdec:     	ldr	x8, [x27, #0x8]
10080fdf0:     	ldr	x8, [x8, #0x30]
10080fdf4:     	mov	x0, x27
10080fdf8:     	blr	x8
10080fdfc:     	b	0x10080fe0c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x684>
10080fe00:     	ldr	x8, [x21]
10080fe04:     	add	x8, x8, #0x1
10080fe08:     	str	x8, [x21]
10080fe0c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080fe10:     	ldr	x1, [x8, #0xa8]
10080fe14:     	mov	x0, x22
10080fe18:     	bl	0x10240e0dc <_DICT_COPY>
10080fe1c:     	mov	x28, x0
10080fe20:     	mov	x0, x26
10080fe24:     	mov	x1, x21
10080fe28:     	mov	x2, x28
10080fe2c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10080fe30:     	mov	x27, x0
10080fe34:     	ldr	x8, [x28]
10080fe38:     	subs	x8, x8, #0x1
10080fe3c:     	str	x8, [x28]
10080fe40:     	b.ne	0x10080fe54 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x6cc>
10080fe44:     	ldr	x8, [x28, #0x8]
10080fe48:     	ldr	x8, [x8, #0x30]
10080fe4c:     	mov	x0, x28
10080fe50:     	blr	x8
10080fe54:     	cbnz	w27, 0x10080ff38 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x7b0>
10080fe58:     	ldr	x28, [x22, #0x10]
10080fe5c:     	ldr	x8, [x28, #0x28]
10080fe60:     	add	x8, x8, #0x160
10080fe64:     	ldar	w8, [x8]
10080fe68:     	cbnz	w8, 0x10080fe78 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x6f0>
10080fe6c:     	add	x8, x28, #0x78
10080fe70:     	ldar	w8, [x8]
10080fe74:     	cbz	w8, 0x10080fe88 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x700>
10080fe78:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10080fe7c:     	tbz	w0, #0x1f, 0x10080fe88 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x700>
10080fe80:     	ldur	x27, [x22, #0x60]
10080fe84:     	cbnz	x27, 0x10080ff3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x7b4>
10080fe88:     	add	x8, x28, #0x68
10080fe8c:     	ldar	w8, [x8]
10080fe90:     	cbz	w8, 0x10080fd84 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x5fc>
10080fe94:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10080fe98:     	mov	x0, x22
10080fe9c:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10080fea0:     	b	0x10080fd84 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x5fc>
10080fea4:     	str	x27, [sp, #0x38]
10080fea8:     	mov	x23, x20
10080feac:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10080feb0:     	ldr	x26, [x8, #0xa0]
10080feb4:     	mov	x0, x23
10080feb8:     	bl	0x10249f6fc <_MAKE_ITERATOR>
10080febc:     	mov	x25, x0
10080fec0:     	cbnz	x0, 0x10080fd6c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x5e4>
10080fec4:     	ldr	q0, [x22, #0x60]
10080fec8:     	str	q0, [sp, #0x40]
10080fecc:     	ldr	x28, [x22, #0x70]
10080fed0:     	stp	xzr, xzr, [x22, #0x68]
10080fed4:     	mov	w26, #0x27              ; =39
10080fed8:     	str	xzr, [x22, #0x60]
10080fedc:     	ldr	x27, [sp, #0x38]
10080fee0:     	b	0x10080fa30 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x2a8>
10080fee4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10080fee8:     	add	x0, x0, #0x9c7
10080feec:     	mov	x1, x25
10080fef0:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10080fef4:     	mov	x0, x22
10080fef8:     	bl	0x10080ed24 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10080fefc:     	tbz	w0, #0x0, 0x10080ff34 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x7ac>
10080ff00:     	ldr	x8, [x26]
10080ff04:     	add	x8, x8, #0x1
10080ff08:     	str	x8, [x26]
10080ff0c:     	ldr	x8, [x25]
10080ff10:     	subs	x8, x8, #0x1
10080ff14:     	str	x8, [x25]
10080ff18:     	b.eq	0x100810020 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x898>
10080ff1c:     	ldr	x8, [x26]
10080ff20:     	subs	x8, x8, #0x1
10080ff24:     	str	x8, [x26]
10080ff28:     	b.eq	0x100810040 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x8b8>
10080ff2c:     	cbnz	x27, 0x100810054 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x8cc>
10080ff30:     	b	0x100810094 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x90c>
10080ff34:     	mov	x21, x27
10080ff38:     	ldur	x27, [x22, #0x60]
10080ff3c:     	ldp	x20, x28, [x22, #0x68]
10080ff40:     	stp	xzr, xzr, [x22, #0x60]
10080ff44:     	stur	xzr, [x22, #0x70]
10080ff48:     	ldr	x8, [x25]
10080ff4c:     	subs	x8, x8, #0x1
10080ff50:     	str	x8, [x25]
10080ff54:     	b.eq	0x10080ffcc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x844>
10080ff58:     	ldr	x8, [x26]
10080ff5c:     	subs	x8, x8, #0x1
10080ff60:     	str	x8, [x26]
10080ff64:     	b.eq	0x10080ffec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x864>
10080ff68:     	fmov	d0, x27
10080ff6c:     	mov.d	v0[1], x20
10080ff70:     	str	q0, [sp, #0x40]
10080ff74:     	cbz	x21, 0x10081000c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x884>
10080ff78:     	ldr	x8, [x21]
10080ff7c:     	subs	x8, x8, #0x1
10080ff80:     	str	x8, [x21]
10080ff84:     	b.ne	0x10080ff9c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x814>
10080ff88:     	ldr	x8, [x21, #0x8]
10080ff8c:     	ldr	x8, [x8, #0x30]
10080ff90:     	mov	x0, x21
10080ff94:     	blr	x8
10080ff98:     	ldr	x8, [x21]
10080ff9c:     	subs	x8, x8, #0x1
10080ffa0:     	str	x8, [x21]
10080ffa4:     	ldr	x27, [sp, #0x38]
10080ffa8:     	b.ne	0x10080ffbc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x834>
10080ffac:     	ldr	x8, [x21, #0x8]
10080ffb0:     	ldr	x8, [x8, #0x30]
10080ffb4:     	mov	x0, x21
10080ffb8:     	blr	x8
10080ffbc:     	mov	x25, #0x0               ; =0
10080ffc0:     	mov	w26, #0x27              ; =39
10080ffc4:     	adrp	x21, 0x102604000 <__MergedGlobals.83+0x480>
10080ffc8:     	b	0x10080fa30 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x2a8>
10080ffcc:     	ldr	x8, [x25, #0x8]
10080ffd0:     	ldr	x8, [x8, #0x30]
10080ffd4:     	mov	x0, x25
10080ffd8:     	blr	x8
10080ffdc:     	ldr	x8, [x26]
10080ffe0:     	subs	x8, x8, #0x1
10080ffe4:     	str	x8, [x26]
10080ffe8:     	b.ne	0x10080ff68 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x7e0>
10080ffec:     	ldr	x8, [x26, #0x8]
10080fff0:     	ldr	x8, [x8, #0x30]
10080fff4:     	mov	x0, x26
10080fff8:     	blr	x8
10080fffc:     	fmov	d0, x27
100810000:     	mov.d	v0[1], x20
100810004:     	str	q0, [sp, #0x40]
100810008:     	cbnz	x21, 0x10080ff78 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x7f0>
10081000c:     	mov	x25, #0x0               ; =0
100810010:     	mov	w26, #0x27              ; =39
100810014:     	ldr	x27, [sp, #0x38]
100810018:     	adrp	x21, 0x102604000 <__MergedGlobals.83+0x480>
10081001c:     	b	0x10080fa30 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x2a8>
100810020:     	ldr	x8, [x25, #0x8]
100810024:     	ldr	x8, [x8, #0x30]
100810028:     	mov	x0, x25
10081002c:     	blr	x8
100810030:     	ldr	x8, [x26]
100810034:     	subs	x8, x8, #0x1
100810038:     	str	x8, [x26]
10081003c:     	b.ne	0x10080ff2c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x7a4>
100810040:     	ldr	x8, [x26, #0x8]
100810044:     	ldr	x8, [x8, #0x30]
100810048:     	mov	x0, x26
10081004c:     	blr	x8
100810050:     	cbz	x27, 0x100810094 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x90c>
100810054:     	ldr	x8, [x27]
100810058:     	subs	x8, x8, #0x1
10081005c:     	str	x8, [x27]
100810060:     	b.ne	0x100810078 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x8f0>
100810064:     	ldr	x8, [x27, #0x8]
100810068:     	ldr	x8, [x8, #0x30]
10081006c:     	mov	x0, x27
100810070:     	blr	x8
100810074:     	ldr	x8, [x27]
100810078:     	subs	x8, x8, #0x1
10081007c:     	str	x8, [x27]
100810080:     	b.ne	0x100810094 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x90c>
100810084:     	ldr	x8, [x27, #0x8]
100810088:     	ldr	x8, [x8, #0x30]
10081008c:     	mov	x0, x27
100810090:     	blr	x8
100810094:     	mov	w0, #0x4                ; =4
100810098:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10081009c:     	mov	x25, x0
1008100a0:     	ldr	x1, [sp, #0x40]
1008100a4:     	mov	x2, x26
1008100a8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1008100ac:     	ldr	x8, [x26]
1008100b0:     	subs	x8, x8, #0x1
1008100b4:     	str	x8, [x26]
1008100b8:     	b.ne	0x1008100cc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x944>
1008100bc:     	ldr	x8, [x26, #0x8]
1008100c0:     	ldr	x8, [x8, #0x30]
1008100c4:     	mov	x0, x26
1008100c8:     	blr	x8
1008100cc:     	adrp	x28, 0x102605000 <__MergedGlobals.78+0xd8>
1008100d0:     	add	x28, x28, #0x88
1008100d4:     	ldp	x1, x2, [x28, #0x28]
1008100d8:     	mov	x0, x25
1008100dc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1008100e0:     	ldr	x1, [x28, #0x38]
1008100e4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008100e8:     	add	x8, x8, #0xf78
1008100ec:     	ldr	x2, [x8, #0x10]
1008100f0:     	mov	x0, x25
1008100f4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1008100f8:     	ldp	x1, x2, [x28, #0x40]
1008100fc:     	mov	x0, x25
100810100:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100810104:     	ldp	x21, x26, [x28, #0x50]
100810108:     	mov	w0, #0x3                ; =3
10081010c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100810110:     	mov	x27, x0
100810114:     	mov	x1, x21
100810118:     	mov	x2, x26
10081011c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100810120:     	ldp	x1, x2, [x28, #0x60]
100810124:     	str	x27, [sp, #0x30]
100810128:     	mov	x0, x27
10081012c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100810130:     	ldr	x21, [x28]
100810134:     	ldr	x27, [x28, #0x70]
100810138:     	mov	x0, x19
10081013c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100810140:     	cbz	x0, 0x10081026c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xae4>
100810144:     	mov	x26, x0
100810148:     	str	x21, [sp, #0x40]
10081014c:     	mov	w0, #0x1                ; =1
100810150:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100810154:     	mov	x21, x0
100810158:     	mov	x1, x27
10081015c:     	mov	x2, x26
100810160:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100810164:     	ldr	x8, [x26]
100810168:     	subs	x8, x8, #0x1
10081016c:     	str	x8, [x26]
100810170:     	b.ne	0x100810184 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x9fc>
100810174:     	ldr	x8, [x26, #0x8]
100810178:     	ldr	x8, [x8, #0x30]
10081017c:     	mov	x0, x26
100810180:     	blr	x8
100810184:     	mov	x0, x22
100810188:     	mov	w1, #0xa                ; =10
10081018c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100810190:     	mov	x27, x0
100810194:     	str	x21, [x0, #0x18]
100810198:     	adrp	x21, 0x102605000 <__MergedGlobals.78+0xd8>
10081019c:     	add	x21, x21, #0x8
1008101a0:     	ldr	x1, [x21, #0xf8]
1008101a4:     	mov	x0, x22
1008101a8:     	bl	0x10240e0dc <_DICT_COPY>
1008101ac:     	str	x0, [x27, #0x20]
1008101b0:     	ldr	x1, [x21, #0x100]
1008101b4:     	mov	x0, x22
1008101b8:     	bl	0x10240e0dc <_DICT_COPY>
1008101bc:     	str	x0, [x27, #0x28]
1008101c0:     	ldr	x1, [x21, #0x108]
1008101c4:     	mov	x0, x22
1008101c8:     	bl	0x10240e0dc <_DICT_COPY>
1008101cc:     	str	x0, [x27, #0x30]
1008101d0:     	ldr	x1, [x21, #0x110]
1008101d4:     	mov	x0, x22
1008101d8:     	bl	0x10240e5d4 <_DEEP_COPY_DICT>
1008101dc:     	str	x0, [x27, #0x38]
1008101e0:     	ldr	x1, [x21, #0x118]
1008101e4:     	mov	x0, x22
1008101e8:     	bl	0x10240e5d4 <_DEEP_COPY_DICT>
1008101ec:     	str	x0, [x27, #0x40]
1008101f0:     	ldr	x1, [x21, #0x120]
1008101f4:     	mov	x0, x22
1008101f8:     	bl	0x10240e0dc <_DICT_COPY>
1008101fc:     	str	x0, [x27, #0x48]
100810200:     	ldr	x28, [x21, #0x128]
100810204:     	ldr	x2, [x21]
100810208:     	mov	x0, x22
10081020c:     	ldr	x1, [sp, #0x38]
100810210:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100810214:     	cbz	x0, 0x100810290 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xb08>
100810218:     	mov	x26, x0
10081021c:     	cmp	x0, x20
100810220:     	adrp	x21, 0x102604000 <__MergedGlobals.83+0x480>
100810224:     	b.eq	0x1008102a8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xb20>
100810228:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10081022c:     	ldr	x8, [x8, #0x380]
100810230:     	cmp	x26, x8
100810234:     	b.eq	0x100810330 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xba8>
100810238:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10081023c:     	ldr	x8, [x8, #0x388]
100810240:     	cmp	x26, x8
100810244:     	b.eq	0x100810330 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xba8>
100810248:     	ldr	x8, [x26, #0x8]
10081024c:     	ldr	x9, [x8, #0x60]
100810250:     	cbz	x9, 0x1008102b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xb28>
100810254:     	ldr	x9, [x9, #0x48]
100810258:     	cbz	x9, 0x1008102b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xb28>
10081025c:     	mov	x0, x26
100810260:     	blr	x9
100810264:     	sxtw	x0, w0
100810268:     	b	0x1008102e4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xb5c>
10081026c:     	ldr	q0, [x22, #0x60]
100810270:     	str	q0, [sp, #0x40]
100810274:     	ldr	x28, [x22, #0x70]
100810278:     	stp	xzr, xzr, [x22, #0x60]
10081027c:     	mov	w26, #0x2d              ; =45
100810280:     	stur	xzr, [x22, #0x70]
100810284:     	ldp	x0, x27, [sp, #0x30]
100810288:     	adrp	x21, 0x102604000 <__MergedGlobals.83+0x480>
10081028c:     	b	0x1008106a4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xf1c>
100810290:     	ldr	q0, [x22, #0x60]
100810294:     	str	q0, [sp, #0x40]
100810298:     	ldr	x28, [x22, #0x70]
10081029c:     	stp	xzr, xzr, [x22, #0x60]
1008102a0:     	mov	w26, #0x30              ; =48
1008102a4:     	b	0x100810670 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xee8>
1008102a8:     	mov	x26, x20
1008102ac:     	b	0x100810364 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xbdc>
1008102b0:     	ldr	x9, [x8, #0x70]
1008102b4:     	cbz	x9, 0x1008102cc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xb44>
1008102b8:     	ldr	x9, [x9]
1008102bc:     	cbz	x9, 0x1008102cc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xb44>
1008102c0:     	mov	x0, x26
1008102c4:     	blr	x9
1008102c8:     	b	0x1008102e4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xb5c>
1008102cc:     	ldr	x8, [x8, #0x68]
1008102d0:     	cbz	x8, 0x100810364 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xbdc>
1008102d4:     	ldr	x8, [x8]
1008102d8:     	cbz	x8, 0x100810364 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xbdc>
1008102dc:     	mov	x0, x26
1008102e0:     	blr	x8
1008102e4:     	cmp	x0, #0x0
1008102e8:     	b.gt	0x100810364 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xbdc>
1008102ec:     	cbz	x0, 0x100810330 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xba8>
1008102f0:     	ldr	q0, [x22, #0x60]
1008102f4:     	str	q0, [sp, #0x40]
1008102f8:     	ldr	x28, [x22, #0x70]
1008102fc:     	stp	xzr, xzr, [x22, #0x60]
100810300:     	stur	xzr, [x22, #0x70]
100810304:     	ldr	x8, [x26]
100810308:     	subs	x8, x8, #0x1
10081030c:     	str	x8, [x26]
100810310:     	b.ne	0x100810324 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xb9c>
100810314:     	ldr	x8, [x26, #0x8]
100810318:     	ldr	x8, [x8, #0x30]
10081031c:     	mov	x0, x26
100810320:     	blr	x8
100810324:     	mov	w26, #0x30              ; =48
100810328:     	ldr	x0, [sp, #0x30]
10081032c:     	b	0x10081067c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xef4>
100810330:     	ldr	x8, [x26]
100810334:     	subs	x8, x8, #0x1
100810338:     	str	x8, [x26]
10081033c:     	b.ne	0x100810350 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xbc8>
100810340:     	ldr	x8, [x26, #0x8]
100810344:     	ldr	x8, [x8, #0x30]
100810348:     	mov	x0, x26
10081034c:     	blr	x8
100810350:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100810354:     	ldr	x26, [x8, #0x138]
100810358:     	ldr	x8, [x26]
10081035c:     	add	x8, x8, #0x1
100810360:     	str	x8, [x26]
100810364:     	mov	w0, #0x1                ; =1
100810368:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10081036c:     	mov	x21, x0
100810370:     	mov	x1, x28
100810374:     	mov	x2, x26
100810378:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10081037c:     	ldr	x8, [x26]
100810380:     	subs	x8, x8, #0x1
100810384:     	str	x8, [x26]
100810388:     	b.ne	0x10081039c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xc14>
10081038c:     	ldr	x8, [x26, #0x8]
100810390:     	ldr	x8, [x8, #0x30]
100810394:     	mov	x0, x26
100810398:     	blr	x8
10081039c:     	str	x21, [x27, #0x50]
1008103a0:     	adrp	x28, 0x102604000 <__MergedGlobals.83+0x480>
1008103a4:     	add	x28, x28, #0xfe0
1008103a8:     	ldr	x21, [x28, #0x160]
1008103ac:     	mov	w0, #0x1                ; =1
1008103b0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1008103b4:     	mov	x26, x0
1008103b8:     	mov	x1, x21
1008103bc:     	mov	x2, x25
1008103c0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1008103c4:     	str	x26, [x27, #0x58]
1008103c8:     	ldr	x2, [x28]
1008103cc:     	mov	x0, x22
1008103d0:     	ldr	x1, [sp, #0x38]
1008103d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008103d8:     	cbz	x0, 0x10081065c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xed4>
1008103dc:     	cmp	x0, x20
1008103e0:     	b.eq	0x100810430 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xca8>
1008103e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008103e8:     	ldr	x8, [x8, #0x380]
1008103ec:     	mov	w21, #0x1               ; =1
1008103f0:     	cmp	x0, x8
1008103f4:     	ldr	x20, [sp, #0x58]
1008103f8:     	b.eq	0x1008104dc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xd54>
1008103fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100810400:     	ldr	x8, [x8, #0x388]
100810404:     	cmp	x0, x8
100810408:     	b.eq	0x1008104dc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xd54>
10081040c:     	ldr	x8, [x0, #0x8]
100810410:     	ldr	x9, [x8, #0x60]
100810414:     	cbz	x9, 0x10081043c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xcb4>
100810418:     	ldr	x9, [x9, #0x48]
10081041c:     	cbz	x9, 0x10081043c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xcb4>
100810420:     	mov	x26, x0
100810424:     	blr	x9
100810428:     	sxtw	x8, w0
10081042c:     	b	0x100810484 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xcfc>
100810430:     	mov	w21, #0x0               ; =0
100810434:     	ldr	x20, [sp, #0x58]
100810438:     	b	0x1008104dc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xd54>
10081043c:     	ldr	x9, [x8, #0x70]
100810440:     	cbz	x9, 0x100810468 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xce0>
100810444:     	ldr	x9, [x9]
100810448:     	cbz	x9, 0x100810468 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xce0>
10081044c:     	mov	x26, x0
100810450:     	blr	x9
100810454:     	b	0x100810480 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xcf8>
100810458:     	str	xzr, [x22, #0x90]
10081045c:     	mov	x0, x22
100810460:     	bl	0x10080ee3c <_SET_CURRENT_EXCEPTION_TYPE0>
100810464:     	b	0x10080ff38 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x7b0>
100810468:     	ldr	x8, [x8, #0x68]
10081046c:     	cbz	x8, 0x1008104d8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xd50>
100810470:     	ldr	x8, [x8]
100810474:     	cbz	x8, 0x1008104d8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xd50>
100810478:     	mov	x26, x0
10081047c:     	blr	x8
100810480:     	mov	x8, x0
100810484:     	cmp	x8, #0x0
100810488:     	b.le	0x100810498 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xd10>
10081048c:     	mov	w21, #0x0               ; =0
100810490:     	mov	x0, x26
100810494:     	b	0x1008104dc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xd54>
100810498:     	mov	x0, x26
10081049c:     	cbz	x8, 0x1008104dc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xd54>
1008104a0:     	ldr	q0, [x22, #0x60]
1008104a4:     	str	q0, [sp, #0x40]
1008104a8:     	ldr	x28, [x22, #0x70]
1008104ac:     	stp	xzr, xzr, [x22, #0x60]
1008104b0:     	stur	xzr, [x22, #0x70]
1008104b4:     	ldr	x8, [x0]
1008104b8:     	subs	x8, x8, #0x1
1008104bc:     	str	x8, [x0]
1008104c0:     	b.ne	0x1008104d0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xd48>
1008104c4:     	ldr	x8, [x0, #0x8]
1008104c8:     	ldr	x8, [x8, #0x30]
1008104cc:     	blr	x8
1008104d0:     	mov	w26, #0x32              ; =50
1008104d4:     	b	0x100810674 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xeec>
1008104d8:     	mov	w21, #0x0               ; =0
1008104dc:     	ldr	x8, [x0]
1008104e0:     	subs	x8, x8, #0x1
1008104e4:     	str	x8, [x0]
1008104e8:     	b.ne	0x1008104f8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xd70>
1008104ec:     	ldr	x8, [x0, #0x8]
1008104f0:     	ldr	x8, [x8, #0x30]
1008104f4:     	blr	x8
1008104f8:     	tbz	w21, #0x0, 0x10081050c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xd84>
1008104fc:     	mov	x0, x22
100810500:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100810504:     	mov	x21, x0
100810508:     	b	0x100810568 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xde0>
10081050c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100810510:     	ldr	x28, [x8, #0xfe0]
100810514:     	mov	x0, x22
100810518:     	ldr	x1, [sp, #0x38]
10081051c:     	mov	x2, x28
100810520:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100810524:     	cbz	x0, 0x10081065c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xed4>
100810528:     	mov	x26, x0
10081052c:     	mov	w0, #0x1                ; =1
100810530:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100810534:     	mov	x21, x0
100810538:     	mov	x1, x28
10081053c:     	mov	x2, x26
100810540:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100810544:     	ldr	x8, [x26]
100810548:     	subs	x8, x8, #0x1
10081054c:     	str	x8, [x26]
100810550:     	b.ne	0x100810564 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xddc>
100810554:     	ldr	x8, [x26, #0x8]
100810558:     	ldr	x8, [x8, #0x30]
10081055c:     	mov	x0, x26
100810560:     	blr	x8
100810564:     	ldr	x20, [sp, #0x58]
100810568:     	str	x21, [x27, #0x60]
10081056c:     	str	x27, [sp, #0x60]
100810570:     	add	x1, sp, #0x60
100810574:     	mov	x0, x22
100810578:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
10081057c:     	cbz	x0, 0x1008106c4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xf3c>
100810580:     	mov	x21, x0
100810584:     	ldr	x0, [sp, #0x30]
100810588:     	ldr	x1, [sp, #0x40]
10081058c:     	mov	x2, x21
100810590:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100810594:     	ldr	x8, [x21]
100810598:     	subs	x8, x8, #0x1
10081059c:     	str	x8, [x21]
1008105a0:     	ldr	x24, [sp, #0x38]
1008105a4:     	b.ne	0x1008105b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xe30>
1008105a8:     	ldr	x8, [x21, #0x8]
1008105ac:     	ldr	x8, [x8, #0x30]
1008105b0:     	mov	x0, x21
1008105b4:     	blr	x8
1008105b8:     	ldr	x8, [x22, #0x38]
1008105bc:     	ldr	x9, [x8, #0x8]
1008105c0:     	ldp	x21, x9, [x9, #0x28]
1008105c4:     	str	x9, [x8, #0x8]
1008105c8:     	mov	w8, #-0x1               ; =-1
1008105cc:     	str	w8, [x21, #0x40]
1008105d0:     	ldr	x8, [x21, #0x10]
1008105d4:     	ldr	x0, [sp, #0x30]
1008105d8:     	cbz	x8, 0x100810604 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xe7c>
1008105dc:     	str	xzr, [x21, #0x10]
1008105e0:     	ldr	x9, [x8]
1008105e4:     	subs	x9, x9, #0x1
1008105e8:     	str	x9, [x8]
1008105ec:     	b.ne	0x100810604 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xe7c>
1008105f0:     	ldr	x9, [x8, #0x8]
1008105f4:     	ldr	x9, [x9, #0x30]
1008105f8:     	mov	x0, x8
1008105fc:     	blr	x9
100810600:     	ldr	x0, [sp, #0x30]
100810604:     	ldr	x8, [x21]
100810608:     	subs	x8, x8, #0x1
10081060c:     	str	x8, [x21]
100810610:     	b.eq	0x1008106dc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xf54>
100810614:     	str	xzr, [x21, #0x88]
100810618:     	ldr	x8, [x23]
10081061c:     	subs	x8, x8, #0x1
100810620:     	str	x8, [x23]
100810624:     	b.eq	0x100810704 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xf7c>
100810628:     	ldr	x8, [x25]
10081062c:     	subs	x8, x8, #0x1
100810630:     	str	x8, [x25]
100810634:     	b.eq	0x100810728 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xfa0>
100810638:     	ldr	x8, [x24]
10081063c:     	subs	x8, x8, #0x1
100810640:     	str	x8, [x24]
100810644:     	b.eq	0x10081074c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xfc4>
100810648:     	ldr	x8, [x20]
10081064c:     	subs	x8, x8, #0x1
100810650:     	str	x8, [x20]
100810654:     	b.ne	0x10080fca8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x520>
100810658:     	b	0x100810770 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xfe8>
10081065c:     	ldr	q0, [x22, #0x60]
100810660:     	str	q0, [sp, #0x40]
100810664:     	ldr	x28, [x22, #0x70]
100810668:     	stp	xzr, xzr, [x22, #0x60]
10081066c:     	mov	w26, #0x32              ; =50
100810670:     	stur	xzr, [x22, #0x70]
100810674:     	ldr	x0, [sp, #0x30]
100810678:     	adrp	x21, 0x102604000 <__MergedGlobals.83+0x480>
10081067c:     	ldr	x8, [x27]
100810680:     	subs	x8, x8, #0x1
100810684:     	str	x8, [x27]
100810688:     	b.ne	0x1008106a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xf18>
10081068c:     	ldr	x8, [x27, #0x8]
100810690:     	ldr	x8, [x8, #0x30]
100810694:     	mov	x0, x27
100810698:     	blr	x8
10081069c:     	ldr	x0, [sp, #0x30]
1008106a0:     	ldr	x27, [sp, #0x38]
1008106a4:     	ldr	x8, [x0]
1008106a8:     	subs	x8, x8, #0x1
1008106ac:     	str	x8, [x0]
1008106b0:     	b.ne	0x10080fa30 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x2a8>
1008106b4:     	ldr	x8, [x0, #0x8]
1008106b8:     	ldr	x8, [x8, #0x30]
1008106bc:     	blr	x8
1008106c0:     	b	0x10080fa30 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x2a8>
1008106c4:     	ldr	q0, [x22, #0x60]
1008106c8:     	str	q0, [sp, #0x40]
1008106cc:     	ldr	x28, [x22, #0x70]
1008106d0:     	stp	xzr, xzr, [x22, #0x60]
1008106d4:     	mov	w26, #0x2c              ; =44
1008106d8:     	b	0x100810280 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xaf8>
1008106dc:     	ldr	x8, [x21, #0x8]
1008106e0:     	ldr	x8, [x8, #0x30]
1008106e4:     	mov	x0, x21
1008106e8:     	blr	x8
1008106ec:     	ldr	x0, [sp, #0x30]
1008106f0:     	str	xzr, [x21, #0x88]
1008106f4:     	ldr	x8, [x23]
1008106f8:     	subs	x8, x8, #0x1
1008106fc:     	str	x8, [x23]
100810700:     	b.ne	0x100810628 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xea0>
100810704:     	ldr	x8, [x23, #0x8]
100810708:     	ldr	x8, [x8, #0x30]
10081070c:     	mov	x0, x23
100810710:     	blr	x8
100810714:     	ldr	x0, [sp, #0x30]
100810718:     	ldr	x8, [x25]
10081071c:     	subs	x8, x8, #0x1
100810720:     	str	x8, [x25]
100810724:     	b.ne	0x100810638 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xeb0>
100810728:     	ldr	x8, [x25, #0x8]
10081072c:     	ldr	x8, [x8, #0x30]
100810730:     	mov	x0, x25
100810734:     	blr	x8
100810738:     	ldr	x0, [sp, #0x30]
10081073c:     	ldr	x8, [x24]
100810740:     	subs	x8, x8, #0x1
100810744:     	str	x8, [x24]
100810748:     	b.ne	0x100810648 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0xec0>
10081074c:     	ldr	x8, [x24, #0x8]
100810750:     	ldr	x8, [x8, #0x30]
100810754:     	mov	x0, x24
100810758:     	blr	x8
10081075c:     	ldr	x0, [sp, #0x30]
100810760:     	ldr	x8, [x20]
100810764:     	subs	x8, x8, #0x1
100810768:     	str	x8, [x20]
10081076c:     	b.ne	0x10080fca8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x520>
100810770:     	ldr	x8, [x20, #0x8]
100810774:     	ldr	x8, [x8, #0x30]
100810778:     	mov	x0, x20
10081077c:     	blr	x8
100810780:     	ldr	x0, [sp, #0x30]
100810784:     	b	0x10080fca8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__4_thread_request+0x520>
100810788:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

000000010081084c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request>:
10081084c:     	sub	sp, sp, #0xc0
100810850:     	stp	x28, x27, [sp, #0x60]
100810854:     	stp	x26, x25, [sp, #0x70]
100810858:     	stp	x24, x23, [sp, #0x80]
10081085c:     	stp	x22, x21, [sp, #0x90]
100810860:     	stp	x20, x19, [sp, #0xa0]
100810864:     	stp	x29, x30, [sp, #0xb0]
100810868:     	add	x29, sp, #0xb0
10081086c:     	mov	x21, x0
100810870:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100810874:     	ldr	x8, [x8, #0x10]
100810878:     	ldr	x8, [x8]
10081087c:     	str	x8, [sp, #0x58]
100810880:     	ldp	x20, x19, [x2]
100810884:     	stp	xzr, xzr, [sp, #0x30]
100810888:     	str	xzr, [sp, #0x40]
10081088c:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
100810890:     	ldr	x22, [x27, #0xfa0]
100810894:     	cbz	x22, 0x1008108d4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x88>
100810898:     	ldr	x8, [x22]
10081089c:     	cmp	x8, #0x2
1008108a0:     	b.lt	0x1008108b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x64>
1008108a4:     	sub	x8, x8, #0x1
1008108a8:     	str	x8, [x22]
1008108ac:     	b	0x1008108d4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x88>
1008108b0:     	ldr	x9, [x22, #0x10]
1008108b4:     	cbz	x9, 0x1008108fc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xb0>
1008108b8:     	subs	x8, x8, #0x1
1008108bc:     	str	x8, [x22]
1008108c0:     	b.ne	0x1008108d4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x88>
1008108c4:     	ldr	x8, [x22, #0x8]
1008108c8:     	ldr	x8, [x8, #0x30]
1008108cc:     	mov	x0, x22
1008108d0:     	blr	x8
1008108d4:     	adrp	x23, 0x102604000 <__MergedGlobals.83+0x480>
1008108d8:     	add	x23, x23, #0xf78
1008108dc:     	ldr	x1, [x23]
1008108e0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1008108e4:     	ldr	x2, [x8, #0xaf0]
1008108e8:     	mov	x0, x21
1008108ec:     	mov	w3, #0x10               ; =16
1008108f0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1008108f4:     	mov	x22, x0
1008108f8:     	str	x0, [x23, #0x28]
1008108fc:     	ldr	x9, [x21, #0x38]
100810900:     	add	x10, x22, #0x58
100810904:     	ldr	x8, [x9, #0x8]
100810908:     	str	x8, [x22, #0x88]
10081090c:     	str	x10, [x9, #0x8]
100810910:     	cbz	x8, 0x10081095c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x110>
100810914:     	ldrb	w9, [x8, #0x45]
100810918:     	cmp	w9, #0x1
10081091c:     	b.eq	0x10081093c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xf0>
100810920:     	ldr	x9, [x8, #0x38]
100810924:     	ldr	x10, [x8, #0x20]
100810928:     	ldrsw	x11, [x10, #0xa8]
10081092c:     	add	x10, x10, x11, lsl #1
100810930:     	add	x10, x10, #0xb8
100810934:     	cmp	x9, x10
100810938:     	b.lo	0x10081095c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x110>
10081093c:     	ldr	x9, [x22, #0x80]
100810940:     	cbz	x9, 0x10081095c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x110>
100810944:     	ldr	x8, [x8, #0x28]
100810948:     	str	x8, [x9, #0x10]
10081094c:     	cbz	x8, 0x10081095c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x110>
100810950:     	ldr	x9, [x8]
100810954:     	add	x9, x9, #0x1
100810958:     	str	x9, [x8]
10081095c:     	str	wzr, [x22, #0x40]
100810960:     	ldr	x8, [x22]
100810964:     	add	x8, x8, #0x1
100810968:     	str	x8, [x22]
10081096c:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100810970:     	add	x28, x28, #0xf78
100810974:     	ldr	x2, [x28, #0x160]
100810978:     	mov	x0, x21
10081097c:     	mov	x1, x19
100810980:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100810984:     	cbz	x0, 0x100810d20 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4d4>
100810988:     	mov	x24, x0
10081098c:     	mov	w8, #0x36               ; =54
100810990:     	str	w8, [x22, #0x28]
100810994:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100810998:     	ldr	x2, [x8, #0x148]
10081099c:     	mov	x0, x21
1008109a0:     	mov	x1, x24
1008109a4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1008109a8:     	mov	x23, x0
1008109ac:     	ldr	x8, [x24]
1008109b0:     	subs	x8, x8, #0x1
1008109b4:     	str	x8, [x24]
1008109b8:     	b.eq	0x1008109c4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x178>
1008109bc:     	cbnz	x23, 0x1008109d8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x18c>
1008109c0:     	b	0x100810d20 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4d4>
1008109c4:     	ldr	x8, [x24, #0x8]
1008109c8:     	ldr	x8, [x8, #0x30]
1008109cc:     	mov	x0, x24
1008109d0:     	blr	x8
1008109d4:     	cbz	x23, 0x100810d20 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4d4>
1008109d8:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008109dc:     	ldr	x25, [x25, #0x3a0]
1008109e0:     	cmp	x23, x25
1008109e4:     	b.eq	0x100810a34 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x1e8>
1008109e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008109ec:     	ldr	x8, [x8, #0x380]
1008109f0:     	cmp	x23, x8
1008109f4:     	b.eq	0x100810a84 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x238>
1008109f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008109fc:     	ldr	x8, [x8, #0x388]
100810a00:     	cmp	x23, x8
100810a04:     	b.eq	0x100810a84 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x238>
100810a08:     	ldr	x8, [x23, #0x8]
100810a0c:     	ldr	x9, [x8, #0x60]
100810a10:     	cbz	x9, 0x100810a3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x1f0>
100810a14:     	ldr	x9, [x9, #0x48]
100810a18:     	cbz	x9, 0x100810a3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x1f0>
100810a1c:     	mov	x0, x23
100810a20:     	blr	x9
100810a24:     	sxtw	x0, w0
100810a28:     	cmp	x0, #0x0
100810a2c:     	b.gt	0x100810ab0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x264>
100810a30:     	b	0x100810a80 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x234>
100810a34:     	mov	x23, x25
100810a38:     	b	0x100810ab0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x264>
100810a3c:     	ldr	x9, [x8, #0x70]
100810a40:     	cbz	x9, 0x100810a60 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x214>
100810a44:     	ldr	x9, [x9]
100810a48:     	cbz	x9, 0x100810a60 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x214>
100810a4c:     	mov	x0, x23
100810a50:     	blr	x9
100810a54:     	cmp	x0, #0x0
100810a58:     	b.gt	0x100810ab0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x264>
100810a5c:     	b	0x100810a80 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x234>
100810a60:     	ldr	x8, [x8, #0x68]
100810a64:     	cbz	x8, 0x100810ab0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x264>
100810a68:     	ldr	x8, [x8]
100810a6c:     	cbz	x8, 0x100810ab0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x264>
100810a70:     	mov	x0, x23
100810a74:     	blr	x8
100810a78:     	cmp	x0, #0x0
100810a7c:     	b.gt	0x100810ab0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x264>
100810a80:     	cbnz	x0, 0x100810bd0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x384>
100810a84:     	ldr	x8, [x23]
100810a88:     	subs	x8, x8, #0x1
100810a8c:     	str	x8, [x23]
100810a90:     	b.ne	0x100810aa4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x258>
100810a94:     	ldr	x8, [x23, #0x8]
100810a98:     	ldr	x8, [x8, #0x30]
100810a9c:     	mov	x0, x23
100810aa0:     	blr	x8
100810aa4:     	mov	x0, x21
100810aa8:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100810aac:     	mov	x23, x0
100810ab0:     	ldr	x2, [x28, #0x160]
100810ab4:     	mov	x0, x21
100810ab8:     	mov	x1, x23
100810abc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100810ac0:     	mov	x24, x0
100810ac4:     	ldr	x8, [x23]
100810ac8:     	subs	x8, x8, #0x1
100810acc:     	str	x8, [x23]
100810ad0:     	b.eq	0x100810adc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x290>
100810ad4:     	cbnz	x24, 0x100810af0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x2a4>
100810ad8:     	b	0x100810d20 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4d4>
100810adc:     	ldr	x8, [x23, #0x8]
100810ae0:     	ldr	x8, [x8, #0x30]
100810ae4:     	mov	x0, x23
100810ae8:     	blr	x8
100810aec:     	cbz	x24, 0x100810d20 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4d4>
100810af0:     	mov	w8, #0x36               ; =54
100810af4:     	str	w8, [x22, #0x28]
100810af8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100810afc:     	ldr	x2, [x8, #0x150]
100810b00:     	mov	x0, x21
100810b04:     	mov	x1, x24
100810b08:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100810b0c:     	mov	x23, x0
100810b10:     	ldr	x8, [x24]
100810b14:     	subs	x8, x8, #0x1
100810b18:     	str	x8, [x24]
100810b1c:     	b.eq	0x100810b28 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x2dc>
100810b20:     	cbnz	x23, 0x100810b3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x2f0>
100810b24:     	b	0x100810d20 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4d4>
100810b28:     	ldr	x8, [x24, #0x8]
100810b2c:     	ldr	x8, [x8, #0x30]
100810b30:     	mov	x0, x24
100810b34:     	blr	x8
100810b38:     	cbz	x23, 0x100810d20 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4d4>
100810b3c:     	cmp	x23, x25
100810b40:     	b.eq	0x100810b88 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x33c>
100810b44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100810b48:     	ldr	x8, [x8, #0x380]
100810b4c:     	cmp	x23, x8
100810b50:     	b.eq	0x100810c0c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x3c0>
100810b54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100810b58:     	ldr	x8, [x8, #0x388]
100810b5c:     	cmp	x23, x8
100810b60:     	b.eq	0x100810c0c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x3c0>
100810b64:     	ldr	x8, [x23, #0x8]
100810b68:     	ldr	x9, [x8, #0x60]
100810b6c:     	cbz	x9, 0x100810b90 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x344>
100810b70:     	ldr	x9, [x9, #0x48]
100810b74:     	cbz	x9, 0x100810b90 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x344>
100810b78:     	mov	x0, x23
100810b7c:     	blr	x9
100810b80:     	sxtw	x0, w0
100810b84:     	b	0x100810bc4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x378>
100810b88:     	mov	x23, x25
100810b8c:     	b	0x100810c3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x3f0>
100810b90:     	ldr	x9, [x8, #0x70]
100810b94:     	cbz	x9, 0x100810bac <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x360>
100810b98:     	ldr	x9, [x9]
100810b9c:     	cbz	x9, 0x100810bac <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x360>
100810ba0:     	mov	x0, x23
100810ba4:     	blr	x9
100810ba8:     	b	0x100810bc4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x378>
100810bac:     	ldr	x8, [x8, #0x68]
100810bb0:     	cbz	x8, 0x100810c3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x3f0>
100810bb4:     	ldr	x8, [x8]
100810bb8:     	cbz	x8, 0x100810c3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x3f0>
100810bbc:     	mov	x0, x23
100810bc0:     	blr	x8
100810bc4:     	cmp	x0, #0x0
100810bc8:     	b.gt	0x100810c3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x3f0>
100810bcc:     	cbz	x0, 0x100810c0c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x3c0>
100810bd0:     	ldr	q0, [x21, #0x60]
100810bd4:     	str	q0, [sp, #0x30]
100810bd8:     	ldr	x8, [x21, #0x70]
100810bdc:     	str	x8, [sp, #0x40]
100810be0:     	stp	xzr, xzr, [x21, #0x68]
100810be4:     	str	xzr, [x21, #0x60]
100810be8:     	ldr	x8, [x23]
100810bec:     	subs	x8, x8, #0x1
100810bf0:     	str	x8, [x23]
100810bf4:     	b.ne	0x100810d38 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4ec>
100810bf8:     	ldr	x8, [x23, #0x8]
100810bfc:     	ldr	x8, [x8, #0x30]
100810c00:     	mov	x0, x23
100810c04:     	blr	x8
100810c08:     	b	0x100810d38 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4ec>
100810c0c:     	ldr	x8, [x23]
100810c10:     	subs	x8, x8, #0x1
100810c14:     	str	x8, [x23]
100810c18:     	b.ne	0x100810c2c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x3e0>
100810c1c:     	ldr	x8, [x23, #0x8]
100810c20:     	ldr	x8, [x8, #0x30]
100810c24:     	mov	x0, x23
100810c28:     	blr	x8
100810c2c:     	ldr	x23, [x28, #0x48]
100810c30:     	ldr	x8, [x23]
100810c34:     	add	x8, x8, #0x1
100810c38:     	str	x8, [x23]
100810c3c:     	mov	x0, x23
100810c40:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100810c44:     	mov	x24, x0
100810c48:     	ldr	x8, [x23]
100810c4c:     	subs	x8, x8, #0x1
100810c50:     	str	x8, [x23]
100810c54:     	b.eq	0x100810c60 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x414>
100810c58:     	cbnz	x24, 0x100810c74 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x428>
100810c5c:     	b	0x100810d20 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4d4>
100810c60:     	ldr	x8, [x23, #0x8]
100810c64:     	ldr	x8, [x8, #0x30]
100810c68:     	mov	x0, x23
100810c6c:     	blr	x8
100810c70:     	cbz	x24, 0x100810d20 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4d4>
100810c74:     	adrp	x23, 0x102605000 <__MergedGlobals.78+0xd8>
100810c78:     	ldr	x2, [x23, #0x18]
100810c7c:     	mov	x0, x21
100810c80:     	mov	x1, x20
100810c84:     	mov	x3, x24
100810c88:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100810c8c:     	ldr	x8, [x24]
100810c90:     	subs	x8, x8, #0x1
100810c94:     	str	x8, [x24]
100810c98:     	b.eq	0x100810d04 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4b8>
100810c9c:     	tbz	w0, #0x0, 0x100810d20 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4d4>
100810ca0:     	ldr	x2, [x23, #0x18]
100810ca4:     	mov	x0, x21
100810ca8:     	mov	x1, x20
100810cac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100810cb0:     	cbz	x0, 0x10081100c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x7c0>
100810cb4:     	cmp	x0, x25
100810cb8:     	b.eq	0x100810fd4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x788>
100810cbc:     	mov	w23, #0x0               ; =0
100810cc0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100810cc4:     	ldr	x8, [x8, #0x380]
100810cc8:     	cmp	x0, x8
100810ccc:     	b.eq	0x100810fe4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x798>
100810cd0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100810cd4:     	ldr	x8, [x8, #0x388]
100810cd8:     	cmp	x0, x8
100810cdc:     	b.eq	0x100810fe4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x798>
100810ce0:     	ldr	x8, [x0, #0x8]
100810ce4:     	ldr	x9, [x8, #0x60]
100810ce8:     	cbz	x9, 0x100810f90 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x744>
100810cec:     	ldr	x9, [x9, #0x48]
100810cf0:     	cbz	x9, 0x100810f90 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x744>
100810cf4:     	mov	x24, x0
100810cf8:     	blr	x9
100810cfc:     	sxtw	x0, w0
100810d00:     	b	0x100810fc4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x778>
100810d04:     	ldr	x8, [x24, #0x8]
100810d08:     	ldr	x8, [x8, #0x30]
100810d0c:     	mov	x26, x0
100810d10:     	mov	x0, x24
100810d14:     	blr	x8
100810d18:     	mov	x0, x26
100810d1c:     	tbnz	w0, #0x0, 0x100810ca0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x454>
100810d20:     	ldr	q0, [x21, #0x60]
100810d24:     	str	q0, [sp, #0x30]
100810d28:     	ldr	x8, [x21, #0x70]
100810d2c:     	str	x8, [sp, #0x40]
100810d30:     	stp	xzr, xzr, [x21, #0x68]
100810d34:     	str	xzr, [x21, #0x60]
100810d38:     	mov	w1, #0x36               ; =54
100810d3c:     	ldr	x23, [sp, #0x40]
100810d40:     	cbz	x23, 0x100810d74 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x528>
100810d44:     	ldr	x8, [x23, #0x18]
100810d48:     	cmp	x8, x22
100810d4c:     	b.eq	0x100810db0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x564>
100810d50:     	mov	x0, x22
100810d54:     	bl	0x102443930 <_MAKE_TRACEBACK>
100810d58:     	str	x23, [x0, #0x10]
100810d5c:     	ldr	x8, [x23]
100810d60:     	add	x8, x8, #0x1
100810d64:     	str	x8, [x23]
100810d68:     	ldr	x8, [sp, #0x40]
100810d6c:     	cbnz	x8, 0x100810d84 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x538>
100810d70:     	b	0x100810dac <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x560>
100810d74:     	mov	x0, x22
100810d78:     	bl	0x102443930 <_MAKE_TRACEBACK>
100810d7c:     	ldr	x8, [sp, #0x40]
100810d80:     	cbz	x8, 0x100810dac <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x560>
100810d84:     	ldr	x9, [x8]
100810d88:     	subs	x9, x9, #0x1
100810d8c:     	str	x9, [x8]
100810d90:     	b.ne	0x100810dac <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x560>
100810d94:     	ldr	x9, [x8, #0x8]
100810d98:     	ldr	x9, [x9, #0x30]
100810d9c:     	mov	x23, x0
100810da0:     	mov	x0, x8
100810da4:     	blr	x9
100810da8:     	mov	x0, x23
100810dac:     	str	x0, [sp, #0x40]
100810db0:     	stp	x20, x19, [sp]
100810db4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100810db8:     	add	x1, x1, #0x9e6
100810dbc:     	mov	x0, x22
100810dc0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100810dc4:     	ldr	x0, [x27, #0xfa0]
100810dc8:     	cmp	x22, x0
100810dcc:     	b.ne	0x100810df0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x5a4>
100810dd0:     	ldr	x8, [x0]
100810dd4:     	subs	x8, x8, #0x1
100810dd8:     	str	x8, [x0]
100810ddc:     	b.ne	0x100810dec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x5a0>
100810de0:     	ldr	x8, [x0, #0x8]
100810de4:     	ldr	x8, [x8, #0x30]
100810de8:     	blr	x8
100810dec:     	str	xzr, [x27, #0xfa0]
100810df0:     	ldr	x8, [x21, #0x38]
100810df4:     	ldr	x9, [x8, #0x8]
100810df8:     	ldp	x22, x9, [x9, #0x28]
100810dfc:     	str	x9, [x8, #0x8]
100810e00:     	mov	w8, #-0x1               ; =-1
100810e04:     	str	w8, [x22, #0x40]
100810e08:     	ldr	x0, [x22, #0x10]
100810e0c:     	cbz	x0, 0x100810e24 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x5d8>
100810e10:     	str	xzr, [x22, #0x10]
100810e14:     	ldr	x8, [x0]
100810e18:     	subs	x8, x8, #0x1
100810e1c:     	str	x8, [x0]
100810e20:     	b.eq	0x100810f1c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x6d0>
100810e24:     	ldr	x8, [x22]
100810e28:     	subs	x8, x8, #0x1
100810e2c:     	str	x8, [x22]
100810e30:     	b.eq	0x100810f38 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x6ec>
100810e34:     	str	xzr, [x22, #0x88]
100810e38:     	ldr	x8, [x20]
100810e3c:     	subs	x8, x8, #0x1
100810e40:     	str	x8, [x20]
100810e44:     	b.eq	0x100810f5c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x710>
100810e48:     	ldr	x8, [x19]
100810e4c:     	subs	x8, x8, #0x1
100810e50:     	str	x8, [x19]
100810e54:     	b.eq	0x100810f7c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x730>
100810e58:     	ldr	x8, [sp, #0x40]
100810e5c:     	ldp	x0, x20, [x21, #0x60]
100810e60:     	ldr	x19, [x21, #0x70]
100810e64:     	ldr	q0, [sp, #0x30]
100810e68:     	str	q0, [x21, #0x60]
100810e6c:     	str	x8, [x21, #0x70]
100810e70:     	cbz	x0, 0x100810e90 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x644>
100810e74:     	ldr	x8, [x0]
100810e78:     	subs	x8, x8, #0x1
100810e7c:     	str	x8, [x0]
100810e80:     	b.ne	0x100810e90 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x644>
100810e84:     	ldr	x8, [x0, #0x8]
100810e88:     	ldr	x8, [x8, #0x30]
100810e8c:     	blr	x8
100810e90:     	cbz	x20, 0x100810eb4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x668>
100810e94:     	ldr	x8, [x20]
100810e98:     	subs	x8, x8, #0x1
100810e9c:     	str	x8, [x20]
100810ea0:     	b.ne	0x100810eb4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x668>
100810ea4:     	ldr	x8, [x20, #0x8]
100810ea8:     	ldr	x8, [x8, #0x30]
100810eac:     	mov	x0, x20
100810eb0:     	blr	x8
100810eb4:     	mov	x0, #0x0                ; =0
100810eb8:     	cbz	x19, 0x100810ee4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x698>
100810ebc:     	ldr	x8, [x19]
100810ec0:     	subs	x8, x8, #0x1
100810ec4:     	str	x8, [x19]
100810ec8:     	b.ne	0x100810ee4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x698>
100810ecc:     	ldr	x8, [x19, #0x8]
100810ed0:     	ldr	x8, [x8, #0x30]
100810ed4:     	mov	x20, x0
100810ed8:     	mov	x0, x19
100810edc:     	blr	x8
100810ee0:     	mov	x0, x20
100810ee4:     	ldr	x8, [sp, #0x58]
100810ee8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100810eec:     	ldr	x9, [x9, #0x10]
100810ef0:     	ldr	x9, [x9]
100810ef4:     	cmp	x9, x8
100810ef8:     	b.ne	0x100811704 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xeb8>
100810efc:     	ldp	x29, x30, [sp, #0xb0]
100810f00:     	ldp	x20, x19, [sp, #0xa0]
100810f04:     	ldp	x22, x21, [sp, #0x90]
100810f08:     	ldp	x24, x23, [sp, #0x80]
100810f0c:     	ldp	x26, x25, [sp, #0x70]
100810f10:     	ldp	x28, x27, [sp, #0x60]
100810f14:     	add	sp, sp, #0xc0
100810f18:     	ret
100810f1c:     	ldr	x8, [x0, #0x8]
100810f20:     	ldr	x8, [x8, #0x30]
100810f24:     	blr	x8
100810f28:     	ldr	x8, [x22]
100810f2c:     	subs	x8, x8, #0x1
100810f30:     	str	x8, [x22]
100810f34:     	b.ne	0x100810e34 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x5e8>
100810f38:     	ldr	x8, [x22, #0x8]
100810f3c:     	ldr	x8, [x8, #0x30]
100810f40:     	mov	x0, x22
100810f44:     	blr	x8
100810f48:     	str	xzr, [x22, #0x88]
100810f4c:     	ldr	x8, [x20]
100810f50:     	subs	x8, x8, #0x1
100810f54:     	str	x8, [x20]
100810f58:     	b.ne	0x100810e48 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x5fc>
100810f5c:     	ldr	x8, [x20, #0x8]
100810f60:     	ldr	x8, [x8, #0x30]
100810f64:     	mov	x0, x20
100810f68:     	blr	x8
100810f6c:     	ldr	x8, [x19]
100810f70:     	subs	x8, x8, #0x1
100810f74:     	str	x8, [x19]
100810f78:     	b.ne	0x100810e58 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x60c>
100810f7c:     	ldr	x8, [x19, #0x8]
100810f80:     	ldr	x8, [x8, #0x30]
100810f84:     	mov	x0, x19
100810f88:     	blr	x8
100810f8c:     	b	0x100810e58 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x60c>
100810f90:     	ldr	x9, [x8, #0x70]
100810f94:     	cbz	x9, 0x100810fac <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x760>
100810f98:     	ldr	x9, [x9]
100810f9c:     	cbz	x9, 0x100810fac <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x760>
100810fa0:     	mov	x24, x0
100810fa4:     	blr	x9
100810fa8:     	b	0x100810fc4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x778>
100810fac:     	ldr	x8, [x8, #0x68]
100810fb0:     	cbz	x8, 0x100810fd4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x788>
100810fb4:     	ldr	x8, [x8]
100810fb8:     	cbz	x8, 0x100810fd4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x788>
100810fbc:     	mov	x24, x0
100810fc0:     	blr	x8
100810fc4:     	cmp	x0, #0x0
100810fc8:     	b.le	0x100810fdc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x790>
100810fcc:     	mov	w23, #0x1               ; =1
100810fd0:     	b	0x100810fe0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x794>
100810fd4:     	mov	w23, #0x1               ; =1
100810fd8:     	b	0x100810fe4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x798>
100810fdc:     	csetm	w23, ne
100810fe0:     	mov	x0, x24
100810fe4:     	ldr	x8, [x0]
100810fe8:     	subs	x8, x8, #0x1
100810fec:     	str	x8, [x0]
100810ff0:     	b.ne	0x100811000 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x7b4>
100810ff4:     	ldr	x8, [x0, #0x8]
100810ff8:     	ldr	x8, [x8, #0x30]
100810ffc:     	blr	x8
100811000:     	cbz	w23, 0x10081102c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x7e0>
100811004:     	cmn	w23, #0x1
100811008:     	b.ne	0x100811068 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x81c>
10081100c:     	ldr	q0, [x21, #0x60]
100811010:     	str	q0, [sp, #0x30]
100811014:     	ldr	x8, [x21, #0x70]
100811018:     	str	x8, [sp, #0x40]
10081101c:     	stp	xzr, xzr, [x21, #0x68]
100811020:     	str	xzr, [x21, #0x60]
100811024:     	mov	w1, #0x37               ; =55
100811028:     	b	0x100810d3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4f0>
10081102c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100811030:     	ldr	x2, [x8, #0x158]
100811034:     	mov	w8, #0x38               ; =56
100811038:     	str	w8, [x22, #0x28]
10081103c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100811040:     	ldr	x8, [x8, #0x1e8]
100811044:     	ldr	x1, [x8]
100811048:     	mov	x0, x21
10081104c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100811050:     	str	x0, [sp, #0x30]
100811054:     	add	x1, sp, #0x30
100811058:     	mov	x0, x21
10081105c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100811060:     	mov	w1, #0x38               ; =56
100811064:     	b	0x100810d3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4f0>
100811068:     	adrp	x26, 0x102605000 <__MergedGlobals.78+0xd8>
10081106c:     	add	x26, x26, #0x18
100811070:     	ldr	x23, [x26, #0xc0]
100811074:     	ldr	x24, [x26, #0x148]
100811078:     	mov	w0, #0x3                ; =3
10081107c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100811080:     	mov	x25, x0
100811084:     	mov	x1, x23
100811088:     	mov	x2, x24
10081108c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100811090:     	ldr	x1, [x26, #0xd0]
100811094:     	ldr	x2, [x26, #0x150]
100811098:     	str	x25, [sp, #0x28]
10081109c:     	mov	x0, x25
1008110a0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1008110a4:     	ldr	x25, [x26, #0x70]
1008110a8:     	ldr	x23, [x26, #0x158]
1008110ac:     	ldr	x2, [x26]
1008110b0:     	mov	x0, x21
1008110b4:     	mov	x1, x20
1008110b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008110bc:     	cbz	x0, 0x10081120c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x9c0>
1008110c0:     	mov	x24, x0
1008110c4:     	str	x25, [sp, #0x18]
1008110c8:     	mov	w0, #0x1                ; =1
1008110cc:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1008110d0:     	mov	x26, x0
1008110d4:     	mov	x1, x23
1008110d8:     	mov	x2, x24
1008110dc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1008110e0:     	ldr	x8, [x24]
1008110e4:     	subs	x8, x8, #0x1
1008110e8:     	str	x8, [x24]
1008110ec:     	b.ne	0x100811100 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x8b4>
1008110f0:     	ldr	x8, [x24, #0x8]
1008110f4:     	ldr	x8, [x8, #0x30]
1008110f8:     	mov	x0, x24
1008110fc:     	blr	x8
100811100:     	mov	x0, x21
100811104:     	mov	w1, #0x4                ; =4
100811108:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10081110c:     	mov	x24, x0
100811110:     	str	x26, [x0, #0x18]
100811114:     	adrp	x26, 0x102605000 <__MergedGlobals.78+0xd8>
100811118:     	add	x26, x26, #0x0
10081111c:     	ldr	x25, [x28, #0x298]
100811120:     	ldp	x8, x28, [x26, #0x178]
100811124:     	str	x8, [sp, #0x20]
100811128:     	mov	w0, #0x2                ; =2
10081112c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100811130:     	mov	x23, x0
100811134:     	mov	x1, x25
100811138:     	mov	x2, x28
10081113c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100811140:     	ldr	x25, [x26, #0x180]
100811144:     	ldr	x2, [x26]
100811148:     	mov	x0, x21
10081114c:     	mov	x1, x20
100811150:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100811154:     	cbz	x0, 0x100811240 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x9f4>
100811158:     	mov	x28, x0
10081115c:     	mov	x0, x23
100811160:     	mov	x1, x25
100811164:     	mov	x2, x28
100811168:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10081116c:     	ldr	x8, [x28]
100811170:     	subs	x8, x8, #0x1
100811174:     	str	x8, [x28]
100811178:     	b.ne	0x10081118c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x940>
10081117c:     	ldr	x8, [x28, #0x8]
100811180:     	ldr	x8, [x8, #0x30]
100811184:     	mov	x0, x28
100811188:     	blr	x8
10081118c:     	mov	x0, x21
100811190:     	mov	w1, #0x1                ; =1
100811194:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100811198:     	mov	x25, x0
10081119c:     	str	x23, [x0, #0x18]
1008111a0:     	mov	x0, x21
1008111a4:     	mov	w1, #0x2                ; =2
1008111a8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1008111ac:     	mov	x23, x0
1008111b0:     	str	x25, [x0, #0x18]
1008111b4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008111b8:     	ldr	x2, [x8, #0x38]
1008111bc:     	mov	x0, x21
1008111c0:     	mov	x1, x20
1008111c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008111c8:     	cbnz	x0, 0x1008112e8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xa9c>
1008111cc:     	ldr	q0, [x21, #0x60]
1008111d0:     	str	q0, [sp, #0x30]
1008111d4:     	ldr	x8, [x21, #0x70]
1008111d8:     	str	x8, [sp, #0x40]
1008111dc:     	stp	xzr, xzr, [x21, #0x68]
1008111e0:     	str	xzr, [x21, #0x60]
1008111e4:     	ldr	x8, [x23]
1008111e8:     	subs	x8, x8, #0x1
1008111ec:     	str	x8, [x23]
1008111f0:     	b.ne	0x100811204 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x9b8>
1008111f4:     	ldr	x8, [x23, #0x8]
1008111f8:     	ldr	x8, [x8, #0x30]
1008111fc:     	mov	x0, x23
100811200:     	blr	x8
100811204:     	mov	w1, #0x3c               ; =60
100811208:     	b	0x10081127c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xa30>
10081120c:     	ldr	q0, [x21, #0x60]
100811210:     	str	q0, [sp, #0x30]
100811214:     	ldr	x8, [x21, #0x70]
100811218:     	str	x8, [sp, #0x40]
10081121c:     	stp	xzr, xzr, [x21, #0x68]
100811220:     	str	xzr, [x21, #0x60]
100811224:     	mov	w1, #0x3a               ; =58
100811228:     	ldr	x0, [sp, #0x28]
10081122c:     	ldr	x8, [x0]
100811230:     	subs	x8, x8, #0x1
100811234:     	str	x8, [x0]
100811238:     	b.ne	0x100810d3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4f0>
10081123c:     	b	0x1008112a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xa54>
100811240:     	ldr	q0, [x21, #0x60]
100811244:     	str	q0, [sp, #0x30]
100811248:     	ldr	x8, [x21, #0x70]
10081124c:     	str	x8, [sp, #0x40]
100811250:     	stp	xzr, xzr, [x21, #0x68]
100811254:     	str	xzr, [x21, #0x60]
100811258:     	ldr	x8, [x23]
10081125c:     	subs	x8, x8, #0x1
100811260:     	str	x8, [x23]
100811264:     	b.ne	0x100811278 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xa2c>
100811268:     	ldr	x8, [x23, #0x8]
10081126c:     	ldr	x8, [x8, #0x30]
100811270:     	mov	x0, x23
100811274:     	blr	x8
100811278:     	mov	w1, #0x3b               ; =59
10081127c:     	ldr	x8, [x24]
100811280:     	subs	x8, x8, #0x1
100811284:     	str	x8, [x24]
100811288:     	ldr	x0, [sp, #0x28]
10081128c:     	b.eq	0x1008112b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xa6c>
100811290:     	ldr	x8, [x0]
100811294:     	subs	x8, x8, #0x1
100811298:     	str	x8, [x0]
10081129c:     	b.ne	0x100810d3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4f0>
1008112a0:     	ldr	x8, [x0, #0x8]
1008112a4:     	ldr	x8, [x8, #0x30]
1008112a8:     	mov	x23, x1
1008112ac:     	blr	x8
1008112b0:     	mov	x1, x23
1008112b4:     	b	0x100810d3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4f0>
1008112b8:     	ldr	x8, [x24, #0x8]
1008112bc:     	ldr	x8, [x8, #0x30]
1008112c0:     	mov	x0, x24
1008112c4:     	mov	x23, x1
1008112c8:     	blr	x8
1008112cc:     	mov	x1, x23
1008112d0:     	ldr	x0, [sp, #0x28]
1008112d4:     	ldr	x8, [x0]
1008112d8:     	subs	x8, x8, #0x1
1008112dc:     	str	x8, [x0]
1008112e0:     	b.ne	0x100810d3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4f0>
1008112e4:     	b	0x1008112a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xa54>
1008112e8:     	mov	x28, x0
1008112ec:     	bl	0x10249f6fc <_MAKE_ITERATOR>
1008112f0:     	mov	x26, x0
1008112f4:     	ldr	x8, [x28]
1008112f8:     	subs	x8, x8, #0x1
1008112fc:     	str	x8, [x28]
100811300:     	b.ne	0x100811314 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xac8>
100811304:     	ldr	x8, [x28, #0x8]
100811308:     	ldr	x8, [x8, #0x30]
10081130c:     	mov	x0, x28
100811310:     	blr	x8
100811314:     	cbz	x26, 0x1008111cc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x980>
100811318:     	mov	x0, x26
10081131c:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100811320:     	str	x0, [sp, #0x50]
100811324:     	add	x0, sp, #0x50
100811328:     	bl	0x100811708 <_MAKE_GENERATOR_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request$$$genexpr__1_genexpr>
10081132c:     	mov	x25, x0
100811330:     	ldr	x8, [x26]
100811334:     	subs	x8, x8, #0x1
100811338:     	str	x8, [x26]
10081133c:     	b.ne	0x100811350 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xb04>
100811340:     	ldr	x8, [x26, #0x8]
100811344:     	ldr	x8, [x8, #0x30]
100811348:     	mov	x0, x26
10081134c:     	blr	x8
100811350:     	str	x25, [x23, #0x20]
100811354:     	str	x23, [sp, #0x50]
100811358:     	add	x1, sp, #0x50
10081135c:     	mov	x0, x21
100811360:     	bl	0x102489774 <_impl___main__$$$helper_function__unpack_list>
100811364:     	cbz	x0, 0x100811450 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xc04>
100811368:     	mov	x23, x0
10081136c:     	mov	w0, #0x1                ; =1
100811370:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100811374:     	mov	x28, x0
100811378:     	ldr	x1, [sp, #0x20]
10081137c:     	mov	x2, x23
100811380:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100811384:     	ldr	x8, [x23]
100811388:     	subs	x8, x8, #0x1
10081138c:     	str	x8, [x23]
100811390:     	b.ne	0x1008113a4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xb58>
100811394:     	ldr	x8, [x23, #0x8]
100811398:     	ldr	x8, [x8, #0x30]
10081139c:     	mov	x0, x23
1008113a0:     	blr	x8
1008113a4:     	str	x28, [x24, #0x20]
1008113a8:     	adrp	x25, 0x102604000 <__MergedGlobals.83+0x480>
1008113ac:     	ldr	x2, [x25, #0xff8]
1008113b0:     	mov	x0, x21
1008113b4:     	mov	x1, x20
1008113b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008113bc:     	cbz	x0, 0x10081146c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xc20>
1008113c0:     	mov	x26, x0
1008113c4:     	bl	0x10081078c <_CHECK_IF_TRUE>
1008113c8:     	cmn	w0, #0x1
1008113cc:     	b.eq	0x10081148c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xc40>
1008113d0:     	mov	x23, x0
1008113d4:     	ldr	x8, [x26]
1008113d8:     	subs	x8, x8, #0x1
1008113dc:     	str	x8, [x26]
1008113e0:     	b.ne	0x1008113f4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xba8>
1008113e4:     	ldr	x8, [x26, #0x8]
1008113e8:     	ldr	x8, [x8, #0x30]
1008113ec:     	mov	x0, x26
1008113f0:     	blr	x8
1008113f4:     	cbz	w23, 0x1008114bc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xc70>
1008113f8:     	ldr	x28, [x25, #0xff8]
1008113fc:     	mov	x0, x21
100811400:     	mov	x1, x20
100811404:     	mov	x2, x28
100811408:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10081140c:     	cbz	x0, 0x10081146c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xc20>
100811410:     	mov	x23, x0
100811414:     	mov	w0, #0x1                ; =1
100811418:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10081141c:     	mov	x26, x0
100811420:     	mov	x1, x28
100811424:     	mov	x2, x23
100811428:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10081142c:     	ldr	x8, [x23]
100811430:     	subs	x8, x8, #0x1
100811434:     	str	x8, [x23]
100811438:     	b.ne	0x1008114c8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xc7c>
10081143c:     	ldr	x8, [x23, #0x8]
100811440:     	ldr	x8, [x8, #0x30]
100811444:     	mov	x0, x23
100811448:     	blr	x8
10081144c:     	b	0x1008114c8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xc7c>
100811450:     	ldr	q0, [x21, #0x60]
100811454:     	str	q0, [sp, #0x30]
100811458:     	ldr	x8, [x21, #0x70]
10081145c:     	str	x8, [sp, #0x40]
100811460:     	stp	xzr, xzr, [x21, #0x68]
100811464:     	str	xzr, [x21, #0x60]
100811468:     	b	0x100811278 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xa2c>
10081146c:     	ldr	q0, [x21, #0x60]
100811470:     	str	q0, [sp, #0x30]
100811474:     	ldr	x8, [x21, #0x70]
100811478:     	str	x8, [sp, #0x40]
10081147c:     	stp	xzr, xzr, [x21, #0x68]
100811480:     	str	xzr, [x21, #0x60]
100811484:     	mov	w1, #0x3d               ; =61
100811488:     	b	0x10081127c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xa30>
10081148c:     	ldr	q0, [x21, #0x60]
100811490:     	str	q0, [sp, #0x30]
100811494:     	ldr	x8, [x21, #0x70]
100811498:     	str	x8, [sp, #0x40]
10081149c:     	stp	xzr, xzr, [x21, #0x68]
1008114a0:     	str	xzr, [x21, #0x60]
1008114a4:     	ldr	x8, [x26]
1008114a8:     	subs	x8, x8, #0x1
1008114ac:     	str	x8, [x26]
1008114b0:     	b.eq	0x100811598 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xd4c>
1008114b4:     	mov	w1, #0x3d               ; =61
1008114b8:     	b	0x10081127c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xa30>
1008114bc:     	mov	x0, x21
1008114c0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1008114c4:     	mov	x26, x0
1008114c8:     	str	x26, [x24, #0x28]
1008114cc:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008114d0:     	ldr	x2, [x8, #0x10]
1008114d4:     	mov	x0, x21
1008114d8:     	mov	x1, x20
1008114dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008114e0:     	cbz	x0, 0x100811578 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xd2c>
1008114e4:     	mov	x26, x0
1008114e8:     	ldr	x8, [x0]
1008114ec:     	subs	x8, x8, #0x1
1008114f0:     	str	x8, [x0]
1008114f4:     	b.ne	0x100811508 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xcbc>
1008114f8:     	ldr	x8, [x26, #0x8]
1008114fc:     	ldr	x8, [x8, #0x30]
100811500:     	mov	x0, x26
100811504:     	blr	x8
100811508:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10081150c:     	ldr	x8, [x8, #0x388]
100811510:     	cmp	x26, x8
100811514:     	b.eq	0x1008115b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xd64>
100811518:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10081151c:     	add	x8, x8, #0x10
100811520:     	ldr	x28, [x8, #0x178]
100811524:     	ldr	x2, [x8]
100811528:     	mov	x0, x21
10081152c:     	mov	x1, x20
100811530:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100811534:     	cbz	x0, 0x100811578 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xd2c>
100811538:     	mov	x23, x0
10081153c:     	mov	w0, #0x1                ; =1
100811540:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100811544:     	mov	x26, x0
100811548:     	mov	x1, x28
10081154c:     	mov	x2, x23
100811550:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100811554:     	ldr	x8, [x23]
100811558:     	subs	x8, x8, #0x1
10081155c:     	str	x8, [x23]
100811560:     	b.ne	0x1008115bc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xd70>
100811564:     	ldr	x8, [x23, #0x8]
100811568:     	ldr	x8, [x8, #0x30]
10081156c:     	mov	x0, x23
100811570:     	blr	x8
100811574:     	b	0x1008115bc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xd70>
100811578:     	ldr	q0, [x21, #0x60]
10081157c:     	str	q0, [sp, #0x30]
100811580:     	ldr	x8, [x21, #0x70]
100811584:     	str	x8, [sp, #0x40]
100811588:     	stp	xzr, xzr, [x21, #0x68]
10081158c:     	str	xzr, [x21, #0x60]
100811590:     	mov	w1, #0x3e               ; =62
100811594:     	b	0x10081127c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xa30>
100811598:     	ldr	x8, [x26, #0x8]
10081159c:     	ldr	x8, [x8, #0x30]
1008115a0:     	mov	x0, x26
1008115a4:     	blr	x8
1008115a8:     	mov	w1, #0x3d               ; =61
1008115ac:     	b	0x10081127c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xa30>
1008115b0:     	mov	x0, x21
1008115b4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1008115b8:     	mov	x26, x0
1008115bc:     	str	x26, [x24, #0x30]
1008115c0:     	str	x24, [sp, #0x50]
1008115c4:     	add	x1, sp, #0x50
1008115c8:     	mov	x0, x21
1008115cc:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
1008115d0:     	cbz	x0, 0x100811684 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xe38>
1008115d4:     	mov	x24, x0
1008115d8:     	ldr	x0, [sp, #0x28]
1008115dc:     	ldr	x1, [sp, #0x18]
1008115e0:     	mov	x2, x24
1008115e4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1008115e8:     	ldr	x8, [x24]
1008115ec:     	subs	x8, x8, #0x1
1008115f0:     	str	x8, [x24]
1008115f4:     	b.ne	0x100811608 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xdbc>
1008115f8:     	ldr	x8, [x24, #0x8]
1008115fc:     	ldr	x8, [x8, #0x30]
100811600:     	mov	x0, x24
100811604:     	blr	x8
100811608:     	ldr	x8, [x21, #0x38]
10081160c:     	ldr	x9, [x8, #0x8]
100811610:     	ldp	x21, x9, [x9, #0x28]
100811614:     	str	x9, [x8, #0x8]
100811618:     	mov	w8, #-0x1               ; =-1
10081161c:     	str	w8, [x21, #0x40]
100811620:     	ldr	x0, [x21, #0x10]
100811624:     	cbz	x0, 0x100811648 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xdfc>
100811628:     	str	xzr, [x21, #0x10]
10081162c:     	ldr	x8, [x0]
100811630:     	subs	x8, x8, #0x1
100811634:     	str	x8, [x0]
100811638:     	b.ne	0x100811648 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xdfc>
10081163c:     	ldr	x8, [x0, #0x8]
100811640:     	ldr	x8, [x8, #0x30]
100811644:     	blr	x8
100811648:     	ldr	x8, [x21]
10081164c:     	subs	x8, x8, #0x1
100811650:     	str	x8, [x21]
100811654:     	b.eq	0x1008116b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xe6c>
100811658:     	str	xzr, [x21, #0x88]
10081165c:     	ldr	x8, [x20]
100811660:     	subs	x8, x8, #0x1
100811664:     	str	x8, [x20]
100811668:     	b.eq	0x1008116dc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xe90>
10081166c:     	ldr	x8, [x19]
100811670:     	subs	x8, x8, #0x1
100811674:     	str	x8, [x19]
100811678:     	ldr	x0, [sp, #0x28]
10081167c:     	b.ne	0x100810ee4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x698>
100811680:     	b	0x100810ecc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x680>
100811684:     	ldr	q0, [x21, #0x60]
100811688:     	str	q0, [sp, #0x30]
10081168c:     	ldr	x8, [x21, #0x70]
100811690:     	str	x8, [sp, #0x40]
100811694:     	stp	xzr, xzr, [x21, #0x68]
100811698:     	str	xzr, [x21, #0x60]
10081169c:     	mov	w1, #0x39               ; =57
1008116a0:     	ldr	x0, [sp, #0x28]
1008116a4:     	ldr	x8, [x0]
1008116a8:     	subs	x8, x8, #0x1
1008116ac:     	str	x8, [x0]
1008116b0:     	b.ne	0x100810d3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x4f0>
1008116b4:     	b	0x1008112a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xa54>
1008116b8:     	ldr	x8, [x21, #0x8]
1008116bc:     	ldr	x8, [x8, #0x30]
1008116c0:     	mov	x0, x21
1008116c4:     	blr	x8
1008116c8:     	str	xzr, [x21, #0x88]
1008116cc:     	ldr	x8, [x20]
1008116d0:     	subs	x8, x8, #0x1
1008116d4:     	str	x8, [x20]
1008116d8:     	b.ne	0x10081166c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0xe20>
1008116dc:     	ldr	x8, [x20, #0x8]
1008116e0:     	ldr	x8, [x8, #0x30]
1008116e4:     	mov	x0, x20
1008116e8:     	blr	x8
1008116ec:     	ldr	x8, [x19]
1008116f0:     	subs	x8, x8, #0x1
1008116f4:     	str	x8, [x19]
1008116f8:     	ldr	x0, [sp, #0x28]
1008116fc:     	b.ne	0x100810ee4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x698>
100811700:     	b	0x100810ecc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__5_turn_request+0x680>
100811704:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100811ecc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume>:
100811ecc:     	sub	sp, sp, #0x160
100811ed0:     	stp	x28, x27, [sp, #0x100]
100811ed4:     	stp	x26, x25, [sp, #0x110]
100811ed8:     	stp	x24, x23, [sp, #0x120]
100811edc:     	stp	x22, x21, [sp, #0x130]
100811ee0:     	stp	x20, x19, [sp, #0x140]
100811ee4:     	stp	x29, x30, [sp, #0x150]
100811ee8:     	add	x29, sp, #0x150
100811eec:     	mov	x21, x0
100811ef0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100811ef4:     	ldr	x8, [x8, #0x10]
100811ef8:     	ldr	x8, [x8]
100811efc:     	stur	x8, [x29, #-0x60]
100811f00:     	ldp	x25, x19, [x2]
100811f04:     	stp	xzr, xzr, [x29, #-0xa0]
100811f08:     	stur	xzr, [x29, #-0x90]
100811f0c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100811f10:     	ldr	x23, [x8, #0xfb0]
100811f14:     	cbz	x23, 0x100811f54 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x88>
100811f18:     	ldr	x8, [x23]
100811f1c:     	cmp	x8, #0x2
100811f20:     	b.lt	0x100811f30 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x64>
100811f24:     	sub	x8, x8, #0x1
100811f28:     	str	x8, [x23]
100811f2c:     	b	0x100811f54 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x88>
100811f30:     	ldr	x9, [x23, #0x10]
100811f34:     	cbz	x9, 0x100811f7c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xb0>
100811f38:     	subs	x8, x8, #0x1
100811f3c:     	str	x8, [x23]
100811f40:     	b.ne	0x100811f54 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x88>
100811f44:     	ldr	x8, [x23, #0x8]
100811f48:     	ldr	x8, [x8, #0x30]
100811f4c:     	mov	x0, x23
100811f50:     	blr	x8
100811f54:     	adrp	x20, 0x102604000 <__MergedGlobals.83+0x480>
100811f58:     	add	x20, x20, #0xf58
100811f5c:     	ldr	x1, [x20]
100811f60:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100811f64:     	ldr	x2, [x8, #0xaf0]
100811f68:     	mov	x0, x21
100811f6c:     	mov	w3, #0x50               ; =80
100811f70:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100811f74:     	mov	x23, x0
100811f78:     	str	x0, [x20, #0x58]
100811f7c:     	ldr	x9, [x21, #0x38]
100811f80:     	add	x10, x23, #0x58
100811f84:     	ldr	x8, [x9, #0x8]
100811f88:     	str	x8, [x23, #0x88]
100811f8c:     	str	x10, [x9, #0x8]
100811f90:     	cbz	x8, 0x100811fdc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x110>
100811f94:     	ldrb	w9, [x8, #0x45]
100811f98:     	cmp	w9, #0x1
100811f9c:     	b.eq	0x100811fbc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xf0>
100811fa0:     	ldr	x9, [x8, #0x38]
100811fa4:     	ldr	x10, [x8, #0x20]
100811fa8:     	ldrsw	x11, [x10, #0xa8]
100811fac:     	add	x10, x10, x11, lsl #1
100811fb0:     	add	x10, x10, #0xb8
100811fb4:     	cmp	x9, x10
100811fb8:     	b.lo	0x100811fdc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x110>
100811fbc:     	ldr	x9, [x23, #0x80]
100811fc0:     	cbz	x9, 0x100811fdc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x110>
100811fc4:     	ldr	x8, [x8, #0x28]
100811fc8:     	str	x8, [x9, #0x10]
100811fcc:     	cbz	x8, 0x100811fdc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x110>
100811fd0:     	ldr	x9, [x8]
100811fd4:     	add	x9, x9, #0x1
100811fd8:     	str	x9, [x8]
100811fdc:     	str	wzr, [x23, #0x40]
100811fe0:     	ldr	x8, [x23]
100811fe4:     	add	x8, x8, #0x1
100811fe8:     	str	x8, [x23]
100811fec:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100811ff0:     	add	x28, x28, #0xf78
100811ff4:     	ldr	x2, [x28, #0x160]
100811ff8:     	mov	x0, x21
100811ffc:     	mov	x1, x19
100812000:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100812004:     	mov	x20, x0
100812008:     	stp	x25, x23, [sp, #0x70]
10081200c:     	str	x21, [sp, #0x80]
100812010:     	cbz	x0, 0x1008120a4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1d8>
100812014:     	mov	w8, #0x43               ; =67
100812018:     	str	w8, [x23, #0x28]
10081201c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100812020:     	ldr	x2, [x8, #0x1a8]
100812024:     	mov	x0, x21
100812028:     	mov	x1, x20
10081202c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100812030:     	mov	x22, x0
100812034:     	ldr	x8, [x20]
100812038:     	subs	x8, x8, #0x1
10081203c:     	str	x8, [x20]
100812040:     	b.eq	0x1008120c0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1f4>
100812044:     	cbz	x22, 0x1008120d4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x208>
100812048:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10081204c:     	ldr	x27, [x27, #0x3a0]
100812050:     	cmp	x22, x27
100812054:     	b.eq	0x100812110 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x244>
100812058:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10081205c:     	ldr	x8, [x8, #0x380]
100812060:     	cmp	x22, x8
100812064:     	b.eq	0x1008121c0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2f4>
100812068:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10081206c:     	ldr	x8, [x8, #0x388]
100812070:     	cmp	x22, x8
100812074:     	b.eq	0x1008121c0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2f4>
100812078:     	ldr	x8, [x22, #0x8]
10081207c:     	ldr	x9, [x8, #0x60]
100812080:     	cbz	x9, 0x100812118 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x24c>
100812084:     	ldr	x9, [x9, #0x48]
100812088:     	cbz	x9, 0x100812118 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x24c>
10081208c:     	mov	x0, x22
100812090:     	blr	x9
100812094:     	sxtw	x0, w0
100812098:     	cmp	x0, #0x0
10081209c:     	b.gt	0x1008121ec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x320>
1008120a0:     	b	0x10081215c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x290>
1008120a4:     	str	xzr, [sp, #0x88]
1008120a8:     	mov	x24, #0x0               ; =0
1008120ac:     	mov	x10, #0x0               ; =0
1008120b0:     	mov	x22, #0x0               ; =0
1008120b4:     	mov	x9, #0x0                ; =0
1008120b8:     	mov	x13, #0x0               ; =0
1008120bc:     	b	0x1008120f0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x224>
1008120c0:     	ldr	x8, [x20, #0x8]
1008120c4:     	ldr	x8, [x8, #0x30]
1008120c8:     	mov	x0, x20
1008120cc:     	blr	x8
1008120d0:     	cbnz	x22, 0x100812048 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x17c>
1008120d4:     	str	xzr, [sp, #0x88]
1008120d8:     	mov	x24, #0x0               ; =0
1008120dc:     	mov	x20, #0x0               ; =0
1008120e0:     	mov	x10, #0x0               ; =0
1008120e4:     	mov	x9, #0x0                ; =0
1008120e8:     	mov	x13, #0x0               ; =0
1008120ec:     	mov	x0, #0x0                ; =0
1008120f0:     	ldr	q0, [x21, #0x60]
1008120f4:     	stur	q0, [x29, #-0xa0]
1008120f8:     	ldr	x8, [x21, #0x70]
1008120fc:     	stur	x8, [x29, #-0x90]
100812100:     	stp	xzr, xzr, [x21, #0x68]
100812104:     	str	xzr, [x21, #0x60]
100812108:     	mov	w25, #0x43              ; =67
10081210c:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>
100812110:     	mov	x22, x27
100812114:     	b	0x1008121ec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x320>
100812118:     	ldr	x9, [x8, #0x70]
10081211c:     	cbz	x9, 0x10081213c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x270>
100812120:     	ldr	x9, [x9]
100812124:     	cbz	x9, 0x10081213c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x270>
100812128:     	mov	x0, x22
10081212c:     	blr	x9
100812130:     	cmp	x0, #0x0
100812134:     	b.gt	0x1008121ec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x320>
100812138:     	b	0x10081215c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x290>
10081213c:     	ldr	x8, [x8, #0x68]
100812140:     	cbz	x8, 0x1008121ec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x320>
100812144:     	ldr	x8, [x8]
100812148:     	cbz	x8, 0x1008121ec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x320>
10081214c:     	mov	x0, x22
100812150:     	blr	x8
100812154:     	cmp	x0, #0x0
100812158:     	b.gt	0x1008121ec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x320>
10081215c:     	cbz	x0, 0x1008121c0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2f4>
100812160:     	ldr	q0, [x21, #0x60]
100812164:     	stur	q0, [x29, #-0xa0]
100812168:     	ldr	x8, [x21, #0x70]
10081216c:     	stur	x8, [x29, #-0x90]
100812170:     	stp	xzr, xzr, [x21, #0x68]
100812174:     	str	xzr, [x21, #0x60]
100812178:     	ldr	x8, [x22]
10081217c:     	subs	x8, x8, #0x1
100812180:     	str	x8, [x22]
100812184:     	b.ne	0x100812198 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2cc>
100812188:     	ldr	x8, [x22, #0x8]
10081218c:     	ldr	x8, [x8, #0x30]
100812190:     	mov	x0, x22
100812194:     	blr	x8
100812198:     	str	xzr, [sp, #0x88]
10081219c:     	mov	x24, #0x0               ; =0
1008121a0:     	mov	x20, #0x0               ; =0
1008121a4:     	mov	x10, #0x0               ; =0
1008121a8:     	mov	x22, #0x0               ; =0
1008121ac:     	mov	x9, #0x0                ; =0
1008121b0:     	mov	x13, #0x0               ; =0
1008121b4:     	mov	x0, #0x0                ; =0
1008121b8:     	mov	w25, #0x43              ; =67
1008121bc:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>
1008121c0:     	ldr	x8, [x22]
1008121c4:     	subs	x8, x8, #0x1
1008121c8:     	str	x8, [x22]
1008121cc:     	b.ne	0x1008121e0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x314>
1008121d0:     	ldr	x8, [x22, #0x8]
1008121d4:     	ldr	x8, [x8, #0x30]
1008121d8:     	mov	x0, x22
1008121dc:     	blr	x8
1008121e0:     	mov	x0, x21
1008121e4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1008121e8:     	mov	x22, x0
1008121ec:     	ldr	x2, [x28, #0x160]
1008121f0:     	mov	x0, x21
1008121f4:     	mov	x1, x22
1008121f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008121fc:     	mov	x24, x0
100812200:     	str	x22, [sp, #0x88]
100812204:     	cbz	x0, 0x100812294 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x3c8>
100812208:     	mov	w8, #0x44               ; =68
10081220c:     	str	w8, [x23, #0x28]
100812210:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100812214:     	ldr	x2, [x8, #0x1b0]
100812218:     	mov	x0, x21
10081221c:     	mov	x1, x24
100812220:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100812224:     	mov	x20, x0
100812228:     	ldr	x8, [x24]
10081222c:     	subs	x8, x8, #0x1
100812230:     	str	x8, [x24]
100812234:     	b.eq	0x1008122ac <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x3e0>
100812238:     	cbz	x20, 0x1008122c0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x3f4>
10081223c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100812240:     	ldr	x2, [x8, #0x18]
100812244:     	mov	x0, x21
100812248:     	mov	x1, x25
10081224c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100812250:     	cbz	x0, 0x1008122c8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x3fc>
100812254:     	mov	x24, x0
100812258:     	mov	x0, x20
10081225c:     	mov	x1, x24
100812260:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
100812264:     	mov	x25, x0
100812268:     	ldr	x8, [x20]
10081226c:     	subs	x8, x8, #0x1
100812270:     	str	x8, [x20]
100812274:     	b.eq	0x100812320 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x454>
100812278:     	ldr	x8, [x24]
10081227c:     	subs	x8, x8, #0x1
100812280:     	str	x8, [x24]
100812284:     	b.eq	0x100812340 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x474>
100812288:     	cmp	w25, #0x1
10081228c:     	b.ne	0x100812358 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x48c>
100812290:     	b	0x100812d28 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xe5c>
100812294:     	mov	x20, #0x0               ; =0
100812298:     	mov	x10, #0x0               ; =0
10081229c:     	mov	x22, #0x0               ; =0
1008122a0:     	mov	x9, #0x0                ; =0
1008122a4:     	mov	x13, #0x0               ; =0
1008122a8:     	b	0x10081237c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4b0>
1008122ac:     	ldr	x8, [x24, #0x8]
1008122b0:     	ldr	x8, [x8, #0x30]
1008122b4:     	mov	x0, x24
1008122b8:     	blr	x8
1008122bc:     	cbnz	x20, 0x10081223c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x370>
1008122c0:     	mov	x24, #0x0               ; =0
1008122c4:     	b	0x100812368 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x49c>
1008122c8:     	ldr	q0, [x21, #0x60]
1008122cc:     	stur	q0, [x29, #-0xa0]
1008122d0:     	ldr	x8, [x21, #0x70]
1008122d4:     	stur	x8, [x29, #-0x90]
1008122d8:     	stp	xzr, xzr, [x21, #0x68]
1008122dc:     	str	xzr, [x21, #0x60]
1008122e0:     	ldr	x8, [x20]
1008122e4:     	subs	x8, x8, #0x1
1008122e8:     	str	x8, [x20]
1008122ec:     	b.ne	0x100812300 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x434>
1008122f0:     	ldr	x8, [x20, #0x8]
1008122f4:     	ldr	x8, [x8, #0x30]
1008122f8:     	mov	x0, x20
1008122fc:     	blr	x8
100812300:     	mov	x24, #0x0               ; =0
100812304:     	mov	x20, #0x0               ; =0
100812308:     	mov	x10, #0x0               ; =0
10081230c:     	mov	x22, #0x0               ; =0
100812310:     	mov	x9, #0x0                ; =0
100812314:     	mov	x13, #0x0               ; =0
100812318:     	mov	x0, #0x0                ; =0
10081231c:     	b	0x100812394 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4c8>
100812320:     	ldr	x8, [x20, #0x8]
100812324:     	ldr	x8, [x8, #0x30]
100812328:     	mov	x0, x20
10081232c:     	blr	x8
100812330:     	ldr	x8, [x24]
100812334:     	subs	x8, x8, #0x1
100812338:     	str	x8, [x24]
10081233c:     	b.ne	0x100812288 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x3bc>
100812340:     	ldr	x8, [x24, #0x8]
100812344:     	ldr	x8, [x8, #0x30]
100812348:     	mov	x0, x24
10081234c:     	blr	x8
100812350:     	cmp	w25, #0x1
100812354:     	b.eq	0x100812d28 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xe5c>
100812358:     	cmn	w25, #0x1
10081235c:     	b.ne	0x1008127e0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x914>
100812360:     	mov	x24, #0x0               ; =0
100812364:     	mov	x20, #0x0               ; =0
100812368:     	mov	x10, #0x0               ; =0
10081236c:     	mov	x22, #0x0               ; =0
100812370:     	mov	x9, #0x0                ; =0
100812374:     	mov	x13, #0x0               ; =0
100812378:     	mov	x0, #0x0                ; =0
10081237c:     	ldr	q0, [x21, #0x60]
100812380:     	stur	q0, [x29, #-0xa0]
100812384:     	ldr	x8, [x21, #0x70]
100812388:     	stur	x8, [x29, #-0x90]
10081238c:     	stp	xzr, xzr, [x21, #0x68]
100812390:     	str	xzr, [x21, #0x60]
100812394:     	mov	w25, #0x44              ; =68
100812398:     	mov	x21, x19
10081239c:     	ldur	x26, [x29, #-0x90]
1008123a0:     	cbz	x26, 0x1008123fc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x530>
1008123a4:     	ldr	x8, [x26, #0x18]
1008123a8:     	ldr	x23, [sp, #0x78]
1008123ac:     	cmp	x8, x23
1008123b0:     	b.eq	0x100812478 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x5ac>
1008123b4:     	mov	x8, x23
1008123b8:     	mov	x23, x13
1008123bc:     	mov	x19, x20
1008123c0:     	mov	x20, x24
1008123c4:     	mov	x24, x10
1008123c8:     	mov	x28, x22
1008123cc:     	mov	x22, x9
1008123d0:     	mov	x27, x0
1008123d4:     	mov	x0, x8
1008123d8:     	mov	x1, x25
1008123dc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008123e0:     	str	x26, [x0, #0x10]
1008123e4:     	ldr	x8, [x26]
1008123e8:     	add	x8, x8, #0x1
1008123ec:     	str	x8, [x26]
1008123f0:     	ldur	x8, [x29, #-0x90]
1008123f4:     	cbnz	x8, 0x10081242c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x560>
1008123f8:     	b	0x100812454 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x588>
1008123fc:     	mov	x23, x13
100812400:     	mov	x19, x20
100812404:     	mov	x20, x24
100812408:     	mov	x24, x10
10081240c:     	mov	x28, x22
100812410:     	mov	x22, x9
100812414:     	mov	x27, x0
100812418:     	ldr	x0, [sp, #0x78]
10081241c:     	mov	x1, x25
100812420:     	bl	0x102443930 <_MAKE_TRACEBACK>
100812424:     	ldur	x8, [x29, #-0x90]
100812428:     	cbz	x8, 0x100812454 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x588>
10081242c:     	ldr	x9, [x8]
100812430:     	subs	x9, x9, #0x1
100812434:     	str	x9, [x8]
100812438:     	b.ne	0x100812454 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x588>
10081243c:     	ldr	x9, [x8, #0x8]
100812440:     	ldr	x9, [x9, #0x30]
100812444:     	mov	x25, x0
100812448:     	mov	x0, x8
10081244c:     	blr	x9
100812450:     	mov	x0, x25
100812454:     	stur	x0, [x29, #-0x90]
100812458:     	mov	x0, x27
10081245c:     	mov	x9, x22
100812460:     	mov	x22, x28
100812464:     	mov	x10, x24
100812468:     	mov	x24, x20
10081246c:     	mov	x20, x19
100812470:     	mov	x13, x23
100812474:     	ldr	x23, [sp, #0x78]
100812478:     	str	x24, [sp, #0x78]
10081247c:     	stp	x20, x24, [sp, #0x40]
100812480:     	mov	x19, x20
100812484:     	mov	x24, x10
100812488:     	stp	x22, x10, [sp, #0x30]
10081248c:     	mov	x28, x22
100812490:     	mov	x22, x9
100812494:     	stp	x13, x9, [sp, #0x20]
100812498:     	mov	x20, x13
10081249c:     	mov	x27, x0
1008124a0:     	ldr	x8, [sp, #0x88]
1008124a4:     	stp	x8, x0, [sp, #0x10]
1008124a8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1008124ac:     	add	x1, x1, #0xcc9
1008124b0:     	ldr	x25, [sp, #0x70]
1008124b4:     	stp	x25, x21, [sp]
1008124b8:     	mov	x0, x23
1008124bc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1008124c0:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
1008124c4:     	ldr	x0, [x26, #0xfb0]
1008124c8:     	cmp	x23, x0
1008124cc:     	b.ne	0x1008124f0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x624>
1008124d0:     	ldr	x8, [x0]
1008124d4:     	subs	x8, x8, #0x1
1008124d8:     	str	x8, [x0]
1008124dc:     	b.ne	0x1008124ec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x620>
1008124e0:     	ldr	x8, [x0, #0x8]
1008124e4:     	ldr	x8, [x8, #0x30]
1008124e8:     	blr	x8
1008124ec:     	str	xzr, [x26, #0xfb0]
1008124f0:     	ldr	x8, [sp, #0x80]
1008124f4:     	ldr	x8, [x8, #0x38]
1008124f8:     	ldr	x9, [x8, #0x8]
1008124fc:     	ldp	x23, x9, [x9, #0x28]
100812500:     	str	x9, [x8, #0x8]
100812504:     	mov	w8, #-0x1               ; =-1
100812508:     	str	w8, [x23, #0x40]
10081250c:     	ldr	x0, [x23, #0x10]
100812510:     	cbz	x0, 0x100812528 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x65c>
100812514:     	str	xzr, [x23, #0x10]
100812518:     	ldr	x8, [x0]
10081251c:     	subs	x8, x8, #0x1
100812520:     	str	x8, [x0]
100812524:     	b.eq	0x1008127bc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x8f0>
100812528:     	ldr	x8, [x23]
10081252c:     	subs	x8, x8, #0x1
100812530:     	str	x8, [x23]
100812534:     	ldr	x26, [sp, #0x88]
100812538:     	b.ne	0x10081254c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x680>
10081253c:     	ldr	x8, [x23, #0x8]
100812540:     	ldr	x8, [x8, #0x30]
100812544:     	mov	x0, x23
100812548:     	blr	x8
10081254c:     	str	xzr, [x23, #0x88]
100812550:     	ldur	q0, [x29, #-0xa0]
100812554:     	str	q0, [sp, #0x90]
100812558:     	ldur	x8, [x29, #-0x90]
10081255c:     	str	x8, [sp, #0xa0]
100812560:     	stp	xzr, xzr, [x29, #-0xa0]
100812564:     	stur	xzr, [x29, #-0x90]
100812568:     	cbz	x26, 0x10081258c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x6c0>
10081256c:     	ldr	x8, [x26]
100812570:     	subs	x8, x8, #0x1
100812574:     	str	x8, [x26]
100812578:     	b.ne	0x10081258c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x6c0>
10081257c:     	ldr	x8, [x26, #0x8]
100812580:     	ldr	x8, [x8, #0x30]
100812584:     	mov	x0, x26
100812588:     	blr	x8
10081258c:     	cbz	x27, 0x1008125b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x6e4>
100812590:     	ldr	x8, [x27]
100812594:     	subs	x8, x8, #0x1
100812598:     	str	x8, [x27]
10081259c:     	b.ne	0x1008125b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x6e4>
1008125a0:     	ldr	x8, [x27, #0x8]
1008125a4:     	ldr	x8, [x8, #0x30]
1008125a8:     	mov	x0, x27
1008125ac:     	blr	x8
1008125b0:     	mov	x26, x19
1008125b4:     	cbz	x20, 0x1008125d8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x70c>
1008125b8:     	ldr	x8, [x20]
1008125bc:     	subs	x8, x8, #0x1
1008125c0:     	str	x8, [x20]
1008125c4:     	b.ne	0x1008125d8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x70c>
1008125c8:     	ldr	x8, [x20, #0x8]
1008125cc:     	ldr	x8, [x8, #0x30]
1008125d0:     	mov	x0, x20
1008125d4:     	blr	x8
1008125d8:     	mov	x19, x21
1008125dc:     	cbz	x22, 0x100812600 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x734>
1008125e0:     	ldr	x8, [x22]
1008125e4:     	subs	x8, x8, #0x1
1008125e8:     	str	x8, [x22]
1008125ec:     	b.ne	0x100812600 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x734>
1008125f0:     	ldr	x8, [x22, #0x8]
1008125f4:     	ldr	x8, [x8, #0x30]
1008125f8:     	mov	x0, x22
1008125fc:     	blr	x8
100812600:     	ldr	x21, [sp, #0x80]
100812604:     	cbz	x28, 0x100812628 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x75c>
100812608:     	ldr	x8, [x28]
10081260c:     	subs	x8, x8, #0x1
100812610:     	str	x8, [x28]
100812614:     	b.ne	0x100812628 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x75c>
100812618:     	ldr	x8, [x28, #0x8]
10081261c:     	ldr	x8, [x8, #0x30]
100812620:     	mov	x0, x28
100812624:     	blr	x8
100812628:     	cbz	x24, 0x10081264c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x780>
10081262c:     	ldr	x8, [x24]
100812630:     	subs	x8, x8, #0x1
100812634:     	str	x8, [x24]
100812638:     	b.ne	0x10081264c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x780>
10081263c:     	ldr	x8, [x24, #0x8]
100812640:     	ldr	x8, [x8, #0x30]
100812644:     	mov	x0, x24
100812648:     	blr	x8
10081264c:     	cbz	x26, 0x100812670 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x7a4>
100812650:     	ldr	x8, [x26]
100812654:     	subs	x8, x8, #0x1
100812658:     	str	x8, [x26]
10081265c:     	b.ne	0x100812670 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x7a4>
100812660:     	ldr	x8, [x26, #0x8]
100812664:     	ldr	x8, [x8, #0x30]
100812668:     	mov	x0, x26
10081266c:     	blr	x8
100812670:     	ldr	x0, [sp, #0x78]
100812674:     	cbz	x0, 0x100812694 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x7c8>
100812678:     	ldr	x8, [x0]
10081267c:     	subs	x8, x8, #0x1
100812680:     	str	x8, [x0]
100812684:     	b.ne	0x100812694 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x7c8>
100812688:     	ldr	x8, [x0, #0x8]
10081268c:     	ldr	x8, [x8, #0x30]
100812690:     	blr	x8
100812694:     	ldr	q0, [sp, #0x90]
100812698:     	stur	q0, [x29, #-0xa0]
10081269c:     	ldr	x8, [sp, #0xa0]
1008126a0:     	stur	x8, [x29, #-0x90]
1008126a4:     	ldr	x8, [x25]
1008126a8:     	subs	x8, x8, #0x1
1008126ac:     	str	x8, [x25]
1008126b0:     	b.eq	0x100812788 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x8bc>
1008126b4:     	ldr	x8, [x19]
1008126b8:     	subs	x8, x8, #0x1
1008126bc:     	str	x8, [x19]
1008126c0:     	b.eq	0x1008127a8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x8dc>
1008126c4:     	ldur	x8, [x29, #-0x90]
1008126c8:     	ldp	x0, x20, [x21, #0x60]
1008126cc:     	ldr	x19, [x21, #0x70]
1008126d0:     	ldur	q0, [x29, #-0xa0]
1008126d4:     	str	q0, [x21, #0x60]
1008126d8:     	str	x8, [x21, #0x70]
1008126dc:     	cbz	x0, 0x1008126fc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x830>
1008126e0:     	ldr	x8, [x0]
1008126e4:     	subs	x8, x8, #0x1
1008126e8:     	str	x8, [x0]
1008126ec:     	b.ne	0x1008126fc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x830>
1008126f0:     	ldr	x8, [x0, #0x8]
1008126f4:     	ldr	x8, [x8, #0x30]
1008126f8:     	blr	x8
1008126fc:     	cbz	x20, 0x100812720 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x854>
100812700:     	ldr	x8, [x20]
100812704:     	subs	x8, x8, #0x1
100812708:     	str	x8, [x20]
10081270c:     	b.ne	0x100812720 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x854>
100812710:     	ldr	x8, [x20, #0x8]
100812714:     	ldr	x8, [x8, #0x30]
100812718:     	mov	x0, x20
10081271c:     	blr	x8
100812720:     	mov	x0, #0x0                ; =0
100812724:     	cbz	x19, 0x100812750 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x884>
100812728:     	ldr	x8, [x19]
10081272c:     	subs	x8, x8, #0x1
100812730:     	str	x8, [x19]
100812734:     	b.ne	0x100812750 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x884>
100812738:     	ldr	x8, [x19, #0x8]
10081273c:     	ldr	x8, [x8, #0x30]
100812740:     	mov	x20, x0
100812744:     	mov	x0, x19
100812748:     	blr	x8
10081274c:     	mov	x0, x20
100812750:     	ldur	x8, [x29, #-0x60]
100812754:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100812758:     	ldr	x9, [x9, #0x10]
10081275c:     	ldr	x9, [x9]
100812760:     	cmp	x9, x8
100812764:     	b.ne	0x100813d80 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1eb4>
100812768:     	ldp	x29, x30, [sp, #0x150]
10081276c:     	ldp	x20, x19, [sp, #0x140]
100812770:     	ldp	x22, x21, [sp, #0x130]
100812774:     	ldp	x24, x23, [sp, #0x120]
100812778:     	ldp	x26, x25, [sp, #0x110]
10081277c:     	ldp	x28, x27, [sp, #0x100]
100812780:     	add	sp, sp, #0x160
100812784:     	ret
100812788:     	ldr	x8, [x25, #0x8]
10081278c:     	ldr	x8, [x8, #0x30]
100812790:     	mov	x0, x25
100812794:     	blr	x8
100812798:     	ldr	x8, [x19]
10081279c:     	subs	x8, x8, #0x1
1008127a0:     	str	x8, [x19]
1008127a4:     	b.ne	0x1008126c4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x7f8>
1008127a8:     	ldr	x8, [x19, #0x8]
1008127ac:     	ldr	x8, [x8, #0x30]
1008127b0:     	mov	x0, x19
1008127b4:     	blr	x8
1008127b8:     	b	0x1008126c4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x7f8>
1008127bc:     	ldr	x8, [x0, #0x8]
1008127c0:     	ldr	x8, [x8, #0x30]
1008127c4:     	blr	x8
1008127c8:     	ldr	x8, [x23]
1008127cc:     	subs	x8, x8, #0x1
1008127d0:     	str	x8, [x23]
1008127d4:     	ldr	x26, [sp, #0x88]
1008127d8:     	b.ne	0x10081254c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x680>
1008127dc:     	b	0x10081253c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x670>
1008127e0:     	adrp	x26, 0x102605000 <__MergedGlobals.78+0xd8>
1008127e4:     	ldr	x2, [x26, #0x20]
1008127e8:     	mov	x0, x21
1008127ec:     	ldr	x25, [sp, #0x70]
1008127f0:     	mov	x1, x25
1008127f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008127f8:     	cbz	x0, 0x10081284c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x980>
1008127fc:     	cmp	x0, x27
100812800:     	b.eq	0x1008128a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x9d4>
100812804:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100812808:     	ldr	x8, [x8, #0x380]
10081280c:     	mov	w20, #0x1               ; =1
100812810:     	cmp	x0, x8
100812814:     	b.eq	0x1008128a4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x9d8>
100812818:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10081281c:     	ldr	x8, [x8, #0x388]
100812820:     	cmp	x0, x8
100812824:     	b.eq	0x1008128a4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x9d8>
100812828:     	ldr	x8, [x0, #0x8]
10081282c:     	ldr	x9, [x8, #0x60]
100812830:     	cbz	x9, 0x100812854 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x988>
100812834:     	ldr	x9, [x9, #0x48]
100812838:     	cbz	x9, 0x100812854 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x988>
10081283c:     	mov	x24, x0
100812840:     	blr	x9
100812844:     	sxtw	x8, w0
100812848:     	b	0x10081288c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x9c0>
10081284c:     	mov	x24, #0x0               ; =0
100812850:     	b	0x100812a6c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xba0>
100812854:     	ldr	x9, [x8, #0x70]
100812858:     	cbz	x9, 0x100812870 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x9a4>
10081285c:     	ldr	x9, [x9]
100812860:     	cbz	x9, 0x100812870 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x9a4>
100812864:     	mov	x24, x0
100812868:     	blr	x9
10081286c:     	b	0x100812888 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x9bc>
100812870:     	ldr	x8, [x8, #0x68]
100812874:     	cbz	x8, 0x1008128a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x9d4>
100812878:     	ldr	x8, [x8]
10081287c:     	cbz	x8, 0x1008128a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x9d4>
100812880:     	mov	x24, x0
100812884:     	blr	x8
100812888:     	mov	x8, x0
10081288c:     	cmp	x8, #0x0
100812890:     	b.le	0x100812b18 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xc4c>
100812894:     	mov	w20, #0x0               ; =0
100812898:     	mov	x0, x24
10081289c:     	b	0x1008128a4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x9d8>
1008128a0:     	mov	w20, #0x0               ; =0
1008128a4:     	ldr	x8, [x0]
1008128a8:     	subs	x8, x8, #0x1
1008128ac:     	str	x8, [x0]
1008128b0:     	b.ne	0x1008128c0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x9f4>
1008128b4:     	ldr	x8, [x0, #0x8]
1008128b8:     	ldr	x8, [x8, #0x30]
1008128bc:     	blr	x8
1008128c0:     	tbz	w20, #0x0, 0x100812984 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xab8>
1008128c4:     	ldr	x2, [x28, #0x160]
1008128c8:     	mov	x0, x21
1008128cc:     	mov	x1, x19
1008128d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008128d4:     	mov	x20, x0
1008128d8:     	cbz	x0, 0x100812aa0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xbd4>
1008128dc:     	mov	w8, #0x48               ; =72
1008128e0:     	str	w8, [x23, #0x28]
1008128e4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008128e8:     	ldr	x2, [x8, #0x1c8]
1008128ec:     	mov	x0, x21
1008128f0:     	mov	x1, x20
1008128f4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1008128f8:     	ldr	x8, [x20]
1008128fc:     	subs	x8, x8, #0x1
100812900:     	str	x8, [x20]
100812904:     	b.ne	0x100812924 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xa58>
100812908:     	ldr	x8, [x20, #0x8]
10081290c:     	ldr	x8, [x8, #0x30]
100812910:     	mov	x9, x0
100812914:     	mov	x0, x20
100812918:     	mov	x20, x9
10081291c:     	blr	x8
100812920:     	mov	x0, x20
100812924:     	cbz	x0, 0x100812aa8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xbdc>
100812928:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10081292c:     	ldr	x1, [x8, #0x1d0]
100812930:     	str	x0, [sp, #0x68]
100812934:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100812938:     	cmp	w0, #0x1
10081293c:     	b.eq	0x100812ba4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xcd8>
100812940:     	cmn	w0, #0x1
100812944:     	ldr	x0, [sp, #0x68]
100812948:     	b.ne	0x100812c3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xd70>
10081294c:     	mov	x24, #0x0               ; =0
100812950:     	mov	x20, #0x0               ; =0
100812954:     	mov	x10, #0x0               ; =0
100812958:     	mov	x22, #0x0               ; =0
10081295c:     	mov	x9, #0x0                ; =0
100812960:     	mov	x13, #0x0               ; =0
100812964:     	ldr	q0, [x21, #0x60]
100812968:     	stur	q0, [x29, #-0xa0]
10081296c:     	ldr	x8, [x21, #0x70]
100812970:     	stur	x8, [x29, #-0x90]
100812974:     	stp	xzr, xzr, [x21, #0x68]
100812978:     	str	xzr, [x21, #0x60]
10081297c:     	mov	w25, #0x49              ; =73
100812980:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>
100812984:     	ldr	x2, [x28, #0x160]
100812988:     	mov	x0, x21
10081298c:     	ldr	x1, [sp, #0x88]
100812990:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100812994:     	mov	x24, x0
100812998:     	cbz	x0, 0x100812a6c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xba0>
10081299c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008129a0:     	add	x8, x8, #0x20
1008129a4:     	ldr	x20, [x8, #0x1a0]
1008129a8:     	ldr	x2, [x8]
1008129ac:     	mov	x0, x21
1008129b0:     	mov	x1, x25
1008129b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008129b8:     	cbz	x0, 0x100812ae0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xc14>
1008129bc:     	mov	x25, x0
1008129c0:     	mov	w8, #0x46               ; =70
1008129c4:     	str	w8, [x23, #0x28]
1008129c8:     	stp	x20, x0, [x29, #-0x80]
1008129cc:     	sub	x2, x29, #0x80
1008129d0:     	mov	x0, x21
1008129d4:     	mov	x1, x24
1008129d8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1008129dc:     	mov	x20, x0
1008129e0:     	ldr	x8, [x24]
1008129e4:     	subs	x8, x8, #0x1
1008129e8:     	str	x8, [x24]
1008129ec:     	b.eq	0x100812b54 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xc88>
1008129f0:     	ldr	x8, [x25]
1008129f4:     	subs	x8, x8, #0x1
1008129f8:     	str	x8, [x25]
1008129fc:     	b.eq	0x100812b74 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xca8>
100812a00:     	cbz	x20, 0x100812b88 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xcbc>
100812a04:     	ldr	x2, [x26, #0x20]
100812a08:     	mov	x0, x21
100812a0c:     	ldr	x1, [sp, #0x70]
100812a10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100812a14:     	cbz	x0, 0x100812c94 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xdc8>
100812a18:     	mov	x24, x0
100812a1c:     	mov	x0, x20
100812a20:     	mov	x1, x24
100812a24:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
100812a28:     	mov	x25, x0
100812a2c:     	ldr	x8, [x20]
100812a30:     	subs	x8, x8, #0x1
100812a34:     	str	x8, [x20]
100812a38:     	b.eq	0x100812cf0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xe24>
100812a3c:     	ldr	x8, [x24]
100812a40:     	subs	x8, x8, #0x1
100812a44:     	str	x8, [x24]
100812a48:     	b.eq	0x100812d10 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xe44>
100812a4c:     	cmp	w25, #0x1
100812a50:     	b.eq	0x100812d28 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xe5c>
100812a54:     	cmn	w25, #0x1
100812a58:     	ldr	x25, [sp, #0x70]
100812a5c:     	b.ne	0x1008128c4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x9f8>
100812a60:     	mov	x24, #0x0               ; =0
100812a64:     	mov	x20, #0x0               ; =0
100812a68:     	b	0x100812b8c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xcc0>
100812a6c:     	mov	x20, #0x0               ; =0
100812a70:     	mov	x10, #0x0               ; =0
100812a74:     	mov	x22, #0x0               ; =0
100812a78:     	mov	x9, #0x0                ; =0
100812a7c:     	mov	x13, #0x0               ; =0
100812a80:     	ldr	q0, [x21, #0x60]
100812a84:     	stur	q0, [x29, #-0xa0]
100812a88:     	ldr	x8, [x21, #0x70]
100812a8c:     	stur	x8, [x29, #-0x90]
100812a90:     	stp	xzr, xzr, [x21, #0x68]
100812a94:     	str	xzr, [x21, #0x60]
100812a98:     	mov	w25, #0x46              ; =70
100812a9c:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>
100812aa0:     	mov	x24, #0x0               ; =0
100812aa4:     	b	0x100812ab0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xbe4>
100812aa8:     	mov	x24, #0x0               ; =0
100812aac:     	mov	x20, #0x0               ; =0
100812ab0:     	mov	x10, #0x0               ; =0
100812ab4:     	mov	x22, #0x0               ; =0
100812ab8:     	mov	x9, #0x0                ; =0
100812abc:     	mov	x13, #0x0               ; =0
100812ac0:     	ldr	q0, [x21, #0x60]
100812ac4:     	stur	q0, [x29, #-0xa0]
100812ac8:     	ldr	x8, [x21, #0x70]
100812acc:     	stur	x8, [x29, #-0x90]
100812ad0:     	stp	xzr, xzr, [x21, #0x68]
100812ad4:     	str	xzr, [x21, #0x60]
100812ad8:     	mov	w25, #0x48              ; =72
100812adc:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>
100812ae0:     	ldr	q0, [x21, #0x60]
100812ae4:     	stur	q0, [x29, #-0xa0]
100812ae8:     	ldr	x8, [x21, #0x70]
100812aec:     	stur	x8, [x29, #-0x90]
100812af0:     	stp	xzr, xzr, [x21, #0x68]
100812af4:     	str	xzr, [x21, #0x60]
100812af8:     	ldr	x8, [x24]
100812afc:     	subs	x8, x8, #0x1
100812b00:     	str	x8, [x24]
100812b04:     	b.ne	0x100812ccc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xe00>
100812b08:     	ldr	x8, [x24, #0x8]
100812b0c:     	ldr	x8, [x8, #0x30]
100812b10:     	mov	x0, x24
100812b14:     	b	0x100812cc8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xdfc>
100812b18:     	mov	x0, x24
100812b1c:     	cbz	x8, 0x1008128a4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x9d8>
100812b20:     	ldr	q0, [x21, #0x60]
100812b24:     	stur	q0, [x29, #-0xa0]
100812b28:     	ldr	x8, [x21, #0x70]
100812b2c:     	stur	x8, [x29, #-0x90]
100812b30:     	stp	xzr, xzr, [x21, #0x68]
100812b34:     	str	xzr, [x21, #0x60]
100812b38:     	ldr	x8, [x0]
100812b3c:     	subs	x8, x8, #0x1
100812b40:     	str	x8, [x0]
100812b44:     	b.ne	0x100812ccc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xe00>
100812b48:     	ldr	x8, [x0, #0x8]
100812b4c:     	ldr	x8, [x8, #0x30]
100812b50:     	b	0x100812cc8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xdfc>
100812b54:     	ldr	x8, [x24, #0x8]
100812b58:     	ldr	x8, [x8, #0x30]
100812b5c:     	mov	x0, x24
100812b60:     	blr	x8
100812b64:     	ldr	x8, [x25]
100812b68:     	subs	x8, x8, #0x1
100812b6c:     	str	x8, [x25]
100812b70:     	b.ne	0x100812a00 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xb34>
100812b74:     	ldr	x8, [x25, #0x8]
100812b78:     	ldr	x8, [x8, #0x30]
100812b7c:     	mov	x0, x25
100812b80:     	blr	x8
100812b84:     	cbnz	x20, 0x100812a04 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xb38>
100812b88:     	mov	x24, #0x0               ; =0
100812b8c:     	mov	x10, #0x0               ; =0
100812b90:     	mov	x22, #0x0               ; =0
100812b94:     	mov	x9, #0x0                ; =0
100812b98:     	mov	x13, #0x0               ; =0
100812b9c:     	mov	x0, #0x0                ; =0
100812ba0:     	b	0x100812a80 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xbb4>
100812ba4:     	ldr	x2, [x28, #0x160]
100812ba8:     	mov	x0, x21
100812bac:     	ldr	x1, [sp, #0x88]
100812bb0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100812bb4:     	mov	x24, x0
100812bb8:     	cbz	x0, 0x1008130e0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1214>
100812bbc:     	mov	w8, #0x49               ; =73
100812bc0:     	str	w8, [x23, #0x28]
100812bc4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100812bc8:     	ldr	x2, [x8, #0x1d8]
100812bcc:     	mov	x0, x21
100812bd0:     	mov	x1, x24
100812bd4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100812bd8:     	mov	x20, x0
100812bdc:     	ldr	x8, [x24]
100812be0:     	subs	x8, x8, #0x1
100812be4:     	str	x8, [x24]
100812be8:     	b.ne	0x100812bfc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xd30>
100812bec:     	ldr	x8, [x24, #0x8]
100812bf0:     	ldr	x8, [x8, #0x30]
100812bf4:     	mov	x0, x24
100812bf8:     	blr	x8
100812bfc:     	cbz	x20, 0x1008130e8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x121c>
100812c00:     	mov	x0, x20
100812c04:     	bl	0x10081078c <_CHECK_IF_TRUE>
100812c08:     	mov	x24, x0
100812c0c:     	ldr	x8, [x20]
100812c10:     	subs	x8, x8, #0x1
100812c14:     	str	x8, [x20]
100812c18:     	b.ne	0x100812c2c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xd60>
100812c1c:     	ldr	x8, [x20, #0x8]
100812c20:     	ldr	x8, [x8, #0x30]
100812c24:     	mov	x0, x20
100812c28:     	blr	x8
100812c2c:     	ldr	x0, [sp, #0x68]
100812c30:     	cbz	w24, 0x100813138 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x126c>
100812c34:     	cmn	w24, #0x1
100812c38:     	b.eq	0x10081294c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xa80>
100812c3c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100812c40:     	ldr	x1, [x8, #0x1f0]
100812c44:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100812c48:     	cmp	w0, #0x1
100812c4c:     	b.eq	0x100812f50 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1084>
100812c50:     	cmn	w0, #0x1
100812c54:     	b.ne	0x100813018 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x114c>
100812c58:     	mov	x24, #0x0               ; =0
100812c5c:     	mov	x20, #0x0               ; =0
100812c60:     	mov	x10, #0x0               ; =0
100812c64:     	mov	x22, #0x0               ; =0
100812c68:     	mov	x9, #0x0                ; =0
100812c6c:     	mov	x13, #0x0               ; =0
100812c70:     	ldr	q0, [x21, #0x60]
100812c74:     	stur	q0, [x29, #-0xa0]
100812c78:     	ldr	x8, [x21, #0x70]
100812c7c:     	stur	x8, [x29, #-0x90]
100812c80:     	stp	xzr, xzr, [x21, #0x68]
100812c84:     	str	xzr, [x21, #0x60]
100812c88:     	mov	w25, #0x4b              ; =75
100812c8c:     	ldr	x0, [sp, #0x68]
100812c90:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>
100812c94:     	ldr	q0, [x21, #0x60]
100812c98:     	stur	q0, [x29, #-0xa0]
100812c9c:     	ldr	x8, [x21, #0x70]
100812ca0:     	stur	x8, [x29, #-0x90]
100812ca4:     	stp	xzr, xzr, [x21, #0x68]
100812ca8:     	str	xzr, [x21, #0x60]
100812cac:     	ldr	x8, [x20]
100812cb0:     	subs	x8, x8, #0x1
100812cb4:     	str	x8, [x20]
100812cb8:     	b.ne	0x100812ccc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xe00>
100812cbc:     	ldr	x8, [x20, #0x8]
100812cc0:     	ldr	x8, [x8, #0x30]
100812cc4:     	mov	x0, x20
100812cc8:     	blr	x8
100812ccc:     	mov	x24, #0x0               ; =0
100812cd0:     	mov	x20, #0x0               ; =0
100812cd4:     	mov	x10, #0x0               ; =0
100812cd8:     	mov	x22, #0x0               ; =0
100812cdc:     	mov	x9, #0x0                ; =0
100812ce0:     	mov	x13, #0x0               ; =0
100812ce4:     	mov	x0, #0x0                ; =0
100812ce8:     	mov	w25, #0x46              ; =70
100812cec:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>
100812cf0:     	ldr	x8, [x20, #0x8]
100812cf4:     	ldr	x8, [x8, #0x30]
100812cf8:     	mov	x0, x20
100812cfc:     	blr	x8
100812d00:     	ldr	x8, [x24]
100812d04:     	subs	x8, x8, #0x1
100812d08:     	str	x8, [x24]
100812d0c:     	b.ne	0x100812a4c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xb80>
100812d10:     	ldr	x8, [x24, #0x8]
100812d14:     	ldr	x8, [x8, #0x30]
100812d18:     	mov	x0, x24
100812d1c:     	blr	x8
100812d20:     	cmp	w25, #0x1
100812d24:     	b.ne	0x100812a54 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xb88>
100812d28:     	mov	x24, #0x0               ; =0
100812d2c:     	mov	x20, #0x0               ; =0
100812d30:     	mov	x28, #0x0               ; =0
100812d34:     	mov	x27, #0x0               ; =0
100812d38:     	mov	x26, #0x0               ; =0
100812d3c:     	stp	xzr, xzr, [sp, #0x60]
100812d40:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100812d44:     	ldr	x0, [x8, #0x1b8]
100812d48:     	ldr	x8, [x0]
100812d4c:     	add	x8, x8, #0x1
100812d50:     	str	x8, [x0]
100812d54:     	ldr	x8, [x21, #0x38]
100812d58:     	ldr	x9, [x8, #0x8]
100812d5c:     	ldp	x21, x9, [x9, #0x28]
100812d60:     	str	x9, [x8, #0x8]
100812d64:     	mov	w8, #-0x1               ; =-1
100812d68:     	str	w8, [x21, #0x40]
100812d6c:     	ldr	x8, [x21, #0x10]
100812d70:     	ldr	x25, [sp, #0x70]
100812d74:     	cbz	x8, 0x100812da4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xed8>
100812d78:     	str	xzr, [x21, #0x10]
100812d7c:     	ldr	x9, [x8]
100812d80:     	subs	x9, x9, #0x1
100812d84:     	str	x9, [x8]
100812d88:     	b.ne	0x100812da4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xed8>
100812d8c:     	ldr	x9, [x8, #0x8]
100812d90:     	ldr	x9, [x9, #0x30]
100812d94:     	mov	x23, x0
100812d98:     	mov	x0, x8
100812d9c:     	blr	x9
100812da0:     	mov	x0, x23
100812da4:     	ldr	x8, [x21]
100812da8:     	subs	x8, x8, #0x1
100812dac:     	str	x8, [x21]
100812db0:     	ldr	x9, [sp, #0x68]
100812db4:     	b.ne	0x100812dd4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xf08>
100812db8:     	ldr	x8, [x21, #0x8]
100812dbc:     	ldr	x8, [x8, #0x30]
100812dc0:     	mov	x23, x0
100812dc4:     	mov	x0, x21
100812dc8:     	blr	x8
100812dcc:     	ldr	x9, [sp, #0x68]
100812dd0:     	mov	x0, x23
100812dd4:     	str	xzr, [x21, #0x88]
100812dd8:     	ldr	x10, [sp, #0x88]
100812ddc:     	ldr	x8, [x10]
100812de0:     	subs	x8, x8, #0x1
100812de4:     	str	x8, [x10]
100812de8:     	mov	x21, x0
100812dec:     	b.ne	0x100812e0c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xf40>
100812df0:     	ldr	x8, [x10, #0x8]
100812df4:     	ldr	x8, [x8, #0x30]
100812df8:     	mov	x0, x10
100812dfc:     	mov	x22, x9
100812e00:     	blr	x8
100812e04:     	mov	x9, x22
100812e08:     	mov	x0, x21
100812e0c:     	cbz	x9, 0x100812e34 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xf68>
100812e10:     	ldr	x8, [x9]
100812e14:     	subs	x8, x8, #0x1
100812e18:     	str	x8, [x9]
100812e1c:     	b.ne	0x100812e34 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xf68>
100812e20:     	ldr	x8, [x9, #0x8]
100812e24:     	ldr	x8, [x8, #0x30]
100812e28:     	mov	x0, x9
100812e2c:     	blr	x8
100812e30:     	mov	x0, x21
100812e34:     	ldr	x9, [sp, #0x60]
100812e38:     	cbz	x9, 0x100812e60 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xf94>
100812e3c:     	ldr	x8, [x9]
100812e40:     	subs	x8, x8, #0x1
100812e44:     	str	x8, [x9]
100812e48:     	b.ne	0x100812e60 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xf94>
100812e4c:     	ldr	x8, [x9, #0x8]
100812e50:     	ldr	x8, [x8, #0x30]
100812e54:     	mov	x0, x9
100812e58:     	blr	x8
100812e5c:     	mov	x0, x21
100812e60:     	cbz	x26, 0x100812e88 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xfbc>
100812e64:     	ldr	x8, [x26]
100812e68:     	subs	x8, x8, #0x1
100812e6c:     	str	x8, [x26]
100812e70:     	b.ne	0x100812e88 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xfbc>
100812e74:     	ldr	x8, [x26, #0x8]
100812e78:     	ldr	x8, [x8, #0x30]
100812e7c:     	mov	x0, x26
100812e80:     	blr	x8
100812e84:     	mov	x0, x21
100812e88:     	cbz	x27, 0x100812eb0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xfe4>
100812e8c:     	ldr	x8, [x27]
100812e90:     	subs	x8, x8, #0x1
100812e94:     	str	x8, [x27]
100812e98:     	b.ne	0x100812eb0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xfe4>
100812e9c:     	ldr	x8, [x27, #0x8]
100812ea0:     	ldr	x8, [x8, #0x30]
100812ea4:     	mov	x0, x27
100812ea8:     	blr	x8
100812eac:     	mov	x0, x21
100812eb0:     	cbz	x28, 0x100812ed8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x100c>
100812eb4:     	ldr	x8, [x28]
100812eb8:     	subs	x8, x8, #0x1
100812ebc:     	str	x8, [x28]
100812ec0:     	b.ne	0x100812ed8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x100c>
100812ec4:     	ldr	x8, [x28, #0x8]
100812ec8:     	ldr	x8, [x8, #0x30]
100812ecc:     	mov	x0, x28
100812ed0:     	blr	x8
100812ed4:     	mov	x0, x21
100812ed8:     	cbz	x20, 0x100812f00 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1034>
100812edc:     	ldr	x8, [x20]
100812ee0:     	subs	x8, x8, #0x1
100812ee4:     	str	x8, [x20]
100812ee8:     	b.ne	0x100812f00 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1034>
100812eec:     	ldr	x8, [x20, #0x8]
100812ef0:     	ldr	x8, [x8, #0x30]
100812ef4:     	mov	x0, x20
100812ef8:     	blr	x8
100812efc:     	mov	x0, x21
100812f00:     	cbz	x24, 0x100812f28 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x105c>
100812f04:     	ldr	x8, [x24]
100812f08:     	subs	x8, x8, #0x1
100812f0c:     	str	x8, [x24]
100812f10:     	b.ne	0x100812f28 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x105c>
100812f14:     	ldr	x8, [x24, #0x8]
100812f18:     	ldr	x8, [x8, #0x30]
100812f1c:     	mov	x0, x24
100812f20:     	blr	x8
100812f24:     	mov	x0, x21
100812f28:     	ldr	x8, [x25]
100812f2c:     	subs	x8, x8, #0x1
100812f30:     	str	x8, [x25]
100812f34:     	b.ne	0x100812728 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x85c>
100812f38:     	ldr	x8, [x25, #0x8]
100812f3c:     	ldr	x8, [x8, #0x30]
100812f40:     	mov	x0, x25
100812f44:     	blr	x8
100812f48:     	mov	x0, x21
100812f4c:     	b	0x100812728 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x85c>
100812f50:     	ldr	x2, [x28, #0x160]
100812f54:     	mov	x0, x21
100812f58:     	ldr	x1, [sp, #0x88]
100812f5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100812f60:     	mov	x22, x0
100812f64:     	cbz	x0, 0x100813120 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1254>
100812f68:     	mov	w8, #0x4c               ; =76
100812f6c:     	str	w8, [x23, #0x28]
100812f70:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100812f74:     	ldr	x2, [x8, #0x1f8]
100812f78:     	mov	x0, x21
100812f7c:     	mov	x1, x22
100812f80:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100812f84:     	mov	x20, x0
100812f88:     	ldr	x8, [x22]
100812f8c:     	subs	x8, x8, #0x1
100812f90:     	str	x8, [x22]
100812f94:     	b.ne	0x100812fa8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x10dc>
100812f98:     	ldr	x8, [x22, #0x8]
100812f9c:     	ldr	x8, [x8, #0x30]
100812fa0:     	mov	x0, x22
100812fa4:     	blr	x8
100812fa8:     	cbz	x20, 0x100813248 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x137c>
100812fac:     	mov	x0, x20
100812fb0:     	bl	0x10081078c <_CHECK_IF_TRUE>
100812fb4:     	cmp	w0, #0x1
100812fb8:     	b.eq	0x1008132bc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x13f0>
100812fbc:     	cmn	w0, #0x1
100812fc0:     	b.ne	0x1008132c4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x13f8>
100812fc4:     	ldr	q0, [x21, #0x60]
100812fc8:     	stur	q0, [x29, #-0xa0]
100812fcc:     	ldr	x8, [x21, #0x70]
100812fd0:     	stur	x8, [x29, #-0x90]
100812fd4:     	stp	xzr, xzr, [x21, #0x68]
100812fd8:     	str	xzr, [x21, #0x60]
100812fdc:     	ldr	x8, [x20]
100812fe0:     	subs	x8, x8, #0x1
100812fe4:     	str	x8, [x20]
100812fe8:     	b.ne	0x100812ffc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1130>
100812fec:     	mov	x0, x20
100812ff0:     	ldr	x8, [x20, #0x8]
100812ff4:     	ldr	x8, [x8, #0x30]
100812ff8:     	blr	x8
100812ffc:     	mov	x24, #0x0               ; =0
100813000:     	mov	x20, #0x0               ; =0
100813004:     	mov	x10, #0x0               ; =0
100813008:     	mov	x22, #0x0               ; =0
10081300c:     	mov	x9, #0x0                ; =0
100813010:     	mov	x13, #0x0               ; =0
100813014:     	b	0x100813274 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x13a8>
100813018:     	ldr	x2, [x28, #0x160]
10081301c:     	mov	x0, x21
100813020:     	ldr	x1, [sp, #0x88]
100813024:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100813028:     	mov	x20, x0
10081302c:     	cbz	x0, 0x100813130 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1264>
100813030:     	mov	w8, #0x54               ; =84
100813034:     	str	w8, [x23, #0x28]
100813038:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10081303c:     	ldr	x2, [x8, #0x220]
100813040:     	mov	x0, x21
100813044:     	mov	x1, x20
100813048:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10081304c:     	mov	x26, x0
100813050:     	ldr	x8, [x20]
100813054:     	subs	x8, x8, #0x1
100813058:     	str	x8, [x20]
10081305c:     	b.ne	0x100813070 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x11a4>
100813060:     	ldr	x8, [x20, #0x8]
100813064:     	ldr	x8, [x8, #0x30]
100813068:     	mov	x0, x20
10081306c:     	blr	x8
100813070:     	cbz	x26, 0x100813280 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x13b4>
100813074:     	mov	x0, x26
100813078:     	bl	0x10081078c <_CHECK_IF_TRUE>
10081307c:     	cmp	w0, #0x1
100813080:     	b.eq	0x10081340c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1540>
100813084:     	cmn	w0, #0x1
100813088:     	b.ne	0x100813414 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1548>
10081308c:     	ldr	q0, [x21, #0x60]
100813090:     	stur	q0, [x29, #-0xa0]
100813094:     	ldr	x8, [x21, #0x70]
100813098:     	stur	x8, [x29, #-0x90]
10081309c:     	stp	xzr, xzr, [x21, #0x68]
1008130a0:     	str	xzr, [x21, #0x60]
1008130a4:     	ldr	x8, [x26]
1008130a8:     	subs	x8, x8, #0x1
1008130ac:     	str	x8, [x26]
1008130b0:     	b.ne	0x1008130c4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x11f8>
1008130b4:     	mov	x0, x26
1008130b8:     	ldr	x8, [x26, #0x8]
1008130bc:     	ldr	x8, [x8, #0x30]
1008130c0:     	blr	x8
1008130c4:     	mov	x24, #0x0               ; =0
1008130c8:     	mov	x20, #0x0               ; =0
1008130cc:     	mov	x10, #0x0               ; =0
1008130d0:     	mov	x22, #0x0               ; =0
1008130d4:     	mov	x9, #0x0                ; =0
1008130d8:     	mov	x13, #0x0               ; =0
1008130dc:     	b	0x1008132b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x13e4>
1008130e0:     	mov	x20, #0x0               ; =0
1008130e4:     	b	0x1008130ec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1220>
1008130e8:     	mov	x24, #0x0               ; =0
1008130ec:     	mov	x10, #0x0               ; =0
1008130f0:     	mov	x22, #0x0               ; =0
1008130f4:     	mov	x9, #0x0                ; =0
1008130f8:     	mov	x13, #0x0               ; =0
1008130fc:     	ldr	q0, [x21, #0x60]
100813100:     	stur	q0, [x29, #-0xa0]
100813104:     	ldr	x8, [x21, #0x70]
100813108:     	stur	x8, [x29, #-0x90]
10081310c:     	stp	xzr, xzr, [x21, #0x68]
100813110:     	str	xzr, [x21, #0x60]
100813114:     	mov	w25, #0x49              ; =73
100813118:     	ldr	x0, [sp, #0x68]
10081311c:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>
100813120:     	mov	x24, #0x0               ; =0
100813124:     	mov	x20, #0x0               ; =0
100813128:     	mov	x10, #0x0               ; =0
10081312c:     	b	0x100813254 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1388>
100813130:     	mov	x24, #0x0               ; =0
100813134:     	b	0x100813288 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x13bc>
100813138:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10081313c:     	ldr	x2, [x8, #0x1e0]
100813140:     	mov	x0, x21
100813144:     	mov	x1, x25
100813148:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10081314c:     	mov	x20, x0
100813150:     	cbz	x0, 0x100813510 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1644>
100813154:     	ldr	x2, [x28, #0x160]
100813158:     	mov	x0, x21
10081315c:     	ldr	x1, [sp, #0x88]
100813160:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100813164:     	cbz	x0, 0x100813598 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x16cc>
100813168:     	mov	x24, x0
10081316c:     	mov	w8, #0x4a               ; =74
100813170:     	str	w8, [x23, #0x28]
100813174:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813178:     	ldr	x2, [x8, #0x1e8]
10081317c:     	mov	x0, x21
100813180:     	mov	x1, x24
100813184:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100813188:     	mov	x25, x0
10081318c:     	ldr	x8, [x24]
100813190:     	subs	x8, x8, #0x1
100813194:     	str	x8, [x24]
100813198:     	b.ne	0x1008131ac <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x12e0>
10081319c:     	ldr	x8, [x24, #0x8]
1008131a0:     	ldr	x8, [x8, #0x30]
1008131a4:     	mov	x0, x24
1008131a8:     	blr	x8
1008131ac:     	cbz	x25, 0x100813608 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x173c>
1008131b0:     	mov	w8, #0x4a               ; =74
1008131b4:     	ldp	x9, x0, [sp, #0x78]
1008131b8:     	str	w8, [x9, #0x28]
1008131bc:     	mov	x1, x20
1008131c0:     	mov	x2, x25
1008131c4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1008131c8:     	mov	x24, x0
1008131cc:     	ldr	x8, [x20]
1008131d0:     	subs	x8, x8, #0x1
1008131d4:     	str	x8, [x20]
1008131d8:     	b.eq	0x100813874 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x19a8>
1008131dc:     	ldr	x8, [x25]
1008131e0:     	subs	x8, x8, #0x1
1008131e4:     	str	x8, [x25]
1008131e8:     	b.eq	0x100813894 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x19c8>
1008131ec:     	cbz	x24, 0x1008138a8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x19dc>
1008131f0:     	mov	w8, #0x4a               ; =74
1008131f4:     	ldp	x9, x0, [sp, #0x78]
1008131f8:     	str	w8, [x9, #0x28]
1008131fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100813200:     	ldr	x8, [x8, #0x188]
100813204:     	ldr	x1, [x8]
100813208:     	mov	x2, x24
10081320c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100813210:     	mov	x20, x0
100813214:     	ldr	x8, [x24]
100813218:     	subs	x8, x8, #0x1
10081321c:     	str	x8, [x24]
100813220:     	b.ne	0x100813234 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1368>
100813224:     	ldr	x8, [x24, #0x8]
100813228:     	ldr	x8, [x8, #0x30]
10081322c:     	mov	x0, x24
100813230:     	blr	x8
100813234:     	stur	x20, [x29, #-0xa0]
100813238:     	sub	x1, x29, #0xa0
10081323c:     	ldr	x0, [sp, #0x80]
100813240:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100813244:     	b	0x100813644 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1778>
100813248:     	mov	x24, #0x0               ; =0
10081324c:     	mov	x10, #0x0               ; =0
100813250:     	mov	x22, #0x0               ; =0
100813254:     	mov	x9, #0x0                ; =0
100813258:     	mov	x13, #0x0               ; =0
10081325c:     	ldr	q0, [x21, #0x60]
100813260:     	stur	q0, [x29, #-0xa0]
100813264:     	ldr	x8, [x21, #0x70]
100813268:     	stur	x8, [x29, #-0x90]
10081326c:     	stp	xzr, xzr, [x21, #0x68]
100813270:     	str	xzr, [x21, #0x60]
100813274:     	mov	w25, #0x4c              ; =76
100813278:     	ldr	x0, [sp, #0x68]
10081327c:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>
100813280:     	mov	x24, #0x0               ; =0
100813284:     	mov	x20, #0x0               ; =0
100813288:     	mov	x10, #0x0               ; =0
10081328c:     	mov	x22, #0x0               ; =0
100813290:     	mov	x9, #0x0                ; =0
100813294:     	mov	x13, #0x0               ; =0
100813298:     	ldr	q0, [x21, #0x60]
10081329c:     	stur	q0, [x29, #-0xa0]
1008132a0:     	ldr	x8, [x21, #0x70]
1008132a4:     	stur	x8, [x29, #-0x90]
1008132a8:     	stp	xzr, xzr, [x21, #0x68]
1008132ac:     	str	xzr, [x21, #0x60]
1008132b0:     	mov	w25, #0x54              ; =84
1008132b4:     	ldr	x0, [sp, #0x68]
1008132b8:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>
1008132bc:     	str	x20, [sp, #0x60]
1008132c0:     	b	0x1008132f4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1428>
1008132c4:     	ldr	x8, [x20]
1008132c8:     	subs	x8, x8, #0x1
1008132cc:     	str	x8, [x20]
1008132d0:     	b.ne	0x1008132e4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1418>
1008132d4:     	mov	x0, x20
1008132d8:     	ldr	x8, [x20, #0x8]
1008132dc:     	ldr	x8, [x8, #0x30]
1008132e0:     	blr	x8
1008132e4:     	mov	x0, x21
1008132e8:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1008132ec:     	str	x0, [sp, #0x60]
1008132f0:     	ldr	x25, [sp, #0x70]
1008132f4:     	ldr	x2, [x26, #0x20]
1008132f8:     	mov	x0, x21
1008132fc:     	mov	x1, x25
100813300:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100813304:     	mov	x22, x0
100813308:     	cbz	x0, 0x100813540 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1674>
10081330c:     	mov	x0, x22
100813310:     	bl	0x10081078c <_CHECK_IF_TRUE>
100813314:     	cmn	w0, #0x1
100813318:     	b.eq	0x1008135b4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x16e8>
10081331c:     	mov	x25, x0
100813320:     	ldr	x8, [x22]
100813324:     	subs	x8, x8, #0x1
100813328:     	str	x8, [x22]
10081332c:     	b.ne	0x100813340 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1474>
100813330:     	ldr	x8, [x22, #0x8]
100813334:     	ldr	x8, [x8, #0x30]
100813338:     	mov	x0, x22
10081333c:     	blr	x8
100813340:     	cbz	w25, 0x100813668 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x179c>
100813344:     	ldr	x2, [x28, #0x160]
100813348:     	ldr	x0, [sp, #0x80]
10081334c:     	ldr	x1, [sp, #0x60]
100813350:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100813354:     	cbz	x0, 0x1008133f8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x152c>
100813358:     	mov	x25, x0
10081335c:     	mov	w8, #0x4d               ; =77
100813360:     	ldp	x9, x0, [sp, #0x78]
100813364:     	str	w8, [x9, #0x28]
100813368:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10081336c:     	ldr	x2, [x8, #0x150]
100813370:     	mov	x1, x25
100813374:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100813378:     	mov	x22, x0
10081337c:     	ldr	x8, [x25]
100813380:     	subs	x8, x8, #0x1
100813384:     	str	x8, [x25]
100813388:     	b.ne	0x10081339c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x14d0>
10081338c:     	ldr	x8, [x25, #0x8]
100813390:     	ldr	x8, [x8, #0x30]
100813394:     	mov	x0, x25
100813398:     	blr	x8
10081339c:     	cbz	x22, 0x1008138ec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1a20>
1008133a0:     	ldr	x2, [x26, #0x20]
1008133a4:     	ldr	x0, [sp, #0x80]
1008133a8:     	ldr	x1, [sp, #0x70]
1008133ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008133b0:     	cbz	x0, 0x1008135b4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x16e8>
1008133b4:     	mov	x25, x0
1008133b8:     	mov	x0, x22
1008133bc:     	mov	x1, x25
1008133c0:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
1008133c4:     	mov	x26, x0
1008133c8:     	ldr	x8, [x22]
1008133cc:     	subs	x8, x8, #0x1
1008133d0:     	str	x8, [x22]
1008133d4:     	b.eq	0x100813a88 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1bbc>
1008133d8:     	ldr	x8, [x25]
1008133dc:     	subs	x8, x8, #0x1
1008133e0:     	str	x8, [x25]
1008133e4:     	b.eq	0x100813aa8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1bdc>
1008133e8:     	cmp	w26, #0x1
1008133ec:     	b.eq	0x100813ac0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1bf4>
1008133f0:     	cmn	w26, #0x1
1008133f4:     	b.ne	0x100813668 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x179c>
1008133f8:     	mov	x24, #0x0               ; =0
1008133fc:     	mov	x20, #0x0               ; =0
100813400:     	mov	x10, #0x0               ; =0
100813404:     	mov	x22, #0x0               ; =0
100813408:     	b	0x1008138f8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1a2c>
10081340c:     	mov	x23, x27
100813410:     	b	0x100813444 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1578>
100813414:     	mov	x23, x27
100813418:     	ldr	x8, [x26]
10081341c:     	subs	x8, x8, #0x1
100813420:     	str	x8, [x26]
100813424:     	b.ne	0x100813438 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x156c>
100813428:     	mov	x0, x26
10081342c:     	ldr	x8, [x26, #0x8]
100813430:     	ldr	x8, [x8, #0x30]
100813434:     	blr	x8
100813438:     	mov	x0, x21
10081343c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100813440:     	mov	x26, x0
100813444:     	ldr	x2, [x28, #0x160]
100813448:     	mov	x0, x21
10081344c:     	ldr	x1, [sp, #0x88]
100813450:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100813454:     	mov	x24, x0
100813458:     	cbz	x0, 0x10081356c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x16a0>
10081345c:     	mov	w8, #0x55               ; =85
100813460:     	ldr	x9, [sp, #0x78]
100813464:     	str	w8, [x9, #0x28]
100813468:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10081346c:     	ldr	x2, [x8, #0x228]
100813470:     	mov	x0, x21
100813474:     	mov	x1, x24
100813478:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10081347c:     	mov	x20, x0
100813480:     	ldr	x8, [x24]
100813484:     	subs	x8, x8, #0x1
100813488:     	str	x8, [x24]
10081348c:     	b.ne	0x1008134a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x15d4>
100813490:     	ldr	x8, [x24, #0x8]
100813494:     	ldr	x8, [x8, #0x30]
100813498:     	mov	x0, x24
10081349c:     	blr	x8
1008134a0:     	cbz	x20, 0x100813838 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x196c>
1008134a4:     	mov	x0, x20
1008134a8:     	bl	0x10081078c <_CHECK_IF_TRUE>
1008134ac:     	cmp	w0, #0x1
1008134b0:     	b.eq	0x1008137e0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1914>
1008134b4:     	cmn	w0, #0x1
1008134b8:     	b.ne	0x10081371c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1850>
1008134bc:     	ldr	x9, [sp, #0x80]
1008134c0:     	ldr	q0, [x9, #0x60]
1008134c4:     	stur	q0, [x29, #-0xa0]
1008134c8:     	ldr	x8, [x9, #0x70]
1008134cc:     	stur	x8, [x29, #-0x90]
1008134d0:     	stp	xzr, xzr, [x9, #0x68]
1008134d4:     	str	xzr, [x9, #0x60]
1008134d8:     	ldr	x8, [x20]
1008134dc:     	subs	x8, x8, #0x1
1008134e0:     	str	x8, [x20]
1008134e4:     	b.ne	0x1008134f8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x162c>
1008134e8:     	ldr	x8, [x20, #0x8]
1008134ec:     	ldr	x8, [x8, #0x30]
1008134f0:     	mov	x0, x20
1008134f4:     	blr	x8
1008134f8:     	mov	x24, #0x0               ; =0
1008134fc:     	mov	x20, #0x0               ; =0
100813500:     	mov	x10, #0x0               ; =0
100813504:     	mov	x22, #0x0               ; =0
100813508:     	mov	x13, #0x0               ; =0
10081350c:     	b	0x100813864 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1998>
100813510:     	mov	x24, #0x0               ; =0
100813514:     	mov	x10, #0x0               ; =0
100813518:     	mov	x22, #0x0               ; =0
10081351c:     	mov	x9, #0x0                ; =0
100813520:     	mov	x13, #0x0               ; =0
100813524:     	ldr	q0, [x21, #0x60]
100813528:     	stur	q0, [x29, #-0xa0]
10081352c:     	ldr	x8, [x21, #0x70]
100813530:     	stur	x8, [x29, #-0x90]
100813534:     	stp	xzr, xzr, [x21, #0x68]
100813538:     	str	xzr, [x21, #0x60]
10081353c:     	b	0x10081365c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1790>
100813540:     	mov	x24, #0x0               ; =0
100813544:     	mov	x20, #0x0               ; =0
100813548:     	mov	x10, #0x0               ; =0
10081354c:     	mov	x9, #0x0                ; =0
100813550:     	ldr	q0, [x21, #0x60]
100813554:     	stur	q0, [x29, #-0xa0]
100813558:     	ldr	x8, [x21, #0x70]
10081355c:     	stur	x8, [x29, #-0x90]
100813560:     	stp	xzr, xzr, [x21, #0x68]
100813564:     	str	xzr, [x21, #0x60]
100813568:     	b	0x100813918 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1a4c>
10081356c:     	mov	x20, #0x0               ; =0
100813570:     	mov	x10, #0x0               ; =0
100813574:     	mov	x22, #0x0               ; =0
100813578:     	mov	x13, #0x0               ; =0
10081357c:     	ldr	q0, [x21, #0x60]
100813580:     	stur	q0, [x29, #-0xa0]
100813584:     	ldr	x8, [x21, #0x70]
100813588:     	stur	x8, [x29, #-0x90]
10081358c:     	stp	xzr, xzr, [x21, #0x68]
100813590:     	str	xzr, [x21, #0x60]
100813594:     	b	0x100813864 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1998>
100813598:     	ldr	q0, [x21, #0x60]
10081359c:     	stur	q0, [x29, #-0xa0]
1008135a0:     	ldr	x8, [x21, #0x70]
1008135a4:     	stur	x8, [x29, #-0x90]
1008135a8:     	stp	xzr, xzr, [x21, #0x68]
1008135ac:     	str	xzr, [x21, #0x60]
1008135b0:     	b	0x100813624 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1758>
1008135b4:     	ldr	x9, [sp, #0x80]
1008135b8:     	ldr	q0, [x9, #0x60]
1008135bc:     	stur	q0, [x29, #-0xa0]
1008135c0:     	ldr	x8, [x9, #0x70]
1008135c4:     	stur	x8, [x29, #-0x90]
1008135c8:     	stp	xzr, xzr, [x9, #0x68]
1008135cc:     	str	xzr, [x9, #0x60]
1008135d0:     	ldr	x8, [x22]
1008135d4:     	subs	x8, x8, #0x1
1008135d8:     	str	x8, [x22]
1008135dc:     	b.ne	0x1008135f0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1724>
1008135e0:     	ldr	x8, [x22, #0x8]
1008135e4:     	ldr	x8, [x8, #0x30]
1008135e8:     	mov	x0, x22
1008135ec:     	blr	x8
1008135f0:     	mov	x24, #0x0               ; =0
1008135f4:     	mov	x20, #0x0               ; =0
1008135f8:     	mov	x10, #0x0               ; =0
1008135fc:     	mov	x22, #0x0               ; =0
100813600:     	mov	x9, #0x0                ; =0
100813604:     	b	0x100813918 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1a4c>
100813608:     	ldr	x9, [sp, #0x80]
10081360c:     	ldr	q0, [x9, #0x60]
100813610:     	stur	q0, [x29, #-0xa0]
100813614:     	ldr	x8, [x9, #0x70]
100813618:     	stur	x8, [x29, #-0x90]
10081361c:     	stp	xzr, xzr, [x9, #0x68]
100813620:     	str	xzr, [x9, #0x60]
100813624:     	ldr	x8, [x20]
100813628:     	subs	x8, x8, #0x1
10081362c:     	str	x8, [x20]
100813630:     	b.ne	0x100813644 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1778>
100813634:     	ldr	x8, [x20, #0x8]
100813638:     	ldr	x8, [x8, #0x30]
10081363c:     	mov	x0, x20
100813640:     	blr	x8
100813644:     	mov	x24, #0x0               ; =0
100813648:     	mov	x20, #0x0               ; =0
10081364c:     	mov	x10, #0x0               ; =0
100813650:     	mov	x22, #0x0               ; =0
100813654:     	mov	x9, #0x0                ; =0
100813658:     	mov	x13, #0x0               ; =0
10081365c:     	mov	w25, #0x4a              ; =74
100813660:     	ldr	x0, [sp, #0x68]
100813664:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>
100813668:     	ldr	x2, [x28, #0x160]
10081366c:     	ldr	x0, [sp, #0x80]
100813670:     	ldr	x1, [sp, #0x60]
100813674:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100813678:     	cbz	x0, 0x100813708 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x183c>
10081367c:     	mov	x25, x0
100813680:     	mov	w8, #0x4f               ; =79
100813684:     	ldp	x9, x0, [sp, #0x78]
100813688:     	str	w8, [x9, #0x28]
10081368c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813690:     	ldr	x2, [x8, #0x200]
100813694:     	mov	x1, x25
100813698:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10081369c:     	mov	x22, x0
1008136a0:     	ldr	x8, [x25]
1008136a4:     	subs	x8, x8, #0x1
1008136a8:     	str	x8, [x25]
1008136ac:     	b.ne	0x1008136c0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x17f4>
1008136b0:     	ldr	x8, [x25, #0x8]
1008136b4:     	ldr	x8, [x8, #0x30]
1008136b8:     	mov	x0, x25
1008136bc:     	blr	x8
1008136c0:     	cbz	x22, 0x10081392c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1a60>
1008136c4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008136c8:     	ldr	x1, [x8, #0x208]
1008136cc:     	mov	x0, x22
1008136d0:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
1008136d4:     	mov	x25, x0
1008136d8:     	ldr	x8, [x22]
1008136dc:     	subs	x8, x8, #0x1
1008136e0:     	str	x8, [x22]
1008136e4:     	b.ne	0x1008136f8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x182c>
1008136e8:     	ldr	x8, [x22, #0x8]
1008136ec:     	ldr	x8, [x8, #0x30]
1008136f0:     	mov	x0, x22
1008136f4:     	blr	x8
1008136f8:     	cmp	w25, #0x1
1008136fc:     	b.eq	0x100813af0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1c24>
100813700:     	cmn	w25, #0x1
100813704:     	b.ne	0x100813c00 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1d34>
100813708:     	mov	x24, #0x0               ; =0
10081370c:     	mov	x20, #0x0               ; =0
100813710:     	mov	x10, #0x0               ; =0
100813714:     	mov	x22, #0x0               ; =0
100813718:     	b	0x100813938 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1a6c>
10081371c:     	ldr	x8, [x20]
100813720:     	subs	x8, x8, #0x1
100813724:     	str	x8, [x20]
100813728:     	b.ne	0x10081373c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1870>
10081372c:     	ldr	x8, [x20, #0x8]
100813730:     	ldr	x8, [x8, #0x30]
100813734:     	mov	x0, x20
100813738:     	blr	x8
10081373c:     	ldr	x2, [x28, #0x160]
100813740:     	ldr	x0, [sp, #0x80]
100813744:     	mov	x1, x26
100813748:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10081374c:     	mov	x24, x0
100813750:     	cbz	x0, 0x100813924 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1a58>
100813754:     	mov	w8, #0x55               ; =85
100813758:     	ldp	x9, x0, [sp, #0x78]
10081375c:     	str	w8, [x9, #0x28]
100813760:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813764:     	ldr	x2, [x8, #0x150]
100813768:     	mov	x1, x24
10081376c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100813770:     	mov	x20, x0
100813774:     	ldr	x8, [x24]
100813778:     	subs	x8, x8, #0x1
10081377c:     	str	x8, [x24]
100813780:     	b.ne	0x100813794 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x18c8>
100813784:     	ldr	x8, [x24, #0x8]
100813788:     	ldr	x8, [x8, #0x30]
10081378c:     	mov	x0, x24
100813790:     	blr	x8
100813794:     	cbz	x20, 0x100813838 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x196c>
100813798:     	mov	x0, x20
10081379c:     	bl	0x10081078c <_CHECK_IF_TRUE>
1008137a0:     	cmp	w0, #0x1
1008137a4:     	b.eq	0x1008137e0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1914>
1008137a8:     	cmn	w0, #0x1
1008137ac:     	b.eq	0x1008134bc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x15f0>
1008137b0:     	ldr	x8, [x20]
1008137b4:     	subs	x8, x8, #0x1
1008137b8:     	str	x8, [x20]
1008137bc:     	b.ne	0x1008137d0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1904>
1008137c0:     	ldr	x8, [x20, #0x8]
1008137c4:     	ldr	x8, [x8, #0x30]
1008137c8:     	mov	x0, x20
1008137cc:     	blr	x8
1008137d0:     	ldr	x20, [x28, #0x48]
1008137d4:     	ldr	x8, [x20]
1008137d8:     	add	x8, x8, #0x1
1008137dc:     	str	x8, [x20]
1008137e0:     	mov	x0, x20
1008137e4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1008137e8:     	mov	x22, x0
1008137ec:     	ldr	x8, [x20]
1008137f0:     	subs	x8, x8, #0x1
1008137f4:     	str	x8, [x20]
1008137f8:     	b.ne	0x10081380c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1940>
1008137fc:     	ldr	x8, [x20, #0x8]
100813800:     	ldr	x8, [x8, #0x30]
100813804:     	mov	x0, x20
100813808:     	blr	x8
10081380c:     	cbz	x22, 0x1008138dc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1a10>
100813810:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813814:     	ldr	x0, [x8, #0x230]
100813818:     	ldr	x1, [sp, #0x68]
10081381c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100813820:     	cmp	w0, #0x1
100813824:     	b.eq	0x100813960 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1a94>
100813828:     	cmn	w0, #0x1
10081382c:     	b.ne	0x100813a00 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1b34>
100813830:     	mov	x24, #0x0               ; =0
100813834:     	b	0x100813a58 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1b8c>
100813838:     	mov	x24, #0x0               ; =0
10081383c:     	mov	x10, #0x0               ; =0
100813840:     	mov	x22, #0x0               ; =0
100813844:     	mov	x13, #0x0               ; =0
100813848:     	ldr	x9, [sp, #0x80]
10081384c:     	ldr	q0, [x9, #0x60]
100813850:     	stur	q0, [x29, #-0xa0]
100813854:     	ldr	x8, [x9, #0x70]
100813858:     	stur	x8, [x29, #-0x90]
10081385c:     	stp	xzr, xzr, [x9, #0x68]
100813860:     	str	xzr, [x9, #0x60]
100813864:     	mov	w25, #0x55              ; =85
100813868:     	ldr	x0, [sp, #0x68]
10081386c:     	mov	x9, x26
100813870:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>
100813874:     	ldr	x8, [x20, #0x8]
100813878:     	ldr	x8, [x8, #0x30]
10081387c:     	mov	x0, x20
100813880:     	blr	x8
100813884:     	ldr	x8, [x25]
100813888:     	subs	x8, x8, #0x1
10081388c:     	str	x8, [x25]
100813890:     	b.ne	0x1008131ec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1320>
100813894:     	ldr	x8, [x25, #0x8]
100813898:     	ldr	x8, [x8, #0x30]
10081389c:     	mov	x0, x25
1008138a0:     	blr	x8
1008138a4:     	cbnz	x24, 0x1008131f0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1324>
1008138a8:     	mov	x20, #0x0               ; =0
1008138ac:     	mov	x10, #0x0               ; =0
1008138b0:     	mov	x22, #0x0               ; =0
1008138b4:     	mov	x9, #0x0                ; =0
1008138b8:     	mov	x13, #0x0               ; =0
1008138bc:     	ldr	x12, [sp, #0x80]
1008138c0:     	ldr	q0, [x12, #0x60]
1008138c4:     	stur	q0, [x29, #-0xa0]
1008138c8:     	ldr	x8, [x12, #0x70]
1008138cc:     	stur	x8, [x29, #-0x90]
1008138d0:     	stp	xzr, xzr, [x12, #0x68]
1008138d4:     	str	xzr, [x12, #0x60]
1008138d8:     	b	0x10081365c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1790>
1008138dc:     	mov	x24, #0x0               ; =0
1008138e0:     	mov	x20, #0x0               ; =0
1008138e4:     	mov	x10, #0x0               ; =0
1008138e8:     	b	0x100813844 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1978>
1008138ec:     	mov	x24, #0x0               ; =0
1008138f0:     	mov	x20, #0x0               ; =0
1008138f4:     	mov	x10, #0x0               ; =0
1008138f8:     	mov	x9, #0x0                ; =0
1008138fc:     	ldr	x12, [sp, #0x80]
100813900:     	ldr	q0, [x12, #0x60]
100813904:     	stur	q0, [x29, #-0xa0]
100813908:     	ldr	x8, [x12, #0x70]
10081390c:     	stur	x8, [x29, #-0x90]
100813910:     	stp	xzr, xzr, [x12, #0x68]
100813914:     	str	xzr, [x12, #0x60]
100813918:     	mov	w25, #0x4d              ; =77
10081391c:     	ldp	x13, x0, [sp, #0x60]
100813920:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>
100813924:     	mov	x20, #0x0               ; =0
100813928:     	b	0x10081383c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1970>
10081392c:     	mov	x24, #0x0               ; =0
100813930:     	mov	x20, #0x0               ; =0
100813934:     	mov	x10, #0x0               ; =0
100813938:     	mov	x9, #0x0                ; =0
10081393c:     	ldr	x12, [sp, #0x80]
100813940:     	ldr	q0, [x12, #0x60]
100813944:     	stur	q0, [x29, #-0xa0]
100813948:     	ldr	x8, [x12, #0x70]
10081394c:     	stur	x8, [x29, #-0x90]
100813950:     	stp	xzr, xzr, [x12, #0x68]
100813954:     	str	xzr, [x12, #0x60]
100813958:     	mov	w25, #0x4f              ; =79
10081395c:     	b	0x10081391c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1a50>
100813960:     	ldr	x2, [x28, #0x160]
100813964:     	ldr	x0, [sp, #0x80]
100813968:     	mov	x1, x26
10081396c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100813970:     	mov	x24, x0
100813974:     	cbz	x0, 0x100813a58 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1b8c>
100813978:     	mov	w8, #0x56               ; =86
10081397c:     	ldp	x9, x0, [sp, #0x78]
100813980:     	str	w8, [x9, #0x28]
100813984:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813988:     	ldr	x2, [x8, #0x238]
10081398c:     	mov	x1, x24
100813990:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100813994:     	mov	x20, x0
100813998:     	ldr	x8, [x24]
10081399c:     	subs	x8, x8, #0x1
1008139a0:     	str	x8, [x24]
1008139a4:     	b.ne	0x1008139b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1aec>
1008139a8:     	ldr	x8, [x24, #0x8]
1008139ac:     	ldr	x8, [x8, #0x30]
1008139b0:     	mov	x0, x24
1008139b4:     	blr	x8
1008139b8:     	cbz	x20, 0x100813d84 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1eb8>
1008139bc:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008139c0:     	ldr	x1, [x8, #0x240]
1008139c4:     	mov	x0, x20
1008139c8:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
1008139cc:     	mov	x24, x0
1008139d0:     	ldr	x8, [x20]
1008139d4:     	subs	x8, x8, #0x1
1008139d8:     	str	x8, [x20]
1008139dc:     	b.ne	0x1008139f0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1b24>
1008139e0:     	ldr	x8, [x20, #0x8]
1008139e4:     	ldr	x8, [x8, #0x30]
1008139e8:     	mov	x0, x20
1008139ec:     	blr	x8
1008139f0:     	cmp	w24, #0x1
1008139f4:     	b.eq	0x100813dfc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1f30>
1008139f8:     	cmn	w24, #0x1
1008139fc:     	b.eq	0x100813830 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1964>
100813a00:     	mov	x27, #0x0               ; =0
100813a04:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813a08:     	ldr	x1, [x8, #0x298]
100813a0c:     	ldr	x0, [sp, #0x68]
100813a10:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100813a14:     	cmp	w0, #0x1
100813a18:     	b.eq	0x100814014 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2148>
100813a1c:     	cmn	w0, #0x1
100813a20:     	b.ne	0x100813c68 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1d9c>
100813a24:     	mov	x24, #0x0               ; =0
100813a28:     	mov	x20, #0x0               ; =0
100813a2c:     	mov	x13, #0x0               ; =0
100813a30:     	ldr	x9, [sp, #0x80]
100813a34:     	ldr	q0, [x9, #0x60]
100813a38:     	stur	q0, [x29, #-0xa0]
100813a3c:     	ldr	x8, [x9, #0x70]
100813a40:     	stur	x8, [x29, #-0x90]
100813a44:     	stp	xzr, xzr, [x9, #0x68]
100813a48:     	str	xzr, [x9, #0x60]
100813a4c:     	mov	w25, #0x62              ; =98
100813a50:     	mov	x10, x27
100813a54:     	b	0x100813868 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x199c>
100813a58:     	mov	x20, #0x0               ; =0
100813a5c:     	mov	x10, #0x0               ; =0
100813a60:     	mov	x13, #0x0               ; =0
100813a64:     	ldr	x9, [sp, #0x80]
100813a68:     	ldr	q0, [x9, #0x60]
100813a6c:     	stur	q0, [x29, #-0xa0]
100813a70:     	ldr	x8, [x9, #0x70]
100813a74:     	stur	x8, [x29, #-0x90]
100813a78:     	stp	xzr, xzr, [x9, #0x68]
100813a7c:     	str	xzr, [x9, #0x60]
100813a80:     	mov	w25, #0x56              ; =86
100813a84:     	b	0x100813868 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x199c>
100813a88:     	ldr	x8, [x22, #0x8]
100813a8c:     	ldr	x8, [x8, #0x30]
100813a90:     	mov	x0, x22
100813a94:     	blr	x8
100813a98:     	ldr	x8, [x25]
100813a9c:     	subs	x8, x8, #0x1
100813aa0:     	str	x8, [x25]
100813aa4:     	b.ne	0x1008133e8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x151c>
100813aa8:     	ldr	x8, [x25, #0x8]
100813aac:     	ldr	x8, [x8, #0x30]
100813ab0:     	mov	x0, x25
100813ab4:     	blr	x8
100813ab8:     	cmp	w26, #0x1
100813abc:     	b.ne	0x1008133f0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1524>
100813ac0:     	mov	x24, #0x0               ; =0
100813ac4:     	mov	x20, #0x0               ; =0
100813ac8:     	mov	x28, #0x0               ; =0
100813acc:     	mov	x27, #0x0               ; =0
100813ad0:     	mov	x26, #0x0               ; =0
100813ad4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813ad8:     	ldr	x0, [x8, #0x1b8]
100813adc:     	ldr	x8, [x0]
100813ae0:     	add	x8, x8, #0x1
100813ae4:     	str	x8, [x0]
100813ae8:     	ldr	x21, [sp, #0x80]
100813aec:     	b	0x100812d54 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xe88>
100813af0:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813af4:     	ldr	x2, [x8, #0x1e0]
100813af8:     	ldr	x0, [sp, #0x80]
100813afc:     	ldr	x1, [sp, #0x70]
100813b00:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100813b04:     	mov	x22, x0
100813b08:     	cbz	x0, 0x100813d18 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1e4c>
100813b0c:     	ldr	x2, [x28, #0x160]
100813b10:     	ldr	x0, [sp, #0x80]
100813b14:     	ldr	x1, [sp, #0x60]
100813b18:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100813b1c:     	cbz	x0, 0x100813cc0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1df4>
100813b20:     	mov	x25, x0
100813b24:     	mov	w8, #0x50               ; =80
100813b28:     	ldp	x9, x0, [sp, #0x78]
100813b2c:     	str	w8, [x9, #0x28]
100813b30:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813b34:     	ldr	x2, [x8, #0x1e8]
100813b38:     	mov	x1, x25
100813b3c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100813b40:     	mov	x26, x0
100813b44:     	ldr	x8, [x25]
100813b48:     	subs	x8, x8, #0x1
100813b4c:     	str	x8, [x25]
100813b50:     	b.ne	0x100813b64 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1c98>
100813b54:     	ldr	x8, [x25, #0x8]
100813b58:     	ldr	x8, [x8, #0x30]
100813b5c:     	mov	x0, x25
100813b60:     	blr	x8
100813b64:     	cbz	x26, 0x100813cc0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1df4>
100813b68:     	mov	w8, #0x50               ; =80
100813b6c:     	ldp	x9, x0, [sp, #0x78]
100813b70:     	str	w8, [x9, #0x28]
100813b74:     	mov	x1, x22
100813b78:     	mov	x2, x26
100813b7c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100813b80:     	mov	x25, x0
100813b84:     	ldr	x8, [x22]
100813b88:     	subs	x8, x8, #0x1
100813b8c:     	str	x8, [x22]
100813b90:     	b.eq	0x100814180 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x22b4>
100813b94:     	ldr	x8, [x26]
100813b98:     	subs	x8, x8, #0x1
100813b9c:     	str	x8, [x26]
100813ba0:     	b.eq	0x1008141a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x22d4>
100813ba4:     	cbz	x25, 0x1008141b4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x22e8>
100813ba8:     	mov	w8, #0x50               ; =80
100813bac:     	ldp	x9, x0, [sp, #0x78]
100813bb0:     	str	w8, [x9, #0x28]
100813bb4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100813bb8:     	ldr	x8, [x8, #0x188]
100813bbc:     	ldr	x1, [x8]
100813bc0:     	mov	x2, x25
100813bc4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100813bc8:     	mov	x22, x0
100813bcc:     	ldr	x8, [x25]
100813bd0:     	subs	x8, x8, #0x1
100813bd4:     	str	x8, [x25]
100813bd8:     	b.ne	0x100813bec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1d20>
100813bdc:     	ldr	x8, [x25, #0x8]
100813be0:     	ldr	x8, [x8, #0x30]
100813be4:     	mov	x0, x25
100813be8:     	blr	x8
100813bec:     	stur	x22, [x29, #-0xa0]
100813bf0:     	sub	x1, x29, #0xa0
100813bf4:     	ldr	x0, [sp, #0x80]
100813bf8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100813bfc:     	b	0x100813cfc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1e30>
100813c00:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813c04:     	ldr	x2, [x8, #0x30]
100813c08:     	ldr	x0, [sp, #0x80]
100813c0c:     	ldr	x1, [sp, #0x70]
100813c10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100813c14:     	mov	x22, x0
100813c18:     	cbz	x0, 0x100813d4c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1e80>
100813c1c:     	mov	x0, x22
100813c20:     	bl	0x10081078c <_CHECK_IF_TRUE>
100813c24:     	mov	x25, x0
100813c28:     	ldr	x8, [x22]
100813c2c:     	subs	x8, x8, #0x1
100813c30:     	str	x8, [x22]
100813c34:     	b.ne	0x100813c48 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1d7c>
100813c38:     	ldr	x8, [x22, #0x8]
100813c3c:     	ldr	x8, [x8, #0x30]
100813c40:     	mov	x0, x22
100813c44:     	blr	x8
100813c48:     	cbz	w25, 0x100813d8c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1ec0>
100813c4c:     	cmn	w25, #0x1
100813c50:     	b.ne	0x100813ddc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1f10>
100813c54:     	mov	x24, #0x0               ; =0
100813c58:     	mov	x20, #0x0               ; =0
100813c5c:     	mov	x10, #0x0               ; =0
100813c60:     	mov	x22, #0x0               ; =0
100813c64:     	b	0x100813d58 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1e8c>
100813c68:     	mov	x24, #0x0               ; =0
100813c6c:     	str	x27, [sp, #0x58]
100813c70:     	ldr	x8, [sp, #0x80]
100813c74:     	ldr	x0, [x8, #0x38]
100813c78:     	bl	0x10080d018 <_popFrameStack>
100813c7c:     	mov	x20, #0x0               ; =0
100813c80:     	str	xzr, [sp, #0x60]
100813c84:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813c88:     	ldr	x0, [x8, #0x1b8]
100813c8c:     	ldr	x8, [x0]
100813c90:     	add	x8, x8, #0x1
100813c94:     	str	x8, [x0]
100813c98:     	ldp	x9, x25, [sp, #0x68]
100813c9c:     	mov	x27, x22
100813ca0:     	ldr	x28, [sp, #0x58]
100813ca4:     	ldr	x10, [sp, #0x88]
100813ca8:     	ldr	x8, [x10]
100813cac:     	subs	x8, x8, #0x1
100813cb0:     	str	x8, [x10]
100813cb4:     	mov	x21, x0
100813cb8:     	b.ne	0x100812e0c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xf40>
100813cbc:     	b	0x100812df0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xf24>
100813cc0:     	ldr	x9, [sp, #0x80]
100813cc4:     	ldr	q0, [x9, #0x60]
100813cc8:     	stur	q0, [x29, #-0xa0]
100813ccc:     	ldr	x8, [x9, #0x70]
100813cd0:     	stur	x8, [x29, #-0x90]
100813cd4:     	stp	xzr, xzr, [x9, #0x68]
100813cd8:     	str	xzr, [x9, #0x60]
100813cdc:     	ldr	x8, [x22]
100813ce0:     	subs	x8, x8, #0x1
100813ce4:     	str	x8, [x22]
100813ce8:     	b.ne	0x100813cfc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1e30>
100813cec:     	ldr	x8, [x22, #0x8]
100813cf0:     	ldr	x8, [x8, #0x30]
100813cf4:     	mov	x0, x22
100813cf8:     	blr	x8
100813cfc:     	mov	x24, #0x0               ; =0
100813d00:     	mov	x20, #0x0               ; =0
100813d04:     	mov	x10, #0x0               ; =0
100813d08:     	mov	x22, #0x0               ; =0
100813d0c:     	mov	x9, #0x0                ; =0
100813d10:     	mov	w25, #0x50              ; =80
100813d14:     	b	0x10081391c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1a50>
100813d18:     	mov	x24, #0x0               ; =0
100813d1c:     	mov	x20, #0x0               ; =0
100813d20:     	mov	x10, #0x0               ; =0
100813d24:     	mov	x9, #0x0                ; =0
100813d28:     	ldr	x12, [sp, #0x80]
100813d2c:     	ldr	q0, [x12, #0x60]
100813d30:     	stur	q0, [x29, #-0xa0]
100813d34:     	ldr	x8, [x12, #0x70]
100813d38:     	stur	x8, [x29, #-0x90]
100813d3c:     	stp	xzr, xzr, [x12, #0x68]
100813d40:     	str	xzr, [x12, #0x60]
100813d44:     	mov	w25, #0x50              ; =80
100813d48:     	b	0x10081391c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1a50>
100813d4c:     	mov	x24, #0x0               ; =0
100813d50:     	mov	x20, #0x0               ; =0
100813d54:     	mov	x10, #0x0               ; =0
100813d58:     	mov	x9, #0x0                ; =0
100813d5c:     	ldr	x12, [sp, #0x80]
100813d60:     	ldr	q0, [x12, #0x60]
100813d64:     	stur	q0, [x29, #-0xa0]
100813d68:     	ldr	x8, [x12, #0x70]
100813d6c:     	stur	x8, [x29, #-0x90]
100813d70:     	stp	xzr, xzr, [x12, #0x68]
100813d74:     	str	xzr, [x12, #0x60]
100813d78:     	mov	w25, #0x51              ; =81
100813d7c:     	b	0x10081391c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1a50>
100813d80:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100813d84:     	mov	x24, #0x0               ; =0
100813d88:     	b	0x100813a5c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1b90>
100813d8c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813d90:     	ldr	x2, [x8, #0x210]
100813d94:     	mov	w25, #0x52              ; =82
100813d98:     	ldp	x8, x20, [sp, #0x78]
100813d9c:     	str	w25, [x8, #0x28]
100813da0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100813da4:     	ldr	x8, [x8, #0x188]
100813da8:     	ldr	x1, [x8]
100813dac:     	mov	x0, x20
100813db0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100813db4:     	stur	x0, [x29, #-0xa0]
100813db8:     	sub	x1, x29, #0xa0
100813dbc:     	mov	x0, x20
100813dc0:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100813dc4:     	mov	x24, #0x0               ; =0
100813dc8:     	mov	x20, #0x0               ; =0
100813dcc:     	mov	x10, #0x0               ; =0
100813dd0:     	mov	x22, #0x0               ; =0
100813dd4:     	mov	x9, #0x0                ; =0
100813dd8:     	b	0x10081391c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1a50>
100813ddc:     	mov	x24, #0x0               ; =0
100813de0:     	mov	x20, #0x0               ; =0
100813de4:     	mov	x28, #0x0               ; =0
100813de8:     	mov	x27, #0x0               ; =0
100813dec:     	mov	x26, #0x0               ; =0
100813df0:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813df4:     	ldr	x0, [x8, #0x218]
100813df8:     	b	0x100813adc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1c10>
100813dfc:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813e00:     	ldr	x2, [x8, #0x28]
100813e04:     	ldr	x0, [sp, #0x80]
100813e08:     	ldr	x1, [sp, #0x70]
100813e0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100813e10:     	mov	x24, x0
100813e14:     	cbz	x0, 0x1008142f4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2428>
100813e18:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813e1c:     	ldr	x2, [x8, #0x248]
100813e20:     	ldr	x0, [sp, #0x80]
100813e24:     	mov	x1, x24
100813e28:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100813e2c:     	mov	x20, x0
100813e30:     	ldr	x8, [x24]
100813e34:     	subs	x8, x8, #0x1
100813e38:     	str	x8, [x24]
100813e3c:     	b.ne	0x100813e50 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1f84>
100813e40:     	ldr	x8, [x24, #0x8]
100813e44:     	ldr	x8, [x8, #0x30]
100813e48:     	mov	x0, x24
100813e4c:     	blr	x8
100813e50:     	cbz	x20, 0x100814260 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2394>
100813e54:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813e58:     	ldr	x1, [x8, #0x250]
100813e5c:     	ldr	x21, [sp, #0x80]
100813e60:     	mov	x0, x21
100813e64:     	bl	0x10240e0dc <_DICT_COPY>
100813e68:     	mov	x24, x0
100813e6c:     	mov	w8, #0x57               ; =87
100813e70:     	ldr	x9, [sp, #0x78]
100813e74:     	str	w8, [x9, #0x28]
100813e78:     	stp	x22, x0, [x29, #-0x80]
100813e7c:     	sub	x2, x29, #0x80
100813e80:     	mov	x0, x21
100813e84:     	mov	x1, x20
100813e88:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100813e8c:     	str	x0, [sp, #0x58]
100813e90:     	ldr	x8, [x20]
100813e94:     	subs	x8, x8, #0x1
100813e98:     	str	x8, [x20]
100813e9c:     	b.eq	0x1008142b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x23ec>
100813ea0:     	ldr	x8, [x24]
100813ea4:     	subs	x8, x8, #0x1
100813ea8:     	str	x8, [x24]
100813eac:     	b.eq	0x1008142d8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x240c>
100813eb0:     	ldr	x8, [sp, #0x58]
100813eb4:     	cbz	x8, 0x1008142f0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2424>
100813eb8:     	ldr	x2, [x28, #0x160]
100813ebc:     	ldr	x0, [sp, #0x80]
100813ec0:     	mov	x1, x26
100813ec4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100813ec8:     	mov	x24, x0
100813ecc:     	cbz	x0, 0x1008143c4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x24f8>
100813ed0:     	mov	w8, #0x58               ; =88
100813ed4:     	ldp	x9, x0, [sp, #0x78]
100813ed8:     	str	w8, [x9, #0x28]
100813edc:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813ee0:     	ldr	x2, [x8, #0x258]
100813ee4:     	mov	x1, x24
100813ee8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100813eec:     	mov	x20, x0
100813ef0:     	ldr	x8, [x24]
100813ef4:     	subs	x8, x8, #0x1
100813ef8:     	str	x8, [x24]
100813efc:     	b.ne	0x100813f10 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2044>
100813f00:     	ldr	x8, [x24, #0x8]
100813f04:     	ldr	x8, [x8, #0x30]
100813f08:     	mov	x0, x24
100813f0c:     	blr	x8
100813f10:     	cbz	x20, 0x1008143cc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2500>
100813f14:     	ldr	x8, [x20]
100813f18:     	subs	x8, x8, #0x1
100813f1c:     	str	x8, [x20]
100813f20:     	b.ne	0x100813f34 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2068>
100813f24:     	ldr	x8, [x20, #0x8]
100813f28:     	ldr	x8, [x8, #0x30]
100813f2c:     	mov	x0, x20
100813f30:     	blr	x8
100813f34:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100813f38:     	ldr	x8, [x8, #0x388]
100813f3c:     	cmp	x20, x8
100813f40:     	b.eq	0x100813fd8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x210c>
100813f44:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813f48:     	ldr	x2, [x8, #0x260]
100813f4c:     	ldr	x0, [sp, #0x80]
100813f50:     	mov	x1, x26
100813f54:     	bl	0x10080f3fc <_LOOKUP_SUBSCRIPT>
100813f58:     	mov	x24, x0
100813f5c:     	cbz	x0, 0x1008145b4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x26e8>
100813f60:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813f64:     	ldr	x1, [x8, #0x268]
100813f68:     	mov	x0, x24
100813f6c:     	bl	0x102430d3c <_RICH_COMPARE_EQ_OBJECT_OBJECT_UNICODE>
100813f70:     	mov	x20, x0
100813f74:     	ldr	x8, [x24]
100813f78:     	subs	x8, x8, #0x1
100813f7c:     	str	x8, [x24]
100813f80:     	b.ne	0x100813f94 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x20c8>
100813f84:     	ldr	x8, [x24, #0x8]
100813f88:     	ldr	x8, [x8, #0x30]
100813f8c:     	mov	x0, x24
100813f90:     	blr	x8
100813f94:     	cbz	x20, 0x10081448c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x25c0>
100813f98:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813f9c:     	ldr	x2, [x8, #0x270]
100813fa0:     	ldr	x0, [sp, #0x80]
100813fa4:     	ldr	x1, [sp, #0x58]
100813fa8:     	mov	x3, x20
100813fac:     	bl	0x10080f664 <_SET_SUBSCRIPT>
100813fb0:     	mov	x24, x0
100813fb4:     	ldr	x8, [x20]
100813fb8:     	subs	x8, x8, #0x1
100813fbc:     	str	x8, [x20]
100813fc0:     	b.ne	0x100813fd4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2108>
100813fc4:     	ldr	x8, [x20, #0x8]
100813fc8:     	ldr	x8, [x8, #0x30]
100813fcc:     	mov	x0, x20
100813fd0:     	blr	x8
100813fd4:     	tbz	w24, #0x0, 0x1008145b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x26e4>
100813fd8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100813fdc:     	ldr	x1, [x8, #0x278]
100813fe0:     	ldr	x0, [sp, #0x68]
100813fe4:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100813fe8:     	cmp	w0, #0x1
100813fec:     	b.eq	0x10081442c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2560>
100813ff0:     	cmn	w0, #0x1
100813ff4:     	b.eq	0x100814480 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x25b4>
100813ff8:     	ldr	x27, [sp, #0x58]
100813ffc:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100814000:     	ldr	x1, [x8, #0x298]
100814004:     	ldr	x0, [sp, #0x68]
100814008:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10081400c:     	cmp	w0, #0x1
100814010:     	b.ne	0x100813a1c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1b50>
100814014:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100814018:     	ldr	x2, [x8, #0x28]
10081401c:     	ldr	x0, [sp, #0x80]
100814020:     	ldr	x1, [sp, #0x70]
100814024:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100814028:     	mov	x24, x0
10081402c:     	cbz	x0, 0x100814204 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2338>
100814030:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100814034:     	ldr	x2, [x8, #0x248]
100814038:     	ldr	x0, [sp, #0x80]
10081403c:     	mov	x1, x24
100814040:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100814044:     	mov	x20, x0
100814048:     	ldr	x8, [x24]
10081404c:     	subs	x8, x8, #0x1
100814050:     	str	x8, [x24]
100814054:     	b.ne	0x100814068 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x219c>
100814058:     	ldr	x8, [x24, #0x8]
10081405c:     	ldr	x8, [x8, #0x30]
100814060:     	mov	x0, x24
100814064:     	blr	x8
100814068:     	cbz	x20, 0x100814178 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x22ac>
10081406c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100814070:     	ldr	x1, [x8, #0x250]
100814074:     	ldr	x21, [sp, #0x80]
100814078:     	mov	x0, x21
10081407c:     	bl	0x10240e0dc <_DICT_COPY>
100814080:     	mov	x24, x0
100814084:     	mov	w8, #0x63               ; =99
100814088:     	ldr	x9, [sp, #0x78]
10081408c:     	str	w8, [x9, #0x28]
100814090:     	stp	x22, x0, [x29, #-0x80]
100814094:     	sub	x2, x29, #0x80
100814098:     	mov	x0, x21
10081409c:     	mov	x1, x20
1008140a0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1008140a4:     	str	x0, [sp, #0x58]
1008140a8:     	ldr	x8, [x20]
1008140ac:     	subs	x8, x8, #0x1
1008140b0:     	str	x8, [x20]
1008140b4:     	b.eq	0x1008141c8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x22fc>
1008140b8:     	ldr	x8, [x24]
1008140bc:     	subs	x8, x8, #0x1
1008140c0:     	str	x8, [x24]
1008140c4:     	b.eq	0x1008141e8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x231c>
1008140c8:     	ldr	x8, [sp, #0x58]
1008140cc:     	cbz	x8, 0x100814200 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2334>
1008140d0:     	cbz	x27, 0x1008140f4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2228>
1008140d4:     	ldr	x8, [x27]
1008140d8:     	subs	x8, x8, #0x1
1008140dc:     	str	x8, [x27]
1008140e0:     	b.ne	0x1008140f4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2228>
1008140e4:     	ldr	x8, [x27, #0x8]
1008140e8:     	ldr	x8, [x8, #0x30]
1008140ec:     	mov	x0, x27
1008140f0:     	blr	x8
1008140f4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008140f8:     	ldr	x2, [x8, #0x270]
1008140fc:     	ldr	x0, [sp, #0x80]
100814100:     	ldr	x1, [sp, #0x58]
100814104:     	bl	0x10080f3fc <_LOOKUP_SUBSCRIPT>
100814108:     	mov	x20, x0
10081410c:     	cbz	x0, 0x100814234 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2368>
100814110:     	mov	x0, x20
100814114:     	bl	0x10081078c <_CHECK_IF_TRUE>
100814118:     	cmn	w0, #0x1
10081411c:     	b.eq	0x100814268 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x239c>
100814120:     	mov	x24, x0
100814124:     	ldr	x8, [x20]
100814128:     	subs	x8, x8, #0x1
10081412c:     	str	x8, [x20]
100814130:     	b.ne	0x100814144 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2278>
100814134:     	ldr	x8, [x20, #0x8]
100814138:     	ldr	x8, [x8, #0x30]
10081413c:     	mov	x0, x20
100814140:     	blr	x8
100814144:     	cbz	w24, 0x100814324 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2458>
100814148:     	mov	x24, #0x0               ; =0
10081414c:     	mov	x20, #0x0               ; =0
100814150:     	str	xzr, [sp, #0x60]
100814154:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100814158:     	ldr	x0, [x8, #0x1b8]
10081415c:     	ldr	x8, [x0]
100814160:     	add	x8, x8, #0x1
100814164:     	str	x8, [x0]
100814168:     	mov	x27, x22
10081416c:     	ldr	x28, [sp, #0x58]
100814170:     	ldr	x21, [sp, #0x80]
100814174:     	b	0x100812d54 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xe88>
100814178:     	mov	x24, #0x0               ; =0
10081417c:     	b	0x100814208 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x233c>
100814180:     	ldr	x8, [x22, #0x8]
100814184:     	ldr	x8, [x8, #0x30]
100814188:     	mov	x0, x22
10081418c:     	blr	x8
100814190:     	ldr	x8, [x26]
100814194:     	subs	x8, x8, #0x1
100814198:     	str	x8, [x26]
10081419c:     	b.ne	0x100813ba4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1cd8>
1008141a0:     	ldr	x8, [x26, #0x8]
1008141a4:     	ldr	x8, [x8, #0x30]
1008141a8:     	mov	x0, x26
1008141ac:     	blr	x8
1008141b0:     	cbnz	x25, 0x100813ba8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1cdc>
1008141b4:     	mov	x24, #0x0               ; =0
1008141b8:     	mov	x20, #0x0               ; =0
1008141bc:     	mov	x10, #0x0               ; =0
1008141c0:     	mov	x22, #0x0               ; =0
1008141c4:     	b	0x100813d24 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1e58>
1008141c8:     	ldr	x8, [x20, #0x8]
1008141cc:     	ldr	x8, [x8, #0x30]
1008141d0:     	mov	x0, x20
1008141d4:     	blr	x8
1008141d8:     	ldr	x8, [x24]
1008141dc:     	subs	x8, x8, #0x1
1008141e0:     	str	x8, [x24]
1008141e4:     	b.ne	0x1008140c8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x21fc>
1008141e8:     	ldr	x8, [x24, #0x8]
1008141ec:     	ldr	x8, [x8, #0x30]
1008141f0:     	mov	x0, x24
1008141f4:     	blr	x8
1008141f8:     	ldr	x8, [sp, #0x58]
1008141fc:     	cbnz	x8, 0x1008140d0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2204>
100814200:     	mov	x24, #0x0               ; =0
100814204:     	mov	x20, #0x0               ; =0
100814208:     	mov	x13, #0x0               ; =0
10081420c:     	ldr	x9, [sp, #0x80]
100814210:     	ldr	q0, [x9, #0x60]
100814214:     	stur	q0, [x29, #-0xa0]
100814218:     	ldr	x8, [x9, #0x70]
10081421c:     	stur	x8, [x29, #-0x90]
100814220:     	stp	xzr, xzr, [x9, #0x68]
100814224:     	str	xzr, [x9, #0x60]
100814228:     	mov	w25, #0x63              ; =99
10081422c:     	mov	x10, x27
100814230:     	b	0x100813868 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x199c>
100814234:     	mov	x24, #0x0               ; =0
100814238:     	mov	x13, #0x0               ; =0
10081423c:     	ldr	x9, [sp, #0x80]
100814240:     	ldr	q0, [x9, #0x60]
100814244:     	stur	q0, [x29, #-0xa0]
100814248:     	ldr	x8, [x9, #0x70]
10081424c:     	stur	x8, [x29, #-0x90]
100814250:     	stp	xzr, xzr, [x9, #0x68]
100814254:     	str	xzr, [x9, #0x60]
100814258:     	mov	w25, #0x64              ; =100
10081425c:     	b	0x1008146a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27d4>
100814260:     	mov	x24, #0x0               ; =0
100814264:     	b	0x1008142f8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x242c>
100814268:     	ldr	x9, [sp, #0x80]
10081426c:     	ldr	q0, [x9, #0x60]
100814270:     	stur	q0, [x29, #-0xa0]
100814274:     	ldr	x8, [x9, #0x70]
100814278:     	stur	x8, [x29, #-0x90]
10081427c:     	stp	xzr, xzr, [x9, #0x68]
100814280:     	str	xzr, [x9, #0x60]
100814284:     	ldr	x8, [x20]
100814288:     	subs	x8, x8, #0x1
10081428c:     	str	x8, [x20]
100814290:     	b.ne	0x1008142a4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x23d8>
100814294:     	ldr	x8, [x20, #0x8]
100814298:     	ldr	x8, [x8, #0x30]
10081429c:     	mov	x0, x20
1008142a0:     	blr	x8
1008142a4:     	mov	x24, #0x0               ; =0
1008142a8:     	mov	x20, #0x0               ; =0
1008142ac:     	mov	x13, #0x0               ; =0
1008142b0:     	mov	w25, #0x64              ; =100
1008142b4:     	b	0x1008146a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27d4>
1008142b8:     	ldr	x8, [x20, #0x8]
1008142bc:     	ldr	x8, [x8, #0x30]
1008142c0:     	mov	x0, x20
1008142c4:     	blr	x8
1008142c8:     	ldr	x8, [x24]
1008142cc:     	subs	x8, x8, #0x1
1008142d0:     	str	x8, [x24]
1008142d4:     	b.ne	0x100813eb0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1fe4>
1008142d8:     	ldr	x8, [x24, #0x8]
1008142dc:     	ldr	x8, [x8, #0x30]
1008142e0:     	mov	x0, x24
1008142e4:     	blr	x8
1008142e8:     	ldr	x8, [sp, #0x58]
1008142ec:     	cbnz	x8, 0x100813eb8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1fec>
1008142f0:     	mov	x24, #0x0               ; =0
1008142f4:     	mov	x20, #0x0               ; =0
1008142f8:     	mov	x10, #0x0               ; =0
1008142fc:     	mov	x13, #0x0               ; =0
100814300:     	ldr	x9, [sp, #0x80]
100814304:     	ldr	q0, [x9, #0x60]
100814308:     	stur	q0, [x29, #-0xa0]
10081430c:     	ldr	x8, [x9, #0x70]
100814310:     	stur	x8, [x29, #-0x90]
100814314:     	stp	xzr, xzr, [x9, #0x68]
100814318:     	str	xzr, [x9, #0x60]
10081431c:     	mov	w25, #0x57              ; =87
100814320:     	b	0x100813868 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x199c>
100814324:     	ldr	x2, [x28, #0x160]
100814328:     	ldp	x0, x1, [sp, #0x80]
10081432c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100814330:     	mov	x20, x0
100814334:     	cbz	x0, 0x1008143f8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x252c>
100814338:     	mov	w8, #0x66               ; =102
10081433c:     	ldp	x9, x0, [sp, #0x78]
100814340:     	str	w8, [x9, #0x28]
100814344:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100814348:     	ldr	x2, [x8, #0x2a0]
10081434c:     	mov	x1, x20
100814350:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100814354:     	mov	x24, x0
100814358:     	ldr	x8, [x20]
10081435c:     	subs	x8, x8, #0x1
100814360:     	str	x8, [x20]
100814364:     	b.ne	0x100814378 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x24ac>
100814368:     	ldr	x8, [x20, #0x8]
10081436c:     	ldr	x8, [x8, #0x30]
100814370:     	mov	x0, x20
100814374:     	blr	x8
100814378:     	cbz	x24, 0x100814400 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2534>
10081437c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100814380:     	ldr	x1, [x1, #0x2c0]
100814384:     	mov	x0, x24
100814388:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10081438c:     	cbz	w0, 0x100813c70 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x1da4>
100814390:     	cmn	w0, #0x1
100814394:     	b.ne	0x100814494 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x25c8>
100814398:     	mov	x20, #0x0               ; =0
10081439c:     	mov	x13, #0x0               ; =0
1008143a0:     	ldr	x9, [sp, #0x80]
1008143a4:     	ldr	q0, [x9, #0x60]
1008143a8:     	stur	q0, [x29, #-0xa0]
1008143ac:     	ldr	x8, [x9, #0x70]
1008143b0:     	stur	x8, [x29, #-0x90]
1008143b4:     	stp	xzr, xzr, [x9, #0x68]
1008143b8:     	str	xzr, [x9, #0x60]
1008143bc:     	mov	w25, #0x67              ; =103
1008143c0:     	b	0x1008146a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27d4>
1008143c4:     	mov	x20, #0x0               ; =0
1008143c8:     	b	0x1008143d0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2504>
1008143cc:     	mov	x24, #0x0               ; =0
1008143d0:     	mov	x13, #0x0               ; =0
1008143d4:     	ldr	x9, [sp, #0x80]
1008143d8:     	ldr	q0, [x9, #0x60]
1008143dc:     	stur	q0, [x29, #-0xa0]
1008143e0:     	ldr	x8, [x9, #0x70]
1008143e4:     	stur	x8, [x29, #-0x90]
1008143e8:     	stp	xzr, xzr, [x9, #0x68]
1008143ec:     	str	xzr, [x9, #0x60]
1008143f0:     	mov	w25, #0x58              ; =88
1008143f4:     	b	0x1008146a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27d4>
1008143f8:     	mov	x24, #0x0               ; =0
1008143fc:     	b	0x100814404 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2538>
100814400:     	mov	x20, #0x0               ; =0
100814404:     	mov	x13, #0x0               ; =0
100814408:     	ldr	x9, [sp, #0x80]
10081440c:     	ldr	q0, [x9, #0x60]
100814410:     	stur	q0, [x29, #-0xa0]
100814414:     	ldr	x8, [x9, #0x70]
100814418:     	stur	x8, [x29, #-0x90]
10081441c:     	stp	xzr, xzr, [x9, #0x68]
100814420:     	str	xzr, [x9, #0x60]
100814424:     	mov	w25, #0x66              ; =102
100814428:     	b	0x1008146a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27d4>
10081442c:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100814430:     	ldr	x2, [x8, #0x270]
100814434:     	ldr	x0, [sp, #0x80]
100814438:     	ldr	x1, [sp, #0x58]
10081443c:     	bl	0x10080f3fc <_LOOKUP_SUBSCRIPT>
100814440:     	mov	x20, x0
100814444:     	cbz	x0, 0x100814678 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27ac>
100814448:     	mov	x0, x20
10081444c:     	bl	0x10081078c <_CHECK_IF_TRUE>
100814450:     	mov	x24, x0
100814454:     	ldr	x8, [x20]
100814458:     	subs	x8, x8, #0x1
10081445c:     	str	x8, [x20]
100814460:     	b.ne	0x100814474 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x25a8>
100814464:     	ldr	x8, [x20, #0x8]
100814468:     	ldr	x8, [x8, #0x30]
10081446c:     	mov	x0, x20
100814470:     	blr	x8
100814474:     	cbz	w24, 0x1008146b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27e4>
100814478:     	cmn	w24, #0x1
10081447c:     	b.ne	0x100813ff8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x212c>
100814480:     	mov	x24, #0x0               ; =0
100814484:     	mov	x20, #0x0               ; =0
100814488:     	b	0x10081467c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27b0>
10081448c:     	mov	x24, #0x0               ; =0
100814490:     	b	0x1008145b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x26ec>
100814494:     	ldr	x1, [sp, #0x58]
100814498:     	ldr	x8, [x1]
10081449c:     	add	x8, x8, #0x1
1008144a0:     	str	x8, [x1]
1008144a4:     	adrp	x25, 0x102605000 <__MergedGlobals.78+0xd8>
1008144a8:     	ldr	x2, [x25, #0x180]
1008144ac:     	ldr	x0, [sp, #0x80]
1008144b0:     	bl	0x10080f3fc <_LOOKUP_SUBSCRIPT>
1008144b4:     	mov	x20, x0
1008144b8:     	cbz	x0, 0x1008145e0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2714>
1008144bc:     	stur	x20, [x29, #-0x80]
1008144c0:     	sub	x0, x29, #0x80
1008144c4:     	mov	x1, x24
1008144c8:     	bl	0x10257ac60 <_INPLACE_OPERATION_ADD_OBJECT_OBJECT>
1008144cc:     	tbz	w0, #0x0, 0x1008145e0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2714>
1008144d0:     	ldur	x20, [x29, #-0x80]
1008144d4:     	ldr	x2, [x25, #0x180]
1008144d8:     	ldr	x0, [sp, #0x80]
1008144dc:     	ldr	x1, [sp, #0x58]
1008144e0:     	mov	x3, x20
1008144e4:     	bl	0x10080f664 <_SET_SUBSCRIPT>
1008144e8:     	tbz	w0, #0x0, 0x1008145e0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2714>
1008144ec:     	ldr	x9, [sp, #0x58]
1008144f0:     	ldr	x8, [x9]
1008144f4:     	subs	x8, x8, #0x1
1008144f8:     	str	x8, [x9]
1008144fc:     	b.ne	0x100814510 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2644>
100814500:     	ldr	x0, [sp, #0x58]
100814504:     	ldr	x8, [x0, #0x8]
100814508:     	ldr	x8, [x8, #0x30]
10081450c:     	blr	x8
100814510:     	ldr	x8, [x20]
100814514:     	subs	x8, x8, #0x1
100814518:     	str	x8, [x20]
10081451c:     	b.ne	0x100814530 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2664>
100814520:     	ldr	x8, [x20, #0x8]
100814524:     	ldr	x8, [x8, #0x30]
100814528:     	mov	x0, x20
10081452c:     	blr	x8
100814530:     	adrp	x25, 0x102605000 <__MergedGlobals.78+0xd8>
100814534:     	ldr	x2, [x25, #0x30]
100814538:     	ldr	x0, [sp, #0x80]
10081453c:     	ldr	x1, [sp, #0x70]
100814540:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100814544:     	mov	x20, x0
100814548:     	cbz	x0, 0x100814850 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2984>
10081454c:     	mov	x0, x20
100814550:     	bl	0x10081078c <_CHECK_IF_TRUE>
100814554:     	cmp	w0, #0x1
100814558:     	b.eq	0x1008147c4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x28f8>
10081455c:     	cmn	w0, #0x1
100814560:     	b.ne	0x100814778 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x28ac>
100814564:     	ldr	x9, [sp, #0x80]
100814568:     	ldr	q0, [x9, #0x60]
10081456c:     	stur	q0, [x29, #-0xa0]
100814570:     	ldr	x8, [x9, #0x70]
100814574:     	stur	x8, [x29, #-0x90]
100814578:     	stp	xzr, xzr, [x9, #0x68]
10081457c:     	str	xzr, [x9, #0x60]
100814580:     	ldr	x8, [x20]
100814584:     	subs	x8, x8, #0x1
100814588:     	str	x8, [x20]
10081458c:     	b.ne	0x1008145a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x26d4>
100814590:     	ldr	x8, [x20, #0x8]
100814594:     	ldr	x8, [x8, #0x30]
100814598:     	mov	x0, x20
10081459c:     	blr	x8
1008145a0:     	mov	x20, #0x0               ; =0
1008145a4:     	mov	x13, #0x0               ; =0
1008145a8:     	mov	w25, #0x69              ; =105
1008145ac:     	b	0x1008146a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27d4>
1008145b0:     	mov	x24, #0x0               ; =0
1008145b4:     	mov	x20, #0x0               ; =0
1008145b8:     	mov	x13, #0x0               ; =0
1008145bc:     	ldr	x9, [sp, #0x80]
1008145c0:     	ldr	q0, [x9, #0x60]
1008145c4:     	stur	q0, [x29, #-0xa0]
1008145c8:     	ldr	x8, [x9, #0x70]
1008145cc:     	stur	x8, [x29, #-0x90]
1008145d0:     	stp	xzr, xzr, [x9, #0x68]
1008145d4:     	str	xzr, [x9, #0x60]
1008145d8:     	mov	w25, #0x59              ; =89
1008145dc:     	b	0x1008146a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27d4>
1008145e0:     	ldr	x9, [sp, #0x80]
1008145e4:     	ldr	q0, [x9, #0x60]
1008145e8:     	stur	q0, [x29, #-0xa0]
1008145ec:     	ldr	x8, [x9, #0x70]
1008145f0:     	stur	x8, [x29, #-0x90]
1008145f4:     	stp	xzr, xzr, [x9, #0x68]
1008145f8:     	str	xzr, [x9, #0x60]
1008145fc:     	ldur	q0, [x29, #-0xa0]
100814600:     	stur	q0, [x29, #-0x80]
100814604:     	stur	x8, [x29, #-0x70]
100814608:     	stp	xzr, xzr, [x29, #-0x98]
10081460c:     	stur	xzr, [x29, #-0xa0]
100814610:     	ldr	x9, [sp, #0x58]
100814614:     	ldr	x8, [x9]
100814618:     	subs	x8, x8, #0x1
10081461c:     	str	x8, [x9]
100814620:     	b.ne	0x100814634 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2768>
100814624:     	ldr	x0, [sp, #0x58]
100814628:     	ldr	x8, [x0, #0x8]
10081462c:     	ldr	x8, [x8, #0x30]
100814630:     	blr	x8
100814634:     	cbz	x20, 0x100814658 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x278c>
100814638:     	ldr	x8, [x20]
10081463c:     	subs	x8, x8, #0x1
100814640:     	str	x8, [x20]
100814644:     	b.ne	0x100814658 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x278c>
100814648:     	ldr	x8, [x20, #0x8]
10081464c:     	ldr	x8, [x8, #0x30]
100814650:     	mov	x0, x20
100814654:     	blr	x8
100814658:     	mov	x20, #0x0               ; =0
10081465c:     	mov	x13, #0x0               ; =0
100814660:     	ldur	q0, [x29, #-0x80]
100814664:     	stur	q0, [x29, #-0xa0]
100814668:     	ldur	x8, [x29, #-0x70]
10081466c:     	stur	x8, [x29, #-0x90]
100814670:     	mov	w25, #0x68              ; =104
100814674:     	b	0x1008146a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27d4>
100814678:     	mov	x24, #0x0               ; =0
10081467c:     	mov	x13, #0x0               ; =0
100814680:     	ldr	x9, [sp, #0x80]
100814684:     	ldr	q0, [x9, #0x60]
100814688:     	stur	q0, [x29, #-0xa0]
10081468c:     	ldr	x8, [x9, #0x70]
100814690:     	stur	x8, [x29, #-0x90]
100814694:     	stp	xzr, xzr, [x9, #0x68]
100814698:     	str	xzr, [x9, #0x60]
10081469c:     	mov	w25, #0x5a              ; =90
1008146a0:     	ldr	x0, [sp, #0x68]
1008146a4:     	mov	x9, x26
1008146a8:     	ldr	x10, [sp, #0x58]
1008146ac:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>
1008146b0:     	ldr	x2, [x28, #0x160]
1008146b4:     	ldr	x0, [sp, #0x80]
1008146b8:     	mov	x1, x26
1008146bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008146c0:     	mov	x20, x0
1008146c4:     	cbz	x0, 0x100814954 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2a88>
1008146c8:     	mov	w8, #0x5b               ; =91
1008146cc:     	ldp	x9, x0, [sp, #0x78]
1008146d0:     	str	w8, [x9, #0x28]
1008146d4:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008146d8:     	ldr	x2, [x8, #0x280]
1008146dc:     	mov	x1, x20
1008146e0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1008146e4:     	mov	x24, x0
1008146e8:     	ldr	x8, [x20]
1008146ec:     	subs	x8, x8, #0x1
1008146f0:     	str	x8, [x20]
1008146f4:     	b.ne	0x100814708 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x283c>
1008146f8:     	ldr	x8, [x20, #0x8]
1008146fc:     	ldr	x8, [x8, #0x30]
100814700:     	mov	x0, x20
100814704:     	blr	x8
100814708:     	cbz	x24, 0x100814770 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x28a4>
10081470c:     	mov	x0, x24
100814710:     	bl	0x10081078c <_CHECK_IF_TRUE>
100814714:     	cmp	w0, #0x1
100814718:     	b.eq	0x1008148a8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x29dc>
10081471c:     	cmn	w0, #0x1
100814720:     	b.ne	0x100814878 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x29ac>
100814724:     	ldr	x9, [sp, #0x80]
100814728:     	ldr	q0, [x9, #0x60]
10081472c:     	stur	q0, [x29, #-0xa0]
100814730:     	ldr	x8, [x9, #0x70]
100814734:     	stur	x8, [x29, #-0x90]
100814738:     	stp	xzr, xzr, [x9, #0x68]
10081473c:     	str	xzr, [x9, #0x60]
100814740:     	ldr	x8, [x24]
100814744:     	subs	x8, x8, #0x1
100814748:     	str	x8, [x24]
10081474c:     	b.ne	0x100814760 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2894>
100814750:     	ldr	x8, [x24, #0x8]
100814754:     	ldr	x8, [x8, #0x30]
100814758:     	mov	x0, x24
10081475c:     	blr	x8
100814760:     	mov	x24, #0x0               ; =0
100814764:     	mov	x20, #0x0               ; =0
100814768:     	mov	x13, #0x0               ; =0
10081476c:     	b	0x100814978 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2aac>
100814770:     	mov	x20, #0x0               ; =0
100814774:     	b	0x100814958 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2a8c>
100814778:     	ldr	x8, [x20]
10081477c:     	subs	x8, x8, #0x1
100814780:     	str	x8, [x20]
100814784:     	b.ne	0x100814798 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x28cc>
100814788:     	ldr	x8, [x20, #0x8]
10081478c:     	ldr	x8, [x8, #0x30]
100814790:     	mov	x0, x20
100814794:     	blr	x8
100814798:     	mov	x0, x24
10081479c:     	bl	0x10081078c <_CHECK_IF_TRUE>
1008147a0:     	cmn	w0, #0x1
1008147a4:     	b.eq	0x10081484c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2980>
1008147a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008147ac:     	ldr	x8, [x8, #0x380]
1008147b0:     	cmp	w0, #0x0
1008147b4:     	csel	x20, x8, x23, eq
1008147b8:     	ldr	x8, [x20]
1008147bc:     	add	x8, x8, #0x1
1008147c0:     	str	x8, [x20]
1008147c4:     	ldr	x2, [x25, #0x30]
1008147c8:     	ldr	x0, [sp, #0x80]
1008147cc:     	ldr	x1, [sp, #0x70]
1008147d0:     	mov	x3, x20
1008147d4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
1008147d8:     	mov	x25, x0
1008147dc:     	ldr	x8, [x20]
1008147e0:     	subs	x8, x8, #0x1
1008147e4:     	str	x8, [x20]
1008147e8:     	b.ne	0x1008147fc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2930>
1008147ec:     	ldr	x8, [x20, #0x8]
1008147f0:     	ldr	x8, [x8, #0x30]
1008147f4:     	mov	x0, x20
1008147f8:     	blr	x8
1008147fc:     	tbz	w25, #0x0, 0x10081484c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2980>
100814800:     	ldr	x21, [sp, #0x80]
100814804:     	mov	x0, x21
100814808:     	mov	w1, #0x2                ; =2
10081480c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100814810:     	mov	x20, #0x0               ; =0
100814814:     	str	xzr, [sp, #0x60]
100814818:     	ldr	x8, [x24]
10081481c:     	add	x8, x8, #0x1
100814820:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100814824:     	ldr	x9, [x9, #0x380]
100814828:     	str	x8, [x24]
10081482c:     	ldr	x8, [x9]
100814830:     	add	x8, x8, #0x1
100814834:     	str	x8, [x9]
100814838:     	str	x24, [x0, #0x18]
10081483c:     	str	x9, [x0, #0x20]
100814840:     	mov	x27, x22
100814844:     	ldr	x28, [sp, #0x58]
100814848:     	b	0x100812d54 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0xe88>
10081484c:     	mov	x20, #0x0               ; =0
100814850:     	mov	x13, #0x0               ; =0
100814854:     	ldr	x9, [sp, #0x80]
100814858:     	ldr	q0, [x9, #0x60]
10081485c:     	stur	q0, [x29, #-0xa0]
100814860:     	ldr	x8, [x9, #0x70]
100814864:     	stur	x8, [x29, #-0x90]
100814868:     	stp	xzr, xzr, [x9, #0x68]
10081486c:     	str	xzr, [x9, #0x60]
100814870:     	mov	w25, #0x69              ; =105
100814874:     	b	0x1008146a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27d4>
100814878:     	ldr	x8, [x24]
10081487c:     	subs	x8, x8, #0x1
100814880:     	str	x8, [x24]
100814884:     	b.ne	0x100814898 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x29cc>
100814888:     	ldr	x8, [x24, #0x8]
10081488c:     	ldr	x8, [x8, #0x30]
100814890:     	mov	x0, x24
100814894:     	blr	x8
100814898:     	ldr	x24, [x28, #0x48]
10081489c:     	ldr	x8, [x24]
1008148a0:     	add	x8, x8, #0x1
1008148a4:     	str	x8, [x24]
1008148a8:     	mov	x0, x24
1008148ac:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1008148b0:     	mov	x20, x0
1008148b4:     	ldr	x8, [x24]
1008148b8:     	subs	x8, x8, #0x1
1008148bc:     	str	x8, [x24]
1008148c0:     	b.ne	0x1008148d4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2a08>
1008148c4:     	ldr	x8, [x24, #0x8]
1008148c8:     	ldr	x8, [x8, #0x30]
1008148cc:     	mov	x0, x24
1008148d0:     	blr	x8
1008148d4:     	cbz	x20, 0x100814954 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2a88>
1008148d8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
1008148dc:     	ldr	x2, [x8, #0x288]
1008148e0:     	ldr	x0, [sp, #0x80]
1008148e4:     	mov	x1, x20
1008148e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008148ec:     	mov	x24, x0
1008148f0:     	cbz	x0, 0x100814a3c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2b70>
1008148f4:     	adrp	x21, 0x102605000 <__MergedGlobals.78+0xd8>
1008148f8:     	ldr	x2, [x21, #0x180]
1008148fc:     	ldr	x0, [sp, #0x80]
100814900:     	ldr	x1, [sp, #0x58]
100814904:     	bl	0x10080f3fc <_LOOKUP_SUBSCRIPT>
100814908:     	cbz	x0, 0x100814980 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2ab4>
10081490c:     	mov	x28, x0
100814910:     	mov	w8, #0x5c               ; =92
100814914:     	ldp	x9, x0, [sp, #0x78]
100814918:     	str	w8, [x9, #0x28]
10081491c:     	mov	x1, x24
100814920:     	mov	x2, x28
100814924:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100814928:     	mov	x25, x0
10081492c:     	ldr	x8, [x24]
100814930:     	subs	x8, x8, #0x1
100814934:     	str	x8, [x24]
100814938:     	b.eq	0x1008149cc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2b00>
10081493c:     	ldr	x8, [x28]
100814940:     	subs	x8, x8, #0x1
100814944:     	str	x8, [x28]
100814948:     	b.eq	0x1008149ec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2b20>
10081494c:     	cbnz	x25, 0x100814a00 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2b34>
100814950:     	b	0x100814a38 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2b6c>
100814954:     	mov	x24, #0x0               ; =0
100814958:     	mov	x13, #0x0               ; =0
10081495c:     	ldr	x9, [sp, #0x80]
100814960:     	ldr	q0, [x9, #0x60]
100814964:     	stur	q0, [x29, #-0xa0]
100814968:     	ldr	x8, [x9, #0x70]
10081496c:     	stur	x8, [x29, #-0x90]
100814970:     	stp	xzr, xzr, [x9, #0x68]
100814974:     	str	xzr, [x9, #0x60]
100814978:     	mov	w25, #0x5b              ; =91
10081497c:     	b	0x1008146a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27d4>
100814980:     	ldr	x9, [sp, #0x80]
100814984:     	ldr	q0, [x9, #0x60]
100814988:     	stur	q0, [x29, #-0xa0]
10081498c:     	ldr	x8, [x9, #0x70]
100814990:     	stur	x8, [x29, #-0x90]
100814994:     	stp	xzr, xzr, [x9, #0x68]
100814998:     	str	xzr, [x9, #0x60]
10081499c:     	ldr	x8, [x24]
1008149a0:     	subs	x8, x8, #0x1
1008149a4:     	str	x8, [x24]
1008149a8:     	b.ne	0x1008149bc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2af0>
1008149ac:     	ldr	x8, [x24, #0x8]
1008149b0:     	ldr	x8, [x8, #0x30]
1008149b4:     	mov	x0, x24
1008149b8:     	blr	x8
1008149bc:     	mov	x24, #0x0               ; =0
1008149c0:     	mov	x13, #0x0               ; =0
1008149c4:     	mov	w25, #0x5c              ; =92
1008149c8:     	b	0x1008146a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27d4>
1008149cc:     	ldr	x8, [x24, #0x8]
1008149d0:     	ldr	x8, [x8, #0x30]
1008149d4:     	mov	x0, x24
1008149d8:     	blr	x8
1008149dc:     	ldr	x8, [x28]
1008149e0:     	subs	x8, x8, #0x1
1008149e4:     	str	x8, [x28]
1008149e8:     	b.ne	0x10081494c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2a80>
1008149ec:     	ldr	x8, [x28, #0x8]
1008149f0:     	ldr	x8, [x8, #0x30]
1008149f4:     	mov	x0, x28
1008149f8:     	blr	x8
1008149fc:     	cbz	x25, 0x100814a38 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2b6c>
100814a00:     	mov	x0, x25
100814a04:     	bl	0x10081078c <_CHECK_IF_TRUE>
100814a08:     	mov	x24, x0
100814a0c:     	ldr	x8, [x25]
100814a10:     	subs	x8, x8, #0x1
100814a14:     	str	x8, [x25]
100814a18:     	b.ne	0x100814a2c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2b60>
100814a1c:     	ldr	x8, [x25, #0x8]
100814a20:     	ldr	x8, [x8, #0x30]
100814a24:     	mov	x0, x25
100814a28:     	blr	x8
100814a2c:     	cbz	w24, 0x100814a64 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2b98>
100814a30:     	cmn	w24, #0x1
100814a34:     	b.ne	0x100814aa8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2bdc>
100814a38:     	mov	x24, #0x0               ; =0
100814a3c:     	mov	x13, #0x0               ; =0
100814a40:     	ldr	x9, [sp, #0x80]
100814a44:     	ldr	q0, [x9, #0x60]
100814a48:     	stur	q0, [x29, #-0xa0]
100814a4c:     	ldr	x8, [x9, #0x70]
100814a50:     	stur	x8, [x29, #-0x90]
100814a54:     	stp	xzr, xzr, [x9, #0x68]
100814a58:     	str	xzr, [x9, #0x60]
100814a5c:     	mov	w25, #0x5c              ; =92
100814a60:     	b	0x1008146a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27d4>
100814a64:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100814a68:     	ldr	x2, [x8, #0x290]
100814a6c:     	mov	w25, #0x5d              ; =93
100814a70:     	ldp	x8, x21, [sp, #0x78]
100814a74:     	str	w25, [x8, #0x28]
100814a78:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100814a7c:     	ldr	x8, [x8, #0x188]
100814a80:     	ldr	x1, [x8]
100814a84:     	mov	x0, x21
100814a88:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100814a8c:     	stur	x0, [x29, #-0xa0]
100814a90:     	sub	x1, x29, #0xa0
100814a94:     	mov	x0, x21
100814a98:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100814a9c:     	mov	x24, #0x0               ; =0
100814aa0:     	mov	x13, #0x0               ; =0
100814aa4:     	b	0x1008146a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27d4>
100814aa8:     	ldr	x2, [x21, #0x180]
100814aac:     	ldr	x0, [sp, #0x80]
100814ab0:     	ldr	x1, [sp, #0x58]
100814ab4:     	bl	0x10080f3fc <_LOOKUP_SUBSCRIPT>
100814ab8:     	cbz	x0, 0x100814bf4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2d28>
100814abc:     	mov	x25, x0
100814ac0:     	ldr	x0, [sp, #0x80]
100814ac4:     	mov	x1, x25
100814ac8:     	bl	0x10256fa2c <_BUILTIN_LEN>
100814acc:     	mov	x24, x0
100814ad0:     	ldr	x8, [x25]
100814ad4:     	subs	x8, x8, #0x1
100814ad8:     	str	x8, [x25]
100814adc:     	b.ne	0x100814af0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2c24>
100814ae0:     	ldr	x8, [x25, #0x8]
100814ae4:     	ldr	x8, [x8, #0x30]
100814ae8:     	mov	x0, x25
100814aec:     	blr	x8
100814af0:     	cbz	x24, 0x100814bf8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2d2c>
100814af4:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100814af8:     	ldr	x2, [x2, #0x388]
100814afc:     	ldr	x0, [sp, #0x80]
100814b00:     	mov	x1, x24
100814b04:     	mov	x3, x2
100814b08:     	bl	0x102414da4 <_Nuitka_Slice_New>
100814b0c:     	mov	x25, x0
100814b10:     	ldr	x8, [x24]
100814b14:     	subs	x8, x8, #0x1
100814b18:     	str	x8, [x24]
100814b1c:     	b.ne	0x100814b30 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2c64>
100814b20:     	ldr	x8, [x24, #0x8]
100814b24:     	ldr	x8, [x8, #0x30]
100814b28:     	mov	x0, x24
100814b2c:     	blr	x8
100814b30:     	ldr	x0, [sp, #0x80]
100814b34:     	mov	x1, x20
100814b38:     	mov	x2, x25
100814b3c:     	bl	0x10080f3fc <_LOOKUP_SUBSCRIPT>
100814b40:     	mov	x27, x0
100814b44:     	ldr	x8, [x25]
100814b48:     	subs	x8, x8, #0x1
100814b4c:     	str	x8, [x25]
100814b50:     	b.ne	0x100814b64 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2c98>
100814b54:     	ldr	x8, [x25, #0x8]
100814b58:     	ldr	x8, [x8, #0x30]
100814b5c:     	mov	x0, x25
100814b60:     	blr	x8
100814b64:     	cbz	x27, 0x100814bf4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2d28>
100814b68:     	ldr	x2, [x21, #0x180]
100814b6c:     	ldr	x0, [sp, #0x80]
100814b70:     	ldr	x1, [sp, #0x58]
100814b74:     	mov	x3, x20
100814b78:     	bl	0x10080f664 <_SET_SUBSCRIPT>
100814b7c:     	tbz	w0, #0x0, 0x100814c20 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2d54>
100814b80:     	adrp	x25, 0x102605000 <__MergedGlobals.78+0xd8>
100814b84:     	ldr	x2, [x25, #0x30]
100814b88:     	ldr	x0, [sp, #0x80]
100814b8c:     	ldr	x1, [sp, #0x70]
100814b90:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100814b94:     	cbz	x0, 0x100814d10 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2e44>
100814b98:     	mov	x24, x0
100814b9c:     	bl	0x10081078c <_CHECK_IF_TRUE>
100814ba0:     	cmp	w0, #0x1
100814ba4:     	b.eq	0x100814c94 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2dc8>
100814ba8:     	cmn	w0, #0x1
100814bac:     	b.ne	0x100814c48 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2d7c>
100814bb0:     	ldr	x9, [sp, #0x80]
100814bb4:     	ldr	q0, [x9, #0x60]
100814bb8:     	stur	q0, [x29, #-0xa0]
100814bbc:     	ldr	x8, [x9, #0x70]
100814bc0:     	stur	x8, [x29, #-0x90]
100814bc4:     	stp	xzr, xzr, [x9, #0x68]
100814bc8:     	str	xzr, [x9, #0x60]
100814bcc:     	ldr	x8, [x24]
100814bd0:     	subs	x8, x8, #0x1
100814bd4:     	str	x8, [x24]
100814bd8:     	b.ne	0x100814bec <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2d20>
100814bdc:     	ldr	x8, [x24, #0x8]
100814be0:     	ldr	x8, [x8, #0x30]
100814be4:     	mov	x0, x24
100814be8:     	blr	x8
100814bec:     	mov	x13, #0x0               ; =0
100814bf0:     	b	0x100814d30 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2e64>
100814bf4:     	mov	x24, #0x0               ; =0
100814bf8:     	mov	x13, #0x0               ; =0
100814bfc:     	ldr	x9, [sp, #0x80]
100814c00:     	ldr	q0, [x9, #0x60]
100814c04:     	stur	q0, [x29, #-0xa0]
100814c08:     	ldr	x8, [x9, #0x70]
100814c0c:     	stur	x8, [x29, #-0x90]
100814c10:     	stp	xzr, xzr, [x9, #0x68]
100814c14:     	str	xzr, [x9, #0x60]
100814c18:     	mov	w25, #0x5e              ; =94
100814c1c:     	b	0x1008146a0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x27d4>
100814c20:     	mov	x13, #0x0               ; =0
100814c24:     	ldr	x9, [sp, #0x80]
100814c28:     	ldr	q0, [x9, #0x60]
100814c2c:     	stur	q0, [x29, #-0xa0]
100814c30:     	ldr	x8, [x9, #0x70]
100814c34:     	stur	x8, [x29, #-0x90]
100814c38:     	stp	xzr, xzr, [x9, #0x68]
100814c3c:     	str	xzr, [x9, #0x60]
100814c40:     	mov	w25, #0x5f              ; =95
100814c44:     	b	0x100814d34 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2e68>
100814c48:     	ldr	x8, [x24]
100814c4c:     	subs	x8, x8, #0x1
100814c50:     	str	x8, [x24]
100814c54:     	b.ne	0x100814c68 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2d9c>
100814c58:     	ldr	x8, [x24, #0x8]
100814c5c:     	ldr	x8, [x8, #0x30]
100814c60:     	mov	x0, x24
100814c64:     	blr	x8
100814c68:     	mov	x0, x27
100814c6c:     	bl	0x10081078c <_CHECK_IF_TRUE>
100814c70:     	cmn	w0, #0x1
100814c74:     	b.eq	0x100814d10 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2e44>
100814c78:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100814c7c:     	ldr	x8, [x8, #0x380]
100814c80:     	cmp	w0, #0x0
100814c84:     	csel	x24, x8, x23, eq
100814c88:     	ldr	x8, [x24]
100814c8c:     	add	x8, x8, #0x1
100814c90:     	str	x8, [x24]
100814c94:     	ldr	x2, [x25, #0x30]
100814c98:     	ldr	x0, [sp, #0x80]
100814c9c:     	ldr	x1, [sp, #0x70]
100814ca0:     	mov	x3, x24
100814ca4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100814ca8:     	mov	x25, x0
100814cac:     	ldr	x8, [x24]
100814cb0:     	subs	x8, x8, #0x1
100814cb4:     	str	x8, [x24]
100814cb8:     	b.ne	0x100814ccc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2e00>
100814cbc:     	ldr	x8, [x24, #0x8]
100814cc0:     	ldr	x8, [x8, #0x30]
100814cc4:     	mov	x0, x24
100814cc8:     	blr	x8
100814ccc:     	tbz	w25, #0x0, 0x100814d10 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2e44>
100814cd0:     	ldr	x21, [sp, #0x80]
100814cd4:     	mov	x0, x21
100814cd8:     	mov	w1, #0x2                ; =2
100814cdc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100814ce0:     	str	xzr, [sp, #0x60]
100814ce4:     	mov	x24, x27
100814ce8:     	ldr	x8, [x27]
100814cec:     	add	x8, x8, #0x1
100814cf0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100814cf4:     	ldr	x9, [x9, #0x380]
100814cf8:     	str	x8, [x27]
100814cfc:     	ldr	x8, [x9]
100814d00:     	add	x8, x8, #0x1
100814d04:     	str	x8, [x9]
100814d08:     	str	x27, [x0, #0x18]
100814d0c:     	b	0x10081483c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x2970>
100814d10:     	mov	x13, #0x0               ; =0
100814d14:     	ldr	x9, [sp, #0x80]
100814d18:     	ldr	q0, [x9, #0x60]
100814d1c:     	stur	q0, [x29, #-0xa0]
100814d20:     	ldr	x8, [x9, #0x70]
100814d24:     	stur	x8, [x29, #-0x90]
100814d28:     	stp	xzr, xzr, [x9, #0x68]
100814d2c:     	str	xzr, [x9, #0x60]
100814d30:     	mov	w25, #0x60              ; =96
100814d34:     	ldr	x0, [sp, #0x68]
100814d38:     	mov	x9, x26
100814d3c:     	ldr	x10, [sp, #0x58]
100814d40:     	mov	x24, x27
100814d44:     	b	0x100812398 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__6_consume+0x4cc>

0000000100814d48 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail>:
100814d48:     	sub	sp, sp, #0xa0
100814d4c:     	stp	x26, x25, [sp, #0x50]
100814d50:     	stp	x24, x23, [sp, #0x60]
100814d54:     	stp	x22, x21, [sp, #0x70]
100814d58:     	stp	x20, x19, [sp, #0x80]
100814d5c:     	stp	x29, x30, [sp, #0x90]
100814d60:     	add	x29, sp, #0x90
100814d64:     	mov	x20, x0
100814d68:     	ldr	x19, [x2]
100814d6c:     	stp	xzr, xzr, [sp, #0x30]
100814d70:     	str	xzr, [sp, #0x40]
100814d74:     	adrp	x24, 0x102604000 <__MergedGlobals.83+0x480>
100814d78:     	ldr	x21, [x24, #0xfb8]
100814d7c:     	cbz	x21, 0x100814dbc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x74>
100814d80:     	ldr	x8, [x21]
100814d84:     	cmp	x8, #0x2
100814d88:     	b.lt	0x100814d98 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x50>
100814d8c:     	sub	x8, x8, #0x1
100814d90:     	str	x8, [x21]
100814d94:     	b	0x100814dbc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x74>
100814d98:     	ldr	x9, [x21, #0x10]
100814d9c:     	cbz	x9, 0x100814de4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x9c>
100814da0:     	subs	x8, x8, #0x1
100814da4:     	str	x8, [x21]
100814da8:     	b.ne	0x100814dbc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x74>
100814dac:     	ldr	x8, [x21, #0x8]
100814db0:     	ldr	x8, [x8, #0x30]
100814db4:     	mov	x0, x21
100814db8:     	blr	x8
100814dbc:     	adrp	x22, 0x102604000 <__MergedGlobals.83+0x480>
100814dc0:     	add	x22, x22, #0xf60
100814dc4:     	ldr	x1, [x22]
100814dc8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100814dcc:     	ldr	x2, [x8, #0xaf0]
100814dd0:     	mov	x0, x20
100814dd4:     	mov	w3, #0x10               ; =16
100814dd8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100814ddc:     	mov	x21, x0
100814de0:     	str	x0, [x22, #0x58]
100814de4:     	ldr	x9, [x20, #0x38]
100814de8:     	add	x10, x21, #0x58
100814dec:     	ldr	x8, [x9, #0x8]
100814df0:     	str	x8, [x21, #0x88]
100814df4:     	str	x10, [x9, #0x8]
100814df8:     	cbz	x8, 0x100814e44 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0xfc>
100814dfc:     	ldrb	w9, [x8, #0x45]
100814e00:     	cmp	w9, #0x1
100814e04:     	b.eq	0x100814e24 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0xdc>
100814e08:     	ldr	x9, [x8, #0x38]
100814e0c:     	ldr	x10, [x8, #0x20]
100814e10:     	ldrsw	x11, [x10, #0xa8]
100814e14:     	add	x10, x10, x11, lsl #1
100814e18:     	add	x10, x10, #0xb8
100814e1c:     	cmp	x9, x10
100814e20:     	b.lo	0x100814e44 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0xfc>
100814e24:     	ldr	x9, [x21, #0x80]
100814e28:     	cbz	x9, 0x100814e44 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0xfc>
100814e2c:     	ldr	x8, [x8, #0x28]
100814e30:     	str	x8, [x9, #0x10]
100814e34:     	cbz	x8, 0x100814e44 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0xfc>
100814e38:     	ldr	x9, [x8]
100814e3c:     	add	x9, x9, #0x1
100814e40:     	str	x9, [x8]
100814e44:     	str	wzr, [x21, #0x40]
100814e48:     	ldr	x8, [x21]
100814e4c:     	add	x8, x8, #0x1
100814e50:     	str	x8, [x21]
100814e54:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100814e58:     	ldr	x0, [x8, #0xaf8]
100814e5c:     	ldr	x22, [x0, #0x20]
100814e60:     	ldrb	w8, [x22, #0xa]
100814e64:     	cbz	w8, 0x100814f24 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x1dc>
100814e68:     	ldr	w8, [x22, #0xc]
100814e6c:     	cbz	w8, 0x100814e90 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x148>
100814e70:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100814e74:     	ldr	w10, [x9, #0xae4]
100814e78:     	cmp	w8, w10
100814e7c:     	b.ne	0x100814eb4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x16c>
100814e80:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100814e84:     	ldr	x0, [x8, #0xfc0]
100814e88:     	tbz	x0, #0x3f, 0x100814ed8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x190>
100814e8c:     	b	0x100814f38 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x1f0>
100814e90:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100814e94:     	ldr	w8, [x9, #0xae8]
100814e98:     	add	w10, w8, #0x1
100814e9c:     	str	w10, [x9, #0xae8]
100814ea0:     	str	w8, [x22, #0xc]
100814ea4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100814ea8:     	ldr	w10, [x9, #0xae4]
100814eac:     	cmp	w8, w10
100814eb0:     	b.eq	0x100814e80 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x138>
100814eb4:     	str	w8, [x9, #0xae4]
100814eb8:     	adrp	x23, 0x102604000 <__MergedGlobals.83+0x480>
100814ebc:     	add	x23, x23, #0xfc0
100814ec0:     	ldr	x1, [x23, #0x2f0]
100814ec4:     	ldr	x2, [x1, #0x18]
100814ec8:     	mov	x0, x22
100814ecc:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100814ed0:     	str	x0, [x23]
100814ed4:     	tbnz	x0, #0x3f, 0x100814f38 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x1f0>
100814ed8:     	ldrb	w8, [x22, #0x9]
100814edc:     	mov	w9, #0x1                ; =1
100814ee0:     	lsl	x8, x9, x8
100814ee4:     	add	x8, x22, x8
100814ee8:     	add	x23, x8, #0x20
100814eec:     	add	x8, x23, x0, lsl #4
100814ef0:     	ldr	x1, [x8, #0x8]
100814ef4:     	cbnz	x1, 0x100814f9c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x254>
100814ef8:     	adrp	x25, 0x102604000 <__MergedGlobals.83+0x480>
100814efc:     	add	x25, x25, #0xfc0
100814f00:     	ldr	x1, [x25, #0x2f0]
100814f04:     	ldr	x2, [x1, #0x18]
100814f08:     	mov	x0, x22
100814f0c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100814f10:     	str	x0, [x25]
100814f14:     	tbnz	x0, #0x3f, 0x100814f38 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x1f0>
100814f18:     	add	x8, x23, x0, lsl #4
100814f1c:     	ldr	x1, [x8, #0x8]
100814f20:     	b	0x100814f34 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x1ec>
100814f24:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100814f28:     	ldr	x1, [x8, #0x2b0]
100814f2c:     	bl	0x10080ce64 <_GET_STRING_DICT_VALUE>
100814f30:     	mov	x1, x0
100814f34:     	cbnz	x1, 0x100814f9c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x254>
100814f38:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100814f3c:     	add	x8, x8, #0x390
100814f40:     	ldr	x22, [x8]
100814f44:     	adrp	x25, 0x102605000 <__MergedGlobals.78+0xd8>
100814f48:     	ldr	x23, [x25, #0x2b0]
100814f4c:     	ldr	x2, [x23, #0x18]
100814f50:     	cmn	x2, #0x1
100814f54:     	b.ne	0x100814f70 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x228>
100814f58:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100814f5c:     	ldr	x8, [x8, #0x2c0]
100814f60:     	ldr	x8, [x8, #0x78]
100814f64:     	mov	x0, x23
100814f68:     	blr	x8
100814f6c:     	mov	x2, x0
100814f70:     	ldr	x8, [x22, #0x20]
100814f74:     	ldrb	w8, [x8, #0xa]
100814f78:     	cbz	w8, 0x100815244 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x4fc>
100814f7c:     	add	x3, sp, #0x10
100814f80:     	mov	x0, x22
100814f84:     	mov	x1, x23
100814f88:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100814f8c:     	ldr	x8, [sp, #0x10]
100814f90:     	cbz	x8, 0x10081525c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x514>
100814f94:     	ldr	x1, [x8]
100814f98:     	cbz	x1, 0x10081525c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x514>
100814f9c:     	mov	x0, x19
100814fa0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100814fa4:     	cbz	w0, 0x100815040 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x2f8>
100814fa8:     	cmn	w0, #0x1
100814fac:     	b.eq	0x100815018 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x2d0>
100814fb0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100814fb4:     	add	x8, x8, #0xf78
100814fb8:     	ldr	x2, [x8, #0x160]
100814fbc:     	mov	x0, x20
100814fc0:     	mov	x1, x19
100814fc4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100814fc8:     	cbz	x0, 0x100815018 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x2d0>
100814fcc:     	mov	x23, x0
100814fd0:     	mov	w8, #0x6f               ; =111
100814fd4:     	str	w8, [x21, #0x28]
100814fd8:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
100814fdc:     	ldr	x2, [x8, #0x2b8]
100814fe0:     	mov	x0, x20
100814fe4:     	mov	x1, x23
100814fe8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100814fec:     	mov	x22, x0
100814ff0:     	ldr	x8, [x23]
100814ff4:     	subs	x8, x8, #0x1
100814ff8:     	str	x8, [x23]
100814ffc:     	b.eq	0x1008150dc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x394>
100815000:     	cbz	x22, 0x10081501c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x2d4>
100815004:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100815008:     	ldr	x0, [x0, #0x3a0]
10081500c:     	cmp	x22, x0
100815010:     	b.ne	0x100815060 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x318>
100815014:     	b	0x100815130 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x3e8>
100815018:     	mov	x22, #0x0               ; =0
10081501c:     	ldr	q0, [x20, #0x60]
100815020:     	str	q0, [sp, #0x30]
100815024:     	ldr	x23, [x20, #0x70]
100815028:     	str	x23, [sp, #0x40]
10081502c:     	stp	xzr, xzr, [x20, #0x68]
100815030:     	str	xzr, [x20, #0x60]
100815034:     	mov	w1, #0x6f               ; =111
100815038:     	cbnz	x23, 0x1008151cc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x484>
10081503c:     	b	0x10081527c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x534>
100815040:     	ldr	x8, [x19]
100815044:     	add	x8, x8, #0x1
100815048:     	str	x8, [x19]
10081504c:     	mov	x22, x19
100815050:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100815054:     	ldr	x0, [x0, #0x3a0]
100815058:     	cmp	x19, x0
10081505c:     	b.eq	0x100815130 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x3e8>
100815060:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100815064:     	ldr	x8, [x8, #0x380]
100815068:     	cmp	x22, x8
10081506c:     	b.eq	0x100815128 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x3e0>
100815070:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100815074:     	ldr	x8, [x8, #0x388]
100815078:     	cmp	x22, x8
10081507c:     	b.eq	0x100815128 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x3e0>
100815080:     	ldr	x8, [x22, #0x8]
100815084:     	ldr	x9, [x8, #0x60]
100815088:     	cbz	x9, 0x1008150b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x368>
10081508c:     	ldr	x9, [x9, #0x48]
100815090:     	cbz	x9, 0x1008150b0 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x368>
100815094:     	mov	x0, x22
100815098:     	blr	x9
10081509c:     	sxtw	x8, w0
1008150a0:     	mov	x0, x22
1008150a4:     	cmp	x8, #0x0
1008150a8:     	b.gt	0x100815130 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x3e8>
1008150ac:     	b	0x100815124 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x3dc>
1008150b0:     	ldr	x9, [x8, #0x70]
1008150b4:     	cbz	x9, 0x1008150f4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x3ac>
1008150b8:     	ldr	x9, [x9]
1008150bc:     	cbz	x9, 0x1008150f4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x3ac>
1008150c0:     	mov	x0, x22
1008150c4:     	blr	x9
1008150c8:     	mov	x8, x0
1008150cc:     	mov	x0, x22
1008150d0:     	cmp	x8, #0x0
1008150d4:     	b.gt	0x100815130 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x3e8>
1008150d8:     	b	0x100815124 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x3dc>
1008150dc:     	ldr	x8, [x23, #0x8]
1008150e0:     	ldr	x8, [x8, #0x30]
1008150e4:     	mov	x0, x23
1008150e8:     	blr	x8
1008150ec:     	cbnz	x22, 0x100815004 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x2bc>
1008150f0:     	b	0x10081501c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x2d4>
1008150f4:     	ldr	x8, [x8, #0x68]
1008150f8:     	mov	x0, x22
1008150fc:     	cbz	x8, 0x100815130 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x3e8>
100815100:     	ldr	x8, [x8]
100815104:     	mov	x0, x22
100815108:     	cbz	x8, 0x100815130 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x3e8>
10081510c:     	mov	x0, x22
100815110:     	blr	x8
100815114:     	mov	x8, x0
100815118:     	mov	x0, x22
10081511c:     	cmp	x8, #0x0
100815120:     	b.gt	0x100815130 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x3e8>
100815124:     	cbnz	x8, 0x1008151ac <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x464>
100815128:     	adrp	x8, 0x102605000 <__MergedGlobals.78+0xd8>
10081512c:     	ldr	x0, [x8, #0x2c0]
100815130:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100815134:     	cbz	x0, 0x1008151ac <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x464>
100815138:     	ldr	x8, [x20, #0x38]
10081513c:     	ldr	x9, [x8, #0x8]
100815140:     	ldp	x20, x9, [x9, #0x28]
100815144:     	str	x9, [x8, #0x8]
100815148:     	mov	w8, #-0x1               ; =-1
10081514c:     	str	w8, [x20, #0x40]
100815150:     	ldr	x8, [x20, #0x10]
100815154:     	cbz	x8, 0x100815184 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x43c>
100815158:     	str	xzr, [x20, #0x10]
10081515c:     	ldr	x9, [x8]
100815160:     	subs	x9, x9, #0x1
100815164:     	str	x9, [x8]
100815168:     	b.ne	0x100815184 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x43c>
10081516c:     	ldr	x9, [x8, #0x8]
100815170:     	ldr	x9, [x9, #0x30]
100815174:     	mov	x21, x0
100815178:     	mov	x0, x8
10081517c:     	blr	x9
100815180:     	mov	x0, x21
100815184:     	ldr	x8, [x20]
100815188:     	subs	x8, x8, #0x1
10081518c:     	str	x8, [x20]
100815190:     	b.eq	0x1008151fc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x4b4>
100815194:     	str	xzr, [x20, #0x88]
100815198:     	ldr	x8, [x22]
10081519c:     	subs	x8, x8, #0x1
1008151a0:     	str	x8, [x22]
1008151a4:     	b.ne	0x100815420 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x6d8>
1008151a8:     	b	0x100815228 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x4e0>
1008151ac:     	ldr	q0, [x20, #0x60]
1008151b0:     	str	q0, [sp, #0x30]
1008151b4:     	ldr	x23, [x20, #0x70]
1008151b8:     	str	x23, [sp, #0x40]
1008151bc:     	stp	xzr, xzr, [x20, #0x68]
1008151c0:     	str	xzr, [x20, #0x60]
1008151c4:     	mov	w1, #0x70               ; =112
1008151c8:     	cbz	x23, 0x10081527c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x534>
1008151cc:     	ldr	x8, [x23, #0x18]
1008151d0:     	cmp	x8, x21
1008151d4:     	b.eq	0x1008152b8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x570>
1008151d8:     	mov	x0, x21
1008151dc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008151e0:     	str	x23, [x0, #0x10]
1008151e4:     	ldr	x8, [x23]
1008151e8:     	add	x8, x8, #0x1
1008151ec:     	str	x8, [x23]
1008151f0:     	ldr	x8, [sp, #0x40]
1008151f4:     	cbnz	x8, 0x10081528c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x544>
1008151f8:     	b	0x1008152b4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x56c>
1008151fc:     	ldr	x8, [x20, #0x8]
100815200:     	ldr	x8, [x8, #0x30]
100815204:     	mov	x21, x0
100815208:     	mov	x0, x20
10081520c:     	blr	x8
100815210:     	mov	x0, x21
100815214:     	str	xzr, [x20, #0x88]
100815218:     	ldr	x8, [x22]
10081521c:     	subs	x8, x8, #0x1
100815220:     	str	x8, [x22]
100815224:     	b.ne	0x100815420 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x6d8>
100815228:     	ldr	x8, [x22, #0x8]
10081522c:     	ldr	x8, [x8, #0x30]
100815230:     	mov	x20, x0
100815234:     	mov	x0, x22
100815238:     	blr	x8
10081523c:     	mov	x0, x20
100815240:     	b	0x100815420 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x6d8>
100815244:     	add	x3, sp, #0x10
100815248:     	mov	x0, x22
10081524c:     	mov	x1, x23
100815250:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100815254:     	ldr	x8, [sp, #0x10]
100815258:     	cbnz	x8, 0x100814f94 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x24c>
10081525c:     	ldr	x2, [x25, #0x2b0]
100815260:     	add	x1, sp, #0x30
100815264:     	mov	x0, x20
100815268:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10081526c:     	mov	x22, #0x0               ; =0
100815270:     	mov	w1, #0x6f               ; =111
100815274:     	ldr	x23, [sp, #0x40]
100815278:     	cbnz	x23, 0x1008151cc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x484>
10081527c:     	mov	x0, x21
100815280:     	bl	0x102443930 <_MAKE_TRACEBACK>
100815284:     	ldr	x8, [sp, #0x40]
100815288:     	cbz	x8, 0x1008152b4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x56c>
10081528c:     	ldr	x9, [x8]
100815290:     	subs	x9, x9, #0x1
100815294:     	str	x9, [x8]
100815298:     	b.ne	0x1008152b4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x56c>
10081529c:     	ldr	x9, [x8, #0x8]
1008152a0:     	ldr	x9, [x9, #0x30]
1008152a4:     	mov	x23, x0
1008152a8:     	mov	x0, x8
1008152ac:     	blr	x9
1008152b0:     	mov	x0, x23
1008152b4:     	str	x0, [sp, #0x40]
1008152b8:     	stp	x19, x22, [sp]
1008152bc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1008152c0:     	add	x1, x1, #0x9e6
1008152c4:     	mov	x0, x21
1008152c8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1008152cc:     	ldr	x0, [x24, #0xfb8]
1008152d0:     	cmp	x21, x0
1008152d4:     	b.ne	0x1008152f8 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x5b0>
1008152d8:     	ldr	x8, [x0]
1008152dc:     	subs	x8, x8, #0x1
1008152e0:     	str	x8, [x0]
1008152e4:     	b.ne	0x1008152f4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x5ac>
1008152e8:     	ldr	x8, [x0, #0x8]
1008152ec:     	ldr	x8, [x8, #0x30]
1008152f0:     	blr	x8
1008152f4:     	str	xzr, [x24, #0xfb8]
1008152f8:     	ldr	x8, [x20, #0x38]
1008152fc:     	ldr	x9, [x8, #0x8]
100815300:     	ldp	x21, x9, [x9, #0x28]
100815304:     	str	x9, [x8, #0x8]
100815308:     	mov	w8, #-0x1               ; =-1
10081530c:     	str	w8, [x21, #0x40]
100815310:     	ldr	x0, [x21, #0x10]
100815314:     	cbz	x0, 0x10081532c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x5e4>
100815318:     	str	xzr, [x21, #0x10]
10081531c:     	ldr	x8, [x0]
100815320:     	subs	x8, x8, #0x1
100815324:     	str	x8, [x0]
100815328:     	b.eq	0x100815464 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x71c>
10081532c:     	ldr	x8, [x21]
100815330:     	subs	x8, x8, #0x1
100815334:     	str	x8, [x21]
100815338:     	b.ne	0x10081534c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x604>
10081533c:     	ldr	x8, [x21, #0x8]
100815340:     	ldr	x8, [x8, #0x30]
100815344:     	mov	x0, x21
100815348:     	blr	x8
10081534c:     	str	xzr, [x21, #0x88]
100815350:     	ldr	q0, [sp, #0x30]
100815354:     	str	q0, [sp, #0x10]
100815358:     	ldr	x8, [sp, #0x40]
10081535c:     	str	x8, [sp, #0x20]
100815360:     	stp	xzr, xzr, [sp, #0x30]
100815364:     	str	xzr, [sp, #0x40]
100815368:     	cbz	x22, 0x10081538c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x644>
10081536c:     	ldr	x8, [x22]
100815370:     	subs	x8, x8, #0x1
100815374:     	str	x8, [x22]
100815378:     	b.ne	0x10081538c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x644>
10081537c:     	ldr	x8, [x22, #0x8]
100815380:     	ldr	x8, [x8, #0x30]
100815384:     	mov	x0, x22
100815388:     	blr	x8
10081538c:     	ldr	q0, [sp, #0x10]
100815390:     	str	q0, [sp, #0x30]
100815394:     	ldr	x8, [sp, #0x20]
100815398:     	str	x8, [sp, #0x40]
10081539c:     	ldr	x8, [x19]
1008153a0:     	subs	x8, x8, #0x1
1008153a4:     	str	x8, [x19]
1008153a8:     	b.ne	0x1008153bc <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x674>
1008153ac:     	ldr	x8, [x19, #0x8]
1008153b0:     	ldr	x8, [x8, #0x30]
1008153b4:     	mov	x0, x19
1008153b8:     	blr	x8
1008153bc:     	ldr	x8, [sp, #0x40]
1008153c0:     	ldp	x0, x21, [x20, #0x60]
1008153c4:     	ldr	x19, [x20, #0x70]
1008153c8:     	ldr	q0, [sp, #0x30]
1008153cc:     	str	q0, [x20, #0x60]
1008153d0:     	str	x8, [x20, #0x70]
1008153d4:     	cbz	x0, 0x1008153f4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x6ac>
1008153d8:     	ldr	x8, [x0]
1008153dc:     	subs	x8, x8, #0x1
1008153e0:     	str	x8, [x0]
1008153e4:     	b.ne	0x1008153f4 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x6ac>
1008153e8:     	ldr	x8, [x0, #0x8]
1008153ec:     	ldr	x8, [x8, #0x30]
1008153f0:     	blr	x8
1008153f4:     	cbz	x21, 0x100815418 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x6d0>
1008153f8:     	ldr	x8, [x21]
1008153fc:     	subs	x8, x8, #0x1
100815400:     	str	x8, [x21]
100815404:     	b.ne	0x100815418 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x6d0>
100815408:     	ldr	x8, [x21, #0x8]
10081540c:     	ldr	x8, [x8, #0x30]
100815410:     	mov	x0, x21
100815414:     	blr	x8
100815418:     	mov	x0, #0x0                ; =0
10081541c:     	cbz	x19, 0x100815448 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x700>
100815420:     	ldr	x8, [x19]
100815424:     	subs	x8, x8, #0x1
100815428:     	str	x8, [x19]
10081542c:     	b.ne	0x100815448 <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x700>
100815430:     	ldr	x8, [x19, #0x8]
100815434:     	ldr	x8, [x8, #0x30]
100815438:     	mov	x20, x0
10081543c:     	mov	x0, x19
100815440:     	blr	x8
100815444:     	mov	x0, x20
100815448:     	ldp	x29, x30, [sp, #0x90]
10081544c:     	ldp	x20, x19, [sp, #0x80]
100815450:     	ldp	x22, x21, [sp, #0x70]
100815454:     	ldp	x24, x23, [sp, #0x60]
100815458:     	ldp	x26, x25, [sp, #0x50]
10081545c:     	add	sp, sp, #0xa0
100815460:     	ret
100815464:     	ldr	x8, [x0, #0x8]
100815468:     	ldr	x8, [x8, #0x30]
10081546c:     	blr	x8
100815470:     	ldr	x8, [x21]
100815474:     	subs	x8, x8, #0x1
100815478:     	str	x8, [x21]
10081547c:     	b.ne	0x10081534c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x604>
100815480:     	b	0x10081533c <_impl_backend$services$cli_providers$codex_text_stream_protocol$$$function__7_error_detail+0x5f4>

