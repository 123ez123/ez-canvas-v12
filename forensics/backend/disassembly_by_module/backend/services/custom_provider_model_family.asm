; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.custom_provider_model_family
; NOT original source code.

00000001009b80c0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family>:
1009b80c0:     	sub	sp, sp, #0xa0
1009b80c4:     	stp	x26, x25, [sp, #0x50]
1009b80c8:     	stp	x24, x23, [sp, #0x60]
1009b80cc:     	stp	x22, x21, [sp, #0x70]
1009b80d0:     	stp	x20, x19, [sp, #0x80]
1009b80d4:     	stp	x29, x30, [sp, #0x90]
1009b80d8:     	add	x29, sp, #0x90
1009b80dc:     	mov	x20, x0
1009b80e0:     	ldr	x19, [x2]
1009b80e4:     	stp	xzr, xzr, [sp, #0x30]
1009b80e8:     	str	xzr, [sp, #0x40]
1009b80ec:     	adrp	x24, 0x10260d000 <_mod_consts+0xd38>
1009b80f0:     	ldr	x21, [x24, #0x478]
1009b80f4:     	cbz	x21, 0x1009b8134 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x74>
1009b80f8:     	ldr	x8, [x21]
1009b80fc:     	cmp	x8, #0x2
1009b8100:     	b.lt	0x1009b8110 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x50>
1009b8104:     	sub	x8, x8, #0x1
1009b8108:     	str	x8, [x21]
1009b810c:     	b	0x1009b8134 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x74>
1009b8110:     	ldr	x9, [x21, #0x10]
1009b8114:     	cbz	x9, 0x1009b815c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x9c>
1009b8118:     	subs	x8, x8, #0x1
1009b811c:     	str	x8, [x21]
1009b8120:     	b.ne	0x1009b8134 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x74>
1009b8124:     	ldr	x8, [x21, #0x8]
1009b8128:     	ldr	x8, [x8, #0x30]
1009b812c:     	mov	x0, x21
1009b8130:     	blr	x8
1009b8134:     	adrp	x22, 0x10260d000 <_mod_consts+0xd38>
1009b8138:     	add	x22, x22, #0x468
1009b813c:     	ldr	x1, [x22]
1009b8140:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1009b8144:     	ldr	x2, [x8, #0xbd0]
1009b8148:     	mov	x0, x20
1009b814c:     	mov	w3, #0x10               ; =16
1009b8150:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1009b8154:     	mov	x21, x0
1009b8158:     	str	x0, [x22, #0x10]
1009b815c:     	ldr	x9, [x20, #0x38]
1009b8160:     	add	x10, x21, #0x58
1009b8164:     	ldr	x8, [x9, #0x8]
1009b8168:     	str	x8, [x21, #0x88]
1009b816c:     	str	x10, [x9, #0x8]
1009b8170:     	cbz	x8, 0x1009b81bc <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0xfc>
1009b8174:     	ldrb	w9, [x8, #0x45]
1009b8178:     	cmp	w9, #0x1
1009b817c:     	b.eq	0x1009b819c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0xdc>
1009b8180:     	ldr	x9, [x8, #0x38]
1009b8184:     	ldr	x10, [x8, #0x20]
1009b8188:     	ldrsw	x11, [x10, #0xa8]
1009b818c:     	add	x10, x10, x11, lsl #1
1009b8190:     	add	x10, x10, #0xb8
1009b8194:     	cmp	x9, x10
1009b8198:     	b.lo	0x1009b81bc <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0xfc>
1009b819c:     	ldr	x9, [x21, #0x80]
1009b81a0:     	cbz	x9, 0x1009b81bc <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0xfc>
1009b81a4:     	ldr	x8, [x8, #0x28]
1009b81a8:     	str	x8, [x9, #0x10]
1009b81ac:     	cbz	x8, 0x1009b81bc <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0xfc>
1009b81b0:     	ldr	x9, [x8]
1009b81b4:     	add	x9, x9, #0x1
1009b81b8:     	str	x9, [x8]
1009b81bc:     	str	wzr, [x21, #0x40]
1009b81c0:     	ldr	x8, [x21]
1009b81c4:     	add	x8, x8, #0x1
1009b81c8:     	str	x8, [x21]
1009b81cc:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b81d0:     	ldr	x25, [x25, #0x3a0]
1009b81d4:     	cmp	x19, x25
1009b81d8:     	b.eq	0x1009b822c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x16c>
1009b81dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b81e0:     	ldr	x8, [x8, #0x380]
1009b81e4:     	cmp	x19, x8
1009b81e8:     	b.eq	0x1009b8274 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x1b4>
1009b81ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b81f0:     	ldr	x8, [x8, #0x388]
1009b81f4:     	cmp	x19, x8
1009b81f8:     	b.eq	0x1009b8274 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x1b4>
1009b81fc:     	ldr	x8, [x19, #0x8]
1009b8200:     	ldr	x9, [x8, #0x60]
1009b8204:     	cbz	x9, 0x1009b8234 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x174>
1009b8208:     	ldr	x9, [x9, #0x48]
1009b820c:     	cbz	x9, 0x1009b8234 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x174>
1009b8210:     	mov	x0, x19
1009b8214:     	blr	x9
1009b8218:     	sxtw	x0, w0
1009b821c:     	mov	x8, x19
1009b8220:     	cmp	x0, #0x0
1009b8224:     	b.gt	0x1009b8280 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x1c0>
1009b8228:     	b	0x1009b8270 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x1b0>
1009b822c:     	mov	x8, x25
1009b8230:     	b	0x1009b8280 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x1c0>
1009b8234:     	ldr	x9, [x8, #0x70]
1009b8238:     	cbz	x9, 0x1009b8244 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x184>
1009b823c:     	ldr	x9, [x9]
1009b8240:     	cbnz	x9, 0x1009b825c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x19c>
1009b8244:     	ldr	x9, [x8, #0x68]
1009b8248:     	mov	x8, x19
1009b824c:     	cbz	x9, 0x1009b8280 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x1c0>
1009b8250:     	ldr	x9, [x9]
1009b8254:     	mov	x8, x19
1009b8258:     	cbz	x9, 0x1009b8280 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x1c0>
1009b825c:     	mov	x0, x19
1009b8260:     	blr	x9
1009b8264:     	mov	x8, x19
1009b8268:     	cmp	x0, #0x0
1009b826c:     	b.gt	0x1009b8280 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x1c0>
1009b8270:     	cbnz	x0, 0x1009b8388 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2c8>
1009b8274:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1009b8278:     	add	x8, x8, #0xf78
1009b827c:     	ldr	x8, [x8, #0x48]
1009b8280:     	mov	x0, x8
1009b8284:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1009b8288:     	mov	x22, x0
1009b828c:     	cbz	x0, 0x1009b838c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2cc>
1009b8290:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b8294:     	ldr	x2, [x8, #0x4a8]
1009b8298:     	mov	x0, x20
1009b829c:     	mov	x1, x22
1009b82a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009b82a4:     	mov	x23, x0
1009b82a8:     	ldr	x8, [x22]
1009b82ac:     	subs	x8, x8, #0x1
1009b82b0:     	str	x8, [x22]
1009b82b4:     	b.eq	0x1009b82c0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x200>
1009b82b8:     	cbnz	x23, 0x1009b82d4 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x214>
1009b82bc:     	b	0x1009b8388 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2c8>
1009b82c0:     	ldr	x8, [x22, #0x8]
1009b82c4:     	ldr	x8, [x8, #0x30]
1009b82c8:     	mov	x0, x22
1009b82cc:     	blr	x8
1009b82d0:     	cbz	x23, 0x1009b8388 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2c8>
1009b82d4:     	mov	w8, #0x21               ; =33
1009b82d8:     	str	w8, [x21, #0x28]
1009b82dc:     	mov	x0, x20
1009b82e0:     	mov	x1, x23
1009b82e4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1009b82e8:     	mov	x22, x0
1009b82ec:     	ldr	x8, [x23]
1009b82f0:     	subs	x8, x8, #0x1
1009b82f4:     	str	x8, [x23]
1009b82f8:     	b.eq	0x1009b8304 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x244>
1009b82fc:     	cbnz	x22, 0x1009b8318 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x258>
1009b8300:     	b	0x1009b838c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2cc>
1009b8304:     	ldr	x8, [x23, #0x8]
1009b8308:     	ldr	x8, [x8, #0x30]
1009b830c:     	mov	x0, x23
1009b8310:     	blr	x8
1009b8314:     	cbz	x22, 0x1009b838c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2cc>
1009b8318:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b831c:     	ldr	x2, [x8, #0x4b0]
1009b8320:     	mov	x0, x20
1009b8324:     	mov	x1, x22
1009b8328:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009b832c:     	mov	x23, x0
1009b8330:     	ldr	x8, [x22]
1009b8334:     	subs	x8, x8, #0x1
1009b8338:     	str	x8, [x22]
1009b833c:     	b.eq	0x1009b8374 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2b4>
1009b8340:     	cbz	x23, 0x1009b8388 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2c8>
1009b8344:     	mov	w8, #0x21               ; =33
1009b8348:     	str	w8, [x21, #0x28]
1009b834c:     	mov	x0, x20
1009b8350:     	mov	x1, x23
1009b8354:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1009b8358:     	mov	x22, x0
1009b835c:     	ldr	x8, [x23]
1009b8360:     	subs	x8, x8, #0x1
1009b8364:     	str	x8, [x23]
1009b8368:     	b.eq	0x1009b85e8 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x528>
1009b836c:     	cbnz	x22, 0x1009b85fc <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x53c>
1009b8370:     	b	0x1009b838c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2cc>
1009b8374:     	ldr	x8, [x22, #0x8]
1009b8378:     	ldr	x8, [x8, #0x30]
1009b837c:     	mov	x0, x22
1009b8380:     	blr	x8
1009b8384:     	cbnz	x23, 0x1009b8344 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x284>
1009b8388:     	mov	x22, #0x0               ; =0
1009b838c:     	ldr	q0, [x20, #0x60]
1009b8390:     	str	q0, [sp, #0x30]
1009b8394:     	ldr	x8, [x20, #0x70]
1009b8398:     	str	x8, [sp, #0x40]
1009b839c:     	stp	xzr, xzr, [x20, #0x68]
1009b83a0:     	str	xzr, [x20, #0x60]
1009b83a4:     	mov	w1, #0x21               ; =33
1009b83a8:     	ldr	x23, [sp, #0x40]
1009b83ac:     	cbz	x23, 0x1009b83e0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x320>
1009b83b0:     	ldr	x8, [x23, #0x18]
1009b83b4:     	cmp	x8, x21
1009b83b8:     	b.eq	0x1009b841c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x35c>
1009b83bc:     	mov	x0, x21
1009b83c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009b83c4:     	str	x23, [x0, #0x10]
1009b83c8:     	ldr	x8, [x23]
1009b83cc:     	add	x8, x8, #0x1
1009b83d0:     	str	x8, [x23]
1009b83d4:     	ldr	x8, [sp, #0x40]
1009b83d8:     	cbnz	x8, 0x1009b83f0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x330>
1009b83dc:     	b	0x1009b8418 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x358>
1009b83e0:     	mov	x0, x21
1009b83e4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009b83e8:     	ldr	x8, [sp, #0x40]
1009b83ec:     	cbz	x8, 0x1009b8418 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x358>
1009b83f0:     	ldr	x9, [x8]
1009b83f4:     	subs	x9, x9, #0x1
1009b83f8:     	str	x9, [x8]
1009b83fc:     	b.ne	0x1009b8418 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x358>
1009b8400:     	ldr	x9, [x8, #0x8]
1009b8404:     	ldr	x9, [x9, #0x30]
1009b8408:     	mov	x23, x0
1009b840c:     	mov	x0, x8
1009b8410:     	blr	x9
1009b8414:     	mov	x0, x23
1009b8418:     	str	x0, [sp, #0x40]
1009b841c:     	stp	x19, x22, [sp]
1009b8420:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1009b8424:     	add	x1, x1, #0x9e6
1009b8428:     	mov	x0, x21
1009b842c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1009b8430:     	ldr	x0, [x24, #0x478]
1009b8434:     	cmp	x21, x0
1009b8438:     	b.ne	0x1009b845c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x39c>
1009b843c:     	ldr	x8, [x0]
1009b8440:     	subs	x8, x8, #0x1
1009b8444:     	str	x8, [x0]
1009b8448:     	b.ne	0x1009b8458 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x398>
1009b844c:     	ldr	x8, [x0, #0x8]
1009b8450:     	ldr	x8, [x8, #0x30]
1009b8454:     	blr	x8
1009b8458:     	str	xzr, [x24, #0x478]
1009b845c:     	ldr	x8, [x20, #0x38]
1009b8460:     	ldr	x9, [x8, #0x8]
1009b8464:     	ldp	x21, x9, [x9, #0x28]
1009b8468:     	str	x9, [x8, #0x8]
1009b846c:     	mov	w8, #-0x1               ; =-1
1009b8470:     	str	w8, [x21, #0x40]
1009b8474:     	ldr	x0, [x21, #0x10]
1009b8478:     	cbz	x0, 0x1009b8490 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x3d0>
1009b847c:     	str	xzr, [x21, #0x10]
1009b8480:     	ldr	x8, [x0]
1009b8484:     	subs	x8, x8, #0x1
1009b8488:     	str	x8, [x0]
1009b848c:     	b.eq	0x1009b85c8 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x508>
1009b8490:     	ldr	x8, [x21]
1009b8494:     	subs	x8, x8, #0x1
1009b8498:     	str	x8, [x21]
1009b849c:     	b.ne	0x1009b84b0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x3f0>
1009b84a0:     	ldr	x8, [x21, #0x8]
1009b84a4:     	ldr	x8, [x8, #0x30]
1009b84a8:     	mov	x0, x21
1009b84ac:     	blr	x8
1009b84b0:     	str	xzr, [x21, #0x88]
1009b84b4:     	ldr	q0, [sp, #0x30]
1009b84b8:     	str	q0, [sp, #0x10]
1009b84bc:     	ldr	x8, [sp, #0x40]
1009b84c0:     	str	x8, [sp, #0x20]
1009b84c4:     	stp	xzr, xzr, [sp, #0x30]
1009b84c8:     	str	xzr, [sp, #0x40]
1009b84cc:     	cbz	x22, 0x1009b84f0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x430>
1009b84d0:     	ldr	x8, [x22]
1009b84d4:     	subs	x8, x8, #0x1
1009b84d8:     	str	x8, [x22]
1009b84dc:     	b.ne	0x1009b84f0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x430>
1009b84e0:     	ldr	x8, [x22, #0x8]
1009b84e4:     	ldr	x8, [x8, #0x30]
1009b84e8:     	mov	x0, x22
1009b84ec:     	blr	x8
1009b84f0:     	ldr	q0, [sp, #0x10]
1009b84f4:     	str	q0, [sp, #0x30]
1009b84f8:     	ldr	x8, [sp, #0x20]
1009b84fc:     	str	x8, [sp, #0x40]
1009b8500:     	ldr	x8, [x19]
1009b8504:     	subs	x8, x8, #0x1
1009b8508:     	str	x8, [x19]
1009b850c:     	b.ne	0x1009b8520 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x460>
1009b8510:     	ldr	x8, [x19, #0x8]
1009b8514:     	ldr	x8, [x8, #0x30]
1009b8518:     	mov	x0, x19
1009b851c:     	blr	x8
1009b8520:     	ldr	x8, [sp, #0x40]
1009b8524:     	ldp	x0, x21, [x20, #0x60]
1009b8528:     	ldr	x19, [x20, #0x70]
1009b852c:     	ldr	q0, [sp, #0x30]
1009b8530:     	str	q0, [x20, #0x60]
1009b8534:     	str	x8, [x20, #0x70]
1009b8538:     	cbz	x0, 0x1009b8558 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x498>
1009b853c:     	ldr	x8, [x0]
1009b8540:     	subs	x8, x8, #0x1
1009b8544:     	str	x8, [x0]
1009b8548:     	b.ne	0x1009b8558 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x498>
1009b854c:     	ldr	x8, [x0, #0x8]
1009b8550:     	ldr	x8, [x8, #0x30]
1009b8554:     	blr	x8
1009b8558:     	cbz	x21, 0x1009b857c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x4bc>
1009b855c:     	ldr	x8, [x21]
1009b8560:     	subs	x8, x8, #0x1
1009b8564:     	str	x8, [x21]
1009b8568:     	b.ne	0x1009b857c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x4bc>
1009b856c:     	ldr	x8, [x21, #0x8]
1009b8570:     	ldr	x8, [x8, #0x30]
1009b8574:     	mov	x0, x21
1009b8578:     	blr	x8
1009b857c:     	mov	x0, #0x0                ; =0
1009b8580:     	cbz	x19, 0x1009b85ac <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x4ec>
1009b8584:     	ldr	x8, [x19]
1009b8588:     	subs	x8, x8, #0x1
1009b858c:     	str	x8, [x19]
1009b8590:     	b.ne	0x1009b85ac <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x4ec>
1009b8594:     	ldr	x8, [x19, #0x8]
1009b8598:     	ldr	x8, [x8, #0x30]
1009b859c:     	mov	x20, x0
1009b85a0:     	mov	x0, x19
1009b85a4:     	blr	x8
1009b85a8:     	mov	x0, x20
1009b85ac:     	ldp	x29, x30, [sp, #0x90]
1009b85b0:     	ldp	x20, x19, [sp, #0x80]
1009b85b4:     	ldp	x22, x21, [sp, #0x70]
1009b85b8:     	ldp	x24, x23, [sp, #0x60]
1009b85bc:     	ldp	x26, x25, [sp, #0x50]
1009b85c0:     	add	sp, sp, #0xa0
1009b85c4:     	ret
1009b85c8:     	ldr	x8, [x0, #0x8]
1009b85cc:     	ldr	x8, [x8, #0x30]
1009b85d0:     	blr	x8
1009b85d4:     	ldr	x8, [x21]
1009b85d8:     	subs	x8, x8, #0x1
1009b85dc:     	str	x8, [x21]
1009b85e0:     	b.ne	0x1009b84b0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x3f0>
1009b85e4:     	b	0x1009b84a0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x3e0>
1009b85e8:     	ldr	x8, [x23, #0x8]
1009b85ec:     	ldr	x8, [x8, #0x30]
1009b85f0:     	mov	x0, x23
1009b85f4:     	blr	x8
1009b85f8:     	cbz	x22, 0x1009b838c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2cc>
1009b85fc:     	cmp	x22, x25
1009b8600:     	b.eq	0x1009b8684 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x5c4>
1009b8604:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b8608:     	ldr	x8, [x8, #0x380]
1009b860c:     	cmp	x22, x8
1009b8610:     	b.eq	0x1009b884c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x78c>
1009b8614:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b8618:     	ldr	x8, [x8, #0x388]
1009b861c:     	cmp	x22, x8
1009b8620:     	b.eq	0x1009b884c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x78c>
1009b8624:     	ldr	x8, [x22, #0x8]
1009b8628:     	ldr	x9, [x8, #0x60]
1009b862c:     	cbz	x9, 0x1009b8648 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x588>
1009b8630:     	ldr	x9, [x9, #0x48]
1009b8634:     	cbz	x9, 0x1009b8648 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x588>
1009b8638:     	mov	x0, x22
1009b863c:     	blr	x9
1009b8640:     	sxtw	x0, w0
1009b8644:     	b	0x1009b867c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x5bc>
1009b8648:     	ldr	x9, [x8, #0x70]
1009b864c:     	cbz	x9, 0x1009b8664 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x5a4>
1009b8650:     	ldr	x9, [x9]
1009b8654:     	cbz	x9, 0x1009b8664 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x5a4>
1009b8658:     	mov	x0, x22
1009b865c:     	blr	x9
1009b8660:     	b	0x1009b867c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x5bc>
1009b8664:     	ldr	x8, [x8, #0x68]
1009b8668:     	cbz	x8, 0x1009b8684 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x5c4>
1009b866c:     	ldr	x8, [x8]
1009b8670:     	cbz	x8, 0x1009b8684 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x5c4>
1009b8674:     	mov	x0, x22
1009b8678:     	blr	x8
1009b867c:     	cmp	x0, #0x0
1009b8680:     	b.le	0x1009b8828 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x768>
1009b8684:     	adrp	x25, 0x1025d1000 <_global_constants+0x88>
1009b8688:     	ldr	x0, [x25, #0xbd8]
1009b868c:     	ldr	x23, [x0, #0x20]
1009b8690:     	ldrb	w8, [x23, #0xa]
1009b8694:     	cbz	w8, 0x1009b8908 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x848>
1009b8698:     	ldr	w8, [x23, #0xc]
1009b869c:     	cbnz	w8, 0x1009b86b4 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x5f4>
1009b86a0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1009b86a4:     	ldr	w8, [x9, #0xc3c]
1009b86a8:     	add	w10, w8, #0x1
1009b86ac:     	str	w10, [x9, #0xc3c]
1009b86b0:     	str	w8, [x23, #0xc]
1009b86b4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1009b86b8:     	ldr	w10, [x9, #0xc38]
1009b86bc:     	cmp	w8, w10
1009b86c0:     	b.ne	0x1009b86d0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x610>
1009b86c4:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b86c8:     	ldr	x0, [x8, #0x480]
1009b86cc:     	b	0x1009b86f0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x630>
1009b86d0:     	str	w8, [x9, #0xc38]
1009b86d4:     	adrp	x26, 0x10260d000 <_mod_consts+0xd38>
1009b86d8:     	add	x26, x26, #0x480
1009b86dc:     	ldr	x1, [x26, #0x38]
1009b86e0:     	ldr	x2, [x1, #0x18]
1009b86e4:     	mov	x0, x23
1009b86e8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1009b86ec:     	str	x0, [x26]
1009b86f0:     	tbnz	x0, #0x3f, 0x1009b8948 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x888>
1009b86f4:     	ldrb	w8, [x23, #0x9]
1009b86f8:     	mov	w9, #0x1                ; =1
1009b86fc:     	lsl	x8, x9, x8
1009b8700:     	add	x8, x23, x8
1009b8704:     	add	x8, x8, #0x20
1009b8708:     	add	x9, x8, x0, lsl #4
1009b870c:     	ldr	x0, [x9, #0x8]
1009b8710:     	cbz	x0, 0x1009b8918 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x858>
1009b8714:     	mov	x1, x22
1009b8718:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1009b871c:     	cmp	w0, #0x1
1009b8720:     	b.eq	0x1009b874c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x68c>
1009b8724:     	cmn	w0, #0x1
1009b8728:     	b.ne	0x1009b8770 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x6b0>
1009b872c:     	ldr	q0, [x20, #0x60]
1009b8730:     	str	q0, [sp, #0x30]
1009b8734:     	ldr	x8, [x20, #0x70]
1009b8738:     	str	x8, [sp, #0x40]
1009b873c:     	stp	xzr, xzr, [x20, #0x68]
1009b8740:     	str	xzr, [x20, #0x60]
1009b8744:     	mov	w1, #0x24               ; =36
1009b8748:     	b	0x1009b83a8 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2e8>
1009b874c:     	bl	0x1009b8b8c <_module_var_accessor_backend$services$custom_provider_model_family$SEEDANCE2_CUSTOM_PROVIDER_FAMILY>
1009b8750:     	cbnz	x0, 0x1009b8858 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x798>
1009b8754:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b8758:     	ldr	x2, [x8, #0x4c0]
1009b875c:     	add	x1, sp, #0x30
1009b8760:     	mov	x0, x20
1009b8764:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1009b8768:     	mov	w1, #0x25               ; =37
1009b876c:     	b	0x1009b83a8 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2e8>
1009b8770:     	ldr	x0, [x25, #0xbd8]
1009b8774:     	ldr	x23, [x0, #0x20]
1009b8778:     	ldrb	w8, [x23, #0xa]
1009b877c:     	cbz	w8, 0x1009b8964 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x8a4>
1009b8780:     	ldr	w8, [x23, #0xc]
1009b8784:     	cbnz	w8, 0x1009b879c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x6dc>
1009b8788:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1009b878c:     	ldr	w8, [x9, #0xc3c]
1009b8790:     	add	w10, w8, #0x1
1009b8794:     	str	w10, [x9, #0xc3c]
1009b8798:     	str	w8, [x23, #0xc]
1009b879c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1009b87a0:     	ldr	w10, [x9, #0xc44]
1009b87a4:     	cmp	w8, w10
1009b87a8:     	b.ne	0x1009b87b8 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x6f8>
1009b87ac:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b87b0:     	ldr	x0, [x8, #0x490]
1009b87b4:     	b	0x1009b87d8 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x718>
1009b87b8:     	str	w8, [x9, #0xc44]
1009b87bc:     	adrp	x25, 0x10260d000 <_mod_consts+0xd38>
1009b87c0:     	add	x25, x25, #0x490
1009b87c4:     	ldr	x1, [x25, #0x38]
1009b87c8:     	ldr	x2, [x1, #0x18]
1009b87cc:     	mov	x0, x23
1009b87d0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1009b87d4:     	str	x0, [x25]
1009b87d8:     	tbnz	x0, #0x3f, 0x1009b8978 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x8b8>
1009b87dc:     	ldrb	w8, [x23, #0x9]
1009b87e0:     	mov	w9, #0x1                ; =1
1009b87e4:     	lsl	x8, x9, x8
1009b87e8:     	add	x8, x23, x8
1009b87ec:     	add	x25, x8, #0x20
1009b87f0:     	add	x8, x25, x0, lsl #4
1009b87f4:     	ldr	x1, [x8, #0x8]
1009b87f8:     	cbnz	x1, 0x1009b8998 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x8d8>
1009b87fc:     	adrp	x26, 0x10260d000 <_mod_consts+0xd38>
1009b8800:     	add	x26, x26, #0x490
1009b8804:     	ldr	x1, [x26, #0x38]
1009b8808:     	ldr	x2, [x1, #0x18]
1009b880c:     	mov	x0, x23
1009b8810:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1009b8814:     	str	x0, [x26]
1009b8818:     	tbnz	x0, #0x3f, 0x1009b8978 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x8b8>
1009b881c:     	add	x8, x25, x0, lsl #4
1009b8820:     	ldr	x1, [x8, #0x8]
1009b8824:     	b	0x1009b8974 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x8b4>
1009b8828:     	cbz	x0, 0x1009b884c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x78c>
1009b882c:     	ldr	q0, [x20, #0x60]
1009b8830:     	str	q0, [sp, #0x30]
1009b8834:     	ldr	x8, [x20, #0x70]
1009b8838:     	str	x8, [sp, #0x40]
1009b883c:     	stp	xzr, xzr, [x20, #0x68]
1009b8840:     	str	xzr, [x20, #0x60]
1009b8844:     	mov	w1, #0x22               ; =34
1009b8848:     	b	0x1009b83a8 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2e8>
1009b884c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1009b8850:     	add	x8, x8, #0xf78
1009b8854:     	ldr	x0, [x8, #0x48]
1009b8858:     	ldr	x8, [x0]
1009b885c:     	add	x8, x8, #0x1
1009b8860:     	str	x8, [x0]
1009b8864:     	ldr	x8, [x20, #0x38]
1009b8868:     	ldr	x9, [x8, #0x8]
1009b886c:     	ldp	x20, x9, [x9, #0x28]
1009b8870:     	str	x9, [x8, #0x8]
1009b8874:     	mov	w8, #-0x1               ; =-1
1009b8878:     	str	w8, [x20, #0x40]
1009b887c:     	ldr	x8, [x20, #0x10]
1009b8880:     	cbz	x8, 0x1009b88b0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x7f0>
1009b8884:     	str	xzr, [x20, #0x10]
1009b8888:     	ldr	x9, [x8]
1009b888c:     	subs	x9, x9, #0x1
1009b8890:     	str	x9, [x8]
1009b8894:     	b.ne	0x1009b88b0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x7f0>
1009b8898:     	ldr	x9, [x8, #0x8]
1009b889c:     	ldr	x9, [x9, #0x30]
1009b88a0:     	mov	x21, x0
1009b88a4:     	mov	x0, x8
1009b88a8:     	blr	x9
1009b88ac:     	mov	x0, x21
1009b88b0:     	ldr	x8, [x20]
1009b88b4:     	subs	x8, x8, #0x1
1009b88b8:     	str	x8, [x20]
1009b88bc:     	b.ne	0x1009b88d8 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x818>
1009b88c0:     	ldr	x8, [x20, #0x8]
1009b88c4:     	ldr	x8, [x8, #0x30]
1009b88c8:     	mov	x21, x0
1009b88cc:     	mov	x0, x20
1009b88d0:     	blr	x8
1009b88d4:     	mov	x0, x21
1009b88d8:     	str	xzr, [x20, #0x88]
1009b88dc:     	ldr	x8, [x22]
1009b88e0:     	subs	x8, x8, #0x1
1009b88e4:     	str	x8, [x22]
1009b88e8:     	b.ne	0x1009b8584 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x4c4>
1009b88ec:     	ldr	x8, [x22, #0x8]
1009b88f0:     	ldr	x8, [x8, #0x30]
1009b88f4:     	mov	x20, x0
1009b88f8:     	mov	x0, x22
1009b88fc:     	blr	x8
1009b8900:     	mov	x0, x20
1009b8904:     	b	0x1009b8584 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x4c4>
1009b8908:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b890c:     	ldr	x1, [x8, #0x4b8]
1009b8910:     	bl	0x1009b7e74 <_GET_STRING_DICT_VALUE>
1009b8914:     	b	0x1009b8944 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x884>
1009b8918:     	adrp	x26, 0x10260d000 <_mod_consts+0xd38>
1009b891c:     	add	x26, x26, #0x480
1009b8920:     	ldr	x1, [x26, #0x38]
1009b8924:     	ldr	x2, [x1, #0x18]
1009b8928:     	mov	x0, x23
1009b892c:     	mov	x23, x8
1009b8930:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1009b8934:     	str	x0, [x26]
1009b8938:     	tbnz	x0, #0x3f, 0x1009b8948 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x888>
1009b893c:     	add	x8, x23, x0, lsl #4
1009b8940:     	ldr	x0, [x8, #0x8]
1009b8944:     	cbnz	x0, 0x1009b8714 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x654>
1009b8948:     	add	x1, sp, #0x30
1009b894c:     	add	x2, sp, #0x10
1009b8950:     	mov	x0, x20
1009b8954:     	bl	0x1024ad220 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family.cold.1>
1009b8958:     	tbnz	w0, #0x0, 0x1009b8744 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x684>
1009b895c:     	ldr	x0, [sp, #0x10]
1009b8960:     	b	0x1009b8714 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x654>
1009b8964:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b8968:     	ldr	x1, [x8, #0x4c8]
1009b896c:     	bl	0x1009b7e74 <_GET_STRING_DICT_VALUE>
1009b8970:     	mov	x1, x0
1009b8974:     	cbnz	x1, 0x1009b8998 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x8d8>
1009b8978:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1009b897c:     	add	x8, x8, #0x390
1009b8980:     	ldr	x0, [x8]
1009b8984:     	adrp	x23, 0x10260d000 <_mod_consts+0xd38>
1009b8988:     	ldr	x1, [x23, #0x4c8]
1009b898c:     	bl	0x1009b7e74 <_GET_STRING_DICT_VALUE>
1009b8990:     	mov	x1, x0
1009b8994:     	cbz	x0, 0x1009b8ab4 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x9f4>
1009b8998:     	mov	w8, #0x26               ; =38
1009b899c:     	str	w8, [x21, #0x28]
1009b89a0:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b89a4:     	ldr	x2, [x8, #0x4d0]
1009b89a8:     	mov	x0, x20
1009b89ac:     	mov	x3, x22
1009b89b0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1009b89b4:     	cbz	x0, 0x1009b8a18 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x958>
1009b89b8:     	mov	x23, x0
1009b89bc:     	bl	0x1009b8acc <_CHECK_IF_TRUE>
1009b89c0:     	cmn	w0, #0x1
1009b89c4:     	b.eq	0x1009b8a38 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x978>
1009b89c8:     	ldr	x8, [x23]
1009b89cc:     	subs	x8, x8, #0x1
1009b89d0:     	str	x8, [x23]
1009b89d4:     	b.ne	0x1009b89f0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x930>
1009b89d8:     	ldr	x8, [x23, #0x8]
1009b89dc:     	ldr	x8, [x8, #0x30]
1009b89e0:     	mov	x25, x0
1009b89e4:     	mov	x0, x23
1009b89e8:     	blr	x8
1009b89ec:     	mov	x0, x25
1009b89f0:     	cbz	w0, 0x1009b8a68 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x9a8>
1009b89f4:     	bl	0x1009b8b8c <_module_var_accessor_backend$services$custom_provider_model_family$SEEDANCE2_CUSTOM_PROVIDER_FAMILY>
1009b89f8:     	cbnz	x0, 0x1009b8858 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x798>
1009b89fc:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b8a00:     	ldr	x2, [x8, #0x4c0]
1009b8a04:     	add	x1, sp, #0x30
1009b8a08:     	mov	x0, x20
1009b8a0c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1009b8a10:     	mov	w1, #0x27               ; =39
1009b8a14:     	b	0x1009b83a8 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2e8>
1009b8a18:     	ldr	q0, [x20, #0x60]
1009b8a1c:     	str	q0, [sp, #0x30]
1009b8a20:     	ldr	x8, [x20, #0x70]
1009b8a24:     	str	x8, [sp, #0x40]
1009b8a28:     	stp	xzr, xzr, [x20, #0x68]
1009b8a2c:     	str	xzr, [x20, #0x60]
1009b8a30:     	mov	w1, #0x26               ; =38
1009b8a34:     	b	0x1009b83a8 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2e8>
1009b8a38:     	ldr	q0, [x20, #0x60]
1009b8a3c:     	str	q0, [sp, #0x30]
1009b8a40:     	ldr	x8, [x20, #0x70]
1009b8a44:     	str	x8, [sp, #0x40]
1009b8a48:     	stp	xzr, xzr, [x20, #0x68]
1009b8a4c:     	str	xzr, [x20, #0x60]
1009b8a50:     	ldr	x8, [x23]
1009b8a54:     	subs	x8, x8, #0x1
1009b8a58:     	str	x8, [x23]
1009b8a5c:     	b.eq	0x1009b8a9c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x9dc>
1009b8a60:     	mov	w1, #0x26               ; =38
1009b8a64:     	b	0x1009b83a8 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2e8>
1009b8a68:     	ldr	x0, [x20, #0x38]
1009b8a6c:     	bl	0x1009b8028 <_popFrameStack>
1009b8a70:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1009b8a74:     	add	x8, x8, #0xf78
1009b8a78:     	ldr	x0, [x8, #0x48]
1009b8a7c:     	ldr	x8, [x0]
1009b8a80:     	add	x8, x8, #0x1
1009b8a84:     	str	x8, [x0]
1009b8a88:     	ldr	x8, [x22]
1009b8a8c:     	subs	x8, x8, #0x1
1009b8a90:     	str	x8, [x22]
1009b8a94:     	b.ne	0x1009b8584 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x4c4>
1009b8a98:     	b	0x1009b88ec <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x82c>
1009b8a9c:     	ldr	x8, [x23, #0x8]
1009b8aa0:     	ldr	x8, [x8, #0x30]
1009b8aa4:     	mov	x0, x23
1009b8aa8:     	blr	x8
1009b8aac:     	mov	w1, #0x26               ; =38
1009b8ab0:     	b	0x1009b83a8 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2e8>
1009b8ab4:     	ldr	x2, [x23, #0x4c8]
1009b8ab8:     	add	x1, sp, #0x30
1009b8abc:     	mov	x0, x20
1009b8ac0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1009b8ac4:     	mov	w1, #0x26               ; =38
1009b8ac8:     	b	0x1009b83a8 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family+0x2e8>

00000001009b8cb0 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model>:
1009b8cb0:     	sub	sp, sp, #0x80
1009b8cb4:     	stp	x26, x25, [sp, #0x30]
1009b8cb8:     	stp	x24, x23, [sp, #0x40]
1009b8cbc:     	stp	x22, x21, [sp, #0x50]
1009b8cc0:     	stp	x20, x19, [sp, #0x60]
1009b8cc4:     	stp	x29, x30, [sp, #0x70]
1009b8cc8:     	add	x29, sp, #0x70
1009b8ccc:     	mov	x20, x0
1009b8cd0:     	ldr	x19, [x2]
1009b8cd4:     	stp	xzr, xzr, [sp, #0x10]
1009b8cd8:     	str	xzr, [sp, #0x20]
1009b8cdc:     	adrp	x24, 0x10260d000 <_mod_consts+0xd38>
1009b8ce0:     	ldr	x21, [x24, #0x498]
1009b8ce4:     	cbz	x21, 0x1009b8d24 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x74>
1009b8ce8:     	ldr	x8, [x21]
1009b8cec:     	cmp	x8, #0x2
1009b8cf0:     	b.lt	0x1009b8d00 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x50>
1009b8cf4:     	sub	x8, x8, #0x1
1009b8cf8:     	str	x8, [x21]
1009b8cfc:     	b	0x1009b8d24 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x74>
1009b8d00:     	ldr	x9, [x21, #0x10]
1009b8d04:     	cbz	x9, 0x1009b8d4c <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x9c>
1009b8d08:     	subs	x8, x8, #0x1
1009b8d0c:     	str	x8, [x21]
1009b8d10:     	b.ne	0x1009b8d24 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x74>
1009b8d14:     	ldr	x8, [x21, #0x8]
1009b8d18:     	ldr	x8, [x8, #0x30]
1009b8d1c:     	mov	x0, x21
1009b8d20:     	blr	x8
1009b8d24:     	adrp	x22, 0x10260d000 <_mod_consts+0xd38>
1009b8d28:     	add	x22, x22, #0x470
1009b8d2c:     	ldr	x1, [x22]
1009b8d30:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1009b8d34:     	ldr	x2, [x8, #0xbd0]
1009b8d38:     	mov	x0, x20
1009b8d3c:     	mov	w3, #0x8                ; =8
1009b8d40:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1009b8d44:     	mov	x21, x0
1009b8d48:     	str	x0, [x22, #0x28]
1009b8d4c:     	ldr	x9, [x20, #0x38]
1009b8d50:     	add	x10, x21, #0x58
1009b8d54:     	ldr	x8, [x9, #0x8]
1009b8d58:     	str	x8, [x21, #0x88]
1009b8d5c:     	str	x10, [x9, #0x8]
1009b8d60:     	cbz	x8, 0x1009b8dac <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0xfc>
1009b8d64:     	ldrb	w9, [x8, #0x45]
1009b8d68:     	cmp	w9, #0x1
1009b8d6c:     	b.eq	0x1009b8d8c <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0xdc>
1009b8d70:     	ldr	x9, [x8, #0x38]
1009b8d74:     	ldr	x10, [x8, #0x20]
1009b8d78:     	ldrsw	x11, [x10, #0xa8]
1009b8d7c:     	add	x10, x10, x11, lsl #1
1009b8d80:     	add	x10, x10, #0xb8
1009b8d84:     	cmp	x9, x10
1009b8d88:     	b.lo	0x1009b8dac <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0xfc>
1009b8d8c:     	ldr	x9, [x21, #0x80]
1009b8d90:     	cbz	x9, 0x1009b8dac <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0xfc>
1009b8d94:     	ldr	x8, [x8, #0x28]
1009b8d98:     	str	x8, [x9, #0x10]
1009b8d9c:     	cbz	x8, 0x1009b8dac <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0xfc>
1009b8da0:     	ldr	x9, [x8]
1009b8da4:     	add	x9, x9, #0x1
1009b8da8:     	str	x9, [x8]
1009b8dac:     	str	wzr, [x21, #0x40]
1009b8db0:     	ldr	x8, [x21]
1009b8db4:     	add	x8, x8, #0x1
1009b8db8:     	str	x8, [x21]
1009b8dbc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1009b8dc0:     	ldr	x0, [x8, #0xbd8]
1009b8dc4:     	ldr	x22, [x0, #0x20]
1009b8dc8:     	ldrb	w8, [x22, #0xa]
1009b8dcc:     	cbz	w8, 0x1009b917c <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x4cc>
1009b8dd0:     	ldr	w8, [x22, #0xc]
1009b8dd4:     	cbz	w8, 0x1009b8df8 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x148>
1009b8dd8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1009b8ddc:     	ldr	w10, [x9, #0xc48]
1009b8de0:     	cmp	w8, w10
1009b8de4:     	b.ne	0x1009b8e1c <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x16c>
1009b8de8:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b8dec:     	ldr	x0, [x8, #0x4a0]
1009b8df0:     	tbz	x0, #0x3f, 0x1009b8e40 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x190>
1009b8df4:     	b	0x1009b91bc <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x50c>
1009b8df8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1009b8dfc:     	ldr	w8, [x9, #0xc3c]
1009b8e00:     	add	w10, w8, #0x1
1009b8e04:     	str	w10, [x9, #0xc3c]
1009b8e08:     	str	w8, [x22, #0xc]
1009b8e0c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1009b8e10:     	ldr	w10, [x9, #0xc48]
1009b8e14:     	cmp	w8, w10
1009b8e18:     	b.eq	0x1009b8de8 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x138>
1009b8e1c:     	str	w8, [x9, #0xc48]
1009b8e20:     	adrp	x23, 0x10260d000 <_mod_consts+0xd38>
1009b8e24:     	add	x23, x23, #0x4a0
1009b8e28:     	ldr	x1, [x23, #0x38]
1009b8e2c:     	ldr	x2, [x1, #0x18]
1009b8e30:     	mov	x0, x22
1009b8e34:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1009b8e38:     	str	x0, [x23]
1009b8e3c:     	tbnz	x0, #0x3f, 0x1009b91bc <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x50c>
1009b8e40:     	ldrb	w8, [x22, #0x9]
1009b8e44:     	mov	w9, #0x1                ; =1
1009b8e48:     	lsl	x8, x9, x8
1009b8e4c:     	add	x8, x22, x8
1009b8e50:     	add	x23, x8, #0x20
1009b8e54:     	add	x8, x23, x0, lsl #4
1009b8e58:     	ldr	x1, [x8, #0x8]
1009b8e5c:     	cbz	x1, 0x1009b9190 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x4e0>
1009b8e60:     	mov	w8, #0x2d               ; =45
1009b8e64:     	str	w8, [x21, #0x28]
1009b8e68:     	mov	x0, x20
1009b8e6c:     	mov	x2, x19
1009b8e70:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1009b8e74:     	cbz	x0, 0x1009b8f04 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x254>
1009b8e78:     	mov	x23, x0
1009b8e7c:     	bl	0x1009b8b8c <_module_var_accessor_backend$services$custom_provider_model_family$SEEDANCE2_CUSTOM_PROVIDER_FAMILY>
1009b8e80:     	cbz	x0, 0x1009b91d8 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x528>
1009b8e84:     	mov	x1, x0
1009b8e88:     	mov	x0, x23
1009b8e8c:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
1009b8e90:     	mov	x22, x0
1009b8e94:     	ldr	x8, [x23]
1009b8e98:     	subs	x8, x8, #0x1
1009b8e9c:     	str	x8, [x23]
1009b8ea0:     	b.eq	0x1009b8f58 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x2a8>
1009b8ea4:     	cbz	x22, 0x1009b8f6c <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x2bc>
1009b8ea8:     	ldr	x8, [x20, #0x38]
1009b8eac:     	ldr	x9, [x8, #0x8]
1009b8eb0:     	ldp	x20, x9, [x9, #0x28]
1009b8eb4:     	str	x9, [x8, #0x8]
1009b8eb8:     	mov	w8, #-0x1               ; =-1
1009b8ebc:     	str	w8, [x20, #0x40]
1009b8ec0:     	ldr	x0, [x20, #0x10]
1009b8ec4:     	cbz	x0, 0x1009b8edc <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x22c>
1009b8ec8:     	str	xzr, [x20, #0x10]
1009b8ecc:     	ldr	x8, [x0]
1009b8ed0:     	subs	x8, x8, #0x1
1009b8ed4:     	str	x8, [x0]
1009b8ed8:     	b.eq	0x1009b915c <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x4ac>
1009b8edc:     	ldr	x8, [x20]
1009b8ee0:     	subs	x8, x8, #0x1
1009b8ee4:     	str	x8, [x20]
1009b8ee8:     	b.ne	0x1009b8efc <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x24c>
1009b8eec:     	ldr	x8, [x20, #0x8]
1009b8ef0:     	ldr	x8, [x8, #0x30]
1009b8ef4:     	mov	x0, x20
1009b8ef8:     	blr	x8
1009b8efc:     	str	xzr, [x20, #0x88]
1009b8f00:     	b	0x1009b90c8 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x418>
1009b8f04:     	ldr	q0, [x20, #0x60]
1009b8f08:     	str	q0, [sp, #0x10]
1009b8f0c:     	ldr	x8, [x20, #0x70]
1009b8f10:     	str	x8, [sp, #0x20]
1009b8f14:     	stp	xzr, xzr, [x20, #0x68]
1009b8f18:     	str	xzr, [x20, #0x60]
1009b8f1c:     	mov	w1, #0x2d               ; =45
1009b8f20:     	ldr	x22, [sp, #0x20]
1009b8f24:     	cbz	x22, 0x1009b8f90 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x2e0>
1009b8f28:     	ldr	x8, [x22, #0x18]
1009b8f2c:     	cmp	x8, x21
1009b8f30:     	b.eq	0x1009b8fcc <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x31c>
1009b8f34:     	mov	x0, x21
1009b8f38:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009b8f3c:     	str	x22, [x0, #0x10]
1009b8f40:     	ldr	x8, [x22]
1009b8f44:     	add	x8, x8, #0x1
1009b8f48:     	str	x8, [x22]
1009b8f4c:     	ldr	x8, [sp, #0x20]
1009b8f50:     	cbnz	x8, 0x1009b8fa0 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x2f0>
1009b8f54:     	b	0x1009b8fc8 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x318>
1009b8f58:     	ldr	x8, [x23, #0x8]
1009b8f5c:     	ldr	x8, [x8, #0x30]
1009b8f60:     	mov	x0, x23
1009b8f64:     	blr	x8
1009b8f68:     	cbnz	x22, 0x1009b8ea8 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x1f8>
1009b8f6c:     	ldr	q0, [x20, #0x60]
1009b8f70:     	str	q0, [sp, #0x10]
1009b8f74:     	ldr	x8, [x20, #0x70]
1009b8f78:     	str	x8, [sp, #0x20]
1009b8f7c:     	stp	xzr, xzr, [x20, #0x68]
1009b8f80:     	str	xzr, [x20, #0x60]
1009b8f84:     	mov	w1, #0x2e               ; =46
1009b8f88:     	ldr	x22, [sp, #0x20]
1009b8f8c:     	cbnz	x22, 0x1009b8f28 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x278>
1009b8f90:     	mov	x0, x21
1009b8f94:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009b8f98:     	ldr	x8, [sp, #0x20]
1009b8f9c:     	cbz	x8, 0x1009b8fc8 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x318>
1009b8fa0:     	ldr	x9, [x8]
1009b8fa4:     	subs	x9, x9, #0x1
1009b8fa8:     	str	x9, [x8]
1009b8fac:     	b.ne	0x1009b8fc8 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x318>
1009b8fb0:     	ldr	x9, [x8, #0x8]
1009b8fb4:     	ldr	x9, [x9, #0x30]
1009b8fb8:     	mov	x22, x0
1009b8fbc:     	mov	x0, x8
1009b8fc0:     	blr	x9
1009b8fc4:     	mov	x0, x22
1009b8fc8:     	str	x0, [sp, #0x20]
1009b8fcc:     	str	x19, [sp]
1009b8fd0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1009b8fd4:     	add	x1, x1, #0xb26
1009b8fd8:     	mov	x0, x21
1009b8fdc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1009b8fe0:     	ldr	x0, [x24, #0x498]
1009b8fe4:     	cmp	x21, x0
1009b8fe8:     	b.ne	0x1009b900c <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x35c>
1009b8fec:     	ldr	x8, [x0]
1009b8ff0:     	subs	x8, x8, #0x1
1009b8ff4:     	str	x8, [x0]
1009b8ff8:     	b.ne	0x1009b9008 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x358>
1009b8ffc:     	ldr	x8, [x0, #0x8]
1009b9000:     	ldr	x8, [x8, #0x30]
1009b9004:     	blr	x8
1009b9008:     	str	xzr, [x24, #0x498]
1009b900c:     	ldr	x8, [x20, #0x38]
1009b9010:     	ldr	x9, [x8, #0x8]
1009b9014:     	ldp	x21, x9, [x9, #0x28]
1009b9018:     	str	x9, [x8, #0x8]
1009b901c:     	mov	w8, #-0x1               ; =-1
1009b9020:     	str	w8, [x21, #0x40]
1009b9024:     	ldr	x0, [x21, #0x10]
1009b9028:     	cbz	x0, 0x1009b9040 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x390>
1009b902c:     	str	xzr, [x21, #0x10]
1009b9030:     	ldr	x8, [x0]
1009b9034:     	subs	x8, x8, #0x1
1009b9038:     	str	x8, [x0]
1009b903c:     	b.eq	0x1009b9108 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x458>
1009b9040:     	ldr	x8, [x21]
1009b9044:     	subs	x8, x8, #0x1
1009b9048:     	str	x8, [x21]
1009b904c:     	b.eq	0x1009b9124 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x474>
1009b9050:     	str	xzr, [x21, #0x88]
1009b9054:     	ldr	x8, [x19]
1009b9058:     	subs	x8, x8, #0x1
1009b905c:     	str	x8, [x19]
1009b9060:     	b.eq	0x1009b9148 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x498>
1009b9064:     	ldr	x8, [sp, #0x20]
1009b9068:     	ldp	x0, x21, [x20, #0x60]
1009b906c:     	ldr	x19, [x20, #0x70]
1009b9070:     	ldr	q0, [sp, #0x10]
1009b9074:     	str	q0, [x20, #0x60]
1009b9078:     	str	x8, [x20, #0x70]
1009b907c:     	cbz	x0, 0x1009b909c <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x3ec>
1009b9080:     	ldr	x8, [x0]
1009b9084:     	subs	x8, x8, #0x1
1009b9088:     	str	x8, [x0]
1009b908c:     	b.ne	0x1009b909c <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x3ec>
1009b9090:     	ldr	x8, [x0, #0x8]
1009b9094:     	ldr	x8, [x8, #0x30]
1009b9098:     	blr	x8
1009b909c:     	cbz	x21, 0x1009b90c0 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x410>
1009b90a0:     	ldr	x8, [x21]
1009b90a4:     	subs	x8, x8, #0x1
1009b90a8:     	str	x8, [x21]
1009b90ac:     	b.ne	0x1009b90c0 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x410>
1009b90b0:     	ldr	x8, [x21, #0x8]
1009b90b4:     	ldr	x8, [x8, #0x30]
1009b90b8:     	mov	x0, x21
1009b90bc:     	blr	x8
1009b90c0:     	mov	x22, #0x0               ; =0
1009b90c4:     	cbz	x19, 0x1009b90e8 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x438>
1009b90c8:     	ldr	x8, [x19]
1009b90cc:     	subs	x8, x8, #0x1
1009b90d0:     	str	x8, [x19]
1009b90d4:     	b.ne	0x1009b90e8 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x438>
1009b90d8:     	ldr	x8, [x19, #0x8]
1009b90dc:     	ldr	x8, [x8, #0x30]
1009b90e0:     	mov	x0, x19
1009b90e4:     	blr	x8
1009b90e8:     	mov	x0, x22
1009b90ec:     	ldp	x29, x30, [sp, #0x70]
1009b90f0:     	ldp	x20, x19, [sp, #0x60]
1009b90f4:     	ldp	x22, x21, [sp, #0x50]
1009b90f8:     	ldp	x24, x23, [sp, #0x40]
1009b90fc:     	ldp	x26, x25, [sp, #0x30]
1009b9100:     	add	sp, sp, #0x80
1009b9104:     	ret
1009b9108:     	ldr	x8, [x0, #0x8]
1009b910c:     	ldr	x8, [x8, #0x30]
1009b9110:     	blr	x8
1009b9114:     	ldr	x8, [x21]
1009b9118:     	subs	x8, x8, #0x1
1009b911c:     	str	x8, [x21]
1009b9120:     	b.ne	0x1009b9050 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x3a0>
1009b9124:     	ldr	x8, [x21, #0x8]
1009b9128:     	ldr	x8, [x8, #0x30]
1009b912c:     	mov	x0, x21
1009b9130:     	blr	x8
1009b9134:     	str	xzr, [x21, #0x88]
1009b9138:     	ldr	x8, [x19]
1009b913c:     	subs	x8, x8, #0x1
1009b9140:     	str	x8, [x19]
1009b9144:     	b.ne	0x1009b9064 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x3b4>
1009b9148:     	ldr	x8, [x19, #0x8]
1009b914c:     	ldr	x8, [x8, #0x30]
1009b9150:     	mov	x0, x19
1009b9154:     	blr	x8
1009b9158:     	b	0x1009b9064 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x3b4>
1009b915c:     	ldr	x8, [x0, #0x8]
1009b9160:     	ldr	x8, [x8, #0x30]
1009b9164:     	blr	x8
1009b9168:     	ldr	x8, [x20]
1009b916c:     	subs	x8, x8, #0x1
1009b9170:     	str	x8, [x20]
1009b9174:     	b.ne	0x1009b8efc <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x24c>
1009b9178:     	b	0x1009b8eec <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x23c>
1009b917c:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b9180:     	ldr	x1, [x8, #0x4d8]
1009b9184:     	bl	0x1009b7e74 <_GET_STRING_DICT_VALUE>
1009b9188:     	mov	x1, x0
1009b918c:     	b	0x1009b91b8 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x508>
1009b9190:     	adrp	x25, 0x10260d000 <_mod_consts+0xd38>
1009b9194:     	add	x25, x25, #0x4a0
1009b9198:     	ldr	x1, [x25, #0x38]
1009b919c:     	ldr	x2, [x1, #0x18]
1009b91a0:     	mov	x0, x22
1009b91a4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1009b91a8:     	str	x0, [x25]
1009b91ac:     	tbnz	x0, #0x3f, 0x1009b91bc <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x50c>
1009b91b0:     	add	x8, x23, x0, lsl #4
1009b91b4:     	ldr	x1, [x8, #0x8]
1009b91b8:     	cbnz	x1, 0x1009b8e60 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x1b0>
1009b91bc:     	add	x1, sp, #0x10
1009b91c0:     	add	x2, sp, #0x28
1009b91c4:     	mov	x0, x20
1009b91c8:     	bl	0x1024ad2cc <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model.cold.1>
1009b91cc:     	tbnz	w0, #0x0, 0x1009b8f1c <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x26c>
1009b91d0:     	ldr	x1, [sp, #0x28]
1009b91d4:     	b	0x1009b8e60 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x1b0>
1009b91d8:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b91dc:     	ldr	x2, [x8, #0x4c0]
1009b91e0:     	add	x1, sp, #0x10
1009b91e4:     	mov	x0, x20
1009b91e8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1009b91ec:     	ldr	x8, [x23]
1009b91f0:     	subs	x8, x8, #0x1
1009b91f4:     	str	x8, [x23]
1009b91f8:     	b.ne	0x1009b8f84 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x2d4>
1009b91fc:     	ldr	x8, [x23, #0x8]
1009b9200:     	ldr	x8, [x8, #0x30]
1009b9204:     	mov	x0, x23
1009b9208:     	blr	x8
1009b920c:     	b	0x1009b8f84 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model+0x2d4>

00000001024ad220 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family.cold.1>:
1024ad220:     	sub	sp, sp, #0x50
1024ad224:     	stp	x24, x23, [sp, #0x10]
1024ad228:     	stp	x22, x21, [sp, #0x20]
1024ad22c:     	stp	x20, x19, [sp, #0x30]
1024ad230:     	stp	x29, x30, [sp, #0x40]
1024ad234:     	add	x29, sp, #0x40
1024ad238:     	mov	x21, x2
1024ad23c:     	mov	x19, x1
1024ad240:     	mov	x20, x0
1024ad244:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024ad248:     	add	x8, x8, #0x390
1024ad24c:     	ldr	x22, [x8]
1024ad250:     	adrp	x24, 0x10260d000 <_mod_consts+0xd38>
1024ad254:     	ldr	x23, [x24, #0x4b8]
1024ad258:     	ldr	x2, [x23, #0x18]
1024ad25c:     	cmn	x2, #0x1
1024ad260:     	b.ne	0x1024ad27c <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family.cold.1+0x5c>
1024ad264:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024ad268:     	ldr	x8, [x8, #0x2c0]
1024ad26c:     	ldr	x8, [x8, #0x78]
1024ad270:     	mov	x0, x23
1024ad274:     	blr	x8
1024ad278:     	mov	x2, x0
1024ad27c:     	ldr	x8, [x22, #0x20]
1024ad280:     	ldrb	w8, [x8, #0xa]
1024ad284:     	cbz	w8, 0x1024ad2c0 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family.cold.1+0xa0>
1024ad288:     	bl	0x1009b9230 <_OUTLINED_FUNCTION_2>
1024ad28c:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024ad290:     	ldr	x8, [sp, #0x8]
1024ad294:     	cbz	x8, 0x1024ad2ac <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family.cold.1+0x8c>
1024ad298:     	ldr	x8, [x8]
1024ad29c:     	str	x8, [x21]
1024ad2a0:     	cbz	x8, 0x1024ad2ac <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family.cold.1+0x8c>
1024ad2a4:     	mov	w0, #0x0                ; =0
1024ad2a8:     	b	0x1024ad2b8 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family.cold.1+0x98>
1024ad2ac:     	ldr	x2, [x24, #0x4b8]
1024ad2b0:     	bl	0x1009b9254 <_OUTLINED_FUNCTION_4>
1024ad2b4:     	mov	w0, #0x1                ; =1
1024ad2b8:     	ldp	x29, x30, [sp, #0x40]
1024ad2bc:     	b	0x1009b9240 <_OUTLINED_FUNCTION_3>
1024ad2c0:     	bl	0x1009b9230 <_OUTLINED_FUNCTION_2>
1024ad2c4:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024ad2c8:     	b	0x1024ad290 <_impl_backend$services$custom_provider_model_family$$$function__1_classify_custom_provider_model_family.cold.1+0x70>

00000001024ad2cc <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model.cold.1>:
1024ad2cc:     	sub	sp, sp, #0x50
1024ad2d0:     	stp	x24, x23, [sp, #0x10]
1024ad2d4:     	stp	x22, x21, [sp, #0x20]
1024ad2d8:     	stp	x20, x19, [sp, #0x30]
1024ad2dc:     	stp	x29, x30, [sp, #0x40]
1024ad2e0:     	add	x29, sp, #0x40
1024ad2e4:     	mov	x21, x2
1024ad2e8:     	mov	x19, x1
1024ad2ec:     	mov	x20, x0
1024ad2f0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024ad2f4:     	add	x8, x8, #0x390
1024ad2f8:     	ldr	x22, [x8]
1024ad2fc:     	adrp	x24, 0x10260d000 <_mod_consts+0xd38>
1024ad300:     	ldr	x23, [x24, #0x4d8]
1024ad304:     	ldr	x2, [x23, #0x18]
1024ad308:     	cmn	x2, #0x1
1024ad30c:     	b.ne	0x1024ad328 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model.cold.1+0x5c>
1024ad310:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024ad314:     	ldr	x8, [x8, #0x2c0]
1024ad318:     	ldr	x8, [x8, #0x78]
1024ad31c:     	mov	x0, x23
1024ad320:     	blr	x8
1024ad324:     	mov	x2, x0
1024ad328:     	ldr	x8, [x22, #0x20]
1024ad32c:     	ldrb	w8, [x8, #0xa]
1024ad330:     	cbz	w8, 0x1024ad36c <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model.cold.1+0xa0>
1024ad334:     	bl	0x1009b9230 <_OUTLINED_FUNCTION_2>
1024ad338:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024ad33c:     	ldr	x8, [sp, #0x8]
1024ad340:     	cbz	x8, 0x1024ad358 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model.cold.1+0x8c>
1024ad344:     	ldr	x8, [x8]
1024ad348:     	str	x8, [x21]
1024ad34c:     	cbz	x8, 0x1024ad358 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model.cold.1+0x8c>
1024ad350:     	mov	w0, #0x0                ; =0
1024ad354:     	b	0x1024ad364 <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model.cold.1+0x98>
1024ad358:     	ldr	x2, [x24, #0x4d8]
1024ad35c:     	bl	0x1009b9254 <_OUTLINED_FUNCTION_4>
1024ad360:     	mov	w0, #0x1                ; =1
1024ad364:     	ldp	x29, x30, [sp, #0x40]
1024ad368:     	b	0x1009b9240 <_OUTLINED_FUNCTION_3>
1024ad36c:     	bl	0x1009b9230 <_OUTLINED_FUNCTION_2>
1024ad370:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024ad374:     	b	0x1024ad33c <_impl_backend$services$custom_provider_model_family$$$function__2_is_seedance2_custom_provider_model.cold.1+0x70>

