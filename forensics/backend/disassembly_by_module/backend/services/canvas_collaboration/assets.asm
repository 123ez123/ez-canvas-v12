; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.assets
; NOT original source code.

000000010065c138 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime>:
10065c138:     	sub	sp, sp, #0x80
10065c13c:     	stp	x26, x25, [sp, #0x30]
10065c140:     	stp	x24, x23, [sp, #0x40]
10065c144:     	stp	x22, x21, [sp, #0x50]
10065c148:     	stp	x20, x19, [sp, #0x60]
10065c14c:     	stp	x29, x30, [sp, #0x70]
10065c150:     	add	x29, sp, #0x70
10065c154:     	mov	x20, x0
10065c158:     	ldr	x19, [x2]
10065c15c:     	stp	xzr, xzr, [sp, #0x10]
10065c160:     	str	xzr, [sp, #0x20]
10065c164:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
10065c168:     	ldr	x21, [x25, #0x50]
10065c16c:     	cbz	x21, 0x10065c1ac <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x74>
10065c170:     	ldr	x8, [x21]
10065c174:     	cmp	x8, #0x2
10065c178:     	b.lt	0x10065c188 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x50>
10065c17c:     	sub	x8, x8, #0x1
10065c180:     	str	x8, [x21]
10065c184:     	b	0x10065c1ac <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x74>
10065c188:     	ldr	x9, [x21, #0x10]
10065c18c:     	cbz	x9, 0x10065c1d4 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x9c>
10065c190:     	subs	x8, x8, #0x1
10065c194:     	str	x8, [x21]
10065c198:     	b.ne	0x10065c1ac <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x74>
10065c19c:     	ldr	x8, [x21, #0x8]
10065c1a0:     	ldr	x8, [x8, #0x30]
10065c1a4:     	mov	x0, x21
10065c1a8:     	blr	x8
10065c1ac:     	adrp	x22, 0x1025fb000 <__MergedGlobals.98+0x20>
10065c1b0:     	add	x22, x22, #0x28
10065c1b4:     	ldr	x1, [x22]
10065c1b8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10065c1bc:     	ldr	x2, [x8, #0x8d0]
10065c1c0:     	mov	x0, x20
10065c1c4:     	mov	w3, #0x8                ; =8
10065c1c8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10065c1cc:     	mov	x21, x0
10065c1d0:     	str	x0, [x22, #0x28]
10065c1d4:     	ldr	x9, [x20, #0x38]
10065c1d8:     	add	x10, x21, #0x58
10065c1dc:     	ldr	x8, [x9, #0x8]
10065c1e0:     	str	x8, [x21, #0x88]
10065c1e4:     	str	x10, [x9, #0x8]
10065c1e8:     	cbz	x8, 0x10065c234 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0xfc>
10065c1ec:     	ldrb	w9, [x8, #0x45]
10065c1f0:     	cmp	w9, #0x1
10065c1f4:     	b.eq	0x10065c214 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0xdc>
10065c1f8:     	ldr	x9, [x8, #0x38]
10065c1fc:     	ldr	x10, [x8, #0x20]
10065c200:     	ldrsw	x11, [x10, #0xa8]
10065c204:     	add	x10, x10, x11, lsl #1
10065c208:     	add	x10, x10, #0xb8
10065c20c:     	cmp	x9, x10
10065c210:     	b.lo	0x10065c234 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0xfc>
10065c214:     	ldr	x9, [x21, #0x80]
10065c218:     	cbz	x9, 0x10065c234 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0xfc>
10065c21c:     	ldr	x8, [x8, #0x28]
10065c220:     	str	x8, [x9, #0x10]
10065c224:     	cbz	x8, 0x10065c234 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0xfc>
10065c228:     	ldr	x9, [x8]
10065c22c:     	add	x9, x9, #0x1
10065c230:     	str	x9, [x8]
10065c234:     	str	wzr, [x21, #0x40]
10065c238:     	ldr	x8, [x21]
10065c23c:     	add	x8, x8, #0x1
10065c240:     	str	x8, [x21]
10065c244:     	bl	0x10065bb94 <_module_var_accessor_backend$services$canvas_collaboration$assets$LOCAL_MIMES>
10065c248:     	cbz	x0, 0x10065c680 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x548>
10065c24c:     	mov	x1, x0
10065c250:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10065c254:     	add	x26, x26, #0xf78
10065c258:     	ldr	x2, [x26, #0x160]
10065c25c:     	mov	x0, x20
10065c260:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10065c264:     	cbz	x0, 0x10065c62c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x4f4>
10065c268:     	mov	x22, x0
10065c26c:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
10065c270:     	mov	x1, x0
10065c274:     	mov	w8, #0x15               ; =21
10065c278:     	str	w8, [x21, #0x28]
10065c27c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065c280:     	ldr	x2, [x8, #0x108]
10065c284:     	mov	x0, x20
10065c288:     	mov	x3, x19
10065c28c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10065c290:     	cbz	x0, 0x10065c39c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x264>
10065c294:     	mov	x24, x0
10065c298:     	ldr	x2, [x26, #0x18]
10065c29c:     	mov	x0, x20
10065c2a0:     	mov	x1, x24
10065c2a4:     	mov	w3, #0x1                ; =1
10065c2a8:     	bl	0x10065c888 <_LOOKUP_SUBSCRIPT_CONST>
10065c2ac:     	mov	x23, x0
10065c2b0:     	ldr	x8, [x24]
10065c2b4:     	subs	x8, x8, #0x1
10065c2b8:     	str	x8, [x24]
10065c2bc:     	b.eq	0x10065c2c8 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x190>
10065c2c0:     	cbnz	x23, 0x10065c2dc <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x1a4>
10065c2c4:     	b	0x10065c39c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x264>
10065c2c8:     	ldr	x8, [x24, #0x8]
10065c2cc:     	ldr	x8, [x8, #0x30]
10065c2d0:     	mov	x0, x24
10065c2d4:     	blr	x8
10065c2d8:     	cbz	x23, 0x10065c39c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x264>
10065c2dc:     	ldr	x2, [x26, #0x1b8]
10065c2e0:     	mov	x0, x20
10065c2e4:     	mov	x1, x23
10065c2e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10065c2ec:     	mov	x24, x0
10065c2f0:     	ldr	x8, [x23]
10065c2f4:     	subs	x8, x8, #0x1
10065c2f8:     	str	x8, [x23]
10065c2fc:     	b.eq	0x10065c308 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x1d0>
10065c300:     	cbnz	x24, 0x10065c31c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x1e4>
10065c304:     	b	0x10065c39c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x264>
10065c308:     	ldr	x8, [x23, #0x8]
10065c30c:     	ldr	x8, [x8, #0x30]
10065c310:     	mov	x0, x23
10065c314:     	blr	x8
10065c318:     	cbz	x24, 0x10065c39c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x264>
10065c31c:     	mov	w8, #0x15               ; =21
10065c320:     	str	w8, [x21, #0x28]
10065c324:     	mov	x0, x20
10065c328:     	mov	x1, x24
10065c32c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10065c330:     	mov	x23, x0
10065c334:     	ldr	x8, [x24]
10065c338:     	subs	x8, x8, #0x1
10065c33c:     	str	x8, [x24]
10065c340:     	b.eq	0x10065c388 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x250>
10065c344:     	cbz	x23, 0x10065c39c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x264>
10065c348:     	mov	w8, #0x15               ; =21
10065c34c:     	str	w8, [x21, #0x28]
10065c350:     	mov	x0, x20
10065c354:     	mov	x1, x22
10065c358:     	mov	x2, x23
10065c35c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10065c360:     	ldr	x8, [x22]
10065c364:     	subs	x8, x8, #0x1
10065c368:     	str	x8, [x22]
10065c36c:     	b.eq	0x10065c3e0 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x2a8>
10065c370:     	ldr	x8, [x23]
10065c374:     	subs	x8, x8, #0x1
10065c378:     	str	x8, [x23]
10065c37c:     	b.eq	0x10065c408 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x2d0>
10065c380:     	cbnz	x0, 0x10065c424 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x2ec>
10065c384:     	b	0x10065c62c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x4f4>
10065c388:     	ldr	x8, [x24, #0x8]
10065c38c:     	ldr	x8, [x8, #0x30]
10065c390:     	mov	x0, x24
10065c394:     	blr	x8
10065c398:     	cbnz	x23, 0x10065c348 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x210>
10065c39c:     	ldr	q0, [x20, #0x60]
10065c3a0:     	str	q0, [sp, #0x10]
10065c3a4:     	ldr	x8, [x20, #0x70]
10065c3a8:     	str	x8, [sp, #0x20]
10065c3ac:     	stp	xzr, xzr, [x20, #0x68]
10065c3b0:     	str	xzr, [x20, #0x60]
10065c3b4:     	ldr	x8, [x22]
10065c3b8:     	subs	x8, x8, #0x1
10065c3bc:     	str	x8, [x22]
10065c3c0:     	b.ne	0x10065c644 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x50c>
10065c3c4:     	ldr	x8, [x22, #0x8]
10065c3c8:     	ldr	x8, [x8, #0x30]
10065c3cc:     	mov	x0, x22
10065c3d0:     	blr	x8
10065c3d4:     	ldr	x22, [sp, #0x20]
10065c3d8:     	cbnz	x22, 0x10065c64c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x514>
10065c3dc:     	b	0x10065c69c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x564>
10065c3e0:     	ldr	x8, [x22, #0x8]
10065c3e4:     	ldr	x8, [x8, #0x30]
10065c3e8:     	mov	x24, x0
10065c3ec:     	mov	x0, x22
10065c3f0:     	blr	x8
10065c3f4:     	mov	x0, x24
10065c3f8:     	ldr	x8, [x23]
10065c3fc:     	subs	x8, x8, #0x1
10065c400:     	str	x8, [x23]
10065c404:     	b.ne	0x10065c380 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x248>
10065c408:     	ldr	x8, [x23, #0x8]
10065c40c:     	ldr	x8, [x8, #0x30]
10065c410:     	mov	x22, x0
10065c414:     	mov	x0, x23
10065c418:     	blr	x8
10065c41c:     	mov	x0, x22
10065c420:     	cbz	x22, 0x10065c62c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x4f4>
10065c424:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065c428:     	ldr	x8, [x8, #0x3a0]
10065c42c:     	cmp	x0, x8
10065c430:     	b.eq	0x10065c478 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x340>
10065c434:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065c438:     	ldr	x8, [x8, #0x380]
10065c43c:     	cmp	x0, x8
10065c440:     	b.eq	0x10065c4fc <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x3c4>
10065c444:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065c448:     	ldr	x8, [x8, #0x388]
10065c44c:     	cmp	x0, x8
10065c450:     	b.eq	0x10065c4fc <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x3c4>
10065c454:     	ldr	x8, [x0, #0x8]
10065c458:     	ldr	x9, [x8, #0x60]
10065c45c:     	cbz	x9, 0x10065c480 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x348>
10065c460:     	ldr	x9, [x9, #0x48]
10065c464:     	cbz	x9, 0x10065c480 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x348>
10065c468:     	mov	x22, x0
10065c46c:     	blr	x9
10065c470:     	sxtw	x8, w0
10065c474:     	b	0x10065c4b8 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x380>
10065c478:     	mov	x0, x8
10065c47c:     	b	0x10065c588 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x450>
10065c480:     	ldr	x9, [x8, #0x70]
10065c484:     	cbz	x9, 0x10065c49c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x364>
10065c488:     	ldr	x9, [x9]
10065c48c:     	cbz	x9, 0x10065c49c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x364>
10065c490:     	mov	x22, x0
10065c494:     	blr	x9
10065c498:     	b	0x10065c4b4 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x37c>
10065c49c:     	ldr	x8, [x8, #0x68]
10065c4a0:     	cbz	x8, 0x10065c588 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x450>
10065c4a4:     	ldr	x8, [x8]
10065c4a8:     	cbz	x8, 0x10065c588 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x450>
10065c4ac:     	mov	x22, x0
10065c4b0:     	blr	x8
10065c4b4:     	mov	x8, x0
10065c4b8:     	mov	x0, x22
10065c4bc:     	cmp	x8, #0x0
10065c4c0:     	b.gt	0x10065c588 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x450>
10065c4c4:     	cbz	x8, 0x10065c4fc <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x3c4>
10065c4c8:     	ldr	q0, [x20, #0x60]
10065c4cc:     	str	q0, [sp, #0x10]
10065c4d0:     	ldr	x8, [x20, #0x70]
10065c4d4:     	str	x8, [sp, #0x20]
10065c4d8:     	stp	xzr, xzr, [x20, #0x68]
10065c4dc:     	str	xzr, [x20, #0x60]
10065c4e0:     	ldr	x8, [x0]
10065c4e4:     	subs	x8, x8, #0x1
10065c4e8:     	str	x8, [x0]
10065c4ec:     	b.ne	0x10065c644 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x50c>
10065c4f0:     	ldr	x8, [x0, #0x8]
10065c4f4:     	ldr	x8, [x8, #0x30]
10065c4f8:     	b	0x10065c3d0 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x298>
10065c4fc:     	ldr	x8, [x0]
10065c500:     	subs	x8, x8, #0x1
10065c504:     	str	x8, [x0]
10065c508:     	b.ne	0x10065c518 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x3e0>
10065c50c:     	ldr	x8, [x0, #0x8]
10065c510:     	ldr	x8, [x8, #0x30]
10065c514:     	blr	x8
10065c518:     	bl	0x10065cc24 <_module_var_accessor_backend$services$canvas_collaboration$assets$mimetypes>
10065c51c:     	cbz	x0, 0x10065c868 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x730>
10065c520:     	mov	x1, x0
10065c524:     	mov	w8, #0x15               ; =21
10065c528:     	str	w8, [x21, #0x28]
10065c52c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065c530:     	ldr	x2, [x8, #0x118]
10065c534:     	mov	x0, x20
10065c538:     	mov	x3, x19
10065c53c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10065c540:     	cbz	x0, 0x10065c62c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x4f4>
10065c544:     	mov	x22, x0
10065c548:     	ldr	x2, [x26, #0x10]
10065c54c:     	mov	x0, x20
10065c550:     	mov	x1, x22
10065c554:     	mov	x3, #0x0                ; =0
10065c558:     	bl	0x10065c888 <_LOOKUP_SUBSCRIPT_CONST>
10065c55c:     	ldr	x8, [x22]
10065c560:     	subs	x8, x8, #0x1
10065c564:     	str	x8, [x22]
10065c568:     	b.ne	0x10065c584 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x44c>
10065c56c:     	ldr	x8, [x22, #0x8]
10065c570:     	ldr	x8, [x8, #0x30]
10065c574:     	mov	x23, x0
10065c578:     	mov	x0, x22
10065c57c:     	blr	x8
10065c580:     	mov	x0, x23
10065c584:     	cbz	x0, 0x10065c62c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x4f4>
10065c588:     	ldr	x8, [x20, #0x38]
10065c58c:     	ldr	x9, [x8, #0x8]
10065c590:     	ldp	x20, x9, [x9, #0x28]
10065c594:     	str	x9, [x8, #0x8]
10065c598:     	mov	w8, #-0x1               ; =-1
10065c59c:     	str	w8, [x20, #0x40]
10065c5a0:     	ldr	x8, [x20, #0x10]
10065c5a4:     	cbz	x8, 0x10065c5d4 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x49c>
10065c5a8:     	str	xzr, [x20, #0x10]
10065c5ac:     	ldr	x9, [x8]
10065c5b0:     	subs	x9, x9, #0x1
10065c5b4:     	str	x9, [x8]
10065c5b8:     	b.ne	0x10065c5d4 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x49c>
10065c5bc:     	ldr	x9, [x8, #0x8]
10065c5c0:     	ldr	x9, [x9, #0x30]
10065c5c4:     	mov	x21, x0
10065c5c8:     	mov	x0, x8
10065c5cc:     	blr	x9
10065c5d0:     	mov	x0, x21
10065c5d4:     	ldr	x8, [x20]
10065c5d8:     	subs	x8, x8, #0x1
10065c5dc:     	str	x8, [x20]
10065c5e0:     	b.ne	0x10065c5fc <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x4c4>
10065c5e4:     	ldr	x8, [x20, #0x8]
10065c5e8:     	ldr	x8, [x8, #0x30]
10065c5ec:     	mov	x21, x0
10065c5f0:     	mov	x0, x20
10065c5f4:     	blr	x8
10065c5f8:     	mov	x0, x21
10065c5fc:     	str	xzr, [x20, #0x88]
10065c600:     	ldr	x8, [x19]
10065c604:     	subs	x8, x8, #0x1
10065c608:     	str	x8, [x19]
10065c60c:     	b.ne	0x10065c7f8 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x6c0>
10065c610:     	ldr	x8, [x19, #0x8]
10065c614:     	ldr	x8, [x8, #0x30]
10065c618:     	mov	x20, x0
10065c61c:     	mov	x0, x19
10065c620:     	blr	x8
10065c624:     	mov	x0, x20
10065c628:     	b	0x10065c7f8 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x6c0>
10065c62c:     	ldr	q0, [x20, #0x60]
10065c630:     	str	q0, [sp, #0x10]
10065c634:     	ldr	x8, [x20, #0x70]
10065c638:     	str	x8, [sp, #0x20]
10065c63c:     	stp	xzr, xzr, [x20, #0x68]
10065c640:     	str	xzr, [x20, #0x60]
10065c644:     	ldr	x22, [sp, #0x20]
10065c648:     	cbz	x22, 0x10065c69c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x564>
10065c64c:     	ldr	x8, [x22, #0x18]
10065c650:     	cmp	x8, x21
10065c654:     	b.eq	0x10065c6dc <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x5a4>
10065c658:     	mov	x0, x21
10065c65c:     	mov	w1, #0x15               ; =21
10065c660:     	bl	0x102443930 <_MAKE_TRACEBACK>
10065c664:     	str	x22, [x0, #0x10]
10065c668:     	ldr	x8, [x22]
10065c66c:     	add	x8, x8, #0x1
10065c670:     	str	x8, [x22]
10065c674:     	ldr	x8, [sp, #0x20]
10065c678:     	cbnz	x8, 0x10065c6b0 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x578>
10065c67c:     	b	0x10065c6d8 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x5a0>
10065c680:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065c684:     	ldr	x2, [x8, #0x100]
10065c688:     	add	x1, sp, #0x10
10065c68c:     	mov	x0, x20
10065c690:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10065c694:     	ldr	x22, [sp, #0x20]
10065c698:     	cbnz	x22, 0x10065c64c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x514>
10065c69c:     	mov	x0, x21
10065c6a0:     	mov	w1, #0x15               ; =21
10065c6a4:     	bl	0x102443930 <_MAKE_TRACEBACK>
10065c6a8:     	ldr	x8, [sp, #0x20]
10065c6ac:     	cbz	x8, 0x10065c6d8 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x5a0>
10065c6b0:     	ldr	x9, [x8]
10065c6b4:     	subs	x9, x9, #0x1
10065c6b8:     	str	x9, [x8]
10065c6bc:     	b.ne	0x10065c6d8 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x5a0>
10065c6c0:     	ldr	x9, [x8, #0x8]
10065c6c4:     	ldr	x9, [x9, #0x30]
10065c6c8:     	mov	x22, x0
10065c6cc:     	mov	x0, x8
10065c6d0:     	blr	x9
10065c6d4:     	mov	x0, x22
10065c6d8:     	str	x0, [sp, #0x20]
10065c6dc:     	str	x19, [sp]
10065c6e0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10065c6e4:     	add	x1, x1, #0xb26
10065c6e8:     	mov	x0, x21
10065c6ec:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10065c6f0:     	ldr	x0, [x25, #0x50]
10065c6f4:     	cmp	x21, x0
10065c6f8:     	b.ne	0x10065c71c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x5e4>
10065c6fc:     	ldr	x8, [x0]
10065c700:     	subs	x8, x8, #0x1
10065c704:     	str	x8, [x0]
10065c708:     	b.ne	0x10065c718 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x5e0>
10065c70c:     	ldr	x8, [x0, #0x8]
10065c710:     	ldr	x8, [x8, #0x30]
10065c714:     	blr	x8
10065c718:     	str	xzr, [x25, #0x50]
10065c71c:     	ldr	x8, [x20, #0x38]
10065c720:     	ldr	x9, [x8, #0x8]
10065c724:     	ldp	x21, x9, [x9, #0x28]
10065c728:     	str	x9, [x8, #0x8]
10065c72c:     	mov	w8, #-0x1               ; =-1
10065c730:     	str	w8, [x21, #0x40]
10065c734:     	ldr	x0, [x21, #0x10]
10065c738:     	cbz	x0, 0x10065c750 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x618>
10065c73c:     	str	xzr, [x21, #0x10]
10065c740:     	ldr	x8, [x0]
10065c744:     	subs	x8, x8, #0x1
10065c748:     	str	x8, [x0]
10065c74c:     	b.eq	0x10065c814 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x6dc>
10065c750:     	ldr	x8, [x21]
10065c754:     	subs	x8, x8, #0x1
10065c758:     	str	x8, [x21]
10065c75c:     	b.eq	0x10065c830 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x6f8>
10065c760:     	str	xzr, [x21, #0x88]
10065c764:     	ldr	x8, [x19]
10065c768:     	subs	x8, x8, #0x1
10065c76c:     	str	x8, [x19]
10065c770:     	b.eq	0x10065c854 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x71c>
10065c774:     	ldr	x8, [sp, #0x20]
10065c778:     	ldp	x0, x21, [x20, #0x60]
10065c77c:     	ldr	x19, [x20, #0x70]
10065c780:     	ldr	q0, [sp, #0x10]
10065c784:     	str	q0, [x20, #0x60]
10065c788:     	str	x8, [x20, #0x70]
10065c78c:     	cbz	x0, 0x10065c7ac <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x674>
10065c790:     	ldr	x8, [x0]
10065c794:     	subs	x8, x8, #0x1
10065c798:     	str	x8, [x0]
10065c79c:     	b.ne	0x10065c7ac <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x674>
10065c7a0:     	ldr	x8, [x0, #0x8]
10065c7a4:     	ldr	x8, [x8, #0x30]
10065c7a8:     	blr	x8
10065c7ac:     	cbz	x21, 0x10065c7d0 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x698>
10065c7b0:     	ldr	x8, [x21]
10065c7b4:     	subs	x8, x8, #0x1
10065c7b8:     	str	x8, [x21]
10065c7bc:     	b.ne	0x10065c7d0 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x698>
10065c7c0:     	ldr	x8, [x21, #0x8]
10065c7c4:     	ldr	x8, [x8, #0x30]
10065c7c8:     	mov	x0, x21
10065c7cc:     	blr	x8
10065c7d0:     	cbz	x19, 0x10065c7f4 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x6bc>
10065c7d4:     	ldr	x8, [x19]
10065c7d8:     	subs	x8, x8, #0x1
10065c7dc:     	str	x8, [x19]
10065c7e0:     	b.ne	0x10065c7f4 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x6bc>
10065c7e4:     	ldr	x8, [x19, #0x8]
10065c7e8:     	ldr	x8, [x8, #0x30]
10065c7ec:     	mov	x0, x19
10065c7f0:     	blr	x8
10065c7f4:     	mov	x0, #0x0                ; =0
10065c7f8:     	ldp	x29, x30, [sp, #0x70]
10065c7fc:     	ldp	x20, x19, [sp, #0x60]
10065c800:     	ldp	x22, x21, [sp, #0x50]
10065c804:     	ldp	x24, x23, [sp, #0x40]
10065c808:     	ldp	x26, x25, [sp, #0x30]
10065c80c:     	add	sp, sp, #0x80
10065c810:     	ret
10065c814:     	ldr	x8, [x0, #0x8]
10065c818:     	ldr	x8, [x8, #0x30]
10065c81c:     	blr	x8
10065c820:     	ldr	x8, [x21]
10065c824:     	subs	x8, x8, #0x1
10065c828:     	str	x8, [x21]
10065c82c:     	b.ne	0x10065c760 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x628>
10065c830:     	ldr	x8, [x21, #0x8]
10065c834:     	ldr	x8, [x8, #0x30]
10065c838:     	mov	x0, x21
10065c83c:     	blr	x8
10065c840:     	str	xzr, [x21, #0x88]
10065c844:     	ldr	x8, [x19]
10065c848:     	subs	x8, x8, #0x1
10065c84c:     	str	x8, [x19]
10065c850:     	b.ne	0x10065c774 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x63c>
10065c854:     	ldr	x8, [x19, #0x8]
10065c858:     	ldr	x8, [x8, #0x30]
10065c85c:     	mov	x0, x19
10065c860:     	blr	x8
10065c864:     	b	0x10065c774 <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x63c>
10065c868:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065c86c:     	ldr	x2, [x8, #0x110]
10065c870:     	add	x1, sp, #0x10
10065c874:     	mov	x0, x20
10065c878:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10065c87c:     	ldr	x22, [sp, #0x20]
10065c880:     	cbnz	x22, 0x10065c64c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x514>
10065c884:     	b	0x10065c69c <_impl_backend$services$canvas_collaboration$assets$$$function__1_source_mime+0x564>

000000010065ce14 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media>:
10065ce14:     	sub	sp, sp, #0xb0
10065ce18:     	stp	x28, x27, [sp, #0x50]
10065ce1c:     	stp	x26, x25, [sp, #0x60]
10065ce20:     	stp	x24, x23, [sp, #0x70]
10065ce24:     	stp	x22, x21, [sp, #0x80]
10065ce28:     	stp	x20, x19, [sp, #0x90]
10065ce2c:     	stp	x29, x30, [sp, #0xa0]
10065ce30:     	add	x29, sp, #0xa0
10065ce34:     	mov	x21, x0
10065ce38:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065ce3c:     	ldr	x8, [x8, #0x10]
10065ce40:     	ldr	x8, [x8]
10065ce44:     	str	x8, [sp, #0x48]
10065ce48:     	ldp	x20, x19, [x2]
10065ce4c:     	stp	xzr, xzr, [sp, #0x10]
10065ce50:     	str	xzr, [sp, #0x20]
10065ce54:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
10065ce58:     	ldr	x22, [x25, #0x60]
10065ce5c:     	cbz	x22, 0x10065ce9c <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x88>
10065ce60:     	ldr	x8, [x22]
10065ce64:     	cmp	x8, #0x2
10065ce68:     	b.lt	0x10065ce78 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x64>
10065ce6c:     	sub	x8, x8, #0x1
10065ce70:     	str	x8, [x22]
10065ce74:     	b	0x10065ce9c <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x88>
10065ce78:     	ldr	x9, [x22, #0x10]
10065ce7c:     	cbz	x9, 0x10065cec4 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0xb0>
10065ce80:     	subs	x8, x8, #0x1
10065ce84:     	str	x8, [x22]
10065ce88:     	b.ne	0x10065ce9c <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x88>
10065ce8c:     	ldr	x8, [x22, #0x8]
10065ce90:     	ldr	x8, [x8, #0x30]
10065ce94:     	mov	x0, x22
10065ce98:     	blr	x8
10065ce9c:     	adrp	x23, 0x1025fb000 <__MergedGlobals.98+0x20>
10065cea0:     	add	x23, x23, #0x38
10065cea4:     	ldr	x1, [x23]
10065cea8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10065ceac:     	ldr	x2, [x8, #0x8d0]
10065ceb0:     	mov	x0, x21
10065ceb4:     	mov	w3, #0x10               ; =16
10065ceb8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10065cebc:     	mov	x22, x0
10065cec0:     	str	x0, [x23, #0x28]
10065cec4:     	ldr	x9, [x21, #0x38]
10065cec8:     	add	x10, x22, #0x58
10065cecc:     	ldr	x8, [x9, #0x8]
10065ced0:     	str	x8, [x22, #0x88]
10065ced4:     	str	x10, [x9, #0x8]
10065ced8:     	cbz	x8, 0x10065cf24 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x110>
10065cedc:     	ldrb	w9, [x8, #0x45]
10065cee0:     	cmp	w9, #0x1
10065cee4:     	b.eq	0x10065cf04 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0xf0>
10065cee8:     	ldr	x9, [x8, #0x38]
10065ceec:     	ldr	x10, [x8, #0x20]
10065cef0:     	ldrsw	x11, [x10, #0xa8]
10065cef4:     	add	x10, x10, x11, lsl #1
10065cef8:     	add	x10, x10, #0xb8
10065cefc:     	cmp	x9, x10
10065cf00:     	b.lo	0x10065cf24 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x110>
10065cf04:     	ldr	x9, [x22, #0x80]
10065cf08:     	cbz	x9, 0x10065cf24 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x110>
10065cf0c:     	ldr	x8, [x8, #0x28]
10065cf10:     	str	x8, [x9, #0x10]
10065cf14:     	cbz	x8, 0x10065cf24 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x110>
10065cf18:     	ldr	x9, [x8]
10065cf1c:     	add	x9, x9, #0x1
10065cf20:     	str	x9, [x8]
10065cf24:     	str	wzr, [x22, #0x40]
10065cf28:     	ldr	x8, [x22]
10065cf2c:     	add	x8, x8, #0x1
10065cf30:     	str	x8, [x22]
10065cf34:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
10065cf38:     	cbz	x0, 0x10065d3b0 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x59c>
10065cf3c:     	mov	x23, x0
10065cf40:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065cf44:     	ldr	x1, [x1, #0x238]
10065cf48:     	mov	x0, x20
10065cf4c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10065cf50:     	cbz	w0, 0x10065cf7c <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x168>
10065cf54:     	cmn	w0, #0x1
10065cf58:     	b.eq	0x10065d04c <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x238>
10065cf5c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10065cf60:     	add	x8, x8, #0xf78
10065cf64:     	ldr	x1, [x8, #0x10]
10065cf68:     	mov	x0, x20
10065cf6c:     	bl	0x10243ae50 <_RICH_COMPARE_GT_OBJECT_OBJECT_LONG>
10065cf70:     	mov	x24, x0
10065cf74:     	cbnz	x0, 0x10065cf90 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x17c>
10065cf78:     	b	0x10065d04c <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x238>
10065cf7c:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065cf80:     	ldr	x24, [x24, #0x380]
10065cf84:     	ldr	x8, [x24]
10065cf88:     	add	x8, x8, #0x1
10065cf8c:     	str	x8, [x24]
10065cf90:     	mov	w8, #0x19               ; =25
10065cf94:     	str	w8, [x22, #0x28]
10065cf98:     	str	x24, [sp, #0x30]
10065cf9c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065cfa0:     	add	x8, x8, #0x128
10065cfa4:     	ldr	q0, [x8]
10065cfa8:     	stur	q0, [sp, #0x38]
10065cfac:     	add	x2, sp, #0x30
10065cfb0:     	mov	x0, x21
10065cfb4:     	mov	x1, x23
10065cfb8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10065cfbc:     	ldr	x8, [x24]
10065cfc0:     	subs	x8, x8, #0x1
10065cfc4:     	str	x8, [x24]
10065cfc8:     	b.eq	0x10065d030 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x21c>
10065cfcc:     	cbz	x0, 0x10065d04c <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x238>
10065cfd0:     	ldr	x8, [x0]
10065cfd4:     	subs	x8, x8, #0x1
10065cfd8:     	str	x8, [x0]
10065cfdc:     	b.ne	0x10065cfec <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x1d8>
10065cfe0:     	ldr	x8, [x0, #0x8]
10065cfe4:     	ldr	x8, [x8, #0x30]
10065cfe8:     	blr	x8
10065cfec:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
10065cff0:     	cbz	x0, 0x10065d3c8 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x5b4>
10065cff4:     	mov	x23, x0
10065cff8:     	adrp	x26, 0x1025d1000 <_global_constants+0x88>
10065cffc:     	ldr	x0, [x26, #0x8d8]
10065d000:     	ldr	x24, [x0, #0x20]
10065d004:     	ldrb	w8, [x24, #0xa]
10065d008:     	cbz	w8, 0x10065d604 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x7f0>
10065d00c:     	ldr	w8, [x24, #0xc]
10065d010:     	cbz	w8, 0x10065d074 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x260>
10065d014:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10065d018:     	ldr	w10, [x9, #0x654]
10065d01c:     	cmp	w8, w10
10065d020:     	b.ne	0x10065d098 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x284>
10065d024:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d028:     	ldr	x0, [x8, #0x70]
10065d02c:     	b	0x10065d0b8 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x2a4>
10065d030:     	ldr	x8, [x24, #0x8]
10065d034:     	ldr	x8, [x8, #0x30]
10065d038:     	mov	x23, x0
10065d03c:     	mov	x0, x24
10065d040:     	blr	x8
10065d044:     	mov	x0, x23
10065d048:     	cbnz	x23, 0x10065cfd0 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x1bc>
10065d04c:     	ldr	q0, [x21, #0x60]
10065d050:     	str	q0, [sp, #0x10]
10065d054:     	ldr	x8, [x21, #0x70]
10065d058:     	str	x8, [sp, #0x20]
10065d05c:     	stp	xzr, xzr, [x21, #0x68]
10065d060:     	str	xzr, [x21, #0x60]
10065d064:     	mov	w1, #0x19               ; =25
10065d068:     	ldr	x23, [sp, #0x20]
10065d06c:     	cbnz	x23, 0x10065d380 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x56c>
10065d070:     	b	0x10065d3e8 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x5d4>
10065d074:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10065d078:     	ldr	w8, [x9, #0x644]
10065d07c:     	add	w10, w8, #0x1
10065d080:     	str	w10, [x9, #0x644]
10065d084:     	str	w8, [x24, #0xc]
10065d088:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10065d08c:     	ldr	w10, [x9, #0x654]
10065d090:     	cmp	w8, w10
10065d094:     	b.eq	0x10065d024 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x210>
10065d098:     	str	w8, [x9, #0x654]
10065d09c:     	adrp	x27, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d0a0:     	add	x27, x27, #0x70
10065d0a4:     	ldr	x1, [x27, #0xc8]
10065d0a8:     	ldr	x2, [x1, #0x18]
10065d0ac:     	mov	x0, x24
10065d0b0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10065d0b4:     	str	x0, [x27]
10065d0b8:     	tbnz	x0, #0x3f, 0x10065d644 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x830>
10065d0bc:     	ldrb	w8, [x24, #0x9]
10065d0c0:     	mov	w9, #0x1                ; =1
10065d0c4:     	lsl	x8, x9, x8
10065d0c8:     	add	x8, x24, x8
10065d0cc:     	add	x27, x8, #0x20
10065d0d0:     	add	x8, x27, x0, lsl #4
10065d0d4:     	ldr	x1, [x8, #0x8]
10065d0d8:     	cbz	x1, 0x10065d618 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x804>
10065d0dc:     	mov	x0, x20
10065d0e0:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
10065d0e4:     	cbz	x0, 0x10065d1a4 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x390>
10065d0e8:     	mov	x24, x0
10065d0ec:     	mov	w8, #0x1a               ; =26
10065d0f0:     	str	w8, [x22, #0x28]
10065d0f4:     	str	x0, [sp, #0x30]
10065d0f8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d0fc:     	add	x8, x8, #0x140
10065d100:     	ldr	q0, [x8]
10065d104:     	stur	q0, [sp, #0x38]
10065d108:     	add	x2, sp, #0x30
10065d10c:     	mov	x0, x21
10065d110:     	mov	x1, x23
10065d114:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10065d118:     	ldr	x8, [x24]
10065d11c:     	subs	x8, x8, #0x1
10065d120:     	str	x8, [x24]
10065d124:     	b.eq	0x10065d188 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x374>
10065d128:     	cbz	x0, 0x10065d1a4 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x390>
10065d12c:     	ldr	x8, [x0]
10065d130:     	subs	x8, x8, #0x1
10065d134:     	str	x8, [x0]
10065d138:     	b.ne	0x10065d148 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x334>
10065d13c:     	ldr	x8, [x0, #0x8]
10065d140:     	ldr	x8, [x8, #0x30]
10065d144:     	blr	x8
10065d148:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
10065d14c:     	cbz	x0, 0x10065d660 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x84c>
10065d150:     	mov	x23, x0
10065d154:     	ldr	x0, [x26, #0x8d8]
10065d158:     	ldr	x24, [x0, #0x20]
10065d15c:     	ldrb	w8, [x24, #0xa]
10065d160:     	cbz	w8, 0x10065d684 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x870>
10065d164:     	ldr	w8, [x24, #0xc]
10065d168:     	cbz	w8, 0x10065d1cc <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x3b8>
10065d16c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10065d170:     	ldr	w10, [x9, #0x658]
10065d174:     	cmp	w8, w10
10065d178:     	b.ne	0x10065d1f0 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x3dc>
10065d17c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d180:     	ldr	x0, [x8, #0x78]
10065d184:     	b	0x10065d210 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x3fc>
10065d188:     	ldr	x8, [x24, #0x8]
10065d18c:     	ldr	x8, [x8, #0x30]
10065d190:     	mov	x23, x0
10065d194:     	mov	x0, x24
10065d198:     	blr	x8
10065d19c:     	mov	x0, x23
10065d1a0:     	cbnz	x23, 0x10065d12c <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x318>
10065d1a4:     	ldr	q0, [x21, #0x60]
10065d1a8:     	str	q0, [sp, #0x10]
10065d1ac:     	ldr	x8, [x21, #0x70]
10065d1b0:     	str	x8, [sp, #0x20]
10065d1b4:     	stp	xzr, xzr, [x21, #0x68]
10065d1b8:     	str	xzr, [x21, #0x60]
10065d1bc:     	mov	w1, #0x1a               ; =26
10065d1c0:     	ldr	x23, [sp, #0x20]
10065d1c4:     	cbnz	x23, 0x10065d380 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x56c>
10065d1c8:     	b	0x10065d3e8 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x5d4>
10065d1cc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10065d1d0:     	ldr	w8, [x9, #0x644]
10065d1d4:     	add	w10, w8, #0x1
10065d1d8:     	str	w10, [x9, #0x644]
10065d1dc:     	str	w8, [x24, #0xc]
10065d1e0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10065d1e4:     	ldr	w10, [x9, #0x658]
10065d1e8:     	cmp	w8, w10
10065d1ec:     	b.eq	0x10065d17c <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x368>
10065d1f0:     	str	w8, [x9, #0x658]
10065d1f4:     	adrp	x26, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d1f8:     	add	x26, x26, #0x78
10065d1fc:     	ldr	x1, [x26, #0xd8]
10065d200:     	ldr	x2, [x1, #0x18]
10065d204:     	mov	x0, x24
10065d208:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10065d20c:     	str	x0, [x26]
10065d210:     	tbnz	x0, #0x3f, 0x10065d6c0 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x8ac>
10065d214:     	ldrb	w8, [x24, #0x9]
10065d218:     	mov	w9, #0x1                ; =1
10065d21c:     	lsl	x8, x9, x8
10065d220:     	add	x8, x24, x8
10065d224:     	add	x26, x8, #0x20
10065d228:     	add	x8, x26, x0, lsl #4
10065d22c:     	ldr	x0, [x8, #0x8]
10065d230:     	cbz	x0, 0x10065d694 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x880>
10065d234:     	mov	x1, x19
10065d238:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10065d23c:     	cmn	w0, #0x1
10065d240:     	b.eq	0x10065d35c <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x548>
10065d244:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065d248:     	ldr	x8, [x8, #0x380]
10065d24c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065d250:     	ldr	x9, [x9, #0x3a0]
10065d254:     	cmp	w0, #0x1
10065d258:     	csel	x8, x9, x8, eq
10065d25c:     	mov	w9, #0x1b               ; =27
10065d260:     	str	w9, [x22, #0x28]
10065d264:     	str	x8, [sp, #0x30]
10065d268:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d26c:     	add	x8, x8, #0x158
10065d270:     	ldr	q0, [x8]
10065d274:     	stur	q0, [sp, #0x38]
10065d278:     	add	x2, sp, #0x30
10065d27c:     	mov	x0, x21
10065d280:     	mov	x1, x23
10065d284:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10065d288:     	cbz	x0, 0x10065d35c <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x548>
10065d28c:     	ldr	x8, [x0]
10065d290:     	subs	x8, x8, #0x1
10065d294:     	str	x8, [x0]
10065d298:     	b.ne	0x10065d2a8 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x494>
10065d29c:     	ldr	x8, [x0, #0x8]
10065d2a0:     	ldr	x8, [x8, #0x30]
10065d2a4:     	blr	x8
10065d2a8:     	ldr	x8, [x21, #0x38]
10065d2ac:     	ldr	x9, [x8, #0x8]
10065d2b0:     	ldp	x21, x9, [x9, #0x28]
10065d2b4:     	str	x9, [x8, #0x8]
10065d2b8:     	mov	w8, #-0x1               ; =-1
10065d2bc:     	str	w8, [x21, #0x40]
10065d2c0:     	ldr	x0, [x21, #0x10]
10065d2c4:     	cbz	x0, 0x10065d2e8 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x4d4>
10065d2c8:     	str	xzr, [x21, #0x10]
10065d2cc:     	ldr	x8, [x0]
10065d2d0:     	subs	x8, x8, #0x1
10065d2d4:     	str	x8, [x0]
10065d2d8:     	b.ne	0x10065d2e8 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x4d4>
10065d2dc:     	ldr	x8, [x0, #0x8]
10065d2e0:     	ldr	x8, [x8, #0x30]
10065d2e4:     	blr	x8
10065d2e8:     	ldr	x8, [x21]
10065d2ec:     	subs	x8, x8, #0x1
10065d2f0:     	str	x8, [x21]
10065d2f4:     	b.ne	0x10065d308 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x4f4>
10065d2f8:     	ldr	x8, [x21, #0x8]
10065d2fc:     	ldr	x8, [x8, #0x30]
10065d300:     	mov	x0, x21
10065d304:     	blr	x8
10065d308:     	str	xzr, [x21, #0x88]
10065d30c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065d310:     	ldr	x8, [x8, #0x388]
10065d314:     	ldr	x9, [x8]
10065d318:     	add	x9, x9, #0x1
10065d31c:     	str	x9, [x8]
10065d320:     	ldr	x8, [x20]
10065d324:     	subs	x8, x8, #0x1
10065d328:     	str	x8, [x20]
10065d32c:     	b.ne	0x10065d340 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x52c>
10065d330:     	ldr	x8, [x20, #0x8]
10065d334:     	ldr	x8, [x8, #0x30]
10065d338:     	mov	x0, x20
10065d33c:     	blr	x8
10065d340:     	ldr	x8, [x19]
10065d344:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065d348:     	ldr	x0, [x0, #0x388]
10065d34c:     	subs	x8, x8, #0x1
10065d350:     	str	x8, [x19]
10065d354:     	b.ne	0x10065d558 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x744>
10065d358:     	b	0x10065d540 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x72c>
10065d35c:     	ldr	q0, [x21, #0x60]
10065d360:     	str	q0, [sp, #0x10]
10065d364:     	ldr	x8, [x21, #0x70]
10065d368:     	str	x8, [sp, #0x20]
10065d36c:     	stp	xzr, xzr, [x21, #0x68]
10065d370:     	str	xzr, [x21, #0x60]
10065d374:     	mov	w1, #0x1b               ; =27
10065d378:     	ldr	x23, [sp, #0x20]
10065d37c:     	cbz	x23, 0x10065d3e8 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x5d4>
10065d380:     	ldr	x8, [x23, #0x18]
10065d384:     	cmp	x8, x22
10065d388:     	b.eq	0x10065d424 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x610>
10065d38c:     	mov	x0, x22
10065d390:     	bl	0x102443930 <_MAKE_TRACEBACK>
10065d394:     	str	x23, [x0, #0x10]
10065d398:     	ldr	x8, [x23]
10065d39c:     	add	x8, x8, #0x1
10065d3a0:     	str	x8, [x23]
10065d3a4:     	ldr	x8, [sp, #0x20]
10065d3a8:     	cbnz	x8, 0x10065d3f8 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x5e4>
10065d3ac:     	b	0x10065d420 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x60c>
10065d3b0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d3b4:     	ldr	x2, [x8, #0x120]
10065d3b8:     	add	x1, sp, #0x10
10065d3bc:     	mov	x0, x21
10065d3c0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10065d3c4:     	b	0x10065d064 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x250>
10065d3c8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d3cc:     	ldr	x2, [x8, #0x120]
10065d3d0:     	add	x1, sp, #0x10
10065d3d4:     	mov	x0, x21
10065d3d8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10065d3dc:     	mov	w1, #0x1a               ; =26
10065d3e0:     	ldr	x23, [sp, #0x20]
10065d3e4:     	cbnz	x23, 0x10065d380 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x56c>
10065d3e8:     	mov	x0, x22
10065d3ec:     	bl	0x102443930 <_MAKE_TRACEBACK>
10065d3f0:     	ldr	x8, [sp, #0x20]
10065d3f4:     	cbz	x8, 0x10065d420 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x60c>
10065d3f8:     	ldr	x9, [x8]
10065d3fc:     	subs	x9, x9, #0x1
10065d400:     	str	x9, [x8]
10065d404:     	b.ne	0x10065d420 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x60c>
10065d408:     	ldr	x9, [x8, #0x8]
10065d40c:     	ldr	x9, [x9, #0x30]
10065d410:     	mov	x23, x0
10065d414:     	mov	x0, x8
10065d418:     	blr	x9
10065d41c:     	mov	x0, x23
10065d420:     	str	x0, [sp, #0x20]
10065d424:     	stp	x20, x19, [sp]
10065d428:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10065d42c:     	add	x1, x1, #0x9e6
10065d430:     	mov	x0, x22
10065d434:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10065d438:     	ldr	x0, [x25, #0x60]
10065d43c:     	cmp	x22, x0
10065d440:     	b.ne	0x10065d464 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x650>
10065d444:     	ldr	x8, [x0]
10065d448:     	subs	x8, x8, #0x1
10065d44c:     	str	x8, [x0]
10065d450:     	b.ne	0x10065d460 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x64c>
10065d454:     	ldr	x8, [x0, #0x8]
10065d458:     	ldr	x8, [x8, #0x30]
10065d45c:     	blr	x8
10065d460:     	str	xzr, [x25, #0x60]
10065d464:     	ldr	x8, [x21, #0x38]
10065d468:     	ldr	x9, [x8, #0x8]
10065d46c:     	ldp	x22, x9, [x9, #0x28]
10065d470:     	str	x9, [x8, #0x8]
10065d474:     	mov	w8, #-0x1               ; =-1
10065d478:     	str	w8, [x22, #0x40]
10065d47c:     	ldr	x0, [x22, #0x10]
10065d480:     	cbz	x0, 0x10065d498 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x684>
10065d484:     	str	xzr, [x22, #0x10]
10065d488:     	ldr	x8, [x0]
10065d48c:     	subs	x8, x8, #0x1
10065d490:     	str	x8, [x0]
10065d494:     	b.eq	0x10065d590 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x77c>
10065d498:     	ldr	x8, [x22]
10065d49c:     	subs	x8, x8, #0x1
10065d4a0:     	str	x8, [x22]
10065d4a4:     	b.eq	0x10065d5ac <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x798>
10065d4a8:     	str	xzr, [x22, #0x88]
10065d4ac:     	ldr	x8, [x20]
10065d4b0:     	subs	x8, x8, #0x1
10065d4b4:     	str	x8, [x20]
10065d4b8:     	b.eq	0x10065d5d0 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x7bc>
10065d4bc:     	ldr	x8, [x19]
10065d4c0:     	subs	x8, x8, #0x1
10065d4c4:     	str	x8, [x19]
10065d4c8:     	b.eq	0x10065d5f0 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x7dc>
10065d4cc:     	ldr	x8, [sp, #0x20]
10065d4d0:     	ldp	x0, x20, [x21, #0x60]
10065d4d4:     	ldr	x19, [x21, #0x70]
10065d4d8:     	ldr	q0, [sp, #0x10]
10065d4dc:     	str	q0, [x21, #0x60]
10065d4e0:     	str	x8, [x21, #0x70]
10065d4e4:     	cbz	x0, 0x10065d504 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x6f0>
10065d4e8:     	ldr	x8, [x0]
10065d4ec:     	subs	x8, x8, #0x1
10065d4f0:     	str	x8, [x0]
10065d4f4:     	b.ne	0x10065d504 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x6f0>
10065d4f8:     	ldr	x8, [x0, #0x8]
10065d4fc:     	ldr	x8, [x8, #0x30]
10065d500:     	blr	x8
10065d504:     	cbz	x20, 0x10065d528 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x714>
10065d508:     	ldr	x8, [x20]
10065d50c:     	subs	x8, x8, #0x1
10065d510:     	str	x8, [x20]
10065d514:     	b.ne	0x10065d528 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x714>
10065d518:     	ldr	x8, [x20, #0x8]
10065d51c:     	ldr	x8, [x8, #0x30]
10065d520:     	mov	x0, x20
10065d524:     	blr	x8
10065d528:     	mov	x0, #0x0                ; =0
10065d52c:     	cbz	x19, 0x10065d558 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x744>
10065d530:     	ldr	x8, [x19]
10065d534:     	subs	x8, x8, #0x1
10065d538:     	str	x8, [x19]
10065d53c:     	b.ne	0x10065d558 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x744>
10065d540:     	ldr	x8, [x19, #0x8]
10065d544:     	ldr	x8, [x8, #0x30]
10065d548:     	mov	x20, x0
10065d54c:     	mov	x0, x19
10065d550:     	blr	x8
10065d554:     	mov	x0, x20
10065d558:     	ldr	x8, [sp, #0x48]
10065d55c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065d560:     	ldr	x9, [x9, #0x10]
10065d564:     	ldr	x9, [x9]
10065d568:     	cmp	x9, x8
10065d56c:     	b.ne	0x10065d6dc <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x8c8>
10065d570:     	ldp	x29, x30, [sp, #0xa0]
10065d574:     	ldp	x20, x19, [sp, #0x90]
10065d578:     	ldp	x22, x21, [sp, #0x80]
10065d57c:     	ldp	x24, x23, [sp, #0x70]
10065d580:     	ldp	x26, x25, [sp, #0x60]
10065d584:     	ldp	x28, x27, [sp, #0x50]
10065d588:     	add	sp, sp, #0xb0
10065d58c:     	ret
10065d590:     	ldr	x8, [x0, #0x8]
10065d594:     	ldr	x8, [x8, #0x30]
10065d598:     	blr	x8
10065d59c:     	ldr	x8, [x22]
10065d5a0:     	subs	x8, x8, #0x1
10065d5a4:     	str	x8, [x22]
10065d5a8:     	b.ne	0x10065d4a8 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x694>
10065d5ac:     	ldr	x8, [x22, #0x8]
10065d5b0:     	ldr	x8, [x8, #0x30]
10065d5b4:     	mov	x0, x22
10065d5b8:     	blr	x8
10065d5bc:     	str	xzr, [x22, #0x88]
10065d5c0:     	ldr	x8, [x20]
10065d5c4:     	subs	x8, x8, #0x1
10065d5c8:     	str	x8, [x20]
10065d5cc:     	b.ne	0x10065d4bc <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x6a8>
10065d5d0:     	ldr	x8, [x20, #0x8]
10065d5d4:     	ldr	x8, [x8, #0x30]
10065d5d8:     	mov	x0, x20
10065d5dc:     	blr	x8
10065d5e0:     	ldr	x8, [x19]
10065d5e4:     	subs	x8, x8, #0x1
10065d5e8:     	str	x8, [x19]
10065d5ec:     	b.ne	0x10065d4cc <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x6b8>
10065d5f0:     	ldr	x8, [x19, #0x8]
10065d5f4:     	ldr	x8, [x8, #0x30]
10065d5f8:     	mov	x0, x19
10065d5fc:     	blr	x8
10065d600:     	b	0x10065d4cc <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x6b8>
10065d604:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d608:     	ldr	x1, [x8, #0x138]
10065d60c:     	bl	0x10065b4f8 <_GET_STRING_DICT_VALUE>
10065d610:     	mov	x1, x0
10065d614:     	b	0x10065d640 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x82c>
10065d618:     	adrp	x28, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d61c:     	add	x28, x28, #0x70
10065d620:     	ldr	x1, [x28, #0xc8]
10065d624:     	ldr	x2, [x1, #0x18]
10065d628:     	mov	x0, x24
10065d62c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10065d630:     	str	x0, [x28]
10065d634:     	tbnz	x0, #0x3f, 0x10065d644 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x830>
10065d638:     	add	x8, x27, x0, lsl #4
10065d63c:     	ldr	x1, [x8, #0x8]
10065d640:     	cbnz	x1, 0x10065d0dc <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x2c8>
10065d644:     	add	x1, sp, #0x10
10065d648:     	add	x2, sp, #0x30
10065d64c:     	mov	x0, x21
10065d650:     	bl	0x102492590 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media.cold.1>
10065d654:     	tbnz	w0, #0x0, 0x10065d1bc <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x3a8>
10065d658:     	ldr	x1, [sp, #0x30]
10065d65c:     	b	0x10065d0dc <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x2c8>
10065d660:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d664:     	ldr	x2, [x8, #0x120]
10065d668:     	add	x1, sp, #0x10
10065d66c:     	mov	x0, x21
10065d670:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10065d674:     	mov	w1, #0x1b               ; =27
10065d678:     	ldr	x23, [sp, #0x20]
10065d67c:     	cbnz	x23, 0x10065d380 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x56c>
10065d680:     	b	0x10065d3e8 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x5d4>
10065d684:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d688:     	ldr	x1, [x8, #0x150]
10065d68c:     	bl	0x10065b4f8 <_GET_STRING_DICT_VALUE>
10065d690:     	b	0x10065d6bc <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x8a8>
10065d694:     	adrp	x27, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d698:     	add	x27, x27, #0x78
10065d69c:     	ldr	x1, [x27, #0xd8]
10065d6a0:     	ldr	x2, [x1, #0x18]
10065d6a4:     	mov	x0, x24
10065d6a8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10065d6ac:     	str	x0, [x27]
10065d6b0:     	tbnz	x0, #0x3f, 0x10065d6c0 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x8ac>
10065d6b4:     	add	x8, x26, x0, lsl #4
10065d6b8:     	ldr	x0, [x8, #0x8]
10065d6bc:     	cbnz	x0, 0x10065d234 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x420>
10065d6c0:     	add	x1, sp, #0x10
10065d6c4:     	add	x2, sp, #0x30
10065d6c8:     	mov	x0, x21
10065d6cc:     	bl	0x10249262c <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media.cold.2>
10065d6d0:     	tbnz	w0, #0x0, 0x10065d374 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x560>
10065d6d4:     	ldr	x0, [sp, #0x30]
10065d6d8:     	b	0x10065d234 <_impl_backend$services$canvas_collaboration$assets$$$function__2_validate_media+0x420>
10065d6dc:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

000000010065d804 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash>:
10065d804:     	sub	sp, sp, #0x1a0
10065d808:     	stp	x28, x27, [sp, #0x140]
10065d80c:     	stp	x26, x25, [sp, #0x150]
10065d810:     	stp	x24, x23, [sp, #0x160]
10065d814:     	stp	x22, x21, [sp, #0x170]
10065d818:     	stp	x20, x19, [sp, #0x180]
10065d81c:     	stp	x29, x30, [sp, #0x190]
10065d820:     	add	x29, sp, #0x190
10065d824:     	mov	x20, x0
10065d828:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065d82c:     	ldr	x8, [x8, #0x10]
10065d830:     	ldr	x8, [x8]
10065d834:     	stur	x8, [x29, #-0x60]
10065d838:     	ldr	x19, [x2]
10065d83c:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
10065d840:     	mov	x21, x0
10065d844:     	stp	xzr, xzr, [x29, #-0xc0]
10065d848:     	stur	xzr, [x29, #-0xb0]
10065d84c:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d850:     	ldr	x22, [x25, #0x80]
10065d854:     	cbz	x22, 0x10065d894 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x90>
10065d858:     	ldr	x8, [x22]
10065d85c:     	cmp	x8, #0x2
10065d860:     	b.lt	0x10065d870 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x6c>
10065d864:     	sub	x8, x8, #0x1
10065d868:     	str	x8, [x22]
10065d86c:     	b	0x10065d894 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x90>
10065d870:     	ldr	x9, [x22, #0x10]
10065d874:     	cbz	x9, 0x10065d8bc <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xb8>
10065d878:     	subs	x8, x8, #0x1
10065d87c:     	str	x8, [x22]
10065d880:     	b.ne	0x10065d894 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x90>
10065d884:     	ldr	x8, [x22, #0x8]
10065d888:     	ldr	x8, [x8, #0x30]
10065d88c:     	mov	x0, x22
10065d890:     	blr	x8
10065d894:     	adrp	x23, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d898:     	add	x23, x23, #0x18
10065d89c:     	ldr	x1, [x23]
10065d8a0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10065d8a4:     	ldr	x2, [x8, #0x8d0]
10065d8a8:     	mov	x0, x20
10065d8ac:     	mov	w3, #0x20               ; =32
10065d8b0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10065d8b4:     	mov	x22, x0
10065d8b8:     	str	x0, [x23, #0x68]
10065d8bc:     	ldr	x9, [x20, #0x38]
10065d8c0:     	add	x10, x22, #0x58
10065d8c4:     	ldr	x8, [x9, #0x8]
10065d8c8:     	str	x8, [x22, #0x88]
10065d8cc:     	str	x10, [x9, #0x8]
10065d8d0:     	cbz	x8, 0x10065d91c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x118>
10065d8d4:     	ldrb	w9, [x8, #0x45]
10065d8d8:     	cmp	w9, #0x1
10065d8dc:     	b.eq	0x10065d8fc <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xf8>
10065d8e0:     	ldr	x9, [x8, #0x38]
10065d8e4:     	ldr	x10, [x8, #0x20]
10065d8e8:     	ldrsw	x11, [x10, #0xa8]
10065d8ec:     	add	x10, x10, x11, lsl #1
10065d8f0:     	add	x10, x10, #0xb8
10065d8f4:     	cmp	x9, x10
10065d8f8:     	b.lo	0x10065d91c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x118>
10065d8fc:     	ldr	x9, [x22, #0x80]
10065d900:     	cbz	x9, 0x10065d91c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x118>
10065d904:     	ldr	x8, [x8, #0x28]
10065d908:     	str	x8, [x9, #0x10]
10065d90c:     	cbz	x8, 0x10065d91c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x118>
10065d910:     	ldr	x9, [x8]
10065d914:     	add	x9, x9, #0x1
10065d918:     	str	x9, [x8]
10065d91c:     	str	wzr, [x22, #0x40]
10065d920:     	ldr	x8, [x22]
10065d924:     	add	x8, x8, #0x1
10065d928:     	str	x8, [x22]
10065d92c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10065d930:     	ldr	x0, [x8, #0x8d8]
10065d934:     	ldr	x23, [x0, #0x20]
10065d938:     	ldrb	w8, [x23, #0xa]
10065d93c:     	cbz	w8, 0x10065e408 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xc04>
10065d940:     	ldr	w8, [x23, #0xc]
10065d944:     	cbz	w8, 0x10065d968 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x164>
10065d948:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10065d94c:     	ldr	w10, [x9, #0x65c]
10065d950:     	cmp	w8, w10
10065d954:     	b.ne	0x10065d98c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x188>
10065d958:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d95c:     	ldr	x0, [x8, #0x88]
10065d960:     	tbz	x0, #0x3f, 0x10065d9b0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x1ac>
10065d964:     	b	0x10065e450 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xc4c>
10065d968:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10065d96c:     	ldr	w8, [x9, #0x644]
10065d970:     	add	w10, w8, #0x1
10065d974:     	str	w10, [x9, #0x644]
10065d978:     	str	w8, [x23, #0xc]
10065d97c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10065d980:     	ldr	w10, [x9, #0x65c]
10065d984:     	cmp	w8, w10
10065d988:     	b.eq	0x10065d958 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x154>
10065d98c:     	str	w8, [x9, #0x65c]
10065d990:     	adrp	x24, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d994:     	add	x24, x24, #0x88
10065d998:     	ldr	x1, [x24, #0xe0]
10065d99c:     	ldr	x2, [x1, #0x18]
10065d9a0:     	mov	x0, x23
10065d9a4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10065d9a8:     	str	x0, [x24]
10065d9ac:     	tbnz	x0, #0x3f, 0x10065e450 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xc4c>
10065d9b0:     	ldrb	w8, [x23, #0x9]
10065d9b4:     	mov	w9, #0x1                ; =1
10065d9b8:     	lsl	x8, x9, x8
10065d9bc:     	add	x8, x23, x8
10065d9c0:     	add	x24, x8, #0x20
10065d9c4:     	add	x8, x24, x0, lsl #4
10065d9c8:     	ldr	x1, [x8, #0x8]
10065d9cc:     	cbz	x1, 0x10065e41c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xc18>
10065d9d0:     	mov	w8, #0x1f               ; =31
10065d9d4:     	str	w8, [x22, #0x28]
10065d9d8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065d9dc:     	ldr	x2, [x8, #0x170]
10065d9e0:     	mov	x0, x20
10065d9e4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10065d9e8:     	mov	x23, x0
10065d9ec:     	cbz	x0, 0x10065dcc0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x4bc>
10065d9f0:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10065d9f4:     	add	x27, x27, #0xf78
10065d9f8:     	ldr	x2, [x27, #0x198]
10065d9fc:     	str	xzr, [sp]
10065da00:     	mov	x0, x20
10065da04:     	mov	x1, x19
10065da08:     	mov	x3, #0x0                ; =0
10065da0c:     	mov	x4, #0x0                ; =0
10065da10:     	mov	x5, #0x0                ; =0
10065da14:     	mov	x6, #0x0                ; =0
10065da18:     	mov	x7, #0x0                ; =0
10065da1c:     	bl	0x10240c868 <_BUILTIN_OPEN>
10065da20:     	cbz	x0, 0x10065dd00 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x4fc>
10065da24:     	mov	x1, x0
10065da28:     	ldr	x2, [x27, #0xb0]
10065da2c:     	mov	x0, x20
10065da30:     	str	x1, [sp, #0x40]
10065da34:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10065da38:     	cbz	x0, 0x10065dd48 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x544>
10065da3c:     	mov	x24, x0
10065da40:     	mov	w8, #0x20               ; =32
10065da44:     	str	w8, [x22, #0x28]
10065da48:     	mov	x0, x20
10065da4c:     	mov	x1, x24
10065da50:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10065da54:     	str	x0, [sp, #0x48]
10065da58:     	ldr	x8, [x24]
10065da5c:     	subs	x8, x8, #0x1
10065da60:     	str	x8, [x24]
10065da64:     	b.eq	0x10065dd30 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x52c>
10065da68:     	ldr	x8, [sp, #0x48]
10065da6c:     	cbz	x8, 0x10065dd48 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x544>
10065da70:     	ldr	x2, [x27, #0xb8]
10065da74:     	mov	x0, x20
10065da78:     	ldr	x24, [sp, #0x40]
10065da7c:     	mov	x1, x24
10065da80:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10065da84:     	cbz	x0, 0x10065dd7c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x578>
10065da88:     	str	x0, [sp, #0x38]
10065da8c:     	ldr	x0, [x21, #0x10]
10065da90:     	ldr	x9, [sp, #0x48]
10065da94:     	str	x9, [x21, #0x10]
10065da98:     	ldr	x8, [x9]
10065da9c:     	add	x8, x8, #0x1
10065daa0:     	str	x8, [x9]
10065daa4:     	cbz	x0, 0x10065dac4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x2c0>
10065daa8:     	ldr	x8, [x0]
10065daac:     	subs	x8, x8, #0x1
10065dab0:     	str	x8, [x0]
10065dab4:     	b.ne	0x10065dac4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x2c0>
10065dab8:     	ldr	x8, [x0, #0x8]
10065dabc:     	ldr	x8, [x8, #0x30]
10065dac0:     	blr	x8
10065dac4:     	stur	x21, [x29, #-0x80]
10065dac8:     	ldr	x8, [x21]
10065dacc:     	add	x8, x8, #0x1
10065dad0:     	str	x8, [x21]
10065dad4:     	sub	x0, x29, #0x80
10065dad8:     	bl	0x10065e744 <_MAKE_FUNCTION_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda>
10065dadc:     	mov	x24, x0
10065dae0:     	ldr	x1, [x27, #0x50]
10065dae4:     	bl	0x10256b9a4 <_BUILTIN_ITER2>
10065dae8:     	mov	x26, x0
10065daec:     	ldr	x8, [x24]
10065daf0:     	subs	x8, x8, #0x1
10065daf4:     	str	x8, [x24]
10065daf8:     	b.ne	0x10065db0c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x308>
10065dafc:     	ldr	x8, [x24, #0x8]
10065db00:     	ldr	x8, [x8, #0x30]
10065db04:     	mov	x0, x24
10065db08:     	blr	x8
10065db0c:     	mov	x27, #0x0               ; =0
10065db10:     	cbz	x26, 0x10065dd8c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x588>
10065db14:     	adrp	x28, 0x1025fb000 <__MergedGlobals.98+0x20>
10065db18:     	str	x20, [sp, #0x30]
10065db1c:     	b	0x10065db2c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x328>
10065db20:     	ldr	x1, [x20, #0x90]
10065db24:     	mov	x27, x24
10065db28:     	cbnz	x1, 0x10065e700 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xefc>
10065db2c:     	ldr	x8, [x26, #0x8]
10065db30:     	ldr	x8, [x8, #0xe0]
10065db34:     	cbz	x8, 0x10065e484 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xc80>
10065db38:     	mov	x0, x26
10065db3c:     	blr	x8
10065db40:     	cbz	x0, 0x10065e494 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xc90>
10065db44:     	mov	x24, x0
10065db48:     	cbz	x27, 0x10065db9c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x398>
10065db4c:     	ldr	x8, [x27]
10065db50:     	subs	x8, x8, #0x1
10065db54:     	str	x8, [x27]
10065db58:     	b.ne	0x10065db6c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x368>
10065db5c:     	ldr	x8, [x27, #0x8]
10065db60:     	ldr	x8, [x8, #0x30]
10065db64:     	mov	x0, x27
10065db68:     	blr	x8
10065db6c:     	ldr	x8, [x24]
10065db70:     	add	x8, x8, #0x1
10065db74:     	str	x8, [x24]
10065db78:     	ldr	x8, [x27]
10065db7c:     	subs	x8, x8, #0x1
10065db80:     	str	x8, [x27]
10065db84:     	b.ne	0x10065dba8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x3a4>
10065db88:     	ldr	x8, [x27, #0x8]
10065db8c:     	ldr	x8, [x8, #0x30]
10065db90:     	mov	x0, x27
10065db94:     	blr	x8
10065db98:     	b	0x10065dba8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x3a4>
10065db9c:     	ldr	x8, [x24]
10065dba0:     	add	x8, x8, #0x1
10065dba4:     	str	x8, [x24]
10065dba8:     	ldr	x2, [x28, #0x190]
10065dbac:     	mov	x0, x20
10065dbb0:     	mov	x1, x23
10065dbb4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10065dbb8:     	cbz	x0, 0x10065ddac <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x5a8>
10065dbbc:     	mov	x27, x0
10065dbc0:     	mov	w8, #0x22               ; =34
10065dbc4:     	str	w8, [x22, #0x28]
10065dbc8:     	mov	x0, x20
10065dbcc:     	mov	x1, x27
10065dbd0:     	mov	x2, x24
10065dbd4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10065dbd8:     	ldr	x8, [x27]
10065dbdc:     	subs	x8, x8, #0x1
10065dbe0:     	str	x8, [x27]
10065dbe4:     	b.ne	0x10065dc3c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x438>
10065dbe8:     	ldr	x8, [x27, #0x8]
10065dbec:     	ldr	x8, [x8, #0x30]
10065dbf0:     	mov	x20, x22
10065dbf4:     	mov	x22, x19
10065dbf8:     	mov	x19, x23
10065dbfc:     	mov	x23, x28
10065dc00:     	mov	x28, x21
10065dc04:     	mov	x21, x26
10065dc08:     	mov	x26, x25
10065dc0c:     	mov	x25, x0
10065dc10:     	mov	x0, x27
10065dc14:     	blr	x8
10065dc18:     	mov	x0, x25
10065dc1c:     	mov	x25, x26
10065dc20:     	mov	x26, x21
10065dc24:     	mov	x21, x28
10065dc28:     	mov	x28, x23
10065dc2c:     	mov	x23, x19
10065dc30:     	mov	x19, x22
10065dc34:     	mov	x22, x20
10065dc38:     	ldr	x20, [sp, #0x30]
10065dc3c:     	cbz	x0, 0x10065ddac <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x5a8>
10065dc40:     	ldr	x8, [x0]
10065dc44:     	subs	x8, x8, #0x1
10065dc48:     	str	x8, [x0]
10065dc4c:     	b.eq	0x10065dc68 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x464>
10065dc50:     	ldr	x27, [x20, #0x10]
10065dc54:     	ldr	x8, [x27, #0x28]
10065dc58:     	add	x8, x8, #0x160
10065dc5c:     	ldar	w8, [x8]
10065dc60:     	cbnz	w8, 0x10065dc94 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x490>
10065dc64:     	b	0x10065dc88 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x484>
10065dc68:     	ldr	x8, [x0, #0x8]
10065dc6c:     	ldr	x8, [x8, #0x30]
10065dc70:     	blr	x8
10065dc74:     	ldr	x27, [x20, #0x10]
10065dc78:     	ldr	x8, [x27, #0x28]
10065dc7c:     	add	x8, x8, #0x160
10065dc80:     	ldar	w8, [x8]
10065dc84:     	cbnz	w8, 0x10065dc94 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x490>
10065dc88:     	add	x8, x27, #0x78
10065dc8c:     	ldar	w8, [x8]
10065dc90:     	cbz	w8, 0x10065dca4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x4a0>
10065dc94:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10065dc98:     	tbz	w0, #0x1f, 0x10065dca4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x4a0>
10065dc9c:     	ldur	x8, [x20, #0x60]
10065dca0:     	cbnz	x8, 0x10065e710 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xf0c>
10065dca4:     	add	x8, x27, #0x68
10065dca8:     	ldar	w8, [x8]
10065dcac:     	cbz	w8, 0x10065db20 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x31c>
10065dcb0:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10065dcb4:     	mov	x0, x20
10065dcb8:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10065dcbc:     	b	0x10065db20 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x31c>
10065dcc0:     	mov	x27, #0x0               ; =0
10065dcc4:     	ldr	q0, [x20, #0x60]
10065dcc8:     	stur	q0, [x29, #-0xc0]
10065dccc:     	ldr	x8, [x20, #0x70]
10065dcd0:     	stur	x8, [x29, #-0xb0]
10065dcd4:     	stp	xzr, xzr, [x20, #0x68]
10065dcd8:     	str	xzr, [x20, #0x60]
10065dcdc:     	mov	w28, #0x1f              ; =31
10065dce0:     	mov	x24, x8
10065dce4:     	cbnz	x8, 0x10065e0ec <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x8e8>
10065dce8:     	mov	x0, x22
10065dcec:     	mov	x1, x28
10065dcf0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10065dcf4:     	ldur	x8, [x29, #-0xb0]
10065dcf8:     	cbnz	x8, 0x10065e11c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x918>
10065dcfc:     	b	0x10065e144 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x940>
10065dd00:     	mov	x27, #0x0               ; =0
10065dd04:     	ldr	q0, [x20, #0x60]
10065dd08:     	stur	q0, [x29, #-0xc0]
10065dd0c:     	ldr	x8, [x20, #0x70]
10065dd10:     	stur	x8, [x29, #-0xb0]
10065dd14:     	stp	xzr, xzr, [x20, #0x68]
10065dd18:     	str	xzr, [x20, #0x60]
10065dd1c:     	str	x8, [sp, #0x80]
10065dd20:     	ldur	q0, [x29, #-0xc0]
10065dd24:     	str	q0, [sp, #0x70]
10065dd28:     	mov	w28, #0x20              ; =32
10065dd2c:     	b	0x10065e0d4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x8d0>
10065dd30:     	ldr	x8, [x24, #0x8]
10065dd34:     	ldr	x8, [x8, #0x30]
10065dd38:     	mov	x0, x24
10065dd3c:     	blr	x8
10065dd40:     	ldr	x8, [sp, #0x48]
10065dd44:     	cbnz	x8, 0x10065da70 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x26c>
10065dd48:     	str	xzr, [sp, #0x48]
10065dd4c:     	mov	x8, x20
10065dd50:     	ldr	x9, [x8, #0x60]!
10065dd54:     	stur	x9, [x29, #-0xc0]
10065dd58:     	ldr	x24, [sp, #0x40]
10065dd5c:     	mov	x27, #0x0               ; =0
10065dd60:     	mov	x26, #0x0               ; =0
10065dd64:     	ldp	x9, x10, [x20, #0x68]
10065dd68:     	stp	x9, x10, [x29, #-0xb8]
10065dd6c:     	stp	xzr, xzr, [x8, #0x8]
10065dd70:     	str	xzr, [x8]
10065dd74:     	mov	w28, #0x20              ; =32
10065dd78:     	b	0x10065e048 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x844>
10065dd7c:     	mov	x8, x20
10065dd80:     	ldr	x9, [x8, #0x60]!
10065dd84:     	stur	x9, [x29, #-0xc0]
10065dd88:     	b	0x10065dd5c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x558>
10065dd8c:     	ldr	q0, [x20, #0x60]
10065dd90:     	stur	q0, [x29, #-0xc0]
10065dd94:     	ldr	x8, [x20, #0x70]
10065dd98:     	stur	x8, [x29, #-0xb0]
10065dd9c:     	stp	xzr, xzr, [x20, #0x68]
10065dda0:     	str	xzr, [x20, #0x60]
10065dda4:     	mov	w28, #0x21              ; =33
10065dda8:     	b	0x10065de2c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x628>
10065ddac:     	ldur	x8, [x20, #0x60]
10065ddb0:     	stur	x8, [x29, #-0xc0]
10065ddb4:     	mov	w28, #0x22              ; =34
10065ddb8:     	ldp	x8, x9, [x20, #0x68]
10065ddbc:     	stp	xzr, xzr, [x20, #0x68]
10065ddc0:     	stur	xzr, [x20, #0x60]
10065ddc4:     	stur	x9, [x29, #-0x70]
10065ddc8:     	stp	x8, xzr, [x29, #-0xb8]
10065ddcc:     	ldur	q0, [x29, #-0xc0]
10065ddd0:     	stur	q0, [x29, #-0x80]
10065ddd4:     	stp	xzr, xzr, [x29, #-0xc0]
10065ddd8:     	ldr	x8, [x24]
10065dddc:     	subs	x8, x8, #0x1
10065dde0:     	str	x8, [x24]
10065dde4:     	b.ne	0x10065ddf8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x5f4>
10065dde8:     	ldr	x8, [x24, #0x8]
10065ddec:     	ldr	x8, [x8, #0x30]
10065ddf0:     	mov	x0, x24
10065ddf4:     	blr	x8
10065ddf8:     	mov	x27, x24
10065ddfc:     	ldr	x8, [x26]
10065de00:     	subs	x8, x8, #0x1
10065de04:     	str	x8, [x26]
10065de08:     	b.ne	0x10065de1c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x618>
10065de0c:     	ldr	x8, [x26, #0x8]
10065de10:     	ldr	x8, [x8, #0x30]
10065de14:     	mov	x0, x26
10065de18:     	blr	x8
10065de1c:     	ldur	q0, [x29, #-0x80]
10065de20:     	stur	q0, [x29, #-0xc0]
10065de24:     	ldur	x8, [x29, #-0x70]
10065de28:     	stur	x8, [x29, #-0xb0]
10065de2c:     	ldur	q0, [x29, #-0xc0]
10065de30:     	str	q0, [sp, #0xb0]
10065de34:     	ldur	x8, [x29, #-0xb0]
10065de38:     	str	x8, [sp, #0xc0]
10065de3c:     	stp	xzr, xzr, [x29, #-0xb8]
10065de40:     	stur	xzr, [x29, #-0xc0]
10065de44:     	ldr	x26, [x20, #0x140]
10065de48:     	cbz	x26, 0x10065de58 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x654>
10065de4c:     	ldr	x8, [x26]
10065de50:     	add	x8, x8, #0x1
10065de54:     	str	x8, [x26]
10065de58:     	ldr	x24, [sp, #0xc0]
10065de5c:     	mov	x0, x22
10065de60:     	mov	x1, x28
10065de64:     	bl	0x102443930 <_MAKE_TRACEBACK>
10065de68:     	cbz	x24, 0x10065de7c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x678>
10065de6c:     	str	x24, [x0, #0x10]
10065de70:     	ldr	x8, [x24]
10065de74:     	add	x8, x8, #0x1
10065de78:     	str	x8, [x24]
10065de7c:     	ldr	x8, [sp, #0xc0]
10065de80:     	cbz	x8, 0x10065deac <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x6a8>
10065de84:     	ldr	x9, [x8]
10065de88:     	subs	x9, x9, #0x1
10065de8c:     	str	x9, [x8]
10065de90:     	b.ne	0x10065deac <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x6a8>
10065de94:     	ldr	x9, [x8, #0x8]
10065de98:     	ldr	x9, [x9, #0x30]
10065de9c:     	mov	x24, x0
10065dea0:     	mov	x0, x8
10065dea4:     	blr	x9
10065dea8:     	mov	x0, x24
10065deac:     	str	x0, [sp, #0xc0]
10065deb0:     	add	x1, sp, #0xb0
10065deb4:     	mov	x0, x20
10065deb8:     	bl	0x10065e868 <_PUBLISH_CURRENT_EXCEPTION>
10065debc:     	ldr	x8, [x20, #0x140]
10065dec0:     	ldr	x1, [x8, #0x8]
10065dec4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065dec8:     	ldr	x8, [x8, #0xc0]
10065decc:     	ldr	x2, [x8]
10065ded0:     	mov	x0, x20
10065ded4:     	bl	0x10065e9a8 <_EXCEPTION_MATCH_BOOL>
10065ded8:     	str	w0, [sp, #0x2c]
10065dedc:     	cbz	w0, 0x10065df7c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x778>
10065dee0:     	ldr	x8, [x20, #0x140]
10065dee4:     	ldr	x9, [x8, #0x8]
10065dee8:     	ldr	x10, [x8, #0x28]
10065deec:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065def0:     	ldr	x11, [x11, #0x388]
10065def4:     	cmp	x10, #0x0
10065def8:     	csel	x10, x11, x10, eq
10065defc:     	mov	w11, #0x20              ; =32
10065df00:     	str	w11, [x22, #0x28]
10065df04:     	stp	x9, x8, [x29, #-0xa0]
10065df08:     	stur	x10, [x29, #-0x90]
10065df0c:     	sub	x2, x29, #0xa0
10065df10:     	mov	x0, x20
10065df14:     	ldr	x1, [sp, #0x38]
10065df18:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10065df1c:     	cbz	x0, 0x10065df58 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x754>
10065df20:     	mov	x28, x0
10065df24:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
10065df28:     	mov	x24, x0
10065df2c:     	ldr	x8, [x28]
10065df30:     	subs	x8, x8, #0x1
10065df34:     	str	x8, [x28]
10065df38:     	b.ne	0x10065df4c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x748>
10065df3c:     	ldr	x8, [x28, #0x8]
10065df40:     	ldr	x8, [x8, #0x30]
10065df44:     	mov	x0, x28
10065df48:     	blr	x8
10065df4c:     	cbz	w24, 0x10065dfa0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x79c>
10065df50:     	cmn	w24, #0x1
10065df54:     	b.ne	0x10065e3cc <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xbc8>
10065df58:     	ldr	q0, [x20, #0x60]
10065df5c:     	stur	q0, [x29, #-0xc0]
10065df60:     	ldr	x8, [x20, #0x70]
10065df64:     	stur	x8, [x29, #-0xb0]
10065df68:     	stp	xzr, xzr, [x20, #0x68]
10065df6c:     	str	xzr, [x20, #0x60]
10065df70:     	mov	w28, #0x20              ; =32
10065df74:     	ldr	x24, [sp, #0x40]
10065df78:     	b	0x10065dfd4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x7d0>
10065df7c:     	sub	x1, x29, #0xc0
10065df80:     	mov	x0, x20
10065df84:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10065df88:     	ldr	x24, [sp, #0x40]
10065df8c:     	tbz	w0, #0x0, 0x10065e71c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xf18>
10065df90:     	mov	w28, #0x0               ; =0
10065df94:     	ldur	x8, [x29, #-0xb0]
10065df98:     	cbnz	x8, 0x10065dfc0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x7bc>
10065df9c:     	b	0x10065dfd4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x7d0>
10065dfa0:     	sub	x1, x29, #0xc0
10065dfa4:     	mov	x0, x20
10065dfa8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10065dfac:     	tbz	w0, #0x0, 0x10065e72c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xf28>
10065dfb0:     	mov	w28, #0x0               ; =0
10065dfb4:     	ldr	x24, [sp, #0x40]
10065dfb8:     	ldur	x8, [x29, #-0xb0]
10065dfbc:     	cbz	x8, 0x10065dfd4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x7d0>
10065dfc0:     	ldr	x9, [x8, #0x18]
10065dfc4:     	cmp	x9, x22
10065dfc8:     	b.ne	0x10065dfd4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x7d0>
10065dfcc:     	ldr	w8, [x8, #0x24]
10065dfd0:     	str	w8, [x22, #0x28]
10065dfd4:     	ldur	q0, [x29, #-0xc0]
10065dfd8:     	stur	q0, [x29, #-0xa0]
10065dfdc:     	ldur	x8, [x29, #-0xb0]
10065dfe0:     	stur	x8, [x29, #-0x90]
10065dfe4:     	stp	xzr, xzr, [x29, #-0xb8]
10065dfe8:     	stur	xzr, [x29, #-0xc0]
10065dfec:     	ldr	x0, [x20, #0x140]
10065dff0:     	str	x26, [x20, #0x140]
10065dff4:     	cbz	x0, 0x10065e014 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x810>
10065dff8:     	ldr	x8, [x0]
10065dffc:     	subs	x8, x8, #0x1
10065e000:     	str	x8, [x0]
10065e004:     	b.ne	0x10065e014 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x810>
10065e008:     	ldr	x8, [x0, #0x8]
10065e00c:     	ldr	x8, [x8, #0x30]
10065e010:     	blr	x8
10065e014:     	ldur	q0, [x29, #-0xa0]
10065e018:     	str	q0, [sp, #0x90]
10065e01c:     	ldur	x8, [x29, #-0x90]
10065e020:     	str	x8, [sp, #0xa0]
10065e024:     	stp	xzr, xzr, [x29, #-0xb8]
10065e028:     	stur	xzr, [x29, #-0xc0]
10065e02c:     	ldr	w8, [sp, #0x2c]
10065e030:     	cbz	w8, 0x10065e38c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xb88>
10065e034:     	ldur	q0, [x29, #-0xa0]
10065e038:     	stur	q0, [x29, #-0xc0]
10065e03c:     	ldur	x8, [x29, #-0x90]
10065e040:     	stur	x8, [x29, #-0xb0]
10065e044:     	ldr	x26, [sp, #0x38]
10065e048:     	ldur	q0, [x29, #-0xc0]
10065e04c:     	str	q0, [sp, #0x70]
10065e050:     	ldur	x8, [x29, #-0xb0]
10065e054:     	str	x8, [sp, #0x80]
10065e058:     	stp	xzr, xzr, [x29, #-0xb8]
10065e05c:     	stur	xzr, [x29, #-0xc0]
10065e060:     	ldr	x8, [x24]
10065e064:     	subs	x8, x8, #0x1
10065e068:     	str	x8, [x24]
10065e06c:     	b.ne	0x10065e080 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x87c>
10065e070:     	ldr	x8, [x24, #0x8]
10065e074:     	ldr	x8, [x8, #0x30]
10065e078:     	mov	x0, x24
10065e07c:     	blr	x8
10065e080:     	ldr	x8, [sp, #0x48]
10065e084:     	cbz	x8, 0x10065e0b0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x8ac>
10065e088:     	ldr	x9, [sp, #0x48]
10065e08c:     	ldr	x8, [x9]
10065e090:     	subs	x8, x8, #0x1
10065e094:     	str	x8, [x9]
10065e098:     	b.ne	0x10065e0b0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x8ac>
10065e09c:     	ldr	x9, [sp, #0x48]
10065e0a0:     	ldr	x8, [x9, #0x8]
10065e0a4:     	ldr	x8, [x8, #0x30]
10065e0a8:     	mov	x0, x9
10065e0ac:     	blr	x8
10065e0b0:     	cbz	x26, 0x10065e0d4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x8d0>
10065e0b4:     	ldr	x8, [x26]
10065e0b8:     	subs	x8, x8, #0x1
10065e0bc:     	str	x8, [x26]
10065e0c0:     	b.ne	0x10065e0d4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x8d0>
10065e0c4:     	ldr	x8, [x26, #0x8]
10065e0c8:     	ldr	x8, [x8, #0x30]
10065e0cc:     	mov	x0, x26
10065e0d0:     	blr	x8
10065e0d4:     	ldr	q0, [sp, #0x70]
10065e0d8:     	stur	q0, [x29, #-0xc0]
10065e0dc:     	ldr	x8, [sp, #0x80]
10065e0e0:     	stur	x8, [x29, #-0xb0]
10065e0e4:     	mov	x24, x8
10065e0e8:     	cbz	x8, 0x10065dce8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x4e4>
10065e0ec:     	ldr	x8, [x24, #0x18]
10065e0f0:     	cmp	x8, x22
10065e0f4:     	b.eq	0x10065e148 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x944>
10065e0f8:     	mov	x0, x22
10065e0fc:     	mov	x1, x28
10065e100:     	bl	0x102443930 <_MAKE_TRACEBACK>
10065e104:     	str	x24, [x0, #0x10]
10065e108:     	ldr	x8, [x24]
10065e10c:     	add	x8, x8, #0x1
10065e110:     	str	x8, [x24]
10065e114:     	ldur	x8, [x29, #-0xb0]
10065e118:     	cbz	x8, 0x10065e144 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x940>
10065e11c:     	ldr	x9, [x8]
10065e120:     	subs	x9, x9, #0x1
10065e124:     	str	x9, [x8]
10065e128:     	b.ne	0x10065e144 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x940>
10065e12c:     	ldr	x9, [x8, #0x8]
10065e130:     	ldr	x9, [x9, #0x30]
10065e134:     	mov	x24, x0
10065e138:     	mov	x0, x8
10065e13c:     	blr	x9
10065e140:     	mov	x0, x24
10065e144:     	stur	x0, [x29, #-0xb0]
10065e148:     	stp	x21, x27, [sp, #0x10]
10065e14c:     	stp	x19, x23, [sp]
10065e150:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
10065e154:     	add	x1, x1, #0x278
10065e158:     	mov	x0, x22
10065e15c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10065e160:     	ldr	x0, [x25, #0x80]
10065e164:     	cmp	x22, x0
10065e168:     	b.ne	0x10065e18c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x988>
10065e16c:     	ldr	x8, [x0]
10065e170:     	subs	x8, x8, #0x1
10065e174:     	str	x8, [x0]
10065e178:     	b.ne	0x10065e188 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x984>
10065e17c:     	ldr	x8, [x0, #0x8]
10065e180:     	ldr	x8, [x8, #0x30]
10065e184:     	blr	x8
10065e188:     	str	xzr, [x25, #0x80]
10065e18c:     	ldr	x8, [x20, #0x38]
10065e190:     	ldr	x9, [x8, #0x8]
10065e194:     	ldp	x22, x9, [x9, #0x28]
10065e198:     	str	x9, [x8, #0x8]
10065e19c:     	mov	w8, #-0x1               ; =-1
10065e1a0:     	str	w8, [x22, #0x40]
10065e1a4:     	ldr	x0, [x22, #0x10]
10065e1a8:     	cbz	x0, 0x10065e1c0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x9bc>
10065e1ac:     	str	xzr, [x22, #0x10]
10065e1b0:     	ldr	x8, [x0]
10065e1b4:     	subs	x8, x8, #0x1
10065e1b8:     	str	x8, [x0]
10065e1bc:     	b.eq	0x10065e348 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xb44>
10065e1c0:     	ldr	x8, [x22]
10065e1c4:     	subs	x8, x8, #0x1
10065e1c8:     	str	x8, [x22]
10065e1cc:     	b.ne	0x10065e1e0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x9dc>
10065e1d0:     	ldr	x8, [x22, #0x8]
10065e1d4:     	ldr	x8, [x8, #0x30]
10065e1d8:     	mov	x0, x22
10065e1dc:     	blr	x8
10065e1e0:     	str	xzr, [x22, #0x88]
10065e1e4:     	ldur	q0, [x29, #-0xc0]
10065e1e8:     	str	q0, [sp, #0x50]
10065e1ec:     	ldur	x8, [x29, #-0xb0]
10065e1f0:     	str	x8, [sp, #0x60]
10065e1f4:     	stp	xzr, xzr, [x29, #-0xc0]
10065e1f8:     	stur	xzr, [x29, #-0xb0]
10065e1fc:     	cbz	x23, 0x10065e210 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xa0c>
10065e200:     	ldr	x8, [x23]
10065e204:     	subs	x8, x8, #0x1
10065e208:     	str	x8, [x23]
10065e20c:     	b.eq	0x10065e368 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xb64>
10065e210:     	ldr	x8, [x21]
10065e214:     	subs	x8, x8, #0x1
10065e218:     	str	x8, [x21]
10065e21c:     	b.ne	0x10065e230 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xa2c>
10065e220:     	ldr	x8, [x21, #0x8]
10065e224:     	ldr	x8, [x8, #0x30]
10065e228:     	mov	x0, x21
10065e22c:     	blr	x8
10065e230:     	cbz	x27, 0x10065e254 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xa50>
10065e234:     	ldr	x8, [x27]
10065e238:     	subs	x8, x8, #0x1
10065e23c:     	str	x8, [x27]
10065e240:     	b.ne	0x10065e254 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xa50>
10065e244:     	ldr	x8, [x27, #0x8]
10065e248:     	ldr	x8, [x8, #0x30]
10065e24c:     	mov	x0, x27
10065e250:     	blr	x8
10065e254:     	ldr	q0, [sp, #0x50]
10065e258:     	stur	q0, [x29, #-0xc0]
10065e25c:     	ldr	x8, [sp, #0x60]
10065e260:     	stur	x8, [x29, #-0xb0]
10065e264:     	ldr	x8, [x19]
10065e268:     	subs	x8, x8, #0x1
10065e26c:     	str	x8, [x19]
10065e270:     	b.ne	0x10065e284 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xa80>
10065e274:     	ldr	x8, [x19, #0x8]
10065e278:     	ldr	x8, [x8, #0x30]
10065e27c:     	mov	x0, x19
10065e280:     	blr	x8
10065e284:     	ldur	x8, [x29, #-0xb0]
10065e288:     	ldp	x0, x21, [x20, #0x60]
10065e28c:     	ldr	x19, [x20, #0x70]
10065e290:     	ldur	q0, [x29, #-0xc0]
10065e294:     	str	q0, [x20, #0x60]
10065e298:     	str	x8, [x20, #0x70]
10065e29c:     	cbz	x0, 0x10065e2bc <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xab8>
10065e2a0:     	ldr	x8, [x0]
10065e2a4:     	subs	x8, x8, #0x1
10065e2a8:     	str	x8, [x0]
10065e2ac:     	b.ne	0x10065e2bc <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xab8>
10065e2b0:     	ldr	x8, [x0, #0x8]
10065e2b4:     	ldr	x8, [x8, #0x30]
10065e2b8:     	blr	x8
10065e2bc:     	cbz	x21, 0x10065e2e0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xadc>
10065e2c0:     	ldr	x8, [x21]
10065e2c4:     	subs	x8, x8, #0x1
10065e2c8:     	str	x8, [x21]
10065e2cc:     	b.ne	0x10065e2e0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xadc>
10065e2d0:     	ldr	x8, [x21, #0x8]
10065e2d4:     	ldr	x8, [x8, #0x30]
10065e2d8:     	mov	x0, x21
10065e2dc:     	blr	x8
10065e2e0:     	mov	x0, #0x0                ; =0
10065e2e4:     	cbz	x19, 0x10065e310 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xb0c>
10065e2e8:     	ldr	x8, [x19]
10065e2ec:     	subs	x8, x8, #0x1
10065e2f0:     	str	x8, [x19]
10065e2f4:     	b.ne	0x10065e310 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xb0c>
10065e2f8:     	ldr	x8, [x19, #0x8]
10065e2fc:     	ldr	x8, [x8, #0x30]
10065e300:     	mov	x20, x0
10065e304:     	mov	x0, x19
10065e308:     	blr	x8
10065e30c:     	mov	x0, x20
10065e310:     	ldur	x8, [x29, #-0x60]
10065e314:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065e318:     	ldr	x9, [x9, #0x10]
10065e31c:     	ldr	x9, [x9]
10065e320:     	cmp	x9, x8
10065e324:     	b.ne	0x10065e740 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xf3c>
10065e328:     	ldp	x29, x30, [sp, #0x190]
10065e32c:     	ldp	x20, x19, [sp, #0x180]
10065e330:     	ldp	x22, x21, [sp, #0x170]
10065e334:     	ldp	x24, x23, [sp, #0x160]
10065e338:     	ldp	x26, x25, [sp, #0x150]
10065e33c:     	ldp	x28, x27, [sp, #0x140]
10065e340:     	add	sp, sp, #0x1a0
10065e344:     	ret
10065e348:     	ldr	x8, [x0, #0x8]
10065e34c:     	ldr	x8, [x8, #0x30]
10065e350:     	blr	x8
10065e354:     	ldr	x8, [x22]
10065e358:     	subs	x8, x8, #0x1
10065e35c:     	str	x8, [x22]
10065e360:     	b.ne	0x10065e1e0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x9dc>
10065e364:     	b	0x10065e1d0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x9cc>
10065e368:     	ldr	x8, [x23, #0x8]
10065e36c:     	ldr	x8, [x8, #0x30]
10065e370:     	mov	x0, x23
10065e374:     	blr	x8
10065e378:     	ldr	x8, [x21]
10065e37c:     	subs	x8, x8, #0x1
10065e380:     	str	x8, [x21]
10065e384:     	b.ne	0x10065e230 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xa2c>
10065e388:     	b	0x10065e220 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xa1c>
10065e38c:     	mov	w8, #0x20               ; =32
10065e390:     	str	w8, [x22, #0x28]
10065e394:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065e398:     	ldr	x2, [x8, #0x198]
10065e39c:     	mov	x0, x20
10065e3a0:     	ldr	x1, [sp, #0x38]
10065e3a4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10065e3a8:     	cbz	x0, 0x10065e3e0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xbdc>
10065e3ac:     	ldr	x8, [x0]
10065e3b0:     	subs	x8, x8, #0x1
10065e3b4:     	str	x8, [x0]
10065e3b8:     	b.ne	0x10065e034 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x830>
10065e3bc:     	ldr	x8, [x0, #0x8]
10065e3c0:     	ldr	x8, [x8, #0x30]
10065e3c4:     	blr	x8
10065e3c8:     	b	0x10065e034 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x830>
10065e3cc:     	ldr	x0, [x20, #0x140]
10065e3d0:     	str	x26, [x20, #0x140]
10065e3d4:     	ldr	x24, [sp, #0x40]
10065e3d8:     	cbnz	x0, 0x10065e508 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xd04>
10065e3dc:     	b	0x10065e524 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xd20>
10065e3e0:     	ldr	q0, [x20, #0x60]
10065e3e4:     	stur	q0, [x29, #-0xc0]
10065e3e8:     	ldr	x8, [x20, #0x70]
10065e3ec:     	stur	x8, [x29, #-0xb0]
10065e3f0:     	stp	xzr, xzr, [x20, #0x68]
10065e3f4:     	str	xzr, [x20, #0x60]
10065e3f8:     	add	x0, sp, #0x90
10065e3fc:     	bl	0x10065eadc <_RELEASE_ERROR_OCCURRED_STATE>
10065e400:     	mov	w28, #0x20              ; =32
10065e404:     	b	0x10065e044 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x840>
10065e408:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065e40c:     	ldr	x1, [x8, #0x168]
10065e410:     	bl	0x10065b4f8 <_GET_STRING_DICT_VALUE>
10065e414:     	mov	x1, x0
10065e418:     	b	0x10065e44c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xc48>
10065e41c:     	mov	x26, x25
10065e420:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
10065e424:     	add	x25, x25, #0x88
10065e428:     	ldr	x1, [x25, #0xe0]
10065e42c:     	ldr	x2, [x1, #0x18]
10065e430:     	mov	x0, x23
10065e434:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10065e438:     	str	x0, [x25]
10065e43c:     	mov	x25, x26
10065e440:     	tbnz	x0, #0x3f, 0x10065e450 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xc4c>
10065e444:     	add	x8, x24, x0, lsl #4
10065e448:     	ldr	x1, [x8, #0x8]
10065e44c:     	cbnz	x1, 0x10065d9d0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x1cc>
10065e450:     	sub	x1, x29, #0xc0
10065e454:     	sub	x2, x29, #0x80
10065e458:     	mov	x0, x20
10065e45c:     	bl	0x1024926c8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash.cold.1>
10065e460:     	tbz	w0, #0x0, 0x10065e47c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xc78>
10065e464:     	mov	x23, #0x0               ; =0
10065e468:     	mov	x27, #0x0               ; =0
10065e46c:     	mov	w28, #0x1f              ; =31
10065e470:     	ldur	x24, [x29, #-0xb0]
10065e474:     	cbnz	x24, 0x10065e0ec <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x8e8>
10065e478:     	b	0x10065dce8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x4e4>
10065e47c:     	ldur	x1, [x29, #-0x80]
10065e480:     	b	0x10065d9d0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x1cc>
10065e484:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10065e488:     	add	x0, x0, #0x9c7
10065e48c:     	mov	x1, x26
10065e490:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10065e494:     	mov	x0, x20
10065e498:     	bl	0x10065b7d0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10065e49c:     	tbz	w0, #0x0, 0x10065e5b4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xdb0>
10065e4a0:     	ldr	x24, [sp, #0x40]
10065e4a4:     	cbz	x27, 0x10065e4c8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xcc4>
10065e4a8:     	ldr	x8, [x27]
10065e4ac:     	subs	x8, x8, #0x1
10065e4b0:     	str	x8, [x27]
10065e4b4:     	b.ne	0x10065e4c8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xcc4>
10065e4b8:     	ldr	x8, [x27, #0x8]
10065e4bc:     	ldr	x8, [x8, #0x30]
10065e4c0:     	mov	x0, x27
10065e4c4:     	blr	x8
10065e4c8:     	ldr	x8, [x26]
10065e4cc:     	subs	x8, x8, #0x1
10065e4d0:     	str	x8, [x26]
10065e4d4:     	b.ne	0x10065e4e8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xce4>
10065e4d8:     	ldr	x8, [x26, #0x8]
10065e4dc:     	ldr	x8, [x8, #0x30]
10065e4e0:     	mov	x0, x26
10065e4e4:     	blr	x8
10065e4e8:     	mov	w8, #0x20               ; =32
10065e4ec:     	str	w8, [x22, #0x28]
10065e4f0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065e4f4:     	ldr	x2, [x8, #0x198]
10065e4f8:     	mov	x0, x20
10065e4fc:     	ldr	x1, [sp, #0x38]
10065e500:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10065e504:     	cbz	x0, 0x10065e6e0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xedc>
10065e508:     	ldr	x8, [x0]
10065e50c:     	subs	x8, x8, #0x1
10065e510:     	str	x8, [x0]
10065e514:     	b.ne	0x10065e524 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xd20>
10065e518:     	ldr	x8, [x0, #0x8]
10065e51c:     	ldr	x8, [x8, #0x30]
10065e520:     	blr	x8
10065e524:     	ldr	x8, [x24]
10065e528:     	subs	x8, x8, #0x1
10065e52c:     	str	x8, [x24]
10065e530:     	b.eq	0x10065e5fc <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xdf8>
10065e534:     	ldr	x9, [sp, #0x48]
10065e538:     	ldr	x8, [x9]
10065e53c:     	subs	x8, x8, #0x1
10065e540:     	str	x8, [x9]
10065e544:     	b.eq	0x10065e620 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xe1c>
10065e548:     	ldr	x0, [sp, #0x38]
10065e54c:     	ldr	x8, [x0]
10065e550:     	subs	x8, x8, #0x1
10065e554:     	str	x8, [x0]
10065e558:     	b.eq	0x10065e644 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xe40>
10065e55c:     	mov	w8, #0x23               ; =35
10065e560:     	str	w8, [x22, #0x28]
10065e564:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065e568:     	ldr	x2, [x8, #0x1a0]
10065e56c:     	mov	x0, x20
10065e570:     	mov	x1, x23
10065e574:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10065e578:     	cbz	x0, 0x10065e654 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xe50>
10065e57c:     	mov	x22, x0
10065e580:     	ldr	x0, [x20, #0x38]
10065e584:     	bl	0x10065bcb8 <_popFrameStack>
10065e588:     	ldr	x8, [x23]
10065e58c:     	subs	x8, x8, #0x1
10065e590:     	str	x8, [x23]
10065e594:     	b.eq	0x10065e67c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xe78>
10065e598:     	ldr	x8, [x21]
10065e59c:     	subs	x8, x8, #0x1
10065e5a0:     	str	x8, [x21]
10065e5a4:     	mov	x0, x22
10065e5a8:     	b.eq	0x10065e6a0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xe9c>
10065e5ac:     	cbnz	x27, 0x10065e6b8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xeb4>
10065e5b0:     	b	0x10065e2e8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xae4>
10065e5b4:     	ldr	q0, [x20, #0x60]
10065e5b8:     	stur	q0, [x29, #-0xc0]
10065e5bc:     	ldr	x8, [x20, #0x70]
10065e5c0:     	stp	xzr, xzr, [x20, #0x68]
10065e5c4:     	stur	xzr, [x20, #0x60]
10065e5c8:     	stur	x8, [x29, #-0x70]
10065e5cc:     	ldur	q0, [x29, #-0xc0]
10065e5d0:     	stur	q0, [x29, #-0x80]
10065e5d4:     	stp	xzr, xzr, [x29, #-0xb8]
10065e5d8:     	stur	xzr, [x29, #-0xc0]
10065e5dc:     	mov	w28, #0x21              ; =33
10065e5e0:     	cbz	x27, 0x10065ddfc <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x5f8>
10065e5e4:     	mov	x24, x27
10065e5e8:     	ldr	x8, [x27]
10065e5ec:     	subs	x8, x8, #0x1
10065e5f0:     	str	x8, [x27]
10065e5f4:     	b.ne	0x10065ddf8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x5f4>
10065e5f8:     	b	0x10065dde8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x5e4>
10065e5fc:     	ldr	x8, [x24, #0x8]
10065e600:     	ldr	x8, [x8, #0x30]
10065e604:     	mov	x0, x24
10065e608:     	blr	x8
10065e60c:     	ldr	x9, [sp, #0x48]
10065e610:     	ldr	x8, [x9]
10065e614:     	subs	x8, x8, #0x1
10065e618:     	str	x8, [x9]
10065e61c:     	b.ne	0x10065e548 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xd44>
10065e620:     	ldr	x0, [sp, #0x48]
10065e624:     	ldr	x8, [x0, #0x8]
10065e628:     	ldr	x8, [x8, #0x30]
10065e62c:     	blr	x8
10065e630:     	ldr	x0, [sp, #0x38]
10065e634:     	ldr	x8, [x0]
10065e638:     	subs	x8, x8, #0x1
10065e63c:     	str	x8, [x0]
10065e640:     	b.ne	0x10065e55c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xd58>
10065e644:     	ldr	x8, [x0, #0x8]
10065e648:     	ldr	x8, [x8, #0x30]
10065e64c:     	blr	x8
10065e650:     	b	0x10065e55c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xd58>
10065e654:     	ldr	q0, [x20, #0x60]
10065e658:     	stur	q0, [x29, #-0xc0]
10065e65c:     	ldr	x8, [x20, #0x70]
10065e660:     	stur	x8, [x29, #-0xb0]
10065e664:     	stp	xzr, xzr, [x20, #0x68]
10065e668:     	str	xzr, [x20, #0x60]
10065e66c:     	mov	w28, #0x23              ; =35
10065e670:     	mov	x24, x8
10065e674:     	cbnz	x8, 0x10065e0ec <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x8e8>
10065e678:     	b	0x10065dce8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x4e4>
10065e67c:     	ldr	x8, [x23, #0x8]
10065e680:     	ldr	x8, [x8, #0x30]
10065e684:     	mov	x0, x23
10065e688:     	blr	x8
10065e68c:     	ldr	x8, [x21]
10065e690:     	subs	x8, x8, #0x1
10065e694:     	str	x8, [x21]
10065e698:     	mov	x0, x22
10065e69c:     	b.ne	0x10065e5ac <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xda8>
10065e6a0:     	ldr	x8, [x21, #0x8]
10065e6a4:     	ldr	x8, [x8, #0x30]
10065e6a8:     	mov	x0, x21
10065e6ac:     	blr	x8
10065e6b0:     	mov	x0, x22
10065e6b4:     	cbz	x27, 0x10065e2e8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xae4>
10065e6b8:     	ldr	x8, [x27]
10065e6bc:     	subs	x8, x8, #0x1
10065e6c0:     	str	x8, [x27]
10065e6c4:     	b.ne	0x10065e2e8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xae4>
10065e6c8:     	ldr	x8, [x27, #0x8]
10065e6cc:     	ldr	x8, [x8, #0x30]
10065e6d0:     	mov	x0, x27
10065e6d4:     	blr	x8
10065e6d8:     	mov	x0, x22
10065e6dc:     	b	0x10065e2e8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0xae4>
10065e6e0:     	ldr	q0, [x20, #0x60]
10065e6e4:     	stur	q0, [x29, #-0xc0]
10065e6e8:     	ldr	x8, [x20, #0x70]
10065e6ec:     	stur	x8, [x29, #-0xb0]
10065e6f0:     	stp	xzr, xzr, [x20, #0x68]
10065e6f4:     	stur	xzr, [x20, #0x60]
10065e6f8:     	mov	w28, #0x20              ; =32
10065e6fc:     	b	0x10065e044 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x840>
10065e700:     	str	xzr, [x20, #0x90]
10065e704:     	mov	x0, x20
10065e708:     	bl	0x10065c088 <_SET_CURRENT_EXCEPTION_TYPE0>
10065e70c:     	ldr	x8, [x20, #0x60]
10065e710:     	stur	x8, [x29, #-0xc0]
10065e714:     	mov	w28, #0x21              ; =33
10065e718:     	b	0x10065ddb8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x5b4>
10065e71c:     	mov	w28, #0x20              ; =32
10065e720:     	ldur	x8, [x29, #-0xb0]
10065e724:     	cbnz	x8, 0x10065dfc0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x7bc>
10065e728:     	b	0x10065dfd4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x7d0>
10065e72c:     	mov	w28, #0x20              ; =32
10065e730:     	ldr	x24, [sp, #0x40]
10065e734:     	ldur	x8, [x29, #-0xb0]
10065e738:     	cbnz	x8, 0x10065dfc0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x7bc>
10065e73c:     	b	0x10065dfd4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash+0x7d0>
10065e740:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

000000010065eb74 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda>:
10065eb74:     	sub	sp, sp, #0x80
10065eb78:     	stp	x26, x25, [sp, #0x30]
10065eb7c:     	stp	x24, x23, [sp, #0x40]
10065eb80:     	stp	x22, x21, [sp, #0x50]
10065eb84:     	stp	x20, x19, [sp, #0x60]
10065eb88:     	stp	x29, x30, [sp, #0x70]
10065eb8c:     	add	x29, sp, #0x70
10065eb90:     	mov	x20, x1
10065eb94:     	mov	x19, x0
10065eb98:     	stp	xzr, xzr, [sp, #0x10]
10065eb9c:     	str	xzr, [sp, #0x20]
10065eba0:     	adrp	x23, 0x1025fb000 <__MergedGlobals.98+0x20>
10065eba4:     	ldr	x21, [x23, #0x90]
10065eba8:     	cbz	x21, 0x10065ebe8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x74>
10065ebac:     	ldr	x8, [x21]
10065ebb0:     	cmp	x8, #0x2
10065ebb4:     	b.lt	0x10065ebc4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x50>
10065ebb8:     	sub	x8, x8, #0x1
10065ebbc:     	str	x8, [x21]
10065ebc0:     	b	0x10065ebe8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x74>
10065ebc4:     	ldr	x9, [x21, #0x10]
10065ebc8:     	cbz	x9, 0x10065ec10 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x9c>
10065ebcc:     	subs	x8, x8, #0x1
10065ebd0:     	str	x8, [x21]
10065ebd4:     	b.ne	0x10065ebe8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x74>
10065ebd8:     	ldr	x8, [x21, #0x8]
10065ebdc:     	ldr	x8, [x8, #0x30]
10065ebe0:     	mov	x0, x21
10065ebe4:     	blr	x8
10065ebe8:     	adrp	x22, 0x1025fb000 <__MergedGlobals.98+0x20>
10065ebec:     	add	x22, x22, #0x0
10065ebf0:     	ldr	x1, [x22]
10065ebf4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10065ebf8:     	ldr	x2, [x8, #0x8d0]
10065ebfc:     	mov	x0, x19
10065ec00:     	mov	w3, #0x8                ; =8
10065ec04:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10065ec08:     	mov	x21, x0
10065ec0c:     	str	x0, [x22, #0x90]
10065ec10:     	ldr	x9, [x19, #0x38]
10065ec14:     	add	x10, x21, #0x58
10065ec18:     	ldr	x8, [x9, #0x8]
10065ec1c:     	str	x8, [x21, #0x88]
10065ec20:     	str	x10, [x9, #0x8]
10065ec24:     	cbz	x8, 0x10065ec70 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0xfc>
10065ec28:     	ldrb	w9, [x8, #0x45]
10065ec2c:     	cmp	w9, #0x1
10065ec30:     	b.eq	0x10065ec50 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0xdc>
10065ec34:     	ldr	x9, [x8, #0x38]
10065ec38:     	ldr	x10, [x8, #0x20]
10065ec3c:     	ldrsw	x11, [x10, #0xa8]
10065ec40:     	add	x10, x10, x11, lsl #1
10065ec44:     	add	x10, x10, #0xb8
10065ec48:     	cmp	x9, x10
10065ec4c:     	b.lo	0x10065ec70 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0xfc>
10065ec50:     	ldr	x9, [x21, #0x80]
10065ec54:     	cbz	x9, 0x10065ec70 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0xfc>
10065ec58:     	ldr	x8, [x8, #0x28]
10065ec5c:     	str	x8, [x9, #0x10]
10065ec60:     	cbz	x8, 0x10065ec70 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0xfc>
10065ec64:     	ldr	x9, [x8]
10065ec68:     	add	x9, x9, #0x1
10065ec6c:     	str	x9, [x8]
10065ec70:     	str	wzr, [x21, #0x40]
10065ec74:     	ldr	x8, [x21]
10065ec78:     	add	x8, x8, #0x1
10065ec7c:     	str	x8, [x21]
10065ec80:     	ldr	x8, [x20, #0xd8]
10065ec84:     	ldr	x1, [x8, #0x10]
10065ec88:     	cbz	x1, 0x10065ed58 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x1e4>
10065ec8c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10065ec90:     	add	x8, x8, #0xf78
10065ec94:     	ldr	x2, [x8, #0x190]
10065ec98:     	mov	x0, x19
10065ec9c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10065eca0:     	cbz	x0, 0x10065ee4c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x2d8>
10065eca4:     	mov	x22, x0
10065eca8:     	bl	0x10065f054 <_module_var_accessor_backend$services$canvas_collaboration$assets$CHUNK_BYTES>
10065ecac:     	cbz	x0, 0x10065eea0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x32c>
10065ecb0:     	mov	x2, x0
10065ecb4:     	mov	w8, #0x21               ; =33
10065ecb8:     	str	w8, [x21, #0x28]
10065ecbc:     	mov	x0, x19
10065ecc0:     	mov	x1, x22
10065ecc4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10065ecc8:     	ldr	x8, [x22]
10065eccc:     	subs	x8, x8, #0x1
10065ecd0:     	str	x8, [x22]
10065ecd4:     	b.eq	0x10065ee30 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x2bc>
10065ecd8:     	cbz	x0, 0x10065ee4c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x2d8>
10065ecdc:     	ldr	x8, [x19, #0x38]
10065ece0:     	ldr	x9, [x8, #0x8]
10065ece4:     	ldp	x19, x9, [x9, #0x28]
10065ece8:     	str	x9, [x8, #0x8]
10065ecec:     	mov	w8, #-0x1               ; =-1
10065ecf0:     	str	w8, [x19, #0x40]
10065ecf4:     	ldr	x8, [x19, #0x10]
10065ecf8:     	cbz	x8, 0x10065ed28 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x1b4>
10065ecfc:     	str	xzr, [x19, #0x10]
10065ed00:     	ldr	x9, [x8]
10065ed04:     	subs	x9, x9, #0x1
10065ed08:     	str	x9, [x8]
10065ed0c:     	b.ne	0x10065ed28 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x1b4>
10065ed10:     	ldr	x9, [x8, #0x8]
10065ed14:     	ldr	x9, [x9, #0x30]
10065ed18:     	mov	x20, x0
10065ed1c:     	mov	x0, x8
10065ed20:     	blr	x9
10065ed24:     	mov	x0, x20
10065ed28:     	ldr	x8, [x19]
10065ed2c:     	subs	x8, x8, #0x1
10065ed30:     	str	x8, [x19]
10065ed34:     	b.ne	0x10065ed50 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x1dc>
10065ed38:     	ldr	x8, [x19, #0x8]
10065ed3c:     	ldr	x8, [x8, #0x30]
10065ed40:     	mov	x20, x0
10065ed44:     	mov	x0, x19
10065ed48:     	blr	x8
10065ed4c:     	mov	x0, x20
10065ed50:     	str	xzr, [x19, #0x88]
10065ed54:     	b	0x10065f018 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x4a4>
10065ed58:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065ed5c:     	ldr	x2, [x8, #0x1a8]
10065ed60:     	add	x1, sp, #0x10
10065ed64:     	mov	x0, x19
10065ed68:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
10065ed6c:     	ldr	x8, [sp, #0x10]
10065ed70:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065ed74:     	ldr	x25, [x25, #0x388]
10065ed78:     	cmp	x8, x25
10065ed7c:     	b.eq	0x10065ed9c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x228>
10065ed80:     	cbz	x8, 0x10065ed9c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x228>
10065ed84:     	add	x8, sp, #0x10
10065ed88:     	add	x1, sp, #0x10
10065ed8c:     	orr	x2, x8, #0x8
10065ed90:     	add	x3, x8, #0x10
10065ed94:     	mov	x0, x19
10065ed98:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10065ed9c:     	ldr	x22, [sp, #0x18]
10065eda0:     	ldr	x24, [x19, #0x140]
10065eda4:     	cmp	x24, x22
10065eda8:     	b.eq	0x10065ee64 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x2f0>
10065edac:     	cbz	x24, 0x10065ee64 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x2f0>
10065edb0:     	cmp	x24, x25
10065edb4:     	b.eq	0x10065ee64 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x2f0>
10065edb8:     	mov	x0, x24
10065edbc:     	mov	x8, x0
10065edc0:     	ldr	x0, [x0, #0x30]
10065edc4:     	cbz	x0, 0x10065edf0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x27c>
10065edc8:     	cmp	x0, x22
10065edcc:     	b.ne	0x10065edbc <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x248>
10065edd0:     	str	xzr, [x8, #0x30]
10065edd4:     	ldr	x8, [x0]
10065edd8:     	subs	x8, x8, #0x1
10065eddc:     	str	x8, [x0]
10065ede0:     	b.ne	0x10065edf0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x27c>
10065ede4:     	ldr	x8, [x0, #0x8]
10065ede8:     	ldr	x8, [x8, #0x30]
10065edec:     	blr	x8
10065edf0:     	ldr	x8, [x24]
10065edf4:     	add	x8, x8, #0x1
10065edf8:     	str	x8, [x24]
10065edfc:     	ldr	x0, [x22, #0x30]
10065ee00:     	str	x24, [x22, #0x30]
10065ee04:     	cbz	x0, 0x10065ee64 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x2f0>
10065ee08:     	ldr	x8, [x0]
10065ee0c:     	subs	x8, x8, #0x1
10065ee10:     	str	x8, [x0]
10065ee14:     	b.ne	0x10065ee64 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x2f0>
10065ee18:     	ldr	x8, [x0, #0x8]
10065ee1c:     	ldr	x8, [x8, #0x30]
10065ee20:     	blr	x8
10065ee24:     	ldr	x22, [sp, #0x20]
10065ee28:     	cbnz	x22, 0x10065ee6c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x2f8>
10065ee2c:     	b	0x10065eeb8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x344>
10065ee30:     	ldr	x8, [x22, #0x8]
10065ee34:     	ldr	x8, [x8, #0x30]
10065ee38:     	mov	x24, x0
10065ee3c:     	mov	x0, x22
10065ee40:     	blr	x8
10065ee44:     	mov	x0, x24
10065ee48:     	cbnz	x24, 0x10065ecdc <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x168>
10065ee4c:     	ldr	q0, [x19, #0x60]
10065ee50:     	str	q0, [sp, #0x10]
10065ee54:     	ldr	x8, [x19, #0x70]
10065ee58:     	str	x8, [sp, #0x20]
10065ee5c:     	stp	xzr, xzr, [x19, #0x68]
10065ee60:     	str	xzr, [x19, #0x60]
10065ee64:     	ldr	x22, [sp, #0x20]
10065ee68:     	cbz	x22, 0x10065eeb8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x344>
10065ee6c:     	ldr	x8, [x22, #0x18]
10065ee70:     	cmp	x8, x21
10065ee74:     	b.eq	0x10065eef8 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x384>
10065ee78:     	mov	x0, x21
10065ee7c:     	mov	w1, #0x21               ; =33
10065ee80:     	bl	0x102443930 <_MAKE_TRACEBACK>
10065ee84:     	str	x22, [x0, #0x10]
10065ee88:     	ldr	x8, [x22]
10065ee8c:     	add	x8, x8, #0x1
10065ee90:     	str	x8, [x22]
10065ee94:     	ldr	x8, [sp, #0x20]
10065ee98:     	cbnz	x8, 0x10065eecc <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x358>
10065ee9c:     	b	0x10065eef4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x380>
10065eea0:     	add	x1, sp, #0x10
10065eea4:     	mov	x0, x19
10065eea8:     	mov	x2, x22
10065eeac:     	bl	0x102492794 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda.cold.1>
10065eeb0:     	ldr	x22, [sp, #0x20]
10065eeb4:     	cbnz	x22, 0x10065ee6c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x2f8>
10065eeb8:     	mov	x0, x21
10065eebc:     	mov	w1, #0x21               ; =33
10065eec0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10065eec4:     	ldr	x8, [sp, #0x20]
10065eec8:     	cbz	x8, 0x10065eef4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x380>
10065eecc:     	ldr	x9, [x8]
10065eed0:     	subs	x9, x9, #0x1
10065eed4:     	str	x9, [x8]
10065eed8:     	b.ne	0x10065eef4 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x380>
10065eedc:     	ldr	x9, [x8, #0x8]
10065eee0:     	ldr	x9, [x9, #0x30]
10065eee4:     	mov	x22, x0
10065eee8:     	mov	x0, x8
10065eeec:     	blr	x9
10065eef0:     	mov	x0, x22
10065eef4:     	str	x0, [sp, #0x20]
10065eef8:     	ldr	x8, [x20, #0xd8]
10065eefc:     	str	x8, [sp]
10065ef00:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10065ef04:     	add	x1, x1, #0x934
10065ef08:     	mov	x0, x21
10065ef0c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10065ef10:     	ldr	x0, [x23, #0x90]
10065ef14:     	cmp	x21, x0
10065ef18:     	b.ne	0x10065ef3c <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x3c8>
10065ef1c:     	ldr	x8, [x0]
10065ef20:     	subs	x8, x8, #0x1
10065ef24:     	str	x8, [x0]
10065ef28:     	b.ne	0x10065ef38 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x3c4>
10065ef2c:     	ldr	x8, [x0, #0x8]
10065ef30:     	ldr	x8, [x8, #0x30]
10065ef34:     	blr	x8
10065ef38:     	str	xzr, [x23, #0x90]
10065ef3c:     	ldr	x8, [x19, #0x38]
10065ef40:     	ldr	x9, [x8, #0x8]
10065ef44:     	ldp	x20, x9, [x9, #0x28]
10065ef48:     	str	x9, [x8, #0x8]
10065ef4c:     	mov	w8, #-0x1               ; =-1
10065ef50:     	str	w8, [x20, #0x40]
10065ef54:     	ldr	x0, [x20, #0x10]
10065ef58:     	cbz	x0, 0x10065ef70 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x3fc>
10065ef5c:     	str	xzr, [x20, #0x10]
10065ef60:     	ldr	x8, [x0]
10065ef64:     	subs	x8, x8, #0x1
10065ef68:     	str	x8, [x0]
10065ef6c:     	b.eq	0x10065f034 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x4c0>
10065ef70:     	ldr	x8, [x20]
10065ef74:     	subs	x8, x8, #0x1
10065ef78:     	str	x8, [x20]
10065ef7c:     	b.ne	0x10065ef90 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x41c>
10065ef80:     	ldr	x8, [x20, #0x8]
10065ef84:     	ldr	x8, [x8, #0x30]
10065ef88:     	mov	x0, x20
10065ef8c:     	blr	x8
10065ef90:     	str	xzr, [x20, #0x88]
10065ef94:     	ldr	x8, [sp, #0x20]
10065ef98:     	ldp	x0, x21, [x19, #0x60]
10065ef9c:     	ldr	x20, [x19, #0x70]
10065efa0:     	ldr	q0, [sp, #0x10]
10065efa4:     	str	q0, [x19, #0x60]
10065efa8:     	str	x8, [x19, #0x70]
10065efac:     	cbz	x0, 0x10065efcc <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x458>
10065efb0:     	ldr	x8, [x0]
10065efb4:     	subs	x8, x8, #0x1
10065efb8:     	str	x8, [x0]
10065efbc:     	b.ne	0x10065efcc <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x458>
10065efc0:     	ldr	x8, [x0, #0x8]
10065efc4:     	ldr	x8, [x8, #0x30]
10065efc8:     	blr	x8
10065efcc:     	cbz	x21, 0x10065eff0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x47c>
10065efd0:     	ldr	x8, [x21]
10065efd4:     	subs	x8, x8, #0x1
10065efd8:     	str	x8, [x21]
10065efdc:     	b.ne	0x10065eff0 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x47c>
10065efe0:     	ldr	x8, [x21, #0x8]
10065efe4:     	ldr	x8, [x8, #0x30]
10065efe8:     	mov	x0, x21
10065efec:     	blr	x8
10065eff0:     	cbz	x20, 0x10065f014 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x4a0>
10065eff4:     	ldr	x8, [x20]
10065eff8:     	subs	x8, x8, #0x1
10065effc:     	str	x8, [x20]
10065f000:     	b.ne	0x10065f014 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x4a0>
10065f004:     	ldr	x8, [x20, #0x8]
10065f008:     	ldr	x8, [x8, #0x30]
10065f00c:     	mov	x0, x20
10065f010:     	blr	x8
10065f014:     	mov	x0, #0x0                ; =0
10065f018:     	ldp	x29, x30, [sp, #0x70]
10065f01c:     	ldp	x20, x19, [sp, #0x60]
10065f020:     	ldp	x22, x21, [sp, #0x50]
10065f024:     	ldp	x24, x23, [sp, #0x40]
10065f028:     	ldp	x26, x25, [sp, #0x30]
10065f02c:     	add	sp, sp, #0x80
10065f030:     	ret
10065f034:     	ldr	x8, [x0, #0x8]
10065f038:     	ldr	x8, [x8, #0x30]
10065f03c:     	blr	x8
10065f040:     	ldr	x8, [x20]
10065f044:     	subs	x8, x8, #0x1
10065f048:     	str	x8, [x20]
10065f04c:     	b.ne	0x10065ef90 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x41c>
10065f050:     	b	0x10065ef80 <_impl_backend$services$canvas_collaboration$assets$$$function__3_file_hash$$$function__1_lambda+0x40c>

000000010065f178 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source>:
10065f178:     	sub	sp, sp, #0x140
10065f17c:     	stp	x28, x27, [sp, #0xe0]
10065f180:     	stp	x26, x25, [sp, #0xf0]
10065f184:     	stp	x24, x23, [sp, #0x100]
10065f188:     	stp	x22, x21, [sp, #0x110]
10065f18c:     	stp	x20, x19, [sp, #0x120]
10065f190:     	stp	x29, x30, [sp, #0x130]
10065f194:     	add	x29, sp, #0x130
10065f198:     	mov	x23, x0
10065f19c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065f1a0:     	ldr	x8, [x8, #0x10]
10065f1a4:     	ldr	x8, [x8]
10065f1a8:     	stur	x8, [x29, #-0x60]
10065f1ac:     	ldp	x22, x21, [x2]
10065f1b0:     	ldp	x20, x19, [x2, #0x10]
10065f1b4:     	stp	xzr, xzr, [sp, #0x70]
10065f1b8:     	str	xzr, [sp, #0x80]
10065f1bc:     	adrp	x28, 0x1025fb000 <__MergedGlobals.98+0x20>
10065f1c0:     	ldr	x25, [x28, #0xa0]
10065f1c4:     	cbz	x25, 0x10065f204 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x8c>
10065f1c8:     	ldr	x8, [x25]
10065f1cc:     	cmp	x8, #0x2
10065f1d0:     	b.lt	0x10065f1e0 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x68>
10065f1d4:     	sub	x8, x8, #0x1
10065f1d8:     	str	x8, [x25]
10065f1dc:     	b	0x10065f204 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x8c>
10065f1e0:     	ldr	x9, [x25, #0x10]
10065f1e4:     	cbz	x9, 0x10065f22c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xb4>
10065f1e8:     	subs	x8, x8, #0x1
10065f1ec:     	str	x8, [x25]
10065f1f0:     	b.ne	0x10065f204 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x8c>
10065f1f4:     	ldr	x8, [x25, #0x8]
10065f1f8:     	ldr	x8, [x8, #0x30]
10065f1fc:     	mov	x0, x25
10065f200:     	blr	x8
10065f204:     	adrp	x24, 0x1025fb000 <__MergedGlobals.98+0x20>
10065f208:     	add	x24, x24, #0x8
10065f20c:     	ldr	x1, [x24]
10065f210:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10065f214:     	ldr	x2, [x8, #0x8d0]
10065f218:     	mov	x0, x23
10065f21c:     	mov	w3, #0x30               ; =48
10065f220:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10065f224:     	mov	x25, x0
10065f228:     	str	x0, [x24, #0x98]
10065f22c:     	ldr	x9, [x23, #0x38]
10065f230:     	add	x10, x25, #0x58
10065f234:     	ldr	x8, [x9, #0x8]
10065f238:     	str	x8, [x25, #0x88]
10065f23c:     	str	x10, [x9, #0x8]
10065f240:     	cbz	x8, 0x10065f28c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x114>
10065f244:     	ldrb	w9, [x8, #0x45]
10065f248:     	cmp	w9, #0x1
10065f24c:     	b.eq	0x10065f26c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xf4>
10065f250:     	ldr	x9, [x8, #0x38]
10065f254:     	ldr	x10, [x8, #0x20]
10065f258:     	ldrsw	x11, [x10, #0xa8]
10065f25c:     	add	x10, x10, x11, lsl #1
10065f260:     	add	x10, x10, #0xb8
10065f264:     	cmp	x9, x10
10065f268:     	b.lo	0x10065f28c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x114>
10065f26c:     	ldr	x9, [x25, #0x80]
10065f270:     	cbz	x9, 0x10065f28c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x114>
10065f274:     	ldr	x8, [x8, #0x28]
10065f278:     	str	x8, [x9, #0x10]
10065f27c:     	cbz	x8, 0x10065f28c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x114>
10065f280:     	ldr	x9, [x8]
10065f284:     	add	x9, x9, #0x1
10065f288:     	str	x9, [x8]
10065f28c:     	str	wzr, [x25, #0x40]
10065f290:     	ldr	x8, [x25]
10065f294:     	add	x8, x8, #0x1
10065f298:     	str	x8, [x25]
10065f29c:     	adrp	x26, 0x1025fb000 <__MergedGlobals.98+0x20>
10065f2a0:     	add	x26, x26, #0x1b8
10065f2a4:     	ldr	x27, [x26, #0x8]
10065f2a8:     	mov	x0, x23
10065f2ac:     	mov	w1, #0x2                ; =2
10065f2b0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10065f2b4:     	mov	x24, x0
10065f2b8:     	ldr	x8, [x20]
10065f2bc:     	add	x8, x8, #0x1
10065f2c0:     	str	x8, [x20]
10065f2c4:     	str	x20, [x0, #0x18]
10065f2c8:     	ldr	x8, [x19]
10065f2cc:     	add	x8, x8, #0x1
10065f2d0:     	str	x8, [x19]
10065f2d4:     	str	x19, [x0, #0x20]
10065f2d8:     	mov	w8, #0x27               ; =39
10065f2dc:     	str	w8, [x25, #0x28]
10065f2e0:     	stp	x27, x0, [sp, #0x90]
10065f2e4:     	ldr	x2, [x26]
10065f2e8:     	add	x3, sp, #0x90
10065f2ec:     	mov	x0, x23
10065f2f0:     	mov	x1, x22
10065f2f4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10065f2f8:     	mov	x26, x0
10065f2fc:     	ldr	x8, [x24]
10065f300:     	subs	x8, x8, #0x1
10065f304:     	str	x8, [x24]
10065f308:     	b.eq	0x10065f3a4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x22c>
10065f30c:     	cbz	x26, 0x10065f3b8 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x240>
10065f310:     	mov	w8, #0x27               ; =39
10065f314:     	str	w8, [x25, #0x28]
10065f318:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065f31c:     	ldr	x2, [x8, #0x1c8]
10065f320:     	mov	x0, x23
10065f324:     	mov	x1, x26
10065f328:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10065f32c:     	mov	x24, x0
10065f330:     	ldr	x8, [x26]
10065f334:     	subs	x8, x8, #0x1
10065f338:     	str	x8, [x26]
10065f33c:     	b.eq	0x10065f3c0 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x248>
10065f340:     	cbz	x24, 0x10065f3d4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x25c>
10065f344:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065f348:     	ldr	x8, [x8, #0x3a0]
10065f34c:     	cmp	x24, x8
10065f350:     	b.eq	0x10065f74c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x5d4>
10065f354:     	mov	x26, #0x0               ; =0
10065f358:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065f35c:     	ldr	x8, [x8, #0x380]
10065f360:     	cmp	x24, x8
10065f364:     	b.eq	0x10065fbf4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xa7c>
10065f368:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065f36c:     	ldr	x8, [x8, #0x388]
10065f370:     	cmp	x24, x8
10065f374:     	b.eq	0x10065fbf4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xa7c>
10065f378:     	ldr	x8, [x24, #0x8]
10065f37c:     	ldr	x9, [x8, #0x60]
10065f380:     	cbz	x9, 0x10065f708 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x590>
10065f384:     	ldr	x9, [x9, #0x48]
10065f388:     	cbz	x9, 0x10065f708 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x590>
10065f38c:     	mov	x0, x24
10065f390:     	blr	x9
10065f394:     	sxtw	x0, w0
10065f398:     	cmp	x0, #0x0
10065f39c:     	b.gt	0x10065f74c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x5d4>
10065f3a0:     	b	0x10065f8b4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x73c>
10065f3a4:     	ldr	x8, [x24, #0x8]
10065f3a8:     	ldr	x8, [x8, #0x30]
10065f3ac:     	mov	x0, x24
10065f3b0:     	blr	x8
10065f3b4:     	cbnz	x26, 0x10065f310 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x198>
10065f3b8:     	mov	x24, #0x0               ; =0
10065f3bc:     	b	0x10065f3d8 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x260>
10065f3c0:     	ldr	x8, [x26, #0x8]
10065f3c4:     	ldr	x8, [x8, #0x30]
10065f3c8:     	mov	x0, x26
10065f3cc:     	blr	x8
10065f3d0:     	cbnz	x24, 0x10065f344 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x1cc>
10065f3d4:     	mov	x26, #0x0               ; =0
10065f3d8:     	ldr	q0, [x23, #0x60]
10065f3dc:     	str	q0, [sp, #0x70]
10065f3e0:     	ldr	x27, [x23, #0x70]
10065f3e4:     	str	x27, [sp, #0x80]
10065f3e8:     	stp	xzr, xzr, [x23, #0x68]
10065f3ec:     	str	xzr, [x23, #0x60]
10065f3f0:     	mov	w1, #0x27               ; =39
10065f3f4:     	cbz	x27, 0x10065f428 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x2b0>
10065f3f8:     	ldr	x8, [x27, #0x18]
10065f3fc:     	cmp	x8, x25
10065f400:     	b.eq	0x10065f464 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x2ec>
10065f404:     	mov	x0, x25
10065f408:     	bl	0x102443930 <_MAKE_TRACEBACK>
10065f40c:     	str	x27, [x0, #0x10]
10065f410:     	ldr	x8, [x27]
10065f414:     	add	x8, x8, #0x1
10065f418:     	str	x8, [x27]
10065f41c:     	ldr	x8, [sp, #0x80]
10065f420:     	cbnz	x8, 0x10065f438 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x2c0>
10065f424:     	b	0x10065f460 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x2e8>
10065f428:     	mov	x0, x25
10065f42c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10065f430:     	ldr	x8, [sp, #0x80]
10065f434:     	cbz	x8, 0x10065f460 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x2e8>
10065f438:     	ldr	x9, [x8]
10065f43c:     	subs	x9, x9, #0x1
10065f440:     	str	x9, [x8]
10065f444:     	b.ne	0x10065f460 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x2e8>
10065f448:     	ldr	x9, [x8, #0x8]
10065f44c:     	ldr	x9, [x9, #0x30]
10065f450:     	mov	x27, x0
10065f454:     	mov	x0, x8
10065f458:     	blr	x9
10065f45c:     	mov	x0, x27
10065f460:     	str	x0, [sp, #0x80]
10065f464:     	stp	x24, x26, [sp, #0x20]
10065f468:     	stp	x20, x19, [sp, #0x10]
10065f46c:     	stp	x22, x21, [sp]
10065f470:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10065f474:     	add	x1, x1, #0xd69
10065f478:     	mov	x0, x25
10065f47c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10065f480:     	ldr	x0, [x28, #0xa0]
10065f484:     	cmp	x25, x0
10065f488:     	b.ne	0x10065f4ac <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x334>
10065f48c:     	ldr	x8, [x0]
10065f490:     	subs	x8, x8, #0x1
10065f494:     	str	x8, [x0]
10065f498:     	b.ne	0x10065f4a8 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x330>
10065f49c:     	ldr	x8, [x0, #0x8]
10065f4a0:     	ldr	x8, [x8, #0x30]
10065f4a4:     	blr	x8
10065f4a8:     	str	xzr, [x28, #0xa0]
10065f4ac:     	ldr	x8, [x23, #0x38]
10065f4b0:     	ldr	x9, [x8, #0x8]
10065f4b4:     	ldp	x25, x9, [x9, #0x28]
10065f4b8:     	str	x9, [x8, #0x8]
10065f4bc:     	mov	w8, #-0x1               ; =-1
10065f4c0:     	str	w8, [x25, #0x40]
10065f4c4:     	ldr	x0, [x25, #0x10]
10065f4c8:     	cbz	x0, 0x10065f4e0 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x368>
10065f4cc:     	str	xzr, [x25, #0x10]
10065f4d0:     	ldr	x8, [x0]
10065f4d4:     	subs	x8, x8, #0x1
10065f4d8:     	str	x8, [x0]
10065f4dc:     	b.eq	0x10065f6e8 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x570>
10065f4e0:     	ldr	x8, [x25]
10065f4e4:     	subs	x8, x8, #0x1
10065f4e8:     	str	x8, [x25]
10065f4ec:     	b.ne	0x10065f500 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x388>
10065f4f0:     	ldr	x8, [x25, #0x8]
10065f4f4:     	ldr	x8, [x8, #0x30]
10065f4f8:     	mov	x0, x25
10065f4fc:     	blr	x8
10065f500:     	str	xzr, [x25, #0x88]
10065f504:     	ldr	q0, [sp, #0x70]
10065f508:     	str	q0, [sp, #0x50]
10065f50c:     	ldr	x8, [sp, #0x80]
10065f510:     	str	x8, [sp, #0x60]
10065f514:     	stp	xzr, xzr, [sp, #0x70]
10065f518:     	str	xzr, [sp, #0x80]
10065f51c:     	cbz	x24, 0x10065f540 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x3c8>
10065f520:     	ldr	x8, [x24]
10065f524:     	subs	x8, x8, #0x1
10065f528:     	str	x8, [x24]
10065f52c:     	b.ne	0x10065f540 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x3c8>
10065f530:     	ldr	x8, [x24, #0x8]
10065f534:     	ldr	x8, [x8, #0x30]
10065f538:     	mov	x0, x24
10065f53c:     	blr	x8
10065f540:     	cbz	x26, 0x10065f564 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x3ec>
10065f544:     	ldr	x8, [x26]
10065f548:     	subs	x8, x8, #0x1
10065f54c:     	str	x8, [x26]
10065f550:     	b.ne	0x10065f564 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x3ec>
10065f554:     	ldr	x8, [x26, #0x8]
10065f558:     	ldr	x8, [x8, #0x30]
10065f55c:     	mov	x0, x26
10065f560:     	blr	x8
10065f564:     	ldr	q0, [sp, #0x50]
10065f568:     	str	q0, [sp, #0x70]
10065f56c:     	ldr	x8, [sp, #0x60]
10065f570:     	str	x8, [sp, #0x80]
10065f574:     	ldr	x8, [x22]
10065f578:     	subs	x8, x8, #0x1
10065f57c:     	str	x8, [x22]
10065f580:     	b.eq	0x10065f674 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x4fc>
10065f584:     	ldr	x8, [x21]
10065f588:     	subs	x8, x8, #0x1
10065f58c:     	str	x8, [x21]
10065f590:     	b.eq	0x10065f694 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x51c>
10065f594:     	ldr	x8, [x20]
10065f598:     	subs	x8, x8, #0x1
10065f59c:     	str	x8, [x20]
10065f5a0:     	b.eq	0x10065f6b4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x53c>
10065f5a4:     	ldr	x8, [x19]
10065f5a8:     	subs	x8, x8, #0x1
10065f5ac:     	str	x8, [x19]
10065f5b0:     	b.eq	0x10065f6d4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x55c>
10065f5b4:     	ldr	x8, [sp, #0x80]
10065f5b8:     	ldp	x0, x20, [x23, #0x60]
10065f5bc:     	ldr	x19, [x23, #0x70]
10065f5c0:     	ldr	q0, [sp, #0x70]
10065f5c4:     	str	q0, [x23, #0x60]
10065f5c8:     	str	x8, [x23, #0x70]
10065f5cc:     	cbz	x0, 0x10065f5ec <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x474>
10065f5d0:     	ldr	x8, [x0]
10065f5d4:     	subs	x8, x8, #0x1
10065f5d8:     	str	x8, [x0]
10065f5dc:     	b.ne	0x10065f5ec <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x474>
10065f5e0:     	ldr	x8, [x0, #0x8]
10065f5e4:     	ldr	x8, [x8, #0x30]
10065f5e8:     	blr	x8
10065f5ec:     	cbz	x20, 0x10065f610 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x498>
10065f5f0:     	ldr	x8, [x20]
10065f5f4:     	subs	x8, x8, #0x1
10065f5f8:     	str	x8, [x20]
10065f5fc:     	b.ne	0x10065f610 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x498>
10065f600:     	ldr	x8, [x20, #0x8]
10065f604:     	ldr	x8, [x8, #0x30]
10065f608:     	mov	x0, x20
10065f60c:     	blr	x8
10065f610:     	mov	x27, #0x0               ; =0
10065f614:     	cbz	x19, 0x10065f638 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x4c0>
10065f618:     	ldr	x8, [x19]
10065f61c:     	subs	x8, x8, #0x1
10065f620:     	str	x8, [x19]
10065f624:     	b.ne	0x10065f638 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x4c0>
10065f628:     	ldr	x8, [x19, #0x8]
10065f62c:     	ldr	x8, [x8, #0x30]
10065f630:     	mov	x0, x19
10065f634:     	blr	x8
10065f638:     	ldur	x8, [x29, #-0x60]
10065f63c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065f640:     	ldr	x9, [x9, #0x10]
10065f644:     	ldr	x9, [x9]
10065f648:     	cmp	x9, x8
10065f64c:     	b.ne	0x10065ff24 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xdac>
10065f650:     	mov	x0, x27
10065f654:     	ldp	x29, x30, [sp, #0x130]
10065f658:     	ldp	x20, x19, [sp, #0x120]
10065f65c:     	ldp	x22, x21, [sp, #0x110]
10065f660:     	ldp	x24, x23, [sp, #0x100]
10065f664:     	ldp	x26, x25, [sp, #0xf0]
10065f668:     	ldp	x28, x27, [sp, #0xe0]
10065f66c:     	add	sp, sp, #0x140
10065f670:     	ret
10065f674:     	ldr	x8, [x22, #0x8]
10065f678:     	ldr	x8, [x8, #0x30]
10065f67c:     	mov	x0, x22
10065f680:     	blr	x8
10065f684:     	ldr	x8, [x21]
10065f688:     	subs	x8, x8, #0x1
10065f68c:     	str	x8, [x21]
10065f690:     	b.ne	0x10065f594 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x41c>
10065f694:     	ldr	x8, [x21, #0x8]
10065f698:     	ldr	x8, [x8, #0x30]
10065f69c:     	mov	x0, x21
10065f6a0:     	blr	x8
10065f6a4:     	ldr	x8, [x20]
10065f6a8:     	subs	x8, x8, #0x1
10065f6ac:     	str	x8, [x20]
10065f6b0:     	b.ne	0x10065f5a4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x42c>
10065f6b4:     	ldr	x8, [x20, #0x8]
10065f6b8:     	ldr	x8, [x8, #0x30]
10065f6bc:     	mov	x0, x20
10065f6c0:     	blr	x8
10065f6c4:     	ldr	x8, [x19]
10065f6c8:     	subs	x8, x8, #0x1
10065f6cc:     	str	x8, [x19]
10065f6d0:     	b.ne	0x10065f5b4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x43c>
10065f6d4:     	ldr	x8, [x19, #0x8]
10065f6d8:     	ldr	x8, [x8, #0x30]
10065f6dc:     	mov	x0, x19
10065f6e0:     	blr	x8
10065f6e4:     	b	0x10065f5b4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x43c>
10065f6e8:     	ldr	x8, [x0, #0x8]
10065f6ec:     	ldr	x8, [x8, #0x30]
10065f6f0:     	blr	x8
10065f6f4:     	ldr	x8, [x25]
10065f6f8:     	subs	x8, x8, #0x1
10065f6fc:     	str	x8, [x25]
10065f700:     	b.ne	0x10065f500 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x388>
10065f704:     	b	0x10065f4f0 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x378>
10065f708:     	ldr	x9, [x8, #0x70]
10065f70c:     	cbz	x9, 0x10065f72c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x5b4>
10065f710:     	ldr	x9, [x9]
10065f714:     	cbz	x9, 0x10065f72c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x5b4>
10065f718:     	mov	x0, x24
10065f71c:     	blr	x9
10065f720:     	cmp	x0, #0x0
10065f724:     	b.gt	0x10065f74c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x5d4>
10065f728:     	b	0x10065f8b4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x73c>
10065f72c:     	ldr	x8, [x8, #0x68]
10065f730:     	cbz	x8, 0x10065f74c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x5d4>
10065f734:     	ldr	x8, [x8]
10065f738:     	cbz	x8, 0x10065f74c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x5d4>
10065f73c:     	mov	x0, x24
10065f740:     	blr	x8
10065f744:     	cmp	x0, #0x0
10065f748:     	b.le	0x10065f8b4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x73c>
10065f74c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10065f750:     	add	x8, x8, #0xf78
10065f754:     	ldr	x2, [x8, #0x1d0]
10065f758:     	mov	x0, x23
10065f75c:     	mov	x1, x24
10065f760:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
10065f764:     	str	x21, [sp, #0x48]
10065f768:     	cbz	x0, 0x10065f7a0 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x628>
10065f76c:     	mov	x27, x0
10065f770:     	mov	x0, x23
10065f774:     	mov	x1, x27
10065f778:     	mov	x2, #0x0                ; =0
10065f77c:     	mov	x3, #0x0                ; =0
10065f780:     	bl	0x102410218 <_OS_STAT>
10065f784:     	mov	x26, x0
10065f788:     	ldr	x8, [x27]
10065f78c:     	subs	x8, x8, #0x1
10065f790:     	str	x8, [x27]
10065f794:     	b.eq	0x10065f7c4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x64c>
10065f798:     	cbnz	x26, 0x10065f7d8 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x660>
10065f79c:     	b	0x10065f7a4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x62c>
10065f7a0:     	mov	x26, #0x0               ; =0
10065f7a4:     	ldr	q0, [x23, #0x60]
10065f7a8:     	str	q0, [sp, #0x70]
10065f7ac:     	ldr	x8, [x23, #0x70]
10065f7b0:     	str	x8, [sp, #0x80]
10065f7b4:     	stp	xzr, xzr, [x23, #0x68]
10065f7b8:     	str	xzr, [x23, #0x60]
10065f7bc:     	mov	w1, #0x2a               ; =42
10065f7c0:     	b	0x10065fad0 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x958>
10065f7c4:     	ldr	x8, [x27, #0x8]
10065f7c8:     	ldr	x8, [x8, #0x30]
10065f7cc:     	mov	x0, x27
10065f7d0:     	blr	x8
10065f7d4:     	cbz	x26, 0x10065f7a4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x62c>
10065f7d8:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
10065f7dc:     	cbz	x0, 0x10065fef8 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xd80>
10065f7e0:     	mov	x21, x0
10065f7e4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065f7e8:     	ldr	x2, [x8, #0x1d0]
10065f7ec:     	mov	x0, x23
10065f7f0:     	mov	x1, x26
10065f7f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10065f7f8:     	cbz	x0, 0x10065fab4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x93c>
10065f7fc:     	mov	x27, x0
10065f800:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065f804:     	ldr	x2, [x8, #0x1d8]
10065f808:     	mov	x0, x23
10065f80c:     	mov	x1, x24
10065f810:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
10065f814:     	cbz	x0, 0x10065f878 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x700>
10065f818:     	mov	x28, x0
10065f81c:     	str	x21, [sp, #0x40]
10065f820:     	mov	x0, x27
10065f824:     	mov	x1, x28
10065f828:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
10065f82c:     	mov	x21, x0
10065f830:     	ldr	x8, [x27]
10065f834:     	subs	x8, x8, #0x1
10065f838:     	str	x8, [x27]
10065f83c:     	b.eq	0x10065f8dc <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x764>
10065f840:     	ldr	x8, [x28]
10065f844:     	subs	x8, x8, #0x1
10065f848:     	str	x8, [x28]
10065f84c:     	b.eq	0x10065f8fc <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x784>
10065f850:     	cbz	x21, 0x10065f910 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x798>
10065f854:     	mov	x27, x21
10065f858:     	mov	x0, x21
10065f85c:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
10065f860:     	cmp	w0, #0x1
10065f864:     	adrp	x28, 0x1025fb000 <__MergedGlobals.98+0x20>
10065f868:     	b.eq	0x10065f934 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x7bc>
10065f86c:     	cmn	w0, #0x1
10065f870:     	ldr	x21, [sp, #0x40]
10065f874:     	b.ne	0x10065fa0c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x894>
10065f878:     	ldr	q0, [x23, #0x60]
10065f87c:     	str	q0, [sp, #0x70]
10065f880:     	ldr	x8, [x23, #0x70]
10065f884:     	str	x8, [sp, #0x80]
10065f888:     	stp	xzr, xzr, [x23, #0x68]
10065f88c:     	str	xzr, [x23, #0x60]
10065f890:     	ldr	x8, [x27]
10065f894:     	subs	x8, x8, #0x1
10065f898:     	str	x8, [x27]
10065f89c:     	b.ne	0x10065facc <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x954>
10065f8a0:     	ldr	x8, [x27, #0x8]
10065f8a4:     	ldr	x8, [x8, #0x30]
10065f8a8:     	mov	x0, x27
10065f8ac:     	blr	x8
10065f8b0:     	b	0x10065facc <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x954>
10065f8b4:     	mov	x26, #0x0               ; =0
10065f8b8:     	cbz	x0, 0x10065fbf4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xa7c>
10065f8bc:     	ldr	q0, [x23, #0x60]
10065f8c0:     	str	q0, [sp, #0x70]
10065f8c4:     	ldr	x27, [x23, #0x70]
10065f8c8:     	str	x27, [sp, #0x80]
10065f8cc:     	stp	xzr, xzr, [x23, #0x68]
10065f8d0:     	str	xzr, [x23, #0x60]
10065f8d4:     	mov	w1, #0x28               ; =40
10065f8d8:     	b	0x10065f3f4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x27c>
10065f8dc:     	ldr	x8, [x27, #0x8]
10065f8e0:     	ldr	x8, [x8, #0x30]
10065f8e4:     	mov	x0, x27
10065f8e8:     	blr	x8
10065f8ec:     	ldr	x8, [x28]
10065f8f0:     	subs	x8, x8, #0x1
10065f8f4:     	str	x8, [x28]
10065f8f8:     	b.ne	0x10065f850 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x6d8>
10065f8fc:     	ldr	x8, [x28, #0x8]
10065f900:     	ldr	x8, [x8, #0x30]
10065f904:     	mov	x0, x28
10065f908:     	blr	x8
10065f90c:     	cbnz	x21, 0x10065f854 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x6dc>
10065f910:     	ldr	q0, [x23, #0x60]
10065f914:     	str	q0, [sp, #0x70]
10065f918:     	ldr	x8, [x23, #0x70]
10065f91c:     	str	x8, [sp, #0x80]
10065f920:     	stp	xzr, xzr, [x23, #0x68]
10065f924:     	str	xzr, [x23, #0x60]
10065f928:     	mov	w1, #0x2b               ; =43
10065f92c:     	adrp	x28, 0x1025fb000 <__MergedGlobals.98+0x20>
10065f930:     	b	0x10065fad0 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x958>
10065f934:     	ldr	x8, [x27]
10065f938:     	subs	x8, x8, #0x1
10065f93c:     	str	x8, [x27]
10065f940:     	ldr	x21, [sp, #0x40]
10065f944:     	b.ne	0x10065f958 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x7e0>
10065f948:     	ldr	x8, [x27, #0x8]
10065f94c:     	ldr	x8, [x8, #0x30]
10065f950:     	mov	x0, x27
10065f954:     	blr	x8
10065f958:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065f95c:     	ldr	x2, [x8, #0x1e0]
10065f960:     	mov	x0, x23
10065f964:     	mov	x1, x26
10065f968:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10065f96c:     	cbz	x0, 0x10065fab4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x93c>
10065f970:     	mov	x27, x0
10065f974:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065f978:     	ldr	x2, [x8, #0x1e8]
10065f97c:     	mov	x0, x23
10065f980:     	mov	x1, x24
10065f984:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
10065f988:     	cbz	x0, 0x10065f878 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x700>
10065f98c:     	mov	x28, x0
10065f990:     	mov	x0, x27
10065f994:     	mov	x1, x28
10065f998:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
10065f99c:     	str	x0, [sp, #0x38]
10065f9a0:     	ldr	x8, [x27]
10065f9a4:     	subs	x8, x8, #0x1
10065f9a8:     	str	x8, [x27]
10065f9ac:     	b.eq	0x10065f9d0 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x858>
10065f9b0:     	ldr	x8, [x28]
10065f9b4:     	subs	x8, x8, #0x1
10065f9b8:     	str	x8, [x28]
10065f9bc:     	b.eq	0x10065f9f0 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x878>
10065f9c0:     	adrp	x28, 0x1025fb000 <__MergedGlobals.98+0x20>
10065f9c4:     	ldr	x27, [sp, #0x38]
10065f9c8:     	cbnz	x27, 0x10065fa0c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x894>
10065f9cc:     	b	0x10065fab4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x93c>
10065f9d0:     	ldr	x8, [x27, #0x8]
10065f9d4:     	ldr	x8, [x8, #0x30]
10065f9d8:     	mov	x0, x27
10065f9dc:     	blr	x8
10065f9e0:     	ldr	x8, [x28]
10065f9e4:     	subs	x8, x8, #0x1
10065f9e8:     	str	x8, [x28]
10065f9ec:     	b.ne	0x10065f9c0 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x848>
10065f9f0:     	ldr	x8, [x28, #0x8]
10065f9f4:     	ldr	x8, [x8, #0x30]
10065f9f8:     	mov	x0, x28
10065f9fc:     	blr	x8
10065fa00:     	adrp	x28, 0x1025fb000 <__MergedGlobals.98+0x20>
10065fa04:     	ldr	x27, [sp, #0x38]
10065fa08:     	cbz	x27, 0x10065fab4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x93c>
10065fa0c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065fa10:     	add	x8, x8, #0x1f0
10065fa14:     	ldr	x9, [x8, #0x10]
10065fa18:     	mov	w10, #0x2b              ; =43
10065fa1c:     	str	w10, [x25, #0x28]
10065fa20:     	str	x27, [sp, #0x90]
10065fa24:     	ldr	q0, [x8]
10065fa28:     	stur	q0, [sp, #0x98]
10065fa2c:     	str	x9, [sp, #0xa8]
10065fa30:     	add	x2, sp, #0x90
10065fa34:     	mov	x0, x23
10065fa38:     	mov	x1, x21
10065fa3c:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10065fa40:     	ldr	x8, [x27]
10065fa44:     	subs	x8, x8, #0x1
10065fa48:     	str	x8, [x27]
10065fa4c:     	b.ne	0x10065fa6c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x8f4>
10065fa50:     	ldr	x8, [x27, #0x8]
10065fa54:     	ldr	x8, [x8, #0x30]
10065fa58:     	mov	x9, x27
10065fa5c:     	mov	x27, x0
10065fa60:     	mov	x0, x9
10065fa64:     	blr	x8
10065fa68:     	mov	x0, x27
10065fa6c:     	ldr	x21, [sp, #0x48]
10065fa70:     	cbz	x0, 0x10065fab4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x93c>
10065fa74:     	ldr	x8, [x0]
10065fa78:     	subs	x8, x8, #0x1
10065fa7c:     	str	x8, [x0]
10065fa80:     	b.ne	0x10065fa90 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x918>
10065fa84:     	ldr	x8, [x0, #0x8]
10065fa88:     	ldr	x8, [x8, #0x30]
10065fa8c:     	blr	x8
10065fa90:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10065fa94:     	add	x8, x8, #0xf78
10065fa98:     	ldr	x2, [x8, #0x1d0]
10065fa9c:     	mov	x0, x23
10065faa0:     	mov	x1, x24
10065faa4:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
10065faa8:     	cbz	x0, 0x10065feb8 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xd40>
10065faac:     	mov	x27, x0
10065fab0:     	b	0x10065fc54 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xadc>
10065fab4:     	ldr	q0, [x23, #0x60]
10065fab8:     	str	q0, [sp, #0x70]
10065fabc:     	ldr	x8, [x23, #0x70]
10065fac0:     	str	x8, [sp, #0x80]
10065fac4:     	stp	xzr, xzr, [x23, #0x68]
10065fac8:     	str	xzr, [x23, #0x60]
10065facc:     	mov	w1, #0x2b               ; =43
10065fad0:     	mov	x21, x28
10065fad4:     	ldr	q0, [sp, #0x70]
10065fad8:     	str	q0, [sp, #0x90]
10065fadc:     	ldr	x8, [sp, #0x80]
10065fae0:     	str	x8, [sp, #0xa0]
10065fae4:     	stp	xzr, xzr, [sp, #0x78]
10065fae8:     	str	xzr, [sp, #0x70]
10065faec:     	ldr	x27, [x23, #0x140]
10065faf0:     	cbz	x27, 0x10065fb00 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x988>
10065faf4:     	ldr	x8, [x27]
10065faf8:     	add	x8, x8, #0x1
10065fafc:     	str	x8, [x27]
10065fb00:     	ldr	x28, [sp, #0xa0]
10065fb04:     	mov	x0, x25
10065fb08:     	bl	0x102443930 <_MAKE_TRACEBACK>
10065fb0c:     	cbz	x28, 0x10065fb20 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x9a8>
10065fb10:     	str	x28, [x0, #0x10]
10065fb14:     	ldr	x8, [x28]
10065fb18:     	add	x8, x8, #0x1
10065fb1c:     	str	x8, [x28]
10065fb20:     	ldr	x8, [sp, #0xa0]
10065fb24:     	cbz	x8, 0x10065fb50 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x9d8>
10065fb28:     	ldr	x9, [x8]
10065fb2c:     	subs	x9, x9, #0x1
10065fb30:     	str	x9, [x8]
10065fb34:     	b.ne	0x10065fb50 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x9d8>
10065fb38:     	ldr	x9, [x8, #0x8]
10065fb3c:     	ldr	x9, [x9, #0x30]
10065fb40:     	mov	x28, x0
10065fb44:     	mov	x0, x8
10065fb48:     	blr	x9
10065fb4c:     	mov	x0, x28
10065fb50:     	str	x0, [sp, #0xa0]
10065fb54:     	add	x1, sp, #0x90
10065fb58:     	mov	x0, x23
10065fb5c:     	bl	0x10065e868 <_PUBLISH_CURRENT_EXCEPTION>
10065fb60:     	ldr	x8, [x23, #0x140]
10065fb64:     	ldr	x1, [x8, #0x8]
10065fb68:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10065fb6c:     	ldr	x8, [x8, #0x160]
10065fb70:     	ldr	x2, [x8]
10065fb74:     	mov	x0, x23
10065fb78:     	bl	0x10065e9a8 <_EXCEPTION_MATCH_BOOL>
10065fb7c:     	cbz	w0, 0x10065fcc0 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xb48>
10065fb80:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
10065fb84:     	mov	x28, x21
10065fb88:     	cbz	x0, 0x10065fed8 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xd60>
10065fb8c:     	mov	x1, x0
10065fb90:     	mov	w8, #0x2e               ; =46
10065fb94:     	str	w8, [x25, #0x28]
10065fb98:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065fb9c:     	ldr	x2, [x8, #0x208]
10065fba0:     	mov	x0, x23
10065fba4:     	bl	0x102571290 <_CALL_FUNCTION_WITH_POS_ARGS4>
10065fba8:     	ldr	x21, [sp, #0x48]
10065fbac:     	cbz	x0, 0x10065fd24 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xbac>
10065fbb0:     	ldr	x8, [x0]
10065fbb4:     	subs	x8, x8, #0x1
10065fbb8:     	str	x8, [x0]
10065fbbc:     	b.ne	0x10065fbcc <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xa54>
10065fbc0:     	ldr	x8, [x0, #0x8]
10065fbc4:     	ldr	x8, [x8, #0x30]
10065fbc8:     	blr	x8
10065fbcc:     	ldr	x0, [x23, #0x140]
10065fbd0:     	str	x27, [x23, #0x140]
10065fbd4:     	cbz	x0, 0x10065fbf4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xa7c>
10065fbd8:     	ldr	x8, [x0]
10065fbdc:     	subs	x8, x8, #0x1
10065fbe0:     	str	x8, [x0]
10065fbe4:     	b.ne	0x10065fbf4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xa7c>
10065fbe8:     	ldr	x8, [x0, #0x8]
10065fbec:     	ldr	x8, [x8, #0x30]
10065fbf0:     	blr	x8
10065fbf4:     	str	x22, [sp, #0x40]
10065fbf8:     	mov	x22, x28
10065fbfc:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
10065fc00:     	mov	x1, x0
10065fc04:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065fc08:     	ldr	x2, [x8, #0x210]
10065fc0c:     	mov	x0, x23
10065fc10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10065fc14:     	cbz	x0, 0x10065fcfc <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xb84>
10065fc18:     	mov	x28, x0
10065fc1c:     	mov	w8, #0x2f               ; =47
10065fc20:     	str	w8, [x25, #0x28]
10065fc24:     	stp	x21, x19, [x29, #-0x80]
10065fc28:     	sub	x2, x29, #0x80
10065fc2c:     	mov	x0, x23
10065fc30:     	mov	x1, x28
10065fc34:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10065fc38:     	mov	x27, x0
10065fc3c:     	ldr	x8, [x28]
10065fc40:     	subs	x8, x8, #0x1
10065fc44:     	str	x8, [x28]
10065fc48:     	b.eq	0x10065fd9c <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xc24>
10065fc4c:     	cbz	x27, 0x10065fdb0 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xc38>
10065fc50:     	ldr	x22, [sp, #0x40]
10065fc54:     	ldr	x8, [x23, #0x38]
10065fc58:     	ldr	x9, [x8, #0x8]
10065fc5c:     	ldp	x23, x9, [x9, #0x28]
10065fc60:     	str	x9, [x8, #0x8]
10065fc64:     	mov	w8, #-0x1               ; =-1
10065fc68:     	str	w8, [x23, #0x40]
10065fc6c:     	ldr	x0, [x23, #0x10]
10065fc70:     	cbz	x0, 0x10065fc94 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xb1c>
10065fc74:     	str	xzr, [x23, #0x10]
10065fc78:     	ldr	x8, [x0]
10065fc7c:     	subs	x8, x8, #0x1
10065fc80:     	str	x8, [x0]
10065fc84:     	b.ne	0x10065fc94 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xb1c>
10065fc88:     	ldr	x8, [x0, #0x8]
10065fc8c:     	ldr	x8, [x8, #0x30]
10065fc90:     	blr	x8
10065fc94:     	ldr	x8, [x23]
10065fc98:     	subs	x8, x8, #0x1
10065fc9c:     	str	x8, [x23]
10065fca0:     	b.eq	0x10065fdd8 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xc60>
10065fca4:     	str	xzr, [x23, #0x88]
10065fca8:     	ldr	x8, [x24]
10065fcac:     	subs	x8, x8, #0x1
10065fcb0:     	str	x8, [x24]
10065fcb4:     	b.eq	0x10065fdfc <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xc84>
10065fcb8:     	cbnz	x26, 0x10065fe10 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xc98>
10065fcbc:     	b	0x10065fe30 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xcb8>
10065fcc0:     	add	x1, sp, #0x70
10065fcc4:     	mov	x0, x23
10065fcc8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10065fccc:     	mov	x28, x21
10065fcd0:     	tbz	w0, #0x0, 0x10065ff10 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xd98>
10065fcd4:     	mov	w1, #0x0                ; =0
10065fcd8:     	ldr	x21, [sp, #0x48]
10065fcdc:     	ldr	x8, [sp, #0x80]
10065fce0:     	cbz	x8, 0x10065fd40 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xbc8>
10065fce4:     	ldr	x9, [x8, #0x18]
10065fce8:     	cmp	x9, x25
10065fcec:     	b.ne	0x10065fd40 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xbc8>
10065fcf0:     	ldr	w8, [x8, #0x24]
10065fcf4:     	str	w8, [x25, #0x28]
10065fcf8:     	b	0x10065fd40 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xbc8>
10065fcfc:     	ldr	q0, [x23, #0x60]
10065fd00:     	str	q0, [sp, #0x70]
10065fd04:     	ldr	x27, [x23, #0x70]
10065fd08:     	str	x27, [sp, #0x80]
10065fd0c:     	stp	xzr, xzr, [x23, #0x68]
10065fd10:     	str	xzr, [x23, #0x60]
10065fd14:     	mov	w1, #0x2f               ; =47
10065fd18:     	mov	x28, x22
10065fd1c:     	ldr	x22, [sp, #0x40]
10065fd20:     	b	0x10065f3f4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x27c>
10065fd24:     	ldr	q0, [x23, #0x60]
10065fd28:     	str	q0, [sp, #0x70]
10065fd2c:     	ldr	x8, [x23, #0x70]
10065fd30:     	str	x8, [sp, #0x80]
10065fd34:     	stp	xzr, xzr, [x23, #0x68]
10065fd38:     	str	xzr, [x23, #0x60]
10065fd3c:     	mov	w1, #0x2e               ; =46
10065fd40:     	ldr	q0, [sp, #0x70]
10065fd44:     	stur	q0, [x29, #-0x80]
10065fd48:     	ldr	x8, [sp, #0x80]
10065fd4c:     	stur	x8, [x29, #-0x70]
10065fd50:     	stp	xzr, xzr, [sp, #0x78]
10065fd54:     	str	xzr, [sp, #0x70]
10065fd58:     	ldr	x0, [x23, #0x140]
10065fd5c:     	str	x27, [x23, #0x140]
10065fd60:     	cbz	x0, 0x10065fd88 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xc10>
10065fd64:     	ldr	x8, [x0]
10065fd68:     	subs	x8, x8, #0x1
10065fd6c:     	str	x8, [x0]
10065fd70:     	b.ne	0x10065fd88 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xc10>
10065fd74:     	ldr	x8, [x0, #0x8]
10065fd78:     	ldr	x8, [x8, #0x30]
10065fd7c:     	mov	x27, x1
10065fd80:     	blr	x8
10065fd84:     	mov	x1, x27
10065fd88:     	ldur	q0, [x29, #-0x80]
10065fd8c:     	str	q0, [sp, #0x70]
10065fd90:     	ldur	x27, [x29, #-0x70]
10065fd94:     	str	x27, [sp, #0x80]
10065fd98:     	b	0x10065f3f4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x27c>
10065fd9c:     	ldr	x8, [x28, #0x8]
10065fda0:     	ldr	x8, [x8, #0x30]
10065fda4:     	mov	x0, x28
10065fda8:     	blr	x8
10065fdac:     	cbnz	x27, 0x10065fc50 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xad8>
10065fdb0:     	mov	x28, x22
10065fdb4:     	ldr	q0, [x23, #0x60]
10065fdb8:     	str	q0, [sp, #0x70]
10065fdbc:     	ldr	x27, [x23, #0x70]
10065fdc0:     	str	x27, [sp, #0x80]
10065fdc4:     	stp	xzr, xzr, [x23, #0x68]
10065fdc8:     	str	xzr, [x23, #0x60]
10065fdcc:     	mov	w1, #0x2f               ; =47
10065fdd0:     	ldr	x22, [sp, #0x40]
10065fdd4:     	b	0x10065f3f4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x27c>
10065fdd8:     	ldr	x8, [x23, #0x8]
10065fddc:     	ldr	x8, [x8, #0x30]
10065fde0:     	mov	x0, x23
10065fde4:     	blr	x8
10065fde8:     	str	xzr, [x23, #0x88]
10065fdec:     	ldr	x8, [x24]
10065fdf0:     	subs	x8, x8, #0x1
10065fdf4:     	str	x8, [x24]
10065fdf8:     	b.ne	0x10065fcb8 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xb40>
10065fdfc:     	ldr	x8, [x24, #0x8]
10065fe00:     	ldr	x8, [x8, #0x30]
10065fe04:     	mov	x0, x24
10065fe08:     	blr	x8
10065fe0c:     	cbz	x26, 0x10065fe30 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xcb8>
10065fe10:     	ldr	x8, [x26]
10065fe14:     	subs	x8, x8, #0x1
10065fe18:     	str	x8, [x26]
10065fe1c:     	b.ne	0x10065fe30 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xcb8>
10065fe20:     	ldr	x8, [x26, #0x8]
10065fe24:     	ldr	x8, [x8, #0x30]
10065fe28:     	mov	x0, x26
10065fe2c:     	blr	x8
10065fe30:     	ldr	x8, [x22]
10065fe34:     	subs	x8, x8, #0x1
10065fe38:     	str	x8, [x22]
10065fe3c:     	b.eq	0x10065fe64 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xcec>
10065fe40:     	ldr	x8, [x21]
10065fe44:     	subs	x8, x8, #0x1
10065fe48:     	str	x8, [x21]
10065fe4c:     	b.eq	0x10065fe84 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xd0c>
10065fe50:     	ldr	x8, [x20]
10065fe54:     	subs	x8, x8, #0x1
10065fe58:     	str	x8, [x20]
10065fe5c:     	b.ne	0x10065f618 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x4a0>
10065fe60:     	b	0x10065fea4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xd2c>
10065fe64:     	ldr	x8, [x22, #0x8]
10065fe68:     	ldr	x8, [x8, #0x30]
10065fe6c:     	mov	x0, x22
10065fe70:     	blr	x8
10065fe74:     	ldr	x8, [x21]
10065fe78:     	subs	x8, x8, #0x1
10065fe7c:     	str	x8, [x21]
10065fe80:     	b.ne	0x10065fe50 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xcd8>
10065fe84:     	ldr	x8, [x21, #0x8]
10065fe88:     	ldr	x8, [x8, #0x30]
10065fe8c:     	mov	x0, x21
10065fe90:     	blr	x8
10065fe94:     	ldr	x8, [x20]
10065fe98:     	subs	x8, x8, #0x1
10065fe9c:     	str	x8, [x20]
10065fea0:     	b.ne	0x10065f618 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x4a0>
10065fea4:     	ldr	x8, [x20, #0x8]
10065fea8:     	ldr	x8, [x8, #0x30]
10065feac:     	mov	x0, x20
10065feb0:     	blr	x8
10065feb4:     	b	0x10065f618 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x4a0>
10065feb8:     	ldr	q0, [x23, #0x60]
10065febc:     	str	q0, [sp, #0x70]
10065fec0:     	ldr	x8, [x23, #0x70]
10065fec4:     	str	x8, [sp, #0x80]
10065fec8:     	stp	xzr, xzr, [x23, #0x68]
10065fecc:     	str	xzr, [x23, #0x60]
10065fed0:     	mov	w1, #0x2c               ; =44
10065fed4:     	b	0x10065fad0 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x958>
10065fed8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065fedc:     	ldr	x2, [x8, #0x120]
10065fee0:     	add	x1, sp, #0x70
10065fee4:     	mov	x0, x23
10065fee8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10065feec:     	mov	w1, #0x2e               ; =46
10065fef0:     	ldr	x21, [sp, #0x48]
10065fef4:     	b	0x10065fd40 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xbc8>
10065fef8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10065fefc:     	ldr	x2, [x8, #0x120]
10065ff00:     	add	x1, sp, #0x70
10065ff04:     	mov	x0, x23
10065ff08:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10065ff0c:     	b	0x10065facc <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0x954>
10065ff10:     	mov	w1, #0x29               ; =41
10065ff14:     	ldr	x21, [sp, #0x48]
10065ff18:     	ldr	x8, [sp, #0x80]
10065ff1c:     	cbnz	x8, 0x10065fce4 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xb6c>
10065ff20:     	b	0x10065fd40 <_impl_backend$services$canvas_collaboration$assets$$$function__4_asset_source+0xbc8>
10065ff24:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100660190 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source>:
100660190:     	sub	sp, sp, #0xd0
100660194:     	stp	x28, x27, [sp, #0x70]
100660198:     	stp	x26, x25, [sp, #0x80]
10066019c:     	stp	x24, x23, [sp, #0x90]
1006601a0:     	stp	x22, x21, [sp, #0xa0]
1006601a4:     	stp	x20, x19, [sp, #0xb0]
1006601a8:     	stp	x29, x30, [sp, #0xc0]
1006601ac:     	add	x29, sp, #0xc0
1006601b0:     	mov	x20, x0
1006601b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006601b8:     	ldr	x8, [x8, #0x10]
1006601bc:     	ldr	x8, [x8]
1006601c0:     	stur	x8, [x29, #-0x58]
1006601c4:     	ldr	x19, [x2]
1006601c8:     	stp	xzr, xzr, [sp, #0x20]
1006601cc:     	str	xzr, [sp, #0x30]
1006601d0:     	adrp	x27, 0x1025fb000 <__MergedGlobals.98+0x20>
1006601d4:     	ldr	x21, [x27, #0xa8]
1006601d8:     	cbz	x21, 0x100660218 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x88>
1006601dc:     	ldr	x8, [x21]
1006601e0:     	cmp	x8, #0x2
1006601e4:     	b.lt	0x1006601f4 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x64>
1006601e8:     	sub	x8, x8, #0x1
1006601ec:     	str	x8, [x21]
1006601f0:     	b	0x100660218 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x88>
1006601f4:     	ldr	x9, [x21, #0x10]
1006601f8:     	cbz	x9, 0x100660240 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0xb0>
1006601fc:     	subs	x8, x8, #0x1
100660200:     	str	x8, [x21]
100660204:     	b.ne	0x100660218 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x88>
100660208:     	ldr	x8, [x21, #0x8]
10066020c:     	ldr	x8, [x8, #0x30]
100660210:     	mov	x0, x21
100660214:     	blr	x8
100660218:     	adrp	x22, 0x1025fb000 <__MergedGlobals.98+0x20>
10066021c:     	add	x22, x22, #0x10
100660220:     	ldr	x1, [x22]
100660224:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100660228:     	ldr	x2, [x8, #0x8d0]
10066022c:     	mov	x0, x20
100660230:     	mov	w3, #0x18               ; =24
100660234:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100660238:     	mov	x21, x0
10066023c:     	str	x0, [x22, #0x98]
100660240:     	ldr	x9, [x20, #0x38]
100660244:     	add	x10, x21, #0x58
100660248:     	ldr	x8, [x9, #0x8]
10066024c:     	str	x8, [x21, #0x88]
100660250:     	str	x10, [x9, #0x8]
100660254:     	cbz	x8, 0x1006602a0 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x110>
100660258:     	ldrb	w9, [x8, #0x45]
10066025c:     	cmp	w9, #0x1
100660260:     	b.eq	0x100660280 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0xf0>
100660264:     	ldr	x9, [x8, #0x38]
100660268:     	ldr	x10, [x8, #0x20]
10066026c:     	ldrsw	x11, [x10, #0xa8]
100660270:     	add	x10, x10, x11, lsl #1
100660274:     	add	x10, x10, #0xb8
100660278:     	cmp	x9, x10
10066027c:     	b.lo	0x1006602a0 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x110>
100660280:     	ldr	x9, [x21, #0x80]
100660284:     	cbz	x9, 0x1006602a0 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x110>
100660288:     	ldr	x8, [x8, #0x28]
10066028c:     	str	x8, [x9, #0x10]
100660290:     	cbz	x8, 0x1006602a0 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x110>
100660294:     	ldr	x9, [x8]
100660298:     	add	x9, x9, #0x1
10066029c:     	str	x9, [x8]
1006602a0:     	str	wzr, [x21, #0x40]
1006602a4:     	ldr	x8, [x21]
1006602a8:     	add	x8, x8, #0x1
1006602ac:     	str	x8, [x21]
1006602b0:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
1006602b4:     	mov	x22, x0
1006602b8:     	cbz	x0, 0x100660a44 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x8b4>
1006602bc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006602c0:     	ldr	x8, [x8, #0x3a0]
1006602c4:     	cmp	x19, x8
1006602c8:     	b.eq	0x10066035c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x1cc>
1006602cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006602d0:     	ldr	x8, [x8, #0x380]
1006602d4:     	cmp	x19, x8
1006602d8:     	b.eq	0x10066037c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x1ec>
1006602dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006602e0:     	ldr	x8, [x8, #0x388]
1006602e4:     	cmp	x19, x8
1006602e8:     	b.eq	0x10066037c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x1ec>
1006602ec:     	ldr	x8, [x19, #0x8]
1006602f0:     	ldr	x9, [x8, #0x60]
1006602f4:     	cbz	x9, 0x100660318 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x188>
1006602f8:     	ldr	x9, [x9, #0x48]
1006602fc:     	cbz	x9, 0x100660318 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x188>
100660300:     	mov	x0, x19
100660304:     	blr	x9
100660308:     	sxtw	x0, w0
10066030c:     	cmp	x0, #0x0
100660310:     	b.gt	0x10066035c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x1cc>
100660314:     	b	0x100660378 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x1e8>
100660318:     	ldr	x9, [x8, #0x70]
10066031c:     	cbz	x9, 0x10066033c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x1ac>
100660320:     	ldr	x9, [x9]
100660324:     	cbz	x9, 0x10066033c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x1ac>
100660328:     	mov	x0, x19
10066032c:     	blr	x9
100660330:     	cmp	x0, #0x0
100660334:     	b.gt	0x10066035c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x1cc>
100660338:     	b	0x100660378 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x1e8>
10066033c:     	ldr	x8, [x8, #0x68]
100660340:     	cbz	x8, 0x10066035c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x1cc>
100660344:     	ldr	x8, [x8]
100660348:     	cbz	x8, 0x10066035c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x1cc>
10066034c:     	mov	x0, x19
100660350:     	blr	x8
100660354:     	cmp	x0, #0x0
100660358:     	b.le	0x100660378 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x1e8>
10066035c:     	mov	x0, x20
100660360:     	mov	x1, x19
100660364:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100660368:     	mov	x23, x0
10066036c:     	cbnz	x0, 0x10066038c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x1fc>
100660370:     	mov	x22, #0x0               ; =0
100660374:     	b	0x100660680 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x4f0>
100660378:     	cbnz	x0, 0x100660678 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x4e8>
10066037c:     	ldr	x8, [x19]
100660380:     	add	x8, x8, #0x1
100660384:     	str	x8, [x19]
100660388:     	mov	x23, x19
10066038c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100660390:     	add	x8, x8, #0x218
100660394:     	ldr	x9, [x8, #0x10]
100660398:     	mov	w10, #0x33              ; =51
10066039c:     	str	w10, [x21, #0x28]
1006603a0:     	str	x23, [sp, #0x40]
1006603a4:     	ldr	q0, [x8]
1006603a8:     	stur	q0, [sp, #0x48]
1006603ac:     	str	x9, [sp, #0x58]
1006603b0:     	add	x2, sp, #0x40
1006603b4:     	mov	x0, x20
1006603b8:     	mov	x1, x22
1006603bc:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1006603c0:     	ldr	x8, [x23]
1006603c4:     	subs	x8, x8, #0x1
1006603c8:     	str	x8, [x23]
1006603cc:     	b.eq	0x10066065c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x4cc>
1006603d0:     	cbz	x0, 0x100660678 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x4e8>
1006603d4:     	ldr	x8, [x0]
1006603d8:     	subs	x8, x8, #0x1
1006603dc:     	str	x8, [x0]
1006603e0:     	b.ne	0x1006603f0 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x260>
1006603e4:     	ldr	x8, [x0, #0x8]
1006603e8:     	ldr	x8, [x8, #0x30]
1006603ec:     	blr	x8
1006603f0:     	mov	x0, x20
1006603f4:     	mov	x1, x19
1006603f8:     	mov	x2, #0x0                ; =0
1006603fc:     	mov	x3, #0x0                ; =0
100660400:     	bl	0x102410218 <_OS_STAT>
100660404:     	mov	x23, x0
100660408:     	cbz	x0, 0x1006606a0 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x510>
10066040c:     	bl	0x100660abc <_module_var_accessor_backend$services$canvas_collaboration$assets$source_mime>
100660410:     	cbz	x0, 0x100660a64 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x8d4>
100660414:     	mov	x1, x0
100660418:     	mov	w8, #0x35               ; =53
10066041c:     	str	w8, [x21, #0x28]
100660420:     	mov	x0, x20
100660424:     	mov	x2, x19
100660428:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10066042c:     	mov	x22, x0
100660430:     	cbz	x0, 0x1006606e4 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x554>
100660434:     	bl	0x100660be0 <_module_var_accessor_backend$services$canvas_collaboration$assets$validate_media>
100660438:     	cbz	x0, 0x100660a84 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x8f4>
10066043c:     	mov	x25, x0
100660440:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100660444:     	ldr	x2, [x8, #0x1d0]
100660448:     	mov	x0, x20
10066044c:     	mov	x1, x23
100660450:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100660454:     	cbz	x0, 0x1006606c4 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x534>
100660458:     	mov	x24, x0
10066045c:     	mov	w8, #0x36               ; =54
100660460:     	str	w8, [x21, #0x28]
100660464:     	stp	x0, x22, [sp, #0x40]
100660468:     	add	x2, sp, #0x40
10066046c:     	mov	x0, x20
100660470:     	mov	x1, x25
100660474:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100660478:     	ldr	x8, [x24]
10066047c:     	subs	x8, x8, #0x1
100660480:     	str	x8, [x24]
100660484:     	b.ne	0x1006604a0 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x310>
100660488:     	ldr	x8, [x24, #0x8]
10066048c:     	ldr	x8, [x8, #0x30]
100660490:     	mov	x25, x0
100660494:     	mov	x0, x24
100660498:     	blr	x8
10066049c:     	mov	x0, x25
1006604a0:     	cbz	x0, 0x1006606c4 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x534>
1006604a4:     	ldr	x8, [x0]
1006604a8:     	subs	x8, x8, #0x1
1006604ac:     	str	x8, [x0]
1006604b0:     	b.ne	0x1006604c0 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x330>
1006604b4:     	ldr	x8, [x0, #0x8]
1006604b8:     	ldr	x8, [x8, #0x30]
1006604bc:     	blr	x8
1006604c0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006604c4:     	ldr	x25, [x8, #0x240]
1006604c8:     	bl	0x100660d04 <_module_var_accessor_backend$services$canvas_collaboration$assets$file_hash>
1006604cc:     	cbz	x0, 0x100660aa0 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x910>
1006604d0:     	mov	x1, x0
1006604d4:     	mov	w8, #0x37               ; =55
1006604d8:     	str	w8, [x21, #0x28]
1006604dc:     	mov	x0, x20
1006604e0:     	mov	x2, x19
1006604e4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006604e8:     	cbz	x0, 0x100660740 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x5b0>
1006604ec:     	mov	x26, x0
1006604f0:     	mov	w0, #0x4                ; =4
1006604f4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006604f8:     	mov	x24, x0
1006604fc:     	mov	x1, x25
100660500:     	mov	x2, x26
100660504:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100660508:     	ldr	x8, [x26]
10066050c:     	subs	x8, x8, #0x1
100660510:     	str	x8, [x26]
100660514:     	b.ne	0x100660528 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x398>
100660518:     	ldr	x8, [x26, #0x8]
10066051c:     	ldr	x8, [x8, #0x30]
100660520:     	mov	x0, x26
100660524:     	blr	x8
100660528:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066052c:     	add	x8, x8, #0x1d0
100660530:     	ldp	x2, x26, [x8]
100660534:     	mov	x0, x20
100660538:     	mov	x1, x23
10066053c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100660540:     	cbz	x0, 0x100660704 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x574>
100660544:     	mov	x25, x0
100660548:     	mov	x0, x24
10066054c:     	mov	x1, x26
100660550:     	mov	x2, x25
100660554:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100660558:     	ldr	x8, [x25]
10066055c:     	subs	x8, x8, #0x1
100660560:     	str	x8, [x25]
100660564:     	b.ne	0x100660578 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x3e8>
100660568:     	ldr	x8, [x25, #0x8]
10066056c:     	ldr	x8, [x8, #0x30]
100660570:     	mov	x0, x25
100660574:     	blr	x8
100660578:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
10066057c:     	add	x25, x25, #0x1e0
100660580:     	ldr	x1, [x25, #0x70]
100660584:     	mov	x0, x24
100660588:     	mov	x2, x22
10066058c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100660590:     	ldp	x2, x26, [x25]
100660594:     	mov	x0, x20
100660598:     	mov	x1, x23
10066059c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006605a0:     	cbz	x0, 0x100660704 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x574>
1006605a4:     	mov	x25, x0
1006605a8:     	mov	x0, x24
1006605ac:     	mov	x1, x26
1006605b0:     	mov	x2, x25
1006605b4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006605b8:     	ldr	x8, [x25]
1006605bc:     	subs	x8, x8, #0x1
1006605c0:     	str	x8, [x25]
1006605c4:     	b.ne	0x1006605d8 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x448>
1006605c8:     	ldr	x8, [x25, #0x8]
1006605cc:     	ldr	x8, [x8, #0x30]
1006605d0:     	mov	x0, x25
1006605d4:     	blr	x8
1006605d8:     	ldr	x8, [x20, #0x38]
1006605dc:     	ldr	x9, [x8, #0x8]
1006605e0:     	ldp	x20, x9, [x9, #0x28]
1006605e4:     	str	x9, [x8, #0x8]
1006605e8:     	mov	w8, #-0x1               ; =-1
1006605ec:     	str	w8, [x20, #0x40]
1006605f0:     	ldr	x8, [x20, #0x10]
1006605f4:     	mov	x0, x24
1006605f8:     	cbz	x8, 0x100660624 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x494>
1006605fc:     	str	xzr, [x20, #0x10]
100660600:     	ldr	x9, [x8]
100660604:     	subs	x9, x9, #0x1
100660608:     	str	x9, [x8]
10066060c:     	b.ne	0x100660624 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x494>
100660610:     	ldr	x9, [x8, #0x8]
100660614:     	ldr	x9, [x9, #0x30]
100660618:     	mov	x0, x8
10066061c:     	blr	x9
100660620:     	mov	x0, x24
100660624:     	ldr	x8, [x20]
100660628:     	subs	x8, x8, #0x1
10066062c:     	str	x8, [x20]
100660630:     	b.eq	0x1006609e0 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x850>
100660634:     	str	xzr, [x20, #0x88]
100660638:     	ldr	x8, [x23]
10066063c:     	subs	x8, x8, #0x1
100660640:     	str	x8, [x23]
100660644:     	b.eq	0x100660a08 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x878>
100660648:     	ldr	x8, [x22]
10066064c:     	subs	x8, x8, #0x1
100660650:     	str	x8, [x22]
100660654:     	b.ne	0x100660960 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x7d0>
100660658:     	b	0x100660a2c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x89c>
10066065c:     	ldr	x8, [x23, #0x8]
100660660:     	ldr	x8, [x8, #0x30]
100660664:     	mov	x22, x0
100660668:     	mov	x0, x23
10066066c:     	blr	x8
100660670:     	mov	x0, x22
100660674:     	cbnz	x22, 0x1006603d4 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x244>
100660678:     	mov	x22, #0x0               ; =0
10066067c:     	mov	x23, #0x0               ; =0
100660680:     	ldr	q0, [x20, #0x60]
100660684:     	str	q0, [sp, #0x20]
100660688:     	ldr	x8, [x20, #0x70]
10066068c:     	str	x8, [sp, #0x30]
100660690:     	stp	xzr, xzr, [x20, #0x68]
100660694:     	str	xzr, [x20, #0x60]
100660698:     	mov	w1, #0x33               ; =51
10066069c:     	b	0x10066075c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x5cc>
1006606a0:     	mov	x22, #0x0               ; =0
1006606a4:     	ldr	q0, [x20, #0x60]
1006606a8:     	str	q0, [sp, #0x20]
1006606ac:     	ldr	x8, [x20, #0x70]
1006606b0:     	str	x8, [sp, #0x30]
1006606b4:     	stp	xzr, xzr, [x20, #0x68]
1006606b8:     	str	xzr, [x20, #0x60]
1006606bc:     	mov	w1, #0x34               ; =52
1006606c0:     	b	0x10066075c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x5cc>
1006606c4:     	ldr	q0, [x20, #0x60]
1006606c8:     	str	q0, [sp, #0x20]
1006606cc:     	ldr	x8, [x20, #0x70]
1006606d0:     	str	x8, [sp, #0x30]
1006606d4:     	stp	xzr, xzr, [x20, #0x68]
1006606d8:     	str	xzr, [x20, #0x60]
1006606dc:     	mov	w1, #0x36               ; =54
1006606e0:     	b	0x10066075c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x5cc>
1006606e4:     	ldr	q0, [x20, #0x60]
1006606e8:     	str	q0, [sp, #0x20]
1006606ec:     	ldr	x8, [x20, #0x70]
1006606f0:     	str	x8, [sp, #0x30]
1006606f4:     	stp	xzr, xzr, [x20, #0x68]
1006606f8:     	str	xzr, [x20, #0x60]
1006606fc:     	mov	w1, #0x35               ; =53
100660700:     	b	0x10066075c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x5cc>
100660704:     	ldr	q0, [x20, #0x60]
100660708:     	str	q0, [sp, #0x20]
10066070c:     	ldr	x8, [x20, #0x70]
100660710:     	str	x8, [sp, #0x30]
100660714:     	stp	xzr, xzr, [x20, #0x68]
100660718:     	str	xzr, [x20, #0x60]
10066071c:     	ldr	x8, [x24]
100660720:     	subs	x8, x8, #0x1
100660724:     	str	x8, [x24]
100660728:     	b.ne	0x100660758 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x5c8>
10066072c:     	ldr	x8, [x24, #0x8]
100660730:     	ldr	x8, [x8, #0x30]
100660734:     	mov	x0, x24
100660738:     	blr	x8
10066073c:     	b	0x100660758 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x5c8>
100660740:     	ldr	q0, [x20, #0x60]
100660744:     	str	q0, [sp, #0x20]
100660748:     	ldr	x8, [x20, #0x70]
10066074c:     	str	x8, [sp, #0x30]
100660750:     	stp	xzr, xzr, [x20, #0x68]
100660754:     	str	xzr, [x20, #0x60]
100660758:     	mov	w1, #0x37               ; =55
10066075c:     	ldr	x24, [sp, #0x30]
100660760:     	cbz	x24, 0x100660794 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x604>
100660764:     	ldr	x8, [x24, #0x18]
100660768:     	cmp	x8, x21
10066076c:     	b.eq	0x1006607d0 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x640>
100660770:     	mov	x0, x21
100660774:     	bl	0x102443930 <_MAKE_TRACEBACK>
100660778:     	str	x24, [x0, #0x10]
10066077c:     	ldr	x8, [x24]
100660780:     	add	x8, x8, #0x1
100660784:     	str	x8, [x24]
100660788:     	ldr	x8, [sp, #0x30]
10066078c:     	cbnz	x8, 0x1006607a4 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x614>
100660790:     	b	0x1006607cc <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x63c>
100660794:     	mov	x0, x21
100660798:     	bl	0x102443930 <_MAKE_TRACEBACK>
10066079c:     	ldr	x8, [sp, #0x30]
1006607a0:     	cbz	x8, 0x1006607cc <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x63c>
1006607a4:     	ldr	x9, [x8]
1006607a8:     	subs	x9, x9, #0x1
1006607ac:     	str	x9, [x8]
1006607b0:     	b.ne	0x1006607cc <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x63c>
1006607b4:     	ldr	x9, [x8, #0x8]
1006607b8:     	ldr	x9, [x9, #0x30]
1006607bc:     	mov	x24, x0
1006607c0:     	mov	x0, x8
1006607c4:     	blr	x9
1006607c8:     	mov	x0, x24
1006607cc:     	str	x0, [sp, #0x30]
1006607d0:     	stp	x23, x22, [sp, #0x8]
1006607d4:     	str	x19, [sp]
1006607d8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006607dc:     	add	x1, x1, #0x97d
1006607e0:     	mov	x0, x21
1006607e4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006607e8:     	ldr	x0, [x27, #0xa8]
1006607ec:     	cmp	x21, x0
1006607f0:     	b.ne	0x100660814 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x684>
1006607f4:     	ldr	x8, [x0]
1006607f8:     	subs	x8, x8, #0x1
1006607fc:     	str	x8, [x0]
100660800:     	b.ne	0x100660810 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x680>
100660804:     	ldr	x8, [x0, #0x8]
100660808:     	ldr	x8, [x8, #0x30]
10066080c:     	blr	x8
100660810:     	str	xzr, [x27, #0xa8]
100660814:     	ldr	x8, [x20, #0x38]
100660818:     	ldr	x9, [x8, #0x8]
10066081c:     	ldp	x21, x9, [x9, #0x28]
100660820:     	str	x9, [x8, #0x8]
100660824:     	mov	w8, #-0x1               ; =-1
100660828:     	str	w8, [x21, #0x40]
10066082c:     	ldr	x0, [x21, #0x10]
100660830:     	cbz	x0, 0x100660848 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x6b8>
100660834:     	str	xzr, [x21, #0x10]
100660838:     	ldr	x8, [x0]
10066083c:     	subs	x8, x8, #0x1
100660840:     	str	x8, [x0]
100660844:     	b.eq	0x1006609c0 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x830>
100660848:     	ldr	x8, [x21]
10066084c:     	subs	x8, x8, #0x1
100660850:     	str	x8, [x21]
100660854:     	b.ne	0x100660868 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x6d8>
100660858:     	ldr	x8, [x21, #0x8]
10066085c:     	ldr	x8, [x8, #0x30]
100660860:     	mov	x0, x21
100660864:     	blr	x8
100660868:     	str	xzr, [x21, #0x88]
10066086c:     	ldr	q0, [sp, #0x20]
100660870:     	str	q0, [sp, #0x40]
100660874:     	ldr	x8, [sp, #0x30]
100660878:     	str	x8, [sp, #0x50]
10066087c:     	stp	xzr, xzr, [sp, #0x20]
100660880:     	str	xzr, [sp, #0x30]
100660884:     	cbz	x23, 0x1006608a8 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x718>
100660888:     	ldr	x8, [x23]
10066088c:     	subs	x8, x8, #0x1
100660890:     	str	x8, [x23]
100660894:     	b.ne	0x1006608a8 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x718>
100660898:     	ldr	x8, [x23, #0x8]
10066089c:     	ldr	x8, [x8, #0x30]
1006608a0:     	mov	x0, x23
1006608a4:     	blr	x8
1006608a8:     	cbz	x22, 0x1006608cc <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x73c>
1006608ac:     	ldr	x8, [x22]
1006608b0:     	subs	x8, x8, #0x1
1006608b4:     	str	x8, [x22]
1006608b8:     	b.ne	0x1006608cc <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x73c>
1006608bc:     	ldr	x8, [x22, #0x8]
1006608c0:     	ldr	x8, [x8, #0x30]
1006608c4:     	mov	x0, x22
1006608c8:     	blr	x8
1006608cc:     	ldr	q0, [sp, #0x40]
1006608d0:     	str	q0, [sp, #0x20]
1006608d4:     	ldr	x8, [sp, #0x50]
1006608d8:     	str	x8, [sp, #0x30]
1006608dc:     	ldr	x8, [x19]
1006608e0:     	subs	x8, x8, #0x1
1006608e4:     	str	x8, [x19]
1006608e8:     	b.ne	0x1006608fc <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x76c>
1006608ec:     	ldr	x8, [x19, #0x8]
1006608f0:     	ldr	x8, [x8, #0x30]
1006608f4:     	mov	x0, x19
1006608f8:     	blr	x8
1006608fc:     	ldr	x8, [sp, #0x30]
100660900:     	ldp	x0, x21, [x20, #0x60]
100660904:     	ldr	x19, [x20, #0x70]
100660908:     	ldr	q0, [sp, #0x20]
10066090c:     	str	q0, [x20, #0x60]
100660910:     	str	x8, [x20, #0x70]
100660914:     	cbz	x0, 0x100660934 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x7a4>
100660918:     	ldr	x8, [x0]
10066091c:     	subs	x8, x8, #0x1
100660920:     	str	x8, [x0]
100660924:     	b.ne	0x100660934 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x7a4>
100660928:     	ldr	x8, [x0, #0x8]
10066092c:     	ldr	x8, [x8, #0x30]
100660930:     	blr	x8
100660934:     	cbz	x21, 0x100660958 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x7c8>
100660938:     	ldr	x8, [x21]
10066093c:     	subs	x8, x8, #0x1
100660940:     	str	x8, [x21]
100660944:     	b.ne	0x100660958 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x7c8>
100660948:     	ldr	x8, [x21, #0x8]
10066094c:     	ldr	x8, [x8, #0x30]
100660950:     	mov	x0, x21
100660954:     	blr	x8
100660958:     	mov	x0, #0x0                ; =0
10066095c:     	cbz	x19, 0x100660988 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x7f8>
100660960:     	ldr	x8, [x19]
100660964:     	subs	x8, x8, #0x1
100660968:     	str	x8, [x19]
10066096c:     	b.ne	0x100660988 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x7f8>
100660970:     	ldr	x8, [x19, #0x8]
100660974:     	ldr	x8, [x8, #0x30]
100660978:     	mov	x20, x0
10066097c:     	mov	x0, x19
100660980:     	blr	x8
100660984:     	mov	x0, x20
100660988:     	ldur	x8, [x29, #-0x58]
10066098c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100660990:     	ldr	x9, [x9, #0x10]
100660994:     	ldr	x9, [x9]
100660998:     	cmp	x9, x8
10066099c:     	b.ne	0x100660ab8 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x928>
1006609a0:     	ldp	x29, x30, [sp, #0xc0]
1006609a4:     	ldp	x20, x19, [sp, #0xb0]
1006609a8:     	ldp	x22, x21, [sp, #0xa0]
1006609ac:     	ldp	x24, x23, [sp, #0x90]
1006609b0:     	ldp	x26, x25, [sp, #0x80]
1006609b4:     	ldp	x28, x27, [sp, #0x70]
1006609b8:     	add	sp, sp, #0xd0
1006609bc:     	ret
1006609c0:     	ldr	x8, [x0, #0x8]
1006609c4:     	ldr	x8, [x8, #0x30]
1006609c8:     	blr	x8
1006609cc:     	ldr	x8, [x21]
1006609d0:     	subs	x8, x8, #0x1
1006609d4:     	str	x8, [x21]
1006609d8:     	b.ne	0x100660868 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x6d8>
1006609dc:     	b	0x100660858 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x6c8>
1006609e0:     	ldr	x8, [x20, #0x8]
1006609e4:     	ldr	x8, [x8, #0x30]
1006609e8:     	mov	x0, x20
1006609ec:     	blr	x8
1006609f0:     	mov	x0, x24
1006609f4:     	str	xzr, [x20, #0x88]
1006609f8:     	ldr	x8, [x23]
1006609fc:     	subs	x8, x8, #0x1
100660a00:     	str	x8, [x23]
100660a04:     	b.ne	0x100660648 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x4b8>
100660a08:     	ldr	x8, [x23, #0x8]
100660a0c:     	ldr	x8, [x8, #0x30]
100660a10:     	mov	x0, x23
100660a14:     	blr	x8
100660a18:     	mov	x0, x24
100660a1c:     	ldr	x8, [x22]
100660a20:     	subs	x8, x8, #0x1
100660a24:     	str	x8, [x22]
100660a28:     	b.ne	0x100660960 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x7d0>
100660a2c:     	ldr	x8, [x22, #0x8]
100660a30:     	ldr	x8, [x8, #0x30]
100660a34:     	mov	x0, x22
100660a38:     	blr	x8
100660a3c:     	mov	x0, x24
100660a40:     	b	0x100660960 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x7d0>
100660a44:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100660a48:     	ldr	x2, [x8, #0x120]
100660a4c:     	add	x1, sp, #0x20
100660a50:     	mov	x0, x20
100660a54:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100660a58:     	mov	x23, #0x0               ; =0
100660a5c:     	mov	w1, #0x33               ; =51
100660a60:     	b	0x10066075c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x5cc>
100660a64:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100660a68:     	ldr	x2, [x8, #0x230]
100660a6c:     	add	x1, sp, #0x20
100660a70:     	mov	x0, x20
100660a74:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100660a78:     	mov	x22, #0x0               ; =0
100660a7c:     	mov	w1, #0x35               ; =53
100660a80:     	b	0x10066075c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x5cc>
100660a84:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100660a88:     	ldr	x2, [x8, #0x238]
100660a8c:     	add	x1, sp, #0x20
100660a90:     	mov	x0, x20
100660a94:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100660a98:     	mov	w1, #0x36               ; =54
100660a9c:     	b	0x10066075c <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x5cc>
100660aa0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100660aa4:     	ldr	x2, [x8, #0x248]
100660aa8:     	add	x1, sp, #0x20
100660aac:     	mov	x0, x20
100660ab0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100660ab4:     	b	0x100660758 <_impl_backend$services$canvas_collaboration$assets$$$function__5_describe_source+0x5c8>
100660ab8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100660e28 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source>:
100660e28:     	sub	sp, sp, #0x130
100660e2c:     	stp	x28, x27, [sp, #0xd0]
100660e30:     	stp	x26, x25, [sp, #0xe0]
100660e34:     	stp	x24, x23, [sp, #0xf0]
100660e38:     	stp	x22, x21, [sp, #0x100]
100660e3c:     	stp	x20, x19, [sp, #0x110]
100660e40:     	stp	x29, x30, [sp, #0x120]
100660e44:     	add	x29, sp, #0x120
100660e48:     	mov	x23, x0
100660e4c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100660e50:     	ldr	x8, [x8, #0x10]
100660e54:     	ldr	x8, [x8]
100660e58:     	stur	x8, [x29, #-0x60]
100660e5c:     	ldp	x26, x22, [x2]
100660e60:     	ldp	x20, x19, [x2, #0x10]
100660e64:     	stp	xzr, xzr, [sp, #0x80]
100660e68:     	str	xzr, [sp, #0x90]
100660e6c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100660e70:     	ldr	x24, [x8, #0xc8]
100660e74:     	cbz	x24, 0x100660eb4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x8c>
100660e78:     	ldr	x8, [x24]
100660e7c:     	cmp	x8, #0x2
100660e80:     	b.lt	0x100660e90 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x68>
100660e84:     	sub	x8, x8, #0x1
100660e88:     	str	x8, [x24]
100660e8c:     	b	0x100660eb4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x8c>
100660e90:     	ldr	x9, [x24, #0x10]
100660e94:     	cbz	x9, 0x100660edc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xb4>
100660e98:     	subs	x8, x8, #0x1
100660e9c:     	str	x8, [x24]
100660ea0:     	b.ne	0x100660eb4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x8c>
100660ea4:     	ldr	x8, [x24, #0x8]
100660ea8:     	ldr	x8, [x8, #0x30]
100660eac:     	mov	x0, x24
100660eb0:     	blr	x8
100660eb4:     	adrp	x21, 0x1025fb000 <__MergedGlobals.98+0x20>
100660eb8:     	add	x21, x21, #0x20
100660ebc:     	ldr	x1, [x21]
100660ec0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100660ec4:     	ldr	x2, [x8, #0x8d0]
100660ec8:     	mov	x0, x23
100660ecc:     	mov	w3, #0x50               ; =80
100660ed0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100660ed4:     	mov	x24, x0
100660ed8:     	str	x0, [x21, #0xa8]
100660edc:     	ldr	x9, [x23, #0x38]
100660ee0:     	add	x10, x24, #0x58
100660ee4:     	ldr	x8, [x9, #0x8]
100660ee8:     	str	x8, [x24, #0x88]
100660eec:     	str	x10, [x9, #0x8]
100660ef0:     	cbz	x8, 0x100660f3c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x114>
100660ef4:     	ldrb	w9, [x8, #0x45]
100660ef8:     	cmp	w9, #0x1
100660efc:     	b.eq	0x100660f1c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xf4>
100660f00:     	ldr	x9, [x8, #0x38]
100660f04:     	ldr	x10, [x8, #0x20]
100660f08:     	ldrsw	x11, [x10, #0xa8]
100660f0c:     	add	x10, x10, x11, lsl #1
100660f10:     	add	x10, x10, #0xb8
100660f14:     	cmp	x9, x10
100660f18:     	b.lo	0x100660f3c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x114>
100660f1c:     	ldr	x9, [x24, #0x80]
100660f20:     	cbz	x9, 0x100660f3c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x114>
100660f24:     	ldr	x8, [x8, #0x28]
100660f28:     	str	x8, [x9, #0x10]
100660f2c:     	cbz	x8, 0x100660f3c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x114>
100660f30:     	ldr	x9, [x8]
100660f34:     	add	x9, x9, #0x1
100660f38:     	str	x9, [x8]
100660f3c:     	str	wzr, [x24, #0x40]
100660f40:     	ldr	x8, [x24]
100660f44:     	add	x8, x8, #0x1
100660f48:     	str	x8, [x24]
100660f4c:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
100660f50:     	mov	x21, x0
100660f54:     	stp	x22, x26, [sp, #0x68]
100660f58:     	cbz	x0, 0x100661b24 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xcfc>
100660f5c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100660f60:     	ldr	x28, [x28, #0x3a0]
100660f64:     	cmp	x20, x28
100660f68:     	b.eq	0x100660ffc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1d4>
100660f6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100660f70:     	ldr	x8, [x8, #0x380]
100660f74:     	cmp	x20, x8
100660f78:     	b.eq	0x10066101c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1f4>
100660f7c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100660f80:     	ldr	x8, [x8, #0x388]
100660f84:     	cmp	x20, x8
100660f88:     	b.eq	0x10066101c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1f4>
100660f8c:     	ldr	x8, [x20, #0x8]
100660f90:     	ldr	x9, [x8, #0x60]
100660f94:     	cbz	x9, 0x100660fb8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x190>
100660f98:     	ldr	x9, [x9, #0x48]
100660f9c:     	cbz	x9, 0x100660fb8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x190>
100660fa0:     	mov	x0, x20
100660fa4:     	blr	x9
100660fa8:     	sxtw	x0, w0
100660fac:     	cmp	x0, #0x0
100660fb0:     	b.gt	0x100660ffc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1d4>
100660fb4:     	b	0x100661018 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1f0>
100660fb8:     	ldr	x9, [x8, #0x70]
100660fbc:     	cbz	x9, 0x100660fdc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1b4>
100660fc0:     	ldr	x9, [x9]
100660fc4:     	cbz	x9, 0x100660fdc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1b4>
100660fc8:     	mov	x0, x20
100660fcc:     	blr	x9
100660fd0:     	cmp	x0, #0x0
100660fd4:     	b.gt	0x100660ffc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1d4>
100660fd8:     	b	0x100661018 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1f0>
100660fdc:     	ldr	x8, [x8, #0x68]
100660fe0:     	cbz	x8, 0x100660ffc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1d4>
100660fe4:     	ldr	x8, [x8]
100660fe8:     	cbz	x8, 0x100660ffc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1d4>
100660fec:     	mov	x0, x20
100660ff0:     	blr	x8
100660ff4:     	cmp	x0, #0x0
100660ff8:     	b.le	0x100661018 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1f0>
100660ffc:     	mov	x0, x23
100661000:     	mov	x1, x20
100661004:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100661008:     	mov	x22, x0
10066100c:     	cbnz	x0, 0x10066102c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x204>
100661010:     	mov	x21, #0x0               ; =0
100661014:     	b	0x1006612f4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x4cc>
100661018:     	cbnz	x0, 0x1006612ec <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x4c4>
10066101c:     	ldr	x8, [x20]
100661020:     	add	x8, x8, #0x1
100661024:     	str	x8, [x20]
100661028:     	mov	x22, x20
10066102c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661030:     	add	x8, x8, #0x218
100661034:     	ldr	x9, [x8, #0x10]
100661038:     	mov	w10, #0x3c              ; =60
10066103c:     	str	w10, [x24, #0x28]
100661040:     	stur	x22, [x29, #-0x80]
100661044:     	ldr	q0, [x8]
100661048:     	stur	q0, [x29, #-0x78]
10066104c:     	stur	x9, [x29, #-0x68]
100661050:     	sub	x2, x29, #0x80
100661054:     	mov	x0, x23
100661058:     	mov	x1, x21
10066105c:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100661060:     	ldr	x8, [x22]
100661064:     	subs	x8, x8, #0x1
100661068:     	str	x8, [x22]
10066106c:     	b.eq	0x1006612d0 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x4a8>
100661070:     	cbz	x0, 0x1006612ec <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x4c4>
100661074:     	ldr	x8, [x0]
100661078:     	subs	x8, x8, #0x1
10066107c:     	str	x8, [x0]
100661080:     	b.eq	0x100661324 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x4fc>
100661084:     	mov	x0, x23
100661088:     	mov	x1, x20
10066108c:     	mov	x2, #0x0                ; =0
100661090:     	mov	x3, #0x0                ; =0
100661094:     	bl	0x102410218 <_OS_STAT>
100661098:     	cbz	x0, 0x100661348 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x520>
10066109c:     	str	x0, [sp, #0x78]
1006610a0:     	bl	0x100660abc <_module_var_accessor_backend$services$canvas_collaboration$assets$source_mime>
1006610a4:     	cbz	x0, 0x100661bb4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xd8c>
1006610a8:     	mov	x1, x0
1006610ac:     	mov	w8, #0x3e               ; =62
1006610b0:     	str	w8, [x24, #0x28]
1006610b4:     	mov	x0, x23
1006610b8:     	mov	x2, x20
1006610bc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006610c0:     	cbz	x0, 0x100661380 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x558>
1006610c4:     	mov	x26, x0
1006610c8:     	bl	0x100660be0 <_module_var_accessor_backend$services$canvas_collaboration$assets$validate_media>
1006610cc:     	mov	x22, x0
1006610d0:     	cbz	x0, 0x100661c40 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xe18>
1006610d4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006610d8:     	ldr	x2, [x8, #0x1d0]
1006610dc:     	mov	x0, x23
1006610e0:     	ldr	x1, [sp, #0x78]
1006610e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006610e8:     	mov	x21, x0
1006610ec:     	cbz	x0, 0x1006613b8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x590>
1006610f0:     	mov	w8, #0x3f               ; =63
1006610f4:     	str	w8, [x24, #0x28]
1006610f8:     	stp	x21, x26, [x29, #-0x80]
1006610fc:     	sub	x2, x29, #0x80
100661100:     	mov	x0, x23
100661104:     	mov	x1, x22
100661108:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10066110c:     	ldr	x8, [x21]
100661110:     	subs	x8, x8, #0x1
100661114:     	str	x8, [x21]
100661118:     	b.ne	0x100661134 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x30c>
10066111c:     	ldr	x8, [x21, #0x8]
100661120:     	ldr	x8, [x8, #0x30]
100661124:     	mov	x22, x0
100661128:     	mov	x0, x21
10066112c:     	blr	x8
100661130:     	mov	x0, x22
100661134:     	cbz	x0, 0x1006613b4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x58c>
100661138:     	ldr	x8, [x0]
10066113c:     	subs	x8, x8, #0x1
100661140:     	str	x8, [x0]
100661144:     	b.ne	0x100661154 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x32c>
100661148:     	ldr	x8, [x0, #0x8]
10066114c:     	ldr	x8, [x8, #0x30]
100661150:     	blr	x8
100661154:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661158:     	ldr	x2, [x8, #0x1b8]
10066115c:     	mov	x0, x23
100661160:     	ldr	x1, [sp, #0x70]
100661164:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100661168:     	mov	x22, x0
10066116c:     	cbz	x0, 0x100661450 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x628>
100661170:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
100661174:     	add	x25, x25, #0x1d0
100661178:     	ldr	x27, [x25, #0x88]
10066117c:     	mov	x0, x23
100661180:     	mov	w1, #0x4                ; =4
100661184:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100661188:     	mov	x21, x0
10066118c:     	ldr	x9, [sp, #0x68]
100661190:     	ldr	x8, [x9]
100661194:     	add	x8, x8, #0x1
100661198:     	str	x8, [x9]
10066119c:     	str	x9, [x0, #0x18]
1006611a0:     	ldr	x8, [x20]
1006611a4:     	add	x8, x8, #0x1
1006611a8:     	str	x8, [x20]
1006611ac:     	str	x20, [x0, #0x20]
1006611b0:     	ldr	x2, [x25]
1006611b4:     	mov	x0, x23
1006611b8:     	ldr	x25, [sp, #0x78]
1006611bc:     	mov	x1, x25
1006611c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006611c4:     	cbz	x0, 0x1006613e4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x5bc>
1006611c8:     	str	x0, [x21, #0x28]
1006611cc:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006611d0:     	ldr	x2, [x8, #0x1e0]
1006611d4:     	mov	x0, x23
1006611d8:     	mov	x1, x25
1006611dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006611e0:     	cbz	x0, 0x1006613e4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x5bc>
1006611e4:     	str	x0, [x21, #0x30]
1006611e8:     	mov	w8, #0x40               ; =64
1006611ec:     	str	w8, [x24, #0x28]
1006611f0:     	stp	x27, x21, [x29, #-0x80]
1006611f4:     	sub	x2, x29, #0x80
1006611f8:     	mov	x0, x23
1006611fc:     	mov	x1, x22
100661200:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100661204:     	mov	x27, x0
100661208:     	ldr	x8, [x22]
10066120c:     	subs	x8, x8, #0x1
100661210:     	str	x8, [x22]
100661214:     	b.eq	0x100661870 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xa48>
100661218:     	ldr	x8, [x21]
10066121c:     	subs	x8, x8, #0x1
100661220:     	str	x8, [x21]
100661224:     	b.eq	0x100661890 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xa68>
100661228:     	cbz	x27, 0x1006618a4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xa7c>
10066122c:     	mov	w8, #0x40               ; =64
100661230:     	str	w8, [x24, #0x28]
100661234:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661238:     	ldr	x2, [x8, #0x1c8]
10066123c:     	mov	x0, x23
100661240:     	mov	x1, x27
100661244:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100661248:     	mov	x9, x0
10066124c:     	ldr	x8, [x27]
100661250:     	subs	x8, x8, #0x1
100661254:     	str	x8, [x27]
100661258:     	b.ne	0x100661274 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x44c>
10066125c:     	ldr	x8, [x27, #0x8]
100661260:     	ldr	x8, [x8, #0x30]
100661264:     	mov	x0, x27
100661268:     	mov	x21, x9
10066126c:     	blr	x8
100661270:     	mov	x9, x21
100661274:     	cbz	x9, 0x1006618b0 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xa88>
100661278:     	cmp	x19, x28
10066127c:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
100661280:     	str	x9, [sp, #0x60]
100661284:     	b.eq	0x10066191c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xaf4>
100661288:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066128c:     	ldr	x8, [x8, #0x380]
100661290:     	cmp	x19, x8
100661294:     	b.eq	0x100661a8c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xc64>
100661298:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066129c:     	ldr	x8, [x8, #0x388]
1006612a0:     	cmp	x19, x8
1006612a4:     	b.eq	0x100661a8c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xc64>
1006612a8:     	mov	x21, x9
1006612ac:     	ldr	x8, [x19, #0x8]
1006612b0:     	ldr	x9, [x8, #0x60]
1006612b4:     	cbz	x9, 0x1006618e0 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xab8>
1006612b8:     	ldr	x9, [x9, #0x48]
1006612bc:     	cbz	x9, 0x1006618e0 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xab8>
1006612c0:     	mov	x0, x19
1006612c4:     	blr	x9
1006612c8:     	sxtw	x0, w0
1006612cc:     	b	0x100661914 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xaec>
1006612d0:     	ldr	x8, [x22, #0x8]
1006612d4:     	ldr	x8, [x8, #0x30]
1006612d8:     	mov	x21, x0
1006612dc:     	mov	x0, x22
1006612e0:     	blr	x8
1006612e4:     	mov	x0, x21
1006612e8:     	cbnz	x21, 0x100661074 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x24c>
1006612ec:     	mov	x21, #0x0               ; =0
1006612f0:     	mov	x22, #0x0               ; =0
1006612f4:     	mov	x28, #0x0               ; =0
1006612f8:     	mov	x9, #0x0                ; =0
1006612fc:     	mov	x10, #0x0               ; =0
100661300:     	str	xzr, [sp, #0x78]
100661304:     	ldr	q0, [x23, #0x60]
100661308:     	str	q0, [sp, #0x80]
10066130c:     	ldr	x8, [x23, #0x70]
100661310:     	str	x8, [sp, #0x90]
100661314:     	stp	xzr, xzr, [x23, #0x68]
100661318:     	str	xzr, [x23, #0x60]
10066131c:     	mov	w1, #0x3c               ; =60
100661320:     	b	0x10066147c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x654>
100661324:     	ldr	x8, [x0, #0x8]
100661328:     	ldr	x8, [x8, #0x30]
10066132c:     	blr	x8
100661330:     	mov	x0, x23
100661334:     	mov	x1, x20
100661338:     	mov	x2, #0x0                ; =0
10066133c:     	mov	x3, #0x0                ; =0
100661340:     	bl	0x102410218 <_OS_STAT>
100661344:     	cbnz	x0, 0x10066109c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x274>
100661348:     	mov	x21, #0x0               ; =0
10066134c:     	mov	x22, #0x0               ; =0
100661350:     	mov	x28, #0x0               ; =0
100661354:     	mov	x9, #0x0                ; =0
100661358:     	mov	x10, #0x0               ; =0
10066135c:     	str	xzr, [sp, #0x78]
100661360:     	ldr	q0, [x23, #0x60]
100661364:     	str	q0, [sp, #0x80]
100661368:     	ldr	x8, [x23, #0x70]
10066136c:     	str	x8, [sp, #0x90]
100661370:     	stp	xzr, xzr, [x23, #0x68]
100661374:     	str	xzr, [x23, #0x60]
100661378:     	mov	w1, #0x3d               ; =61
10066137c:     	b	0x10066147c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x654>
100661380:     	mov	x21, #0x0               ; =0
100661384:     	mov	x22, #0x0               ; =0
100661388:     	mov	x28, #0x0               ; =0
10066138c:     	mov	x9, #0x0                ; =0
100661390:     	mov	x10, #0x0               ; =0
100661394:     	ldr	q0, [x23, #0x60]
100661398:     	str	q0, [sp, #0x80]
10066139c:     	ldr	x8, [x23, #0x70]
1006613a0:     	str	x8, [sp, #0x90]
1006613a4:     	stp	xzr, xzr, [x23, #0x68]
1006613a8:     	str	xzr, [x23, #0x60]
1006613ac:     	mov	w1, #0x3e               ; =62
1006613b0:     	b	0x10066147c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x654>
1006613b4:     	mov	x21, #0x0               ; =0
1006613b8:     	mov	x22, #0x0               ; =0
1006613bc:     	mov	x28, #0x0               ; =0
1006613c0:     	mov	x9, #0x0                ; =0
1006613c4:     	ldr	q0, [x23, #0x60]
1006613c8:     	str	q0, [sp, #0x80]
1006613cc:     	ldr	x8, [x23, #0x70]
1006613d0:     	str	x8, [sp, #0x90]
1006613d4:     	stp	xzr, xzr, [x23, #0x68]
1006613d8:     	str	xzr, [x23, #0x60]
1006613dc:     	mov	w1, #0x3f               ; =63
1006613e0:     	b	0x100661478 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x650>
1006613e4:     	ldr	q0, [x23, #0x60]
1006613e8:     	str	q0, [sp, #0x80]
1006613ec:     	ldr	x8, [x23, #0x70]
1006613f0:     	str	x8, [sp, #0x90]
1006613f4:     	stp	xzr, xzr, [x23, #0x68]
1006613f8:     	str	xzr, [x23, #0x60]
1006613fc:     	ldr	x8, [x22]
100661400:     	subs	x8, x8, #0x1
100661404:     	str	x8, [x22]
100661408:     	b.ne	0x10066141c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x5f4>
10066140c:     	ldr	x8, [x22, #0x8]
100661410:     	ldr	x8, [x8, #0x30]
100661414:     	mov	x0, x22
100661418:     	blr	x8
10066141c:     	ldr	x8, [x21]
100661420:     	subs	x8, x8, #0x1
100661424:     	str	x8, [x21]
100661428:     	b.ne	0x10066143c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x614>
10066142c:     	ldr	x8, [x21, #0x8]
100661430:     	ldr	x8, [x8, #0x30]
100661434:     	mov	x0, x21
100661438:     	blr	x8
10066143c:     	mov	x21, #0x0               ; =0
100661440:     	mov	x22, #0x0               ; =0
100661444:     	mov	x28, #0x0               ; =0
100661448:     	mov	x9, #0x0                ; =0
10066144c:     	b	0x100661474 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x64c>
100661450:     	mov	x21, #0x0               ; =0
100661454:     	mov	x28, #0x0               ; =0
100661458:     	mov	x9, #0x0                ; =0
10066145c:     	ldr	q0, [x23, #0x60]
100661460:     	str	q0, [sp, #0x80]
100661464:     	ldr	x8, [x23, #0x70]
100661468:     	str	x8, [sp, #0x90]
10066146c:     	stp	xzr, xzr, [x23, #0x68]
100661470:     	str	xzr, [x23, #0x60]
100661474:     	mov	w1, #0x40               ; =64
100661478:     	mov	x10, x26
10066147c:     	ldr	x27, [sp, #0x90]
100661480:     	cbz	x27, 0x1006614c0 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x698>
100661484:     	ldr	x8, [x27, #0x18]
100661488:     	cmp	x8, x24
10066148c:     	b.eq	0x100661514 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x6ec>
100661490:     	mov	x25, x28
100661494:     	mov	x28, x10
100661498:     	mov	x26, x9
10066149c:     	mov	x0, x24
1006614a0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006614a4:     	str	x27, [x0, #0x10]
1006614a8:     	ldr	x8, [x27]
1006614ac:     	add	x8, x8, #0x1
1006614b0:     	str	x8, [x27]
1006614b4:     	ldr	x8, [sp, #0x90]
1006614b8:     	cbnz	x8, 0x1006614dc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x6b4>
1006614bc:     	b	0x100661504 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x6dc>
1006614c0:     	mov	x25, x28
1006614c4:     	mov	x28, x10
1006614c8:     	mov	x26, x9
1006614cc:     	mov	x0, x24
1006614d0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006614d4:     	ldr	x8, [sp, #0x90]
1006614d8:     	cbz	x8, 0x100661504 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x6dc>
1006614dc:     	ldr	x9, [x8]
1006614e0:     	subs	x9, x9, #0x1
1006614e4:     	str	x9, [x8]
1006614e8:     	b.ne	0x100661504 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x6dc>
1006614ec:     	ldr	x9, [x8, #0x8]
1006614f0:     	ldr	x9, [x9, #0x30]
1006614f4:     	mov	x27, x0
1006614f8:     	mov	x0, x8
1006614fc:     	blr	x9
100661500:     	mov	x0, x27
100661504:     	str	x0, [sp, #0x90]
100661508:     	mov	x9, x26
10066150c:     	mov	x10, x28
100661510:     	mov	x28, x25
100661514:     	stp	x22, x21, [sp, #0x40]
100661518:     	mov	x25, x28
10066151c:     	stp	x9, x28, [sp, #0x30]
100661520:     	mov	x26, x9
100661524:     	mov	x28, x10
100661528:     	ldp	x8, x11, [sp, #0x70]
10066152c:     	stp	x11, x10, [sp, #0x20]
100661530:     	stp	x20, x19, [sp, #0x10]
100661534:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100661538:     	add	x1, x1, #0xcc9
10066153c:     	ldr	x27, [sp, #0x68]
100661540:     	stp	x8, x27, [sp]
100661544:     	mov	x0, x24
100661548:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10066154c:     	adrp	x9, 0x1025fb000 <__MergedGlobals.98+0x20>
100661550:     	ldr	x0, [x9, #0xc8]
100661554:     	cmp	x24, x0
100661558:     	b.ne	0x100661580 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x758>
10066155c:     	ldr	x8, [x0]
100661560:     	subs	x8, x8, #0x1
100661564:     	str	x8, [x0]
100661568:     	b.ne	0x10066157c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x754>
10066156c:     	ldr	x8, [x0, #0x8]
100661570:     	ldr	x8, [x8, #0x30]
100661574:     	blr	x8
100661578:     	adrp	x9, 0x1025fb000 <__MergedGlobals.98+0x20>
10066157c:     	str	xzr, [x9, #0xc8]
100661580:     	ldr	x8, [x23, #0x38]
100661584:     	ldr	x9, [x8, #0x8]
100661588:     	ldp	x24, x9, [x9, #0x28]
10066158c:     	str	x9, [x8, #0x8]
100661590:     	mov	w8, #-0x1               ; =-1
100661594:     	str	w8, [x24, #0x40]
100661598:     	ldr	x0, [x24, #0x10]
10066159c:     	cbz	x0, 0x1006615b4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x78c>
1006615a0:     	str	xzr, [x24, #0x10]
1006615a4:     	ldr	x8, [x0]
1006615a8:     	subs	x8, x8, #0x1
1006615ac:     	str	x8, [x0]
1006615b0:     	b.eq	0x100661850 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xa28>
1006615b4:     	ldr	x8, [x24]
1006615b8:     	subs	x8, x8, #0x1
1006615bc:     	str	x8, [x24]
1006615c0:     	b.ne	0x1006615d4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x7ac>
1006615c4:     	ldr	x8, [x24, #0x8]
1006615c8:     	ldr	x8, [x8, #0x30]
1006615cc:     	mov	x0, x24
1006615d0:     	blr	x8
1006615d4:     	str	xzr, [x24, #0x88]
1006615d8:     	ldr	q0, [sp, #0x80]
1006615dc:     	stur	q0, [x29, #-0x80]
1006615e0:     	ldr	x8, [sp, #0x90]
1006615e4:     	stur	x8, [x29, #-0x70]
1006615e8:     	stp	xzr, xzr, [sp, #0x80]
1006615ec:     	str	xzr, [sp, #0x90]
1006615f0:     	ldr	x0, [sp, #0x78]
1006615f4:     	cbz	x0, 0x100661614 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x7ec>
1006615f8:     	ldr	x8, [x0]
1006615fc:     	subs	x8, x8, #0x1
100661600:     	str	x8, [x0]
100661604:     	b.ne	0x100661614 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x7ec>
100661608:     	ldr	x8, [x0, #0x8]
10066160c:     	ldr	x8, [x8, #0x30]
100661610:     	blr	x8
100661614:     	cbz	x28, 0x100661638 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x810>
100661618:     	ldr	x8, [x28]
10066161c:     	subs	x8, x8, #0x1
100661620:     	str	x8, [x28]
100661624:     	b.ne	0x100661638 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x810>
100661628:     	ldr	x8, [x28, #0x8]
10066162c:     	ldr	x8, [x8, #0x30]
100661630:     	mov	x0, x28
100661634:     	blr	x8
100661638:     	cbz	x26, 0x10066165c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x834>
10066163c:     	ldr	x8, [x26]
100661640:     	subs	x8, x8, #0x1
100661644:     	str	x8, [x26]
100661648:     	b.ne	0x10066165c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x834>
10066164c:     	ldr	x8, [x26, #0x8]
100661650:     	ldr	x8, [x8, #0x30]
100661654:     	mov	x0, x26
100661658:     	blr	x8
10066165c:     	ldr	x24, [sp, #0x70]
100661660:     	cbz	x25, 0x100661684 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x85c>
100661664:     	ldr	x8, [x25]
100661668:     	subs	x8, x8, #0x1
10066166c:     	str	x8, [x25]
100661670:     	b.ne	0x100661684 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x85c>
100661674:     	ldr	x8, [x25, #0x8]
100661678:     	ldr	x8, [x8, #0x30]
10066167c:     	mov	x0, x25
100661680:     	blr	x8
100661684:     	cbz	x22, 0x1006616a8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x880>
100661688:     	ldr	x8, [x22]
10066168c:     	subs	x8, x8, #0x1
100661690:     	str	x8, [x22]
100661694:     	b.ne	0x1006616a8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x880>
100661698:     	ldr	x8, [x22, #0x8]
10066169c:     	ldr	x8, [x8, #0x30]
1006616a0:     	mov	x0, x22
1006616a4:     	blr	x8
1006616a8:     	cbz	x21, 0x1006616cc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x8a4>
1006616ac:     	ldr	x8, [x21]
1006616b0:     	subs	x8, x8, #0x1
1006616b4:     	str	x8, [x21]
1006616b8:     	b.ne	0x1006616cc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x8a4>
1006616bc:     	ldr	x8, [x21, #0x8]
1006616c0:     	ldr	x8, [x8, #0x30]
1006616c4:     	mov	x0, x21
1006616c8:     	blr	x8
1006616cc:     	ldur	q0, [x29, #-0x80]
1006616d0:     	str	q0, [sp, #0x80]
1006616d4:     	ldur	x8, [x29, #-0x70]
1006616d8:     	str	x8, [sp, #0x90]
1006616dc:     	ldr	x8, [x24]
1006616e0:     	subs	x8, x8, #0x1
1006616e4:     	str	x8, [x24]
1006616e8:     	b.eq	0x1006617dc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x9b4>
1006616ec:     	ldr	x8, [x27]
1006616f0:     	subs	x8, x8, #0x1
1006616f4:     	str	x8, [x27]
1006616f8:     	b.eq	0x1006617fc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x9d4>
1006616fc:     	ldr	x8, [x20]
100661700:     	subs	x8, x8, #0x1
100661704:     	str	x8, [x20]
100661708:     	b.eq	0x10066181c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x9f4>
10066170c:     	ldr	x8, [x19]
100661710:     	subs	x8, x8, #0x1
100661714:     	str	x8, [x19]
100661718:     	b.eq	0x10066183c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xa14>
10066171c:     	ldr	x8, [sp, #0x90]
100661720:     	ldp	x0, x20, [x23, #0x60]
100661724:     	ldr	x19, [x23, #0x70]
100661728:     	ldr	q0, [sp, #0x80]
10066172c:     	str	q0, [x23, #0x60]
100661730:     	str	x8, [x23, #0x70]
100661734:     	cbz	x0, 0x100661754 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x92c>
100661738:     	ldr	x8, [x0]
10066173c:     	subs	x8, x8, #0x1
100661740:     	str	x8, [x0]
100661744:     	b.ne	0x100661754 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x92c>
100661748:     	ldr	x8, [x0, #0x8]
10066174c:     	ldr	x8, [x8, #0x30]
100661750:     	blr	x8
100661754:     	cbz	x20, 0x100661778 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x950>
100661758:     	ldr	x8, [x20]
10066175c:     	subs	x8, x8, #0x1
100661760:     	str	x8, [x20]
100661764:     	b.ne	0x100661778 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x950>
100661768:     	ldr	x8, [x20, #0x8]
10066176c:     	ldr	x8, [x8, #0x30]
100661770:     	mov	x0, x20
100661774:     	blr	x8
100661778:     	mov	x27, #0x0               ; =0
10066177c:     	cbz	x19, 0x1006617a0 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x978>
100661780:     	ldr	x8, [x19]
100661784:     	subs	x8, x8, #0x1
100661788:     	str	x8, [x19]
10066178c:     	b.ne	0x1006617a0 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x978>
100661790:     	ldr	x8, [x19, #0x8]
100661794:     	ldr	x8, [x8, #0x30]
100661798:     	mov	x0, x19
10066179c:     	blr	x8
1006617a0:     	ldur	x8, [x29, #-0x60]
1006617a4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006617a8:     	ldr	x9, [x9, #0x10]
1006617ac:     	ldr	x9, [x9]
1006617b0:     	cmp	x9, x8
1006617b4:     	b.ne	0x10066256c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1744>
1006617b8:     	mov	x0, x27
1006617bc:     	ldp	x29, x30, [sp, #0x120]
1006617c0:     	ldp	x20, x19, [sp, #0x110]
1006617c4:     	ldp	x22, x21, [sp, #0x100]
1006617c8:     	ldp	x24, x23, [sp, #0xf0]
1006617cc:     	ldp	x26, x25, [sp, #0xe0]
1006617d0:     	ldp	x28, x27, [sp, #0xd0]
1006617d4:     	add	sp, sp, #0x130
1006617d8:     	ret
1006617dc:     	ldr	x8, [x24, #0x8]
1006617e0:     	ldr	x8, [x8, #0x30]
1006617e4:     	mov	x0, x24
1006617e8:     	blr	x8
1006617ec:     	ldr	x8, [x27]
1006617f0:     	subs	x8, x8, #0x1
1006617f4:     	str	x8, [x27]
1006617f8:     	b.ne	0x1006616fc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x8d4>
1006617fc:     	ldr	x8, [x27, #0x8]
100661800:     	ldr	x8, [x8, #0x30]
100661804:     	mov	x0, x27
100661808:     	blr	x8
10066180c:     	ldr	x8, [x20]
100661810:     	subs	x8, x8, #0x1
100661814:     	str	x8, [x20]
100661818:     	b.ne	0x10066170c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x8e4>
10066181c:     	ldr	x8, [x20, #0x8]
100661820:     	ldr	x8, [x8, #0x30]
100661824:     	mov	x0, x20
100661828:     	blr	x8
10066182c:     	ldr	x8, [x19]
100661830:     	subs	x8, x8, #0x1
100661834:     	str	x8, [x19]
100661838:     	b.ne	0x10066171c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x8f4>
10066183c:     	ldr	x8, [x19, #0x8]
100661840:     	ldr	x8, [x8, #0x30]
100661844:     	mov	x0, x19
100661848:     	blr	x8
10066184c:     	b	0x10066171c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x8f4>
100661850:     	ldr	x8, [x0, #0x8]
100661854:     	ldr	x8, [x8, #0x30]
100661858:     	blr	x8
10066185c:     	ldr	x8, [x24]
100661860:     	subs	x8, x8, #0x1
100661864:     	str	x8, [x24]
100661868:     	b.ne	0x1006615d4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x7ac>
10066186c:     	b	0x1006615c4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x79c>
100661870:     	ldr	x8, [x22, #0x8]
100661874:     	ldr	x8, [x8, #0x30]
100661878:     	mov	x0, x22
10066187c:     	blr	x8
100661880:     	ldr	x8, [x21]
100661884:     	subs	x8, x8, #0x1
100661888:     	str	x8, [x21]
10066188c:     	b.ne	0x100661228 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x400>
100661890:     	ldr	x8, [x21, #0x8]
100661894:     	ldr	x8, [x8, #0x30]
100661898:     	mov	x0, x21
10066189c:     	blr	x8
1006618a0:     	cbnz	x27, 0x10066122c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x404>
1006618a4:     	mov	x21, #0x0               ; =0
1006618a8:     	mov	x22, #0x0               ; =0
1006618ac:     	b	0x100661454 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x62c>
1006618b0:     	mov	x10, x26
1006618b4:     	mov	x21, #0x0               ; =0
1006618b8:     	mov	x22, #0x0               ; =0
1006618bc:     	mov	x28, #0x0               ; =0
1006618c0:     	ldr	q0, [x23, #0x60]
1006618c4:     	str	q0, [sp, #0x80]
1006618c8:     	ldr	x8, [x23, #0x70]
1006618cc:     	str	x8, [sp, #0x90]
1006618d0:     	stp	xzr, xzr, [x23, #0x68]
1006618d4:     	str	xzr, [x23, #0x60]
1006618d8:     	mov	w1, #0x40               ; =64
1006618dc:     	b	0x10066147c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x654>
1006618e0:     	ldr	x9, [x8, #0x70]
1006618e4:     	cbz	x9, 0x1006618fc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xad4>
1006618e8:     	ldr	x9, [x9]
1006618ec:     	cbz	x9, 0x1006618fc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xad4>
1006618f0:     	mov	x0, x19
1006618f4:     	blr	x9
1006618f8:     	b	0x100661914 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xaec>
1006618fc:     	ldr	x8, [x8, #0x68]
100661900:     	cbz	x8, 0x10066191c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xaf4>
100661904:     	ldr	x8, [x8]
100661908:     	cbz	x8, 0x10066191c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xaf4>
10066190c:     	mov	x0, x19
100661910:     	blr	x8
100661914:     	cmp	x0, #0x0
100661918:     	b.le	0x100661a58 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xc30>
10066191c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661920:     	ldr	x2, [x8, #0x240]
100661924:     	mov	x0, x23
100661928:     	mov	x1, x19
10066192c:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
100661930:     	mov	x28, x0
100661934:     	cbz	x0, 0x100661af8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xcd0>
100661938:     	mov	x0, x19
10066193c:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100661940:     	cbz	w0, 0x100661d20 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xef8>
100661944:     	cmn	w0, #0x1
100661948:     	b.ne	0x100661978 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xb50>
10066194c:     	mov	x21, #0x0               ; =0
100661950:     	mov	x22, #0x0               ; =0
100661954:     	ldr	q0, [x23, #0x60]
100661958:     	str	q0, [sp, #0x80]
10066195c:     	ldr	x8, [x23, #0x70]
100661960:     	str	x8, [sp, #0x90]
100661964:     	stp	xzr, xzr, [x23, #0x68]
100661968:     	str	xzr, [x23, #0x60]
10066196c:     	mov	w1, #0x42               ; =66
100661970:     	ldr	x9, [sp, #0x60]
100661974:     	b	0x100661478 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x650>
100661978:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
10066197c:     	mov	x22, x0
100661980:     	cbz	x0, 0x100662570 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1748>
100661984:     	ldr	x2, [x25, #0x1d0]
100661988:     	mov	x0, x23
10066198c:     	ldr	x21, [sp, #0x78]
100661990:     	mov	x1, x21
100661994:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100661998:     	cbz	x0, 0x100661b90 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xd68>
10066199c:     	mov	x27, x0
1006619a0:     	mov	x25, x22
1006619a4:     	mov	x0, x23
1006619a8:     	mov	w1, #0x2                ; =2
1006619ac:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006619b0:     	mov	x22, x0
1006619b4:     	str	x27, [x0, #0x18]
1006619b8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006619bc:     	ldr	x2, [x8, #0x1e0]
1006619c0:     	mov	x0, x23
1006619c4:     	mov	x1, x21
1006619c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006619cc:     	cbz	x0, 0x100661b54 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xd2c>
1006619d0:     	str	x0, [x22, #0x20]
1006619d4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006619d8:     	ldr	x2, [x8, #0x1d8]
1006619dc:     	mov	x0, x23
1006619e0:     	mov	x1, x19
1006619e4:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
1006619e8:     	cbz	x0, 0x100661b54 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xd2c>
1006619ec:     	mov	x21, x0
1006619f0:     	mov	x0, x23
1006619f4:     	mov	w1, #0x2                ; =2
1006619f8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006619fc:     	mov	x27, x0
100661a00:     	str	x21, [x0, #0x18]
100661a04:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661a08:     	ldr	x2, [x8, #0x1e8]
100661a0c:     	mov	x0, x23
100661a10:     	mov	x1, x19
100661a14:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
100661a18:     	cbz	x0, 0x100661be4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xdbc>
100661a1c:     	str	x0, [x27, #0x20]
100661a20:     	mov	x0, x22
100661a24:     	mov	x1, x27
100661a28:     	bl	0x102432724 <_RICH_COMPARE_EQ_OBJECT_TUPLE_TUPLE>
100661a2c:     	mov	x21, x0
100661a30:     	ldr	x8, [x22]
100661a34:     	subs	x8, x8, #0x1
100661a38:     	str	x8, [x22]
100661a3c:     	b.eq	0x100661c68 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xe40>
100661a40:     	ldr	x8, [x27]
100661a44:     	subs	x8, x8, #0x1
100661a48:     	str	x8, [x27]
100661a4c:     	b.eq	0x100661c88 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xe60>
100661a50:     	cbnz	x21, 0x100661c9c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xe74>
100661a54:     	b	0x100661b94 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xd6c>
100661a58:     	mov	x9, x21
100661a5c:     	cbz	x0, 0x100661a8c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xc64>
100661a60:     	mov	x21, #0x0               ; =0
100661a64:     	mov	x22, #0x0               ; =0
100661a68:     	mov	x28, #0x0               ; =0
100661a6c:     	ldr	q0, [x23, #0x60]
100661a70:     	str	q0, [sp, #0x80]
100661a74:     	ldr	x8, [x23, #0x70]
100661a78:     	str	x8, [sp, #0x90]
100661a7c:     	stp	xzr, xzr, [x23, #0x68]
100661a80:     	str	xzr, [x23, #0x60]
100661a84:     	mov	w1, #0x41               ; =65
100661a88:     	b	0x100661478 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x650>
100661a8c:     	mov	x0, x9
100661a90:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100661a94:     	cbz	w0, 0x100661ab0 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xc88>
100661a98:     	cmn	w0, #0x1
100661a9c:     	b.ne	0x100661adc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xcb4>
100661aa0:     	mov	x21, #0x0               ; =0
100661aa4:     	mov	x22, #0x0               ; =0
100661aa8:     	mov	x28, #0x0               ; =0
100661aac:     	b	0x100661b00 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xcd8>
100661ab0:     	bl	0x100660d04 <_module_var_accessor_backend$services$canvas_collaboration$assets$file_hash>
100661ab4:     	cbz	x0, 0x1006625ec <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x17c4>
100661ab8:     	mov	x1, x0
100661abc:     	mov	w8, #0x41               ; =65
100661ac0:     	str	w8, [x24, #0x28]
100661ac4:     	mov	x0, x23
100661ac8:     	mov	x2, x20
100661acc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100661ad0:     	mov	x28, x0
100661ad4:     	cbnz	x0, 0x100661938 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xb10>
100661ad8:     	b	0x100661af8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xcd0>
100661adc:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661ae0:     	ldr	x2, [x8, #0x240]
100661ae4:     	mov	x0, x23
100661ae8:     	ldr	x1, [sp, #0x60]
100661aec:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
100661af0:     	mov	x28, x0
100661af4:     	cbnz	x0, 0x100661938 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xb10>
100661af8:     	mov	x21, #0x0               ; =0
100661afc:     	mov	x22, #0x0               ; =0
100661b00:     	ldr	q0, [x23, #0x60]
100661b04:     	str	q0, [sp, #0x80]
100661b08:     	ldr	x8, [x23, #0x70]
100661b0c:     	str	x8, [sp, #0x90]
100661b10:     	stp	xzr, xzr, [x23, #0x68]
100661b14:     	str	xzr, [x23, #0x60]
100661b18:     	mov	w1, #0x41               ; =65
100661b1c:     	ldr	x9, [sp, #0x60]
100661b20:     	b	0x100661478 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x650>
100661b24:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661b28:     	ldr	x2, [x8, #0x120]
100661b2c:     	add	x1, sp, #0x80
100661b30:     	mov	x0, x23
100661b34:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100661b38:     	mov	x22, #0x0               ; =0
100661b3c:     	mov	x28, #0x0               ; =0
100661b40:     	mov	x9, #0x0                ; =0
100661b44:     	mov	x10, #0x0               ; =0
100661b48:     	str	xzr, [sp, #0x78]
100661b4c:     	mov	w1, #0x3c               ; =60
100661b50:     	b	0x10066147c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x654>
100661b54:     	ldr	q0, [x23, #0x60]
100661b58:     	str	q0, [sp, #0x80]
100661b5c:     	ldr	x8, [x23, #0x70]
100661b60:     	str	x8, [sp, #0x90]
100661b64:     	stp	xzr, xzr, [x23, #0x68]
100661b68:     	str	xzr, [x23, #0x60]
100661b6c:     	ldr	x8, [x22]
100661b70:     	subs	x8, x8, #0x1
100661b74:     	str	x8, [x22]
100661b78:     	b.ne	0x100661c2c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xe04>
100661b7c:     	ldr	x8, [x22, #0x8]
100661b80:     	ldr	x8, [x8, #0x30]
100661b84:     	mov	x0, x22
100661b88:     	blr	x8
100661b8c:     	b	0x100661c2c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xe04>
100661b90:     	mov	x21, #0x0               ; =0
100661b94:     	mov	x22, #0x0               ; =0
100661b98:     	ldr	q0, [x23, #0x60]
100661b9c:     	str	q0, [sp, #0x80]
100661ba0:     	ldr	x8, [x23, #0x70]
100661ba4:     	str	x8, [sp, #0x90]
100661ba8:     	stp	xzr, xzr, [x23, #0x68]
100661bac:     	str	xzr, [x23, #0x60]
100661bb0:     	b	0x100661c34 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xe0c>
100661bb4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661bb8:     	ldr	x2, [x8, #0x230]
100661bbc:     	add	x1, sp, #0x80
100661bc0:     	mov	x0, x23
100661bc4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100661bc8:     	mov	x21, #0x0               ; =0
100661bcc:     	mov	x22, #0x0               ; =0
100661bd0:     	mov	x28, #0x0               ; =0
100661bd4:     	mov	x9, #0x0                ; =0
100661bd8:     	mov	x10, #0x0               ; =0
100661bdc:     	mov	w1, #0x3e               ; =62
100661be0:     	b	0x10066147c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x654>
100661be4:     	ldr	q0, [x23, #0x60]
100661be8:     	str	q0, [sp, #0x80]
100661bec:     	ldr	x8, [x23, #0x70]
100661bf0:     	str	x8, [sp, #0x90]
100661bf4:     	stp	xzr, xzr, [x23, #0x68]
100661bf8:     	str	xzr, [x23, #0x60]
100661bfc:     	ldr	x8, [x22]
100661c00:     	subs	x8, x8, #0x1
100661c04:     	str	x8, [x22]
100661c08:     	b.ne	0x100661c1c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xdf4>
100661c0c:     	ldr	x8, [x22, #0x8]
100661c10:     	ldr	x8, [x8, #0x30]
100661c14:     	mov	x0, x22
100661c18:     	blr	x8
100661c1c:     	ldr	x8, [x27]
100661c20:     	subs	x8, x8, #0x1
100661c24:     	str	x8, [x27]
100661c28:     	b.eq	0x100662500 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x16d8>
100661c2c:     	mov	x21, #0x0               ; =0
100661c30:     	mov	x22, #0x0               ; =0
100661c34:     	mov	w1, #0x43               ; =67
100661c38:     	ldr	x9, [sp, #0x60]
100661c3c:     	b	0x100661478 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x650>
100661c40:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661c44:     	ldr	x2, [x8, #0x238]
100661c48:     	add	x1, sp, #0x80
100661c4c:     	mov	x0, x23
100661c50:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100661c54:     	mov	x21, #0x0               ; =0
100661c58:     	mov	x28, #0x0               ; =0
100661c5c:     	mov	x9, #0x0                ; =0
100661c60:     	mov	w1, #0x3f               ; =63
100661c64:     	b	0x100661478 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x650>
100661c68:     	ldr	x8, [x22, #0x8]
100661c6c:     	ldr	x8, [x8, #0x30]
100661c70:     	mov	x0, x22
100661c74:     	blr	x8
100661c78:     	ldr	x8, [x27]
100661c7c:     	subs	x8, x8, #0x1
100661c80:     	str	x8, [x27]
100661c84:     	b.ne	0x100661a50 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xc28>
100661c88:     	ldr	x8, [x27, #0x8]
100661c8c:     	ldr	x8, [x8, #0x30]
100661c90:     	mov	x0, x27
100661c94:     	blr	x8
100661c98:     	cbz	x21, 0x100661b94 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xd6c>
100661c9c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661ca0:     	add	x8, x8, #0x1f0
100661ca4:     	ldr	x9, [x8]
100661ca8:     	ldr	x10, [x8, #0x70]
100661cac:     	ldr	x8, [x8, #0x10]
100661cb0:     	mov	w11, #0x43              ; =67
100661cb4:     	str	w11, [x24, #0x28]
100661cb8:     	stp	x21, x9, [x29, #-0x80]
100661cbc:     	stp	x10, x8, [x29, #-0x70]
100661cc0:     	sub	x2, x29, #0x80
100661cc4:     	mov	x0, x23
100661cc8:     	mov	x1, x25
100661ccc:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100661cd0:     	mov	x9, x21
100661cd4:     	mov	x21, x0
100661cd8:     	ldr	x8, [x9]
100661cdc:     	subs	x8, x8, #0x1
100661ce0:     	str	x8, [x9]
100661ce4:     	b.ne	0x100661cf8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xed0>
100661ce8:     	ldr	x8, [x9, #0x8]
100661cec:     	ldr	x8, [x8, #0x30]
100661cf0:     	mov	x0, x9
100661cf4:     	blr	x8
100661cf8:     	cbz	x21, 0x100661b94 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xd6c>
100661cfc:     	ldr	x8, [x21]
100661d00:     	subs	x8, x8, #0x1
100661d04:     	str	x8, [x21]
100661d08:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
100661d0c:     	b.ne	0x100661d20 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xef8>
100661d10:     	ldr	x8, [x21, #0x8]
100661d14:     	ldr	x8, [x8, #0x30]
100661d18:     	mov	x0, x21
100661d1c:     	blr	x8
100661d20:     	mov	x0, x23
100661d24:     	mov	x1, x20
100661d28:     	mov	x2, #0x0                ; =0
100661d2c:     	mov	x3, #0x0                ; =0
100661d30:     	bl	0x102410218 <_OS_STAT>
100661d34:     	mov	x22, x0
100661d38:     	cbz	x0, 0x1006623f0 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x15c8>
100661d3c:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
100661d40:     	cbz	x0, 0x100662610 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x17e8>
100661d44:     	mov	x27, x0
100661d48:     	ldr	x2, [x25, #0x1d0]
100661d4c:     	mov	x0, x23
100661d50:     	mov	x1, x22
100661d54:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100661d58:     	mov	x21, x0
100661d5c:     	cbz	x0, 0x1006624dc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x16b4>
100661d60:     	str	x27, [sp, #0x58]
100661d64:     	mov	x0, x23
100661d68:     	mov	w1, #0x2                ; =2
100661d6c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100661d70:     	mov	x27, x0
100661d74:     	str	x21, [x0, #0x18]
100661d78:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661d7c:     	ldr	x2, [x8, #0x1e0]
100661d80:     	mov	x0, x23
100661d84:     	mov	x1, x22
100661d88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100661d8c:     	cbz	x0, 0x100662418 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x15f0>
100661d90:     	str	x0, [x27, #0x20]
100661d94:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661d98:     	ldr	x2, [x8, #0x1d0]
100661d9c:     	mov	x0, x23
100661da0:     	ldr	x25, [sp, #0x78]
100661da4:     	mov	x1, x25
100661da8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100661dac:     	cbz	x0, 0x100662418 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x15f0>
100661db0:     	mov	x21, x0
100661db4:     	mov	x0, x23
100661db8:     	mov	w1, #0x2                ; =2
100661dbc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100661dc0:     	str	x21, [x0, #0x18]
100661dc4:     	mov	x21, x0
100661dc8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661dcc:     	ldr	x2, [x8, #0x1e0]
100661dd0:     	mov	x0, x23
100661dd4:     	mov	x1, x25
100661dd8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100661ddc:     	cbz	x0, 0x100662454 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x162c>
100661de0:     	str	x0, [x21, #0x20]
100661de4:     	mov	x0, x27
100661de8:     	mov	x1, x21
100661dec:     	bl	0x102432724 <_RICH_COMPARE_EQ_OBJECT_TUPLE_TUPLE>
100661df0:     	mov	x25, x0
100661df4:     	ldr	x8, [x27]
100661df8:     	subs	x8, x8, #0x1
100661dfc:     	str	x8, [x27]
100661e00:     	b.eq	0x1006624a4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x167c>
100661e04:     	ldr	x8, [x21]
100661e08:     	subs	x8, x8, #0x1
100661e0c:     	str	x8, [x21]
100661e10:     	b.eq	0x1006624c4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x169c>
100661e14:     	cbz	x25, 0x1006624d8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x16b0>
100661e18:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661e1c:     	add	x8, x8, #0x1f0
100661e20:     	ldr	x9, [x8]
100661e24:     	ldr	x10, [x8, #0x70]
100661e28:     	ldr	x8, [x8, #0x10]
100661e2c:     	mov	w11, #0x45              ; =69
100661e30:     	str	w11, [x24, #0x28]
100661e34:     	stp	x25, x9, [x29, #-0x80]
100661e38:     	stp	x10, x8, [x29, #-0x70]
100661e3c:     	sub	x2, x29, #0x80
100661e40:     	mov	x0, x23
100661e44:     	ldr	x1, [sp, #0x58]
100661e48:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100661e4c:     	mov	x21, x0
100661e50:     	ldr	x8, [x25]
100661e54:     	subs	x8, x8, #0x1
100661e58:     	str	x8, [x25]
100661e5c:     	b.ne	0x100661e70 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1048>
100661e60:     	ldr	x8, [x25, #0x8]
100661e64:     	ldr	x8, [x8, #0x30]
100661e68:     	mov	x0, x25
100661e6c:     	blr	x8
100661e70:     	cbz	x21, 0x1006624dc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x16b4>
100661e74:     	ldr	x8, [x21]
100661e78:     	subs	x8, x8, #0x1
100661e7c:     	str	x8, [x21]
100661e80:     	b.ne	0x100661e94 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x106c>
100661e84:     	ldr	x8, [x21, #0x8]
100661e88:     	ldr	x8, [x8, #0x30]
100661e8c:     	mov	x0, x21
100661e90:     	blr	x8
100661e94:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
100661e98:     	add	x25, x25, #0x1b8
100661e9c:     	ldr	x21, [x25, #0xb0]
100661ea0:     	mov	x0, x23
100661ea4:     	mov	w1, #0x2                ; =2
100661ea8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100661eac:     	mov	x27, x0
100661eb0:     	ldp	x9, x1, [sp, #0x68]
100661eb4:     	ldr	x8, [x9]
100661eb8:     	add	x8, x8, #0x1
100661ebc:     	str	x8, [x9]
100661ec0:     	str	x9, [x0, #0x18]
100661ec4:     	ldr	x8, [x28]
100661ec8:     	add	x8, x8, #0x1
100661ecc:     	str	x8, [x28]
100661ed0:     	str	x28, [x0, #0x20]
100661ed4:     	mov	w8, #0x46               ; =70
100661ed8:     	str	w8, [x24, #0x28]
100661edc:     	stp	x21, x0, [x29, #-0x80]
100661ee0:     	ldr	x2, [x25]
100661ee4:     	sub	x3, x29, #0x80
100661ee8:     	mov	x0, x23
100661eec:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100661ef0:     	mov	x21, x0
100661ef4:     	ldr	x8, [x27]
100661ef8:     	subs	x8, x8, #0x1
100661efc:     	str	x8, [x27]
100661f00:     	b.ne	0x100661f14 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x10ec>
100661f04:     	ldr	x8, [x27, #0x8]
100661f08:     	ldr	x8, [x8, #0x30]
100661f0c:     	mov	x0, x27
100661f10:     	blr	x8
100661f14:     	cbz	x21, 0x100662524 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x16fc>
100661f18:     	mov	w8, #0x46               ; =70
100661f1c:     	str	w8, [x24, #0x28]
100661f20:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661f24:     	ldr	x2, [x8, #0x1c8]
100661f28:     	mov	x0, x23
100661f2c:     	mov	x1, x21
100661f30:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100661f34:     	mov	x27, x0
100661f38:     	ldr	x8, [x21]
100661f3c:     	subs	x8, x8, #0x1
100661f40:     	str	x8, [x21]
100661f44:     	b.ne	0x100661f58 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1130>
100661f48:     	ldr	x8, [x21, #0x8]
100661f4c:     	ldr	x8, [x8, #0x30]
100661f50:     	mov	x0, x21
100661f54:     	blr	x8
100661f58:     	cbz	x27, 0x100662520 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x16f8>
100661f5c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100661f60:     	add	x8, x8, #0xf78
100661f64:     	ldr	x2, [x8, #0x10]
100661f68:     	mov	x0, x23
100661f6c:     	mov	x1, x27
100661f70:     	mov	x3, #0x0                ; =0
100661f74:     	bl	0x10065c888 <_LOOKUP_SUBSCRIPT_CONST>
100661f78:     	mov	x21, x0
100661f7c:     	ldr	x8, [x27]
100661f80:     	subs	x8, x8, #0x1
100661f84:     	str	x8, [x27]
100661f88:     	b.ne	0x100661f9c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1174>
100661f8c:     	ldr	x8, [x27, #0x8]
100661f90:     	ldr	x8, [x8, #0x30]
100661f94:     	mov	x0, x27
100661f98:     	blr	x8
100661f9c:     	cbz	x21, 0x100662524 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x16fc>
100661fa0:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
100661fa4:     	str	x0, [sp, #0x58]
100661fa8:     	cbz	x0, 0x1006628a4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1a7c>
100661fac:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100661fb0:     	ldr	x2, [x8, #0x1d0]
100661fb4:     	mov	x0, x23
100661fb8:     	ldr	x1, [sp, #0x78]
100661fbc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100661fc0:     	cbz	x0, 0x100662548 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1720>
100661fc4:     	mov	x27, x0
100661fc8:     	mov	x0, x21
100661fcc:     	mov	x1, x27
100661fd0:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
100661fd4:     	mov	x25, x0
100661fd8:     	ldr	x8, [x27]
100661fdc:     	subs	x8, x8, #0x1
100661fe0:     	str	x8, [x27]
100661fe4:     	b.ne	0x100661ff8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x11d0>
100661fe8:     	ldr	x8, [x27, #0x8]
100661fec:     	ldr	x8, [x8, #0x30]
100661ff0:     	mov	x0, x27
100661ff4:     	blr	x8
100661ff8:     	cbz	x25, 0x100662548 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1720>
100661ffc:     	bl	0x1006628f4 <_module_var_accessor_backend$services$canvas_collaboration$assets$MAX_ROOM_BYTES>
100662000:     	cbz	x0, 0x1006628bc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1a94>
100662004:     	mov	x1, x0
100662008:     	mov	x0, x25
10066200c:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
100662010:     	str	x0, [sp, #0x50]
100662014:     	ldr	x8, [x25]
100662018:     	subs	x8, x8, #0x1
10066201c:     	str	x8, [x25]
100662020:     	b.ne	0x100662034 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x120c>
100662024:     	ldr	x8, [x25, #0x8]
100662028:     	ldr	x8, [x8, #0x30]
10066202c:     	mov	x0, x25
100662030:     	blr	x8
100662034:     	ldr	x8, [sp, #0x50]
100662038:     	cbz	x8, 0x100662548 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1720>
10066203c:     	mov	w8, #0x47               ; =71
100662040:     	str	w8, [x24, #0x28]
100662044:     	ldp	x25, x1, [sp, #0x50]
100662048:     	stur	x25, [x29, #-0x80]
10066204c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100662050:     	add	x8, x8, #0x278
100662054:     	ldr	q0, [x8]
100662058:     	stur	q0, [x29, #-0x78]
10066205c:     	sub	x2, x29, #0x80
100662060:     	mov	x0, x23
100662064:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100662068:     	mov	x27, x0
10066206c:     	ldr	x8, [x25]
100662070:     	subs	x8, x8, #0x1
100662074:     	str	x8, [x25]
100662078:     	b.ne	0x10066208c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1264>
10066207c:     	ldr	x0, [sp, #0x50]
100662080:     	ldr	x8, [x0, #0x8]
100662084:     	ldr	x8, [x8, #0x30]
100662088:     	blr	x8
10066208c:     	cbz	x27, 0x100662548 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1720>
100662090:     	ldr	x8, [x27]
100662094:     	subs	x8, x8, #0x1
100662098:     	str	x8, [x27]
10066209c:     	b.ne	0x1006620b0 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1288>
1006620a0:     	ldr	x8, [x27, #0x8]
1006620a4:     	ldr	x8, [x8, #0x30]
1006620a8:     	mov	x0, x27
1006620ac:     	blr	x8
1006620b0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006620b4:     	ldr	x2, [x8, #0x1b8]
1006620b8:     	mov	x0, x23
1006620bc:     	ldr	x1, [sp, #0x70]
1006620c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006620c4:     	str	x0, [sp, #0x58]
1006620c8:     	cbz	x0, 0x100662660 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1838>
1006620cc:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
1006620d0:     	add	x25, x25, #0x1d0
1006620d4:     	ldr	x8, [x25, #0xb8]
1006620d8:     	str	x8, [sp, #0x50]
1006620dc:     	mov	x0, x23
1006620e0:     	mov	w1, #0x4                ; =4
1006620e4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006620e8:     	mov	x27, x0
1006620ec:     	ldr	x9, [sp, #0x68]
1006620f0:     	ldr	x8, [x9]
1006620f4:     	add	x8, x8, #0x1
1006620f8:     	str	x8, [x9]
1006620fc:     	str	x9, [x0, #0x18]
100662100:     	ldr	x8, [x28]
100662104:     	add	x8, x8, #0x1
100662108:     	str	x8, [x28]
10066210c:     	str	x28, [x0, #0x20]
100662110:     	ldr	x2, [x25]
100662114:     	mov	x0, x23
100662118:     	ldr	x1, [sp, #0x78]
10066211c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100662120:     	cbz	x0, 0x10066258c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1764>
100662124:     	str	x0, [x27, #0x28]
100662128:     	ldr	x8, [x26]
10066212c:     	add	x8, x8, #0x1
100662130:     	str	x8, [x26]
100662134:     	str	x26, [x27, #0x30]
100662138:     	mov	w8, #0x48               ; =72
10066213c:     	str	w8, [x24, #0x28]
100662140:     	ldp	x8, x25, [sp, #0x50]
100662144:     	stp	x8, x27, [x29, #-0x80]
100662148:     	sub	x2, x29, #0x80
10066214c:     	mov	x0, x23
100662150:     	mov	x1, x25
100662154:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100662158:     	str	x0, [sp, #0x50]
10066215c:     	ldr	x8, [x25]
100662160:     	subs	x8, x8, #0x1
100662164:     	str	x8, [x25]
100662168:     	b.eq	0x100662628 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1800>
10066216c:     	ldr	x8, [x27]
100662170:     	subs	x8, x8, #0x1
100662174:     	str	x8, [x27]
100662178:     	b.eq	0x100662648 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1820>
10066217c:     	ldr	x8, [sp, #0x50]
100662180:     	cbz	x8, 0x100662660 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1838>
100662184:     	ldr	x9, [sp, #0x50]
100662188:     	ldr	x8, [x9]
10066218c:     	subs	x8, x8, #0x1
100662190:     	str	x8, [x9]
100662194:     	b.ne	0x1006621a8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1380>
100662198:     	ldr	x0, [sp, #0x50]
10066219c:     	ldr	x8, [x0, #0x8]
1006621a0:     	ldr	x8, [x8, #0x30]
1006621a4:     	blr	x8
1006621a8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006621ac:     	ldr	x2, [x8, #0x1b8]
1006621b0:     	mov	x0, x23
1006621b4:     	ldr	x1, [sp, #0x70]
1006621b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006621bc:     	str	x0, [sp, #0x58]
1006621c0:     	cbz	x0, 0x10066271c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x18f4>
1006621c4:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
1006621c8:     	add	x25, x25, #0x1d0
1006621cc:     	ldr	x8, [x25, #0xc0]
1006621d0:     	str	x8, [sp, #0x50]
1006621d4:     	mov	x0, x23
1006621d8:     	mov	w1, #0x5                ; =5
1006621dc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006621e0:     	mov	x27, x0
1006621e4:     	ldr	x9, [sp, #0x68]
1006621e8:     	ldr	x8, [x9]
1006621ec:     	add	x8, x8, #0x1
1006621f0:     	str	x8, [x9]
1006621f4:     	str	x9, [x0, #0x18]
1006621f8:     	ldr	x8, [x28]
1006621fc:     	add	x8, x8, #0x1
100662200:     	str	x8, [x28]
100662204:     	str	x28, [x0, #0x20]
100662208:     	ldr	x8, [x20]
10066220c:     	add	x8, x8, #0x1
100662210:     	str	x8, [x20]
100662214:     	str	x20, [x0, #0x28]
100662218:     	ldr	x2, [x25]
10066221c:     	mov	x0, x23
100662220:     	ldr	x1, [sp, #0x78]
100662224:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100662228:     	cbz	x0, 0x100662684 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x185c>
10066222c:     	str	x0, [x27, #0x30]
100662230:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100662234:     	ldr	x2, [x8, #0x1e0]
100662238:     	mov	x0, x23
10066223c:     	ldr	x1, [sp, #0x78]
100662240:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100662244:     	cbz	x0, 0x100662684 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x185c>
100662248:     	str	x0, [x27, #0x38]
10066224c:     	mov	w8, #0x49               ; =73
100662250:     	str	w8, [x24, #0x28]
100662254:     	ldp	x8, x25, [sp, #0x50]
100662258:     	stp	x8, x27, [x29, #-0x80]
10066225c:     	sub	x2, x29, #0x80
100662260:     	mov	x0, x23
100662264:     	mov	x1, x25
100662268:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10066226c:     	str	x0, [sp, #0x50]
100662270:     	ldr	x8, [x25]
100662274:     	subs	x8, x8, #0x1
100662278:     	str	x8, [x25]
10066227c:     	b.eq	0x1006626e4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x18bc>
100662280:     	ldr	x8, [x27]
100662284:     	subs	x8, x8, #0x1
100662288:     	str	x8, [x27]
10066228c:     	b.eq	0x100662704 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x18dc>
100662290:     	ldr	x8, [sp, #0x50]
100662294:     	cbz	x8, 0x10066271c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x18f4>
100662298:     	ldr	x9, [sp, #0x50]
10066229c:     	ldr	x8, [x9]
1006622a0:     	subs	x8, x8, #0x1
1006622a4:     	str	x8, [x9]
1006622a8:     	b.ne	0x1006622bc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1494>
1006622ac:     	ldr	x0, [sp, #0x50]
1006622b0:     	ldr	x8, [x0, #0x8]
1006622b4:     	ldr	x8, [x8, #0x30]
1006622b8:     	blr	x8
1006622bc:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
1006622c0:     	add	x25, x25, #0x1d0
1006622c4:     	ldr	x8, [x25, #0x70]
1006622c8:     	str	x8, [sp, #0x58]
1006622cc:     	mov	w0, #0x3                ; =3
1006622d0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006622d4:     	mov	x27, x0
1006622d8:     	ldr	x1, [sp, #0x58]
1006622dc:     	mov	x2, x28
1006622e0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006622e4:     	ldp	x2, x8, [x25]
1006622e8:     	str	x8, [sp, #0x58]
1006622ec:     	mov	x0, x23
1006622f0:     	ldr	x1, [sp, #0x78]
1006622f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006622f8:     	cbz	x0, 0x100662740 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1918>
1006622fc:     	mov	x25, x0
100662300:     	mov	x0, x27
100662304:     	ldr	x1, [sp, #0x58]
100662308:     	mov	x2, x25
10066230c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100662310:     	ldr	x8, [x25]
100662314:     	subs	x8, x8, #0x1
100662318:     	str	x8, [x25]
10066231c:     	b.ne	0x100662330 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1508>
100662320:     	ldr	x8, [x25, #0x8]
100662324:     	ldr	x8, [x8, #0x30]
100662328:     	mov	x0, x25
10066232c:     	blr	x8
100662330:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100662334:     	ldr	x1, [x8, #0x250]
100662338:     	mov	x0, x27
10066233c:     	mov	x2, x26
100662340:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100662344:     	ldr	x0, [x23, #0x38]
100662348:     	bl	0x10065bcb8 <_popFrameStack>
10066234c:     	ldr	x9, [sp, #0x78]
100662350:     	ldr	x8, [x9]
100662354:     	subs	x8, x8, #0x1
100662358:     	str	x8, [x9]
10066235c:     	b.eq	0x100662784 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x195c>
100662360:     	ldr	x8, [x26]
100662364:     	subs	x8, x8, #0x1
100662368:     	str	x8, [x26]
10066236c:     	b.eq	0x1006627a4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x197c>
100662370:     	ldr	x9, [sp, #0x60]
100662374:     	ldr	x8, [x9]
100662378:     	subs	x8, x8, #0x1
10066237c:     	str	x8, [x9]
100662380:     	b.eq	0x1006627c8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x19a0>
100662384:     	ldr	x8, [x28]
100662388:     	subs	x8, x8, #0x1
10066238c:     	str	x8, [x28]
100662390:     	b.eq	0x1006627e8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x19c0>
100662394:     	ldr	x8, [x22]
100662398:     	subs	x8, x8, #0x1
10066239c:     	str	x8, [x22]
1006623a0:     	b.eq	0x100662808 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x19e0>
1006623a4:     	ldr	x8, [x21]
1006623a8:     	subs	x8, x8, #0x1
1006623ac:     	str	x8, [x21]
1006623b0:     	b.eq	0x100662828 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1a00>
1006623b4:     	ldr	x9, [sp, #0x70]
1006623b8:     	ldr	x8, [x9]
1006623bc:     	subs	x8, x8, #0x1
1006623c0:     	str	x8, [x9]
1006623c4:     	b.eq	0x10066284c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1a24>
1006623c8:     	ldr	x9, [sp, #0x68]
1006623cc:     	ldr	x8, [x9]
1006623d0:     	subs	x8, x8, #0x1
1006623d4:     	str	x8, [x9]
1006623d8:     	b.eq	0x100662870 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1a48>
1006623dc:     	ldr	x8, [x20]
1006623e0:     	subs	x8, x8, #0x1
1006623e4:     	str	x8, [x20]
1006623e8:     	b.ne	0x100661780 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x958>
1006623ec:     	b	0x100662890 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1a68>
1006623f0:     	mov	x21, #0x0               ; =0
1006623f4:     	ldr	q0, [x23, #0x60]
1006623f8:     	str	q0, [sp, #0x80]
1006623fc:     	ldr	x8, [x23, #0x70]
100662400:     	str	x8, [sp, #0x90]
100662404:     	stp	xzr, xzr, [x23, #0x68]
100662408:     	str	xzr, [x23, #0x60]
10066240c:     	mov	w1, #0x44               ; =68
100662410:     	ldr	x9, [sp, #0x60]
100662414:     	b	0x100661478 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x650>
100662418:     	ldr	q0, [x23, #0x60]
10066241c:     	str	q0, [sp, #0x80]
100662420:     	ldr	x8, [x23, #0x70]
100662424:     	str	x8, [sp, #0x90]
100662428:     	stp	xzr, xzr, [x23, #0x68]
10066242c:     	str	xzr, [x23, #0x60]
100662430:     	ldr	x8, [x27]
100662434:     	subs	x8, x8, #0x1
100662438:     	str	x8, [x27]
10066243c:     	b.ne	0x10066249c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1674>
100662440:     	ldr	x8, [x27, #0x8]
100662444:     	ldr	x8, [x8, #0x30]
100662448:     	mov	x0, x27
10066244c:     	blr	x8
100662450:     	b	0x10066249c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1674>
100662454:     	ldr	q0, [x23, #0x60]
100662458:     	str	q0, [sp, #0x80]
10066245c:     	ldr	x8, [x23, #0x70]
100662460:     	str	x8, [sp, #0x90]
100662464:     	stp	xzr, xzr, [x23, #0x68]
100662468:     	str	xzr, [x23, #0x60]
10066246c:     	ldr	x8, [x27]
100662470:     	subs	x8, x8, #0x1
100662474:     	str	x8, [x27]
100662478:     	b.ne	0x10066248c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1664>
10066247c:     	ldr	x8, [x27, #0x8]
100662480:     	ldr	x8, [x8, #0x30]
100662484:     	mov	x0, x27
100662488:     	blr	x8
10066248c:     	ldr	x8, [x21]
100662490:     	subs	x8, x8, #0x1
100662494:     	str	x8, [x21]
100662498:     	b.eq	0x100662510 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x16e8>
10066249c:     	mov	x21, #0x0               ; =0
1006624a0:     	b	0x1006624f4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x16cc>
1006624a4:     	ldr	x8, [x27, #0x8]
1006624a8:     	ldr	x8, [x8, #0x30]
1006624ac:     	mov	x0, x27
1006624b0:     	blr	x8
1006624b4:     	ldr	x8, [x21]
1006624b8:     	subs	x8, x8, #0x1
1006624bc:     	str	x8, [x21]
1006624c0:     	b.ne	0x100661e14 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xfec>
1006624c4:     	ldr	x8, [x21, #0x8]
1006624c8:     	ldr	x8, [x8, #0x30]
1006624cc:     	mov	x0, x21
1006624d0:     	blr	x8
1006624d4:     	cbnz	x25, 0x100661e18 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xff0>
1006624d8:     	mov	x21, #0x0               ; =0
1006624dc:     	ldr	q0, [x23, #0x60]
1006624e0:     	str	q0, [sp, #0x80]
1006624e4:     	ldr	x8, [x23, #0x70]
1006624e8:     	str	x8, [sp, #0x90]
1006624ec:     	stp	xzr, xzr, [x23, #0x68]
1006624f0:     	str	xzr, [x23, #0x60]
1006624f4:     	mov	w1, #0x45               ; =69
1006624f8:     	ldr	x9, [sp, #0x60]
1006624fc:     	b	0x100661478 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x650>
100662500:     	ldr	x8, [x27, #0x8]
100662504:     	ldr	x8, [x8, #0x30]
100662508:     	mov	x0, x27
10066250c:     	b	0x100661b88 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xd60>
100662510:     	mov	x0, x21
100662514:     	ldr	x8, [x21, #0x8]
100662518:     	ldr	x8, [x8, #0x30]
10066251c:     	b	0x10066244c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1624>
100662520:     	mov	x21, #0x0               ; =0
100662524:     	ldr	q0, [x23, #0x60]
100662528:     	str	q0, [sp, #0x80]
10066252c:     	ldr	x8, [x23, #0x70]
100662530:     	str	x8, [sp, #0x90]
100662534:     	stp	xzr, xzr, [x23, #0x68]
100662538:     	str	xzr, [x23, #0x60]
10066253c:     	mov	w1, #0x46               ; =70
100662540:     	ldr	x9, [sp, #0x60]
100662544:     	b	0x100661478 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x650>
100662548:     	ldr	q0, [x23, #0x60]
10066254c:     	str	q0, [sp, #0x80]
100662550:     	ldr	x8, [x23, #0x70]
100662554:     	str	x8, [sp, #0x90]
100662558:     	stp	xzr, xzr, [x23, #0x68]
10066255c:     	str	xzr, [x23, #0x60]
100662560:     	mov	w1, #0x47               ; =71
100662564:     	ldr	x9, [sp, #0x60]
100662568:     	b	0x100661478 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x650>
10066256c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100662570:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100662574:     	ldr	x2, [x8, #0x120]
100662578:     	add	x1, sp, #0x80
10066257c:     	mov	x0, x23
100662580:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100662584:     	mov	x21, #0x0               ; =0
100662588:     	b	0x100661c34 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xe0c>
10066258c:     	ldr	q0, [x23, #0x60]
100662590:     	str	q0, [sp, #0x80]
100662594:     	ldr	x8, [x23, #0x70]
100662598:     	str	x8, [sp, #0x90]
10066259c:     	stp	xzr, xzr, [x23, #0x68]
1006625a0:     	str	xzr, [x23, #0x60]
1006625a4:     	ldr	x9, [sp, #0x58]
1006625a8:     	ldr	x8, [x9]
1006625ac:     	subs	x8, x8, #0x1
1006625b0:     	str	x8, [x9]
1006625b4:     	b.ne	0x1006625c8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x17a0>
1006625b8:     	ldr	x0, [sp, #0x58]
1006625bc:     	ldr	x8, [x0, #0x8]
1006625c0:     	ldr	x8, [x8, #0x30]
1006625c4:     	blr	x8
1006625c8:     	ldr	x8, [x27]
1006625cc:     	subs	x8, x8, #0x1
1006625d0:     	str	x8, [x27]
1006625d4:     	b.ne	0x100662678 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1850>
1006625d8:     	ldr	x8, [x27, #0x8]
1006625dc:     	ldr	x8, [x8, #0x30]
1006625e0:     	mov	x0, x27
1006625e4:     	blr	x8
1006625e8:     	b	0x100662678 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1850>
1006625ec:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006625f0:     	ldr	x2, [x8, #0x248]
1006625f4:     	add	x1, sp, #0x80
1006625f8:     	mov	x0, x23
1006625fc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100662600:     	mov	x21, #0x0               ; =0
100662604:     	mov	x22, #0x0               ; =0
100662608:     	mov	x28, #0x0               ; =0
10066260c:     	b	0x100661b18 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0xcf0>
100662610:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100662614:     	ldr	x2, [x8, #0x120]
100662618:     	add	x1, sp, #0x80
10066261c:     	mov	x0, x23
100662620:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100662624:     	b	0x10066249c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1674>
100662628:     	ldr	x0, [sp, #0x58]
10066262c:     	ldr	x8, [x0, #0x8]
100662630:     	ldr	x8, [x8, #0x30]
100662634:     	blr	x8
100662638:     	ldr	x8, [x27]
10066263c:     	subs	x8, x8, #0x1
100662640:     	str	x8, [x27]
100662644:     	b.ne	0x10066217c <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1354>
100662648:     	ldr	x8, [x27, #0x8]
10066264c:     	ldr	x8, [x8, #0x30]
100662650:     	mov	x0, x27
100662654:     	blr	x8
100662658:     	ldr	x8, [sp, #0x50]
10066265c:     	cbnz	x8, 0x100662184 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x135c>
100662660:     	ldr	q0, [x23, #0x60]
100662664:     	str	q0, [sp, #0x80]
100662668:     	ldr	x8, [x23, #0x70]
10066266c:     	str	x8, [sp, #0x90]
100662670:     	stp	xzr, xzr, [x23, #0x68]
100662674:     	str	xzr, [x23, #0x60]
100662678:     	mov	w1, #0x48               ; =72
10066267c:     	ldr	x9, [sp, #0x60]
100662680:     	b	0x100661478 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x650>
100662684:     	ldr	q0, [x23, #0x60]
100662688:     	str	q0, [sp, #0x80]
10066268c:     	ldr	x8, [x23, #0x70]
100662690:     	str	x8, [sp, #0x90]
100662694:     	stp	xzr, xzr, [x23, #0x68]
100662698:     	str	xzr, [x23, #0x60]
10066269c:     	ldr	x9, [sp, #0x58]
1006626a0:     	ldr	x8, [x9]
1006626a4:     	subs	x8, x8, #0x1
1006626a8:     	str	x8, [x9]
1006626ac:     	b.ne	0x1006626c0 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1898>
1006626b0:     	ldr	x0, [sp, #0x58]
1006626b4:     	ldr	x8, [x0, #0x8]
1006626b8:     	ldr	x8, [x8, #0x30]
1006626bc:     	blr	x8
1006626c0:     	ldr	x8, [x27]
1006626c4:     	subs	x8, x8, #0x1
1006626c8:     	str	x8, [x27]
1006626cc:     	b.ne	0x100662734 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x190c>
1006626d0:     	ldr	x8, [x27, #0x8]
1006626d4:     	ldr	x8, [x8, #0x30]
1006626d8:     	mov	x0, x27
1006626dc:     	blr	x8
1006626e0:     	b	0x100662734 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x190c>
1006626e4:     	ldr	x0, [sp, #0x58]
1006626e8:     	ldr	x8, [x0, #0x8]
1006626ec:     	ldr	x8, [x8, #0x30]
1006626f0:     	blr	x8
1006626f4:     	ldr	x8, [x27]
1006626f8:     	subs	x8, x8, #0x1
1006626fc:     	str	x8, [x27]
100662700:     	b.ne	0x100662290 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1468>
100662704:     	ldr	x8, [x27, #0x8]
100662708:     	ldr	x8, [x8, #0x30]
10066270c:     	mov	x0, x27
100662710:     	blr	x8
100662714:     	ldr	x8, [sp, #0x50]
100662718:     	cbnz	x8, 0x100662298 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1470>
10066271c:     	ldr	q0, [x23, #0x60]
100662720:     	str	q0, [sp, #0x80]
100662724:     	ldr	x8, [x23, #0x70]
100662728:     	str	x8, [sp, #0x90]
10066272c:     	stp	xzr, xzr, [x23, #0x68]
100662730:     	str	xzr, [x23, #0x60]
100662734:     	mov	w1, #0x49               ; =73
100662738:     	ldr	x9, [sp, #0x60]
10066273c:     	b	0x100661478 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x650>
100662740:     	ldr	q0, [x23, #0x60]
100662744:     	str	q0, [sp, #0x80]
100662748:     	ldr	x8, [x23, #0x70]
10066274c:     	str	x8, [sp, #0x90]
100662750:     	stp	xzr, xzr, [x23, #0x68]
100662754:     	str	xzr, [x23, #0x60]
100662758:     	ldr	x8, [x27]
10066275c:     	subs	x8, x8, #0x1
100662760:     	str	x8, [x27]
100662764:     	b.ne	0x100662778 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1950>
100662768:     	ldr	x8, [x27, #0x8]
10066276c:     	ldr	x8, [x8, #0x30]
100662770:     	mov	x0, x27
100662774:     	blr	x8
100662778:     	mov	w1, #0x4a               ; =74
10066277c:     	ldr	x9, [sp, #0x60]
100662780:     	b	0x100661478 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x650>
100662784:     	ldr	x0, [sp, #0x78]
100662788:     	ldr	x8, [x0, #0x8]
10066278c:     	ldr	x8, [x8, #0x30]
100662790:     	blr	x8
100662794:     	ldr	x8, [x26]
100662798:     	subs	x8, x8, #0x1
10066279c:     	str	x8, [x26]
1006627a0:     	b.ne	0x100662370 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1548>
1006627a4:     	ldr	x8, [x26, #0x8]
1006627a8:     	ldr	x8, [x8, #0x30]
1006627ac:     	mov	x0, x26
1006627b0:     	blr	x8
1006627b4:     	ldr	x9, [sp, #0x60]
1006627b8:     	ldr	x8, [x9]
1006627bc:     	subs	x8, x8, #0x1
1006627c0:     	str	x8, [x9]
1006627c4:     	b.ne	0x100662384 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x155c>
1006627c8:     	mov	x0, x9
1006627cc:     	ldr	x8, [x9, #0x8]
1006627d0:     	ldr	x8, [x8, #0x30]
1006627d4:     	blr	x8
1006627d8:     	ldr	x8, [x28]
1006627dc:     	subs	x8, x8, #0x1
1006627e0:     	str	x8, [x28]
1006627e4:     	b.ne	0x100662394 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x156c>
1006627e8:     	ldr	x8, [x28, #0x8]
1006627ec:     	ldr	x8, [x8, #0x30]
1006627f0:     	mov	x0, x28
1006627f4:     	blr	x8
1006627f8:     	ldr	x8, [x22]
1006627fc:     	subs	x8, x8, #0x1
100662800:     	str	x8, [x22]
100662804:     	b.ne	0x1006623a4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x157c>
100662808:     	ldr	x8, [x22, #0x8]
10066280c:     	ldr	x8, [x8, #0x30]
100662810:     	mov	x0, x22
100662814:     	blr	x8
100662818:     	ldr	x8, [x21]
10066281c:     	subs	x8, x8, #0x1
100662820:     	str	x8, [x21]
100662824:     	b.ne	0x1006623b4 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x158c>
100662828:     	ldr	x8, [x21, #0x8]
10066282c:     	ldr	x8, [x8, #0x30]
100662830:     	mov	x0, x21
100662834:     	blr	x8
100662838:     	ldr	x9, [sp, #0x70]
10066283c:     	ldr	x8, [x9]
100662840:     	subs	x8, x8, #0x1
100662844:     	str	x8, [x9]
100662848:     	b.ne	0x1006623c8 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x15a0>
10066284c:     	ldr	x0, [sp, #0x70]
100662850:     	ldr	x8, [x0, #0x8]
100662854:     	ldr	x8, [x8, #0x30]
100662858:     	blr	x8
10066285c:     	ldr	x9, [sp, #0x68]
100662860:     	ldr	x8, [x9]
100662864:     	subs	x8, x8, #0x1
100662868:     	str	x8, [x9]
10066286c:     	b.ne	0x1006623dc <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x15b4>
100662870:     	ldr	x0, [sp, #0x68]
100662874:     	ldr	x8, [x0, #0x8]
100662878:     	ldr	x8, [x8, #0x30]
10066287c:     	blr	x8
100662880:     	ldr	x8, [x20]
100662884:     	subs	x8, x8, #0x1
100662888:     	str	x8, [x20]
10066288c:     	b.ne	0x100661780 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x958>
100662890:     	ldr	x8, [x20, #0x8]
100662894:     	ldr	x8, [x8, #0x30]
100662898:     	mov	x0, x20
10066289c:     	blr	x8
1006628a0:     	b	0x100661780 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x958>
1006628a4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006628a8:     	ldr	x2, [x8, #0x120]
1006628ac:     	add	x1, sp, #0x80
1006628b0:     	mov	x0, x23
1006628b4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006628b8:     	b	0x100662560 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1738>
1006628bc:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006628c0:     	ldr	x2, [x8, #0x270]
1006628c4:     	add	x1, sp, #0x80
1006628c8:     	mov	x0, x23
1006628cc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006628d0:     	ldr	x8, [x25]
1006628d4:     	subs	x8, x8, #0x1
1006628d8:     	str	x8, [x25]
1006628dc:     	b.ne	0x100662560 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1738>
1006628e0:     	ldr	x8, [x25, #0x8]
1006628e4:     	ldr	x8, [x8, #0x30]
1006628e8:     	mov	x0, x25
1006628ec:     	blr	x8
1006628f0:     	b	0x100662560 <_impl_backend$services$canvas_collaboration$assets$$$function__6_register_source+0x1738>

0000000100662a18 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset>:
100662a18:     	stp	x28, x27, [sp, #-0x60]!
100662a1c:     	stp	x26, x25, [sp, #0x10]
100662a20:     	stp	x24, x23, [sp, #0x20]
100662a24:     	stp	x22, x21, [sp, #0x30]
100662a28:     	stp	x20, x19, [sp, #0x40]
100662a2c:     	stp	x29, x30, [sp, #0x50]
100662a30:     	add	x29, sp, #0x50
100662a34:     	sub	sp, sp, #0x200
100662a38:     	mov	x22, x0
100662a3c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100662a40:     	ldr	x8, [x8, #0x10]
100662a44:     	ldr	x8, [x8]
100662a48:     	stur	x8, [x29, #-0x68]
100662a4c:     	ldp	x27, x25, [x2]
100662a50:     	ldr	x19, [x2, #0x10]
100662a54:     	stp	xzr, xzr, [x29, #-0xc0]
100662a58:     	stur	xzr, [x29, #-0xb0]
100662a5c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100662a60:     	ldr	x24, [x8, #0xd8]
100662a64:     	cbz	x24, 0x100662aa4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x8c>
100662a68:     	ldr	x8, [x24]
100662a6c:     	cmp	x8, #0x2
100662a70:     	b.lt	0x100662a80 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x68>
100662a74:     	sub	x8, x8, #0x1
100662a78:     	str	x8, [x24]
100662a7c:     	b	0x100662aa4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x8c>
100662a80:     	ldr	x9, [x24, #0x10]
100662a84:     	cbz	x9, 0x100662acc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xb4>
100662a88:     	subs	x8, x8, #0x1
100662a8c:     	str	x8, [x24]
100662a90:     	b.ne	0x100662aa4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x8c>
100662a94:     	ldr	x8, [x24, #0x8]
100662a98:     	ldr	x8, [x8, #0x30]
100662a9c:     	mov	x0, x24
100662aa0:     	blr	x8
100662aa4:     	adrp	x20, 0x1025fb000 <__MergedGlobals.98+0x20>
100662aa8:     	add	x20, x20, #0x30
100662aac:     	ldr	x1, [x20]
100662ab0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100662ab4:     	ldr	x2, [x8, #0x8d0]
100662ab8:     	mov	x0, x22
100662abc:     	mov	w3, #0x90               ; =144
100662ac0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100662ac4:     	mov	x24, x0
100662ac8:     	str	x0, [x20, #0xa8]
100662acc:     	ldr	x9, [x22, #0x38]
100662ad0:     	add	x10, x24, #0x58
100662ad4:     	ldr	x8, [x9, #0x8]
100662ad8:     	str	x8, [x24, #0x88]
100662adc:     	str	x10, [x9, #0x8]
100662ae0:     	cbz	x8, 0x100662b2c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x114>
100662ae4:     	ldrb	w9, [x8, #0x45]
100662ae8:     	cmp	w9, #0x1
100662aec:     	b.eq	0x100662b0c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xf4>
100662af0:     	ldr	x9, [x8, #0x38]
100662af4:     	ldr	x10, [x8, #0x20]
100662af8:     	ldrsw	x11, [x10, #0xa8]
100662afc:     	add	x10, x10, x11, lsl #1
100662b00:     	add	x10, x10, #0xb8
100662b04:     	cmp	x9, x10
100662b08:     	b.lo	0x100662b2c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x114>
100662b0c:     	ldr	x9, [x24, #0x80]
100662b10:     	cbz	x9, 0x100662b2c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x114>
100662b14:     	ldr	x8, [x8, #0x28]
100662b18:     	str	x8, [x9, #0x10]
100662b1c:     	cbz	x8, 0x100662b2c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x114>
100662b20:     	ldr	x9, [x8]
100662b24:     	add	x9, x9, #0x1
100662b28:     	str	x9, [x8]
100662b2c:     	str	wzr, [x24, #0x40]
100662b30:     	ldr	x8, [x24]
100662b34:     	add	x8, x8, #0x1
100662b38:     	str	x8, [x24]
100662b3c:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100662b40:     	add	x26, x26, #0xf78
100662b44:     	ldr	x2, [x26, #0x160]
100662b48:     	mov	x0, x22
100662b4c:     	mov	x1, x19
100662b50:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100662b54:     	stp	x27, x25, [sp, #0xb8]
100662b58:     	str	x22, [sp, #0x108]
100662b5c:     	cbz	x0, 0x100662c10 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1f8>
100662b60:     	mov	x20, x0
100662b64:     	mov	w8, #0x4f               ; =79
100662b68:     	str	w8, [x24, #0x28]
100662b6c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100662b70:     	ldr	x2, [x8, #0x2a0]
100662b74:     	mov	x0, x22
100662b78:     	mov	x1, x20
100662b7c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100662b80:     	mov	x21, x0
100662b84:     	ldr	x8, [x20]
100662b88:     	subs	x8, x8, #0x1
100662b8c:     	str	x8, [x20]
100662b90:     	b.eq	0x100662bfc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1e4>
100662b94:     	cbz	x21, 0x100662c10 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1f8>
100662b98:     	mov	x0, x22
100662b9c:     	mov	w1, #0x3                ; =3
100662ba0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100662ba4:     	mov	x20, x0
100662ba8:     	str	x21, [x0, #0x18]
100662bac:     	ldr	x2, [x26, #0x160]
100662bb0:     	mov	x0, x22
100662bb4:     	mov	x1, x19
100662bb8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100662bbc:     	cbz	x0, 0x100662dd0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3b8>
100662bc0:     	mov	x21, x0
100662bc4:     	mov	w8, #0x4f               ; =79
100662bc8:     	str	w8, [x24, #0x28]
100662bcc:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100662bd0:     	ldr	x2, [x8, #0x2a8]
100662bd4:     	mov	x0, x22
100662bd8:     	mov	x1, x21
100662bdc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100662be0:     	mov	x23, x0
100662be4:     	ldr	x8, [x21]
100662be8:     	subs	x8, x8, #0x1
100662bec:     	str	x8, [x21]
100662bf0:     	b.eq	0x100662c2c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x214>
100662bf4:     	cbnz	x23, 0x100662c40 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x228>
100662bf8:     	b	0x100662dd0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3b8>
100662bfc:     	ldr	x8, [x20, #0x8]
100662c00:     	ldr	x8, [x8, #0x30]
100662c04:     	mov	x0, x20
100662c08:     	blr	x8
100662c0c:     	cbnz	x21, 0x100662b98 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x180>
100662c10:     	ldr	q0, [x22, #0x60]
100662c14:     	stur	q0, [x29, #-0xc0]
100662c18:     	ldr	x8, [x22, #0x70]
100662c1c:     	stur	x8, [x29, #-0xb0]
100662c20:     	stp	xzr, xzr, [x22, #0x68]
100662c24:     	str	xzr, [x22, #0x60]
100662c28:     	b	0x100662e0c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3f4>
100662c2c:     	ldr	x8, [x21, #0x8]
100662c30:     	ldr	x8, [x8, #0x30]
100662c34:     	mov	x0, x21
100662c38:     	blr	x8
100662c3c:     	cbz	x23, 0x100662dd0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3b8>
100662c40:     	str	x23, [x20, #0x20]
100662c44:     	ldr	x2, [x26, #0x160]
100662c48:     	mov	x0, x22
100662c4c:     	mov	x1, x19
100662c50:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100662c54:     	cbz	x0, 0x100662dd0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3b8>
100662c58:     	mov	x21, x0
100662c5c:     	mov	w8, #0x4f               ; =79
100662c60:     	str	w8, [x24, #0x28]
100662c64:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100662c68:     	ldr	x2, [x8, #0x2b0]
100662c6c:     	mov	x0, x22
100662c70:     	mov	x1, x21
100662c74:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100662c78:     	mov	x23, x0
100662c7c:     	ldr	x8, [x21]
100662c80:     	subs	x8, x8, #0x1
100662c84:     	str	x8, [x21]
100662c88:     	b.ne	0x100662c9c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x284>
100662c8c:     	ldr	x8, [x21, #0x8]
100662c90:     	ldr	x8, [x8, #0x30]
100662c94:     	mov	x0, x21
100662c98:     	blr	x8
100662c9c:     	cbz	x23, 0x100662dd0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3b8>
100662ca0:     	str	x23, [x20, #0x28]
100662ca4:     	ldr	x8, [x20, #0x8]
100662ca8:     	ldr	x8, [x8, #0xd8]
100662cac:     	cbz	x8, 0x1006634ec <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xad4>
100662cb0:     	mov	x0, x20
100662cb4:     	blr	x8
100662cb8:     	mov	x21, x0
100662cbc:     	ldr	x8, [x20]
100662cc0:     	subs	x8, x8, #0x1
100662cc4:     	str	x8, [x20]
100662cc8:     	b.ne	0x100662cdc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2c4>
100662ccc:     	ldr	x8, [x20, #0x8]
100662cd0:     	ldr	x8, [x8, #0x30]
100662cd4:     	mov	x0, x20
100662cd8:     	blr	x8
100662cdc:     	ldr	x8, [x21, #0x8]
100662ce0:     	ldr	x8, [x8, #0xe0]
100662ce4:     	mov	x0, x21
100662ce8:     	blr	x8
100662cec:     	str	x0, [sp, #0xe0]
100662cf0:     	cbz	x0, 0x100663d70 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1358>
100662cf4:     	ldr	x8, [x21, #0x8]
100662cf8:     	ldr	x8, [x8, #0xe0]
100662cfc:     	mov	x0, x21
100662d00:     	blr	x8
100662d04:     	cbz	x0, 0x100663d88 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1370>
100662d08:     	mov	x28, x0
100662d0c:     	ldr	x8, [x21, #0x8]
100662d10:     	ldr	x8, [x8, #0xe0]
100662d14:     	mov	x0, x21
100662d18:     	blr	x8
100662d1c:     	str	x0, [sp, #0xd0]
100662d20:     	sub	x1, x29, #0xc0
100662d24:     	cbz	x0, 0x100663da0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1388>
100662d28:     	mov	x0, x22
100662d2c:     	mov	x2, x21
100662d30:     	mov	w3, #0x3                ; =3
100662d34:     	bl	0x10065b964 <_UNPACK_ITERATOR_CHECK>
100662d38:     	tbz	w0, #0x0, 0x100663410 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x9f8>
100662d3c:     	ldr	x8, [x21]
100662d40:     	subs	x8, x8, #0x1
100662d44:     	str	x8, [x21]
100662d48:     	b.eq	0x1006635ac <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xb94>
100662d4c:     	ldr	x8, [sp, #0xe0]
100662d50:     	ldr	x8, [x8]
100662d54:     	cbz	x8, 0x1006635c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xbb0>
100662d58:     	ldr	x8, [x28]
100662d5c:     	cbz	x8, 0x1006635e0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xbc8>
100662d60:     	ldr	x8, [sp, #0xd0]
100662d64:     	ldr	x8, [x8]
100662d68:     	cbz	x8, 0x1006635fc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xbe4>
100662d6c:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
100662d70:     	mov	x20, x0
100662d74:     	cbz	x0, 0x100663618 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xc00>
100662d78:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100662d7c:     	ldr	x1, [x1, #0x2c0]
100662d80:     	mov	x0, x28
100662d84:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100662d88:     	cmn	w0, #0x1
100662d8c:     	b.eq	0x100662dc0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a8>
100662d90:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100662d94:     	ldr	x8, [x8, #0x3a0]
100662d98:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100662d9c:     	ldr	x27, [x27, #0x380]
100662da0:     	cmp	w0, #0x0
100662da4:     	csel	x21, x27, x8, eq
100662da8:     	mov	x0, x21
100662dac:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100662db0:     	cmp	w0, #0x1
100662db4:     	b.eq	0x10066365c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xc44>
100662db8:     	cmn	w0, #0x1
100662dbc:     	b.ne	0x10066369c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xc84>
100662dc0:     	mov	x21, #0x0               ; =0
100662dc4:     	mov	x20, #0x0               ; =0
100662dc8:     	mov	x0, #0x0                ; =0
100662dcc:     	b	0x100663a80 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1068>
100662dd0:     	mov	x8, x22
100662dd4:     	ldr	x11, [x8, #0x60]!
100662dd8:     	ldp	x9, x10, [x22, #0x68]
100662ddc:     	stp	x11, x9, [x29, #-0xc0]
100662de0:     	stur	x10, [x29, #-0xb0]
100662de4:     	stp	xzr, xzr, [x8, #0x8]
100662de8:     	str	xzr, [x8]
100662dec:     	ldr	x8, [x20]
100662df0:     	subs	x8, x8, #0x1
100662df4:     	str	x8, [x20]
100662df8:     	b.ne	0x100662e0c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3f4>
100662dfc:     	ldr	x8, [x20, #0x8]
100662e00:     	ldr	x8, [x8, #0x30]
100662e04:     	mov	x0, x20
100662e08:     	blr	x8
100662e0c:     	ldur	q0, [x29, #-0xc0]
100662e10:     	stur	q0, [x29, #-0xe0]
100662e14:     	ldur	x8, [x29, #-0xb0]
100662e18:     	stur	x8, [x29, #-0xd0]
100662e1c:     	mov	x21, #0x0               ; =0
100662e20:     	mov	x20, #0x0               ; =0
100662e24:     	mov	x0, #0x0                ; =0
100662e28:     	mov	x2, #0x0                ; =0
100662e2c:     	mov	x16, #0x0               ; =0
100662e30:     	mov	x17, #0x0               ; =0
100662e34:     	mov	x3, #0x0                ; =0
100662e38:     	mov	x25, #0x0               ; =0
100662e3c:     	mov	x15, #0x0               ; =0
100662e40:     	mov	x14, #0x0               ; =0
100662e44:     	mov	x12, #0x0               ; =0
100662e48:     	mov	x13, #0x0               ; =0
100662e4c:     	mov	x9, #0x0                ; =0
100662e50:     	mov	x10, #0x0               ; =0
100662e54:     	mov	x11, #0x0               ; =0
100662e58:     	ldur	q0, [x29, #-0xe0]
100662e5c:     	stur	q0, [x29, #-0xc0]
100662e60:     	ldur	x8, [x29, #-0xd0]
100662e64:     	stur	x8, [x29, #-0xb0]
100662e68:     	mov	w1, #0x4f               ; =79
100662e6c:     	stp	x25, x19, [sp, #0xf8]
100662e70:     	ldur	x27, [x29, #-0xb0]
100662e74:     	stp	x16, x17, [sp, #0xe8]
100662e78:     	stp	x20, x0, [sp, #0xd8]
100662e7c:     	stp	x21, x3, [sp, #0xc8]
100662e80:     	cbz	x27, 0x100662ed4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4bc>
100662e84:     	ldr	x8, [x27, #0x18]
100662e88:     	cmp	x8, x24
100662e8c:     	b.eq	0x100662f60 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x548>
100662e90:     	mov	x26, x2
100662e94:     	mov	x0, x24
100662e98:     	mov	x23, x15
100662e9c:     	mov	x22, x14
100662ea0:     	mov	x21, x13
100662ea4:     	mov	x20, x12
100662ea8:     	mov	x19, x11
100662eac:     	mov	x25, x10
100662eb0:     	mov	x28, x9
100662eb4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100662eb8:     	str	x27, [x0, #0x10]
100662ebc:     	ldr	x8, [x27]
100662ec0:     	add	x8, x8, #0x1
100662ec4:     	str	x8, [x27]
100662ec8:     	ldur	x8, [x29, #-0xb0]
100662ecc:     	cbnz	x8, 0x100662f04 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4ec>
100662ed0:     	b	0x100662f2c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x514>
100662ed4:     	mov	x26, x2
100662ed8:     	mov	x0, x24
100662edc:     	mov	x23, x15
100662ee0:     	mov	x22, x14
100662ee4:     	mov	x21, x13
100662ee8:     	mov	x20, x12
100662eec:     	mov	x19, x11
100662ef0:     	mov	x25, x10
100662ef4:     	mov	x28, x9
100662ef8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100662efc:     	ldur	x8, [x29, #-0xb0]
100662f00:     	cbz	x8, 0x100662f2c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x514>
100662f04:     	ldr	x9, [x8]
100662f08:     	subs	x9, x9, #0x1
100662f0c:     	str	x9, [x8]
100662f10:     	b.ne	0x100662f2c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x514>
100662f14:     	ldr	x9, [x8, #0x8]
100662f18:     	ldr	x9, [x9, #0x30]
100662f1c:     	mov	x27, x0
100662f20:     	mov	x0, x8
100662f24:     	blr	x9
100662f28:     	mov	x0, x27
100662f2c:     	stur	x0, [x29, #-0xb0]
100662f30:     	mov	x9, x28
100662f34:     	mov	x10, x25
100662f38:     	mov	x11, x19
100662f3c:     	mov	x12, x20
100662f40:     	mov	x13, x21
100662f44:     	mov	x14, x22
100662f48:     	mov	x15, x23
100662f4c:     	mov	x2, x26
100662f50:     	ldp	x16, x17, [sp, #0xe8]
100662f54:     	ldp	x20, x0, [sp, #0xd8]
100662f58:     	ldr	x25, [sp, #0xf8]
100662f5c:     	ldp	x21, x3, [sp, #0xc8]
100662f60:     	stp	x20, x21, [sp, #0x80]
100662f64:     	stp	x2, x0, [sp, #0x70]
100662f68:     	mov	x23, x2
100662f6c:     	stp	x17, x16, [sp, #0x60]
100662f70:     	stp	x25, x3, [sp, #0x50]
100662f74:     	str	x15, [sp, #0xb0]
100662f78:     	stp	x14, x15, [sp, #0x40]
100662f7c:     	mov	x22, x14
100662f80:     	mov	x20, x12
100662f84:     	stp	x13, x12, [sp, #0x30]
100662f88:     	mov	x21, x13
100662f8c:     	mov	x28, x9
100662f90:     	stp	x10, x9, [sp, #0x20]
100662f94:     	mov	x25, x10
100662f98:     	mov	x19, x11
100662f9c:     	ldr	x8, [sp, #0x100]
100662fa0:     	stp	x8, x11, [sp, #0x10]
100662fa4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100662fa8:     	add	x1, x1, #0xbff
100662fac:     	ldp	x27, x26, [sp, #0xb8]
100662fb0:     	stp	x27, x26, [sp]
100662fb4:     	mov	x0, x24
100662fb8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100662fbc:     	adrp	x9, 0x1025fb000 <__MergedGlobals.98+0x20>
100662fc0:     	ldr	x0, [x9, #0xd8]
100662fc4:     	cmp	x24, x0
100662fc8:     	b.ne	0x100662ff0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5d8>
100662fcc:     	ldr	x8, [x0]
100662fd0:     	subs	x8, x8, #0x1
100662fd4:     	str	x8, [x0]
100662fd8:     	b.ne	0x100662fec <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5d4>
100662fdc:     	ldr	x8, [x0, #0x8]
100662fe0:     	ldr	x8, [x8, #0x30]
100662fe4:     	blr	x8
100662fe8:     	adrp	x9, 0x1025fb000 <__MergedGlobals.98+0x20>
100662fec:     	str	xzr, [x9, #0xd8]
100662ff0:     	ldr	x8, [sp, #0x108]
100662ff4:     	ldr	x8, [x8, #0x38]
100662ff8:     	ldr	x9, [x8, #0x8]
100662ffc:     	ldp	x24, x9, [x9, #0x28]
100663000:     	str	x9, [x8, #0x8]
100663004:     	mov	w8, #-0x1               ; =-1
100663008:     	str	w8, [x24, #0x40]
10066300c:     	ldr	x0, [x24, #0x10]
100663010:     	cbz	x0, 0x100663028 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x610>
100663014:     	str	xzr, [x24, #0x10]
100663018:     	ldr	x8, [x0]
10066301c:     	subs	x8, x8, #0x1
100663020:     	str	x8, [x0]
100663024:     	b.eq	0x1006633f0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x9d8>
100663028:     	ldr	x8, [x24]
10066302c:     	subs	x8, x8, #0x1
100663030:     	str	x8, [x24]
100663034:     	b.ne	0x100663048 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x630>
100663038:     	ldr	x8, [x24, #0x8]
10066303c:     	ldr	x8, [x8, #0x30]
100663040:     	mov	x0, x24
100663044:     	blr	x8
100663048:     	str	xzr, [x24, #0x88]
10066304c:     	ldur	q0, [x29, #-0xc0]
100663050:     	str	q0, [sp, #0x110]
100663054:     	ldur	x8, [x29, #-0xb0]
100663058:     	str	x8, [sp, #0x120]
10066305c:     	stp	xzr, xzr, [x29, #-0xc0]
100663060:     	stur	xzr, [x29, #-0xb0]
100663064:     	cbz	x19, 0x100663088 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x670>
100663068:     	ldr	x8, [x19]
10066306c:     	subs	x8, x8, #0x1
100663070:     	str	x8, [x19]
100663074:     	b.ne	0x100663088 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x670>
100663078:     	ldr	x8, [x19, #0x8]
10066307c:     	ldr	x8, [x8, #0x30]
100663080:     	mov	x0, x19
100663084:     	blr	x8
100663088:     	ldr	x19, [sp, #0x100]
10066308c:     	cbz	x25, 0x1006630b0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x698>
100663090:     	ldr	x8, [x25]
100663094:     	subs	x8, x8, #0x1
100663098:     	str	x8, [x25]
10066309c:     	b.ne	0x1006630b0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x698>
1006630a0:     	ldr	x8, [x25, #0x8]
1006630a4:     	ldr	x8, [x8, #0x30]
1006630a8:     	mov	x0, x25
1006630ac:     	blr	x8
1006630b0:     	cbz	x28, 0x1006630d4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x6bc>
1006630b4:     	ldr	x8, [x28]
1006630b8:     	subs	x8, x8, #0x1
1006630bc:     	str	x8, [x28]
1006630c0:     	b.ne	0x1006630d4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x6bc>
1006630c4:     	ldr	x8, [x28, #0x8]
1006630c8:     	ldr	x8, [x8, #0x30]
1006630cc:     	mov	x0, x28
1006630d0:     	blr	x8
1006630d4:     	cbz	x21, 0x1006630f8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x6e0>
1006630d8:     	ldr	x8, [x21]
1006630dc:     	subs	x8, x8, #0x1
1006630e0:     	str	x8, [x21]
1006630e4:     	b.ne	0x1006630f8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x6e0>
1006630e8:     	ldr	x8, [x21, #0x8]
1006630ec:     	ldr	x8, [x8, #0x30]
1006630f0:     	mov	x0, x21
1006630f4:     	blr	x8
1006630f8:     	cbz	x20, 0x10066311c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x704>
1006630fc:     	ldr	x8, [x20]
100663100:     	subs	x8, x8, #0x1
100663104:     	str	x8, [x20]
100663108:     	b.ne	0x10066311c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x704>
10066310c:     	ldr	x8, [x20, #0x8]
100663110:     	ldr	x8, [x8, #0x30]
100663114:     	mov	x0, x20
100663118:     	blr	x8
10066311c:     	cbz	x22, 0x100663140 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x728>
100663120:     	ldr	x8, [x22]
100663124:     	subs	x8, x8, #0x1
100663128:     	str	x8, [x22]
10066312c:     	b.ne	0x100663140 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x728>
100663130:     	ldr	x8, [x22, #0x8]
100663134:     	ldr	x8, [x8, #0x30]
100663138:     	mov	x0, x22
10066313c:     	blr	x8
100663140:     	ldr	x21, [sp, #0x108]
100663144:     	ldr	x0, [sp, #0xb0]
100663148:     	ldr	x20, [sp, #0xf8]
10066314c:     	cbz	x0, 0x10066316c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x754>
100663150:     	ldr	x8, [x0]
100663154:     	subs	x8, x8, #0x1
100663158:     	str	x8, [x0]
10066315c:     	b.ne	0x10066316c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x754>
100663160:     	ldr	x8, [x0, #0x8]
100663164:     	ldr	x8, [x8, #0x30]
100663168:     	blr	x8
10066316c:     	ldr	x22, [sp, #0xd0]
100663170:     	cbz	x20, 0x100663194 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x77c>
100663174:     	ldr	x8, [x20]
100663178:     	subs	x8, x8, #0x1
10066317c:     	str	x8, [x20]
100663180:     	b.ne	0x100663194 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x77c>
100663184:     	ldr	x8, [x20, #0x8]
100663188:     	ldr	x8, [x8, #0x30]
10066318c:     	mov	x0, x20
100663190:     	blr	x8
100663194:     	cbz	x22, 0x1006631b8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x7a0>
100663198:     	ldr	x8, [x22]
10066319c:     	subs	x8, x8, #0x1
1006631a0:     	str	x8, [x22]
1006631a4:     	b.ne	0x1006631b8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x7a0>
1006631a8:     	ldr	x8, [x22, #0x8]
1006631ac:     	ldr	x8, [x8, #0x30]
1006631b0:     	mov	x0, x22
1006631b4:     	blr	x8
1006631b8:     	ldr	x0, [sp, #0xf0]
1006631bc:     	ldr	x20, [sp, #0xd8]
1006631c0:     	cbz	x0, 0x1006631e0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x7c8>
1006631c4:     	ldr	x8, [x0]
1006631c8:     	subs	x8, x8, #0x1
1006631cc:     	str	x8, [x0]
1006631d0:     	b.ne	0x1006631e0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x7c8>
1006631d4:     	ldr	x8, [x0, #0x8]
1006631d8:     	ldr	x8, [x8, #0x30]
1006631dc:     	blr	x8
1006631e0:     	ldr	x0, [sp, #0xe8]
1006631e4:     	ldr	x22, [sp, #0xc8]
1006631e8:     	cbz	x0, 0x100663208 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x7f0>
1006631ec:     	ldr	x8, [x0]
1006631f0:     	subs	x8, x8, #0x1
1006631f4:     	str	x8, [x0]
1006631f8:     	b.ne	0x100663208 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x7f0>
1006631fc:     	ldr	x8, [x0, #0x8]
100663200:     	ldr	x8, [x8, #0x30]
100663204:     	blr	x8
100663208:     	cbz	x23, 0x10066322c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x814>
10066320c:     	ldr	x8, [x23]
100663210:     	subs	x8, x8, #0x1
100663214:     	str	x8, [x23]
100663218:     	b.ne	0x10066322c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x814>
10066321c:     	ldr	x8, [x23, #0x8]
100663220:     	ldr	x8, [x8, #0x30]
100663224:     	mov	x0, x23
100663228:     	blr	x8
10066322c:     	ldr	x0, [sp, #0xe0]
100663230:     	cbz	x0, 0x100663250 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x838>
100663234:     	ldr	x8, [x0]
100663238:     	subs	x8, x8, #0x1
10066323c:     	str	x8, [x0]
100663240:     	b.ne	0x100663250 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x838>
100663244:     	ldr	x8, [x0, #0x8]
100663248:     	ldr	x8, [x8, #0x30]
10066324c:     	blr	x8
100663250:     	cbz	x20, 0x100663274 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x85c>
100663254:     	ldr	x8, [x20]
100663258:     	subs	x8, x8, #0x1
10066325c:     	str	x8, [x20]
100663260:     	b.ne	0x100663274 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x85c>
100663264:     	ldr	x8, [x20, #0x8]
100663268:     	ldr	x8, [x8, #0x30]
10066326c:     	mov	x0, x20
100663270:     	blr	x8
100663274:     	cbz	x22, 0x100663298 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x880>
100663278:     	ldr	x8, [x22]
10066327c:     	subs	x8, x8, #0x1
100663280:     	str	x8, [x22]
100663284:     	b.ne	0x100663298 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x880>
100663288:     	ldr	x8, [x22, #0x8]
10066328c:     	ldr	x8, [x8, #0x30]
100663290:     	mov	x0, x22
100663294:     	blr	x8
100663298:     	ldr	q0, [sp, #0x110]
10066329c:     	stur	q0, [x29, #-0xc0]
1006632a0:     	ldr	x8, [sp, #0x120]
1006632a4:     	stur	x8, [x29, #-0xb0]
1006632a8:     	ldr	x8, [x27]
1006632ac:     	subs	x8, x8, #0x1
1006632b0:     	str	x8, [x27]
1006632b4:     	b.eq	0x10066339c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x984>
1006632b8:     	ldr	x8, [x26]
1006632bc:     	subs	x8, x8, #0x1
1006632c0:     	str	x8, [x26]
1006632c4:     	b.eq	0x1006633bc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x9a4>
1006632c8:     	ldr	x8, [x19]
1006632cc:     	subs	x8, x8, #0x1
1006632d0:     	str	x8, [x19]
1006632d4:     	b.eq	0x1006633dc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x9c4>
1006632d8:     	ldur	x8, [x29, #-0xb0]
1006632dc:     	ldp	x0, x20, [x21, #0x60]
1006632e0:     	ldr	x19, [x21, #0x70]
1006632e4:     	ldur	q0, [x29, #-0xc0]
1006632e8:     	str	q0, [x21, #0x60]
1006632ec:     	str	x8, [x21, #0x70]
1006632f0:     	cbz	x0, 0x100663310 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x8f8>
1006632f4:     	ldr	x8, [x0]
1006632f8:     	subs	x8, x8, #0x1
1006632fc:     	str	x8, [x0]
100663300:     	b.ne	0x100663310 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x8f8>
100663304:     	ldr	x8, [x0, #0x8]
100663308:     	ldr	x8, [x8, #0x30]
10066330c:     	blr	x8
100663310:     	cbz	x20, 0x100663334 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x91c>
100663314:     	ldr	x8, [x20]
100663318:     	subs	x8, x8, #0x1
10066331c:     	str	x8, [x20]
100663320:     	b.ne	0x100663334 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x91c>
100663324:     	ldr	x8, [x20, #0x8]
100663328:     	ldr	x8, [x8, #0x30]
10066332c:     	mov	x0, x20
100663330:     	blr	x8
100663334:     	mov	x0, #0x0                ; =0
100663338:     	cbz	x19, 0x100663364 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x94c>
10066333c:     	ldr	x8, [x19]
100663340:     	subs	x8, x8, #0x1
100663344:     	str	x8, [x19]
100663348:     	b.ne	0x100663364 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x94c>
10066334c:     	ldr	x8, [x19, #0x8]
100663350:     	ldr	x8, [x8, #0x30]
100663354:     	mov	x20, x0
100663358:     	mov	x0, x19
10066335c:     	blr	x8
100663360:     	mov	x0, x20
100663364:     	ldur	x8, [x29, #-0x68]
100663368:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066336c:     	ldr	x9, [x9, #0x10]
100663370:     	ldr	x9, [x9]
100663374:     	cmp	x9, x8
100663378:     	b.ne	0x1006643b8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x19a0>
10066337c:     	add	sp, sp, #0x200
100663380:     	ldp	x29, x30, [sp, #0x50]
100663384:     	ldp	x20, x19, [sp, #0x40]
100663388:     	ldp	x22, x21, [sp, #0x30]
10066338c:     	ldp	x24, x23, [sp, #0x20]
100663390:     	ldp	x26, x25, [sp, #0x10]
100663394:     	ldp	x28, x27, [sp], #0x60
100663398:     	ret
10066339c:     	ldr	x8, [x27, #0x8]
1006633a0:     	ldr	x8, [x8, #0x30]
1006633a4:     	mov	x0, x27
1006633a8:     	blr	x8
1006633ac:     	ldr	x8, [x26]
1006633b0:     	subs	x8, x8, #0x1
1006633b4:     	str	x8, [x26]
1006633b8:     	b.ne	0x1006632c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x8b0>
1006633bc:     	ldr	x8, [x26, #0x8]
1006633c0:     	ldr	x8, [x8, #0x30]
1006633c4:     	mov	x0, x26
1006633c8:     	blr	x8
1006633cc:     	ldr	x8, [x19]
1006633d0:     	subs	x8, x8, #0x1
1006633d4:     	str	x8, [x19]
1006633d8:     	b.ne	0x1006632d8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x8c0>
1006633dc:     	ldr	x8, [x19, #0x8]
1006633e0:     	ldr	x8, [x8, #0x30]
1006633e4:     	mov	x0, x19
1006633e8:     	blr	x8
1006633ec:     	b	0x1006632d8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x8c0>
1006633f0:     	ldr	x8, [x0, #0x8]
1006633f4:     	ldr	x8, [x8, #0x30]
1006633f8:     	blr	x8
1006633fc:     	ldr	x8, [x24]
100663400:     	subs	x8, x8, #0x1
100663404:     	str	x8, [x24]
100663408:     	b.ne	0x100663048 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x630>
10066340c:     	b	0x100663038 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x620>
100663410:     	ldr	x0, [sp, #0xd0]
100663414:     	ldur	q0, [x29, #-0xc0]
100663418:     	stur	q0, [x29, #-0xa0]
10066341c:     	ldur	x8, [x29, #-0xb0]
100663420:     	stur	x8, [x29, #-0x90]
100663424:     	stp	xzr, xzr, [x29, #-0xb8]
100663428:     	stur	xzr, [x29, #-0xc0]
10066342c:     	ldr	x8, [x21]
100663430:     	subs	x8, x8, #0x1
100663434:     	str	x8, [x21]
100663438:     	b.ne	0x100663454 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xa3c>
10066343c:     	ldr	x8, [x21, #0x8]
100663440:     	ldr	x8, [x8, #0x30]
100663444:     	mov	x20, x0
100663448:     	mov	x0, x21
10066344c:     	blr	x8
100663450:     	mov	x0, x20
100663454:     	ldur	q0, [x29, #-0xa0]
100663458:     	stur	q0, [x29, #-0xe0]
10066345c:     	ldur	x8, [x29, #-0x90]
100663460:     	stur	x8, [x29, #-0xd0]
100663464:     	stp	xzr, xzr, [x29, #-0xb8]
100663468:     	stur	xzr, [x29, #-0xc0]
10066346c:     	ldr	x9, [sp, #0xe0]
100663470:     	cbz	x9, 0x10066349c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xa84>
100663474:     	ldr	x8, [x9]
100663478:     	subs	x8, x8, #0x1
10066347c:     	str	x8, [x9]
100663480:     	b.ne	0x10066349c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xa84>
100663484:     	ldr	x8, [x9, #0x8]
100663488:     	ldr	x8, [x8, #0x30]
10066348c:     	mov	x20, x0
100663490:     	mov	x0, x9
100663494:     	blr	x8
100663498:     	mov	x0, x20
10066349c:     	cbz	x28, 0x1006634c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xab0>
1006634a0:     	ldr	x8, [x28]
1006634a4:     	subs	x8, x8, #0x1
1006634a8:     	str	x8, [x28]
1006634ac:     	b.ne	0x1006634c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xab0>
1006634b0:     	ldr	x8, [x28, #0x8]
1006634b4:     	ldr	x8, [x8, #0x30]
1006634b8:     	mov	x20, x0
1006634bc:     	mov	x0, x28
1006634c0:     	blr	x8
1006634c4:     	mov	x0, x20
1006634c8:     	cbz	x0, 0x100662e1c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x404>
1006634cc:     	ldr	x8, [x0]
1006634d0:     	subs	x8, x8, #0x1
1006634d4:     	str	x8, [x0]
1006634d8:     	b.ne	0x100662e1c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x404>
1006634dc:     	ldr	x8, [x0, #0x8]
1006634e0:     	ldr	x8, [x8, #0x30]
1006634e4:     	blr	x8
1006634e8:     	b	0x100662e1c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x404>
1006634ec:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006634f0:     	ldr	x23, [x23, #0x288]
1006634f4:     	ldr	x8, [x23, #0xa8]
1006634f8:     	lsr	x9, x8, #10
1006634fc:     	and	x9, x9, #0x10
100663500:     	and	x8, x8, #0x10
100663504:     	add	x21, x9, x8
100663508:     	ldr	x8, [x23, #0x20]
10066350c:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
100663510:     	add	x9, x9, #0x308
100663514:     	ldr	x9, [x9]
100663518:     	add	x1, x21, x8
10066351c:     	mov	x0, #0x0                ; =0
100663520:     	blr	x9
100663524:     	add	x21, x0, x21
100663528:     	stp	xzr, xzr, [x0]
10066352c:     	mov	x0, x21
100663530:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
100663534:     	str	x23, [x21, #0x8]
100663538:     	ldrb	w8, [x23, #0xa9]
10066353c:     	tbz	w8, #0x1, 0x10066354c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xb34>
100663540:     	ldr	x8, [x23]
100663544:     	add	x8, x8, #0x1
100663548:     	str	x8, [x23]
10066354c:     	mov	w8, #0x1                ; =1
100663550:     	str	x8, [x21]
100663554:     	str	xzr, [x21, #0x10]
100663558:     	ldr	x8, [x20]
10066355c:     	add	x8, x8, #0x1
100663560:     	str	x8, [x20]
100663564:     	str	x20, [x21, #0x18]
100663568:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10066356c:     	ldr	x9, [x9, #0x358]
100663570:     	sub	x10, x21, #0x10
100663574:     	ldr	x9, [x9, #0x270]
100663578:     	ldr	x9, [x9, #0x10]
10066357c:     	ldr	x9, [x9, #0x2e8]
100663580:     	ldr	x11, [x9, #0x8]
100663584:     	str	x10, [x11]
100663588:     	ldur	x12, [x21, #-0x8]
10066358c:     	and	x12, x12, #0x3
100663590:     	orr	x11, x12, x11
100663594:     	stp	x9, x11, [x21, #-0x10]
100663598:     	str	x10, [x9, #0x8]
10066359c:     	subs	x8, x8, #0x1
1006635a0:     	str	x8, [x20]
1006635a4:     	b.ne	0x100662cdc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2c4>
1006635a8:     	b	0x100662ccc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2b4>
1006635ac:     	ldr	x8, [x21, #0x8]
1006635b0:     	ldr	x8, [x8, #0x30]
1006635b4:     	mov	x0, x21
1006635b8:     	blr	x8
1006635bc:     	ldr	x8, [sp, #0xe0]
1006635c0:     	ldr	x8, [x8]
1006635c4:     	cbnz	x8, 0x100662d58 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x340>
1006635c8:     	ldr	x0, [sp, #0xe0]
1006635cc:     	ldr	x8, [x0, #0x8]
1006635d0:     	ldr	x8, [x8, #0x30]
1006635d4:     	blr	x8
1006635d8:     	ldr	x8, [x28]
1006635dc:     	cbnz	x8, 0x100662d60 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x348>
1006635e0:     	ldr	x8, [x28, #0x8]
1006635e4:     	ldr	x8, [x8, #0x30]
1006635e8:     	mov	x0, x28
1006635ec:     	blr	x8
1006635f0:     	ldr	x8, [sp, #0xd0]
1006635f4:     	ldr	x8, [x8]
1006635f8:     	cbnz	x8, 0x100662d6c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x354>
1006635fc:     	ldr	x0, [sp, #0xd0]
100663600:     	ldr	x8, [x0, #0x8]
100663604:     	ldr	x8, [x8, #0x30]
100663608:     	blr	x8
10066360c:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
100663610:     	mov	x20, x0
100663614:     	cbnz	x0, 0x100662d78 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x360>
100663618:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066361c:     	ldr	x2, [x8, #0x120]
100663620:     	sub	x1, x29, #0xc0
100663624:     	mov	x0, x22
100663628:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066362c:     	mov	x21, #0x0               ; =0
100663630:     	mov	x0, #0x0                ; =0
100663634:     	mov	x2, #0x0                ; =0
100663638:     	mov	x16, #0x0               ; =0
10066363c:     	mov	x17, #0x0               ; =0
100663640:     	mov	x3, #0x0                ; =0
100663644:     	mov	x25, #0x0               ; =0
100663648:     	mov	x15, #0x0               ; =0
10066364c:     	mov	x14, #0x0               ; =0
100663650:     	mov	x12, #0x0               ; =0
100663654:     	mov	x13, #0x0               ; =0
100663658:     	b	0x100663abc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x10a4>
10066365c:     	bl	0x100668c74 <_module_var_accessor_backend$services$canvas_collaboration$assets$re>
100663660:     	cbz	x0, 0x1006641ac <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1794>
100663664:     	mov	x1, x0
100663668:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066366c:     	add	x8, x8, #0x2c0
100663670:     	ldr	x9, [x8, #0x8]
100663674:     	mov	w10, #0x50              ; =80
100663678:     	str	w10, [x24, #0x28]
10066367c:     	stp	x9, x28, [x29, #-0xa0]
100663680:     	ldr	x2, [x8]
100663684:     	sub	x3, x29, #0xa0
100663688:     	mov	x0, x22
10066368c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100663690:     	mov	x21, x0
100663694:     	cbnz	x0, 0x1006636a8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xc90>
100663698:     	b	0x100663a7c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1064>
10066369c:     	ldr	x8, [x21]
1006636a0:     	add	x8, x8, #0x1
1006636a4:     	str	x8, [x21]
1006636a8:     	sub	x9, x29, #0xa0
1006636ac:     	mov	w8, #0x50               ; =80
1006636b0:     	str	w8, [x24, #0x28]
1006636b4:     	stur	x21, [x29, #-0xa0]
1006636b8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006636bc:     	add	x8, x8, #0x2d0
1006636c0:     	ldr	q0, [x8]
1006636c4:     	stur	q0, [x9, #0x8]
1006636c8:     	sub	x2, x29, #0xa0
1006636cc:     	mov	x0, x22
1006636d0:     	mov	x1, x20
1006636d4:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006636d8:     	ldr	x8, [x21]
1006636dc:     	subs	x8, x8, #0x1
1006636e0:     	str	x8, [x21]
1006636e4:     	b.ne	0x100663700 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xce8>
1006636e8:     	ldr	x8, [x21, #0x8]
1006636ec:     	ldr	x8, [x8, #0x30]
1006636f0:     	mov	x20, x0
1006636f4:     	mov	x0, x21
1006636f8:     	blr	x8
1006636fc:     	mov	x0, x20
100663700:     	cbz	x0, 0x100663a78 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1060>
100663704:     	ldr	x8, [x0]
100663708:     	subs	x8, x8, #0x1
10066370c:     	str	x8, [x0]
100663710:     	b.ne	0x100663720 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xd08>
100663714:     	ldr	x8, [x0, #0x8]
100663718:     	ldr	x8, [x8, #0x30]
10066371c:     	blr	x8
100663720:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100663724:     	mov	x1, x0
100663728:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066372c:     	ldr	x2, [x8, #0x2e0]
100663730:     	mov	x0, x22
100663734:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100663738:     	mov	x20, x0
10066373c:     	cbz	x0, 0x100663ad0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x10b8>
100663740:     	mov	w8, #0x51               ; =81
100663744:     	str	w8, [x24, #0x28]
100663748:     	stur	x25, [x29, #-0xa0]
10066374c:     	adrp	x9, 0x1025fb000 <__MergedGlobals.98+0x20>
100663750:     	add	x9, x9, #0x2e8
100663754:     	ldp	x8, x4, [x9]
100663758:     	sub	x2, x29, #0xa0
10066375c:     	add	x3, x8, #0x18
100663760:     	mov	x0, x22
100663764:     	mov	x1, x20
100663768:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
10066376c:     	ldr	x8, [x20]
100663770:     	subs	x8, x8, #0x1
100663774:     	str	x8, [x20]
100663778:     	b.ne	0x100663794 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xd7c>
10066377c:     	ldr	x8, [x20, #0x8]
100663780:     	ldr	x8, [x8, #0x30]
100663784:     	mov	x21, x0
100663788:     	mov	x0, x20
10066378c:     	blr	x8
100663790:     	mov	x0, x21
100663794:     	cbz	x0, 0x100663ad8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x10c0>
100663798:     	ldr	x8, [x0]
10066379c:     	subs	x8, x8, #0x1
1006637a0:     	str	x8, [x0]
1006637a4:     	b.ne	0x1006637b4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xd9c>
1006637a8:     	ldr	x8, [x0, #0x8]
1006637ac:     	ldr	x8, [x8, #0x30]
1006637b0:     	blr	x8
1006637b4:     	bl	0x100668d98 <_module_var_accessor_backend$services$canvas_collaboration$assets$asset_source>
1006637b8:     	cbz	x0, 0x100664218 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1800>
1006637bc:     	mov	x1, x0
1006637c0:     	mov	w8, #0x52               ; =82
1006637c4:     	str	w8, [x24, #0x28]
1006637c8:     	ldp	x9, x8, [sp, #0xb8]
1006637cc:     	stp	x9, x8, [x29, #-0xa0]
1006637d0:     	ldr	x8, [sp, #0xe0]
1006637d4:     	stp	x8, x28, [x29, #-0x90]
1006637d8:     	sub	x2, x29, #0xa0
1006637dc:     	mov	x0, x22
1006637e0:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1006637e4:     	cbz	x0, 0x100663b24 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x110c>
1006637e8:     	mov	x21, x0
1006637ec:     	mov	x0, x22
1006637f0:     	mov	w1, #0x2                ; =2
1006637f4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006637f8:     	mov	x20, x0
1006637fc:     	str	x21, [x0, #0x18]
100663800:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100663804:     	mov	x1, x0
100663808:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066380c:     	ldr	x2, [x8, #0x210]
100663810:     	mov	x0, x22
100663814:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100663818:     	cbz	x0, 0x100663b4c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1134>
10066381c:     	mov	x21, x0
100663820:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100663824:     	ldr	x1, [x8, #0x300]
100663828:     	mov	x0, x28
10066382c:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
100663830:     	cbz	x0, 0x100663b74 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x115c>
100663834:     	mov	x23, x0
100663838:     	mov	w8, #0x52               ; =82
10066383c:     	str	w8, [x24, #0x28]
100663840:     	ldr	x8, [sp, #0xc0]
100663844:     	stp	x8, x0, [x29, #-0xa0]
100663848:     	sub	x2, x29, #0xa0
10066384c:     	mov	x0, x22
100663850:     	mov	x1, x21
100663854:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100663858:     	mov	x25, x0
10066385c:     	ldr	x8, [x21]
100663860:     	subs	x8, x8, #0x1
100663864:     	str	x8, [x21]
100663868:     	b.eq	0x100663bc8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x11b0>
10066386c:     	ldr	x8, [x23]
100663870:     	subs	x8, x8, #0x1
100663874:     	str	x8, [x23]
100663878:     	ldr	x9, [sp, #0xd0]
10066387c:     	ldr	x11, [sp, #0xe0]
100663880:     	b.eq	0x100663bf0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x11d8>
100663884:     	cbz	x25, 0x100663c0c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x11f4>
100663888:     	str	x25, [x20, #0x20]
10066388c:     	mov	x0, x20
100663890:     	bl	0x100668b90 <_MAKE_ITERATOR_INFALLIBLE>
100663894:     	mov	x21, x0
100663898:     	ldr	x8, [x20]
10066389c:     	subs	x8, x8, #0x1
1006638a0:     	str	x8, [x20]
1006638a4:     	b.ne	0x1006638b8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xea0>
1006638a8:     	ldr	x8, [x20, #0x8]
1006638ac:     	ldr	x8, [x8, #0x30]
1006638b0:     	mov	x0, x20
1006638b4:     	blr	x8
1006638b8:     	sub	x1, x29, #0xc0
1006638bc:     	mov	x0, x22
1006638c0:     	mov	x2, x21
1006638c4:     	mov	w3, #0x0                ; =0
1006638c8:     	mov	w4, #0x2                ; =2
1006638cc:     	bl	0x10065b8e8 <_UNPACK_NEXT>
1006638d0:     	mov	x23, x0
1006638d4:     	cbz	x0, 0x100663cac <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1294>
1006638d8:     	sub	x1, x29, #0xc0
1006638dc:     	mov	x0, x22
1006638e0:     	mov	x2, x21
1006638e4:     	mov	w3, #0x1                ; =1
1006638e8:     	mov	w4, #0x2                ; =2
1006638ec:     	bl	0x10065b8e8 <_UNPACK_NEXT>
1006638f0:     	mov	x20, x0
1006638f4:     	cbz	x0, 0x100663cb0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1298>
1006638f8:     	sub	x1, x29, #0xc0
1006638fc:     	mov	x0, x22
100663900:     	mov	x2, x21
100663904:     	mov	w3, #0x2                ; =2
100663908:     	bl	0x10065b964 <_UNPACK_ITERATOR_CHECK>
10066390c:     	tbz	w0, #0x0, 0x100663cb0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1298>
100663910:     	str	x20, [sp, #0xc8]
100663914:     	ldr	x8, [x21]
100663918:     	subs	x8, x8, #0x1
10066391c:     	str	x8, [x21]
100663920:     	b.eq	0x100663dc0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x13a8>
100663924:     	ldr	x8, [x23]
100663928:     	cbz	x8, 0x100663dd8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x13c0>
10066392c:     	str	x23, [sp, #0xa8]
100663930:     	ldr	x0, [sp, #0xc8]
100663934:     	ldr	x8, [x0]
100663938:     	cbz	x8, 0x100663df8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x13e0>
10066393c:     	adrp	x23, 0x1025fb000 <__MergedGlobals.98+0x20>
100663940:     	add	x23, x23, #0x1b8
100663944:     	ldr	x20, [x23, #0x150]
100663948:     	ldr	x22, [sp, #0x108]
10066394c:     	mov	x0, x22
100663950:     	mov	w1, #0x2                ; =2
100663954:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100663958:     	mov	x21, x0
10066395c:     	ldr	x9, [sp, #0xe0]
100663960:     	ldr	x8, [x9]
100663964:     	add	x8, x8, #0x1
100663968:     	str	x8, [x9]
10066396c:     	str	x9, [x0, #0x18]
100663970:     	ldr	x8, [x28]
100663974:     	add	x8, x8, #0x1
100663978:     	str	x8, [x28]
10066397c:     	str	x28, [x0, #0x20]
100663980:     	mov	w8, #0x53               ; =83
100663984:     	str	w8, [x24, #0x28]
100663988:     	stp	x20, x0, [x29, #-0xa0]
10066398c:     	ldr	x2, [x23]
100663990:     	sub	x3, x29, #0xa0
100663994:     	mov	x0, x22
100663998:     	ldr	x1, [sp, #0xb8]
10066399c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1006639a0:     	mov	x20, x0
1006639a4:     	ldr	x8, [x21]
1006639a8:     	subs	x8, x8, #0x1
1006639ac:     	str	x8, [x21]
1006639b0:     	b.ne	0x1006639c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xfac>
1006639b4:     	ldr	x8, [x21, #0x8]
1006639b8:     	ldr	x8, [x8, #0x30]
1006639bc:     	mov	x0, x21
1006639c0:     	blr	x8
1006639c4:     	cbz	x20, 0x100663e08 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x13f0>
1006639c8:     	mov	w8, #0x53               ; =83
1006639cc:     	str	w8, [x24, #0x28]
1006639d0:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
1006639d4:     	ldr	x2, [x25, #0x1c8]
1006639d8:     	ldr	x0, [sp, #0x108]
1006639dc:     	mov	x1, x20
1006639e0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006639e4:     	str	x0, [sp, #0xa0]
1006639e8:     	ldr	x8, [x20]
1006639ec:     	subs	x8, x8, #0x1
1006639f0:     	str	x8, [x20]
1006639f4:     	b.ne	0x100663a08 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xff0>
1006639f8:     	ldr	x8, [x20, #0x8]
1006639fc:     	ldr	x8, [x8, #0x30]
100663a00:     	mov	x0, x20
100663a04:     	blr	x8
100663a08:     	ldr	x8, [sp, #0xa0]
100663a0c:     	cbz	x8, 0x100663e10 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x13f8>
100663a10:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100663a14:     	ldr	x1, [x8, #0x310]
100663a18:     	ldr	x0, [sp, #0xd0]
100663a1c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100663a20:     	cmp	w0, #0x1
100663a24:     	b.eq	0x100663e6c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1454>
100663a28:     	cmn	w0, #0x1
100663a2c:     	b.ne	0x100663ec4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x14ac>
100663a30:     	mov	x21, #0x0               ; =0
100663a34:     	mov	x20, #0x0               ; =0
100663a38:     	mov	x0, #0x0                ; =0
100663a3c:     	mov	x2, #0x0                ; =0
100663a40:     	mov	x16, #0x0               ; =0
100663a44:     	mov	x17, #0x0               ; =0
100663a48:     	mov	x3, #0x0                ; =0
100663a4c:     	mov	x25, #0x0               ; =0
100663a50:     	mov	x15, #0x0               ; =0
100663a54:     	ldr	x9, [sp, #0x108]
100663a58:     	ldr	q0, [x9, #0x60]
100663a5c:     	stur	q0, [x29, #-0xc0]
100663a60:     	ldr	x8, [x9, #0x70]
100663a64:     	stur	x8, [x29, #-0xb0]
100663a68:     	stp	xzr, xzr, [x9, #0x68]
100663a6c:     	str	xzr, [x9, #0x60]
100663a70:     	mov	w1, #0x54               ; =84
100663a74:     	b	0x100665100 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26e8>
100663a78:     	mov	x21, #0x0               ; =0
100663a7c:     	mov	x20, #0x0               ; =0
100663a80:     	mov	x2, #0x0                ; =0
100663a84:     	mov	x16, #0x0               ; =0
100663a88:     	mov	x17, #0x0               ; =0
100663a8c:     	mov	x3, #0x0                ; =0
100663a90:     	mov	x25, #0x0               ; =0
100663a94:     	mov	x15, #0x0               ; =0
100663a98:     	mov	x14, #0x0               ; =0
100663a9c:     	mov	x12, #0x0               ; =0
100663aa0:     	mov	x13, #0x0               ; =0
100663aa4:     	ldr	q0, [x22, #0x60]
100663aa8:     	stur	q0, [x29, #-0xc0]
100663aac:     	ldr	x8, [x22, #0x70]
100663ab0:     	stur	x8, [x29, #-0xb0]
100663ab4:     	stp	xzr, xzr, [x22, #0x68]
100663ab8:     	str	xzr, [x22, #0x60]
100663abc:     	mov	w1, #0x50               ; =80
100663ac0:     	ldr	x9, [sp, #0xd0]
100663ac4:     	mov	x10, x28
100663ac8:     	ldr	x11, [sp, #0xe0]
100663acc:     	b	0x100662e6c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x454>
100663ad0:     	mov	x21, #0x0               ; =0
100663ad4:     	b	0x100663ae0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x10c8>
100663ad8:     	mov	x21, #0x0               ; =0
100663adc:     	mov	x20, #0x0               ; =0
100663ae0:     	mov	x2, #0x0                ; =0
100663ae4:     	mov	x16, #0x0               ; =0
100663ae8:     	mov	x17, #0x0               ; =0
100663aec:     	mov	x3, #0x0                ; =0
100663af0:     	mov	x25, #0x0               ; =0
100663af4:     	mov	x15, #0x0               ; =0
100663af8:     	mov	x14, #0x0               ; =0
100663afc:     	mov	x12, #0x0               ; =0
100663b00:     	mov	x13, #0x0               ; =0
100663b04:     	ldr	q0, [x22, #0x60]
100663b08:     	stur	q0, [x29, #-0xc0]
100663b0c:     	ldr	x8, [x22, #0x70]
100663b10:     	stur	x8, [x29, #-0xb0]
100663b14:     	stp	xzr, xzr, [x22, #0x68]
100663b18:     	str	xzr, [x22, #0x60]
100663b1c:     	mov	w1, #0x51               ; =81
100663b20:     	b	0x100663ac0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x10a8>
100663b24:     	ldr	q0, [x22, #0x60]
100663b28:     	stur	q0, [x29, #-0xc0]
100663b2c:     	ldr	x8, [x22, #0x70]
100663b30:     	stur	x8, [x29, #-0xb0]
100663b34:     	stp	xzr, xzr, [x22, #0x68]
100663b38:     	str	xzr, [x22, #0x60]
100663b3c:     	ldr	x9, [sp, #0xd0]
100663b40:     	mov	x10, x28
100663b44:     	ldr	x11, [sp, #0xe0]
100663b48:     	b	0x100663c54 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x123c>
100663b4c:     	ldr	q0, [x22, #0x60]
100663b50:     	stur	q0, [x29, #-0xc0]
100663b54:     	ldr	x8, [x22, #0x70]
100663b58:     	stur	x8, [x29, #-0xb0]
100663b5c:     	stp	xzr, xzr, [x22, #0x68]
100663b60:     	str	xzr, [x22, #0x60]
100663b64:     	ldr	x9, [sp, #0xd0]
100663b68:     	mov	x10, x28
100663b6c:     	ldr	x11, [sp, #0xe0]
100663b70:     	b	0x100663c28 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1210>
100663b74:     	ldr	q0, [x22, #0x60]
100663b78:     	stur	q0, [x29, #-0xc0]
100663b7c:     	ldr	x8, [x22, #0x70]
100663b80:     	stur	x8, [x29, #-0xb0]
100663b84:     	stp	xzr, xzr, [x22, #0x68]
100663b88:     	str	xzr, [x22, #0x60]
100663b8c:     	ldr	x8, [x21]
100663b90:     	subs	x8, x8, #0x1
100663b94:     	str	x8, [x21]
100663b98:     	ldr	x9, [sp, #0xd0]
100663b9c:     	mov	x10, x28
100663ba0:     	ldr	x11, [sp, #0xe0]
100663ba4:     	b.ne	0x100663c28 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1210>
100663ba8:     	ldr	x8, [x21, #0x8]
100663bac:     	ldr	x8, [x8, #0x30]
100663bb0:     	mov	x0, x21
100663bb4:     	blr	x8
100663bb8:     	ldr	x11, [sp, #0xe0]
100663bbc:     	mov	x10, x28
100663bc0:     	ldr	x9, [sp, #0xd0]
100663bc4:     	b	0x100663c28 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1210>
100663bc8:     	ldr	x8, [x21, #0x8]
100663bcc:     	ldr	x8, [x8, #0x30]
100663bd0:     	mov	x0, x21
100663bd4:     	blr	x8
100663bd8:     	ldr	x8, [x23]
100663bdc:     	subs	x8, x8, #0x1
100663be0:     	str	x8, [x23]
100663be4:     	ldr	x9, [sp, #0xd0]
100663be8:     	ldr	x11, [sp, #0xe0]
100663bec:     	b.ne	0x100663884 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xe6c>
100663bf0:     	ldr	x8, [x23, #0x8]
100663bf4:     	ldr	x8, [x8, #0x30]
100663bf8:     	mov	x0, x23
100663bfc:     	blr	x8
100663c00:     	ldr	x11, [sp, #0xe0]
100663c04:     	ldr	x9, [sp, #0xd0]
100663c08:     	cbnz	x25, 0x100663888 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xe70>
100663c0c:     	ldr	q0, [x22, #0x60]
100663c10:     	stur	q0, [x29, #-0xc0]
100663c14:     	ldr	x8, [x22, #0x70]
100663c18:     	stur	x8, [x29, #-0xb0]
100663c1c:     	stp	xzr, xzr, [x22, #0x68]
100663c20:     	str	xzr, [x22, #0x60]
100663c24:     	mov	x10, x28
100663c28:     	ldr	x8, [x20]
100663c2c:     	subs	x8, x8, #0x1
100663c30:     	str	x8, [x20]
100663c34:     	b.ne	0x100663c54 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x123c>
100663c38:     	ldr	x8, [x20, #0x8]
100663c3c:     	ldr	x8, [x8, #0x30]
100663c40:     	mov	x0, x20
100663c44:     	blr	x8
100663c48:     	ldr	x11, [sp, #0xe0]
100663c4c:     	mov	x10, x28
100663c50:     	ldr	x9, [sp, #0xd0]
100663c54:     	ldur	q0, [x29, #-0xc0]
100663c58:     	stur	q0, [x29, #-0xe0]
100663c5c:     	ldur	x8, [x29, #-0xb0]
100663c60:     	stur	x8, [x29, #-0xd0]
100663c64:     	mov	x21, #0x0               ; =0
100663c68:     	mov	x20, #0x0               ; =0
100663c6c:     	mov	x0, #0x0                ; =0
100663c70:     	mov	x2, #0x0                ; =0
100663c74:     	mov	x16, #0x0               ; =0
100663c78:     	mov	x17, #0x0               ; =0
100663c7c:     	mov	x3, #0x0                ; =0
100663c80:     	mov	x25, #0x0               ; =0
100663c84:     	mov	x15, #0x0               ; =0
100663c88:     	mov	x14, #0x0               ; =0
100663c8c:     	mov	x12, #0x0               ; =0
100663c90:     	mov	x13, #0x0               ; =0
100663c94:     	ldur	q0, [x29, #-0xe0]
100663c98:     	stur	q0, [x29, #-0xc0]
100663c9c:     	ldur	x8, [x29, #-0xd0]
100663ca0:     	stur	x8, [x29, #-0xb0]
100663ca4:     	mov	w1, #0x52               ; =82
100663ca8:     	b	0x100662e6c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x454>
100663cac:     	mov	x20, #0x0               ; =0
100663cb0:     	ldur	q0, [x29, #-0xc0]
100663cb4:     	stur	q0, [x29, #-0xa0]
100663cb8:     	ldur	x8, [x29, #-0xb0]
100663cbc:     	stur	x8, [x29, #-0x90]
100663cc0:     	stp	xzr, xzr, [x29, #-0xb8]
100663cc4:     	stur	xzr, [x29, #-0xc0]
100663cc8:     	ldr	x8, [x21]
100663ccc:     	subs	x8, x8, #0x1
100663cd0:     	str	x8, [x21]
100663cd4:     	b.ne	0x100663ce8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x12d0>
100663cd8:     	ldr	x8, [x21, #0x8]
100663cdc:     	ldr	x8, [x8, #0x30]
100663ce0:     	mov	x0, x21
100663ce4:     	blr	x8
100663ce8:     	ldur	q0, [x29, #-0xa0]
100663cec:     	stur	q0, [x29, #-0xe0]
100663cf0:     	ldur	x8, [x29, #-0x90]
100663cf4:     	stur	x8, [x29, #-0xd0]
100663cf8:     	stp	xzr, xzr, [x29, #-0xb8]
100663cfc:     	stur	xzr, [x29, #-0xc0]
100663d00:     	ldr	x9, [sp, #0xd0]
100663d04:     	mov	x10, x28
100663d08:     	ldr	x11, [sp, #0xe0]
100663d0c:     	cbz	x23, 0x100663d3c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1324>
100663d10:     	ldr	x8, [x23]
100663d14:     	subs	x8, x8, #0x1
100663d18:     	str	x8, [x23]
100663d1c:     	b.ne	0x100663d3c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1324>
100663d20:     	ldr	x8, [x23, #0x8]
100663d24:     	ldr	x8, [x8, #0x30]
100663d28:     	mov	x0, x23
100663d2c:     	blr	x8
100663d30:     	ldr	x11, [sp, #0xe0]
100663d34:     	mov	x10, x28
100663d38:     	ldr	x9, [sp, #0xd0]
100663d3c:     	cbz	x20, 0x100663c64 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x124c>
100663d40:     	ldr	x8, [x20]
100663d44:     	subs	x8, x8, #0x1
100663d48:     	str	x8, [x20]
100663d4c:     	b.ne	0x100663c64 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x124c>
100663d50:     	ldr	x8, [x20, #0x8]
100663d54:     	ldr	x8, [x8, #0x30]
100663d58:     	mov	x0, x20
100663d5c:     	blr	x8
100663d60:     	ldr	x11, [sp, #0xe0]
100663d64:     	mov	x10, x28
100663d68:     	ldr	x9, [sp, #0xd0]
100663d6c:     	b	0x100663c64 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x124c>
100663d70:     	sub	x1, x29, #0xc0
100663d74:     	sub	x2, x29, #0xe0
100663d78:     	sub	x3, x29, #0xa0
100663d7c:     	mov	x0, x22
100663d80:     	bl	0x1024928f8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset.cold.3>
100663d84:     	b	0x100663db4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x139c>
100663d88:     	sub	x1, x29, #0xc0
100663d8c:     	sub	x2, x29, #0xe0
100663d90:     	sub	x3, x29, #0xa0
100663d94:     	mov	x0, x22
100663d98:     	bl	0x10249287c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset.cold.2>
100663d9c:     	b	0x100663db4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x139c>
100663da0:     	sub	x3, x29, #0xe0
100663da4:     	sub	x4, x29, #0xa0
100663da8:     	mov	x0, x22
100663dac:     	mov	x2, x28
100663db0:     	bl	0x1024927d0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset.cold.1>
100663db4:     	ldur	x0, [x29, #-0xe0]
100663db8:     	ldur	x28, [x29, #-0xa0]
100663dbc:     	b	0x100663414 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x9fc>
100663dc0:     	ldr	x8, [x21, #0x8]
100663dc4:     	ldr	x8, [x8, #0x30]
100663dc8:     	mov	x0, x21
100663dcc:     	blr	x8
100663dd0:     	ldr	x8, [x23]
100663dd4:     	cbnz	x8, 0x10066392c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xf14>
100663dd8:     	ldr	x8, [x23, #0x8]
100663ddc:     	ldr	x8, [x8, #0x30]
100663de0:     	mov	x0, x23
100663de4:     	blr	x8
100663de8:     	str	x23, [sp, #0xa8]
100663dec:     	ldr	x0, [sp, #0xc8]
100663df0:     	ldr	x8, [x0]
100663df4:     	cbnz	x8, 0x10066393c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xf24>
100663df8:     	ldr	x8, [x0, #0x8]
100663dfc:     	ldr	x8, [x8, #0x30]
100663e00:     	blr	x8
100663e04:     	b	0x10066393c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xf24>
100663e08:     	mov	x21, #0x0               ; =0
100663e0c:     	b	0x100663e18 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1400>
100663e10:     	mov	x21, #0x0               ; =0
100663e14:     	mov	x20, #0x0               ; =0
100663e18:     	mov	x0, #0x0                ; =0
100663e1c:     	mov	x2, #0x0                ; =0
100663e20:     	mov	x16, #0x0               ; =0
100663e24:     	mov	x17, #0x0               ; =0
100663e28:     	mov	x3, #0x0                ; =0
100663e2c:     	mov	x25, #0x0               ; =0
100663e30:     	mov	x15, #0x0               ; =0
100663e34:     	mov	x14, #0x0               ; =0
100663e38:     	ldr	x9, [sp, #0x108]
100663e3c:     	ldr	q0, [x9, #0x60]
100663e40:     	stur	q0, [x29, #-0xc0]
100663e44:     	ldr	x8, [x9, #0x70]
100663e48:     	stur	x8, [x29, #-0xb0]
100663e4c:     	stp	xzr, xzr, [x9, #0x68]
100663e50:     	str	xzr, [x9, #0x60]
100663e54:     	mov	w1, #0x53               ; =83
100663e58:     	ldp	x12, x9, [sp, #0xc8]
100663e5c:     	mov	x10, x28
100663e60:     	ldr	x11, [sp, #0xe0]
100663e64:     	ldr	x13, [sp, #0xa8]
100663e68:     	b	0x100662e6c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x454>
100663e6c:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
100663e70:     	mov	x21, x0
100663e74:     	cbz	x0, 0x100665b7c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3164>
100663e78:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100663e7c:     	ldr	x9, [x9, #0x388]
100663e80:     	ldr	x8, [sp, #0xa0]
100663e84:     	mov	x22, x9
100663e88:     	cmp	x8, x9
100663e8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100663e90:     	ldr	x8, [x8, #0x3a0]
100663e94:     	csel	x20, x27, x8, eq
100663e98:     	mov	x0, x20
100663e9c:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100663ea0:     	cmp	w0, #0x1
100663ea4:     	b.ne	0x100663f2c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1514>
100663ea8:     	ldr	x0, [sp, #0x108]
100663eac:     	ldr	x1, [sp, #0xa8]
100663eb0:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100663eb4:     	mov	x20, x0
100663eb8:     	cbnz	x0, 0x100663f38 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1520>
100663ebc:     	mov	x21, #0x0               ; =0
100663ec0:     	b	0x1006641d4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x17bc>
100663ec4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100663ec8:     	ldr	x1, [x8, #0x3a0]
100663ecc:     	ldr	x0, [sp, #0xd0]
100663ed0:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100663ed4:     	cmp	w0, #0x1
100663ed8:     	b.eq	0x1006640b8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x16a0>
100663edc:     	cmn	w0, #0x1
100663ee0:     	b.ne	0x1006640ec <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x16d4>
100663ee4:     	mov	x21, #0x0               ; =0
100663ee8:     	mov	x20, #0x0               ; =0
100663eec:     	mov	x0, #0x0                ; =0
100663ef0:     	mov	x2, #0x0                ; =0
100663ef4:     	mov	x16, #0x0               ; =0
100663ef8:     	mov	x17, #0x0               ; =0
100663efc:     	mov	x3, #0x0                ; =0
100663f00:     	mov	x25, #0x0               ; =0
100663f04:     	mov	x15, #0x0               ; =0
100663f08:     	ldr	x9, [sp, #0x108]
100663f0c:     	ldr	q0, [x9, #0x60]
100663f10:     	stur	q0, [x29, #-0xc0]
100663f14:     	ldr	x8, [x9, #0x70]
100663f18:     	stur	x8, [x29, #-0xb0]
100663f1c:     	stp	xzr, xzr, [x9, #0x68]
100663f20:     	str	xzr, [x9, #0x60]
100663f24:     	mov	w1, #0x5e               ; =94
100663f28:     	b	0x100665100 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26e8>
100663f2c:     	ldr	x8, [x20]
100663f30:     	add	x8, x8, #0x1
100663f34:     	str	x8, [x20]
100663f38:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100663f3c:     	add	x8, x8, #0x218
100663f40:     	ldr	x9, [x8]
100663f44:     	ldr	x10, [x8, #0x100]
100663f48:     	ldr	x8, [x8, #0x10]
100663f4c:     	mov	w11, #0x55              ; =85
100663f50:     	str	w11, [x24, #0x28]
100663f54:     	stp	x20, x9, [x29, #-0xa0]
100663f58:     	stp	x10, x8, [x29, #-0x90]
100663f5c:     	sub	x2, x29, #0xa0
100663f60:     	ldr	x0, [sp, #0x108]
100663f64:     	mov	x1, x21
100663f68:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100663f6c:     	mov	x21, x0
100663f70:     	ldr	x8, [x20]
100663f74:     	subs	x8, x8, #0x1
100663f78:     	str	x8, [x20]
100663f7c:     	b.ne	0x100663f90 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1578>
100663f80:     	ldr	x8, [x20, #0x8]
100663f84:     	ldr	x8, [x8, #0x30]
100663f88:     	mov	x0, x20
100663f8c:     	blr	x8
100663f90:     	cbz	x21, 0x1006641cc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x17b4>
100663f94:     	ldr	x8, [x21]
100663f98:     	subs	x8, x8, #0x1
100663f9c:     	str	x8, [x21]
100663fa0:     	b.ne	0x100663fb4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x159c>
100663fa4:     	ldr	x8, [x21, #0x8]
100663fa8:     	ldr	x8, [x8, #0x30]
100663fac:     	mov	x0, x21
100663fb0:     	blr	x8
100663fb4:     	ldr	x2, [x26, #0x160]
100663fb8:     	ldr	x0, [sp, #0x108]
100663fbc:     	mov	x1, x19
100663fc0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100663fc4:     	mov	x20, x0
100663fc8:     	cbz	x0, 0x100664210 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x17f8>
100663fcc:     	mov	w8, #0x56               ; =86
100663fd0:     	str	w8, [x24, #0x28]
100663fd4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100663fd8:     	ldr	x2, [x8, #0x320]
100663fdc:     	ldr	x0, [sp, #0x108]
100663fe0:     	mov	x1, x20
100663fe4:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100663fe8:     	str	x0, [sp, #0xb0]
100663fec:     	ldr	x8, [x20]
100663ff0:     	subs	x8, x8, #0x1
100663ff4:     	str	x8, [x20]
100663ff8:     	b.ne	0x10066400c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x15f4>
100663ffc:     	ldr	x8, [x20, #0x8]
100664000:     	ldr	x8, [x8, #0x30]
100664004:     	mov	x0, x20
100664008:     	blr	x8
10066400c:     	ldr	x8, [sp, #0xb0]
100664010:     	cbz	x8, 0x100664238 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1820>
100664014:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
100664018:     	mov	x21, x0
10066401c:     	cbz	x0, 0x10066607c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3664>
100664020:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100664024:     	ldr	x1, [x1, #0x238]
100664028:     	ldr	x0, [sp, #0xb0]
10066402c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100664030:     	cmn	w0, #0x1
100664034:     	b.eq	0x100664060 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1648>
100664038:     	cmp	w0, #0x0
10066403c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100664040:     	ldr	x8, [x8, #0x3a0]
100664044:     	csel	x23, x27, x8, eq
100664048:     	mov	x0, x23
10066404c:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100664050:     	cmp	w0, #0x1
100664054:     	b.eq	0x10066461c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1c04>
100664058:     	cmn	w0, #0x1
10066405c:     	b.ne	0x10066474c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1d34>
100664060:     	mov	x21, #0x0               ; =0
100664064:     	mov	x20, #0x0               ; =0
100664068:     	mov	x0, #0x0                ; =0
10066406c:     	mov	x2, #0x0                ; =0
100664070:     	mov	x16, #0x0               ; =0
100664074:     	mov	x17, #0x0               ; =0
100664078:     	mov	x3, #0x0                ; =0
10066407c:     	mov	x25, #0x0               ; =0
100664080:     	ldr	x9, [sp, #0x108]
100664084:     	ldr	q0, [x9, #0x60]
100664088:     	stur	q0, [x29, #-0xc0]
10066408c:     	ldr	x8, [x9, #0x70]
100664090:     	stur	x8, [x29, #-0xb0]
100664094:     	stp	xzr, xzr, [x9, #0x68]
100664098:     	str	xzr, [x9, #0x60]
10066409c:     	mov	w1, #0x57               ; =87
1006640a0:     	ldp	x12, x9, [sp, #0xc8]
1006640a4:     	mov	x10, x28
1006640a8:     	ldr	x11, [sp, #0xe0]
1006640ac:     	ldp	x14, x13, [sp, #0xa0]
1006640b0:     	ldr	x15, [sp, #0xb0]
1006640b4:     	b	0x100662e6c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x454>
1006640b8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006640bc:     	ldr	x20, [x8, #0x3a8]
1006640c0:     	ldr	x0, [sp, #0xa0]
1006640c4:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
1006640c8:     	cmp	w0, #0x1
1006640cc:     	b.eq	0x100664280 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1868>
1006640d0:     	cmn	w0, #0x1
1006640d4:     	b.eq	0x100664370 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1958>
1006640d8:     	ldr	x21, [sp, #0xa0]
1006640dc:     	ldr	x8, [x21]
1006640e0:     	add	x8, x8, #0x1
1006640e4:     	str	x8, [x21]
1006640e8:     	b	0x100664294 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x187c>
1006640ec:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
1006640f0:     	mov	x21, x0
1006640f4:     	cbz	x0, 0x100665f84 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x356c>
1006640f8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006640fc:     	ldr	x1, [x8, #0x3b8]
100664100:     	ldr	x0, [sp, #0xd0]
100664104:     	bl	0x102430d3c <_RICH_COMPARE_EQ_OBJECT_OBJECT_UNICODE>
100664108:     	mov	x20, x0
10066410c:     	cbz	x0, 0x100664230 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1818>
100664110:     	mov	w8, #0x60               ; =96
100664114:     	str	w8, [x24, #0x28]
100664118:     	stur	x20, [x29, #-0xa0]
10066411c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100664120:     	add	x8, x8, #0x3c0
100664124:     	ldr	q0, [x8]
100664128:     	sub	x8, x29, #0xa0
10066412c:     	stur	q0, [x8, #0x8]
100664130:     	sub	x2, x29, #0xa0
100664134:     	ldr	x0, [sp, #0x108]
100664138:     	mov	x1, x21
10066413c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100664140:     	mov	x21, x0
100664144:     	ldr	x8, [x20]
100664148:     	subs	x8, x8, #0x1
10066414c:     	str	x8, [x20]
100664150:     	b.ne	0x100664164 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x174c>
100664154:     	ldr	x8, [x20, #0x8]
100664158:     	ldr	x8, [x8, #0x30]
10066415c:     	mov	x0, x20
100664160:     	blr	x8
100664164:     	cbz	x21, 0x1006643bc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x19a4>
100664168:     	ldr	x8, [x21]
10066416c:     	subs	x8, x8, #0x1
100664170:     	str	x8, [x21]
100664174:     	b.ne	0x100664188 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1770>
100664178:     	ldr	x8, [x21, #0x8]
10066417c:     	ldr	x8, [x8, #0x30]
100664180:     	mov	x0, x21
100664184:     	blr	x8
100664188:     	ldr	x0, [sp, #0xa0]
10066418c:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100664190:     	cbz	w0, 0x1006644d4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1abc>
100664194:     	cmn	w0, #0x1
100664198:     	b.ne	0x100664400 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x19e8>
10066419c:     	mov	x21, #0x0               ; =0
1006641a0:     	mov	x20, #0x0               ; =0
1006641a4:     	mov	x0, #0x0                ; =0
1006641a8:     	b	0x100664b38 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2120>
1006641ac:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006641b0:     	ldr	x2, [x8, #0x2b8]
1006641b4:     	sub	x1, x29, #0xc0
1006641b8:     	mov	x0, x22
1006641bc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006641c0:     	mov	x21, #0x0               ; =0
1006641c4:     	mov	x20, #0x0               ; =0
1006641c8:     	b	0x100663630 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0xc18>
1006641cc:     	mov	x20, #0x0               ; =0
1006641d0:     	mov	x0, #0x0                ; =0
1006641d4:     	mov	x2, #0x0                ; =0
1006641d8:     	mov	x16, #0x0               ; =0
1006641dc:     	mov	x17, #0x0               ; =0
1006641e0:     	mov	x3, #0x0                ; =0
1006641e4:     	mov	x25, #0x0               ; =0
1006641e8:     	mov	x15, #0x0               ; =0
1006641ec:     	ldr	x9, [sp, #0x108]
1006641f0:     	ldr	q0, [x9, #0x60]
1006641f4:     	stur	q0, [x29, #-0xc0]
1006641f8:     	ldr	x8, [x9, #0x70]
1006641fc:     	stur	x8, [x29, #-0xb0]
100664200:     	stp	xzr, xzr, [x9, #0x68]
100664204:     	str	xzr, [x9, #0x60]
100664208:     	mov	w1, #0x55               ; =85
10066420c:     	b	0x100665100 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26e8>
100664210:     	mov	x21, #0x0               ; =0
100664214:     	b	0x100664244 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x182c>
100664218:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066421c:     	ldr	x2, [x8, #0x2f8]
100664220:     	sub	x1, x29, #0xc0
100664224:     	mov	x0, x22
100664228:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10066422c:     	b	0x100663b3c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1124>
100664230:     	mov	x21, #0x0               ; =0
100664234:     	b	0x1006643c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x19ac>
100664238:     	mov	x21, #0x0               ; =0
10066423c:     	mov	x20, #0x0               ; =0
100664240:     	mov	x0, #0x0                ; =0
100664244:     	mov	x2, #0x0                ; =0
100664248:     	mov	x16, #0x0               ; =0
10066424c:     	mov	x17, #0x0               ; =0
100664250:     	mov	x3, #0x0                ; =0
100664254:     	mov	x25, #0x0               ; =0
100664258:     	mov	x15, #0x0               ; =0
10066425c:     	ldr	x9, [sp, #0x108]
100664260:     	ldr	q0, [x9, #0x60]
100664264:     	stur	q0, [x29, #-0xc0]
100664268:     	ldr	x8, [x9, #0x70]
10066426c:     	stur	x8, [x29, #-0xb0]
100664270:     	stp	xzr, xzr, [x9, #0x68]
100664274:     	str	xzr, [x9, #0x60]
100664278:     	mov	w1, #0x56               ; =86
10066427c:     	b	0x100665100 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26e8>
100664280:     	ldr	x0, [sp, #0x108]
100664284:     	ldr	x1, [sp, #0xa8]
100664288:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
10066428c:     	mov	x21, x0
100664290:     	cbz	x0, 0x100664614 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1bfc>
100664294:     	mov	x0, x21
100664298:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
10066429c:     	mov	x23, x0
1006642a0:     	ldr	x8, [x21]
1006642a4:     	subs	x8, x8, #0x1
1006642a8:     	str	x8, [x21]
1006642ac:     	b.ne	0x1006642c0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x18a8>
1006642b0:     	ldr	x8, [x21, #0x8]
1006642b4:     	ldr	x8, [x8, #0x30]
1006642b8:     	mov	x0, x21
1006642bc:     	blr	x8
1006642c0:     	cmn	w23, #0x1
1006642c4:     	b.eq	0x100664370 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1958>
1006642c8:     	cmp	w23, #0x0
1006642cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006642d0:     	ldr	x8, [x8, #0x3a0]
1006642d4:     	csel	x21, x27, x8, eq
1006642d8:     	mov	w0, #0x2                ; =2
1006642dc:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006642e0:     	str	x0, [sp, #0xd8]
1006642e4:     	mov	x1, x20
1006642e8:     	mov	x2, x21
1006642ec:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006642f0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006642f4:     	ldr	x20, [x8, #0x398]
1006642f8:     	ldr	x0, [sp, #0xa0]
1006642fc:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100664300:     	cbz	w0, 0x100664530 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1b18>
100664304:     	cmn	w0, #0x1
100664308:     	b.eq	0x1006645a8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1b90>
10066430c:     	ldr	x0, [sp, #0x108]
100664310:     	ldr	x1, [sp, #0xa8]
100664314:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100664318:     	cbz	x0, 0x1006645a8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1b90>
10066431c:     	mov	x21, x0
100664320:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100664324:     	cmn	w0, #0x1
100664328:     	b.eq	0x100664b7c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2164>
10066432c:     	mov	x23, x0
100664330:     	ldr	x8, [x21]
100664334:     	subs	x8, x8, #0x1
100664338:     	str	x8, [x21]
10066433c:     	b.ne	0x100664350 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1938>
100664340:     	ldr	x8, [x21, #0x8]
100664344:     	ldr	x8, [x8, #0x30]
100664348:     	mov	x0, x21
10066434c:     	blr	x8
100664350:     	cbz	w23, 0x100664530 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1b18>
100664354:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100664358:     	ldr	x2, [x8, #0x1d8]
10066435c:     	ldr	x0, [sp, #0x108]
100664360:     	ldr	x1, [sp, #0xa0]
100664364:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
100664368:     	cbnz	x0, 0x1006645a0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1b88>
10066436c:     	b	0x1006645a8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1b90>
100664370:     	mov	x21, #0x0               ; =0
100664374:     	mov	x20, #0x0               ; =0
100664378:     	mov	x0, #0x0                ; =0
10066437c:     	mov	x2, #0x0                ; =0
100664380:     	mov	x16, #0x0               ; =0
100664384:     	mov	x17, #0x0               ; =0
100664388:     	mov	x3, #0x0                ; =0
10066438c:     	mov	x25, #0x0               ; =0
100664390:     	mov	x15, #0x0               ; =0
100664394:     	ldr	x9, [sp, #0x108]
100664398:     	ldr	q0, [x9, #0x60]
10066439c:     	stur	q0, [x29, #-0xc0]
1006643a0:     	ldr	x8, [x9, #0x70]
1006643a4:     	stur	x8, [x29, #-0xb0]
1006643a8:     	stp	xzr, xzr, [x9, #0x68]
1006643ac:     	str	xzr, [x9, #0x60]
1006643b0:     	mov	w1, #0x5f               ; =95
1006643b4:     	b	0x100665100 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26e8>
1006643b8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1006643bc:     	mov	x20, #0x0               ; =0
1006643c0:     	mov	x0, #0x0                ; =0
1006643c4:     	mov	x2, #0x0                ; =0
1006643c8:     	mov	x16, #0x0               ; =0
1006643cc:     	mov	x17, #0x0               ; =0
1006643d0:     	mov	x3, #0x0                ; =0
1006643d4:     	mov	x25, #0x0               ; =0
1006643d8:     	mov	x15, #0x0               ; =0
1006643dc:     	ldr	x9, [sp, #0x108]
1006643e0:     	ldr	q0, [x9, #0x60]
1006643e4:     	stur	q0, [x29, #-0xc0]
1006643e8:     	ldr	x8, [x9, #0x70]
1006643ec:     	stur	x8, [x29, #-0xb0]
1006643f0:     	stp	xzr, xzr, [x9, #0x68]
1006643f4:     	str	xzr, [x9, #0x60]
1006643f8:     	mov	w1, #0x60               ; =96
1006643fc:     	b	0x100665100 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26e8>
100664400:     	ldr	x0, [sp, #0x108]
100664404:     	ldr	x1, [sp, #0xa8]
100664408:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
10066440c:     	mov	x20, x0
100664410:     	cbz	x0, 0x100664b34 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x211c>
100664414:     	mov	x0, x20
100664418:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
10066441c:     	cmn	w0, #0x1
100664420:     	b.eq	0x100664fd4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x25bc>
100664424:     	mov	x21, x0
100664428:     	ldr	x8, [x20]
10066442c:     	subs	x8, x8, #0x1
100664430:     	str	x8, [x20]
100664434:     	b.ne	0x100664448 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1a30>
100664438:     	ldr	x8, [x20, #0x8]
10066443c:     	ldr	x8, [x8, #0x30]
100664440:     	mov	x0, x20
100664444:     	blr	x8
100664448:     	cbz	w21, 0x1006644d4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1abc>
10066444c:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100664450:     	mov	x1, x0
100664454:     	mov	w8, #0x61               ; =97
100664458:     	str	w8, [x24, #0x28]
10066445c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100664460:     	ldr	x2, [x8, #0x3b0]
100664464:     	ldr	x0, [sp, #0x108]
100664468:     	ldr	x3, [sp, #0xa8]
10066446c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100664470:     	mov	x20, x0
100664474:     	cbz	x0, 0x100664b34 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x211c>
100664478:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066447c:     	ldr	x2, [x8, #0x1d8]
100664480:     	ldr	x0, [sp, #0x108]
100664484:     	ldr	x1, [sp, #0xa0]
100664488:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
10066448c:     	cbz	x0, 0x100664fd4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x25bc>
100664490:     	mov	x21, x0
100664494:     	mov	x0, x20
100664498:     	mov	x1, x21
10066449c:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
1006644a0:     	mov	x23, x0
1006644a4:     	ldr	x8, [x20]
1006644a8:     	subs	x8, x8, #0x1
1006644ac:     	str	x8, [x20]
1006644b0:     	b.eq	0x10066557c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2b64>
1006644b4:     	ldr	x8, [x21]
1006644b8:     	subs	x8, x8, #0x1
1006644bc:     	str	x8, [x21]
1006644c0:     	b.eq	0x10066559c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2b84>
1006644c4:     	cmp	w23, #0x1
1006644c8:     	b.eq	0x1006655b4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2b9c>
1006644cc:     	cmn	w23, #0x1
1006644d0:     	b.eq	0x10066419c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1784>
1006644d4:     	ldr	x0, [sp, #0xa0]
1006644d8:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
1006644dc:     	cbz	w0, 0x100664c68 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2250>
1006644e0:     	cmn	w0, #0x1
1006644e4:     	b.ne	0x100664bbc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x21a4>
1006644e8:     	mov	x21, #0x0               ; =0
1006644ec:     	mov	x20, #0x0               ; =0
1006644f0:     	mov	x0, #0x0                ; =0
1006644f4:     	mov	x2, #0x0                ; =0
1006644f8:     	mov	x16, #0x0               ; =0
1006644fc:     	mov	x17, #0x0               ; =0
100664500:     	mov	x3, #0x0                ; =0
100664504:     	mov	x25, #0x0               ; =0
100664508:     	mov	x15, #0x0               ; =0
10066450c:     	ldr	x9, [sp, #0x108]
100664510:     	ldr	q0, [x9, #0x60]
100664514:     	stur	q0, [x29, #-0xc0]
100664518:     	ldr	x8, [x9, #0x70]
10066451c:     	stur	x8, [x29, #-0xb0]
100664520:     	stp	xzr, xzr, [x9, #0x68]
100664524:     	str	xzr, [x9, #0x60]
100664528:     	mov	w1, #0x63               ; =99
10066452c:     	b	0x100665100 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26e8>
100664530:     	ldr	x0, [sp, #0x108]
100664534:     	ldr	x1, [sp, #0xc8]
100664538:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
10066453c:     	cbz	x0, 0x1006645a8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1b90>
100664540:     	mov	x21, x0
100664544:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100664548:     	cmn	w0, #0x1
10066454c:     	b.eq	0x100664b7c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2164>
100664550:     	mov	x23, x0
100664554:     	ldr	x8, [x21]
100664558:     	subs	x8, x8, #0x1
10066455c:     	str	x8, [x21]
100664560:     	b.ne	0x100664574 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1b5c>
100664564:     	ldr	x8, [x21, #0x8]
100664568:     	ldr	x8, [x8, #0x30]
10066456c:     	mov	x0, x21
100664570:     	blr	x8
100664574:     	cbz	w23, 0x1006651b0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2798>
100664578:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
10066457c:     	mov	x1, x0
100664580:     	mov	w8, #0x5f               ; =95
100664584:     	str	w8, [x24, #0x28]
100664588:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066458c:     	ldr	x2, [x8, #0x3b0]
100664590:     	ldr	x0, [sp, #0x108]
100664594:     	ldr	x3, [sp, #0xc8]
100664598:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10066459c:     	cbz	x0, 0x1006645a8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1b90>
1006645a0:     	mov	x21, x0
1006645a4:     	b	0x1006651c0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x27a8>
1006645a8:     	ldr	x9, [sp, #0x108]
1006645ac:     	ldr	q0, [x9, #0x60]
1006645b0:     	stur	q0, [x29, #-0xc0]
1006645b4:     	ldr	x8, [x9, #0x70]
1006645b8:     	stur	x8, [x29, #-0xb0]
1006645bc:     	stp	xzr, xzr, [x9, #0x68]
1006645c0:     	str	xzr, [x9, #0x60]
1006645c4:     	ldr	x8, [sp, #0xd8]
1006645c8:     	ldr	x9, [x8]
1006645cc:     	subs	x9, x9, #0x1
1006645d0:     	str	x9, [x8]
1006645d4:     	b.ne	0x1006645e8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1bd0>
1006645d8:     	ldr	x0, [sp, #0xd8]
1006645dc:     	ldr	x8, [x0, #0x8]
1006645e0:     	ldr	x8, [x8, #0x30]
1006645e4:     	blr	x8
1006645e8:     	mov	x21, #0x0               ; =0
1006645ec:     	mov	x20, #0x0               ; =0
1006645f0:     	mov	x0, #0x0                ; =0
1006645f4:     	mov	x2, #0x0                ; =0
1006645f8:     	mov	x16, #0x0               ; =0
1006645fc:     	mov	x17, #0x0               ; =0
100664600:     	mov	x3, #0x0                ; =0
100664604:     	mov	x25, #0x0               ; =0
100664608:     	mov	x15, #0x0               ; =0
10066460c:     	mov	w1, #0x5f               ; =95
100664610:     	b	0x100665100 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26e8>
100664614:     	mov	x20, #0x0               ; =0
100664618:     	b	0x10066437c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1964>
10066461c:     	ldr	x1, [sp, #0xb0]
100664620:     	ldr	x8, [x1]
100664624:     	add	x8, x8, #0x1
100664628:     	str	x8, [x1]
10066462c:     	ldr	x0, [x26, #0x10]
100664630:     	bl	0x10243412c <_RICH_COMPARE_LE_OBJECT_LONG_OBJECT>
100664634:     	mov	x20, x0
100664638:     	cbz	x0, 0x1006646a0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1c88>
10066463c:     	mov	x0, x20
100664640:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100664644:     	cbz	w0, 0x100665114 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26fc>
100664648:     	cmn	w0, #0x1
10066464c:     	b.eq	0x1006646a0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1c88>
100664650:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100664654:     	ldr	x2, [x8, #0x1d8]
100664658:     	ldr	x0, [sp, #0x108]
10066465c:     	ldr	x1, [sp, #0xa0]
100664660:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
100664664:     	cbz	x0, 0x1006646a0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1c88>
100664668:     	mov	x25, x0
10066466c:     	ldr	x0, [sp, #0xb0]
100664670:     	mov	x1, x25
100664674:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
100664678:     	mov	x23, x0
10066467c:     	ldr	x8, [x25]
100664680:     	subs	x8, x8, #0x1
100664684:     	str	x8, [x25]
100664688:     	b.ne	0x10066469c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1c84>
10066468c:     	ldr	x8, [x25, #0x8]
100664690:     	ldr	x8, [x8, #0x30]
100664694:     	mov	x0, x25
100664698:     	blr	x8
10066469c:     	cbnz	x23, 0x100665124 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x270c>
1006646a0:     	ldr	x8, [sp, #0x108]
1006646a4:     	ldr	x11, [x8, #0x60]!
1006646a8:     	ldr	x10, [sp, #0x108]
1006646ac:     	ldp	x9, x10, [x10, #0x68]
1006646b0:     	stp	xzr, xzr, [x8, #0x8]
1006646b4:     	str	xzr, [x8]
1006646b8:     	stur	x10, [x29, #-0x90]
1006646bc:     	stp	x11, x9, [x29, #-0xc0]
1006646c0:     	ldur	q0, [x29, #-0xc0]
1006646c4:     	stur	q0, [x29, #-0xa0]
1006646c8:     	stp	xzr, xzr, [x29, #-0xb8]
1006646cc:     	stur	xzr, [x29, #-0xc0]
1006646d0:     	ldr	x9, [sp, #0xb0]
1006646d4:     	ldr	x8, [x9]
1006646d8:     	subs	x8, x8, #0x1
1006646dc:     	str	x8, [x9]
1006646e0:     	b.ne	0x1006646f4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1cdc>
1006646e4:     	ldr	x0, [sp, #0xb0]
1006646e8:     	ldr	x8, [x0, #0x8]
1006646ec:     	ldr	x8, [x8, #0x30]
1006646f0:     	blr	x8
1006646f4:     	cbz	x20, 0x100664718 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1d00>
1006646f8:     	ldr	x8, [x20]
1006646fc:     	subs	x8, x8, #0x1
100664700:     	str	x8, [x20]
100664704:     	b.ne	0x100664718 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1d00>
100664708:     	ldr	x8, [x20, #0x8]
10066470c:     	ldr	x8, [x8, #0x30]
100664710:     	mov	x0, x20
100664714:     	blr	x8
100664718:     	mov	x21, #0x0               ; =0
10066471c:     	mov	x20, #0x0               ; =0
100664720:     	mov	x0, #0x0                ; =0
100664724:     	mov	x2, #0x0                ; =0
100664728:     	mov	x16, #0x0               ; =0
10066472c:     	mov	x17, #0x0               ; =0
100664730:     	mov	x3, #0x0                ; =0
100664734:     	mov	x25, #0x0               ; =0
100664738:     	ldur	q0, [x29, #-0xa0]
10066473c:     	stur	q0, [x29, #-0xc0]
100664740:     	ldur	x8, [x29, #-0x90]
100664744:     	stur	x8, [x29, #-0xb0]
100664748:     	b	0x10066409c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1684>
10066474c:     	ldr	x8, [x23]
100664750:     	add	x8, x8, #0x1
100664754:     	str	x8, [x23]
100664758:     	mov	w8, #0x57               ; =87
10066475c:     	str	w8, [x24, #0x28]
100664760:     	stur	x23, [x29, #-0xa0]
100664764:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100664768:     	add	x8, x8, #0x328
10066476c:     	ldr	q0, [x8]
100664770:     	sub	x8, x29, #0xa0
100664774:     	stur	q0, [x8, #0x8]
100664778:     	sub	x2, x29, #0xa0
10066477c:     	ldr	x0, [sp, #0x108]
100664780:     	mov	x1, x21
100664784:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100664788:     	mov	x20, x0
10066478c:     	ldr	x8, [x23]
100664790:     	subs	x8, x8, #0x1
100664794:     	str	x8, [x23]
100664798:     	b.ne	0x1006647ac <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1d94>
10066479c:     	ldr	x8, [x23, #0x8]
1006647a0:     	ldr	x8, [x8, #0x30]
1006647a4:     	mov	x0, x23
1006647a8:     	blr	x8
1006647ac:     	cbz	x20, 0x100664b74 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x215c>
1006647b0:     	ldr	x8, [x20]
1006647b4:     	subs	x8, x8, #0x1
1006647b8:     	str	x8, [x20]
1006647bc:     	b.ne	0x1006647d0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1db8>
1006647c0:     	ldr	x8, [x20, #0x8]
1006647c4:     	ldr	x8, [x8, #0x30]
1006647c8:     	mov	x0, x20
1006647cc:     	blr	x8
1006647d0:     	ldr	x2, [x26, #0x198]
1006647d4:     	str	xzr, [sp]
1006647d8:     	ldr	x0, [sp, #0x108]
1006647dc:     	ldr	x1, [sp, #0xa8]
1006647e0:     	mov	x3, #0x0                ; =0
1006647e4:     	mov	x4, #0x0                ; =0
1006647e8:     	mov	x5, #0x0                ; =0
1006647ec:     	mov	x6, #0x0                ; =0
1006647f0:     	mov	x7, #0x0                ; =0
1006647f4:     	bl	0x10240c868 <_BUILTIN_OPEN>
1006647f8:     	cbz	x0, 0x10066503c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2624>
1006647fc:     	mov	x21, x0
100664800:     	ldr	x2, [x26, #0xb0]
100664804:     	ldr	x0, [sp, #0x108]
100664808:     	mov	x1, x21
10066480c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100664810:     	cbz	x0, 0x100664f9c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2584>
100664814:     	mov	x20, x0
100664818:     	mov	w8, #0x58               ; =88
10066481c:     	str	w8, [x24, #0x28]
100664820:     	ldr	x0, [sp, #0x108]
100664824:     	mov	x1, x20
100664828:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10066482c:     	str	x0, [sp, #0xf8]
100664830:     	ldr	x8, [x20]
100664834:     	subs	x8, x8, #0x1
100664838:     	str	x8, [x20]
10066483c:     	b.ne	0x100664850 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1e38>
100664840:     	ldr	x8, [x20, #0x8]
100664844:     	ldr	x8, [x8, #0x30]
100664848:     	mov	x0, x20
10066484c:     	blr	x8
100664850:     	ldr	x8, [sp, #0xf8]
100664854:     	cbz	x8, 0x100664f9c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2584>
100664858:     	ldr	x2, [x26, #0xb8]
10066485c:     	ldr	x0, [sp, #0x108]
100664860:     	mov	x1, x21
100664864:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100664868:     	mov	x25, x0
10066486c:     	cbz	x0, 0x100664fa4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x258c>
100664870:     	ldr	x1, [sp, #0xf8]
100664874:     	ldr	x8, [x1]
100664878:     	add	x8, x8, #0x1
10066487c:     	str	x8, [x1]
100664880:     	mov	w8, #0x59               ; =89
100664884:     	str	w8, [x24, #0x28]
100664888:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066488c:     	ldr	x2, [x8, #0x338]
100664890:     	ldr	x0, [sp, #0x108]
100664894:     	ldr	x3, [sp, #0xb0]
100664898:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10066489c:     	cbz	x0, 0x100665554 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2b3c>
1006648a0:     	ldr	x8, [x0]
1006648a4:     	subs	x8, x8, #0x1
1006648a8:     	str	x8, [x0]
1006648ac:     	b.ne	0x1006648bc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1ea4>
1006648b0:     	ldr	x8, [x0, #0x8]
1006648b4:     	ldr	x8, [x8, #0x30]
1006648b8:     	blr	x8
1006648bc:     	ldr	x2, [x26, #0x160]
1006648c0:     	ldr	x0, [sp, #0x108]
1006648c4:     	mov	x1, x19
1006648c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006648cc:     	cbz	x0, 0x100665628 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2c10>
1006648d0:     	mov	x20, x0
1006648d4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006648d8:     	ldr	x23, [x8, #0x340]
1006648dc:     	bl	0x10065f054 <_module_var_accessor_backend$services$canvas_collaboration$assets$CHUNK_BYTES>
1006648e0:     	cbz	x0, 0x100666d10 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x42f8>
1006648e4:     	mov	w8, #0x5a               ; =90
1006648e8:     	str	w8, [x24, #0x28]
1006648ec:     	stp	x23, x0, [x29, #-0xa0]
1006648f0:     	sub	x2, x29, #0xa0
1006648f4:     	ldr	x0, [sp, #0x108]
1006648f8:     	mov	x1, x20
1006648fc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100664900:     	mov	x23, x0
100664904:     	ldr	x8, [x20]
100664908:     	subs	x8, x8, #0x1
10066490c:     	str	x8, [x20]
100664910:     	b.ne	0x100664924 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1f0c>
100664914:     	ldr	x8, [x20, #0x8]
100664918:     	ldr	x8, [x8, #0x30]
10066491c:     	mov	x0, x20
100664920:     	blr	x8
100664924:     	cbz	x23, 0x10066562c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2c14>
100664928:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
10066492c:     	cbz	x0, 0x100666d50 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4338>
100664930:     	mov	x20, x0
100664934:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100664938:     	ldr	x1, [x1, #0x238]
10066493c:     	mov	x0, x23
100664940:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100664944:     	cmn	w0, #0x1
100664948:     	b.eq	0x100665730 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2d18>
10066494c:     	cmp	w0, #0x0
100664950:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100664954:     	ldr	x8, [x8, #0x3a0]
100664958:     	csel	x27, x27, x8, eq
10066495c:     	mov	x0, x27
100664960:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100664964:     	cmp	w0, #0x1
100664968:     	b.eq	0x100665bb4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x319c>
10066496c:     	cmn	w0, #0x1
100664970:     	b.eq	0x100665730 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2d18>
100664974:     	ldr	x8, [x27]
100664978:     	add	x8, x8, #0x1
10066497c:     	str	x8, [x27]
100664980:     	mov	w8, #0x5b               ; =91
100664984:     	str	w8, [x24, #0x28]
100664988:     	stur	x27, [x29, #-0xa0]
10066498c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100664990:     	add	x8, x8, #0x348
100664994:     	ldr	q0, [x8]
100664998:     	sub	x8, x29, #0xa0
10066499c:     	stur	q0, [x8, #0x8]
1006649a0:     	sub	x2, x29, #0xa0
1006649a4:     	ldr	x0, [sp, #0x108]
1006649a8:     	mov	x1, x20
1006649ac:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006649b0:     	mov	x20, x0
1006649b4:     	ldr	x8, [x27]
1006649b8:     	subs	x8, x8, #0x1
1006649bc:     	str	x8, [x27]
1006649c0:     	b.ne	0x1006649d4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1fbc>
1006649c4:     	ldr	x8, [x27, #0x8]
1006649c8:     	ldr	x8, [x8, #0x30]
1006649cc:     	mov	x0, x27
1006649d0:     	blr	x8
1006649d4:     	cbz	x20, 0x100665730 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2d18>
1006649d8:     	ldr	x8, [x20]
1006649dc:     	subs	x8, x8, #0x1
1006649e0:     	str	x8, [x20]
1006649e4:     	b.ne	0x1006649f8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1fe0>
1006649e8:     	ldr	x8, [x20, #0x8]
1006649ec:     	ldr	x8, [x8, #0x30]
1006649f0:     	mov	x0, x20
1006649f4:     	blr	x8
1006649f8:     	ldr	x2, [x26, #0x190]
1006649fc:     	ldr	x0, [sp, #0x108]
100664a00:     	ldr	x1, [sp, #0xf8]
100664a04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100664a08:     	cbz	x0, 0x1006663fc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x39e4>
100664a0c:     	mov	x20, x0
100664a10:     	adrp	x27, 0x1025fb000 <__MergedGlobals.98+0x20>
100664a14:     	add	x27, x27, #0x1d8
100664a18:     	ldr	x0, [x27, #0x180]
100664a1c:     	bl	0x100668ebc <_LOOKUP_BUILTIN>
100664a20:     	str	x0, [sp, #0xf0]
100664a24:     	ldr	x2, [x27]
100664a28:     	ldr	x0, [sp, #0x108]
100664a2c:     	ldr	x1, [sp, #0xa0]
100664a30:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
100664a34:     	cbz	x0, 0x10066603c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3624>
100664a38:     	mov	x26, x0
100664a3c:     	ldr	x1, [sp, #0xb0]
100664a40:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
100664a44:     	mov	x27, x0
100664a48:     	ldr	x8, [x26]
100664a4c:     	subs	x8, x8, #0x1
100664a50:     	str	x8, [x26]
100664a54:     	b.ne	0x100664a68 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2050>
100664a58:     	ldr	x8, [x26, #0x8]
100664a5c:     	ldr	x8, [x8, #0x30]
100664a60:     	mov	x0, x26
100664a64:     	blr	x8
100664a68:     	cbz	x27, 0x10066603c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3624>
100664a6c:     	mov	w8, #0x5c               ; =92
100664a70:     	str	w8, [x24, #0x28]
100664a74:     	stp	x23, x27, [x29, #-0xa0]
100664a78:     	sub	x2, x29, #0xa0
100664a7c:     	ldr	x0, [sp, #0x108]
100664a80:     	ldr	x1, [sp, #0xf0]
100664a84:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100664a88:     	mov	x26, x0
100664a8c:     	ldr	x8, [x27]
100664a90:     	subs	x8, x8, #0x1
100664a94:     	str	x8, [x27]
100664a98:     	b.ne	0x100664aac <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2094>
100664a9c:     	ldr	x8, [x27, #0x8]
100664aa0:     	ldr	x8, [x8, #0x30]
100664aa4:     	mov	x0, x27
100664aa8:     	blr	x8
100664aac:     	cbz	x26, 0x10066603c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3624>
100664ab0:     	mov	w8, #0x5c               ; =92
100664ab4:     	str	w8, [x24, #0x28]
100664ab8:     	ldr	x0, [sp, #0x108]
100664abc:     	mov	x1, x20
100664ac0:     	mov	x2, x26
100664ac4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100664ac8:     	str	x0, [sp, #0xf0]
100664acc:     	ldr	x8, [x20]
100664ad0:     	subs	x8, x8, #0x1
100664ad4:     	str	x8, [x20]
100664ad8:     	b.eq	0x1006663c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x39ac>
100664adc:     	ldr	x8, [x26]
100664ae0:     	subs	x8, x8, #0x1
100664ae4:     	str	x8, [x26]
100664ae8:     	b.eq	0x1006663e4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x39cc>
100664aec:     	ldr	x8, [sp, #0xf0]
100664af0:     	cbz	x8, 0x1006663fc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x39e4>
100664af4:     	mov	w8, #0x58               ; =88
100664af8:     	str	w8, [x24, #0x28]
100664afc:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100664b00:     	ldr	x2, [x8, #0x198]
100664b04:     	ldr	x0, [sp, #0x108]
100664b08:     	mov	x1, x25
100664b0c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100664b10:     	cbnz	x0, 0x100665a68 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3050>
100664b14:     	ldr	x9, [sp, #0x108]
100664b18:     	ldr	q0, [x9, #0x60]
100664b1c:     	stur	q0, [x29, #-0xc0]
100664b20:     	ldr	x8, [x9, #0x70]
100664b24:     	stur	x8, [x29, #-0xb0]
100664b28:     	stp	xzr, xzr, [x9, #0x68]
100664b2c:     	str	xzr, [x9, #0x60]
100664b30:     	b	0x100665b08 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x30f0>
100664b34:     	mov	x21, #0x0               ; =0
100664b38:     	mov	x2, #0x0                ; =0
100664b3c:     	mov	x16, #0x0               ; =0
100664b40:     	mov	x17, #0x0               ; =0
100664b44:     	mov	x3, #0x0                ; =0
100664b48:     	mov	x25, #0x0               ; =0
100664b4c:     	mov	x15, #0x0               ; =0
100664b50:     	ldr	x9, [sp, #0x108]
100664b54:     	ldr	q0, [x9, #0x60]
100664b58:     	stur	q0, [x29, #-0xc0]
100664b5c:     	ldr	x8, [x9, #0x70]
100664b60:     	stur	x8, [x29, #-0xb0]
100664b64:     	stp	xzr, xzr, [x9, #0x68]
100664b68:     	str	xzr, [x9, #0x60]
100664b6c:     	mov	w1, #0x61               ; =97
100664b70:     	b	0x100665100 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26e8>
100664b74:     	mov	x21, #0x0               ; =0
100664b78:     	b	0x100664068 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1650>
100664b7c:     	ldr	x9, [sp, #0x108]
100664b80:     	ldr	q0, [x9, #0x60]
100664b84:     	stur	q0, [x29, #-0xc0]
100664b88:     	ldr	x8, [x9, #0x70]
100664b8c:     	stur	x8, [x29, #-0xb0]
100664b90:     	stp	xzr, xzr, [x9, #0x68]
100664b94:     	str	xzr, [x9, #0x60]
100664b98:     	ldr	x8, [x21]
100664b9c:     	subs	x8, x8, #0x1
100664ba0:     	str	x8, [x21]
100664ba4:     	b.ne	0x1006645c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1bac>
100664ba8:     	ldr	x8, [x21, #0x8]
100664bac:     	ldr	x8, [x8, #0x30]
100664bb0:     	mov	x0, x21
100664bb4:     	blr	x8
100664bb8:     	b	0x1006645c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1bac>
100664bbc:     	adrp	x23, 0x1025fb000 <__MergedGlobals.98+0x20>
100664bc0:     	add	x23, x23, #0x1b8
100664bc4:     	ldr	x21, [x23, #0x218]
100664bc8:     	ldr	x22, [sp, #0x108]
100664bcc:     	mov	x0, x22
100664bd0:     	mov	w1, #0x2                ; =2
100664bd4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100664bd8:     	mov	x20, x0
100664bdc:     	ldr	x9, [sp, #0xe0]
100664be0:     	ldr	x8, [x9]
100664be4:     	add	x8, x8, #0x1
100664be8:     	str	x8, [x9]
100664bec:     	str	x9, [x0, #0x18]
100664bf0:     	ldr	x8, [x28]
100664bf4:     	add	x8, x8, #0x1
100664bf8:     	str	x8, [x28]
100664bfc:     	str	x28, [x0, #0x20]
100664c00:     	mov	w8, #0x64               ; =100
100664c04:     	str	w8, [x24, #0x28]
100664c08:     	stp	x21, x0, [x29, #-0xa0]
100664c0c:     	ldr	x2, [x23]
100664c10:     	sub	x3, x29, #0xa0
100664c14:     	mov	x0, x22
100664c18:     	ldr	x1, [sp, #0xb8]
100664c1c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100664c20:     	mov	x21, x0
100664c24:     	ldr	x8, [x20]
100664c28:     	subs	x8, x8, #0x1
100664c2c:     	str	x8, [x20]
100664c30:     	b.ne	0x100664c44 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x222c>
100664c34:     	ldr	x8, [x20, #0x8]
100664c38:     	ldr	x8, [x8, #0x30]
100664c3c:     	mov	x0, x20
100664c40:     	blr	x8
100664c44:     	cbz	x21, 0x10066516c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2754>
100664c48:     	ldr	x8, [x21]
100664c4c:     	subs	x8, x8, #0x1
100664c50:     	str	x8, [x21]
100664c54:     	b.ne	0x100664c68 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2250>
100664c58:     	ldr	x8, [x21, #0x8]
100664c5c:     	ldr	x8, [x8, #0x30]
100664c60:     	mov	x0, x21
100664c64:     	blr	x8
100664c68:     	ldr	x2, [x26, #0x160]
100664c6c:     	ldr	x0, [sp, #0x108]
100664c70:     	mov	x1, x19
100664c74:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100664c78:     	cbz	x0, 0x100664f7c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2564>
100664c7c:     	mov	x20, x0
100664c80:     	mov	w8, #0x65               ; =101
100664c84:     	str	w8, [x24, #0x28]
100664c88:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100664c8c:     	ldr	x2, [x8, #0x3d8]
100664c90:     	ldr	x0, [sp, #0x108]
100664c94:     	mov	x1, x20
100664c98:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100664c9c:     	mov	x21, x0
100664ca0:     	ldr	x8, [x20]
100664ca4:     	subs	x8, x8, #0x1
100664ca8:     	str	x8, [x20]
100664cac:     	b.ne	0x100664cc0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x22a8>
100664cb0:     	ldr	x8, [x20, #0x8]
100664cb4:     	ldr	x8, [x8, #0x30]
100664cb8:     	mov	x0, x20
100664cbc:     	blr	x8
100664cc0:     	cbz	x21, 0x100664f7c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2564>
100664cc4:     	ldr	x22, [sp, #0x108]
100664cc8:     	mov	x0, x22
100664ccc:     	mov	w1, #0x3                ; =3
100664cd0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100664cd4:     	mov	x20, x0
100664cd8:     	str	x21, [x0, #0x18]
100664cdc:     	ldr	x2, [x26, #0x160]
100664ce0:     	mov	x0, x22
100664ce4:     	mov	x1, x19
100664ce8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100664cec:     	cbz	x0, 0x100665078 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2660>
100664cf0:     	mov	x21, x0
100664cf4:     	mov	w8, #0x65               ; =101
100664cf8:     	str	w8, [x24, #0x28]
100664cfc:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100664d00:     	ldr	x2, [x8, #0x320]
100664d04:     	ldr	x0, [sp, #0x108]
100664d08:     	mov	x1, x21
100664d0c:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100664d10:     	mov	x23, x0
100664d14:     	ldr	x8, [x21]
100664d18:     	subs	x8, x8, #0x1
100664d1c:     	str	x8, [x21]
100664d20:     	b.ne	0x100664d34 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x231c>
100664d24:     	ldr	x8, [x21, #0x8]
100664d28:     	ldr	x8, [x8, #0x30]
100664d2c:     	mov	x0, x21
100664d30:     	blr	x8
100664d34:     	cbz	x23, 0x100665078 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2660>
100664d38:     	str	x23, [x20, #0x20]
100664d3c:     	ldr	x2, [x26, #0x160]
100664d40:     	ldr	x0, [sp, #0x108]
100664d44:     	mov	x1, x19
100664d48:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100664d4c:     	cbz	x0, 0x100665078 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2660>
100664d50:     	mov	x21, x0
100664d54:     	mov	w8, #0x65               ; =101
100664d58:     	str	w8, [x24, #0x28]
100664d5c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100664d60:     	ldr	x2, [x8, #0x3e0]
100664d64:     	ldr	x0, [sp, #0x108]
100664d68:     	mov	x1, x21
100664d6c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100664d70:     	mov	x23, x0
100664d74:     	ldr	x8, [x21]
100664d78:     	subs	x8, x8, #0x1
100664d7c:     	str	x8, [x21]
100664d80:     	b.ne	0x100664d94 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x237c>
100664d84:     	ldr	x8, [x21, #0x8]
100664d88:     	ldr	x8, [x8, #0x30]
100664d8c:     	mov	x0, x21
100664d90:     	blr	x8
100664d94:     	cbz	x23, 0x100665078 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2660>
100664d98:     	str	x23, [x20, #0x28]
100664d9c:     	mov	x0, x20
100664da0:     	bl	0x100668b90 <_MAKE_ITERATOR_INFALLIBLE>
100664da4:     	mov	x21, x0
100664da8:     	ldr	x8, [x20]
100664dac:     	subs	x8, x8, #0x1
100664db0:     	str	x8, [x20]
100664db4:     	b.ne	0x100664dc8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x23b0>
100664db8:     	ldr	x8, [x20, #0x8]
100664dbc:     	ldr	x8, [x8, #0x30]
100664dc0:     	mov	x0, x20
100664dc4:     	blr	x8
100664dc8:     	sub	x1, x29, #0xc0
100664dcc:     	ldr	x0, [sp, #0x108]
100664dd0:     	mov	x2, x21
100664dd4:     	mov	w3, #0x0                ; =0
100664dd8:     	mov	w4, #0x3                ; =3
100664ddc:     	bl	0x10065b8e8 <_UNPACK_NEXT>
100664de0:     	str	x0, [sp, #0xe8]
100664de4:     	cbz	x0, 0x100665650 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2c38>
100664de8:     	sub	x1, x29, #0xc0
100664dec:     	ldr	x0, [sp, #0x108]
100664df0:     	mov	x2, x21
100664df4:     	mov	w3, #0x1                ; =1
100664df8:     	mov	w4, #0x3                ; =3
100664dfc:     	bl	0x10065b8e8 <_UNPACK_NEXT>
100664e00:     	str	x0, [sp, #0xb0]
100664e04:     	cbz	x0, 0x100665650 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2c38>
100664e08:     	sub	x1, x29, #0xc0
100664e0c:     	ldr	x0, [sp, #0x108]
100664e10:     	mov	x2, x21
100664e14:     	mov	w3, #0x2                ; =2
100664e18:     	mov	w4, #0x3                ; =3
100664e1c:     	bl	0x10065b8e8 <_UNPACK_NEXT>
100664e20:     	str	x0, [sp, #0x98]
100664e24:     	cbz	x0, 0x100665d04 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x32ec>
100664e28:     	sub	x1, x29, #0xc0
100664e2c:     	ldr	x0, [sp, #0x108]
100664e30:     	mov	x2, x21
100664e34:     	mov	w3, #0x3                ; =3
100664e38:     	bl	0x10065b964 <_UNPACK_ITERATOR_CHECK>
100664e3c:     	tbz	w0, #0x0, 0x100665658 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2c40>
100664e40:     	ldr	x8, [x21]
100664e44:     	subs	x8, x8, #0x1
100664e48:     	str	x8, [x21]
100664e4c:     	b.eq	0x1006660f8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x36e0>
100664e50:     	ldr	x8, [sp, #0xe8]
100664e54:     	ldr	x8, [x8]
100664e58:     	cbz	x8, 0x100666114 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x36fc>
100664e5c:     	ldr	x8, [sp, #0xb0]
100664e60:     	ldr	x8, [x8]
100664e64:     	cbz	x8, 0x100666130 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3718>
100664e68:     	ldr	x8, [sp, #0x98]
100664e6c:     	ldr	x8, [x8]
100664e70:     	cbz	x8, 0x10066614c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3734>
100664e74:     	bl	0x100660be0 <_module_var_accessor_backend$services$canvas_collaboration$assets$validate_media>
100664e78:     	cbz	x0, 0x100666164 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x374c>
100664e7c:     	mov	x1, x0
100664e80:     	mov	w8, #0x66               ; =102
100664e84:     	str	w8, [x24, #0x28]
100664e88:     	ldr	x9, [sp, #0xe8]
100664e8c:     	ldr	x8, [sp, #0x98]
100664e90:     	stp	x9, x8, [x29, #-0xa0]
100664e94:     	sub	x2, x29, #0xa0
100664e98:     	ldr	x0, [sp, #0x108]
100664e9c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100664ea0:     	cbz	x0, 0x100666194 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x377c>
100664ea4:     	ldr	x8, [x0]
100664ea8:     	subs	x8, x8, #0x1
100664eac:     	str	x8, [x0]
100664eb0:     	b.ne	0x100664ec0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x24a8>
100664eb4:     	ldr	x8, [x0, #0x8]
100664eb8:     	ldr	x8, [x8, #0x30]
100664ebc:     	blr	x8
100664ec0:     	ldr	x2, [x26, #0x160]
100664ec4:     	ldr	x0, [sp, #0x108]
100664ec8:     	mov	x1, x19
100664ecc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100664ed0:     	cbz	x0, 0x100666498 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a80>
100664ed4:     	mov	x21, x0
100664ed8:     	mov	w8, #0x68               ; =104
100664edc:     	str	w8, [x24, #0x28]
100664ee0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100664ee4:     	ldr	x2, [x8, #0x3e8]
100664ee8:     	ldr	x0, [sp, #0x108]
100664eec:     	mov	x1, x21
100664ef0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100664ef4:     	mov	x20, x0
100664ef8:     	ldr	x8, [x21]
100664efc:     	subs	x8, x8, #0x1
100664f00:     	str	x8, [x21]
100664f04:     	b.ne	0x100664f18 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2500>
100664f08:     	ldr	x8, [x21, #0x8]
100664f0c:     	ldr	x8, [x8, #0x30]
100664f10:     	mov	x0, x21
100664f14:     	blr	x8
100664f18:     	cbz	x20, 0x100666498 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a80>
100664f1c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100664f20:     	ldr	x1, [x1, #0x48]
100664f24:     	mov	x0, x20
100664f28:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100664f2c:     	mov	x21, x0
100664f30:     	ldr	x8, [x20]
100664f34:     	subs	x8, x8, #0x1
100664f38:     	str	x8, [x20]
100664f3c:     	b.ne	0x100664f50 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2538>
100664f40:     	ldr	x8, [x20, #0x8]
100664f44:     	ldr	x8, [x8, #0x30]
100664f48:     	mov	x0, x20
100664f4c:     	blr	x8
100664f50:     	cbz	w21, 0x1006662e4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x38cc>
100664f54:     	cmn	w21, #0x1
100664f58:     	b.eq	0x100666498 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a80>
100664f5c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100664f60:     	ldr	x2, [x8, #0x368]
100664f64:     	ldr	x0, [sp, #0x108]
100664f68:     	mov	x1, x19
100664f6c:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
100664f70:     	str	x0, [sp, #0xf0]
100664f74:     	cbnz	x0, 0x100666684 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3c6c>
100664f78:     	b	0x100666498 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a80>
100664f7c:     	ldr	x9, [sp, #0x108]
100664f80:     	ldr	q0, [x9, #0x60]
100664f84:     	stur	q0, [x29, #-0xc0]
100664f88:     	ldr	x8, [x9, #0x70]
100664f8c:     	stur	x8, [x29, #-0xb0]
100664f90:     	stp	xzr, xzr, [x9, #0x68]
100664f94:     	str	xzr, [x9, #0x60]
100664f98:     	b	0x1006650b8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26a0>
100664f9c:     	mov	x25, #0x0               ; =0
100664fa0:     	str	xzr, [sp, #0xf8]
100664fa4:     	str	xzr, [sp, #0xf0]
100664fa8:     	mov	x23, #0x0               ; =0
100664fac:     	mov	x22, #0x0               ; =0
100664fb0:     	ldr	x9, [sp, #0x108]
100664fb4:     	ldr	q0, [x9, #0x60]
100664fb8:     	stur	q0, [x29, #-0xc0]
100664fbc:     	ldr	x8, [x9, #0x70]
100664fc0:     	stur	x8, [x29, #-0xb0]
100664fc4:     	stp	xzr, xzr, [x9, #0x68]
100664fc8:     	str	xzr, [x9, #0x60]
100664fcc:     	mov	w26, #0x58              ; =88
100664fd0:     	b	0x100665940 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2f28>
100664fd4:     	ldr	x9, [sp, #0x108]
100664fd8:     	ldr	q0, [x9, #0x60]
100664fdc:     	stur	q0, [x29, #-0xc0]
100664fe0:     	ldr	x8, [x9, #0x70]
100664fe4:     	stur	x8, [x29, #-0xb0]
100664fe8:     	stp	xzr, xzr, [x9, #0x68]
100664fec:     	str	xzr, [x9, #0x60]
100664ff0:     	ldr	x8, [x20]
100664ff4:     	subs	x8, x8, #0x1
100664ff8:     	str	x8, [x20]
100664ffc:     	b.ne	0x100665010 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x25f8>
100665000:     	ldr	x8, [x20, #0x8]
100665004:     	ldr	x8, [x8, #0x30]
100665008:     	mov	x0, x20
10066500c:     	blr	x8
100665010:     	mov	x21, #0x0               ; =0
100665014:     	mov	x20, #0x0               ; =0
100665018:     	mov	x0, #0x0                ; =0
10066501c:     	mov	x2, #0x0                ; =0
100665020:     	mov	x16, #0x0               ; =0
100665024:     	mov	x17, #0x0               ; =0
100665028:     	mov	x3, #0x0                ; =0
10066502c:     	mov	x25, #0x0               ; =0
100665030:     	mov	x15, #0x0               ; =0
100665034:     	mov	w1, #0x61               ; =97
100665038:     	b	0x100665100 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26e8>
10066503c:     	mov	x22, #0x0               ; =0
100665040:     	mov	x23, #0x0               ; =0
100665044:     	str	xzr, [sp, #0xf0]
100665048:     	ldr	x9, [sp, #0x108]
10066504c:     	ldr	q0, [x9, #0x60]
100665050:     	stur	q0, [x29, #-0xc0]
100665054:     	ldr	x8, [x9, #0x70]
100665058:     	stur	x8, [x29, #-0xb0]
10066505c:     	stp	xzr, xzr, [x9, #0x68]
100665060:     	str	xzr, [x9, #0x60]
100665064:     	str	x8, [sp, #0x140]
100665068:     	ldur	q0, [x29, #-0xc0]
10066506c:     	str	q0, [sp, #0x130]
100665070:     	mov	w26, #0x58              ; =88
100665074:     	b	0x1006659c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2fb0>
100665078:     	ldr	x8, [sp, #0x108]
10066507c:     	ldr	x11, [x8, #0x60]!
100665080:     	ldr	x10, [sp, #0x108]
100665084:     	ldp	x9, x10, [x10, #0x68]
100665088:     	stp	x11, x9, [x29, #-0xc0]
10066508c:     	stur	x10, [x29, #-0xb0]
100665090:     	stp	xzr, xzr, [x8, #0x8]
100665094:     	str	xzr, [x8]
100665098:     	ldr	x8, [x20]
10066509c:     	subs	x8, x8, #0x1
1006650a0:     	str	x8, [x20]
1006650a4:     	b.ne	0x1006650b8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26a0>
1006650a8:     	ldr	x8, [x20, #0x8]
1006650ac:     	ldr	x8, [x8, #0x30]
1006650b0:     	mov	x0, x20
1006650b4:     	blr	x8
1006650b8:     	ldur	q0, [x29, #-0xc0]
1006650bc:     	stur	q0, [x29, #-0xe0]
1006650c0:     	ldur	x8, [x29, #-0xb0]
1006650c4:     	stur	x8, [x29, #-0xd0]
1006650c8:     	mov	x21, #0x0               ; =0
1006650cc:     	mov	x20, #0x0               ; =0
1006650d0:     	mov	x0, #0x0                ; =0
1006650d4:     	mov	x2, #0x0                ; =0
1006650d8:     	mov	x16, #0x0               ; =0
1006650dc:     	mov	x17, #0x0               ; =0
1006650e0:     	mov	x3, #0x0                ; =0
1006650e4:     	mov	x25, #0x0               ; =0
1006650e8:     	mov	x15, #0x0               ; =0
1006650ec:     	ldur	q0, [x29, #-0xe0]
1006650f0:     	stur	q0, [x29, #-0xc0]
1006650f4:     	ldur	x8, [x29, #-0xd0]
1006650f8:     	stur	x8, [x29, #-0xb0]
1006650fc:     	mov	w1, #0x65               ; =101
100665100:     	ldp	x12, x9, [sp, #0xc8]
100665104:     	mov	x10, x28
100665108:     	ldr	x11, [sp, #0xe0]
10066510c:     	ldp	x14, x13, [sp, #0xa0]
100665110:     	b	0x100662e6c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x454>
100665114:     	ldr	x8, [x20]
100665118:     	add	x8, x8, #0x1
10066511c:     	str	x8, [x20]
100665120:     	mov	x23, x20
100665124:     	ldr	x9, [sp, #0xb0]
100665128:     	ldr	x8, [x9]
10066512c:     	subs	x8, x8, #0x1
100665130:     	str	x8, [x9]
100665134:     	b.ne	0x100665148 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2730>
100665138:     	ldr	x0, [sp, #0xb0]
10066513c:     	ldr	x8, [x0, #0x8]
100665140:     	ldr	x8, [x8, #0x30]
100665144:     	blr	x8
100665148:     	ldr	x8, [x20]
10066514c:     	subs	x8, x8, #0x1
100665150:     	str	x8, [x20]
100665154:     	b.ne	0x100664758 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1d40>
100665158:     	ldr	x8, [x20, #0x8]
10066515c:     	ldr	x8, [x8, #0x30]
100665160:     	mov	x0, x20
100665164:     	blr	x8
100665168:     	b	0x100664758 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1d40>
10066516c:     	mov	x20, #0x0               ; =0
100665170:     	mov	x0, #0x0                ; =0
100665174:     	mov	x2, #0x0                ; =0
100665178:     	mov	x16, #0x0               ; =0
10066517c:     	mov	x17, #0x0               ; =0
100665180:     	mov	x3, #0x0                ; =0
100665184:     	mov	x25, #0x0               ; =0
100665188:     	mov	x15, #0x0               ; =0
10066518c:     	ldr	x9, [sp, #0x108]
100665190:     	ldr	q0, [x9, #0x60]
100665194:     	stur	q0, [x29, #-0xc0]
100665198:     	ldr	x8, [x9, #0x70]
10066519c:     	stur	x8, [x29, #-0xb0]
1006651a0:     	stp	xzr, xzr, [x9, #0x68]
1006651a4:     	str	xzr, [x9, #0x60]
1006651a8:     	mov	w1, #0x64               ; =100
1006651ac:     	b	0x100665100 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26e8>
1006651b0:     	ldr	x21, [x26, #0x10]
1006651b4:     	ldr	x8, [x21]
1006651b8:     	add	x8, x8, #0x1
1006651bc:     	str	x8, [x21]
1006651c0:     	ldr	x0, [sp, #0xd8]
1006651c4:     	mov	x1, x20
1006651c8:     	mov	x2, x21
1006651cc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006651d0:     	ldr	x8, [x21]
1006651d4:     	subs	x8, x8, #0x1
1006651d8:     	str	x8, [x21]
1006651dc:     	b.ne	0x1006651f0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x27d8>
1006651e0:     	ldr	x8, [x21, #0x8]
1006651e4:     	ldr	x8, [x8, #0x30]
1006651e8:     	mov	x0, x21
1006651ec:     	blr	x8
1006651f0:     	mov	x21, #0x0               ; =0
1006651f4:     	mov	x20, #0x0               ; =0
1006651f8:     	mov	x27, #0x0               ; =0
1006651fc:     	str	xzr, [sp, #0x98]
100665200:     	stp	xzr, xzr, [sp, #0xe8]
100665204:     	mov	x23, #0x0               ; =0
100665208:     	str	xzr, [sp, #0xf8]
10066520c:     	str	xzr, [sp, #0xb0]
100665210:     	ldr	x8, [sp, #0x108]
100665214:     	ldr	x0, [x8, #0x38]
100665218:     	bl	0x10065bcb8 <_popFrameStack>
10066521c:     	ldr	x9, [sp, #0xe0]
100665220:     	ldr	x8, [x9]
100665224:     	subs	x8, x8, #0x1
100665228:     	str	x8, [x9]
10066522c:     	b.eq	0x10066529c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2884>
100665230:     	ldr	x8, [x28]
100665234:     	subs	x8, x8, #0x1
100665238:     	str	x8, [x28]
10066523c:     	b.eq	0x1006652bc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x28a4>
100665240:     	ldr	x9, [sp, #0xd0]
100665244:     	ldr	x8, [x9]
100665248:     	subs	x8, x8, #0x1
10066524c:     	str	x8, [x9]
100665250:     	b.eq	0x1006652e0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x28c8>
100665254:     	ldr	x9, [sp, #0xa8]
100665258:     	ldr	x8, [x9]
10066525c:     	subs	x8, x8, #0x1
100665260:     	str	x8, [x9]
100665264:     	b.eq	0x100665304 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x28ec>
100665268:     	ldr	x9, [sp, #0xc8]
10066526c:     	ldr	x8, [x9]
100665270:     	subs	x8, x8, #0x1
100665274:     	str	x8, [x9]
100665278:     	b.eq	0x100665328 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2910>
10066527c:     	ldr	x9, [sp, #0xa0]
100665280:     	ldr	x8, [x9]
100665284:     	subs	x8, x8, #0x1
100665288:     	str	x8, [x9]
10066528c:     	b.eq	0x10066534c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2934>
100665290:     	ldr	x8, [sp, #0xb0]
100665294:     	cbnz	x8, 0x100665364 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x294c>
100665298:     	b	0x100665388 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2970>
10066529c:     	ldr	x0, [sp, #0xe0]
1006652a0:     	ldr	x8, [x0, #0x8]
1006652a4:     	ldr	x8, [x8, #0x30]
1006652a8:     	blr	x8
1006652ac:     	ldr	x8, [x28]
1006652b0:     	subs	x8, x8, #0x1
1006652b4:     	str	x8, [x28]
1006652b8:     	b.ne	0x100665240 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2828>
1006652bc:     	ldr	x8, [x28, #0x8]
1006652c0:     	ldr	x8, [x8, #0x30]
1006652c4:     	mov	x0, x28
1006652c8:     	blr	x8
1006652cc:     	ldr	x9, [sp, #0xd0]
1006652d0:     	ldr	x8, [x9]
1006652d4:     	subs	x8, x8, #0x1
1006652d8:     	str	x8, [x9]
1006652dc:     	b.ne	0x100665254 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x283c>
1006652e0:     	ldr	x0, [sp, #0xd0]
1006652e4:     	ldr	x8, [x0, #0x8]
1006652e8:     	ldr	x8, [x8, #0x30]
1006652ec:     	blr	x8
1006652f0:     	ldr	x9, [sp, #0xa8]
1006652f4:     	ldr	x8, [x9]
1006652f8:     	subs	x8, x8, #0x1
1006652fc:     	str	x8, [x9]
100665300:     	b.ne	0x100665268 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2850>
100665304:     	ldr	x0, [sp, #0xa8]
100665308:     	ldr	x8, [x0, #0x8]
10066530c:     	ldr	x8, [x8, #0x30]
100665310:     	blr	x8
100665314:     	ldr	x9, [sp, #0xc8]
100665318:     	ldr	x8, [x9]
10066531c:     	subs	x8, x8, #0x1
100665320:     	str	x8, [x9]
100665324:     	b.ne	0x10066527c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2864>
100665328:     	ldr	x0, [sp, #0xc8]
10066532c:     	ldr	x8, [x0, #0x8]
100665330:     	ldr	x8, [x8, #0x30]
100665334:     	blr	x8
100665338:     	ldr	x9, [sp, #0xa0]
10066533c:     	ldr	x8, [x9]
100665340:     	subs	x8, x8, #0x1
100665344:     	str	x8, [x9]
100665348:     	b.ne	0x100665290 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2878>
10066534c:     	ldr	x0, [sp, #0xa0]
100665350:     	ldr	x8, [x0, #0x8]
100665354:     	ldr	x8, [x8, #0x30]
100665358:     	blr	x8
10066535c:     	ldr	x8, [sp, #0xb0]
100665360:     	cbz	x8, 0x100665388 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2970>
100665364:     	ldr	x9, [sp, #0xb0]
100665368:     	ldr	x8, [x9]
10066536c:     	subs	x8, x8, #0x1
100665370:     	str	x8, [x9]
100665374:     	b.ne	0x100665388 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2970>
100665378:     	ldr	x0, [sp, #0xb0]
10066537c:     	ldr	x8, [x0, #0x8]
100665380:     	ldr	x8, [x8, #0x30]
100665384:     	blr	x8
100665388:     	ldr	x8, [sp, #0xf8]
10066538c:     	cbz	x8, 0x1006653b4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x299c>
100665390:     	ldr	x9, [sp, #0xf8]
100665394:     	ldr	x8, [x9]
100665398:     	subs	x8, x8, #0x1
10066539c:     	str	x8, [x9]
1006653a0:     	b.ne	0x1006653b4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x299c>
1006653a4:     	ldr	x0, [sp, #0xf8]
1006653a8:     	ldr	x8, [x0, #0x8]
1006653ac:     	ldr	x8, [x8, #0x30]
1006653b0:     	blr	x8
1006653b4:     	cbz	x23, 0x1006653d8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x29c0>
1006653b8:     	ldr	x8, [x23]
1006653bc:     	subs	x8, x8, #0x1
1006653c0:     	str	x8, [x23]
1006653c4:     	b.ne	0x1006653d8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x29c0>
1006653c8:     	ldr	x8, [x23, #0x8]
1006653cc:     	ldr	x8, [x8, #0x30]
1006653d0:     	mov	x0, x23
1006653d4:     	blr	x8
1006653d8:     	ldr	x8, [sp, #0xf0]
1006653dc:     	cbz	x8, 0x100665404 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x29ec>
1006653e0:     	ldr	x9, [sp, #0xf0]
1006653e4:     	ldr	x8, [x9]
1006653e8:     	subs	x8, x8, #0x1
1006653ec:     	str	x8, [x9]
1006653f0:     	b.ne	0x100665404 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x29ec>
1006653f4:     	ldr	x0, [sp, #0xf0]
1006653f8:     	ldr	x8, [x0, #0x8]
1006653fc:     	ldr	x8, [x8, #0x30]
100665400:     	blr	x8
100665404:     	ldr	x8, [sp, #0xe8]
100665408:     	cbz	x8, 0x100665430 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2a18>
10066540c:     	ldr	x9, [sp, #0xe8]
100665410:     	ldr	x8, [x9]
100665414:     	subs	x8, x8, #0x1
100665418:     	str	x8, [x9]
10066541c:     	b.ne	0x100665430 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2a18>
100665420:     	ldr	x0, [sp, #0xe8]
100665424:     	ldr	x8, [x0, #0x8]
100665428:     	ldr	x8, [x8, #0x30]
10066542c:     	blr	x8
100665430:     	ldr	x8, [sp, #0x98]
100665434:     	cbz	x8, 0x10066545c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2a44>
100665438:     	ldr	x9, [sp, #0x98]
10066543c:     	ldr	x8, [x9]
100665440:     	subs	x8, x8, #0x1
100665444:     	str	x8, [x9]
100665448:     	b.ne	0x10066545c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2a44>
10066544c:     	ldr	x0, [sp, #0x98]
100665450:     	ldr	x8, [x0, #0x8]
100665454:     	ldr	x8, [x8, #0x30]
100665458:     	blr	x8
10066545c:     	cbz	x27, 0x100665480 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2a68>
100665460:     	ldr	x8, [x27]
100665464:     	subs	x8, x8, #0x1
100665468:     	str	x8, [x27]
10066546c:     	b.ne	0x100665480 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2a68>
100665470:     	ldr	x8, [x27, #0x8]
100665474:     	ldr	x8, [x8, #0x30]
100665478:     	mov	x0, x27
10066547c:     	blr	x8
100665480:     	cbz	x20, 0x1006654a4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2a8c>
100665484:     	ldr	x8, [x20]
100665488:     	subs	x8, x8, #0x1
10066548c:     	str	x8, [x20]
100665490:     	b.ne	0x1006654a4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2a8c>
100665494:     	ldr	x8, [x20, #0x8]
100665498:     	ldr	x8, [x8, #0x30]
10066549c:     	mov	x0, x20
1006654a0:     	blr	x8
1006654a4:     	cbz	x21, 0x1006654c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2ab0>
1006654a8:     	ldr	x8, [x21]
1006654ac:     	subs	x8, x8, #0x1
1006654b0:     	str	x8, [x21]
1006654b4:     	b.ne	0x1006654c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2ab0>
1006654b8:     	ldr	x8, [x21, #0x8]
1006654bc:     	ldr	x8, [x8, #0x30]
1006654c0:     	mov	x0, x21
1006654c4:     	blr	x8
1006654c8:     	ldr	x9, [sp, #0xb8]
1006654cc:     	ldr	x8, [x9]
1006654d0:     	subs	x8, x8, #0x1
1006654d4:     	str	x8, [x9]
1006654d8:     	b.eq	0x100665508 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2af0>
1006654dc:     	ldr	x9, [sp, #0xc0]
1006654e0:     	ldr	x8, [x9]
1006654e4:     	subs	x8, x8, #0x1
1006654e8:     	str	x8, [x9]
1006654ec:     	b.eq	0x10066552c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2b14>
1006654f0:     	ldr	x8, [x19]
1006654f4:     	subs	x8, x8, #0x1
1006654f8:     	str	x8, [x19]
1006654fc:     	ldr	x0, [sp, #0xd8]
100665500:     	b.ne	0x100663364 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x94c>
100665504:     	b	0x10066334c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x934>
100665508:     	ldr	x0, [sp, #0xb8]
10066550c:     	ldr	x8, [x0, #0x8]
100665510:     	ldr	x8, [x8, #0x30]
100665514:     	blr	x8
100665518:     	ldr	x9, [sp, #0xc0]
10066551c:     	ldr	x8, [x9]
100665520:     	subs	x8, x8, #0x1
100665524:     	str	x8, [x9]
100665528:     	b.ne	0x1006654f0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2ad8>
10066552c:     	ldr	x0, [sp, #0xc0]
100665530:     	ldr	x8, [x0, #0x8]
100665534:     	ldr	x8, [x8, #0x30]
100665538:     	blr	x8
10066553c:     	ldr	x8, [x19]
100665540:     	subs	x8, x8, #0x1
100665544:     	str	x8, [x19]
100665548:     	ldr	x0, [sp, #0xd8]
10066554c:     	b.ne	0x100663364 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x94c>
100665550:     	b	0x10066334c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x934>
100665554:     	mov	x23, #0x0               ; =0
100665558:     	ldr	x9, [sp, #0x108]
10066555c:     	ldr	q0, [x9, #0x60]
100665560:     	stur	q0, [x29, #-0xc0]
100665564:     	ldr	x8, [x9, #0x70]
100665568:     	stur	x8, [x29, #-0xb0]
10066556c:     	stp	xzr, xzr, [x9, #0x68]
100665570:     	str	xzr, [x9, #0x60]
100665574:     	mov	w1, #0x59               ; =89
100665578:     	b	0x100665750 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2d38>
10066557c:     	ldr	x8, [x20, #0x8]
100665580:     	ldr	x8, [x8, #0x30]
100665584:     	mov	x0, x20
100665588:     	blr	x8
10066558c:     	ldr	x8, [x21]
100665590:     	subs	x8, x8, #0x1
100665594:     	str	x8, [x21]
100665598:     	b.ne	0x1006644c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1aac>
10066559c:     	ldr	x8, [x21, #0x8]
1006655a0:     	ldr	x8, [x8, #0x30]
1006655a4:     	mov	x0, x21
1006655a8:     	blr	x8
1006655ac:     	cmp	w23, #0x1
1006655b0:     	b.ne	0x1006644cc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1ab4>
1006655b4:     	adrp	x23, 0x1025fb000 <__MergedGlobals.98+0x20>
1006655b8:     	add	x23, x23, #0x1d8
1006655bc:     	ldr	x20, [x23, #0x1d0]
1006655c0:     	mov	w0, #0x2                ; =2
1006655c4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006655c8:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006655cc:     	ldr	x2, [x2, #0x3a0]
1006655d0:     	str	x0, [sp, #0xd8]
1006655d4:     	mov	x1, x20
1006655d8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006655dc:     	ldr	x21, [x23, #0x1c0]
1006655e0:     	ldr	x2, [x23]
1006655e4:     	ldr	x0, [sp, #0x108]
1006655e8:     	ldr	x1, [sp, #0xa0]
1006655ec:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
1006655f0:     	cbz	x0, 0x100665b10 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x30f8>
1006655f4:     	mov	x20, x0
1006655f8:     	ldr	x0, [sp, #0xd8]
1006655fc:     	mov	x1, x21
100665600:     	mov	x2, x20
100665604:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100665608:     	ldr	x8, [x20]
10066560c:     	subs	x8, x8, #0x1
100665610:     	str	x8, [x20]
100665614:     	b.ne	0x1006651f0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x27d8>
100665618:     	ldr	x8, [x20, #0x8]
10066561c:     	ldr	x8, [x8, #0x30]
100665620:     	mov	x0, x20
100665624:     	b	0x1006651ec <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x27d4>
100665628:     	mov	x23, #0x0               ; =0
10066562c:     	ldr	x9, [sp, #0x108]
100665630:     	ldr	q0, [x9, #0x60]
100665634:     	stur	q0, [x29, #-0xc0]
100665638:     	ldr	x8, [x9, #0x70]
10066563c:     	stur	x8, [x29, #-0xb0]
100665640:     	stp	xzr, xzr, [x9, #0x68]
100665644:     	str	xzr, [x9, #0x60]
100665648:     	mov	w1, #0x5a               ; =90
10066564c:     	b	0x100665750 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2d38>
100665650:     	str	xzr, [sp, #0x98]
100665654:     	str	xzr, [sp, #0xb0]
100665658:     	ldur	q0, [x29, #-0xc0]
10066565c:     	stur	q0, [x29, #-0xa0]
100665660:     	ldur	x8, [x29, #-0xb0]
100665664:     	stur	x8, [x29, #-0x90]
100665668:     	stp	xzr, xzr, [x29, #-0xb8]
10066566c:     	stur	xzr, [x29, #-0xc0]
100665670:     	ldr	x8, [x21]
100665674:     	subs	x8, x8, #0x1
100665678:     	str	x8, [x21]
10066567c:     	b.ne	0x100665690 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2c78>
100665680:     	ldr	x8, [x21, #0x8]
100665684:     	ldr	x8, [x8, #0x30]
100665688:     	mov	x0, x21
10066568c:     	blr	x8
100665690:     	ldur	q0, [x29, #-0xa0]
100665694:     	stur	q0, [x29, #-0xe0]
100665698:     	ldur	x8, [x29, #-0x90]
10066569c:     	stur	x8, [x29, #-0xd0]
1006656a0:     	stp	xzr, xzr, [x29, #-0xb8]
1006656a4:     	stur	xzr, [x29, #-0xc0]
1006656a8:     	ldr	x8, [sp, #0xe8]
1006656ac:     	cbz	x8, 0x1006656d4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2cbc>
1006656b0:     	ldr	x9, [sp, #0xe8]
1006656b4:     	ldr	x8, [x9]
1006656b8:     	subs	x8, x8, #0x1
1006656bc:     	str	x8, [x9]
1006656c0:     	b.ne	0x1006656d4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2cbc>
1006656c4:     	ldr	x0, [sp, #0xe8]
1006656c8:     	ldr	x8, [x0, #0x8]
1006656cc:     	ldr	x8, [x8, #0x30]
1006656d0:     	blr	x8
1006656d4:     	ldr	x8, [sp, #0xb0]
1006656d8:     	cbz	x8, 0x100665700 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2ce8>
1006656dc:     	ldr	x9, [sp, #0xb0]
1006656e0:     	ldr	x8, [x9]
1006656e4:     	subs	x8, x8, #0x1
1006656e8:     	str	x8, [x9]
1006656ec:     	b.ne	0x100665700 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2ce8>
1006656f0:     	ldr	x0, [sp, #0xb0]
1006656f4:     	ldr	x8, [x0, #0x8]
1006656f8:     	ldr	x8, [x8, #0x30]
1006656fc:     	blr	x8
100665700:     	ldr	x8, [sp, #0x98]
100665704:     	cbz	x8, 0x1006650c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26b0>
100665708:     	ldr	x9, [sp, #0x98]
10066570c:     	ldr	x8, [x9]
100665710:     	subs	x8, x8, #0x1
100665714:     	str	x8, [x9]
100665718:     	b.ne	0x1006650c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26b0>
10066571c:     	ldr	x0, [sp, #0x98]
100665720:     	ldr	x8, [x0, #0x8]
100665724:     	ldr	x8, [x8, #0x30]
100665728:     	blr	x8
10066572c:     	b	0x1006650c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26b0>
100665730:     	ldr	x9, [sp, #0x108]
100665734:     	ldr	q0, [x9, #0x60]
100665738:     	stur	q0, [x29, #-0xc0]
10066573c:     	ldr	x8, [x9, #0x70]
100665740:     	stur	x8, [x29, #-0xb0]
100665744:     	stp	xzr, xzr, [x9, #0x68]
100665748:     	str	xzr, [x9, #0x60]
10066574c:     	mov	w1, #0x5b               ; =91
100665750:     	ldur	q0, [x29, #-0xc0]
100665754:     	stur	q0, [x29, #-0xe0]
100665758:     	ldur	x8, [x29, #-0xb0]
10066575c:     	stur	x8, [x29, #-0xd0]
100665760:     	stp	xzr, xzr, [x29, #-0xb8]
100665764:     	stur	xzr, [x29, #-0xc0]
100665768:     	ldr	x8, [sp, #0x108]
10066576c:     	ldr	x27, [x8, #0x140]
100665770:     	cbz	x27, 0x100665780 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2d68>
100665774:     	ldr	x8, [x27]
100665778:     	add	x8, x8, #0x1
10066577c:     	str	x8, [x27]
100665780:     	ldur	x20, [x29, #-0xd0]
100665784:     	mov	x0, x24
100665788:     	bl	0x102443930 <_MAKE_TRACEBACK>
10066578c:     	mov	x26, x0
100665790:     	cbz	x20, 0x1006657a4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2d8c>
100665794:     	str	x20, [x26, #0x10]
100665798:     	ldr	x8, [x20]
10066579c:     	add	x8, x8, #0x1
1006657a0:     	str	x8, [x20]
1006657a4:     	ldur	x0, [x29, #-0xd0]
1006657a8:     	cbz	x0, 0x1006657c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2db0>
1006657ac:     	ldr	x8, [x0]
1006657b0:     	subs	x8, x8, #0x1
1006657b4:     	str	x8, [x0]
1006657b8:     	b.ne	0x1006657c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2db0>
1006657bc:     	ldr	x8, [x0, #0x8]
1006657c0:     	ldr	x8, [x8, #0x30]
1006657c4:     	blr	x8
1006657c8:     	stur	x26, [x29, #-0xd0]
1006657cc:     	sub	x1, x29, #0xe0
1006657d0:     	ldr	x20, [sp, #0x108]
1006657d4:     	mov	x0, x20
1006657d8:     	bl	0x10065e868 <_PUBLISH_CURRENT_EXCEPTION>
1006657dc:     	ldr	x8, [x20, #0x140]
1006657e0:     	ldr	x1, [x8, #0x8]
1006657e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006657e8:     	ldr	x8, [x8, #0xc0]
1006657ec:     	ldr	x2, [x8]
1006657f0:     	mov	x0, x20
1006657f4:     	bl	0x10065e9a8 <_EXCEPTION_MATCH_BOOL>
1006657f8:     	str	w0, [sp, #0xf0]
1006657fc:     	cbz	w0, 0x100665894 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2e7c>
100665800:     	ldr	x0, [sp, #0x108]
100665804:     	ldr	x8, [x0, #0x140]
100665808:     	ldr	x9, [x8, #0x8]
10066580c:     	ldr	x10, [x8, #0x28]
100665810:     	cmp	x10, #0x0
100665814:     	csel	x10, x22, x10, eq
100665818:     	mov	w11, #0x58              ; =88
10066581c:     	str	w11, [x24, #0x28]
100665820:     	stp	x9, x8, [x29, #-0x80]
100665824:     	stur	x10, [x29, #-0x70]
100665828:     	sub	x2, x29, #0x80
10066582c:     	mov	x1, x25
100665830:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100665834:     	cbz	x0, 0x100665870 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2e58>
100665838:     	mov	x26, x0
10066583c:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100665840:     	mov	x20, x0
100665844:     	ldr	x8, [x26]
100665848:     	subs	x8, x8, #0x1
10066584c:     	str	x8, [x26]
100665850:     	b.ne	0x100665864 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2e4c>
100665854:     	ldr	x8, [x26, #0x8]
100665858:     	ldr	x8, [x8, #0x30]
10066585c:     	mov	x0, x26
100665860:     	blr	x8
100665864:     	cbz	w20, 0x100665894 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2e7c>
100665868:     	cmn	w20, #0x1
10066586c:     	b.ne	0x100665a54 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x303c>
100665870:     	ldr	x9, [sp, #0x108]
100665874:     	ldr	q0, [x9, #0x60]
100665878:     	stur	q0, [x29, #-0xc0]
10066587c:     	ldr	x8, [x9, #0x70]
100665880:     	stur	x8, [x29, #-0xb0]
100665884:     	stp	xzr, xzr, [x9, #0x68]
100665888:     	str	xzr, [x9, #0x60]
10066588c:     	mov	w26, #0x58              ; =88
100665890:     	b	0x1006658c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2eac>
100665894:     	sub	x1, x29, #0xc0
100665898:     	ldr	x0, [sp, #0x108]
10066589c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1006658a0:     	tbz	w0, #0x0, 0x100666d00 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x42e8>
1006658a4:     	mov	w26, #0x0               ; =0
1006658a8:     	ldur	x8, [x29, #-0xb0]
1006658ac:     	cbz	x8, 0x1006658c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2eac>
1006658b0:     	ldr	x9, [x8, #0x18]
1006658b4:     	cmp	x9, x24
1006658b8:     	b.ne	0x1006658c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2eac>
1006658bc:     	ldr	w8, [x8, #0x24]
1006658c0:     	str	w8, [x24, #0x28]
1006658c4:     	ldur	q0, [x29, #-0xc0]
1006658c8:     	stur	q0, [x29, #-0x80]
1006658cc:     	ldur	x8, [x29, #-0xb0]
1006658d0:     	stur	x8, [x29, #-0x70]
1006658d4:     	stp	xzr, xzr, [x29, #-0xb8]
1006658d8:     	stur	xzr, [x29, #-0xc0]
1006658dc:     	ldr	x8, [sp, #0x108]
1006658e0:     	ldr	x0, [x8, #0x140]
1006658e4:     	str	x27, [x8, #0x140]
1006658e8:     	cbz	x0, 0x100665908 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2ef0>
1006658ec:     	ldr	x8, [x0]
1006658f0:     	subs	x8, x8, #0x1
1006658f4:     	str	x8, [x0]
1006658f8:     	b.ne	0x100665908 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2ef0>
1006658fc:     	ldr	x8, [x0, #0x8]
100665900:     	ldr	x8, [x8, #0x30]
100665904:     	blr	x8
100665908:     	ldur	q0, [x29, #-0x80]
10066590c:     	stur	q0, [x29, #-0x100]
100665910:     	ldur	x8, [x29, #-0x70]
100665914:     	stur	x8, [x29, #-0xf0]
100665918:     	stp	xzr, xzr, [x29, #-0xb8]
10066591c:     	stur	xzr, [x29, #-0xc0]
100665920:     	ldr	w8, [sp, #0xf0]
100665924:     	cbz	w8, 0x100665a14 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2ffc>
100665928:     	str	xzr, [sp, #0xf0]
10066592c:     	ldur	q0, [x29, #-0x80]
100665930:     	stur	q0, [x29, #-0xc0]
100665934:     	ldur	x8, [x29, #-0x70]
100665938:     	stur	x8, [x29, #-0xb0]
10066593c:     	ldr	x22, [sp, #0xf8]
100665940:     	ldur	q0, [x29, #-0xc0]
100665944:     	str	q0, [sp, #0x130]
100665948:     	ldur	x8, [x29, #-0xb0]
10066594c:     	str	x8, [sp, #0x140]
100665950:     	stp	xzr, xzr, [x29, #-0xb8]
100665954:     	stur	xzr, [x29, #-0xc0]
100665958:     	ldr	x8, [x21]
10066595c:     	subs	x8, x8, #0x1
100665960:     	str	x8, [x21]
100665964:     	b.ne	0x100665978 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2f60>
100665968:     	ldr	x8, [x21, #0x8]
10066596c:     	ldr	x8, [x8, #0x30]
100665970:     	mov	x0, x21
100665974:     	blr	x8
100665978:     	ldr	x8, [sp, #0xf8]
10066597c:     	cbz	x8, 0x1006659a4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2f8c>
100665980:     	ldr	x9, [sp, #0xf8]
100665984:     	ldr	x8, [x9]
100665988:     	subs	x8, x8, #0x1
10066598c:     	str	x8, [x9]
100665990:     	b.ne	0x1006659a4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2f8c>
100665994:     	ldr	x0, [sp, #0xf8]
100665998:     	ldr	x8, [x0, #0x8]
10066599c:     	ldr	x8, [x8, #0x30]
1006659a0:     	blr	x8
1006659a4:     	cbz	x25, 0x1006659c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2fb0>
1006659a8:     	ldr	x8, [x25]
1006659ac:     	subs	x8, x8, #0x1
1006659b0:     	str	x8, [x25]
1006659b4:     	b.ne	0x1006659c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2fb0>
1006659b8:     	ldr	x8, [x25, #0x8]
1006659bc:     	ldr	x8, [x8, #0x30]
1006659c0:     	mov	x0, x25
1006659c4:     	blr	x8
1006659c8:     	mov	x21, #0x0               ; =0
1006659cc:     	mov	x20, #0x0               ; =0
1006659d0:     	mov	x0, #0x0                ; =0
1006659d4:     	mov	x2, #0x0                ; =0
1006659d8:     	mov	x16, #0x0               ; =0
1006659dc:     	ldr	q0, [sp, #0x130]
1006659e0:     	stur	q0, [x29, #-0xc0]
1006659e4:     	ldr	x8, [sp, #0x140]
1006659e8:     	stur	x8, [x29, #-0xb0]
1006659ec:     	mov	x25, x22
1006659f0:     	ldp	x12, x9, [sp, #0xc8]
1006659f4:     	mov	x10, x28
1006659f8:     	ldr	x11, [sp, #0xe0]
1006659fc:     	ldp	x14, x13, [sp, #0xa0]
100665a00:     	ldr	x15, [sp, #0xb0]
100665a04:     	ldr	x17, [sp, #0xf0]
100665a08:     	mov	x3, x23
100665a0c:     	mov	x1, x26
100665a10:     	b	0x100662e6c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x454>
100665a14:     	mov	w8, #0x58               ; =88
100665a18:     	str	w8, [x24, #0x28]
100665a1c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100665a20:     	ldr	x2, [x8, #0x198]
100665a24:     	ldr	x0, [sp, #0x108]
100665a28:     	mov	x1, x25
100665a2c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100665a30:     	cbz	x0, 0x100665ae0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x30c8>
100665a34:     	ldr	x8, [x0]
100665a38:     	subs	x8, x8, #0x1
100665a3c:     	str	x8, [x0]
100665a40:     	b.ne	0x100665928 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2f10>
100665a44:     	ldr	x8, [x0, #0x8]
100665a48:     	ldr	x8, [x8, #0x30]
100665a4c:     	blr	x8
100665a50:     	b	0x100665928 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2f10>
100665a54:     	ldr	x8, [sp, #0x108]
100665a58:     	ldr	x0, [x8, #0x140]
100665a5c:     	str	x27, [x8, #0x140]
100665a60:     	cbz	x0, 0x100665c98 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3280>
100665a64:     	str	xzr, [sp, #0xf0]
100665a68:     	ldr	x8, [x0]
100665a6c:     	subs	x8, x8, #0x1
100665a70:     	str	x8, [x0]
100665a74:     	b.eq	0x100665fc0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x35a8>
100665a78:     	ldr	x8, [x21]
100665a7c:     	subs	x8, x8, #0x1
100665a80:     	str	x8, [x21]
100665a84:     	b.eq	0x100665cac <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3294>
100665a88:     	ldr	x9, [sp, #0xf8]
100665a8c:     	ldr	x8, [x9]
100665a90:     	subs	x8, x8, #0x1
100665a94:     	str	x8, [x9]
100665a98:     	b.eq	0x100665cd0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x32b8>
100665a9c:     	ldr	x8, [x25]
100665aa0:     	subs	x8, x8, #0x1
100665aa4:     	str	x8, [x25]
100665aa8:     	b.eq	0x100665cf0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x32d8>
100665aac:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100665ab0:     	add	x8, x8, #0x360
100665ab4:     	ldp	x20, x1, [x8]
100665ab8:     	mov	x0, x19
100665abc:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100665ac0:     	cmp	w0, #0x1
100665ac4:     	b.eq	0x100665d0c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x32f4>
100665ac8:     	cmn	w0, #0x1
100665acc:     	b.ne	0x100665e94 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x347c>
100665ad0:     	mov	x21, #0x0               ; =0
100665ad4:     	mov	x20, #0x0               ; =0
100665ad8:     	mov	x0, #0x0                ; =0
100665adc:     	b	0x1006660b4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x369c>
100665ae0:     	ldr	x9, [sp, #0x108]
100665ae4:     	ldr	q0, [x9, #0x60]
100665ae8:     	stur	q0, [x29, #-0xc0]
100665aec:     	ldr	x8, [x9, #0x70]
100665af0:     	stur	x8, [x29, #-0xb0]
100665af4:     	stp	xzr, xzr, [x9, #0x68]
100665af8:     	str	xzr, [x9, #0x60]
100665afc:     	sub	x0, x29, #0x100
100665b00:     	bl	0x10065eadc <_RELEASE_ERROR_OCCURRED_STATE>
100665b04:     	str	xzr, [sp, #0xf0]
100665b08:     	mov	w26, #0x58              ; =88
100665b0c:     	b	0x10066593c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2f24>
100665b10:     	ldr	x9, [sp, #0x108]
100665b14:     	ldr	q0, [x9, #0x60]
100665b18:     	stur	q0, [x29, #-0xc0]
100665b1c:     	ldr	x8, [x9, #0x70]
100665b20:     	stur	x8, [x29, #-0xb0]
100665b24:     	stp	xzr, xzr, [x9, #0x68]
100665b28:     	str	xzr, [x9, #0x60]
100665b2c:     	ldr	x8, [sp, #0xd8]
100665b30:     	ldr	x9, [x8]
100665b34:     	subs	x9, x9, #0x1
100665b38:     	str	x9, [x8]
100665b3c:     	b.ne	0x100665b50 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3138>
100665b40:     	ldr	x0, [sp, #0xd8]
100665b44:     	ldr	x8, [x0, #0x8]
100665b48:     	ldr	x8, [x8, #0x30]
100665b4c:     	blr	x8
100665b50:     	mov	x21, #0x0               ; =0
100665b54:     	mov	x20, #0x0               ; =0
100665b58:     	mov	x0, #0x0                ; =0
100665b5c:     	mov	x2, #0x0                ; =0
100665b60:     	mov	x16, #0x0               ; =0
100665b64:     	mov	x17, #0x0               ; =0
100665b68:     	mov	x3, #0x0                ; =0
100665b6c:     	mov	x25, #0x0               ; =0
100665b70:     	mov	x15, #0x0               ; =0
100665b74:     	mov	w1, #0x62               ; =98
100665b78:     	b	0x100665100 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26e8>
100665b7c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100665b80:     	ldr	x2, [x8, #0x120]
100665b84:     	sub	x1, x29, #0xc0
100665b88:     	ldr	x0, [sp, #0x108]
100665b8c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100665b90:     	mov	x20, #0x0               ; =0
100665b94:     	mov	x0, #0x0                ; =0
100665b98:     	mov	x2, #0x0                ; =0
100665b9c:     	mov	x16, #0x0               ; =0
100665ba0:     	mov	x17, #0x0               ; =0
100665ba4:     	mov	x3, #0x0                ; =0
100665ba8:     	mov	x25, #0x0               ; =0
100665bac:     	mov	x15, #0x0               ; =0
100665bb0:     	b	0x100664208 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x17f0>
100665bb4:     	mov	x1, x23
100665bb8:     	ldr	x8, [x23]
100665bbc:     	add	x8, x8, #0x1
100665bc0:     	str	x8, [x23]
100665bc4:     	ldr	x0, [x26, #0x10]
100665bc8:     	bl	0x102436814 <_RICH_COMPARE_LT_OBJECT_LONG_OBJECT>
100665bcc:     	str	x0, [sp, #0xf0]
100665bd0:     	cbz	x0, 0x100665c04 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x31ec>
100665bd4:     	ldr	x0, [sp, #0xf0]
100665bd8:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100665bdc:     	cbz	w0, 0x1006661e4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x37cc>
100665be0:     	cmn	w0, #0x1
100665be4:     	b.eq	0x100665c04 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x31ec>
100665be8:     	bl	0x10065f054 <_module_var_accessor_backend$services$canvas_collaboration$assets$CHUNK_BYTES>
100665bec:     	cbz	x0, 0x100667580 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4b68>
100665bf0:     	mov	x1, x0
100665bf4:     	mov	x0, x23
100665bf8:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
100665bfc:     	mov	x27, x0
100665c00:     	cbnz	x0, 0x1006661f4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x37dc>
100665c04:     	ldr	x9, [sp, #0x108]
100665c08:     	ldr	q0, [x9, #0x60]
100665c0c:     	stur	q0, [x29, #-0xc0]
100665c10:     	ldr	x8, [x9, #0x70]
100665c14:     	stur	x8, [x29, #-0xb0]
100665c18:     	stp	xzr, xzr, [x9, #0x68]
100665c1c:     	str	xzr, [x9, #0x60]
100665c20:     	ldur	q0, [x29, #-0xc0]
100665c24:     	stur	q0, [x29, #-0xa0]
100665c28:     	ldur	x8, [x29, #-0xb0]
100665c2c:     	stur	x8, [x29, #-0x90]
100665c30:     	stp	xzr, xzr, [x29, #-0xb8]
100665c34:     	stur	xzr, [x29, #-0xc0]
100665c38:     	ldr	x8, [x23]
100665c3c:     	subs	x8, x8, #0x1
100665c40:     	str	x8, [x23]
100665c44:     	b.ne	0x100665c58 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3240>
100665c48:     	mov	x0, x23
100665c4c:     	ldr	x8, [x23, #0x8]
100665c50:     	ldr	x8, [x8, #0x30]
100665c54:     	blr	x8
100665c58:     	ldr	x8, [sp, #0xf0]
100665c5c:     	cbz	x8, 0x100665c84 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x326c>
100665c60:     	ldr	x9, [sp, #0xf0]
100665c64:     	ldr	x8, [x9]
100665c68:     	subs	x8, x8, #0x1
100665c6c:     	str	x8, [x9]
100665c70:     	b.ne	0x100665c84 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x326c>
100665c74:     	ldr	x0, [sp, #0xf0]
100665c78:     	ldr	x8, [x0, #0x8]
100665c7c:     	ldr	x8, [x8, #0x30]
100665c80:     	blr	x8
100665c84:     	ldur	q0, [x29, #-0xa0]
100665c88:     	stur	q0, [x29, #-0xc0]
100665c8c:     	ldur	x8, [x29, #-0x90]
100665c90:     	stur	x8, [x29, #-0xb0]
100665c94:     	b	0x10066574c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2d34>
100665c98:     	str	xzr, [sp, #0xf0]
100665c9c:     	ldr	x8, [x21]
100665ca0:     	subs	x8, x8, #0x1
100665ca4:     	str	x8, [x21]
100665ca8:     	b.ne	0x100665a88 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3070>
100665cac:     	ldr	x8, [x21, #0x8]
100665cb0:     	ldr	x8, [x8, #0x30]
100665cb4:     	mov	x0, x21
100665cb8:     	blr	x8
100665cbc:     	ldr	x9, [sp, #0xf8]
100665cc0:     	ldr	x8, [x9]
100665cc4:     	subs	x8, x8, #0x1
100665cc8:     	str	x8, [x9]
100665ccc:     	b.ne	0x100665a9c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3084>
100665cd0:     	ldr	x0, [sp, #0xf8]
100665cd4:     	ldr	x8, [x0, #0x8]
100665cd8:     	ldr	x8, [x8, #0x30]
100665cdc:     	blr	x8
100665ce0:     	ldr	x8, [x25]
100665ce4:     	subs	x8, x8, #0x1
100665ce8:     	str	x8, [x25]
100665cec:     	b.ne	0x100665aac <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3094>
100665cf0:     	ldr	x8, [x25, #0x8]
100665cf4:     	ldr	x8, [x8, #0x30]
100665cf8:     	mov	x0, x25
100665cfc:     	blr	x8
100665d00:     	b	0x100665aac <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3094>
100665d04:     	str	xzr, [sp, #0x98]
100665d08:     	b	0x100665658 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2c40>
100665d0c:     	ldr	x8, [sp, #0xf0]
100665d10:     	cbz	x8, 0x10066625c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3844>
100665d14:     	ldr	x21, [sp, #0xf0]
100665d18:     	ldr	x8, [x21]
100665d1c:     	add	x8, x8, #0x1
100665d20:     	str	x8, [x21]
100665d24:     	mov	w0, #0x4                ; =4
100665d28:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100665d2c:     	str	x0, [sp, #0xd8]
100665d30:     	mov	x1, x20
100665d34:     	mov	x2, x21
100665d38:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100665d3c:     	ldr	x8, [x21]
100665d40:     	subs	x8, x8, #0x1
100665d44:     	str	x8, [x21]
100665d48:     	b.ne	0x100665d5c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3344>
100665d4c:     	ldr	x8, [x21, #0x8]
100665d50:     	ldr	x8, [x8, #0x30]
100665d54:     	mov	x0, x21
100665d58:     	blr	x8
100665d5c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100665d60:     	ldr	x21, [x8, #0x1d8]
100665d64:     	ldr	x0, [sp, #0x108]
100665d68:     	ldr	x1, [sp, #0xa0]
100665d6c:     	mov	x2, x21
100665d70:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
100665d74:     	cbz	x0, 0x100665fe0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x35c8>
100665d78:     	mov	x20, x0
100665d7c:     	ldr	x0, [sp, #0xd8]
100665d80:     	mov	x1, x21
100665d84:     	mov	x2, x20
100665d88:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100665d8c:     	ldr	x8, [x20]
100665d90:     	subs	x8, x8, #0x1
100665d94:     	str	x8, [x20]
100665d98:     	b.ne	0x100665dac <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3394>
100665d9c:     	ldr	x8, [x20, #0x8]
100665da0:     	ldr	x8, [x8, #0x30]
100665da4:     	mov	x0, x20
100665da8:     	blr	x8
100665dac:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100665db0:     	ldr	x21, [x8, #0x250]
100665db4:     	ldr	x0, [sp, #0x108]
100665db8:     	ldr	x1, [sp, #0xa0]
100665dbc:     	mov	x2, x21
100665dc0:     	bl	0x10065ff28 <_LOOKUP_SUBSCRIPT>
100665dc4:     	cbz	x0, 0x100665fe0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x35c8>
100665dc8:     	mov	x20, x0
100665dcc:     	ldr	x0, [sp, #0xd8]
100665dd0:     	mov	x1, x21
100665dd4:     	mov	x2, x20
100665dd8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100665ddc:     	ldr	x8, [x20]
100665de0:     	subs	x8, x8, #0x1
100665de4:     	str	x8, [x20]
100665de8:     	b.ne	0x100665dfc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x33e4>
100665dec:     	ldr	x8, [x20, #0x8]
100665df0:     	ldr	x8, [x8, #0x30]
100665df4:     	mov	x0, x20
100665df8:     	blr	x8
100665dfc:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100665e00:     	ldr	x20, [x8, #0x398]
100665e04:     	ldr	x0, [sp, #0x108]
100665e08:     	ldr	x1, [sp, #0xf0]
100665e0c:     	bl	0x10256fa2c <_BUILTIN_LEN>
100665e10:     	cbz	x0, 0x100665fe0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x35c8>
100665e14:     	mov	x26, x0
100665e18:     	ldr	x0, [sp, #0xb0]
100665e1c:     	mov	x1, x26
100665e20:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
100665e24:     	mov	x21, x0
100665e28:     	ldr	x8, [x26]
100665e2c:     	subs	x8, x8, #0x1
100665e30:     	str	x8, [x26]
100665e34:     	b.ne	0x100665e48 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3430>
100665e38:     	ldr	x8, [x26, #0x8]
100665e3c:     	ldr	x8, [x8, #0x30]
100665e40:     	mov	x0, x26
100665e44:     	blr	x8
100665e48:     	cbz	x21, 0x100665fe0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x35c8>
100665e4c:     	ldr	x0, [sp, #0xd8]
100665e50:     	mov	x1, x20
100665e54:     	mov	x2, x21
100665e58:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100665e5c:     	ldr	x8, [x21]
100665e60:     	subs	x8, x8, #0x1
100665e64:     	str	x8, [x21]
100665e68:     	b.ne	0x100665e7c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3464>
100665e6c:     	ldr	x8, [x21, #0x8]
100665e70:     	ldr	x8, [x8, #0x30]
100665e74:     	mov	x0, x21
100665e78:     	blr	x8
100665e7c:     	mov	x21, #0x0               ; =0
100665e80:     	mov	x20, #0x0               ; =0
100665e84:     	mov	x27, #0x0               ; =0
100665e88:     	str	xzr, [sp, #0x98]
100665e8c:     	str	xzr, [sp, #0xe8]
100665e90:     	b	0x100665210 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x27f8>
100665e94:     	bl	0x100668f58 <_module_var_accessor_backend$services$canvas_collaboration$assets$base64>
100665e98:     	cbz	x0, 0x1006673dc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x49c4>
100665e9c:     	mov	x1, x0
100665ea0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100665ea4:     	ldr	x2, [x8, #0x380]
100665ea8:     	ldr	x0, [sp, #0x108]
100665eac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100665eb0:     	mov	x21, x0
100665eb4:     	cbz	x0, 0x1006660b0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3698>
100665eb8:     	ldr	x8, [sp, #0xf0]
100665ebc:     	cbz	x8, 0x10066623c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3824>
100665ec0:     	mov	w8, #0x5d               ; =93
100665ec4:     	str	w8, [x24, #0x28]
100665ec8:     	ldr	x0, [sp, #0x108]
100665ecc:     	mov	x1, x21
100665ed0:     	ldr	x2, [sp, #0xf0]
100665ed4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100665ed8:     	mov	x27, x0
100665edc:     	ldr	x8, [x21]
100665ee0:     	subs	x8, x8, #0x1
100665ee4:     	str	x8, [x21]
100665ee8:     	b.ne	0x100665efc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x34e4>
100665eec:     	ldr	x8, [x21, #0x8]
100665ef0:     	ldr	x8, [x8, #0x30]
100665ef4:     	mov	x0, x21
100665ef8:     	blr	x8
100665efc:     	cbz	x27, 0x100665ad0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x30b8>
100665f00:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100665f04:     	ldr	x2, [x8, #0x388]
100665f08:     	ldr	x0, [sp, #0x108]
100665f0c:     	mov	x1, x27
100665f10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100665f14:     	mov	x26, x0
100665f18:     	ldr	x8, [x27]
100665f1c:     	subs	x8, x8, #0x1
100665f20:     	str	x8, [x27]
100665f24:     	b.ne	0x100665f38 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3520>
100665f28:     	ldr	x8, [x27, #0x8]
100665f2c:     	ldr	x8, [x8, #0x30]
100665f30:     	mov	x0, x27
100665f34:     	blr	x8
100665f38:     	cbz	x26, 0x100665ad0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x30b8>
100665f3c:     	mov	w8, #0x5d               ; =93
100665f40:     	str	w8, [x24, #0x28]
100665f44:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100665f48:     	ldr	x2, [x8, #0x390]
100665f4c:     	ldr	x0, [sp, #0x108]
100665f50:     	mov	x1, x26
100665f54:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100665f58:     	mov	x21, x0
100665f5c:     	ldr	x8, [x26]
100665f60:     	subs	x8, x8, #0x1
100665f64:     	str	x8, [x26]
100665f68:     	b.ne	0x100665f7c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3564>
100665f6c:     	ldr	x8, [x26, #0x8]
100665f70:     	ldr	x8, [x8, #0x30]
100665f74:     	mov	x0, x26
100665f78:     	blr	x8
100665f7c:     	cbnz	x21, 0x100665d24 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x330c>
100665f80:     	b	0x100665ad4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x30bc>
100665f84:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100665f88:     	ldr	x2, [x8, #0x120]
100665f8c:     	sub	x1, x29, #0xc0
100665f90:     	ldr	x0, [sp, #0x108]
100665f94:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100665f98:     	mov	x20, #0x0               ; =0
100665f9c:     	mov	x0, #0x0                ; =0
100665fa0:     	mov	x2, #0x0                ; =0
100665fa4:     	mov	x16, #0x0               ; =0
100665fa8:     	mov	x17, #0x0               ; =0
100665fac:     	mov	x3, #0x0                ; =0
100665fb0:     	mov	x25, #0x0               ; =0
100665fb4:     	mov	x15, #0x0               ; =0
100665fb8:     	mov	w1, #0x60               ; =96
100665fbc:     	b	0x100665100 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x26e8>
100665fc0:     	ldr	x8, [x0, #0x8]
100665fc4:     	ldr	x8, [x8, #0x30]
100665fc8:     	blr	x8
100665fcc:     	ldr	x8, [x21]
100665fd0:     	subs	x8, x8, #0x1
100665fd4:     	str	x8, [x21]
100665fd8:     	b.ne	0x100665a88 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3070>
100665fdc:     	b	0x100665cac <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3294>
100665fe0:     	ldr	x8, [sp, #0x108]
100665fe4:     	ldr	x11, [x8, #0x60]!
100665fe8:     	ldr	x10, [sp, #0x108]
100665fec:     	ldp	x9, x10, [x10, #0x68]
100665ff0:     	stp	x11, x9, [x29, #-0xc0]
100665ff4:     	stur	x10, [x29, #-0xb0]
100665ff8:     	stp	xzr, xzr, [x8, #0x8]
100665ffc:     	str	xzr, [x8]
100666000:     	ldr	x8, [sp, #0xd8]
100666004:     	ldr	x9, [x8]
100666008:     	subs	x9, x9, #0x1
10066600c:     	str	x9, [x8]
100666010:     	b.ne	0x100666024 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x360c>
100666014:     	ldr	x0, [sp, #0xd8]
100666018:     	ldr	x8, [x0, #0x8]
10066601c:     	ldr	x8, [x8, #0x30]
100666020:     	blr	x8
100666024:     	mov	x21, #0x0               ; =0
100666028:     	mov	x20, #0x0               ; =0
10066602c:     	mov	x0, #0x0                ; =0
100666030:     	mov	x2, #0x0                ; =0
100666034:     	mov	x16, #0x0               ; =0
100666038:     	b	0x1006660d8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x36c0>
10066603c:     	ldr	x9, [sp, #0x108]
100666040:     	ldr	q0, [x9, #0x60]
100666044:     	stur	q0, [x29, #-0xc0]
100666048:     	ldr	x8, [x9, #0x70]
10066604c:     	stur	x8, [x29, #-0xb0]
100666050:     	stp	xzr, xzr, [x9, #0x68]
100666054:     	str	xzr, [x9, #0x60]
100666058:     	ldr	x8, [x20]
10066605c:     	subs	x8, x8, #0x1
100666060:     	str	x8, [x20]
100666064:     	b.ne	0x100666418 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a00>
100666068:     	ldr	x8, [x20, #0x8]
10066606c:     	ldr	x8, [x8, #0x30]
100666070:     	mov	x0, x20
100666074:     	blr	x8
100666078:     	b	0x100666418 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a00>
10066607c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100666080:     	ldr	x2, [x8, #0x120]
100666084:     	sub	x1, x29, #0xc0
100666088:     	ldr	x0, [sp, #0x108]
10066608c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100666090:     	mov	x20, #0x0               ; =0
100666094:     	mov	x0, #0x0                ; =0
100666098:     	mov	x2, #0x0                ; =0
10066609c:     	mov	x16, #0x0               ; =0
1006660a0:     	mov	x17, #0x0               ; =0
1006660a4:     	mov	x3, #0x0                ; =0
1006660a8:     	mov	x25, #0x0               ; =0
1006660ac:     	b	0x10066409c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1684>
1006660b0:     	mov	x20, #0x0               ; =0
1006660b4:     	mov	x2, #0x0                ; =0
1006660b8:     	mov	x16, #0x0               ; =0
1006660bc:     	ldr	x9, [sp, #0x108]
1006660c0:     	ldr	q0, [x9, #0x60]
1006660c4:     	stur	q0, [x29, #-0xc0]
1006660c8:     	ldr	x8, [x9, #0x70]
1006660cc:     	stur	x8, [x29, #-0xb0]
1006660d0:     	stp	xzr, xzr, [x9, #0x68]
1006660d4:     	str	xzr, [x9, #0x60]
1006660d8:     	mov	w1, #0x5d               ; =93
1006660dc:     	ldp	x12, x9, [sp, #0xc8]
1006660e0:     	mov	x10, x28
1006660e4:     	ldr	x11, [sp, #0xe0]
1006660e8:     	ldp	x14, x13, [sp, #0xa0]
1006660ec:     	ldr	x15, [sp, #0xb0]
1006660f0:     	ldr	x17, [sp, #0xf0]
1006660f4:     	b	0x1006662d8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x38c0>
1006660f8:     	ldr	x8, [x21, #0x8]
1006660fc:     	ldr	x8, [x8, #0x30]
100666100:     	mov	x0, x21
100666104:     	blr	x8
100666108:     	ldr	x8, [sp, #0xe8]
10066610c:     	ldr	x8, [x8]
100666110:     	cbnz	x8, 0x100664e5c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2444>
100666114:     	ldr	x0, [sp, #0xe8]
100666118:     	ldr	x8, [x0, #0x8]
10066611c:     	ldr	x8, [x8, #0x30]
100666120:     	blr	x8
100666124:     	ldr	x8, [sp, #0xb0]
100666128:     	ldr	x8, [x8]
10066612c:     	cbnz	x8, 0x100664e68 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2450>
100666130:     	ldr	x0, [sp, #0xb0]
100666134:     	ldr	x8, [x0, #0x8]
100666138:     	ldr	x8, [x8, #0x30]
10066613c:     	blr	x8
100666140:     	ldr	x8, [sp, #0x98]
100666144:     	ldr	x8, [x8]
100666148:     	cbnz	x8, 0x100664e74 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x245c>
10066614c:     	ldr	x0, [sp, #0x98]
100666150:     	ldr	x8, [x0, #0x8]
100666154:     	ldr	x8, [x8, #0x30]
100666158:     	blr	x8
10066615c:     	bl	0x100660be0 <_module_var_accessor_backend$services$canvas_collaboration$assets$validate_media>
100666160:     	cbnz	x0, 0x100664e7c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2464>
100666164:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100666168:     	ldr	x2, [x8, #0x238]
10066616c:     	sub	x1, x29, #0xc0
100666170:     	ldr	x0, [sp, #0x108]
100666174:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100666178:     	mov	x21, #0x0               ; =0
10066617c:     	mov	x20, #0x0               ; =0
100666180:     	mov	x0, #0x0                ; =0
100666184:     	mov	x17, #0x0               ; =0
100666188:     	mov	x3, #0x0                ; =0
10066618c:     	mov	x25, #0x0               ; =0
100666190:     	b	0x1006661c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x37ac>
100666194:     	mov	x21, #0x0               ; =0
100666198:     	mov	x20, #0x0               ; =0
10066619c:     	mov	x17, #0x0               ; =0
1006661a0:     	mov	x3, #0x0                ; =0
1006661a4:     	mov	x25, #0x0               ; =0
1006661a8:     	ldr	x9, [sp, #0x108]
1006661ac:     	ldr	q0, [x9, #0x60]
1006661b0:     	stur	q0, [x29, #-0xc0]
1006661b4:     	ldr	x8, [x9, #0x70]
1006661b8:     	stur	x8, [x29, #-0xb0]
1006661bc:     	stp	xzr, xzr, [x9, #0x68]
1006661c0:     	str	xzr, [x9, #0x60]
1006661c4:     	mov	w1, #0x66               ; =102
1006661c8:     	ldp	x12, x9, [sp, #0xc8]
1006661cc:     	mov	x10, x28
1006661d0:     	ldp	x11, x16, [sp, #0xe0]
1006661d4:     	ldp	x14, x13, [sp, #0xa0]
1006661d8:     	ldr	x15, [sp, #0xb0]
1006661dc:     	ldr	x2, [sp, #0x98]
1006661e0:     	b	0x100662e6c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x454>
1006661e4:     	ldr	x27, [sp, #0xf0]
1006661e8:     	ldr	x8, [x27]
1006661ec:     	add	x8, x8, #0x1
1006661f0:     	str	x8, [x27]
1006661f4:     	ldr	x8, [x23]
1006661f8:     	subs	x8, x8, #0x1
1006661fc:     	str	x8, [x23]
100666200:     	b.ne	0x100666214 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x37fc>
100666204:     	mov	x0, x23
100666208:     	ldr	x8, [x23, #0x8]
10066620c:     	ldr	x8, [x8, #0x30]
100666210:     	blr	x8
100666214:     	ldr	x9, [sp, #0xf0]
100666218:     	ldr	x8, [x9]
10066621c:     	subs	x8, x8, #0x1
100666220:     	str	x8, [x9]
100666224:     	b.ne	0x100664980 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1f68>
100666228:     	ldr	x0, [sp, #0xf0]
10066622c:     	ldr	x8, [x0, #0x8]
100666230:     	ldr	x8, [x8, #0x30]
100666234:     	blr	x8
100666238:     	b	0x100664980 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x1f68>
10066623c:     	ldr	x8, [x21]
100666240:     	subs	x8, x8, #0x1
100666244:     	str	x8, [x21]
100666248:     	b.ne	0x10066625c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3844>
10066624c:     	ldr	x8, [x21, #0x8]
100666250:     	ldr	x8, [x8, #0x30]
100666254:     	mov	x0, x21
100666258:     	blr	x8
10066625c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100666260:     	ldr	x2, [x8, #0x370]
100666264:     	sub	x1, x29, #0xc0
100666268:     	ldr	x0, [sp, #0x108]
10066626c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100666270:     	ldur	x8, [x29, #-0xc0]
100666274:     	cmp	x8, x22
100666278:     	b.eq	0x100666298 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3880>
10066627c:     	cbz	x8, 0x100666298 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3880>
100666280:     	sub	x8, x29, #0xc0
100666284:     	sub	x1, x29, #0xc0
100666288:     	orr	x2, x8, #0x8
10066628c:     	add	x3, x8, #0x10
100666290:     	ldr	x0, [sp, #0x108]
100666294:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100666298:     	ldur	x1, [x29, #-0xb8]
10066629c:     	ldr	x8, [sp, #0x108]
1006662a0:     	ldr	x0, [x8, #0x140]
1006662a4:     	bl	0x10065e798 <_CHAIN_EXCEPTION>
1006662a8:     	mov	x21, #0x0               ; =0
1006662ac:     	mov	x20, #0x0               ; =0
1006662b0:     	mov	x0, #0x0                ; =0
1006662b4:     	mov	x2, #0x0                ; =0
1006662b8:     	mov	x16, #0x0               ; =0
1006662bc:     	mov	x17, #0x0               ; =0
1006662c0:     	mov	w1, #0x5d               ; =93
1006662c4:     	ldp	x12, x9, [sp, #0xc8]
1006662c8:     	mov	x10, x28
1006662cc:     	ldr	x11, [sp, #0xe0]
1006662d0:     	ldp	x14, x13, [sp, #0xa0]
1006662d4:     	ldr	x15, [sp, #0xb0]
1006662d8:     	ldr	x25, [sp, #0xf8]
1006662dc:     	mov	x3, x23
1006662e0:     	b	0x100662e6c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x454>
1006662e4:     	bl	0x100668f58 <_module_var_accessor_backend$services$canvas_collaboration$assets$base64>
1006662e8:     	cbz	x0, 0x100667630 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4c18>
1006662ec:     	mov	x1, x0
1006662f0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006662f4:     	ldr	x2, [x8, #0x3f0]
1006662f8:     	ldr	x0, [sp, #0x108]
1006662fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100666300:     	cbz	x0, 0x100666498 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a80>
100666304:     	mov	x20, x0
100666308:     	ldr	x2, [x26, #0x160]
10066630c:     	ldr	x0, [sp, #0x108]
100666310:     	mov	x1, x19
100666314:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100666318:     	cbz	x0, 0x100666420 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a08>
10066631c:     	mov	x23, x0
100666320:     	mov	w8, #0x68               ; =104
100666324:     	str	w8, [x24, #0x28]
100666328:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066632c:     	ldr	x2, [x8, #0x3f8]
100666330:     	ldr	x0, [sp, #0x108]
100666334:     	mov	x1, x23
100666338:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10066633c:     	mov	x21, x0
100666340:     	ldr	x8, [x23]
100666344:     	subs	x8, x8, #0x1
100666348:     	str	x8, [x23]
10066634c:     	b.ne	0x100666360 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3948>
100666350:     	ldr	x8, [x23, #0x8]
100666354:     	ldr	x8, [x8, #0x30]
100666358:     	mov	x0, x23
10066635c:     	blr	x8
100666360:     	cbz	x21, 0x100666420 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a08>
100666364:     	mov	w8, #0x68               ; =104
100666368:     	str	w8, [x24, #0x28]
10066636c:     	stur	x21, [x29, #-0xa0]
100666370:     	adrp	x9, 0x1025fb000 <__MergedGlobals.98+0x20>
100666374:     	add	x9, x9, #0x2e8
100666378:     	ldr	x8, [x9]
10066637c:     	ldr	x4, [x9, #0x118]
100666380:     	sub	x2, x29, #0xa0
100666384:     	add	x3, x8, #0x18
100666388:     	ldr	x0, [sp, #0x108]
10066638c:     	mov	x1, x20
100666390:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100666394:     	str	x0, [sp, #0xf0]
100666398:     	ldr	x8, [x20]
10066639c:     	subs	x8, x8, #0x1
1006663a0:     	str	x8, [x20]
1006663a4:     	b.eq	0x100666460 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a48>
1006663a8:     	ldr	x8, [x21]
1006663ac:     	subs	x8, x8, #0x1
1006663b0:     	str	x8, [x21]
1006663b4:     	b.eq	0x100666480 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a68>
1006663b8:     	ldr	x8, [sp, #0xf0]
1006663bc:     	cbnz	x8, 0x100666684 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3c6c>
1006663c0:     	b	0x100666498 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a80>
1006663c4:     	ldr	x8, [x20, #0x8]
1006663c8:     	ldr	x8, [x8, #0x30]
1006663cc:     	mov	x0, x20
1006663d0:     	blr	x8
1006663d4:     	ldr	x8, [x26]
1006663d8:     	subs	x8, x8, #0x1
1006663dc:     	str	x8, [x26]
1006663e0:     	b.ne	0x100664aec <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x20d4>
1006663e4:     	ldr	x8, [x26, #0x8]
1006663e8:     	ldr	x8, [x8, #0x30]
1006663ec:     	mov	x0, x26
1006663f0:     	blr	x8
1006663f4:     	ldr	x8, [sp, #0xf0]
1006663f8:     	cbnz	x8, 0x100664af4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x20dc>
1006663fc:     	ldr	x9, [sp, #0x108]
100666400:     	ldr	q0, [x9, #0x60]
100666404:     	stur	q0, [x29, #-0xc0]
100666408:     	ldr	x8, [x9, #0x70]
10066640c:     	stur	x8, [x29, #-0xb0]
100666410:     	stp	xzr, xzr, [x9, #0x68]
100666414:     	str	xzr, [x9, #0x60]
100666418:     	mov	w1, #0x5c               ; =92
10066641c:     	b	0x100665750 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2d38>
100666420:     	ldr	x9, [sp, #0x108]
100666424:     	ldr	q0, [x9, #0x60]
100666428:     	stur	q0, [x29, #-0xc0]
10066642c:     	ldr	x8, [x9, #0x70]
100666430:     	stur	x8, [x29, #-0xb0]
100666434:     	stp	xzr, xzr, [x9, #0x68]
100666438:     	str	xzr, [x9, #0x60]
10066643c:     	ldr	x8, [x20]
100666440:     	subs	x8, x8, #0x1
100666444:     	str	x8, [x20]
100666448:     	b.ne	0x1006664b4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a9c>
10066644c:     	ldr	x8, [x20, #0x8]
100666450:     	ldr	x8, [x8, #0x30]
100666454:     	mov	x0, x20
100666458:     	blr	x8
10066645c:     	b	0x1006664b4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a9c>
100666460:     	ldr	x8, [x20, #0x8]
100666464:     	ldr	x8, [x8, #0x30]
100666468:     	mov	x0, x20
10066646c:     	blr	x8
100666470:     	ldr	x8, [x21]
100666474:     	subs	x8, x8, #0x1
100666478:     	str	x8, [x21]
10066647c:     	b.ne	0x1006663b8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x39a0>
100666480:     	ldr	x8, [x21, #0x8]
100666484:     	ldr	x8, [x8, #0x30]
100666488:     	mov	x0, x21
10066648c:     	blr	x8
100666490:     	ldr	x8, [sp, #0xf0]
100666494:     	cbnz	x8, 0x100666684 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3c6c>
100666498:     	ldr	x9, [sp, #0x108]
10066649c:     	ldr	q0, [x9, #0x60]
1006664a0:     	stur	q0, [x29, #-0xc0]
1006664a4:     	ldr	x8, [x9, #0x70]
1006664a8:     	stur	x8, [x29, #-0xb0]
1006664ac:     	stp	xzr, xzr, [x9, #0x68]
1006664b0:     	str	xzr, [x9, #0x60]
1006664b4:     	ldur	q0, [x29, #-0xc0]
1006664b8:     	stur	q0, [x29, #-0xe0]
1006664bc:     	ldur	x8, [x29, #-0xb0]
1006664c0:     	stur	x8, [x29, #-0xd0]
1006664c4:     	stp	xzr, xzr, [x29, #-0xb8]
1006664c8:     	stur	xzr, [x29, #-0xc0]
1006664cc:     	ldr	x8, [sp, #0x108]
1006664d0:     	ldr	x21, [x8, #0x140]
1006664d4:     	cbz	x21, 0x1006664e4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3acc>
1006664d8:     	ldr	x8, [x21]
1006664dc:     	add	x8, x8, #0x1
1006664e0:     	str	x8, [x21]
1006664e4:     	ldur	x23, [x29, #-0xd0]
1006664e8:     	mov	x0, x24
1006664ec:     	mov	w1, #0x68               ; =104
1006664f0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006664f4:     	mov	x20, x0
1006664f8:     	cbz	x23, 0x10066650c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3af4>
1006664fc:     	str	x23, [x20, #0x10]
100666500:     	ldr	x8, [x23]
100666504:     	add	x8, x8, #0x1
100666508:     	str	x8, [x23]
10066650c:     	ldur	x0, [x29, #-0xd0]
100666510:     	cbz	x0, 0x100666530 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3b18>
100666514:     	ldr	x8, [x0]
100666518:     	subs	x8, x8, #0x1
10066651c:     	str	x8, [x0]
100666520:     	b.ne	0x100666530 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3b18>
100666524:     	ldr	x8, [x0, #0x8]
100666528:     	ldr	x8, [x8, #0x30]
10066652c:     	blr	x8
100666530:     	stur	x20, [x29, #-0xd0]
100666534:     	sub	x1, x29, #0xe0
100666538:     	ldr	x20, [sp, #0x108]
10066653c:     	mov	x0, x20
100666540:     	bl	0x10065e868 <_PUBLISH_CURRENT_EXCEPTION>
100666544:     	ldr	x8, [x20, #0x140]
100666548:     	ldr	x1, [x8, #0x8]
10066654c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100666550:     	ldr	x2, [x8, #0x408]
100666554:     	mov	x0, x20
100666558:     	bl	0x10065e9a8 <_EXCEPTION_MATCH_BOOL>
10066655c:     	cbz	w0, 0x10066658c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3b74>
100666560:     	cmn	w0, #0x1
100666564:     	b.ne	0x100666644 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3c2c>
100666568:     	ldr	x9, [sp, #0x108]
10066656c:     	ldr	q0, [x9, #0x60]
100666570:     	stur	q0, [x29, #-0xc0]
100666574:     	ldr	x8, [x9, #0x70]
100666578:     	stur	x8, [x29, #-0xb0]
10066657c:     	stp	xzr, xzr, [x9, #0x68]
100666580:     	str	xzr, [x9, #0x60]
100666584:     	mov	w26, #0x69              ; =105
100666588:     	b	0x1006665bc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3ba4>
10066658c:     	sub	x1, x29, #0xc0
100666590:     	ldr	x0, [sp, #0x108]
100666594:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100666598:     	tbz	w0, #0x0, 0x1006675b4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4b9c>
10066659c:     	mov	w26, #0x0               ; =0
1006665a0:     	ldur	x8, [x29, #-0xb0]
1006665a4:     	cbz	x8, 0x1006665bc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3ba4>
1006665a8:     	ldr	x9, [x8, #0x18]
1006665ac:     	cmp	x9, x24
1006665b0:     	b.ne	0x1006665bc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3ba4>
1006665b4:     	ldr	w8, [x8, #0x24]
1006665b8:     	str	w8, [x24, #0x28]
1006665bc:     	ldur	q0, [x29, #-0xc0]
1006665c0:     	stur	q0, [x29, #-0xa0]
1006665c4:     	ldur	x8, [x29, #-0xb0]
1006665c8:     	stur	x8, [x29, #-0x90]
1006665cc:     	stp	xzr, xzr, [x29, #-0xb8]
1006665d0:     	stur	xzr, [x29, #-0xc0]
1006665d4:     	ldr	x8, [sp, #0x108]
1006665d8:     	ldr	x0, [x8, #0x140]
1006665dc:     	str	x21, [x8, #0x140]
1006665e0:     	cbz	x0, 0x100666600 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3be8>
1006665e4:     	ldr	x8, [x0]
1006665e8:     	subs	x8, x8, #0x1
1006665ec:     	str	x8, [x0]
1006665f0:     	b.ne	0x100666600 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3be8>
1006665f4:     	ldr	x8, [x0, #0x8]
1006665f8:     	ldr	x8, [x8, #0x30]
1006665fc:     	blr	x8
100666600:     	mov	x21, #0x0               ; =0
100666604:     	mov	x20, #0x0               ; =0
100666608:     	mov	x0, #0x0                ; =0
10066660c:     	mov	x17, #0x0               ; =0
100666610:     	mov	x3, #0x0                ; =0
100666614:     	mov	x25, #0x0               ; =0
100666618:     	ldur	q0, [x29, #-0xa0]
10066661c:     	stur	q0, [x29, #-0xc0]
100666620:     	ldur	x8, [x29, #-0x90]
100666624:     	stur	x8, [x29, #-0xb0]
100666628:     	ldp	x12, x9, [sp, #0xc8]
10066662c:     	mov	x10, x28
100666630:     	ldp	x11, x16, [sp, #0xe0]
100666634:     	ldp	x14, x13, [sp, #0xa0]
100666638:     	ldr	x15, [sp, #0xb0]
10066663c:     	ldr	x2, [sp, #0x98]
100666640:     	b	0x100665a0c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2ff4>
100666644:     	ldr	x9, [x26, #0x50]
100666648:     	ldr	x8, [x9]
10066664c:     	add	x8, x8, #0x1
100666650:     	str	x9, [sp, #0xf0]
100666654:     	str	x8, [x9]
100666658:     	ldr	x8, [sp, #0x108]
10066665c:     	ldr	x0, [x8, #0x140]
100666660:     	str	x21, [x8, #0x140]
100666664:     	cbz	x0, 0x100666684 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3c6c>
100666668:     	ldr	x8, [x0]
10066666c:     	subs	x8, x8, #0x1
100666670:     	str	x8, [x0]
100666674:     	b.ne	0x100666684 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3c6c>
100666678:     	ldr	x8, [x0, #0x8]
10066667c:     	ldr	x8, [x8, #0x30]
100666680:     	blr	x8
100666684:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
100666688:     	mov	x20, x0
10066668c:     	cbz	x0, 0x100667598 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4b80>
100666690:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100666694:     	ldr	x1, [x1, #0x238]
100666698:     	ldr	x0, [sp, #0xb0]
10066669c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006666a0:     	cmn	w0, #0x1
1006666a4:     	b.eq	0x1006666d0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cb8>
1006666a8:     	cmp	w0, #0x0
1006666ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006666b0:     	ldr	x8, [x8, #0x3a0]
1006666b4:     	csel	x21, x27, x8, eq
1006666b8:     	mov	x0, x21
1006666bc:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
1006666c0:     	cmp	w0, #0x1
1006666c4:     	b.eq	0x100666724 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3d0c>
1006666c8:     	cmn	w0, #0x1
1006666cc:     	b.ne	0x1006667e8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3dd0>
1006666d0:     	mov	x21, #0x0               ; =0
1006666d4:     	mov	x20, #0x0               ; =0
1006666d8:     	mov	x0, #0x0                ; =0
1006666dc:     	mov	x3, #0x0                ; =0
1006666e0:     	mov	x25, #0x0               ; =0
1006666e4:     	ldr	x9, [sp, #0x108]
1006666e8:     	ldr	q0, [x9, #0x60]
1006666ec:     	stur	q0, [x29, #-0xc0]
1006666f0:     	ldr	x8, [x9, #0x70]
1006666f4:     	stur	x8, [x29, #-0xb0]
1006666f8:     	stp	xzr, xzr, [x9, #0x68]
1006666fc:     	str	xzr, [x9, #0x60]
100666700:     	mov	w1, #0x6b               ; =107
100666704:     	ldp	x12, x9, [sp, #0xc8]
100666708:     	mov	x10, x28
10066670c:     	ldp	x11, x16, [sp, #0xe0]
100666710:     	ldp	x14, x13, [sp, #0xa0]
100666714:     	ldr	x15, [sp, #0xb0]
100666718:     	ldr	x2, [sp, #0x98]
10066671c:     	ldr	x17, [sp, #0xf0]
100666720:     	b	0x100662e6c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x454>
100666724:     	ldr	x1, [sp, #0xb0]
100666728:     	ldr	x8, [x1]
10066672c:     	add	x8, x8, #0x1
100666730:     	str	x8, [x1]
100666734:     	ldr	x0, [x26, #0x10]
100666738:     	bl	0x10243412c <_RICH_COMPARE_LE_OBJECT_LONG_OBJECT>
10066673c:     	mov	x23, x0
100666740:     	cbz	x0, 0x10066676c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3d54>
100666744:     	mov	x0, x23
100666748:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
10066674c:     	cbz	w0, 0x100666b54 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x413c>
100666750:     	cmn	w0, #0x1
100666754:     	b.eq	0x10066676c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3d54>
100666758:     	ldr	x0, [sp, #0xb0]
10066675c:     	ldr	x1, [sp, #0xe8]
100666760:     	bl	0x10243582c <_RICH_COMPARE_LT_OBJECT_OBJECT_OBJECT>
100666764:     	mov	x21, x0
100666768:     	cbnz	x0, 0x100666b64 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x414c>
10066676c:     	ldr	x8, [sp, #0x108]
100666770:     	ldr	x11, [x8, #0x60]!
100666774:     	ldr	x10, [sp, #0x108]
100666778:     	ldp	x9, x10, [x10, #0x68]
10066677c:     	stp	xzr, xzr, [x8, #0x8]
100666780:     	str	xzr, [x8]
100666784:     	stur	x10, [x29, #-0x90]
100666788:     	stp	x11, x9, [x29, #-0xc0]
10066678c:     	ldur	q0, [x29, #-0xc0]
100666790:     	stur	q0, [x29, #-0xa0]
100666794:     	stp	xzr, xzr, [x29, #-0xb8]
100666798:     	stur	xzr, [x29, #-0xc0]
10066679c:     	ldr	x9, [sp, #0xb0]
1006667a0:     	ldr	x8, [x9]
1006667a4:     	subs	x8, x8, #0x1
1006667a8:     	str	x8, [x9]
1006667ac:     	b.ne	0x1006667c0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3da8>
1006667b0:     	ldr	x0, [sp, #0xb0]
1006667b4:     	ldr	x8, [x0, #0x8]
1006667b8:     	ldr	x8, [x8, #0x30]
1006667bc:     	blr	x8
1006667c0:     	cbz	x23, 0x100666da0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4388>
1006667c4:     	ldr	x8, [x23]
1006667c8:     	subs	x8, x8, #0x1
1006667cc:     	str	x8, [x23]
1006667d0:     	b.ne	0x100666da0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4388>
1006667d4:     	ldr	x8, [x23, #0x8]
1006667d8:     	ldr	x8, [x8, #0x30]
1006667dc:     	mov	x0, x23
1006667e0:     	blr	x8
1006667e4:     	b	0x100666da0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4388>
1006667e8:     	ldr	x8, [x21]
1006667ec:     	add	x8, x8, #0x1
1006667f0:     	str	x8, [x21]
1006667f4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006667f8:     	add	x8, x8, #0x348
1006667fc:     	ldr	x9, [x8]
100666800:     	ldr	x8, [x8, #0xc8]
100666804:     	mov	w10, #0x6b              ; =107
100666808:     	str	w10, [x24, #0x28]
10066680c:     	stp	x21, x9, [x29, #-0xa0]
100666810:     	stur	x8, [x29, #-0x90]
100666814:     	sub	x2, x29, #0xa0
100666818:     	ldr	x0, [sp, #0x108]
10066681c:     	mov	x1, x20
100666820:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100666824:     	mov	x20, x0
100666828:     	ldr	x8, [x21]
10066682c:     	subs	x8, x8, #0x1
100666830:     	str	x8, [x21]
100666834:     	b.ne	0x100666848 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3e30>
100666838:     	ldr	x8, [x21, #0x8]
10066683c:     	ldr	x8, [x8, #0x30]
100666840:     	mov	x0, x21
100666844:     	blr	x8
100666848:     	cbz	x20, 0x100666b1c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4104>
10066684c:     	ldr	x8, [x20]
100666850:     	subs	x8, x8, #0x1
100666854:     	str	x8, [x20]
100666858:     	b.ne	0x10066686c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3e54>
10066685c:     	ldr	x8, [x20, #0x8]
100666860:     	ldr	x8, [x8, #0x30]
100666864:     	mov	x0, x20
100666868:     	blr	x8
10066686c:     	ldr	x0, [sp, #0x108]
100666870:     	ldr	x1, [sp, #0xa8]
100666874:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100666878:     	mov	x20, x0
10066687c:     	cbz	x0, 0x100666b24 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x410c>
100666880:     	mov	x0, x20
100666884:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100666888:     	cmn	w0, #0x1
10066688c:     	b.eq	0x100666b9c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4184>
100666890:     	mov	x21, x0
100666894:     	ldr	x8, [x20]
100666898:     	subs	x8, x8, #0x1
10066689c:     	str	x8, [x20]
1006668a0:     	b.ne	0x1006668b4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3e9c>
1006668a4:     	ldr	x8, [x20, #0x8]
1006668a8:     	ldr	x8, [x8, #0x30]
1006668ac:     	mov	x0, x20
1006668b0:     	blr	x8
1006668b4:     	cbz	w21, 0x100666ed4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x44bc>
1006668b8:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
1006668bc:     	mov	x1, x0
1006668c0:     	mov	w8, #0x6d               ; =109
1006668c4:     	str	w8, [x24, #0x28]
1006668c8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006668cc:     	ldr	x2, [x8, #0x3b0]
1006668d0:     	ldr	x0, [sp, #0x108]
1006668d4:     	ldr	x3, [sp, #0xa8]
1006668d8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006668dc:     	mov	x21, x0
1006668e0:     	cbz	x0, 0x100666e24 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x440c>
1006668e4:     	mov	x0, x21
1006668e8:     	ldr	x1, [sp, #0xe8]
1006668ec:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
1006668f0:     	mov	x20, x0
1006668f4:     	ldr	x8, [x21]
1006668f8:     	subs	x8, x8, #0x1
1006668fc:     	str	x8, [x21]
100666900:     	b.ne	0x100666914 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3efc>
100666904:     	ldr	x8, [x21, #0x8]
100666908:     	ldr	x8, [x8, #0x30]
10066690c:     	mov	x0, x21
100666910:     	blr	x8
100666914:     	cmp	w20, #0x1
100666918:     	b.eq	0x100666dc8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x43b0>
10066691c:     	cmn	w20, #0x1
100666920:     	b.eq	0x100666d68 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4350>
100666924:     	cmp	w20, #0x1
100666928:     	b.ne	0x100666e54 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x443c>
10066692c:     	adrp	x25, 0x1025fb000 <__MergedGlobals.98+0x20>
100666930:     	add	x25, x25, #0x1b8
100666934:     	ldr	x21, [x25, #0x260]
100666938:     	ldr	x23, [sp, #0x108]
10066693c:     	mov	x0, x23
100666940:     	mov	w1, #0x4                ; =4
100666944:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100666948:     	mov	x20, x0
10066694c:     	ldp	x10, x9, [sp, #0xe0]
100666950:     	ldr	x8, [x10]
100666954:     	add	x8, x8, #0x1
100666958:     	str	x8, [x10]
10066695c:     	str	x10, [x0, #0x18]
100666960:     	ldr	x8, [x28]
100666964:     	add	x8, x8, #0x1
100666968:     	str	x8, [x28]
10066696c:     	str	x28, [x0, #0x20]
100666970:     	ldr	x8, [x9]
100666974:     	add	x8, x8, #0x1
100666978:     	str	x8, [x9]
10066697c:     	str	x9, [x0, #0x28]
100666980:     	ldr	x9, [sp, #0x98]
100666984:     	ldr	x8, [x9]
100666988:     	add	x8, x8, #0x1
10066698c:     	str	x8, [x9]
100666990:     	str	x9, [x0, #0x30]
100666994:     	mov	w8, #0x6e               ; =110
100666998:     	str	w8, [x24, #0x28]
10066699c:     	stp	x21, x0, [x29, #-0xa0]
1006669a0:     	ldr	x2, [x25]
1006669a4:     	sub	x3, x29, #0xa0
1006669a8:     	mov	x0, x23
1006669ac:     	ldr	x1, [sp, #0xb8]
1006669b0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1006669b4:     	mov	x21, x0
1006669b8:     	ldr	x8, [x20]
1006669bc:     	subs	x8, x8, #0x1
1006669c0:     	str	x8, [x20]
1006669c4:     	b.ne	0x1006669d8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3fc0>
1006669c8:     	ldr	x8, [x20, #0x8]
1006669cc:     	ldr	x8, [x8, #0x30]
1006669d0:     	mov	x0, x20
1006669d4:     	blr	x8
1006669d8:     	cbz	x21, 0x1006673f4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x49dc>
1006669dc:     	ldr	x8, [x21]
1006669e0:     	subs	x8, x8, #0x1
1006669e4:     	str	x8, [x21]
1006669e8:     	b.ne	0x1006669fc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3fe4>
1006669ec:     	ldr	x8, [x21, #0x8]
1006669f0:     	ldr	x8, [x8, #0x30]
1006669f4:     	mov	x0, x21
1006669f8:     	blr	x8
1006669fc:     	ldr	x0, [sp, #0x108]
100666a00:     	ldr	x1, [sp, #0xc8]
100666a04:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100666a08:     	mov	x20, x0
100666a0c:     	cbz	x0, 0x100667430 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4a18>
100666a10:     	mov	x0, x20
100666a14:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100666a18:     	cmn	w0, #0x1
100666a1c:     	b.eq	0x1006674d8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4ac0>
100666a20:     	mov	x21, x0
100666a24:     	ldr	x8, [x20]
100666a28:     	subs	x8, x8, #0x1
100666a2c:     	str	x8, [x20]
100666a30:     	b.ne	0x100666a44 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x402c>
100666a34:     	ldr	x8, [x20, #0x8]
100666a38:     	ldr	x8, [x8, #0x30]
100666a3c:     	mov	x0, x20
100666a40:     	blr	x8
100666a44:     	cbz	w21, 0x100666ac8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x40b0>
100666a48:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100666a4c:     	mov	x1, x0
100666a50:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100666a54:     	ldr	x2, [x8, #0x420]
100666a58:     	ldr	x0, [sp, #0x108]
100666a5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100666a60:     	mov	x21, x0
100666a64:     	cbz	x0, 0x1006675f4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4bdc>
100666a68:     	mov	w8, #0x70               ; =112
100666a6c:     	str	w8, [x24, #0x28]
100666a70:     	ldr	x0, [sp, #0x108]
100666a74:     	mov	x1, x21
100666a78:     	ldr	x2, [sp, #0xc8]
100666a7c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100666a80:     	mov	x20, x0
100666a84:     	ldr	x8, [x21]
100666a88:     	subs	x8, x8, #0x1
100666a8c:     	str	x8, [x21]
100666a90:     	b.ne	0x100666aa4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x408c>
100666a94:     	ldr	x8, [x21, #0x8]
100666a98:     	ldr	x8, [x8, #0x30]
100666a9c:     	mov	x0, x21
100666aa0:     	blr	x8
100666aa4:     	cbz	x20, 0x1006675fc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4be4>
100666aa8:     	ldr	x8, [x20]
100666aac:     	subs	x8, x8, #0x1
100666ab0:     	str	x8, [x20]
100666ab4:     	b.ne	0x100666ac8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x40b0>
100666ab8:     	ldr	x8, [x20, #0x8]
100666abc:     	ldr	x8, [x8, #0x30]
100666ac0:     	mov	x0, x20
100666ac4:     	blr	x8
100666ac8:     	adrp	x23, 0x1025fb000 <__MergedGlobals.98+0x20>
100666acc:     	add	x23, x23, #0x398
100666ad0:     	ldr	x20, [x23, #0x10]
100666ad4:     	mov	w0, #0x2                ; =2
100666ad8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100666adc:     	mov	x21, x0
100666ae0:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100666ae4:     	ldr	x2, [x2, #0x3a0]
100666ae8:     	mov	x1, x20
100666aec:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100666af0:     	ldr	x1, [x23]
100666af4:     	str	x21, [sp, #0xd8]
100666af8:     	mov	x0, x21
100666afc:     	ldr	x2, [sp, #0xe8]
100666b00:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100666b04:     	mov	x21, #0x0               ; =0
100666b08:     	mov	x20, #0x0               ; =0
100666b0c:     	mov	x27, #0x0               ; =0
100666b10:     	mov	x23, #0x0               ; =0
100666b14:     	str	xzr, [sp, #0xf8]
100666b18:     	b	0x100665210 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x27f8>
100666b1c:     	mov	x21, #0x0               ; =0
100666b20:     	b	0x1006666d8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cc0>
100666b24:     	mov	x21, #0x0               ; =0
100666b28:     	mov	x3, #0x0                ; =0
100666b2c:     	mov	x25, #0x0               ; =0
100666b30:     	ldr	x9, [sp, #0x108]
100666b34:     	ldr	q0, [x9, #0x60]
100666b38:     	stur	q0, [x29, #-0xc0]
100666b3c:     	ldr	x8, [x9, #0x70]
100666b40:     	stur	x8, [x29, #-0xb0]
100666b44:     	stp	xzr, xzr, [x9, #0x68]
100666b48:     	str	xzr, [x9, #0x60]
100666b4c:     	mov	w1, #0x6c               ; =108
100666b50:     	b	0x100666704 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cec>
100666b54:     	ldr	x8, [x23]
100666b58:     	add	x8, x8, #0x1
100666b5c:     	str	x8, [x23]
100666b60:     	mov	x21, x23
100666b64:     	ldr	x9, [sp, #0xb0]
100666b68:     	ldr	x8, [x9]
100666b6c:     	subs	x8, x8, #0x1
100666b70:     	str	x8, [x9]
100666b74:     	b.eq	0x100666bf4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x41dc>
100666b78:     	ldr	x8, [x23]
100666b7c:     	subs	x8, x8, #0x1
100666b80:     	str	x8, [x23]
100666b84:     	b.eq	0x100666c14 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x41fc>
100666b88:     	mov	x0, x21
100666b8c:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100666b90:     	cmn	w0, #0x1
100666b94:     	b.ne	0x100666c34 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x421c>
100666b98:     	b	0x1006670c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x46ac>
100666b9c:     	ldr	x9, [sp, #0x108]
100666ba0:     	ldr	q0, [x9, #0x60]
100666ba4:     	stur	q0, [x29, #-0xc0]
100666ba8:     	ldr	x8, [x9, #0x70]
100666bac:     	stur	x8, [x29, #-0xb0]
100666bb0:     	stp	xzr, xzr, [x9, #0x68]
100666bb4:     	str	xzr, [x9, #0x60]
100666bb8:     	ldr	x8, [x20]
100666bbc:     	subs	x8, x8, #0x1
100666bc0:     	str	x8, [x20]
100666bc4:     	b.ne	0x100666bd8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x41c0>
100666bc8:     	ldr	x8, [x20, #0x8]
100666bcc:     	ldr	x8, [x8, #0x30]
100666bd0:     	mov	x0, x20
100666bd4:     	blr	x8
100666bd8:     	mov	x21, #0x0               ; =0
100666bdc:     	mov	x20, #0x0               ; =0
100666be0:     	mov	x0, #0x0                ; =0
100666be4:     	mov	x3, #0x0                ; =0
100666be8:     	mov	x25, #0x0               ; =0
100666bec:     	mov	w1, #0x6c               ; =108
100666bf0:     	b	0x100666704 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cec>
100666bf4:     	ldr	x0, [sp, #0xb0]
100666bf8:     	ldr	x8, [x0, #0x8]
100666bfc:     	ldr	x8, [x8, #0x30]
100666c00:     	blr	x8
100666c04:     	ldr	x8, [x23]
100666c08:     	subs	x8, x8, #0x1
100666c0c:     	str	x8, [x23]
100666c10:     	b.ne	0x100666b88 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4170>
100666c14:     	ldr	x8, [x23, #0x8]
100666c18:     	ldr	x8, [x8, #0x30]
100666c1c:     	mov	x0, x23
100666c20:     	blr	x8
100666c24:     	mov	x0, x21
100666c28:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100666c2c:     	cmn	w0, #0x1
100666c30:     	b.eq	0x1006670c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x46ac>
100666c34:     	cmp	w0, #0x1
100666c38:     	b.ne	0x1006667f4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3ddc>
100666c3c:     	ldr	x8, [x21]
100666c40:     	subs	x8, x8, #0x1
100666c44:     	str	x8, [x21]
100666c48:     	b.ne	0x100666c5c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4244>
100666c4c:     	ldr	x8, [x21, #0x8]
100666c50:     	ldr	x8, [x8, #0x30]
100666c54:     	mov	x0, x21
100666c58:     	blr	x8
100666c5c:     	ldr	x0, [sp, #0x108]
100666c60:     	ldr	x1, [sp, #0xf0]
100666c64:     	bl	0x10256fa2c <_BUILTIN_LEN>
100666c68:     	cbz	x0, 0x100666d78 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4360>
100666c6c:     	mov	x23, x0
100666c70:     	mov	x1, #0x0                ; =0
100666c74:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
100666c78:     	cmp	w0, #0x0
100666c7c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100666c80:     	ldr	x8, [x8, #0x3a0]
100666c84:     	csel	x21, x8, x27, ne
100666c88:     	mov	x0, x21
100666c8c:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100666c90:     	cbz	w0, 0x100666fe0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x45c8>
100666c94:     	cmn	w0, #0x1
100666c98:     	b.eq	0x100666cb8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x42a0>
100666c9c:     	bl	0x10065f054 <_module_var_accessor_backend$services$canvas_collaboration$assets$CHUNK_BYTES>
100666ca0:     	cbz	x0, 0x1006680c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x56ac>
100666ca4:     	mov	x1, x0
100666ca8:     	mov	x0, x23
100666cac:     	bl	0x10243412c <_RICH_COMPARE_LE_OBJECT_LONG_OBJECT>
100666cb0:     	mov	x21, x0
100666cb4:     	cbnz	x0, 0x100666fec <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x45d4>
100666cb8:     	ldr	x9, [sp, #0x108]
100666cbc:     	ldr	q0, [x9, #0x60]
100666cc0:     	stur	q0, [x29, #-0xc0]
100666cc4:     	ldr	x8, [x9, #0x70]
100666cc8:     	stur	x8, [x29, #-0xb0]
100666ccc:     	stp	xzr, xzr, [x9, #0x68]
100666cd0:     	str	xzr, [x9, #0x60]
100666cd4:     	ldur	q0, [x29, #-0xc0]
100666cd8:     	stur	q0, [x29, #-0xa0]
100666cdc:     	ldur	x8, [x29, #-0xb0]
100666ce0:     	stur	x8, [x29, #-0x90]
100666ce4:     	stp	xzr, xzr, [x29, #-0xb8]
100666ce8:     	stur	xzr, [x29, #-0xc0]
100666cec:     	ldr	x8, [x23]
100666cf0:     	subs	x8, x8, #0x1
100666cf4:     	str	x8, [x23]
100666cf8:     	b.ne	0x100666da0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4388>
100666cfc:     	b	0x1006667d4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3dbc>
100666d00:     	mov	w26, #0x58              ; =88
100666d04:     	ldur	x8, [x29, #-0xb0]
100666d08:     	cbnz	x8, 0x1006658b0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2e98>
100666d0c:     	b	0x1006658c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2eac>
100666d10:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100666d14:     	ldr	x2, [x8, #0x1b0]
100666d18:     	sub	x1, x29, #0xc0
100666d1c:     	ldr	x0, [sp, #0x108]
100666d20:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100666d24:     	ldr	x8, [x20]
100666d28:     	subs	x8, x8, #0x1
100666d2c:     	str	x8, [x20]
100666d30:     	b.ne	0x100666d44 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x432c>
100666d34:     	ldr	x8, [x20, #0x8]
100666d38:     	ldr	x8, [x8, #0x30]
100666d3c:     	mov	x0, x20
100666d40:     	blr	x8
100666d44:     	mov	x23, #0x0               ; =0
100666d48:     	mov	w1, #0x5a               ; =90
100666d4c:     	b	0x100665750 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2d38>
100666d50:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100666d54:     	ldr	x2, [x8, #0x120]
100666d58:     	sub	x1, x29, #0xc0
100666d5c:     	ldr	x0, [sp, #0x108]
100666d60:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100666d64:     	b	0x10066574c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2d34>
100666d68:     	mov	x21, #0x0               ; =0
100666d6c:     	mov	x20, #0x0               ; =0
100666d70:     	mov	x0, #0x0                ; =0
100666d74:     	b	0x100666e28 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4410>
100666d78:     	ldr	x9, [sp, #0x108]
100666d7c:     	ldr	q0, [x9, #0x60]
100666d80:     	stur	q0, [x29, #-0xc0]
100666d84:     	ldr	x8, [x9, #0x70]
100666d88:     	stur	x8, [x29, #-0xb0]
100666d8c:     	stp	xzr, xzr, [x9, #0x68]
100666d90:     	str	xzr, [x9, #0x60]
100666d94:     	stur	x8, [x29, #-0x90]
100666d98:     	ldur	q0, [x29, #-0xc0]
100666d9c:     	stur	q0, [x29, #-0xa0]
100666da0:     	mov	x21, #0x0               ; =0
100666da4:     	mov	x20, #0x0               ; =0
100666da8:     	mov	x0, #0x0                ; =0
100666dac:     	mov	x3, #0x0                ; =0
100666db0:     	mov	x25, #0x0               ; =0
100666db4:     	ldur	q0, [x29, #-0xa0]
100666db8:     	stur	q0, [x29, #-0xc0]
100666dbc:     	ldur	x8, [x29, #-0x90]
100666dc0:     	stur	x8, [x29, #-0xb0]
100666dc4:     	b	0x100666700 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3ce8>
100666dc8:     	bl	0x100660d04 <_module_var_accessor_backend$services$canvas_collaboration$assets$file_hash>
100666dcc:     	cbz	x0, 0x100668094 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x567c>
100666dd0:     	mov	x1, x0
100666dd4:     	mov	w8, #0x6d               ; =109
100666dd8:     	str	w8, [x24, #0x28]
100666ddc:     	ldr	x0, [sp, #0x108]
100666de0:     	ldr	x2, [sp, #0xa8]
100666de4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100666de8:     	mov	x21, x0
100666dec:     	cbz	x0, 0x100666e24 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x440c>
100666df0:     	mov	x0, x21
100666df4:     	mov	x1, x28
100666df8:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
100666dfc:     	mov	x20, x0
100666e00:     	ldr	x8, [x21]
100666e04:     	subs	x8, x8, #0x1
100666e08:     	str	x8, [x21]
100666e0c:     	b.ne	0x10066691c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3f04>
100666e10:     	ldr	x8, [x21, #0x8]
100666e14:     	ldr	x8, [x8, #0x30]
100666e18:     	mov	x0, x21
100666e1c:     	blr	x8
100666e20:     	b	0x10066691c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3f04>
100666e24:     	mov	x20, #0x0               ; =0
100666e28:     	mov	x3, #0x0                ; =0
100666e2c:     	mov	x25, #0x0               ; =0
100666e30:     	ldr	x9, [sp, #0x108]
100666e34:     	ldr	q0, [x9, #0x60]
100666e38:     	stur	q0, [x29, #-0xc0]
100666e3c:     	ldr	x8, [x9, #0x70]
100666e40:     	stur	x8, [x29, #-0xb0]
100666e44:     	stp	xzr, xzr, [x9, #0x68]
100666e48:     	str	xzr, [x9, #0x60]
100666e4c:     	mov	w1, #0x6d               ; =109
100666e50:     	b	0x100666704 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cec>
100666e54:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100666e58:     	mov	x1, x0
100666e5c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100666e60:     	ldr	x2, [x8, #0x420]
100666e64:     	ldr	x0, [sp, #0x108]
100666e68:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100666e6c:     	mov	x21, x0
100666e70:     	cbz	x0, 0x100667428 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4a10>
100666e74:     	mov	w8, #0x72               ; =114
100666e78:     	str	w8, [x24, #0x28]
100666e7c:     	ldr	x0, [sp, #0x108]
100666e80:     	mov	x1, x21
100666e84:     	ldr	x2, [sp, #0xa8]
100666e88:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100666e8c:     	mov	x20, x0
100666e90:     	ldr	x8, [x21]
100666e94:     	subs	x8, x8, #0x1
100666e98:     	str	x8, [x21]
100666e9c:     	b.ne	0x100666eb0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4498>
100666ea0:     	ldr	x8, [x21, #0x8]
100666ea4:     	ldr	x8, [x8, #0x30]
100666ea8:     	mov	x0, x21
100666eac:     	blr	x8
100666eb0:     	cbz	x20, 0x100667460 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4a48>
100666eb4:     	ldr	x8, [x20]
100666eb8:     	subs	x8, x8, #0x1
100666ebc:     	str	x8, [x20]
100666ec0:     	b.ne	0x100666ed4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x44bc>
100666ec4:     	ldr	x8, [x20, #0x8]
100666ec8:     	ldr	x8, [x8, #0x30]
100666ecc:     	mov	x0, x20
100666ed0:     	blr	x8
100666ed4:     	ldr	x0, [sp, #0x108]
100666ed8:     	ldr	x1, [sp, #0xc8]
100666edc:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100666ee0:     	mov	x20, x0
100666ee4:     	cbz	x0, 0x100666f58 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4540>
100666ee8:     	mov	x0, x20
100666eec:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100666ef0:     	cmn	w0, #0x1
100666ef4:     	b.eq	0x100666f88 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4570>
100666ef8:     	mov	x21, x0
100666efc:     	ldr	x8, [x20]
100666f00:     	subs	x8, x8, #0x1
100666f04:     	str	x8, [x20]
100666f08:     	b.ne	0x100666f1c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4504>
100666f0c:     	ldr	x8, [x20, #0x8]
100666f10:     	ldr	x8, [x8, #0x30]
100666f14:     	mov	x0, x20
100666f18:     	blr	x8
100666f1c:     	cbz	w21, 0x100667118 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4700>
100666f20:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100666f24:     	mov	x1, x0
100666f28:     	mov	w8, #0x73               ; =115
100666f2c:     	str	w8, [x24, #0x28]
100666f30:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100666f34:     	ldr	x2, [x8, #0x3b0]
100666f38:     	ldr	x0, [sp, #0x108]
100666f3c:     	ldr	x3, [sp, #0xc8]
100666f40:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100666f44:     	mov	x27, x0
100666f48:     	cbnz	x0, 0x10066712c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4714>
100666f4c:     	mov	x21, #0x0               ; =0
100666f50:     	mov	x20, #0x0               ; =0
100666f54:     	b	0x100666f5c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4544>
100666f58:     	mov	x21, #0x0               ; =0
100666f5c:     	mov	x3, #0x0                ; =0
100666f60:     	mov	x25, #0x0               ; =0
100666f64:     	ldr	x9, [sp, #0x108]
100666f68:     	ldr	q0, [x9, #0x60]
100666f6c:     	stur	q0, [x29, #-0xc0]
100666f70:     	ldr	x8, [x9, #0x70]
100666f74:     	stur	x8, [x29, #-0xb0]
100666f78:     	stp	xzr, xzr, [x9, #0x68]
100666f7c:     	str	xzr, [x9, #0x60]
100666f80:     	mov	w1, #0x73               ; =115
100666f84:     	b	0x100666704 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cec>
100666f88:     	ldr	x9, [sp, #0x108]
100666f8c:     	ldr	q0, [x9, #0x60]
100666f90:     	stur	q0, [x29, #-0xc0]
100666f94:     	ldr	x8, [x9, #0x70]
100666f98:     	stur	x8, [x29, #-0xb0]
100666f9c:     	stp	xzr, xzr, [x9, #0x68]
100666fa0:     	str	xzr, [x9, #0x60]
100666fa4:     	ldr	x8, [x20]
100666fa8:     	subs	x8, x8, #0x1
100666fac:     	str	x8, [x20]
100666fb0:     	b.ne	0x100666fc4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x45ac>
100666fb4:     	ldr	x8, [x20, #0x8]
100666fb8:     	ldr	x8, [x8, #0x30]
100666fbc:     	mov	x0, x20
100666fc0:     	blr	x8
100666fc4:     	mov	x21, #0x0               ; =0
100666fc8:     	mov	x20, #0x0               ; =0
100666fcc:     	mov	x0, #0x0                ; =0
100666fd0:     	mov	x3, #0x0                ; =0
100666fd4:     	mov	x25, #0x0               ; =0
100666fd8:     	mov	w1, #0x73               ; =115
100666fdc:     	b	0x100666704 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cec>
100666fe0:     	ldr	x8, [x21]
100666fe4:     	add	x8, x8, #0x1
100666fe8:     	str	x8, [x21]
100666fec:     	ldr	x8, [x23]
100666ff0:     	subs	x8, x8, #0x1
100666ff4:     	str	x8, [x23]
100666ff8:     	b.ne	0x10066700c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x45f4>
100666ffc:     	ldr	x8, [x23, #0x8]
100667000:     	ldr	x8, [x8, #0x30]
100667004:     	mov	x0, x23
100667008:     	blr	x8
10066700c:     	mov	x0, x21
100667010:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100667014:     	cmn	w0, #0x1
100667018:     	b.eq	0x1006670c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x46ac>
10066701c:     	cmp	w0, #0x1
100667020:     	b.ne	0x1006667f4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3ddc>
100667024:     	ldr	x8, [x21]
100667028:     	subs	x8, x8, #0x1
10066702c:     	str	x8, [x21]
100667030:     	b.ne	0x100667044 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x462c>
100667034:     	ldr	x8, [x21, #0x8]
100667038:     	ldr	x8, [x8, #0x30]
10066703c:     	mov	x0, x21
100667040:     	blr	x8
100667044:     	ldr	x0, [sp, #0x108]
100667048:     	ldr	x1, [sp, #0xf0]
10066704c:     	bl	0x10256fa2c <_BUILTIN_LEN>
100667050:     	mov	x21, x0
100667054:     	cbz	x0, 0x100667494 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4a7c>
100667058:     	ldr	x0, [sp, #0xb0]
10066705c:     	mov	x1, x21
100667060:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
100667064:     	mov	x23, x0
100667068:     	ldr	x8, [x21]
10066706c:     	subs	x8, x8, #0x1
100667070:     	str	x8, [x21]
100667074:     	b.ne	0x100667088 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4670>
100667078:     	ldr	x8, [x21, #0x8]
10066707c:     	ldr	x8, [x8, #0x30]
100667080:     	mov	x0, x21
100667084:     	blr	x8
100667088:     	cbz	x23, 0x1006666d0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cb8>
10066708c:     	mov	x0, x23
100667090:     	ldr	x1, [sp, #0xe8]
100667094:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
100667098:     	mov	x21, x0
10066709c:     	ldr	x8, [x23]
1006670a0:     	subs	x8, x8, #0x1
1006670a4:     	str	x8, [x23]
1006670a8:     	b.ne	0x1006670bc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x46a4>
1006670ac:     	ldr	x8, [x23, #0x8]
1006670b0:     	ldr	x8, [x8, #0x30]
1006670b4:     	mov	x0, x23
1006670b8:     	blr	x8
1006670bc:     	cbnz	x21, 0x1006667f4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3ddc>
1006670c0:     	b	0x1006666d4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cbc>
1006670c4:     	ldr	x9, [sp, #0x108]
1006670c8:     	ldr	q0, [x9, #0x60]
1006670cc:     	stur	q0, [x29, #-0xc0]
1006670d0:     	ldr	x8, [x9, #0x70]
1006670d4:     	stur	x8, [x29, #-0xb0]
1006670d8:     	stp	xzr, xzr, [x9, #0x68]
1006670dc:     	str	xzr, [x9, #0x60]
1006670e0:     	ldr	x8, [x21]
1006670e4:     	subs	x8, x8, #0x1
1006670e8:     	str	x8, [x21]
1006670ec:     	b.ne	0x100667100 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x46e8>
1006670f0:     	ldr	x8, [x21, #0x8]
1006670f4:     	ldr	x8, [x8, #0x30]
1006670f8:     	mov	x0, x21
1006670fc:     	blr	x8
100667100:     	mov	x21, #0x0               ; =0
100667104:     	mov	x20, #0x0               ; =0
100667108:     	mov	x0, #0x0                ; =0
10066710c:     	mov	x3, #0x0                ; =0
100667110:     	mov	x25, #0x0               ; =0
100667114:     	b	0x100666700 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3ce8>
100667118:     	ldr	x9, [x26, #0x10]
10066711c:     	ldr	x8, [x9]
100667120:     	add	x8, x8, #0x1
100667124:     	mov	x27, x9
100667128:     	str	x8, [x9]
10066712c:     	ldr	x0, [sp, #0xb0]
100667130:     	mov	x1, x27
100667134:     	bl	0x102582db4 <_RICH_COMPARE_LT_NBOOL_OBJECT_OBJECT>
100667138:     	cmp	w0, #0x1
10066713c:     	b.eq	0x10066717c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4764>
100667140:     	cmn	w0, #0x1
100667144:     	b.ne	0x1006672e4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x48cc>
100667148:     	mov	x21, #0x0               ; =0
10066714c:     	mov	x20, #0x0               ; =0
100667150:     	mov	x3, #0x0                ; =0
100667154:     	mov	x25, #0x0               ; =0
100667158:     	ldr	x9, [sp, #0x108]
10066715c:     	ldr	q0, [x9, #0x60]
100667160:     	stur	q0, [x29, #-0xc0]
100667164:     	ldr	x8, [x9, #0x70]
100667168:     	stur	x8, [x29, #-0xb0]
10066716c:     	stp	xzr, xzr, [x9, #0x68]
100667170:     	str	xzr, [x9, #0x60]
100667174:     	mov	w1, #0x74               ; =116
100667178:     	b	0x10066755c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4b44>
10066717c:     	ldr	x2, [x26, #0x198]
100667180:     	str	xzr, [sp]
100667184:     	ldr	x0, [sp, #0x108]
100667188:     	ldr	x1, [sp, #0xc8]
10066718c:     	mov	x3, #0x0                ; =0
100667190:     	mov	x4, #0x0                ; =0
100667194:     	mov	x5, #0x0                ; =0
100667198:     	mov	x6, #0x0                ; =0
10066719c:     	mov	x7, #0x0                ; =0
1006671a0:     	bl	0x10240c868 <_BUILTIN_OPEN>
1006671a4:     	cbz	x0, 0x10066749c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4a84>
1006671a8:     	mov	x21, x0
1006671ac:     	ldr	x2, [x26, #0xb0]
1006671b0:     	ldr	x0, [sp, #0x108]
1006671b4:     	mov	x1, x21
1006671b8:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006671bc:     	mov	x20, x0
1006671c0:     	cbz	x0, 0x1006675c8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4bb0>
1006671c4:     	mov	w8, #0x75               ; =117
1006671c8:     	str	w8, [x24, #0x28]
1006671cc:     	ldr	x0, [sp, #0x108]
1006671d0:     	mov	x1, x20
1006671d4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006671d8:     	str	x0, [sp, #0xf8]
1006671dc:     	ldr	x8, [x20]
1006671e0:     	subs	x8, x8, #0x1
1006671e4:     	str	x8, [x20]
1006671e8:     	b.ne	0x1006671fc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x47e4>
1006671ec:     	ldr	x8, [x20, #0x8]
1006671f0:     	ldr	x8, [x8, #0x30]
1006671f4:     	mov	x0, x20
1006671f8:     	blr	x8
1006671fc:     	ldr	x8, [sp, #0xf8]
100667200:     	cbz	x8, 0x1006675c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4bac>
100667204:     	ldr	x2, [x26, #0xb8]
100667208:     	ldr	x0, [sp, #0x108]
10066720c:     	mov	x1, x21
100667210:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100667214:     	mov	x20, x0
100667218:     	cbz	x0, 0x1006675cc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4bb4>
10066721c:     	ldr	x1, [sp, #0xf8]
100667220:     	ldr	x8, [x1]
100667224:     	add	x8, x8, #0x1
100667228:     	str	x8, [x1]
10066722c:     	mov	w8, #0x76               ; =118
100667230:     	str	w8, [x24, #0x28]
100667234:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100667238:     	ldr	x2, [x8, #0x338]
10066723c:     	ldr	x0, [sp, #0x108]
100667240:     	ldr	x3, [sp, #0xb0]
100667244:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100667248:     	cbz	x0, 0x100667648 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4c30>
10066724c:     	ldr	x8, [x0]
100667250:     	subs	x8, x8, #0x1
100667254:     	str	x8, [x0]
100667258:     	b.ne	0x100667268 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4850>
10066725c:     	ldr	x8, [x0, #0x8]
100667260:     	ldr	x8, [x8, #0x30]
100667264:     	blr	x8
100667268:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
10066726c:     	cbz	x0, 0x10066813c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5724>
100667270:     	mov	x22, x0
100667274:     	ldr	x2, [x26, #0x190]
100667278:     	ldr	x0, [sp, #0x108]
10066727c:     	ldr	x1, [sp, #0xf8]
100667280:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100667284:     	cbz	x0, 0x100667be0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x51c8>
100667288:     	mov	x26, x0
10066728c:     	ldr	x0, [sp, #0x108]
100667290:     	ldr	x1, [sp, #0xf0]
100667294:     	bl	0x10256fa2c <_BUILTIN_LEN>
100667298:     	cbz	x0, 0x100667a78 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5060>
10066729c:     	mov	x23, x0
1006672a0:     	mov	w8, #0x77               ; =119
1006672a4:     	str	w8, [x24, #0x28]
1006672a8:     	ldr	x0, [sp, #0x108]
1006672ac:     	mov	x1, x26
1006672b0:     	mov	x2, x23
1006672b4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006672b8:     	mov	x25, x0
1006672bc:     	ldr	x8, [x26]
1006672c0:     	subs	x8, x8, #0x1
1006672c4:     	str	x8, [x26]
1006672c8:     	b.eq	0x100667ab8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x50a0>
1006672cc:     	ldr	x8, [x23]
1006672d0:     	subs	x8, x8, #0x1
1006672d4:     	str	x8, [x23]
1006672d8:     	b.eq	0x100667ad8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x50c0>
1006672dc:     	cbnz	x25, 0x100667aec <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x50d4>
1006672e0:     	b	0x100667be0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x51c8>
1006672e4:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
1006672e8:     	mov	x21, x0
1006672ec:     	cbz	x0, 0x1006680e8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x56d0>
1006672f0:     	ldr	x0, [sp, #0xb0]
1006672f4:     	mov	x1, x27
1006672f8:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
1006672fc:     	mov	x20, x0
100667300:     	cbz	x0, 0x1006674d0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4ab8>
100667304:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100667308:     	add	x8, x8, #0x200
10066730c:     	ldr	x9, [x8, #0x128]
100667310:     	ldr	x10, [x8, #0x230]
100667314:     	ldr	x8, [x8]
100667318:     	mov	w11, #0x79              ; =121
10066731c:     	str	w11, [x24, #0x28]
100667320:     	stp	x20, x9, [x29, #-0xa0]
100667324:     	stp	x10, x8, [x29, #-0x90]
100667328:     	sub	x2, x29, #0xa0
10066732c:     	ldr	x0, [sp, #0x108]
100667330:     	mov	x1, x21
100667334:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100667338:     	mov	x21, x0
10066733c:     	ldr	x8, [x20]
100667340:     	subs	x8, x8, #0x1
100667344:     	str	x8, [x20]
100667348:     	b.ne	0x10066735c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4944>
10066734c:     	ldr	x8, [x20, #0x8]
100667350:     	ldr	x8, [x8, #0x30]
100667354:     	mov	x0, x20
100667358:     	blr	x8
10066735c:     	cbz	x21, 0x100667530 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4b18>
100667360:     	ldr	x8, [x21]
100667364:     	subs	x8, x8, #0x1
100667368:     	str	x8, [x21]
10066736c:     	b.ne	0x100667380 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4968>
100667370:     	ldr	x8, [x21, #0x8]
100667374:     	ldr	x8, [x8, #0x30]
100667378:     	mov	x0, x21
10066737c:     	blr	x8
100667380:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100667384:     	mov	x1, x0
100667388:     	mov	w8, #0x7b               ; =123
10066738c:     	str	w8, [x24, #0x28]
100667390:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100667394:     	ldr	x2, [x8, #0x438]
100667398:     	ldr	x0, [sp, #0x108]
10066739c:     	ldr	x3, [sp, #0xc0]
1006673a0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006673a4:     	mov	x21, x0
1006673a8:     	cbnz	x0, 0x10066766c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4c54>
1006673ac:     	mov	x20, #0x0               ; =0
1006673b0:     	mov	x3, #0x0                ; =0
1006673b4:     	mov	x25, #0x0               ; =0
1006673b8:     	ldr	x9, [sp, #0x108]
1006673bc:     	ldr	q0, [x9, #0x60]
1006673c0:     	stur	q0, [x29, #-0xc0]
1006673c4:     	ldr	x8, [x9, #0x70]
1006673c8:     	stur	x8, [x29, #-0xb0]
1006673cc:     	stp	xzr, xzr, [x9, #0x68]
1006673d0:     	str	xzr, [x9, #0x60]
1006673d4:     	mov	w1, #0x7b               ; =123
1006673d8:     	b	0x10066755c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4b44>
1006673dc:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006673e0:     	ldr	x2, [x8, #0x378]
1006673e4:     	sub	x1, x29, #0xc0
1006673e8:     	ldr	x0, [sp, #0x108]
1006673ec:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006673f0:     	b	0x100666024 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x360c>
1006673f4:     	mov	x20, #0x0               ; =0
1006673f8:     	mov	x0, #0x0                ; =0
1006673fc:     	mov	x3, #0x0                ; =0
100667400:     	mov	x25, #0x0               ; =0
100667404:     	ldr	x9, [sp, #0x108]
100667408:     	ldr	q0, [x9, #0x60]
10066740c:     	stur	q0, [x29, #-0xc0]
100667410:     	ldr	x8, [x9, #0x70]
100667414:     	stur	x8, [x29, #-0xb0]
100667418:     	stp	xzr, xzr, [x9, #0x68]
10066741c:     	str	xzr, [x9, #0x60]
100667420:     	mov	w1, #0x6e               ; =110
100667424:     	b	0x100666704 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cec>
100667428:     	mov	x20, #0x0               ; =0
10066742c:     	b	0x100667468 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4a50>
100667430:     	mov	x21, #0x0               ; =0
100667434:     	mov	x3, #0x0                ; =0
100667438:     	mov	x25, #0x0               ; =0
10066743c:     	ldr	x9, [sp, #0x108]
100667440:     	ldr	q0, [x9, #0x60]
100667444:     	stur	q0, [x29, #-0xc0]
100667448:     	ldr	x8, [x9, #0x70]
10066744c:     	stur	x8, [x29, #-0xb0]
100667450:     	stp	xzr, xzr, [x9, #0x68]
100667454:     	str	xzr, [x9, #0x60]
100667458:     	mov	w1, #0x6f               ; =111
10066745c:     	b	0x100666704 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cec>
100667460:     	mov	x21, #0x0               ; =0
100667464:     	mov	x0, #0x0                ; =0
100667468:     	mov	x3, #0x0                ; =0
10066746c:     	mov	x25, #0x0               ; =0
100667470:     	ldr	x9, [sp, #0x108]
100667474:     	ldr	q0, [x9, #0x60]
100667478:     	stur	q0, [x29, #-0xc0]
10066747c:     	ldr	x8, [x9, #0x70]
100667480:     	stur	x8, [x29, #-0xb0]
100667484:     	stp	xzr, xzr, [x9, #0x68]
100667488:     	str	xzr, [x9, #0x60]
10066748c:     	mov	w1, #0x72               ; =114
100667490:     	b	0x100666704 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cec>
100667494:     	mov	x20, #0x0               ; =0
100667498:     	b	0x1006666dc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cc4>
10066749c:     	mov	x22, #0x0               ; =0
1006674a0:     	ldr	x9, [sp, #0x108]
1006674a4:     	ldr	q0, [x9, #0x60]
1006674a8:     	stur	q0, [x29, #-0xc0]
1006674ac:     	ldr	x8, [x9, #0x70]
1006674b0:     	stur	x8, [x29, #-0xb0]
1006674b4:     	stp	xzr, xzr, [x9, #0x68]
1006674b8:     	str	xzr, [x9, #0x60]
1006674bc:     	str	x8, [sp, #0x140]
1006674c0:     	ldur	q0, [x29, #-0xc0]
1006674c4:     	str	q0, [sp, #0x130]
1006674c8:     	mov	w26, #0x75              ; =117
1006674cc:     	b	0x100667e78 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5460>
1006674d0:     	mov	x21, #0x0               ; =0
1006674d4:     	b	0x100667534 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4b1c>
1006674d8:     	ldr	x9, [sp, #0x108]
1006674dc:     	ldr	q0, [x9, #0x60]
1006674e0:     	stur	q0, [x29, #-0xc0]
1006674e4:     	ldr	x8, [x9, #0x70]
1006674e8:     	stur	x8, [x29, #-0xb0]
1006674ec:     	stp	xzr, xzr, [x9, #0x68]
1006674f0:     	str	xzr, [x9, #0x60]
1006674f4:     	ldr	x8, [x20]
1006674f8:     	subs	x8, x8, #0x1
1006674fc:     	str	x8, [x20]
100667500:     	b.ne	0x100667514 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4afc>
100667504:     	ldr	x8, [x20, #0x8]
100667508:     	ldr	x8, [x8, #0x30]
10066750c:     	mov	x0, x20
100667510:     	blr	x8
100667514:     	mov	x21, #0x0               ; =0
100667518:     	mov	x20, #0x0               ; =0
10066751c:     	mov	x0, #0x0                ; =0
100667520:     	mov	x3, #0x0                ; =0
100667524:     	mov	x25, #0x0               ; =0
100667528:     	mov	w1, #0x6f               ; =111
10066752c:     	b	0x100666704 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cec>
100667530:     	mov	x20, #0x0               ; =0
100667534:     	mov	x3, #0x0                ; =0
100667538:     	mov	x25, #0x0               ; =0
10066753c:     	ldr	x9, [sp, #0x108]
100667540:     	ldr	q0, [x9, #0x60]
100667544:     	stur	q0, [x29, #-0xc0]
100667548:     	ldr	x8, [x9, #0x70]
10066754c:     	stur	x8, [x29, #-0xb0]
100667550:     	stp	xzr, xzr, [x9, #0x68]
100667554:     	str	xzr, [x9, #0x60]
100667558:     	mov	w1, #0x79               ; =121
10066755c:     	ldp	x12, x9, [sp, #0xc8]
100667560:     	mov	x10, x28
100667564:     	ldp	x11, x16, [sp, #0xe0]
100667568:     	ldp	x14, x13, [sp, #0xa0]
10066756c:     	ldr	x15, [sp, #0xb0]
100667570:     	ldr	x2, [sp, #0x98]
100667574:     	ldr	x17, [sp, #0xf0]
100667578:     	mov	x0, x27
10066757c:     	b	0x100662e6c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x454>
100667580:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100667584:     	ldr	x2, [x8, #0x1b0]
100667588:     	sub	x1, x29, #0xc0
10066758c:     	ldr	x0, [sp, #0x108]
100667590:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100667594:     	b	0x100665c20 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3208>
100667598:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
10066759c:     	ldr	x2, [x8, #0x120]
1006675a0:     	sub	x1, x29, #0xc0
1006675a4:     	ldr	x0, [sp, #0x108]
1006675a8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006675ac:     	mov	x21, #0x0               ; =0
1006675b0:     	b	0x100667108 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x46f0>
1006675b4:     	mov	w26, #0x67              ; =103
1006675b8:     	ldur	x8, [x29, #-0xb0]
1006675bc:     	cbnz	x8, 0x1006665a8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3b90>
1006675c0:     	b	0x1006665bc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3ba4>
1006675c4:     	mov	x20, #0x0               ; =0
1006675c8:     	str	xzr, [sp, #0xf8]
1006675cc:     	mov	x22, #0x0               ; =0
1006675d0:     	ldr	x9, [sp, #0x108]
1006675d4:     	ldr	q0, [x9, #0x60]
1006675d8:     	stur	q0, [x29, #-0xc0]
1006675dc:     	ldr	x8, [x9, #0x70]
1006675e0:     	stur	x8, [x29, #-0xb0]
1006675e4:     	stp	xzr, xzr, [x9, #0x68]
1006675e8:     	str	xzr, [x9, #0x60]
1006675ec:     	mov	w26, #0x75              ; =117
1006675f0:     	b	0x100667df0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x53d8>
1006675f4:     	mov	x20, #0x0               ; =0
1006675f8:     	b	0x100667604 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4bec>
1006675fc:     	mov	x21, #0x0               ; =0
100667600:     	mov	x0, #0x0                ; =0
100667604:     	mov	x3, #0x0                ; =0
100667608:     	mov	x25, #0x0               ; =0
10066760c:     	ldr	x9, [sp, #0x108]
100667610:     	ldr	q0, [x9, #0x60]
100667614:     	stur	q0, [x29, #-0xc0]
100667618:     	ldr	x8, [x9, #0x70]
10066761c:     	stur	x8, [x29, #-0xb0]
100667620:     	stp	xzr, xzr, [x9, #0x68]
100667624:     	str	xzr, [x9, #0x60]
100667628:     	mov	w1, #0x70               ; =112
10066762c:     	b	0x100666704 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cec>
100667630:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100667634:     	ldr	x2, [x8, #0x378]
100667638:     	sub	x1, x29, #0xc0
10066763c:     	ldr	x0, [sp, #0x108]
100667640:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100667644:     	b	0x1006664b4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3a9c>
100667648:     	ldr	x9, [sp, #0x108]
10066764c:     	ldr	q0, [x9, #0x60]
100667650:     	stur	q0, [x29, #-0xc0]
100667654:     	ldr	x8, [x9, #0x70]
100667658:     	stur	x8, [x29, #-0xb0]
10066765c:     	stp	xzr, xzr, [x9, #0x68]
100667660:     	str	xzr, [x9, #0x60]
100667664:     	mov	w1, #0x76               ; =118
100667668:     	b	0x100667c00 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x51e8>
10066766c:     	mov	x0, x21
100667670:     	bl	0x102492130 <_MAKE_ITERATOR>
100667674:     	mov	x20, x0
100667678:     	ldr	x8, [x21]
10066767c:     	subs	x8, x8, #0x1
100667680:     	str	x8, [x21]
100667684:     	b.ne	0x100667698 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4c80>
100667688:     	ldr	x8, [x21, #0x8]
10066768c:     	ldr	x8, [x8, #0x30]
100667690:     	mov	x0, x21
100667694:     	blr	x8
100667698:     	cbz	x20, 0x10066802c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5614>
10066769c:     	mov	x0, x20
1006676a0:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
1006676a4:     	stur	x0, [x29, #-0xa0]
1006676a8:     	sub	x0, x29, #0xa0
1006676ac:     	bl	0x10066907c <_MAKE_GENERATOR_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset$$$genexpr__1_genexpr>
1006676b0:     	mov	x21, x0
1006676b4:     	ldr	x8, [x20]
1006676b8:     	subs	x8, x8, #0x1
1006676bc:     	str	x8, [x20]
1006676c0:     	b.ne	0x1006676d4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4cbc>
1006676c4:     	ldr	x8, [x20, #0x8]
1006676c8:     	ldr	x8, [x8, #0x30]
1006676cc:     	mov	x0, x20
1006676d0:     	blr	x8
1006676d4:     	ldr	x0, [sp, #0x108]
1006676d8:     	mov	x1, x21
1006676dc:     	bl	0x10256fca0 <_BUILTIN_SUM1>
1006676e0:     	str	x0, [sp, #0xd8]
1006676e4:     	ldr	x8, [x21]
1006676e8:     	subs	x8, x8, #0x1
1006676ec:     	str	x8, [x21]
1006676f0:     	b.ne	0x100667704 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4cec>
1006676f4:     	ldr	x8, [x21, #0x8]
1006676f8:     	ldr	x8, [x8, #0x30]
1006676fc:     	mov	x0, x21
100667700:     	blr	x8
100667704:     	ldr	x8, [sp, #0xd8]
100667708:     	cbz	x8, 0x10066808c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5674>
10066770c:     	ldr	x8, [sp, #0xd8]
100667710:     	stur	x8, [x29, #-0x80]
100667714:     	adrp	x22, 0x1025fb000 <__MergedGlobals.98+0x20>
100667718:     	add	x22, x22, #0x1b8
10066771c:     	ldr	x21, [x22, #0x288]
100667720:     	ldr	x20, [sp, #0x108]
100667724:     	mov	x0, x20
100667728:     	mov	w1, #0x1                ; =1
10066772c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100667730:     	mov	x23, x0
100667734:     	ldr	x9, [sp, #0xe0]
100667738:     	ldr	x8, [x9]
10066773c:     	add	x8, x8, #0x1
100667740:     	str	x8, [x9]
100667744:     	str	x9, [x0, #0x18]
100667748:     	mov	w8, #0x7c               ; =124
10066774c:     	str	w8, [x24, #0x28]
100667750:     	stp	x21, x0, [x29, #-0xa0]
100667754:     	ldr	x2, [x22]
100667758:     	sub	x3, x29, #0xa0
10066775c:     	mov	x0, x20
100667760:     	ldr	x1, [sp, #0xb8]
100667764:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100667768:     	mov	x21, x0
10066776c:     	ldr	x8, [x23]
100667770:     	subs	x8, x8, #0x1
100667774:     	str	x8, [x23]
100667778:     	b.ne	0x10066778c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4d74>
10066777c:     	ldr	x8, [x23, #0x8]
100667780:     	ldr	x8, [x8, #0x30]
100667784:     	mov	x0, x23
100667788:     	blr	x8
10066778c:     	cbz	x21, 0x100668034 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x561c>
100667790:     	mov	w8, #0x7c               ; =124
100667794:     	str	w8, [x24, #0x28]
100667798:     	ldr	x2, [x25, #0x1c8]
10066779c:     	ldr	x0, [sp, #0x108]
1006677a0:     	mov	x1, x21
1006677a4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006677a8:     	mov	x23, x0
1006677ac:     	ldr	x8, [x21]
1006677b0:     	subs	x8, x8, #0x1
1006677b4:     	str	x8, [x21]
1006677b8:     	b.ne	0x1006677cc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4db4>
1006677bc:     	ldr	x8, [x21, #0x8]
1006677c0:     	ldr	x8, [x8, #0x30]
1006677c4:     	mov	x0, x21
1006677c8:     	blr	x8
1006677cc:     	cbz	x23, 0x100668034 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x561c>
1006677d0:     	ldr	x2, [x26, #0x10]
1006677d4:     	ldr	x0, [sp, #0x108]
1006677d8:     	mov	x1, x23
1006677dc:     	mov	x3, #0x0                ; =0
1006677e0:     	bl	0x10065c888 <_LOOKUP_SUBSCRIPT_CONST>
1006677e4:     	mov	x21, x0
1006677e8:     	ldr	x8, [x23]
1006677ec:     	subs	x8, x8, #0x1
1006677f0:     	str	x8, [x23]
1006677f4:     	b.ne	0x100667808 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4df0>
1006677f8:     	ldr	x8, [x23, #0x8]
1006677fc:     	ldr	x8, [x8, #0x30]
100667800:     	mov	x0, x23
100667804:     	blr	x8
100667808:     	cbz	x21, 0x100668034 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x561c>
10066780c:     	sub	x0, x29, #0x80
100667810:     	mov	x1, x21
100667814:     	bl	0x10257ac60 <_INPLACE_OPERATION_ADD_OBJECT_OBJECT>
100667818:     	mov	x23, x0
10066781c:     	ldr	x8, [x21]
100667820:     	subs	x8, x8, #0x1
100667824:     	str	x8, [x21]
100667828:     	b.ne	0x10066783c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4e24>
10066782c:     	ldr	x8, [x21, #0x8]
100667830:     	ldr	x8, [x8, #0x30]
100667834:     	mov	x0, x21
100667838:     	blr	x8
10066783c:     	tbz	w23, #0x0, 0x100668034 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x561c>
100667840:     	ldur	x20, [x29, #-0x80]
100667844:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
100667848:     	mov	x21, x0
10066784c:     	cbz	x0, 0x100668154 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x573c>
100667850:     	ldr	x0, [sp, #0x108]
100667854:     	ldr	x1, [sp, #0xf0]
100667858:     	bl	0x10256fa2c <_BUILTIN_LEN>
10066785c:     	mov	x25, x0
100667860:     	cbz	x0, 0x1006680dc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x56c4>
100667864:     	mov	x0, x20
100667868:     	mov	x1, x25
10066786c:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
100667870:     	mov	x23, x0
100667874:     	ldr	x8, [x25]
100667878:     	subs	x8, x8, #0x1
10066787c:     	str	x8, [x25]
100667880:     	b.ne	0x100667894 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4e7c>
100667884:     	ldr	x8, [x25, #0x8]
100667888:     	ldr	x8, [x8, #0x30]
10066788c:     	mov	x0, x25
100667890:     	blr	x8
100667894:     	cbz	x23, 0x10066810c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x56f4>
100667898:     	bl	0x1006628f4 <_module_var_accessor_backend$services$canvas_collaboration$assets$MAX_ROOM_BYTES>
10066789c:     	cbz	x0, 0x10066816c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5754>
1006678a0:     	mov	x1, x0
1006678a4:     	mov	x0, x23
1006678a8:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
1006678ac:     	mov	x25, x0
1006678b0:     	ldr	x8, [x23]
1006678b4:     	subs	x8, x8, #0x1
1006678b8:     	str	x8, [x23]
1006678bc:     	b.ne	0x1006678d0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4eb8>
1006678c0:     	ldr	x8, [x23, #0x8]
1006678c4:     	ldr	x8, [x8, #0x30]
1006678c8:     	mov	x0, x23
1006678cc:     	blr	x8
1006678d0:     	cbz	x25, 0x1006680dc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x56c4>
1006678d4:     	mov	w8, #0x7d               ; =125
1006678d8:     	str	w8, [x24, #0x28]
1006678dc:     	stur	x25, [x29, #-0xa0]
1006678e0:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006678e4:     	add	x8, x8, #0x278
1006678e8:     	ldr	q0, [x8]
1006678ec:     	sub	x8, x29, #0xa0
1006678f0:     	stur	q0, [x8, #0x8]
1006678f4:     	sub	x2, x29, #0xa0
1006678f8:     	ldr	x0, [sp, #0x108]
1006678fc:     	mov	x1, x21
100667900:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100667904:     	mov	x21, x0
100667908:     	ldr	x8, [x25]
10066790c:     	subs	x8, x8, #0x1
100667910:     	str	x8, [x25]
100667914:     	b.ne	0x100667928 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4f10>
100667918:     	ldr	x8, [x25, #0x8]
10066791c:     	ldr	x8, [x8, #0x30]
100667920:     	mov	x0, x25
100667924:     	blr	x8
100667928:     	cbz	x21, 0x100668110 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x56f8>
10066792c:     	ldr	x8, [x21]
100667930:     	subs	x8, x8, #0x1
100667934:     	str	x8, [x21]
100667938:     	b.ne	0x10066794c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4f34>
10066793c:     	ldr	x8, [x21, #0x8]
100667940:     	ldr	x8, [x8, #0x30]
100667944:     	mov	x0, x21
100667948:     	blr	x8
10066794c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100667950:     	ldr	x2, [x8, #0x448]
100667954:     	str	xzr, [sp]
100667958:     	ldr	x0, [sp, #0x108]
10066795c:     	ldr	x1, [sp, #0xc8]
100667960:     	mov	x3, #0x0                ; =0
100667964:     	mov	x4, #0x0                ; =0
100667968:     	mov	x5, #0x0                ; =0
10066796c:     	mov	x6, #0x0                ; =0
100667970:     	mov	x7, #0x0                ; =0
100667974:     	bl	0x10240c868 <_BUILTIN_OPEN>
100667978:     	str	x0, [sp, #0xf8]
10066797c:     	cbz	x0, 0x1006681b4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x579c>
100667980:     	ldr	x2, [x26, #0xb0]
100667984:     	ldr	x0, [sp, #0x108]
100667988:     	ldr	x1, [sp, #0xf8]
10066798c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100667990:     	mov	x23, x0
100667994:     	cbz	x0, 0x1006681e8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x57d0>
100667998:     	mov	w8, #0x7e               ; =126
10066799c:     	str	w8, [x24, #0x28]
1006679a0:     	ldr	x0, [sp, #0x108]
1006679a4:     	mov	x1, x23
1006679a8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006679ac:     	mov	x21, x0
1006679b0:     	ldr	x8, [x23]
1006679b4:     	subs	x8, x8, #0x1
1006679b8:     	str	x8, [x23]
1006679bc:     	b.ne	0x1006679d0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4fb8>
1006679c0:     	ldr	x8, [x23, #0x8]
1006679c4:     	ldr	x8, [x8, #0x30]
1006679c8:     	mov	x0, x23
1006679cc:     	blr	x8
1006679d0:     	cbz	x21, 0x1006681f4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x57dc>
1006679d4:     	ldr	x2, [x26, #0xb8]
1006679d8:     	ldr	x0, [sp, #0x108]
1006679dc:     	ldr	x1, [sp, #0xf8]
1006679e0:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1006679e4:     	mov	x22, x0
1006679e8:     	cbz	x0, 0x1006681f8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x57e0>
1006679ec:     	mov	x1, x21
1006679f0:     	ldr	x8, [x21]
1006679f4:     	add	x8, x8, #0x1
1006679f8:     	str	x8, [x21]
1006679fc:     	mov	w8, #0x7f               ; =127
100667a00:     	str	w8, [x24, #0x28]
100667a04:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100667a08:     	ldr	x2, [x8, #0x450]
100667a0c:     	ldr	x0, [sp, #0x108]
100667a10:     	ldr	x3, [sp, #0xf0]
100667a14:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100667a18:     	cbz	x0, 0x100668220 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5808>
100667a1c:     	ldr	x8, [x0]
100667a20:     	subs	x8, x8, #0x1
100667a24:     	str	x8, [x0]
100667a28:     	b.ne	0x100667a38 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5020>
100667a2c:     	ldr	x8, [x0, #0x8]
100667a30:     	ldr	x8, [x8, #0x30]
100667a34:     	blr	x8
100667a38:     	mov	w8, #0x7e               ; =126
100667a3c:     	str	w8, [x24, #0x28]
100667a40:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100667a44:     	ldr	x2, [x8, #0x198]
100667a48:     	ldr	x0, [sp, #0x108]
100667a4c:     	mov	x1, x22
100667a50:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100667a54:     	cbnz	x0, 0x1006683c4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x59ac>
100667a58:     	ldr	x9, [sp, #0x108]
100667a5c:     	ldr	q0, [x9, #0x60]
100667a60:     	stur	q0, [x29, #-0xc0]
100667a64:     	ldr	x8, [x9, #0x70]
100667a68:     	stur	x8, [x29, #-0xb0]
100667a6c:     	stp	xzr, xzr, [x9, #0x68]
100667a70:     	str	xzr, [x9, #0x60]
100667a74:     	b	0x100668a54 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x603c>
100667a78:     	ldr	x9, [sp, #0x108]
100667a7c:     	ldr	q0, [x9, #0x60]
100667a80:     	stur	q0, [x29, #-0xc0]
100667a84:     	ldr	x8, [x9, #0x70]
100667a88:     	stur	x8, [x29, #-0xb0]
100667a8c:     	stp	xzr, xzr, [x9, #0x68]
100667a90:     	str	xzr, [x9, #0x60]
100667a94:     	ldr	x8, [x26]
100667a98:     	subs	x8, x8, #0x1
100667a9c:     	str	x8, [x26]
100667aa0:     	b.ne	0x100667bfc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x51e4>
100667aa4:     	ldr	x8, [x26, #0x8]
100667aa8:     	ldr	x8, [x8, #0x30]
100667aac:     	mov	x0, x26
100667ab0:     	blr	x8
100667ab4:     	b	0x100667bfc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x51e4>
100667ab8:     	ldr	x8, [x26, #0x8]
100667abc:     	ldr	x8, [x8, #0x30]
100667ac0:     	mov	x0, x26
100667ac4:     	blr	x8
100667ac8:     	ldr	x8, [x23]
100667acc:     	subs	x8, x8, #0x1
100667ad0:     	str	x8, [x23]
100667ad4:     	b.ne	0x1006672dc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x48c4>
100667ad8:     	ldr	x8, [x23, #0x8]
100667adc:     	ldr	x8, [x8, #0x30]
100667ae0:     	mov	x0, x23
100667ae4:     	blr	x8
100667ae8:     	cbz	x25, 0x100667be0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x51c8>
100667aec:     	mov	x0, x25
100667af0:     	ldr	x1, [sp, #0xf0]
100667af4:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
100667af8:     	mov	x26, x0
100667afc:     	ldr	x8, [x25]
100667b00:     	subs	x8, x8, #0x1
100667b04:     	str	x8, [x25]
100667b08:     	b.ne	0x100667b1c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5104>
100667b0c:     	ldr	x8, [x25, #0x8]
100667b10:     	ldr	x8, [x8, #0x30]
100667b14:     	mov	x0, x25
100667b18:     	blr	x8
100667b1c:     	cbz	x26, 0x100667be0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x51c8>
100667b20:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100667b24:     	add	x8, x8, #0x200
100667b28:     	ldr	x9, [x8, #0x148]
100667b2c:     	ldr	x10, [x8, #0x228]
100667b30:     	ldr	x8, [x8]
100667b34:     	mov	w11, #0x77              ; =119
100667b38:     	str	w11, [x24, #0x28]
100667b3c:     	stp	x26, x9, [x29, #-0xa0]
100667b40:     	stp	x10, x8, [x29, #-0x90]
100667b44:     	sub	x2, x29, #0xa0
100667b48:     	ldr	x0, [sp, #0x108]
100667b4c:     	mov	x1, x22
100667b50:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
100667b54:     	mov	x23, x0
100667b58:     	ldr	x8, [x26]
100667b5c:     	subs	x8, x8, #0x1
100667b60:     	str	x8, [x26]
100667b64:     	b.ne	0x100667b78 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5160>
100667b68:     	ldr	x8, [x26, #0x8]
100667b6c:     	ldr	x8, [x8, #0x30]
100667b70:     	mov	x0, x26
100667b74:     	blr	x8
100667b78:     	cbz	x23, 0x100667be0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x51c8>
100667b7c:     	ldr	x8, [x23]
100667b80:     	subs	x8, x8, #0x1
100667b84:     	str	x8, [x23]
100667b88:     	b.ne	0x100667b9c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5184>
100667b8c:     	ldr	x8, [x23, #0x8]
100667b90:     	ldr	x8, [x8, #0x30]
100667b94:     	mov	x0, x23
100667b98:     	blr	x8
100667b9c:     	mov	w8, #0x75               ; =117
100667ba0:     	str	w8, [x24, #0x28]
100667ba4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100667ba8:     	ldr	x2, [x8, #0x198]
100667bac:     	ldr	x0, [sp, #0x108]
100667bb0:     	mov	x1, x20
100667bb4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100667bb8:     	cbnz	x0, 0x100667f0c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x54f4>
100667bbc:     	ldr	x9, [sp, #0x108]
100667bc0:     	ldr	q0, [x9, #0x60]
100667bc4:     	stur	q0, [x29, #-0xc0]
100667bc8:     	ldr	x8, [x9, #0x70]
100667bcc:     	stur	x8, [x29, #-0xb0]
100667bd0:     	stp	xzr, xzr, [x9, #0x68]
100667bd4:     	str	xzr, [x9, #0x60]
100667bd8:     	mov	w26, #0x75              ; =117
100667bdc:     	b	0x100667dec <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x53d4>
100667be0:     	ldr	x9, [sp, #0x108]
100667be4:     	ldr	q0, [x9, #0x60]
100667be8:     	stur	q0, [x29, #-0xc0]
100667bec:     	ldr	x8, [x9, #0x70]
100667bf0:     	stur	x8, [x29, #-0xb0]
100667bf4:     	stp	xzr, xzr, [x9, #0x68]
100667bf8:     	str	xzr, [x9, #0x60]
100667bfc:     	mov	w1, #0x77               ; =119
100667c00:     	ldur	q0, [x29, #-0xc0]
100667c04:     	stur	q0, [x29, #-0xa0]
100667c08:     	ldur	x8, [x29, #-0xb0]
100667c0c:     	stur	x8, [x29, #-0x90]
100667c10:     	stp	xzr, xzr, [x29, #-0xb8]
100667c14:     	stur	xzr, [x29, #-0xc0]
100667c18:     	ldr	x8, [sp, #0x108]
100667c1c:     	ldr	x22, [x8, #0x140]
100667c20:     	cbz	x22, 0x100667c30 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5218>
100667c24:     	ldr	x8, [x22]
100667c28:     	add	x8, x8, #0x1
100667c2c:     	str	x8, [x22]
100667c30:     	ldur	x26, [x29, #-0x90]
100667c34:     	mov	x0, x24
100667c38:     	bl	0x102443930 <_MAKE_TRACEBACK>
100667c3c:     	mov	x23, x0
100667c40:     	cbz	x26, 0x100667c54 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x523c>
100667c44:     	str	x26, [x23, #0x10]
100667c48:     	ldr	x8, [x26]
100667c4c:     	add	x8, x8, #0x1
100667c50:     	str	x8, [x26]
100667c54:     	ldur	x0, [x29, #-0x90]
100667c58:     	cbz	x0, 0x100667c78 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5260>
100667c5c:     	ldr	x8, [x0]
100667c60:     	subs	x8, x8, #0x1
100667c64:     	str	x8, [x0]
100667c68:     	b.ne	0x100667c78 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5260>
100667c6c:     	ldr	x8, [x0, #0x8]
100667c70:     	ldr	x8, [x8, #0x30]
100667c74:     	blr	x8
100667c78:     	stur	x23, [x29, #-0x90]
100667c7c:     	sub	x1, x29, #0xa0
100667c80:     	ldr	x23, [sp, #0x108]
100667c84:     	mov	x0, x23
100667c88:     	bl	0x10065e868 <_PUBLISH_CURRENT_EXCEPTION>
100667c8c:     	ldr	x8, [x23, #0x140]
100667c90:     	ldr	x1, [x8, #0x8]
100667c94:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100667c98:     	ldr	x8, [x8, #0xc0]
100667c9c:     	ldr	x2, [x8]
100667ca0:     	mov	x0, x23
100667ca4:     	bl	0x10065e9a8 <_EXCEPTION_MATCH_BOOL>
100667ca8:     	mov	x25, x0
100667cac:     	cbz	w0, 0x100667d4c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5334>
100667cb0:     	ldr	x0, [sp, #0x108]
100667cb4:     	ldr	x8, [x0, #0x140]
100667cb8:     	ldr	x9, [x8, #0x8]
100667cbc:     	ldr	x10, [x8, #0x28]
100667cc0:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100667cc4:     	ldr	x11, [x11, #0x388]
100667cc8:     	cmp	x10, #0x0
100667ccc:     	csel	x10, x11, x10, eq
100667cd0:     	mov	w11, #0x75              ; =117
100667cd4:     	str	w11, [x24, #0x28]
100667cd8:     	stp	x9, x8, [x29, #-0x80]
100667cdc:     	stur	x10, [x29, #-0x70]
100667ce0:     	sub	x2, x29, #0x80
100667ce4:     	mov	x1, x20
100667ce8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100667cec:     	cbz	x0, 0x100667d28 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5310>
100667cf0:     	mov	x26, x0
100667cf4:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100667cf8:     	mov	x23, x0
100667cfc:     	ldr	x8, [x26]
100667d00:     	subs	x8, x8, #0x1
100667d04:     	str	x8, [x26]
100667d08:     	b.ne	0x100667d1c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5304>
100667d0c:     	ldr	x8, [x26, #0x8]
100667d10:     	ldr	x8, [x8, #0x30]
100667d14:     	mov	x0, x26
100667d18:     	blr	x8
100667d1c:     	cbz	w23, 0x100667d4c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5334>
100667d20:     	cmn	w23, #0x1
100667d24:     	b.ne	0x100667efc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x54e4>
100667d28:     	ldr	x9, [sp, #0x108]
100667d2c:     	ldr	q0, [x9, #0x60]
100667d30:     	stur	q0, [x29, #-0xc0]
100667d34:     	ldr	x8, [x9, #0x70]
100667d38:     	stur	x8, [x29, #-0xb0]
100667d3c:     	stp	xzr, xzr, [x9, #0x68]
100667d40:     	str	xzr, [x9, #0x60]
100667d44:     	mov	w26, #0x75              ; =117
100667d48:     	b	0x100667d7c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5364>
100667d4c:     	sub	x1, x29, #0xc0
100667d50:     	ldr	x0, [sp, #0x108]
100667d54:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100667d58:     	tbz	w0, #0x0, 0x1006683a0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5988>
100667d5c:     	mov	w26, #0x0               ; =0
100667d60:     	ldur	x8, [x29, #-0xb0]
100667d64:     	cbz	x8, 0x100667d7c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5364>
100667d68:     	ldr	x9, [x8, #0x18]
100667d6c:     	cmp	x9, x24
100667d70:     	b.ne	0x100667d7c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5364>
100667d74:     	ldr	w8, [x8, #0x24]
100667d78:     	str	w8, [x24, #0x28]
100667d7c:     	ldur	q0, [x29, #-0xc0]
100667d80:     	stur	q0, [x29, #-0x80]
100667d84:     	ldur	x8, [x29, #-0xb0]
100667d88:     	stur	x8, [x29, #-0x70]
100667d8c:     	stp	xzr, xzr, [x29, #-0xb8]
100667d90:     	stur	xzr, [x29, #-0xc0]
100667d94:     	ldr	x8, [sp, #0x108]
100667d98:     	ldr	x0, [x8, #0x140]
100667d9c:     	str	x22, [x8, #0x140]
100667da0:     	cbz	x0, 0x100667dc0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x53a8>
100667da4:     	ldr	x8, [x0]
100667da8:     	subs	x8, x8, #0x1
100667dac:     	str	x8, [x0]
100667db0:     	b.ne	0x100667dc0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x53a8>
100667db4:     	ldr	x8, [x0, #0x8]
100667db8:     	ldr	x8, [x8, #0x30]
100667dbc:     	blr	x8
100667dc0:     	ldur	q0, [x29, #-0x80]
100667dc4:     	stur	q0, [x29, #-0x100]
100667dc8:     	ldur	x8, [x29, #-0x70]
100667dcc:     	stur	x8, [x29, #-0xf0]
100667dd0:     	stp	xzr, xzr, [x29, #-0xb8]
100667dd4:     	stur	xzr, [x29, #-0xc0]
100667dd8:     	cbz	w25, 0x100667ebc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x54a4>
100667ddc:     	ldur	q0, [x29, #-0x80]
100667de0:     	stur	q0, [x29, #-0xc0]
100667de4:     	ldur	x8, [x29, #-0x70]
100667de8:     	stur	x8, [x29, #-0xb0]
100667dec:     	ldr	x22, [sp, #0xf8]
100667df0:     	ldur	q0, [x29, #-0xc0]
100667df4:     	str	q0, [sp, #0x130]
100667df8:     	ldur	x8, [x29, #-0xb0]
100667dfc:     	str	x8, [sp, #0x140]
100667e00:     	stp	xzr, xzr, [x29, #-0xb8]
100667e04:     	stur	xzr, [x29, #-0xc0]
100667e08:     	ldr	x8, [x21]
100667e0c:     	subs	x8, x8, #0x1
100667e10:     	str	x8, [x21]
100667e14:     	b.ne	0x100667e28 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5410>
100667e18:     	ldr	x8, [x21, #0x8]
100667e1c:     	ldr	x8, [x8, #0x30]
100667e20:     	mov	x0, x21
100667e24:     	blr	x8
100667e28:     	ldr	x8, [sp, #0xf8]
100667e2c:     	cbz	x8, 0x100667e54 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x543c>
100667e30:     	ldr	x9, [sp, #0xf8]
100667e34:     	ldr	x8, [x9]
100667e38:     	subs	x8, x8, #0x1
100667e3c:     	str	x8, [x9]
100667e40:     	b.ne	0x100667e54 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x543c>
100667e44:     	ldr	x0, [sp, #0xf8]
100667e48:     	ldr	x8, [x0, #0x8]
100667e4c:     	ldr	x8, [x8, #0x30]
100667e50:     	blr	x8
100667e54:     	cbz	x20, 0x100667e78 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5460>
100667e58:     	ldr	x8, [x20]
100667e5c:     	subs	x8, x8, #0x1
100667e60:     	str	x8, [x20]
100667e64:     	b.ne	0x100667e78 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5460>
100667e68:     	ldr	x8, [x20, #0x8]
100667e6c:     	ldr	x8, [x8, #0x30]
100667e70:     	mov	x0, x20
100667e74:     	blr	x8
100667e78:     	mov	x21, #0x0               ; =0
100667e7c:     	mov	x20, #0x0               ; =0
100667e80:     	mov	x3, #0x0                ; =0
100667e84:     	ldr	q0, [sp, #0x130]
100667e88:     	stur	q0, [x29, #-0xc0]
100667e8c:     	ldr	x8, [sp, #0x140]
100667e90:     	stur	x8, [x29, #-0xb0]
100667e94:     	mov	x25, x22
100667e98:     	ldp	x12, x9, [sp, #0xc8]
100667e9c:     	mov	x10, x28
100667ea0:     	ldp	x11, x16, [sp, #0xe0]
100667ea4:     	ldp	x14, x13, [sp, #0xa0]
100667ea8:     	ldr	x15, [sp, #0xb0]
100667eac:     	ldr	x2, [sp, #0x98]
100667eb0:     	ldr	x17, [sp, #0xf0]
100667eb4:     	mov	x0, x27
100667eb8:     	b	0x100665a0c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x2ff4>
100667ebc:     	mov	w8, #0x75               ; =117
100667ec0:     	str	w8, [x24, #0x28]
100667ec4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100667ec8:     	ldr	x2, [x8, #0x198]
100667ecc:     	ldr	x0, [sp, #0x108]
100667ed0:     	mov	x1, x20
100667ed4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100667ed8:     	cbz	x0, 0x100667fa8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5590>
100667edc:     	ldr	x8, [x0]
100667ee0:     	subs	x8, x8, #0x1
100667ee4:     	str	x8, [x0]
100667ee8:     	b.ne	0x100667ddc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x53c4>
100667eec:     	ldr	x8, [x0, #0x8]
100667ef0:     	ldr	x8, [x8, #0x30]
100667ef4:     	blr	x8
100667ef8:     	b	0x100667ddc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x53c4>
100667efc:     	ldr	x8, [sp, #0x108]
100667f00:     	ldr	x0, [x8, #0x140]
100667f04:     	str	x22, [x8, #0x140]
100667f08:     	cbz	x0, 0x100667f28 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5510>
100667f0c:     	ldr	x8, [x0]
100667f10:     	subs	x8, x8, #0x1
100667f14:     	str	x8, [x0]
100667f18:     	b.ne	0x100667f28 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5510>
100667f1c:     	ldr	x8, [x0, #0x8]
100667f20:     	ldr	x8, [x8, #0x30]
100667f24:     	blr	x8
100667f28:     	ldr	x8, [x21]
100667f2c:     	subs	x8, x8, #0x1
100667f30:     	str	x8, [x21]
100667f34:     	b.eq	0x100667fd4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x55bc>
100667f38:     	ldr	x9, [sp, #0xf8]
100667f3c:     	ldr	x8, [x9]
100667f40:     	subs	x8, x8, #0x1
100667f44:     	str	x8, [x9]
100667f48:     	b.eq	0x100667ff8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x55e0>
100667f4c:     	ldr	x8, [x20]
100667f50:     	subs	x8, x8, #0x1
100667f54:     	str	x8, [x20]
100667f58:     	b.eq	0x100668018 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5600>
100667f5c:     	mov	x21, #0x0               ; =0
100667f60:     	mov	x20, #0x0               ; =0
100667f64:     	mov	x0, x27
100667f68:     	ldr	x1, [sp, #0xe8]
100667f6c:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
100667f70:     	cmp	w0, #0x1
100667f74:     	b.eq	0x1006685bc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5ba4>
100667f78:     	cmn	w0, #0x1
100667f7c:     	b.ne	0x100668900 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5ee8>
100667f80:     	mov	x3, #0x0                ; =0
100667f84:     	ldr	x9, [sp, #0x108]
100667f88:     	ldr	q0, [x9, #0x60]
100667f8c:     	stur	q0, [x29, #-0xc0]
100667f90:     	ldr	x8, [x9, #0x70]
100667f94:     	stur	x8, [x29, #-0xb0]
100667f98:     	stp	xzr, xzr, [x9, #0x68]
100667f9c:     	str	xzr, [x9, #0x60]
100667fa0:     	mov	w1, #0x81               ; =129
100667fa4:     	b	0x100668994 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5f7c>
100667fa8:     	ldr	x9, [sp, #0x108]
100667fac:     	ldr	q0, [x9, #0x60]
100667fb0:     	stur	q0, [x29, #-0xc0]
100667fb4:     	ldr	x8, [x9, #0x70]
100667fb8:     	stur	x8, [x29, #-0xb0]
100667fbc:     	stp	xzr, xzr, [x9, #0x68]
100667fc0:     	str	xzr, [x9, #0x60]
100667fc4:     	sub	x0, x29, #0x100
100667fc8:     	bl	0x10065eadc <_RELEASE_ERROR_OCCURRED_STATE>
100667fcc:     	mov	w26, #0x75              ; =117
100667fd0:     	b	0x100667dec <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x53d4>
100667fd4:     	ldr	x8, [x21, #0x8]
100667fd8:     	ldr	x8, [x8, #0x30]
100667fdc:     	mov	x0, x21
100667fe0:     	blr	x8
100667fe4:     	ldr	x9, [sp, #0xf8]
100667fe8:     	ldr	x8, [x9]
100667fec:     	subs	x8, x8, #0x1
100667ff0:     	str	x8, [x9]
100667ff4:     	b.ne	0x100667f4c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5534>
100667ff8:     	ldr	x0, [sp, #0xf8]
100667ffc:     	ldr	x8, [x0, #0x8]
100668000:     	ldr	x8, [x8, #0x30]
100668004:     	blr	x8
100668008:     	ldr	x8, [x20]
10066800c:     	subs	x8, x8, #0x1
100668010:     	str	x8, [x20]
100668014:     	b.ne	0x100667f5c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5544>
100668018:     	ldr	x8, [x20, #0x8]
10066801c:     	ldr	x8, [x8, #0x30]
100668020:     	mov	x0, x20
100668024:     	blr	x8
100668028:     	b	0x100667f5c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5544>
10066802c:     	mov	x21, #0x0               ; =0
100668030:     	b	0x1006673b0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4998>
100668034:     	ldr	x8, [sp, #0x108]
100668038:     	ldr	x11, [x8, #0x60]!
10066803c:     	mov	x21, #0x0               ; =0
100668040:     	mov	x3, #0x0                ; =0
100668044:     	mov	x25, #0x0               ; =0
100668048:     	ldr	x10, [sp, #0x108]
10066804c:     	ldp	x9, x10, [x10, #0x68]
100668050:     	stp	x11, x9, [x29, #-0xc0]
100668054:     	stur	x10, [x29, #-0xb0]
100668058:     	stp	xzr, xzr, [x8, #0x8]
10066805c:     	str	xzr, [x8]
100668060:     	mov	w1, #0x7c               ; =124
100668064:     	ldp	x12, x9, [sp, #0xc8]
100668068:     	mov	x10, x28
10066806c:     	ldp	x11, x16, [sp, #0xe0]
100668070:     	ldp	x14, x13, [sp, #0xa0]
100668074:     	ldr	x15, [sp, #0xb0]
100668078:     	ldr	x2, [sp, #0x98]
10066807c:     	ldr	x17, [sp, #0xf0]
100668080:     	mov	x0, x27
100668084:     	ldr	x20, [sp, #0xd8]
100668088:     	b	0x100662e6c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x454>
10066808c:     	mov	x21, #0x0               ; =0
100668090:     	b	0x1006673ac <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4994>
100668094:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100668098:     	ldr	x2, [x8, #0x248]
10066809c:     	sub	x1, x29, #0xc0
1006680a0:     	ldr	x0, [sp, #0x108]
1006680a4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006680a8:     	mov	x21, #0x0               ; =0
1006680ac:     	mov	x20, #0x0               ; =0
1006680b0:     	mov	x0, #0x0                ; =0
1006680b4:     	mov	x3, #0x0                ; =0
1006680b8:     	mov	x25, #0x0               ; =0
1006680bc:     	mov	w1, #0x6d               ; =109
1006680c0:     	b	0x100666704 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x3cec>
1006680c4:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006680c8:     	ldr	x2, [x8, #0x1b0]
1006680cc:     	sub	x1, x29, #0xc0
1006680d0:     	ldr	x0, [sp, #0x108]
1006680d4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006680d8:     	b	0x100666cd4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x42bc>
1006680dc:     	mov	x21, #0x0               ; =0
1006680e0:     	mov	x3, #0x0                ; =0
1006680e4:     	b	0x100668118 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5700>
1006680e8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006680ec:     	ldr	x2, [x8, #0x120]
1006680f0:     	sub	x1, x29, #0xc0
1006680f4:     	ldr	x0, [sp, #0x108]
1006680f8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006680fc:     	mov	x20, #0x0               ; =0
100668100:     	mov	x3, #0x0                ; =0
100668104:     	mov	x25, #0x0               ; =0
100668108:     	b	0x100667558 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4b40>
10066810c:     	mov	x21, #0x0               ; =0
100668110:     	mov	x3, #0x0                ; =0
100668114:     	mov	x25, #0x0               ; =0
100668118:     	ldr	x9, [sp, #0x108]
10066811c:     	ldr	q0, [x9, #0x60]
100668120:     	stur	q0, [x29, #-0xc0]
100668124:     	ldr	x8, [x9, #0x70]
100668128:     	stur	x8, [x29, #-0xb0]
10066812c:     	stp	xzr, xzr, [x9, #0x68]
100668130:     	str	xzr, [x9, #0x60]
100668134:     	mov	w1, #0x7d               ; =125
100668138:     	b	0x10066755c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4b44>
10066813c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100668140:     	ldr	x2, [x8, #0x120]
100668144:     	sub	x1, x29, #0xc0
100668148:     	ldr	x0, [sp, #0x108]
10066814c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100668150:     	b	0x100667bfc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x51e4>
100668154:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100668158:     	ldr	x2, [x8, #0x120]
10066815c:     	sub	x1, x29, #0xc0
100668160:     	ldr	x0, [sp, #0x108]
100668164:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100668168:     	b	0x1006681a4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x578c>
10066816c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100668170:     	ldr	x2, [x8, #0x270]
100668174:     	sub	x1, x29, #0xc0
100668178:     	ldr	x0, [sp, #0x108]
10066817c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100668180:     	ldr	x8, [x23]
100668184:     	subs	x8, x8, #0x1
100668188:     	str	x8, [x23]
10066818c:     	b.ne	0x1006681a0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5788>
100668190:     	ldr	x8, [x23, #0x8]
100668194:     	ldr	x8, [x8, #0x30]
100668198:     	mov	x0, x23
10066819c:     	blr	x8
1006681a0:     	mov	x21, #0x0               ; =0
1006681a4:     	mov	x3, #0x0                ; =0
1006681a8:     	mov	x25, #0x0               ; =0
1006681ac:     	mov	w1, #0x7d               ; =125
1006681b0:     	b	0x10066755c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4b44>
1006681b4:     	mov	x23, #0x0               ; =0
1006681b8:     	ldr	x9, [sp, #0x108]
1006681bc:     	ldr	q0, [x9, #0x60]
1006681c0:     	stur	q0, [x29, #-0xc0]
1006681c4:     	ldr	x8, [x9, #0x70]
1006681c8:     	stur	x8, [x29, #-0xb0]
1006681cc:     	stp	xzr, xzr, [x9, #0x68]
1006681d0:     	str	xzr, [x9, #0x60]
1006681d4:     	str	x8, [sp, #0x140]
1006681d8:     	ldur	q0, [x29, #-0xc0]
1006681dc:     	str	q0, [sp, #0x130]
1006681e0:     	mov	w26, #0x7e              ; =126
1006681e4:     	b	0x100668ae0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x60c8>
1006681e8:     	mov	x22, #0x0               ; =0
1006681ec:     	mov	x21, #0x0               ; =0
1006681f0:     	b	0x1006681fc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x57e4>
1006681f4:     	mov	x22, #0x0               ; =0
1006681f8:     	mov	x23, #0x0               ; =0
1006681fc:     	ldr	x9, [sp, #0x108]
100668200:     	ldr	q0, [x9, #0x60]
100668204:     	stur	q0, [x29, #-0xc0]
100668208:     	ldr	x8, [x9, #0x70]
10066820c:     	stur	x8, [x29, #-0xb0]
100668210:     	stp	xzr, xzr, [x9, #0x68]
100668214:     	str	xzr, [x9, #0x60]
100668218:     	mov	w26, #0x7e              ; =126
10066821c:     	b	0x100668a5c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x6044>
100668220:     	ldr	x25, [sp, #0x108]
100668224:     	ldr	q0, [x25, #0x60]!
100668228:     	stur	q0, [x29, #-0xc0]
10066822c:     	ldr	x8, [x25, #0x10]
100668230:     	stp	xzr, xzr, [x25]
100668234:     	str	xzr, [x25, #0x10]
100668238:     	stur	x8, [x29, #-0x90]
10066823c:     	ldur	q0, [x29, #-0xc0]
100668240:     	stur	q0, [x29, #-0xa0]
100668244:     	stp	xzr, xzr, [x29, #-0xb8]
100668248:     	stur	xzr, [x29, #-0xc0]
10066824c:     	ldr	x8, [x25, #0xe0]
100668250:     	str	x8, [sp, #0xd8]
100668254:     	cbz	x8, 0x100668268 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5850>
100668258:     	ldr	x9, [sp, #0xd8]
10066825c:     	ldr	x8, [x9]
100668260:     	add	x8, x8, #0x1
100668264:     	str	x8, [x9]
100668268:     	ldur	x23, [x29, #-0x90]
10066826c:     	mov	x0, x24
100668270:     	mov	w1, #0x7f               ; =127
100668274:     	bl	0x102443930 <_MAKE_TRACEBACK>
100668278:     	mov	x26, x0
10066827c:     	cbz	x23, 0x100668290 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5878>
100668280:     	str	x23, [x26, #0x10]
100668284:     	ldr	x8, [x23]
100668288:     	add	x8, x8, #0x1
10066828c:     	str	x8, [x23]
100668290:     	ldur	x0, [x29, #-0x90]
100668294:     	cbz	x0, 0x1006682b4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x589c>
100668298:     	ldr	x8, [x0]
10066829c:     	subs	x8, x8, #0x1
1006682a0:     	str	x8, [x0]
1006682a4:     	b.ne	0x1006682b4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x589c>
1006682a8:     	ldr	x8, [x0, #0x8]
1006682ac:     	ldr	x8, [x8, #0x30]
1006682b0:     	blr	x8
1006682b4:     	stur	x26, [x29, #-0x90]
1006682b8:     	sub	x1, x29, #0xa0
1006682bc:     	ldr	x23, [sp, #0x108]
1006682c0:     	mov	x0, x23
1006682c4:     	bl	0x10065e868 <_PUBLISH_CURRENT_EXCEPTION>
1006682c8:     	ldr	x8, [x23, #0x140]
1006682cc:     	ldr	x1, [x8, #0x8]
1006682d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006682d4:     	ldr	x8, [x8, #0xc0]
1006682d8:     	ldr	x2, [x8]
1006682dc:     	mov	x0, x23
1006682e0:     	bl	0x10065e9a8 <_EXCEPTION_MATCH_BOOL>
1006682e4:     	str	w0, [sp, #0x94]
1006682e8:     	cbz	w0, 0x100668388 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5970>
1006682ec:     	ldr	x0, [sp, #0x108]
1006682f0:     	ldr	x8, [x0, #0x140]
1006682f4:     	ldr	x9, [x8, #0x8]
1006682f8:     	ldr	x10, [x8, #0x28]
1006682fc:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100668300:     	ldr	x11, [x11, #0x388]
100668304:     	cmp	x10, #0x0
100668308:     	csel	x10, x11, x10, eq
10066830c:     	mov	w11, #0x7e              ; =126
100668310:     	str	w11, [x24, #0x28]
100668314:     	stp	x9, x8, [x29, #-0x80]
100668318:     	stur	x10, [x29, #-0x70]
10066831c:     	sub	x2, x29, #0x80
100668320:     	mov	x1, x22
100668324:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100668328:     	cbz	x0, 0x100668364 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x594c>
10066832c:     	mov	x26, x0
100668330:     	bl	0x10065cb64 <_CHECK_IF_TRUE>
100668334:     	mov	x23, x0
100668338:     	ldr	x8, [x26]
10066833c:     	subs	x8, x8, #0x1
100668340:     	str	x8, [x26]
100668344:     	b.ne	0x100668358 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5940>
100668348:     	ldr	x8, [x26, #0x8]
10066834c:     	ldr	x8, [x8, #0x30]
100668350:     	mov	x0, x26
100668354:     	blr	x8
100668358:     	cbz	w23, 0x100668388 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5970>
10066835c:     	cmn	w23, #0x1
100668360:     	b.ne	0x1006683b0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5998>
100668364:     	ldr	x8, [sp, #0x108]
100668368:     	ldr	q0, [x8, #0x60]
10066836c:     	stur	q0, [x29, #-0xc0]
100668370:     	ldr	x8, [x8, #0x70]
100668374:     	stur	x8, [x29, #-0xb0]
100668378:     	stp	xzr, xzr, [x25, #0x8]
10066837c:     	str	xzr, [x25]
100668380:     	mov	w26, #0x7e              ; =126
100668384:     	b	0x10066845c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5a44>
100668388:     	sub	x1, x29, #0xc0
10066838c:     	ldr	x0, [sp, #0x108]
100668390:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100668394:     	tbz	w0, #0x0, 0x10066843c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5a24>
100668398:     	mov	w26, #0x0               ; =0
10066839c:     	b	0x100668440 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5a28>
1006683a0:     	mov	w26, #0x75              ; =117
1006683a4:     	ldur	x8, [x29, #-0xb0]
1006683a8:     	cbnz	x8, 0x100667d68 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5350>
1006683ac:     	b	0x100667d7c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5364>
1006683b0:     	ldr	x8, [sp, #0x108]
1006683b4:     	ldr	x0, [x8, #0x140]
1006683b8:     	ldr	x9, [sp, #0xd8]
1006683bc:     	str	x9, [x8, #0x140]
1006683c0:     	cbz	x0, 0x1006683e0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x59c8>
1006683c4:     	ldr	x8, [x0]
1006683c8:     	subs	x8, x8, #0x1
1006683cc:     	str	x8, [x0]
1006683d0:     	b.ne	0x1006683e0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x59c8>
1006683d4:     	ldr	x8, [x0, #0x8]
1006683d8:     	ldr	x8, [x8, #0x30]
1006683dc:     	blr	x8
1006683e0:     	ldr	x9, [sp, #0xf8]
1006683e4:     	ldr	x8, [x9]
1006683e8:     	subs	x8, x8, #0x1
1006683ec:     	str	x8, [x9]
1006683f0:     	b.eq	0x100668514 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5afc>
1006683f4:     	ldr	x8, [x21]
1006683f8:     	subs	x8, x8, #0x1
1006683fc:     	str	x8, [x21]
100668400:     	b.ne	0x100668534 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5b1c>
100668404:     	mov	x0, x21
100668408:     	ldr	x8, [x21, #0x8]
10066840c:     	ldr	x8, [x8, #0x30]
100668410:     	blr	x8
100668414:     	ldr	x8, [x22]
100668418:     	subs	x8, x8, #0x1
10066841c:     	str	x8, [x22]
100668420:     	b.eq	0x100668544 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5b2c>
100668424:     	stur	x27, [x29, #-0x80]
100668428:     	ldr	x0, [sp, #0x108]
10066842c:     	ldr	x1, [sp, #0xf0]
100668430:     	bl	0x10256fa2c <_BUILTIN_LEN>
100668434:     	cbnz	x0, 0x100668568 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5b50>
100668438:     	b	0x100668b00 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x60e8>
10066843c:     	mov	w26, #0x7e              ; =126
100668440:     	ldur	x8, [x29, #-0xb0]
100668444:     	cbz	x8, 0x10066845c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5a44>
100668448:     	ldr	x9, [x8, #0x18]
10066844c:     	cmp	x9, x24
100668450:     	b.ne	0x10066845c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5a44>
100668454:     	ldr	w8, [x8, #0x24]
100668458:     	str	w8, [x24, #0x28]
10066845c:     	ldur	q0, [x29, #-0xc0]
100668460:     	stur	q0, [x29, #-0x80]
100668464:     	ldur	x8, [x29, #-0xb0]
100668468:     	stur	x8, [x29, #-0x70]
10066846c:     	stp	xzr, xzr, [x29, #-0xb8]
100668470:     	stur	xzr, [x29, #-0xc0]
100668474:     	ldr	x8, [sp, #0x108]
100668478:     	ldr	x0, [x8, #0x140]
10066847c:     	ldr	x9, [sp, #0xd8]
100668480:     	str	x9, [x8, #0x140]
100668484:     	cbz	x0, 0x1006684a4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5a8c>
100668488:     	ldr	x8, [x0]
10066848c:     	subs	x8, x8, #0x1
100668490:     	str	x8, [x0]
100668494:     	b.ne	0x1006684a4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5a8c>
100668498:     	ldr	x8, [x0, #0x8]
10066849c:     	ldr	x8, [x8, #0x30]
1006684a0:     	blr	x8
1006684a4:     	ldur	q0, [x29, #-0x80]
1006684a8:     	stur	q0, [x29, #-0x100]
1006684ac:     	ldur	x8, [x29, #-0x70]
1006684b0:     	stur	x8, [x29, #-0xf0]
1006684b4:     	stp	xzr, xzr, [x29, #-0xb8]
1006684b8:     	stur	xzr, [x29, #-0xc0]
1006684bc:     	ldr	w8, [sp, #0x94]
1006684c0:     	cbnz	w8, 0x100668500 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5ae8>
1006684c4:     	mov	w8, #0x7e               ; =126
1006684c8:     	str	w8, [x24, #0x28]
1006684cc:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006684d0:     	ldr	x2, [x8, #0x198]
1006684d4:     	ldr	x0, [sp, #0x108]
1006684d8:     	mov	x1, x22
1006684dc:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1006684e0:     	cbz	x0, 0x100668a30 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x6018>
1006684e4:     	ldr	x8, [x0]
1006684e8:     	subs	x8, x8, #0x1
1006684ec:     	str	x8, [x0]
1006684f0:     	b.ne	0x100668500 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5ae8>
1006684f4:     	ldr	x8, [x0, #0x8]
1006684f8:     	ldr	x8, [x8, #0x30]
1006684fc:     	blr	x8
100668500:     	ldur	q0, [x29, #-0x80]
100668504:     	stur	q0, [x29, #-0xc0]
100668508:     	ldur	x8, [x29, #-0x70]
10066850c:     	stur	x8, [x29, #-0xb0]
100668510:     	b	0x100668a58 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x6040>
100668514:     	ldr	x0, [sp, #0xf8]
100668518:     	ldr	x8, [x0, #0x8]
10066851c:     	ldr	x8, [x8, #0x30]
100668520:     	blr	x8
100668524:     	ldr	x8, [x21]
100668528:     	subs	x8, x8, #0x1
10066852c:     	str	x8, [x21]
100668530:     	b.eq	0x100668404 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x59ec>
100668534:     	ldr	x8, [x22]
100668538:     	subs	x8, x8, #0x1
10066853c:     	str	x8, [x22]
100668540:     	b.ne	0x100668424 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5a0c>
100668544:     	ldr	x8, [x22, #0x8]
100668548:     	ldr	x8, [x8, #0x30]
10066854c:     	mov	x0, x22
100668550:     	blr	x8
100668554:     	stur	x27, [x29, #-0x80]
100668558:     	ldr	x0, [sp, #0x108]
10066855c:     	ldr	x1, [sp, #0xf0]
100668560:     	bl	0x10256fa2c <_BUILTIN_LEN>
100668564:     	cbz	x0, 0x100668b00 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x60e8>
100668568:     	mov	x23, x0
10066856c:     	sub	x0, x29, #0x80
100668570:     	mov	x1, x23
100668574:     	bl	0x102579a8c <_INPLACE_OPERATION_ADD_OBJECT_LONG>
100668578:     	mov	x25, x0
10066857c:     	ldr	x8, [x23]
100668580:     	subs	x8, x8, #0x1
100668584:     	str	x8, [x23]
100668588:     	b.ne	0x10066859c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5b84>
10066858c:     	ldr	x8, [x23, #0x8]
100668590:     	ldr	x8, [x8, #0x30]
100668594:     	mov	x0, x23
100668598:     	blr	x8
10066859c:     	tbz	w25, #0x0, 0x100668b00 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x60e8>
1006685a0:     	str	xzr, [sp, #0xf8]
1006685a4:     	ldur	x27, [x29, #-0x80]
1006685a8:     	mov	x0, x27
1006685ac:     	ldr	x1, [sp, #0xe8]
1006685b0:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
1006685b4:     	cmp	w0, #0x1
1006685b8:     	b.ne	0x100667f78 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5560>
1006685bc:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006685c0:     	ldr	x1, [x8, #0x368]
1006685c4:     	mov	x0, x19
1006685c8:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1006685cc:     	cmp	w0, #0x1
1006685d0:     	b.eq	0x100668604 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5bec>
1006685d4:     	cmn	w0, #0x1
1006685d8:     	b.ne	0x100668654 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5c3c>
1006685dc:     	mov	x3, #0x0                ; =0
1006685e0:     	ldr	x9, [sp, #0x108]
1006685e4:     	ldr	q0, [x9, #0x60]
1006685e8:     	stur	q0, [x29, #-0xc0]
1006685ec:     	ldr	x8, [x9, #0x70]
1006685f0:     	stur	x8, [x29, #-0xb0]
1006685f4:     	stp	xzr, xzr, [x9, #0x68]
1006685f8:     	str	xzr, [x9, #0x60]
1006685fc:     	mov	w1, #0x82               ; =130
100668600:     	b	0x100668994 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5f7c>
100668604:     	adrp	x26, 0x1025fb000 <__MergedGlobals.98+0x20>
100668608:     	add	x26, x26, #0x398
10066860c:     	ldr	x23, [x26, #0x10]
100668610:     	mov	w0, #0x3                ; =3
100668614:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100668618:     	mov	x24, x0
10066861c:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100668620:     	ldr	x2, [x2, #0x380]
100668624:     	mov	x1, x23
100668628:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10066862c:     	ldr	x1, [x26]
100668630:     	mov	x0, x24
100668634:     	mov	x2, x27
100668638:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10066863c:     	ldr	x1, [x26, #0xc0]
100668640:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100668644:     	ldr	x2, [x2, #0x3a0]
100668648:     	str	x24, [sp, #0xd8]
10066864c:     	mov	x0, x24
100668650:     	b	0x100668964 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5f4c>
100668654:     	bl	0x100660d04 <_module_var_accessor_backend$services$canvas_collaboration$assets$file_hash>
100668658:     	cbz	x0, 0x100668b2c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x6114>
10066865c:     	mov	x1, x0
100668660:     	mov	w8, #0x84               ; =132
100668664:     	str	w8, [x24, #0x28]
100668668:     	ldr	x0, [sp, #0x108]
10066866c:     	ldr	x2, [sp, #0xc8]
100668670:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100668674:     	cbz	x0, 0x1006686b8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5ca0>
100668678:     	mov	x23, x0
10066867c:     	mov	x1, x28
100668680:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
100668684:     	mov	x26, x0
100668688:     	ldr	x8, [x23]
10066868c:     	subs	x8, x8, #0x1
100668690:     	str	x8, [x23]
100668694:     	b.ne	0x1006686a8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5c90>
100668698:     	ldr	x8, [x23, #0x8]
10066869c:     	ldr	x8, [x8, #0x30]
1006686a0:     	mov	x0, x23
1006686a4:     	blr	x8
1006686a8:     	cmp	w26, #0x1
1006686ac:     	b.eq	0x1006686e0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5cc8>
1006686b0:     	cmn	w26, #0x1
1006686b4:     	b.ne	0x1006687a4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5d8c>
1006686b8:     	mov	x3, #0x0                ; =0
1006686bc:     	ldr	x9, [sp, #0x108]
1006686c0:     	ldr	q0, [x9, #0x60]
1006686c4:     	stur	q0, [x29, #-0xc0]
1006686c8:     	ldr	x8, [x9, #0x70]
1006686cc:     	stur	x8, [x29, #-0xb0]
1006686d0:     	stp	xzr, xzr, [x9, #0x68]
1006686d4:     	str	xzr, [x9, #0x60]
1006686d8:     	mov	w1, #0x84               ; =132
1006686dc:     	b	0x100668994 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5f7c>
1006686e0:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1006686e4:     	mov	x1, x0
1006686e8:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006686ec:     	ldr	x2, [x8, #0x420]
1006686f0:     	ldr	x0, [sp, #0x108]
1006686f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006686f8:     	cbz	x0, 0x1006689e0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5fc8>
1006686fc:     	mov	x26, x0
100668700:     	mov	w8, #0x85               ; =133
100668704:     	str	w8, [x24, #0x28]
100668708:     	ldr	x0, [sp, #0x108]
10066870c:     	mov	x1, x26
100668710:     	ldr	x2, [sp, #0xc8]
100668714:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100668718:     	mov	x23, x0
10066871c:     	ldr	x8, [x26]
100668720:     	subs	x8, x8, #0x1
100668724:     	str	x8, [x26]
100668728:     	b.ne	0x10066873c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5d24>
10066872c:     	ldr	x8, [x26, #0x8]
100668730:     	ldr	x8, [x8, #0x30]
100668734:     	mov	x0, x26
100668738:     	blr	x8
10066873c:     	cbz	x23, 0x1006689e0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5fc8>
100668740:     	ldr	x8, [x23]
100668744:     	subs	x8, x8, #0x1
100668748:     	str	x8, [x23]
10066874c:     	b.ne	0x100668760 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5d48>
100668750:     	ldr	x8, [x23, #0x8]
100668754:     	ldr	x8, [x8, #0x30]
100668758:     	mov	x0, x23
10066875c:     	blr	x8
100668760:     	bl	0x10065d6e0 <_module_var_accessor_backend$services$canvas_collaboration$assets$require>
100668764:     	cbz	x0, 0x100668b48 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x6130>
100668768:     	mov	x1, x0
10066876c:     	mov	w8, #0x86               ; =134
100668770:     	str	w8, [x24, #0x28]
100668774:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100668778:     	ldr	x2, [x8, #0x460]
10066877c:     	ldr	x0, [sp, #0x108]
100668780:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100668784:     	cbz	x0, 0x100668b68 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x6150>
100668788:     	ldr	x8, [x0]
10066878c:     	subs	x8, x8, #0x1
100668790:     	str	x8, [x0]
100668794:     	b.ne	0x1006687a4 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5d8c>
100668798:     	ldr	x8, [x0, #0x8]
10066879c:     	ldr	x8, [x8, #0x30]
1006687a0:     	blr	x8
1006687a4:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1006687a8:     	mov	x1, x0
1006687ac:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
1006687b0:     	ldr	x2, [x8, #0x468]
1006687b4:     	ldr	x0, [sp, #0x108]
1006687b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006687bc:     	cbz	x0, 0x1006689b8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5fa0>
1006687c0:     	mov	x23, x0
1006687c4:     	mov	w8, #0x87               ; =135
1006687c8:     	str	w8, [x24, #0x28]
1006687cc:     	ldr	x9, [sp, #0xc8]
1006687d0:     	ldr	x8, [sp, #0xa8]
1006687d4:     	stp	x9, x8, [x29, #-0x80]
1006687d8:     	sub	x2, x29, #0x80
1006687dc:     	ldr	x0, [sp, #0x108]
1006687e0:     	mov	x1, x23
1006687e4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006687e8:     	mov	x26, x0
1006687ec:     	ldr	x8, [x23]
1006687f0:     	subs	x8, x8, #0x1
1006687f4:     	str	x8, [x23]
1006687f8:     	b.ne	0x10066880c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5df4>
1006687fc:     	ldr	x8, [x23, #0x8]
100668800:     	ldr	x8, [x8, #0x30]
100668804:     	mov	x0, x23
100668808:     	blr	x8
10066880c:     	cbz	x26, 0x1006689b8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5fa0>
100668810:     	ldr	x8, [x26]
100668814:     	subs	x8, x8, #0x1
100668818:     	str	x8, [x26]
10066881c:     	b.ne	0x100668830 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5e18>
100668820:     	ldr	x8, [x26, #0x8]
100668824:     	ldr	x8, [x8, #0x30]
100668828:     	mov	x0, x26
10066882c:     	blr	x8
100668830:     	adrp	x22, 0x1025fb000 <__MergedGlobals.98+0x20>
100668834:     	add	x22, x22, #0x1b8
100668838:     	ldr	x25, [x22, #0x260]
10066883c:     	ldr	x26, [sp, #0x108]
100668840:     	mov	x0, x26
100668844:     	mov	w1, #0x4                ; =4
100668848:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10066884c:     	mov	x23, x0
100668850:     	ldp	x10, x9, [sp, #0xe0]
100668854:     	ldr	x8, [x10]
100668858:     	add	x8, x8, #0x1
10066885c:     	str	x8, [x10]
100668860:     	str	x10, [x0, #0x18]
100668864:     	ldr	x8, [x28]
100668868:     	add	x8, x8, #0x1
10066886c:     	str	x8, [x28]
100668870:     	str	x28, [x0, #0x20]
100668874:     	ldr	x8, [x9]
100668878:     	add	x8, x8, #0x1
10066887c:     	str	x8, [x9]
100668880:     	str	x9, [x0, #0x28]
100668884:     	ldr	x9, [sp, #0x98]
100668888:     	ldr	x8, [x9]
10066888c:     	add	x8, x8, #0x1
100668890:     	str	x8, [x9]
100668894:     	str	x9, [x0, #0x30]
100668898:     	mov	w8, #0x88               ; =136
10066889c:     	str	w8, [x24, #0x28]
1006688a0:     	stp	x25, x0, [x29, #-0x80]
1006688a4:     	ldr	x2, [x22]
1006688a8:     	sub	x3, x29, #0x80
1006688ac:     	mov	x0, x26
1006688b0:     	ldr	x1, [sp, #0xb8]
1006688b4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1006688b8:     	mov	x26, x0
1006688bc:     	ldr	x8, [x23]
1006688c0:     	subs	x8, x8, #0x1
1006688c4:     	str	x8, [x23]
1006688c8:     	b.ne	0x1006688dc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5ec4>
1006688cc:     	ldr	x8, [x23, #0x8]
1006688d0:     	ldr	x8, [x8, #0x30]
1006688d4:     	mov	x0, x23
1006688d8:     	blr	x8
1006688dc:     	cbz	x26, 0x100668a08 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5ff0>
1006688e0:     	ldr	x8, [x26]
1006688e4:     	subs	x8, x8, #0x1
1006688e8:     	str	x8, [x26]
1006688ec:     	b.ne	0x100668900 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5ee8>
1006688f0:     	ldr	x8, [x26, #0x8]
1006688f4:     	ldr	x8, [x8, #0x30]
1006688f8:     	mov	x0, x26
1006688fc:     	blr	x8
100668900:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100668904:     	ldr	x22, [x8, #0x3a8]
100668908:     	mov	x0, x27
10066890c:     	ldr	x1, [sp, #0xe8]
100668910:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
100668914:     	cbz	x0, 0x100668970 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5f58>
100668918:     	mov	x23, x0
10066891c:     	mov	w0, #0x2                ; =2
100668920:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100668924:     	str	x0, [sp, #0xd8]
100668928:     	mov	x1, x22
10066892c:     	mov	x2, x23
100668930:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100668934:     	ldr	x8, [x23]
100668938:     	subs	x8, x8, #0x1
10066893c:     	str	x8, [x23]
100668940:     	b.ne	0x100668954 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5f3c>
100668944:     	ldr	x8, [x23, #0x8]
100668948:     	ldr	x8, [x8, #0x30]
10066894c:     	mov	x0, x23
100668950:     	blr	x8
100668954:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100668958:     	ldr	x1, [x8, #0x398]
10066895c:     	ldr	x0, [sp, #0xd8]
100668960:     	mov	x2, x27
100668964:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100668968:     	mov	x23, #0x0               ; =0
10066896c:     	b	0x100665210 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x27f8>
100668970:     	mov	x3, #0x0                ; =0
100668974:     	ldr	x9, [sp, #0x108]
100668978:     	ldr	q0, [x9, #0x60]
10066897c:     	stur	q0, [x29, #-0xc0]
100668980:     	ldr	x8, [x9, #0x70]
100668984:     	stur	x8, [x29, #-0xb0]
100668988:     	stp	xzr, xzr, [x9, #0x68]
10066898c:     	str	xzr, [x9, #0x60]
100668990:     	mov	w1, #0x89               ; =137
100668994:     	ldp	x12, x9, [sp, #0xc8]
100668998:     	mov	x10, x28
10066899c:     	ldp	x11, x16, [sp, #0xe0]
1006689a0:     	ldp	x14, x13, [sp, #0xa0]
1006689a4:     	ldr	x15, [sp, #0xb0]
1006689a8:     	ldr	x2, [sp, #0x98]
1006689ac:     	ldp	x17, x25, [sp, #0xf0]
1006689b0:     	mov	x0, x27
1006689b4:     	b	0x100662e6c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x454>
1006689b8:     	mov	x3, #0x0                ; =0
1006689bc:     	ldr	x9, [sp, #0x108]
1006689c0:     	ldr	q0, [x9, #0x60]
1006689c4:     	stur	q0, [x29, #-0xc0]
1006689c8:     	ldr	x8, [x9, #0x70]
1006689cc:     	stur	x8, [x29, #-0xb0]
1006689d0:     	stp	xzr, xzr, [x9, #0x68]
1006689d4:     	str	xzr, [x9, #0x60]
1006689d8:     	mov	w1, #0x87               ; =135
1006689dc:     	b	0x100668994 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5f7c>
1006689e0:     	mov	x3, #0x0                ; =0
1006689e4:     	ldr	x9, [sp, #0x108]
1006689e8:     	ldr	q0, [x9, #0x60]
1006689ec:     	stur	q0, [x29, #-0xc0]
1006689f0:     	ldr	x8, [x9, #0x70]
1006689f4:     	stur	x8, [x29, #-0xb0]
1006689f8:     	stp	xzr, xzr, [x9, #0x68]
1006689fc:     	str	xzr, [x9, #0x60]
100668a00:     	mov	w1, #0x85               ; =133
100668a04:     	b	0x100668994 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5f7c>
100668a08:     	mov	x3, #0x0                ; =0
100668a0c:     	ldr	x9, [sp, #0x108]
100668a10:     	ldr	q0, [x9, #0x60]
100668a14:     	stur	q0, [x29, #-0xc0]
100668a18:     	ldr	x8, [x9, #0x70]
100668a1c:     	stur	x8, [x29, #-0xb0]
100668a20:     	stp	xzr, xzr, [x9, #0x68]
100668a24:     	str	xzr, [x9, #0x60]
100668a28:     	mov	w1, #0x88               ; =136
100668a2c:     	b	0x100668994 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5f7c>
100668a30:     	ldr	x8, [sp, #0x108]
100668a34:     	ldr	q0, [x8, #0x60]
100668a38:     	stur	q0, [x29, #-0xc0]
100668a3c:     	ldr	x8, [x8, #0x70]
100668a40:     	stur	x8, [x29, #-0xb0]
100668a44:     	stp	xzr, xzr, [x25, #0x8]
100668a48:     	str	xzr, [x25]
100668a4c:     	sub	x0, x29, #0x100
100668a50:     	bl	0x10065eadc <_RELEASE_ERROR_OCCURRED_STATE>
100668a54:     	mov	w26, #0x7e              ; =126
100668a58:     	mov	x23, x21
100668a5c:     	ldur	q0, [x29, #-0xc0]
100668a60:     	str	q0, [sp, #0x130]
100668a64:     	ldur	x8, [x29, #-0xb0]
100668a68:     	str	x8, [sp, #0x140]
100668a6c:     	stp	xzr, xzr, [x29, #-0xb8]
100668a70:     	stur	xzr, [x29, #-0xc0]
100668a74:     	ldr	x9, [sp, #0xf8]
100668a78:     	ldr	x8, [x9]
100668a7c:     	subs	x8, x8, #0x1
100668a80:     	str	x8, [x9]
100668a84:     	b.ne	0x100668a98 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x6080>
100668a88:     	ldr	x0, [sp, #0xf8]
100668a8c:     	ldr	x8, [x0, #0x8]
100668a90:     	ldr	x8, [x8, #0x30]
100668a94:     	blr	x8
100668a98:     	cbz	x21, 0x100668abc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x60a4>
100668a9c:     	ldr	x8, [x21]
100668aa0:     	subs	x8, x8, #0x1
100668aa4:     	str	x8, [x21]
100668aa8:     	b.ne	0x100668abc <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x60a4>
100668aac:     	ldr	x8, [x21, #0x8]
100668ab0:     	ldr	x8, [x8, #0x30]
100668ab4:     	mov	x0, x21
100668ab8:     	blr	x8
100668abc:     	cbz	x22, 0x100668ae0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x60c8>
100668ac0:     	ldr	x8, [x22]
100668ac4:     	subs	x8, x8, #0x1
100668ac8:     	str	x8, [x22]
100668acc:     	b.ne	0x100668ae0 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x60c8>
100668ad0:     	ldr	x8, [x22, #0x8]
100668ad4:     	ldr	x8, [x8, #0x30]
100668ad8:     	mov	x0, x22
100668adc:     	blr	x8
100668ae0:     	mov	x3, #0x0                ; =0
100668ae4:     	mov	x25, #0x0               ; =0
100668ae8:     	ldr	q0, [sp, #0x130]
100668aec:     	stur	q0, [x29, #-0xc0]
100668af0:     	ldr	x8, [sp, #0x140]
100668af4:     	stur	x8, [x29, #-0xb0]
100668af8:     	mov	x21, x23
100668afc:     	b	0x100667e98 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5480>
100668b00:     	mov	x3, #0x0                ; =0
100668b04:     	mov	x25, #0x0               ; =0
100668b08:     	ldr	x9, [sp, #0x108]
100668b0c:     	ldr	q0, [x9, #0x60]
100668b10:     	stur	q0, [x29, #-0xc0]
100668b14:     	ldr	x8, [x9, #0x70]
100668b18:     	stur	x8, [x29, #-0xb0]
100668b1c:     	stp	xzr, xzr, [x9, #0x68]
100668b20:     	str	xzr, [x9, #0x60]
100668b24:     	mov	w1, #0x80               ; =128
100668b28:     	b	0x10066755c <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x4b44>
100668b2c:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100668b30:     	ldr	x2, [x8, #0x248]
100668b34:     	sub	x1, x29, #0xc0
100668b38:     	ldr	x0, [sp, #0x108]
100668b3c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100668b40:     	mov	x3, #0x0                ; =0
100668b44:     	b	0x1006686d8 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5cc0>
100668b48:     	adrp	x8, 0x1025fb000 <__MergedGlobals.98+0x20>
100668b4c:     	ldr	x2, [x8, #0x120]
100668b50:     	sub	x1, x29, #0xc0
100668b54:     	ldr	x0, [sp, #0x108]
100668b58:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100668b5c:     	mov	x3, #0x0                ; =0
100668b60:     	mov	w1, #0x86               ; =134
100668b64:     	b	0x100668994 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5f7c>
100668b68:     	mov	x3, #0x0                ; =0
100668b6c:     	ldr	x9, [sp, #0x108]
100668b70:     	ldr	q0, [x9, #0x60]
100668b74:     	stur	q0, [x29, #-0xc0]
100668b78:     	ldr	x8, [x9, #0x70]
100668b7c:     	stur	x8, [x29, #-0xb0]
100668b80:     	stp	xzr, xzr, [x9, #0x68]
100668b84:     	str	xzr, [x9, #0x60]
100668b88:     	mov	w1, #0x86               ; =134
100668b8c:     	b	0x100668994 <_impl_backend$services$canvas_collaboration$assets$$$function__7_transfer_asset+0x5f7c>

