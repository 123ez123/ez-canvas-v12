; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.custom_provider_catalog_documents
; NOT original source code.

000000010089d048 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents>:
10089d048:     	stp	x28, x27, [sp, #-0x60]!
10089d04c:     	stp	x26, x25, [sp, #0x10]
10089d050:     	stp	x24, x23, [sp, #0x20]
10089d054:     	stp	x22, x21, [sp, #0x30]
10089d058:     	stp	x20, x19, [sp, #0x40]
10089d05c:     	stp	x29, x30, [sp, #0x50]
10089d060:     	add	x29, sp, #0x50
10089d064:     	sub	sp, sp, #0x230
10089d068:     	mov	x22, x0
10089d06c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089d070:     	ldr	x8, [x8, #0x10]
10089d074:     	ldr	x8, [x8]
10089d078:     	stur	x8, [x29, #-0x60]
10089d07c:     	ldp	x28, x21, [x2]
10089d080:     	ldr	x19, [x2, #0x10]
10089d084:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
10089d088:     	mov	x25, x0
10089d08c:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
10089d090:     	str	x0, [sp, #0x150]
10089d094:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
10089d098:     	str	x0, [sp, #0x158]
10089d09c:     	stp	xzr, xzr, [x29, #-0xe0]
10089d0a0:     	stur	xzr, [x29, #-0xd0]
10089d0a4:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089d0a8:     	ldr	x26, [x8, #0x928]
10089d0ac:     	cbz	x26, 0x10089d0ec <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xa4>
10089d0b0:     	ldr	x8, [x26]
10089d0b4:     	cmp	x8, #0x2
10089d0b8:     	b.lt	0x10089d0c8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x80>
10089d0bc:     	sub	x8, x8, #0x1
10089d0c0:     	str	x8, [x26]
10089d0c4:     	b	0x10089d0ec <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xa4>
10089d0c8:     	ldr	x9, [x26, #0x10]
10089d0cc:     	cbz	x9, 0x10089d114 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xcc>
10089d0d0:     	subs	x8, x8, #0x1
10089d0d4:     	str	x8, [x26]
10089d0d8:     	b.ne	0x10089d0ec <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xa4>
10089d0dc:     	ldr	x8, [x26, #0x8]
10089d0e0:     	ldr	x8, [x8, #0x30]
10089d0e4:     	mov	x0, x26
10089d0e8:     	blr	x8
10089d0ec:     	adrp	x20, 0x102607000 <_mod_consts+0x980>
10089d0f0:     	add	x20, x20, #0x920
10089d0f4:     	ldr	x1, [x20]
10089d0f8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10089d0fc:     	ldr	x2, [x8, #0xb50]
10089d100:     	mov	x0, x22
10089d104:     	mov	w3, #0xa0               ; =160
10089d108:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10089d10c:     	mov	x26, x0
10089d110:     	str	x0, [x20, #0x8]
10089d114:     	str	x21, [sp, #0x100]
10089d118:     	ldr	x9, [x22, #0x38]
10089d11c:     	add	x10, x26, #0x58
10089d120:     	ldr	x8, [x9, #0x8]
10089d124:     	str	x8, [x26, #0x88]
10089d128:     	str	x10, [x9, #0x8]
10089d12c:     	cbz	x8, 0x10089d178 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x130>
10089d130:     	ldrb	w9, [x8, #0x45]
10089d134:     	cmp	w9, #0x1
10089d138:     	b.eq	0x10089d158 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x110>
10089d13c:     	ldr	x9, [x8, #0x38]
10089d140:     	ldr	x10, [x8, #0x20]
10089d144:     	ldrsw	x11, [x10, #0xa8]
10089d148:     	add	x10, x10, x11, lsl #1
10089d14c:     	add	x10, x10, #0xb8
10089d150:     	cmp	x9, x10
10089d154:     	b.lo	0x10089d178 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x130>
10089d158:     	ldr	x9, [x26, #0x80]
10089d15c:     	cbz	x9, 0x10089d178 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x130>
10089d160:     	ldr	x8, [x8, #0x28]
10089d164:     	str	x8, [x9, #0x10]
10089d168:     	cbz	x8, 0x10089d178 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x130>
10089d16c:     	ldr	x9, [x8]
10089d170:     	add	x9, x9, #0x1
10089d174:     	str	x9, [x8]
10089d178:     	str	wzr, [x26, #0x40]
10089d17c:     	ldr	x8, [x26]
10089d180:     	add	x8, x8, #0x1
10089d184:     	str	x8, [x26]
10089d188:     	adrp	x24, 0x102607000 <_mod_consts+0x980>
10089d18c:     	ldr	x2, [x24, #0x950]
10089d190:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089d194:     	ldr	x3, [x3, #0x388]
10089d198:     	mov	x0, x22
10089d19c:     	mov	x1, x28
10089d1a0:     	bl	0x10240d60c <_BUILTIN_GETATTR>
10089d1a4:     	str	x28, [sp, #0x148]
10089d1a8:     	cbz	x0, 0x10089d2c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x278>
10089d1ac:     	mov	x8, x0
10089d1b0:     	ldr	x0, [x25, #0x10]
10089d1b4:     	str	x8, [x25, #0x10]
10089d1b8:     	cbz	x0, 0x10089d1d8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x190>
10089d1bc:     	ldr	x8, [x0]
10089d1c0:     	subs	x8, x8, #0x1
10089d1c4:     	str	x8, [x0]
10089d1c8:     	b.ne	0x10089d1d8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x190>
10089d1cc:     	ldr	x8, [x0, #0x8]
10089d1d0:     	ldr	x8, [x8, #0x30]
10089d1d4:     	blr	x8
10089d1d8:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089d1dc:     	ldr	x20, [x8, #0x958]
10089d1e0:     	adrp	x27, 0x1025d1000 <_global_constants+0x88>
10089d1e4:     	add	x27, x27, #0x390
10089d1e8:     	ldr	x21, [x27]
10089d1ec:     	ldr	x2, [x20, #0x18]
10089d1f0:     	cmn	x2, #0x1
10089d1f4:     	b.ne	0x10089d210 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1c8>
10089d1f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089d1fc:     	ldr	x8, [x8, #0x2c0]
10089d200:     	ldr	x8, [x8, #0x78]
10089d204:     	mov	x0, x20
10089d208:     	blr	x8
10089d20c:     	mov	x2, x0
10089d210:     	ldr	x8, [x21, #0x20]
10089d214:     	ldrb	w8, [x8, #0xa]
10089d218:     	cbz	w8, 0x10089e758 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1710>
10089d21c:     	sub	x3, x29, #0x80
10089d220:     	mov	x0, x21
10089d224:     	mov	x1, x20
10089d228:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
10089d22c:     	ldur	x8, [x29, #-0x80]
10089d230:     	cbz	x8, 0x10089e770 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1728>
10089d234:     	ldr	x1, [x8]
10089d238:     	cbz	x1, 0x10089e770 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1728>
10089d23c:     	ldr	x2, [x25, #0x10]
10089d240:     	mov	w8, #0xa                ; =10
10089d244:     	str	w8, [x26, #0x28]
10089d248:     	mov	x0, x22
10089d24c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10089d250:     	cbz	x0, 0x10089d314 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2cc>
10089d254:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089d258:     	ldr	x8, [x8, #0x3a0]
10089d25c:     	mov	x23, x8
10089d260:     	cmp	x0, x8
10089d264:     	b.eq	0x10089d31c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2d4>
10089d268:     	mov	w20, #0x0               ; =0
10089d26c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089d270:     	ldr	x8, [x8, #0x380]
10089d274:     	cmp	x0, x8
10089d278:     	b.eq	0x10089d34c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x304>
10089d27c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089d280:     	ldr	x8, [x8, #0x388]
10089d284:     	cmp	x0, x8
10089d288:     	ldr	x21, [sp, #0x100]
10089d28c:     	b.eq	0x10089d350 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x308>
10089d290:     	ldr	x8, [x0, #0x8]
10089d294:     	ldr	x9, [x8, #0x60]
10089d298:     	cbz	x9, 0x10089d324 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2dc>
10089d29c:     	ldr	x9, [x9, #0x48]
10089d2a0:     	cbz	x9, 0x10089d324 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2dc>
10089d2a4:     	mov	x21, x0
10089d2a8:     	blr	x9
10089d2ac:     	sxtw	x0, w0
10089d2b0:     	cmp	x0, #0x0
10089d2b4:     	b.le	0x10089d344 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2fc>
10089d2b8:     	mov	w20, #0x1               ; =1
10089d2bc:     	b	0x10089d348 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x300>
10089d2c0:     	mov	x17, #0x0               ; =0
10089d2c4:     	mov	x2, #0x0                ; =0
10089d2c8:     	mov	x16, #0x0               ; =0
10089d2cc:     	mov	x14, #0x0               ; =0
10089d2d0:     	mov	x3, #0x0                ; =0
10089d2d4:     	mov	x15, #0x0               ; =0
10089d2d8:     	mov	x13, #0x0               ; =0
10089d2dc:     	mov	x24, #0x0               ; =0
10089d2e0:     	mov	x20, #0x0               ; =0
10089d2e4:     	mov	x23, #0x0               ; =0
10089d2e8:     	mov	x11, #0x0               ; =0
10089d2ec:     	mov	x9, #0x0                ; =0
10089d2f0:     	mov	x10, #0x0               ; =0
10089d2f4:     	ldr	q0, [x22, #0x60]
10089d2f8:     	stur	q0, [x29, #-0xe0]
10089d2fc:     	ldr	x8, [x22, #0x70]
10089d300:     	stur	x8, [x29, #-0xd0]
10089d304:     	stp	xzr, xzr, [x22, #0x68]
10089d308:     	str	xzr, [x22, #0x60]
10089d30c:     	mov	w1, #0x9                ; =9
10089d310:     	b	0x10089d3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x378>
10089d314:     	mov	x17, #0x0               ; =0
10089d318:     	b	0x10089d374 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x32c>
10089d31c:     	mov	w20, #0x1               ; =1
10089d320:     	b	0x10089d34c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x304>
10089d324:     	ldr	x9, [x8, #0x70]
10089d328:     	cbz	x9, 0x10089dba8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xb60>
10089d32c:     	ldr	x9, [x9]
10089d330:     	cbz	x9, 0x10089dba8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xb60>
10089d334:     	mov	x21, x0
10089d338:     	blr	x9
10089d33c:     	cmp	x0, #0x0
10089d340:     	b.gt	0x10089d2b8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x270>
10089d344:     	csetm	w20, ne
10089d348:     	mov	x0, x21
10089d34c:     	ldr	x21, [sp, #0x100]
10089d350:     	ldr	x8, [x0]
10089d354:     	subs	x8, x8, #0x1
10089d358:     	str	x8, [x0]
10089d35c:     	b.eq	0x10089dc34 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xbec>
10089d360:     	cbz	w20, 0x10089dc44 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xbfc>
10089d364:     	cmn	w20, #0x1
10089d368:     	b.ne	0x10089d9d0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x988>
10089d36c:     	mov	x17, #0x0               ; =0
10089d370:     	mov	x0, #0x0                ; =0
10089d374:     	mov	x2, #0x0                ; =0
10089d378:     	mov	x16, #0x0               ; =0
10089d37c:     	mov	x14, #0x0               ; =0
10089d380:     	mov	x3, #0x0                ; =0
10089d384:     	mov	x15, #0x0               ; =0
10089d388:     	mov	x13, #0x0               ; =0
10089d38c:     	mov	x24, #0x0               ; =0
10089d390:     	mov	x20, #0x0               ; =0
10089d394:     	mov	x23, #0x0               ; =0
10089d398:     	mov	x11, #0x0               ; =0
10089d39c:     	mov	x9, #0x0                ; =0
10089d3a0:     	mov	x10, #0x0               ; =0
10089d3a4:     	ldr	q0, [x22, #0x60]
10089d3a8:     	stur	q0, [x29, #-0xe0]
10089d3ac:     	ldr	x8, [x22, #0x70]
10089d3b0:     	stur	x8, [x29, #-0xd0]
10089d3b4:     	stp	xzr, xzr, [x22, #0x68]
10089d3b8:     	str	xzr, [x22, #0x60]
10089d3bc:     	mov	w1, #0xa                ; =10
10089d3c0:     	stp	x25, x19, [sp, #0x108]
10089d3c4:     	stp	x22, x0, [sp, #0x118]
10089d3c8:     	ldur	x21, [x29, #-0xd0]
10089d3cc:     	stp	x14, x15, [sp, #0x138]
10089d3d0:     	stp	x17, x16, [sp, #0x128]
10089d3d4:     	cbz	x21, 0x10089d428 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x3e0>
10089d3d8:     	ldr	x8, [x21, #0x18]
10089d3dc:     	cmp	x8, x26
10089d3e0:     	b.eq	0x10089d4b0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x468>
10089d3e4:     	str	x2, [sp, #0xe8]
10089d3e8:     	mov	x19, x3
10089d3ec:     	mov	x0, x26
10089d3f0:     	mov	x27, x13
10089d3f4:     	mov	x22, x20
10089d3f8:     	mov	x20, x11
10089d3fc:     	mov	x28, x23
10089d400:     	mov	x25, x10
10089d404:     	mov	x23, x9
10089d408:     	bl	0x102443930 <_MAKE_TRACEBACK>
10089d40c:     	str	x21, [x0, #0x10]
10089d410:     	ldr	x8, [x21]
10089d414:     	add	x8, x8, #0x1
10089d418:     	str	x8, [x21]
10089d41c:     	ldur	x8, [x29, #-0xd0]
10089d420:     	cbnz	x8, 0x10089d458 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x410>
10089d424:     	b	0x10089d480 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x438>
10089d428:     	str	x2, [sp, #0xe8]
10089d42c:     	mov	x19, x3
10089d430:     	mov	x0, x26
10089d434:     	mov	x27, x13
10089d438:     	mov	x22, x20
10089d43c:     	mov	x20, x11
10089d440:     	mov	x28, x23
10089d444:     	mov	x25, x10
10089d448:     	mov	x23, x9
10089d44c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10089d450:     	ldur	x8, [x29, #-0xd0]
10089d454:     	cbz	x8, 0x10089d480 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x438>
10089d458:     	ldr	x9, [x8]
10089d45c:     	subs	x9, x9, #0x1
10089d460:     	str	x9, [x8]
10089d464:     	b.ne	0x10089d480 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x438>
10089d468:     	ldr	x9, [x8, #0x8]
10089d46c:     	ldr	x9, [x9, #0x30]
10089d470:     	mov	x21, x0
10089d474:     	mov	x0, x8
10089d478:     	blr	x9
10089d47c:     	mov	x0, x21
10089d480:     	stur	x0, [x29, #-0xd0]
10089d484:     	mov	x9, x23
10089d488:     	mov	x10, x25
10089d48c:     	mov	x23, x28
10089d490:     	mov	x11, x20
10089d494:     	mov	x20, x22
10089d498:     	mov	x13, x27
10089d49c:     	mov	x3, x19
10089d4a0:     	ldp	x14, x15, [sp, #0x138]
10089d4a4:     	ldp	x17, x16, [sp, #0x128]
10089d4a8:     	ldr	x0, [sp, #0x120]
10089d4ac:     	ldr	x2, [sp, #0xe8]
10089d4b0:     	stp	x0, x17, [sp, #0x90]
10089d4b4:     	mov	x27, x2
10089d4b8:     	stp	x16, x2, [sp, #0x80]
10089d4bc:     	stp	x3, x14, [sp, #0x70]
10089d4c0:     	stp	x3, x24, [sp, #0xe8]
10089d4c4:     	stp	x13, x15, [sp, #0x60]
10089d4c8:     	str	x13, [sp, #0xf8]
10089d4cc:     	stp	x20, x24, [sp, #0x50]
10089d4d0:     	mov	x22, x20
10089d4d4:     	mov	x28, x23
10089d4d8:     	stp	x11, x23, [sp, #0x40]
10089d4dc:     	mov	x20, x11
10089d4e0:     	mov	x23, x9
10089d4e4:     	stp	x10, x9, [sp, #0x30]
10089d4e8:     	mov	x25, x10
10089d4ec:     	ldp	x8, x9, [sp, #0x150]
10089d4f0:     	stp	x8, x9, [sp, #0x20]
10089d4f4:     	ldp	x9, x8, [sp, #0x108]
10089d4f8:     	stp	x8, x9, [sp, #0x10]
10089d4fc:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
10089d500:     	add	x1, x1, #0x4f6
10089d504:     	ldr	x21, [sp, #0x100]
10089d508:     	ldr	x8, [sp, #0x148]
10089d50c:     	stp	x8, x21, [sp]
10089d510:     	mov	x0, x26
10089d514:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10089d518:     	adrp	x24, 0x102607000 <_mod_consts+0x980>
10089d51c:     	ldr	x0, [x24, #0x928]
10089d520:     	cmp	x26, x0
10089d524:     	b.ne	0x10089d548 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x500>
10089d528:     	ldr	x8, [x0]
10089d52c:     	subs	x8, x8, #0x1
10089d530:     	str	x8, [x0]
10089d534:     	b.ne	0x10089d544 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x4fc>
10089d538:     	ldr	x8, [x0, #0x8]
10089d53c:     	ldr	x8, [x8, #0x30]
10089d540:     	blr	x8
10089d544:     	str	xzr, [x24, #0x928]
10089d548:     	ldr	x8, [sp, #0x118]
10089d54c:     	ldr	x8, [x8, #0x38]
10089d550:     	ldr	x9, [x8, #0x8]
10089d554:     	ldp	x24, x9, [x9, #0x28]
10089d558:     	str	x9, [x8, #0x8]
10089d55c:     	mov	w8, #-0x1               ; =-1
10089d560:     	str	w8, [x24, #0x40]
10089d564:     	ldr	x0, [x24, #0x10]
10089d568:     	cbz	x0, 0x10089d580 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x538>
10089d56c:     	str	xzr, [x24, #0x10]
10089d570:     	ldr	x8, [x0]
10089d574:     	subs	x8, x8, #0x1
10089d578:     	str	x8, [x0]
10089d57c:     	b.eq	0x10089d9ac <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x964>
10089d580:     	ldr	x8, [x24]
10089d584:     	subs	x8, x8, #0x1
10089d588:     	str	x8, [x24]
10089d58c:     	ldr	x26, [sp, #0x158]
10089d590:     	b.ne	0x10089d5a4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x55c>
10089d594:     	ldr	x8, [x24, #0x8]
10089d598:     	ldr	x8, [x8, #0x30]
10089d59c:     	mov	x0, x24
10089d5a0:     	blr	x8
10089d5a4:     	str	xzr, [x24, #0x88]
10089d5a8:     	ldur	q0, [x29, #-0xe0]
10089d5ac:     	str	q0, [sp, #0x160]
10089d5b0:     	ldur	x8, [x29, #-0xd0]
10089d5b4:     	str	x8, [sp, #0x170]
10089d5b8:     	stp	xzr, xzr, [x29, #-0xe0]
10089d5bc:     	stur	xzr, [x29, #-0xd0]
10089d5c0:     	ldr	x0, [sp, #0x108]
10089d5c4:     	ldr	x8, [x0]
10089d5c8:     	subs	x8, x8, #0x1
10089d5cc:     	str	x8, [x0]
10089d5d0:     	b.eq	0x10089d600 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x5b8>
10089d5d4:     	ldr	x0, [sp, #0x150]
10089d5d8:     	ldr	x8, [x0]
10089d5dc:     	subs	x8, x8, #0x1
10089d5e0:     	str	x8, [x0]
10089d5e4:     	b.eq	0x10089d620 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x5d8>
10089d5e8:     	ldr	x8, [x26]
10089d5ec:     	subs	x8, x8, #0x1
10089d5f0:     	str	x8, [x26]
10089d5f4:     	b.eq	0x10089d63c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x5f4>
10089d5f8:     	cbnz	x25, 0x10089d650 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x608>
10089d5fc:     	b	0x10089d670 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x628>
10089d600:     	ldr	x8, [x0, #0x8]
10089d604:     	ldr	x8, [x8, #0x30]
10089d608:     	blr	x8
10089d60c:     	ldr	x0, [sp, #0x150]
10089d610:     	ldr	x8, [x0]
10089d614:     	subs	x8, x8, #0x1
10089d618:     	str	x8, [x0]
10089d61c:     	b.ne	0x10089d5e8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x5a0>
10089d620:     	ldr	x8, [x0, #0x8]
10089d624:     	ldr	x8, [x8, #0x30]
10089d628:     	blr	x8
10089d62c:     	ldr	x8, [x26]
10089d630:     	subs	x8, x8, #0x1
10089d634:     	str	x8, [x26]
10089d638:     	b.ne	0x10089d5f8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x5b0>
10089d63c:     	ldr	x8, [x26, #0x8]
10089d640:     	ldr	x8, [x8, #0x30]
10089d644:     	mov	x0, x26
10089d648:     	blr	x8
10089d64c:     	cbz	x25, 0x10089d670 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x628>
10089d650:     	ldr	x8, [x25]
10089d654:     	subs	x8, x8, #0x1
10089d658:     	str	x8, [x25]
10089d65c:     	b.ne	0x10089d670 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x628>
10089d660:     	ldr	x8, [x25, #0x8]
10089d664:     	ldr	x8, [x8, #0x30]
10089d668:     	mov	x0, x25
10089d66c:     	blr	x8
10089d670:     	cbz	x23, 0x10089d694 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x64c>
10089d674:     	ldr	x8, [x23]
10089d678:     	subs	x8, x8, #0x1
10089d67c:     	str	x8, [x23]
10089d680:     	b.ne	0x10089d694 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x64c>
10089d684:     	ldr	x8, [x23, #0x8]
10089d688:     	ldr	x8, [x8, #0x30]
10089d68c:     	mov	x0, x23
10089d690:     	blr	x8
10089d694:     	ldr	x19, [sp, #0x110]
10089d698:     	cbz	x20, 0x10089d6bc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x674>
10089d69c:     	ldr	x8, [x20]
10089d6a0:     	subs	x8, x8, #0x1
10089d6a4:     	str	x8, [x20]
10089d6a8:     	b.ne	0x10089d6bc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x674>
10089d6ac:     	ldr	x8, [x20, #0x8]
10089d6b0:     	ldr	x8, [x8, #0x30]
10089d6b4:     	mov	x0, x20
10089d6b8:     	blr	x8
10089d6bc:     	mov	x20, x22
10089d6c0:     	ldr	x24, [sp, #0xf0]
10089d6c4:     	cbz	x28, 0x10089d6e8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x6a0>
10089d6c8:     	ldr	x8, [x28]
10089d6cc:     	subs	x8, x8, #0x1
10089d6d0:     	str	x8, [x28]
10089d6d4:     	b.ne	0x10089d6e8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x6a0>
10089d6d8:     	ldr	x8, [x28, #0x8]
10089d6dc:     	ldr	x8, [x8, #0x30]
10089d6e0:     	mov	x0, x28
10089d6e4:     	blr	x8
10089d6e8:     	ldr	x22, [sp, #0x118]
10089d6ec:     	cbz	x20, 0x10089d710 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x6c8>
10089d6f0:     	ldr	x8, [x20]
10089d6f4:     	subs	x8, x8, #0x1
10089d6f8:     	str	x8, [x20]
10089d6fc:     	b.ne	0x10089d710 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x6c8>
10089d700:     	ldr	x8, [x20, #0x8]
10089d704:     	ldr	x8, [x8, #0x30]
10089d708:     	mov	x0, x20
10089d70c:     	blr	x8
10089d710:     	cbz	x24, 0x10089d734 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x6ec>
10089d714:     	ldr	x8, [x24]
10089d718:     	subs	x8, x8, #0x1
10089d71c:     	str	x8, [x24]
10089d720:     	b.ne	0x10089d734 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x6ec>
10089d724:     	ldr	x8, [x24, #0x8]
10089d728:     	ldr	x8, [x8, #0x30]
10089d72c:     	mov	x0, x24
10089d730:     	blr	x8
10089d734:     	ldr	x0, [sp, #0xf8]
10089d738:     	cbz	x0, 0x10089d758 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x710>
10089d73c:     	ldr	x8, [x0]
10089d740:     	subs	x8, x8, #0x1
10089d744:     	str	x8, [x0]
10089d748:     	b.ne	0x10089d758 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x710>
10089d74c:     	ldr	x8, [x0, #0x8]
10089d750:     	ldr	x8, [x8, #0x30]
10089d754:     	blr	x8
10089d758:     	ldr	x0, [sp, #0x140]
10089d75c:     	ldr	x20, [sp, #0xe8]
10089d760:     	cbz	x0, 0x10089d780 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x738>
10089d764:     	ldr	x8, [x0]
10089d768:     	subs	x8, x8, #0x1
10089d76c:     	str	x8, [x0]
10089d770:     	b.ne	0x10089d780 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x738>
10089d774:     	ldr	x8, [x0, #0x8]
10089d778:     	ldr	x8, [x8, #0x30]
10089d77c:     	blr	x8
10089d780:     	cbz	x20, 0x10089d7a4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x75c>
10089d784:     	ldr	x8, [x20]
10089d788:     	subs	x8, x8, #0x1
10089d78c:     	str	x8, [x20]
10089d790:     	b.ne	0x10089d7a4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x75c>
10089d794:     	ldr	x8, [x20, #0x8]
10089d798:     	ldr	x8, [x8, #0x30]
10089d79c:     	mov	x0, x20
10089d7a0:     	blr	x8
10089d7a4:     	ldr	x0, [sp, #0x138]
10089d7a8:     	cbz	x0, 0x10089d7c8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x780>
10089d7ac:     	ldr	x8, [x0]
10089d7b0:     	subs	x8, x8, #0x1
10089d7b4:     	str	x8, [x0]
10089d7b8:     	b.ne	0x10089d7c8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x780>
10089d7bc:     	ldr	x8, [x0, #0x8]
10089d7c0:     	ldr	x8, [x8, #0x30]
10089d7c4:     	blr	x8
10089d7c8:     	ldr	x0, [sp, #0x130]
10089d7cc:     	cbz	x0, 0x10089d7ec <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x7a4>
10089d7d0:     	ldr	x8, [x0]
10089d7d4:     	subs	x8, x8, #0x1
10089d7d8:     	str	x8, [x0]
10089d7dc:     	b.ne	0x10089d7ec <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x7a4>
10089d7e0:     	ldr	x8, [x0, #0x8]
10089d7e4:     	ldr	x8, [x8, #0x30]
10089d7e8:     	blr	x8
10089d7ec:     	cbz	x27, 0x10089d810 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x7c8>
10089d7f0:     	ldr	x8, [x27]
10089d7f4:     	subs	x8, x8, #0x1
10089d7f8:     	str	x8, [x27]
10089d7fc:     	b.ne	0x10089d810 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x7c8>
10089d800:     	ldr	x8, [x27, #0x8]
10089d804:     	ldr	x8, [x8, #0x30]
10089d808:     	mov	x0, x27
10089d80c:     	blr	x8
10089d810:     	ldr	x0, [sp, #0x120]
10089d814:     	cbz	x0, 0x10089d834 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x7ec>
10089d818:     	ldr	x8, [x0]
10089d81c:     	subs	x8, x8, #0x1
10089d820:     	str	x8, [x0]
10089d824:     	b.ne	0x10089d834 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x7ec>
10089d828:     	ldr	x8, [x0, #0x8]
10089d82c:     	ldr	x8, [x8, #0x30]
10089d830:     	blr	x8
10089d834:     	ldr	x0, [sp, #0x128]
10089d838:     	cbz	x0, 0x10089d858 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x810>
10089d83c:     	ldr	x8, [x0]
10089d840:     	subs	x8, x8, #0x1
10089d844:     	str	x8, [x0]
10089d848:     	b.ne	0x10089d858 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x810>
10089d84c:     	ldr	x8, [x0, #0x8]
10089d850:     	ldr	x8, [x8, #0x30]
10089d854:     	blr	x8
10089d858:     	ldr	q0, [sp, #0x160]
10089d85c:     	stur	q0, [x29, #-0xe0]
10089d860:     	ldr	x8, [sp, #0x170]
10089d864:     	stur	x8, [x29, #-0xd0]
10089d868:     	ldr	x0, [sp, #0x148]
10089d86c:     	ldr	x8, [x0]
10089d870:     	subs	x8, x8, #0x1
10089d874:     	str	x8, [x0]
10089d878:     	b.eq	0x10089d95c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x914>
10089d87c:     	ldr	x8, [x21]
10089d880:     	subs	x8, x8, #0x1
10089d884:     	str	x8, [x21]
10089d888:     	b.eq	0x10089d978 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x930>
10089d88c:     	ldr	x8, [x19]
10089d890:     	subs	x8, x8, #0x1
10089d894:     	str	x8, [x19]
10089d898:     	b.eq	0x10089d998 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x950>
10089d89c:     	ldur	x8, [x29, #-0xd0]
10089d8a0:     	ldp	x0, x20, [x22, #0x60]
10089d8a4:     	ldr	x19, [x22, #0x70]
10089d8a8:     	ldur	q0, [x29, #-0xe0]
10089d8ac:     	str	q0, [x22, #0x60]
10089d8b0:     	str	x8, [x22, #0x70]
10089d8b4:     	cbz	x0, 0x10089d8d4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x88c>
10089d8b8:     	ldr	x8, [x0]
10089d8bc:     	subs	x8, x8, #0x1
10089d8c0:     	str	x8, [x0]
10089d8c4:     	b.ne	0x10089d8d4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x88c>
10089d8c8:     	ldr	x8, [x0, #0x8]
10089d8cc:     	ldr	x8, [x8, #0x30]
10089d8d0:     	blr	x8
10089d8d4:     	cbz	x20, 0x10089d8f8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x8b0>
10089d8d8:     	ldr	x8, [x20]
10089d8dc:     	subs	x8, x8, #0x1
10089d8e0:     	str	x8, [x20]
10089d8e4:     	b.ne	0x10089d8f8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x8b0>
10089d8e8:     	ldr	x8, [x20, #0x8]
10089d8ec:     	ldr	x8, [x8, #0x30]
10089d8f0:     	mov	x0, x20
10089d8f4:     	blr	x8
10089d8f8:     	mov	x24, #0x0               ; =0
10089d8fc:     	cbz	x19, 0x10089d920 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x8d8>
10089d900:     	ldr	x8, [x19]
10089d904:     	subs	x8, x8, #0x1
10089d908:     	str	x8, [x19]
10089d90c:     	b.ne	0x10089d920 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x8d8>
10089d910:     	ldr	x8, [x19, #0x8]
10089d914:     	ldr	x8, [x8, #0x30]
10089d918:     	mov	x0, x19
10089d91c:     	blr	x8
10089d920:     	ldur	x8, [x29, #-0x60]
10089d924:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089d928:     	ldr	x9, [x9, #0x10]
10089d92c:     	ldr	x9, [x9]
10089d930:     	cmp	x9, x8
10089d934:     	b.ne	0x10089f9cc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2984>
10089d938:     	mov	x0, x24
10089d93c:     	add	sp, sp, #0x230
10089d940:     	ldp	x29, x30, [sp, #0x50]
10089d944:     	ldp	x20, x19, [sp, #0x40]
10089d948:     	ldp	x22, x21, [sp, #0x30]
10089d94c:     	ldp	x24, x23, [sp, #0x20]
10089d950:     	ldp	x26, x25, [sp, #0x10]
10089d954:     	ldp	x28, x27, [sp], #0x60
10089d958:     	ret
10089d95c:     	ldr	x8, [x0, #0x8]
10089d960:     	ldr	x8, [x8, #0x30]
10089d964:     	blr	x8
10089d968:     	ldr	x8, [x21]
10089d96c:     	subs	x8, x8, #0x1
10089d970:     	str	x8, [x21]
10089d974:     	b.ne	0x10089d88c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x844>
10089d978:     	ldr	x8, [x21, #0x8]
10089d97c:     	ldr	x8, [x8, #0x30]
10089d980:     	mov	x0, x21
10089d984:     	blr	x8
10089d988:     	ldr	x8, [x19]
10089d98c:     	subs	x8, x8, #0x1
10089d990:     	str	x8, [x19]
10089d994:     	b.ne	0x10089d89c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x854>
10089d998:     	ldr	x8, [x19, #0x8]
10089d99c:     	ldr	x8, [x8, #0x30]
10089d9a0:     	mov	x0, x19
10089d9a4:     	blr	x8
10089d9a8:     	b	0x10089d89c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x854>
10089d9ac:     	ldr	x8, [x0, #0x8]
10089d9b0:     	ldr	x8, [x8, #0x30]
10089d9b4:     	blr	x8
10089d9b8:     	ldr	x8, [x24]
10089d9bc:     	subs	x8, x8, #0x1
10089d9c0:     	str	x8, [x24]
10089d9c4:     	ldr	x26, [sp, #0x158]
10089d9c8:     	b.ne	0x10089d5a4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x55c>
10089d9cc:     	b	0x10089d594 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x54c>
10089d9d0:     	bl	0x1008a00f8 <_module_var_accessor_backend$services$custom_provider_catalog_documents$time>
10089d9d4:     	cbz	x0, 0x10089ea04 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x19bc>
10089d9d8:     	mov	x1, x0
10089d9dc:     	mov	w8, #0xc                ; =12
10089d9e0:     	str	w8, [x26, #0x28]
10089d9e4:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089d9e8:     	ldr	x2, [x8, #0x968]
10089d9ec:     	mov	x0, x22
10089d9f0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10089d9f4:     	mov	x20, x0
10089d9f8:     	cbz	x0, 0x10089db84 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xb3c>
10089d9fc:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089da00:     	ldr	x1, [x8, #0x970]
10089da04:     	mov	x0, x20
10089da08:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
10089da0c:     	ldr	x8, [x20]
10089da10:     	subs	x8, x8, #0x1
10089da14:     	str	x8, [x20]
10089da18:     	b.ne	0x10089da34 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x9ec>
10089da1c:     	ldr	x8, [x20, #0x8]
10089da20:     	ldr	x8, [x8, #0x30]
10089da24:     	mov	x21, x0
10089da28:     	mov	x0, x20
10089da2c:     	blr	x8
10089da30:     	mov	x0, x21
10089da34:     	cbz	x0, 0x10089dbcc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xb84>
10089da38:     	ldr	x9, [sp, #0x150]
10089da3c:     	ldr	x8, [x9, #0x10]
10089da40:     	str	x0, [x9, #0x10]
10089da44:     	cbz	x8, 0x10089da68 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xa20>
10089da48:     	ldr	x9, [x8]
10089da4c:     	subs	x9, x9, #0x1
10089da50:     	str	x9, [x8]
10089da54:     	b.ne	0x10089da68 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xa20>
10089da58:     	ldr	x9, [x8, #0x8]
10089da5c:     	ldr	x9, [x9, #0x30]
10089da60:     	mov	x0, x8
10089da64:     	blr	x9
10089da68:     	mov	x0, x22
10089da6c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10089da70:     	mov	x8, x0
10089da74:     	ldr	x9, [sp, #0x158]
10089da78:     	ldr	x0, [x9, #0x10]
10089da7c:     	str	x8, [x9, #0x10]
10089da80:     	ldr	x21, [sp, #0x100]
10089da84:     	cbz	x0, 0x10089daa4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xa5c>
10089da88:     	ldr	x8, [x0]
10089da8c:     	subs	x8, x8, #0x1
10089da90:     	str	x8, [x0]
10089da94:     	b.ne	0x10089daa4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xa5c>
10089da98:     	ldr	x8, [x0, #0x8]
10089da9c:     	ldr	x8, [x8, #0x30]
10089daa0:     	blr	x8
10089daa4:     	ldp	x9, x10, [sp, #0x150]
10089daa8:     	stur	x10, [x29, #-0x80]
10089daac:     	ldr	x8, [x10]
10089dab0:     	add	x8, x8, #0x1
10089dab4:     	str	x8, [x10]
10089dab8:     	stur	x9, [x29, #-0x78]
10089dabc:     	ldr	x8, [x9]
10089dac0:     	add	x8, x8, #0x1
10089dac4:     	str	x8, [x9]
10089dac8:     	stur	x25, [x29, #-0x70]
10089dacc:     	ldr	x8, [x25]
10089dad0:     	add	x8, x8, #0x1
10089dad4:     	adrp	x9, 0x102607000 <_mod_consts+0x980>
10089dad8:     	add	x9, x9, #0x918
10089dadc:     	str	x8, [x25]
10089dae0:     	ldp	x1, x2, [x9, #0x60]
10089dae4:     	ldr	x3, [x9]
10089dae8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10089daec:     	ldr	x7, [x8, #0xb50]
10089daf0:     	mov	w8, #0x3                ; =3
10089daf4:     	stp	x8, xzr, [sp, #0x10]
10089daf8:     	sub	x8, x29, #0x80
10089dafc:     	stp	xzr, x8, [sp]
10089db00:     	adrp	x0, 0x1008a0000 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2fb8>
10089db04:     	add	x0, x0, #0xacc
10089db08:     	mov	x4, #0x0                ; =0
10089db0c:     	mov	x5, #0x0                ; =0
10089db10:     	mov	x6, #0x0                ; =0
10089db14:     	bl	0x102401f44 <_Nuitka_Function_New>
10089db18:     	str	x0, [sp, #0xe0]
10089db1c:     	mov	x0, x22
10089db20:     	mov	x1, #0x0                ; =0
10089db24:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10089db28:     	str	x0, [sp, #0xd8]
10089db2c:     	ldr	x8, [x21]
10089db30:     	add	x8, x8, #0x1
10089db34:     	str	x8, [x21]
10089db38:     	cmp	x21, x23
10089db3c:     	b.eq	0x10089dffc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xfb4>
10089db40:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089db44:     	ldr	x8, [x8, #0x380]
10089db48:     	cmp	x21, x8
10089db4c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089db50:     	ldr	x8, [x8, #0x388]
10089db54:     	b.eq	0x10089e2e8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x12a0>
10089db58:     	cmp	x21, x8
10089db5c:     	b.eq	0x10089e2e8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x12a0>
10089db60:     	ldr	x8, [x21, #0x8]
10089db64:     	ldr	x9, [x8, #0x60]
10089db68:     	cbz	x9, 0x10089e008 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xfc0>
10089db6c:     	ldr	x9, [x9, #0x48]
10089db70:     	cbz	x9, 0x10089e008 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xfc0>
10089db74:     	mov	x0, x21
10089db78:     	blr	x9
10089db7c:     	sxtw	x0, w0
10089db80:     	b	0x10089e03c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xff4>
10089db84:     	mov	x17, #0x0               ; =0
10089db88:     	mov	x2, #0x0                ; =0
10089db8c:     	mov	x16, #0x0               ; =0
10089db90:     	mov	x14, #0x0               ; =0
10089db94:     	mov	x3, #0x0                ; =0
10089db98:     	mov	x15, #0x0               ; =0
10089db9c:     	mov	x13, #0x0               ; =0
10089dba0:     	mov	x24, #0x0               ; =0
10089dba4:     	b	0x10089dbf0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xba8>
10089dba8:     	ldr	x8, [x8, #0x68]
10089dbac:     	cbz	x8, 0x10089dc20 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xbd8>
10089dbb0:     	ldr	x8, [x8]
10089dbb4:     	cbz	x8, 0x10089dc20 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xbd8>
10089dbb8:     	mov	x21, x0
10089dbbc:     	blr	x8
10089dbc0:     	cmp	x0, #0x0
10089dbc4:     	b.gt	0x10089d2b8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x270>
10089dbc8:     	b	0x10089d344 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2fc>
10089dbcc:     	mov	x17, #0x0               ; =0
10089dbd0:     	mov	x2, #0x0                ; =0
10089dbd4:     	mov	x16, #0x0               ; =0
10089dbd8:     	mov	x14, #0x0               ; =0
10089dbdc:     	mov	x3, #0x0                ; =0
10089dbe0:     	mov	x15, #0x0               ; =0
10089dbe4:     	mov	x13, #0x0               ; =0
10089dbe8:     	mov	x24, #0x0               ; =0
10089dbec:     	mov	x20, #0x0               ; =0
10089dbf0:     	mov	x23, #0x0               ; =0
10089dbf4:     	mov	x11, #0x0               ; =0
10089dbf8:     	mov	x9, #0x0                ; =0
10089dbfc:     	mov	x10, #0x0               ; =0
10089dc00:     	ldr	q0, [x22, #0x60]
10089dc04:     	stur	q0, [x29, #-0xe0]
10089dc08:     	ldr	x8, [x22, #0x70]
10089dc0c:     	stur	x8, [x29, #-0xd0]
10089dc10:     	stp	xzr, xzr, [x22, #0x68]
10089dc14:     	str	xzr, [x22, #0x60]
10089dc18:     	mov	w1, #0xc                ; =12
10089dc1c:     	b	0x10089d3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x378>
10089dc20:     	mov	w20, #0x1               ; =1
10089dc24:     	ldr	x8, [x0]
10089dc28:     	subs	x8, x8, #0x1
10089dc2c:     	str	x8, [x0]
10089dc30:     	b.ne	0x10089d360 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x318>
10089dc34:     	ldr	x8, [x0, #0x8]
10089dc38:     	ldr	x8, [x8, #0x30]
10089dc3c:     	blr	x8
10089dc40:     	cbnz	w20, 0x10089d364 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x31c>
10089dc44:     	mov	x0, x22
10089dc48:     	mov	w1, #0x3                ; =3
10089dc4c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10089dc50:     	mov	x24, x0
10089dc54:     	ldr	x8, [x21]
10089dc58:     	add	x8, x8, #0x1
10089dc5c:     	str	x8, [x21]
10089dc60:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089dc64:     	ldr	x9, [x9, #0x388]
10089dc68:     	ldr	x8, [x9]
10089dc6c:     	add	x8, x8, #0x1
10089dc70:     	str	x8, [x9]
10089dc74:     	stp	x21, x9, [x0, #0x18]
10089dc78:     	mov	x0, x22
10089dc7c:     	mov	x1, #0x0                ; =0
10089dc80:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10089dc84:     	stp	xzr, xzr, [sp, #0x120]
10089dc88:     	stp	xzr, xzr, [sp, #0xe0]
10089dc8c:     	stp	xzr, xzr, [sp, #0x130]
10089dc90:     	mov	x27, #0x0               ; =0
10089dc94:     	str	xzr, [sp, #0x140]
10089dc98:     	str	xzr, [sp, #0xf8]
10089dc9c:     	mov	x28, #0x0               ; =0
10089dca0:     	mov	x20, #0x0               ; =0
10089dca4:     	mov	x23, #0x0               ; =0
10089dca8:     	stp	xzr, xzr, [sp, #0xd0]
10089dcac:     	str	x0, [x24, #0x28]
10089dcb0:     	ldr	x26, [sp, #0x158]
10089dcb4:     	ldr	x8, [x22, #0x38]
10089dcb8:     	ldr	x9, [x8, #0x8]
10089dcbc:     	ldp	x22, x9, [x9, #0x28]
10089dcc0:     	str	x9, [x8, #0x8]
10089dcc4:     	mov	w8, #-0x1               ; =-1
10089dcc8:     	str	w8, [x22, #0x40]
10089dccc:     	ldr	x0, [x22, #0x10]
10089dcd0:     	cbz	x0, 0x10089dcf4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xcac>
10089dcd4:     	str	xzr, [x22, #0x10]
10089dcd8:     	ldr	x8, [x0]
10089dcdc:     	subs	x8, x8, #0x1
10089dce0:     	str	x8, [x0]
10089dce4:     	b.ne	0x10089dcf4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xcac>
10089dce8:     	ldr	x8, [x0, #0x8]
10089dcec:     	ldr	x8, [x8, #0x30]
10089dcf0:     	blr	x8
10089dcf4:     	ldr	x8, [x22]
10089dcf8:     	subs	x8, x8, #0x1
10089dcfc:     	str	x8, [x22]
10089dd00:     	b.eq	0x10089dd48 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xd00>
10089dd04:     	str	xzr, [x22, #0x88]
10089dd08:     	ldr	x8, [x25]
10089dd0c:     	subs	x8, x8, #0x1
10089dd10:     	str	x8, [x25]
10089dd14:     	b.eq	0x10089dd6c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xd24>
10089dd18:     	ldr	x0, [sp, #0x150]
10089dd1c:     	ldr	x8, [x0]
10089dd20:     	subs	x8, x8, #0x1
10089dd24:     	str	x8, [x0]
10089dd28:     	b.eq	0x10089dd90 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xd48>
10089dd2c:     	ldr	x8, [x26]
10089dd30:     	subs	x8, x8, #0x1
10089dd34:     	str	x8, [x26]
10089dd38:     	b.eq	0x10089ddac <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xd64>
10089dd3c:     	ldr	x0, [sp, #0xe0]
10089dd40:     	cbnz	x0, 0x10089ddc4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xd7c>
10089dd44:     	b	0x10089dde0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xd98>
10089dd48:     	ldr	x8, [x22, #0x8]
10089dd4c:     	ldr	x8, [x8, #0x30]
10089dd50:     	mov	x0, x22
10089dd54:     	blr	x8
10089dd58:     	str	xzr, [x22, #0x88]
10089dd5c:     	ldr	x8, [x25]
10089dd60:     	subs	x8, x8, #0x1
10089dd64:     	str	x8, [x25]
10089dd68:     	b.ne	0x10089dd18 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xcd0>
10089dd6c:     	ldr	x8, [x25, #0x8]
10089dd70:     	ldr	x8, [x8, #0x30]
10089dd74:     	mov	x0, x25
10089dd78:     	blr	x8
10089dd7c:     	ldr	x0, [sp, #0x150]
10089dd80:     	ldr	x8, [x0]
10089dd84:     	subs	x8, x8, #0x1
10089dd88:     	str	x8, [x0]
10089dd8c:     	b.ne	0x10089dd2c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xce4>
10089dd90:     	ldr	x8, [x0, #0x8]
10089dd94:     	ldr	x8, [x8, #0x30]
10089dd98:     	blr	x8
10089dd9c:     	ldr	x8, [x26]
10089dda0:     	subs	x8, x8, #0x1
10089dda4:     	str	x8, [x26]
10089dda8:     	b.ne	0x10089dd3c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xcf4>
10089ddac:     	ldr	x8, [x26, #0x8]
10089ddb0:     	ldr	x8, [x8, #0x30]
10089ddb4:     	mov	x0, x26
10089ddb8:     	blr	x8
10089ddbc:     	ldr	x0, [sp, #0xe0]
10089ddc0:     	cbz	x0, 0x10089dde0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xd98>
10089ddc4:     	ldr	x8, [x0]
10089ddc8:     	subs	x8, x8, #0x1
10089ddcc:     	str	x8, [x0]
10089ddd0:     	b.ne	0x10089dde0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xd98>
10089ddd4:     	ldr	x8, [x0, #0x8]
10089ddd8:     	ldr	x8, [x8, #0x30]
10089dddc:     	blr	x8
10089dde0:     	ldr	x0, [sp, #0xd8]
10089dde4:     	cbz	x0, 0x10089de04 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xdbc>
10089dde8:     	ldr	x8, [x0]
10089ddec:     	subs	x8, x8, #0x1
10089ddf0:     	str	x8, [x0]
10089ddf4:     	b.ne	0x10089de04 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xdbc>
10089ddf8:     	ldr	x8, [x0, #0x8]
10089ddfc:     	ldr	x8, [x8, #0x30]
10089de00:     	blr	x8
10089de04:     	ldr	x0, [sp, #0xd0]
10089de08:     	cbz	x0, 0x10089de28 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xde0>
10089de0c:     	ldr	x8, [x0]
10089de10:     	subs	x8, x8, #0x1
10089de14:     	str	x8, [x0]
10089de18:     	b.ne	0x10089de28 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xde0>
10089de1c:     	ldr	x8, [x0, #0x8]
10089de20:     	ldr	x8, [x8, #0x30]
10089de24:     	blr	x8
10089de28:     	cbz	x23, 0x10089de4c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xe04>
10089de2c:     	ldr	x8, [x23]
10089de30:     	subs	x8, x8, #0x1
10089de34:     	str	x8, [x23]
10089de38:     	b.ne	0x10089de4c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xe04>
10089de3c:     	ldr	x8, [x23, #0x8]
10089de40:     	ldr	x8, [x8, #0x30]
10089de44:     	mov	x0, x23
10089de48:     	blr	x8
10089de4c:     	cbz	x20, 0x10089de70 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xe28>
10089de50:     	ldr	x8, [x20]
10089de54:     	subs	x8, x8, #0x1
10089de58:     	str	x8, [x20]
10089de5c:     	b.ne	0x10089de70 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xe28>
10089de60:     	ldr	x8, [x20, #0x8]
10089de64:     	ldr	x8, [x8, #0x30]
10089de68:     	mov	x0, x20
10089de6c:     	blr	x8
10089de70:     	cbz	x28, 0x10089de94 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xe4c>
10089de74:     	ldr	x8, [x28]
10089de78:     	subs	x8, x8, #0x1
10089de7c:     	str	x8, [x28]
10089de80:     	b.ne	0x10089de94 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xe4c>
10089de84:     	ldr	x8, [x28, #0x8]
10089de88:     	ldr	x8, [x8, #0x30]
10089de8c:     	mov	x0, x28
10089de90:     	blr	x8
10089de94:     	ldr	x0, [sp, #0xf8]
10089de98:     	cbz	x0, 0x10089deb8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xe70>
10089de9c:     	ldr	x8, [x0]
10089dea0:     	subs	x8, x8, #0x1
10089dea4:     	str	x8, [x0]
10089dea8:     	b.ne	0x10089deb8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xe70>
10089deac:     	ldr	x8, [x0, #0x8]
10089deb0:     	ldr	x8, [x8, #0x30]
10089deb4:     	blr	x8
10089deb8:     	ldr	x0, [sp, #0x140]
10089debc:     	ldr	x20, [sp, #0xe8]
10089dec0:     	cbz	x0, 0x10089dee0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xe98>
10089dec4:     	ldr	x8, [x0]
10089dec8:     	subs	x8, x8, #0x1
10089decc:     	str	x8, [x0]
10089ded0:     	b.ne	0x10089dee0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xe98>
10089ded4:     	ldr	x8, [x0, #0x8]
10089ded8:     	ldr	x8, [x8, #0x30]
10089dedc:     	blr	x8
10089dee0:     	cbz	x27, 0x10089df04 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xebc>
10089dee4:     	ldr	x8, [x27]
10089dee8:     	subs	x8, x8, #0x1
10089deec:     	str	x8, [x27]
10089def0:     	b.ne	0x10089df04 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xebc>
10089def4:     	ldr	x8, [x27, #0x8]
10089def8:     	ldr	x8, [x8, #0x30]
10089defc:     	mov	x0, x27
10089df00:     	blr	x8
10089df04:     	ldr	x0, [sp, #0x138]
10089df08:     	cbz	x0, 0x10089df28 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xee0>
10089df0c:     	ldr	x8, [x0]
10089df10:     	subs	x8, x8, #0x1
10089df14:     	str	x8, [x0]
10089df18:     	b.ne	0x10089df28 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xee0>
10089df1c:     	ldr	x8, [x0, #0x8]
10089df20:     	ldr	x8, [x8, #0x30]
10089df24:     	blr	x8
10089df28:     	ldr	x0, [sp, #0x130]
10089df2c:     	cbz	x0, 0x10089df4c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xf04>
10089df30:     	ldr	x8, [x0]
10089df34:     	subs	x8, x8, #0x1
10089df38:     	str	x8, [x0]
10089df3c:     	b.ne	0x10089df4c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xf04>
10089df40:     	ldr	x8, [x0, #0x8]
10089df44:     	ldr	x8, [x8, #0x30]
10089df48:     	blr	x8
10089df4c:     	cbz	x20, 0x10089df70 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xf28>
10089df50:     	ldr	x8, [x20]
10089df54:     	subs	x8, x8, #0x1
10089df58:     	str	x8, [x20]
10089df5c:     	b.ne	0x10089df70 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xf28>
10089df60:     	ldr	x8, [x20, #0x8]
10089df64:     	ldr	x8, [x8, #0x30]
10089df68:     	mov	x0, x20
10089df6c:     	blr	x8
10089df70:     	ldr	x0, [sp, #0x120]
10089df74:     	cbz	x0, 0x10089df94 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xf4c>
10089df78:     	ldr	x8, [x0]
10089df7c:     	subs	x8, x8, #0x1
10089df80:     	str	x8, [x0]
10089df84:     	b.ne	0x10089df94 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xf4c>
10089df88:     	ldr	x8, [x0, #0x8]
10089df8c:     	ldr	x8, [x8, #0x30]
10089df90:     	blr	x8
10089df94:     	ldr	x0, [sp, #0x128]
10089df98:     	cbz	x0, 0x10089dfb8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xf70>
10089df9c:     	ldr	x8, [x0]
10089dfa0:     	subs	x8, x8, #0x1
10089dfa4:     	str	x8, [x0]
10089dfa8:     	b.ne	0x10089dfb8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xf70>
10089dfac:     	ldr	x8, [x0, #0x8]
10089dfb0:     	ldr	x8, [x8, #0x30]
10089dfb4:     	blr	x8
10089dfb8:     	ldr	x0, [sp, #0x148]
10089dfbc:     	ldr	x8, [x0]
10089dfc0:     	subs	x8, x8, #0x1
10089dfc4:     	str	x8, [x0]
10089dfc8:     	b.ne	0x10089dfd8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xf90>
10089dfcc:     	ldr	x8, [x0, #0x8]
10089dfd0:     	ldr	x8, [x8, #0x30]
10089dfd4:     	blr	x8
10089dfd8:     	ldr	x8, [x21]
10089dfdc:     	subs	x8, x8, #0x1
10089dfe0:     	str	x8, [x21]
10089dfe4:     	b.ne	0x10089d900 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x8b8>
10089dfe8:     	ldr	x8, [x21, #0x8]
10089dfec:     	ldr	x8, [x8, #0x30]
10089dff0:     	mov	x0, x21
10089dff4:     	blr	x8
10089dff8:     	b	0x10089d900 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x8b8>
10089dffc:     	mov	x10, x23
10089e000:     	mov	x23, #0x0               ; =0
10089e004:     	b	0x10089e04c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1004>
10089e008:     	ldr	x9, [x8, #0x70]
10089e00c:     	cbz	x9, 0x10089e024 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xfdc>
10089e010:     	ldr	x9, [x9]
10089e014:     	cbz	x9, 0x10089e024 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xfdc>
10089e018:     	mov	x0, x21
10089e01c:     	blr	x9
10089e020:     	b	0x10089e03c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xff4>
10089e024:     	ldr	x8, [x8, #0x68]
10089e028:     	cbz	x8, 0x10089e044 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xffc>
10089e02c:     	ldr	x8, [x8]
10089e030:     	cbz	x8, 0x10089e044 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xffc>
10089e034:     	mov	x0, x21
10089e038:     	blr	x8
10089e03c:     	cmp	x0, #0x0
10089e040:     	b.le	0x10089e298 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1250>
10089e044:     	mov	x23, #0x0               ; =0
10089e048:     	mov	x10, x21
10089e04c:     	adrp	x24, 0x102607000 <_mod_consts+0x980>
10089e050:     	ldr	x8, [x24, #0x9a8]
10089e054:     	mov	w9, #0x23               ; =35
10089e058:     	str	w9, [x26, #0x28]
10089e05c:     	str	x10, [sp, #0xd0]
10089e060:     	stp	x10, x8, [x29, #-0xa0]
10089e064:     	sub	x2, x29, #0xa0
10089e068:     	mov	x0, x22
10089e06c:     	ldr	x1, [sp, #0xe0]
10089e070:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10089e074:     	cbz	x0, 0x10089e174 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x112c>
10089e078:     	mov	x20, x0
10089e07c:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10089e080:     	add	x27, x27, #0xf78
10089e084:     	ldr	x2, [x27, #0x160]
10089e088:     	mov	x0, x22
10089e08c:     	mov	x1, x20
10089e090:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089e094:     	cbz	x0, 0x10089e25c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1214>
10089e098:     	mov	x21, x0
10089e09c:     	str	x20, [sp, #0xc8]
10089e0a0:     	mov	w8, #0x26               ; =38
10089e0a4:     	str	w8, [x26, #0x28]
10089e0a8:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089e0ac:     	ldr	x2, [x8, #0x9b8]
10089e0b0:     	mov	x0, x22
10089e0b4:     	mov	x1, x21
10089e0b8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10089e0bc:     	mov	x20, x0
10089e0c0:     	ldr	x8, [x21]
10089e0c4:     	subs	x8, x8, #0x1
10089e0c8:     	str	x8, [x21]
10089e0cc:     	b.ne	0x10089e0e0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1098>
10089e0d0:     	ldr	x8, [x21, #0x8]
10089e0d4:     	ldr	x8, [x8, #0x30]
10089e0d8:     	mov	x0, x21
10089e0dc:     	blr	x8
10089e0e0:     	cbz	x20, 0x10089e660 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1618>
10089e0e4:     	mov	x0, x20
10089e0e8:     	bl	0x1008a0038 <_CHECK_IF_TRUE>
10089e0ec:     	cmp	w0, #0x1
10089e0f0:     	b.eq	0x10089e538 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x14f0>
10089e0f4:     	cmn	w0, #0x1
10089e0f8:     	b.ne	0x10089e500 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x14b8>
10089e0fc:     	ldr	q0, [x22, #0x60]
10089e100:     	stur	q0, [x29, #-0xe0]
10089e104:     	ldr	x8, [x22, #0x70]
10089e108:     	stur	x8, [x29, #-0xd0]
10089e10c:     	stp	xzr, xzr, [x22, #0x68]
10089e110:     	str	xzr, [x22, #0x60]
10089e114:     	ldr	x8, [x20]
10089e118:     	subs	x8, x8, #0x1
10089e11c:     	str	x8, [x20]
10089e120:     	ldp	x9, x10, [sp, #0xd8]
10089e124:     	ldr	x11, [sp, #0xd0]
10089e128:     	b.ne	0x10089e144 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x10fc>
10089e12c:     	ldr	x8, [x20, #0x8]
10089e130:     	ldr	x8, [x8, #0x30]
10089e134:     	mov	x0, x20
10089e138:     	blr	x8
10089e13c:     	ldp	x11, x9, [sp, #0xd0]
10089e140:     	ldr	x10, [sp, #0xe0]
10089e144:     	mov	x17, #0x0               ; =0
10089e148:     	mov	x0, #0x0                ; =0
10089e14c:     	mov	x2, #0x0                ; =0
10089e150:     	mov	x16, #0x0               ; =0
10089e154:     	mov	x14, #0x0               ; =0
10089e158:     	mov	x3, #0x0                ; =0
10089e15c:     	mov	x15, #0x0               ; =0
10089e160:     	mov	x13, #0x0               ; =0
10089e164:     	mov	x24, #0x0               ; =0
10089e168:     	mov	w1, #0x26               ; =38
10089e16c:     	ldr	x20, [sp, #0xc8]
10089e170:     	b	0x10089d3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x378>
10089e174:     	mov	x21, x22
10089e178:     	ldr	q0, [x21, #0x60]!
10089e17c:     	stur	q0, [x29, #-0xe0]
10089e180:     	ldr	x8, [x21, #0x10]
10089e184:     	stp	xzr, xzr, [x21]
10089e188:     	str	xzr, [x21, #0x10]
10089e18c:     	stur	x8, [x29, #-0x90]
10089e190:     	ldur	q0, [x29, #-0xe0]
10089e194:     	stur	q0, [x29, #-0xa0]
10089e198:     	stp	xzr, xzr, [x29, #-0xd8]
10089e19c:     	stur	xzr, [x29, #-0xe0]
10089e1a0:     	ldr	x20, [x21, #0xe0]
10089e1a4:     	cbz	x20, 0x10089e1b4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x116c>
10089e1a8:     	ldr	x8, [x20]
10089e1ac:     	add	x8, x8, #0x1
10089e1b0:     	str	x8, [x20]
10089e1b4:     	ldur	x24, [x29, #-0x90]
10089e1b8:     	mov	x0, x26
10089e1bc:     	mov	w1, #0x23               ; =35
10089e1c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
10089e1c4:     	cbz	x24, 0x10089e1d8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1190>
10089e1c8:     	str	x24, [x0, #0x10]
10089e1cc:     	ldr	x8, [x24]
10089e1d0:     	add	x8, x8, #0x1
10089e1d4:     	str	x8, [x24]
10089e1d8:     	ldur	x8, [x29, #-0x90]
10089e1dc:     	cbz	x8, 0x10089e208 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x11c0>
10089e1e0:     	ldr	x9, [x8]
10089e1e4:     	subs	x9, x9, #0x1
10089e1e8:     	str	x9, [x8]
10089e1ec:     	b.ne	0x10089e208 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x11c0>
10089e1f0:     	ldr	x9, [x8, #0x8]
10089e1f4:     	ldr	x9, [x9, #0x30]
10089e1f8:     	mov	x24, x0
10089e1fc:     	mov	x0, x8
10089e200:     	blr	x9
10089e204:     	mov	x0, x24
10089e208:     	stur	x0, [x29, #-0x90]
10089e20c:     	sub	x1, x29, #0xa0
10089e210:     	mov	x0, x22
10089e214:     	bl	0x1008a021c <_PUBLISH_CURRENT_EXCEPTION>
10089e218:     	ldr	x8, [x22, #0x140]
10089e21c:     	ldr	x1, [x8, #0x8]
10089e220:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089e224:     	ldr	x2, [x8, #0x998]
10089e228:     	mov	x0, x22
10089e22c:     	bl	0x1008a035c <_EXCEPTION_MATCH_BOOL>
10089e230:     	cbz	w0, 0x10089e3ac <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1364>
10089e234:     	cmn	w0, #0x1
10089e238:     	b.ne	0x10089e468 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1420>
10089e23c:     	ldr	q0, [x22, #0x60]
10089e240:     	stur	q0, [x29, #-0xe0]
10089e244:     	ldr	x8, [x22, #0x70]
10089e248:     	stur	x8, [x29, #-0xd0]
10089e24c:     	stp	xzr, xzr, [x21, #0x8]
10089e250:     	str	xzr, [x21]
10089e254:     	mov	w1, #0x24               ; =36
10089e258:     	b	0x10089e3dc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1394>
10089e25c:     	mov	x17, #0x0               ; =0
10089e260:     	mov	x2, #0x0                ; =0
10089e264:     	mov	x16, #0x0               ; =0
10089e268:     	mov	x14, #0x0               ; =0
10089e26c:     	mov	x15, #0x0               ; =0
10089e270:     	mov	x13, #0x0               ; =0
10089e274:     	mov	x24, #0x0               ; =0
10089e278:     	ldr	q0, [x22, #0x60]
10089e27c:     	stur	q0, [x29, #-0xe0]
10089e280:     	ldr	x8, [x22, #0x70]
10089e284:     	stur	x8, [x29, #-0xd0]
10089e288:     	stp	xzr, xzr, [x22, #0x68]
10089e28c:     	str	xzr, [x22, #0x60]
10089e290:     	mov	w1, #0x26               ; =38
10089e294:     	b	0x10089e458 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1410>
10089e298:     	cbz	x0, 0x10089e2e8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x12a0>
10089e29c:     	mov	x17, #0x0               ; =0
10089e2a0:     	mov	x0, #0x0                ; =0
10089e2a4:     	mov	x2, #0x0                ; =0
10089e2a8:     	mov	x16, #0x0               ; =0
10089e2ac:     	mov	x14, #0x0               ; =0
10089e2b0:     	mov	x3, #0x0                ; =0
10089e2b4:     	mov	x15, #0x0               ; =0
10089e2b8:     	mov	x13, #0x0               ; =0
10089e2bc:     	mov	x24, #0x0               ; =0
10089e2c0:     	mov	x20, #0x0               ; =0
10089e2c4:     	mov	x23, #0x0               ; =0
10089e2c8:     	ldr	q0, [x22, #0x60]
10089e2cc:     	stur	q0, [x29, #-0xe0]
10089e2d0:     	ldr	x8, [x22, #0x70]
10089e2d4:     	stur	x8, [x29, #-0xd0]
10089e2d8:     	stp	xzr, xzr, [x22, #0x68]
10089e2dc:     	str	xzr, [x22, #0x60]
10089e2e0:     	mov	w1, #0x19               ; =25
10089e2e4:     	b	0x10089ecac <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1c64>
10089e2e8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10089e2ec:     	ldr	x0, [x8, #0xb58]
10089e2f0:     	ldr	x20, [x0, #0x20]
10089e2f4:     	ldrb	w8, [x20, #0xa]
10089e2f8:     	adrp	x21, 0x102607000 <_mod_consts+0x980>
10089e2fc:     	cbz	w8, 0x10089eaa0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1a58>
10089e300:     	ldr	w8, [x20, #0xc]
10089e304:     	cbnz	w8, 0x10089e31c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x12d4>
10089e308:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10089e30c:     	ldr	w8, [x9, #0xb64]
10089e310:     	add	w10, w8, #0x1
10089e314:     	str	w10, [x9, #0xb64]
10089e318:     	str	w8, [x20, #0xc]
10089e31c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10089e320:     	ldr	w10, [x9, #0xb68]
10089e324:     	cmp	w8, w10
10089e328:     	b.ne	0x10089e338 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x12f0>
10089e32c:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089e330:     	ldr	x0, [x8, #0x940]
10089e334:     	b	0x10089e358 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1310>
10089e338:     	str	w8, [x9, #0xb68]
10089e33c:     	adrp	x23, 0x102607000 <_mod_consts+0x980>
10089e340:     	add	x23, x23, #0x940
10089e344:     	ldr	x1, [x23, #0x48]
10089e348:     	ldr	x2, [x1, #0x18]
10089e34c:     	mov	x0, x20
10089e350:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10089e354:     	str	x0, [x23]
10089e358:     	tbnz	x0, #0x3f, 0x10089eab4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1a6c>
10089e35c:     	ldrb	w8, [x20, #0x9]
10089e360:     	mov	w9, #0x1                ; =1
10089e364:     	lsl	x8, x9, x8
10089e368:     	add	x8, x20, x8
10089e36c:     	add	x23, x8, #0x20
10089e370:     	add	x8, x23, x0, lsl #4
10089e374:     	ldr	x1, [x8, #0x8]
10089e378:     	cbnz	x1, 0x10089eac8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1a80>
10089e37c:     	adrp	x28, 0x102607000 <_mod_consts+0x980>
10089e380:     	add	x28, x28, #0x940
10089e384:     	ldr	x1, [x28, #0x48]
10089e388:     	ldr	x2, [x1, #0x18]
10089e38c:     	mov	x0, x20
10089e390:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10089e394:     	str	x0, [x28]
10089e398:     	ldr	x28, [sp, #0x148]
10089e39c:     	tbnz	x0, #0x3f, 0x10089eab4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1a6c>
10089e3a0:     	add	x8, x23, x0, lsl #4
10089e3a4:     	ldr	x1, [x8, #0x8]
10089e3a8:     	b	0x10089eaac <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1a64>
10089e3ac:     	sub	x1, x29, #0xe0
10089e3b0:     	mov	x0, x22
10089e3b4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10089e3b8:     	tbz	w0, #0x0, 0x10089f97c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2934>
10089e3bc:     	mov	w1, #0x0                ; =0
10089e3c0:     	ldur	x8, [x29, #-0xd0]
10089e3c4:     	cbz	x8, 0x10089e3dc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1394>
10089e3c8:     	ldr	x9, [x8, #0x18]
10089e3cc:     	cmp	x9, x26
10089e3d0:     	b.ne	0x10089e3dc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1394>
10089e3d4:     	ldr	w8, [x8, #0x24]
10089e3d8:     	str	w8, [x26, #0x28]
10089e3dc:     	ldur	q0, [x29, #-0xe0]
10089e3e0:     	stur	q0, [x29, #-0xc0]
10089e3e4:     	ldur	x8, [x29, #-0xd0]
10089e3e8:     	stur	x8, [x29, #-0xb0]
10089e3ec:     	stp	xzr, xzr, [x29, #-0xd8]
10089e3f0:     	stur	xzr, [x29, #-0xe0]
10089e3f4:     	ldr	x0, [x22, #0x140]
10089e3f8:     	str	x20, [x22, #0x140]
10089e3fc:     	cbz	x0, 0x10089e424 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x13dc>
10089e400:     	ldr	x8, [x0]
10089e404:     	subs	x8, x8, #0x1
10089e408:     	str	x8, [x0]
10089e40c:     	b.ne	0x10089e424 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x13dc>
10089e410:     	ldr	x8, [x0, #0x8]
10089e414:     	ldr	x8, [x8, #0x30]
10089e418:     	mov	x20, x1
10089e41c:     	blr	x8
10089e420:     	mov	x1, x20
10089e424:     	mov	x17, #0x0               ; =0
10089e428:     	mov	x0, #0x0                ; =0
10089e42c:     	mov	x2, #0x0                ; =0
10089e430:     	mov	x16, #0x0               ; =0
10089e434:     	mov	x14, #0x0               ; =0
10089e438:     	mov	x15, #0x0               ; =0
10089e43c:     	mov	x13, #0x0               ; =0
10089e440:     	mov	x24, #0x0               ; =0
10089e444:     	mov	x20, #0x0               ; =0
10089e448:     	ldur	q0, [x29, #-0xc0]
10089e44c:     	stur	q0, [x29, #-0xe0]
10089e450:     	ldur	x8, [x29, #-0xb0]
10089e454:     	stur	x8, [x29, #-0xd0]
10089e458:     	ldp	x9, x10, [sp, #0xd8]
10089e45c:     	ldr	x11, [sp, #0xd0]
10089e460:     	mov	x3, #0x0                ; =0
10089e464:     	b	0x10089d3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x378>
10089e468:     	mov	x0, x22
10089e46c:     	mov	w1, #0x3                ; =3
10089e470:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10089e474:     	mov	x24, x0
10089e478:     	ldr	x9, [sp, #0xd0]
10089e47c:     	ldr	x8, [x9]
10089e480:     	add	x8, x8, #0x1
10089e484:     	str	x8, [x9]
10089e488:     	str	x9, [x0, #0x18]
10089e48c:     	mov	x0, x22
10089e490:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10089e494:     	str	x0, [x24, #0x20]
10089e498:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089e49c:     	ldr	x1, [x8, #0x9b0]
10089e4a0:     	mov	x0, x22
10089e4a4:     	bl	0x1024129d4 <_MAKE_LIST1>
10089e4a8:     	str	x0, [x24, #0x28]
10089e4ac:     	ldr	x0, [x22, #0x140]
10089e4b0:     	str	x20, [x22, #0x140]
10089e4b4:     	cbz	x0, 0x10089e6ac <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1664>
10089e4b8:     	ldr	x8, [x0]
10089e4bc:     	subs	x8, x8, #0x1
10089e4c0:     	str	x8, [x0]
10089e4c4:     	ldr	x21, [sp, #0x100]
10089e4c8:     	ldr	x26, [sp, #0x158]
10089e4cc:     	b.ne	0x10089e4dc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1494>
10089e4d0:     	ldr	x8, [x0, #0x8]
10089e4d4:     	ldr	x8, [x8, #0x30]
10089e4d8:     	blr	x8
10089e4dc:     	stp	xzr, xzr, [sp, #0x120]
10089e4e0:     	str	xzr, [sp, #0xe8]
10089e4e4:     	stp	xzr, xzr, [sp, #0x130]
10089e4e8:     	mov	x27, #0x0               ; =0
10089e4ec:     	str	xzr, [sp, #0x140]
10089e4f0:     	str	xzr, [sp, #0xf8]
10089e4f4:     	mov	x28, #0x0               ; =0
10089e4f8:     	mov	x20, #0x0               ; =0
10089e4fc:     	b	0x10089dcb4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xc6c>
10089e500:     	ldr	x8, [x20]
10089e504:     	subs	x8, x8, #0x1
10089e508:     	str	x8, [x20]
10089e50c:     	ldr	x9, [sp, #0xd0]
10089e510:     	b.ne	0x10089e528 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x14e0>
10089e514:     	ldr	x8, [x20, #0x8]
10089e518:     	ldr	x8, [x8, #0x30]
10089e51c:     	mov	x0, x20
10089e520:     	blr	x8
10089e524:     	ldr	x9, [sp, #0xd0]
10089e528:     	ldr	x8, [x9]
10089e52c:     	add	x8, x8, #0x1
10089e530:     	str	x8, [x9]
10089e534:     	mov	x20, x9
10089e538:     	mov	x0, x20
10089e53c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10089e540:     	mov	x21, x0
10089e544:     	ldr	x8, [x20]
10089e548:     	subs	x8, x8, #0x1
10089e54c:     	str	x8, [x20]
10089e550:     	b.ne	0x10089e564 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x151c>
10089e554:     	ldr	x8, [x20, #0x8]
10089e558:     	ldr	x8, [x8, #0x30]
10089e55c:     	mov	x0, x20
10089e560:     	blr	x8
10089e564:     	str	x21, [sp, #0xf0]
10089e568:     	cbz	x21, 0x10089e660 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1618>
10089e56c:     	bl	0x1008a0490 <_module_var_accessor_backend$services$custom_provider_catalog_documents$urlsplit>
10089e570:     	ldr	x20, [sp, #0xc8]
10089e574:     	cbz	x0, 0x10089f98c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2944>
10089e578:     	mov	x1, x0
10089e57c:     	mov	w8, #0x27               ; =39
10089e580:     	str	w8, [x26, #0x28]
10089e584:     	mov	x0, x22
10089e588:     	ldr	x2, [sp, #0xf0]
10089e58c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10089e590:     	cbz	x0, 0x10089e6d4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x168c>
10089e594:     	str	x0, [sp, #0xf8]
10089e598:     	ldr	x2, [x27, #0x160]
10089e59c:     	mov	x0, x22
10089e5a0:     	mov	x1, x20
10089e5a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089e5a8:     	cbz	x0, 0x10089e71c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x16d4>
10089e5ac:     	mov	x21, x0
10089e5b0:     	mov	w8, #0x28               ; =40
10089e5b4:     	str	w8, [x26, #0x28]
10089e5b8:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089e5bc:     	ldr	x2, [x8, #0x9c8]
10089e5c0:     	mov	x0, x22
10089e5c4:     	mov	x1, x21
10089e5c8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10089e5cc:     	mov	x20, x0
10089e5d0:     	ldr	x8, [x21]
10089e5d4:     	subs	x8, x8, #0x1
10089e5d8:     	str	x8, [x21]
10089e5dc:     	b.ne	0x10089e5f0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x15a8>
10089e5e0:     	ldr	x8, [x21, #0x8]
10089e5e4:     	ldr	x8, [x8, #0x30]
10089e5e8:     	mov	x0, x21
10089e5ec:     	blr	x8
10089e5f0:     	cbz	x20, 0x10089e96c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1924>
10089e5f4:     	mov	x0, x20
10089e5f8:     	bl	0x1008a0038 <_CHECK_IF_TRUE>
10089e5fc:     	cmp	w0, #0x1
10089e600:     	b.eq	0x10089e7a4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x175c>
10089e604:     	cmn	w0, #0x1
10089e608:     	b.ne	0x10089e774 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x172c>
10089e60c:     	ldr	q0, [x22, #0x60]
10089e610:     	stur	q0, [x29, #-0xe0]
10089e614:     	ldr	x8, [x22, #0x70]
10089e618:     	stur	x8, [x29, #-0xd0]
10089e61c:     	stp	xzr, xzr, [x22, #0x68]
10089e620:     	str	xzr, [x22, #0x60]
10089e624:     	ldr	x8, [x20]
10089e628:     	subs	x8, x8, #0x1
10089e62c:     	str	x8, [x20]
10089e630:     	b.ne	0x10089e644 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x15fc>
10089e634:     	ldr	x8, [x20, #0x8]
10089e638:     	ldr	x8, [x8, #0x30]
10089e63c:     	mov	x0, x20
10089e640:     	blr	x8
10089e644:     	mov	x17, #0x0               ; =0
10089e648:     	mov	x0, #0x0                ; =0
10089e64c:     	mov	x2, #0x0                ; =0
10089e650:     	mov	x16, #0x0               ; =0
10089e654:     	mov	x14, #0x0               ; =0
10089e658:     	mov	x15, #0x0               ; =0
10089e65c:     	b	0x10089e99c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1954>
10089e660:     	mov	x17, #0x0               ; =0
10089e664:     	mov	x0, #0x0                ; =0
10089e668:     	mov	x2, #0x0                ; =0
10089e66c:     	mov	x16, #0x0               ; =0
10089e670:     	mov	x14, #0x0               ; =0
10089e674:     	mov	x15, #0x0               ; =0
10089e678:     	mov	x13, #0x0               ; =0
10089e67c:     	mov	x24, #0x0               ; =0
10089e680:     	ldr	q0, [x22, #0x60]
10089e684:     	stur	q0, [x29, #-0xe0]
10089e688:     	ldr	x8, [x22, #0x70]
10089e68c:     	stur	x8, [x29, #-0xd0]
10089e690:     	stp	xzr, xzr, [x22, #0x68]
10089e694:     	str	xzr, [x22, #0x60]
10089e698:     	mov	w1, #0x26               ; =38
10089e69c:     	ldp	x9, x10, [sp, #0xd8]
10089e6a0:     	ldp	x20, x11, [sp, #0xc8]
10089e6a4:     	mov	x3, #0x0                ; =0
10089e6a8:     	b	0x10089d3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x378>
10089e6ac:     	stp	xzr, xzr, [sp, #0x120]
10089e6b0:     	str	xzr, [sp, #0xe8]
10089e6b4:     	stp	xzr, xzr, [sp, #0x130]
10089e6b8:     	mov	x27, #0x0               ; =0
10089e6bc:     	str	xzr, [sp, #0x140]
10089e6c0:     	str	xzr, [sp, #0xf8]
10089e6c4:     	mov	x28, #0x0               ; =0
10089e6c8:     	mov	x20, #0x0               ; =0
10089e6cc:     	ldr	x21, [sp, #0x100]
10089e6d0:     	b	0x10089dcb0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xc68>
10089e6d4:     	mov	x17, #0x0               ; =0
10089e6d8:     	mov	x2, #0x0                ; =0
10089e6dc:     	mov	x16, #0x0               ; =0
10089e6e0:     	mov	x14, #0x0               ; =0
10089e6e4:     	mov	x15, #0x0               ; =0
10089e6e8:     	mov	x13, #0x0               ; =0
10089e6ec:     	ldr	q0, [x22, #0x60]
10089e6f0:     	stur	q0, [x29, #-0xe0]
10089e6f4:     	ldr	x8, [x22, #0x70]
10089e6f8:     	stur	x8, [x29, #-0xd0]
10089e6fc:     	stp	xzr, xzr, [x22, #0x68]
10089e700:     	str	xzr, [x22, #0x60]
10089e704:     	mov	w1, #0x27               ; =39
10089e708:     	ldp	x9, x10, [sp, #0xd8]
10089e70c:     	ldr	x11, [sp, #0xd0]
10089e710:     	mov	x3, #0x0                ; =0
10089e714:     	ldr	x24, [sp, #0xf0]
10089e718:     	b	0x10089d3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x378>
10089e71c:     	mov	x17, #0x0               ; =0
10089e720:     	mov	x2, #0x0                ; =0
10089e724:     	mov	x16, #0x0               ; =0
10089e728:     	mov	x14, #0x0               ; =0
10089e72c:     	mov	x15, #0x0               ; =0
10089e730:     	ldr	q0, [x22, #0x60]
10089e734:     	stur	q0, [x29, #-0xe0]
10089e738:     	ldr	x8, [x22, #0x70]
10089e73c:     	stur	x8, [x29, #-0xd0]
10089e740:     	stp	xzr, xzr, [x22, #0x68]
10089e744:     	str	xzr, [x22, #0x60]
10089e748:     	mov	w1, #0x28               ; =40
10089e74c:     	ldp	x9, x10, [sp, #0xd8]
10089e750:     	ldr	x11, [sp, #0xd0]
10089e754:     	b	0x10089e9a8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1960>
10089e758:     	sub	x3, x29, #0x80
10089e75c:     	mov	x0, x21
10089e760:     	mov	x1, x20
10089e764:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
10089e768:     	ldur	x8, [x29, #-0x80]
10089e76c:     	cbnz	x8, 0x10089d234 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1ec>
10089e770:     	bl	0x1024a29c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents.cold.1>
10089e774:     	ldr	x8, [x20]
10089e778:     	subs	x8, x8, #0x1
10089e77c:     	str	x8, [x20]
10089e780:     	b.ne	0x10089e794 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x174c>
10089e784:     	ldr	x8, [x20, #0x8]
10089e788:     	ldr	x8, [x8, #0x30]
10089e78c:     	mov	x0, x20
10089e790:     	blr	x8
10089e794:     	ldr	x20, [x27, #0x48]
10089e798:     	ldr	x8, [x20]
10089e79c:     	add	x8, x8, #0x1
10089e7a0:     	str	x8, [x20]
10089e7a4:     	mov	x0, x20
10089e7a8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10089e7ac:     	mov	x21, x0
10089e7b0:     	ldr	x8, [x20]
10089e7b4:     	subs	x8, x8, #0x1
10089e7b8:     	str	x8, [x20]
10089e7bc:     	b.ne	0x10089e7d0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1788>
10089e7c0:     	ldr	x8, [x20, #0x8]
10089e7c4:     	ldr	x8, [x8, #0x30]
10089e7c8:     	mov	x0, x20
10089e7cc:     	blr	x8
10089e7d0:     	cbz	x21, 0x10089e96c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1924>
10089e7d4:     	mov	x0, x22
10089e7d8:     	mov	w1, #0x1                ; =1
10089e7dc:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10089e7e0:     	mov	x20, x0
10089e7e4:     	ldr	x8, [x0, #0x18]
10089e7e8:     	str	x21, [x8]
10089e7ec:     	mov	x0, x22
10089e7f0:     	mov	w1, #0x1                ; =1
10089e7f4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10089e7f8:     	ldr	x9, [sp, #0xf0]
10089e7fc:     	ldr	x8, [x9]
10089e800:     	add	x8, x8, #0x1
10089e804:     	str	x8, [x9]
10089e808:     	mov	x10, x27
10089e80c:     	mov	x27, x0
10089e810:     	ldr	x8, [x0, #0x18]
10089e814:     	str	x9, [x8]
10089e818:     	ldr	x2, [x10, #0x10]
10089e81c:     	mov	x0, x22
10089e820:     	str	x20, [sp, #0x140]
10089e824:     	mov	x1, x20
10089e828:     	bl	0x1008a05b4 <_LOOKUP_SUBSCRIPT_CONST>
10089e82c:     	cbz	x0, 0x10089e9c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1978>
10089e830:     	mov	x21, x0
10089e834:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089e838:     	ldr	x2, [x8, #0x9d0]
10089e83c:     	mov	x0, x22
10089e840:     	mov	x1, x21
10089e844:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089e848:     	mov	x20, x0
10089e84c:     	ldr	x8, [x21]
10089e850:     	subs	x8, x8, #0x1
10089e854:     	str	x8, [x21]
10089e858:     	b.ne	0x10089e86c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1824>
10089e85c:     	ldr	x8, [x21, #0x8]
10089e860:     	ldr	x8, [x8, #0x30]
10089e864:     	mov	x0, x21
10089e868:     	blr	x8
10089e86c:     	cbz	x20, 0x10089e9b4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x196c>
10089e870:     	mov	w8, #0x2a               ; =42
10089e874:     	str	w8, [x26, #0x28]
10089e878:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089e87c:     	ldr	x2, [x8, #0x9d8]
10089e880:     	mov	x0, x22
10089e884:     	mov	x1, x20
10089e888:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10089e88c:     	mov	x21, x0
10089e890:     	ldr	x8, [x20]
10089e894:     	subs	x8, x8, #0x1
10089e898:     	str	x8, [x20]
10089e89c:     	b.ne	0x10089e8b0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1868>
10089e8a0:     	ldr	x8, [x20, #0x8]
10089e8a4:     	ldr	x8, [x8, #0x30]
10089e8a8:     	mov	x0, x20
10089e8ac:     	blr	x8
10089e8b0:     	cbz	x21, 0x10089e9b4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x196c>
10089e8b4:     	str	x26, [sp, #0xc0]
10089e8b8:     	mov	x28, x22
10089e8bc:     	mov	x0, x22
10089e8c0:     	mov	x1, x21
10089e8c4:     	bl	0x10256fa2c <_BUILTIN_LEN>
10089e8c8:     	str	x0, [sp, #0x138]
10089e8cc:     	ldr	x8, [x21]
10089e8d0:     	subs	x8, x8, #0x1
10089e8d4:     	str	x8, [x21]
10089e8d8:     	b.ne	0x10089e8ec <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x18a4>
10089e8dc:     	ldr	x8, [x21, #0x8]
10089e8e0:     	ldr	x8, [x8, #0x30]
10089e8e4:     	mov	x0, x21
10089e8e8:     	blr	x8
10089e8ec:     	ldr	x8, [sp, #0x138]
10089e8f0:     	cbz	x8, 0x10089ea58 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1a10>
10089e8f4:     	mov	w8, #0x2c               ; =44
10089e8f8:     	ldp	x10, x9, [sp, #0xc0]
10089e8fc:     	str	w8, [x10, #0x28]
10089e900:     	ldr	x8, [sp, #0xf0]
10089e904:     	stp	x9, x8, [x29, #-0xa0]
10089e908:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089e90c:     	ldr	x2, [x8, #0x9e0]
10089e910:     	sub	x3, x29, #0xa0
10089e914:     	mov	x0, x28
10089e918:     	ldr	x1, [sp, #0x148]
10089e91c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10089e920:     	cbnz	x0, 0x10089ef58 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1f10>
10089e924:     	mov	x17, #0x0               ; =0
10089e928:     	mov	x16, #0x0               ; =0
10089e92c:     	mov	x22, x28
10089e930:     	mov	x2, #0x0                ; =0
10089e934:     	ldr	q0, [x28, #0x60]
10089e938:     	stur	q0, [x29, #-0xe0]
10089e93c:     	ldr	x8, [x28, #0x70]
10089e940:     	stur	x8, [x29, #-0xd0]
10089e944:     	stp	xzr, xzr, [x28, #0x68]
10089e948:     	str	xzr, [x28, #0x60]
10089e94c:     	mov	w1, #0x2c               ; =44
10089e950:     	ldp	x9, x10, [sp, #0xd8]
10089e954:     	ldp	x20, x11, [sp, #0xc8]
10089e958:     	ldp	x24, x13, [sp, #0xf0]
10089e95c:     	ldr	x26, [sp, #0xc0]
10089e960:     	mov	x3, x27
10089e964:     	ldp	x14, x15, [sp, #0x138]
10089e968:     	b	0x10089d3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x378>
10089e96c:     	mov	x17, #0x0               ; =0
10089e970:     	mov	x0, #0x0                ; =0
10089e974:     	mov	x2, #0x0                ; =0
10089e978:     	mov	x16, #0x0               ; =0
10089e97c:     	mov	x14, #0x0               ; =0
10089e980:     	mov	x15, #0x0               ; =0
10089e984:     	ldr	q0, [x22, #0x60]
10089e988:     	stur	q0, [x29, #-0xe0]
10089e98c:     	ldr	x8, [x22, #0x70]
10089e990:     	stur	x8, [x29, #-0xd0]
10089e994:     	stp	xzr, xzr, [x22, #0x68]
10089e998:     	str	xzr, [x22, #0x60]
10089e99c:     	mov	w1, #0x28               ; =40
10089e9a0:     	ldp	x9, x10, [sp, #0xd8]
10089e9a4:     	ldp	x20, x11, [sp, #0xc8]
10089e9a8:     	mov	x3, #0x0                ; =0
10089e9ac:     	ldp	x24, x13, [sp, #0xf0]
10089e9b0:     	b	0x10089d3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x378>
10089e9b4:     	mov	x17, #0x0               ; =0
10089e9b8:     	mov	x0, #0x0                ; =0
10089e9bc:     	b	0x10089e9c4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x197c>
10089e9c0:     	mov	x17, #0x0               ; =0
10089e9c4:     	mov	x2, #0x0                ; =0
10089e9c8:     	mov	x16, #0x0               ; =0
10089e9cc:     	mov	x14, #0x0               ; =0
10089e9d0:     	ldr	q0, [x22, #0x60]
10089e9d4:     	stur	q0, [x29, #-0xe0]
10089e9d8:     	ldr	x8, [x22, #0x70]
10089e9dc:     	stur	x8, [x29, #-0xd0]
10089e9e0:     	stp	xzr, xzr, [x22, #0x68]
10089e9e4:     	str	xzr, [x22, #0x60]
10089e9e8:     	mov	w1, #0x2a               ; =42
10089e9ec:     	ldp	x9, x10, [sp, #0xd8]
10089e9f0:     	ldp	x20, x11, [sp, #0xc8]
10089e9f4:     	ldp	x24, x13, [sp, #0xf0]
10089e9f8:     	mov	x3, x27
10089e9fc:     	ldr	x15, [sp, #0x140]
10089ea00:     	b	0x10089d3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x378>
10089ea04:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089ea08:     	ldr	x2, [x8, #0x960]
10089ea0c:     	sub	x1, x29, #0xe0
10089ea10:     	mov	x0, x22
10089ea14:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10089ea18:     	mov	x17, #0x0               ; =0
10089ea1c:     	mov	x0, #0x0                ; =0
10089ea20:     	mov	x2, #0x0                ; =0
10089ea24:     	mov	x16, #0x0               ; =0
10089ea28:     	mov	x14, #0x0               ; =0
10089ea2c:     	mov	x3, #0x0                ; =0
10089ea30:     	mov	x15, #0x0               ; =0
10089ea34:     	mov	x13, #0x0               ; =0
10089ea38:     	mov	x24, #0x0               ; =0
10089ea3c:     	mov	x20, #0x0               ; =0
10089ea40:     	mov	x23, #0x0               ; =0
10089ea44:     	mov	x11, #0x0               ; =0
10089ea48:     	mov	x9, #0x0                ; =0
10089ea4c:     	mov	x10, #0x0               ; =0
10089ea50:     	mov	w1, #0xc                ; =12
10089ea54:     	b	0x10089d3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x378>
10089ea58:     	mov	x17, #0x0               ; =0
10089ea5c:     	mov	x0, #0x0                ; =0
10089ea60:     	mov	x16, #0x0               ; =0
10089ea64:     	mov	x14, #0x0               ; =0
10089ea68:     	mov	x22, x28
10089ea6c:     	mov	x2, #0x0                ; =0
10089ea70:     	ldr	q0, [x28, #0x60]
10089ea74:     	stur	q0, [x29, #-0xe0]
10089ea78:     	ldr	x8, [x28, #0x70]
10089ea7c:     	stur	x8, [x29, #-0xd0]
10089ea80:     	stp	xzr, xzr, [x28, #0x68]
10089ea84:     	str	xzr, [x28, #0x60]
10089ea88:     	mov	w1, #0x2a               ; =42
10089ea8c:     	ldp	x9, x10, [sp, #0xd8]
10089ea90:     	ldp	x20, x11, [sp, #0xc8]
10089ea94:     	ldp	x24, x13, [sp, #0xf0]
10089ea98:     	ldr	x26, [sp, #0xc0]
10089ea9c:     	b	0x10089e9f8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x19b0>
10089eaa0:     	ldr	x1, [x21, #0x988]
10089eaa4:     	bl	0x10089ce94 <_GET_STRING_DICT_VALUE>
10089eaa8:     	mov	x1, x0
10089eaac:     	ldr	x28, [sp, #0x148]
10089eab0:     	cbnz	x1, 0x10089eac8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1a80>
10089eab4:     	ldr	x0, [x27]
10089eab8:     	ldr	x1, [x21, #0x988]
10089eabc:     	bl	0x10089ce94 <_GET_STRING_DICT_VALUE>
10089eac0:     	mov	x1, x0
10089eac4:     	cbz	x0, 0x10089ef18 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1ed0>
10089eac8:     	ldr	x2, [x21, #0x988]
10089eacc:     	mov	x0, x22
10089ead0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089ead4:     	mov	x20, x0
10089ead8:     	cbz	x0, 0x10089ebd8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1b90>
10089eadc:     	mov	w8, #0x1a               ; =26
10089eae0:     	str	w8, [x26, #0x28]
10089eae4:     	mov	x0, x22
10089eae8:     	mov	x1, x20
10089eaec:     	mov	x2, x28
10089eaf0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10089eaf4:     	mov	x23, x0
10089eaf8:     	ldr	x8, [x20]
10089eafc:     	subs	x8, x8, #0x1
10089eb00:     	str	x8, [x20]
10089eb04:     	ldr	x21, [sp, #0x100]
10089eb08:     	b.ne	0x10089eb1c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1ad4>
10089eb0c:     	ldr	x8, [x20, #0x8]
10089eb10:     	ldr	x8, [x8, #0x30]
10089eb14:     	mov	x0, x20
10089eb18:     	blr	x8
10089eb1c:     	cbz	x23, 0x10089ec20 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1bd8>
10089eb20:     	ldr	x2, [x24, #0x950]
10089eb24:     	mov	x0, x22
10089eb28:     	mov	x1, x23
10089eb2c:     	ldr	x3, [sp, #0xe0]
10089eb30:     	bl	0x10240d244 <_SET_ATTRIBUTE>
10089eb34:     	tbz	w0, #0x0, 0x10089ec68 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1c20>
10089eb38:     	mov	w8, #0x1d               ; =29
10089eb3c:     	str	w8, [x26, #0x28]
10089eb40:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089eb44:     	ldr	x2, [x8, #0x990]
10089eb48:     	mov	x0, x22
10089eb4c:     	mov	x1, x23
10089eb50:     	mov	x3, x19
10089eb54:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10089eb58:     	cbz	x0, 0x10089ecb8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1c70>
10089eb5c:     	str	x0, [sp, #0xd0]
10089eb60:     	ldr	x8, [x21]
10089eb64:     	mov	x0, x21
10089eb68:     	subs	x8, x8, #0x1
10089eb6c:     	str	x8, [x21]
10089eb70:     	b.ne	0x10089eb80 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1b38>
10089eb74:     	ldr	x8, [x0, #0x8]
10089eb78:     	ldr	x8, [x8, #0x30]
10089eb7c:     	blr	x8
10089eb80:     	ldr	x0, [sp, #0xd0]
10089eb84:     	bl	0x1008a0038 <_CHECK_IF_TRUE>
10089eb88:     	cbz	w0, 0x10089eda8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1d60>
10089eb8c:     	cmn	w0, #0x1
10089eb90:     	b.ne	0x10089ede8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1da0>
10089eb94:     	mov	x17, #0x0               ; =0
10089eb98:     	mov	x0, #0x0                ; =0
10089eb9c:     	mov	x2, #0x0                ; =0
10089eba0:     	mov	x16, #0x0               ; =0
10089eba4:     	mov	x14, #0x0               ; =0
10089eba8:     	mov	x15, #0x0               ; =0
10089ebac:     	mov	x13, #0x0               ; =0
10089ebb0:     	mov	x24, #0x0               ; =0
10089ebb4:     	mov	x20, #0x0               ; =0
10089ebb8:     	ldr	q0, [x22, #0x60]
10089ebbc:     	stur	q0, [x29, #-0xe0]
10089ebc0:     	ldr	x8, [x22, #0x70]
10089ebc4:     	stur	x8, [x29, #-0xd0]
10089ebc8:     	stp	xzr, xzr, [x22, #0x68]
10089ebcc:     	str	xzr, [x22, #0x60]
10089ebd0:     	mov	w1, #0x20               ; =32
10089ebd4:     	b	0x10089e458 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1410>
10089ebd8:     	mov	x17, #0x0               ; =0
10089ebdc:     	mov	x2, #0x0                ; =0
10089ebe0:     	mov	x16, #0x0               ; =0
10089ebe4:     	mov	x14, #0x0               ; =0
10089ebe8:     	mov	x3, #0x0                ; =0
10089ebec:     	mov	x15, #0x0               ; =0
10089ebf0:     	mov	x13, #0x0               ; =0
10089ebf4:     	mov	x24, #0x0               ; =0
10089ebf8:     	mov	x23, #0x0               ; =0
10089ebfc:     	ldr	q0, [x22, #0x60]
10089ec00:     	stur	q0, [x29, #-0xe0]
10089ec04:     	ldr	x8, [x22, #0x70]
10089ec08:     	stur	x8, [x29, #-0xd0]
10089ec0c:     	stp	xzr, xzr, [x22, #0x68]
10089ec10:     	str	xzr, [x22, #0x60]
10089ec14:     	mov	w1, #0x1a               ; =26
10089ec18:     	ldr	x11, [sp, #0x100]
10089ec1c:     	b	0x10089ecb0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1c68>
10089ec20:     	mov	x17, #0x0               ; =0
10089ec24:     	mov	x0, #0x0                ; =0
10089ec28:     	mov	x2, #0x0                ; =0
10089ec2c:     	mov	x16, #0x0               ; =0
10089ec30:     	mov	x14, #0x0               ; =0
10089ec34:     	mov	x3, #0x0                ; =0
10089ec38:     	mov	x15, #0x0               ; =0
10089ec3c:     	mov	x13, #0x0               ; =0
10089ec40:     	mov	x24, #0x0               ; =0
10089ec44:     	mov	x20, #0x0               ; =0
10089ec48:     	ldr	q0, [x22, #0x60]
10089ec4c:     	stur	q0, [x29, #-0xe0]
10089ec50:     	ldr	x8, [x22, #0x70]
10089ec54:     	stur	x8, [x29, #-0xd0]
10089ec58:     	stp	xzr, xzr, [x22, #0x68]
10089ec5c:     	str	xzr, [x22, #0x60]
10089ec60:     	mov	w1, #0x1a               ; =26
10089ec64:     	b	0x10089ecac <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1c64>
10089ec68:     	mov	x17, #0x0               ; =0
10089ec6c:     	mov	x0, #0x0                ; =0
10089ec70:     	mov	x2, #0x0                ; =0
10089ec74:     	mov	x16, #0x0               ; =0
10089ec78:     	mov	x14, #0x0               ; =0
10089ec7c:     	mov	x3, #0x0                ; =0
10089ec80:     	mov	x15, #0x0               ; =0
10089ec84:     	mov	x13, #0x0               ; =0
10089ec88:     	mov	x24, #0x0               ; =0
10089ec8c:     	mov	x20, #0x0               ; =0
10089ec90:     	ldr	q0, [x22, #0x60]
10089ec94:     	stur	q0, [x29, #-0xe0]
10089ec98:     	ldr	x8, [x22, #0x70]
10089ec9c:     	stur	x8, [x29, #-0xd0]
10089eca0:     	stp	xzr, xzr, [x22, #0x68]
10089eca4:     	str	xzr, [x22, #0x60]
10089eca8:     	mov	w1, #0x1b               ; =27
10089ecac:     	mov	x11, x21
10089ecb0:     	ldp	x9, x10, [sp, #0xd8]
10089ecb4:     	b	0x10089d3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x378>
10089ecb8:     	str	x23, [sp, #0x140]
10089ecbc:     	mov	x21, x22
10089ecc0:     	ldr	q0, [x21, #0x60]!
10089ecc4:     	stur	q0, [x29, #-0xe0]
10089ecc8:     	ldr	x8, [x21, #0x10]
10089eccc:     	stp	xzr, xzr, [x21]
10089ecd0:     	str	xzr, [x21, #0x10]
10089ecd4:     	stur	x8, [x29, #-0x70]
10089ecd8:     	ldur	q0, [x29, #-0xe0]
10089ecdc:     	stur	q0, [x29, #-0x80]
10089ece0:     	stp	xzr, xzr, [x29, #-0xd8]
10089ece4:     	stur	xzr, [x29, #-0xe0]
10089ece8:     	ldr	x20, [x21, #0xe0]
10089ecec:     	cbz	x20, 0x10089ecfc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1cb4>
10089ecf0:     	ldr	x8, [x20]
10089ecf4:     	add	x8, x8, #0x1
10089ecf8:     	str	x8, [x20]
10089ecfc:     	ldur	x23, [x29, #-0x70]
10089ed00:     	mov	x0, x26
10089ed04:     	mov	w1, #0x1d               ; =29
10089ed08:     	bl	0x102443930 <_MAKE_TRACEBACK>
10089ed0c:     	cbz	x23, 0x10089ed20 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1cd8>
10089ed10:     	str	x23, [x0, #0x10]
10089ed14:     	ldr	x8, [x23]
10089ed18:     	add	x8, x8, #0x1
10089ed1c:     	str	x8, [x23]
10089ed20:     	ldur	x8, [x29, #-0x70]
10089ed24:     	cbz	x8, 0x10089ed50 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1d08>
10089ed28:     	ldr	x9, [x8]
10089ed2c:     	subs	x9, x9, #0x1
10089ed30:     	str	x9, [x8]
10089ed34:     	b.ne	0x10089ed50 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1d08>
10089ed38:     	ldr	x9, [x8, #0x8]
10089ed3c:     	ldr	x9, [x9, #0x30]
10089ed40:     	mov	x23, x0
10089ed44:     	mov	x0, x8
10089ed48:     	blr	x9
10089ed4c:     	mov	x0, x23
10089ed50:     	stur	x0, [x29, #-0x70]
10089ed54:     	sub	x1, x29, #0x80
10089ed58:     	mov	x0, x22
10089ed5c:     	bl	0x1008a021c <_PUBLISH_CURRENT_EXCEPTION>
10089ed60:     	ldr	x8, [x22, #0x140]
10089ed64:     	ldr	x1, [x8, #0x8]
10089ed68:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089ed6c:     	ldr	x2, [x8, #0x998]
10089ed70:     	mov	x0, x22
10089ed74:     	bl	0x1008a035c <_EXCEPTION_MATCH_BOOL>
10089ed78:     	cbz	w0, 0x10089edf0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1da8>
10089ed7c:     	cmn	w0, #0x1
10089ed80:     	b.ne	0x10089eeb4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1e6c>
10089ed84:     	ldr	q0, [x22, #0x60]
10089ed88:     	stur	q0, [x29, #-0xe0]
10089ed8c:     	ldr	x8, [x22, #0x70]
10089ed90:     	stur	x8, [x29, #-0xd0]
10089ed94:     	stp	xzr, xzr, [x21, #0x8]
10089ed98:     	str	xzr, [x21]
10089ed9c:     	mov	w1, #0x1e               ; =30
10089eda0:     	ldr	x23, [sp, #0x100]
10089eda4:     	b	0x10089ee24 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1ddc>
10089eda8:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089edac:     	ldr	x1, [x8, #0x9a0]
10089edb0:     	adrp	x2, 0x10259a000 <dyld_stub_binder+0x10259a000>
10089edb4:     	add	x2, x2, #0x50b
10089edb8:     	mov	x0, x22
10089edbc:     	bl	0x102421f5c <_DEEP_COPY_TUPLE_GUIDED>
10089edc0:     	mov	x24, x0
10089edc4:     	stp	xzr, xzr, [sp, #0x120]
10089edc8:     	str	xzr, [sp, #0xe8]
10089edcc:     	stp	xzr, xzr, [sp, #0x130]
10089edd0:     	mov	x27, #0x0               ; =0
10089edd4:     	str	xzr, [sp, #0x140]
10089edd8:     	str	xzr, [sp, #0xf8]
10089eddc:     	mov	x28, #0x0               ; =0
10089ede0:     	mov	x20, #0x0               ; =0
10089ede4:     	b	0x10089dcb0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xc68>
10089ede8:     	ldr	x10, [sp, #0xd0]
10089edec:     	b	0x10089e04c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1004>
10089edf0:     	sub	x1, x29, #0xe0
10089edf4:     	mov	x0, x22
10089edf8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10089edfc:     	tbz	w0, #0x0, 0x10089fa74 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2a2c>
10089ee00:     	mov	w1, #0x0                ; =0
10089ee04:     	ldr	x23, [sp, #0x100]
10089ee08:     	ldur	x8, [x29, #-0xd0]
10089ee0c:     	cbz	x8, 0x10089ee24 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1ddc>
10089ee10:     	ldr	x9, [x8, #0x18]
10089ee14:     	cmp	x9, x26
10089ee18:     	b.ne	0x10089ee24 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1ddc>
10089ee1c:     	ldr	w8, [x8, #0x24]
10089ee20:     	str	w8, [x26, #0x28]
10089ee24:     	ldur	q0, [x29, #-0xe0]
10089ee28:     	stur	q0, [x29, #-0xa0]
10089ee2c:     	ldur	x8, [x29, #-0xd0]
10089ee30:     	stur	x8, [x29, #-0x90]
10089ee34:     	stp	xzr, xzr, [x29, #-0xd8]
10089ee38:     	stur	xzr, [x29, #-0xe0]
10089ee3c:     	ldr	x0, [x22, #0x140]
10089ee40:     	str	x20, [x22, #0x140]
10089ee44:     	cbz	x0, 0x10089ee6c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1e24>
10089ee48:     	ldr	x8, [x0]
10089ee4c:     	subs	x8, x8, #0x1
10089ee50:     	str	x8, [x0]
10089ee54:     	b.ne	0x10089ee6c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1e24>
10089ee58:     	ldr	x8, [x0, #0x8]
10089ee5c:     	ldr	x8, [x8, #0x30]
10089ee60:     	mov	x20, x1
10089ee64:     	blr	x8
10089ee68:     	mov	x1, x20
10089ee6c:     	mov	x17, #0x0               ; =0
10089ee70:     	mov	x0, #0x0                ; =0
10089ee74:     	mov	x2, #0x0                ; =0
10089ee78:     	mov	x16, #0x0               ; =0
10089ee7c:     	mov	x14, #0x0               ; =0
10089ee80:     	mov	x3, #0x0                ; =0
10089ee84:     	mov	x15, #0x0               ; =0
10089ee88:     	mov	x13, #0x0               ; =0
10089ee8c:     	mov	x24, #0x0               ; =0
10089ee90:     	mov	x20, #0x0               ; =0
10089ee94:     	ldur	q0, [x29, #-0xa0]
10089ee98:     	stur	q0, [x29, #-0xe0]
10089ee9c:     	ldur	x8, [x29, #-0x90]
10089eea0:     	stur	x8, [x29, #-0xd0]
10089eea4:     	mov	x11, x23
10089eea8:     	ldp	x9, x10, [sp, #0xd8]
10089eeac:     	ldr	x23, [sp, #0x140]
10089eeb0:     	b	0x10089d3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x378>
10089eeb4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10089eeb8:     	add	x8, x8, #0xf78
10089eebc:     	ldr	x9, [x8, #0x48]
10089eec0:     	ldr	x8, [x9]
10089eec4:     	add	x8, x8, #0x1
10089eec8:     	str	x9, [sp, #0xd0]
10089eecc:     	str	x8, [x9]
10089eed0:     	ldr	x21, [sp, #0x100]
10089eed4:     	ldr	x8, [x21]
10089eed8:     	subs	x8, x8, #0x1
10089eedc:     	str	x8, [x21]
10089eee0:     	ldr	x23, [sp, #0x140]
10089eee4:     	b.ne	0x10089eef8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1eb0>
10089eee8:     	ldr	x8, [x21, #0x8]
10089eeec:     	ldr	x8, [x8, #0x30]
10089eef0:     	mov	x0, x21
10089eef4:     	blr	x8
10089eef8:     	ldr	x0, [x22, #0x140]
10089eefc:     	str	x20, [x22, #0x140]
10089ef00:     	cbz	x0, 0x10089eb80 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1b38>
10089ef04:     	ldr	x8, [x0]
10089ef08:     	subs	x8, x8, #0x1
10089ef0c:     	str	x8, [x0]
10089ef10:     	b.ne	0x10089eb80 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1b38>
10089ef14:     	b	0x10089eb74 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1b2c>
10089ef18:     	ldr	x2, [x21, #0x988]
10089ef1c:     	sub	x1, x29, #0xe0
10089ef20:     	mov	x0, x22
10089ef24:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10089ef28:     	mov	x17, #0x0               ; =0
10089ef2c:     	mov	x0, #0x0                ; =0
10089ef30:     	mov	x2, #0x0                ; =0
10089ef34:     	mov	x16, #0x0               ; =0
10089ef38:     	mov	x14, #0x0               ; =0
10089ef3c:     	mov	x3, #0x0                ; =0
10089ef40:     	mov	x15, #0x0               ; =0
10089ef44:     	mov	x13, #0x0               ; =0
10089ef48:     	mov	x24, #0x0               ; =0
10089ef4c:     	mov	x20, #0x0               ; =0
10089ef50:     	mov	x23, #0x0               ; =0
10089ef54:     	b	0x10089ec14 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1bcc>
10089ef58:     	mov	x20, x0
10089ef5c:     	bl	0x1024a2730 <_MAKE_ITERATOR>
10089ef60:     	str	x0, [sp, #0xb0]
10089ef64:     	ldr	x8, [x20]
10089ef68:     	subs	x8, x8, #0x1
10089ef6c:     	str	x8, [x20]
10089ef70:     	b.ne	0x10089ef84 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1f3c>
10089ef74:     	ldr	x8, [x20, #0x8]
10089ef78:     	ldr	x8, [x8, #0x30]
10089ef7c:     	mov	x0, x20
10089ef80:     	blr	x8
10089ef84:     	ldr	x8, [sp, #0xb0]
10089ef88:     	cbz	x8, 0x10089f9c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2978>
10089ef8c:     	stp	xzr, xzr, [sp, #0x120]
10089ef90:     	str	xzr, [sp, #0xb8]
10089ef94:     	str	xzr, [sp, #0x130]
10089ef98:     	ldr	x8, [sp, #0xb0]
10089ef9c:     	ldr	x8, [x8, #0x8]
10089efa0:     	ldr	x8, [x8, #0xe0]
10089efa4:     	cbz	x8, 0x10089fbcc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2b84>
10089efa8:     	ldp	x0, x9, [sp, #0xb0]
10089efac:     	str	x9, [sp, #0xe8]
10089efb0:     	ldr	x20, [sp, #0x130]
10089efb4:     	blr	x8
10089efb8:     	str	x0, [sp, #0x130]
10089efbc:     	cbz	x0, 0x10089fbe8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2ba0>
10089efc0:     	cbz	x20, 0x10089f018 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1fd0>
10089efc4:     	ldr	x8, [x20]
10089efc8:     	subs	x8, x8, #0x1
10089efcc:     	str	x8, [x20]
10089efd0:     	b.ne	0x10089efe4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1f9c>
10089efd4:     	ldr	x8, [x20, #0x8]
10089efd8:     	ldr	x8, [x8, #0x30]
10089efdc:     	mov	x0, x20
10089efe0:     	blr	x8
10089efe4:     	ldr	x9, [sp, #0x130]
10089efe8:     	ldr	x8, [x9]
10089efec:     	add	x8, x8, #0x1
10089eff0:     	str	x8, [x9]
10089eff4:     	ldr	x8, [x20]
10089eff8:     	subs	x8, x8, #0x1
10089effc:     	str	x8, [x20]
10089f000:     	b.ne	0x10089f028 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1fe0>
10089f004:     	ldr	x8, [x20, #0x8]
10089f008:     	ldr	x8, [x8, #0x30]
10089f00c:     	mov	x0, x20
10089f010:     	blr	x8
10089f014:     	b	0x10089f028 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1fe0>
10089f018:     	ldr	x9, [sp, #0x130]
10089f01c:     	ldr	x8, [x9]
10089f020:     	add	x8, x8, #0x1
10089f024:     	str	x8, [x9]
10089f028:     	bl	0x1008a0490 <_module_var_accessor_backend$services$custom_provider_catalog_documents$urlsplit>
10089f02c:     	cbz	x0, 0x10089fec8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2e80>
10089f030:     	mov	x1, x0
10089f034:     	mov	w8, #0x2d               ; =45
10089f038:     	ldr	x9, [sp, #0xc0]
10089f03c:     	str	w8, [x9, #0x28]
10089f040:     	mov	x0, x28
10089f044:     	ldr	x2, [sp, #0x130]
10089f048:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10089f04c:     	str	x0, [sp, #0xb8]
10089f050:     	cbz	x0, 0x10089fa44 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x29fc>
10089f054:     	ldr	x8, [sp, #0xe8]
10089f058:     	cbz	x8, 0x10089f080 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2038>
10089f05c:     	ldr	x9, [sp, #0xe8]
10089f060:     	ldr	x8, [x9]
10089f064:     	subs	x8, x8, #0x1
10089f068:     	str	x8, [x9]
10089f06c:     	b.ne	0x10089f080 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2038>
10089f070:     	ldr	x0, [sp, #0xe8]
10089f074:     	ldr	x8, [x0, #0x8]
10089f078:     	ldr	x8, [x8, #0x30]
10089f07c:     	blr	x8
10089f080:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f084:     	ldr	x2, [x8, #0x9e8]
10089f088:     	mov	x0, x28
10089f08c:     	ldr	x1, [sp, #0xb8]
10089f090:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089f094:     	cbz	x0, 0x10089fa08 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x29c0>
10089f098:     	mov	x20, x0
10089f09c:     	mov	x0, x28
10089f0a0:     	mov	w1, #0x2                ; =2
10089f0a4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10089f0a8:     	mov	x22, x0
10089f0ac:     	str	x20, [x0, #0x18]
10089f0b0:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f0b4:     	ldr	x2, [x8, #0x9f0]
10089f0b8:     	mov	x0, x28
10089f0bc:     	ldr	x1, [sp, #0xb8]
10089f0c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089f0c4:     	cbz	x0, 0x10089f9d0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2988>
10089f0c8:     	str	x0, [x22, #0x20]
10089f0cc:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f0d0:     	ldr	x2, [x8, #0x9e8]
10089f0d4:     	mov	x0, x28
10089f0d8:     	ldr	x1, [sp, #0xf8]
10089f0dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089f0e0:     	cbz	x0, 0x10089f9d0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2988>
10089f0e4:     	mov	x20, x0
10089f0e8:     	mov	x0, x28
10089f0ec:     	mov	w1, #0x2                ; =2
10089f0f0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10089f0f4:     	mov	x26, x0
10089f0f8:     	str	x20, [x0, #0x18]
10089f0fc:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f100:     	ldr	x2, [x8, #0x9f0]
10089f104:     	mov	x0, x28
10089f108:     	ldr	x1, [sp, #0xf8]
10089f10c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089f110:     	cbz	x0, 0x10089fa88 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2a40>
10089f114:     	mov	x1, x26
10089f118:     	str	x0, [x26, #0x20]
10089f11c:     	mov	x0, x22
10089f120:     	bl	0x10243e164 <_RICH_COMPARE_NE_NBOOL_TUPLE_TUPLE>
10089f124:     	mov	x21, x0
10089f128:     	ldr	x8, [x22]
10089f12c:     	subs	x8, x8, #0x1
10089f130:     	str	x8, [x22]
10089f134:     	b.eq	0x10089f154 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x210c>
10089f138:     	ldr	x8, [x26]
10089f13c:     	subs	x8, x8, #0x1
10089f140:     	str	x8, [x26]
10089f144:     	b.eq	0x10089f174 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x212c>
10089f148:     	cmp	w21, #0x1
10089f14c:     	b.ne	0x10089f18c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2144>
10089f150:     	b	0x10089ef98 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1f50>
10089f154:     	ldr	x8, [x22, #0x8]
10089f158:     	ldr	x8, [x8, #0x30]
10089f15c:     	mov	x0, x22
10089f160:     	blr	x8
10089f164:     	ldr	x8, [x26]
10089f168:     	subs	x8, x8, #0x1
10089f16c:     	str	x8, [x26]
10089f170:     	b.ne	0x10089f148 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2100>
10089f174:     	ldr	x8, [x26, #0x8]
10089f178:     	ldr	x8, [x8, #0x30]
10089f17c:     	mov	x0, x26
10089f180:     	blr	x8
10089f184:     	cmp	w21, #0x1
10089f188:     	b.eq	0x10089ef98 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1f50>
10089f18c:     	cmn	w21, #0x1
10089f190:     	b.eq	0x10089fa08 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x29c0>
10089f194:     	mov	x0, x27
10089f198:     	ldr	x1, [sp, #0x130]
10089f19c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10089f1a0:     	cmp	w0, #0x1
10089f1a4:     	b.eq	0x10089ef98 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1f50>
10089f1a8:     	cmn	w0, #0x1
10089f1ac:     	b.eq	0x10089fa24 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x29dc>
10089f1b0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10089f1b4:     	add	x8, x8, #0xf78
10089f1b8:     	ldr	x2, [x8, #0x1d0]
10089f1bc:     	mov	x0, x28
10089f1c0:     	ldr	x1, [sp, #0xb8]
10089f1c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089f1c8:     	cbz	x0, 0x10089fa24 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x29dc>
10089f1cc:     	mov	x20, x0
10089f1d0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10089f1d4:     	add	x8, x8, #0xf78
10089f1d8:     	ldr	x2, [x8, #0x1b8]
10089f1dc:     	mov	x0, x28
10089f1e0:     	mov	x1, x20
10089f1e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089f1e8:     	mov	x21, x0
10089f1ec:     	ldr	x8, [x20]
10089f1f0:     	subs	x8, x8, #0x1
10089f1f4:     	str	x8, [x20]
10089f1f8:     	b.ne	0x10089f20c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x21c4>
10089f1fc:     	ldr	x8, [x20, #0x8]
10089f200:     	ldr	x8, [x8, #0x30]
10089f204:     	mov	x0, x20
10089f208:     	blr	x8
10089f20c:     	cbz	x21, 0x10089fa24 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x29dc>
10089f210:     	mov	w8, #0x30               ; =48
10089f214:     	ldr	x9, [sp, #0xc0]
10089f218:     	str	w8, [x9, #0x28]
10089f21c:     	mov	x0, x28
10089f220:     	mov	x1, x21
10089f224:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10089f228:     	mov	x20, x0
10089f22c:     	ldr	x8, [x21]
10089f230:     	subs	x8, x8, #0x1
10089f234:     	str	x8, [x21]
10089f238:     	b.ne	0x10089f24c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2204>
10089f23c:     	ldr	x8, [x21, #0x8]
10089f240:     	ldr	x8, [x8, #0x30]
10089f244:     	mov	x0, x21
10089f248:     	blr	x8
10089f24c:     	cbz	x20, 0x10089fa24 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x29dc>
10089f250:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f254:     	ldr	x2, [x8, #0xa08]
10089f258:     	mov	x0, x28
10089f25c:     	mov	x1, x20
10089f260:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089f264:     	mov	x22, x0
10089f268:     	ldr	x8, [x20]
10089f26c:     	subs	x8, x8, #0x1
10089f270:     	str	x8, [x20]
10089f274:     	b.ne	0x10089f288 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2240>
10089f278:     	ldr	x8, [x20, #0x8]
10089f27c:     	ldr	x8, [x8, #0x30]
10089f280:     	mov	x0, x20
10089f284:     	blr	x8
10089f288:     	cbz	x22, 0x10089fa24 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x29dc>
10089f28c:     	mov	w8, #0x30               ; =48
10089f290:     	ldr	x9, [sp, #0xc0]
10089f294:     	str	w8, [x9, #0x28]
10089f298:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f29c:     	ldr	x2, [x8, #0xa10]
10089f2a0:     	mov	x0, x28
10089f2a4:     	mov	x1, x22
10089f2a8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10089f2ac:     	mov	x21, x0
10089f2b0:     	ldr	x8, [x22]
10089f2b4:     	subs	x8, x8, #0x1
10089f2b8:     	str	x8, [x22]
10089f2bc:     	b.ne	0x10089f2d0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2288>
10089f2c0:     	ldr	x8, [x22, #0x8]
10089f2c4:     	ldr	x8, [x8, #0x30]
10089f2c8:     	mov	x0, x22
10089f2cc:     	blr	x8
10089f2d0:     	cbz	x21, 0x10089fa24 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x29dc>
10089f2d4:     	mov	x0, x21
10089f2d8:     	bl	0x1008a0038 <_CHECK_IF_TRUE>
10089f2dc:     	cmn	w0, #0x1
10089f2e0:     	b.eq	0x10089fb9c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2b54>
10089f2e4:     	mov	x20, x0
10089f2e8:     	ldr	x8, [x21]
10089f2ec:     	subs	x8, x8, #0x1
10089f2f0:     	str	x8, [x21]
10089f2f4:     	b.ne	0x10089f308 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x22c0>
10089f2f8:     	ldr	x8, [x21, #0x8]
10089f2fc:     	ldr	x8, [x8, #0x30]
10089f300:     	mov	x0, x21
10089f304:     	blr	x8
10089f308:     	cbnz	w20, 0x10089ef98 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1f50>
10089f30c:     	mov	x0, x28
10089f310:     	mov	x1, x27
10089f314:     	bl	0x10256fa2c <_BUILTIN_LEN>
10089f318:     	cbz	x0, 0x10089fee0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2e98>
10089f31c:     	mov	x20, x0
10089f320:     	mov	w1, #0x5                ; =5
10089f324:     	bl	0x10243a238 <_RICH_COMPARE_GE_CBOOL_LONG_DIGIT>
10089f328:     	mov	x21, x0
10089f32c:     	ldr	x8, [x20]
10089f330:     	subs	x8, x8, #0x1
10089f334:     	str	x8, [x20]
10089f338:     	b.ne	0x10089f34c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2304>
10089f33c:     	ldr	x8, [x20, #0x8]
10089f340:     	ldr	x8, [x8, #0x30]
10089f344:     	mov	x0, x20
10089f348:     	blr	x8
10089f34c:     	tbnz	w21, #0x0, 0x10089ff00 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2eb8>
10089f350:     	mov	x0, x27
10089f354:     	ldr	x1, [sp, #0x130]
10089f358:     	bl	0x102411a30 <_LIST_APPEND0>
10089f35c:     	ldr	x8, [sp, #0xe0]
10089f360:     	cbz	x8, 0x10089f47c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2434>
10089f364:     	ldr	x8, [x24, #0x9a8]
10089f368:     	mov	w9, #0x36               ; =54
10089f36c:     	ldr	x10, [sp, #0xc0]
10089f370:     	str	w9, [x10, #0x28]
10089f374:     	ldr	x9, [sp, #0x130]
10089f378:     	stp	x9, x8, [x29, #-0xc0]
10089f37c:     	sub	x2, x29, #0xc0
10089f380:     	mov	x0, x28
10089f384:     	ldr	x1, [sp, #0xe0]
10089f388:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10089f38c:     	str	x0, [sp, #0xa8]
10089f390:     	cbz	x0, 0x10089f4d0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2488>
10089f394:     	ldr	x8, [sp, #0x120]
10089f398:     	cbz	x8, 0x10089f3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2378>
10089f39c:     	ldr	x9, [sp, #0x120]
10089f3a0:     	ldr	x8, [x9]
10089f3a4:     	subs	x8, x8, #0x1
10089f3a8:     	str	x8, [x9]
10089f3ac:     	b.ne	0x10089f3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2378>
10089f3b0:     	ldr	x0, [sp, #0x120]
10089f3b4:     	ldr	x8, [x0, #0x8]
10089f3b8:     	ldr	x8, [x8, #0x30]
10089f3bc:     	blr	x8
10089f3c0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10089f3c4:     	add	x8, x8, #0xf78
10089f3c8:     	ldr	x2, [x8, #0x160]
10089f3cc:     	mov	x0, x28
10089f3d0:     	ldr	x1, [sp, #0xa8]
10089f3d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089f3d8:     	cbz	x0, 0x10089f6f8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x26b0>
10089f3dc:     	mov	x21, x0
10089f3e0:     	mov	w8, #0x37               ; =55
10089f3e4:     	ldr	x9, [sp, #0xc0]
10089f3e8:     	str	w8, [x9, #0x28]
10089f3ec:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f3f0:     	ldr	x2, [x8, #0x9c8]
10089f3f4:     	mov	x0, x28
10089f3f8:     	mov	x1, x21
10089f3fc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10089f400:     	mov	x20, x0
10089f404:     	ldr	x8, [x21]
10089f408:     	subs	x8, x8, #0x1
10089f40c:     	str	x8, [x21]
10089f410:     	b.ne	0x10089f424 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x23dc>
10089f414:     	ldr	x8, [x21, #0x8]
10089f418:     	ldr	x8, [x8, #0x30]
10089f41c:     	mov	x0, x21
10089f420:     	blr	x8
10089f424:     	cbz	x20, 0x10089f6f8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x26b0>
10089f428:     	mov	x0, x20
10089f42c:     	bl	0x1008a0038 <_CHECK_IF_TRUE>
10089f430:     	cmp	w0, #0x1
10089f434:     	b.eq	0x10089f530 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x24e8>
10089f438:     	cmn	w0, #0x1
10089f43c:     	b.ne	0x10089f4f8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x24b0>
10089f440:     	ldr	q0, [x28, #0x60]
10089f444:     	stur	q0, [x29, #-0xe0]
10089f448:     	ldr	x8, [x28, #0x70]
10089f44c:     	stur	x8, [x29, #-0xd0]
10089f450:     	stp	xzr, xzr, [x28, #0x68]
10089f454:     	stur	xzr, [x28, #0x60]
10089f458:     	ldr	x8, [x20]
10089f45c:     	subs	x8, x8, #0x1
10089f460:     	str	x8, [x20]
10089f464:     	b.ne	0x10089f710 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x26c8>
10089f468:     	ldr	x8, [x20, #0x8]
10089f46c:     	ldr	x8, [x8, #0x30]
10089f470:     	mov	x0, x20
10089f474:     	blr	x8
10089f478:     	b	0x10089f710 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x26c8>
10089f47c:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f480:     	ldr	x2, [x8, #0x978]
10089f484:     	sub	x1, x29, #0xe0
10089f488:     	mov	x0, x28
10089f48c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10089f490:     	ldur	x8, [x29, #-0xe0]
10089f494:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089f498:     	ldr	x9, [x9, #0x388]
10089f49c:     	cmp	x8, x9
10089f4a0:     	b.eq	0x10089f4c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2478>
10089f4a4:     	cbz	x8, 0x10089f4c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2478>
10089f4a8:     	sub	x1, x29, #0xe0
10089f4ac:     	sub	x8, x29, #0xe0
10089f4b0:     	orr	x2, x8, #0x8
10089f4b4:     	add	x3, x8, #0x10
10089f4b8:     	mov	x0, x28
10089f4bc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10089f4c0:     	ldur	x1, [x29, #-0xd8]
10089f4c4:     	ldr	x0, [x28, #0x140]
10089f4c8:     	bl	0x1008a0960 <_CHAIN_EXCEPTION>
10089f4cc:     	b	0x10089f4e8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x24a0>
10089f4d0:     	ldr	q0, [x28, #0x60]
10089f4d4:     	stur	q0, [x29, #-0xe0]
10089f4d8:     	ldr	x8, [x28, #0x70]
10089f4dc:     	stur	x8, [x29, #-0xd0]
10089f4e0:     	stp	xzr, xzr, [x28, #0x68]
10089f4e4:     	stur	xzr, [x28, #0x60]
10089f4e8:     	mov	w20, #0x36              ; =54
10089f4ec:     	ldr	x8, [sp, #0x120]
10089f4f0:     	str	x8, [sp, #0xa8]
10089f4f4:     	b	0x10089f714 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x26cc>
10089f4f8:     	ldr	x8, [x20]
10089f4fc:     	subs	x8, x8, #0x1
10089f500:     	str	x8, [x20]
10089f504:     	b.ne	0x10089f518 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x24d0>
10089f508:     	ldr	x8, [x20, #0x8]
10089f50c:     	ldr	x8, [x8, #0x30]
10089f510:     	mov	x0, x20
10089f514:     	blr	x8
10089f518:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10089f51c:     	add	x8, x8, #0xf78
10089f520:     	ldr	x20, [x8, #0x48]
10089f524:     	ldr	x8, [x20]
10089f528:     	add	x8, x8, #0x1
10089f52c:     	str	x8, [x20]
10089f530:     	mov	x0, x20
10089f534:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10089f538:     	str	x0, [sp, #0xa0]
10089f53c:     	ldr	x8, [x20]
10089f540:     	subs	x8, x8, #0x1
10089f544:     	str	x8, [x20]
10089f548:     	b.ne	0x10089f55c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2514>
10089f54c:     	ldr	x8, [x20, #0x8]
10089f550:     	ldr	x8, [x8, #0x30]
10089f554:     	mov	x0, x20
10089f558:     	blr	x8
10089f55c:     	ldr	x8, [sp, #0xa0]
10089f560:     	cbz	x8, 0x10089f6f8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x26b0>
10089f564:     	ldr	x8, [sp, #0x128]
10089f568:     	cbz	x8, 0x10089f590 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2548>
10089f56c:     	ldr	x9, [sp, #0x128]
10089f570:     	ldr	x8, [x9]
10089f574:     	subs	x8, x8, #0x1
10089f578:     	str	x8, [x9]
10089f57c:     	b.ne	0x10089f590 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2548>
10089f580:     	ldr	x0, [sp, #0x128]
10089f584:     	ldr	x8, [x0, #0x8]
10089f588:     	ldr	x8, [x8, #0x30]
10089f58c:     	blr	x8
10089f590:     	ldr	x8, [sp, #0x138]
10089f594:     	cbz	x8, 0x10089f84c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2804>
10089f598:     	ldr	x8, [sp, #0x138]
10089f59c:     	stur	x8, [x29, #-0xc0]
10089f5a0:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f5a4:     	ldr	x2, [x8, #0x9d0]
10089f5a8:     	mov	x0, x28
10089f5ac:     	ldr	x1, [sp, #0xa0]
10089f5b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089f5b4:     	cbz	x0, 0x10089f82c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x27e4>
10089f5b8:     	mov	x21, x0
10089f5bc:     	mov	w8, #0x38               ; =56
10089f5c0:     	ldr	x9, [sp, #0xc0]
10089f5c4:     	str	w8, [x9, #0x28]
10089f5c8:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f5cc:     	ldr	x2, [x8, #0x9d8]
10089f5d0:     	mov	x0, x28
10089f5d4:     	mov	x1, x21
10089f5d8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10089f5dc:     	mov	x20, x0
10089f5e0:     	ldr	x8, [x21]
10089f5e4:     	subs	x8, x8, #0x1
10089f5e8:     	str	x8, [x21]
10089f5ec:     	b.ne	0x10089f600 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x25b8>
10089f5f0:     	ldr	x8, [x21, #0x8]
10089f5f4:     	ldr	x8, [x8, #0x30]
10089f5f8:     	mov	x0, x21
10089f5fc:     	blr	x8
10089f600:     	cbz	x20, 0x10089f82c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x27e4>
10089f604:     	mov	x0, x28
10089f608:     	mov	x1, x20
10089f60c:     	bl	0x10256fa2c <_BUILTIN_LEN>
10089f610:     	mov	x21, x0
10089f614:     	ldr	x8, [x20]
10089f618:     	subs	x8, x8, #0x1
10089f61c:     	str	x8, [x20]
10089f620:     	b.ne	0x10089f634 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x25ec>
10089f624:     	ldr	x8, [x20, #0x8]
10089f628:     	ldr	x8, [x8, #0x30]
10089f62c:     	mov	x0, x20
10089f630:     	blr	x8
10089f634:     	cbz	x21, 0x10089f82c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x27e4>
10089f638:     	sub	x0, x29, #0xc0
10089f63c:     	mov	x1, x21
10089f640:     	bl	0x102579a8c <_INPLACE_OPERATION_ADD_OBJECT_LONG>
10089f644:     	mov	x20, x0
10089f648:     	ldr	x8, [x21]
10089f64c:     	subs	x8, x8, #0x1
10089f650:     	str	x8, [x21]
10089f654:     	b.ne	0x10089f668 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2620>
10089f658:     	ldr	x8, [x21, #0x8]
10089f65c:     	ldr	x8, [x8, #0x30]
10089f660:     	mov	x0, x21
10089f664:     	blr	x8
10089f668:     	tbz	w20, #0x0, 0x10089f82c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x27e4>
10089f66c:     	ldur	x8, [x29, #-0xc0]
10089f670:     	str	x8, [sp, #0x138]
10089f674:     	ldr	x8, [sp, #0x148]
10089f678:     	cbz	x8, 0x10089f8a4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x285c>
10089f67c:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f680:     	ldr	x2, [x8, #0xa28]
10089f684:     	mov	x0, x28
10089f688:     	ldr	x1, [sp, #0x148]
10089f68c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10089f690:     	cbz	x0, 0x10089f6d8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2690>
10089f694:     	mov	x20, x0
10089f698:     	ldr	x0, [sp, #0x138]
10089f69c:     	mov	x1, x20
10089f6a0:     	bl	0x102587508 <_RICH_COMPARE_GT_NBOOL_OBJECT_OBJECT>
10089f6a4:     	mov	x21, x0
10089f6a8:     	ldr	x8, [x20]
10089f6ac:     	subs	x8, x8, #0x1
10089f6b0:     	str	x8, [x20]
10089f6b4:     	b.ne	0x10089f6c8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2680>
10089f6b8:     	ldr	x8, [x20, #0x8]
10089f6bc:     	ldr	x8, [x8, #0x30]
10089f6c0:     	mov	x0, x20
10089f6c4:     	blr	x8
10089f6c8:     	cmp	w21, #0x1
10089f6cc:     	b.eq	0x10089f8fc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x28b4>
10089f6d0:     	cmn	w21, #0x1
10089f6d4:     	b.ne	0x10089f938 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x28f0>
10089f6d8:     	ldr	q0, [x28, #0x60]
10089f6dc:     	stur	q0, [x29, #-0xe0]
10089f6e0:     	ldr	x8, [x28, #0x70]
10089f6e4:     	stur	x8, [x29, #-0xd0]
10089f6e8:     	stp	xzr, xzr, [x28, #0x68]
10089f6ec:     	stur	xzr, [x28, #0x60]
10089f6f0:     	mov	w20, #0x39              ; =57
10089f6f4:     	b	0x10089f71c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x26d4>
10089f6f8:     	ldr	q0, [x28, #0x60]
10089f6fc:     	stur	q0, [x29, #-0xe0]
10089f700:     	ldr	x8, [x28, #0x70]
10089f704:     	stur	x8, [x29, #-0xd0]
10089f708:     	stp	xzr, xzr, [x28, #0x68]
10089f70c:     	stur	xzr, [x28, #0x60]
10089f710:     	mov	w20, #0x37              ; =55
10089f714:     	ldr	x8, [sp, #0x128]
10089f718:     	str	x8, [sp, #0xa0]
10089f71c:     	ldur	q0, [x29, #-0xe0]
10089f720:     	stur	q0, [x29, #-0xa0]
10089f724:     	ldur	x8, [x29, #-0xd0]
10089f728:     	stur	x8, [x29, #-0x90]
10089f72c:     	stp	xzr, xzr, [x29, #-0xd8]
10089f730:     	stur	xzr, [x29, #-0xe0]
10089f734:     	ldr	x8, [x28, #0x140]
10089f738:     	str	x8, [sp, #0x128]
10089f73c:     	cbz	x8, 0x10089f750 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2708>
10089f740:     	ldr	x9, [sp, #0x128]
10089f744:     	ldr	x8, [x9]
10089f748:     	add	x8, x8, #0x1
10089f74c:     	str	x8, [x9]
10089f750:     	ldur	x21, [x29, #-0x90]
10089f754:     	ldr	x0, [sp, #0xc0]
10089f758:     	mov	x1, x20
10089f75c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10089f760:     	mov	x20, x0
10089f764:     	cbz	x21, 0x10089f778 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2730>
10089f768:     	str	x21, [x20, #0x10]
10089f76c:     	ldr	x8, [x21]
10089f770:     	add	x8, x8, #0x1
10089f774:     	str	x8, [x21]
10089f778:     	ldur	x0, [x29, #-0x90]
10089f77c:     	cbz	x0, 0x10089f79c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2754>
10089f780:     	ldr	x8, [x0]
10089f784:     	subs	x8, x8, #0x1
10089f788:     	str	x8, [x0]
10089f78c:     	b.ne	0x10089f79c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2754>
10089f790:     	ldr	x8, [x0, #0x8]
10089f794:     	ldr	x8, [x8, #0x30]
10089f798:     	blr	x8
10089f79c:     	stur	x20, [x29, #-0x90]
10089f7a0:     	sub	x1, x29, #0xa0
10089f7a4:     	mov	x0, x28
10089f7a8:     	bl	0x1008a021c <_PUBLISH_CURRENT_EXCEPTION>
10089f7ac:     	ldr	x8, [x28, #0x140]
10089f7b0:     	ldr	x1, [x8, #0x8]
10089f7b4:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f7b8:     	ldr	x2, [x8, #0x998]
10089f7bc:     	mov	x0, x28
10089f7c0:     	bl	0x1008a035c <_EXCEPTION_MATCH_BOOL>
10089f7c4:     	cbz	w0, 0x10089ff40 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2ef8>
10089f7c8:     	cmn	w0, #0x1
10089f7cc:     	b.eq	0x10089ff20 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2ed8>
10089f7d0:     	ldr	x8, [sp, #0xd8]
10089f7d4:     	cbz	x8, 0x10089ff7c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2f34>
10089f7d8:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f7dc:     	ldr	x1, [x8, #0xa48]
10089f7e0:     	ldr	x0, [sp, #0xd8]
10089f7e4:     	bl	0x102411a30 <_LIST_APPEND0>
10089f7e8:     	ldr	x0, [x28, #0x140]
10089f7ec:     	ldr	x9, [sp, #0x128]
10089f7f0:     	str	x9, [x28, #0x140]
10089f7f4:     	cbz	x0, 0x10089f814 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x27cc>
10089f7f8:     	ldr	x8, [x0]
10089f7fc:     	subs	x8, x8, #0x1
10089f800:     	str	x8, [x0]
10089f804:     	b.ne	0x10089f814 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x27cc>
10089f808:     	ldr	x8, [x0, #0x8]
10089f80c:     	ldr	x8, [x8, #0x30]
10089f810:     	blr	x8
10089f814:     	ldp	x8, x9, [sp, #0xa0]
10089f818:     	stp	x9, x8, [sp, #0x120]
10089f81c:     	mov	x0, x28
10089f820:     	bl	0x1008a0a30 <_CONSIDER_THREADING>
10089f824:     	cbnz	w0, 0x10089ef98 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1f50>
10089f828:     	b	0x10089f95c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2914>
10089f82c:     	ldr	q0, [x28, #0x60]
10089f830:     	stur	q0, [x29, #-0xe0]
10089f834:     	ldr	x8, [x28, #0x70]
10089f838:     	stur	x8, [x29, #-0xd0]
10089f83c:     	stp	xzr, xzr, [x28, #0x68]
10089f840:     	stur	xzr, [x28, #0x60]
10089f844:     	mov	w20, #0x38              ; =56
10089f848:     	b	0x10089f71c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x26d4>
10089f84c:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f850:     	ldr	x2, [x8, #0xa18]
10089f854:     	sub	x1, x29, #0xe0
10089f858:     	mov	x0, x28
10089f85c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10089f860:     	ldur	x8, [x29, #-0xe0]
10089f864:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089f868:     	ldr	x9, [x9, #0x388]
10089f86c:     	cmp	x8, x9
10089f870:     	b.eq	0x10089f890 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2848>
10089f874:     	cbz	x8, 0x10089f890 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2848>
10089f878:     	sub	x1, x29, #0xe0
10089f87c:     	sub	x8, x29, #0xe0
10089f880:     	orr	x2, x8, #0x8
10089f884:     	add	x3, x8, #0x10
10089f888:     	mov	x0, x28
10089f88c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10089f890:     	ldur	x1, [x29, #-0xd8]
10089f894:     	ldr	x0, [x28, #0x140]
10089f898:     	bl	0x1008a0960 <_CHAIN_EXCEPTION>
10089f89c:     	mov	w20, #0x38              ; =56
10089f8a0:     	b	0x10089f71c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x26d4>
10089f8a4:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f8a8:     	ldr	x2, [x8, #0xa20]
10089f8ac:     	sub	x1, x29, #0xe0
10089f8b0:     	mov	x0, x28
10089f8b4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10089f8b8:     	ldur	x8, [x29, #-0xe0]
10089f8bc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089f8c0:     	ldr	x9, [x9, #0x388]
10089f8c4:     	cmp	x8, x9
10089f8c8:     	b.eq	0x10089f8e8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x28a0>
10089f8cc:     	cbz	x8, 0x10089f8e8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x28a0>
10089f8d0:     	sub	x1, x29, #0xe0
10089f8d4:     	sub	x8, x29, #0xe0
10089f8d8:     	orr	x2, x8, #0x8
10089f8dc:     	add	x3, x8, #0x10
10089f8e0:     	mov	x0, x28
10089f8e4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10089f8e8:     	ldur	x1, [x29, #-0xd8]
10089f8ec:     	ldr	x0, [x28, #0x140]
10089f8f0:     	bl	0x1008a0960 <_CHAIN_EXCEPTION>
10089f8f4:     	mov	w20, #0x39              ; =57
10089f8f8:     	b	0x10089f71c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x26d4>
10089f8fc:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f900:     	ldr	x2, [x8, #0xa30]
10089f904:     	mov	w20, #0x3a              ; =58
10089f908:     	ldr	x8, [sp, #0xc0]
10089f90c:     	str	w20, [x8, #0x28]
10089f910:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089f914:     	ldr	x8, [x8, #0x1e8]
10089f918:     	ldr	x1, [x8]
10089f91c:     	mov	x0, x28
10089f920:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10089f924:     	stur	x0, [x29, #-0xe0]
10089f928:     	sub	x1, x29, #0xe0
10089f92c:     	mov	x0, x28
10089f930:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10089f934:     	b	0x10089f71c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x26d4>
10089f938:     	ldr	x0, [sp, #0x140]
10089f93c:     	ldr	x20, [sp, #0xa0]
10089f940:     	mov	x1, x20
10089f944:     	bl	0x102411a30 <_LIST_APPEND0>
10089f948:     	ldr	x8, [sp, #0xa8]
10089f94c:     	stp	x8, x20, [sp, #0x120]
10089f950:     	mov	x0, x28
10089f954:     	bl	0x1008a0a30 <_CONSIDER_THREADING>
10089f958:     	cbnz	w0, 0x10089ef98 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1f50>
10089f95c:     	ldr	q0, [x28, #0x60]
10089f960:     	stur	q0, [x29, #-0xe0]
10089f964:     	ldr	x8, [x28, #0x70]
10089f968:     	stur	x8, [x29, #-0xd0]
10089f96c:     	stp	xzr, xzr, [x28, #0x68]
10089f970:     	stur	xzr, [x28, #0x60]
10089f974:     	mov	w21, #0x2c              ; =44
10089f978:     	b	0x10089fae4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2a9c>
10089f97c:     	mov	w1, #0x22               ; =34
10089f980:     	ldur	x8, [x29, #-0xd0]
10089f984:     	cbnz	x8, 0x10089e3c8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1380>
10089f988:     	b	0x10089e3dc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1394>
10089f98c:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089f990:     	ldr	x2, [x8, #0x9c0]
10089f994:     	sub	x1, x29, #0xe0
10089f998:     	mov	x0, x22
10089f99c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10089f9a0:     	mov	x17, #0x0               ; =0
10089f9a4:     	mov	x0, #0x0                ; =0
10089f9a8:     	mov	x2, #0x0                ; =0
10089f9ac:     	mov	x16, #0x0               ; =0
10089f9b0:     	mov	x14, #0x0               ; =0
10089f9b4:     	mov	x15, #0x0               ; =0
10089f9b8:     	mov	x13, #0x0               ; =0
10089f9bc:     	b	0x10089e704 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x16bc>
10089f9c0:     	mov	x17, #0x0               ; =0
10089f9c4:     	mov	x0, #0x0                ; =0
10089f9c8:     	b	0x10089e928 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x18e0>
10089f9cc:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10089f9d0:     	ldr	q0, [x28, #0x60]
10089f9d4:     	stur	q0, [x29, #-0xe0]
10089f9d8:     	ldr	x8, [x28, #0x70]
10089f9dc:     	stur	x8, [x29, #-0xd0]
10089f9e0:     	stp	xzr, xzr, [x28, #0x68]
10089f9e4:     	stur	xzr, [x28, #0x60]
10089f9e8:     	ldr	x8, [x22]
10089f9ec:     	subs	x8, x8, #0x1
10089f9f0:     	str	x8, [x22]
10089f9f4:     	b.ne	0x10089fae0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2a98>
10089f9f8:     	ldr	x8, [x22, #0x8]
10089f9fc:     	ldr	x8, [x8, #0x30]
10089fa00:     	mov	x0, x22
10089fa04:     	b	0x10089fadc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2a94>
10089fa08:     	ldr	q0, [x28, #0x60]
10089fa0c:     	stur	q0, [x29, #-0xe0]
10089fa10:     	ldr	x8, [x28, #0x70]
10089fa14:     	stur	x8, [x29, #-0xd0]
10089fa18:     	stp	xzr, xzr, [x28, #0x68]
10089fa1c:     	stur	xzr, [x28, #0x60]
10089fa20:     	b	0x10089fae0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2a98>
10089fa24:     	ldr	q0, [x28, #0x60]
10089fa28:     	stur	q0, [x29, #-0xe0]
10089fa2c:     	ldr	x8, [x28, #0x70]
10089fa30:     	stur	x8, [x29, #-0xd0]
10089fa34:     	stp	xzr, xzr, [x28, #0x68]
10089fa38:     	stur	xzr, [x28, #0x60]
10089fa3c:     	mov	w21, #0x30              ; =48
10089fa40:     	b	0x10089fae4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2a9c>
10089fa44:     	ldr	q0, [x28, #0x60]
10089fa48:     	stur	q0, [x29, #-0xe0]
10089fa4c:     	ldr	x8, [x28, #0x70]
10089fa50:     	stur	x8, [x29, #-0xd0]
10089fa54:     	stp	xzr, xzr, [x28, #0x68]
10089fa58:     	stur	xzr, [x28, #0x60]
10089fa5c:     	mov	w21, #0x2d              ; =45
10089fa60:     	ldp	x8, x9, [sp, #0x120]
10089fa64:     	stp	x9, x8, [sp, #0xa0]
10089fa68:     	ldr	x8, [sp, #0xe8]
10089fa6c:     	str	x8, [sp, #0xb8]
10089fa70:     	b	0x10089faec <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2aa4>
10089fa74:     	mov	w1, #0x1c               ; =28
10089fa78:     	ldr	x23, [sp, #0x100]
10089fa7c:     	ldur	x8, [x29, #-0xd0]
10089fa80:     	cbnz	x8, 0x10089ee10 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1dc8>
10089fa84:     	b	0x10089ee24 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x1ddc>
10089fa88:     	ldr	q0, [x28, #0x60]
10089fa8c:     	stur	q0, [x29, #-0xe0]
10089fa90:     	ldr	x8, [x28, #0x70]
10089fa94:     	stur	x8, [x29, #-0xd0]
10089fa98:     	stp	xzr, xzr, [x28, #0x68]
10089fa9c:     	stur	xzr, [x28, #0x60]
10089faa0:     	ldr	x8, [x22]
10089faa4:     	subs	x8, x8, #0x1
10089faa8:     	str	x8, [x22]
10089faac:     	b.ne	0x10089fac0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2a78>
10089fab0:     	ldr	x8, [x22, #0x8]
10089fab4:     	ldr	x8, [x8, #0x30]
10089fab8:     	mov	x0, x22
10089fabc:     	blr	x8
10089fac0:     	ldr	x8, [x26]
10089fac4:     	subs	x8, x8, #0x1
10089fac8:     	str	x8, [x26]
10089facc:     	b.ne	0x10089fae0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2a98>
10089fad0:     	ldr	x8, [x26, #0x8]
10089fad4:     	ldr	x8, [x8, #0x30]
10089fad8:     	mov	x0, x26
10089fadc:     	blr	x8
10089fae0:     	mov	w21, #0x2e              ; =46
10089fae4:     	ldp	x8, x9, [sp, #0x120]
10089fae8:     	stp	x9, x8, [sp, #0xa0]
10089faec:     	ldur	q0, [x29, #-0xe0]
10089faf0:     	stur	q0, [x29, #-0x100]
10089faf4:     	ldur	x8, [x29, #-0xd0]
10089faf8:     	stur	x8, [x29, #-0xf0]
10089fafc:     	stp	xzr, xzr, [x29, #-0xd8]
10089fb00:     	stur	xzr, [x29, #-0xe0]
10089fb04:     	ldr	x8, [sp, #0xb8]
10089fb08:     	str	x8, [sp, #0xe8]
10089fb0c:     	ldp	x8, x9, [sp, #0xa0]
10089fb10:     	stp	x9, x8, [sp, #0x120]
10089fb14:     	ldr	x9, [sp, #0x130]
10089fb18:     	ldr	x8, [x9]
10089fb1c:     	subs	x8, x8, #0x1
10089fb20:     	str	x8, [x9]
10089fb24:     	b.ne	0x10089fb38 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2af0>
10089fb28:     	ldr	x0, [sp, #0x130]
10089fb2c:     	ldr	x8, [x0, #0x8]
10089fb30:     	ldr	x8, [x8, #0x30]
10089fb34:     	blr	x8
10089fb38:     	ldr	x9, [sp, #0xb0]
10089fb3c:     	ldr	x8, [x9]
10089fb40:     	subs	x8, x8, #0x1
10089fb44:     	str	x8, [x9]
10089fb48:     	b.ne	0x10089fb5c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2b14>
10089fb4c:     	ldr	x0, [sp, #0xb0]
10089fb50:     	ldr	x8, [x0, #0x8]
10089fb54:     	ldr	x8, [x8, #0x30]
10089fb58:     	blr	x8
10089fb5c:     	ldur	q0, [x29, #-0x100]
10089fb60:     	stur	q0, [x29, #-0xe0]
10089fb64:     	ldur	x8, [x29, #-0xf0]
10089fb68:     	stur	x8, [x29, #-0xd0]
10089fb6c:     	ldp	x9, x10, [sp, #0xd8]
10089fb70:     	ldp	x20, x11, [sp, #0xc8]
10089fb74:     	mov	x22, x28
10089fb78:     	ldp	x24, x13, [sp, #0xf0]
10089fb7c:     	ldr	x26, [sp, #0xc0]
10089fb80:     	mov	x3, x27
10089fb84:     	ldp	x14, x15, [sp, #0x138]
10089fb88:     	ldp	x17, x16, [sp, #0x128]
10089fb8c:     	ldr	x0, [sp, #0x120]
10089fb90:     	ldr	x2, [sp, #0xe8]
10089fb94:     	mov	x1, x21
10089fb98:     	b	0x10089d3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x378>
10089fb9c:     	ldr	q0, [x28, #0x60]
10089fba0:     	stur	q0, [x29, #-0xe0]
10089fba4:     	ldr	x8, [x28, #0x70]
10089fba8:     	stur	x8, [x29, #-0xd0]
10089fbac:     	stp	xzr, xzr, [x28, #0x68]
10089fbb0:     	stur	xzr, [x28, #0x60]
10089fbb4:     	ldr	x8, [x21]
10089fbb8:     	subs	x8, x8, #0x1
10089fbbc:     	str	x8, [x21]
10089fbc0:     	b.eq	0x10089feb0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2e68>
10089fbc4:     	mov	w21, #0x30              ; =48
10089fbc8:     	b	0x10089fae4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2a9c>
10089fbcc:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10089fbd0:     	add	x0, x0, #0x9c7
10089fbd4:     	ldr	x1, [sp, #0xb0]
10089fbd8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10089fbdc:     	ldr	x8, [sp, #0xb8]
10089fbe0:     	str	x8, [sp, #0xe8]
10089fbe4:     	ldr	x20, [sp, #0x130]
10089fbe8:     	mov	x0, x28
10089fbec:     	bl	0x1008a0848 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10089fbf0:     	tbz	w0, #0x0, 0x10089fc20 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2bd8>
10089fbf4:     	cbz	x20, 0x10089fc68 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2c20>
10089fbf8:     	str	x20, [sp, #0x130]
10089fbfc:     	ldr	x8, [x20]
10089fc00:     	subs	x8, x8, #0x1
10089fc04:     	str	x8, [x20]
10089fc08:     	b.ne	0x10089fc6c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2c24>
10089fc0c:     	ldr	x0, [sp, #0x130]
10089fc10:     	ldr	x8, [x0, #0x8]
10089fc14:     	ldr	x8, [x8, #0x30]
10089fc18:     	blr	x8
10089fc1c:     	b	0x10089fc6c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2c24>
10089fc20:     	ldr	q0, [x28, #0x60]
10089fc24:     	stur	q0, [x29, #-0xe0]
10089fc28:     	ldr	x8, [x28, #0x70]
10089fc2c:     	stp	xzr, xzr, [x28, #0x68]
10089fc30:     	stur	xzr, [x28, #0x60]
10089fc34:     	stur	x8, [x29, #-0xf0]
10089fc38:     	ldur	q0, [x29, #-0xe0]
10089fc3c:     	stur	q0, [x29, #-0x100]
10089fc40:     	stp	xzr, xzr, [x29, #-0xd8]
10089fc44:     	stur	xzr, [x29, #-0xe0]
10089fc48:     	mov	w21, #0x2c              ; =44
10089fc4c:     	cbz	x20, 0x10089fdec <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2da4>
10089fc50:     	str	x20, [sp, #0x130]
10089fc54:     	ldr	x8, [x20]
10089fc58:     	subs	x8, x8, #0x1
10089fc5c:     	str	x8, [x20]
10089fc60:     	b.ne	0x10089fb38 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2af0>
10089fc64:     	b	0x10089fb28 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2ae0>
10089fc68:     	str	xzr, [sp, #0x130]
10089fc6c:     	ldr	x9, [sp, #0xb0]
10089fc70:     	ldr	x8, [x9]
10089fc74:     	subs	x8, x8, #0x1
10089fc78:     	str	x8, [x9]
10089fc7c:     	b.ne	0x10089fc90 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2c48>
10089fc80:     	ldr	x0, [sp, #0xb0]
10089fc84:     	ldr	x8, [x0, #0x8]
10089fc88:     	ldr	x8, [x8, #0x30]
10089fc8c:     	blr	x8
10089fc90:     	mov	x0, x28
10089fc94:     	mov	w1, #0x3                ; =3
10089fc98:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10089fc9c:     	mov	x24, x0
10089fca0:     	ldr	x22, [sp, #0xf0]
10089fca4:     	ldr	x8, [x22]
10089fca8:     	add	x8, x8, #0x1
10089fcac:     	str	x8, [x22]
10089fcb0:     	str	x22, [x0, #0x18]
10089fcb4:     	mov	x0, x28
10089fcb8:     	mov	w1, #0x3                ; =3
10089fcbc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10089fcc0:     	mov	x21, x0
10089fcc4:     	ldr	x9, [sp, #0xc8]
10089fcc8:     	ldr	x8, [x9]
10089fccc:     	add	x8, x8, #0x1
10089fcd0:     	str	x8, [x9]
10089fcd4:     	str	x9, [x0, #0x18]
10089fcd8:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089fcdc:     	add	x8, x8, #0xa50
10089fce0:     	ldr	x8, [x8]
10089fce4:     	str	x8, [sp, #0xb8]
10089fce8:     	mov	w0, #0x1                ; =1
10089fcec:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10089fcf0:     	mov	x26, x0
10089fcf4:     	ldr	x1, [sp, #0xb8]
10089fcf8:     	mov	x2, x22
10089fcfc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10089fd00:     	mov	x22, x21
10089fd04:     	str	x26, [x21, #0x20]
10089fd08:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089fd0c:     	add	x8, x8, #0xa50
10089fd10:     	ldp	x21, x1, [x8, #0x8]
10089fd14:     	mov	x0, x28
10089fd18:     	ldr	x2, [sp, #0x140]
10089fd1c:     	bl	0x10241624c <_UNICODE_JOIN>
10089fd20:     	cbz	x0, 0x10089fdb0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2d68>
10089fd24:     	mov	x20, x0
10089fd28:     	mov	w0, #0x1                ; =1
10089fd2c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10089fd30:     	mov	x26, x0
10089fd34:     	mov	x1, x21
10089fd38:     	mov	x2, x20
10089fd3c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10089fd40:     	ldr	x8, [x20]
10089fd44:     	subs	x8, x8, #0x1
10089fd48:     	str	x8, [x20]
10089fd4c:     	b.ne	0x10089fd60 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2d18>
10089fd50:     	ldr	x8, [x20, #0x8]
10089fd54:     	ldr	x8, [x8, #0x30]
10089fd58:     	mov	x0, x20
10089fd5c:     	blr	x8
10089fd60:     	str	x26, [x22, #0x28]
10089fd64:     	stur	x22, [x29, #-0xc0]
10089fd68:     	sub	x1, x29, #0xc0
10089fd6c:     	mov	x0, x28
10089fd70:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
10089fd74:     	cbz	x0, 0x10089fdf4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2dac>
10089fd78:     	str	x0, [x24, #0x20]
10089fd7c:     	ldr	x8, [sp, #0xd8]
10089fd80:     	cbz	x8, 0x10089fe10 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2dc8>
10089fd84:     	ldr	x9, [sp, #0xd8]
10089fd88:     	ldr	x8, [x9]
10089fd8c:     	add	x8, x8, #0x1
10089fd90:     	str	x8, [x9]
10089fd94:     	str	x9, [x24, #0x28]
10089fd98:     	ldr	x21, [sp, #0x100]
10089fd9c:     	ldr	x26, [sp, #0x158]
10089fda0:     	ldr	x20, [sp, #0xc8]
10089fda4:     	mov	x22, x28
10089fda8:     	ldr	x28, [sp, #0xf0]
10089fdac:     	b	0x10089dcb4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0xc6c>
10089fdb0:     	ldr	q0, [x28, #0x60]
10089fdb4:     	stur	q0, [x29, #-0xe0]
10089fdb8:     	ldr	x8, [x28, #0x70]
10089fdbc:     	stur	x8, [x29, #-0xd0]
10089fdc0:     	stp	xzr, xzr, [x28, #0x68]
10089fdc4:     	stur	xzr, [x28, #0x60]
10089fdc8:     	ldr	x8, [x22]
10089fdcc:     	subs	x8, x8, #0x1
10089fdd0:     	str	x8, [x22]
10089fdd4:     	b.ne	0x10089fe60 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2e18>
10089fdd8:     	mov	x0, x22
10089fddc:     	ldr	x8, [x22, #0x8]
10089fde0:     	ldr	x8, [x8, #0x30]
10089fde4:     	blr	x8
10089fde8:     	b	0x10089fe60 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2e18>
10089fdec:     	str	xzr, [sp, #0x130]
10089fdf0:     	b	0x10089fb38 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2af0>
10089fdf4:     	ldr	q0, [x28, #0x60]
10089fdf8:     	stur	q0, [x29, #-0xe0]
10089fdfc:     	ldr	x8, [x28, #0x70]
10089fe00:     	stur	x8, [x29, #-0xd0]
10089fe04:     	stp	xzr, xzr, [x28, #0x68]
10089fe08:     	stur	xzr, [x28, #0x60]
10089fe0c:     	b	0x10089fe60 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2e18>
10089fe10:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089fe14:     	ldr	x2, [x8, #0xa40]
10089fe18:     	sub	x1, x29, #0xe0
10089fe1c:     	mov	x0, x28
10089fe20:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10089fe24:     	ldur	x8, [x29, #-0xe0]
10089fe28:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089fe2c:     	ldr	x9, [x9, #0x388]
10089fe30:     	cmp	x8, x9
10089fe34:     	b.eq	0x10089fe54 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2e0c>
10089fe38:     	cbz	x8, 0x10089fe54 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2e0c>
10089fe3c:     	sub	x1, x29, #0xe0
10089fe40:     	sub	x8, x29, #0xe0
10089fe44:     	orr	x2, x8, #0x8
10089fe48:     	add	x3, x8, #0x10
10089fe4c:     	mov	x0, x28
10089fe50:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10089fe54:     	ldur	x1, [x29, #-0xd8]
10089fe58:     	ldr	x0, [x28, #0x140]
10089fe5c:     	bl	0x1008a0960 <_CHAIN_EXCEPTION>
10089fe60:     	ldr	x8, [x24]
10089fe64:     	subs	x8, x8, #0x1
10089fe68:     	str	x8, [x24]
10089fe6c:     	b.ne	0x10089fe80 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2e38>
10089fe70:     	ldr	x8, [x24, #0x8]
10089fe74:     	ldr	x8, [x8, #0x30]
10089fe78:     	mov	x0, x24
10089fe7c:     	blr	x8
10089fe80:     	mov	w1, #0x3e               ; =62
10089fe84:     	ldp	x9, x10, [sp, #0xd8]
10089fe88:     	ldp	x20, x11, [sp, #0xc8]
10089fe8c:     	mov	x22, x28
10089fe90:     	ldp	x24, x13, [sp, #0xf0]
10089fe94:     	ldr	x26, [sp, #0xc0]
10089fe98:     	mov	x3, x27
10089fe9c:     	ldp	x14, x15, [sp, #0x138]
10089fea0:     	ldp	x17, x16, [sp, #0x128]
10089fea4:     	ldr	x0, [sp, #0x120]
10089fea8:     	ldr	x2, [sp, #0xe8]
10089feac:     	b	0x10089d3c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x378>
10089feb0:     	ldr	x8, [x21, #0x8]
10089feb4:     	ldr	x8, [x8, #0x30]
10089feb8:     	mov	x0, x21
10089febc:     	blr	x8
10089fec0:     	mov	w21, #0x30              ; =48
10089fec4:     	b	0x10089fae4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2a9c>
10089fec8:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089fecc:     	ldr	x2, [x8, #0x9c0]
10089fed0:     	sub	x1, x29, #0xe0
10089fed4:     	mov	x0, x28
10089fed8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10089fedc:     	b	0x10089fa5c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2a14>
10089fee0:     	ldr	q0, [x28, #0x60]
10089fee4:     	stur	q0, [x29, #-0xe0]
10089fee8:     	ldr	x8, [x28, #0x70]
10089feec:     	stur	x8, [x29, #-0xd0]
10089fef0:     	stp	xzr, xzr, [x28, #0x68]
10089fef4:     	stur	xzr, [x28, #0x60]
10089fef8:     	mov	w21, #0x32              ; =50
10089fefc:     	b	0x10089fae4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2a9c>
10089ff00:     	ldr	x8, [sp, #0xb8]
10089ff04:     	str	x8, [sp, #0xe8]
10089ff08:     	ldr	x9, [sp, #0x130]
10089ff0c:     	ldr	x8, [x9]
10089ff10:     	subs	x8, x8, #0x1
10089ff14:     	str	x8, [x9]
10089ff18:     	b.ne	0x10089fc6c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2c24>
10089ff1c:     	b	0x10089fc0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2bc4>
10089ff20:     	ldr	q0, [x28, #0x60]
10089ff24:     	stur	q0, [x29, #-0xe0]
10089ff28:     	ldr	x8, [x28, #0x70]
10089ff2c:     	stur	x8, [x29, #-0xd0]
10089ff30:     	stp	xzr, xzr, [x28, #0x68]
10089ff34:     	stur	xzr, [x28, #0x60]
10089ff38:     	mov	w21, #0x3c              ; =60
10089ff3c:     	b	0x10089ffd0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2f88>
10089ff40:     	sub	x1, x29, #0xe0
10089ff44:     	mov	x0, x28
10089ff48:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10089ff4c:     	tbz	w0, #0x0, 0x1008a0028 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2fe0>
10089ff50:     	mov	w21, #0x0               ; =0
10089ff54:     	ldur	x8, [x29, #-0xd0]
10089ff58:     	cbz	x8, 0x10089ffd0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2f88>
10089ff5c:     	ldr	x9, [x8, #0x18]
10089ff60:     	ldr	x10, [sp, #0xc0]
10089ff64:     	cmp	x9, x10
10089ff68:     	b.ne	0x10089ffd0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2f88>
10089ff6c:     	ldr	w8, [x8, #0x24]
10089ff70:     	ldr	x9, [sp, #0xc0]
10089ff74:     	str	w8, [x9, #0x28]
10089ff78:     	b	0x10089ffd0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2f88>
10089ff7c:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
10089ff80:     	ldr	x2, [x8, #0xa40]
10089ff84:     	sub	x1, x29, #0xe0
10089ff88:     	mov	x0, x28
10089ff8c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10089ff90:     	ldur	x8, [x29, #-0xe0]
10089ff94:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10089ff98:     	ldr	x9, [x9, #0x388]
10089ff9c:     	cmp	x8, x9
10089ffa0:     	b.eq	0x10089ffc0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2f78>
10089ffa4:     	cbz	x8, 0x10089ffc0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2f78>
10089ffa8:     	sub	x1, x29, #0xe0
10089ffac:     	sub	x8, x29, #0xe0
10089ffb0:     	orr	x2, x8, #0x8
10089ffb4:     	add	x3, x8, #0x10
10089ffb8:     	mov	x0, x28
10089ffbc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10089ffc0:     	ldur	x1, [x29, #-0xd8]
10089ffc4:     	ldr	x0, [x28, #0x140]
10089ffc8:     	bl	0x1008a0960 <_CHAIN_EXCEPTION>
10089ffcc:     	mov	w21, #0x3d              ; =61
10089ffd0:     	ldur	q0, [x29, #-0xe0]
10089ffd4:     	stur	q0, [x29, #-0xc0]
10089ffd8:     	ldur	x8, [x29, #-0xd0]
10089ffdc:     	stur	x8, [x29, #-0xb0]
10089ffe0:     	stp	xzr, xzr, [x29, #-0xd8]
10089ffe4:     	stur	xzr, [x29, #-0xe0]
10089ffe8:     	ldr	x0, [x28, #0x140]
10089ffec:     	ldr	x9, [sp, #0x128]
10089fff0:     	str	x9, [x28, #0x140]
10089fff4:     	cbz	x0, 0x1008a0014 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2fcc>
10089fff8:     	ldr	x8, [x0]
10089fffc:     	subs	x8, x8, #0x1
1008a0000:     	str	x8, [x0]
1008a0004:     	b.ne	0x1008a0014 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2fcc>
1008a0008:     	ldr	x8, [x0, #0x8]
1008a000c:     	ldr	x8, [x8, #0x30]
1008a0010:     	blr	x8
1008a0014:     	ldur	q0, [x29, #-0xc0]
1008a0018:     	stur	q0, [x29, #-0xe0]
1008a001c:     	ldur	x8, [x29, #-0xb0]
1008a0020:     	stur	x8, [x29, #-0xd0]
1008a0024:     	b	0x10089faec <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2aa4>
1008a0028:     	mov	w21, #0x35              ; =53
1008a002c:     	ldur	x8, [x29, #-0xd0]
1008a0030:     	cbnz	x8, 0x10089ff5c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2f14>
1008a0034:     	b	0x10089ffd0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents+0x2f88>

00000001008a0acc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch>:
1008a0acc:     	sub	sp, sp, #0xd0
1008a0ad0:     	stp	x28, x27, [sp, #0x70]
1008a0ad4:     	stp	x26, x25, [sp, #0x80]
1008a0ad8:     	stp	x24, x23, [sp, #0x90]
1008a0adc:     	stp	x22, x21, [sp, #0xa0]
1008a0ae0:     	stp	x20, x19, [sp, #0xb0]
1008a0ae4:     	stp	x29, x30, [sp, #0xc0]
1008a0ae8:     	add	x29, sp, #0xc0
1008a0aec:     	mov	x22, x1
1008a0af0:     	mov	x21, x0
1008a0af4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008a0af8:     	ldr	x8, [x8, #0x10]
1008a0afc:     	ldr	x8, [x8]
1008a0b00:     	stur	x8, [x29, #-0x58]
1008a0b04:     	ldp	x20, x19, [x2]
1008a0b08:     	stp	xzr, xzr, [sp, #0x30]
1008a0b0c:     	str	xzr, [sp, #0x40]
1008a0b10:     	adrp	x28, 0x102607000 <_mod_consts+0x980>
1008a0b14:     	ldr	x23, [x28, #0x938]
1008a0b18:     	cbz	x23, 0x1008a0b58 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x8c>
1008a0b1c:     	ldr	x8, [x23]
1008a0b20:     	cmp	x8, #0x2
1008a0b24:     	b.lt	0x1008a0b34 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x68>
1008a0b28:     	sub	x8, x8, #0x1
1008a0b2c:     	str	x8, [x23]
1008a0b30:     	b	0x1008a0b58 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x8c>
1008a0b34:     	ldr	x9, [x23, #0x10]
1008a0b38:     	cbz	x9, 0x1008a0b80 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xb4>
1008a0b3c:     	subs	x8, x8, #0x1
1008a0b40:     	str	x8, [x23]
1008a0b44:     	b.ne	0x1008a0b58 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x8c>
1008a0b48:     	ldr	x8, [x23, #0x8]
1008a0b4c:     	ldr	x8, [x8, #0x30]
1008a0b50:     	mov	x0, x23
1008a0b54:     	blr	x8
1008a0b58:     	adrp	x24, 0x102607000 <_mod_consts+0x980>
1008a0b5c:     	add	x24, x24, #0x918
1008a0b60:     	ldr	x1, [x24]
1008a0b64:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1008a0b68:     	ldr	x2, [x8, #0xb50]
1008a0b6c:     	mov	x0, x21
1008a0b70:     	mov	w3, #0x30               ; =48
1008a0b74:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1008a0b78:     	mov	x23, x0
1008a0b7c:     	str	x0, [x24, #0x20]
1008a0b80:     	ldr	x9, [x21, #0x38]
1008a0b84:     	add	x10, x23, #0x58
1008a0b88:     	ldr	x8, [x9, #0x8]
1008a0b8c:     	str	x8, [x23, #0x88]
1008a0b90:     	str	x10, [x9, #0x8]
1008a0b94:     	cbz	x8, 0x1008a0be0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x114>
1008a0b98:     	ldrb	w9, [x8, #0x45]
1008a0b9c:     	cmp	w9, #0x1
1008a0ba0:     	b.eq	0x1008a0bc0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xf4>
1008a0ba4:     	ldr	x9, [x8, #0x38]
1008a0ba8:     	ldr	x10, [x8, #0x20]
1008a0bac:     	ldrsw	x11, [x10, #0xa8]
1008a0bb0:     	add	x10, x10, x11, lsl #1
1008a0bb4:     	add	x10, x10, #0xb8
1008a0bb8:     	cmp	x9, x10
1008a0bbc:     	b.lo	0x1008a0be0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x114>
1008a0bc0:     	ldr	x9, [x23, #0x80]
1008a0bc4:     	cbz	x9, 0x1008a0be0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x114>
1008a0bc8:     	ldr	x8, [x8, #0x28]
1008a0bcc:     	str	x8, [x9, #0x10]
1008a0bd0:     	cbz	x8, 0x1008a0be0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x114>
1008a0bd4:     	ldr	x9, [x8]
1008a0bd8:     	add	x9, x9, #0x1
1008a0bdc:     	str	x9, [x8]
1008a0be0:     	str	wzr, [x23, #0x40]
1008a0be4:     	ldr	x8, [x23]
1008a0be8:     	add	x8, x8, #0x1
1008a0bec:     	str	x8, [x23]
1008a0bf0:     	ldr	x8, [x22, #0xd8]
1008a0bf4:     	ldr	x0, [x8, #0x10]
1008a0bf8:     	cbz	x0, 0x1008a0c30 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x164>
1008a0bfc:     	mov	x1, x20
1008a0c00:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1008a0c04:     	cbz	w0, 0x1008a0fb0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x4e4>
1008a0c08:     	cmn	w0, #0x1
1008a0c0c:     	b.ne	0x1008a1060 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x594>
1008a0c10:     	mov	x24, #0x0               ; =0
1008a0c14:     	ldr	q0, [x21, #0x60]
1008a0c18:     	str	q0, [sp, #0x30]
1008a0c1c:     	ldr	x8, [x21, #0x70]
1008a0c20:     	str	x8, [sp, #0x40]
1008a0c24:     	stp	xzr, xzr, [x21, #0x68]
1008a0c28:     	str	xzr, [x21, #0x60]
1008a0c2c:     	b	0x1008a0d08 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x23c>
1008a0c30:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
1008a0c34:     	ldr	x2, [x8, #0xa68]
1008a0c38:     	add	x1, sp, #0x30
1008a0c3c:     	mov	x0, x21
1008a0c40:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1008a0c44:     	ldr	x8, [sp, #0x30]
1008a0c48:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008a0c4c:     	ldr	x27, [x27, #0x388]
1008a0c50:     	cmp	x8, x27
1008a0c54:     	b.eq	0x1008a0c74 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x1a8>
1008a0c58:     	cbz	x8, 0x1008a0c74 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x1a8>
1008a0c5c:     	add	x8, sp, #0x30
1008a0c60:     	add	x1, sp, #0x30
1008a0c64:     	orr	x2, x8, #0x8
1008a0c68:     	add	x3, x8, #0x10
1008a0c6c:     	mov	x0, x21
1008a0c70:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008a0c74:     	mov	x24, #0x0               ; =0
1008a0c78:     	ldr	x25, [sp, #0x38]
1008a0c7c:     	ldr	x26, [x21, #0x140]
1008a0c80:     	mov	w1, #0x10               ; =16
1008a0c84:     	cmp	x26, x25
1008a0c88:     	b.eq	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a0c8c:     	cbz	x26, 0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a0c90:     	cmp	x26, x27
1008a0c94:     	b.eq	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a0c98:     	mov	x0, x26
1008a0c9c:     	mov	x8, x0
1008a0ca0:     	ldr	x0, [x0, #0x30]
1008a0ca4:     	cbz	x0, 0x1008a0cd0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x204>
1008a0ca8:     	cmp	x0, x25
1008a0cac:     	b.ne	0x1008a0c9c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x1d0>
1008a0cb0:     	str	xzr, [x8, #0x30]
1008a0cb4:     	ldr	x8, [x0]
1008a0cb8:     	subs	x8, x8, #0x1
1008a0cbc:     	str	x8, [x0]
1008a0cc0:     	b.ne	0x1008a0cd0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x204>
1008a0cc4:     	ldr	x8, [x0, #0x8]
1008a0cc8:     	ldr	x8, [x8, #0x30]
1008a0ccc:     	blr	x8
1008a0cd0:     	ldr	x8, [x26]
1008a0cd4:     	add	x8, x8, #0x1
1008a0cd8:     	str	x8, [x26]
1008a0cdc:     	ldr	x0, [x25, #0x30]
1008a0ce0:     	str	x26, [x25, #0x30]
1008a0ce4:     	cbz	x0, 0x1008a0d04 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x238>
1008a0ce8:     	ldr	x8, [x0]
1008a0cec:     	subs	x8, x8, #0x1
1008a0cf0:     	str	x8, [x0]
1008a0cf4:     	b.ne	0x1008a0d04 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x238>
1008a0cf8:     	ldr	x8, [x0, #0x8]
1008a0cfc:     	ldr	x8, [x8, #0x30]
1008a0d00:     	blr	x8
1008a0d04:     	mov	x24, #0x0               ; =0
1008a0d08:     	mov	w1, #0x10               ; =16
1008a0d0c:     	ldr	x25, [sp, #0x40]
1008a0d10:     	cbz	x25, 0x1008a0d44 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x278>
1008a0d14:     	ldr	x8, [x25, #0x18]
1008a0d18:     	cmp	x8, x23
1008a0d1c:     	b.eq	0x1008a0d80 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x2b4>
1008a0d20:     	mov	x0, x23
1008a0d24:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008a0d28:     	str	x25, [x0, #0x10]
1008a0d2c:     	ldr	x8, [x25]
1008a0d30:     	add	x8, x8, #0x1
1008a0d34:     	str	x8, [x25]
1008a0d38:     	ldr	x8, [sp, #0x40]
1008a0d3c:     	cbnz	x8, 0x1008a0d54 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x288>
1008a0d40:     	b	0x1008a0d7c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x2b0>
1008a0d44:     	mov	x0, x23
1008a0d48:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008a0d4c:     	ldr	x8, [sp, #0x40]
1008a0d50:     	cbz	x8, 0x1008a0d7c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x2b0>
1008a0d54:     	ldr	x9, [x8]
1008a0d58:     	subs	x9, x9, #0x1
1008a0d5c:     	str	x9, [x8]
1008a0d60:     	b.ne	0x1008a0d7c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x2b0>
1008a0d64:     	ldr	x9, [x8, #0x8]
1008a0d68:     	ldr	x9, [x9, #0x30]
1008a0d6c:     	mov	x25, x0
1008a0d70:     	mov	x0, x8
1008a0d74:     	blr	x9
1008a0d78:     	mov	x0, x25
1008a0d7c:     	str	x0, [sp, #0x40]
1008a0d80:     	ldur	q0, [x22, #0xd8]
1008a0d84:     	ldr	x8, [x22, #0xe8]
1008a0d88:     	str	x8, [sp, #0x28]
1008a0d8c:     	stur	q0, [sp, #0x18]
1008a0d90:     	stp	x19, x24, [sp, #0x8]
1008a0d94:     	str	x20, [sp]
1008a0d98:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1008a0d9c:     	add	x1, x1, #0x50f
1008a0da0:     	mov	x0, x23
1008a0da4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1008a0da8:     	ldr	x0, [x28, #0x938]
1008a0dac:     	cmp	x23, x0
1008a0db0:     	b.ne	0x1008a0dd4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x308>
1008a0db4:     	ldr	x8, [x0]
1008a0db8:     	subs	x8, x8, #0x1
1008a0dbc:     	str	x8, [x0]
1008a0dc0:     	b.ne	0x1008a0dd0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x304>
1008a0dc4:     	ldr	x8, [x0, #0x8]
1008a0dc8:     	ldr	x8, [x8, #0x30]
1008a0dcc:     	blr	x8
1008a0dd0:     	str	xzr, [x28, #0x938]
1008a0dd4:     	ldr	x8, [x21, #0x38]
1008a0dd8:     	ldr	x9, [x8, #0x8]
1008a0ddc:     	ldp	x22, x9, [x9, #0x28]
1008a0de0:     	str	x9, [x8, #0x8]
1008a0de4:     	mov	w8, #-0x1               ; =-1
1008a0de8:     	str	w8, [x22, #0x40]
1008a0dec:     	ldr	x0, [x22, #0x10]
1008a0df0:     	cbz	x0, 0x1008a0e08 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x33c>
1008a0df4:     	str	xzr, [x22, #0x10]
1008a0df8:     	ldr	x8, [x0]
1008a0dfc:     	subs	x8, x8, #0x1
1008a0e00:     	str	x8, [x0]
1008a0e04:     	b.eq	0x1008a0f90 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x4c4>
1008a0e08:     	ldr	x8, [x22]
1008a0e0c:     	subs	x8, x8, #0x1
1008a0e10:     	str	x8, [x22]
1008a0e14:     	b.ne	0x1008a0e28 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x35c>
1008a0e18:     	ldr	x8, [x22, #0x8]
1008a0e1c:     	ldr	x8, [x8, #0x30]
1008a0e20:     	mov	x0, x22
1008a0e24:     	blr	x8
1008a0e28:     	str	xzr, [x22, #0x88]
1008a0e2c:     	ldr	q0, [sp, #0x30]
1008a0e30:     	str	q0, [sp, #0x50]
1008a0e34:     	ldr	x8, [sp, #0x40]
1008a0e38:     	str	x8, [sp, #0x60]
1008a0e3c:     	stp	xzr, xzr, [sp, #0x30]
1008a0e40:     	str	xzr, [sp, #0x40]
1008a0e44:     	cbz	x24, 0x1008a0e68 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x39c>
1008a0e48:     	ldr	x8, [x24]
1008a0e4c:     	subs	x8, x8, #0x1
1008a0e50:     	str	x8, [x24]
1008a0e54:     	b.ne	0x1008a0e68 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x39c>
1008a0e58:     	ldr	x8, [x24, #0x8]
1008a0e5c:     	ldr	x8, [x8, #0x30]
1008a0e60:     	mov	x0, x24
1008a0e64:     	blr	x8
1008a0e68:     	ldr	q0, [sp, #0x50]
1008a0e6c:     	str	q0, [sp, #0x30]
1008a0e70:     	ldr	x8, [sp, #0x60]
1008a0e74:     	str	x8, [sp, #0x40]
1008a0e78:     	ldr	x8, [x20]
1008a0e7c:     	subs	x8, x8, #0x1
1008a0e80:     	str	x8, [x20]
1008a0e84:     	b.eq	0x1008a0f5c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x490>
1008a0e88:     	ldr	x8, [x19]
1008a0e8c:     	subs	x8, x8, #0x1
1008a0e90:     	str	x8, [x19]
1008a0e94:     	b.eq	0x1008a0f7c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x4b0>
1008a0e98:     	ldr	x8, [sp, #0x40]
1008a0e9c:     	ldp	x0, x20, [x21, #0x60]
1008a0ea0:     	ldr	x19, [x21, #0x70]
1008a0ea4:     	ldr	q0, [sp, #0x30]
1008a0ea8:     	str	q0, [x21, #0x60]
1008a0eac:     	str	x8, [x21, #0x70]
1008a0eb0:     	cbz	x0, 0x1008a0ed0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x404>
1008a0eb4:     	ldr	x8, [x0]
1008a0eb8:     	subs	x8, x8, #0x1
1008a0ebc:     	str	x8, [x0]
1008a0ec0:     	b.ne	0x1008a0ed0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x404>
1008a0ec4:     	ldr	x8, [x0, #0x8]
1008a0ec8:     	ldr	x8, [x8, #0x30]
1008a0ecc:     	blr	x8
1008a0ed0:     	cbz	x20, 0x1008a0ef4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x428>
1008a0ed4:     	ldr	x8, [x20]
1008a0ed8:     	subs	x8, x8, #0x1
1008a0edc:     	str	x8, [x20]
1008a0ee0:     	b.ne	0x1008a0ef4 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x428>
1008a0ee4:     	ldr	x8, [x20, #0x8]
1008a0ee8:     	ldr	x8, [x8, #0x30]
1008a0eec:     	mov	x0, x20
1008a0ef0:     	blr	x8
1008a0ef4:     	mov	x0, #0x0                ; =0
1008a0ef8:     	cbz	x19, 0x1008a0f24 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x458>
1008a0efc:     	ldr	x8, [x19]
1008a0f00:     	subs	x8, x8, #0x1
1008a0f04:     	str	x8, [x19]
1008a0f08:     	b.ne	0x1008a0f24 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x458>
1008a0f0c:     	ldr	x8, [x19, #0x8]
1008a0f10:     	ldr	x8, [x8, #0x30]
1008a0f14:     	mov	x20, x0
1008a0f18:     	mov	x0, x19
1008a0f1c:     	blr	x8
1008a0f20:     	mov	x0, x20
1008a0f24:     	ldur	x8, [x29, #-0x58]
1008a0f28:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008a0f2c:     	ldr	x9, [x9, #0x10]
1008a0f30:     	ldr	x9, [x9]
1008a0f34:     	cmp	x9, x8
1008a0f38:     	b.ne	0x1008a1734 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xc68>
1008a0f3c:     	ldp	x29, x30, [sp, #0xc0]
1008a0f40:     	ldp	x20, x19, [sp, #0xb0]
1008a0f44:     	ldp	x22, x21, [sp, #0xa0]
1008a0f48:     	ldp	x24, x23, [sp, #0x90]
1008a0f4c:     	ldp	x26, x25, [sp, #0x80]
1008a0f50:     	ldp	x28, x27, [sp, #0x70]
1008a0f54:     	add	sp, sp, #0xd0
1008a0f58:     	ret
1008a0f5c:     	ldr	x8, [x20, #0x8]
1008a0f60:     	ldr	x8, [x8, #0x30]
1008a0f64:     	mov	x0, x20
1008a0f68:     	blr	x8
1008a0f6c:     	ldr	x8, [x19]
1008a0f70:     	subs	x8, x8, #0x1
1008a0f74:     	str	x8, [x19]
1008a0f78:     	b.ne	0x1008a0e98 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x3cc>
1008a0f7c:     	ldr	x8, [x19, #0x8]
1008a0f80:     	ldr	x8, [x8, #0x30]
1008a0f84:     	mov	x0, x19
1008a0f88:     	blr	x8
1008a0f8c:     	b	0x1008a0e98 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x3cc>
1008a0f90:     	ldr	x8, [x0, #0x8]
1008a0f94:     	ldr	x8, [x8, #0x30]
1008a0f98:     	blr	x8
1008a0f9c:     	ldr	x8, [x22]
1008a0fa0:     	subs	x8, x8, #0x1
1008a0fa4:     	str	x8, [x22]
1008a0fa8:     	b.ne	0x1008a0e28 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x35c>
1008a0fac:     	b	0x1008a0e18 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x34c>
1008a0fb0:     	ldr	x8, [x22, #0xe0]
1008a0fb4:     	ldr	x24, [x8, #0x10]
1008a0fb8:     	cbz	x24, 0x1008a128c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x7c0>
1008a0fbc:     	bl	0x1008a00f8 <_module_var_accessor_backend$services$custom_provider_catalog_documents$time>
1008a0fc0:     	cbz	x0, 0x1008a1700 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xc34>
1008a0fc4:     	mov	x1, x0
1008a0fc8:     	mov	w8, #0x11               ; =17
1008a0fcc:     	str	w8, [x23, #0x28]
1008a0fd0:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
1008a0fd4:     	ldr	x2, [x8, #0x968]
1008a0fd8:     	mov	x0, x21
1008a0fdc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1008a0fe0:     	cbz	x0, 0x1008a136c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x8a0>
1008a0fe4:     	mov	x25, x0
1008a0fe8:     	mov	x0, x24
1008a0fec:     	mov	x1, x25
1008a0ff0:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
1008a0ff4:     	mov	x24, x0
1008a0ff8:     	ldr	x8, [x25]
1008a0ffc:     	subs	x8, x8, #0x1
1008a1000:     	str	x8, [x25]
1008a1004:     	b.ne	0x1008a1018 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x54c>
1008a1008:     	ldr	x8, [x25, #0x8]
1008a100c:     	ldr	x8, [x8, #0x30]
1008a1010:     	mov	x0, x25
1008a1014:     	blr	x8
1008a1018:     	cbz	x24, 0x1008a1370 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x8a4>
1008a101c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008a1020:     	add	x8, x8, #0xf78
1008a1024:     	ldr	x1, [x8, #0x18]
1008a1028:     	mov	x0, x24
1008a102c:     	bl	0x102583b38 <_RICH_COMPARE_LT_NBOOL_OBJECT_LONG>
1008a1030:     	cmp	w0, #0x1
1008a1034:     	b.eq	0x1008a143c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x970>
1008a1038:     	cmn	w0, #0x1
1008a103c:     	b.ne	0x1008a1478 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x9ac>
1008a1040:     	ldr	q0, [x21, #0x60]
1008a1044:     	str	q0, [sp, #0x30]
1008a1048:     	ldr	x8, [x21, #0x70]
1008a104c:     	str	x8, [sp, #0x40]
1008a1050:     	stp	xzr, xzr, [x21, #0x68]
1008a1054:     	str	xzr, [x21, #0x60]
1008a1058:     	mov	w1, #0x12               ; =18
1008a105c:     	b	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a1060:     	mov	x24, #0x0               ; =0
1008a1064:     	ldr	x8, [x22, #0xd8]
1008a1068:     	ldr	x25, [x8, #0x10]
1008a106c:     	cbz	x25, 0x1008a11c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x6f4>
1008a1070:     	ldr	x8, [x25, #0x8]
1008a1074:     	ldr	x9, [x8, #0x70]
1008a1078:     	cbz	x9, 0x1008a1164 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x698>
1008a107c:     	ldr	x9, [x9, #0x8]
1008a1080:     	cbz	x9, 0x1008a1164 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x698>
1008a1084:     	mov	x0, x25
1008a1088:     	mov	x1, x20
1008a108c:     	blr	x9
1008a1090:     	cbz	x0, 0x1008a1660 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xb94>
1008a1094:     	ldr	x8, [x21, #0x38]
1008a1098:     	ldr	x9, [x8, #0x8]
1008a109c:     	ldp	x21, x9, [x9, #0x28]
1008a10a0:     	str	x9, [x8, #0x8]
1008a10a4:     	mov	w8, #-0x1               ; =-1
1008a10a8:     	str	w8, [x21, #0x40]
1008a10ac:     	ldr	x8, [x21, #0x10]
1008a10b0:     	cbz	x8, 0x1008a10e0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x614>
1008a10b4:     	str	xzr, [x21, #0x10]
1008a10b8:     	ldr	x9, [x8]
1008a10bc:     	subs	x9, x9, #0x1
1008a10c0:     	str	x9, [x8]
1008a10c4:     	b.ne	0x1008a10e0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x614>
1008a10c8:     	ldr	x9, [x8, #0x8]
1008a10cc:     	ldr	x9, [x9, #0x30]
1008a10d0:     	mov	x22, x0
1008a10d4:     	mov	x0, x8
1008a10d8:     	blr	x9
1008a10dc:     	mov	x0, x22
1008a10e0:     	ldr	x8, [x21]
1008a10e4:     	subs	x8, x8, #0x1
1008a10e8:     	str	x8, [x21]
1008a10ec:     	b.ne	0x1008a1108 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x63c>
1008a10f0:     	ldr	x8, [x21, #0x8]
1008a10f4:     	ldr	x8, [x8, #0x30]
1008a10f8:     	mov	x22, x0
1008a10fc:     	mov	x0, x21
1008a1100:     	blr	x8
1008a1104:     	mov	x0, x22
1008a1108:     	str	xzr, [x21, #0x88]
1008a110c:     	cbz	x24, 0x1008a1138 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x66c>
1008a1110:     	ldr	x8, [x24]
1008a1114:     	subs	x8, x8, #0x1
1008a1118:     	str	x8, [x24]
1008a111c:     	b.ne	0x1008a1138 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x66c>
1008a1120:     	ldr	x8, [x24, #0x8]
1008a1124:     	ldr	x8, [x8, #0x30]
1008a1128:     	mov	x21, x0
1008a112c:     	mov	x0, x24
1008a1130:     	blr	x8
1008a1134:     	mov	x0, x21
1008a1138:     	ldr	x8, [x20]
1008a113c:     	subs	x8, x8, #0x1
1008a1140:     	str	x8, [x20]
1008a1144:     	b.ne	0x1008a0efc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x430>
1008a1148:     	ldr	x8, [x20, #0x8]
1008a114c:     	ldr	x8, [x8, #0x30]
1008a1150:     	mov	x21, x0
1008a1154:     	mov	x0, x20
1008a1158:     	blr	x8
1008a115c:     	mov	x0, x21
1008a1160:     	b	0x1008a0efc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x430>
1008a1164:     	ldr	x9, [x8, #0x68]
1008a1168:     	cbz	x9, 0x1008a1390 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x8c4>
1008a116c:     	ldr	x9, [x9, #0x18]
1008a1170:     	cbz	x9, 0x1008a1390 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x8c4>
1008a1174:     	ldr	x8, [x20, #0x8]
1008a1178:     	ldr	x9, [x8, #0x60]
1008a117c:     	cbz	x9, 0x1008a1418 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x94c>
1008a1180:     	ldr	x9, [x9, #0x108]
1008a1184:     	cbz	x9, 0x1008a1418 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x94c>
1008a1188:     	mov	x0, x20
1008a118c:     	mov	x1, #0x0                ; =0
1008a1190:     	bl	0x102592b68 <dyld_stub_binder+0x102592b68>
1008a1194:     	cmn	x0, #0x1
1008a1198:     	b.eq	0x1008a1658 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xb8c>
1008a119c:     	mov	x26, x0
1008a11a0:     	ldr	x8, [x25, #0x8]
1008a11a4:     	ldr	x27, [x8, #0x68]
1008a11a8:     	tbnz	x0, #0x3f, 0x1008a1680 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xbb4>
1008a11ac:     	ldr	x8, [x27, #0x18]
1008a11b0:     	mov	x0, x25
1008a11b4:     	mov	x1, x26
1008a11b8:     	blr	x8
1008a11bc:     	b	0x1008a1090 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x5c4>
1008a11c0:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
1008a11c4:     	ldr	x2, [x8, #0xa68]
1008a11c8:     	add	x1, sp, #0x30
1008a11cc:     	mov	x0, x21
1008a11d0:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1008a11d4:     	ldr	x8, [sp, #0x30]
1008a11d8:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008a11dc:     	ldr	x27, [x27, #0x388]
1008a11e0:     	cmp	x8, x27
1008a11e4:     	b.eq	0x1008a1204 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x738>
1008a11e8:     	cbz	x8, 0x1008a1204 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x738>
1008a11ec:     	add	x8, sp, #0x30
1008a11f0:     	add	x1, sp, #0x30
1008a11f4:     	orr	x2, x8, #0x8
1008a11f8:     	add	x3, x8, #0x10
1008a11fc:     	mov	x0, x21
1008a1200:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008a1204:     	ldr	x25, [sp, #0x38]
1008a1208:     	ldr	x26, [x21, #0x140]
1008a120c:     	mov	w1, #0x15               ; =21
1008a1210:     	cmp	x26, x25
1008a1214:     	b.eq	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a1218:     	cbz	x26, 0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a121c:     	cmp	x26, x27
1008a1220:     	b.eq	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a1224:     	mov	x0, x26
1008a1228:     	mov	x8, x0
1008a122c:     	ldr	x0, [x0, #0x30]
1008a1230:     	cbz	x0, 0x1008a125c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x790>
1008a1234:     	cmp	x0, x25
1008a1238:     	b.ne	0x1008a1228 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x75c>
1008a123c:     	str	xzr, [x8, #0x30]
1008a1240:     	ldr	x8, [x0]
1008a1244:     	subs	x8, x8, #0x1
1008a1248:     	str	x8, [x0]
1008a124c:     	b.ne	0x1008a125c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x790>
1008a1250:     	ldr	x8, [x0, #0x8]
1008a1254:     	ldr	x8, [x8, #0x30]
1008a1258:     	blr	x8
1008a125c:     	ldr	x8, [x26]
1008a1260:     	add	x8, x8, #0x1
1008a1264:     	str	x8, [x26]
1008a1268:     	ldr	x0, [x25, #0x30]
1008a126c:     	str	x26, [x25, #0x30]
1008a1270:     	cbz	x0, 0x1008a1284 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x7b8>
1008a1274:     	ldr	x8, [x0]
1008a1278:     	subs	x8, x8, #0x1
1008a127c:     	str	x8, [x0]
1008a1280:     	b.eq	0x1008a15b8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xaec>
1008a1284:     	mov	w1, #0x15               ; =21
1008a1288:     	b	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a128c:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
1008a1290:     	ldr	x2, [x8, #0xa70]
1008a1294:     	add	x1, sp, #0x30
1008a1298:     	mov	x0, x21
1008a129c:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1008a12a0:     	ldr	x8, [sp, #0x30]
1008a12a4:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008a12a8:     	ldr	x27, [x27, #0x388]
1008a12ac:     	cmp	x8, x27
1008a12b0:     	b.eq	0x1008a12d0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x804>
1008a12b4:     	cbz	x8, 0x1008a12d0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x804>
1008a12b8:     	add	x8, sp, #0x30
1008a12bc:     	add	x1, sp, #0x30
1008a12c0:     	orr	x2, x8, #0x8
1008a12c4:     	add	x3, x8, #0x10
1008a12c8:     	mov	x0, x21
1008a12cc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008a12d0:     	mov	x24, #0x0               ; =0
1008a12d4:     	ldr	x25, [sp, #0x38]
1008a12d8:     	ldr	x26, [x21, #0x140]
1008a12dc:     	mov	w1, #0x11               ; =17
1008a12e0:     	cmp	x26, x25
1008a12e4:     	b.eq	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a12e8:     	cbz	x26, 0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a12ec:     	cmp	x26, x27
1008a12f0:     	b.eq	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a12f4:     	mov	x0, x26
1008a12f8:     	mov	x8, x0
1008a12fc:     	ldr	x0, [x0, #0x30]
1008a1300:     	cbz	x0, 0x1008a132c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x860>
1008a1304:     	cmp	x0, x25
1008a1308:     	b.ne	0x1008a12f8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x82c>
1008a130c:     	str	xzr, [x8, #0x30]
1008a1310:     	ldr	x8, [x0]
1008a1314:     	subs	x8, x8, #0x1
1008a1318:     	str	x8, [x0]
1008a131c:     	b.ne	0x1008a132c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x860>
1008a1320:     	ldr	x8, [x0, #0x8]
1008a1324:     	ldr	x8, [x8, #0x30]
1008a1328:     	blr	x8
1008a132c:     	ldr	x8, [x26]
1008a1330:     	add	x8, x8, #0x1
1008a1334:     	str	x8, [x26]
1008a1338:     	ldr	x0, [x25, #0x30]
1008a133c:     	str	x26, [x25, #0x30]
1008a1340:     	cbz	x0, 0x1008a1360 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x894>
1008a1344:     	ldr	x8, [x0]
1008a1348:     	subs	x8, x8, #0x1
1008a134c:     	str	x8, [x0]
1008a1350:     	b.ne	0x1008a1360 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x894>
1008a1354:     	ldr	x8, [x0, #0x8]
1008a1358:     	ldr	x8, [x8, #0x30]
1008a135c:     	blr	x8
1008a1360:     	mov	x24, #0x0               ; =0
1008a1364:     	mov	w1, #0x11               ; =17
1008a1368:     	b	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a136c:     	mov	x24, #0x0               ; =0
1008a1370:     	ldr	q0, [x21, #0x60]
1008a1374:     	str	q0, [sp, #0x30]
1008a1378:     	ldr	x8, [x21, #0x70]
1008a137c:     	str	x8, [sp, #0x40]
1008a1380:     	stp	xzr, xzr, [x21, #0x68]
1008a1384:     	str	xzr, [x21, #0x60]
1008a1388:     	mov	w1, #0x11               ; =17
1008a138c:     	b	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a1390:     	ldrb	w8, [x8, #0xab]
1008a1394:     	tbnz	w8, #0x7, 0x1008a13ac <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x8e0>
1008a1398:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1008a139c:     	add	x0, x0, #0xa31
1008a13a0:     	mov	x1, x25
1008a13a4:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1008a13a8:     	b	0x1008a1660 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xb94>
1008a13ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008a13b0:     	ldr	x8, [x8, #0x2b8]
1008a13b4:     	cmp	x25, x8
1008a13b8:     	b.eq	0x1008a15cc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xb00>
1008a13bc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008a13c0:     	add	x8, x8, #0xf78
1008a13c4:     	ldr	x2, [x8, #0x310]
1008a13c8:     	mov	x0, x21
1008a13cc:     	mov	x1, x25
1008a13d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008a13d4:     	cbz	x0, 0x1008a1638 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xb6c>
1008a13d8:     	mov	x26, x0
1008a13dc:     	mov	x0, x21
1008a13e0:     	mov	x1, x26
1008a13e4:     	mov	x2, x20
1008a13e8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1008a13ec:     	ldr	x8, [x26]
1008a13f0:     	subs	x8, x8, #0x1
1008a13f4:     	str	x8, [x26]
1008a13f8:     	b.ne	0x1008a1090 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x5c4>
1008a13fc:     	ldr	x8, [x26, #0x8]
1008a1400:     	ldr	x8, [x8, #0x30]
1008a1404:     	mov	x25, x0
1008a1408:     	mov	x0, x26
1008a140c:     	blr	x8
1008a1410:     	mov	x0, x25
1008a1414:     	b	0x1008a1090 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x5c4>
1008a1418:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008a141c:     	ldr	x9, [x9, #0x1c0]
1008a1420:     	ldr	x0, [x9]
1008a1424:     	ldr	x8, [x8, #0x18]
1008a1428:     	str	x8, [sp]
1008a142c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1008a1430:     	add	x1, x1, #0x9e9
1008a1434:     	bl	0x102592940 <dyld_stub_binder+0x102592940>
1008a1438:     	b	0x1008a1660 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xb94>
1008a143c:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
1008a1440:     	ldr	x2, [x8, #0xa78]
1008a1444:     	mov	w8, #0x13               ; =19
1008a1448:     	str	w8, [x23, #0x28]
1008a144c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008a1450:     	ldr	x8, [x8, #0x188]
1008a1454:     	ldr	x1, [x8]
1008a1458:     	mov	x0, x21
1008a145c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1008a1460:     	str	x0, [sp, #0x30]
1008a1464:     	add	x1, sp, #0x30
1008a1468:     	mov	x0, x21
1008a146c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1008a1470:     	mov	w1, #0x13               ; =19
1008a1474:     	b	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a1478:     	ldr	x8, [x22, #0xe8]
1008a147c:     	ldr	x25, [x8, #0x10]
1008a1480:     	cbz	x25, 0x1008a15e0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xb14>
1008a1484:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
1008a1488:     	ldr	x26, [x8, #0xa88]
1008a148c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1008a1490:     	add	x8, x8, #0x390
1008a1494:     	ldr	x27, [x8]
1008a1498:     	ldr	x2, [x26, #0x18]
1008a149c:     	cmn	x2, #0x1
1008a14a0:     	b.ne	0x1008a14bc <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x9f0>
1008a14a4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008a14a8:     	ldr	x8, [x8, #0x2c0]
1008a14ac:     	ldr	x8, [x8, #0x78]
1008a14b0:     	mov	x0, x26
1008a14b4:     	blr	x8
1008a14b8:     	mov	x2, x0
1008a14bc:     	ldr	x8, [x27, #0x20]
1008a14c0:     	ldrb	w8, [x8, #0xa]
1008a14c4:     	cbz	w8, 0x1008a1718 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xc4c>
1008a14c8:     	add	x3, sp, #0x50
1008a14cc:     	mov	x0, x27
1008a14d0:     	mov	x1, x26
1008a14d4:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1008a14d8:     	ldr	x8, [sp, #0x50]
1008a14dc:     	cbz	x8, 0x1008a1730 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xc64>
1008a14e0:     	ldr	x1, [x8]
1008a14e4:     	cbz	x1, 0x1008a1730 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xc64>
1008a14e8:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
1008a14ec:     	ldr	x8, [x8, #0x9a8]
1008a14f0:     	mov	w27, #0x14              ; =20
1008a14f4:     	str	w27, [x23, #0x28]
1008a14f8:     	stp	x19, x24, [sp, #0x50]
1008a14fc:     	str	x8, [sp, #0x60]
1008a1500:     	add	x2, sp, #0x50
1008a1504:     	mov	x0, x21
1008a1508:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1008a150c:     	cbz	x0, 0x1008a1598 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xacc>
1008a1510:     	mov	x26, x0
1008a1514:     	str	w27, [x23, #0x28]
1008a1518:     	stp	x20, x0, [sp, #0x50]
1008a151c:     	add	x2, sp, #0x50
1008a1520:     	mov	x0, x21
1008a1524:     	mov	x1, x25
1008a1528:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1008a152c:     	mov	x25, x0
1008a1530:     	ldr	x8, [x26]
1008a1534:     	subs	x8, x8, #0x1
1008a1538:     	str	x8, [x26]
1008a153c:     	b.ne	0x1008a1550 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xa84>
1008a1540:     	ldr	x8, [x26, #0x8]
1008a1544:     	ldr	x8, [x8, #0x30]
1008a1548:     	mov	x0, x26
1008a154c:     	blr	x8
1008a1550:     	cbz	x25, 0x1008a1598 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xacc>
1008a1554:     	ldr	x8, [x22, #0xd8]
1008a1558:     	ldr	x1, [x8, #0x10]
1008a155c:     	cbz	x1, 0x1008a16c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xbf4>
1008a1560:     	mov	x0, x21
1008a1564:     	mov	x2, x20
1008a1568:     	mov	x3, x25
1008a156c:     	bl	0x1008a1738 <_SET_SUBSCRIPT>
1008a1570:     	mov	x26, x0
1008a1574:     	ldr	x8, [x25]
1008a1578:     	subs	x8, x8, #0x1
1008a157c:     	str	x8, [x25]
1008a1580:     	b.ne	0x1008a1594 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xac8>
1008a1584:     	ldr	x8, [x25, #0x8]
1008a1588:     	ldr	x8, [x8, #0x30]
1008a158c:     	mov	x0, x25
1008a1590:     	blr	x8
1008a1594:     	tbnz	w26, #0x0, 0x1008a1064 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x598>
1008a1598:     	ldr	q0, [x21, #0x60]
1008a159c:     	str	q0, [sp, #0x30]
1008a15a0:     	ldr	x8, [x21, #0x70]
1008a15a4:     	str	x8, [sp, #0x40]
1008a15a8:     	stp	xzr, xzr, [x21, #0x68]
1008a15ac:     	str	xzr, [x21, #0x60]
1008a15b0:     	mov	w1, #0x14               ; =20
1008a15b4:     	b	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a15b8:     	ldr	x8, [x0, #0x8]
1008a15bc:     	ldr	x8, [x8, #0x30]
1008a15c0:     	blr	x8
1008a15c4:     	mov	w1, #0x15               ; =21
1008a15c8:     	b	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a15cc:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008a15d0:     	ldr	x0, [x0, #0x2b8]
1008a15d4:     	mov	x1, x20
1008a15d8:     	bl	0x102592f64 <dyld_stub_binder+0x102592f64>
1008a15dc:     	b	0x1008a1090 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x5c4>
1008a15e0:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
1008a15e4:     	ldr	x2, [x8, #0xa80]
1008a15e8:     	add	x1, sp, #0x30
1008a15ec:     	mov	x0, x21
1008a15f0:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1008a15f4:     	ldr	x8, [sp, #0x30]
1008a15f8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008a15fc:     	ldr	x9, [x9, #0x388]
1008a1600:     	cmp	x8, x9
1008a1604:     	b.eq	0x1008a1624 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xb58>
1008a1608:     	cbz	x8, 0x1008a1624 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xb58>
1008a160c:     	add	x8, sp, #0x30
1008a1610:     	add	x1, sp, #0x30
1008a1614:     	orr	x2, x8, #0x8
1008a1618:     	add	x3, x8, #0x10
1008a161c:     	mov	x0, x21
1008a1620:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008a1624:     	ldr	x1, [sp, #0x38]
1008a1628:     	ldr	x0, [x21, #0x140]
1008a162c:     	bl	0x1008a0960 <_CHAIN_EXCEPTION>
1008a1630:     	mov	w1, #0x14               ; =20
1008a1634:     	b	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a1638:     	ldr	x2, [x25, #0x18]
1008a163c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008a1640:     	ldr	x8, [x8, #0x1c0]
1008a1644:     	ldr	x0, [x8]
1008a1648:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1008a164c:     	add	x1, x1, #0xa12
1008a1650:     	bl	0x10240f270 <_SET_CURRENT_EXCEPTION_TYPE0_FORMAT1>
1008a1654:     	b	0x1008a1660 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xb94>
1008a1658:     	ldr	x8, [x21, #0x60]
1008a165c:     	cbz	x8, 0x1008a169c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xbd0>
1008a1660:     	ldr	q0, [x21, #0x60]
1008a1664:     	str	q0, [sp, #0x30]
1008a1668:     	ldr	x8, [x21, #0x70]
1008a166c:     	str	x8, [sp, #0x40]
1008a1670:     	stp	xzr, xzr, [x21, #0x68]
1008a1674:     	str	xzr, [x21, #0x60]
1008a1678:     	mov	w1, #0x15               ; =21
1008a167c:     	b	0x1008a0d0c <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x240>
1008a1680:     	ldr	x8, [x27]
1008a1684:     	cbz	x8, 0x1008a11ac <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x6e0>
1008a1688:     	mov	x0, x25
1008a168c:     	blr	x8
1008a1690:     	tbnz	x0, #0x3f, 0x1008a1660 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xb94>
1008a1694:     	add	x26, x0, x26
1008a1698:     	b	0x1008a11ac <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x6e0>
1008a169c:     	ldr	x8, [x25, #0x8]
1008a16a0:     	ldr	x26, [x8, #0x68]
1008a16a4:     	ldr	x8, [x26]
1008a16a8:     	cbz	x8, 0x1008a16ec <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xc20>
1008a16ac:     	mov	x0, x25
1008a16b0:     	blr	x8
1008a16b4:     	tbnz	x0, #0x3f, 0x1008a1660 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xb94>
1008a16b8:     	sub	x1, x0, #0x1
1008a16bc:     	b	0x1008a16f0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xc24>
1008a16c0:     	ldr	x8, [x25]
1008a16c4:     	subs	x8, x8, #0x1
1008a16c8:     	str	x8, [x25]
1008a16cc:     	b.ne	0x1008a16e0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xc14>
1008a16d0:     	ldr	x8, [x25, #0x8]
1008a16d4:     	ldr	x8, [x8, #0x30]
1008a16d8:     	mov	x0, x25
1008a16dc:     	blr	x8
1008a16e0:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
1008a16e4:     	ldr	x2, [x8, #0xa68]
1008a16e8:     	b	0x1008a15e8 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xb1c>
1008a16ec:     	mov	x1, #-0x1               ; =-1
1008a16f0:     	ldr	x8, [x26, #0x18]
1008a16f4:     	mov	x0, x25
1008a16f8:     	blr	x8
1008a16fc:     	b	0x1008a1090 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x5c4>
1008a1700:     	adrp	x8, 0x102607000 <_mod_consts+0x980>
1008a1704:     	ldr	x2, [x8, #0x960]
1008a1708:     	add	x1, sp, #0x30
1008a170c:     	mov	x0, x21
1008a1710:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1008a1714:     	b	0x1008a1360 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0x894>
1008a1718:     	add	x3, sp, #0x50
1008a171c:     	mov	x0, x27
1008a1720:     	mov	x1, x26
1008a1724:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1008a1728:     	ldr	x8, [sp, #0x50]
1008a172c:     	cbnz	x8, 0x1008a14e0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch+0xa14>
1008a1730:     	bl	0x1024a2a04 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch.cold.1>
1008a1734:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001024a29c0 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents.cold.1>:
1024a29c0:     	stp	x29, x30, [sp, #-0x10]!
1024a29c4:     	mov	x29, sp
1024a29c8:     	bl	0x1008a19f8 <_OUTLINED_FUNCTION_2>
1024a29cc:     	mov	w0, #0x1                ; =1
1024a29d0:     	bl	0x102592f4c <dyld_stub_binder+0x102592f4c>

00000001024a2a04 <_impl_backend$services$custom_provider_catalog_documents$$$function__1_collect_catalog_documents$$$function__1_bounded_fetch.cold.1>:
1024a2a04:     	stp	x29, x30, [sp, #-0x10]!
1024a2a08:     	mov	x29, sp
1024a2a0c:     	bl	0x1008a19f8 <_OUTLINED_FUNCTION_2>
1024a2a10:     	mov	w0, #0x1                ; =1
1024a2a14:     	bl	0x102592f4c <dyld_stub_binder+0x102592f4c>

