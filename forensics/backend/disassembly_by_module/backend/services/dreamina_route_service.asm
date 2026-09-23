; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.dreamina_route_service
; NOT original source code.

0000000100b2e044 <_impl_backend$services$dreamina_route_service$$$function__1___init__>:
100b2e044:     	sub	sp, sp, #0x90
100b2e048:     	stp	x28, x27, [sp, #0x30]
100b2e04c:     	stp	x26, x25, [sp, #0x40]
100b2e050:     	stp	x24, x23, [sp, #0x50]
100b2e054:     	stp	x22, x21, [sp, #0x60]
100b2e058:     	stp	x20, x19, [sp, #0x70]
100b2e05c:     	stp	x29, x30, [sp, #0x80]
100b2e060:     	add	x29, sp, #0x80
100b2e064:     	mov	x23, x0
100b2e068:     	ldp	x22, x21, [x2]
100b2e06c:     	ldp	x20, x19, [x2, #0x10]
100b2e070:     	adrp	x27, 0x102613000 <_mod_consts+0x22d0>
100b2e074:     	ldr	x24, [x27, #0xd30]
100b2e078:     	cbz	x24, 0x100b2e0b8 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x74>
100b2e07c:     	ldr	x8, [x24]
100b2e080:     	cmp	x8, #0x2
100b2e084:     	b.lt	0x100b2e094 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x50>
100b2e088:     	sub	x8, x8, #0x1
100b2e08c:     	str	x8, [x24]
100b2e090:     	b	0x100b2e0b8 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x74>
100b2e094:     	ldr	x9, [x24, #0x10]
100b2e098:     	cbz	x9, 0x100b2e0e0 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x9c>
100b2e09c:     	subs	x8, x8, #0x1
100b2e0a0:     	str	x8, [x24]
100b2e0a4:     	b.ne	0x100b2e0b8 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x74>
100b2e0a8:     	ldr	x8, [x24, #0x8]
100b2e0ac:     	ldr	x8, [x8, #0x30]
100b2e0b0:     	mov	x0, x24
100b2e0b4:     	blr	x8
100b2e0b8:     	adrp	x25, 0x102613000 <_mod_consts+0x22d0>
100b2e0bc:     	add	x25, x25, #0xcb8
100b2e0c0:     	ldr	x1, [x25]
100b2e0c4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100b2e0c8:     	ldr	x2, [x8, #0xc40]
100b2e0cc:     	mov	x0, x23
100b2e0d0:     	mov	w3, #0x20               ; =32
100b2e0d4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100b2e0d8:     	mov	x24, x0
100b2e0dc:     	str	x0, [x25, #0x78]
100b2e0e0:     	ldr	x9, [x23, #0x38]
100b2e0e4:     	add	x10, x24, #0x58
100b2e0e8:     	ldr	x8, [x9, #0x8]
100b2e0ec:     	str	x8, [x24, #0x88]
100b2e0f0:     	str	x10, [x9, #0x8]
100b2e0f4:     	cbz	x8, 0x100b2e140 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0xfc>
100b2e0f8:     	ldrb	w9, [x8, #0x45]
100b2e0fc:     	cmp	w9, #0x1
100b2e100:     	b.eq	0x100b2e120 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0xdc>
100b2e104:     	ldr	x9, [x8, #0x38]
100b2e108:     	ldr	x10, [x8, #0x20]
100b2e10c:     	ldrsw	x11, [x10, #0xa8]
100b2e110:     	add	x10, x10, x11, lsl #1
100b2e114:     	add	x10, x10, #0xb8
100b2e118:     	cmp	x9, x10
100b2e11c:     	b.lo	0x100b2e140 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0xfc>
100b2e120:     	ldr	x9, [x24, #0x80]
100b2e124:     	cbz	x9, 0x100b2e140 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0xfc>
100b2e128:     	ldr	x8, [x8, #0x28]
100b2e12c:     	str	x8, [x9, #0x10]
100b2e130:     	cbz	x8, 0x100b2e140 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0xfc>
100b2e134:     	ldr	x9, [x8]
100b2e138:     	add	x9, x9, #0x1
100b2e13c:     	str	x9, [x8]
100b2e140:     	str	wzr, [x24, #0x40]
100b2e144:     	ldr	x8, [x24]
100b2e148:     	add	x8, x8, #0x1
100b2e14c:     	str	x8, [x24]
100b2e150:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2e154:     	ldr	x2, [x8, #0xdb8]
100b2e158:     	mov	x0, x23
100b2e15c:     	mov	x1, x22
100b2e160:     	mov	x3, x21
100b2e164:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100b2e168:     	cbz	w0, 0x100b2e1e8 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x1a4>
100b2e16c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2e170:     	ldr	x2, [x8, #0xdc0]
100b2e174:     	mov	x0, x23
100b2e178:     	mov	x1, x22
100b2e17c:     	mov	x3, x20
100b2e180:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100b2e184:     	cbz	w0, 0x100b2e214 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x1d0>
100b2e188:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2e18c:     	ldr	x0, [x0, #0x3a0]
100b2e190:     	cmp	x19, x0
100b2e194:     	b.eq	0x100b2e290 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x24c>
100b2e198:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2e19c:     	ldr	x8, [x8, #0x380]
100b2e1a0:     	cmp	x19, x8
100b2e1a4:     	b.eq	0x100b2e284 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x240>
100b2e1a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2e1ac:     	ldr	x8, [x8, #0x388]
100b2e1b0:     	cmp	x19, x8
100b2e1b4:     	b.eq	0x100b2e284 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x240>
100b2e1b8:     	ldr	x8, [x19, #0x8]
100b2e1bc:     	ldr	x9, [x8, #0x60]
100b2e1c0:     	cbz	x9, 0x100b2e234 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x1f0>
100b2e1c4:     	ldr	x9, [x9, #0x48]
100b2e1c8:     	cbz	x9, 0x100b2e234 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x1f0>
100b2e1cc:     	mov	x0, x19
100b2e1d0:     	blr	x9
100b2e1d4:     	sxtw	x8, w0
100b2e1d8:     	mov	x0, x19
100b2e1dc:     	cmp	x8, #0x0
100b2e1e0:     	b.gt	0x100b2e290 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x24c>
100b2e1e4:     	b	0x100b2e280 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x23c>
100b2e1e8:     	mov	w1, #0xf                ; =15
100b2e1ec:     	ldr	q0, [x23, #0x60]
100b2e1f0:     	str	q0, [sp, #0x20]
100b2e1f4:     	ldr	x26, [x23, #0x70]
100b2e1f8:     	stp	xzr, xzr, [x23, #0x68]
100b2e1fc:     	str	xzr, [x23, #0x60]
100b2e200:     	cbnz	x26, 0x100b2e2e4 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x2a0>
100b2e204:     	mov	x0, x24
100b2e208:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b2e20c:     	mov	x25, x0
100b2e210:     	b	0x100b2e320 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x2dc>
100b2e214:     	mov	w1, #0x10               ; =16
100b2e218:     	ldr	q0, [x23, #0x60]
100b2e21c:     	str	q0, [sp, #0x20]
100b2e220:     	ldr	x26, [x23, #0x70]
100b2e224:     	stp	xzr, xzr, [x23, #0x68]
100b2e228:     	str	xzr, [x23, #0x60]
100b2e22c:     	cbnz	x26, 0x100b2e2e4 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x2a0>
100b2e230:     	b	0x100b2e204 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x1c0>
100b2e234:     	ldr	x9, [x8, #0x70]
100b2e238:     	cbz	x9, 0x100b2e250 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x20c>
100b2e23c:     	ldr	x9, [x9]
100b2e240:     	cbz	x9, 0x100b2e250 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x20c>
100b2e244:     	mov	x0, x19
100b2e248:     	blr	x9
100b2e24c:     	b	0x100b2e270 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x22c>
100b2e250:     	ldr	x8, [x8, #0x68]
100b2e254:     	mov	x0, x19
100b2e258:     	cbz	x8, 0x100b2e290 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x24c>
100b2e25c:     	ldr	x8, [x8]
100b2e260:     	mov	x0, x19
100b2e264:     	cbz	x8, 0x100b2e290 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x24c>
100b2e268:     	mov	x0, x19
100b2e26c:     	blr	x8
100b2e270:     	mov	x8, x0
100b2e274:     	mov	x0, x19
100b2e278:     	cmp	x8, #0x0
100b2e27c:     	b.gt	0x100b2e290 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x24c>
100b2e280:     	cbnz	x8, 0x100b2e6b4 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x670>
100b2e284:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b2e288:     	add	x8, x8, #0xf78
100b2e28c:     	ldr	x0, [x8, #0x48]
100b2e290:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b2e294:     	cbz	x0, 0x100b2e6b4 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x670>
100b2e298:     	mov	x25, x0
100b2e29c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2e2a0:     	ldr	x2, [x8, #0xdc8]
100b2e2a4:     	mov	x0, x23
100b2e2a8:     	mov	x1, x25
100b2e2ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b2e2b0:     	mov	x26, x0
100b2e2b4:     	ldr	x8, [x25]
100b2e2b8:     	subs	x8, x8, #0x1
100b2e2bc:     	str	x8, [x25]
100b2e2c0:     	b.eq	0x100b2e560 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x51c>
100b2e2c4:     	mov	w1, #0x11               ; =17
100b2e2c8:     	cbnz	x26, 0x100b2e578 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x534>
100b2e2cc:     	ldr	q0, [x23, #0x60]
100b2e2d0:     	str	q0, [sp, #0x20]
100b2e2d4:     	ldr	x26, [x23, #0x70]
100b2e2d8:     	stp	xzr, xzr, [x23, #0x68]
100b2e2dc:     	str	xzr, [x23, #0x60]
100b2e2e0:     	cbz	x26, 0x100b2e204 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x1c0>
100b2e2e4:     	ldr	x8, [x26, #0x18]
100b2e2e8:     	cmp	x8, x24
100b2e2ec:     	b.eq	0x100b2e31c <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x2d8>
100b2e2f0:     	mov	x0, x24
100b2e2f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b2e2f8:     	mov	x25, x0
100b2e2fc:     	str	x26, [x0, #0x10]
100b2e300:     	ldr	x8, [x26]
100b2e304:     	cbnz	x8, 0x100b2e320 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x2dc>
100b2e308:     	ldr	x8, [x26, #0x8]
100b2e30c:     	ldr	x8, [x8, #0x30]
100b2e310:     	mov	x0, x26
100b2e314:     	blr	x8
100b2e318:     	b	0x100b2e320 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x2dc>
100b2e31c:     	mov	x25, x26
100b2e320:     	stp	x20, x19, [sp, #0x10]
100b2e324:     	stp	x22, x21, [sp]
100b2e328:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100b2e32c:     	add	x1, x1, #0xc2b
100b2e330:     	mov	x0, x24
100b2e334:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100b2e338:     	ldr	x0, [x27, #0xd30]
100b2e33c:     	cmp	x24, x0
100b2e340:     	b.ne	0x100b2e364 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x320>
100b2e344:     	ldr	x8, [x0]
100b2e348:     	subs	x8, x8, #0x1
100b2e34c:     	str	x8, [x0]
100b2e350:     	b.ne	0x100b2e360 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x31c>
100b2e354:     	ldr	x8, [x0, #0x8]
100b2e358:     	ldr	x8, [x8, #0x30]
100b2e35c:     	blr	x8
100b2e360:     	str	xzr, [x27, #0xd30]
100b2e364:     	ldr	x8, [x23, #0x38]
100b2e368:     	ldr	x9, [x8, #0x8]
100b2e36c:     	ldp	x24, x9, [x9, #0x28]
100b2e370:     	str	x9, [x8, #0x8]
100b2e374:     	mov	w8, #-0x1               ; =-1
100b2e378:     	str	w8, [x24, #0x40]
100b2e37c:     	ldr	x0, [x24, #0x10]
100b2e380:     	cbz	x0, 0x100b2e398 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x354>
100b2e384:     	str	xzr, [x24, #0x10]
100b2e388:     	ldr	x8, [x0]
100b2e38c:     	subs	x8, x8, #0x1
100b2e390:     	str	x8, [x0]
100b2e394:     	b.eq	0x100b2e408 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x3c4>
100b2e398:     	ldr	x8, [x24]
100b2e39c:     	subs	x8, x8, #0x1
100b2e3a0:     	str	x8, [x24]
100b2e3a4:     	b.eq	0x100b2e424 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x3e0>
100b2e3a8:     	str	xzr, [x24, #0x88]
100b2e3ac:     	ldr	x8, [x22]
100b2e3b0:     	subs	x8, x8, #0x1
100b2e3b4:     	str	x8, [x22]
100b2e3b8:     	b.eq	0x100b2e448 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x404>
100b2e3bc:     	ldr	x8, [x21]
100b2e3c0:     	subs	x8, x8, #0x1
100b2e3c4:     	str	x8, [x21]
100b2e3c8:     	b.eq	0x100b2e468 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x424>
100b2e3cc:     	ldr	x8, [x20]
100b2e3d0:     	subs	x8, x8, #0x1
100b2e3d4:     	str	x8, [x20]
100b2e3d8:     	b.eq	0x100b2e488 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x444>
100b2e3dc:     	ldr	x8, [x19]
100b2e3e0:     	subs	x8, x8, #0x1
100b2e3e4:     	str	x8, [x19]
100b2e3e8:     	b.eq	0x100b2e4a8 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x464>
100b2e3ec:     	ldp	x0, x20, [x23, #0x60]
100b2e3f0:     	ldr	x19, [x23, #0x70]
100b2e3f4:     	ldr	q0, [sp, #0x20]
100b2e3f8:     	str	q0, [x23, #0x60]
100b2e3fc:     	str	x25, [x23, #0x70]
100b2e400:     	cbnz	x0, 0x100b2e4d0 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x48c>
100b2e404:     	b	0x100b2e4ec <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x4a8>
100b2e408:     	ldr	x8, [x0, #0x8]
100b2e40c:     	ldr	x8, [x8, #0x30]
100b2e410:     	blr	x8
100b2e414:     	ldr	x8, [x24]
100b2e418:     	subs	x8, x8, #0x1
100b2e41c:     	str	x8, [x24]
100b2e420:     	b.ne	0x100b2e3a8 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x364>
100b2e424:     	ldr	x8, [x24, #0x8]
100b2e428:     	ldr	x8, [x8, #0x30]
100b2e42c:     	mov	x0, x24
100b2e430:     	blr	x8
100b2e434:     	str	xzr, [x24, #0x88]
100b2e438:     	ldr	x8, [x22]
100b2e43c:     	subs	x8, x8, #0x1
100b2e440:     	str	x8, [x22]
100b2e444:     	b.ne	0x100b2e3bc <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x378>
100b2e448:     	ldr	x8, [x22, #0x8]
100b2e44c:     	ldr	x8, [x8, #0x30]
100b2e450:     	mov	x0, x22
100b2e454:     	blr	x8
100b2e458:     	ldr	x8, [x21]
100b2e45c:     	subs	x8, x8, #0x1
100b2e460:     	str	x8, [x21]
100b2e464:     	b.ne	0x100b2e3cc <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x388>
100b2e468:     	ldr	x8, [x21, #0x8]
100b2e46c:     	ldr	x8, [x8, #0x30]
100b2e470:     	mov	x0, x21
100b2e474:     	blr	x8
100b2e478:     	ldr	x8, [x20]
100b2e47c:     	subs	x8, x8, #0x1
100b2e480:     	str	x8, [x20]
100b2e484:     	b.ne	0x100b2e3dc <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x398>
100b2e488:     	ldr	x8, [x20, #0x8]
100b2e48c:     	ldr	x8, [x8, #0x30]
100b2e490:     	mov	x0, x20
100b2e494:     	blr	x8
100b2e498:     	ldr	x8, [x19]
100b2e49c:     	subs	x8, x8, #0x1
100b2e4a0:     	str	x8, [x19]
100b2e4a4:     	b.ne	0x100b2e3ec <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x3a8>
100b2e4a8:     	ldr	x8, [x19, #0x8]
100b2e4ac:     	ldr	x8, [x8, #0x30]
100b2e4b0:     	mov	x0, x19
100b2e4b4:     	blr	x8
100b2e4b8:     	ldp	x0, x20, [x23, #0x60]
100b2e4bc:     	ldr	x19, [x23, #0x70]
100b2e4c0:     	ldr	q0, [sp, #0x20]
100b2e4c4:     	str	q0, [x23, #0x60]
100b2e4c8:     	str	x25, [x23, #0x70]
100b2e4cc:     	cbz	x0, 0x100b2e4ec <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x4a8>
100b2e4d0:     	ldr	x8, [x0]
100b2e4d4:     	subs	x8, x8, #0x1
100b2e4d8:     	str	x8, [x0]
100b2e4dc:     	b.ne	0x100b2e4ec <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x4a8>
100b2e4e0:     	ldr	x8, [x0, #0x8]
100b2e4e4:     	ldr	x8, [x8, #0x30]
100b2e4e8:     	blr	x8
100b2e4ec:     	cbz	x20, 0x100b2e510 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x4cc>
100b2e4f0:     	ldr	x8, [x20]
100b2e4f4:     	subs	x8, x8, #0x1
100b2e4f8:     	str	x8, [x20]
100b2e4fc:     	b.ne	0x100b2e510 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x4cc>
100b2e500:     	ldr	x8, [x20, #0x8]
100b2e504:     	ldr	x8, [x8, #0x30]
100b2e508:     	mov	x0, x20
100b2e50c:     	blr	x8
100b2e510:     	mov	x0, #0x0                ; =0
100b2e514:     	cbz	x19, 0x100b2e540 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x4fc>
100b2e518:     	ldr	x8, [x19]
100b2e51c:     	subs	x8, x8, #0x1
100b2e520:     	str	x8, [x19]
100b2e524:     	b.ne	0x100b2e540 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x4fc>
100b2e528:     	ldr	x8, [x19, #0x8]
100b2e52c:     	ldr	x8, [x8, #0x30]
100b2e530:     	mov	x20, x0
100b2e534:     	mov	x0, x19
100b2e538:     	blr	x8
100b2e53c:     	mov	x0, x20
100b2e540:     	ldp	x29, x30, [sp, #0x80]
100b2e544:     	ldp	x20, x19, [sp, #0x70]
100b2e548:     	ldp	x22, x21, [sp, #0x60]
100b2e54c:     	ldp	x24, x23, [sp, #0x50]
100b2e550:     	ldp	x26, x25, [sp, #0x40]
100b2e554:     	ldp	x28, x27, [sp, #0x30]
100b2e558:     	add	sp, sp, #0x90
100b2e55c:     	ret
100b2e560:     	ldr	x8, [x25, #0x8]
100b2e564:     	ldr	x8, [x8, #0x30]
100b2e568:     	mov	x0, x25
100b2e56c:     	blr	x8
100b2e570:     	mov	w1, #0x11               ; =17
100b2e574:     	cbz	x26, 0x100b2e2cc <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x288>
100b2e578:     	str	w1, [x24, #0x28]
100b2e57c:     	mov	x0, x23
100b2e580:     	mov	x1, x26
100b2e584:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100b2e588:     	mov	x25, x0
100b2e58c:     	ldr	x8, [x26]
100b2e590:     	subs	x8, x8, #0x1
100b2e594:     	str	x8, [x26]
100b2e598:     	b.ne	0x100b2e5ac <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x568>
100b2e59c:     	ldr	x8, [x26, #0x8]
100b2e5a0:     	ldr	x8, [x8, #0x30]
100b2e5a4:     	mov	x0, x26
100b2e5a8:     	blr	x8
100b2e5ac:     	cbz	x25, 0x100b2e6d4 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x690>
100b2e5b0:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2e5b4:     	ldr	x2, [x8, #0xdd0]
100b2e5b8:     	mov	x0, x23
100b2e5bc:     	mov	x1, x22
100b2e5c0:     	mov	x3, x25
100b2e5c4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100b2e5c8:     	mov	x26, x0
100b2e5cc:     	ldr	x8, [x25]
100b2e5d0:     	subs	x8, x8, #0x1
100b2e5d4:     	str	x8, [x25]
100b2e5d8:     	b.ne	0x100b2e5ec <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x5a8>
100b2e5dc:     	ldr	x8, [x25, #0x8]
100b2e5e0:     	ldr	x8, [x8, #0x30]
100b2e5e4:     	mov	x0, x25
100b2e5e8:     	blr	x8
100b2e5ec:     	cbz	w26, 0x100b2e6b4 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x670>
100b2e5f0:     	ldr	x8, [x23, #0x38]
100b2e5f4:     	ldr	x9, [x8, #0x8]
100b2e5f8:     	ldp	x23, x9, [x9, #0x28]
100b2e5fc:     	str	x9, [x8, #0x8]
100b2e600:     	mov	w8, #-0x1               ; =-1
100b2e604:     	str	w8, [x23, #0x40]
100b2e608:     	ldr	x0, [x23, #0x10]
100b2e60c:     	cbz	x0, 0x100b2e630 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x5ec>
100b2e610:     	str	xzr, [x23, #0x10]
100b2e614:     	ldr	x8, [x0]
100b2e618:     	subs	x8, x8, #0x1
100b2e61c:     	str	x8, [x0]
100b2e620:     	b.ne	0x100b2e630 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x5ec>
100b2e624:     	ldr	x8, [x0, #0x8]
100b2e628:     	ldr	x8, [x8, #0x30]
100b2e62c:     	blr	x8
100b2e630:     	ldr	x8, [x23]
100b2e634:     	subs	x8, x8, #0x1
100b2e638:     	str	x8, [x23]
100b2e63c:     	b.ne	0x100b2e650 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x60c>
100b2e640:     	ldr	x8, [x23, #0x8]
100b2e644:     	ldr	x8, [x8, #0x30]
100b2e648:     	mov	x0, x23
100b2e64c:     	blr	x8
100b2e650:     	str	xzr, [x23, #0x88]
100b2e654:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2e658:     	ldr	x8, [x8, #0x388]
100b2e65c:     	ldr	x9, [x8]
100b2e660:     	add	x9, x9, #0x1
100b2e664:     	str	x9, [x8]
100b2e668:     	ldr	x8, [x22]
100b2e66c:     	subs	x8, x8, #0x1
100b2e670:     	str	x8, [x22]
100b2e674:     	b.eq	0x100b2e6f4 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x6b0>
100b2e678:     	ldr	x8, [x21]
100b2e67c:     	subs	x8, x8, #0x1
100b2e680:     	str	x8, [x21]
100b2e684:     	b.eq	0x100b2e714 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x6d0>
100b2e688:     	ldr	x8, [x20]
100b2e68c:     	subs	x8, x8, #0x1
100b2e690:     	str	x8, [x20]
100b2e694:     	b.eq	0x100b2e734 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x6f0>
100b2e698:     	ldr	x8, [x19]
100b2e69c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2e6a0:     	ldr	x0, [x0, #0x388]
100b2e6a4:     	subs	x8, x8, #0x1
100b2e6a8:     	str	x8, [x19]
100b2e6ac:     	b.ne	0x100b2e540 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x4fc>
100b2e6b0:     	b	0x100b2e528 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x4e4>
100b2e6b4:     	mov	w1, #0x11               ; =17
100b2e6b8:     	ldr	q0, [x23, #0x60]
100b2e6bc:     	str	q0, [sp, #0x20]
100b2e6c0:     	ldr	x26, [x23, #0x70]
100b2e6c4:     	stp	xzr, xzr, [x23, #0x68]
100b2e6c8:     	str	xzr, [x23, #0x60]
100b2e6cc:     	cbnz	x26, 0x100b2e2e4 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x2a0>
100b2e6d0:     	b	0x100b2e204 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x1c0>
100b2e6d4:     	mov	w1, #0x11               ; =17
100b2e6d8:     	ldr	q0, [x23, #0x60]
100b2e6dc:     	str	q0, [sp, #0x20]
100b2e6e0:     	ldr	x26, [x23, #0x70]
100b2e6e4:     	stp	xzr, xzr, [x23, #0x68]
100b2e6e8:     	str	xzr, [x23, #0x60]
100b2e6ec:     	cbnz	x26, 0x100b2e2e4 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x2a0>
100b2e6f0:     	b	0x100b2e204 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x1c0>
100b2e6f4:     	ldr	x8, [x22, #0x8]
100b2e6f8:     	ldr	x8, [x8, #0x30]
100b2e6fc:     	mov	x0, x22
100b2e700:     	blr	x8
100b2e704:     	ldr	x8, [x21]
100b2e708:     	subs	x8, x8, #0x1
100b2e70c:     	str	x8, [x21]
100b2e710:     	b.ne	0x100b2e688 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x644>
100b2e714:     	ldr	x8, [x21, #0x8]
100b2e718:     	ldr	x8, [x8, #0x30]
100b2e71c:     	mov	x0, x21
100b2e720:     	blr	x8
100b2e724:     	ldr	x8, [x20]
100b2e728:     	subs	x8, x8, #0x1
100b2e72c:     	str	x8, [x20]
100b2e730:     	b.ne	0x100b2e698 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x654>
100b2e734:     	ldr	x8, [x20, #0x8]
100b2e738:     	ldr	x8, [x8, #0x30]
100b2e73c:     	mov	x0, x20
100b2e740:     	blr	x8
100b2e744:     	b	0x100b2e698 <_impl_backend$services$dreamina_route_service$$$function__1___init__+0x654>

0000000100b2e808 <_impl_backend$services$dreamina_route_service$$$function__2__json_ok>:
100b2e808:     	stp	x24, x23, [sp, #-0x40]!
100b2e80c:     	stp	x22, x21, [sp, #0x10]
100b2e810:     	stp	x20, x19, [sp, #0x20]
100b2e814:     	stp	x29, x30, [sp, #0x30]
100b2e818:     	add	x29, sp, #0x30
100b2e81c:     	ldr	x19, [x2]
100b2e820:     	adrp	x23, 0x102613000 <_mod_consts+0x22d0>
100b2e824:     	add	x23, x23, #0xdd8
100b2e828:     	ldp	x21, x22, [x23]
100b2e82c:     	mov	w0, #0x2                ; =2
100b2e830:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100b2e834:     	mov	x20, x0
100b2e838:     	mov	x1, x21
100b2e83c:     	mov	x2, x22
100b2e840:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b2e844:     	ldr	x1, [x23, #0x10]
100b2e848:     	mov	x0, x20
100b2e84c:     	mov	x2, x19
100b2e850:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b2e854:     	ldr	x8, [x19]
100b2e858:     	subs	x8, x8, #0x1
100b2e85c:     	str	x8, [x19]
100b2e860:     	b.eq	0x100b2e87c <_impl_backend$services$dreamina_route_service$$$function__2__json_ok+0x74>
100b2e864:     	mov	x0, x20
100b2e868:     	ldp	x29, x30, [sp, #0x30]
100b2e86c:     	ldp	x20, x19, [sp, #0x20]
100b2e870:     	ldp	x22, x21, [sp, #0x10]
100b2e874:     	ldp	x24, x23, [sp], #0x40
100b2e878:     	ret
100b2e87c:     	ldr	x8, [x19, #0x8]
100b2e880:     	ldr	x8, [x8, #0x30]
100b2e884:     	mov	x0, x19
100b2e888:     	blr	x8
100b2e88c:     	mov	x0, x20
100b2e890:     	ldp	x29, x30, [sp, #0x30]
100b2e894:     	ldp	x20, x19, [sp, #0x20]
100b2e898:     	ldp	x22, x21, [sp, #0x10]
100b2e89c:     	ldp	x24, x23, [sp], #0x40
100b2e8a0:     	ret

0000000100b2e8a4 <_impl_backend$services$dreamina_route_service$$$function__3__json_err>:
100b2e8a4:     	sub	sp, sp, #0x80
100b2e8a8:     	stp	x28, x27, [sp, #0x20]
100b2e8ac:     	stp	x26, x25, [sp, #0x30]
100b2e8b0:     	stp	x24, x23, [sp, #0x40]
100b2e8b4:     	stp	x22, x21, [sp, #0x50]
100b2e8b8:     	stp	x20, x19, [sp, #0x60]
100b2e8bc:     	stp	x29, x30, [sp, #0x70]
100b2e8c0:     	add	x29, sp, #0x70
100b2e8c4:     	mov	x21, x0
100b2e8c8:     	ldp	x20, x19, [x2]
100b2e8cc:     	adrp	x26, 0x102613000 <_mod_consts+0x22d0>
100b2e8d0:     	ldr	x22, [x26, #0xd38]
100b2e8d4:     	cbz	x22, 0x100b2e914 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x70>
100b2e8d8:     	ldr	x8, [x22]
100b2e8dc:     	cmp	x8, #0x2
100b2e8e0:     	b.lt	0x100b2e8f0 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x4c>
100b2e8e4:     	sub	x8, x8, #0x1
100b2e8e8:     	str	x8, [x22]
100b2e8ec:     	b	0x100b2e914 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x70>
100b2e8f0:     	ldr	x9, [x22, #0x10]
100b2e8f4:     	cbz	x9, 0x100b2e93c <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x98>
100b2e8f8:     	subs	x8, x8, #0x1
100b2e8fc:     	str	x8, [x22]
100b2e900:     	b.ne	0x100b2e914 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x70>
100b2e904:     	ldr	x8, [x22, #0x8]
100b2e908:     	ldr	x8, [x8, #0x30]
100b2e90c:     	mov	x0, x22
100b2e910:     	blr	x8
100b2e914:     	adrp	x23, 0x102613000 <_mod_consts+0x22d0>
100b2e918:     	add	x23, x23, #0xcd0
100b2e91c:     	ldr	x1, [x23]
100b2e920:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100b2e924:     	ldr	x2, [x8, #0xc40]
100b2e928:     	mov	x0, x21
100b2e92c:     	mov	w3, #0x10               ; =16
100b2e930:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100b2e934:     	mov	x22, x0
100b2e938:     	str	x0, [x23, #0x68]
100b2e93c:     	ldr	x9, [x21, #0x38]
100b2e940:     	add	x10, x22, #0x58
100b2e944:     	ldr	x8, [x9, #0x8]
100b2e948:     	str	x8, [x22, #0x88]
100b2e94c:     	str	x10, [x9, #0x8]
100b2e950:     	cbz	x8, 0x100b2e99c <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0xf8>
100b2e954:     	ldrb	w9, [x8, #0x45]
100b2e958:     	cmp	w9, #0x1
100b2e95c:     	b.eq	0x100b2e97c <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0xd8>
100b2e960:     	ldr	x9, [x8, #0x38]
100b2e964:     	ldr	x10, [x8, #0x20]
100b2e968:     	ldrsw	x11, [x10, #0xa8]
100b2e96c:     	add	x10, x10, x11, lsl #1
100b2e970:     	add	x10, x10, #0xb8
100b2e974:     	cmp	x9, x10
100b2e978:     	b.lo	0x100b2e99c <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0xf8>
100b2e97c:     	ldr	x9, [x22, #0x80]
100b2e980:     	cbz	x9, 0x100b2e99c <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0xf8>
100b2e984:     	ldr	x8, [x8, #0x28]
100b2e988:     	str	x8, [x9, #0x10]
100b2e98c:     	cbz	x8, 0x100b2e99c <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0xf8>
100b2e990:     	ldr	x9, [x8]
100b2e994:     	add	x9, x9, #0x1
100b2e998:     	str	x9, [x8]
100b2e99c:     	str	wzr, [x22, #0x40]
100b2e9a0:     	ldr	x8, [x22]
100b2e9a4:     	add	x8, x8, #0x1
100b2e9a8:     	str	x8, [x22]
100b2e9ac:     	adrp	x27, 0x102613000 <_mod_consts+0x22d0>
100b2e9b0:     	add	x27, x27, #0xdd8
100b2e9b4:     	ldr	x24, [x27]
100b2e9b8:     	ldr	x25, [x27, #0x18]
100b2e9bc:     	mov	w0, #0x3                ; =3
100b2e9c0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100b2e9c4:     	mov	x23, x0
100b2e9c8:     	mov	x1, x24
100b2e9cc:     	mov	x2, x25
100b2e9d0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b2e9d4:     	ldr	x25, [x27, #0x20]
100b2e9d8:     	mov	x0, x20
100b2e9dc:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100b2e9e0:     	cbz	x0, 0x100b2ea24 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x180>
100b2e9e4:     	mov	x24, x0
100b2e9e8:     	mov	x0, x23
100b2e9ec:     	mov	x1, x25
100b2e9f0:     	mov	x2, x24
100b2e9f4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b2e9f8:     	ldr	x8, [x24]
100b2e9fc:     	subs	x8, x8, #0x1
100b2ea00:     	str	x8, [x24]
100b2ea04:     	b.eq	0x100b2ea2c <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x188>
100b2ea08:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2ea0c:     	ldr	x24, [x8, #0xe00]
100b2ea10:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2ea14:     	ldr	x0, [x0, #0x3a0]
100b2ea18:     	cmp	x19, x0
100b2ea1c:     	b.ne	0x100b2ea54 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x1b0>
100b2ea20:     	b	0x100b2eb10 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x26c>
100b2ea24:     	mov	w24, #0x1b              ; =27
100b2ea28:     	b	0x100b2ebac <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x308>
100b2ea2c:     	ldr	x8, [x24, #0x8]
100b2ea30:     	ldr	x8, [x8, #0x30]
100b2ea34:     	mov	x0, x24
100b2ea38:     	blr	x8
100b2ea3c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2ea40:     	ldr	x24, [x8, #0xe00]
100b2ea44:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2ea48:     	ldr	x0, [x0, #0x3a0]
100b2ea4c:     	cmp	x19, x0
100b2ea50:     	b.eq	0x100b2eb10 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x26c>
100b2ea54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2ea58:     	ldr	x8, [x8, #0x380]
100b2ea5c:     	cmp	x19, x8
100b2ea60:     	b.eq	0x100b2eb04 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x260>
100b2ea64:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2ea68:     	ldr	x8, [x8, #0x388]
100b2ea6c:     	cmp	x19, x8
100b2ea70:     	b.eq	0x100b2eb04 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x260>
100b2ea74:     	ldr	x8, [x19, #0x8]
100b2ea78:     	ldr	x9, [x8, #0x60]
100b2ea7c:     	cbz	x9, 0x100b2eaa4 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x200>
100b2ea80:     	ldr	x9, [x9, #0x48]
100b2ea84:     	cbz	x9, 0x100b2eaa4 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x200>
100b2ea88:     	mov	x0, x19
100b2ea8c:     	blr	x9
100b2ea90:     	sxtw	x8, w0
100b2ea94:     	mov	x0, x19
100b2ea98:     	cmp	x8, #0x0
100b2ea9c:     	b.gt	0x100b2eb10 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x26c>
100b2eaa0:     	b	0x100b2eb00 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x25c>
100b2eaa4:     	ldr	x9, [x8, #0x70]
100b2eaa8:     	cbz	x9, 0x100b2ead0 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x22c>
100b2eaac:     	ldr	x9, [x9]
100b2eab0:     	cbz	x9, 0x100b2ead0 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x22c>
100b2eab4:     	mov	x0, x19
100b2eab8:     	blr	x9
100b2eabc:     	mov	x8, x0
100b2eac0:     	mov	x0, x19
100b2eac4:     	cmp	x8, #0x0
100b2eac8:     	b.gt	0x100b2eb10 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x26c>
100b2eacc:     	b	0x100b2eb00 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x25c>
100b2ead0:     	ldr	x8, [x8, #0x68]
100b2ead4:     	mov	x0, x19
100b2ead8:     	cbz	x8, 0x100b2eb10 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x26c>
100b2eadc:     	ldr	x8, [x8]
100b2eae0:     	mov	x0, x19
100b2eae4:     	cbz	x8, 0x100b2eb10 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x26c>
100b2eae8:     	mov	x0, x19
100b2eaec:     	blr	x8
100b2eaf0:     	mov	x8, x0
100b2eaf4:     	mov	x0, x19
100b2eaf8:     	cmp	x8, #0x0
100b2eafc:     	b.gt	0x100b2eb10 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x26c>
100b2eb00:     	cbnz	x8, 0x100b2eba8 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x304>
100b2eb04:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b2eb08:     	add	x8, x8, #0xf78
100b2eb0c:     	ldr	x0, [x8, #0x48]
100b2eb10:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b2eb14:     	cbz	x0, 0x100b2eba8 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x304>
100b2eb18:     	mov	x25, x0
100b2eb1c:     	mov	x0, x23
100b2eb20:     	mov	x1, x24
100b2eb24:     	mov	x2, x25
100b2eb28:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b2eb2c:     	ldr	x8, [x25]
100b2eb30:     	subs	x8, x8, #0x1
100b2eb34:     	str	x8, [x25]
100b2eb38:     	b.ne	0x100b2eb4c <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x2a8>
100b2eb3c:     	ldr	x8, [x25, #0x8]
100b2eb40:     	ldr	x8, [x8, #0x30]
100b2eb44:     	mov	x0, x25
100b2eb48:     	blr	x8
100b2eb4c:     	ldr	x8, [x21, #0x38]
100b2eb50:     	ldr	x9, [x8, #0x8]
100b2eb54:     	ldp	x21, x9, [x9, #0x28]
100b2eb58:     	str	x9, [x8, #0x8]
100b2eb5c:     	mov	w8, #-0x1               ; =-1
100b2eb60:     	str	w8, [x21, #0x40]
100b2eb64:     	ldr	x0, [x21, #0x10]
100b2eb68:     	cbz	x0, 0x100b2eb80 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x2dc>
100b2eb6c:     	str	xzr, [x21, #0x10]
100b2eb70:     	ldr	x8, [x0]
100b2eb74:     	subs	x8, x8, #0x1
100b2eb78:     	str	x8, [x0]
100b2eb7c:     	b.eq	0x100b2edd4 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x530>
100b2eb80:     	ldr	x8, [x21]
100b2eb84:     	subs	x8, x8, #0x1
100b2eb88:     	str	x8, [x21]
100b2eb8c:     	b.eq	0x100b2edf0 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x54c>
100b2eb90:     	str	xzr, [x21, #0x88]
100b2eb94:     	ldr	x8, [x20]
100b2eb98:     	subs	x8, x8, #0x1
100b2eb9c:     	str	x8, [x20]
100b2eba0:     	b.ne	0x100b2ee24 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x580>
100b2eba4:     	b	0x100b2ee14 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x570>
100b2eba8:     	mov	w24, #0x1c              ; =28
100b2ebac:     	ldr	q0, [x21, #0x60]
100b2ebb0:     	str	q0, [sp, #0x10]
100b2ebb4:     	ldr	x25, [x21, #0x70]
100b2ebb8:     	stp	xzr, xzr, [x21, #0x68]
100b2ebbc:     	str	xzr, [x21, #0x60]
100b2ebc0:     	ldr	x8, [x23]
100b2ebc4:     	subs	x8, x8, #0x1
100b2ebc8:     	str	x8, [x23]
100b2ebcc:     	b.eq	0x100b2ec10 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x36c>
100b2ebd0:     	cbz	x25, 0x100b2ec24 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x380>
100b2ebd4:     	ldr	x8, [x25, #0x18]
100b2ebd8:     	cmp	x8, x22
100b2ebdc:     	b.eq	0x100b2ec38 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x394>
100b2ebe0:     	mov	x0, x22
100b2ebe4:     	mov	x1, x24
100b2ebe8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b2ebec:     	mov	x23, x0
100b2ebf0:     	str	x25, [x0, #0x10]
100b2ebf4:     	ldr	x8, [x25]
100b2ebf8:     	cbnz	x8, 0x100b2ec3c <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x398>
100b2ebfc:     	ldr	x8, [x25, #0x8]
100b2ec00:     	ldr	x8, [x8, #0x30]
100b2ec04:     	mov	x0, x25
100b2ec08:     	blr	x8
100b2ec0c:     	b	0x100b2ec3c <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x398>
100b2ec10:     	ldr	x8, [x23, #0x8]
100b2ec14:     	ldr	x8, [x8, #0x30]
100b2ec18:     	mov	x0, x23
100b2ec1c:     	blr	x8
100b2ec20:     	cbnz	x25, 0x100b2ebd4 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x330>
100b2ec24:     	mov	x0, x22
100b2ec28:     	mov	x1, x24
100b2ec2c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b2ec30:     	mov	x23, x0
100b2ec34:     	b	0x100b2ec3c <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x398>
100b2ec38:     	mov	x23, x25
100b2ec3c:     	stp	x20, x19, [sp]
100b2ec40:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100b2ec44:     	add	x1, x1, #0x9e6
100b2ec48:     	mov	x0, x22
100b2ec4c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100b2ec50:     	ldr	x0, [x26, #0xd38]
100b2ec54:     	cmp	x22, x0
100b2ec58:     	b.ne	0x100b2ec7c <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x3d8>
100b2ec5c:     	ldr	x8, [x0]
100b2ec60:     	subs	x8, x8, #0x1
100b2ec64:     	str	x8, [x0]
100b2ec68:     	b.ne	0x100b2ec78 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x3d4>
100b2ec6c:     	ldr	x8, [x0, #0x8]
100b2ec70:     	ldr	x8, [x8, #0x30]
100b2ec74:     	blr	x8
100b2ec78:     	str	xzr, [x26, #0xd38]
100b2ec7c:     	ldr	x8, [x21, #0x38]
100b2ec80:     	ldr	x9, [x8, #0x8]
100b2ec84:     	ldp	x22, x9, [x9, #0x28]
100b2ec88:     	str	x9, [x8, #0x8]
100b2ec8c:     	mov	w8, #-0x1               ; =-1
100b2ec90:     	str	w8, [x22, #0x40]
100b2ec94:     	ldr	x0, [x22, #0x10]
100b2ec98:     	cbz	x0, 0x100b2ecb0 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x40c>
100b2ec9c:     	str	xzr, [x22, #0x10]
100b2eca0:     	ldr	x8, [x0]
100b2eca4:     	subs	x8, x8, #0x1
100b2eca8:     	str	x8, [x0]
100b2ecac:     	b.eq	0x100b2ed00 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x45c>
100b2ecb0:     	ldr	x8, [x22]
100b2ecb4:     	subs	x8, x8, #0x1
100b2ecb8:     	str	x8, [x22]
100b2ecbc:     	b.eq	0x100b2ed1c <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x478>
100b2ecc0:     	str	xzr, [x22, #0x88]
100b2ecc4:     	ldr	x8, [x20]
100b2ecc8:     	subs	x8, x8, #0x1
100b2eccc:     	str	x8, [x20]
100b2ecd0:     	b.eq	0x100b2ed40 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x49c>
100b2ecd4:     	ldr	x8, [x19]
100b2ecd8:     	subs	x8, x8, #0x1
100b2ecdc:     	str	x8, [x19]
100b2ece0:     	b.eq	0x100b2ed60 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x4bc>
100b2ece4:     	ldp	x0, x20, [x21, #0x60]
100b2ece8:     	ldr	x19, [x21, #0x70]
100b2ecec:     	ldr	q0, [sp, #0x10]
100b2ecf0:     	str	q0, [x21, #0x60]
100b2ecf4:     	str	x23, [x21, #0x70]
100b2ecf8:     	cbnz	x0, 0x100b2ed88 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x4e4>
100b2ecfc:     	b	0x100b2eda4 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x500>
100b2ed00:     	ldr	x8, [x0, #0x8]
100b2ed04:     	ldr	x8, [x8, #0x30]
100b2ed08:     	blr	x8
100b2ed0c:     	ldr	x8, [x22]
100b2ed10:     	subs	x8, x8, #0x1
100b2ed14:     	str	x8, [x22]
100b2ed18:     	b.ne	0x100b2ecc0 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x41c>
100b2ed1c:     	ldr	x8, [x22, #0x8]
100b2ed20:     	ldr	x8, [x8, #0x30]
100b2ed24:     	mov	x0, x22
100b2ed28:     	blr	x8
100b2ed2c:     	str	xzr, [x22, #0x88]
100b2ed30:     	ldr	x8, [x20]
100b2ed34:     	subs	x8, x8, #0x1
100b2ed38:     	str	x8, [x20]
100b2ed3c:     	b.ne	0x100b2ecd4 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x430>
100b2ed40:     	ldr	x8, [x20, #0x8]
100b2ed44:     	ldr	x8, [x8, #0x30]
100b2ed48:     	mov	x0, x20
100b2ed4c:     	blr	x8
100b2ed50:     	ldr	x8, [x19]
100b2ed54:     	subs	x8, x8, #0x1
100b2ed58:     	str	x8, [x19]
100b2ed5c:     	b.ne	0x100b2ece4 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x440>
100b2ed60:     	ldr	x8, [x19, #0x8]
100b2ed64:     	ldr	x8, [x8, #0x30]
100b2ed68:     	mov	x0, x19
100b2ed6c:     	blr	x8
100b2ed70:     	ldp	x0, x20, [x21, #0x60]
100b2ed74:     	ldr	x19, [x21, #0x70]
100b2ed78:     	ldr	q0, [sp, #0x10]
100b2ed7c:     	str	q0, [x21, #0x60]
100b2ed80:     	str	x23, [x21, #0x70]
100b2ed84:     	cbz	x0, 0x100b2eda4 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x500>
100b2ed88:     	ldr	x8, [x0]
100b2ed8c:     	subs	x8, x8, #0x1
100b2ed90:     	str	x8, [x0]
100b2ed94:     	b.ne	0x100b2eda4 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x500>
100b2ed98:     	ldr	x8, [x0, #0x8]
100b2ed9c:     	ldr	x8, [x8, #0x30]
100b2eda0:     	blr	x8
100b2eda4:     	cbz	x20, 0x100b2edc8 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x524>
100b2eda8:     	ldr	x8, [x20]
100b2edac:     	subs	x8, x8, #0x1
100b2edb0:     	str	x8, [x20]
100b2edb4:     	b.ne	0x100b2edc8 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x524>
100b2edb8:     	ldr	x8, [x20, #0x8]
100b2edbc:     	ldr	x8, [x8, #0x30]
100b2edc0:     	mov	x0, x20
100b2edc4:     	blr	x8
100b2edc8:     	mov	x23, #0x0               ; =0
100b2edcc:     	cbnz	x19, 0x100b2ee24 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x580>
100b2edd0:     	b	0x100b2ee44 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x5a0>
100b2edd4:     	ldr	x8, [x0, #0x8]
100b2edd8:     	ldr	x8, [x8, #0x30]
100b2eddc:     	blr	x8
100b2ede0:     	ldr	x8, [x21]
100b2ede4:     	subs	x8, x8, #0x1
100b2ede8:     	str	x8, [x21]
100b2edec:     	b.ne	0x100b2eb90 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x2ec>
100b2edf0:     	ldr	x8, [x21, #0x8]
100b2edf4:     	ldr	x8, [x8, #0x30]
100b2edf8:     	mov	x0, x21
100b2edfc:     	blr	x8
100b2ee00:     	str	xzr, [x21, #0x88]
100b2ee04:     	ldr	x8, [x20]
100b2ee08:     	subs	x8, x8, #0x1
100b2ee0c:     	str	x8, [x20]
100b2ee10:     	b.ne	0x100b2ee24 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x580>
100b2ee14:     	ldr	x8, [x20, #0x8]
100b2ee18:     	ldr	x8, [x8, #0x30]
100b2ee1c:     	mov	x0, x20
100b2ee20:     	blr	x8
100b2ee24:     	ldr	x8, [x19]
100b2ee28:     	subs	x8, x8, #0x1
100b2ee2c:     	str	x8, [x19]
100b2ee30:     	b.ne	0x100b2ee44 <_impl_backend$services$dreamina_route_service$$$function__3__json_err+0x5a0>
100b2ee34:     	ldr	x8, [x19, #0x8]
100b2ee38:     	ldr	x8, [x8, #0x30]
100b2ee3c:     	mov	x0, x19
100b2ee40:     	blr	x8
100b2ee44:     	mov	x0, x23
100b2ee48:     	ldp	x29, x30, [sp, #0x70]
100b2ee4c:     	ldp	x20, x19, [sp, #0x60]
100b2ee50:     	ldp	x22, x21, [sp, #0x50]
100b2ee54:     	ldp	x24, x23, [sp, #0x40]
100b2ee58:     	ldp	x26, x25, [sp, #0x30]
100b2ee5c:     	ldp	x28, x27, [sp, #0x20]
100b2ee60:     	add	sp, sp, #0x80
100b2ee64:     	ret

0000000100b2ee68 <_impl_backend$services$dreamina_route_service$$$function__4__binary>:
100b2ee68:     	sub	sp, sp, #0xa0
100b2ee6c:     	stp	x28, x27, [sp, #0x40]
100b2ee70:     	stp	x26, x25, [sp, #0x50]
100b2ee74:     	stp	x24, x23, [sp, #0x60]
100b2ee78:     	stp	x22, x21, [sp, #0x70]
100b2ee7c:     	stp	x20, x19, [sp, #0x80]
100b2ee80:     	stp	x29, x30, [sp, #0x90]
100b2ee84:     	add	x29, sp, #0x90
100b2ee88:     	mov	x23, x0
100b2ee8c:     	ldp	x20, x21, [x2]
100b2ee90:     	ldp	x28, x22, [x2, #0x10]
100b2ee94:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2ee98:     	ldr	x24, [x8, #0xd40]
100b2ee9c:     	cbz	x24, 0x100b2eedc <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x74>
100b2eea0:     	ldr	x8, [x24]
100b2eea4:     	cmp	x8, #0x2
100b2eea8:     	b.lt	0x100b2eeb8 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x50>
100b2eeac:     	sub	x8, x8, #0x1
100b2eeb0:     	str	x8, [x24]
100b2eeb4:     	b	0x100b2eedc <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x74>
100b2eeb8:     	ldr	x9, [x24, #0x10]
100b2eebc:     	cbz	x9, 0x100b2ef04 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x9c>
100b2eec0:     	subs	x8, x8, #0x1
100b2eec4:     	str	x8, [x24]
100b2eec8:     	b.ne	0x100b2eedc <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x74>
100b2eecc:     	ldr	x8, [x24, #0x8]
100b2eed0:     	ldr	x8, [x8, #0x30]
100b2eed4:     	mov	x0, x24
100b2eed8:     	blr	x8
100b2eedc:     	adrp	x19, 0x102613000 <_mod_consts+0x22d0>
100b2eee0:     	add	x19, x19, #0xcc0
100b2eee4:     	ldr	x1, [x19]
100b2eee8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100b2eeec:     	ldr	x2, [x8, #0xc40]
100b2eef0:     	mov	x0, x23
100b2eef4:     	mov	w3, #0x28               ; =40
100b2eef8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100b2eefc:     	mov	x24, x0
100b2ef00:     	str	x0, [x19, #0x80]
100b2ef04:     	ldr	x9, [x23, #0x38]
100b2ef08:     	add	x10, x24, #0x58
100b2ef0c:     	ldr	x8, [x9, #0x8]
100b2ef10:     	str	x8, [x24, #0x88]
100b2ef14:     	str	x10, [x9, #0x8]
100b2ef18:     	cbz	x8, 0x100b2ef64 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0xfc>
100b2ef1c:     	ldrb	w9, [x8, #0x45]
100b2ef20:     	cmp	w9, #0x1
100b2ef24:     	b.eq	0x100b2ef44 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0xdc>
100b2ef28:     	ldr	x9, [x8, #0x38]
100b2ef2c:     	ldr	x10, [x8, #0x20]
100b2ef30:     	ldrsw	x11, [x10, #0xa8]
100b2ef34:     	add	x10, x10, x11, lsl #1
100b2ef38:     	add	x10, x10, #0xb8
100b2ef3c:     	cmp	x9, x10
100b2ef40:     	b.lo	0x100b2ef64 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0xfc>
100b2ef44:     	ldr	x9, [x24, #0x80]
100b2ef48:     	cbz	x9, 0x100b2ef64 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0xfc>
100b2ef4c:     	ldr	x8, [x8, #0x28]
100b2ef50:     	str	x8, [x9, #0x10]
100b2ef54:     	cbz	x8, 0x100b2ef64 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0xfc>
100b2ef58:     	ldr	x9, [x8]
100b2ef5c:     	add	x9, x9, #0x1
100b2ef60:     	str	x9, [x8]
100b2ef64:     	str	wzr, [x24, #0x40]
100b2ef68:     	ldr	x8, [x24]
100b2ef6c:     	add	x8, x8, #0x1
100b2ef70:     	str	x8, [x24]
100b2ef74:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2ef78:     	ldr	x1, [x8, #0xe08]
100b2ef7c:     	mov	x0, x21
100b2ef80:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100b2ef84:     	cbz	w0, 0x100b2ef98 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x130>
100b2ef88:     	cmn	w0, #0x1
100b2ef8c:     	b.ne	0x100b2eff8 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x190>
100b2ef90:     	mov	x25, #0x0               ; =0
100b2ef94:     	b	0x100b2f1a4 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x33c>
100b2ef98:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2ef9c:     	ldr	x1, [x1, #0x3a0]
100b2efa0:     	cmp	x21, x1
100b2efa4:     	b.eq	0x100b2f070 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x208>
100b2efa8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2efac:     	ldr	x8, [x8, #0x380]
100b2efb0:     	cmp	x21, x8
100b2efb4:     	b.eq	0x100b2f064 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x1fc>
100b2efb8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2efbc:     	ldr	x8, [x8, #0x388]
100b2efc0:     	cmp	x21, x8
100b2efc4:     	b.eq	0x100b2f064 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x1fc>
100b2efc8:     	ldr	x8, [x21, #0x8]
100b2efcc:     	ldr	x9, [x8, #0x60]
100b2efd0:     	cbz	x9, 0x100b2f00c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x1a4>
100b2efd4:     	ldr	x9, [x9, #0x48]
100b2efd8:     	cbz	x9, 0x100b2f00c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x1a4>
100b2efdc:     	mov	x0, x21
100b2efe0:     	blr	x9
100b2efe4:     	sxtw	x0, w0
100b2efe8:     	mov	x1, x21
100b2efec:     	cmp	x0, #0x0
100b2eff0:     	b.gt	0x100b2f070 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x208>
100b2eff4:     	b	0x100b2f060 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x1f8>
100b2eff8:     	ldr	x8, [x21]
100b2effc:     	add	x8, x8, #0x1
100b2f000:     	str	x8, [x21]
100b2f004:     	mov	x25, x21
100b2f008:     	b	0x100b2f080 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x218>
100b2f00c:     	ldr	x9, [x8, #0x70]
100b2f010:     	cbz	x9, 0x100b2f034 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x1cc>
100b2f014:     	ldr	x9, [x9]
100b2f018:     	cbz	x9, 0x100b2f034 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x1cc>
100b2f01c:     	mov	x0, x21
100b2f020:     	blr	x9
100b2f024:     	mov	x1, x21
100b2f028:     	cmp	x0, #0x0
100b2f02c:     	b.gt	0x100b2f070 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x208>
100b2f030:     	b	0x100b2f060 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x1f8>
100b2f034:     	ldr	x8, [x8, #0x68]
100b2f038:     	mov	x1, x21
100b2f03c:     	cbz	x8, 0x100b2f070 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x208>
100b2f040:     	ldr	x8, [x8]
100b2f044:     	mov	x1, x21
100b2f048:     	cbz	x8, 0x100b2f070 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x208>
100b2f04c:     	mov	x0, x21
100b2f050:     	blr	x8
100b2f054:     	mov	x1, x21
100b2f058:     	cmp	x0, #0x0
100b2f05c:     	b.gt	0x100b2f070 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x208>
100b2f060:     	cbnz	x0, 0x100b2ef90 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x128>
100b2f064:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b2f068:     	add	x8, x8, #0xf78
100b2f06c:     	ldr	x1, [x8, #0x50]
100b2f070:     	mov	x0, x23
100b2f074:     	bl	0x10240cad0 <_BUILTIN_BYTES1>
100b2f078:     	mov	x25, x0
100b2f07c:     	cbz	x0, 0x100b2f1a4 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x33c>
100b2f080:     	str	x28, [sp, #0x30]
100b2f084:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b2f088:     	add	x28, x28, #0xdd8
100b2f08c:     	ldr	x19, [x28]
100b2f090:     	ldr	x27, [x28, #0x38]
100b2f094:     	mov	w0, #0x5                ; =5
100b2f098:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100b2f09c:     	mov	x26, x0
100b2f0a0:     	mov	x1, x19
100b2f0a4:     	mov	x2, x27
100b2f0a8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b2f0ac:     	ldr	x27, [x28, #0x40]
100b2f0b0:     	mov	x0, x20
100b2f0b4:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100b2f0b8:     	cbz	x0, 0x100b2f1c4 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x35c>
100b2f0bc:     	mov	x19, x0
100b2f0c0:     	mov	x0, x26
100b2f0c4:     	mov	x1, x27
100b2f0c8:     	mov	x2, x19
100b2f0cc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b2f0d0:     	ldr	x8, [x19]
100b2f0d4:     	subs	x8, x8, #0x1
100b2f0d8:     	str	x8, [x19]
100b2f0dc:     	b.ne	0x100b2f0f0 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x288>
100b2f0e0:     	ldr	x8, [x19, #0x8]
100b2f0e4:     	ldr	x8, [x8, #0x30]
100b2f0e8:     	mov	x0, x19
100b2f0ec:     	blr	x8
100b2f0f0:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2f0f4:     	ldr	x27, [x8, #0xe20]
100b2f0f8:     	mov	x0, x23
100b2f0fc:     	mov	x1, x25
100b2f100:     	bl	0x10240cad0 <_BUILTIN_BYTES1>
100b2f104:     	ldr	x28, [sp, #0x30]
100b2f108:     	cbz	x0, 0x100b2f1cc <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x364>
100b2f10c:     	mov	x19, x0
100b2f110:     	mov	x0, x26
100b2f114:     	mov	x1, x27
100b2f118:     	mov	x2, x19
100b2f11c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b2f120:     	ldr	x8, [x19]
100b2f124:     	subs	x8, x8, #0x1
100b2f128:     	str	x8, [x19]
100b2f12c:     	b.ne	0x100b2f140 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x2d8>
100b2f130:     	ldr	x8, [x19, #0x8]
100b2f134:     	ldr	x8, [x8, #0x30]
100b2f138:     	mov	x0, x19
100b2f13c:     	blr	x8
100b2f140:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2f144:     	ldr	x27, [x8, #0xe28]
100b2f148:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2f14c:     	ldr	x28, [x28, #0x3a0]
100b2f150:     	ldr	x9, [sp, #0x30]
100b2f154:     	cmp	x9, x28
100b2f158:     	b.eq	0x100b2f1d4 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x36c>
100b2f15c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2f160:     	ldr	x8, [x8, #0x380]
100b2f164:     	cmp	x9, x8
100b2f168:     	b.eq	0x100b2f22c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x3c4>
100b2f16c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2f170:     	ldr	x8, [x8, #0x388]
100b2f174:     	cmp	x9, x8
100b2f178:     	b.eq	0x100b2f22c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x3c4>
100b2f17c:     	ldr	x8, [x9, #0x8]
100b2f180:     	ldr	x9, [x8, #0x60]
100b2f184:     	cbz	x9, 0x100b2f1dc <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x374>
100b2f188:     	ldr	x9, [x9, #0x48]
100b2f18c:     	cbz	x9, 0x100b2f1dc <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x374>
100b2f190:     	ldr	x19, [sp, #0x30]
100b2f194:     	mov	x0, x19
100b2f198:     	blr	x9
100b2f19c:     	sxtw	x0, w0
100b2f1a0:     	b	0x100b2f210 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x3a8>
100b2f1a4:     	ldr	q0, [x23, #0x60]
100b2f1a8:     	str	q0, [sp, #0x30]
100b2f1ac:     	ldr	x27, [x23, #0x70]
100b2f1b0:     	stp	xzr, xzr, [x23, #0x68]
100b2f1b4:     	mov	w1, #0x21               ; =33
100b2f1b8:     	str	xzr, [x23, #0x60]
100b2f1bc:     	cbnz	x27, 0x100b2f470 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x608>
100b2f1c0:     	b	0x100b2f4cc <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x664>
100b2f1c4:     	mov	w1, #0x24               ; =36
100b2f1c8:     	b	0x100b2f444 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x5dc>
100b2f1cc:     	mov	w1, #0x25               ; =37
100b2f1d0:     	b	0x100b2f448 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x5e0>
100b2f1d4:     	mov	x19, x28
100b2f1d8:     	b	0x100b2f234 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x3cc>
100b2f1dc:     	ldr	x9, [x8, #0x70]
100b2f1e0:     	cbz	x9, 0x100b2f1ec <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x384>
100b2f1e4:     	ldr	x9, [x9]
100b2f1e8:     	cbnz	x9, 0x100b2f204 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x39c>
100b2f1ec:     	ldr	x9, [x8, #0x68]
100b2f1f0:     	ldr	x19, [sp, #0x30]
100b2f1f4:     	cbz	x9, 0x100b2f234 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x3cc>
100b2f1f8:     	ldr	x9, [x9]
100b2f1fc:     	ldr	x19, [sp, #0x30]
100b2f200:     	cbz	x9, 0x100b2f234 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x3cc>
100b2f204:     	ldr	x19, [sp, #0x30]
100b2f208:     	mov	x0, x19
100b2f20c:     	blr	x9
100b2f210:     	cmp	x0, #0x0
100b2f214:     	b.gt	0x100b2f234 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x3cc>
100b2f218:     	ldr	x8, [sp, #0x30]
100b2f21c:     	cbz	x0, 0x100b2f22c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x3c4>
100b2f220:     	mov	w1, #0x26               ; =38
100b2f224:     	mov	x28, x8
100b2f228:     	b	0x100b2f448 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x5e0>
100b2f22c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2f230:     	ldr	x19, [x8, #0xe30]
100b2f234:     	mov	x0, x19
100b2f238:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b2f23c:     	cbz	x0, 0x100b2f2cc <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x464>
100b2f240:     	mov	x19, x0
100b2f244:     	mov	x0, x26
100b2f248:     	mov	x1, x27
100b2f24c:     	mov	x2, x19
100b2f250:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b2f254:     	ldr	x8, [x19]
100b2f258:     	subs	x8, x8, #0x1
100b2f25c:     	str	x8, [x19]
100b2f260:     	b.ne	0x100b2f274 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x40c>
100b2f264:     	ldr	x8, [x19, #0x8]
100b2f268:     	ldr	x8, [x8, #0x30]
100b2f26c:     	mov	x0, x19
100b2f270:     	blr	x8
100b2f274:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2f278:     	ldr	x27, [x8, #0xe38]
100b2f27c:     	cmp	x22, x28
100b2f280:     	ldr	x28, [sp, #0x30]
100b2f284:     	b.eq	0x100b2f310 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x4a8>
100b2f288:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2f28c:     	ldr	x8, [x8, #0x380]
100b2f290:     	cmp	x22, x8
100b2f294:     	b.eq	0x100b2f330 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x4c8>
100b2f298:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2f29c:     	ldr	x8, [x8, #0x388]
100b2f2a0:     	cmp	x22, x8
100b2f2a4:     	b.eq	0x100b2f330 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x4c8>
100b2f2a8:     	ldr	x8, [x22, #0x8]
100b2f2ac:     	ldr	x9, [x8, #0x60]
100b2f2b0:     	cbz	x9, 0x100b2f2d4 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x46c>
100b2f2b4:     	ldr	x9, [x9, #0x48]
100b2f2b8:     	cbz	x9, 0x100b2f2d4 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x46c>
100b2f2bc:     	mov	x0, x22
100b2f2c0:     	blr	x9
100b2f2c4:     	sxtw	x0, w0
100b2f2c8:     	b	0x100b2f308 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x4a0>
100b2f2cc:     	mov	w1, #0x26               ; =38
100b2f2d0:     	b	0x100b2f444 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x5dc>
100b2f2d4:     	ldr	x9, [x8, #0x70]
100b2f2d8:     	cbz	x9, 0x100b2f2f0 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x488>
100b2f2dc:     	ldr	x9, [x9]
100b2f2e0:     	cbz	x9, 0x100b2f2f0 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x488>
100b2f2e4:     	mov	x0, x22
100b2f2e8:     	blr	x9
100b2f2ec:     	b	0x100b2f308 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x4a0>
100b2f2f0:     	ldr	x8, [x8, #0x68]
100b2f2f4:     	cbz	x8, 0x100b2f310 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x4a8>
100b2f2f8:     	ldr	x8, [x8]
100b2f2fc:     	cbz	x8, 0x100b2f310 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x4a8>
100b2f300:     	mov	x0, x22
100b2f304:     	blr	x8
100b2f308:     	cmp	x0, #0x0
100b2f30c:     	b.le	0x100b2f324 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x4bc>
100b2f310:     	ldr	x8, [x22]
100b2f314:     	add	x8, x8, #0x1
100b2f318:     	str	x8, [x22]
100b2f31c:     	mov	x19, x22
100b2f320:     	b	0x100b2f33c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x4d4>
100b2f324:     	cbz	x0, 0x100b2f330 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x4c8>
100b2f328:     	mov	w1, #0x27               ; =39
100b2f32c:     	b	0x100b2f448 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x5e0>
100b2f330:     	mov	x0, x23
100b2f334:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100b2f338:     	mov	x19, x0
100b2f33c:     	mov	x0, x23
100b2f340:     	mov	x1, x19
100b2f344:     	mov	x2, #0x0                ; =0
100b2f348:     	bl	0x10240eedc <_TO_DICT>
100b2f34c:     	mov	x28, x0
100b2f350:     	ldr	x8, [x19]
100b2f354:     	subs	x8, x8, #0x1
100b2f358:     	str	x8, [x19]
100b2f35c:     	b.ne	0x100b2f370 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x508>
100b2f360:     	ldr	x8, [x19, #0x8]
100b2f364:     	ldr	x8, [x8, #0x30]
100b2f368:     	mov	x0, x19
100b2f36c:     	blr	x8
100b2f370:     	cbz	x28, 0x100b2f440 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x5d8>
100b2f374:     	mov	x0, x26
100b2f378:     	mov	x1, x27
100b2f37c:     	mov	x2, x28
100b2f380:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b2f384:     	ldr	x8, [x28]
100b2f388:     	subs	x8, x8, #0x1
100b2f38c:     	str	x8, [x28]
100b2f390:     	b.ne	0x100b2f3a4 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x53c>
100b2f394:     	ldr	x8, [x28, #0x8]
100b2f398:     	ldr	x8, [x8, #0x30]
100b2f39c:     	mov	x0, x28
100b2f3a0:     	blr	x8
100b2f3a4:     	ldr	x8, [x23, #0x38]
100b2f3a8:     	ldr	x9, [x8, #0x8]
100b2f3ac:     	ldp	x23, x9, [x9, #0x28]
100b2f3b0:     	str	x9, [x8, #0x8]
100b2f3b4:     	mov	w8, #-0x1               ; =-1
100b2f3b8:     	str	w8, [x23, #0x40]
100b2f3bc:     	ldr	x0, [x23, #0x10]
100b2f3c0:     	cbz	x0, 0x100b2f3e4 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x57c>
100b2f3c4:     	str	xzr, [x23, #0x10]
100b2f3c8:     	ldr	x8, [x0]
100b2f3cc:     	subs	x8, x8, #0x1
100b2f3d0:     	str	x8, [x0]
100b2f3d4:     	b.ne	0x100b2f3e4 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x57c>
100b2f3d8:     	ldr	x8, [x0, #0x8]
100b2f3dc:     	ldr	x8, [x8, #0x30]
100b2f3e0:     	blr	x8
100b2f3e4:     	ldr	x8, [x23]
100b2f3e8:     	subs	x8, x8, #0x1
100b2f3ec:     	str	x8, [x23]
100b2f3f0:     	ldr	x19, [sp, #0x30]
100b2f3f4:     	b.eq	0x100b2f740 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x8d8>
100b2f3f8:     	str	xzr, [x23, #0x88]
100b2f3fc:     	ldr	x8, [x25]
100b2f400:     	subs	x8, x8, #0x1
100b2f404:     	str	x8, [x25]
100b2f408:     	b.eq	0x100b2f764 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x8fc>
100b2f40c:     	ldr	x8, [x20]
100b2f410:     	subs	x8, x8, #0x1
100b2f414:     	str	x8, [x20]
100b2f418:     	b.eq	0x100b2f784 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x91c>
100b2f41c:     	ldr	x8, [x21]
100b2f420:     	subs	x8, x8, #0x1
100b2f424:     	str	x8, [x21]
100b2f428:     	b.eq	0x100b2f7a4 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x93c>
100b2f42c:     	ldr	x8, [x19]
100b2f430:     	subs	x8, x8, #0x1
100b2f434:     	str	x8, [x19]
100b2f438:     	b.ne	0x100b2f6fc <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x894>
100b2f43c:     	b	0x100b2f7c4 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x95c>
100b2f440:     	mov	w1, #0x27               ; =39
100b2f444:     	ldr	x28, [sp, #0x30]
100b2f448:     	ldr	q0, [x23, #0x60]
100b2f44c:     	str	q0, [sp, #0x30]
100b2f450:     	ldr	x27, [x23, #0x70]
100b2f454:     	stp	xzr, xzr, [x23, #0x68]
100b2f458:     	str	xzr, [x23, #0x60]
100b2f45c:     	ldr	x8, [x26]
100b2f460:     	subs	x8, x8, #0x1
100b2f464:     	str	x8, [x26]
100b2f468:     	b.eq	0x100b2f4b0 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x648>
100b2f46c:     	cbz	x27, 0x100b2f4cc <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x664>
100b2f470:     	ldr	x8, [x27, #0x18]
100b2f474:     	cmp	x8, x24
100b2f478:     	b.eq	0x100b2f4a8 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x640>
100b2f47c:     	mov	x0, x24
100b2f480:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b2f484:     	mov	x26, x0
100b2f488:     	str	x27, [x0, #0x10]
100b2f48c:     	ldr	x8, [x27]
100b2f490:     	cbnz	x8, 0x100b2f4d8 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x670>
100b2f494:     	ldr	x8, [x27, #0x8]
100b2f498:     	ldr	x8, [x8, #0x30]
100b2f49c:     	mov	x0, x27
100b2f4a0:     	blr	x8
100b2f4a4:     	b	0x100b2f4d8 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x670>
100b2f4a8:     	mov	x26, x27
100b2f4ac:     	b	0x100b2f4d8 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x670>
100b2f4b0:     	ldr	x8, [x26, #0x8]
100b2f4b4:     	ldr	x8, [x8, #0x30]
100b2f4b8:     	mov	x0, x26
100b2f4bc:     	mov	x19, x1
100b2f4c0:     	blr	x8
100b2f4c4:     	mov	x1, x19
100b2f4c8:     	cbnz	x27, 0x100b2f470 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x608>
100b2f4cc:     	mov	x0, x24
100b2f4d0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b2f4d4:     	mov	x26, x0
100b2f4d8:     	stp	x22, x25, [sp, #0x18]
100b2f4dc:     	stp	x21, x28, [sp, #0x8]
100b2f4e0:     	str	x20, [sp]
100b2f4e4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100b2f4e8:     	add	x1, x1, #0xbcc
100b2f4ec:     	mov	x0, x24
100b2f4f0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100b2f4f4:     	adrp	x19, 0x102613000 <_mod_consts+0x22d0>
100b2f4f8:     	ldr	x0, [x19, #0xd40]
100b2f4fc:     	cmp	x24, x0
100b2f500:     	b.ne	0x100b2f524 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x6bc>
100b2f504:     	ldr	x8, [x0]
100b2f508:     	subs	x8, x8, #0x1
100b2f50c:     	str	x8, [x0]
100b2f510:     	b.ne	0x100b2f520 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x6b8>
100b2f514:     	ldr	x8, [x0, #0x8]
100b2f518:     	ldr	x8, [x8, #0x30]
100b2f51c:     	blr	x8
100b2f520:     	str	xzr, [x19, #0xd40]
100b2f524:     	ldr	x8, [x23, #0x38]
100b2f528:     	ldr	x9, [x8, #0x8]
100b2f52c:     	ldp	x24, x9, [x9, #0x28]
100b2f530:     	str	x9, [x8, #0x8]
100b2f534:     	mov	w8, #-0x1               ; =-1
100b2f538:     	str	w8, [x24, #0x40]
100b2f53c:     	ldr	x0, [x24, #0x10]
100b2f540:     	cbz	x0, 0x100b2f558 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x6f0>
100b2f544:     	str	xzr, [x24, #0x10]
100b2f548:     	ldr	x8, [x0]
100b2f54c:     	subs	x8, x8, #0x1
100b2f550:     	str	x8, [x0]
100b2f554:     	b.eq	0x100b2f5ec <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x784>
100b2f558:     	ldr	x8, [x24]
100b2f55c:     	subs	x8, x8, #0x1
100b2f560:     	str	x8, [x24]
100b2f564:     	b.ne	0x100b2f578 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x710>
100b2f568:     	ldr	x8, [x24, #0x8]
100b2f56c:     	ldr	x8, [x8, #0x30]
100b2f570:     	mov	x0, x24
100b2f574:     	blr	x8
100b2f578:     	str	xzr, [x24, #0x88]
100b2f57c:     	cbz	x25, 0x100b2f590 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x728>
100b2f580:     	ldr	x8, [x25]
100b2f584:     	subs	x8, x8, #0x1
100b2f588:     	str	x8, [x25]
100b2f58c:     	b.eq	0x100b2f60c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x7a4>
100b2f590:     	ldr	x8, [x20]
100b2f594:     	subs	x8, x8, #0x1
100b2f598:     	str	x8, [x20]
100b2f59c:     	b.eq	0x100b2f62c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x7c4>
100b2f5a0:     	ldr	x8, [x21]
100b2f5a4:     	subs	x8, x8, #0x1
100b2f5a8:     	str	x8, [x21]
100b2f5ac:     	b.eq	0x100b2f64c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x7e4>
100b2f5b0:     	ldr	x8, [x28]
100b2f5b4:     	subs	x8, x8, #0x1
100b2f5b8:     	str	x8, [x28]
100b2f5bc:     	b.eq	0x100b2f66c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x804>
100b2f5c0:     	ldr	x8, [x22]
100b2f5c4:     	subs	x8, x8, #0x1
100b2f5c8:     	str	x8, [x22]
100b2f5cc:     	b.eq	0x100b2f68c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x824>
100b2f5d0:     	ldp	x0, x20, [x23, #0x60]
100b2f5d4:     	ldr	x22, [x23, #0x70]
100b2f5d8:     	ldr	q0, [sp, #0x30]
100b2f5dc:     	str	q0, [x23, #0x60]
100b2f5e0:     	str	x26, [x23, #0x70]
100b2f5e4:     	cbnz	x0, 0x100b2f6b4 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x84c>
100b2f5e8:     	b	0x100b2f6d0 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x868>
100b2f5ec:     	ldr	x8, [x0, #0x8]
100b2f5f0:     	ldr	x8, [x8, #0x30]
100b2f5f4:     	blr	x8
100b2f5f8:     	ldr	x8, [x24]
100b2f5fc:     	subs	x8, x8, #0x1
100b2f600:     	str	x8, [x24]
100b2f604:     	b.ne	0x100b2f578 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x710>
100b2f608:     	b	0x100b2f568 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x700>
100b2f60c:     	ldr	x8, [x25, #0x8]
100b2f610:     	ldr	x8, [x8, #0x30]
100b2f614:     	mov	x0, x25
100b2f618:     	blr	x8
100b2f61c:     	ldr	x8, [x20]
100b2f620:     	subs	x8, x8, #0x1
100b2f624:     	str	x8, [x20]
100b2f628:     	b.ne	0x100b2f5a0 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x738>
100b2f62c:     	ldr	x8, [x20, #0x8]
100b2f630:     	ldr	x8, [x8, #0x30]
100b2f634:     	mov	x0, x20
100b2f638:     	blr	x8
100b2f63c:     	ldr	x8, [x21]
100b2f640:     	subs	x8, x8, #0x1
100b2f644:     	str	x8, [x21]
100b2f648:     	b.ne	0x100b2f5b0 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x748>
100b2f64c:     	ldr	x8, [x21, #0x8]
100b2f650:     	ldr	x8, [x8, #0x30]
100b2f654:     	mov	x0, x21
100b2f658:     	blr	x8
100b2f65c:     	ldr	x8, [x28]
100b2f660:     	subs	x8, x8, #0x1
100b2f664:     	str	x8, [x28]
100b2f668:     	b.ne	0x100b2f5c0 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x758>
100b2f66c:     	ldr	x8, [x28, #0x8]
100b2f670:     	ldr	x8, [x8, #0x30]
100b2f674:     	mov	x0, x28
100b2f678:     	blr	x8
100b2f67c:     	ldr	x8, [x22]
100b2f680:     	subs	x8, x8, #0x1
100b2f684:     	str	x8, [x22]
100b2f688:     	b.ne	0x100b2f5d0 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x768>
100b2f68c:     	ldr	x8, [x22, #0x8]
100b2f690:     	ldr	x8, [x8, #0x30]
100b2f694:     	mov	x0, x22
100b2f698:     	blr	x8
100b2f69c:     	ldp	x0, x20, [x23, #0x60]
100b2f6a0:     	ldr	x22, [x23, #0x70]
100b2f6a4:     	ldr	q0, [sp, #0x30]
100b2f6a8:     	str	q0, [x23, #0x60]
100b2f6ac:     	str	x26, [x23, #0x70]
100b2f6b0:     	cbz	x0, 0x100b2f6d0 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x868>
100b2f6b4:     	ldr	x8, [x0]
100b2f6b8:     	subs	x8, x8, #0x1
100b2f6bc:     	str	x8, [x0]
100b2f6c0:     	b.ne	0x100b2f6d0 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x868>
100b2f6c4:     	ldr	x8, [x0, #0x8]
100b2f6c8:     	ldr	x8, [x8, #0x30]
100b2f6cc:     	blr	x8
100b2f6d0:     	cbz	x20, 0x100b2f6f4 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x88c>
100b2f6d4:     	ldr	x8, [x20]
100b2f6d8:     	subs	x8, x8, #0x1
100b2f6dc:     	str	x8, [x20]
100b2f6e0:     	b.ne	0x100b2f6f4 <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x88c>
100b2f6e4:     	ldr	x8, [x20, #0x8]
100b2f6e8:     	ldr	x8, [x8, #0x30]
100b2f6ec:     	mov	x0, x20
100b2f6f0:     	blr	x8
100b2f6f4:     	mov	x26, #0x0               ; =0
100b2f6f8:     	cbz	x22, 0x100b2f71c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x8b4>
100b2f6fc:     	ldr	x8, [x22]
100b2f700:     	subs	x8, x8, #0x1
100b2f704:     	str	x8, [x22]
100b2f708:     	b.ne	0x100b2f71c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x8b4>
100b2f70c:     	ldr	x8, [x22, #0x8]
100b2f710:     	ldr	x8, [x8, #0x30]
100b2f714:     	mov	x0, x22
100b2f718:     	blr	x8
100b2f71c:     	mov	x0, x26
100b2f720:     	ldp	x29, x30, [sp, #0x90]
100b2f724:     	ldp	x20, x19, [sp, #0x80]
100b2f728:     	ldp	x22, x21, [sp, #0x70]
100b2f72c:     	ldp	x24, x23, [sp, #0x60]
100b2f730:     	ldp	x26, x25, [sp, #0x50]
100b2f734:     	ldp	x28, x27, [sp, #0x40]
100b2f738:     	add	sp, sp, #0xa0
100b2f73c:     	ret
100b2f740:     	ldr	x8, [x23, #0x8]
100b2f744:     	ldr	x8, [x8, #0x30]
100b2f748:     	mov	x0, x23
100b2f74c:     	blr	x8
100b2f750:     	str	xzr, [x23, #0x88]
100b2f754:     	ldr	x8, [x25]
100b2f758:     	subs	x8, x8, #0x1
100b2f75c:     	str	x8, [x25]
100b2f760:     	b.ne	0x100b2f40c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x5a4>
100b2f764:     	ldr	x8, [x25, #0x8]
100b2f768:     	ldr	x8, [x8, #0x30]
100b2f76c:     	mov	x0, x25
100b2f770:     	blr	x8
100b2f774:     	ldr	x8, [x20]
100b2f778:     	subs	x8, x8, #0x1
100b2f77c:     	str	x8, [x20]
100b2f780:     	b.ne	0x100b2f41c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x5b4>
100b2f784:     	ldr	x8, [x20, #0x8]
100b2f788:     	ldr	x8, [x8, #0x30]
100b2f78c:     	mov	x0, x20
100b2f790:     	blr	x8
100b2f794:     	ldr	x8, [x21]
100b2f798:     	subs	x8, x8, #0x1
100b2f79c:     	str	x8, [x21]
100b2f7a0:     	b.ne	0x100b2f42c <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x5c4>
100b2f7a4:     	ldr	x8, [x21, #0x8]
100b2f7a8:     	ldr	x8, [x8, #0x30]
100b2f7ac:     	mov	x0, x21
100b2f7b0:     	blr	x8
100b2f7b4:     	ldr	x8, [x19]
100b2f7b8:     	subs	x8, x8, #0x1
100b2f7bc:     	str	x8, [x19]
100b2f7c0:     	b.ne	0x100b2f6fc <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x894>
100b2f7c4:     	ldr	x8, [x19, #0x8]
100b2f7c8:     	ldr	x8, [x8, #0x30]
100b2f7cc:     	mov	x0, x19
100b2f7d0:     	blr	x8
100b2f7d4:     	b	0x100b2f6fc <_impl_backend$services$dreamina_route_service$$$function__4__binary+0x894>

0000000100b2f7d8 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query>:
100b2f7d8:     	sub	sp, sp, #0xc0
100b2f7dc:     	stp	x28, x27, [sp, #0x60]
100b2f7e0:     	stp	x26, x25, [sp, #0x70]
100b2f7e4:     	stp	x24, x23, [sp, #0x80]
100b2f7e8:     	stp	x22, x21, [sp, #0x90]
100b2f7ec:     	stp	x20, x19, [sp, #0xa0]
100b2f7f0:     	stp	x29, x30, [sp, #0xb0]
100b2f7f4:     	add	x29, sp, #0xb0
100b2f7f8:     	mov	x22, x0
100b2f7fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2f800:     	ldr	x8, [x8, #0x10]
100b2f804:     	ldr	x8, [x8]
100b2f808:     	str	x8, [sp, #0x58]
100b2f80c:     	ldp	x21, x20, [x2]
100b2f810:     	ldr	x19, [x2, #0x10]
100b2f814:     	stp	xzr, xzr, [sp, #0x20]
100b2f818:     	str	xzr, [sp, #0x30]
100b2f81c:     	adrp	x27, 0x102613000 <_mod_consts+0x22d0>
100b2f820:     	ldr	x23, [x27, #0xd48]
100b2f824:     	cbz	x23, 0x100b2f864 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x8c>
100b2f828:     	ldr	x8, [x23]
100b2f82c:     	cmp	x8, #0x2
100b2f830:     	b.lt	0x100b2f840 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x68>
100b2f834:     	sub	x8, x8, #0x1
100b2f838:     	str	x8, [x23]
100b2f83c:     	b	0x100b2f864 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x8c>
100b2f840:     	ldr	x9, [x23, #0x10]
100b2f844:     	cbz	x9, 0x100b2f88c <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0xb4>
100b2f848:     	subs	x8, x8, #0x1
100b2f84c:     	str	x8, [x23]
100b2f850:     	b.ne	0x100b2f864 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x8c>
100b2f854:     	ldr	x8, [x23, #0x8]
100b2f858:     	ldr	x8, [x8, #0x30]
100b2f85c:     	mov	x0, x23
100b2f860:     	blr	x8
100b2f864:     	adrp	x24, 0x102613000 <_mod_consts+0x22d0>
100b2f868:     	add	x24, x24, #0xcf8
100b2f86c:     	ldr	x1, [x24]
100b2f870:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100b2f874:     	ldr	x2, [x8, #0xc40]
100b2f878:     	mov	x0, x22
100b2f87c:     	mov	w3, #0x20               ; =32
100b2f880:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100b2f884:     	mov	x23, x0
100b2f888:     	str	x0, [x24, #0x50]
100b2f88c:     	ldr	x9, [x22, #0x38]
100b2f890:     	add	x10, x23, #0x58
100b2f894:     	ldr	x8, [x9, #0x8]
100b2f898:     	str	x8, [x23, #0x88]
100b2f89c:     	str	x10, [x9, #0x8]
100b2f8a0:     	cbz	x8, 0x100b2f8ec <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x114>
100b2f8a4:     	ldrb	w9, [x8, #0x45]
100b2f8a8:     	cmp	w9, #0x1
100b2f8ac:     	b.eq	0x100b2f8cc <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0xf4>
100b2f8b0:     	ldr	x9, [x8, #0x38]
100b2f8b4:     	ldr	x10, [x8, #0x20]
100b2f8b8:     	ldrsw	x11, [x10, #0xa8]
100b2f8bc:     	add	x10, x10, x11, lsl #1
100b2f8c0:     	add	x10, x10, #0xb8
100b2f8c4:     	cmp	x9, x10
100b2f8c8:     	b.lo	0x100b2f8ec <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x114>
100b2f8cc:     	ldr	x9, [x23, #0x80]
100b2f8d0:     	cbz	x9, 0x100b2f8ec <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x114>
100b2f8d4:     	ldr	x8, [x8, #0x28]
100b2f8d8:     	str	x8, [x9, #0x10]
100b2f8dc:     	cbz	x8, 0x100b2f8ec <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x114>
100b2f8e0:     	ldr	x9, [x8]
100b2f8e4:     	add	x9, x9, #0x1
100b2f8e8:     	str	x9, [x8]
100b2f8ec:     	str	wzr, [x23, #0x40]
100b2f8f0:     	ldr	x8, [x23]
100b2f8f4:     	add	x8, x8, #0x1
100b2f8f8:     	str	x8, [x23]
100b2f8fc:     	bl	0x100b30074 <_module_var_accessor_backend$services$dreamina_route_service$urllib>
100b2f900:     	cbz	x0, 0x100b30040 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x868>
100b2f904:     	mov	x1, x0
100b2f908:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b2f90c:     	ldr	x2, [x28, #0xe48]
100b2f910:     	mov	x0, x22
100b2f914:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b2f918:     	mov	x24, x0
100b2f91c:     	cbz	x0, 0x100b2fc3c <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x464>
100b2f920:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2f924:     	ldr	x2, [x8, #0xe50]
100b2f928:     	mov	x0, x22
100b2f92c:     	mov	x1, x24
100b2f930:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b2f934:     	mov	x25, x0
100b2f938:     	ldr	x8, [x24]
100b2f93c:     	subs	x8, x8, #0x1
100b2f940:     	str	x8, [x24]
100b2f944:     	b.eq	0x100b2f9ac <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x1d4>
100b2f948:     	cbz	x25, 0x100b2f9c0 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x1e8>
100b2f94c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2f950:     	ldr	x8, [x8, #0x3a0]
100b2f954:     	cmp	x20, x8
100b2f958:     	b.eq	0x100b2fa14 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x23c>
100b2f95c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2f960:     	ldr	x8, [x8, #0x380]
100b2f964:     	cmp	x20, x8
100b2f968:     	b.eq	0x100b2fa08 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x230>
100b2f96c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2f970:     	ldr	x8, [x8, #0x388]
100b2f974:     	cmp	x20, x8
100b2f978:     	b.eq	0x100b2fa08 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x230>
100b2f97c:     	ldr	x8, [x20, #0x8]
100b2f980:     	ldr	x9, [x8, #0x60]
100b2f984:     	cbz	x9, 0x100b2f9c8 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x1f0>
100b2f988:     	ldr	x9, [x9, #0x48]
100b2f98c:     	cbz	x9, 0x100b2f9c8 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x1f0>
100b2f990:     	mov	x0, x20
100b2f994:     	blr	x9
100b2f998:     	sxtw	x0, w0
100b2f99c:     	mov	x8, x20
100b2f9a0:     	cmp	x0, #0x0
100b2f9a4:     	b.gt	0x100b2fa14 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x23c>
100b2f9a8:     	b	0x100b2fa04 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x22c>
100b2f9ac:     	ldr	x8, [x24, #0x8]
100b2f9b0:     	ldr	x8, [x8, #0x30]
100b2f9b4:     	mov	x0, x24
100b2f9b8:     	blr	x8
100b2f9bc:     	cbnz	x25, 0x100b2f94c <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x174>
100b2f9c0:     	mov	x24, #0x0               ; =0
100b2f9c4:     	b	0x100b2fc3c <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x464>
100b2f9c8:     	ldr	x9, [x8, #0x70]
100b2f9cc:     	cbz	x9, 0x100b2f9d8 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x200>
100b2f9d0:     	ldr	x9, [x9]
100b2f9d4:     	cbnz	x9, 0x100b2f9f0 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x218>
100b2f9d8:     	ldr	x9, [x8, #0x68]
100b2f9dc:     	mov	x8, x20
100b2f9e0:     	cbz	x9, 0x100b2fa14 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x23c>
100b2f9e4:     	ldr	x9, [x9]
100b2f9e8:     	mov	x8, x20
100b2f9ec:     	cbz	x9, 0x100b2fa14 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x23c>
100b2f9f0:     	mov	x0, x20
100b2f9f4:     	blr	x9
100b2f9f8:     	mov	x8, x20
100b2f9fc:     	cmp	x0, #0x0
100b2fa00:     	b.gt	0x100b2fa14 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x23c>
100b2fa04:     	cbnz	x0, 0x100b2fbc8 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x3f0>
100b2fa08:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b2fa0c:     	add	x8, x8, #0xf78
100b2fa10:     	ldr	x8, [x8, #0x48]
100b2fa14:     	mov	x0, x8
100b2fa18:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b2fa1c:     	cbz	x0, 0x100b2fbc8 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x3f0>
100b2fa20:     	mov	x26, x0
100b2fa24:     	mov	w8, #0x2c               ; =44
100b2fa28:     	str	w8, [x23, #0x28]
100b2fa2c:     	mov	x0, x22
100b2fa30:     	mov	x1, x25
100b2fa34:     	mov	x2, x26
100b2fa38:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b2fa3c:     	mov	x24, x0
100b2fa40:     	ldr	x8, [x25]
100b2fa44:     	subs	x8, x8, #0x1
100b2fa48:     	str	x8, [x25]
100b2fa4c:     	b.eq	0x100b2fc08 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x430>
100b2fa50:     	ldr	x8, [x26]
100b2fa54:     	subs	x8, x8, #0x1
100b2fa58:     	str	x8, [x26]
100b2fa5c:     	b.eq	0x100b2fc28 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x450>
100b2fa60:     	cbz	x24, 0x100b2fc3c <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x464>
100b2fa64:     	bl	0x100b30074 <_module_var_accessor_backend$services$dreamina_route_service$urllib>
100b2fa68:     	cbz	x0, 0x100b30058 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x880>
100b2fa6c:     	mov	x1, x0
100b2fa70:     	ldr	x2, [x28, #0xe48]
100b2fa74:     	mov	x0, x22
100b2fa78:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b2fa7c:     	cbz	x0, 0x100b2ff98 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x7c0>
100b2fa80:     	mov	x26, x0
100b2fa84:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2fa88:     	ldr	x2, [x8, #0xe58]
100b2fa8c:     	mov	x0, x22
100b2fa90:     	mov	x1, x26
100b2fa94:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b2fa98:     	mov	x25, x0
100b2fa9c:     	ldr	x8, [x26]
100b2faa0:     	subs	x8, x8, #0x1
100b2faa4:     	str	x8, [x26]
100b2faa8:     	b.ne	0x100b2fabc <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x2e4>
100b2faac:     	ldr	x8, [x26, #0x8]
100b2fab0:     	ldr	x8, [x8, #0x30]
100b2fab4:     	mov	x0, x26
100b2fab8:     	blr	x8
100b2fabc:     	cbz	x25, 0x100b2ff98 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x7c0>
100b2fac0:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2fac4:     	ldr	x2, [x8, #0xe60]
100b2fac8:     	mov	x0, x22
100b2facc:     	mov	x1, x24
100b2fad0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b2fad4:     	cbz	x0, 0x100b2ff1c <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x744>
100b2fad8:     	mov	x26, x0
100b2fadc:     	mov	w8, #0x2d               ; =45
100b2fae0:     	str	w8, [x23, #0x28]
100b2fae4:     	str	x0, [sp, #0x38]
100b2fae8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2faec:     	ldr	x8, [x8, #0x3a0]
100b2faf0:     	stp	x8, x19, [sp, #0x40]
100b2faf4:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b2faf8:     	ldr	x4, [x8, #0xe68]
100b2fafc:     	add	x2, sp, #0x38
100b2fb00:     	add	x3, sp, #0x40
100b2fb04:     	mov	x0, x22
100b2fb08:     	mov	x1, x25
100b2fb0c:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100b2fb10:     	ldr	x8, [x25]
100b2fb14:     	subs	x8, x8, #0x1
100b2fb18:     	str	x8, [x25]
100b2fb1c:     	mov	x28, x0
100b2fb20:     	b.eq	0x100b2ff5c <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x784>
100b2fb24:     	ldr	x8, [x26]
100b2fb28:     	subs	x8, x8, #0x1
100b2fb2c:     	str	x8, [x26]
100b2fb30:     	b.eq	0x100b2ff80 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x7a8>
100b2fb34:     	cbz	x0, 0x100b2ff98 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x7c0>
100b2fb38:     	ldr	x8, [x22, #0x38]
100b2fb3c:     	ldr	x9, [x8, #0x8]
100b2fb40:     	ldp	x22, x9, [x9, #0x28]
100b2fb44:     	str	x9, [x8, #0x8]
100b2fb48:     	mov	w8, #-0x1               ; =-1
100b2fb4c:     	str	w8, [x22, #0x40]
100b2fb50:     	ldr	x8, [x22, #0x10]
100b2fb54:     	cbz	x8, 0x100b2fb80 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x3a8>
100b2fb58:     	str	xzr, [x22, #0x10]
100b2fb5c:     	ldr	x9, [x8]
100b2fb60:     	subs	x9, x9, #0x1
100b2fb64:     	str	x9, [x8]
100b2fb68:     	b.ne	0x100b2fb80 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x3a8>
100b2fb6c:     	ldr	x9, [x8, #0x8]
100b2fb70:     	ldr	x9, [x9, #0x30]
100b2fb74:     	mov	x0, x8
100b2fb78:     	blr	x9
100b2fb7c:     	mov	x0, x28
100b2fb80:     	ldr	x8, [x22]
100b2fb84:     	subs	x8, x8, #0x1
100b2fb88:     	str	x8, [x22]
100b2fb8c:     	b.eq	0x100b2ffb8 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x7e0>
100b2fb90:     	str	xzr, [x22, #0x88]
100b2fb94:     	ldr	x8, [x24]
100b2fb98:     	subs	x8, x8, #0x1
100b2fb9c:     	str	x8, [x24]
100b2fba0:     	b.eq	0x100b2ffe0 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x808>
100b2fba4:     	ldr	x8, [x21]
100b2fba8:     	subs	x8, x8, #0x1
100b2fbac:     	str	x8, [x21]
100b2fbb0:     	b.eq	0x100b30004 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x82c>
100b2fbb4:     	ldr	x8, [x20]
100b2fbb8:     	subs	x8, x8, #0x1
100b2fbbc:     	str	x8, [x20]
100b2fbc0:     	b.ne	0x100b2fe48 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x670>
100b2fbc4:     	b	0x100b30028 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x850>
100b2fbc8:     	ldr	q0, [x22, #0x60]
100b2fbcc:     	str	q0, [sp, #0x20]
100b2fbd0:     	ldr	x8, [x22, #0x70]
100b2fbd4:     	str	x8, [sp, #0x30]
100b2fbd8:     	stp	xzr, xzr, [x22, #0x68]
100b2fbdc:     	str	xzr, [x22, #0x60]
100b2fbe0:     	ldr	x8, [x25]
100b2fbe4:     	subs	x8, x8, #0x1
100b2fbe8:     	str	x8, [x25]
100b2fbec:     	b.ne	0x100b2fc00 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x428>
100b2fbf0:     	ldr	x8, [x25, #0x8]
100b2fbf4:     	ldr	x8, [x8, #0x30]
100b2fbf8:     	mov	x0, x25
100b2fbfc:     	blr	x8
100b2fc00:     	mov	x24, #0x0               ; =0
100b2fc04:     	b	0x100b2fc54 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x47c>
100b2fc08:     	ldr	x8, [x25, #0x8]
100b2fc0c:     	ldr	x8, [x8, #0x30]
100b2fc10:     	mov	x0, x25
100b2fc14:     	blr	x8
100b2fc18:     	ldr	x8, [x26]
100b2fc1c:     	subs	x8, x8, #0x1
100b2fc20:     	str	x8, [x26]
100b2fc24:     	b.ne	0x100b2fa60 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x288>
100b2fc28:     	ldr	x8, [x26, #0x8]
100b2fc2c:     	ldr	x8, [x8, #0x30]
100b2fc30:     	mov	x0, x26
100b2fc34:     	blr	x8
100b2fc38:     	cbnz	x24, 0x100b2fa64 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x28c>
100b2fc3c:     	ldr	q0, [x22, #0x60]
100b2fc40:     	str	q0, [sp, #0x20]
100b2fc44:     	ldr	x8, [x22, #0x70]
100b2fc48:     	str	x8, [sp, #0x30]
100b2fc4c:     	stp	xzr, xzr, [x22, #0x68]
100b2fc50:     	str	xzr, [x22, #0x60]
100b2fc54:     	mov	w1, #0x2c               ; =44
100b2fc58:     	ldr	x25, [sp, #0x30]
100b2fc5c:     	cbz	x25, 0x100b2fc90 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x4b8>
100b2fc60:     	ldr	x8, [x25, #0x18]
100b2fc64:     	cmp	x8, x23
100b2fc68:     	b.eq	0x100b2fccc <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x4f4>
100b2fc6c:     	mov	x0, x23
100b2fc70:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b2fc74:     	str	x25, [x0, #0x10]
100b2fc78:     	ldr	x8, [x25]
100b2fc7c:     	add	x8, x8, #0x1
100b2fc80:     	str	x8, [x25]
100b2fc84:     	ldr	x8, [sp, #0x30]
100b2fc88:     	cbnz	x8, 0x100b2fca0 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x4c8>
100b2fc8c:     	b	0x100b2fcc8 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x4f0>
100b2fc90:     	mov	x0, x23
100b2fc94:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b2fc98:     	ldr	x8, [sp, #0x30]
100b2fc9c:     	cbz	x8, 0x100b2fcc8 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x4f0>
100b2fca0:     	ldr	x9, [x8]
100b2fca4:     	subs	x9, x9, #0x1
100b2fca8:     	str	x9, [x8]
100b2fcac:     	b.ne	0x100b2fcc8 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x4f0>
100b2fcb0:     	ldr	x9, [x8, #0x8]
100b2fcb4:     	ldr	x9, [x9, #0x30]
100b2fcb8:     	mov	x25, x0
100b2fcbc:     	mov	x0, x8
100b2fcc0:     	blr	x9
100b2fcc4:     	mov	x0, x25
100b2fcc8:     	str	x0, [sp, #0x30]
100b2fccc:     	stp	x19, x24, [sp, #0x10]
100b2fcd0:     	stp	x21, x20, [sp]
100b2fcd4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100b2fcd8:     	add	x1, x1, #0xc2b
100b2fcdc:     	mov	x0, x23
100b2fce0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100b2fce4:     	ldr	x0, [x27, #0xd48]
100b2fce8:     	cmp	x23, x0
100b2fcec:     	b.ne	0x100b2fd10 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x538>
100b2fcf0:     	ldr	x8, [x0]
100b2fcf4:     	subs	x8, x8, #0x1
100b2fcf8:     	str	x8, [x0]
100b2fcfc:     	b.ne	0x100b2fd0c <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x534>
100b2fd00:     	ldr	x8, [x0, #0x8]
100b2fd04:     	ldr	x8, [x8, #0x30]
100b2fd08:     	blr	x8
100b2fd0c:     	str	xzr, [x27, #0xd48]
100b2fd10:     	ldr	x8, [x22, #0x38]
100b2fd14:     	ldr	x9, [x8, #0x8]
100b2fd18:     	ldp	x23, x9, [x9, #0x28]
100b2fd1c:     	str	x9, [x8, #0x8]
100b2fd20:     	mov	w8, #-0x1               ; =-1
100b2fd24:     	str	w8, [x23, #0x40]
100b2fd28:     	ldr	x0, [x23, #0x10]
100b2fd2c:     	cbz	x0, 0x100b2fd44 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x56c>
100b2fd30:     	str	xzr, [x23, #0x10]
100b2fd34:     	ldr	x8, [x0]
100b2fd38:     	subs	x8, x8, #0x1
100b2fd3c:     	str	x8, [x0]
100b2fd40:     	b.eq	0x100b2fefc <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x724>
100b2fd44:     	ldr	x8, [x23]
100b2fd48:     	subs	x8, x8, #0x1
100b2fd4c:     	str	x8, [x23]
100b2fd50:     	b.ne	0x100b2fd64 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x58c>
100b2fd54:     	ldr	x8, [x23, #0x8]
100b2fd58:     	ldr	x8, [x8, #0x30]
100b2fd5c:     	mov	x0, x23
100b2fd60:     	blr	x8
100b2fd64:     	str	xzr, [x23, #0x88]
100b2fd68:     	ldr	q0, [sp, #0x20]
100b2fd6c:     	str	q0, [sp, #0x40]
100b2fd70:     	ldr	x8, [sp, #0x30]
100b2fd74:     	str	x8, [sp, #0x50]
100b2fd78:     	stp	xzr, xzr, [sp, #0x20]
100b2fd7c:     	str	xzr, [sp, #0x30]
100b2fd80:     	cbz	x24, 0x100b2fda4 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x5cc>
100b2fd84:     	ldr	x8, [x24]
100b2fd88:     	subs	x8, x8, #0x1
100b2fd8c:     	str	x8, [x24]
100b2fd90:     	b.ne	0x100b2fda4 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x5cc>
100b2fd94:     	ldr	x8, [x24, #0x8]
100b2fd98:     	ldr	x8, [x8, #0x30]
100b2fd9c:     	mov	x0, x24
100b2fda0:     	blr	x8
100b2fda4:     	ldr	q0, [sp, #0x40]
100b2fda8:     	str	q0, [sp, #0x20]
100b2fdac:     	ldr	x8, [sp, #0x50]
100b2fdb0:     	str	x8, [sp, #0x30]
100b2fdb4:     	ldr	x8, [x21]
100b2fdb8:     	subs	x8, x8, #0x1
100b2fdbc:     	str	x8, [x21]
100b2fdc0:     	b.eq	0x100b2fea8 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x6d0>
100b2fdc4:     	ldr	x8, [x20]
100b2fdc8:     	subs	x8, x8, #0x1
100b2fdcc:     	str	x8, [x20]
100b2fdd0:     	b.eq	0x100b2fec8 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x6f0>
100b2fdd4:     	ldr	x8, [x19]
100b2fdd8:     	subs	x8, x8, #0x1
100b2fddc:     	str	x8, [x19]
100b2fde0:     	b.eq	0x100b2fee8 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x710>
100b2fde4:     	ldr	x8, [sp, #0x30]
100b2fde8:     	ldp	x0, x20, [x22, #0x60]
100b2fdec:     	ldr	x19, [x22, #0x70]
100b2fdf0:     	ldr	q0, [sp, #0x20]
100b2fdf4:     	str	q0, [x22, #0x60]
100b2fdf8:     	str	x8, [x22, #0x70]
100b2fdfc:     	cbz	x0, 0x100b2fe1c <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x644>
100b2fe00:     	ldr	x8, [x0]
100b2fe04:     	subs	x8, x8, #0x1
100b2fe08:     	str	x8, [x0]
100b2fe0c:     	b.ne	0x100b2fe1c <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x644>
100b2fe10:     	ldr	x8, [x0, #0x8]
100b2fe14:     	ldr	x8, [x8, #0x30]
100b2fe18:     	blr	x8
100b2fe1c:     	cbz	x20, 0x100b2fe40 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x668>
100b2fe20:     	ldr	x8, [x20]
100b2fe24:     	subs	x8, x8, #0x1
100b2fe28:     	str	x8, [x20]
100b2fe2c:     	b.ne	0x100b2fe40 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x668>
100b2fe30:     	ldr	x8, [x20, #0x8]
100b2fe34:     	ldr	x8, [x8, #0x30]
100b2fe38:     	mov	x0, x20
100b2fe3c:     	blr	x8
100b2fe40:     	mov	x0, #0x0                ; =0
100b2fe44:     	cbz	x19, 0x100b2fe70 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x698>
100b2fe48:     	ldr	x8, [x19]
100b2fe4c:     	subs	x8, x8, #0x1
100b2fe50:     	str	x8, [x19]
100b2fe54:     	b.ne	0x100b2fe70 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x698>
100b2fe58:     	ldr	x8, [x19, #0x8]
100b2fe5c:     	ldr	x8, [x8, #0x30]
100b2fe60:     	mov	x20, x0
100b2fe64:     	mov	x0, x19
100b2fe68:     	blr	x8
100b2fe6c:     	mov	x0, x20
100b2fe70:     	ldr	x8, [sp, #0x58]
100b2fe74:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b2fe78:     	ldr	x9, [x9, #0x10]
100b2fe7c:     	ldr	x9, [x9]
100b2fe80:     	cmp	x9, x8
100b2fe84:     	b.ne	0x100b30070 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x898>
100b2fe88:     	ldp	x29, x30, [sp, #0xb0]
100b2fe8c:     	ldp	x20, x19, [sp, #0xa0]
100b2fe90:     	ldp	x22, x21, [sp, #0x90]
100b2fe94:     	ldp	x24, x23, [sp, #0x80]
100b2fe98:     	ldp	x26, x25, [sp, #0x70]
100b2fe9c:     	ldp	x28, x27, [sp, #0x60]
100b2fea0:     	add	sp, sp, #0xc0
100b2fea4:     	ret
100b2fea8:     	ldr	x8, [x21, #0x8]
100b2feac:     	ldr	x8, [x8, #0x30]
100b2feb0:     	mov	x0, x21
100b2feb4:     	blr	x8
100b2feb8:     	ldr	x8, [x20]
100b2febc:     	subs	x8, x8, #0x1
100b2fec0:     	str	x8, [x20]
100b2fec4:     	b.ne	0x100b2fdd4 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x5fc>
100b2fec8:     	ldr	x8, [x20, #0x8]
100b2fecc:     	ldr	x8, [x8, #0x30]
100b2fed0:     	mov	x0, x20
100b2fed4:     	blr	x8
100b2fed8:     	ldr	x8, [x19]
100b2fedc:     	subs	x8, x8, #0x1
100b2fee0:     	str	x8, [x19]
100b2fee4:     	b.ne	0x100b2fde4 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x60c>
100b2fee8:     	ldr	x8, [x19, #0x8]
100b2feec:     	ldr	x8, [x8, #0x30]
100b2fef0:     	mov	x0, x19
100b2fef4:     	blr	x8
100b2fef8:     	b	0x100b2fde4 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x60c>
100b2fefc:     	ldr	x8, [x0, #0x8]
100b2ff00:     	ldr	x8, [x8, #0x30]
100b2ff04:     	blr	x8
100b2ff08:     	ldr	x8, [x23]
100b2ff0c:     	subs	x8, x8, #0x1
100b2ff10:     	str	x8, [x23]
100b2ff14:     	b.ne	0x100b2fd64 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x58c>
100b2ff18:     	b	0x100b2fd54 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x57c>
100b2ff1c:     	ldr	q0, [x22, #0x60]
100b2ff20:     	str	q0, [sp, #0x20]
100b2ff24:     	ldr	x8, [x22, #0x70]
100b2ff28:     	str	x8, [sp, #0x30]
100b2ff2c:     	stp	xzr, xzr, [x22, #0x68]
100b2ff30:     	str	xzr, [x22, #0x60]
100b2ff34:     	ldr	x8, [x25]
100b2ff38:     	subs	x8, x8, #0x1
100b2ff3c:     	str	x8, [x25]
100b2ff40:     	b.ne	0x100b2ff54 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x77c>
100b2ff44:     	ldr	x8, [x25, #0x8]
100b2ff48:     	ldr	x8, [x8, #0x30]
100b2ff4c:     	mov	x0, x25
100b2ff50:     	blr	x8
100b2ff54:     	mov	w1, #0x2e               ; =46
100b2ff58:     	b	0x100b2fc58 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x480>
100b2ff5c:     	ldr	x8, [x25, #0x8]
100b2ff60:     	ldr	x8, [x8, #0x30]
100b2ff64:     	mov	x0, x25
100b2ff68:     	blr	x8
100b2ff6c:     	mov	x0, x28
100b2ff70:     	ldr	x8, [x26]
100b2ff74:     	subs	x8, x8, #0x1
100b2ff78:     	str	x8, [x26]
100b2ff7c:     	b.ne	0x100b2fb34 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x35c>
100b2ff80:     	ldr	x8, [x26, #0x8]
100b2ff84:     	ldr	x8, [x8, #0x30]
100b2ff88:     	mov	x0, x26
100b2ff8c:     	blr	x8
100b2ff90:     	mov	x0, x28
100b2ff94:     	cbnz	x28, 0x100b2fb38 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x360>
100b2ff98:     	ldr	q0, [x22, #0x60]
100b2ff9c:     	str	q0, [sp, #0x20]
100b2ffa0:     	ldr	x8, [x22, #0x70]
100b2ffa4:     	str	x8, [sp, #0x30]
100b2ffa8:     	stp	xzr, xzr, [x22, #0x68]
100b2ffac:     	str	xzr, [x22, #0x60]
100b2ffb0:     	mov	w1, #0x2d               ; =45
100b2ffb4:     	b	0x100b2fc58 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x480>
100b2ffb8:     	ldr	x8, [x22, #0x8]
100b2ffbc:     	ldr	x8, [x8, #0x30]
100b2ffc0:     	mov	x0, x22
100b2ffc4:     	blr	x8
100b2ffc8:     	mov	x0, x28
100b2ffcc:     	str	xzr, [x22, #0x88]
100b2ffd0:     	ldr	x8, [x24]
100b2ffd4:     	subs	x8, x8, #0x1
100b2ffd8:     	str	x8, [x24]
100b2ffdc:     	b.ne	0x100b2fba4 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x3cc>
100b2ffe0:     	ldr	x8, [x24, #0x8]
100b2ffe4:     	ldr	x8, [x8, #0x30]
100b2ffe8:     	mov	x0, x24
100b2ffec:     	blr	x8
100b2fff0:     	mov	x0, x28
100b2fff4:     	ldr	x8, [x21]
100b2fff8:     	subs	x8, x8, #0x1
100b2fffc:     	str	x8, [x21]
100b30000:     	b.ne	0x100b2fbb4 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x3dc>
100b30004:     	ldr	x8, [x21, #0x8]
100b30008:     	ldr	x8, [x8, #0x30]
100b3000c:     	mov	x0, x21
100b30010:     	blr	x8
100b30014:     	mov	x0, x28
100b30018:     	ldr	x8, [x20]
100b3001c:     	subs	x8, x8, #0x1
100b30020:     	str	x8, [x20]
100b30024:     	b.ne	0x100b2fe48 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x670>
100b30028:     	ldr	x8, [x20, #0x8]
100b3002c:     	ldr	x8, [x8, #0x30]
100b30030:     	mov	x0, x20
100b30034:     	blr	x8
100b30038:     	mov	x0, x28
100b3003c:     	b	0x100b2fe48 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x670>
100b30040:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b30044:     	ldr	x2, [x8, #0xe40]
100b30048:     	add	x1, sp, #0x20
100b3004c:     	mov	x0, x22
100b30050:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100b30054:     	b	0x100b2fc00 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x428>
100b30058:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3005c:     	ldr	x2, [x8, #0xe40]
100b30060:     	add	x1, sp, #0x20
100b30064:     	mov	x0, x22
100b30068:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100b3006c:     	b	0x100b2ffb0 <_impl_backend$services$dreamina_route_service$$$function__5__parse_query+0x7d8>
100b30070:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100b30198 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag>:
100b30198:     	sub	sp, sp, #0xa0
100b3019c:     	stp	x28, x27, [sp, #0x40]
100b301a0:     	stp	x26, x25, [sp, #0x50]
100b301a4:     	stp	x24, x23, [sp, #0x60]
100b301a8:     	stp	x22, x21, [sp, #0x70]
100b301ac:     	stp	x20, x19, [sp, #0x80]
100b301b0:     	stp	x29, x30, [sp, #0x90]
100b301b4:     	add	x29, sp, #0x90
100b301b8:     	mov	x23, x0
100b301bc:     	ldp	x22, x21, [x2]
100b301c0:     	ldp	x20, x19, [x2, #0x10]
100b301c4:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b301c8:     	ldr	x24, [x28, #0xd58]
100b301cc:     	cbz	x24, 0x100b3020c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x74>
100b301d0:     	ldr	x8, [x24]
100b301d4:     	cmp	x8, #0x2
100b301d8:     	b.lt	0x100b301e8 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x50>
100b301dc:     	sub	x8, x8, #0x1
100b301e0:     	str	x8, [x24]
100b301e4:     	b	0x100b3020c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x74>
100b301e8:     	ldr	x9, [x24, #0x10]
100b301ec:     	cbz	x9, 0x100b30234 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x9c>
100b301f0:     	subs	x8, x8, #0x1
100b301f4:     	str	x8, [x24]
100b301f8:     	b.ne	0x100b3020c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x74>
100b301fc:     	ldr	x8, [x24, #0x8]
100b30200:     	ldr	x8, [x8, #0x30]
100b30204:     	mov	x0, x24
100b30208:     	blr	x8
100b3020c:     	adrp	x25, 0x102613000 <_mod_consts+0x22d0>
100b30210:     	add	x25, x25, #0xd00
100b30214:     	ldr	x1, [x25]
100b30218:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100b3021c:     	ldr	x2, [x8, #0xc40]
100b30220:     	mov	x0, x23
100b30224:     	mov	w3, #0x28               ; =40
100b30228:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100b3022c:     	mov	x24, x0
100b30230:     	str	x0, [x25, #0x58]
100b30234:     	ldr	x9, [x23, #0x38]
100b30238:     	add	x10, x24, #0x58
100b3023c:     	ldr	x8, [x9, #0x8]
100b30240:     	str	x8, [x24, #0x88]
100b30244:     	str	x10, [x9, #0x8]
100b30248:     	cbz	x8, 0x100b30294 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0xfc>
100b3024c:     	ldrb	w9, [x8, #0x45]
100b30250:     	cmp	w9, #0x1
100b30254:     	b.eq	0x100b30274 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0xdc>
100b30258:     	ldr	x9, [x8, #0x38]
100b3025c:     	ldr	x10, [x8, #0x20]
100b30260:     	ldrsw	x11, [x10, #0xa8]
100b30264:     	add	x10, x10, x11, lsl #1
100b30268:     	add	x10, x10, #0xb8
100b3026c:     	cmp	x9, x10
100b30270:     	b.lo	0x100b30294 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0xfc>
100b30274:     	ldr	x9, [x24, #0x80]
100b30278:     	cbz	x9, 0x100b30294 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0xfc>
100b3027c:     	ldr	x8, [x8, #0x28]
100b30280:     	str	x8, [x9, #0x10]
100b30284:     	cbz	x8, 0x100b30294 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0xfc>
100b30288:     	ldr	x9, [x8]
100b3028c:     	add	x9, x9, #0x1
100b30290:     	str	x9, [x8]
100b30294:     	str	wzr, [x24, #0x40]
100b30298:     	ldr	x8, [x24]
100b3029c:     	add	x8, x8, #0x1
100b302a0:     	str	x8, [x24]
100b302a4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b302a8:     	add	x8, x8, #0xf78
100b302ac:     	ldr	x2, [x8, #0x160]
100b302b0:     	mov	x0, x23
100b302b4:     	mov	x1, x21
100b302b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b302bc:     	mov	x25, x0
100b302c0:     	cbz	x0, 0x100b303e4 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x24c>
100b302c4:     	mov	x0, x20
100b302c8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b302cc:     	cbz	x0, 0x100b30368 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x1d0>
100b302d0:     	mov	x26, x0
100b302d4:     	mov	w8, #0x35               ; =53
100b302d8:     	str	w8, [x24, #0x28]
100b302dc:     	mov	x0, x23
100b302e0:     	mov	x1, x25
100b302e4:     	mov	x2, x26
100b302e8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b302ec:     	mov	x27, x0
100b302f0:     	ldr	x8, [x25]
100b302f4:     	subs	x8, x8, #0x1
100b302f8:     	str	x8, [x25]
100b302fc:     	b.eq	0x100b303ac <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x214>
100b30300:     	ldr	x8, [x26]
100b30304:     	subs	x8, x8, #0x1
100b30308:     	str	x8, [x26]
100b3030c:     	b.eq	0x100b303cc <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x234>
100b30310:     	cbz	x27, 0x100b303e0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x248>
100b30314:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b30318:     	ldr	x26, [x26, #0x3a0]
100b3031c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b30320:     	ldr	x28, [x28, #0x388]
100b30324:     	cmp	x27, x26
100b30328:     	b.eq	0x100b30404 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x26c>
100b3032c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b30330:     	ldr	x8, [x8, #0x380]
100b30334:     	cmp	x27, x8
100b30338:     	b.eq	0x100b30494 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x2fc>
100b3033c:     	cmp	x27, x28
100b30340:     	b.eq	0x100b30494 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x2fc>
100b30344:     	ldr	x8, [x27, #0x8]
100b30348:     	ldr	x9, [x8, #0x60]
100b3034c:     	cbz	x9, 0x100b3040c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x274>
100b30350:     	ldr	x9, [x9, #0x48]
100b30354:     	cbz	x9, 0x100b3040c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x274>
100b30358:     	mov	x0, x27
100b3035c:     	blr	x9
100b30360:     	sxtw	x0, w0
100b30364:     	b	0x100b30440 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x2a8>
100b30368:     	ldr	q0, [x23, #0x60]
100b3036c:     	str	q0, [sp, #0x30]
100b30370:     	ldr	x26, [x23, #0x70]
100b30374:     	stp	xzr, xzr, [x23, #0x68]
100b30378:     	str	xzr, [x23, #0x60]
100b3037c:     	ldr	x8, [x25]
100b30380:     	subs	x8, x8, #0x1
100b30384:     	str	x8, [x25]
100b30388:     	b.ne	0x100b3039c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x204>
100b3038c:     	ldr	x8, [x25, #0x8]
100b30390:     	ldr	x8, [x8, #0x30]
100b30394:     	mov	x0, x25
100b30398:     	blr	x8
100b3039c:     	mov	x25, #0x0               ; =0
100b303a0:     	mov	w1, #0x35               ; =53
100b303a4:     	cbnz	x26, 0x100b306c0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x528>
100b303a8:     	b	0x100b30938 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x7a0>
100b303ac:     	ldr	x8, [x25, #0x8]
100b303b0:     	ldr	x8, [x8, #0x30]
100b303b4:     	mov	x0, x25
100b303b8:     	blr	x8
100b303bc:     	ldr	x8, [x26]
100b303c0:     	subs	x8, x8, #0x1
100b303c4:     	str	x8, [x26]
100b303c8:     	b.ne	0x100b30310 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x178>
100b303cc:     	ldr	x8, [x26, #0x8]
100b303d0:     	ldr	x8, [x8, #0x30]
100b303d4:     	mov	x0, x26
100b303d8:     	blr	x8
100b303dc:     	cbnz	x27, 0x100b30314 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x17c>
100b303e0:     	mov	x25, #0x0               ; =0
100b303e4:     	ldr	q0, [x23, #0x60]
100b303e8:     	str	q0, [sp, #0x30]
100b303ec:     	ldr	x26, [x23, #0x70]
100b303f0:     	str	xzr, [x23, #0x70]
100b303f4:     	mov	w1, #0x35               ; =53
100b303f8:     	stp	xzr, xzr, [x23, #0x60]
100b303fc:     	cbnz	x26, 0x100b306c0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x528>
100b30400:     	b	0x100b30938 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x7a0>
100b30404:     	mov	x27, x26
100b30408:     	b	0x100b304c8 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x330>
100b3040c:     	ldr	x9, [x8, #0x70]
100b30410:     	cbz	x9, 0x100b30428 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x290>
100b30414:     	ldr	x9, [x9]
100b30418:     	cbz	x9, 0x100b30428 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x290>
100b3041c:     	mov	x0, x27
100b30420:     	blr	x9
100b30424:     	b	0x100b30440 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x2a8>
100b30428:     	ldr	x8, [x8, #0x68]
100b3042c:     	cbz	x8, 0x100b304c8 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x330>
100b30430:     	ldr	x8, [x8]
100b30434:     	cbz	x8, 0x100b304c8 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x330>
100b30438:     	mov	x0, x27
100b3043c:     	blr	x8
100b30440:     	cmp	x0, #0x0
100b30444:     	b.gt	0x100b304c8 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x330>
100b30448:     	cbz	x0, 0x100b30494 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x2fc>
100b3044c:     	ldr	q0, [x23, #0x60]
100b30450:     	str	q0, [sp, #0x30]
100b30454:     	ldr	x26, [x23, #0x70]
100b30458:     	stp	xzr, xzr, [x23, #0x68]
100b3045c:     	str	xzr, [x23, #0x60]
100b30460:     	ldr	x8, [x27]
100b30464:     	subs	x8, x8, #0x1
100b30468:     	str	x8, [x27]
100b3046c:     	b.ne	0x100b30480 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x2e8>
100b30470:     	ldr	x8, [x27, #0x8]
100b30474:     	ldr	x8, [x8, #0x30]
100b30478:     	mov	x0, x27
100b3047c:     	blr	x8
100b30480:     	mov	x25, #0x0               ; =0
100b30484:     	mov	w1, #0x35               ; =53
100b30488:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b3048c:     	cbnz	x26, 0x100b306c0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x528>
100b30490:     	b	0x100b30938 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x7a0>
100b30494:     	ldr	x8, [x27]
100b30498:     	subs	x8, x8, #0x1
100b3049c:     	str	x8, [x27]
100b304a0:     	b.ne	0x100b304b4 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x31c>
100b304a4:     	ldr	x8, [x27, #0x8]
100b304a8:     	ldr	x8, [x8, #0x30]
100b304ac:     	mov	x0, x27
100b304b0:     	blr	x8
100b304b4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b304b8:     	ldr	x1, [x1, #0x388]
100b304bc:     	mov	x0, x23
100b304c0:     	bl	0x1024129d4 <_MAKE_LIST1>
100b304c4:     	mov	x27, x0
100b304c8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b304cc:     	add	x8, x8, #0xf78
100b304d0:     	ldr	x2, [x8, #0x10]
100b304d4:     	mov	x0, x23
100b304d8:     	mov	x1, x27
100b304dc:     	bl	0x100b30c14 <_LOOKUP_SUBSCRIPT_CONST>
100b304e0:     	mov	x25, x0
100b304e4:     	ldr	x8, [x27]
100b304e8:     	subs	x8, x8, #0x1
100b304ec:     	str	x8, [x27]
100b304f0:     	b.eq	0x100b30668 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x4d0>
100b304f4:     	cbz	x25, 0x100b3067c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x4e4>
100b304f8:     	cmp	x25, x28
100b304fc:     	b.eq	0x100b30700 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x568>
100b30500:     	mov	x0, x25
100b30504:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b30508:     	cbz	x0, 0x100b306a0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x508>
100b3050c:     	mov	x28, x0
100b30510:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b30514:     	ldr	x2, [x8, #0xdc8]
100b30518:     	mov	x0, x23
100b3051c:     	mov	x1, x28
100b30520:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b30524:     	mov	x27, x0
100b30528:     	ldr	x8, [x28]
100b3052c:     	subs	x8, x8, #0x1
100b30530:     	str	x8, [x28]
100b30534:     	b.ne	0x100b30548 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x3b0>
100b30538:     	ldr	x8, [x28, #0x8]
100b3053c:     	ldr	x8, [x8, #0x30]
100b30540:     	mov	x0, x28
100b30544:     	blr	x8
100b30548:     	cbz	x27, 0x100b306a0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x508>
100b3054c:     	mov	w8, #0x38               ; =56
100b30550:     	str	w8, [x24, #0x28]
100b30554:     	mov	x0, x23
100b30558:     	mov	x1, x27
100b3055c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100b30560:     	mov	x28, x0
100b30564:     	ldr	x8, [x27]
100b30568:     	subs	x8, x8, #0x1
100b3056c:     	str	x8, [x27]
100b30570:     	b.ne	0x100b30584 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x3ec>
100b30574:     	ldr	x8, [x27, #0x8]
100b30578:     	ldr	x8, [x8, #0x30]
100b3057c:     	mov	x0, x27
100b30580:     	blr	x8
100b30584:     	cbz	x28, 0x100b306a0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x508>
100b30588:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b3058c:     	add	x8, x8, #0xf78
100b30590:     	ldr	x2, [x8, #0x1b8]
100b30594:     	mov	x0, x23
100b30598:     	mov	x1, x28
100b3059c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b305a0:     	mov	x27, x0
100b305a4:     	ldr	x8, [x28]
100b305a8:     	subs	x8, x8, #0x1
100b305ac:     	str	x8, [x28]
100b305b0:     	b.ne	0x100b305c4 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x42c>
100b305b4:     	ldr	x8, [x28, #0x8]
100b305b8:     	ldr	x8, [x8, #0x30]
100b305bc:     	mov	x0, x28
100b305c0:     	blr	x8
100b305c4:     	cbz	x27, 0x100b306a0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x508>
100b305c8:     	mov	w8, #0x38               ; =56
100b305cc:     	str	w8, [x24, #0x28]
100b305d0:     	mov	x0, x23
100b305d4:     	mov	x1, x27
100b305d8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100b305dc:     	mov	x28, x0
100b305e0:     	ldr	x8, [x27]
100b305e4:     	subs	x8, x8, #0x1
100b305e8:     	str	x8, [x27]
100b305ec:     	b.ne	0x100b30600 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x468>
100b305f0:     	ldr	x8, [x27, #0x8]
100b305f4:     	ldr	x8, [x8, #0x30]
100b305f8:     	mov	x0, x27
100b305fc:     	blr	x8
100b30600:     	cbz	x28, 0x100b306a0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x508>
100b30604:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b30608:     	ldr	x2, [x8, #0xe70]
100b3060c:     	mov	x0, x23
100b30610:     	mov	x1, x22
100b30614:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b30618:     	cbz	x0, 0x100b308f8 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x760>
100b3061c:     	mov	x27, x0
100b30620:     	mov	x1, x28
100b30624:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100b30628:     	ldr	x8, [x28]
100b3062c:     	subs	x8, x8, #0x1
100b30630:     	str	x8, [x28]
100b30634:     	b.eq	0x100b30bb0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0xa18>
100b30638:     	ldr	x8, [x27]
100b3063c:     	subs	x8, x8, #0x1
100b30640:     	str	x8, [x27]
100b30644:     	b.eq	0x100b30bd8 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0xa40>
100b30648:     	cmn	w0, #0x1
100b3064c:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b30650:     	b.eq	0x100b30bfc <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0xa64>
100b30654:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b30658:     	ldr	x8, [x8, #0x380]
100b3065c:     	cmp	w0, #0x1
100b30660:     	csel	x26, x26, x8, eq
100b30664:     	b	0x100b30790 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x5f8>
100b30668:     	ldr	x8, [x27, #0x8]
100b3066c:     	ldr	x8, [x8, #0x30]
100b30670:     	mov	x0, x27
100b30674:     	blr	x8
100b30678:     	cbnz	x25, 0x100b304f8 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x360>
100b3067c:     	ldr	q0, [x23, #0x60]
100b30680:     	str	q0, [sp, #0x30]
100b30684:     	ldr	x26, [x23, #0x70]
100b30688:     	str	xzr, [x23, #0x70]
100b3068c:     	mov	w1, #0x35               ; =53
100b30690:     	stp	xzr, xzr, [x23, #0x60]
100b30694:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b30698:     	cbnz	x26, 0x100b306c0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x528>
100b3069c:     	b	0x100b30938 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x7a0>
100b306a0:     	ldr	q0, [x23, #0x60]
100b306a4:     	str	q0, [sp, #0x30]
100b306a8:     	ldr	x26, [x23, #0x70]
100b306ac:     	str	xzr, [x23, #0x70]
100b306b0:     	mov	w1, #0x38               ; =56
100b306b4:     	stp	xzr, xzr, [x23, #0x60]
100b306b8:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b306bc:     	cbz	x26, 0x100b30938 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x7a0>
100b306c0:     	ldr	x8, [x26, #0x18]
100b306c4:     	cmp	x8, x24
100b306c8:     	b.eq	0x100b306f8 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x560>
100b306cc:     	mov	x0, x24
100b306d0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b306d4:     	mov	x27, x0
100b306d8:     	str	x26, [x0, #0x10]
100b306dc:     	ldr	x8, [x26]
100b306e0:     	cbnz	x8, 0x100b30944 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x7ac>
100b306e4:     	ldr	x8, [x26, #0x8]
100b306e8:     	ldr	x8, [x8, #0x30]
100b306ec:     	mov	x0, x26
100b306f0:     	blr	x8
100b306f4:     	b	0x100b30944 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x7ac>
100b306f8:     	mov	x27, x26
100b306fc:     	b	0x100b30944 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x7ac>
100b30700:     	cmp	x19, x26
100b30704:     	b.eq	0x100b30790 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x5f8>
100b30708:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3070c:     	ldr	x26, [x26, #0x380]
100b30710:     	cmp	x19, x26
100b30714:     	b.eq	0x100b30790 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x5f8>
100b30718:     	cmp	x19, x28
100b3071c:     	b.eq	0x100b30790 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x5f8>
100b30720:     	ldr	x8, [x19, #0x8]
100b30724:     	ldr	x9, [x8, #0x60]
100b30728:     	cbz	x9, 0x100b30748 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x5b0>
100b3072c:     	ldr	x9, [x9, #0x48]
100b30730:     	cbz	x9, 0x100b30748 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x5b0>
100b30734:     	mov	x0, x19
100b30738:     	blr	x9
100b3073c:     	sxtw	x0, w0
100b30740:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b30744:     	b	0x100b30780 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x5e8>
100b30748:     	ldr	x9, [x8, #0x70]
100b3074c:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b30750:     	cbz	x9, 0x100b30768 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x5d0>
100b30754:     	ldr	x9, [x9]
100b30758:     	cbz	x9, 0x100b30768 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x5d0>
100b3075c:     	mov	x0, x19
100b30760:     	blr	x9
100b30764:     	b	0x100b30780 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x5e8>
100b30768:     	ldr	x8, [x8, #0x68]
100b3076c:     	cbz	x8, 0x100b30788 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x5f0>
100b30770:     	ldr	x8, [x8]
100b30774:     	cbz	x8, 0x100b30788 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x5f0>
100b30778:     	mov	x0, x19
100b3077c:     	blr	x8
100b30780:     	cmp	x0, #0x0
100b30784:     	b.le	0x100b308cc <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x734>
100b30788:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3078c:     	ldr	x26, [x26, #0x3a0]
100b30790:     	ldr	x8, [x26]
100b30794:     	add	x8, x8, #0x1
100b30798:     	str	x8, [x26]
100b3079c:     	ldr	x8, [x23, #0x38]
100b307a0:     	ldr	x9, [x8, #0x8]
100b307a4:     	ldp	x23, x9, [x9, #0x28]
100b307a8:     	str	x9, [x8, #0x8]
100b307ac:     	mov	w8, #-0x1               ; =-1
100b307b0:     	str	w8, [x23, #0x40]
100b307b4:     	ldr	x0, [x23, #0x10]
100b307b8:     	cbz	x0, 0x100b307dc <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x644>
100b307bc:     	str	xzr, [x23, #0x10]
100b307c0:     	ldr	x8, [x0]
100b307c4:     	subs	x8, x8, #0x1
100b307c8:     	str	x8, [x0]
100b307cc:     	b.ne	0x100b307dc <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x644>
100b307d0:     	ldr	x8, [x0, #0x8]
100b307d4:     	ldr	x8, [x8, #0x30]
100b307d8:     	blr	x8
100b307dc:     	ldr	x8, [x23]
100b307e0:     	subs	x8, x8, #0x1
100b307e4:     	str	x8, [x23]
100b307e8:     	b.eq	0x100b30834 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x69c>
100b307ec:     	str	xzr, [x23, #0x88]
100b307f0:     	ldr	x8, [x25]
100b307f4:     	subs	x8, x8, #0x1
100b307f8:     	str	x8, [x25]
100b307fc:     	b.eq	0x100b30858 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x6c0>
100b30800:     	ldr	x8, [x22]
100b30804:     	subs	x8, x8, #0x1
100b30808:     	str	x8, [x22]
100b3080c:     	b.eq	0x100b30878 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x6e0>
100b30810:     	ldr	x8, [x21]
100b30814:     	subs	x8, x8, #0x1
100b30818:     	str	x8, [x21]
100b3081c:     	b.eq	0x100b30898 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x700>
100b30820:     	ldr	x8, [x20]
100b30824:     	subs	x8, x8, #0x1
100b30828:     	str	x8, [x20]
100b3082c:     	b.ne	0x100b30b6c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x9d4>
100b30830:     	b	0x100b308b8 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x720>
100b30834:     	ldr	x8, [x23, #0x8]
100b30838:     	ldr	x8, [x8, #0x30]
100b3083c:     	mov	x0, x23
100b30840:     	blr	x8
100b30844:     	str	xzr, [x23, #0x88]
100b30848:     	ldr	x8, [x25]
100b3084c:     	subs	x8, x8, #0x1
100b30850:     	str	x8, [x25]
100b30854:     	b.ne	0x100b30800 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x668>
100b30858:     	ldr	x8, [x25, #0x8]
100b3085c:     	ldr	x8, [x8, #0x30]
100b30860:     	mov	x0, x25
100b30864:     	blr	x8
100b30868:     	ldr	x8, [x22]
100b3086c:     	subs	x8, x8, #0x1
100b30870:     	str	x8, [x22]
100b30874:     	b.ne	0x100b30810 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x678>
100b30878:     	ldr	x8, [x22, #0x8]
100b3087c:     	ldr	x8, [x8, #0x30]
100b30880:     	mov	x0, x22
100b30884:     	blr	x8
100b30888:     	ldr	x8, [x21]
100b3088c:     	subs	x8, x8, #0x1
100b30890:     	str	x8, [x21]
100b30894:     	b.ne	0x100b30820 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x688>
100b30898:     	ldr	x8, [x21, #0x8]
100b3089c:     	ldr	x8, [x8, #0x30]
100b308a0:     	mov	x0, x21
100b308a4:     	blr	x8
100b308a8:     	ldr	x8, [x20]
100b308ac:     	subs	x8, x8, #0x1
100b308b0:     	str	x8, [x20]
100b308b4:     	b.ne	0x100b30b6c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x9d4>
100b308b8:     	ldr	x8, [x20, #0x8]
100b308bc:     	ldr	x8, [x8, #0x30]
100b308c0:     	mov	x0, x20
100b308c4:     	blr	x8
100b308c8:     	b	0x100b30b6c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x9d4>
100b308cc:     	cbz	x0, 0x100b30790 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x5f8>
100b308d0:     	ldr	q0, [x23, #0x60]
100b308d4:     	str	q0, [sp, #0x30]
100b308d8:     	ldr	x26, [x23, #0x70]
100b308dc:     	stp	xzr, xzr, [x23, #0x68]
100b308e0:     	str	xzr, [x23, #0x60]
100b308e4:     	mov	w1, #0x37               ; =55
100b308e8:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b308ec:     	ldr	x25, [x25, #0x388]
100b308f0:     	cbnz	x26, 0x100b306c0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x528>
100b308f4:     	b	0x100b30938 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x7a0>
100b308f8:     	ldr	q0, [x23, #0x60]
100b308fc:     	str	q0, [sp, #0x30]
100b30900:     	ldr	x26, [x23, #0x70]
100b30904:     	stp	xzr, xzr, [x23, #0x68]
100b30908:     	str	xzr, [x23, #0x60]
100b3090c:     	ldr	x8, [x28]
100b30910:     	subs	x8, x8, #0x1
100b30914:     	str	x8, [x28]
100b30918:     	b.ne	0x100b3092c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x794>
100b3091c:     	ldr	x8, [x28, #0x8]
100b30920:     	ldr	x8, [x8, #0x30]
100b30924:     	mov	x0, x28
100b30928:     	blr	x8
100b3092c:     	mov	w1, #0x38               ; =56
100b30930:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b30934:     	cbnz	x26, 0x100b306c0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x528>
100b30938:     	mov	x0, x24
100b3093c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b30940:     	mov	x27, x0
100b30944:     	stp	x19, x25, [sp, #0x18]
100b30948:     	stp	x21, x20, [sp, #0x8]
100b3094c:     	str	x22, [sp]
100b30950:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100b30954:     	add	x1, x1, #0xbcc
100b30958:     	mov	x0, x24
100b3095c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100b30960:     	ldr	x0, [x28, #0xd58]
100b30964:     	cmp	x24, x0
100b30968:     	b.ne	0x100b3098c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x7f4>
100b3096c:     	ldr	x8, [x0]
100b30970:     	subs	x8, x8, #0x1
100b30974:     	str	x8, [x0]
100b30978:     	b.ne	0x100b30988 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x7f0>
100b3097c:     	ldr	x8, [x0, #0x8]
100b30980:     	ldr	x8, [x8, #0x30]
100b30984:     	blr	x8
100b30988:     	str	xzr, [x28, #0xd58]
100b3098c:     	ldr	x8, [x23, #0x38]
100b30990:     	ldr	x9, [x8, #0x8]
100b30994:     	ldp	x24, x9, [x9, #0x28]
100b30998:     	str	x9, [x8, #0x8]
100b3099c:     	mov	w8, #-0x1               ; =-1
100b309a0:     	str	w8, [x24, #0x40]
100b309a4:     	ldr	x0, [x24, #0x10]
100b309a8:     	cbz	x0, 0x100b309c0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x828>
100b309ac:     	str	xzr, [x24, #0x10]
100b309b0:     	ldr	x8, [x0]
100b309b4:     	subs	x8, x8, #0x1
100b309b8:     	str	x8, [x0]
100b309bc:     	b.eq	0x100b309dc <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x844>
100b309c0:     	ldr	x8, [x24]
100b309c4:     	subs	x8, x8, #0x1
100b309c8:     	str	x8, [x24]
100b309cc:     	b.eq	0x100b309f8 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x860>
100b309d0:     	str	xzr, [x24, #0x88]
100b309d4:     	cbnz	x25, 0x100b30a10 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x878>
100b309d8:     	b	0x100b30a20 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x888>
100b309dc:     	ldr	x8, [x0, #0x8]
100b309e0:     	ldr	x8, [x8, #0x30]
100b309e4:     	blr	x8
100b309e8:     	ldr	x8, [x24]
100b309ec:     	subs	x8, x8, #0x1
100b309f0:     	str	x8, [x24]
100b309f4:     	b.ne	0x100b309d0 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x838>
100b309f8:     	ldr	x8, [x24, #0x8]
100b309fc:     	ldr	x8, [x8, #0x30]
100b30a00:     	mov	x0, x24
100b30a04:     	blr	x8
100b30a08:     	str	xzr, [x24, #0x88]
100b30a0c:     	cbz	x25, 0x100b30a20 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x888>
100b30a10:     	ldr	x8, [x25]
100b30a14:     	subs	x8, x8, #0x1
100b30a18:     	str	x8, [x25]
100b30a1c:     	b.eq	0x100b30a7c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x8e4>
100b30a20:     	ldr	x8, [x22]
100b30a24:     	subs	x8, x8, #0x1
100b30a28:     	str	x8, [x22]
100b30a2c:     	b.eq	0x100b30a9c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x904>
100b30a30:     	ldr	x8, [x21]
100b30a34:     	subs	x8, x8, #0x1
100b30a38:     	str	x8, [x21]
100b30a3c:     	b.eq	0x100b30abc <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x924>
100b30a40:     	ldr	x8, [x20]
100b30a44:     	subs	x8, x8, #0x1
100b30a48:     	str	x8, [x20]
100b30a4c:     	b.eq	0x100b30adc <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x944>
100b30a50:     	ldr	x8, [x19]
100b30a54:     	subs	x8, x8, #0x1
100b30a58:     	str	x8, [x19]
100b30a5c:     	b.eq	0x100b30afc <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x964>
100b30a60:     	ldp	x0, x20, [x23, #0x60]
100b30a64:     	ldr	x19, [x23, #0x70]
100b30a68:     	ldr	q0, [sp, #0x30]
100b30a6c:     	str	q0, [x23, #0x60]
100b30a70:     	str	x27, [x23, #0x70]
100b30a74:     	cbnz	x0, 0x100b30b24 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x98c>
100b30a78:     	b	0x100b30b40 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x9a8>
100b30a7c:     	ldr	x8, [x25, #0x8]
100b30a80:     	ldr	x8, [x8, #0x30]
100b30a84:     	mov	x0, x25
100b30a88:     	blr	x8
100b30a8c:     	ldr	x8, [x22]
100b30a90:     	subs	x8, x8, #0x1
100b30a94:     	str	x8, [x22]
100b30a98:     	b.ne	0x100b30a30 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x898>
100b30a9c:     	ldr	x8, [x22, #0x8]
100b30aa0:     	ldr	x8, [x8, #0x30]
100b30aa4:     	mov	x0, x22
100b30aa8:     	blr	x8
100b30aac:     	ldr	x8, [x21]
100b30ab0:     	subs	x8, x8, #0x1
100b30ab4:     	str	x8, [x21]
100b30ab8:     	b.ne	0x100b30a40 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x8a8>
100b30abc:     	ldr	x8, [x21, #0x8]
100b30ac0:     	ldr	x8, [x8, #0x30]
100b30ac4:     	mov	x0, x21
100b30ac8:     	blr	x8
100b30acc:     	ldr	x8, [x20]
100b30ad0:     	subs	x8, x8, #0x1
100b30ad4:     	str	x8, [x20]
100b30ad8:     	b.ne	0x100b30a50 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x8b8>
100b30adc:     	ldr	x8, [x20, #0x8]
100b30ae0:     	ldr	x8, [x8, #0x30]
100b30ae4:     	mov	x0, x20
100b30ae8:     	blr	x8
100b30aec:     	ldr	x8, [x19]
100b30af0:     	subs	x8, x8, #0x1
100b30af4:     	str	x8, [x19]
100b30af8:     	b.ne	0x100b30a60 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x8c8>
100b30afc:     	ldr	x8, [x19, #0x8]
100b30b00:     	ldr	x8, [x8, #0x30]
100b30b04:     	mov	x0, x19
100b30b08:     	blr	x8
100b30b0c:     	ldp	x0, x20, [x23, #0x60]
100b30b10:     	ldr	x19, [x23, #0x70]
100b30b14:     	ldr	q0, [sp, #0x30]
100b30b18:     	str	q0, [x23, #0x60]
100b30b1c:     	str	x27, [x23, #0x70]
100b30b20:     	cbz	x0, 0x100b30b40 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x9a8>
100b30b24:     	ldr	x8, [x0]
100b30b28:     	subs	x8, x8, #0x1
100b30b2c:     	str	x8, [x0]
100b30b30:     	b.ne	0x100b30b40 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x9a8>
100b30b34:     	ldr	x8, [x0, #0x8]
100b30b38:     	ldr	x8, [x8, #0x30]
100b30b3c:     	blr	x8
100b30b40:     	cbz	x20, 0x100b30b64 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x9cc>
100b30b44:     	ldr	x8, [x20]
100b30b48:     	subs	x8, x8, #0x1
100b30b4c:     	str	x8, [x20]
100b30b50:     	b.ne	0x100b30b64 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x9cc>
100b30b54:     	ldr	x8, [x20, #0x8]
100b30b58:     	ldr	x8, [x8, #0x30]
100b30b5c:     	mov	x0, x20
100b30b60:     	blr	x8
100b30b64:     	mov	x26, #0x0               ; =0
100b30b68:     	cbz	x19, 0x100b30b8c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x9f4>
100b30b6c:     	ldr	x8, [x19]
100b30b70:     	subs	x8, x8, #0x1
100b30b74:     	str	x8, [x19]
100b30b78:     	b.ne	0x100b30b8c <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x9f4>
100b30b7c:     	ldr	x8, [x19, #0x8]
100b30b80:     	ldr	x8, [x8, #0x30]
100b30b84:     	mov	x0, x19
100b30b88:     	blr	x8
100b30b8c:     	mov	x0, x26
100b30b90:     	ldp	x29, x30, [sp, #0x90]
100b30b94:     	ldp	x20, x19, [sp, #0x80]
100b30b98:     	ldp	x22, x21, [sp, #0x70]
100b30b9c:     	ldp	x24, x23, [sp, #0x60]
100b30ba0:     	ldp	x26, x25, [sp, #0x50]
100b30ba4:     	ldp	x28, x27, [sp, #0x40]
100b30ba8:     	add	sp, sp, #0xa0
100b30bac:     	ret
100b30bb0:     	ldr	x8, [x28, #0x8]
100b30bb4:     	ldr	x8, [x8, #0x30]
100b30bb8:     	str	w0, [sp, #0x30]
100b30bbc:     	mov	x0, x28
100b30bc0:     	blr	x8
100b30bc4:     	ldr	w0, [sp, #0x30]
100b30bc8:     	ldr	x8, [x27]
100b30bcc:     	subs	x8, x8, #0x1
100b30bd0:     	str	x8, [x27]
100b30bd4:     	b.ne	0x100b30648 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x4b0>
100b30bd8:     	ldr	x8, [x27, #0x8]
100b30bdc:     	ldr	x8, [x8, #0x30]
100b30be0:     	mov	x28, x0
100b30be4:     	mov	x0, x27
100b30be8:     	blr	x8
100b30bec:     	mov	x0, x28
100b30bf0:     	cmn	w0, #0x1
100b30bf4:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b30bf8:     	b.ne	0x100b30654 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x4bc>
100b30bfc:     	ldr	q0, [x23, #0x60]
100b30c00:     	str	q0, [sp, #0x30]
100b30c04:     	ldr	x26, [x23, #0x70]
100b30c08:     	str	xzr, [x23, #0x70]
100b30c0c:     	mov	w1, #0x38               ; =56
100b30c10:     	b	0x100b303f8 <_impl_backend$services$dreamina_route_service$$$function__6__parse_query_flag+0x260>

0000000100b30f74 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag>:
100b30f74:     	sub	sp, sp, #0x70
100b30f78:     	stp	x26, x25, [sp, #0x20]
100b30f7c:     	stp	x24, x23, [sp, #0x30]
100b30f80:     	stp	x22, x21, [sp, #0x40]
100b30f84:     	stp	x20, x19, [sp, #0x50]
100b30f88:     	stp	x29, x30, [sp, #0x60]
100b30f8c:     	add	x29, sp, #0x60
100b30f90:     	mov	x21, x0
100b30f94:     	ldp	x20, x19, [x2]
100b30f98:     	adrp	x26, 0x102613000 <_mod_consts+0x22d0>
100b30f9c:     	ldr	x22, [x26, #0xd60]
100b30fa0:     	cbz	x22, 0x100b30fe0 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x6c>
100b30fa4:     	ldr	x8, [x22]
100b30fa8:     	cmp	x8, #0x2
100b30fac:     	b.lt	0x100b30fbc <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x48>
100b30fb0:     	sub	x8, x8, #0x1
100b30fb4:     	str	x8, [x22]
100b30fb8:     	b	0x100b30fe0 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x6c>
100b30fbc:     	ldr	x9, [x22, #0x10]
100b30fc0:     	cbz	x9, 0x100b31008 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x94>
100b30fc4:     	subs	x8, x8, #0x1
100b30fc8:     	str	x8, [x22]
100b30fcc:     	b.ne	0x100b30fe0 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x6c>
100b30fd0:     	ldr	x8, [x22, #0x8]
100b30fd4:     	ldr	x8, [x8, #0x30]
100b30fd8:     	mov	x0, x22
100b30fdc:     	blr	x8
100b30fe0:     	adrp	x23, 0x102613000 <_mod_consts+0x22d0>
100b30fe4:     	add	x23, x23, #0xcf0
100b30fe8:     	ldr	x1, [x23]
100b30fec:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100b30ff0:     	ldr	x2, [x8, #0xc40]
100b30ff4:     	mov	x0, x21
100b30ff8:     	mov	w3, #0x10               ; =16
100b30ffc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100b31000:     	mov	x22, x0
100b31004:     	str	x0, [x23, #0x70]
100b31008:     	ldr	x9, [x21, #0x38]
100b3100c:     	add	x10, x22, #0x58
100b31010:     	ldr	x8, [x9, #0x8]
100b31014:     	str	x8, [x22, #0x88]
100b31018:     	str	x10, [x9, #0x8]
100b3101c:     	cbz	x8, 0x100b31068 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0xf4>
100b31020:     	ldrb	w9, [x8, #0x45]
100b31024:     	cmp	w9, #0x1
100b31028:     	b.eq	0x100b31048 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0xd4>
100b3102c:     	ldr	x9, [x8, #0x38]
100b31030:     	ldr	x10, [x8, #0x20]
100b31034:     	ldrsw	x11, [x10, #0xa8]
100b31038:     	add	x10, x10, x11, lsl #1
100b3103c:     	add	x10, x10, #0xb8
100b31040:     	cmp	x9, x10
100b31044:     	b.lo	0x100b31068 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0xf4>
100b31048:     	ldr	x9, [x22, #0x80]
100b3104c:     	cbz	x9, 0x100b31068 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0xf4>
100b31050:     	ldr	x8, [x8, #0x28]
100b31054:     	str	x8, [x9, #0x10]
100b31058:     	cbz	x8, 0x100b31068 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0xf4>
100b3105c:     	ldr	x9, [x8]
100b31060:     	add	x9, x9, #0x1
100b31064:     	str	x9, [x8]
100b31068:     	str	wzr, [x22, #0x40]
100b3106c:     	ldr	x8, [x22]
100b31070:     	add	x8, x8, #0x1
100b31074:     	str	x8, [x22]
100b31078:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3107c:     	ldr	x1, [x1, #0x2c0]
100b31080:     	mov	x0, x19
100b31084:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100b31088:     	cbz	w0, 0x100b310ac <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x138>
100b3108c:     	cmn	w0, #0x1
100b31090:     	b.ne	0x100b31108 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x194>
100b31094:     	ldr	q0, [x21, #0x60]
100b31098:     	str	q0, [sp, #0x10]
100b3109c:     	ldr	x23, [x21, #0x70]
100b310a0:     	str	xzr, [x21, #0x70]
100b310a4:     	mov	w1, #0x3c               ; =60
100b310a8:     	b	0x100b31414 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x4a0>
100b310ac:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b310b0:     	ldr	x23, [x23, #0x3a0]
100b310b4:     	cmp	x19, x23
100b310b8:     	b.eq	0x100b312a4 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x330>
100b310bc:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b310c0:     	ldr	x23, [x23, #0x380]
100b310c4:     	cmp	x19, x23
100b310c8:     	b.eq	0x100b312a4 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x330>
100b310cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b310d0:     	ldr	x8, [x8, #0x388]
100b310d4:     	cmp	x19, x8
100b310d8:     	b.eq	0x100b312a4 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x330>
100b310dc:     	ldr	x8, [x19, #0x8]
100b310e0:     	ldr	x9, [x8, #0x60]
100b310e4:     	cbz	x9, 0x100b3119c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x228>
100b310e8:     	ldr	x9, [x9, #0x48]
100b310ec:     	cbz	x9, 0x100b3119c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x228>
100b310f0:     	mov	x0, x19
100b310f4:     	blr	x9
100b310f8:     	sxtw	x0, w0
100b310fc:     	cmp	x0, #0x0
100b31100:     	b.gt	0x100b3129c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x328>
100b31104:     	b	0x100b31370 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x3fc>
100b31108:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3110c:     	ldr	x2, [x8, #0xdc8]
100b31110:     	mov	x0, x21
100b31114:     	mov	x1, x19
100b31118:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3111c:     	cbz	x0, 0x100b31400 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x48c>
100b31120:     	mov	x24, x0
100b31124:     	mov	w8, #0x3d               ; =61
100b31128:     	str	w8, [x22, #0x28]
100b3112c:     	mov	x0, x21
100b31130:     	mov	x1, x24
100b31134:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100b31138:     	mov	x23, x0
100b3113c:     	ldr	x8, [x24]
100b31140:     	subs	x8, x8, #0x1
100b31144:     	str	x8, [x24]
100b31148:     	b.eq	0x100b31154 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x1e0>
100b3114c:     	cbnz	x23, 0x100b31168 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x1f4>
100b31150:     	b	0x100b31400 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x48c>
100b31154:     	ldr	x8, [x24, #0x8]
100b31158:     	ldr	x8, [x8, #0x30]
100b3115c:     	mov	x0, x24
100b31160:     	blr	x8
100b31164:     	cbz	x23, 0x100b31400 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x48c>
100b31168:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b3116c:     	add	x8, x8, #0xf78
100b31170:     	ldr	x2, [x8, #0x1b8]
100b31174:     	mov	x0, x21
100b31178:     	mov	x1, x23
100b3117c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b31180:     	mov	x25, x0
100b31184:     	ldr	x8, [x23]
100b31188:     	subs	x8, x8, #0x1
100b3118c:     	str	x8, [x23]
100b31190:     	b.eq	0x100b311c0 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x24c>
100b31194:     	cbnz	x25, 0x100b311d4 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x260>
100b31198:     	b	0x100b31400 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x48c>
100b3119c:     	ldr	x9, [x8, #0x70]
100b311a0:     	cbz	x9, 0x100b3127c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x308>
100b311a4:     	ldr	x9, [x9]
100b311a8:     	cbz	x9, 0x100b3127c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x308>
100b311ac:     	mov	x0, x19
100b311b0:     	blr	x9
100b311b4:     	cmp	x0, #0x0
100b311b8:     	b.gt	0x100b3129c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x328>
100b311bc:     	b	0x100b31370 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x3fc>
100b311c0:     	ldr	x8, [x23, #0x8]
100b311c4:     	ldr	x8, [x8, #0x30]
100b311c8:     	mov	x0, x23
100b311cc:     	blr	x8
100b311d0:     	cbz	x25, 0x100b31400 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x48c>
100b311d4:     	mov	w8, #0x3d               ; =61
100b311d8:     	str	w8, [x22, #0x28]
100b311dc:     	mov	x0, x21
100b311e0:     	mov	x1, x25
100b311e4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100b311e8:     	mov	x24, x0
100b311ec:     	ldr	x8, [x25]
100b311f0:     	subs	x8, x8, #0x1
100b311f4:     	str	x8, [x25]
100b311f8:     	b.ne	0x100b3120c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x298>
100b311fc:     	ldr	x8, [x25, #0x8]
100b31200:     	ldr	x8, [x8, #0x30]
100b31204:     	mov	x0, x25
100b31208:     	blr	x8
100b3120c:     	cbz	x24, 0x100b31400 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x48c>
100b31210:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b31214:     	ldr	x2, [x8, #0xe70]
100b31218:     	mov	x0, x21
100b3121c:     	mov	x1, x20
100b31220:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b31224:     	cbz	x0, 0x100b3138c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x418>
100b31228:     	mov	x23, x0
100b3122c:     	mov	x1, x24
100b31230:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100b31234:     	mov	x25, x0
100b31238:     	ldr	x8, [x24]
100b3123c:     	subs	x8, x8, #0x1
100b31240:     	str	x8, [x24]
100b31244:     	b.eq	0x100b313c8 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x454>
100b31248:     	ldr	x8, [x23]
100b3124c:     	subs	x8, x8, #0x1
100b31250:     	str	x8, [x23]
100b31254:     	b.eq	0x100b313e8 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x474>
100b31258:     	cmn	w25, #0x1
100b3125c:     	b.eq	0x100b31400 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x48c>
100b31260:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b31264:     	ldr	x8, [x8, #0x380]
100b31268:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3126c:     	ldr	x9, [x9, #0x3a0]
100b31270:     	cmp	w25, #0x1
100b31274:     	csel	x23, x9, x8, eq
100b31278:     	b	0x100b312a4 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x330>
100b3127c:     	ldr	x8, [x8, #0x68]
100b31280:     	cbz	x8, 0x100b3129c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x328>
100b31284:     	ldr	x8, [x8]
100b31288:     	cbz	x8, 0x100b3129c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x328>
100b3128c:     	mov	x0, x19
100b31290:     	blr	x8
100b31294:     	cmp	x0, #0x0
100b31298:     	b.le	0x100b31370 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x3fc>
100b3129c:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b312a0:     	ldr	x23, [x23, #0x3a0]
100b312a4:     	ldr	x8, [x23]
100b312a8:     	add	x8, x8, #0x1
100b312ac:     	str	x8, [x23]
100b312b0:     	ldr	x8, [x21, #0x38]
100b312b4:     	ldr	x9, [x8, #0x8]
100b312b8:     	ldp	x21, x9, [x9, #0x28]
100b312bc:     	str	x9, [x8, #0x8]
100b312c0:     	mov	w8, #-0x1               ; =-1
100b312c4:     	str	w8, [x21, #0x40]
100b312c8:     	ldr	x0, [x21, #0x10]
100b312cc:     	cbz	x0, 0x100b312e4 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x370>
100b312d0:     	str	xzr, [x21, #0x10]
100b312d4:     	ldr	x8, [x0]
100b312d8:     	subs	x8, x8, #0x1
100b312dc:     	str	x8, [x0]
100b312e0:     	b.eq	0x100b3130c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x398>
100b312e4:     	ldr	x8, [x21]
100b312e8:     	subs	x8, x8, #0x1
100b312ec:     	str	x8, [x21]
100b312f0:     	b.eq	0x100b31328 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x3b4>
100b312f4:     	str	xzr, [x21, #0x88]
100b312f8:     	ldr	x8, [x20]
100b312fc:     	subs	x8, x8, #0x1
100b31300:     	str	x8, [x20]
100b31304:     	b.ne	0x100b315fc <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x688>
100b31308:     	b	0x100b3134c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x3d8>
100b3130c:     	ldr	x8, [x0, #0x8]
100b31310:     	ldr	x8, [x8, #0x30]
100b31314:     	blr	x8
100b31318:     	ldr	x8, [x21]
100b3131c:     	subs	x8, x8, #0x1
100b31320:     	str	x8, [x21]
100b31324:     	b.ne	0x100b312f4 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x380>
100b31328:     	ldr	x8, [x21, #0x8]
100b3132c:     	ldr	x8, [x8, #0x30]
100b31330:     	mov	x0, x21
100b31334:     	blr	x8
100b31338:     	str	xzr, [x21, #0x88]
100b3133c:     	ldr	x8, [x20]
100b31340:     	subs	x8, x8, #0x1
100b31344:     	str	x8, [x20]
100b31348:     	b.ne	0x100b315fc <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x688>
100b3134c:     	ldr	x8, [x20, #0x8]
100b31350:     	ldr	x8, [x8, #0x30]
100b31354:     	mov	x0, x20
100b31358:     	blr	x8
100b3135c:     	ldr	x8, [x19]
100b31360:     	subs	x8, x8, #0x1
100b31364:     	str	x8, [x19]
100b31368:     	b.ne	0x100b3161c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x6a8>
100b3136c:     	b	0x100b3160c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x698>
100b31370:     	cbz	x0, 0x100b312a4 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x330>
100b31374:     	ldr	q0, [x21, #0x60]
100b31378:     	str	q0, [sp, #0x10]
100b3137c:     	ldr	x23, [x21, #0x70]
100b31380:     	str	xzr, [x21, #0x70]
100b31384:     	mov	w1, #0x3e               ; =62
100b31388:     	b	0x100b31414 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x4a0>
100b3138c:     	ldr	q0, [x21, #0x60]
100b31390:     	str	q0, [sp, #0x10]
100b31394:     	ldr	x23, [x21, #0x70]
100b31398:     	stp	xzr, xzr, [x21, #0x68]
100b3139c:     	str	xzr, [x21, #0x60]
100b313a0:     	ldr	x8, [x24]
100b313a4:     	subs	x8, x8, #0x1
100b313a8:     	str	x8, [x24]
100b313ac:     	b.ne	0x100b313c0 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x44c>
100b313b0:     	ldr	x8, [x24, #0x8]
100b313b4:     	ldr	x8, [x8, #0x30]
100b313b8:     	mov	x0, x24
100b313bc:     	blr	x8
100b313c0:     	mov	w1, #0x3d               ; =61
100b313c4:     	b	0x100b31418 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x4a4>
100b313c8:     	ldr	x8, [x24, #0x8]
100b313cc:     	ldr	x8, [x8, #0x30]
100b313d0:     	mov	x0, x24
100b313d4:     	blr	x8
100b313d8:     	ldr	x8, [x23]
100b313dc:     	subs	x8, x8, #0x1
100b313e0:     	str	x8, [x23]
100b313e4:     	b.ne	0x100b31258 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x2e4>
100b313e8:     	ldr	x8, [x23, #0x8]
100b313ec:     	ldr	x8, [x8, #0x30]
100b313f0:     	mov	x0, x23
100b313f4:     	blr	x8
100b313f8:     	cmn	w25, #0x1
100b313fc:     	b.ne	0x100b31260 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x2ec>
100b31400:     	ldr	q0, [x21, #0x60]
100b31404:     	str	q0, [sp, #0x10]
100b31408:     	ldr	x23, [x21, #0x70]
100b3140c:     	str	xzr, [x21, #0x70]
100b31410:     	mov	w1, #0x3d               ; =61
100b31414:     	stp	xzr, xzr, [x21, #0x60]
100b31418:     	cbz	x23, 0x100b31454 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x4e0>
100b3141c:     	ldr	x8, [x23, #0x18]
100b31420:     	cmp	x8, x22
100b31424:     	b.eq	0x100b31464 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x4f0>
100b31428:     	mov	x0, x22
100b3142c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b31430:     	mov	x24, x0
100b31434:     	str	x23, [x0, #0x10]
100b31438:     	ldr	x8, [x23]
100b3143c:     	cbnz	x8, 0x100b31468 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x4f4>
100b31440:     	ldr	x8, [x23, #0x8]
100b31444:     	ldr	x8, [x8, #0x30]
100b31448:     	mov	x0, x23
100b3144c:     	blr	x8
100b31450:     	b	0x100b31468 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x4f4>
100b31454:     	mov	x0, x22
100b31458:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b3145c:     	mov	x24, x0
100b31460:     	b	0x100b31468 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x4f4>
100b31464:     	mov	x24, x23
100b31468:     	stp	x20, x19, [sp]
100b3146c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100b31470:     	add	x1, x1, #0x9e6
100b31474:     	mov	x0, x22
100b31478:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100b3147c:     	ldr	x0, [x26, #0xd60]
100b31480:     	cmp	x22, x0
100b31484:     	b.ne	0x100b314a8 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x534>
100b31488:     	ldr	x8, [x0]
100b3148c:     	subs	x8, x8, #0x1
100b31490:     	str	x8, [x0]
100b31494:     	b.ne	0x100b314a4 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x530>
100b31498:     	ldr	x8, [x0, #0x8]
100b3149c:     	ldr	x8, [x8, #0x30]
100b314a0:     	blr	x8
100b314a4:     	str	xzr, [x26, #0xd60]
100b314a8:     	ldr	x8, [x21, #0x38]
100b314ac:     	ldr	x9, [x8, #0x8]
100b314b0:     	ldp	x22, x9, [x9, #0x28]
100b314b4:     	str	x9, [x8, #0x8]
100b314b8:     	mov	w8, #-0x1               ; =-1
100b314bc:     	str	w8, [x22, #0x40]
100b314c0:     	ldr	x0, [x22, #0x10]
100b314c4:     	cbz	x0, 0x100b314dc <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x568>
100b314c8:     	str	xzr, [x22, #0x10]
100b314cc:     	ldr	x8, [x0]
100b314d0:     	subs	x8, x8, #0x1
100b314d4:     	str	x8, [x0]
100b314d8:     	b.eq	0x100b3152c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x5b8>
100b314dc:     	ldr	x8, [x22]
100b314e0:     	subs	x8, x8, #0x1
100b314e4:     	str	x8, [x22]
100b314e8:     	b.eq	0x100b31548 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x5d4>
100b314ec:     	str	xzr, [x22, #0x88]
100b314f0:     	ldr	x8, [x20]
100b314f4:     	subs	x8, x8, #0x1
100b314f8:     	str	x8, [x20]
100b314fc:     	b.eq	0x100b3156c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x5f8>
100b31500:     	ldr	x8, [x19]
100b31504:     	subs	x8, x8, #0x1
100b31508:     	str	x8, [x19]
100b3150c:     	b.eq	0x100b3158c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x618>
100b31510:     	ldp	x0, x20, [x21, #0x60]
100b31514:     	ldr	x19, [x21, #0x70]
100b31518:     	ldr	q0, [sp, #0x10]
100b3151c:     	str	q0, [x21, #0x60]
100b31520:     	str	x24, [x21, #0x70]
100b31524:     	cbnz	x0, 0x100b315b4 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x640>
100b31528:     	b	0x100b315d0 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x65c>
100b3152c:     	ldr	x8, [x0, #0x8]
100b31530:     	ldr	x8, [x8, #0x30]
100b31534:     	blr	x8
100b31538:     	ldr	x8, [x22]
100b3153c:     	subs	x8, x8, #0x1
100b31540:     	str	x8, [x22]
100b31544:     	b.ne	0x100b314ec <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x578>
100b31548:     	ldr	x8, [x22, #0x8]
100b3154c:     	ldr	x8, [x8, #0x30]
100b31550:     	mov	x0, x22
100b31554:     	blr	x8
100b31558:     	str	xzr, [x22, #0x88]
100b3155c:     	ldr	x8, [x20]
100b31560:     	subs	x8, x8, #0x1
100b31564:     	str	x8, [x20]
100b31568:     	b.ne	0x100b31500 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x58c>
100b3156c:     	ldr	x8, [x20, #0x8]
100b31570:     	ldr	x8, [x8, #0x30]
100b31574:     	mov	x0, x20
100b31578:     	blr	x8
100b3157c:     	ldr	x8, [x19]
100b31580:     	subs	x8, x8, #0x1
100b31584:     	str	x8, [x19]
100b31588:     	b.ne	0x100b31510 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x59c>
100b3158c:     	ldr	x8, [x19, #0x8]
100b31590:     	ldr	x8, [x8, #0x30]
100b31594:     	mov	x0, x19
100b31598:     	blr	x8
100b3159c:     	ldp	x0, x20, [x21, #0x60]
100b315a0:     	ldr	x19, [x21, #0x70]
100b315a4:     	ldr	q0, [sp, #0x10]
100b315a8:     	str	q0, [x21, #0x60]
100b315ac:     	str	x24, [x21, #0x70]
100b315b0:     	cbz	x0, 0x100b315d0 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x65c>
100b315b4:     	ldr	x8, [x0]
100b315b8:     	subs	x8, x8, #0x1
100b315bc:     	str	x8, [x0]
100b315c0:     	b.ne	0x100b315d0 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x65c>
100b315c4:     	ldr	x8, [x0, #0x8]
100b315c8:     	ldr	x8, [x8, #0x30]
100b315cc:     	blr	x8
100b315d0:     	cbz	x20, 0x100b315f4 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x680>
100b315d4:     	ldr	x8, [x20]
100b315d8:     	subs	x8, x8, #0x1
100b315dc:     	str	x8, [x20]
100b315e0:     	b.ne	0x100b315f4 <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x680>
100b315e4:     	ldr	x8, [x20, #0x8]
100b315e8:     	ldr	x8, [x8, #0x30]
100b315ec:     	mov	x0, x20
100b315f0:     	blr	x8
100b315f4:     	mov	x23, #0x0               ; =0
100b315f8:     	cbz	x19, 0x100b3161c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x6a8>
100b315fc:     	ldr	x8, [x19]
100b31600:     	subs	x8, x8, #0x1
100b31604:     	str	x8, [x19]
100b31608:     	b.ne	0x100b3161c <_impl_backend$services$dreamina_route_service$$$function__7__parse_payload_flag+0x6a8>
100b3160c:     	ldr	x8, [x19, #0x8]
100b31610:     	ldr	x8, [x8, #0x30]
100b31614:     	mov	x0, x19
100b31618:     	blr	x8
100b3161c:     	mov	x0, x23
100b31620:     	ldp	x29, x30, [sp, #0x60]
100b31624:     	ldp	x20, x19, [sp, #0x50]
100b31628:     	ldp	x22, x21, [sp, #0x40]
100b3162c:     	ldp	x24, x23, [sp, #0x30]
100b31630:     	ldp	x26, x25, [sp, #0x20]
100b31634:     	add	sp, sp, #0x70
100b31638:     	ret

0000000100b3163c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object>:
100b3163c:     	sub	sp, sp, #0xe0
100b31640:     	stp	x26, x25, [sp, #0x90]
100b31644:     	stp	x24, x23, [sp, #0xa0]
100b31648:     	stp	x22, x21, [sp, #0xb0]
100b3164c:     	stp	x20, x19, [sp, #0xc0]
100b31650:     	stp	x29, x30, [sp, #0xd0]
100b31654:     	add	x29, sp, #0xd0
100b31658:     	mov	x20, x0
100b3165c:     	ldr	x19, [x2]
100b31660:     	stp	xzr, xzr, [x29, #-0x60]
100b31664:     	stur	xzr, [x29, #-0x50]
100b31668:     	adrp	x24, 0x102613000 <_mod_consts+0x22d0>
100b3166c:     	ldr	x21, [x24, #0xd68]
100b31670:     	cbz	x21, 0x100b316b0 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x74>
100b31674:     	ldr	x8, [x21]
100b31678:     	cmp	x8, #0x2
100b3167c:     	b.lt	0x100b3168c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x50>
100b31680:     	sub	x8, x8, #0x1
100b31684:     	str	x8, [x21]
100b31688:     	b	0x100b316b0 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x74>
100b3168c:     	ldr	x9, [x21, #0x10]
100b31690:     	cbz	x9, 0x100b316d8 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x9c>
100b31694:     	subs	x8, x8, #0x1
100b31698:     	str	x8, [x21]
100b3169c:     	b.ne	0x100b316b0 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x74>
100b316a0:     	ldr	x8, [x21, #0x8]
100b316a4:     	ldr	x8, [x8, #0x30]
100b316a8:     	mov	x0, x21
100b316ac:     	blr	x8
100b316b0:     	adrp	x22, 0x102613000 <_mod_consts+0x22d0>
100b316b4:     	add	x22, x22, #0xce8
100b316b8:     	ldr	x1, [x22]
100b316bc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100b316c0:     	ldr	x2, [x8, #0xc40]
100b316c4:     	mov	x0, x20
100b316c8:     	mov	w3, #0x10               ; =16
100b316cc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100b316d0:     	mov	x21, x0
100b316d4:     	str	x0, [x22, #0x80]
100b316d8:     	ldr	x9, [x20, #0x38]
100b316dc:     	add	x10, x21, #0x58
100b316e0:     	ldr	x8, [x9, #0x8]
100b316e4:     	str	x8, [x21, #0x88]
100b316e8:     	str	x10, [x9, #0x8]
100b316ec:     	cbz	x8, 0x100b31738 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0xfc>
100b316f0:     	ldrb	w9, [x8, #0x45]
100b316f4:     	cmp	w9, #0x1
100b316f8:     	b.eq	0x100b31718 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0xdc>
100b316fc:     	ldr	x9, [x8, #0x38]
100b31700:     	ldr	x10, [x8, #0x20]
100b31704:     	ldrsw	x11, [x10, #0xa8]
100b31708:     	add	x10, x10, x11, lsl #1
100b3170c:     	add	x10, x10, #0xb8
100b31710:     	cmp	x9, x10
100b31714:     	b.lo	0x100b31738 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0xfc>
100b31718:     	ldr	x9, [x21, #0x80]
100b3171c:     	cbz	x9, 0x100b31738 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0xfc>
100b31720:     	ldr	x8, [x8, #0x28]
100b31724:     	str	x8, [x9, #0x10]
100b31728:     	cbz	x8, 0x100b31738 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0xfc>
100b3172c:     	ldr	x9, [x8]
100b31730:     	add	x9, x9, #0x1
100b31734:     	str	x9, [x8]
100b31738:     	str	wzr, [x21, #0x40]
100b3173c:     	ldr	x8, [x21]
100b31740:     	add	x8, x8, #0x1
100b31744:     	str	x8, [x21]
100b31748:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3174c:     	ldr	x8, [x8, #0x3a0]
100b31750:     	cmp	x19, x8
100b31754:     	b.eq	0x100b317e8 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x1ac>
100b31758:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3175c:     	ldr	x8, [x8, #0x380]
100b31760:     	cmp	x19, x8
100b31764:     	b.eq	0x100b31c54 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x618>
100b31768:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3176c:     	ldr	x8, [x8, #0x388]
100b31770:     	cmp	x19, x8
100b31774:     	b.eq	0x100b31c54 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x618>
100b31778:     	ldr	x8, [x19, #0x8]
100b3177c:     	ldr	x9, [x8, #0x60]
100b31780:     	cbz	x9, 0x100b317a4 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x168>
100b31784:     	ldr	x9, [x9, #0x48]
100b31788:     	cbz	x9, 0x100b317a4 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x168>
100b3178c:     	mov	x0, x19
100b31790:     	blr	x9
100b31794:     	sxtw	x0, w0
100b31798:     	cmp	x0, #0x0
100b3179c:     	b.gt	0x100b317e8 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x1ac>
100b317a0:     	b	0x100b31908 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x2cc>
100b317a4:     	ldr	x9, [x8, #0x70]
100b317a8:     	cbz	x9, 0x100b317c8 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x18c>
100b317ac:     	ldr	x9, [x9]
100b317b0:     	cbz	x9, 0x100b317c8 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x18c>
100b317b4:     	mov	x0, x19
100b317b8:     	blr	x9
100b317bc:     	cmp	x0, #0x0
100b317c0:     	b.gt	0x100b317e8 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x1ac>
100b317c4:     	b	0x100b31908 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x2cc>
100b317c8:     	ldr	x8, [x8, #0x68]
100b317cc:     	cbz	x8, 0x100b317e8 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x1ac>
100b317d0:     	ldr	x8, [x8]
100b317d4:     	cbz	x8, 0x100b317e8 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x1ac>
100b317d8:     	mov	x0, x19
100b317dc:     	blr	x8
100b317e0:     	cmp	x0, #0x0
100b317e4:     	b.le	0x100b31908 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x2cc>
100b317e8:     	bl	0x100b31fc0 <_module_var_accessor_backend$services$dreamina_route_service$json>
100b317ec:     	cbz	x0, 0x100b31f14 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x8d8>
100b317f0:     	mov	x1, x0
100b317f4:     	mov	w8, #0x43               ; =67
100b317f8:     	str	w8, [x21, #0x28]
100b317fc:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b31800:     	ldr	x2, [x8, #0xe80]
100b31804:     	mov	x0, x20
100b31808:     	mov	x3, x19
100b3180c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100b31810:     	mov	x22, x0
100b31814:     	cbz	x0, 0x100b3190c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x2d0>
100b31818:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3181c:     	ldr	x1, [x1, #0x98]
100b31820:     	mov	x0, x22
100b31824:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100b31828:     	cbz	w0, 0x100b31c70 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x634>
100b3182c:     	cmn	w0, #0x1
100b31830:     	b.ne	0x100b3186c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x230>
100b31834:     	ldr	q0, [x20, #0x60]
100b31838:     	stur	q0, [x29, #-0x60]
100b3183c:     	ldr	x8, [x20, #0x70]
100b31840:     	stur	x8, [x29, #-0x50]
100b31844:     	stp	xzr, xzr, [x20, #0x68]
100b31848:     	str	xzr, [x20, #0x60]
100b3184c:     	mov	w1, #0x46               ; =70
100b31850:     	mov	x23, x8
100b31854:     	cbnz	x8, 0x100b31a90 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x454>
100b31858:     	mov	x0, x21
100b3185c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b31860:     	ldur	x8, [x29, #-0x50]
100b31864:     	cbnz	x8, 0x100b31abc <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x480>
100b31868:     	b	0x100b31ae4 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x4a8>
100b3186c:     	ldr	x8, [x20, #0x38]
100b31870:     	ldr	x9, [x8, #0x8]
100b31874:     	ldp	x21, x9, [x9, #0x28]
100b31878:     	str	x9, [x8, #0x8]
100b3187c:     	mov	w8, #-0x1               ; =-1
100b31880:     	str	w8, [x21, #0x40]
100b31884:     	ldr	x0, [x21, #0x10]
100b31888:     	cbz	x0, 0x100b318ac <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x270>
100b3188c:     	str	xzr, [x21, #0x10]
100b31890:     	ldr	x8, [x0]
100b31894:     	subs	x8, x8, #0x1
100b31898:     	str	x8, [x0]
100b3189c:     	b.ne	0x100b318ac <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x270>
100b318a0:     	ldr	x8, [x0, #0x8]
100b318a4:     	ldr	x8, [x8, #0x30]
100b318a8:     	blr	x8
100b318ac:     	ldr	x8, [x21]
100b318b0:     	subs	x8, x8, #0x1
100b318b4:     	str	x8, [x21]
100b318b8:     	b.ne	0x100b318cc <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x290>
100b318bc:     	ldr	x8, [x21, #0x8]
100b318c0:     	ldr	x8, [x8, #0x30]
100b318c4:     	mov	x0, x21
100b318c8:     	blr	x8
100b318cc:     	str	xzr, [x21, #0x88]
100b318d0:     	mov	x0, x20
100b318d4:     	mov	w1, #0x2                ; =2
100b318d8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100b318dc:     	mov	x23, x0
100b318e0:     	ldr	x8, [x22]
100b318e4:     	add	x8, x8, #0x1
100b318e8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b318ec:     	ldr	x9, [x9, #0x388]
100b318f0:     	str	x8, [x22]
100b318f4:     	ldr	x8, [x9]
100b318f8:     	add	x8, x8, #0x1
100b318fc:     	str	x8, [x9]
100b31900:     	stp	x22, x9, [x0, #0x18]
100b31904:     	b	0x100b31d34 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x6f8>
100b31908:     	cbz	x0, 0x100b31c54 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x618>
100b3190c:     	ldr	q0, [x20, #0x60]
100b31910:     	stur	q0, [x29, #-0x60]
100b31914:     	ldr	x8, [x20, #0x70]
100b31918:     	stur	x8, [x29, #-0x50]
100b3191c:     	stp	xzr, xzr, [x20, #0x68]
100b31920:     	str	xzr, [x20, #0x60]
100b31924:     	ldur	q0, [x29, #-0x60]
100b31928:     	str	q0, [sp, #0x50]
100b3192c:     	ldur	x8, [x29, #-0x50]
100b31930:     	str	x8, [sp, #0x60]
100b31934:     	stp	xzr, xzr, [x29, #-0x58]
100b31938:     	stur	xzr, [x29, #-0x60]
100b3193c:     	ldr	x25, [x20, #0x140]
100b31940:     	cbz	x25, 0x100b31950 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x314>
100b31944:     	ldr	x8, [x25]
100b31948:     	add	x8, x8, #0x1
100b3194c:     	str	x8, [x25]
100b31950:     	ldr	x22, [sp, #0x60]
100b31954:     	mov	x0, x21
100b31958:     	mov	w1, #0x43               ; =67
100b3195c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b31960:     	cbz	x22, 0x100b31974 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x338>
100b31964:     	str	x22, [x0, #0x10]
100b31968:     	ldr	x8, [x22]
100b3196c:     	add	x8, x8, #0x1
100b31970:     	str	x8, [x22]
100b31974:     	ldr	x8, [sp, #0x60]
100b31978:     	cbz	x8, 0x100b319a4 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x368>
100b3197c:     	ldr	x9, [x8]
100b31980:     	subs	x9, x9, #0x1
100b31984:     	str	x9, [x8]
100b31988:     	b.ne	0x100b319a4 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x368>
100b3198c:     	ldr	x9, [x8, #0x8]
100b31990:     	ldr	x9, [x9, #0x30]
100b31994:     	mov	x22, x0
100b31998:     	mov	x0, x8
100b3199c:     	blr	x9
100b319a0:     	mov	x0, x22
100b319a4:     	str	x0, [sp, #0x60]
100b319a8:     	add	x1, sp, #0x50
100b319ac:     	mov	x0, x20
100b319b0:     	bl	0x100b320e4 <_PUBLISH_CURRENT_EXCEPTION>
100b319b4:     	ldr	x8, [x20, #0x140]
100b319b8:     	ldr	x22, [x8, #0x8]
100b319bc:     	bl	0x100b31fc0 <_module_var_accessor_backend$services$dreamina_route_service$json>
100b319c0:     	cbz	x0, 0x100b31f2c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x8f0>
100b319c4:     	mov	x1, x0
100b319c8:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b319cc:     	ldr	x2, [x8, #0xe88]
100b319d0:     	mov	x0, x20
100b319d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b319d8:     	cbz	x0, 0x100b31a10 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x3d4>
100b319dc:     	mov	x23, x0
100b319e0:     	mov	x0, x20
100b319e4:     	mov	x1, x22
100b319e8:     	mov	x2, x23
100b319ec:     	bl	0x100b32224 <_EXCEPTION_MATCH_BOOL>
100b319f0:     	mov	x22, x0
100b319f4:     	ldr	x8, [x23]
100b319f8:     	subs	x8, x8, #0x1
100b319fc:     	str	x8, [x23]
100b31a00:     	b.eq	0x100b31e00 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x7c4>
100b31a04:     	cbz	w22, 0x100b31e14 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x7d8>
100b31a08:     	cmn	w22, #0x1
100b31a0c:     	b.ne	0x100b31e48 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x80c>
100b31a10:     	ldr	q0, [x20, #0x60]
100b31a14:     	stur	q0, [x29, #-0x60]
100b31a18:     	ldr	x8, [x20, #0x70]
100b31a1c:     	stur	x8, [x29, #-0x50]
100b31a20:     	stp	xzr, xzr, [x20, #0x68]
100b31a24:     	str	xzr, [x20, #0x60]
100b31a28:     	mov	w1, #0x44               ; =68
100b31a2c:     	ldur	q0, [x29, #-0x60]
100b31a30:     	str	q0, [sp, #0x30]
100b31a34:     	ldur	x8, [x29, #-0x50]
100b31a38:     	str	x8, [sp, #0x40]
100b31a3c:     	stp	xzr, xzr, [x29, #-0x58]
100b31a40:     	stur	xzr, [x29, #-0x60]
100b31a44:     	ldr	x0, [x20, #0x140]
100b31a48:     	str	x25, [x20, #0x140]
100b31a4c:     	cbz	x0, 0x100b31a74 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x438>
100b31a50:     	ldr	x8, [x0]
100b31a54:     	subs	x8, x8, #0x1
100b31a58:     	str	x8, [x0]
100b31a5c:     	b.ne	0x100b31a74 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x438>
100b31a60:     	ldr	x8, [x0, #0x8]
100b31a64:     	ldr	x8, [x8, #0x30]
100b31a68:     	mov	x22, x1
100b31a6c:     	blr	x8
100b31a70:     	mov	x1, x22
100b31a74:     	mov	x22, #0x0               ; =0
100b31a78:     	ldr	q0, [sp, #0x30]
100b31a7c:     	stur	q0, [x29, #-0x60]
100b31a80:     	ldr	x8, [sp, #0x40]
100b31a84:     	stur	x8, [x29, #-0x50]
100b31a88:     	mov	x23, x8
100b31a8c:     	cbz	x8, 0x100b31858 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x21c>
100b31a90:     	ldr	x8, [x23, #0x18]
100b31a94:     	cmp	x8, x21
100b31a98:     	b.eq	0x100b31ae8 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x4ac>
100b31a9c:     	mov	x0, x21
100b31aa0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b31aa4:     	str	x23, [x0, #0x10]
100b31aa8:     	ldr	x8, [x23]
100b31aac:     	add	x8, x8, #0x1
100b31ab0:     	str	x8, [x23]
100b31ab4:     	ldur	x8, [x29, #-0x50]
100b31ab8:     	cbz	x8, 0x100b31ae4 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x4a8>
100b31abc:     	ldr	x9, [x8]
100b31ac0:     	subs	x9, x9, #0x1
100b31ac4:     	str	x9, [x8]
100b31ac8:     	b.ne	0x100b31ae4 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x4a8>
100b31acc:     	ldr	x9, [x8, #0x8]
100b31ad0:     	ldr	x9, [x9, #0x30]
100b31ad4:     	mov	x23, x0
100b31ad8:     	mov	x0, x8
100b31adc:     	blr	x9
100b31ae0:     	mov	x0, x23
100b31ae4:     	stur	x0, [x29, #-0x50]
100b31ae8:     	stp	x19, x22, [sp]
100b31aec:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100b31af0:     	add	x1, x1, #0x9e6
100b31af4:     	mov	x0, x21
100b31af8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100b31afc:     	ldr	x0, [x24, #0xd68]
100b31b00:     	cmp	x21, x0
100b31b04:     	b.ne	0x100b31b28 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x4ec>
100b31b08:     	ldr	x8, [x0]
100b31b0c:     	subs	x8, x8, #0x1
100b31b10:     	str	x8, [x0]
100b31b14:     	b.ne	0x100b31b24 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x4e8>
100b31b18:     	ldr	x8, [x0, #0x8]
100b31b1c:     	ldr	x8, [x8, #0x30]
100b31b20:     	blr	x8
100b31b24:     	str	xzr, [x24, #0xd68]
100b31b28:     	ldr	x8, [x20, #0x38]
100b31b2c:     	ldr	x9, [x8, #0x8]
100b31b30:     	ldp	x21, x9, [x9, #0x28]
100b31b34:     	str	x9, [x8, #0x8]
100b31b38:     	mov	w8, #-0x1               ; =-1
100b31b3c:     	str	w8, [x21, #0x40]
100b31b40:     	ldr	x0, [x21, #0x10]
100b31b44:     	cbz	x0, 0x100b31b5c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x520>
100b31b48:     	str	xzr, [x21, #0x10]
100b31b4c:     	ldr	x8, [x0]
100b31b50:     	subs	x8, x8, #0x1
100b31b54:     	str	x8, [x0]
100b31b58:     	b.eq	0x100b31d84 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x748>
100b31b5c:     	ldr	x8, [x21]
100b31b60:     	subs	x8, x8, #0x1
100b31b64:     	str	x8, [x21]
100b31b68:     	b.ne	0x100b31b7c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x540>
100b31b6c:     	ldr	x8, [x21, #0x8]
100b31b70:     	ldr	x8, [x8, #0x30]
100b31b74:     	mov	x0, x21
100b31b78:     	blr	x8
100b31b7c:     	str	xzr, [x21, #0x88]
100b31b80:     	ldur	q0, [x29, #-0x60]
100b31b84:     	str	q0, [sp, #0x10]
100b31b88:     	ldur	x8, [x29, #-0x50]
100b31b8c:     	str	x8, [sp, #0x20]
100b31b90:     	stp	xzr, xzr, [x29, #-0x60]
100b31b94:     	stur	xzr, [x29, #-0x50]
100b31b98:     	cbz	x22, 0x100b31bbc <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x580>
100b31b9c:     	ldr	x8, [x22]
100b31ba0:     	subs	x8, x8, #0x1
100b31ba4:     	str	x8, [x22]
100b31ba8:     	b.ne	0x100b31bbc <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x580>
100b31bac:     	ldr	x8, [x22, #0x8]
100b31bb0:     	ldr	x8, [x8, #0x30]
100b31bb4:     	mov	x0, x22
100b31bb8:     	blr	x8
100b31bbc:     	ldr	q0, [sp, #0x10]
100b31bc0:     	stur	q0, [x29, #-0x60]
100b31bc4:     	ldr	x8, [sp, #0x20]
100b31bc8:     	stur	x8, [x29, #-0x50]
100b31bcc:     	ldr	x8, [x19]
100b31bd0:     	subs	x8, x8, #0x1
100b31bd4:     	str	x8, [x19]
100b31bd8:     	b.ne	0x100b31bec <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x5b0>
100b31bdc:     	ldr	x8, [x19, #0x8]
100b31be0:     	ldr	x8, [x8, #0x30]
100b31be4:     	mov	x0, x19
100b31be8:     	blr	x8
100b31bec:     	ldur	x8, [x29, #-0x50]
100b31bf0:     	ldp	x0, x21, [x20, #0x60]
100b31bf4:     	ldr	x19, [x20, #0x70]
100b31bf8:     	ldur	q0, [x29, #-0x60]
100b31bfc:     	str	q0, [x20, #0x60]
100b31c00:     	str	x8, [x20, #0x70]
100b31c04:     	cbz	x0, 0x100b31c24 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x5e8>
100b31c08:     	ldr	x8, [x0]
100b31c0c:     	subs	x8, x8, #0x1
100b31c10:     	str	x8, [x0]
100b31c14:     	b.ne	0x100b31c24 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x5e8>
100b31c18:     	ldr	x8, [x0, #0x8]
100b31c1c:     	ldr	x8, [x8, #0x30]
100b31c20:     	blr	x8
100b31c24:     	cbz	x21, 0x100b31c48 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x60c>
100b31c28:     	ldr	x8, [x21]
100b31c2c:     	subs	x8, x8, #0x1
100b31c30:     	str	x8, [x21]
100b31c34:     	b.ne	0x100b31c48 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x60c>
100b31c38:     	ldr	x8, [x21, #0x8]
100b31c3c:     	ldr	x8, [x8, #0x30]
100b31c40:     	mov	x0, x21
100b31c44:     	blr	x8
100b31c48:     	mov	x23, #0x0               ; =0
100b31c4c:     	cbnz	x19, 0x100b31d44 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x708>
100b31c50:     	b	0x100b31d64 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x728>
100b31c54:     	mov	x0, x20
100b31c58:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100b31c5c:     	mov	x22, x0
100b31c60:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b31c64:     	ldr	x1, [x1, #0x98]
100b31c68:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100b31c6c:     	cbnz	w0, 0x100b3182c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x1f0>
100b31c70:     	mov	x0, x20
100b31c74:     	mov	w1, #0x2                ; =2
100b31c78:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100b31c7c:     	mov	x23, x0
100b31c80:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b31c84:     	ldr	x8, [x8, #0x388]
100b31c88:     	ldr	x9, [x8]
100b31c8c:     	add	x9, x9, #0x1
100b31c90:     	str	x9, [x8]
100b31c94:     	str	x8, [x0, #0x18]
100b31c98:     	bl	0x100b32358 <_module_var_accessor_backend$services$dreamina_route_service$DreaminaRouteService>
100b31c9c:     	cbz	x0, 0x100b31f44 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x908>
100b31ca0:     	mov	x1, x0
100b31ca4:     	mov	w8, #0x47               ; =71
100b31ca8:     	str	w8, [x21, #0x28]
100b31cac:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b31cb0:     	add	x8, x8, #0xe98
100b31cb4:     	ldp	x2, x8, [x8]
100b31cb8:     	add	x3, x8, #0x18
100b31cbc:     	mov	x0, x20
100b31cc0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100b31cc4:     	cbz	x0, 0x100b31dc8 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x78c>
100b31cc8:     	str	x0, [x23, #0x20]
100b31ccc:     	ldr	x8, [x20, #0x38]
100b31cd0:     	ldr	x9, [x8, #0x8]
100b31cd4:     	ldp	x20, x9, [x9, #0x28]
100b31cd8:     	str	x9, [x8, #0x8]
100b31cdc:     	mov	w8, #-0x1               ; =-1
100b31ce0:     	str	w8, [x20, #0x40]
100b31ce4:     	ldr	x0, [x20, #0x10]
100b31ce8:     	cbz	x0, 0x100b31d0c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x6d0>
100b31cec:     	str	xzr, [x20, #0x10]
100b31cf0:     	ldr	x8, [x0]
100b31cf4:     	subs	x8, x8, #0x1
100b31cf8:     	str	x8, [x0]
100b31cfc:     	b.ne	0x100b31d0c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x6d0>
100b31d00:     	ldr	x8, [x0, #0x8]
100b31d04:     	ldr	x8, [x8, #0x30]
100b31d08:     	blr	x8
100b31d0c:     	ldr	x8, [x20]
100b31d10:     	subs	x8, x8, #0x1
100b31d14:     	str	x8, [x20]
100b31d18:     	b.ne	0x100b31d2c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x6f0>
100b31d1c:     	ldr	x8, [x20, #0x8]
100b31d20:     	ldr	x8, [x8, #0x30]
100b31d24:     	mov	x0, x20
100b31d28:     	blr	x8
100b31d2c:     	str	xzr, [x20, #0x88]
100b31d30:     	cbz	x22, 0x100b31d44 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x708>
100b31d34:     	ldr	x8, [x22]
100b31d38:     	subs	x8, x8, #0x1
100b31d3c:     	str	x8, [x22]
100b31d40:     	b.eq	0x100b31da4 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x768>
100b31d44:     	ldr	x8, [x19]
100b31d48:     	subs	x8, x8, #0x1
100b31d4c:     	str	x8, [x19]
100b31d50:     	b.ne	0x100b31d64 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x728>
100b31d54:     	ldr	x8, [x19, #0x8]
100b31d58:     	ldr	x8, [x8, #0x30]
100b31d5c:     	mov	x0, x19
100b31d60:     	blr	x8
100b31d64:     	mov	x0, x23
100b31d68:     	ldp	x29, x30, [sp, #0xd0]
100b31d6c:     	ldp	x20, x19, [sp, #0xc0]
100b31d70:     	ldp	x22, x21, [sp, #0xb0]
100b31d74:     	ldp	x24, x23, [sp, #0xa0]
100b31d78:     	ldp	x26, x25, [sp, #0x90]
100b31d7c:     	add	sp, sp, #0xe0
100b31d80:     	ret
100b31d84:     	ldr	x8, [x0, #0x8]
100b31d88:     	ldr	x8, [x8, #0x30]
100b31d8c:     	blr	x8
100b31d90:     	ldr	x8, [x21]
100b31d94:     	subs	x8, x8, #0x1
100b31d98:     	str	x8, [x21]
100b31d9c:     	b.ne	0x100b31b7c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x540>
100b31da0:     	b	0x100b31b6c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x530>
100b31da4:     	ldr	x8, [x22, #0x8]
100b31da8:     	ldr	x8, [x8, #0x30]
100b31dac:     	mov	x0, x22
100b31db0:     	blr	x8
100b31db4:     	ldr	x8, [x19]
100b31db8:     	subs	x8, x8, #0x1
100b31dbc:     	str	x8, [x19]
100b31dc0:     	b.ne	0x100b31d64 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x728>
100b31dc4:     	b	0x100b31d54 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x718>
100b31dc8:     	ldr	q0, [x20, #0x60]
100b31dcc:     	stur	q0, [x29, #-0x60]
100b31dd0:     	ldr	x8, [x20, #0x70]
100b31dd4:     	stur	x8, [x29, #-0x50]
100b31dd8:     	stp	xzr, xzr, [x20, #0x68]
100b31ddc:     	str	xzr, [x20, #0x60]
100b31de0:     	ldr	x8, [x23]
100b31de4:     	subs	x8, x8, #0x1
100b31de8:     	str	x8, [x23]
100b31dec:     	b.eq	0x100b31f68 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x92c>
100b31df0:     	mov	w1, #0x47               ; =71
100b31df4:     	ldur	x23, [x29, #-0x50]
100b31df8:     	cbnz	x23, 0x100b31a90 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x454>
100b31dfc:     	b	0x100b31858 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x21c>
100b31e00:     	ldr	x8, [x23, #0x8]
100b31e04:     	ldr	x8, [x8, #0x30]
100b31e08:     	mov	x0, x23
100b31e0c:     	blr	x8
100b31e10:     	cbnz	w22, 0x100b31a08 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x3cc>
100b31e14:     	sub	x1, x29, #0x60
100b31e18:     	mov	x0, x20
100b31e1c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100b31e20:     	tbz	w0, #0x0, 0x100b31f88 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x94c>
100b31e24:     	mov	w1, #0x0                ; =0
100b31e28:     	ldur	x8, [x29, #-0x50]
100b31e2c:     	cbz	x8, 0x100b31a2c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x3f0>
100b31e30:     	ldr	x9, [x8, #0x18]
100b31e34:     	cmp	x9, x21
100b31e38:     	b.ne	0x100b31a2c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x3f0>
100b31e3c:     	ldr	w8, [x8, #0x24]
100b31e40:     	str	w8, [x21, #0x28]
100b31e44:     	b	0x100b31a2c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x3f0>
100b31e48:     	mov	x0, x20
100b31e4c:     	mov	w1, #0x2                ; =2
100b31e50:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100b31e54:     	mov	x23, x0
100b31e58:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b31e5c:     	ldr	x8, [x8, #0x388]
100b31e60:     	ldr	x9, [x8]
100b31e64:     	add	x9, x9, #0x1
100b31e68:     	str	x9, [x8]
100b31e6c:     	str	x8, [x0, #0x18]
100b31e70:     	bl	0x100b32358 <_module_var_accessor_backend$services$dreamina_route_service$DreaminaRouteService>
100b31e74:     	cbz	x0, 0x100b31f98 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x95c>
100b31e78:     	mov	x1, x0
100b31e7c:     	mov	w8, #0x45               ; =69
100b31e80:     	str	w8, [x21, #0x28]
100b31e84:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b31e88:     	add	x8, x8, #0xe98
100b31e8c:     	ldp	x2, x8, [x8]
100b31e90:     	add	x3, x8, #0x18
100b31e94:     	mov	x0, x20
100b31e98:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100b31e9c:     	cbz	x0, 0x100b31ed4 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x898>
100b31ea0:     	str	x0, [x23, #0x20]
100b31ea4:     	ldr	x0, [x20, #0x140]
100b31ea8:     	str	x25, [x20, #0x140]
100b31eac:     	cbz	x0, 0x100b31ecc <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x890>
100b31eb0:     	ldr	x8, [x0]
100b31eb4:     	subs	x8, x8, #0x1
100b31eb8:     	str	x8, [x0]
100b31ebc:     	b.ne	0x100b31ecc <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x890>
100b31ec0:     	ldr	x8, [x0, #0x8]
100b31ec4:     	ldr	x8, [x8, #0x30]
100b31ec8:     	blr	x8
100b31ecc:     	mov	x22, #0x0               ; =0
100b31ed0:     	b	0x100b31ccc <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x690>
100b31ed4:     	ldr	q0, [x20, #0x60]
100b31ed8:     	stur	q0, [x29, #-0x60]
100b31edc:     	ldr	x8, [x20, #0x70]
100b31ee0:     	stur	x8, [x29, #-0x50]
100b31ee4:     	stp	xzr, xzr, [x20, #0x68]
100b31ee8:     	str	xzr, [x20, #0x60]
100b31eec:     	ldr	x8, [x23]
100b31ef0:     	subs	x8, x8, #0x1
100b31ef4:     	str	x8, [x23]
100b31ef8:     	b.ne	0x100b31f0c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x8d0>
100b31efc:     	ldr	x8, [x23, #0x8]
100b31f00:     	ldr	x8, [x8, #0x30]
100b31f04:     	mov	x0, x23
100b31f08:     	blr	x8
100b31f0c:     	mov	w1, #0x45               ; =69
100b31f10:     	b	0x100b31a2c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x3f0>
100b31f14:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b31f18:     	ldr	x2, [x8, #0xe78]
100b31f1c:     	sub	x1, x29, #0x60
100b31f20:     	mov	x0, x20
100b31f24:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100b31f28:     	b	0x100b31924 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x2e8>
100b31f2c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b31f30:     	ldr	x2, [x8, #0xe78]
100b31f34:     	sub	x1, x29, #0x60
100b31f38:     	mov	x0, x20
100b31f3c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100b31f40:     	b	0x100b31a28 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x3ec>
100b31f44:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b31f48:     	ldr	x2, [x8, #0xe90]
100b31f4c:     	sub	x1, x29, #0x60
100b31f50:     	mov	x0, x20
100b31f54:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100b31f58:     	ldr	x8, [x23]
100b31f5c:     	subs	x8, x8, #0x1
100b31f60:     	str	x8, [x23]
100b31f64:     	b.ne	0x100b31df0 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x7b4>
100b31f68:     	ldr	x8, [x23, #0x8]
100b31f6c:     	ldr	x8, [x8, #0x30]
100b31f70:     	mov	x0, x23
100b31f74:     	blr	x8
100b31f78:     	mov	w1, #0x47               ; =71
100b31f7c:     	ldur	x23, [x29, #-0x50]
100b31f80:     	cbnz	x23, 0x100b31a90 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x454>
100b31f84:     	b	0x100b31858 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x21c>
100b31f88:     	mov	w1, #0x42               ; =66
100b31f8c:     	ldur	x8, [x29, #-0x50]
100b31f90:     	cbnz	x8, 0x100b31e30 <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x7f4>
100b31f94:     	b	0x100b31a2c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x3f0>
100b31f98:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b31f9c:     	ldr	x2, [x8, #0xe90]
100b31fa0:     	sub	x1, x29, #0x60
100b31fa4:     	mov	x0, x20
100b31fa8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100b31fac:     	ldr	x8, [x23]
100b31fb0:     	subs	x8, x8, #0x1
100b31fb4:     	str	x8, [x23]
100b31fb8:     	b.ne	0x100b31f0c <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x8d0>
100b31fbc:     	b	0x100b31efc <_impl_backend$services$dreamina_route_service$$$function__8__parse_json_object+0x8c0>

0000000100b3247c <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response>:
100b3247c:     	sub	sp, sp, #0x160
100b32480:     	stp	x28, x27, [sp, #0x100]
100b32484:     	stp	x26, x25, [sp, #0x110]
100b32488:     	stp	x24, x23, [sp, #0x120]
100b3248c:     	stp	x22, x21, [sp, #0x130]
100b32490:     	stp	x20, x19, [sp, #0x140]
100b32494:     	stp	x29, x30, [sp, #0x150]
100b32498:     	add	x29, sp, #0x150
100b3249c:     	mov	x22, x0
100b324a0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b324a4:     	ldr	x8, [x8, #0x10]
100b324a8:     	ldr	x8, [x8]
100b324ac:     	stur	x8, [x29, #-0x60]
100b324b0:     	ldp	x28, x27, [x2]
100b324b4:     	ldr	x19, [x2, #0x10]
100b324b8:     	stp	xzr, xzr, [x29, #-0xa0]
100b324bc:     	stur	xzr, [x29, #-0x90]
100b324c0:     	adrp	x21, 0x102613000 <_mod_consts+0x22d0>
100b324c4:     	ldr	x23, [x21, #0xd80]
100b324c8:     	cbz	x23, 0x100b32508 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x8c>
100b324cc:     	ldr	x8, [x23]
100b324d0:     	cmp	x8, #0x2
100b324d4:     	b.lt	0x100b324e4 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x68>
100b324d8:     	sub	x8, x8, #0x1
100b324dc:     	str	x8, [x23]
100b324e0:     	b	0x100b32508 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x8c>
100b324e4:     	ldr	x9, [x23, #0x10]
100b324e8:     	cbz	x9, 0x100b32530 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xb4>
100b324ec:     	subs	x8, x8, #0x1
100b324f0:     	str	x8, [x23]
100b324f4:     	b.ne	0x100b32508 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x8c>
100b324f8:     	ldr	x8, [x23, #0x8]
100b324fc:     	ldr	x8, [x8, #0x30]
100b32500:     	mov	x0, x23
100b32504:     	blr	x8
100b32508:     	adrp	x20, 0x102613000 <_mod_consts+0x22d0>
100b3250c:     	add	x20, x20, #0xd08
100b32510:     	ldr	x1, [x20]
100b32514:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100b32518:     	ldr	x2, [x8, #0xc40]
100b3251c:     	mov	x0, x22
100b32520:     	mov	w3, #0x28               ; =40
100b32524:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100b32528:     	mov	x23, x0
100b3252c:     	str	x0, [x20, #0x78]
100b32530:     	ldr	x9, [x22, #0x38]
100b32534:     	add	x10, x23, #0x58
100b32538:     	ldr	x8, [x9, #0x8]
100b3253c:     	str	x8, [x23, #0x88]
100b32540:     	str	x10, [x9, #0x8]
100b32544:     	cbz	x8, 0x100b32590 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x114>
100b32548:     	ldrb	w9, [x8, #0x45]
100b3254c:     	cmp	w9, #0x1
100b32550:     	b.eq	0x100b32570 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xf4>
100b32554:     	ldr	x9, [x8, #0x38]
100b32558:     	ldr	x10, [x8, #0x20]
100b3255c:     	ldrsw	x11, [x10, #0xa8]
100b32560:     	add	x10, x10, x11, lsl #1
100b32564:     	add	x10, x10, #0xb8
100b32568:     	cmp	x9, x10
100b3256c:     	b.lo	0x100b32590 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x114>
100b32570:     	ldr	x9, [x23, #0x80]
100b32574:     	cbz	x9, 0x100b32590 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x114>
100b32578:     	ldr	x8, [x8, #0x28]
100b3257c:     	str	x8, [x9, #0x10]
100b32580:     	cbz	x8, 0x100b32590 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x114>
100b32584:     	ldr	x9, [x8]
100b32588:     	add	x9, x9, #0x1
100b3258c:     	str	x9, [x8]
100b32590:     	str	wzr, [x23, #0x40]
100b32594:     	ldr	x8, [x23]
100b32598:     	add	x8, x8, #0x1
100b3259c:     	str	x8, [x23]
100b325a0:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b325a4:     	ldr	x2, [x8, #0xdb8]
100b325a8:     	mov	x0, x22
100b325ac:     	mov	x1, x28
100b325b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b325b4:     	cbz	x0, 0x100b325ec <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x170>
100b325b8:     	mov	x20, x0
100b325bc:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b325c0:     	ldr	x2, [x8, #0xea8]
100b325c4:     	mov	x0, x22
100b325c8:     	mov	x1, x20
100b325cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b325d0:     	mov	x25, x0
100b325d4:     	ldr	x8, [x20]
100b325d8:     	subs	x8, x8, #0x1
100b325dc:     	str	x8, [x20]
100b325e0:     	b.eq	0x100b328bc <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x440>
100b325e4:     	cbnz	x25, 0x100b328d0 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x454>
100b325e8:     	b	0x100b325f0 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x174>
100b325ec:     	mov	x25, #0x0               ; =0
100b325f0:     	ldr	q0, [x22, #0x60]
100b325f4:     	stur	q0, [x29, #-0xa0]
100b325f8:     	ldr	x8, [x22, #0x70]
100b325fc:     	stur	x8, [x29, #-0x90]
100b32600:     	stp	xzr, xzr, [x22, #0x68]
100b32604:     	str	xzr, [x22, #0x60]
100b32608:     	mov	w1, #0x4c               ; =76
100b3260c:     	ldur	q0, [x29, #-0xa0]
100b32610:     	stur	q0, [x29, #-0x80]
100b32614:     	ldur	x8, [x29, #-0x90]
100b32618:     	stur	x8, [x29, #-0x70]
100b3261c:     	stp	xzr, xzr, [x29, #-0x98]
100b32620:     	stur	xzr, [x29, #-0xa0]
100b32624:     	ldr	x24, [x22, #0x140]
100b32628:     	cbz	x24, 0x100b32638 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x1bc>
100b3262c:     	ldr	x8, [x24]
100b32630:     	add	x8, x8, #0x1
100b32634:     	str	x8, [x24]
100b32638:     	ldur	x20, [x29, #-0x70]
100b3263c:     	mov	x0, x23
100b32640:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b32644:     	cbz	x20, 0x100b32658 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x1dc>
100b32648:     	str	x20, [x0, #0x10]
100b3264c:     	ldr	x8, [x20]
100b32650:     	add	x8, x8, #0x1
100b32654:     	str	x8, [x20]
100b32658:     	ldur	x8, [x29, #-0x70]
100b3265c:     	cbz	x8, 0x100b32688 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x20c>
100b32660:     	ldr	x9, [x8]
100b32664:     	subs	x9, x9, #0x1
100b32668:     	str	x9, [x8]
100b3266c:     	b.ne	0x100b32688 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x20c>
100b32670:     	ldr	x9, [x8, #0x8]
100b32674:     	ldr	x9, [x9, #0x30]
100b32678:     	mov	x20, x0
100b3267c:     	mov	x0, x8
100b32680:     	blr	x9
100b32684:     	mov	x0, x20
100b32688:     	stur	x0, [x29, #-0x70]
100b3268c:     	sub	x1, x29, #0x80
100b32690:     	mov	x0, x22
100b32694:     	bl	0x100b320e4 <_PUBLISH_CURRENT_EXCEPTION>
100b32698:     	ldr	x8, [x22, #0x140]
100b3269c:     	ldr	x1, [x8, #0x8]
100b326a0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b326a4:     	ldr	x8, [x8, #0xe0]
100b326a8:     	ldr	x2, [x8]
100b326ac:     	mov	x0, x22
100b326b0:     	bl	0x100b32224 <_EXCEPTION_MATCH_BOOL>
100b326b4:     	cbz	w0, 0x100b32888 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x40c>
100b326b8:     	stp	x25, x19, [sp, #0x38]
100b326bc:     	ldr	x25, [x22, #0x140]
100b326c0:     	ldr	x8, [x25]
100b326c4:     	add	x8, x8, #0x1
100b326c8:     	str	x8, [x25]
100b326cc:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b326d0:     	ldr	x2, [x8, #0xec0]
100b326d4:     	mov	x0, x22
100b326d8:     	str	x28, [sp, #0x48]
100b326dc:     	mov	x1, x28
100b326e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b326e4:     	cbz	x0, 0x100b32938 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x4bc>
100b326e8:     	mov	x28, x0
100b326ec:     	mov	x19, x21
100b326f0:     	str	x27, [sp, #0x30]
100b326f4:     	adrp	x21, 0x102613000 <_mod_consts+0x22d0>
100b326f8:     	add	x21, x21, #0xe00
100b326fc:     	ldr	x20, [x21, #0xc8]
100b32700:     	mov	w0, #0x3                ; =3
100b32704:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100b32708:     	mov	x27, x0
100b3270c:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b32710:     	ldr	x2, [x2, #0x380]
100b32714:     	mov	x1, x20
100b32718:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b3271c:     	ldr	x21, [x21]
100b32720:     	mov	x0, x25
100b32724:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b32728:     	cbz	x0, 0x100b32968 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x4ec>
100b3272c:     	mov	x20, x0
100b32730:     	mov	x0, x27
100b32734:     	mov	x1, x21
100b32738:     	mov	x2, x20
100b3273c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b32740:     	ldr	x8, [x20]
100b32744:     	subs	x8, x8, #0x1
100b32748:     	str	x8, [x20]
100b3274c:     	b.ne	0x100b32760 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x2e4>
100b32750:     	ldr	x8, [x20, #0x8]
100b32754:     	ldr	x8, [x8, #0x30]
100b32758:     	mov	x0, x20
100b3275c:     	blr	x8
100b32760:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b32764:     	add	x8, x8, #0xdb8
100b32768:     	ldr	x26, [x8, #0x118]
100b3276c:     	ldr	x2, [x8]
100b32770:     	mov	x0, x22
100b32774:     	ldr	x1, [sp, #0x48]
100b32778:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3277c:     	cbz	x0, 0x100b32980 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x504>
100b32780:     	mov	x21, x0
100b32784:     	mov	w8, #0x5c               ; =92
100b32788:     	str	w8, [x23, #0x28]
100b3278c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b32790:     	ldr	x2, [x8, #0xef0]
100b32794:     	mov	x0, x22
100b32798:     	mov	x1, x21
100b3279c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100b327a0:     	mov	x20, x0
100b327a4:     	ldr	x8, [x21]
100b327a8:     	subs	x8, x8, #0x1
100b327ac:     	str	x8, [x21]
100b327b0:     	b.eq	0x100b329d8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x55c>
100b327b4:     	mov	x21, x19
100b327b8:     	cbz	x20, 0x100b329f0 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x574>
100b327bc:     	mov	x0, x27
100b327c0:     	mov	x1, x26
100b327c4:     	mov	x2, x20
100b327c8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b327cc:     	ldr	x8, [x20]
100b327d0:     	subs	x8, x8, #0x1
100b327d4:     	str	x8, [x20]
100b327d8:     	b.ne	0x100b327ec <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x370>
100b327dc:     	ldr	x8, [x20, #0x8]
100b327e0:     	ldr	x8, [x8, #0x30]
100b327e4:     	mov	x0, x20
100b327e8:     	blr	x8
100b327ec:     	mov	w8, #0x58               ; =88
100b327f0:     	str	w8, [x23, #0x28]
100b327f4:     	mov	x0, x22
100b327f8:     	mov	x1, x28
100b327fc:     	mov	x2, x27
100b32800:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b32804:     	mov	x26, x0
100b32808:     	ldr	x8, [x28]
100b3280c:     	subs	x8, x8, #0x1
100b32810:     	str	x8, [x28]
100b32814:     	b.eq	0x100b33194 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xd18>
100b32818:     	ldr	x8, [x27]
100b3281c:     	subs	x8, x8, #0x1
100b32820:     	str	x8, [x27]
100b32824:     	b.eq	0x100b331b4 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xd38>
100b32828:     	ldr	x28, [sp, #0x48]
100b3282c:     	cbz	x26, 0x100b331cc <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xd50>
100b32830:     	ldr	x8, [x25]
100b32834:     	subs	x8, x8, #0x1
100b32838:     	str	x8, [x25]
100b3283c:     	ldr	x27, [sp, #0x30]
100b32840:     	ldr	x19, [sp, #0x40]
100b32844:     	b.ne	0x100b32858 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x3dc>
100b32848:     	ldr	x8, [x25, #0x8]
100b3284c:     	ldr	x8, [x8, #0x30]
100b32850:     	mov	x0, x25
100b32854:     	blr	x8
100b32858:     	ldr	x0, [x22, #0x140]
100b3285c:     	str	x24, [x22, #0x140]
100b32860:     	cbz	x0, 0x100b33200 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xd84>
100b32864:     	ldr	x8, [x0]
100b32868:     	subs	x8, x8, #0x1
100b3286c:     	str	x8, [x0]
100b32870:     	ldr	x24, [sp, #0x38]
100b32874:     	b.ne	0x100b33204 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xd88>
100b32878:     	ldr	x8, [x0, #0x8]
100b3287c:     	ldr	x8, [x8, #0x30]
100b32880:     	blr	x8
100b32884:     	b	0x100b33204 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xd88>
100b32888:     	sub	x1, x29, #0xa0
100b3288c:     	mov	x0, x22
100b32890:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100b32894:     	tbz	w0, #0x0, 0x100b33410 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xf94>
100b32898:     	mov	w26, #0x0               ; =0
100b3289c:     	ldur	x8, [x29, #-0x90]
100b328a0:     	cbz	x8, 0x100b32a88 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x60c>
100b328a4:     	ldr	x9, [x8, #0x18]
100b328a8:     	cmp	x9, x23
100b328ac:     	b.ne	0x100b32a88 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x60c>
100b328b0:     	ldr	w8, [x8, #0x24]
100b328b4:     	str	w8, [x23, #0x28]
100b328b8:     	b	0x100b32a88 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x60c>
100b328bc:     	ldr	x8, [x20, #0x8]
100b328c0:     	ldr	x8, [x8, #0x30]
100b328c4:     	mov	x0, x20
100b328c8:     	blr	x8
100b328cc:     	cbz	x25, 0x100b325f0 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x174>
100b328d0:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b328d4:     	ldr	x0, [x0, #0x3a0]
100b328d8:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b328dc:     	ldr	x21, [x21, #0x380]
100b328e0:     	cmp	x27, x0
100b328e4:     	b.eq	0x100b32958 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x4dc>
100b328e8:     	cmp	x27, x21
100b328ec:     	b.eq	0x100b329c8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x54c>
100b328f0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b328f4:     	ldr	x8, [x8, #0x388]
100b328f8:     	mov	x20, x21
100b328fc:     	cmp	x27, x8
100b32900:     	b.eq	0x100b32e1c <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x9a0>
100b32904:     	ldr	x8, [x27, #0x8]
100b32908:     	ldr	x9, [x8, #0x60]
100b3290c:     	cbz	x9, 0x100b32998 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x51c>
100b32910:     	ldr	x9, [x9, #0x48]
100b32914:     	cbz	x9, 0x100b32998 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x51c>
100b32918:     	mov	x20, x0
100b3291c:     	mov	x0, x27
100b32920:     	blr	x9
100b32924:     	sxtw	x8, w0
100b32928:     	cmp	x8, #0x0
100b3292c:     	mov	x0, x20
100b32930:     	b.gt	0x100b32e14 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x998>
100b32934:     	b	0x100b33148 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xccc>
100b32938:     	ldr	q0, [x22, #0x60]
100b3293c:     	stur	q0, [x29, #-0xa0]
100b32940:     	ldr	x8, [x22, #0x70]
100b32944:     	stur	x8, [x29, #-0x90]
100b32948:     	stp	xzr, xzr, [x22, #0x68]
100b3294c:     	str	xzr, [x22, #0x60]
100b32950:     	mov	w26, #0x58              ; =88
100b32954:     	b	0x100b32a34 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x5b8>
100b32958:     	mov	x20, x0
100b3295c:     	cmp	x19, x0
100b32960:     	b.ne	0x100b32e24 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x9a8>
100b32964:     	b	0x100b332f4 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xe78>
100b32968:     	mov	x8, x22
100b3296c:     	ldr	x9, [x8, #0x60]!
100b32970:     	stur	x9, [x29, #-0xa0]
100b32974:     	mov	w26, #0x5b              ; =91
100b32978:     	mov	x21, x19
100b3297c:     	b	0x100b32a00 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x584>
100b32980:     	mov	x8, x22
100b32984:     	ldr	x9, [x8, #0x60]!
100b32988:     	stur	x9, [x29, #-0xa0]
100b3298c:     	mov	w26, #0x5c              ; =92
100b32990:     	mov	x21, x19
100b32994:     	b	0x100b32a00 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x584>
100b32998:     	ldr	x9, [x8, #0x70]
100b3299c:     	cbz	x9, 0x100b32de8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x96c>
100b329a0:     	ldr	x9, [x9]
100b329a4:     	cbz	x9, 0x100b32de8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x96c>
100b329a8:     	mov	x20, x0
100b329ac:     	mov	x0, x27
100b329b0:     	blr	x9
100b329b4:     	mov	x8, x0
100b329b8:     	cmp	x0, #0x0
100b329bc:     	mov	x0, x20
100b329c0:     	b.gt	0x100b32e14 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x998>
100b329c4:     	b	0x100b33148 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xccc>
100b329c8:     	mov	x20, x21
100b329cc:     	cmp	x19, x0
100b329d0:     	b.ne	0x100b32e24 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x9a8>
100b329d4:     	b	0x100b332f4 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xe78>
100b329d8:     	ldr	x8, [x21, #0x8]
100b329dc:     	ldr	x8, [x8, #0x30]
100b329e0:     	mov	x0, x21
100b329e4:     	blr	x8
100b329e8:     	mov	x21, x19
100b329ec:     	cbnz	x20, 0x100b327bc <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x340>
100b329f0:     	mov	x8, x22
100b329f4:     	ldr	x9, [x8, #0x60]!
100b329f8:     	stur	x9, [x29, #-0xa0]
100b329fc:     	mov	w26, #0x5c              ; =92
100b32a00:     	ldp	x9, x10, [x22, #0x68]
100b32a04:     	stp	x9, x10, [x29, #-0x98]
100b32a08:     	stp	xzr, xzr, [x8, #0x8]
100b32a0c:     	str	xzr, [x8]
100b32a10:     	ldr	x8, [x28]
100b32a14:     	subs	x8, x8, #0x1
100b32a18:     	str	x8, [x28]
100b32a1c:     	b.eq	0x100b32db4 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x938>
100b32a20:     	ldr	x8, [x27]
100b32a24:     	subs	x8, x8, #0x1
100b32a28:     	str	x8, [x27]
100b32a2c:     	b.eq	0x100b32dd4 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x958>
100b32a30:     	ldr	x27, [sp, #0x30]
100b32a34:     	ldr	x28, [sp, #0x48]
100b32a38:     	ldr	x19, [sp, #0x40]
100b32a3c:     	ldur	q0, [x29, #-0xa0]
100b32a40:     	str	q0, [sp, #0x90]
100b32a44:     	ldur	x8, [x29, #-0x90]
100b32a48:     	str	x8, [sp, #0xa0]
100b32a4c:     	stp	xzr, xzr, [x29, #-0x98]
100b32a50:     	stur	xzr, [x29, #-0xa0]
100b32a54:     	ldr	x8, [x25]
100b32a58:     	subs	x8, x8, #0x1
100b32a5c:     	str	x8, [x25]
100b32a60:     	b.ne	0x100b32a74 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x5f8>
100b32a64:     	ldr	x8, [x25, #0x8]
100b32a68:     	ldr	x8, [x8, #0x30]
100b32a6c:     	mov	x0, x25
100b32a70:     	blr	x8
100b32a74:     	ldr	q0, [sp, #0x90]
100b32a78:     	stur	q0, [x29, #-0xa0]
100b32a7c:     	ldr	x8, [sp, #0xa0]
100b32a80:     	stur	x8, [x29, #-0x90]
100b32a84:     	ldr	x25, [sp, #0x38]
100b32a88:     	ldur	q0, [x29, #-0xa0]
100b32a8c:     	str	q0, [sp, #0x70]
100b32a90:     	ldur	x8, [x29, #-0x90]
100b32a94:     	str	x8, [sp, #0x80]
100b32a98:     	stp	xzr, xzr, [x29, #-0x98]
100b32a9c:     	stur	xzr, [x29, #-0xa0]
100b32aa0:     	ldr	x0, [x22, #0x140]
100b32aa4:     	str	x24, [x22, #0x140]
100b32aa8:     	cbz	x0, 0x100b32abc <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x640>
100b32aac:     	ldr	x8, [x0]
100b32ab0:     	subs	x8, x8, #0x1
100b32ab4:     	str	x8, [x0]
100b32ab8:     	b.eq	0x100b32b04 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x688>
100b32abc:     	ldr	q0, [sp, #0x70]
100b32ac0:     	stur	q0, [x29, #-0xa0]
100b32ac4:     	ldr	x20, [sp, #0x80]
100b32ac8:     	stur	x20, [x29, #-0x90]
100b32acc:     	cbz	x20, 0x100b32b24 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x6a8>
100b32ad0:     	ldr	x8, [x20, #0x18]
100b32ad4:     	cmp	x8, x23
100b32ad8:     	b.eq	0x100b32b64 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x6e8>
100b32adc:     	mov	x0, x23
100b32ae0:     	mov	x1, x26
100b32ae4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b32ae8:     	str	x20, [x0, #0x10]
100b32aec:     	ldr	x8, [x20]
100b32af0:     	add	x8, x8, #0x1
100b32af4:     	str	x8, [x20]
100b32af8:     	ldur	x8, [x29, #-0x90]
100b32afc:     	cbnz	x8, 0x100b32b38 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x6bc>
100b32b00:     	b	0x100b32b60 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x6e4>
100b32b04:     	ldr	x8, [x0, #0x8]
100b32b08:     	ldr	x8, [x8, #0x30]
100b32b0c:     	blr	x8
100b32b10:     	ldr	q0, [sp, #0x70]
100b32b14:     	stur	q0, [x29, #-0xa0]
100b32b18:     	ldr	x20, [sp, #0x80]
100b32b1c:     	stur	x20, [x29, #-0x90]
100b32b20:     	cbnz	x20, 0x100b32ad0 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x654>
100b32b24:     	mov	x0, x23
100b32b28:     	mov	x1, x26
100b32b2c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b32b30:     	ldur	x8, [x29, #-0x90]
100b32b34:     	cbz	x8, 0x100b32b60 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x6e4>
100b32b38:     	ldr	x9, [x8]
100b32b3c:     	subs	x9, x9, #0x1
100b32b40:     	str	x9, [x8]
100b32b44:     	b.ne	0x100b32b60 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x6e4>
100b32b48:     	ldr	x9, [x8, #0x8]
100b32b4c:     	ldr	x9, [x9, #0x30]
100b32b50:     	mov	x20, x0
100b32b54:     	mov	x0, x8
100b32b58:     	blr	x9
100b32b5c:     	mov	x0, x20
100b32b60:     	stur	x0, [x29, #-0x90]
100b32b64:     	stp	x25, xzr, [sp, #0x18]
100b32b68:     	stp	x27, x19, [sp, #0x8]
100b32b6c:     	str	x28, [sp]
100b32b70:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100b32b74:     	add	x1, x1, #0xbcc
100b32b78:     	mov	x0, x23
100b32b7c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100b32b80:     	ldr	x0, [x21, #0xd80]
100b32b84:     	cmp	x23, x0
100b32b88:     	b.ne	0x100b32bac <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x730>
100b32b8c:     	ldr	x8, [x0]
100b32b90:     	subs	x8, x8, #0x1
100b32b94:     	str	x8, [x0]
100b32b98:     	b.ne	0x100b32ba8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x72c>
100b32b9c:     	ldr	x8, [x0, #0x8]
100b32ba0:     	ldr	x8, [x8, #0x30]
100b32ba4:     	blr	x8
100b32ba8:     	str	xzr, [x21, #0xd80]
100b32bac:     	ldr	x8, [x22, #0x38]
100b32bb0:     	ldr	x9, [x8, #0x8]
100b32bb4:     	ldp	x23, x9, [x9, #0x28]
100b32bb8:     	str	x9, [x8, #0x8]
100b32bbc:     	mov	w8, #-0x1               ; =-1
100b32bc0:     	str	w8, [x23, #0x40]
100b32bc4:     	ldr	x0, [x23, #0x10]
100b32bc8:     	cbz	x0, 0x100b32be0 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x764>
100b32bcc:     	str	xzr, [x23, #0x10]
100b32bd0:     	ldr	x8, [x0]
100b32bd4:     	subs	x8, x8, #0x1
100b32bd8:     	str	x8, [x0]
100b32bdc:     	b.eq	0x100b32d94 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x918>
100b32be0:     	ldr	x8, [x23]
100b32be4:     	subs	x8, x8, #0x1
100b32be8:     	str	x8, [x23]
100b32bec:     	b.ne	0x100b32c00 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x784>
100b32bf0:     	ldr	x8, [x23, #0x8]
100b32bf4:     	ldr	x8, [x8, #0x30]
100b32bf8:     	mov	x0, x23
100b32bfc:     	blr	x8
100b32c00:     	str	xzr, [x23, #0x88]
100b32c04:     	ldur	q0, [x29, #-0xa0]
100b32c08:     	str	q0, [sp, #0x50]
100b32c0c:     	ldur	x8, [x29, #-0x90]
100b32c10:     	str	x8, [sp, #0x60]
100b32c14:     	stp	xzr, xzr, [x29, #-0xa0]
100b32c18:     	stur	xzr, [x29, #-0x90]
100b32c1c:     	cbz	x25, 0x100b32c40 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x7c4>
100b32c20:     	ldr	x8, [x25]
100b32c24:     	subs	x8, x8, #0x1
100b32c28:     	str	x8, [x25]
100b32c2c:     	b.ne	0x100b32c40 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x7c4>
100b32c30:     	ldr	x8, [x25, #0x8]
100b32c34:     	ldr	x8, [x8, #0x30]
100b32c38:     	mov	x0, x25
100b32c3c:     	blr	x8
100b32c40:     	ldr	q0, [sp, #0x50]
100b32c44:     	stur	q0, [x29, #-0xa0]
100b32c48:     	ldr	x8, [sp, #0x60]
100b32c4c:     	stur	x8, [x29, #-0x90]
100b32c50:     	ldr	x8, [x28]
100b32c54:     	subs	x8, x8, #0x1
100b32c58:     	str	x8, [x28]
100b32c5c:     	b.eq	0x100b32d40 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x8c4>
100b32c60:     	ldr	x8, [x27]
100b32c64:     	subs	x8, x8, #0x1
100b32c68:     	str	x8, [x27]
100b32c6c:     	b.eq	0x100b32d60 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x8e4>
100b32c70:     	ldr	x8, [x19]
100b32c74:     	subs	x8, x8, #0x1
100b32c78:     	str	x8, [x19]
100b32c7c:     	b.eq	0x100b32d80 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x904>
100b32c80:     	ldur	x8, [x29, #-0x90]
100b32c84:     	ldp	x0, x20, [x22, #0x60]
100b32c88:     	ldr	x19, [x22, #0x70]
100b32c8c:     	ldur	q0, [x29, #-0xa0]
100b32c90:     	str	q0, [x22, #0x60]
100b32c94:     	str	x8, [x22, #0x70]
100b32c98:     	cbz	x0, 0x100b32cb8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x83c>
100b32c9c:     	ldr	x8, [x0]
100b32ca0:     	subs	x8, x8, #0x1
100b32ca4:     	str	x8, [x0]
100b32ca8:     	b.ne	0x100b32cb8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x83c>
100b32cac:     	ldr	x8, [x0, #0x8]
100b32cb0:     	ldr	x8, [x8, #0x30]
100b32cb4:     	blr	x8
100b32cb8:     	cbz	x20, 0x100b32cdc <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x860>
100b32cbc:     	ldr	x8, [x20]
100b32cc0:     	subs	x8, x8, #0x1
100b32cc4:     	str	x8, [x20]
100b32cc8:     	b.ne	0x100b32cdc <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x860>
100b32ccc:     	ldr	x8, [x20, #0x8]
100b32cd0:     	ldr	x8, [x8, #0x30]
100b32cd4:     	mov	x0, x20
100b32cd8:     	blr	x8
100b32cdc:     	mov	x26, #0x0               ; =0
100b32ce0:     	cbz	x19, 0x100b32d04 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x888>
100b32ce4:     	ldr	x8, [x19]
100b32ce8:     	subs	x8, x8, #0x1
100b32cec:     	str	x8, [x19]
100b32cf0:     	b.ne	0x100b32d04 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x888>
100b32cf4:     	ldr	x8, [x19, #0x8]
100b32cf8:     	ldr	x8, [x8, #0x30]
100b32cfc:     	mov	x0, x19
100b32d00:     	blr	x8
100b32d04:     	ldur	x8, [x29, #-0x60]
100b32d08:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b32d0c:     	ldr	x9, [x9, #0x10]
100b32d10:     	ldr	x9, [x9]
100b32d14:     	cmp	x9, x8
100b32d18:     	b.ne	0x100b33420 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xfa4>
100b32d1c:     	mov	x0, x26
100b32d20:     	ldp	x29, x30, [sp, #0x150]
100b32d24:     	ldp	x20, x19, [sp, #0x140]
100b32d28:     	ldp	x22, x21, [sp, #0x130]
100b32d2c:     	ldp	x24, x23, [sp, #0x120]
100b32d30:     	ldp	x26, x25, [sp, #0x110]
100b32d34:     	ldp	x28, x27, [sp, #0x100]
100b32d38:     	add	sp, sp, #0x160
100b32d3c:     	ret
100b32d40:     	ldr	x8, [x28, #0x8]
100b32d44:     	ldr	x8, [x8, #0x30]
100b32d48:     	mov	x0, x28
100b32d4c:     	blr	x8
100b32d50:     	ldr	x8, [x27]
100b32d54:     	subs	x8, x8, #0x1
100b32d58:     	str	x8, [x27]
100b32d5c:     	b.ne	0x100b32c70 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x7f4>
100b32d60:     	ldr	x8, [x27, #0x8]
100b32d64:     	ldr	x8, [x8, #0x30]
100b32d68:     	mov	x0, x27
100b32d6c:     	blr	x8
100b32d70:     	ldr	x8, [x19]
100b32d74:     	subs	x8, x8, #0x1
100b32d78:     	str	x8, [x19]
100b32d7c:     	b.ne	0x100b32c80 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x804>
100b32d80:     	ldr	x8, [x19, #0x8]
100b32d84:     	ldr	x8, [x8, #0x30]
100b32d88:     	mov	x0, x19
100b32d8c:     	blr	x8
100b32d90:     	b	0x100b32c80 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x804>
100b32d94:     	ldr	x8, [x0, #0x8]
100b32d98:     	ldr	x8, [x8, #0x30]
100b32d9c:     	blr	x8
100b32da0:     	ldr	x8, [x23]
100b32da4:     	subs	x8, x8, #0x1
100b32da8:     	str	x8, [x23]
100b32dac:     	b.ne	0x100b32c00 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x784>
100b32db0:     	b	0x100b32bf0 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x774>
100b32db4:     	ldr	x8, [x28, #0x8]
100b32db8:     	ldr	x8, [x8, #0x30]
100b32dbc:     	mov	x0, x28
100b32dc0:     	blr	x8
100b32dc4:     	ldr	x8, [x27]
100b32dc8:     	subs	x8, x8, #0x1
100b32dcc:     	str	x8, [x27]
100b32dd0:     	b.ne	0x100b32a30 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x5b4>
100b32dd4:     	ldr	x8, [x27, #0x8]
100b32dd8:     	ldr	x8, [x8, #0x30]
100b32ddc:     	mov	x0, x27
100b32de0:     	blr	x8
100b32de4:     	b	0x100b32a30 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x5b4>
100b32de8:     	ldr	x8, [x8, #0x68]
100b32dec:     	cbz	x8, 0x100b32e14 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x998>
100b32df0:     	ldr	x8, [x8]
100b32df4:     	cbz	x8, 0x100b32e14 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x998>
100b32df8:     	mov	x20, x0
100b32dfc:     	mov	x0, x27
100b32e00:     	blr	x8
100b32e04:     	mov	x8, x0
100b32e08:     	cmp	x0, #0x0
100b32e0c:     	mov	x0, x20
100b32e10:     	b.le	0x100b33148 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xccc>
100b32e14:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b32e18:     	ldr	x20, [x20, #0x3a0]
100b32e1c:     	cmp	x19, x0
100b32e20:     	b.eq	0x100b332f4 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xe78>
100b32e24:     	cmp	x19, x21
100b32e28:     	adrp	x21, 0x102613000 <_mod_consts+0x22d0>
100b32e2c:     	b.eq	0x100b32ed0 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xa54>
100b32e30:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b32e34:     	ldr	x8, [x8, #0x388]
100b32e38:     	cmp	x19, x8
100b32e3c:     	b.eq	0x100b32ed0 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xa54>
100b32e40:     	ldr	x8, [x19, #0x8]
100b32e44:     	ldr	x9, [x8, #0x60]
100b32e48:     	cbz	x9, 0x100b32e70 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x9f4>
100b32e4c:     	ldr	x9, [x9, #0x48]
100b32e50:     	cbz	x9, 0x100b32e70 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x9f4>
100b32e54:     	mov	x0, x19
100b32e58:     	blr	x9
100b32e5c:     	sxtw	x8, w0
100b32e60:     	mov	x0, x19
100b32e64:     	cmp	x8, #0x0
100b32e68:     	b.gt	0x100b32ed8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xa5c>
100b32e6c:     	b	0x100b32ecc <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xa50>
100b32e70:     	ldr	x9, [x8, #0x70]
100b32e74:     	cbz	x9, 0x100b32e9c <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xa20>
100b32e78:     	ldr	x9, [x9]
100b32e7c:     	cbz	x9, 0x100b32e9c <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xa20>
100b32e80:     	mov	x0, x19
100b32e84:     	blr	x9
100b32e88:     	mov	x8, x0
100b32e8c:     	mov	x0, x19
100b32e90:     	cmp	x8, #0x0
100b32e94:     	b.gt	0x100b32ed8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xa5c>
100b32e98:     	b	0x100b32ecc <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xa50>
100b32e9c:     	ldr	x8, [x8, #0x68]
100b32ea0:     	mov	x0, x19
100b32ea4:     	cbz	x8, 0x100b32ed8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xa5c>
100b32ea8:     	ldr	x8, [x8]
100b32eac:     	mov	x0, x19
100b32eb0:     	cbz	x8, 0x100b32ed8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xa5c>
100b32eb4:     	mov	x0, x19
100b32eb8:     	blr	x8
100b32ebc:     	mov	x8, x0
100b32ec0:     	mov	x0, x19
100b32ec4:     	cmp	x8, #0x0
100b32ec8:     	b.gt	0x100b32ed8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xa5c>
100b32ecc:     	cbnz	x8, 0x100b33300 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xe84>
100b32ed0:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b32ed4:     	ldr	x0, [x8, #0xeb0]
100b32ed8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b32edc:     	cbz	x0, 0x100b33300 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xe84>
100b32ee0:     	mov	x26, x0
100b32ee4:     	mov	w8, #0x4c               ; =76
100b32ee8:     	str	w8, [x23, #0x28]
100b32eec:     	stp	x20, x0, [x29, #-0x80]
100b32ef0:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b32ef4:     	ldr	x3, [x8, #0xeb8]
100b32ef8:     	sub	x2, x29, #0x80
100b32efc:     	mov	x0, x22
100b32f00:     	mov	x1, x25
100b32f04:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100b32f08:     	mov	x24, x0
100b32f0c:     	ldr	x8, [x25]
100b32f10:     	subs	x8, x8, #0x1
100b32f14:     	str	x8, [x25]
100b32f18:     	b.eq	0x100b330c4 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xc48>
100b32f1c:     	str	x27, [sp, #0x30]
100b32f20:     	ldr	x8, [x26]
100b32f24:     	subs	x8, x8, #0x1
100b32f28:     	str	x8, [x26]
100b32f2c:     	b.eq	0x100b330e8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xc6c>
100b32f30:     	mov	x25, x24
100b32f34:     	cbz	x24, 0x100b33100 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xc84>
100b32f38:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b32f3c:     	ldr	x2, [x8, #0xec0]
100b32f40:     	mov	x0, x22
100b32f44:     	mov	x1, x28
100b32f48:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b32f4c:     	cbz	x0, 0x100b33124 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xca8>
100b32f50:     	mov	x27, x0
100b32f54:     	adrp	x21, 0x102613000 <_mod_consts+0x22d0>
100b32f58:     	add	x21, x21, #0xdb8
100b32f5c:     	ldr	x20, [x21, #0x110]
100b32f60:     	mov	w0, #0x3                ; =3
100b32f64:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100b32f68:     	mov	x26, x25
100b32f6c:     	mov	x25, x0
100b32f70:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b32f74:     	ldr	x2, [x2, #0x3a0]
100b32f78:     	mov	x1, x20
100b32f7c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b32f80:     	ldr	x1, [x21, #0x118]
100b32f84:     	mov	x0, x25
100b32f88:     	mov	x2, x26
100b32f8c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b32f90:     	ldr	x26, [x21, #0x60]
100b32f94:     	ldr	x2, [x21]
100b32f98:     	mov	x0, x22
100b32f9c:     	mov	x1, x28
100b32fa0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b32fa4:     	cbz	x0, 0x100b331f0 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xd74>
100b32fa8:     	mov	x20, x0
100b32fac:     	mov	x21, x19
100b32fb0:     	mov	x19, x28
100b32fb4:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b32fb8:     	ldr	x2, [x8, #0xed8]
100b32fbc:     	mov	x0, x22
100b32fc0:     	mov	x1, x20
100b32fc4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b32fc8:     	mov	x28, x0
100b32fcc:     	ldr	x8, [x20]
100b32fd0:     	subs	x8, x8, #0x1
100b32fd4:     	str	x8, [x20]
100b32fd8:     	b.ne	0x100b32fec <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xb70>
100b32fdc:     	ldr	x8, [x20, #0x8]
100b32fe0:     	ldr	x8, [x8, #0x30]
100b32fe4:     	mov	x0, x20
100b32fe8:     	blr	x8
100b32fec:     	cbz	x28, 0x100b332d0 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xe54>
100b32ff0:     	mov	x20, x26
100b32ff4:     	mov	w8, #0x54               ; =84
100b32ff8:     	str	w8, [x23, #0x28]
100b32ffc:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b33000:     	add	x8, x8, #0xee0
100b33004:     	ldp	x9, x3, [x8]
100b33008:     	add	x2, x9, #0x18
100b3300c:     	mov	x0, x22
100b33010:     	mov	x1, x28
100b33014:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100b33018:     	mov	x26, x0
100b3301c:     	ldr	x8, [x28]
100b33020:     	subs	x8, x8, #0x1
100b33024:     	str	x8, [x28]
100b33028:     	b.ne	0x100b3303c <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xbc0>
100b3302c:     	ldr	x8, [x28, #0x8]
100b33030:     	ldr	x8, [x8, #0x30]
100b33034:     	mov	x0, x28
100b33038:     	blr	x8
100b3303c:     	mov	x28, x19
100b33040:     	cbz	x26, 0x100b33344 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xec8>
100b33044:     	mov	x0, x25
100b33048:     	mov	x1, x20
100b3304c:     	mov	x2, x26
100b33050:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b33054:     	ldr	x8, [x26]
100b33058:     	subs	x8, x8, #0x1
100b3305c:     	str	x8, [x26]
100b33060:     	mov	x19, x21
100b33064:     	b.ne	0x100b33078 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xbfc>
100b33068:     	ldr	x8, [x26, #0x8]
100b3306c:     	ldr	x8, [x8, #0x30]
100b33070:     	mov	x0, x26
100b33074:     	blr	x8
100b33078:     	mov	w8, #0x50               ; =80
100b3307c:     	str	w8, [x23, #0x28]
100b33080:     	mov	x0, x22
100b33084:     	mov	x1, x27
100b33088:     	mov	x2, x25
100b3308c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b33090:     	mov	x26, x0
100b33094:     	ldr	x8, [x27]
100b33098:     	subs	x8, x8, #0x1
100b3309c:     	str	x8, [x27]
100b330a0:     	adrp	x21, 0x102613000 <_mod_consts+0x22d0>
100b330a4:     	b.eq	0x100b333b8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xf3c>
100b330a8:     	ldr	x8, [x25]
100b330ac:     	subs	x8, x8, #0x1
100b330b0:     	str	x8, [x25]
100b330b4:     	b.eq	0x100b333d8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xf5c>
100b330b8:     	ldr	x27, [sp, #0x30]
100b330bc:     	cbnz	x26, 0x100b33204 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xd88>
100b330c0:     	b	0x100b333f0 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xf74>
100b330c4:     	ldr	x8, [x25, #0x8]
100b330c8:     	ldr	x8, [x8, #0x30]
100b330cc:     	mov	x0, x25
100b330d0:     	blr	x8
100b330d4:     	str	x27, [sp, #0x30]
100b330d8:     	ldr	x8, [x26]
100b330dc:     	subs	x8, x8, #0x1
100b330e0:     	str	x8, [x26]
100b330e4:     	b.ne	0x100b32f30 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xab4>
100b330e8:     	ldr	x8, [x26, #0x8]
100b330ec:     	ldr	x8, [x8, #0x30]
100b330f0:     	mov	x0, x26
100b330f4:     	blr	x8
100b330f8:     	mov	x25, x24
100b330fc:     	cbnz	x24, 0x100b32f38 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xabc>
100b33100:     	ldr	q0, [x22, #0x60]
100b33104:     	stur	q0, [x29, #-0xa0]
100b33108:     	ldr	x8, [x22, #0x70]
100b3310c:     	stur	x8, [x29, #-0x90]
100b33110:     	stp	xzr, xzr, [x22, #0x68]
100b33114:     	str	xzr, [x22, #0x60]
100b33118:     	mov	w1, #0x4c               ; =76
100b3311c:     	ldr	x27, [sp, #0x30]
100b33120:     	b	0x100b3260c <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x190>
100b33124:     	ldr	q0, [x22, #0x60]
100b33128:     	stur	q0, [x29, #-0xa0]
100b3312c:     	ldr	x8, [x22, #0x70]
100b33130:     	stur	x8, [x29, #-0x90]
100b33134:     	stp	xzr, xzr, [x22, #0x68]
100b33138:     	str	xzr, [x22, #0x60]
100b3313c:     	mov	w1, #0x50               ; =80
100b33140:     	ldr	x27, [sp, #0x30]
100b33144:     	b	0x100b3260c <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x190>
100b33148:     	cbz	x8, 0x100b332e4 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xe68>
100b3314c:     	ldr	q0, [x22, #0x60]
100b33150:     	stur	q0, [x29, #-0xa0]
100b33154:     	ldr	x8, [x22, #0x70]
100b33158:     	stur	x8, [x29, #-0x90]
100b3315c:     	stp	xzr, xzr, [x22, #0x68]
100b33160:     	str	xzr, [x22, #0x60]
100b33164:     	ldr	x8, [x25]
100b33168:     	subs	x8, x8, #0x1
100b3316c:     	str	x8, [x25]
100b33170:     	b.ne	0x100b33184 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xd08>
100b33174:     	ldr	x8, [x25, #0x8]
100b33178:     	ldr	x8, [x8, #0x30]
100b3317c:     	mov	x0, x25
100b33180:     	blr	x8
100b33184:     	mov	x25, #0x0               ; =0
100b33188:     	mov	w1, #0x4d               ; =77
100b3318c:     	adrp	x21, 0x102613000 <_mod_consts+0x22d0>
100b33190:     	b	0x100b3260c <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x190>
100b33194:     	ldr	x8, [x28, #0x8]
100b33198:     	ldr	x8, [x8, #0x30]
100b3319c:     	mov	x0, x28
100b331a0:     	blr	x8
100b331a4:     	ldr	x8, [x27]
100b331a8:     	subs	x8, x8, #0x1
100b331ac:     	str	x8, [x27]
100b331b0:     	b.ne	0x100b32828 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x3ac>
100b331b4:     	ldr	x8, [x27, #0x8]
100b331b8:     	ldr	x8, [x8, #0x30]
100b331bc:     	mov	x0, x27
100b331c0:     	blr	x8
100b331c4:     	ldr	x28, [sp, #0x48]
100b331c8:     	cbnz	x26, 0x100b32830 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x3b4>
100b331cc:     	ldr	q0, [x22, #0x60]
100b331d0:     	stur	q0, [x29, #-0xa0]
100b331d4:     	ldr	x8, [x22, #0x70]
100b331d8:     	stur	x8, [x29, #-0x90]
100b331dc:     	stp	xzr, xzr, [x22, #0x68]
100b331e0:     	str	xzr, [x22, #0x60]
100b331e4:     	mov	w26, #0x58              ; =88
100b331e8:     	ldr	x27, [sp, #0x30]
100b331ec:     	b	0x100b32a38 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x5bc>
100b331f0:     	mov	x8, x22
100b331f4:     	ldr	x9, [x8, #0x60]!
100b331f8:     	stur	x9, [x29, #-0xa0]
100b331fc:     	b	0x100b33354 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xed8>
100b33200:     	ldr	x24, [sp, #0x38]
100b33204:     	ldr	x8, [x22, #0x38]
100b33208:     	ldr	x9, [x8, #0x8]
100b3320c:     	ldp	x22, x9, [x9, #0x28]
100b33210:     	str	x9, [x8, #0x8]
100b33214:     	mov	w8, #-0x1               ; =-1
100b33218:     	str	w8, [x22, #0x40]
100b3321c:     	ldr	x0, [x22, #0x10]
100b33220:     	cbz	x0, 0x100b33244 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xdc8>
100b33224:     	str	xzr, [x22, #0x10]
100b33228:     	ldr	x8, [x0]
100b3322c:     	subs	x8, x8, #0x1
100b33230:     	str	x8, [x0]
100b33234:     	b.ne	0x100b33244 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xdc8>
100b33238:     	ldr	x8, [x0, #0x8]
100b3323c:     	ldr	x8, [x8, #0x30]
100b33240:     	blr	x8
100b33244:     	ldr	x8, [x22]
100b33248:     	subs	x8, x8, #0x1
100b3324c:     	str	x8, [x22]
100b33250:     	b.ne	0x100b33264 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xde8>
100b33254:     	ldr	x8, [x22, #0x8]
100b33258:     	ldr	x8, [x8, #0x30]
100b3325c:     	mov	x0, x22
100b33260:     	blr	x8
100b33264:     	str	xzr, [x22, #0x88]
100b33268:     	cbz	x24, 0x100b3328c <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xe10>
100b3326c:     	ldr	x8, [x24]
100b33270:     	subs	x8, x8, #0x1
100b33274:     	str	x8, [x24]
100b33278:     	b.ne	0x100b3328c <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xe10>
100b3327c:     	ldr	x8, [x24, #0x8]
100b33280:     	ldr	x8, [x8, #0x30]
100b33284:     	mov	x0, x24
100b33288:     	blr	x8
100b3328c:     	ldr	x8, [x28]
100b33290:     	subs	x8, x8, #0x1
100b33294:     	str	x8, [x28]
100b33298:     	b.ne	0x100b332ac <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xe30>
100b3329c:     	ldr	x8, [x28, #0x8]
100b332a0:     	ldr	x8, [x8, #0x30]
100b332a4:     	mov	x0, x28
100b332a8:     	blr	x8
100b332ac:     	ldr	x8, [x27]
100b332b0:     	subs	x8, x8, #0x1
100b332b4:     	str	x8, [x27]
100b332b8:     	b.ne	0x100b32ce4 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x868>
100b332bc:     	ldr	x8, [x27, #0x8]
100b332c0:     	ldr	x8, [x8, #0x30]
100b332c4:     	mov	x0, x27
100b332c8:     	blr	x8
100b332cc:     	b	0x100b32ce4 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x868>
100b332d0:     	mov	x8, x22
100b332d4:     	ldr	x9, [x8, #0x60]!
100b332d8:     	stur	x9, [x29, #-0xa0]
100b332dc:     	mov	x28, x19
100b332e0:     	b	0x100b33350 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xed4>
100b332e4:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b332e8:     	ldr	x20, [x20, #0x380]
100b332ec:     	cmp	x19, x0
100b332f0:     	b.ne	0x100b32e24 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x9a8>
100b332f4:     	adrp	x21, 0x102613000 <_mod_consts+0x22d0>
100b332f8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b332fc:     	cbnz	x0, 0x100b32ee0 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xa64>
100b33300:     	ldr	q0, [x22, #0x60]
100b33304:     	stur	q0, [x29, #-0xa0]
100b33308:     	ldr	x8, [x22, #0x70]
100b3330c:     	stur	x8, [x29, #-0x90]
100b33310:     	stp	xzr, xzr, [x22, #0x68]
100b33314:     	str	xzr, [x22, #0x60]
100b33318:     	ldr	x8, [x25]
100b3331c:     	subs	x8, x8, #0x1
100b33320:     	str	x8, [x25]
100b33324:     	b.ne	0x100b33338 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xebc>
100b33328:     	ldr	x8, [x25, #0x8]
100b3332c:     	ldr	x8, [x8, #0x30]
100b33330:     	mov	x0, x25
100b33334:     	blr	x8
100b33338:     	mov	x25, #0x0               ; =0
100b3333c:     	mov	w1, #0x4e               ; =78
100b33340:     	b	0x100b3260c <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x190>
100b33344:     	mov	x8, x22
100b33348:     	ldr	x9, [x8, #0x60]!
100b3334c:     	stur	x9, [x29, #-0xa0]
100b33350:     	mov	x19, x21
100b33354:     	ldp	x9, x10, [x22, #0x68]
100b33358:     	stp	x9, x10, [x29, #-0x98]
100b3335c:     	stp	xzr, xzr, [x8, #0x8]
100b33360:     	str	xzr, [x8]
100b33364:     	ldr	x8, [x27]
100b33368:     	subs	x8, x8, #0x1
100b3336c:     	str	x8, [x27]
100b33370:     	adrp	x21, 0x102613000 <_mod_consts+0x22d0>
100b33374:     	b.ne	0x100b33388 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xf0c>
100b33378:     	ldr	x8, [x27, #0x8]
100b3337c:     	ldr	x8, [x8, #0x30]
100b33380:     	mov	x0, x27
100b33384:     	blr	x8
100b33388:     	ldr	x8, [x25]
100b3338c:     	subs	x8, x8, #0x1
100b33390:     	str	x8, [x25]
100b33394:     	b.ne	0x100b333a8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xf2c>
100b33398:     	ldr	x8, [x25, #0x8]
100b3339c:     	ldr	x8, [x8, #0x30]
100b333a0:     	mov	x0, x25
100b333a4:     	blr	x8
100b333a8:     	mov	w1, #0x54               ; =84
100b333ac:     	ldr	x27, [sp, #0x30]
100b333b0:     	mov	x25, x24
100b333b4:     	b	0x100b3260c <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x190>
100b333b8:     	ldr	x8, [x27, #0x8]
100b333bc:     	ldr	x8, [x8, #0x30]
100b333c0:     	mov	x0, x27
100b333c4:     	blr	x8
100b333c8:     	ldr	x8, [x25]
100b333cc:     	subs	x8, x8, #0x1
100b333d0:     	str	x8, [x25]
100b333d4:     	b.ne	0x100b330b8 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xc3c>
100b333d8:     	ldr	x8, [x25, #0x8]
100b333dc:     	ldr	x8, [x8, #0x30]
100b333e0:     	mov	x0, x25
100b333e4:     	blr	x8
100b333e8:     	ldr	x27, [sp, #0x30]
100b333ec:     	cbnz	x26, 0x100b33204 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xd88>
100b333f0:     	ldr	q0, [x22, #0x60]
100b333f4:     	stur	q0, [x29, #-0xa0]
100b333f8:     	ldr	x8, [x22, #0x70]
100b333fc:     	stur	x8, [x29, #-0x90]
100b33400:     	stp	xzr, xzr, [x22, #0x68]
100b33404:     	str	xzr, [x22, #0x60]
100b33408:     	mov	w1, #0x50               ; =80
100b3340c:     	b	0x100b333b0 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0xf34>
100b33410:     	mov	w26, #0x4b              ; =75
100b33414:     	ldur	x8, [x29, #-0x90]
100b33418:     	cbnz	x8, 0x100b328a4 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x428>
100b3341c:     	b	0x100b32a88 <_impl_backend$services$dreamina_route_service$$$function__9__start_login_response+0x60c>
100b33420:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100b33424 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response>:
100b33424:     	sub	sp, sp, #0x160
100b33428:     	stp	x28, x27, [sp, #0x100]
100b3342c:     	stp	x26, x25, [sp, #0x110]
100b33430:     	stp	x24, x23, [sp, #0x120]
100b33434:     	stp	x22, x21, [sp, #0x130]
100b33438:     	stp	x20, x19, [sp, #0x140]
100b3343c:     	stp	x29, x30, [sp, #0x150]
100b33440:     	add	x29, sp, #0x150
100b33444:     	mov	x21, x0
100b33448:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3344c:     	ldr	x8, [x8, #0x10]
100b33450:     	ldr	x8, [x8]
100b33454:     	stur	x8, [x29, #-0x60]
100b33458:     	ldp	x27, x19, [x2]
100b3345c:     	stp	xzr, xzr, [x29, #-0xa0]
100b33460:     	stur	xzr, [x29, #-0x90]
100b33464:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b33468:     	ldr	x24, [x28, #0xd88]
100b3346c:     	cbz	x24, 0x100b334ac <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x88>
100b33470:     	ldr	x8, [x24]
100b33474:     	cmp	x8, #0x2
100b33478:     	b.lt	0x100b33488 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x64>
100b3347c:     	sub	x8, x8, #0x1
100b33480:     	str	x8, [x24]
100b33484:     	b	0x100b334ac <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x88>
100b33488:     	ldr	x9, [x24, #0x10]
100b3348c:     	cbz	x9, 0x100b334d4 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xb0>
100b33490:     	subs	x8, x8, #0x1
100b33494:     	str	x8, [x24]
100b33498:     	b.ne	0x100b334ac <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x88>
100b3349c:     	ldr	x8, [x24, #0x8]
100b334a0:     	ldr	x8, [x8, #0x30]
100b334a4:     	mov	x0, x24
100b334a8:     	blr	x8
100b334ac:     	adrp	x22, 0x102613000 <_mod_consts+0x22d0>
100b334b0:     	add	x22, x22, #0xcc8
100b334b4:     	ldr	x1, [x22]
100b334b8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100b334bc:     	ldr	x2, [x8, #0xc40]
100b334c0:     	mov	x0, x21
100b334c4:     	mov	w3, #0x28               ; =40
100b334c8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100b334cc:     	mov	x24, x0
100b334d0:     	str	x0, [x22, #0xc0]
100b334d4:     	ldr	x9, [x21, #0x38]
100b334d8:     	add	x10, x24, #0x58
100b334dc:     	ldr	x8, [x9, #0x8]
100b334e0:     	str	x8, [x24, #0x88]
100b334e4:     	str	x10, [x9, #0x8]
100b334e8:     	cbz	x8, 0x100b33534 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x110>
100b334ec:     	ldrb	w9, [x8, #0x45]
100b334f0:     	cmp	w9, #0x1
100b334f4:     	b.eq	0x100b33514 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xf0>
100b334f8:     	ldr	x9, [x8, #0x38]
100b334fc:     	ldr	x10, [x8, #0x20]
100b33500:     	ldrsw	x11, [x10, #0xa8]
100b33504:     	add	x10, x10, x11, lsl #1
100b33508:     	add	x10, x10, #0xb8
100b3350c:     	cmp	x9, x10
100b33510:     	b.lo	0x100b33534 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x110>
100b33514:     	ldr	x9, [x24, #0x80]
100b33518:     	cbz	x9, 0x100b33534 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x110>
100b3351c:     	ldr	x8, [x8, #0x28]
100b33520:     	str	x8, [x9, #0x10]
100b33524:     	cbz	x8, 0x100b33534 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x110>
100b33528:     	ldr	x9, [x8]
100b3352c:     	add	x9, x9, #0x1
100b33530:     	str	x9, [x8]
100b33534:     	str	wzr, [x24, #0x40]
100b33538:     	ldr	x8, [x24]
100b3353c:     	add	x8, x8, #0x1
100b33540:     	str	x8, [x24]
100b33544:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b33548:     	add	x25, x25, #0xf78
100b3354c:     	ldr	x2, [x25, #0x160]
100b33550:     	mov	x0, x21
100b33554:     	mov	x1, x19
100b33558:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3355c:     	mov	x23, x0
100b33560:     	cbz	x0, 0x100b33600 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x1dc>
100b33564:     	mov	w8, #0x61               ; =97
100b33568:     	str	w8, [x24, #0x28]
100b3356c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b33570:     	ldr	x2, [x8, #0xef8]
100b33574:     	mov	x0, x21
100b33578:     	mov	x1, x23
100b3357c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100b33580:     	mov	x22, x0
100b33584:     	ldr	x8, [x23]
100b33588:     	subs	x8, x8, #0x1
100b3358c:     	str	x8, [x23]
100b33590:     	b.eq	0x100b33608 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x1e4>
100b33594:     	cbz	x22, 0x100b3361c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x1f8>
100b33598:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3359c:     	ldr	x23, [x23, #0x388]
100b335a0:     	cmp	x22, x23
100b335a4:     	b.eq	0x100b33670 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x24c>
100b335a8:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b335ac:     	ldr	x2, [x8, #0xdb8]
100b335b0:     	mov	x0, x21
100b335b4:     	mov	x1, x27
100b335b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b335bc:     	cbz	x0, 0x100b336f0 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x2cc>
100b335c0:     	mov	x25, x0
100b335c4:     	mov	w8, #0x65               ; =101
100b335c8:     	str	w8, [x24, #0x28]
100b335cc:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b335d0:     	ldr	x2, [x8, #0xf08]
100b335d4:     	mov	x0, x21
100b335d8:     	mov	x1, x25
100b335dc:     	mov	x3, x22
100b335e0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100b335e4:     	mov	x23, x0
100b335e8:     	ldr	x8, [x25]
100b335ec:     	subs	x8, x8, #0x1
100b335f0:     	str	x8, [x25]
100b335f4:     	b.eq	0x100b33744 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x320>
100b335f8:     	cbnz	x23, 0x100b33758 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x334>
100b335fc:     	b	0x100b336f4 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x2d0>
100b33600:     	mov	x22, #0x0               ; =0
100b33604:     	b	0x100b33620 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x1fc>
100b33608:     	ldr	x8, [x23, #0x8]
100b3360c:     	ldr	x8, [x8, #0x30]
100b33610:     	mov	x0, x23
100b33614:     	blr	x8
100b33618:     	cbnz	x22, 0x100b33598 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x174>
100b3361c:     	mov	x23, #0x0               ; =0
100b33620:     	ldr	q0, [x21, #0x60]
100b33624:     	stur	q0, [x29, #-0xa0]
100b33628:     	ldr	x25, [x21, #0x70]
100b3362c:     	stur	x25, [x29, #-0x90]
100b33630:     	stp	xzr, xzr, [x21, #0x68]
100b33634:     	str	xzr, [x21, #0x60]
100b33638:     	mov	w1, #0x61               ; =97
100b3363c:     	cbz	x25, 0x100b34268 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xe44>
100b33640:     	ldr	x8, [x25, #0x18]
100b33644:     	cmp	x8, x24
100b33648:     	b.eq	0x100b342a4 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xe80>
100b3364c:     	mov	x0, x24
100b33650:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b33654:     	str	x25, [x0, #0x10]
100b33658:     	ldr	x8, [x25]
100b3365c:     	add	x8, x8, #0x1
100b33660:     	str	x8, [x25]
100b33664:     	ldur	x8, [x29, #-0x90]
100b33668:     	cbnz	x8, 0x100b34278 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xe54>
100b3366c:     	b	0x100b342a0 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xe7c>
100b33670:     	ldr	x2, [x25, #0x160]
100b33674:     	mov	x0, x21
100b33678:     	mov	x1, x19
100b3367c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b33680:     	cbz	x0, 0x100b33714 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x2f0>
100b33684:     	mov	x25, x0
100b33688:     	mov	w8, #0x63               ; =99
100b3368c:     	str	w8, [x24, #0x28]
100b33690:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b33694:     	ldr	x2, [x8, #0xf00]
100b33698:     	mov	x0, x21
100b3369c:     	mov	x1, x25
100b336a0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100b336a4:     	mov	x22, x0
100b336a8:     	ldr	x8, [x25]
100b336ac:     	subs	x8, x8, #0x1
100b336b0:     	str	x8, [x25]
100b336b4:     	b.ne	0x100b336c8 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x2a4>
100b336b8:     	ldr	x8, [x25, #0x8]
100b336bc:     	ldr	x8, [x8, #0x30]
100b336c0:     	mov	x0, x25
100b336c4:     	blr	x8
100b336c8:     	cbz	x22, 0x100b33714 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x2f0>
100b336cc:     	ldr	x8, [x23]
100b336d0:     	subs	x8, x8, #0x1
100b336d4:     	str	x8, [x23]
100b336d8:     	b.ne	0x100b335a8 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x184>
100b336dc:     	ldr	x8, [x23, #0x8]
100b336e0:     	ldr	x8, [x8, #0x30]
100b336e4:     	mov	x0, x23
100b336e8:     	blr	x8
100b336ec:     	b	0x100b335a8 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x184>
100b336f0:     	mov	x23, #0x0               ; =0
100b336f4:     	ldr	q0, [x21, #0x60]
100b336f8:     	stur	q0, [x29, #-0xa0]
100b336fc:     	ldr	x8, [x21, #0x70]
100b33700:     	stur	x8, [x29, #-0x90]
100b33704:     	stp	xzr, xzr, [x21, #0x68]
100b33708:     	str	xzr, [x21, #0x60]
100b3370c:     	mov	w1, #0x65               ; =101
100b33710:     	b	0x100b33920 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x4fc>
100b33714:     	mov	x23, #0x0               ; =0
100b33718:     	ldr	q0, [x21, #0x60]
100b3371c:     	stur	q0, [x29, #-0xa0]
100b33720:     	ldr	x25, [x21, #0x70]
100b33724:     	stur	x25, [x29, #-0x90]
100b33728:     	stp	xzr, xzr, [x21, #0x68]
100b3372c:     	str	xzr, [x21, #0x60]
100b33730:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b33734:     	ldr	x22, [x22, #0x388]
100b33738:     	mov	w1, #0x63               ; =99
100b3373c:     	cbnz	x25, 0x100b33640 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x21c>
100b33740:     	b	0x100b34268 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xe44>
100b33744:     	ldr	x8, [x25, #0x8]
100b33748:     	ldr	x8, [x8, #0x30]
100b3374c:     	mov	x0, x25
100b33750:     	blr	x8
100b33754:     	cbz	x23, 0x100b336f4 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x2d0>
100b33758:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3375c:     	ldr	x2, [x8, #0xec0]
100b33760:     	mov	x0, x21
100b33764:     	mov	x1, x27
100b33768:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3376c:     	cbz	x0, 0x100b33904 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x4e0>
100b33770:     	mov	x25, x0
100b33774:     	mov	x20, x27
100b33778:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3377c:     	ldr	x1, [x8, #0xf10]
100b33780:     	mov	x0, x21
100b33784:     	bl	0x10240e0dc <_DICT_COPY>
100b33788:     	mov	x27, x0
100b3378c:     	mov	x0, x21
100b33790:     	mov	w1, #0x2                ; =2
100b33794:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100b33798:     	mov	x26, x0
100b3379c:     	str	x27, [x0, #0x18]
100b337a0:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b337a4:     	ldr	x1, [x1, #0x98]
100b337a8:     	mov	x0, x23
100b337ac:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100b337b0:     	cmn	w0, #0x1
100b337b4:     	b.eq	0x100b337c8 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x3a4>
100b337b8:     	cbnz	w0, 0x100b3381c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x3f8>
100b337bc:     	mov	x0, x21
100b337c0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100b337c4:     	b	0x100b3382c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x408>
100b337c8:     	ldr	q0, [x21, #0x60]
100b337cc:     	stur	q0, [x29, #-0xa0]
100b337d0:     	ldr	x8, [x21, #0x70]
100b337d4:     	stur	x8, [x29, #-0x90]
100b337d8:     	stp	xzr, xzr, [x21, #0x68]
100b337dc:     	str	xzr, [x21, #0x60]
100b337e0:     	ldr	x8, [x25]
100b337e4:     	subs	x8, x8, #0x1
100b337e8:     	str	x8, [x25]
100b337ec:     	b.ne	0x100b33800 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x3dc>
100b337f0:     	ldr	x8, [x25, #0x8]
100b337f4:     	ldr	x8, [x8, #0x30]
100b337f8:     	mov	x0, x25
100b337fc:     	blr	x8
100b33800:     	ldr	x8, [x26]
100b33804:     	subs	x8, x8, #0x1
100b33808:     	str	x8, [x26]
100b3380c:     	mov	x27, x20
100b33810:     	b.eq	0x100b34118 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xcf4>
100b33814:     	mov	w1, #0x69               ; =105
100b33818:     	b	0x100b33920 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x4fc>
100b3381c:     	ldr	x8, [x23]
100b33820:     	add	x8, x8, #0x1
100b33824:     	str	x8, [x23]
100b33828:     	mov	x0, x23
100b3382c:     	mov	x27, x20
100b33830:     	str	x0, [x26, #0x20]
100b33834:     	stur	x26, [x29, #-0x80]
100b33838:     	sub	x1, x29, #0x80
100b3383c:     	mov	x0, x21
100b33840:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
100b33844:     	cbz	x0, 0x100b3388c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x468>
100b33848:     	mov	x26, x0
100b3384c:     	mov	w8, #0x66               ; =102
100b33850:     	str	w8, [x24, #0x28]
100b33854:     	mov	x0, x21
100b33858:     	mov	x1, x25
100b3385c:     	mov	x2, x26
100b33860:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b33864:     	ldr	x8, [x25]
100b33868:     	subs	x8, x8, #0x1
100b3386c:     	str	x8, [x25]
100b33870:     	b.eq	0x100b338bc <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x498>
100b33874:     	ldr	x8, [x26]
100b33878:     	subs	x8, x8, #0x1
100b3387c:     	str	x8, [x26]
100b33880:     	b.eq	0x100b338e8 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x4c4>
100b33884:     	cbnz	x0, 0x100b33ff0 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xbcc>
100b33888:     	b	0x100b33904 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x4e0>
100b3388c:     	ldr	q0, [x21, #0x60]
100b33890:     	stur	q0, [x29, #-0xa0]
100b33894:     	ldr	x8, [x21, #0x70]
100b33898:     	stur	x8, [x29, #-0x90]
100b3389c:     	stp	xzr, xzr, [x21, #0x68]
100b338a0:     	str	xzr, [x21, #0x60]
100b338a4:     	ldr	x8, [x25]
100b338a8:     	subs	x8, x8, #0x1
100b338ac:     	str	x8, [x25]
100b338b0:     	b.eq	0x100b34130 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xd0c>
100b338b4:     	mov	w1, #0x67               ; =103
100b338b8:     	b	0x100b33920 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x4fc>
100b338bc:     	ldr	x8, [x25, #0x8]
100b338c0:     	ldr	x8, [x8, #0x30]
100b338c4:     	mov	x27, x0
100b338c8:     	mov	x0, x25
100b338cc:     	blr	x8
100b338d0:     	mov	x0, x27
100b338d4:     	mov	x27, x20
100b338d8:     	ldr	x8, [x26]
100b338dc:     	subs	x8, x8, #0x1
100b338e0:     	str	x8, [x26]
100b338e4:     	b.ne	0x100b33884 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x460>
100b338e8:     	ldr	x8, [x26, #0x8]
100b338ec:     	ldr	x8, [x8, #0x30]
100b338f0:     	mov	x25, x0
100b338f4:     	mov	x0, x26
100b338f8:     	blr	x8
100b338fc:     	mov	x0, x25
100b33900:     	cbnz	x25, 0x100b33ff0 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xbcc>
100b33904:     	ldr	q0, [x21, #0x60]
100b33908:     	stur	q0, [x29, #-0xa0]
100b3390c:     	ldr	x8, [x21, #0x70]
100b33910:     	stur	x8, [x29, #-0x90]
100b33914:     	stp	xzr, xzr, [x21, #0x68]
100b33918:     	str	xzr, [x21, #0x60]
100b3391c:     	mov	w1, #0x66               ; =102
100b33920:     	ldur	q0, [x29, #-0xa0]
100b33924:     	stur	q0, [x29, #-0x80]
100b33928:     	ldur	x8, [x29, #-0x90]
100b3392c:     	stur	x8, [x29, #-0x70]
100b33930:     	stp	xzr, xzr, [x29, #-0x98]
100b33934:     	stur	xzr, [x29, #-0xa0]
100b33938:     	ldr	x26, [x21, #0x140]
100b3393c:     	cbz	x26, 0x100b3394c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x528>
100b33940:     	ldr	x8, [x26]
100b33944:     	add	x8, x8, #0x1
100b33948:     	str	x8, [x26]
100b3394c:     	ldur	x25, [x29, #-0x70]
100b33950:     	mov	x0, x24
100b33954:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b33958:     	cbz	x25, 0x100b3396c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x548>
100b3395c:     	str	x25, [x0, #0x10]
100b33960:     	ldr	x8, [x25]
100b33964:     	add	x8, x8, #0x1
100b33968:     	str	x8, [x25]
100b3396c:     	ldur	x8, [x29, #-0x70]
100b33970:     	cbz	x8, 0x100b3399c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x578>
100b33974:     	ldr	x9, [x8]
100b33978:     	subs	x9, x9, #0x1
100b3397c:     	str	x9, [x8]
100b33980:     	b.ne	0x100b3399c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x578>
100b33984:     	ldr	x9, [x8, #0x8]
100b33988:     	ldr	x9, [x9, #0x30]
100b3398c:     	mov	x25, x0
100b33990:     	mov	x0, x8
100b33994:     	blr	x9
100b33998:     	mov	x0, x25
100b3399c:     	stur	x0, [x29, #-0x70]
100b339a0:     	sub	x1, x29, #0x80
100b339a4:     	mov	x0, x21
100b339a8:     	bl	0x100b320e4 <_PUBLISH_CURRENT_EXCEPTION>
100b339ac:     	ldr	x8, [x21, #0x140]
100b339b0:     	ldr	x1, [x8, #0x8]
100b339b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b339b8:     	ldr	x8, [x8, #0x1e8]
100b339bc:     	ldr	x2, [x8]
100b339c0:     	mov	x0, x21
100b339c4:     	bl	0x100b32224 <_EXCEPTION_MATCH_BOOL>
100b339c8:     	ldr	x20, [x21, #0x140]
100b339cc:     	cbz	w0, 0x100b33b50 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x72c>
100b339d0:     	ldr	x8, [x20]
100b339d4:     	add	x8, x8, #0x1
100b339d8:     	str	x8, [x20]
100b339dc:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b339e0:     	ldr	x2, [x8, #0xec0]
100b339e4:     	mov	x0, x21
100b339e8:     	str	x27, [sp, #0x48]
100b339ec:     	mov	x1, x27
100b339f0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b339f4:     	cbz	x0, 0x100b33dd0 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x9ac>
100b339f8:     	mov	x27, x0
100b339fc:     	str	x26, [sp, #0x40]
100b33a00:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b33a04:     	add	x28, x28, #0xe00
100b33a08:     	ldr	x25, [x28, #0xc8]
100b33a0c:     	mov	w0, #0x3                ; =3
100b33a10:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100b33a14:     	mov	x26, x0
100b33a18:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b33a1c:     	ldr	x2, [x2, #0x380]
100b33a20:     	mov	x1, x25
100b33a24:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b33a28:     	ldr	x28, [x28]
100b33a2c:     	str	x20, [sp, #0x38]
100b33a30:     	mov	x0, x20
100b33a34:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b33a38:     	cbz	x0, 0x100b33e04 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x9e0>
100b33a3c:     	mov	x25, x0
100b33a40:     	mov	x0, x26
100b33a44:     	mov	x1, x28
100b33a48:     	mov	x2, x25
100b33a4c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b33a50:     	ldr	x8, [x25]
100b33a54:     	subs	x8, x8, #0x1
100b33a58:     	str	x8, [x25]
100b33a5c:     	b.ne	0x100b33a70 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x64c>
100b33a60:     	ldr	x8, [x25, #0x8]
100b33a64:     	ldr	x8, [x8, #0x30]
100b33a68:     	mov	x0, x25
100b33a6c:     	blr	x8
100b33a70:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b33a74:     	add	x8, x8, #0xdb8
100b33a78:     	ldr	x20, [x8, #0x118]
100b33a7c:     	ldr	x2, [x8]
100b33a80:     	mov	x0, x21
100b33a84:     	ldr	x1, [sp, #0x48]
100b33a88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b33a8c:     	cbz	x0, 0x100b33df0 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x9cc>
100b33a90:     	mov	x25, x0
100b33a94:     	mov	w8, #0x71               ; =113
100b33a98:     	str	w8, [x24, #0x28]
100b33a9c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b33aa0:     	ldr	x2, [x8, #0xef0]
100b33aa4:     	mov	x0, x21
100b33aa8:     	mov	x1, x25
100b33aac:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100b33ab0:     	mov	x28, x0
100b33ab4:     	ldr	x8, [x25]
100b33ab8:     	subs	x8, x8, #0x1
100b33abc:     	str	x8, [x25]
100b33ac0:     	b.ne	0x100b33ad4 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x6b0>
100b33ac4:     	ldr	x8, [x25, #0x8]
100b33ac8:     	ldr	x8, [x8, #0x30]
100b33acc:     	mov	x0, x25
100b33ad0:     	blr	x8
100b33ad4:     	cbz	x28, 0x100b33df0 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x9cc>
100b33ad8:     	mov	x0, x26
100b33adc:     	mov	x1, x20
100b33ae0:     	mov	x2, x28
100b33ae4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b33ae8:     	ldr	x8, [x28]
100b33aec:     	subs	x8, x8, #0x1
100b33af0:     	str	x8, [x28]
100b33af4:     	b.ne	0x100b33b08 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x6e4>
100b33af8:     	ldr	x8, [x28, #0x8]
100b33afc:     	ldr	x8, [x8, #0x30]
100b33b00:     	mov	x0, x28
100b33b04:     	blr	x8
100b33b08:     	mov	w8, #0x6d               ; =109
100b33b0c:     	str	w8, [x24, #0x28]
100b33b10:     	mov	x0, x21
100b33b14:     	mov	x1, x27
100b33b18:     	mov	x2, x26
100b33b1c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b33b20:     	ldr	x8, [x27]
100b33b24:     	subs	x8, x8, #0x1
100b33b28:     	str	x8, [x27]
100b33b2c:     	b.eq	0x100b33f44 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xb20>
100b33b30:     	ldr	x8, [x26]
100b33b34:     	subs	x8, x8, #0x1
100b33b38:     	str	x8, [x26]
100b33b3c:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b33b40:     	b.eq	0x100b33f70 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xb4c>
100b33b44:     	ldr	x27, [sp, #0x48]
100b33b48:     	cbnz	x0, 0x100b33f90 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xb6c>
100b33b4c:     	b	0x100b340f4 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xcd0>
100b33b50:     	ldr	x1, [x20, #0x8]
100b33b54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b33b58:     	ldr	x8, [x8, #0xe0]
100b33b5c:     	ldr	x2, [x8]
100b33b60:     	mov	x0, x21
100b33b64:     	bl	0x100b32224 <_EXCEPTION_MATCH_BOOL>
100b33b68:     	cbz	w0, 0x100b33eb8 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xa94>
100b33b6c:     	mov	x1, x27
100b33b70:     	ldr	x27, [x21, #0x140]
100b33b74:     	ldr	x8, [x27]
100b33b78:     	add	x8, x8, #0x1
100b33b7c:     	str	x8, [x27]
100b33b80:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b33b84:     	ldr	x2, [x8, #0xec0]
100b33b88:     	mov	x0, x21
100b33b8c:     	mov	x20, x1
100b33b90:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b33b94:     	cbz	x0, 0x100b33eec <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xac8>
100b33b98:     	stp	x26, x0, [sp, #0x40]
100b33b9c:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b33ba0:     	add	x28, x28, #0xe00
100b33ba4:     	ldr	x25, [x28, #0xc8]
100b33ba8:     	mov	w0, #0x4                ; =4
100b33bac:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100b33bb0:     	mov	x26, x0
100b33bb4:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b33bb8:     	ldr	x2, [x2, #0x380]
100b33bbc:     	mov	x1, x25
100b33bc0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b33bc4:     	ldr	x28, [x28]
100b33bc8:     	str	x27, [sp, #0x38]
100b33bcc:     	mov	x0, x27
100b33bd0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b33bd4:     	cbz	x0, 0x100b33f28 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xb04>
100b33bd8:     	mov	x25, x0
100b33bdc:     	mov	x0, x26
100b33be0:     	mov	x1, x28
100b33be4:     	mov	x2, x25
100b33be8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b33bec:     	ldr	x8, [x25]
100b33bf0:     	subs	x8, x8, #0x1
100b33bf4:     	str	x8, [x25]
100b33bf8:     	mov	x27, x20
100b33bfc:     	b.ne	0x100b33c10 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x7ec>
100b33c00:     	ldr	x8, [x25, #0x8]
100b33c04:     	ldr	x8, [x8, #0x30]
100b33c08:     	mov	x0, x25
100b33c0c:     	blr	x8
100b33c10:     	adrp	x20, 0x102613000 <_mod_consts+0x22d0>
100b33c14:     	add	x20, x20, #0xdb8
100b33c18:     	ldr	x28, [x20, #0x118]
100b33c1c:     	ldr	x2, [x20]
100b33c20:     	mov	x0, x21
100b33c24:     	mov	x1, x27
100b33c28:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b33c2c:     	cbz	x0, 0x100b33f14 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xaf0>
100b33c30:     	mov	x25, x0
100b33c34:     	str	x28, [sp, #0x30]
100b33c38:     	mov	w8, #0x79               ; =121
100b33c3c:     	str	w8, [x24, #0x28]
100b33c40:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b33c44:     	ldr	x2, [x8, #0xef0]
100b33c48:     	mov	x0, x21
100b33c4c:     	mov	x1, x25
100b33c50:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100b33c54:     	mov	x28, x0
100b33c58:     	ldr	x8, [x25]
100b33c5c:     	subs	x8, x8, #0x1
100b33c60:     	str	x8, [x25]
100b33c64:     	b.ne	0x100b33c78 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x854>
100b33c68:     	ldr	x8, [x25, #0x8]
100b33c6c:     	ldr	x8, [x8, #0x30]
100b33c70:     	mov	x0, x25
100b33c74:     	blr	x8
100b33c78:     	cbz	x28, 0x100b33f14 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xaf0>
100b33c7c:     	mov	x0, x26
100b33c80:     	ldr	x1, [sp, #0x30]
100b33c84:     	mov	x2, x28
100b33c88:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b33c8c:     	ldr	x8, [x28]
100b33c90:     	subs	x8, x8, #0x1
100b33c94:     	str	x8, [x28]
100b33c98:     	b.ne	0x100b33cac <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x888>
100b33c9c:     	ldr	x8, [x28, #0x8]
100b33ca0:     	ldr	x8, [x8, #0x30]
100b33ca4:     	mov	x0, x28
100b33ca8:     	blr	x8
100b33cac:     	mov	x8, x20
100b33cb0:     	ldr	x20, [x20, #0x60]
100b33cb4:     	ldr	x2, [x8]
100b33cb8:     	mov	x0, x21
100b33cbc:     	mov	x1, x27
100b33cc0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b33cc4:     	cbz	x0, 0x100b34148 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xd24>
100b33cc8:     	mov	x25, x0
100b33ccc:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b33cd0:     	ldr	x2, [x8, #0xed8]
100b33cd4:     	mov	x0, x21
100b33cd8:     	mov	x1, x25
100b33cdc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b33ce0:     	mov	x28, x0
100b33ce4:     	ldr	x8, [x25]
100b33ce8:     	subs	x8, x8, #0x1
100b33cec:     	str	x8, [x25]
100b33cf0:     	b.ne	0x100b33d04 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x8e0>
100b33cf4:     	ldr	x8, [x25, #0x8]
100b33cf8:     	ldr	x8, [x8, #0x30]
100b33cfc:     	mov	x0, x25
100b33d00:     	blr	x8
100b33d04:     	cbz	x28, 0x100b34148 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xd24>
100b33d08:     	mov	w8, #0x7a               ; =122
100b33d0c:     	str	w8, [x24, #0x28]
100b33d10:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b33d14:     	add	x8, x8, #0xee8
100b33d18:     	ldr	x9, [x8, #0x30]
100b33d1c:     	ldr	x3, [x8]
100b33d20:     	add	x2, x9, #0x18
100b33d24:     	mov	x0, x21
100b33d28:     	mov	x1, x28
100b33d2c:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100b33d30:     	mov	x25, x0
100b33d34:     	ldr	x8, [x28]
100b33d38:     	subs	x8, x8, #0x1
100b33d3c:     	str	x8, [x28]
100b33d40:     	b.ne	0x100b33d54 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x930>
100b33d44:     	ldr	x8, [x28, #0x8]
100b33d48:     	ldr	x8, [x8, #0x30]
100b33d4c:     	mov	x0, x28
100b33d50:     	blr	x8
100b33d54:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b33d58:     	cbz	x25, 0x100b344ec <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x10c8>
100b33d5c:     	mov	x0, x26
100b33d60:     	mov	x1, x20
100b33d64:     	mov	x2, x25
100b33d68:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b33d6c:     	ldr	x8, [x25]
100b33d70:     	subs	x8, x8, #0x1
100b33d74:     	str	x8, [x25]
100b33d78:     	b.ne	0x100b33d8c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x968>
100b33d7c:     	ldr	x8, [x25, #0x8]
100b33d80:     	ldr	x8, [x8, #0x30]
100b33d84:     	mov	x0, x25
100b33d88:     	blr	x8
100b33d8c:     	mov	w8, #0x75               ; =117
100b33d90:     	str	w8, [x24, #0x28]
100b33d94:     	mov	x0, x21
100b33d98:     	ldr	x20, [sp, #0x48]
100b33d9c:     	mov	x1, x20
100b33da0:     	mov	x2, x26
100b33da4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b33da8:     	ldr	x8, [x20]
100b33dac:     	subs	x8, x8, #0x1
100b33db0:     	str	x8, [x20]
100b33db4:     	b.eq	0x100b34500 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x10dc>
100b33db8:     	ldr	x8, [x26]
100b33dbc:     	subs	x8, x8, #0x1
100b33dc0:     	str	x8, [x26]
100b33dc4:     	b.eq	0x100b34528 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x1104>
100b33dc8:     	cbnz	x0, 0x100b33f90 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xb6c>
100b33dcc:     	b	0x100b34544 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x1120>
100b33dd0:     	ldr	q0, [x21, #0x60]
100b33dd4:     	stur	q0, [x29, #-0xa0]
100b33dd8:     	ldr	x8, [x21, #0x70]
100b33ddc:     	stur	x8, [x29, #-0x90]
100b33de0:     	stp	xzr, xzr, [x21, #0x68]
100b33de4:     	str	xzr, [x21, #0x60]
100b33de8:     	mov	w1, #0x6d               ; =109
100b33dec:     	b	0x100b33e7c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xa58>
100b33df0:     	mov	x8, x21
100b33df4:     	ldr	x9, [x8, #0x60]!
100b33df8:     	stur	x9, [x29, #-0xa0]
100b33dfc:     	mov	w1, #0x71               ; =113
100b33e00:     	b	0x100b33e14 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x9f0>
100b33e04:     	mov	x8, x21
100b33e08:     	ldr	x9, [x8, #0x60]!
100b33e0c:     	stur	x9, [x29, #-0xa0]
100b33e10:     	mov	w1, #0x70               ; =112
100b33e14:     	ldp	x9, x10, [x21, #0x68]
100b33e18:     	stp	x9, x10, [x29, #-0x98]
100b33e1c:     	stp	xzr, xzr, [x8, #0x8]
100b33e20:     	str	xzr, [x8]
100b33e24:     	ldr	x8, [x27]
100b33e28:     	subs	x8, x8, #0x1
100b33e2c:     	str	x8, [x27]
100b33e30:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b33e34:     	b.ne	0x100b33e50 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xa2c>
100b33e38:     	ldr	x8, [x27, #0x8]
100b33e3c:     	ldr	x8, [x8, #0x30]
100b33e40:     	mov	x0, x27
100b33e44:     	mov	x25, x1
100b33e48:     	blr	x8
100b33e4c:     	mov	x1, x25
100b33e50:     	ldr	x8, [x26]
100b33e54:     	subs	x8, x8, #0x1
100b33e58:     	str	x8, [x26]
100b33e5c:     	b.ne	0x100b33e78 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xa54>
100b33e60:     	ldr	x8, [x26, #0x8]
100b33e64:     	ldr	x8, [x8, #0x30]
100b33e68:     	mov	x0, x26
100b33e6c:     	mov	x25, x1
100b33e70:     	blr	x8
100b33e74:     	mov	x1, x25
100b33e78:     	ldp	x20, x26, [sp, #0x38]
100b33e7c:     	ldr	x27, [sp, #0x48]
100b33e80:     	ldur	q0, [x29, #-0xa0]
100b33e84:     	str	q0, [sp, #0x90]
100b33e88:     	ldur	x8, [x29, #-0x90]
100b33e8c:     	str	x8, [sp, #0xa0]
100b33e90:     	stp	xzr, xzr, [x29, #-0x98]
100b33e94:     	stur	xzr, [x29, #-0xa0]
100b33e98:     	ldr	x8, [x20]
100b33e9c:     	subs	x8, x8, #0x1
100b33ea0:     	str	x8, [x20]
100b33ea4:     	b.ne	0x100b341fc <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xdd8>
100b33ea8:     	ldr	x8, [x20, #0x8]
100b33eac:     	ldr	x8, [x8, #0x30]
100b33eb0:     	mov	x0, x20
100b33eb4:     	b	0x100b341f0 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xdcc>
100b33eb8:     	sub	x1, x29, #0xa0
100b33ebc:     	mov	x0, x21
100b33ec0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100b33ec4:     	tbz	w0, #0x0, 0x100b34564 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x1140>
100b33ec8:     	mov	w1, #0x0                ; =0
100b33ecc:     	ldur	x8, [x29, #-0x90]
100b33ed0:     	cbz	x8, 0x100b3420c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xde8>
100b33ed4:     	ldr	x9, [x8, #0x18]
100b33ed8:     	cmp	x9, x24
100b33edc:     	b.ne	0x100b3420c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xde8>
100b33ee0:     	ldr	w8, [x8, #0x24]
100b33ee4:     	str	w8, [x24, #0x28]
100b33ee8:     	b	0x100b3420c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xde8>
100b33eec:     	ldr	q0, [x21, #0x60]
100b33ef0:     	stur	q0, [x29, #-0xa0]
100b33ef4:     	ldr	x8, [x21, #0x70]
100b33ef8:     	stur	x8, [x29, #-0x90]
100b33efc:     	stp	xzr, xzr, [x21, #0x68]
100b33f00:     	str	xzr, [x21, #0x60]
100b33f04:     	mov	w1, #0x75               ; =117
100b33f08:     	mov	x0, x27
100b33f0c:     	mov	x27, x20
100b33f10:     	b	0x100b341c0 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xd9c>
100b33f14:     	mov	x8, x21
100b33f18:     	ldr	x9, [x8, #0x60]!
100b33f1c:     	stur	x9, [x29, #-0xa0]
100b33f20:     	mov	w1, #0x79               ; =121
100b33f24:     	b	0x100b34158 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xd34>
100b33f28:     	mov	x8, x21
100b33f2c:     	ldr	x9, [x8, #0x60]!
100b33f30:     	stur	x9, [x29, #-0xa0]
100b33f34:     	mov	w1, #0x78               ; =120
100b33f38:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b33f3c:     	mov	x27, x20
100b33f40:     	b	0x100b3415c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xd38>
100b33f44:     	ldr	x8, [x27, #0x8]
100b33f48:     	ldr	x8, [x8, #0x30]
100b33f4c:     	mov	x25, x0
100b33f50:     	mov	x0, x27
100b33f54:     	blr	x8
100b33f58:     	mov	x0, x25
100b33f5c:     	ldr	x8, [x26]
100b33f60:     	subs	x8, x8, #0x1
100b33f64:     	str	x8, [x26]
100b33f68:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b33f6c:     	b.ne	0x100b33b44 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x720>
100b33f70:     	ldr	x8, [x26, #0x8]
100b33f74:     	ldr	x8, [x8, #0x30]
100b33f78:     	mov	x25, x0
100b33f7c:     	mov	x0, x26
100b33f80:     	blr	x8
100b33f84:     	mov	x0, x25
100b33f88:     	ldr	x27, [sp, #0x48]
100b33f8c:     	cbz	x25, 0x100b340f4 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xcd0>
100b33f90:     	ldp	x9, x25, [sp, #0x38]
100b33f94:     	ldr	x8, [x9]
100b33f98:     	subs	x8, x8, #0x1
100b33f9c:     	str	x8, [x9]
100b33fa0:     	b.ne	0x100b33fbc <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xb98>
100b33fa4:     	ldr	x8, [x9, #0x8]
100b33fa8:     	ldr	x8, [x8, #0x30]
100b33fac:     	mov	x24, x0
100b33fb0:     	mov	x0, x9
100b33fb4:     	blr	x8
100b33fb8:     	mov	x0, x24
100b33fbc:     	ldr	x8, [x21, #0x140]
100b33fc0:     	str	x25, [x21, #0x140]
100b33fc4:     	cbz	x8, 0x100b33ff0 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xbcc>
100b33fc8:     	ldr	x9, [x8]
100b33fcc:     	subs	x9, x9, #0x1
100b33fd0:     	str	x9, [x8]
100b33fd4:     	b.ne	0x100b33ff0 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xbcc>
100b33fd8:     	ldr	x9, [x8, #0x8]
100b33fdc:     	ldr	x9, [x9, #0x30]
100b33fe0:     	mov	x24, x0
100b33fe4:     	mov	x0, x8
100b33fe8:     	blr	x9
100b33fec:     	mov	x0, x24
100b33ff0:     	ldr	x8, [x21, #0x38]
100b33ff4:     	ldr	x9, [x8, #0x8]
100b33ff8:     	ldp	x21, x9, [x9, #0x28]
100b33ffc:     	str	x9, [x8, #0x8]
100b34000:     	mov	w8, #-0x1               ; =-1
100b34004:     	str	w8, [x21, #0x40]
100b34008:     	ldr	x8, [x21, #0x10]
100b3400c:     	mov	x24, x0
100b34010:     	cbz	x8, 0x100b3403c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xc18>
100b34014:     	str	xzr, [x21, #0x10]
100b34018:     	ldr	x9, [x8]
100b3401c:     	subs	x9, x9, #0x1
100b34020:     	str	x9, [x8]
100b34024:     	b.ne	0x100b3403c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xc18>
100b34028:     	ldr	x9, [x8, #0x8]
100b3402c:     	ldr	x9, [x9, #0x30]
100b34030:     	mov	x0, x8
100b34034:     	blr	x9
100b34038:     	mov	x0, x24
100b3403c:     	ldr	x8, [x21]
100b34040:     	subs	x8, x8, #0x1
100b34044:     	str	x8, [x21]
100b34048:     	b.eq	0x100b34068 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xc44>
100b3404c:     	str	xzr, [x21, #0x88]
100b34050:     	ldr	x8, [x22]
100b34054:     	subs	x8, x8, #0x1
100b34058:     	str	x8, [x22]
100b3405c:     	b.eq	0x100b34090 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xc6c>
100b34060:     	cbnz	x23, 0x100b340a8 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xc84>
100b34064:     	b	0x100b340cc <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xca8>
100b34068:     	ldr	x8, [x21, #0x8]
100b3406c:     	ldr	x8, [x8, #0x30]
100b34070:     	mov	x0, x21
100b34074:     	blr	x8
100b34078:     	mov	x0, x24
100b3407c:     	str	xzr, [x21, #0x88]
100b34080:     	ldr	x8, [x22]
100b34084:     	subs	x8, x8, #0x1
100b34088:     	str	x8, [x22]
100b3408c:     	b.ne	0x100b34060 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xc3c>
100b34090:     	ldr	x8, [x22, #0x8]
100b34094:     	ldr	x8, [x8, #0x30]
100b34098:     	mov	x0, x22
100b3409c:     	blr	x8
100b340a0:     	mov	x0, x24
100b340a4:     	cbz	x23, 0x100b340cc <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xca8>
100b340a8:     	ldr	x8, [x23]
100b340ac:     	subs	x8, x8, #0x1
100b340b0:     	str	x8, [x23]
100b340b4:     	b.ne	0x100b340cc <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xca8>
100b340b8:     	ldr	x8, [x23, #0x8]
100b340bc:     	ldr	x8, [x8, #0x30]
100b340c0:     	mov	x0, x23
100b340c4:     	blr	x8
100b340c8:     	mov	x0, x24
100b340cc:     	ldr	x8, [x27]
100b340d0:     	subs	x8, x8, #0x1
100b340d4:     	str	x8, [x27]
100b340d8:     	b.ne	0x100b34438 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x1014>
100b340dc:     	ldr	x8, [x27, #0x8]
100b340e0:     	ldr	x8, [x8, #0x30]
100b340e4:     	mov	x0, x27
100b340e8:     	blr	x8
100b340ec:     	mov	x0, x24
100b340f0:     	b	0x100b34438 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x1014>
100b340f4:     	ldr	q0, [x21, #0x60]
100b340f8:     	stur	q0, [x29, #-0xa0]
100b340fc:     	ldr	x8, [x21, #0x70]
100b34100:     	stur	x8, [x29, #-0x90]
100b34104:     	stp	xzr, xzr, [x21, #0x68]
100b34108:     	str	xzr, [x21, #0x60]
100b3410c:     	mov	w1, #0x6d               ; =109
100b34110:     	ldp	x20, x26, [sp, #0x38]
100b34114:     	b	0x100b33e80 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xa5c>
100b34118:     	ldr	x8, [x26, #0x8]
100b3411c:     	ldr	x8, [x8, #0x30]
100b34120:     	mov	x0, x26
100b34124:     	blr	x8
100b34128:     	mov	w1, #0x69               ; =105
100b3412c:     	b	0x100b33920 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x4fc>
100b34130:     	ldr	x8, [x25, #0x8]
100b34134:     	ldr	x8, [x8, #0x30]
100b34138:     	mov	x0, x25
100b3413c:     	blr	x8
100b34140:     	mov	w1, #0x67               ; =103
100b34144:     	b	0x100b33920 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x4fc>
100b34148:     	mov	x8, x21
100b3414c:     	ldr	x9, [x8, #0x60]!
100b34150:     	stur	x9, [x29, #-0xa0]
100b34154:     	mov	w1, #0x7a               ; =122
100b34158:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b3415c:     	ldp	x9, x10, [x21, #0x68]
100b34160:     	stp	x9, x10, [x29, #-0x98]
100b34164:     	stp	xzr, xzr, [x8, #0x8]
100b34168:     	str	xzr, [x8]
100b3416c:     	ldr	x0, [sp, #0x48]
100b34170:     	ldr	x8, [x0]
100b34174:     	subs	x8, x8, #0x1
100b34178:     	str	x8, [x0]
100b3417c:     	b.ne	0x100b34194 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xd70>
100b34180:     	ldr	x8, [x0, #0x8]
100b34184:     	ldr	x8, [x8, #0x30]
100b34188:     	mov	x25, x1
100b3418c:     	blr	x8
100b34190:     	mov	x1, x25
100b34194:     	ldr	x8, [x26]
100b34198:     	subs	x8, x8, #0x1
100b3419c:     	str	x8, [x26]
100b341a0:     	b.ne	0x100b341bc <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xd98>
100b341a4:     	ldr	x8, [x26, #0x8]
100b341a8:     	ldr	x8, [x8, #0x30]
100b341ac:     	mov	x0, x26
100b341b0:     	mov	x25, x1
100b341b4:     	blr	x8
100b341b8:     	mov	x1, x25
100b341bc:     	ldp	x0, x26, [sp, #0x38]
100b341c0:     	ldur	q0, [x29, #-0xa0]
100b341c4:     	str	q0, [sp, #0x90]
100b341c8:     	ldur	x8, [x29, #-0x90]
100b341cc:     	str	x8, [sp, #0xa0]
100b341d0:     	stp	xzr, xzr, [x29, #-0x98]
100b341d4:     	stur	xzr, [x29, #-0xa0]
100b341d8:     	ldr	x8, [x0]
100b341dc:     	subs	x8, x8, #0x1
100b341e0:     	str	x8, [x0]
100b341e4:     	b.ne	0x100b341fc <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xdd8>
100b341e8:     	ldr	x8, [x0, #0x8]
100b341ec:     	ldr	x8, [x8, #0x30]
100b341f0:     	mov	x25, x1
100b341f4:     	blr	x8
100b341f8:     	mov	x1, x25
100b341fc:     	ldr	q0, [sp, #0x90]
100b34200:     	stur	q0, [x29, #-0xa0]
100b34204:     	ldr	x8, [sp, #0xa0]
100b34208:     	stur	x8, [x29, #-0x90]
100b3420c:     	ldur	q0, [x29, #-0xa0]
100b34210:     	str	q0, [sp, #0x70]
100b34214:     	ldur	x8, [x29, #-0x90]
100b34218:     	str	x8, [sp, #0x80]
100b3421c:     	stp	xzr, xzr, [x29, #-0x98]
100b34220:     	stur	xzr, [x29, #-0xa0]
100b34224:     	ldr	x0, [x21, #0x140]
100b34228:     	str	x26, [x21, #0x140]
100b3422c:     	cbz	x0, 0x100b34254 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xe30>
100b34230:     	ldr	x8, [x0]
100b34234:     	subs	x8, x8, #0x1
100b34238:     	str	x8, [x0]
100b3423c:     	b.ne	0x100b34254 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xe30>
100b34240:     	ldr	x8, [x0, #0x8]
100b34244:     	ldr	x8, [x8, #0x30]
100b34248:     	mov	x25, x1
100b3424c:     	blr	x8
100b34250:     	mov	x1, x25
100b34254:     	ldr	q0, [sp, #0x70]
100b34258:     	stur	q0, [x29, #-0xa0]
100b3425c:     	ldr	x25, [sp, #0x80]
100b34260:     	stur	x25, [x29, #-0x90]
100b34264:     	cbnz	x25, 0x100b33640 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x21c>
100b34268:     	mov	x0, x24
100b3426c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b34270:     	ldur	x8, [x29, #-0x90]
100b34274:     	cbz	x8, 0x100b342a0 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xe7c>
100b34278:     	ldr	x9, [x8]
100b3427c:     	subs	x9, x9, #0x1
100b34280:     	str	x9, [x8]
100b34284:     	b.ne	0x100b342a0 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xe7c>
100b34288:     	ldr	x9, [x8, #0x8]
100b3428c:     	ldr	x9, [x9, #0x30]
100b34290:     	mov	x25, x0
100b34294:     	mov	x0, x8
100b34298:     	blr	x9
100b3429c:     	mov	x0, x25
100b342a0:     	stur	x0, [x29, #-0x90]
100b342a4:     	stp	x23, xzr, [sp, #0x18]
100b342a8:     	stp	x19, x22, [sp, #0x8]
100b342ac:     	str	x27, [sp]
100b342b0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100b342b4:     	add	x1, x1, #0xbcc
100b342b8:     	mov	x0, x24
100b342bc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100b342c0:     	ldr	x0, [x28, #0xd88]
100b342c4:     	cmp	x24, x0
100b342c8:     	b.ne	0x100b342ec <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xec8>
100b342cc:     	ldr	x8, [x0]
100b342d0:     	subs	x8, x8, #0x1
100b342d4:     	str	x8, [x0]
100b342d8:     	b.ne	0x100b342e8 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xec4>
100b342dc:     	ldr	x8, [x0, #0x8]
100b342e0:     	ldr	x8, [x8, #0x30]
100b342e4:     	blr	x8
100b342e8:     	str	xzr, [x28, #0xd88]
100b342ec:     	ldr	x8, [x21, #0x38]
100b342f0:     	ldr	x9, [x8, #0x8]
100b342f4:     	ldp	x24, x9, [x9, #0x28]
100b342f8:     	str	x9, [x8, #0x8]
100b342fc:     	mov	w8, #-0x1               ; =-1
100b34300:     	str	w8, [x24, #0x40]
100b34304:     	ldr	x0, [x24, #0x10]
100b34308:     	cbz	x0, 0x100b34320 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xefc>
100b3430c:     	str	xzr, [x24, #0x10]
100b34310:     	ldr	x8, [x0]
100b34314:     	subs	x8, x8, #0x1
100b34318:     	str	x8, [x0]
100b3431c:     	b.eq	0x100b344cc <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x10a8>
100b34320:     	ldr	x8, [x24]
100b34324:     	subs	x8, x8, #0x1
100b34328:     	str	x8, [x24]
100b3432c:     	b.ne	0x100b34340 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xf1c>
100b34330:     	ldr	x8, [x24, #0x8]
100b34334:     	ldr	x8, [x8, #0x30]
100b34338:     	mov	x0, x24
100b3433c:     	blr	x8
100b34340:     	str	xzr, [x24, #0x88]
100b34344:     	ldur	q0, [x29, #-0xa0]
100b34348:     	str	q0, [sp, #0x50]
100b3434c:     	ldur	x8, [x29, #-0x90]
100b34350:     	str	x8, [sp, #0x60]
100b34354:     	stp	xzr, xzr, [x29, #-0xa0]
100b34358:     	stur	xzr, [x29, #-0x90]
100b3435c:     	cbz	x22, 0x100b34380 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xf5c>
100b34360:     	ldr	x8, [x22]
100b34364:     	subs	x8, x8, #0x1
100b34368:     	str	x8, [x22]
100b3436c:     	b.ne	0x100b34380 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xf5c>
100b34370:     	ldr	x8, [x22, #0x8]
100b34374:     	ldr	x8, [x8, #0x30]
100b34378:     	mov	x0, x22
100b3437c:     	blr	x8
100b34380:     	cbz	x23, 0x100b343a4 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xf80>
100b34384:     	ldr	x8, [x23]
100b34388:     	subs	x8, x8, #0x1
100b3438c:     	str	x8, [x23]
100b34390:     	b.ne	0x100b343a4 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xf80>
100b34394:     	ldr	x8, [x23, #0x8]
100b34398:     	ldr	x8, [x8, #0x30]
100b3439c:     	mov	x0, x23
100b343a0:     	blr	x8
100b343a4:     	ldr	q0, [sp, #0x50]
100b343a8:     	stur	q0, [x29, #-0xa0]
100b343ac:     	ldr	x8, [sp, #0x60]
100b343b0:     	stur	x8, [x29, #-0x90]
100b343b4:     	ldr	x8, [x27]
100b343b8:     	subs	x8, x8, #0x1
100b343bc:     	str	x8, [x27]
100b343c0:     	b.eq	0x100b34498 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x1074>
100b343c4:     	ldr	x8, [x19]
100b343c8:     	subs	x8, x8, #0x1
100b343cc:     	str	x8, [x19]
100b343d0:     	b.eq	0x100b344b8 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x1094>
100b343d4:     	ldur	x8, [x29, #-0x90]
100b343d8:     	ldp	x0, x20, [x21, #0x60]
100b343dc:     	ldr	x19, [x21, #0x70]
100b343e0:     	ldur	q0, [x29, #-0xa0]
100b343e4:     	str	q0, [x21, #0x60]
100b343e8:     	str	x8, [x21, #0x70]
100b343ec:     	cbz	x0, 0x100b3440c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xfe8>
100b343f0:     	ldr	x8, [x0]
100b343f4:     	subs	x8, x8, #0x1
100b343f8:     	str	x8, [x0]
100b343fc:     	b.ne	0x100b3440c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xfe8>
100b34400:     	ldr	x8, [x0, #0x8]
100b34404:     	ldr	x8, [x8, #0x30]
100b34408:     	blr	x8
100b3440c:     	cbz	x20, 0x100b34430 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x100c>
100b34410:     	ldr	x8, [x20]
100b34414:     	subs	x8, x8, #0x1
100b34418:     	str	x8, [x20]
100b3441c:     	b.ne	0x100b34430 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x100c>
100b34420:     	ldr	x8, [x20, #0x8]
100b34424:     	ldr	x8, [x8, #0x30]
100b34428:     	mov	x0, x20
100b3442c:     	blr	x8
100b34430:     	mov	x0, #0x0                ; =0
100b34434:     	cbz	x19, 0x100b34460 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x103c>
100b34438:     	ldr	x8, [x19]
100b3443c:     	subs	x8, x8, #0x1
100b34440:     	str	x8, [x19]
100b34444:     	b.ne	0x100b34460 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x103c>
100b34448:     	ldr	x8, [x19, #0x8]
100b3444c:     	ldr	x8, [x8, #0x30]
100b34450:     	mov	x20, x0
100b34454:     	mov	x0, x19
100b34458:     	blr	x8
100b3445c:     	mov	x0, x20
100b34460:     	ldur	x8, [x29, #-0x60]
100b34464:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b34468:     	ldr	x9, [x9, #0x10]
100b3446c:     	ldr	x9, [x9]
100b34470:     	cmp	x9, x8
100b34474:     	b.ne	0x100b34574 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x1150>
100b34478:     	ldp	x29, x30, [sp, #0x150]
100b3447c:     	ldp	x20, x19, [sp, #0x140]
100b34480:     	ldp	x22, x21, [sp, #0x130]
100b34484:     	ldp	x24, x23, [sp, #0x120]
100b34488:     	ldp	x26, x25, [sp, #0x110]
100b3448c:     	ldp	x28, x27, [sp, #0x100]
100b34490:     	add	sp, sp, #0x160
100b34494:     	ret
100b34498:     	ldr	x8, [x27, #0x8]
100b3449c:     	ldr	x8, [x8, #0x30]
100b344a0:     	mov	x0, x27
100b344a4:     	blr	x8
100b344a8:     	ldr	x8, [x19]
100b344ac:     	subs	x8, x8, #0x1
100b344b0:     	str	x8, [x19]
100b344b4:     	b.ne	0x100b343d4 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xfb0>
100b344b8:     	ldr	x8, [x19, #0x8]
100b344bc:     	ldr	x8, [x8, #0x30]
100b344c0:     	mov	x0, x19
100b344c4:     	blr	x8
100b344c8:     	b	0x100b343d4 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xfb0>
100b344cc:     	ldr	x8, [x0, #0x8]
100b344d0:     	ldr	x8, [x8, #0x30]
100b344d4:     	blr	x8
100b344d8:     	ldr	x8, [x24]
100b344dc:     	subs	x8, x8, #0x1
100b344e0:     	str	x8, [x24]
100b344e4:     	b.ne	0x100b34340 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xf1c>
100b344e8:     	b	0x100b34330 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xf0c>
100b344ec:     	mov	x8, x21
100b344f0:     	ldr	x9, [x8, #0x60]!
100b344f4:     	stur	x9, [x29, #-0xa0]
100b344f8:     	mov	w1, #0x7a               ; =122
100b344fc:     	b	0x100b3415c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xd38>
100b34500:     	ldr	x8, [x20, #0x8]
100b34504:     	ldr	x8, [x8, #0x30]
100b34508:     	mov	x25, x0
100b3450c:     	mov	x0, x20
100b34510:     	blr	x8
100b34514:     	mov	x0, x25
100b34518:     	ldr	x8, [x26]
100b3451c:     	subs	x8, x8, #0x1
100b34520:     	str	x8, [x26]
100b34524:     	b.ne	0x100b33dc8 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0x9a4>
100b34528:     	ldr	x8, [x26, #0x8]
100b3452c:     	ldr	x8, [x8, #0x30]
100b34530:     	mov	x25, x0
100b34534:     	mov	x0, x26
100b34538:     	blr	x8
100b3453c:     	mov	x0, x25
100b34540:     	cbnz	x25, 0x100b33f90 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xb6c>
100b34544:     	ldr	q0, [x21, #0x60]
100b34548:     	stur	q0, [x29, #-0xa0]
100b3454c:     	ldr	x8, [x21, #0x70]
100b34550:     	stur	x8, [x29, #-0x90]
100b34554:     	stp	xzr, xzr, [x21, #0x68]
100b34558:     	str	xzr, [x21, #0x60]
100b3455c:     	mov	w1, #0x75               ; =117
100b34560:     	b	0x100b341bc <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xd98>
100b34564:     	mov	w1, #0x64               ; =100
100b34568:     	ldur	x8, [x29, #-0x90]
100b3456c:     	cbnz	x8, 0x100b33ed4 <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xab0>
100b34570:     	b	0x100b3420c <_impl_backend$services$dreamina_route_service$$$function__10__import_login_response+0xde8>
100b34574:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100b34578 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response>:
100b34578:     	sub	sp, sp, #0xf0
100b3457c:     	stp	x28, x27, [sp, #0x90]
100b34580:     	stp	x26, x25, [sp, #0xa0]
100b34584:     	stp	x24, x23, [sp, #0xb0]
100b34588:     	stp	x22, x21, [sp, #0xc0]
100b3458c:     	stp	x20, x19, [sp, #0xd0]
100b34590:     	stp	x29, x30, [sp, #0xe0]
100b34594:     	add	x29, sp, #0xe0
100b34598:     	mov	x20, x0
100b3459c:     	ldr	x19, [x2]
100b345a0:     	stp	xzr, xzr, [sp, #0x70]
100b345a4:     	str	xzr, [sp, #0x80]
100b345a8:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b345ac:     	ldr	x21, [x8, #0xd90]
100b345b0:     	cbz	x21, 0x100b345f0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x78>
100b345b4:     	ldr	x8, [x21]
100b345b8:     	cmp	x8, #0x2
100b345bc:     	b.lt	0x100b345cc <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x54>
100b345c0:     	sub	x8, x8, #0x1
100b345c4:     	str	x8, [x21]
100b345c8:     	b	0x100b345f0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x78>
100b345cc:     	ldr	x9, [x21, #0x10]
100b345d0:     	cbz	x9, 0x100b34618 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0xa0>
100b345d4:     	subs	x8, x8, #0x1
100b345d8:     	str	x8, [x21]
100b345dc:     	b.ne	0x100b345f0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x78>
100b345e0:     	ldr	x8, [x21, #0x8]
100b345e4:     	ldr	x8, [x8, #0x30]
100b345e8:     	mov	x0, x21
100b345ec:     	blr	x8
100b345f0:     	adrp	x22, 0x102613000 <_mod_consts+0x22d0>
100b345f4:     	add	x22, x22, #0xce0
100b345f8:     	ldr	x1, [x22]
100b345fc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100b34600:     	ldr	x2, [x8, #0xc40]
100b34604:     	mov	x0, x20
100b34608:     	mov	w3, #0x10               ; =16
100b3460c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100b34610:     	mov	x21, x0
100b34614:     	str	x0, [x22, #0xb0]
100b34618:     	ldr	x9, [x20, #0x38]
100b3461c:     	add	x10, x21, #0x58
100b34620:     	ldr	x8, [x9, #0x8]
100b34624:     	str	x8, [x21, #0x88]
100b34628:     	str	x10, [x9, #0x8]
100b3462c:     	cbz	x8, 0x100b34678 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x100>
100b34630:     	ldrb	w9, [x8, #0x45]
100b34634:     	cmp	w9, #0x1
100b34638:     	b.eq	0x100b34658 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0xe0>
100b3463c:     	ldr	x9, [x8, #0x38]
100b34640:     	ldr	x10, [x8, #0x20]
100b34644:     	ldrsw	x11, [x10, #0xa8]
100b34648:     	add	x10, x10, x11, lsl #1
100b3464c:     	add	x10, x10, #0xb8
100b34650:     	cmp	x9, x10
100b34654:     	b.lo	0x100b34678 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x100>
100b34658:     	ldr	x9, [x21, #0x80]
100b3465c:     	cbz	x9, 0x100b34678 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x100>
100b34660:     	ldr	x8, [x8, #0x28]
100b34664:     	str	x8, [x9, #0x10]
100b34668:     	cbz	x8, 0x100b34678 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x100>
100b3466c:     	ldr	x9, [x8]
100b34670:     	add	x9, x9, #0x1
100b34674:     	str	x9, [x8]
100b34678:     	str	wzr, [x21, #0x40]
100b3467c:     	ldr	x8, [x21]
100b34680:     	add	x8, x8, #0x1
100b34684:     	str	x8, [x21]
100b34688:     	adrp	x27, 0x102613000 <_mod_consts+0x22d0>
100b3468c:     	ldr	x2, [x27, #0xec0]
100b34690:     	mov	x0, x20
100b34694:     	mov	x1, x19
100b34698:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3469c:     	cbz	x0, 0x100b348b4 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x33c>
100b346a0:     	mov	x23, x0
100b346a4:     	adrp	x25, 0x102613000 <_mod_consts+0x22d0>
100b346a8:     	add	x25, x25, #0xdb8
100b346ac:     	ldr	x24, [x25, #0x110]
100b346b0:     	mov	w0, #0x2                ; =2
100b346b4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100b346b8:     	mov	x22, x0
100b346bc:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b346c0:     	ldr	x2, [x2, #0x3a0]
100b346c4:     	mov	x1, x24
100b346c8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b346cc:     	ldr	x24, [x25, #0x60]
100b346d0:     	ldr	x2, [x25]
100b346d4:     	mov	x0, x20
100b346d8:     	mov	x1, x19
100b346dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b346e0:     	cbz	x0, 0x100b347a4 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x22c>
100b346e4:     	mov	x26, x0
100b346e8:     	mov	w8, #0x83               ; =131
100b346ec:     	str	w8, [x21, #0x28]
100b346f0:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b346f4:     	ldr	x2, [x8, #0xf20]
100b346f8:     	mov	x0, x20
100b346fc:     	mov	x1, x26
100b34700:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100b34704:     	mov	x25, x0
100b34708:     	ldr	x8, [x26]
100b3470c:     	subs	x8, x8, #0x1
100b34710:     	str	x8, [x26]
100b34714:     	b.eq	0x100b34790 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x218>
100b34718:     	cbz	x25, 0x100b347a4 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x22c>
100b3471c:     	mov	x0, x22
100b34720:     	mov	x1, x24
100b34724:     	mov	x2, x25
100b34728:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b3472c:     	ldr	x8, [x25]
100b34730:     	subs	x8, x8, #0x1
100b34734:     	str	x8, [x25]
100b34738:     	b.ne	0x100b3474c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x1d4>
100b3473c:     	ldr	x8, [x25, #0x8]
100b34740:     	ldr	x8, [x8, #0x30]
100b34744:     	mov	x0, x25
100b34748:     	blr	x8
100b3474c:     	mov	w8, #0x80               ; =128
100b34750:     	str	w8, [x21, #0x28]
100b34754:     	mov	x0, x20
100b34758:     	mov	x1, x23
100b3475c:     	mov	x2, x22
100b34760:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b34764:     	mov	x25, x0
100b34768:     	ldr	x8, [x23]
100b3476c:     	subs	x8, x8, #0x1
100b34770:     	str	x8, [x23]
100b34774:     	b.eq	0x100b34818 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x2a0>
100b34778:     	ldr	x8, [x22]
100b3477c:     	subs	x8, x8, #0x1
100b34780:     	str	x8, [x22]
100b34784:     	b.eq	0x100b34838 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x2c0>
100b34788:     	cbnz	x25, 0x100b3484c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x2d4>
100b3478c:     	b	0x100b348b4 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x33c>
100b34790:     	ldr	x8, [x26, #0x8]
100b34794:     	ldr	x8, [x8, #0x30]
100b34798:     	mov	x0, x26
100b3479c:     	blr	x8
100b347a0:     	cbnz	x25, 0x100b3471c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x1a4>
100b347a4:     	ldr	q0, [x20, #0x60]
100b347a8:     	str	q0, [sp, #0x70]
100b347ac:     	ldr	x8, [x20, #0x70]
100b347b0:     	str	x8, [sp, #0x80]
100b347b4:     	stp	xzr, xzr, [x20, #0x68]
100b347b8:     	str	xzr, [x20, #0x60]
100b347bc:     	ldr	x8, [x23]
100b347c0:     	subs	x8, x8, #0x1
100b347c4:     	str	x8, [x23]
100b347c8:     	b.eq	0x100b347e4 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x26c>
100b347cc:     	ldr	x8, [x22]
100b347d0:     	subs	x8, x8, #0x1
100b347d4:     	str	x8, [x22]
100b347d8:     	b.eq	0x100b34804 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x28c>
100b347dc:     	mov	w1, #0x83               ; =131
100b347e0:     	b	0x100b348d0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x358>
100b347e4:     	ldr	x8, [x23, #0x8]
100b347e8:     	ldr	x8, [x8, #0x30]
100b347ec:     	mov	x0, x23
100b347f0:     	blr	x8
100b347f4:     	ldr	x8, [x22]
100b347f8:     	subs	x8, x8, #0x1
100b347fc:     	str	x8, [x22]
100b34800:     	b.ne	0x100b347dc <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x264>
100b34804:     	ldr	x8, [x22, #0x8]
100b34808:     	ldr	x8, [x8, #0x30]
100b3480c:     	mov	x0, x22
100b34810:     	blr	x8
100b34814:     	b	0x100b347dc <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x264>
100b34818:     	ldr	x8, [x23, #0x8]
100b3481c:     	ldr	x8, [x8, #0x30]
100b34820:     	mov	x0, x23
100b34824:     	blr	x8
100b34828:     	ldr	x8, [x22]
100b3482c:     	subs	x8, x8, #0x1
100b34830:     	str	x8, [x22]
100b34834:     	b.ne	0x100b34788 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x210>
100b34838:     	ldr	x8, [x22, #0x8]
100b3483c:     	ldr	x8, [x8, #0x30]
100b34840:     	mov	x0, x22
100b34844:     	blr	x8
100b34848:     	cbz	x25, 0x100b348b4 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x33c>
100b3484c:     	ldr	x8, [x20, #0x38]
100b34850:     	ldr	x9, [x8, #0x8]
100b34854:     	ldp	x20, x9, [x9, #0x28]
100b34858:     	str	x9, [x8, #0x8]
100b3485c:     	mov	w8, #-0x1               ; =-1
100b34860:     	str	w8, [x20, #0x40]
100b34864:     	ldr	x0, [x20, #0x10]
100b34868:     	cbz	x0, 0x100b3488c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x314>
100b3486c:     	str	xzr, [x20, #0x10]
100b34870:     	ldr	x8, [x0]
100b34874:     	subs	x8, x8, #0x1
100b34878:     	str	x8, [x0]
100b3487c:     	b.ne	0x100b3488c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x314>
100b34880:     	ldr	x8, [x0, #0x8]
100b34884:     	ldr	x8, [x8, #0x30]
100b34888:     	blr	x8
100b3488c:     	ldr	x8, [x20]
100b34890:     	subs	x8, x8, #0x1
100b34894:     	str	x8, [x20]
100b34898:     	b.ne	0x100b348ac <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x334>
100b3489c:     	ldr	x8, [x20, #0x8]
100b348a0:     	ldr	x8, [x8, #0x30]
100b348a4:     	mov	x0, x20
100b348a8:     	blr	x8
100b348ac:     	str	xzr, [x20, #0x88]
100b348b0:     	b	0x100b34e9c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x924>
100b348b4:     	ldr	q0, [x20, #0x60]
100b348b8:     	str	q0, [sp, #0x70]
100b348bc:     	ldr	x8, [x20, #0x70]
100b348c0:     	str	x8, [sp, #0x80]
100b348c4:     	stp	xzr, xzr, [x20, #0x68]
100b348c8:     	str	xzr, [x20, #0x60]
100b348cc:     	mov	w1, #0x80               ; =128
100b348d0:     	ldr	q0, [sp, #0x70]
100b348d4:     	str	q0, [sp, #0x50]
100b348d8:     	ldr	x8, [sp, #0x80]
100b348dc:     	str	x8, [sp, #0x60]
100b348e0:     	stp	xzr, xzr, [sp, #0x78]
100b348e4:     	str	xzr, [sp, #0x70]
100b348e8:     	ldr	x28, [x20, #0x140]
100b348ec:     	cbz	x28, 0x100b348fc <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x384>
100b348f0:     	ldr	x8, [x28]
100b348f4:     	add	x8, x8, #0x1
100b348f8:     	str	x8, [x28]
100b348fc:     	ldr	x22, [sp, #0x60]
100b34900:     	mov	x0, x21
100b34904:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b34908:     	cbz	x22, 0x100b34930 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x3b8>
100b3490c:     	str	x22, [x0, #0x10]
100b34910:     	ldr	x8, [x22]
100b34914:     	cbnz	x8, 0x100b34930 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x3b8>
100b34918:     	ldr	x8, [x22, #0x8]
100b3491c:     	ldr	x8, [x8, #0x30]
100b34920:     	mov	x23, x0
100b34924:     	mov	x0, x22
100b34928:     	blr	x8
100b3492c:     	mov	x0, x23
100b34930:     	str	x0, [sp, #0x60]
100b34934:     	add	x1, sp, #0x50
100b34938:     	mov	x0, x20
100b3493c:     	bl	0x100b320e4 <_PUBLISH_CURRENT_EXCEPTION>
100b34940:     	ldr	x8, [x20, #0x140]
100b34944:     	ldr	x1, [x8, #0x8]
100b34948:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3494c:     	ldr	x8, [x8, #0xe0]
100b34950:     	ldr	x2, [x8]
100b34954:     	mov	x0, x20
100b34958:     	bl	0x100b32224 <_EXCEPTION_MATCH_BOOL>
100b3495c:     	cbz	w0, 0x100b34a48 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x4d0>
100b34960:     	ldr	x22, [x20, #0x140]
100b34964:     	ldr	x8, [x22]
100b34968:     	add	x8, x8, #0x1
100b3496c:     	str	x8, [x22]
100b34970:     	ldr	x2, [x27, #0xec0]
100b34974:     	mov	x0, x20
100b34978:     	mov	x1, x19
100b3497c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b34980:     	cbz	x0, 0x100b34c5c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x6e4>
100b34984:     	mov	x24, x0
100b34988:     	adrp	x26, 0x102613000 <_mod_consts+0x22d0>
100b3498c:     	add	x26, x26, #0xe00
100b34990:     	ldr	x25, [x26, #0xc8]
100b34994:     	mov	w0, #0x3                ; =3
100b34998:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100b3499c:     	mov	x23, x0
100b349a0:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b349a4:     	ldr	x2, [x2, #0x380]
100b349a8:     	mov	x1, x25
100b349ac:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b349b0:     	ldr	x26, [x26]
100b349b4:     	mov	x0, x22
100b349b8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b349bc:     	cbz	x0, 0x100b34a7c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x504>
100b349c0:     	mov	x25, x0
100b349c4:     	mov	x0, x23
100b349c8:     	mov	x1, x26
100b349cc:     	mov	x2, x25
100b349d0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b349d4:     	ldr	x8, [x25]
100b349d8:     	subs	x8, x8, #0x1
100b349dc:     	str	x8, [x25]
100b349e0:     	b.ne	0x100b349f4 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x47c>
100b349e4:     	ldr	x8, [x25, #0x8]
100b349e8:     	ldr	x8, [x8, #0x30]
100b349ec:     	mov	x0, x25
100b349f0:     	blr	x8
100b349f4:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b349f8:     	add	x8, x8, #0xdb8
100b349fc:     	ldr	x25, [x8, #0x60]
100b34a00:     	ldr	x2, [x8]
100b34a04:     	mov	x0, x20
100b34a08:     	mov	x1, x19
100b34a0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b34a10:     	cbz	x0, 0x100b34bb0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x638>
100b34a14:     	mov	x27, x0
100b34a18:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b34a1c:     	ldr	x2, [x8, #0xed8]
100b34a20:     	mov	x0, x20
100b34a24:     	mov	x1, x27
100b34a28:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b34a2c:     	mov	x26, x0
100b34a30:     	ldr	x8, [x27]
100b34a34:     	subs	x8, x8, #0x1
100b34a38:     	str	x8, [x27]
100b34a3c:     	b.eq	0x100b34a90 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x518>
100b34a40:     	cbnz	x26, 0x100b34aa4 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x52c>
100b34a44:     	b	0x100b34bb0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x638>
100b34a48:     	add	x1, sp, #0x70
100b34a4c:     	mov	x0, x20
100b34a50:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100b34a54:     	tbz	w0, #0x0, 0x100b34f34 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x9bc>
100b34a58:     	mov	w25, #0x0               ; =0
100b34a5c:     	ldr	x8, [sp, #0x80]
100b34a60:     	cbz	x8, 0x100b34cc0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x748>
100b34a64:     	ldr	x9, [x8, #0x18]
100b34a68:     	cmp	x9, x21
100b34a6c:     	b.ne	0x100b34cc0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x748>
100b34a70:     	ldr	w8, [x8, #0x24]
100b34a74:     	str	w8, [x21, #0x28]
100b34a78:     	b	0x100b34cc0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x748>
100b34a7c:     	mov	x8, x20
100b34a80:     	ldr	x9, [x8, #0x60]!
100b34a84:     	str	x9, [sp, #0x70]
100b34a88:     	mov	w25, #0x8a              ; =138
100b34a8c:     	b	0x100b34bc0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x648>
100b34a90:     	ldr	x8, [x27, #0x8]
100b34a94:     	ldr	x8, [x8, #0x30]
100b34a98:     	mov	x0, x27
100b34a9c:     	blr	x8
100b34aa0:     	cbz	x26, 0x100b34bb0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x638>
100b34aa4:     	mov	w8, #0x8b               ; =139
100b34aa8:     	str	w8, [x21, #0x28]
100b34aac:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b34ab0:     	add	x8, x8, #0xee8
100b34ab4:     	ldr	x9, [x8, #0x30]
100b34ab8:     	ldr	x3, [x8]
100b34abc:     	add	x2, x9, #0x18
100b34ac0:     	mov	x0, x20
100b34ac4:     	mov	x1, x26
100b34ac8:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100b34acc:     	mov	x27, x0
100b34ad0:     	ldr	x8, [x26]
100b34ad4:     	subs	x8, x8, #0x1
100b34ad8:     	str	x8, [x26]
100b34adc:     	b.ne	0x100b34af0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x578>
100b34ae0:     	ldr	x8, [x26, #0x8]
100b34ae4:     	ldr	x8, [x8, #0x30]
100b34ae8:     	mov	x0, x26
100b34aec:     	blr	x8
100b34af0:     	cbz	x27, 0x100b34bb0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x638>
100b34af4:     	mov	x0, x23
100b34af8:     	mov	x1, x25
100b34afc:     	mov	x2, x27
100b34b00:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b34b04:     	ldr	x8, [x27]
100b34b08:     	subs	x8, x8, #0x1
100b34b0c:     	str	x8, [x27]
100b34b10:     	b.ne	0x100b34b24 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x5ac>
100b34b14:     	ldr	x8, [x27, #0x8]
100b34b18:     	ldr	x8, [x8, #0x30]
100b34b1c:     	mov	x0, x27
100b34b20:     	blr	x8
100b34b24:     	mov	w8, #0x87               ; =135
100b34b28:     	str	w8, [x21, #0x28]
100b34b2c:     	mov	x0, x20
100b34b30:     	mov	x1, x24
100b34b34:     	mov	x2, x23
100b34b38:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b34b3c:     	mov	x25, x0
100b34b40:     	ldr	x8, [x24]
100b34b44:     	subs	x8, x8, #0x1
100b34b48:     	str	x8, [x24]
100b34b4c:     	b.eq	0x100b34c28 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x6b0>
100b34b50:     	ldr	x8, [x23]
100b34b54:     	subs	x8, x8, #0x1
100b34b58:     	str	x8, [x23]
100b34b5c:     	b.eq	0x100b34c48 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x6d0>
100b34b60:     	cbz	x25, 0x100b34c5c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x6e4>
100b34b64:     	ldr	x8, [x22]
100b34b68:     	subs	x8, x8, #0x1
100b34b6c:     	str	x8, [x22]
100b34b70:     	b.ne	0x100b34b84 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x60c>
100b34b74:     	ldr	x8, [x22, #0x8]
100b34b78:     	ldr	x8, [x8, #0x30]
100b34b7c:     	mov	x0, x22
100b34b80:     	blr	x8
100b34b84:     	ldr	x0, [x20, #0x140]
100b34b88:     	str	x28, [x20, #0x140]
100b34b8c:     	cbz	x0, 0x100b3484c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x2d4>
100b34b90:     	ldr	x8, [x0]
100b34b94:     	subs	x8, x8, #0x1
100b34b98:     	str	x8, [x0]
100b34b9c:     	b.ne	0x100b3484c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x2d4>
100b34ba0:     	ldr	x8, [x0, #0x8]
100b34ba4:     	ldr	x8, [x8, #0x30]
100b34ba8:     	blr	x8
100b34bac:     	b	0x100b3484c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x2d4>
100b34bb0:     	mov	x8, x20
100b34bb4:     	ldr	x9, [x8, #0x60]!
100b34bb8:     	str	x9, [sp, #0x70]
100b34bbc:     	mov	w25, #0x8b              ; =139
100b34bc0:     	ldp	x9, x10, [x20, #0x68]
100b34bc4:     	stp	x9, x10, [sp, #0x78]
100b34bc8:     	stp	xzr, xzr, [x8, #0x8]
100b34bcc:     	str	xzr, [x8]
100b34bd0:     	ldr	x8, [x24]
100b34bd4:     	subs	x8, x8, #0x1
100b34bd8:     	str	x8, [x24]
100b34bdc:     	b.eq	0x100b34bf4 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x67c>
100b34be0:     	ldr	x8, [x23]
100b34be4:     	subs	x8, x8, #0x1
100b34be8:     	str	x8, [x23]
100b34bec:     	b.ne	0x100b34c78 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x700>
100b34bf0:     	b	0x100b34c14 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x69c>
100b34bf4:     	ldr	x8, [x24, #0x8]
100b34bf8:     	ldr	x8, [x8, #0x30]
100b34bfc:     	mov	x0, x24
100b34c00:     	blr	x8
100b34c04:     	ldr	x8, [x23]
100b34c08:     	subs	x8, x8, #0x1
100b34c0c:     	str	x8, [x23]
100b34c10:     	b.ne	0x100b34c78 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x700>
100b34c14:     	ldr	x8, [x23, #0x8]
100b34c18:     	ldr	x8, [x8, #0x30]
100b34c1c:     	mov	x0, x23
100b34c20:     	blr	x8
100b34c24:     	b	0x100b34c78 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x700>
100b34c28:     	ldr	x8, [x24, #0x8]
100b34c2c:     	ldr	x8, [x8, #0x30]
100b34c30:     	mov	x0, x24
100b34c34:     	blr	x8
100b34c38:     	ldr	x8, [x23]
100b34c3c:     	subs	x8, x8, #0x1
100b34c40:     	str	x8, [x23]
100b34c44:     	b.ne	0x100b34b60 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x5e8>
100b34c48:     	ldr	x8, [x23, #0x8]
100b34c4c:     	ldr	x8, [x8, #0x30]
100b34c50:     	mov	x0, x23
100b34c54:     	blr	x8
100b34c58:     	cbnz	x25, 0x100b34b64 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x5ec>
100b34c5c:     	ldr	q0, [x20, #0x60]
100b34c60:     	str	q0, [sp, #0x70]
100b34c64:     	ldr	x8, [x20, #0x70]
100b34c68:     	str	x8, [sp, #0x80]
100b34c6c:     	stp	xzr, xzr, [x20, #0x68]
100b34c70:     	str	xzr, [x20, #0x60]
100b34c74:     	mov	w25, #0x87              ; =135
100b34c78:     	ldr	q0, [sp, #0x70]
100b34c7c:     	str	q0, [sp, #0x30]
100b34c80:     	ldr	x8, [sp, #0x80]
100b34c84:     	str	x8, [sp, #0x40]
100b34c88:     	stp	xzr, xzr, [sp, #0x78]
100b34c8c:     	str	xzr, [sp, #0x70]
100b34c90:     	ldr	x8, [x22]
100b34c94:     	subs	x8, x8, #0x1
100b34c98:     	str	x8, [x22]
100b34c9c:     	b.ne	0x100b34cb0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x738>
100b34ca0:     	ldr	x8, [x22, #0x8]
100b34ca4:     	ldr	x8, [x8, #0x30]
100b34ca8:     	mov	x0, x22
100b34cac:     	blr	x8
100b34cb0:     	ldr	q0, [sp, #0x30]
100b34cb4:     	str	q0, [sp, #0x70]
100b34cb8:     	ldr	x8, [sp, #0x40]
100b34cbc:     	str	x8, [sp, #0x80]
100b34cc0:     	ldr	q0, [sp, #0x70]
100b34cc4:     	str	q0, [sp, #0x10]
100b34cc8:     	ldr	x8, [sp, #0x80]
100b34ccc:     	str	x8, [sp, #0x20]
100b34cd0:     	stp	xzr, xzr, [sp, #0x78]
100b34cd4:     	str	xzr, [sp, #0x70]
100b34cd8:     	ldr	x0, [x20, #0x140]
100b34cdc:     	str	x28, [x20, #0x140]
100b34ce0:     	cbz	x0, 0x100b34cf4 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x77c>
100b34ce4:     	ldr	x8, [x0]
100b34ce8:     	subs	x8, x8, #0x1
100b34cec:     	str	x8, [x0]
100b34cf0:     	b.eq	0x100b34d3c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x7c4>
100b34cf4:     	ldr	q0, [sp, #0x10]
100b34cf8:     	str	q0, [sp, #0x70]
100b34cfc:     	ldr	x22, [sp, #0x20]
100b34d00:     	str	x22, [sp, #0x80]
100b34d04:     	cbz	x22, 0x100b34d5c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x7e4>
100b34d08:     	ldr	x8, [x22, #0x18]
100b34d0c:     	cmp	x8, x21
100b34d10:     	b.eq	0x100b34d9c <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x824>
100b34d14:     	mov	x0, x21
100b34d18:     	mov	x1, x25
100b34d1c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b34d20:     	str	x22, [x0, #0x10]
100b34d24:     	ldr	x8, [x22]
100b34d28:     	add	x8, x8, #0x1
100b34d2c:     	str	x8, [x22]
100b34d30:     	ldr	x8, [sp, #0x80]
100b34d34:     	cbnz	x8, 0x100b34d70 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x7f8>
100b34d38:     	b	0x100b34d98 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x820>
100b34d3c:     	ldr	x8, [x0, #0x8]
100b34d40:     	ldr	x8, [x8, #0x30]
100b34d44:     	blr	x8
100b34d48:     	ldr	q0, [sp, #0x10]
100b34d4c:     	str	q0, [sp, #0x70]
100b34d50:     	ldr	x22, [sp, #0x20]
100b34d54:     	str	x22, [sp, #0x80]
100b34d58:     	cbnz	x22, 0x100b34d08 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x790>
100b34d5c:     	mov	x0, x21
100b34d60:     	mov	x1, x25
100b34d64:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b34d68:     	ldr	x8, [sp, #0x80]
100b34d6c:     	cbz	x8, 0x100b34d98 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x820>
100b34d70:     	ldr	x9, [x8]
100b34d74:     	subs	x9, x9, #0x1
100b34d78:     	str	x9, [x8]
100b34d7c:     	b.ne	0x100b34d98 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x820>
100b34d80:     	ldr	x9, [x8, #0x8]
100b34d84:     	ldr	x9, [x9, #0x30]
100b34d88:     	mov	x22, x0
100b34d8c:     	mov	x0, x8
100b34d90:     	blr	x9
100b34d94:     	mov	x0, x22
100b34d98:     	str	x0, [sp, #0x80]
100b34d9c:     	stp	x19, xzr, [sp]
100b34da0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100b34da4:     	add	x1, x1, #0x9e6
100b34da8:     	mov	x0, x21
100b34dac:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100b34db0:     	adrp	x22, 0x102613000 <_mod_consts+0x22d0>
100b34db4:     	ldr	x0, [x22, #0xd90]
100b34db8:     	cmp	x21, x0
100b34dbc:     	b.ne	0x100b34de0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x868>
100b34dc0:     	ldr	x8, [x0]
100b34dc4:     	subs	x8, x8, #0x1
100b34dc8:     	str	x8, [x0]
100b34dcc:     	b.ne	0x100b34ddc <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x864>
100b34dd0:     	ldr	x8, [x0, #0x8]
100b34dd4:     	ldr	x8, [x8, #0x30]
100b34dd8:     	blr	x8
100b34ddc:     	str	xzr, [x22, #0xd90]
100b34de0:     	ldr	x8, [x20, #0x38]
100b34de4:     	ldr	x9, [x8, #0x8]
100b34de8:     	ldp	x21, x9, [x9, #0x28]
100b34dec:     	str	x9, [x8, #0x8]
100b34df0:     	mov	w8, #-0x1               ; =-1
100b34df4:     	str	w8, [x21, #0x40]
100b34df8:     	ldr	x0, [x21, #0x10]
100b34dfc:     	cbz	x0, 0x100b34e14 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x89c>
100b34e00:     	str	xzr, [x21, #0x10]
100b34e04:     	ldr	x8, [x0]
100b34e08:     	subs	x8, x8, #0x1
100b34e0c:     	str	x8, [x0]
100b34e10:     	b.eq	0x100b34ee0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x968>
100b34e14:     	ldr	x8, [x21]
100b34e18:     	subs	x8, x8, #0x1
100b34e1c:     	str	x8, [x21]
100b34e20:     	b.eq	0x100b34efc <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x984>
100b34e24:     	str	xzr, [x21, #0x88]
100b34e28:     	ldr	x8, [x19]
100b34e2c:     	subs	x8, x8, #0x1
100b34e30:     	str	x8, [x19]
100b34e34:     	b.eq	0x100b34f20 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x9a8>
100b34e38:     	ldr	x8, [sp, #0x80]
100b34e3c:     	ldp	x0, x21, [x20, #0x60]
100b34e40:     	ldr	x19, [x20, #0x70]
100b34e44:     	ldr	q0, [sp, #0x70]
100b34e48:     	str	q0, [x20, #0x60]
100b34e4c:     	str	x8, [x20, #0x70]
100b34e50:     	cbz	x0, 0x100b34e70 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x8f8>
100b34e54:     	ldr	x8, [x0]
100b34e58:     	subs	x8, x8, #0x1
100b34e5c:     	str	x8, [x0]
100b34e60:     	b.ne	0x100b34e70 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x8f8>
100b34e64:     	ldr	x8, [x0, #0x8]
100b34e68:     	ldr	x8, [x8, #0x30]
100b34e6c:     	blr	x8
100b34e70:     	cbz	x21, 0x100b34e94 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x91c>
100b34e74:     	ldr	x8, [x21]
100b34e78:     	subs	x8, x8, #0x1
100b34e7c:     	str	x8, [x21]
100b34e80:     	b.ne	0x100b34e94 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x91c>
100b34e84:     	ldr	x8, [x21, #0x8]
100b34e88:     	ldr	x8, [x8, #0x30]
100b34e8c:     	mov	x0, x21
100b34e90:     	blr	x8
100b34e94:     	mov	x25, #0x0               ; =0
100b34e98:     	cbz	x19, 0x100b34ebc <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x944>
100b34e9c:     	ldr	x8, [x19]
100b34ea0:     	subs	x8, x8, #0x1
100b34ea4:     	str	x8, [x19]
100b34ea8:     	b.ne	0x100b34ebc <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x944>
100b34eac:     	ldr	x8, [x19, #0x8]
100b34eb0:     	ldr	x8, [x8, #0x30]
100b34eb4:     	mov	x0, x19
100b34eb8:     	blr	x8
100b34ebc:     	mov	x0, x25
100b34ec0:     	ldp	x29, x30, [sp, #0xe0]
100b34ec4:     	ldp	x20, x19, [sp, #0xd0]
100b34ec8:     	ldp	x22, x21, [sp, #0xc0]
100b34ecc:     	ldp	x24, x23, [sp, #0xb0]
100b34ed0:     	ldp	x26, x25, [sp, #0xa0]
100b34ed4:     	ldp	x28, x27, [sp, #0x90]
100b34ed8:     	add	sp, sp, #0xf0
100b34edc:     	ret
100b34ee0:     	ldr	x8, [x0, #0x8]
100b34ee4:     	ldr	x8, [x8, #0x30]
100b34ee8:     	blr	x8
100b34eec:     	ldr	x8, [x21]
100b34ef0:     	subs	x8, x8, #0x1
100b34ef4:     	str	x8, [x21]
100b34ef8:     	b.ne	0x100b34e24 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x8ac>
100b34efc:     	ldr	x8, [x21, #0x8]
100b34f00:     	ldr	x8, [x8, #0x30]
100b34f04:     	mov	x0, x21
100b34f08:     	blr	x8
100b34f0c:     	str	xzr, [x21, #0x88]
100b34f10:     	ldr	x8, [x19]
100b34f14:     	subs	x8, x8, #0x1
100b34f18:     	str	x8, [x19]
100b34f1c:     	b.ne	0x100b34e38 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x8c0>
100b34f20:     	ldr	x8, [x19, #0x8]
100b34f24:     	ldr	x8, [x8, #0x30]
100b34f28:     	mov	x0, x19
100b34f2c:     	blr	x8
100b34f30:     	b	0x100b34e38 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x8c0>
100b34f34:     	mov	w25, #0x7f              ; =127
100b34f38:     	ldr	x8, [sp, #0x80]
100b34f3c:     	cbnz	x8, 0x100b34a64 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x4ec>
100b34f40:     	b	0x100b34cc0 <_impl_backend$services$dreamina_route_service$$$function__11__logout_response+0x748>

0000000100b34f44 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response>:
100b34f44:     	sub	sp, sp, #0x120
100b34f48:     	stp	x28, x27, [sp, #0xc0]
100b34f4c:     	stp	x26, x25, [sp, #0xd0]
100b34f50:     	stp	x24, x23, [sp, #0xe0]
100b34f54:     	stp	x22, x21, [sp, #0xf0]
100b34f58:     	stp	x20, x19, [sp, #0x100]
100b34f5c:     	stp	x29, x30, [sp, #0x110]
100b34f60:     	add	x29, sp, #0x110
100b34f64:     	mov	x22, x0
100b34f68:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b34f6c:     	ldr	x8, [x8, #0x10]
100b34f70:     	ldr	x8, [x8]
100b34f74:     	stur	x8, [x29, #-0x60]
100b34f78:     	ldp	x21, x28, [x2]
100b34f7c:     	ldr	x19, [x2, #0x10]
100b34f80:     	stp	xzr, xzr, [sp, #0x50]
100b34f84:     	str	xzr, [sp, #0x60]
100b34f88:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b34f8c:     	ldr	x23, [x8, #0xd98]
100b34f90:     	cbz	x23, 0x100b34fd0 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x8c>
100b34f94:     	ldr	x8, [x23]
100b34f98:     	cmp	x8, #0x2
100b34f9c:     	b.lt	0x100b34fac <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x68>
100b34fa0:     	sub	x8, x8, #0x1
100b34fa4:     	str	x8, [x23]
100b34fa8:     	b	0x100b34fd0 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x8c>
100b34fac:     	ldr	x9, [x23, #0x10]
100b34fb0:     	cbz	x9, 0x100b34ff8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xb4>
100b34fb4:     	subs	x8, x8, #0x1
100b34fb8:     	str	x8, [x23]
100b34fbc:     	b.ne	0x100b34fd0 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x8c>
100b34fc0:     	ldr	x8, [x23, #0x8]
100b34fc4:     	ldr	x8, [x8, #0x30]
100b34fc8:     	mov	x0, x23
100b34fcc:     	blr	x8
100b34fd0:     	adrp	x20, 0x102613000 <_mod_consts+0x22d0>
100b34fd4:     	add	x20, x20, #0xd10
100b34fd8:     	ldr	x1, [x20]
100b34fdc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100b34fe0:     	ldr	x2, [x8, #0xc40]
100b34fe4:     	mov	x0, x22
100b34fe8:     	mov	w3, #0x20               ; =32
100b34fec:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100b34ff0:     	mov	x23, x0
100b34ff4:     	str	x0, [x20, #0x88]
100b34ff8:     	ldr	x9, [x22, #0x38]
100b34ffc:     	add	x10, x23, #0x58
100b35000:     	ldr	x8, [x9, #0x8]
100b35004:     	str	x8, [x23, #0x88]
100b35008:     	str	x10, [x9, #0x8]
100b3500c:     	cbz	x8, 0x100b35058 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x114>
100b35010:     	ldrb	w9, [x8, #0x45]
100b35014:     	cmp	w9, #0x1
100b35018:     	b.eq	0x100b35038 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xf4>
100b3501c:     	ldr	x9, [x8, #0x38]
100b35020:     	ldr	x10, [x8, #0x20]
100b35024:     	ldrsw	x11, [x10, #0xa8]
100b35028:     	add	x10, x10, x11, lsl #1
100b3502c:     	add	x10, x10, #0xb8
100b35030:     	cmp	x9, x10
100b35034:     	b.lo	0x100b35058 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x114>
100b35038:     	ldr	x9, [x23, #0x80]
100b3503c:     	cbz	x9, 0x100b35058 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x114>
100b35040:     	ldr	x8, [x8, #0x28]
100b35044:     	str	x8, [x9, #0x10]
100b35048:     	cbz	x8, 0x100b35058 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x114>
100b3504c:     	ldr	x9, [x8]
100b35050:     	add	x9, x9, #0x1
100b35054:     	str	x9, [x8]
100b35058:     	str	wzr, [x23, #0x40]
100b3505c:     	ldr	x8, [x23]
100b35060:     	add	x8, x8, #0x1
100b35064:     	str	x8, [x23]
100b35068:     	adrp	x27, 0x102613000 <_mod_consts+0x22d0>
100b3506c:     	ldr	x2, [x27, #0xec0]
100b35070:     	mov	x0, x22
100b35074:     	mov	x1, x21
100b35078:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3507c:     	cbz	x0, 0x100b351cc <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x288>
100b35080:     	mov	x24, x0
100b35084:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b35088:     	ldr	x1, [x8, #0xf10]
100b3508c:     	mov	x0, x22
100b35090:     	bl	0x10240e0dc <_DICT_COPY>
100b35094:     	mov	x26, x0
100b35098:     	mov	x0, x22
100b3509c:     	mov	w1, #0x2                ; =2
100b350a0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100b350a4:     	mov	x25, x0
100b350a8:     	str	x26, [x0, #0x18]
100b350ac:     	mov	w8, #0x94               ; =148
100b350b0:     	str	w8, [x23, #0x28]
100b350b4:     	mov	x0, x22
100b350b8:     	mov	x1, x19
100b350bc:     	mov	x2, x28
100b350c0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b350c4:     	cbz	x0, 0x100b35128 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x1e4>
100b350c8:     	str	x0, [x25, #0x20]
100b350cc:     	stur	x25, [x29, #-0x80]
100b350d0:     	sub	x1, x29, #0x80
100b350d4:     	mov	x0, x22
100b350d8:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
100b350dc:     	cbz	x0, 0x100b35168 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x224>
100b350e0:     	mov	x26, x0
100b350e4:     	mov	w8, #0x91               ; =145
100b350e8:     	str	w8, [x23, #0x28]
100b350ec:     	mov	x0, x22
100b350f0:     	mov	x1, x24
100b350f4:     	mov	x2, x26
100b350f8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b350fc:     	mov	x25, x0
100b35100:     	ldr	x8, [x24]
100b35104:     	subs	x8, x8, #0x1
100b35108:     	str	x8, [x24]
100b3510c:     	b.eq	0x100b35198 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x254>
100b35110:     	ldr	x8, [x26]
100b35114:     	subs	x8, x8, #0x1
100b35118:     	str	x8, [x26]
100b3511c:     	b.eq	0x100b351b8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x274>
100b35120:     	cbnz	x25, 0x100b35654 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x710>
100b35124:     	b	0x100b351cc <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x288>
100b35128:     	ldr	q0, [x22, #0x60]
100b3512c:     	str	q0, [sp, #0x50]
100b35130:     	ldr	x8, [x22, #0x70]
100b35134:     	str	x8, [sp, #0x60]
100b35138:     	stp	xzr, xzr, [x22, #0x68]
100b3513c:     	str	xzr, [x22, #0x60]
100b35140:     	ldr	x8, [x24]
100b35144:     	subs	x8, x8, #0x1
100b35148:     	str	x8, [x24]
100b3514c:     	b.eq	0x100b3548c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x548>
100b35150:     	ldr	x8, [x25]
100b35154:     	subs	x8, x8, #0x1
100b35158:     	str	x8, [x25]
100b3515c:     	b.eq	0x100b354ac <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x568>
100b35160:     	mov	w1, #0x94               ; =148
100b35164:     	b	0x100b351e8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x2a4>
100b35168:     	ldr	q0, [x22, #0x60]
100b3516c:     	str	q0, [sp, #0x50]
100b35170:     	ldr	x8, [x22, #0x70]
100b35174:     	str	x8, [sp, #0x60]
100b35178:     	stp	xzr, xzr, [x22, #0x68]
100b3517c:     	str	xzr, [x22, #0x60]
100b35180:     	ldr	x8, [x24]
100b35184:     	subs	x8, x8, #0x1
100b35188:     	str	x8, [x24]
100b3518c:     	b.eq	0x100b35560 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x61c>
100b35190:     	mov	w1, #0x92               ; =146
100b35194:     	b	0x100b351e8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x2a4>
100b35198:     	ldr	x8, [x24, #0x8]
100b3519c:     	ldr	x8, [x8, #0x30]
100b351a0:     	mov	x0, x24
100b351a4:     	blr	x8
100b351a8:     	ldr	x8, [x26]
100b351ac:     	subs	x8, x8, #0x1
100b351b0:     	str	x8, [x26]
100b351b4:     	b.ne	0x100b35120 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x1dc>
100b351b8:     	ldr	x8, [x26, #0x8]
100b351bc:     	ldr	x8, [x8, #0x30]
100b351c0:     	mov	x0, x26
100b351c4:     	blr	x8
100b351c8:     	cbnz	x25, 0x100b35654 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x710>
100b351cc:     	ldr	q0, [x22, #0x60]
100b351d0:     	str	q0, [sp, #0x50]
100b351d4:     	ldr	x8, [x22, #0x70]
100b351d8:     	str	x8, [sp, #0x60]
100b351dc:     	stp	xzr, xzr, [x22, #0x68]
100b351e0:     	str	xzr, [x22, #0x60]
100b351e4:     	mov	w1, #0x91               ; =145
100b351e8:     	ldr	q0, [sp, #0x50]
100b351ec:     	stur	q0, [x29, #-0x80]
100b351f0:     	ldr	x8, [sp, #0x60]
100b351f4:     	stur	x8, [x29, #-0x70]
100b351f8:     	stp	xzr, xzr, [sp, #0x58]
100b351fc:     	str	xzr, [sp, #0x50]
100b35200:     	ldr	x20, [x22, #0x140]
100b35204:     	cbz	x20, 0x100b35214 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x2d0>
100b35208:     	ldr	x8, [x20]
100b3520c:     	add	x8, x8, #0x1
100b35210:     	str	x8, [x20]
100b35214:     	ldur	x24, [x29, #-0x70]
100b35218:     	mov	x0, x23
100b3521c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b35220:     	cbz	x24, 0x100b35234 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x2f0>
100b35224:     	str	x24, [x0, #0x10]
100b35228:     	ldr	x8, [x24]
100b3522c:     	add	x8, x8, #0x1
100b35230:     	str	x8, [x24]
100b35234:     	ldur	x8, [x29, #-0x70]
100b35238:     	cbz	x8, 0x100b35264 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x320>
100b3523c:     	ldr	x9, [x8]
100b35240:     	subs	x9, x9, #0x1
100b35244:     	str	x9, [x8]
100b35248:     	b.ne	0x100b35264 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x320>
100b3524c:     	ldr	x9, [x8, #0x8]
100b35250:     	ldr	x9, [x9, #0x30]
100b35254:     	mov	x24, x0
100b35258:     	mov	x0, x8
100b3525c:     	blr	x9
100b35260:     	mov	x0, x24
100b35264:     	stur	x0, [x29, #-0x70]
100b35268:     	sub	x1, x29, #0x80
100b3526c:     	mov	x0, x22
100b35270:     	bl	0x100b320e4 <_PUBLISH_CURRENT_EXCEPTION>
100b35274:     	ldr	x8, [x22, #0x140]
100b35278:     	ldr	x1, [x8, #0x8]
100b3527c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b35280:     	ldr	x8, [x8, #0x1e8]
100b35284:     	ldr	x2, [x8]
100b35288:     	mov	x0, x22
100b3528c:     	bl	0x100b32224 <_EXCEPTION_MATCH_BOOL>
100b35290:     	ldr	x24, [x22, #0x140]
100b35294:     	cbz	w0, 0x100b35320 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x3dc>
100b35298:     	ldr	x8, [x24]
100b3529c:     	add	x8, x8, #0x1
100b352a0:     	str	x8, [x24]
100b352a4:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b352a8:     	ldr	x2, [x8, #0xe98]
100b352ac:     	mov	x0, x22
100b352b0:     	mov	x1, x21
100b352b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b352b8:     	cbz	x0, 0x100b354f8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x5b4>
100b352bc:     	mov	x26, x0
100b352c0:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b352c4:     	ldr	x25, [x8, #0xf28]
100b352c8:     	mov	x0, x24
100b352cc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b352d0:     	cbz	x0, 0x100b3541c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x4d8>
100b352d4:     	mov	x27, x0
100b352d8:     	mov	w8, #0x98               ; =152
100b352dc:     	str	w8, [x23, #0x28]
100b352e0:     	stp	x25, x0, [sp, #0x70]
100b352e4:     	add	x2, sp, #0x70
100b352e8:     	mov	x0, x22
100b352ec:     	mov	x1, x26
100b352f0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100b352f4:     	mov	x25, x0
100b352f8:     	ldr	x8, [x26]
100b352fc:     	subs	x8, x8, #0x1
100b35300:     	str	x8, [x26]
100b35304:     	b.eq	0x100b354c4 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x580>
100b35308:     	ldr	x8, [x27]
100b3530c:     	subs	x8, x8, #0x1
100b35310:     	str	x8, [x27]
100b35314:     	b.eq	0x100b354e4 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x5a0>
100b35318:     	cbnz	x25, 0x100b3560c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x6c8>
100b3531c:     	b	0x100b354f8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x5b4>
100b35320:     	ldr	x1, [x24, #0x8]
100b35324:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b35328:     	ldr	x8, [x8, #0xe0]
100b3532c:     	ldr	x2, [x8]
100b35330:     	mov	x0, x22
100b35334:     	bl	0x100b32224 <_EXCEPTION_MATCH_BOOL>
100b35338:     	cbz	w0, 0x100b35458 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x514>
100b3533c:     	ldr	x24, [x22, #0x140]
100b35340:     	ldr	x8, [x24]
100b35344:     	add	x8, x8, #0x1
100b35348:     	str	x8, [x24]
100b3534c:     	ldr	x2, [x27, #0xec0]
100b35350:     	mov	x0, x22
100b35354:     	mov	x1, x21
100b35358:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3535c:     	cbz	x0, 0x100b356c0 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x77c>
100b35360:     	mov	x27, x0
100b35364:     	str	x28, [sp, #0x28]
100b35368:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b3536c:     	add	x28, x28, #0xe00
100b35370:     	ldr	x25, [x28, #0xc8]
100b35374:     	mov	w0, #0x2                ; =2
100b35378:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100b3537c:     	mov	x26, x0
100b35380:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b35384:     	ldr	x2, [x2, #0x380]
100b35388:     	mov	x1, x25
100b3538c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b35390:     	ldr	x28, [x28]
100b35394:     	mov	x0, x24
100b35398:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b3539c:     	cbz	x0, 0x100b35578 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x634>
100b353a0:     	mov	x25, x0
100b353a4:     	mov	x0, x26
100b353a8:     	mov	x1, x28
100b353ac:     	mov	x2, x25
100b353b0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b353b4:     	ldr	x8, [x25]
100b353b8:     	subs	x8, x8, #0x1
100b353bc:     	str	x8, [x25]
100b353c0:     	b.ne	0x100b353d4 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x490>
100b353c4:     	ldr	x8, [x25, #0x8]
100b353c8:     	ldr	x8, [x8, #0x30]
100b353cc:     	mov	x0, x25
100b353d0:     	blr	x8
100b353d4:     	mov	w8, #0x9a               ; =154
100b353d8:     	str	w8, [x23, #0x28]
100b353dc:     	mov	x0, x22
100b353e0:     	mov	x1, x27
100b353e4:     	mov	x2, x26
100b353e8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b353ec:     	mov	x25, x0
100b353f0:     	ldr	x8, [x27]
100b353f4:     	subs	x8, x8, #0x1
100b353f8:     	str	x8, [x27]
100b353fc:     	ldr	x28, [sp, #0x28]
100b35400:     	b.eq	0x100b355d8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x694>
100b35404:     	ldr	x8, [x26]
100b35408:     	subs	x8, x8, #0x1
100b3540c:     	str	x8, [x26]
100b35410:     	b.eq	0x100b355f8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x6b4>
100b35414:     	cbnz	x25, 0x100b3560c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x6c8>
100b35418:     	b	0x100b356c0 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x77c>
100b3541c:     	ldr	q0, [x22, #0x60]
100b35420:     	str	q0, [sp, #0x50]
100b35424:     	ldr	x8, [x22, #0x70]
100b35428:     	str	x8, [sp, #0x60]
100b3542c:     	stp	xzr, xzr, [x22, #0x68]
100b35430:     	str	xzr, [x22, #0x60]
100b35434:     	ldr	x8, [x26]
100b35438:     	subs	x8, x8, #0x1
100b3543c:     	str	x8, [x26]
100b35440:     	b.ne	0x100b35510 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x5cc>
100b35444:     	ldr	x8, [x26, #0x8]
100b35448:     	ldr	x8, [x8, #0x30]
100b3544c:     	mov	x0, x26
100b35450:     	blr	x8
100b35454:     	b	0x100b35510 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x5cc>
100b35458:     	add	x1, sp, #0x50
100b3545c:     	mov	x0, x22
100b35460:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100b35464:     	tbz	w0, #0x0, 0x100b35a88 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xb44>
100b35468:     	mov	w1, #0x0                ; =0
100b3546c:     	ldr	x8, [sp, #0x60]
100b35470:     	cbz	x8, 0x100b35724 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x7e0>
100b35474:     	ldr	x9, [x8, #0x18]
100b35478:     	cmp	x9, x23
100b3547c:     	b.ne	0x100b35724 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x7e0>
100b35480:     	ldr	w8, [x8, #0x24]
100b35484:     	str	w8, [x23, #0x28]
100b35488:     	b	0x100b35724 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x7e0>
100b3548c:     	ldr	x8, [x24, #0x8]
100b35490:     	ldr	x8, [x8, #0x30]
100b35494:     	mov	x0, x24
100b35498:     	blr	x8
100b3549c:     	ldr	x8, [x25]
100b354a0:     	subs	x8, x8, #0x1
100b354a4:     	str	x8, [x25]
100b354a8:     	b.ne	0x100b35160 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x21c>
100b354ac:     	ldr	x8, [x25, #0x8]
100b354b0:     	ldr	x8, [x8, #0x30]
100b354b4:     	mov	x0, x25
100b354b8:     	blr	x8
100b354bc:     	mov	w1, #0x94               ; =148
100b354c0:     	b	0x100b351e8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x2a4>
100b354c4:     	ldr	x8, [x26, #0x8]
100b354c8:     	ldr	x8, [x8, #0x30]
100b354cc:     	mov	x0, x26
100b354d0:     	blr	x8
100b354d4:     	ldr	x8, [x27]
100b354d8:     	subs	x8, x8, #0x1
100b354dc:     	str	x8, [x27]
100b354e0:     	b.ne	0x100b35318 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x3d4>
100b354e4:     	ldr	x8, [x27, #0x8]
100b354e8:     	ldr	x8, [x8, #0x30]
100b354ec:     	mov	x0, x27
100b354f0:     	blr	x8
100b354f4:     	cbnz	x25, 0x100b3560c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x6c8>
100b354f8:     	ldr	q0, [x22, #0x60]
100b354fc:     	str	q0, [sp, #0x50]
100b35500:     	ldr	x8, [x22, #0x70]
100b35504:     	str	x8, [sp, #0x60]
100b35508:     	stp	xzr, xzr, [x22, #0x68]
100b3550c:     	str	xzr, [x22, #0x60]
100b35510:     	ldr	q0, [sp, #0x50]
100b35514:     	str	q0, [sp, #0x70]
100b35518:     	ldr	x8, [sp, #0x60]
100b3551c:     	str	x8, [sp, #0x80]
100b35520:     	stp	xzr, xzr, [sp, #0x58]
100b35524:     	str	xzr, [sp, #0x50]
100b35528:     	ldr	x8, [x24]
100b3552c:     	subs	x8, x8, #0x1
100b35530:     	str	x8, [x24]
100b35534:     	b.ne	0x100b35548 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x604>
100b35538:     	ldr	x8, [x24, #0x8]
100b3553c:     	ldr	x8, [x8, #0x30]
100b35540:     	mov	x0, x24
100b35544:     	blr	x8
100b35548:     	ldr	q0, [sp, #0x70]
100b3554c:     	str	q0, [sp, #0x50]
100b35550:     	ldr	x8, [sp, #0x80]
100b35554:     	str	x8, [sp, #0x60]
100b35558:     	mov	w1, #0x98               ; =152
100b3555c:     	b	0x100b35724 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x7e0>
100b35560:     	ldr	x8, [x24, #0x8]
100b35564:     	ldr	x8, [x8, #0x30]
100b35568:     	mov	x0, x24
100b3556c:     	blr	x8
100b35570:     	mov	w1, #0x92               ; =146
100b35574:     	b	0x100b351e8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x2a4>
100b35578:     	ldr	q0, [x22, #0x60]
100b3557c:     	str	q0, [sp, #0x50]
100b35580:     	ldr	x8, [x22, #0x70]
100b35584:     	str	x8, [sp, #0x60]
100b35588:     	stp	xzr, xzr, [x22, #0x68]
100b3558c:     	str	xzr, [x22, #0x60]
100b35590:     	ldr	x8, [x27]
100b35594:     	subs	x8, x8, #0x1
100b35598:     	str	x8, [x27]
100b3559c:     	ldr	x28, [sp, #0x28]
100b355a0:     	b.ne	0x100b355b4 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x670>
100b355a4:     	ldr	x8, [x27, #0x8]
100b355a8:     	ldr	x8, [x8, #0x30]
100b355ac:     	mov	x0, x27
100b355b0:     	blr	x8
100b355b4:     	ldr	x8, [x26]
100b355b8:     	subs	x8, x8, #0x1
100b355bc:     	str	x8, [x26]
100b355c0:     	b.ne	0x100b356d8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x794>
100b355c4:     	ldr	x8, [x26, #0x8]
100b355c8:     	ldr	x8, [x8, #0x30]
100b355cc:     	mov	x0, x26
100b355d0:     	blr	x8
100b355d4:     	b	0x100b356d8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x794>
100b355d8:     	ldr	x8, [x27, #0x8]
100b355dc:     	ldr	x8, [x8, #0x30]
100b355e0:     	mov	x0, x27
100b355e4:     	blr	x8
100b355e8:     	ldr	x8, [x26]
100b355ec:     	subs	x8, x8, #0x1
100b355f0:     	str	x8, [x26]
100b355f4:     	b.ne	0x100b35414 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x4d0>
100b355f8:     	ldr	x8, [x26, #0x8]
100b355fc:     	ldr	x8, [x8, #0x30]
100b35600:     	mov	x0, x26
100b35604:     	blr	x8
100b35608:     	cbz	x25, 0x100b356c0 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x77c>
100b3560c:     	ldr	x8, [x24]
100b35610:     	subs	x8, x8, #0x1
100b35614:     	str	x8, [x24]
100b35618:     	b.ne	0x100b3562c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x6e8>
100b3561c:     	ldr	x8, [x24, #0x8]
100b35620:     	ldr	x8, [x8, #0x30]
100b35624:     	mov	x0, x24
100b35628:     	blr	x8
100b3562c:     	ldr	x0, [x22, #0x140]
100b35630:     	str	x20, [x22, #0x140]
100b35634:     	cbz	x0, 0x100b35654 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x710>
100b35638:     	ldr	x8, [x0]
100b3563c:     	subs	x8, x8, #0x1
100b35640:     	str	x8, [x0]
100b35644:     	b.ne	0x100b35654 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x710>
100b35648:     	ldr	x8, [x0, #0x8]
100b3564c:     	ldr	x8, [x8, #0x30]
100b35650:     	blr	x8
100b35654:     	ldr	x8, [x22, #0x38]
100b35658:     	ldr	x9, [x8, #0x8]
100b3565c:     	ldp	x22, x9, [x9, #0x28]
100b35660:     	str	x9, [x8, #0x8]
100b35664:     	mov	w8, #-0x1               ; =-1
100b35668:     	str	w8, [x22, #0x40]
100b3566c:     	ldr	x0, [x22, #0x10]
100b35670:     	cbz	x0, 0x100b35688 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x744>
100b35674:     	str	xzr, [x22, #0x10]
100b35678:     	ldr	x8, [x0]
100b3567c:     	subs	x8, x8, #0x1
100b35680:     	str	x8, [x0]
100b35684:     	b.eq	0x100b359bc <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xa78>
100b35688:     	ldr	x8, [x22]
100b3568c:     	subs	x8, x8, #0x1
100b35690:     	str	x8, [x22]
100b35694:     	b.eq	0x100b359d8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xa94>
100b35698:     	str	xzr, [x22, #0x88]
100b3569c:     	ldr	x8, [x21]
100b356a0:     	subs	x8, x8, #0x1
100b356a4:     	str	x8, [x21]
100b356a8:     	b.eq	0x100b359fc <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xab8>
100b356ac:     	ldr	x8, [x28]
100b356b0:     	subs	x8, x8, #0x1
100b356b4:     	str	x8, [x28]
100b356b8:     	b.ne	0x100b35a2c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xae8>
100b356bc:     	b	0x100b35a1c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xad8>
100b356c0:     	ldr	q0, [x22, #0x60]
100b356c4:     	str	q0, [sp, #0x50]
100b356c8:     	ldr	x8, [x22, #0x70]
100b356cc:     	str	x8, [sp, #0x60]
100b356d0:     	stp	xzr, xzr, [x22, #0x68]
100b356d4:     	str	xzr, [x22, #0x60]
100b356d8:     	ldr	q0, [sp, #0x50]
100b356dc:     	str	q0, [sp, #0x70]
100b356e0:     	ldr	x8, [sp, #0x60]
100b356e4:     	str	x8, [sp, #0x80]
100b356e8:     	stp	xzr, xzr, [sp, #0x58]
100b356ec:     	str	xzr, [sp, #0x50]
100b356f0:     	ldr	x8, [x24]
100b356f4:     	subs	x8, x8, #0x1
100b356f8:     	str	x8, [x24]
100b356fc:     	b.ne	0x100b35710 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x7cc>
100b35700:     	ldr	x8, [x24, #0x8]
100b35704:     	ldr	x8, [x8, #0x30]
100b35708:     	mov	x0, x24
100b3570c:     	blr	x8
100b35710:     	ldr	q0, [sp, #0x70]
100b35714:     	str	q0, [sp, #0x50]
100b35718:     	ldr	x8, [sp, #0x80]
100b3571c:     	str	x8, [sp, #0x60]
100b35720:     	mov	w1, #0x9a               ; =154
100b35724:     	ldr	q0, [sp, #0x50]
100b35728:     	str	q0, [sp, #0x30]
100b3572c:     	ldr	x8, [sp, #0x60]
100b35730:     	str	x8, [sp, #0x40]
100b35734:     	stp	xzr, xzr, [sp, #0x58]
100b35738:     	str	xzr, [sp, #0x50]
100b3573c:     	ldr	x0, [x22, #0x140]
100b35740:     	str	x20, [x22, #0x140]
100b35744:     	cbz	x0, 0x100b35758 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x814>
100b35748:     	ldr	x8, [x0]
100b3574c:     	subs	x8, x8, #0x1
100b35750:     	str	x8, [x0]
100b35754:     	b.eq	0x100b3579c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x858>
100b35758:     	ldr	q0, [sp, #0x30]
100b3575c:     	str	q0, [sp, #0x50]
100b35760:     	ldr	x20, [sp, #0x40]
100b35764:     	str	x20, [sp, #0x60]
100b35768:     	cbz	x20, 0x100b357c4 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x880>
100b3576c:     	ldr	x8, [x20, #0x18]
100b35770:     	cmp	x8, x23
100b35774:     	b.eq	0x100b35800 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x8bc>
100b35778:     	mov	x0, x23
100b3577c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b35780:     	str	x20, [x0, #0x10]
100b35784:     	ldr	x8, [x20]
100b35788:     	add	x8, x8, #0x1
100b3578c:     	str	x8, [x20]
100b35790:     	ldr	x8, [sp, #0x60]
100b35794:     	cbnz	x8, 0x100b357d4 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x890>
100b35798:     	b	0x100b357fc <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x8b8>
100b3579c:     	ldr	x8, [x0, #0x8]
100b357a0:     	ldr	x8, [x8, #0x30]
100b357a4:     	mov	x20, x1
100b357a8:     	blr	x8
100b357ac:     	mov	x1, x20
100b357b0:     	ldr	q0, [sp, #0x30]
100b357b4:     	str	q0, [sp, #0x50]
100b357b8:     	ldr	x20, [sp, #0x40]
100b357bc:     	str	x20, [sp, #0x60]
100b357c0:     	cbnz	x20, 0x100b3576c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x828>
100b357c4:     	mov	x0, x23
100b357c8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b357cc:     	ldr	x8, [sp, #0x60]
100b357d0:     	cbz	x8, 0x100b357fc <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x8b8>
100b357d4:     	ldr	x9, [x8]
100b357d8:     	subs	x9, x9, #0x1
100b357dc:     	str	x9, [x8]
100b357e0:     	b.ne	0x100b357fc <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x8b8>
100b357e4:     	ldr	x9, [x8, #0x8]
100b357e8:     	ldr	x9, [x9, #0x30]
100b357ec:     	mov	x20, x0
100b357f0:     	mov	x0, x8
100b357f4:     	blr	x9
100b357f8:     	mov	x0, x20
100b357fc:     	str	x0, [sp, #0x60]
100b35800:     	stp	x19, xzr, [sp, #0x10]
100b35804:     	stp	x21, x28, [sp]
100b35808:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100b3580c:     	add	x1, x1, #0xc2b
100b35810:     	mov	x0, x23
100b35814:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100b35818:     	adrp	x20, 0x102613000 <_mod_consts+0x22d0>
100b3581c:     	ldr	x0, [x20, #0xd98]
100b35820:     	cmp	x23, x0
100b35824:     	b.ne	0x100b35848 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x904>
100b35828:     	ldr	x8, [x0]
100b3582c:     	subs	x8, x8, #0x1
100b35830:     	str	x8, [x0]
100b35834:     	b.ne	0x100b35844 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x900>
100b35838:     	ldr	x8, [x0, #0x8]
100b3583c:     	ldr	x8, [x8, #0x30]
100b35840:     	blr	x8
100b35844:     	str	xzr, [x20, #0xd98]
100b35848:     	ldr	x8, [x22, #0x38]
100b3584c:     	ldr	x9, [x8, #0x8]
100b35850:     	ldp	x23, x9, [x9, #0x28]
100b35854:     	str	x9, [x8, #0x8]
100b35858:     	mov	w8, #-0x1               ; =-1
100b3585c:     	str	w8, [x23, #0x40]
100b35860:     	ldr	x0, [x23, #0x10]
100b35864:     	cbz	x0, 0x100b3587c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x938>
100b35868:     	str	xzr, [x23, #0x10]
100b3586c:     	ldr	x8, [x0]
100b35870:     	subs	x8, x8, #0x1
100b35874:     	str	x8, [x0]
100b35878:     	b.eq	0x100b35928 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x9e4>
100b3587c:     	ldr	x8, [x23]
100b35880:     	subs	x8, x8, #0x1
100b35884:     	str	x8, [x23]
100b35888:     	b.eq	0x100b35944 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xa00>
100b3588c:     	str	xzr, [x23, #0x88]
100b35890:     	ldr	x8, [x21]
100b35894:     	subs	x8, x8, #0x1
100b35898:     	str	x8, [x21]
100b3589c:     	b.eq	0x100b35968 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xa24>
100b358a0:     	ldr	x8, [x28]
100b358a4:     	subs	x8, x8, #0x1
100b358a8:     	str	x8, [x28]
100b358ac:     	b.eq	0x100b35988 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xa44>
100b358b0:     	ldr	x8, [x19]
100b358b4:     	subs	x8, x8, #0x1
100b358b8:     	str	x8, [x19]
100b358bc:     	b.eq	0x100b359a8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xa64>
100b358c0:     	ldr	x8, [sp, #0x60]
100b358c4:     	ldp	x0, x20, [x22, #0x60]
100b358c8:     	ldr	x19, [x22, #0x70]
100b358cc:     	ldr	q0, [sp, #0x50]
100b358d0:     	str	q0, [x22, #0x60]
100b358d4:     	str	x8, [x22, #0x70]
100b358d8:     	cbz	x0, 0x100b358f8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x9b4>
100b358dc:     	ldr	x8, [x0]
100b358e0:     	subs	x8, x8, #0x1
100b358e4:     	str	x8, [x0]
100b358e8:     	b.ne	0x100b358f8 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x9b4>
100b358ec:     	ldr	x8, [x0, #0x8]
100b358f0:     	ldr	x8, [x8, #0x30]
100b358f4:     	blr	x8
100b358f8:     	cbz	x20, 0x100b3591c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x9d8>
100b358fc:     	ldr	x8, [x20]
100b35900:     	subs	x8, x8, #0x1
100b35904:     	str	x8, [x20]
100b35908:     	b.ne	0x100b3591c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x9d8>
100b3590c:     	ldr	x8, [x20, #0x8]
100b35910:     	ldr	x8, [x8, #0x30]
100b35914:     	mov	x0, x20
100b35918:     	blr	x8
100b3591c:     	mov	x25, #0x0               ; =0
100b35920:     	cbnz	x19, 0x100b35a2c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xae8>
100b35924:     	b	0x100b35a4c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xb08>
100b35928:     	ldr	x8, [x0, #0x8]
100b3592c:     	ldr	x8, [x8, #0x30]
100b35930:     	blr	x8
100b35934:     	ldr	x8, [x23]
100b35938:     	subs	x8, x8, #0x1
100b3593c:     	str	x8, [x23]
100b35940:     	b.ne	0x100b3588c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x948>
100b35944:     	ldr	x8, [x23, #0x8]
100b35948:     	ldr	x8, [x8, #0x30]
100b3594c:     	mov	x0, x23
100b35950:     	blr	x8
100b35954:     	str	xzr, [x23, #0x88]
100b35958:     	ldr	x8, [x21]
100b3595c:     	subs	x8, x8, #0x1
100b35960:     	str	x8, [x21]
100b35964:     	b.ne	0x100b358a0 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x95c>
100b35968:     	ldr	x8, [x21, #0x8]
100b3596c:     	ldr	x8, [x8, #0x30]
100b35970:     	mov	x0, x21
100b35974:     	blr	x8
100b35978:     	ldr	x8, [x28]
100b3597c:     	subs	x8, x8, #0x1
100b35980:     	str	x8, [x28]
100b35984:     	b.ne	0x100b358b0 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x96c>
100b35988:     	ldr	x8, [x28, #0x8]
100b3598c:     	ldr	x8, [x8, #0x30]
100b35990:     	mov	x0, x28
100b35994:     	blr	x8
100b35998:     	ldr	x8, [x19]
100b3599c:     	subs	x8, x8, #0x1
100b359a0:     	str	x8, [x19]
100b359a4:     	b.ne	0x100b358c0 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x97c>
100b359a8:     	ldr	x8, [x19, #0x8]
100b359ac:     	ldr	x8, [x8, #0x30]
100b359b0:     	mov	x0, x19
100b359b4:     	blr	x8
100b359b8:     	b	0x100b358c0 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x97c>
100b359bc:     	ldr	x8, [x0, #0x8]
100b359c0:     	ldr	x8, [x8, #0x30]
100b359c4:     	blr	x8
100b359c8:     	ldr	x8, [x22]
100b359cc:     	subs	x8, x8, #0x1
100b359d0:     	str	x8, [x22]
100b359d4:     	b.ne	0x100b35698 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x754>
100b359d8:     	ldr	x8, [x22, #0x8]
100b359dc:     	ldr	x8, [x8, #0x30]
100b359e0:     	mov	x0, x22
100b359e4:     	blr	x8
100b359e8:     	str	xzr, [x22, #0x88]
100b359ec:     	ldr	x8, [x21]
100b359f0:     	subs	x8, x8, #0x1
100b359f4:     	str	x8, [x21]
100b359f8:     	b.ne	0x100b356ac <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x768>
100b359fc:     	ldr	x8, [x21, #0x8]
100b35a00:     	ldr	x8, [x8, #0x30]
100b35a04:     	mov	x0, x21
100b35a08:     	blr	x8
100b35a0c:     	ldr	x8, [x28]
100b35a10:     	subs	x8, x8, #0x1
100b35a14:     	str	x8, [x28]
100b35a18:     	b.ne	0x100b35a2c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xae8>
100b35a1c:     	ldr	x8, [x28, #0x8]
100b35a20:     	ldr	x8, [x8, #0x30]
100b35a24:     	mov	x0, x28
100b35a28:     	blr	x8
100b35a2c:     	ldr	x8, [x19]
100b35a30:     	subs	x8, x8, #0x1
100b35a34:     	str	x8, [x19]
100b35a38:     	b.ne	0x100b35a4c <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xb08>
100b35a3c:     	ldr	x8, [x19, #0x8]
100b35a40:     	ldr	x8, [x8, #0x30]
100b35a44:     	mov	x0, x19
100b35a48:     	blr	x8
100b35a4c:     	ldur	x8, [x29, #-0x60]
100b35a50:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b35a54:     	ldr	x9, [x9, #0x10]
100b35a58:     	ldr	x9, [x9]
100b35a5c:     	cmp	x9, x8
100b35a60:     	b.ne	0x100b35a98 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0xb54>
100b35a64:     	mov	x0, x25
100b35a68:     	ldp	x29, x30, [sp, #0x110]
100b35a6c:     	ldp	x20, x19, [sp, #0x100]
100b35a70:     	ldp	x22, x21, [sp, #0xf0]
100b35a74:     	ldp	x24, x23, [sp, #0xe0]
100b35a78:     	ldp	x26, x25, [sp, #0xd0]
100b35a7c:     	ldp	x28, x27, [sp, #0xc0]
100b35a80:     	add	sp, sp, #0x120
100b35a84:     	ret
100b35a88:     	mov	w1, #0x90               ; =144
100b35a8c:     	ldr	x8, [sp, #0x60]
100b35a90:     	cbnz	x8, 0x100b35474 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x530>
100b35a94:     	b	0x100b35724 <_impl_backend$services$dreamina_route_service$$$function__12__submit_response+0x7e0>
100b35a98:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100b35a9c <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response>:
100b35a9c:     	sub	sp, sp, #0xb0
100b35aa0:     	stp	x28, x27, [sp, #0x50]
100b35aa4:     	stp	x26, x25, [sp, #0x60]
100b35aa8:     	stp	x24, x23, [sp, #0x70]
100b35aac:     	stp	x22, x21, [sp, #0x80]
100b35ab0:     	stp	x20, x19, [sp, #0x90]
100b35ab4:     	stp	x29, x30, [sp, #0xa0]
100b35ab8:     	add	x29, sp, #0xa0
100b35abc:     	mov	x22, x0
100b35ac0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b35ac4:     	ldr	x8, [x8, #0x10]
100b35ac8:     	ldr	x8, [x8]
100b35acc:     	str	x8, [sp, #0x48]
100b35ad0:     	ldp	x21, x20, [x2]
100b35ad4:     	ldr	x19, [x2, #0x10]
100b35ad8:     	adrp	x28, 0x102613000 <_mod_consts+0x22d0>
100b35adc:     	ldr	x23, [x28, #0xda0]
100b35ae0:     	cbz	x23, 0x100b35b20 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x84>
100b35ae4:     	ldr	x8, [x23]
100b35ae8:     	cmp	x8, #0x2
100b35aec:     	b.lt	0x100b35afc <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x60>
100b35af0:     	sub	x8, x8, #0x1
100b35af4:     	str	x8, [x23]
100b35af8:     	b	0x100b35b20 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x84>
100b35afc:     	ldr	x9, [x23, #0x10]
100b35b00:     	cbz	x9, 0x100b35b48 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0xac>
100b35b04:     	subs	x8, x8, #0x1
100b35b08:     	str	x8, [x23]
100b35b0c:     	b.ne	0x100b35b20 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x84>
100b35b10:     	ldr	x8, [x23, #0x8]
100b35b14:     	ldr	x8, [x8, #0x30]
100b35b18:     	mov	x0, x23
100b35b1c:     	blr	x8
100b35b20:     	adrp	x24, 0x102613000 <_mod_consts+0x22d0>
100b35b24:     	add	x24, x24, #0xd18
100b35b28:     	ldr	x1, [x24]
100b35b2c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100b35b30:     	ldr	x2, [x8, #0xc40]
100b35b34:     	mov	x0, x22
100b35b38:     	mov	w3, #0x20               ; =32
100b35b3c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100b35b40:     	mov	x23, x0
100b35b44:     	str	x0, [x24, #0x88]
100b35b48:     	ldr	x9, [x22, #0x38]
100b35b4c:     	add	x10, x23, #0x58
100b35b50:     	ldr	x8, [x9, #0x8]
100b35b54:     	str	x8, [x23, #0x88]
100b35b58:     	str	x10, [x9, #0x8]
100b35b5c:     	cbz	x8, 0x100b35ba8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x10c>
100b35b60:     	ldrb	w9, [x8, #0x45]
100b35b64:     	cmp	w9, #0x1
100b35b68:     	b.eq	0x100b35b88 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0xec>
100b35b6c:     	ldr	x9, [x8, #0x38]
100b35b70:     	ldr	x10, [x8, #0x20]
100b35b74:     	ldrsw	x11, [x10, #0xa8]
100b35b78:     	add	x10, x10, x11, lsl #1
100b35b7c:     	add	x10, x10, #0xb8
100b35b80:     	cmp	x9, x10
100b35b84:     	b.lo	0x100b35ba8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x10c>
100b35b88:     	ldr	x9, [x23, #0x80]
100b35b8c:     	cbz	x9, 0x100b35ba8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x10c>
100b35b90:     	ldr	x8, [x8, #0x28]
100b35b94:     	str	x8, [x9, #0x10]
100b35b98:     	cbz	x8, 0x100b35ba8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x10c>
100b35b9c:     	ldr	x9, [x8]
100b35ba0:     	add	x9, x9, #0x1
100b35ba4:     	str	x9, [x8]
100b35ba8:     	str	wzr, [x23, #0x40]
100b35bac:     	ldr	x8, [x23]
100b35bb0:     	add	x8, x8, #0x1
100b35bb4:     	str	x8, [x23]
100b35bb8:     	adrp	x27, 0x102613000 <_mod_consts+0x22d0>
100b35bbc:     	ldr	x2, [x27, #0xdc0]
100b35bc0:     	mov	x0, x22
100b35bc4:     	mov	x1, x21
100b35bc8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b35bcc:     	mov	x24, x0
100b35bd0:     	cbz	x0, 0x100b35c8c <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x1f0>
100b35bd4:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b35bd8:     	ldr	x2, [x8, #0xf30]
100b35bdc:     	mov	x0, x22
100b35be0:     	mov	x1, x24
100b35be4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b35be8:     	mov	x26, x0
100b35bec:     	ldr	x8, [x24]
100b35bf0:     	subs	x8, x8, #0x1
100b35bf4:     	str	x8, [x24]
100b35bf8:     	b.eq	0x100b35c74 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x1d8>
100b35bfc:     	cbz	x26, 0x100b35c88 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x1ec>
100b35c00:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b35c04:     	ldr	x2, [x8, #0xdd0]
100b35c08:     	mov	x0, x22
100b35c0c:     	mov	x1, x21
100b35c10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b35c14:     	cbz	x0, 0x100b35f48 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x4ac>
100b35c18:     	mov	x25, x0
100b35c1c:     	mov	w8, #0x9d               ; =157
100b35c20:     	str	w8, [x23, #0x28]
100b35c24:     	stp	x20, x19, [sp, #0x38]
100b35c28:     	str	x0, [sp, #0x30]
100b35c2c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b35c30:     	ldr	x4, [x8, #0xf38]
100b35c34:     	add	x2, sp, #0x38
100b35c38:     	add	x3, sp, #0x30
100b35c3c:     	mov	x0, x22
100b35c40:     	mov	x1, x26
100b35c44:     	bl	0x10241bfa0 <_CALL_FUNCTION_WITH_ARGS2_KW_SPLIT>
100b35c48:     	mov	x24, x0
100b35c4c:     	ldr	x8, [x26]
100b35c50:     	subs	x8, x8, #0x1
100b35c54:     	str	x8, [x26]
100b35c58:     	b.eq	0x100b35f88 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x4ec>
100b35c5c:     	ldr	x8, [x25]
100b35c60:     	subs	x8, x8, #0x1
100b35c64:     	str	x8, [x25]
100b35c68:     	b.eq	0x100b35fa8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x50c>
100b35c6c:     	cbnz	x24, 0x100b35fbc <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x520>
100b35c70:     	b	0x100b35c8c <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x1f0>
100b35c74:     	ldr	x8, [x24, #0x8]
100b35c78:     	ldr	x8, [x8, #0x30]
100b35c7c:     	mov	x0, x24
100b35c80:     	blr	x8
100b35c84:     	cbnz	x26, 0x100b35c00 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x164>
100b35c88:     	mov	x24, #0x0               ; =0
100b35c8c:     	ldr	q0, [x22, #0x60]
100b35c90:     	str	q0, [sp, #0x20]
100b35c94:     	ldr	x25, [x22, #0x70]
100b35c98:     	str	xzr, [x22, #0x70]
100b35c9c:     	mov	w1, #0x9d               ; =157
100b35ca0:     	stp	xzr, xzr, [x22, #0x60]
100b35ca4:     	cbz	x25, 0x100b35ce0 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x244>
100b35ca8:     	ldr	x8, [x25, #0x18]
100b35cac:     	cmp	x8, x23
100b35cb0:     	b.eq	0x100b35cf0 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x254>
100b35cb4:     	mov	x0, x23
100b35cb8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b35cbc:     	mov	x26, x0
100b35cc0:     	str	x25, [x0, #0x10]
100b35cc4:     	ldr	x8, [x25]
100b35cc8:     	cbnz	x8, 0x100b35cf4 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x258>
100b35ccc:     	ldr	x8, [x25, #0x8]
100b35cd0:     	ldr	x8, [x8, #0x30]
100b35cd4:     	mov	x0, x25
100b35cd8:     	blr	x8
100b35cdc:     	b	0x100b35cf4 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x258>
100b35ce0:     	mov	x0, x23
100b35ce4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b35ce8:     	mov	x26, x0
100b35cec:     	b	0x100b35cf4 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x258>
100b35cf0:     	mov	x26, x25
100b35cf4:     	stp	x19, x24, [sp, #0x10]
100b35cf8:     	stp	x21, x20, [sp]
100b35cfc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100b35d00:     	add	x1, x1, #0xc2b
100b35d04:     	mov	x0, x23
100b35d08:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100b35d0c:     	ldr	x0, [x28, #0xda0]
100b35d10:     	cmp	x23, x0
100b35d14:     	b.ne	0x100b35d38 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x29c>
100b35d18:     	ldr	x8, [x0]
100b35d1c:     	subs	x8, x8, #0x1
100b35d20:     	str	x8, [x0]
100b35d24:     	b.ne	0x100b35d34 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x298>
100b35d28:     	ldr	x8, [x0, #0x8]
100b35d2c:     	ldr	x8, [x8, #0x30]
100b35d30:     	blr	x8
100b35d34:     	str	xzr, [x28, #0xda0]
100b35d38:     	ldr	x8, [x22, #0x38]
100b35d3c:     	ldr	x9, [x8, #0x8]
100b35d40:     	ldp	x23, x9, [x9, #0x28]
100b35d44:     	str	x9, [x8, #0x8]
100b35d48:     	mov	w8, #-0x1               ; =-1
100b35d4c:     	str	w8, [x23, #0x40]
100b35d50:     	ldr	x0, [x23, #0x10]
100b35d54:     	cbz	x0, 0x100b35d6c <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x2d0>
100b35d58:     	str	xzr, [x23, #0x10]
100b35d5c:     	ldr	x8, [x0]
100b35d60:     	subs	x8, x8, #0x1
100b35d64:     	str	x8, [x0]
100b35d68:     	b.eq	0x100b35d88 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x2ec>
100b35d6c:     	ldr	x8, [x23]
100b35d70:     	subs	x8, x8, #0x1
100b35d74:     	str	x8, [x23]
100b35d78:     	b.eq	0x100b35da4 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x308>
100b35d7c:     	str	xzr, [x23, #0x88]
100b35d80:     	cbnz	x24, 0x100b35dbc <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x320>
100b35d84:     	b	0x100b35dcc <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x330>
100b35d88:     	ldr	x8, [x0, #0x8]
100b35d8c:     	ldr	x8, [x8, #0x30]
100b35d90:     	blr	x8
100b35d94:     	ldr	x8, [x23]
100b35d98:     	subs	x8, x8, #0x1
100b35d9c:     	str	x8, [x23]
100b35da0:     	b.ne	0x100b35d7c <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x2e0>
100b35da4:     	ldr	x8, [x23, #0x8]
100b35da8:     	ldr	x8, [x8, #0x30]
100b35dac:     	mov	x0, x23
100b35db0:     	blr	x8
100b35db4:     	str	xzr, [x23, #0x88]
100b35db8:     	cbz	x24, 0x100b35dcc <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x330>
100b35dbc:     	ldr	x8, [x24]
100b35dc0:     	subs	x8, x8, #0x1
100b35dc4:     	str	x8, [x24]
100b35dc8:     	b.eq	0x100b35e18 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x37c>
100b35dcc:     	ldr	x8, [x21]
100b35dd0:     	subs	x8, x8, #0x1
100b35dd4:     	str	x8, [x21]
100b35dd8:     	b.eq	0x100b35e38 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x39c>
100b35ddc:     	ldr	x8, [x20]
100b35de0:     	subs	x8, x8, #0x1
100b35de4:     	str	x8, [x20]
100b35de8:     	b.eq	0x100b35e58 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x3bc>
100b35dec:     	ldr	x8, [x19]
100b35df0:     	subs	x8, x8, #0x1
100b35df4:     	str	x8, [x19]
100b35df8:     	b.eq	0x100b35e78 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x3dc>
100b35dfc:     	ldp	x0, x20, [x22, #0x60]
100b35e00:     	ldr	x19, [x22, #0x70]
100b35e04:     	ldr	q0, [sp, #0x20]
100b35e08:     	str	q0, [x22, #0x60]
100b35e0c:     	str	x26, [x22, #0x70]
100b35e10:     	cbnz	x0, 0x100b35ea0 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x404>
100b35e14:     	b	0x100b35ebc <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x420>
100b35e18:     	ldr	x8, [x24, #0x8]
100b35e1c:     	ldr	x8, [x8, #0x30]
100b35e20:     	mov	x0, x24
100b35e24:     	blr	x8
100b35e28:     	ldr	x8, [x21]
100b35e2c:     	subs	x8, x8, #0x1
100b35e30:     	str	x8, [x21]
100b35e34:     	b.ne	0x100b35ddc <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x340>
100b35e38:     	ldr	x8, [x21, #0x8]
100b35e3c:     	ldr	x8, [x8, #0x30]
100b35e40:     	mov	x0, x21
100b35e44:     	blr	x8
100b35e48:     	ldr	x8, [x20]
100b35e4c:     	subs	x8, x8, #0x1
100b35e50:     	str	x8, [x20]
100b35e54:     	b.ne	0x100b35dec <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x350>
100b35e58:     	ldr	x8, [x20, #0x8]
100b35e5c:     	ldr	x8, [x8, #0x30]
100b35e60:     	mov	x0, x20
100b35e64:     	blr	x8
100b35e68:     	ldr	x8, [x19]
100b35e6c:     	subs	x8, x8, #0x1
100b35e70:     	str	x8, [x19]
100b35e74:     	b.ne	0x100b35dfc <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x360>
100b35e78:     	ldr	x8, [x19, #0x8]
100b35e7c:     	ldr	x8, [x8, #0x30]
100b35e80:     	mov	x0, x19
100b35e84:     	blr	x8
100b35e88:     	ldp	x0, x20, [x22, #0x60]
100b35e8c:     	ldr	x19, [x22, #0x70]
100b35e90:     	ldr	q0, [sp, #0x20]
100b35e94:     	str	q0, [x22, #0x60]
100b35e98:     	str	x26, [x22, #0x70]
100b35e9c:     	cbz	x0, 0x100b35ebc <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x420>
100b35ea0:     	ldr	x8, [x0]
100b35ea4:     	subs	x8, x8, #0x1
100b35ea8:     	str	x8, [x0]
100b35eac:     	b.ne	0x100b35ebc <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x420>
100b35eb0:     	ldr	x8, [x0, #0x8]
100b35eb4:     	ldr	x8, [x8, #0x30]
100b35eb8:     	blr	x8
100b35ebc:     	cbz	x20, 0x100b35ee0 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x444>
100b35ec0:     	ldr	x8, [x20]
100b35ec4:     	subs	x8, x8, #0x1
100b35ec8:     	str	x8, [x20]
100b35ecc:     	b.ne	0x100b35ee0 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x444>
100b35ed0:     	ldr	x8, [x20, #0x8]
100b35ed4:     	ldr	x8, [x8, #0x30]
100b35ed8:     	mov	x0, x20
100b35edc:     	blr	x8
100b35ee0:     	mov	x0, #0x0                ; =0
100b35ee4:     	cbz	x19, 0x100b35f10 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x474>
100b35ee8:     	ldr	x8, [x19]
100b35eec:     	subs	x8, x8, #0x1
100b35ef0:     	str	x8, [x19]
100b35ef4:     	b.ne	0x100b35f10 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x474>
100b35ef8:     	ldr	x8, [x19, #0x8]
100b35efc:     	ldr	x8, [x8, #0x30]
100b35f00:     	mov	x20, x0
100b35f04:     	mov	x0, x19
100b35f08:     	blr	x8
100b35f0c:     	mov	x0, x20
100b35f10:     	ldr	x8, [sp, #0x48]
100b35f14:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b35f18:     	ldr	x9, [x9, #0x10]
100b35f1c:     	ldr	x9, [x9]
100b35f20:     	cmp	x9, x8
100b35f24:     	b.ne	0x100b36398 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x8fc>
100b35f28:     	ldp	x29, x30, [sp, #0xa0]
100b35f2c:     	ldp	x20, x19, [sp, #0x90]
100b35f30:     	ldp	x22, x21, [sp, #0x80]
100b35f34:     	ldp	x24, x23, [sp, #0x70]
100b35f38:     	ldp	x26, x25, [sp, #0x60]
100b35f3c:     	ldp	x28, x27, [sp, #0x50]
100b35f40:     	add	sp, sp, #0xb0
100b35f44:     	ret
100b35f48:     	ldr	q0, [x22, #0x60]
100b35f4c:     	str	q0, [sp, #0x20]
100b35f50:     	ldr	x25, [x22, #0x70]
100b35f54:     	stp	xzr, xzr, [x22, #0x68]
100b35f58:     	str	xzr, [x22, #0x60]
100b35f5c:     	ldr	x8, [x26]
100b35f60:     	subs	x8, x8, #0x1
100b35f64:     	str	x8, [x26]
100b35f68:     	b.ne	0x100b35f7c <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x4e0>
100b35f6c:     	ldr	x8, [x26, #0x8]
100b35f70:     	ldr	x8, [x8, #0x30]
100b35f74:     	mov	x0, x26
100b35f78:     	blr	x8
100b35f7c:     	mov	x24, #0x0               ; =0
100b35f80:     	mov	w1, #0xa0               ; =160
100b35f84:     	b	0x100b35ca4 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x208>
100b35f88:     	ldr	x8, [x26, #0x8]
100b35f8c:     	ldr	x8, [x8, #0x30]
100b35f90:     	mov	x0, x26
100b35f94:     	blr	x8
100b35f98:     	ldr	x8, [x25]
100b35f9c:     	subs	x8, x8, #0x1
100b35fa0:     	str	x8, [x25]
100b35fa4:     	b.ne	0x100b35c6c <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x1d0>
100b35fa8:     	ldr	x8, [x25, #0x8]
100b35fac:     	ldr	x8, [x8, #0x30]
100b35fb0:     	mov	x0, x25
100b35fb4:     	blr	x8
100b35fb8:     	cbz	x24, 0x100b35c8c <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x1f0>
100b35fbc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b35fc0:     	add	x8, x8, #0xf78
100b35fc4:     	ldr	x2, [x8, #0x160]
100b35fc8:     	mov	x0, x22
100b35fcc:     	mov	x1, x24
100b35fd0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b35fd4:     	cbz	x0, 0x100b360e4 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x648>
100b35fd8:     	mov	x26, x0
100b35fdc:     	mov	w8, #0xa2               ; =162
100b35fe0:     	str	w8, [x23, #0x28]
100b35fe4:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b35fe8:     	ldr	x2, [x8, #0xf40]
100b35fec:     	mov	x0, x22
100b35ff0:     	mov	x1, x26
100b35ff4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100b35ff8:     	mov	x25, x0
100b35ffc:     	ldr	x8, [x26]
100b36000:     	subs	x8, x8, #0x1
100b36004:     	str	x8, [x26]
100b36008:     	b.ne	0x100b3601c <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x580>
100b3600c:     	ldr	x8, [x26, #0x8]
100b36010:     	ldr	x8, [x8, #0x30]
100b36014:     	mov	x0, x26
100b36018:     	blr	x8
100b3601c:     	cbz	x25, 0x100b360e4 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x648>
100b36020:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b36024:     	ldr	x8, [x8, #0x3a0]
100b36028:     	cmp	x25, x8
100b3602c:     	b.eq	0x100b360b4 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x618>
100b36030:     	mov	w26, #0x0               ; =0
100b36034:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b36038:     	ldr	x8, [x8, #0x380]
100b3603c:     	cmp	x25, x8
100b36040:     	b.eq	0x100b360b8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x61c>
100b36044:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b36048:     	ldr	x8, [x8, #0x388]
100b3604c:     	cmp	x25, x8
100b36050:     	b.eq	0x100b360b8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x61c>
100b36054:     	ldr	x8, [x25, #0x8]
100b36058:     	ldr	x9, [x8, #0x60]
100b3605c:     	cbz	x9, 0x100b36078 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x5dc>
100b36060:     	ldr	x9, [x9, #0x48]
100b36064:     	cbz	x9, 0x100b36078 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x5dc>
100b36068:     	mov	x0, x25
100b3606c:     	blr	x9
100b36070:     	sxtw	x0, w0
100b36074:     	b	0x100b360ac <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x610>
100b36078:     	ldr	x9, [x8, #0x70]
100b3607c:     	cbz	x9, 0x100b36094 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x5f8>
100b36080:     	ldr	x9, [x9]
100b36084:     	cbz	x9, 0x100b36094 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x5f8>
100b36088:     	mov	x0, x25
100b3608c:     	blr	x9
100b36090:     	b	0x100b360ac <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x610>
100b36094:     	ldr	x8, [x8, #0x68]
100b36098:     	cbz	x8, 0x100b360b4 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x618>
100b3609c:     	ldr	x8, [x8]
100b360a0:     	cbz	x8, 0x100b360b4 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x618>
100b360a4:     	mov	x0, x25
100b360a8:     	blr	x8
100b360ac:     	cmp	x0, #0x0
100b360b0:     	b.le	0x100b36324 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x888>
100b360b4:     	mov	w26, #0x1               ; =1
100b360b8:     	ldr	x8, [x25]
100b360bc:     	subs	x8, x8, #0x1
100b360c0:     	str	x8, [x25]
100b360c4:     	b.ne	0x100b360d8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x63c>
100b360c8:     	ldr	x8, [x25, #0x8]
100b360cc:     	ldr	x8, [x8, #0x30]
100b360d0:     	mov	x0, x25
100b360d4:     	blr	x8
100b360d8:     	cbz	w26, 0x100b360fc <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x660>
100b360dc:     	cmn	w26, #0x1
100b360e0:     	b.ne	0x100b361b8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x71c>
100b360e4:     	ldr	q0, [x22, #0x60]
100b360e8:     	str	q0, [sp, #0x20]
100b360ec:     	ldr	x25, [x22, #0x70]
100b360f0:     	str	xzr, [x22, #0x70]
100b360f4:     	mov	w1, #0xa2               ; =162
100b360f8:     	b	0x100b35ca0 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x204>
100b360fc:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b36100:     	ldr	x2, [x8, #0xec0]
100b36104:     	mov	x0, x22
100b36108:     	mov	x1, x21
100b3610c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b36110:     	cbz	x0, 0x100b36380 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x8e4>
100b36114:     	mov	x26, x0
100b36118:     	ldr	x2, [x27, #0xdc0]
100b3611c:     	mov	x0, x22
100b36120:     	mov	x1, x21
100b36124:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b36128:     	cbz	x0, 0x100b362e8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x84c>
100b3612c:     	mov	x27, x0
100b36130:     	mov	w8, #0xa5               ; =165
100b36134:     	str	w8, [x23, #0x28]
100b36138:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3613c:     	ldr	x2, [x8, #0xf48]
100b36140:     	mov	x0, x22
100b36144:     	mov	x1, x27
100b36148:     	mov	x3, x24
100b3614c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100b36150:     	mov	x25, x0
100b36154:     	ldr	x8, [x27]
100b36158:     	subs	x8, x8, #0x1
100b3615c:     	str	x8, [x27]
100b36160:     	b.ne	0x100b36174 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x6d8>
100b36164:     	ldr	x8, [x27, #0x8]
100b36168:     	ldr	x8, [x8, #0x30]
100b3616c:     	mov	x0, x27
100b36170:     	blr	x8
100b36174:     	cbz	x25, 0x100b362e8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x84c>
100b36178:     	mov	w8, #0xa4               ; =164
100b3617c:     	str	w8, [x23, #0x28]
100b36180:     	mov	x0, x22
100b36184:     	mov	x1, x26
100b36188:     	mov	x2, x25
100b3618c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b36190:     	ldr	x8, [x26]
100b36194:     	subs	x8, x8, #0x1
100b36198:     	str	x8, [x26]
100b3619c:     	b.eq	0x100b3633c <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x8a0>
100b361a0:     	ldr	x8, [x25]
100b361a4:     	subs	x8, x8, #0x1
100b361a8:     	str	x8, [x25]
100b361ac:     	b.eq	0x100b36364 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x8c8>
100b361b0:     	cbnz	x0, 0x100b361cc <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x730>
100b361b4:     	b	0x100b36380 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x8e4>
100b361b8:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b361bc:     	ldr	x0, [x0, #0x388]
100b361c0:     	ldr	x8, [x0]
100b361c4:     	add	x8, x8, #0x1
100b361c8:     	str	x8, [x0]
100b361cc:     	ldr	x8, [x22, #0x38]
100b361d0:     	ldr	x9, [x8, #0x8]
100b361d4:     	ldp	x22, x9, [x9, #0x28]
100b361d8:     	str	x9, [x8, #0x8]
100b361dc:     	mov	w8, #-0x1               ; =-1
100b361e0:     	str	w8, [x22, #0x40]
100b361e4:     	ldr	x8, [x22, #0x10]
100b361e8:     	mov	x23, x0
100b361ec:     	cbz	x8, 0x100b36218 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x77c>
100b361f0:     	str	xzr, [x22, #0x10]
100b361f4:     	ldr	x9, [x8]
100b361f8:     	subs	x9, x9, #0x1
100b361fc:     	str	x9, [x8]
100b36200:     	b.ne	0x100b36218 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x77c>
100b36204:     	ldr	x9, [x8, #0x8]
100b36208:     	ldr	x9, [x9, #0x30]
100b3620c:     	mov	x0, x8
100b36210:     	blr	x9
100b36214:     	mov	x0, x23
100b36218:     	ldr	x8, [x22]
100b3621c:     	subs	x8, x8, #0x1
100b36220:     	str	x8, [x22]
100b36224:     	b.eq	0x100b36260 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x7c4>
100b36228:     	str	xzr, [x22, #0x88]
100b3622c:     	ldr	x8, [x24]
100b36230:     	subs	x8, x8, #0x1
100b36234:     	str	x8, [x24]
100b36238:     	b.eq	0x100b36288 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x7ec>
100b3623c:     	ldr	x8, [x21]
100b36240:     	subs	x8, x8, #0x1
100b36244:     	str	x8, [x21]
100b36248:     	b.eq	0x100b362ac <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x810>
100b3624c:     	ldr	x8, [x20]
100b36250:     	subs	x8, x8, #0x1
100b36254:     	str	x8, [x20]
100b36258:     	b.ne	0x100b35ee8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x44c>
100b3625c:     	b	0x100b362d0 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x834>
100b36260:     	ldr	x8, [x22, #0x8]
100b36264:     	ldr	x8, [x8, #0x30]
100b36268:     	mov	x0, x22
100b3626c:     	blr	x8
100b36270:     	mov	x0, x23
100b36274:     	str	xzr, [x22, #0x88]
100b36278:     	ldr	x8, [x24]
100b3627c:     	subs	x8, x8, #0x1
100b36280:     	str	x8, [x24]
100b36284:     	b.ne	0x100b3623c <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x7a0>
100b36288:     	ldr	x8, [x24, #0x8]
100b3628c:     	ldr	x8, [x8, #0x30]
100b36290:     	mov	x0, x24
100b36294:     	blr	x8
100b36298:     	mov	x0, x23
100b3629c:     	ldr	x8, [x21]
100b362a0:     	subs	x8, x8, #0x1
100b362a4:     	str	x8, [x21]
100b362a8:     	b.ne	0x100b3624c <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x7b0>
100b362ac:     	ldr	x8, [x21, #0x8]
100b362b0:     	ldr	x8, [x8, #0x30]
100b362b4:     	mov	x0, x21
100b362b8:     	blr	x8
100b362bc:     	mov	x0, x23
100b362c0:     	ldr	x8, [x20]
100b362c4:     	subs	x8, x8, #0x1
100b362c8:     	str	x8, [x20]
100b362cc:     	b.ne	0x100b35ee8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x44c>
100b362d0:     	ldr	x8, [x20, #0x8]
100b362d4:     	ldr	x8, [x8, #0x30]
100b362d8:     	mov	x0, x20
100b362dc:     	blr	x8
100b362e0:     	mov	x0, x23
100b362e4:     	b	0x100b35ee8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x44c>
100b362e8:     	ldr	q0, [x22, #0x60]
100b362ec:     	str	q0, [sp, #0x20]
100b362f0:     	ldr	x25, [x22, #0x70]
100b362f4:     	stp	xzr, xzr, [x22, #0x68]
100b362f8:     	str	xzr, [x22, #0x60]
100b362fc:     	ldr	x8, [x26]
100b36300:     	subs	x8, x8, #0x1
100b36304:     	str	x8, [x26]
100b36308:     	b.ne	0x100b3631c <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x880>
100b3630c:     	ldr	x8, [x26, #0x8]
100b36310:     	ldr	x8, [x8, #0x30]
100b36314:     	mov	x0, x26
100b36318:     	blr	x8
100b3631c:     	mov	w1, #0xa5               ; =165
100b36320:     	b	0x100b35ca4 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x208>
100b36324:     	csetm	w26, ne
100b36328:     	ldr	x8, [x25]
100b3632c:     	subs	x8, x8, #0x1
100b36330:     	str	x8, [x25]
100b36334:     	b.ne	0x100b360d8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x63c>
100b36338:     	b	0x100b360c8 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x62c>
100b3633c:     	ldr	x8, [x26, #0x8]
100b36340:     	ldr	x8, [x8, #0x30]
100b36344:     	mov	x27, x0
100b36348:     	mov	x0, x26
100b3634c:     	blr	x8
100b36350:     	mov	x0, x27
100b36354:     	ldr	x8, [x25]
100b36358:     	subs	x8, x8, #0x1
100b3635c:     	str	x8, [x25]
100b36360:     	b.ne	0x100b361b0 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x714>
100b36364:     	ldr	x8, [x25, #0x8]
100b36368:     	ldr	x8, [x8, #0x30]
100b3636c:     	mov	x26, x0
100b36370:     	mov	x0, x25
100b36374:     	blr	x8
100b36378:     	mov	x0, x26
100b3637c:     	cbnz	x26, 0x100b361cc <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x730>
100b36380:     	ldr	q0, [x22, #0x60]
100b36384:     	str	q0, [sp, #0x20]
100b36388:     	ldr	x25, [x22, #0x70]
100b3638c:     	str	xzr, [x22, #0x70]
100b36390:     	mov	w1, #0xa4               ; =164
100b36394:     	b	0x100b35ca0 <_impl_backend$services$dreamina_route_service$$$function__13__video_gate_denial_response+0x204>
100b36398:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100b3639c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get>:
100b3639c:     	sub	sp, sp, #0x180
100b363a0:     	stp	x28, x27, [sp, #0x120]
100b363a4:     	stp	x26, x25, [sp, #0x130]
100b363a8:     	stp	x24, x23, [sp, #0x140]
100b363ac:     	stp	x22, x21, [sp, #0x150]
100b363b0:     	stp	x20, x19, [sp, #0x160]
100b363b4:     	stp	x29, x30, [sp, #0x170]
100b363b8:     	add	x29, sp, #0x170
100b363bc:     	mov	x22, x0
100b363c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b363c4:     	ldr	x8, [x8, #0x10]
100b363c8:     	ldr	x8, [x8]
100b363cc:     	stur	x8, [x29, #-0x60]
100b363d0:     	ldp	x26, x21, [x2]
100b363d4:     	ldr	x19, [x2, #0x10]
100b363d8:     	stp	xzr, xzr, [sp, #0xb0]
100b363dc:     	str	xzr, [sp, #0xc0]
100b363e0:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b363e4:     	ldr	x23, [x8, #0xda8]
100b363e8:     	cbz	x23, 0x100b36428 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x8c>
100b363ec:     	ldr	x8, [x23]
100b363f0:     	cmp	x8, #0x2
100b363f4:     	b.lt	0x100b36404 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x68>
100b363f8:     	sub	x8, x8, #0x1
100b363fc:     	str	x8, [x23]
100b36400:     	b	0x100b36428 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x8c>
100b36404:     	ldr	x9, [x23, #0x10]
100b36408:     	cbz	x9, 0x100b36450 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xb4>
100b3640c:     	subs	x8, x8, #0x1
100b36410:     	str	x8, [x23]
100b36414:     	b.ne	0x100b36428 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x8c>
100b36418:     	ldr	x8, [x23, #0x8]
100b3641c:     	ldr	x8, [x8, #0x30]
100b36420:     	mov	x0, x23
100b36424:     	blr	x8
100b36428:     	adrp	x20, 0x102613000 <_mod_consts+0x22d0>
100b3642c:     	add	x20, x20, #0xd20
100b36430:     	ldr	x1, [x20]
100b36434:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100b36438:     	ldr	x2, [x8, #0xc40]
100b3643c:     	mov	x0, x22
100b36440:     	mov	w3, #0x48               ; =72
100b36444:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100b36448:     	mov	x23, x0
100b3644c:     	str	x0, [x20, #0x88]
100b36450:     	ldr	x9, [x22, #0x38]
100b36454:     	add	x10, x23, #0x58
100b36458:     	ldr	x8, [x9, #0x8]
100b3645c:     	str	x8, [x23, #0x88]
100b36460:     	str	x10, [x9, #0x8]
100b36464:     	cbz	x8, 0x100b364b0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x114>
100b36468:     	ldrb	w9, [x8, #0x45]
100b3646c:     	cmp	w9, #0x1
100b36470:     	b.eq	0x100b36490 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xf4>
100b36474:     	ldr	x9, [x8, #0x38]
100b36478:     	ldr	x10, [x8, #0x20]
100b3647c:     	ldrsw	x11, [x10, #0xa8]
100b36480:     	add	x10, x10, x11, lsl #1
100b36484:     	add	x10, x10, #0xb8
100b36488:     	cmp	x9, x10
100b3648c:     	b.lo	0x100b364b0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x114>
100b36490:     	ldr	x9, [x23, #0x80]
100b36494:     	cbz	x9, 0x100b364b0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x114>
100b36498:     	ldr	x8, [x8, #0x28]
100b3649c:     	str	x8, [x9, #0x10]
100b364a0:     	cbz	x8, 0x100b364b0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x114>
100b364a4:     	ldr	x9, [x8]
100b364a8:     	add	x9, x9, #0x1
100b364ac:     	str	x9, [x8]
100b364b0:     	str	wzr, [x23, #0x40]
100b364b4:     	ldr	x8, [x23]
100b364b8:     	add	x8, x8, #0x1
100b364bc:     	str	x8, [x23]
100b364c0:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b364c4:     	ldr	x1, [x8, #0xf50]
100b364c8:     	mov	x0, x19
100b364cc:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100b364d0:     	cmp	w0, #0x1
100b364d4:     	stp	x21, x26, [sp, #0x60]
100b364d8:     	b.eq	0x100b36518 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x17c>
100b364dc:     	cmn	w0, #0x1
100b364e0:     	b.ne	0x100b36718 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x37c>
100b364e4:     	mov	x26, #0x0               ; =0
100b364e8:     	mov	x25, #0x0               ; =0
100b364ec:     	mov	x28, #0x0               ; =0
100b364f0:     	mov	x27, #0x0               ; =0
100b364f4:     	mov	x24, #0x0               ; =0
100b364f8:     	ldr	q0, [x22, #0x60]
100b364fc:     	str	q0, [sp, #0xb0]
100b36500:     	ldr	x8, [x22, #0x70]
100b36504:     	str	x8, [sp, #0xc0]
100b36508:     	stp	xzr, xzr, [x22, #0x68]
100b3650c:     	str	xzr, [x22, #0x60]
100b36510:     	mov	w20, #0xa9              ; =169
100b36514:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b36518:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3651c:     	ldr	x2, [x8, #0xf58]
100b36520:     	mov	x0, x22
100b36524:     	mov	x1, x26
100b36528:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3652c:     	cbz	x0, 0x100b3676c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x3d0>
100b36530:     	mov	x20, x0
100b36534:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b36538:     	add	x8, x8, #0xf78
100b3653c:     	ldr	x2, [x8, #0x1d0]
100b36540:     	mov	x0, x22
100b36544:     	mov	x1, x21
100b36548:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3654c:     	cbz	x0, 0x100b368a0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x504>
100b36550:     	mov	x25, x0
100b36554:     	mov	w8, #0xaa               ; =170
100b36558:     	str	w8, [x23, #0x28]
100b3655c:     	mov	x0, x22
100b36560:     	mov	x1, x20
100b36564:     	mov	x2, x25
100b36568:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b3656c:     	mov	x24, x0
100b36570:     	ldr	x8, [x20]
100b36574:     	subs	x8, x8, #0x1
100b36578:     	str	x8, [x20]
100b3657c:     	b.eq	0x100b368f4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x558>
100b36580:     	ldr	x8, [x25]
100b36584:     	subs	x8, x8, #0x1
100b36588:     	str	x8, [x25]
100b3658c:     	b.eq	0x100b36914 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x578>
100b36590:     	cbz	x24, 0x100b36928 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x58c>
100b36594:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b36598:     	ldr	x2, [x8, #0xf60]
100b3659c:     	mov	x0, x22
100b365a0:     	mov	x1, x26
100b365a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b365a8:     	cbz	x0, 0x100b36aa8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x70c>
100b365ac:     	mov	x20, x0
100b365b0:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b365b4:     	add	x8, x8, #0xf18
100b365b8:     	ldr	x9, [x8, #0x50]
100b365bc:     	mov	w10, #0xab              ; =171
100b365c0:     	str	w10, [x23, #0x28]
100b365c4:     	stp	x24, x9, [x29, #-0x80]
100b365c8:     	ldr	x9, [x8]
100b365cc:     	ldr	x4, [x8, #0x58]
100b365d0:     	sub	x2, x29, #0x80
100b365d4:     	add	x3, x9, #0x18
100b365d8:     	mov	x0, x22
100b365dc:     	mov	x1, x20
100b365e0:     	bl	0x10241bfa0 <_CALL_FUNCTION_WITH_ARGS2_KW_SPLIT>
100b365e4:     	mov	x27, x0
100b365e8:     	ldr	x8, [x20]
100b365ec:     	subs	x8, x8, #0x1
100b365f0:     	str	x8, [x20]
100b365f4:     	b.ne	0x100b36608 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x26c>
100b365f8:     	ldr	x8, [x20, #0x8]
100b365fc:     	ldr	x8, [x8, #0x30]
100b36600:     	mov	x0, x20
100b36604:     	blr	x8
100b36608:     	cbz	x27, 0x100b36abc <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x720>
100b3660c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b36610:     	ldr	x2, [x8, #0xec0]
100b36614:     	mov	x0, x22
100b36618:     	mov	x1, x26
100b3661c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b36620:     	cbz	x0, 0x100b3706c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xcd0>
100b36624:     	mov	x20, x0
100b36628:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3662c:     	ldr	x2, [x8, #0xdb8]
100b36630:     	mov	x0, x22
100b36634:     	mov	x1, x26
100b36638:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3663c:     	cbz	x0, 0x100b36ae8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x74c>
100b36640:     	mov	x25, x0
100b36644:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b36648:     	ldr	x2, [x8, #0xed8]
100b3664c:     	mov	x0, x22
100b36650:     	mov	x1, x25
100b36654:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b36658:     	mov	x26, x0
100b3665c:     	ldr	x8, [x25]
100b36660:     	subs	x8, x8, #0x1
100b36664:     	str	x8, [x25]
100b36668:     	b.ne	0x100b3667c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x2e0>
100b3666c:     	ldr	x8, [x25, #0x8]
100b36670:     	ldr	x8, [x8, #0x30]
100b36674:     	mov	x0, x25
100b36678:     	blr	x8
100b3667c:     	cbz	x26, 0x100b36ae8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x74c>
100b36680:     	mov	w8, #0xad               ; =173
100b36684:     	str	w8, [x23, #0x28]
100b36688:     	stur	x27, [x29, #-0x80]
100b3668c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b36690:     	ldr	x3, [x8, #0xee8]
100b36694:     	sub	x2, x29, #0x80
100b36698:     	mov	x0, x22
100b3669c:     	mov	x1, x26
100b366a0:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100b366a4:     	mov	x25, x0
100b366a8:     	ldr	x8, [x26]
100b366ac:     	subs	x8, x8, #0x1
100b366b0:     	str	x8, [x26]
100b366b4:     	b.ne	0x100b366c8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x32c>
100b366b8:     	ldr	x8, [x26, #0x8]
100b366bc:     	ldr	x8, [x8, #0x30]
100b366c0:     	mov	x0, x26
100b366c4:     	blr	x8
100b366c8:     	cbz	x25, 0x100b36ae8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x74c>
100b366cc:     	mov	w8, #0xac               ; =172
100b366d0:     	str	w8, [x23, #0x28]
100b366d4:     	mov	x0, x22
100b366d8:     	mov	x1, x20
100b366dc:     	mov	x2, x25
100b366e0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b366e4:     	ldr	x8, [x20]
100b366e8:     	subs	x8, x8, #0x1
100b366ec:     	str	x8, [x20]
100b366f0:     	b.eq	0x100b37028 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xc8c>
100b366f4:     	ldr	x8, [x25]
100b366f8:     	subs	x8, x8, #0x1
100b366fc:     	str	x8, [x25]
100b36700:     	b.eq	0x100b37050 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xcb4>
100b36704:     	cbz	x0, 0x100b3706c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xcd0>
100b36708:     	mov	x26, #0x0               ; =0
100b3670c:     	mov	x25, #0x0               ; =0
100b36710:     	mov	x28, #0x0               ; =0
100b36714:     	b	0x100b36e24 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xa88>
100b36718:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3671c:     	ldr	x1, [x8, #0xf78]
100b36720:     	mov	x0, x19
100b36724:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100b36728:     	cmp	w0, #0x1
100b3672c:     	b.eq	0x100b36784 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x3e8>
100b36730:     	cmn	w0, #0x1
100b36734:     	b.ne	0x100b3684c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x4b0>
100b36738:     	mov	x26, #0x0               ; =0
100b3673c:     	mov	x25, #0x0               ; =0
100b36740:     	mov	x28, #0x0               ; =0
100b36744:     	mov	x27, #0x0               ; =0
100b36748:     	mov	x24, #0x0               ; =0
100b3674c:     	ldr	q0, [x22, #0x60]
100b36750:     	str	q0, [sp, #0xb0]
100b36754:     	ldr	x8, [x22, #0x70]
100b36758:     	str	x8, [sp, #0xc0]
100b3675c:     	stp	xzr, xzr, [x22, #0x68]
100b36760:     	str	xzr, [x22, #0x60]
100b36764:     	mov	w20, #0xb0              ; =176
100b36768:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b3676c:     	mov	x26, #0x0               ; =0
100b36770:     	mov	x25, #0x0               ; =0
100b36774:     	mov	x28, #0x0               ; =0
100b36778:     	mov	x27, #0x0               ; =0
100b3677c:     	mov	x24, #0x0               ; =0
100b36780:     	b	0x100b36938 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x59c>
100b36784:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b36788:     	ldr	x2, [x8, #0xec0]
100b3678c:     	mov	x0, x22
100b36790:     	mov	x1, x26
100b36794:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b36798:     	cbz	x0, 0x100b36cd0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x934>
100b3679c:     	mov	x20, x0
100b367a0:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b367a4:     	ldr	x2, [x8, #0xdb8]
100b367a8:     	mov	x0, x22
100b367ac:     	mov	x1, x26
100b367b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b367b4:     	cbz	x0, 0x100b36958 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x5bc>
100b367b8:     	mov	x25, x0
100b367bc:     	mov	w8, #0xb1               ; =177
100b367c0:     	str	w8, [x23, #0x28]
100b367c4:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b367c8:     	ldr	x2, [x8, #0xef0]
100b367cc:     	mov	x0, x22
100b367d0:     	mov	x1, x25
100b367d4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100b367d8:     	mov	x24, x0
100b367dc:     	ldr	x8, [x25]
100b367e0:     	subs	x8, x8, #0x1
100b367e4:     	str	x8, [x25]
100b367e8:     	b.ne	0x100b367fc <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x460>
100b367ec:     	ldr	x8, [x25, #0x8]
100b367f0:     	ldr	x8, [x8, #0x30]
100b367f4:     	mov	x0, x25
100b367f8:     	blr	x8
100b367fc:     	cbz	x24, 0x100b36958 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x5bc>
100b36800:     	mov	w8, #0xb1               ; =177
100b36804:     	str	w8, [x23, #0x28]
100b36808:     	mov	x0, x22
100b3680c:     	mov	x1, x20
100b36810:     	mov	x2, x24
100b36814:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b36818:     	ldr	x8, [x20]
100b3681c:     	subs	x8, x8, #0x1
100b36820:     	str	x8, [x20]
100b36824:     	b.eq	0x100b36c8c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x8f0>
100b36828:     	ldr	x8, [x24]
100b3682c:     	subs	x8, x8, #0x1
100b36830:     	str	x8, [x24]
100b36834:     	b.eq	0x100b36cb4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x918>
100b36838:     	cbz	x0, 0x100b36cd0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x934>
100b3683c:     	mov	x26, #0x0               ; =0
100b36840:     	mov	x25, #0x0               ; =0
100b36844:     	mov	x28, #0x0               ; =0
100b36848:     	b	0x100b36e1c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xa80>
100b3684c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b36850:     	ldr	x1, [x8, #0xf80]
100b36854:     	mov	x0, x19
100b36858:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100b3685c:     	cmp	w0, #0x1
100b36860:     	b.eq	0x100b369ac <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x610>
100b36864:     	cmn	w0, #0x1
100b36868:     	b.ne	0x100b36a50 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x6b4>
100b3686c:     	mov	x26, #0x0               ; =0
100b36870:     	mov	x25, #0x0               ; =0
100b36874:     	mov	x28, #0x0               ; =0
100b36878:     	mov	x27, #0x0               ; =0
100b3687c:     	mov	x24, #0x0               ; =0
100b36880:     	ldr	q0, [x22, #0x60]
100b36884:     	str	q0, [sp, #0xb0]
100b36888:     	ldr	x8, [x22, #0x70]
100b3688c:     	str	x8, [sp, #0xc0]
100b36890:     	stp	xzr, xzr, [x22, #0x68]
100b36894:     	str	xzr, [x22, #0x60]
100b36898:     	mov	w20, #0xb3              ; =179
100b3689c:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b368a0:     	ldr	q0, [x22, #0x60]
100b368a4:     	str	q0, [sp, #0xb0]
100b368a8:     	ldr	x8, [x22, #0x70]
100b368ac:     	str	x8, [sp, #0xc0]
100b368b0:     	stp	xzr, xzr, [x22, #0x68]
100b368b4:     	str	xzr, [x22, #0x60]
100b368b8:     	ldr	x8, [x20]
100b368bc:     	subs	x8, x8, #0x1
100b368c0:     	str	x8, [x20]
100b368c4:     	b.ne	0x100b368d8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x53c>
100b368c8:     	ldr	x8, [x20, #0x8]
100b368cc:     	ldr	x8, [x8, #0x30]
100b368d0:     	mov	x0, x20
100b368d4:     	blr	x8
100b368d8:     	mov	x26, #0x0               ; =0
100b368dc:     	mov	x25, #0x0               ; =0
100b368e0:     	mov	x28, #0x0               ; =0
100b368e4:     	mov	x27, #0x0               ; =0
100b368e8:     	mov	x24, #0x0               ; =0
100b368ec:     	mov	w20, #0xaa              ; =170
100b368f0:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b368f4:     	ldr	x8, [x20, #0x8]
100b368f8:     	ldr	x8, [x8, #0x30]
100b368fc:     	mov	x0, x20
100b36900:     	blr	x8
100b36904:     	ldr	x8, [x25]
100b36908:     	subs	x8, x8, #0x1
100b3690c:     	str	x8, [x25]
100b36910:     	b.ne	0x100b36590 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1f4>
100b36914:     	ldr	x8, [x25, #0x8]
100b36918:     	ldr	x8, [x8, #0x30]
100b3691c:     	mov	x0, x25
100b36920:     	blr	x8
100b36924:     	cbnz	x24, 0x100b36594 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1f8>
100b36928:     	mov	x26, #0x0               ; =0
100b3692c:     	mov	x25, #0x0               ; =0
100b36930:     	mov	x28, #0x0               ; =0
100b36934:     	mov	x27, #0x0               ; =0
100b36938:     	ldr	q0, [x22, #0x60]
100b3693c:     	str	q0, [sp, #0xb0]
100b36940:     	ldr	x8, [x22, #0x70]
100b36944:     	str	x8, [sp, #0xc0]
100b36948:     	stp	xzr, xzr, [x22, #0x68]
100b3694c:     	str	xzr, [x22, #0x60]
100b36950:     	mov	w20, #0xaa              ; =170
100b36954:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b36958:     	ldr	q0, [x22, #0x60]
100b3695c:     	str	q0, [sp, #0xb0]
100b36960:     	ldr	x8, [x22, #0x70]
100b36964:     	str	x8, [sp, #0xc0]
100b36968:     	stp	xzr, xzr, [x22, #0x68]
100b3696c:     	str	xzr, [x22, #0x60]
100b36970:     	ldr	x8, [x20]
100b36974:     	subs	x8, x8, #0x1
100b36978:     	str	x8, [x20]
100b3697c:     	b.ne	0x100b36990 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x5f4>
100b36980:     	ldr	x8, [x20, #0x8]
100b36984:     	ldr	x8, [x8, #0x30]
100b36988:     	mov	x0, x20
100b3698c:     	blr	x8
100b36990:     	mov	x26, #0x0               ; =0
100b36994:     	mov	x25, #0x0               ; =0
100b36998:     	mov	x28, #0x0               ; =0
100b3699c:     	mov	x27, #0x0               ; =0
100b369a0:     	mov	x24, #0x0               ; =0
100b369a4:     	mov	w20, #0xb1              ; =177
100b369a8:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b369ac:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b369b0:     	ldr	x2, [x8, #0xdb8]
100b369b4:     	mov	x0, x22
100b369b8:     	mov	x1, x26
100b369bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b369c0:     	cbz	x0, 0x100b36b34 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x798>
100b369c4:     	mov	x20, x0
100b369c8:     	mov	w8, #0xb4               ; =180
100b369cc:     	str	w8, [x23, #0x28]
100b369d0:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b369d4:     	ldr	x2, [x8, #0xf88]
100b369d8:     	mov	x0, x22
100b369dc:     	mov	x1, x20
100b369e0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100b369e4:     	mov	x28, x0
100b369e8:     	ldr	x8, [x20]
100b369ec:     	subs	x8, x8, #0x1
100b369f0:     	str	x8, [x20]
100b369f4:     	b.ne	0x100b36a08 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x66c>
100b369f8:     	ldr	x8, [x20, #0x8]
100b369fc:     	ldr	x8, [x8, #0x30]
100b36a00:     	mov	x0, x20
100b36a04:     	blr	x8
100b36a08:     	cbz	x28, 0x100b36d04 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x968>
100b36a0c:     	mov	x0, x28
100b36a10:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b36a14:     	cbz	w0, 0x100b36d34 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x998>
100b36a18:     	cmn	w0, #0x1
100b36a1c:     	b.ne	0x100b36d90 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x9f4>
100b36a20:     	mov	x26, #0x0               ; =0
100b36a24:     	mov	x25, #0x0               ; =0
100b36a28:     	mov	x27, #0x0               ; =0
100b36a2c:     	mov	x24, #0x0               ; =0
100b36a30:     	ldr	q0, [x22, #0x60]
100b36a34:     	str	q0, [sp, #0xb0]
100b36a38:     	ldr	x8, [x22, #0x70]
100b36a3c:     	str	x8, [sp, #0xc0]
100b36a40:     	stp	xzr, xzr, [x22, #0x68]
100b36a44:     	str	xzr, [x22, #0x60]
100b36a48:     	mov	w20, #0xb5              ; =181
100b36a4c:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b36a50:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b36a54:     	ldr	x1, [x8, #0xfb8]
100b36a58:     	mov	x0, x19
100b36a5c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100b36a60:     	cmp	w0, #0x1
100b36a64:     	ldr	x21, [sp, #0x60]
100b36a68:     	b.eq	0x100b36b44 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x7a8>
100b36a6c:     	cmn	w0, #0x1
100b36a70:     	b.ne	0x100b36c6c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x8d0>
100b36a74:     	mov	x26, #0x0               ; =0
100b36a78:     	mov	x25, #0x0               ; =0
100b36a7c:     	mov	x28, #0x0               ; =0
100b36a80:     	mov	x27, #0x0               ; =0
100b36a84:     	mov	x24, #0x0               ; =0
100b36a88:     	ldr	q0, [x22, #0x60]
100b36a8c:     	str	q0, [sp, #0xb0]
100b36a90:     	ldr	x8, [x22, #0x70]
100b36a94:     	str	x8, [sp, #0xc0]
100b36a98:     	stp	xzr, xzr, [x22, #0x68]
100b36a9c:     	str	xzr, [x22, #0x60]
100b36aa0:     	mov	w20, #0xc0              ; =192
100b36aa4:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b36aa8:     	mov	x26, #0x0               ; =0
100b36aac:     	mov	x25, #0x0               ; =0
100b36ab0:     	mov	x28, #0x0               ; =0
100b36ab4:     	mov	x27, #0x0               ; =0
100b36ab8:     	b	0x100b36ac8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x72c>
100b36abc:     	mov	x26, #0x0               ; =0
100b36ac0:     	mov	x25, #0x0               ; =0
100b36ac4:     	mov	x28, #0x0               ; =0
100b36ac8:     	ldr	q0, [x22, #0x60]
100b36acc:     	str	q0, [sp, #0xb0]
100b36ad0:     	ldr	x8, [x22, #0x70]
100b36ad4:     	str	x8, [sp, #0xc0]
100b36ad8:     	stp	xzr, xzr, [x22, #0x68]
100b36adc:     	str	xzr, [x22, #0x60]
100b36ae0:     	mov	w20, #0xab              ; =171
100b36ae4:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b36ae8:     	ldr	q0, [x22, #0x60]
100b36aec:     	str	q0, [sp, #0xb0]
100b36af0:     	ldr	x8, [x22, #0x70]
100b36af4:     	str	x8, [sp, #0xc0]
100b36af8:     	stp	xzr, xzr, [x22, #0x68]
100b36afc:     	str	xzr, [x22, #0x60]
100b36b00:     	ldr	x8, [x20]
100b36b04:     	subs	x8, x8, #0x1
100b36b08:     	str	x8, [x20]
100b36b0c:     	b.ne	0x100b36b20 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x784>
100b36b10:     	ldr	x8, [x20, #0x8]
100b36b14:     	ldr	x8, [x8, #0x30]
100b36b18:     	mov	x0, x20
100b36b1c:     	blr	x8
100b36b20:     	mov	x26, #0x0               ; =0
100b36b24:     	mov	x25, #0x0               ; =0
100b36b28:     	mov	x28, #0x0               ; =0
100b36b2c:     	mov	w20, #0xad              ; =173
100b36b30:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b36b34:     	mov	x26, #0x0               ; =0
100b36b38:     	mov	x25, #0x0               ; =0
100b36b3c:     	mov	x28, #0x0               ; =0
100b36b40:     	b	0x100b36d0c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x970>
100b36b44:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b36b48:     	ldr	x2, [x8, #0xf58]
100b36b4c:     	mov	x0, x22
100b36b50:     	mov	x1, x26
100b36b54:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b36b58:     	cbz	x0, 0x100b36fbc <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xc20>
100b36b5c:     	mov	x20, x0
100b36b60:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b36b64:     	add	x26, x26, #0xf78
100b36b68:     	ldr	x2, [x26, #0x1d0]
100b36b6c:     	mov	x0, x22
100b36b70:     	mov	x1, x21
100b36b74:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b36b78:     	cbz	x0, 0x100b36fd4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xc38>
100b36b7c:     	mov	x25, x0
100b36b80:     	mov	w8, #0xc1               ; =193
100b36b84:     	str	w8, [x23, #0x28]
100b36b88:     	mov	x0, x22
100b36b8c:     	mov	x1, x20
100b36b90:     	mov	x2, x25
100b36b94:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b36b98:     	mov	x24, x0
100b36b9c:     	ldr	x8, [x20]
100b36ba0:     	subs	x8, x8, #0x1
100b36ba4:     	str	x8, [x20]
100b36ba8:     	b.eq	0x100b37098 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xcfc>
100b36bac:     	ldr	x8, [x25]
100b36bb0:     	subs	x8, x8, #0x1
100b36bb4:     	str	x8, [x25]
100b36bb8:     	b.eq	0x100b370b8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xd1c>
100b36bbc:     	cbz	x24, 0x100b370cc <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xd30>
100b36bc0:     	ldr	x2, [x26, #0x160]
100b36bc4:     	mov	x0, x22
100b36bc8:     	mov	x1, x24
100b36bcc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b36bd0:     	mov	x25, x0
100b36bd4:     	cbz	x0, 0x100b37354 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfb8>
100b36bd8:     	mov	w8, #0xc2               ; =194
100b36bdc:     	str	w8, [x23, #0x28]
100b36be0:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b36be4:     	ldr	x2, [x8, #0xfc0]
100b36be8:     	mov	x0, x22
100b36bec:     	mov	x1, x25
100b36bf0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100b36bf4:     	mov	x20, x0
100b36bf8:     	ldr	x8, [x25]
100b36bfc:     	subs	x8, x8, #0x1
100b36c00:     	str	x8, [x25]
100b36c04:     	b.ne	0x100b36c18 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x87c>
100b36c08:     	ldr	x8, [x25, #0x8]
100b36c0c:     	ldr	x8, [x8, #0x30]
100b36c10:     	mov	x0, x25
100b36c14:     	blr	x8
100b36c18:     	cbz	x20, 0x100b3735c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfc0>
100b36c1c:     	mov	x0, x20
100b36c20:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b36c24:     	cmp	w0, #0x1
100b36c28:     	b.eq	0x100b371a0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xe04>
100b36c2c:     	cmn	w0, #0x1
100b36c30:     	b.ne	0x100b37170 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xdd4>
100b36c34:     	ldr	q0, [x22, #0x60]
100b36c38:     	str	q0, [sp, #0xb0]
100b36c3c:     	ldr	x8, [x22, #0x70]
100b36c40:     	str	x8, [sp, #0xc0]
100b36c44:     	stp	xzr, xzr, [x22, #0x68]
100b36c48:     	str	xzr, [x22, #0x60]
100b36c4c:     	ldr	x8, [x20]
100b36c50:     	subs	x8, x8, #0x1
100b36c54:     	str	x8, [x20]
100b36c58:     	b.ne	0x100b37228 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xe8c>
100b36c5c:     	ldr	x8, [x20, #0x8]
100b36c60:     	ldr	x8, [x8, #0x30]
100b36c64:     	mov	x0, x20
100b36c68:     	b	0x100b37224 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xe88>
100b36c6c:     	ldr	x0, [x22, #0x38]
100b36c70:     	bl	0x100b2dfac <_popFrameStack>
100b36c74:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b36c78:     	ldr	x0, [x0, #0x388]
100b36c7c:     	ldr	x8, [x0]
100b36c80:     	add	x8, x8, #0x1
100b36c84:     	str	x8, [x0]
100b36c88:     	b	0x100b36f68 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xbcc>
100b36c8c:     	ldr	x8, [x20, #0x8]
100b36c90:     	ldr	x8, [x8, #0x30]
100b36c94:     	mov	x21, x0
100b36c98:     	mov	x0, x20
100b36c9c:     	blr	x8
100b36ca0:     	mov	x0, x21
100b36ca4:     	ldr	x8, [x24]
100b36ca8:     	subs	x8, x8, #0x1
100b36cac:     	str	x8, [x24]
100b36cb0:     	b.ne	0x100b36838 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x49c>
100b36cb4:     	ldr	x8, [x24, #0x8]
100b36cb8:     	ldr	x8, [x8, #0x30]
100b36cbc:     	mov	x20, x0
100b36cc0:     	mov	x0, x24
100b36cc4:     	blr	x8
100b36cc8:     	mov	x0, x20
100b36ccc:     	cbnz	x20, 0x100b3683c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x4a0>
100b36cd0:     	mov	x26, #0x0               ; =0
100b36cd4:     	mov	x25, #0x0               ; =0
100b36cd8:     	mov	x28, #0x0               ; =0
100b36cdc:     	mov	x27, #0x0               ; =0
100b36ce0:     	mov	x24, #0x0               ; =0
100b36ce4:     	ldr	q0, [x22, #0x60]
100b36ce8:     	str	q0, [sp, #0xb0]
100b36cec:     	ldr	x8, [x22, #0x70]
100b36cf0:     	str	x8, [sp, #0xc0]
100b36cf4:     	stp	xzr, xzr, [x22, #0x68]
100b36cf8:     	str	xzr, [x22, #0x60]
100b36cfc:     	mov	w20, #0xb1              ; =177
100b36d00:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b36d04:     	mov	x26, #0x0               ; =0
100b36d08:     	mov	x25, #0x0               ; =0
100b36d0c:     	mov	x27, #0x0               ; =0
100b36d10:     	mov	x24, #0x0               ; =0
100b36d14:     	ldr	q0, [x22, #0x60]
100b36d18:     	str	q0, [sp, #0xb0]
100b36d1c:     	ldr	x8, [x22, #0x70]
100b36d20:     	str	x8, [sp, #0xc0]
100b36d24:     	stp	xzr, xzr, [x22, #0x68]
100b36d28:     	str	xzr, [x22, #0x60]
100b36d2c:     	mov	w20, #0xb4              ; =180
100b36d30:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b36d34:     	mov	w8, #0xb6               ; =182
100b36d38:     	str	w8, [x23, #0x28]
100b36d3c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b36d40:     	add	x8, x8, #0xe98
100b36d44:     	ldr	x2, [x8]
100b36d48:     	ldr	x8, [x8, #0xf8]
100b36d4c:     	add	x3, x8, #0x18
100b36d50:     	mov	x0, x22
100b36d54:     	mov	x1, x26
100b36d58:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100b36d5c:     	cbnz	x0, 0x100b36e14 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xa78>
100b36d60:     	mov	x26, #0x0               ; =0
100b36d64:     	mov	x25, #0x0               ; =0
100b36d68:     	mov	x27, #0x0               ; =0
100b36d6c:     	mov	x24, #0x0               ; =0
100b36d70:     	ldr	q0, [x22, #0x60]
100b36d74:     	str	q0, [sp, #0xb0]
100b36d78:     	ldr	x8, [x22, #0x70]
100b36d7c:     	str	x8, [sp, #0xc0]
100b36d80:     	stp	xzr, xzr, [x22, #0x68]
100b36d84:     	str	xzr, [x22, #0x60]
100b36d88:     	mov	w20, #0xb6              ; =182
100b36d8c:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b36d90:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b36d94:     	ldr	x2, [x8, #0xf98]
100b36d98:     	mov	x0, x22
100b36d9c:     	mov	x1, x26
100b36da0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b36da4:     	cbz	x0, 0x100b37140 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xda4>
100b36da8:     	mov	x20, x0
100b36dac:     	adrp	x21, 0x102613000 <_mod_consts+0x22d0>
100b36db0:     	add	x21, x21, #0xfa0
100b36db4:     	ldp	x25, x1, [x21]
100b36db8:     	adrp	x2, 0x10259a000 <dyld_stub_binder+0x10259a000>
100b36dbc:     	add	x2, x2, #0x285
100b36dc0:     	mov	x0, x22
100b36dc4:     	bl	0x102421f5c <_DEEP_COPY_TUPLE_GUIDED>
100b36dc8:     	mov	x24, x0
100b36dcc:     	mov	w8, #0xb7               ; =183
100b36dd0:     	str	w8, [x23, #0x28]
100b36dd4:     	stp	x25, x28, [x29, #-0x80]
100b36dd8:     	ldr	x4, [x21, #0x10]
100b36ddc:     	sub	x2, x29, #0x80
100b36de0:     	add	x3, x0, #0x18
100b36de4:     	mov	x0, x22
100b36de8:     	mov	x1, x20
100b36dec:     	bl	0x10241bfa0 <_CALL_FUNCTION_WITH_ARGS2_KW_SPLIT>
100b36df0:     	ldr	x8, [x20]
100b36df4:     	subs	x8, x8, #0x1
100b36df8:     	str	x8, [x20]
100b36dfc:     	b.eq	0x100b370fc <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xd60>
100b36e00:     	ldr	x8, [x24]
100b36e04:     	subs	x8, x8, #0x1
100b36e08:     	str	x8, [x24]
100b36e0c:     	b.eq	0x100b37124 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xd88>
100b36e10:     	cbz	x0, 0x100b37140 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xda4>
100b36e14:     	mov	x26, #0x0               ; =0
100b36e18:     	mov	x25, #0x0               ; =0
100b36e1c:     	mov	x27, #0x0               ; =0
100b36e20:     	mov	x24, #0x0               ; =0
100b36e24:     	ldr	x8, [x22, #0x38]
100b36e28:     	ldr	x9, [x8, #0x8]
100b36e2c:     	ldp	x20, x9, [x9, #0x28]
100b36e30:     	str	x9, [x8, #0x8]
100b36e34:     	mov	w8, #-0x1               ; =-1
100b36e38:     	str	w8, [x20, #0x40]
100b36e3c:     	ldr	x8, [x20, #0x10]
100b36e40:     	mov	x22, x0
100b36e44:     	cbz	x8, 0x100b36e70 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xad4>
100b36e48:     	str	xzr, [x20, #0x10]
100b36e4c:     	ldr	x9, [x8]
100b36e50:     	subs	x9, x9, #0x1
100b36e54:     	str	x9, [x8]
100b36e58:     	b.ne	0x100b36e70 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xad4>
100b36e5c:     	ldr	x9, [x8, #0x8]
100b36e60:     	ldr	x9, [x9, #0x30]
100b36e64:     	mov	x0, x8
100b36e68:     	blr	x9
100b36e6c:     	mov	x0, x22
100b36e70:     	ldr	x8, [x20]
100b36e74:     	subs	x8, x8, #0x1
100b36e78:     	str	x8, [x20]
100b36e7c:     	ldr	x21, [sp, #0x60]
100b36e80:     	b.ne	0x100b36e98 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xafc>
100b36e84:     	ldr	x8, [x20, #0x8]
100b36e88:     	ldr	x8, [x8, #0x30]
100b36e8c:     	mov	x0, x20
100b36e90:     	blr	x8
100b36e94:     	mov	x0, x22
100b36e98:     	str	xzr, [x20, #0x88]
100b36e9c:     	cbz	x24, 0x100b36ec4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xb28>
100b36ea0:     	ldr	x8, [x24]
100b36ea4:     	subs	x8, x8, #0x1
100b36ea8:     	str	x8, [x24]
100b36eac:     	b.ne	0x100b36ec4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xb28>
100b36eb0:     	ldr	x8, [x24, #0x8]
100b36eb4:     	ldr	x8, [x8, #0x30]
100b36eb8:     	mov	x0, x24
100b36ebc:     	blr	x8
100b36ec0:     	mov	x0, x22
100b36ec4:     	cbz	x27, 0x100b36eec <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xb50>
100b36ec8:     	ldr	x8, [x27]
100b36ecc:     	subs	x8, x8, #0x1
100b36ed0:     	str	x8, [x27]
100b36ed4:     	b.ne	0x100b36eec <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xb50>
100b36ed8:     	ldr	x8, [x27, #0x8]
100b36edc:     	ldr	x8, [x8, #0x30]
100b36ee0:     	mov	x0, x27
100b36ee4:     	blr	x8
100b36ee8:     	mov	x0, x22
100b36eec:     	cbz	x28, 0x100b36f14 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xb78>
100b36ef0:     	ldr	x8, [x28]
100b36ef4:     	subs	x8, x8, #0x1
100b36ef8:     	str	x8, [x28]
100b36efc:     	b.ne	0x100b36f14 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xb78>
100b36f00:     	ldr	x8, [x28, #0x8]
100b36f04:     	ldr	x8, [x8, #0x30]
100b36f08:     	mov	x0, x28
100b36f0c:     	blr	x8
100b36f10:     	mov	x0, x22
100b36f14:     	cbz	x25, 0x100b36f3c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xba0>
100b36f18:     	ldr	x8, [x25]
100b36f1c:     	subs	x8, x8, #0x1
100b36f20:     	str	x8, [x25]
100b36f24:     	b.ne	0x100b36f3c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xba0>
100b36f28:     	ldr	x8, [x25, #0x8]
100b36f2c:     	ldr	x8, [x8, #0x30]
100b36f30:     	mov	x0, x25
100b36f34:     	blr	x8
100b36f38:     	mov	x0, x22
100b36f3c:     	cbz	x26, 0x100b36f64 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xbc8>
100b36f40:     	ldr	x8, [x26]
100b36f44:     	subs	x8, x8, #0x1
100b36f48:     	str	x8, [x26]
100b36f4c:     	b.ne	0x100b36f64 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xbc8>
100b36f50:     	ldr	x8, [x26, #0x8]
100b36f54:     	ldr	x8, [x8, #0x30]
100b36f58:     	mov	x0, x26
100b36f5c:     	blr	x8
100b36f60:     	mov	x0, x22
100b36f64:     	ldr	x26, [sp, #0x68]
100b36f68:     	ldr	x8, [x26]
100b36f6c:     	subs	x8, x8, #0x1
100b36f70:     	str	x8, [x26]
100b36f74:     	b.ne	0x100b36f90 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xbf4>
100b36f78:     	ldr	x8, [x26, #0x8]
100b36f7c:     	ldr	x8, [x8, #0x30]
100b36f80:     	mov	x20, x0
100b36f84:     	mov	x0, x26
100b36f88:     	blr	x8
100b36f8c:     	mov	x0, x20
100b36f90:     	ldr	x8, [x21]
100b36f94:     	subs	x8, x8, #0x1
100b36f98:     	str	x8, [x21]
100b36f9c:     	b.ne	0x100b37628 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x128c>
100b36fa0:     	ldr	x8, [x21, #0x8]
100b36fa4:     	ldr	x8, [x8, #0x30]
100b36fa8:     	mov	x20, x0
100b36fac:     	mov	x0, x21
100b36fb0:     	blr	x8
100b36fb4:     	mov	x0, x20
100b36fb8:     	b	0x100b37628 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x128c>
100b36fbc:     	mov	x26, #0x0               ; =0
100b36fc0:     	mov	x25, #0x0               ; =0
100b36fc4:     	mov	x28, #0x0               ; =0
100b36fc8:     	mov	x27, #0x0               ; =0
100b36fcc:     	mov	x24, #0x0               ; =0
100b36fd0:     	b	0x100b370dc <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xd40>
100b36fd4:     	ldr	q0, [x22, #0x60]
100b36fd8:     	str	q0, [sp, #0xb0]
100b36fdc:     	ldr	x8, [x22, #0x70]
100b36fe0:     	str	x8, [sp, #0xc0]
100b36fe4:     	stp	xzr, xzr, [x22, #0x68]
100b36fe8:     	str	xzr, [x22, #0x60]
100b36fec:     	ldr	x8, [x20]
100b36ff0:     	subs	x8, x8, #0x1
100b36ff4:     	str	x8, [x20]
100b36ff8:     	b.ne	0x100b3700c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xc70>
100b36ffc:     	ldr	x8, [x20, #0x8]
100b37000:     	ldr	x8, [x8, #0x30]
100b37004:     	mov	x0, x20
100b37008:     	blr	x8
100b3700c:     	mov	x26, #0x0               ; =0
100b37010:     	mov	x25, #0x0               ; =0
100b37014:     	mov	x28, #0x0               ; =0
100b37018:     	mov	x27, #0x0               ; =0
100b3701c:     	mov	x24, #0x0               ; =0
100b37020:     	mov	w20, #0xc1              ; =193
100b37024:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b37028:     	ldr	x8, [x20, #0x8]
100b3702c:     	ldr	x8, [x8, #0x30]
100b37030:     	mov	x21, x0
100b37034:     	mov	x0, x20
100b37038:     	blr	x8
100b3703c:     	mov	x0, x21
100b37040:     	ldr	x8, [x25]
100b37044:     	subs	x8, x8, #0x1
100b37048:     	str	x8, [x25]
100b3704c:     	b.ne	0x100b36704 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x368>
100b37050:     	ldr	x8, [x25, #0x8]
100b37054:     	ldr	x8, [x8, #0x30]
100b37058:     	mov	x20, x0
100b3705c:     	mov	x0, x25
100b37060:     	blr	x8
100b37064:     	mov	x0, x20
100b37068:     	cbnz	x20, 0x100b36708 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x36c>
100b3706c:     	mov	x26, #0x0               ; =0
100b37070:     	mov	x25, #0x0               ; =0
100b37074:     	mov	x28, #0x0               ; =0
100b37078:     	ldr	q0, [x22, #0x60]
100b3707c:     	str	q0, [sp, #0xb0]
100b37080:     	ldr	x8, [x22, #0x70]
100b37084:     	str	x8, [sp, #0xc0]
100b37088:     	stp	xzr, xzr, [x22, #0x68]
100b3708c:     	str	xzr, [x22, #0x60]
100b37090:     	mov	w20, #0xac              ; =172
100b37094:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b37098:     	ldr	x8, [x20, #0x8]
100b3709c:     	ldr	x8, [x8, #0x30]
100b370a0:     	mov	x0, x20
100b370a4:     	blr	x8
100b370a8:     	ldr	x8, [x25]
100b370ac:     	subs	x8, x8, #0x1
100b370b0:     	str	x8, [x25]
100b370b4:     	b.ne	0x100b36bbc <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x820>
100b370b8:     	ldr	x8, [x25, #0x8]
100b370bc:     	ldr	x8, [x8, #0x30]
100b370c0:     	mov	x0, x25
100b370c4:     	blr	x8
100b370c8:     	cbnz	x24, 0x100b36bc0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x824>
100b370cc:     	mov	x26, #0x0               ; =0
100b370d0:     	mov	x25, #0x0               ; =0
100b370d4:     	mov	x28, #0x0               ; =0
100b370d8:     	mov	x27, #0x0               ; =0
100b370dc:     	ldr	q0, [x22, #0x60]
100b370e0:     	str	q0, [sp, #0xb0]
100b370e4:     	ldr	x8, [x22, #0x70]
100b370e8:     	str	x8, [sp, #0xc0]
100b370ec:     	stp	xzr, xzr, [x22, #0x68]
100b370f0:     	str	xzr, [x22, #0x60]
100b370f4:     	mov	w20, #0xc1              ; =193
100b370f8:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b370fc:     	ldr	x8, [x20, #0x8]
100b37100:     	ldr	x8, [x8, #0x30]
100b37104:     	mov	x21, x0
100b37108:     	mov	x0, x20
100b3710c:     	blr	x8
100b37110:     	mov	x0, x21
100b37114:     	ldr	x8, [x24]
100b37118:     	subs	x8, x8, #0x1
100b3711c:     	str	x8, [x24]
100b37120:     	b.ne	0x100b36e10 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xa74>
100b37124:     	ldr	x8, [x24, #0x8]
100b37128:     	ldr	x8, [x8, #0x30]
100b3712c:     	mov	x20, x0
100b37130:     	mov	x0, x24
100b37134:     	blr	x8
100b37138:     	mov	x0, x20
100b3713c:     	cbnz	x20, 0x100b36e14 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xa78>
100b37140:     	mov	x26, #0x0               ; =0
100b37144:     	mov	x25, #0x0               ; =0
100b37148:     	mov	x27, #0x0               ; =0
100b3714c:     	mov	x24, #0x0               ; =0
100b37150:     	ldr	q0, [x22, #0x60]
100b37154:     	str	q0, [sp, #0xb0]
100b37158:     	ldr	x8, [x22, #0x70]
100b3715c:     	str	x8, [sp, #0xc0]
100b37160:     	stp	xzr, xzr, [x22, #0x68]
100b37164:     	str	xzr, [x22, #0x60]
100b37168:     	mov	w20, #0xb7              ; =183
100b3716c:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b37170:     	ldr	x8, [x20]
100b37174:     	subs	x8, x8, #0x1
100b37178:     	str	x8, [x20]
100b3717c:     	b.ne	0x100b37190 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xdf4>
100b37180:     	ldr	x8, [x20, #0x8]
100b37184:     	ldr	x8, [x8, #0x30]
100b37188:     	mov	x0, x20
100b3718c:     	blr	x8
100b37190:     	ldr	x1, [x26, #0x48]
100b37194:     	mov	x0, x22
100b37198:     	bl	0x1024129d4 <_MAKE_LIST1>
100b3719c:     	mov	x20, x0
100b371a0:     	ldr	x2, [x26, #0x10]
100b371a4:     	mov	x0, x22
100b371a8:     	mov	x1, x20
100b371ac:     	bl	0x100b30c14 <_LOOKUP_SUBSCRIPT_CONST>
100b371b0:     	mov	x25, x0
100b371b4:     	ldr	x8, [x20]
100b371b8:     	subs	x8, x8, #0x1
100b371bc:     	str	x8, [x20]
100b371c0:     	b.ne	0x100b371d4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xe38>
100b371c4:     	ldr	x8, [x20, #0x8]
100b371c8:     	ldr	x8, [x8, #0x30]
100b371cc:     	mov	x0, x20
100b371d0:     	blr	x8
100b371d4:     	cbz	x25, 0x100b37354 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfb8>
100b371d8:     	mov	x0, x25
100b371dc:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b371e0:     	cmp	w0, #0x1
100b371e4:     	b.eq	0x100b3726c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xed0>
100b371e8:     	cmn	w0, #0x1
100b371ec:     	b.ne	0x100b3723c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xea0>
100b371f0:     	ldr	q0, [x22, #0x60]
100b371f4:     	str	q0, [sp, #0xb0]
100b371f8:     	ldr	x8, [x22, #0x70]
100b371fc:     	str	x8, [sp, #0xc0]
100b37200:     	stp	xzr, xzr, [x22, #0x68]
100b37204:     	str	xzr, [x22, #0x60]
100b37208:     	ldr	x8, [x25]
100b3720c:     	subs	x8, x8, #0x1
100b37210:     	str	x8, [x25]
100b37214:     	b.ne	0x100b37228 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xe8c>
100b37218:     	ldr	x8, [x25, #0x8]
100b3721c:     	ldr	x8, [x8, #0x30]
100b37220:     	mov	x0, x25
100b37224:     	blr	x8
100b37228:     	mov	x26, #0x0               ; =0
100b3722c:     	mov	x25, #0x0               ; =0
100b37230:     	mov	x28, #0x0               ; =0
100b37234:     	mov	x27, #0x0               ; =0
100b37238:     	b	0x100b37384 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfe8>
100b3723c:     	ldr	x8, [x25]
100b37240:     	subs	x8, x8, #0x1
100b37244:     	str	x8, [x25]
100b37248:     	b.ne	0x100b3725c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xec0>
100b3724c:     	ldr	x8, [x25, #0x8]
100b37250:     	ldr	x8, [x8, #0x30]
100b37254:     	mov	x0, x25
100b37258:     	blr	x8
100b3725c:     	ldr	x25, [x26, #0x48]
100b37260:     	ldr	x8, [x25]
100b37264:     	add	x8, x8, #0x1
100b37268:     	str	x8, [x25]
100b3726c:     	mov	x0, x25
100b37270:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b37274:     	mov	x20, x0
100b37278:     	ldr	x8, [x25]
100b3727c:     	subs	x8, x8, #0x1
100b37280:     	str	x8, [x25]
100b37284:     	b.ne	0x100b37298 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xefc>
100b37288:     	ldr	x8, [x25, #0x8]
100b3728c:     	ldr	x8, [x8, #0x30]
100b37290:     	mov	x0, x25
100b37294:     	blr	x8
100b37298:     	cbz	x20, 0x100b3735c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfc0>
100b3729c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b372a0:     	ldr	x2, [x8, #0xdc8]
100b372a4:     	mov	x0, x22
100b372a8:     	mov	x1, x20
100b372ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b372b0:     	mov	x26, x0
100b372b4:     	ldr	x8, [x20]
100b372b8:     	subs	x8, x8, #0x1
100b372bc:     	str	x8, [x20]
100b372c0:     	b.ne	0x100b372d4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xf38>
100b372c4:     	ldr	x8, [x20, #0x8]
100b372c8:     	ldr	x8, [x8, #0x30]
100b372cc:     	mov	x0, x20
100b372d0:     	blr	x8
100b372d4:     	cbz	x26, 0x100b37360 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfc4>
100b372d8:     	mov	w8, #0xc2               ; =194
100b372dc:     	str	w8, [x23, #0x28]
100b372e0:     	mov	x0, x22
100b372e4:     	mov	x1, x26
100b372e8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100b372ec:     	mov	x25, x0
100b372f0:     	ldr	x8, [x26]
100b372f4:     	subs	x8, x8, #0x1
100b372f8:     	str	x8, [x26]
100b372fc:     	b.ne	0x100b37310 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xf74>
100b37300:     	ldr	x8, [x26, #0x8]
100b37304:     	ldr	x8, [x8, #0x30]
100b37308:     	mov	x0, x26
100b3730c:     	blr	x8
100b37310:     	cbz	x25, 0x100b37354 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfb8>
100b37314:     	mov	x0, x25
100b37318:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b3731c:     	cbz	w0, 0x100b376f8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x135c>
100b37320:     	cmn	w0, #0x1
100b37324:     	b.ne	0x100b37734 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1398>
100b37328:     	mov	x26, #0x0               ; =0
100b3732c:     	mov	x28, #0x0               ; =0
100b37330:     	mov	x27, #0x0               ; =0
100b37334:     	ldr	q0, [x22, #0x60]
100b37338:     	str	q0, [sp, #0xb0]
100b3733c:     	ldr	x8, [x22, #0x70]
100b37340:     	str	x8, [sp, #0xc0]
100b37344:     	stp	xzr, xzr, [x22, #0x68]
100b37348:     	str	xzr, [x22, #0x60]
100b3734c:     	mov	w20, #0xc3              ; =195
100b37350:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b37354:     	mov	x26, #0x0               ; =0
100b37358:     	b	0x100b37364 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfc8>
100b3735c:     	mov	x26, #0x0               ; =0
100b37360:     	mov	x25, #0x0               ; =0
100b37364:     	mov	x28, #0x0               ; =0
100b37368:     	mov	x27, #0x0               ; =0
100b3736c:     	ldr	q0, [x22, #0x60]
100b37370:     	str	q0, [sp, #0xb0]
100b37374:     	ldr	x8, [x22, #0x70]
100b37378:     	str	x8, [sp, #0xc0]
100b3737c:     	stp	xzr, xzr, [x22, #0x68]
100b37380:     	str	xzr, [x22, #0x60]
100b37384:     	mov	w20, #0xc2              ; =194
100b37388:     	ldr	x21, [sp, #0xc0]
100b3738c:     	cbz	x21, 0x100b373c4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1028>
100b37390:     	ldr	x8, [x21, #0x18]
100b37394:     	cmp	x8, x23
100b37398:     	b.eq	0x100b37404 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1068>
100b3739c:     	mov	x0, x23
100b373a0:     	mov	x1, x20
100b373a4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b373a8:     	str	x21, [x0, #0x10]
100b373ac:     	ldr	x8, [x21]
100b373b0:     	add	x8, x8, #0x1
100b373b4:     	str	x8, [x21]
100b373b8:     	ldr	x8, [sp, #0xc0]
100b373bc:     	cbnz	x8, 0x100b373d8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x103c>
100b373c0:     	b	0x100b37400 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1064>
100b373c4:     	mov	x0, x23
100b373c8:     	mov	x1, x20
100b373cc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b373d0:     	ldr	x8, [sp, #0xc0]
100b373d4:     	cbz	x8, 0x100b37400 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1064>
100b373d8:     	ldr	x9, [x8]
100b373dc:     	subs	x9, x9, #0x1
100b373e0:     	str	x9, [x8]
100b373e4:     	b.ne	0x100b37400 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1064>
100b373e8:     	ldr	x9, [x8, #0x8]
100b373ec:     	ldr	x9, [x9, #0x30]
100b373f0:     	mov	x20, x0
100b373f4:     	mov	x0, x8
100b373f8:     	blr	x9
100b373fc:     	mov	x0, x20
100b37400:     	str	x0, [sp, #0xc0]
100b37404:     	stp	x26, xzr, [sp, #0x38]
100b37408:     	stp	x28, x25, [sp, #0x28]
100b3740c:     	stp	x24, x27, [sp, #0x18]
100b37410:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100b37414:     	add	x1, x1, #0xba9
100b37418:     	ldp	x21, x8, [sp, #0x60]
100b3741c:     	stp	x21, x19, [sp, #0x8]
100b37420:     	str	x8, [sp]
100b37424:     	mov	x0, x23
100b37428:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100b3742c:     	adrp	x20, 0x102613000 <_mod_consts+0x22d0>
100b37430:     	ldr	x0, [x20, #0xda8]
100b37434:     	cmp	x23, x0
100b37438:     	b.ne	0x100b3745c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x10c0>
100b3743c:     	ldr	x8, [x0]
100b37440:     	subs	x8, x8, #0x1
100b37444:     	str	x8, [x0]
100b37448:     	b.ne	0x100b37458 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x10bc>
100b3744c:     	ldr	x8, [x0, #0x8]
100b37450:     	ldr	x8, [x8, #0x30]
100b37454:     	blr	x8
100b37458:     	str	xzr, [x20, #0xda8]
100b3745c:     	ldr	x8, [x22, #0x38]
100b37460:     	ldr	x9, [x8, #0x8]
100b37464:     	ldp	x20, x9, [x9, #0x28]
100b37468:     	str	x9, [x8, #0x8]
100b3746c:     	mov	w8, #-0x1               ; =-1
100b37470:     	str	w8, [x20, #0x40]
100b37474:     	ldr	x0, [x20, #0x10]
100b37478:     	cbz	x0, 0x100b37490 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x10f4>
100b3747c:     	str	xzr, [x20, #0x10]
100b37480:     	ldr	x8, [x0]
100b37484:     	subs	x8, x8, #0x1
100b37488:     	str	x8, [x0]
100b3748c:     	b.eq	0x100b376d8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x133c>
100b37490:     	ldr	x8, [x20]
100b37494:     	subs	x8, x8, #0x1
100b37498:     	str	x8, [x20]
100b3749c:     	b.ne	0x100b374b0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1114>
100b374a0:     	ldr	x8, [x20, #0x8]
100b374a4:     	ldr	x8, [x8, #0x30]
100b374a8:     	mov	x0, x20
100b374ac:     	blr	x8
100b374b0:     	str	xzr, [x20, #0x88]
100b374b4:     	ldr	q0, [sp, #0xb0]
100b374b8:     	str	q0, [sp, #0x70]
100b374bc:     	ldr	x8, [sp, #0xc0]
100b374c0:     	str	x8, [sp, #0x80]
100b374c4:     	stp	xzr, xzr, [sp, #0xb0]
100b374c8:     	str	xzr, [sp, #0xc0]
100b374cc:     	cbz	x24, 0x100b374f0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1154>
100b374d0:     	ldr	x8, [x24]
100b374d4:     	subs	x8, x8, #0x1
100b374d8:     	str	x8, [x24]
100b374dc:     	b.ne	0x100b374f0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1154>
100b374e0:     	ldr	x8, [x24, #0x8]
100b374e4:     	ldr	x8, [x8, #0x30]
100b374e8:     	mov	x0, x24
100b374ec:     	blr	x8
100b374f0:     	cbz	x27, 0x100b37514 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1178>
100b374f4:     	ldr	x8, [x27]
100b374f8:     	subs	x8, x8, #0x1
100b374fc:     	str	x8, [x27]
100b37500:     	b.ne	0x100b37514 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1178>
100b37504:     	ldr	x8, [x27, #0x8]
100b37508:     	ldr	x8, [x8, #0x30]
100b3750c:     	mov	x0, x27
100b37510:     	blr	x8
100b37514:     	cbz	x28, 0x100b37538 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x119c>
100b37518:     	ldr	x8, [x28]
100b3751c:     	subs	x8, x8, #0x1
100b37520:     	str	x8, [x28]
100b37524:     	b.ne	0x100b37538 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x119c>
100b37528:     	ldr	x8, [x28, #0x8]
100b3752c:     	ldr	x8, [x8, #0x30]
100b37530:     	mov	x0, x28
100b37534:     	blr	x8
100b37538:     	cbz	x25, 0x100b3755c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x11c0>
100b3753c:     	ldr	x8, [x25]
100b37540:     	subs	x8, x8, #0x1
100b37544:     	str	x8, [x25]
100b37548:     	b.ne	0x100b3755c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x11c0>
100b3754c:     	ldr	x8, [x25, #0x8]
100b37550:     	ldr	x8, [x8, #0x30]
100b37554:     	mov	x0, x25
100b37558:     	blr	x8
100b3755c:     	cbz	x26, 0x100b37580 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x11e4>
100b37560:     	ldr	x8, [x26]
100b37564:     	subs	x8, x8, #0x1
100b37568:     	str	x8, [x26]
100b3756c:     	b.ne	0x100b37580 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x11e4>
100b37570:     	ldr	x8, [x26, #0x8]
100b37574:     	ldr	x8, [x8, #0x30]
100b37578:     	mov	x0, x26
100b3757c:     	blr	x8
100b37580:     	ldr	q0, [sp, #0x70]
100b37584:     	str	q0, [sp, #0xb0]
100b37588:     	ldr	x8, [sp, #0x80]
100b3758c:     	str	x8, [sp, #0xc0]
100b37590:     	ldr	x0, [sp, #0x68]
100b37594:     	ldr	x8, [x0]
100b37598:     	subs	x8, x8, #0x1
100b3759c:     	str	x8, [x0]
100b375a0:     	b.eq	0x100b37688 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x12ec>
100b375a4:     	ldr	x8, [x21]
100b375a8:     	subs	x8, x8, #0x1
100b375ac:     	str	x8, [x21]
100b375b0:     	b.eq	0x100b376a4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1308>
100b375b4:     	ldr	x8, [x19]
100b375b8:     	subs	x8, x8, #0x1
100b375bc:     	str	x8, [x19]
100b375c0:     	b.eq	0x100b376c4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1328>
100b375c4:     	ldr	x8, [sp, #0xc0]
100b375c8:     	ldp	x0, x20, [x22, #0x60]
100b375cc:     	ldr	x19, [x22, #0x70]
100b375d0:     	ldr	q0, [sp, #0xb0]
100b375d4:     	str	q0, [x22, #0x60]
100b375d8:     	str	x8, [x22, #0x70]
100b375dc:     	cbz	x0, 0x100b375fc <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1260>
100b375e0:     	ldr	x8, [x0]
100b375e4:     	subs	x8, x8, #0x1
100b375e8:     	str	x8, [x0]
100b375ec:     	b.ne	0x100b375fc <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1260>
100b375f0:     	ldr	x8, [x0, #0x8]
100b375f4:     	ldr	x8, [x8, #0x30]
100b375f8:     	blr	x8
100b375fc:     	cbz	x20, 0x100b37620 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1284>
100b37600:     	ldr	x8, [x20]
100b37604:     	subs	x8, x8, #0x1
100b37608:     	str	x8, [x20]
100b3760c:     	b.ne	0x100b37620 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1284>
100b37610:     	ldr	x8, [x20, #0x8]
100b37614:     	ldr	x8, [x8, #0x30]
100b37618:     	mov	x0, x20
100b3761c:     	blr	x8
100b37620:     	mov	x0, #0x0                ; =0
100b37624:     	cbz	x19, 0x100b37650 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x12b4>
100b37628:     	ldr	x8, [x19]
100b3762c:     	subs	x8, x8, #0x1
100b37630:     	str	x8, [x19]
100b37634:     	b.ne	0x100b37650 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x12b4>
100b37638:     	ldr	x8, [x19, #0x8]
100b3763c:     	ldr	x8, [x8, #0x30]
100b37640:     	mov	x20, x0
100b37644:     	mov	x0, x19
100b37648:     	blr	x8
100b3764c:     	mov	x0, x20
100b37650:     	ldur	x8, [x29, #-0x60]
100b37654:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b37658:     	ldr	x9, [x9, #0x10]
100b3765c:     	ldr	x9, [x9]
100b37660:     	cmp	x9, x8
100b37664:     	b.ne	0x100b379c4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1628>
100b37668:     	ldp	x29, x30, [sp, #0x170]
100b3766c:     	ldp	x20, x19, [sp, #0x160]
100b37670:     	ldp	x22, x21, [sp, #0x150]
100b37674:     	ldp	x24, x23, [sp, #0x140]
100b37678:     	ldp	x26, x25, [sp, #0x130]
100b3767c:     	ldp	x28, x27, [sp, #0x120]
100b37680:     	add	sp, sp, #0x180
100b37684:     	ret
100b37688:     	ldr	x8, [x0, #0x8]
100b3768c:     	ldr	x8, [x8, #0x30]
100b37690:     	blr	x8
100b37694:     	ldr	x8, [x21]
100b37698:     	subs	x8, x8, #0x1
100b3769c:     	str	x8, [x21]
100b376a0:     	b.ne	0x100b375b4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1218>
100b376a4:     	ldr	x8, [x21, #0x8]
100b376a8:     	ldr	x8, [x8, #0x30]
100b376ac:     	mov	x0, x21
100b376b0:     	blr	x8
100b376b4:     	ldr	x8, [x19]
100b376b8:     	subs	x8, x8, #0x1
100b376bc:     	str	x8, [x19]
100b376c0:     	b.ne	0x100b375c4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1228>
100b376c4:     	ldr	x8, [x19, #0x8]
100b376c8:     	ldr	x8, [x8, #0x30]
100b376cc:     	mov	x0, x19
100b376d0:     	blr	x8
100b376d4:     	b	0x100b375c4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1228>
100b376d8:     	ldr	x8, [x0, #0x8]
100b376dc:     	ldr	x8, [x8, #0x30]
100b376e0:     	blr	x8
100b376e4:     	ldr	x8, [x20]
100b376e8:     	subs	x8, x8, #0x1
100b376ec:     	str	x8, [x20]
100b376f0:     	b.ne	0x100b374b0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1114>
100b376f4:     	b	0x100b374a0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1104>
100b376f8:     	mov	w8, #0xc4               ; =196
100b376fc:     	str	w8, [x23, #0x28]
100b37700:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b37704:     	add	x8, x8, #0xe98
100b37708:     	ldr	x2, [x8]
100b3770c:     	ldr	x8, [x8, #0x130]
100b37710:     	add	x3, x8, #0x18
100b37714:     	mov	x0, x22
100b37718:     	ldr	x1, [sp, #0x68]
100b3771c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100b37720:     	cbz	x0, 0x100b378fc <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1560>
100b37724:     	mov	x26, #0x0               ; =0
100b37728:     	mov	x28, #0x0               ; =0
100b3772c:     	mov	x27, #0x0               ; =0
100b37730:     	b	0x100b36e24 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xa88>
100b37734:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b37738:     	ldr	x2, [x8, #0xf60]
100b3773c:     	mov	x0, x22
100b37740:     	ldr	x1, [sp, #0x68]
100b37744:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b37748:     	cbz	x0, 0x100b37928 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x158c>
100b3774c:     	mov	x20, x0
100b37750:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b37754:     	add	x8, x8, #0xee0
100b37758:     	ldr	x9, [x8, #0xf0]
100b3775c:     	mov	w10, #0xc5              ; =197
100b37760:     	str	w10, [x23, #0x28]
100b37764:     	stp	x24, x9, [x29, #-0x80]
100b37768:     	ldr	x9, [x8]
100b3776c:     	ldr	x4, [x8, #0x90]
100b37770:     	sub	x2, x29, #0x80
100b37774:     	add	x3, x9, #0x18
100b37778:     	mov	x0, x22
100b3777c:     	mov	x1, x20
100b37780:     	bl	0x10241bfa0 <_CALL_FUNCTION_WITH_ARGS2_KW_SPLIT>
100b37784:     	mov	x26, x0
100b37788:     	ldr	x8, [x20]
100b3778c:     	subs	x8, x8, #0x1
100b37790:     	str	x8, [x20]
100b37794:     	b.ne	0x100b377a8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x140c>
100b37798:     	ldr	x8, [x20, #0x8]
100b3779c:     	ldr	x8, [x8, #0x30]
100b377a0:     	mov	x0, x20
100b377a4:     	blr	x8
100b377a8:     	cbz	x26, 0x100b3792c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1590>
100b377ac:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b377b0:     	ldr	x2, [x8, #0xec0]
100b377b4:     	mov	x0, x22
100b377b8:     	ldr	x1, [sp, #0x68]
100b377bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b377c0:     	str	x0, [sp, #0x58]
100b377c4:     	cbz	x0, 0x100b37a34 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1698>
100b377c8:     	adrp	x21, 0x102613000 <_mod_consts+0x22d0>
100b377cc:     	add	x21, x21, #0xdb8
100b377d0:     	ldr	x1, [x21, #0x158]
100b377d4:     	mov	x0, x22
100b377d8:     	bl	0x10240e0dc <_DICT_COPY>
100b377dc:     	mov	x20, x0
100b377e0:     	mov	x0, x22
100b377e4:     	mov	w1, #0x2                ; =2
100b377e8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100b377ec:     	mov	x27, x0
100b377f0:     	str	x20, [x0, #0x18]
100b377f4:     	ldr	x2, [x21]
100b377f8:     	mov	x0, x22
100b377fc:     	ldr	x1, [sp, #0x68]
100b37800:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b37804:     	cbz	x0, 0x100b37954 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x15b8>
100b37808:     	mov	x20, x0
100b3780c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b37810:     	ldr	x2, [x8, #0xfd8]
100b37814:     	mov	x0, x22
100b37818:     	mov	x1, x20
100b3781c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b37820:     	mov	x28, x0
100b37824:     	ldr	x8, [x20]
100b37828:     	subs	x8, x8, #0x1
100b3782c:     	str	x8, [x20]
100b37830:     	b.ne	0x100b37844 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x14a8>
100b37834:     	ldr	x8, [x20, #0x8]
100b37838:     	ldr	x8, [x8, #0x30]
100b3783c:     	mov	x0, x20
100b37840:     	blr	x8
100b37844:     	cbz	x28, 0x100b37954 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x15b8>
100b37848:     	mov	w8, #0xca               ; =202
100b3784c:     	str	w8, [x23, #0x28]
100b37850:     	stp	x25, x26, [x29, #-0x80]
100b37854:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b37858:     	ldr	x3, [x8, #0xfe0]
100b3785c:     	sub	x2, x29, #0x80
100b37860:     	mov	x0, x22
100b37864:     	mov	x1, x28
100b37868:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100b3786c:     	mov	x20, x0
100b37870:     	ldr	x8, [x28]
100b37874:     	subs	x8, x8, #0x1
100b37878:     	str	x8, [x28]
100b3787c:     	b.ne	0x100b37890 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x14f4>
100b37880:     	ldr	x8, [x28, #0x8]
100b37884:     	ldr	x8, [x8, #0x30]
100b37888:     	mov	x0, x28
100b3788c:     	blr	x8
100b37890:     	cbz	x20, 0x100b37954 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x15b8>
100b37894:     	str	x20, [x27, #0x20]
100b37898:     	stur	x27, [x29, #-0x80]
100b3789c:     	sub	x1, x29, #0x80
100b378a0:     	mov	x0, x22
100b378a4:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
100b378a8:     	cbz	x0, 0x100b379c8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x162c>
100b378ac:     	mov	x27, x0
100b378b0:     	mov	w8, #0xc7               ; =199
100b378b4:     	str	w8, [x23, #0x28]
100b378b8:     	mov	x0, x22
100b378bc:     	ldr	x20, [sp, #0x58]
100b378c0:     	mov	x1, x20
100b378c4:     	mov	x2, x27
100b378c8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b378cc:     	str	x0, [sp, #0x50]
100b378d0:     	ldr	x8, [x20]
100b378d4:     	subs	x8, x8, #0x1
100b378d8:     	str	x8, [x20]
100b378dc:     	b.eq	0x100b379fc <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1660>
100b378e0:     	ldr	x8, [x27]
100b378e4:     	subs	x8, x8, #0x1
100b378e8:     	str	x8, [x27]
100b378ec:     	b.eq	0x100b37a1c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1680>
100b378f0:     	ldr	x8, [sp, #0x50]
100b378f4:     	cbnz	x8, 0x100b37ef0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1b54>
100b378f8:     	b	0x100b37a34 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1698>
100b378fc:     	mov	x26, #0x0               ; =0
100b37900:     	mov	x28, #0x0               ; =0
100b37904:     	mov	x27, #0x0               ; =0
100b37908:     	ldr	q0, [x22, #0x60]
100b3790c:     	str	q0, [sp, #0xb0]
100b37910:     	ldr	x8, [x22, #0x70]
100b37914:     	str	x8, [sp, #0xc0]
100b37918:     	stp	xzr, xzr, [x22, #0x68]
100b3791c:     	str	xzr, [x22, #0x60]
100b37920:     	mov	w20, #0xc4              ; =196
100b37924:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b37928:     	mov	x26, #0x0               ; =0
100b3792c:     	mov	x28, #0x0               ; =0
100b37930:     	mov	x27, #0x0               ; =0
100b37934:     	ldr	q0, [x22, #0x60]
100b37938:     	str	q0, [sp, #0xb0]
100b3793c:     	ldr	x8, [x22, #0x70]
100b37940:     	str	x8, [sp, #0xc0]
100b37944:     	stp	xzr, xzr, [x22, #0x68]
100b37948:     	str	xzr, [x22, #0x60]
100b3794c:     	mov	w20, #0xc5              ; =197
100b37950:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b37954:     	mov	x8, x22
100b37958:     	ldr	x11, [x8, #0x60]!
100b3795c:     	ldp	x9, x10, [x22, #0x68]
100b37960:     	stp	x11, x9, [sp, #0xb0]
100b37964:     	str	x10, [sp, #0xc0]
100b37968:     	stp	xzr, xzr, [x8, #0x8]
100b3796c:     	str	xzr, [x8]
100b37970:     	ldr	x9, [sp, #0x58]
100b37974:     	ldr	x8, [x9]
100b37978:     	subs	x8, x8, #0x1
100b3797c:     	str	x8, [x9]
100b37980:     	b.ne	0x100b37994 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x15f8>
100b37984:     	ldr	x0, [sp, #0x58]
100b37988:     	ldr	x8, [x0, #0x8]
100b3798c:     	ldr	x8, [x8, #0x30]
100b37990:     	blr	x8
100b37994:     	ldr	x8, [x27]
100b37998:     	subs	x8, x8, #0x1
100b3799c:     	str	x8, [x27]
100b379a0:     	b.eq	0x100b379ac <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1610>
100b379a4:     	mov	w1, #0xca               ; =202
100b379a8:     	b	0x100b37a50 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x16b4>
100b379ac:     	ldr	x8, [x27, #0x8]
100b379b0:     	ldr	x8, [x8, #0x30]
100b379b4:     	mov	x0, x27
100b379b8:     	blr	x8
100b379bc:     	mov	w1, #0xca               ; =202
100b379c0:     	b	0x100b37a50 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x16b4>
100b379c4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100b379c8:     	ldr	q0, [x22, #0x60]
100b379cc:     	str	q0, [sp, #0xb0]
100b379d0:     	ldr	x8, [x22, #0x70]
100b379d4:     	str	x8, [sp, #0xc0]
100b379d8:     	stp	xzr, xzr, [x22, #0x68]
100b379dc:     	str	xzr, [x22, #0x60]
100b379e0:     	ldr	x9, [sp, #0x58]
100b379e4:     	ldr	x8, [x9]
100b379e8:     	subs	x8, x8, #0x1
100b379ec:     	str	x8, [x9]
100b379f0:     	b.eq	0x100b37fc4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1c28>
100b379f4:     	mov	w1, #0xc8               ; =200
100b379f8:     	b	0x100b37a50 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x16b4>
100b379fc:     	ldr	x0, [sp, #0x58]
100b37a00:     	ldr	x8, [x0, #0x8]
100b37a04:     	ldr	x8, [x8, #0x30]
100b37a08:     	blr	x8
100b37a0c:     	ldr	x8, [x27]
100b37a10:     	subs	x8, x8, #0x1
100b37a14:     	str	x8, [x27]
100b37a18:     	b.ne	0x100b378f0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1554>
100b37a1c:     	ldr	x8, [x27, #0x8]
100b37a20:     	ldr	x8, [x8, #0x30]
100b37a24:     	mov	x0, x27
100b37a28:     	blr	x8
100b37a2c:     	ldr	x8, [sp, #0x50]
100b37a30:     	cbnz	x8, 0x100b37ef0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1b54>
100b37a34:     	ldr	q0, [x22, #0x60]
100b37a38:     	str	q0, [sp, #0xb0]
100b37a3c:     	ldr	x8, [x22, #0x70]
100b37a40:     	str	x8, [sp, #0xc0]
100b37a44:     	stp	xzr, xzr, [x22, #0x68]
100b37a48:     	str	xzr, [x22, #0x60]
100b37a4c:     	mov	w1, #0xc7               ; =199
100b37a50:     	ldr	q0, [sp, #0xb0]
100b37a54:     	stur	q0, [x29, #-0x80]
100b37a58:     	ldr	x8, [sp, #0xc0]
100b37a5c:     	stur	x8, [x29, #-0x70]
100b37a60:     	stp	xzr, xzr, [sp, #0xb8]
100b37a64:     	str	xzr, [sp, #0xb0]
100b37a68:     	ldr	x8, [x22, #0x140]
100b37a6c:     	str	x8, [sp, #0x58]
100b37a70:     	cbz	x8, 0x100b37a84 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x16e8>
100b37a74:     	ldr	x9, [sp, #0x58]
100b37a78:     	ldr	x8, [x9]
100b37a7c:     	add	x8, x8, #0x1
100b37a80:     	str	x8, [x9]
100b37a84:     	ldur	x21, [x29, #-0x70]
100b37a88:     	mov	x0, x23
100b37a8c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b37a90:     	mov	x20, x0
100b37a94:     	cbz	x21, 0x100b37aa8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x170c>
100b37a98:     	str	x21, [x20, #0x10]
100b37a9c:     	ldr	x8, [x21]
100b37aa0:     	add	x8, x8, #0x1
100b37aa4:     	str	x8, [x21]
100b37aa8:     	ldur	x0, [x29, #-0x70]
100b37aac:     	cbz	x0, 0x100b37acc <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1730>
100b37ab0:     	ldr	x8, [x0]
100b37ab4:     	subs	x8, x8, #0x1
100b37ab8:     	str	x8, [x0]
100b37abc:     	b.ne	0x100b37acc <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1730>
100b37ac0:     	ldr	x8, [x0, #0x8]
100b37ac4:     	ldr	x8, [x8, #0x30]
100b37ac8:     	blr	x8
100b37acc:     	stur	x20, [x29, #-0x70]
100b37ad0:     	sub	x1, x29, #0x80
100b37ad4:     	mov	x0, x22
100b37ad8:     	bl	0x100b320e4 <_PUBLISH_CURRENT_EXCEPTION>
100b37adc:     	ldr	x8, [x22, #0x140]
100b37ae0:     	ldr	x1, [x8, #0x8]
100b37ae4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b37ae8:     	ldr	x8, [x8, #0x1e8]
100b37aec:     	ldr	x2, [x8]
100b37af0:     	mov	x0, x22
100b37af4:     	bl	0x100b32224 <_EXCEPTION_MATCH_BOOL>
100b37af8:     	ldr	x27, [x22, #0x140]
100b37afc:     	cbz	w0, 0x100b37b8c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x17f0>
100b37b00:     	ldr	x8, [x27]
100b37b04:     	add	x8, x8, #0x1
100b37b08:     	str	x8, [x27]
100b37b0c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b37b10:     	ldr	x2, [x8, #0xe98]
100b37b14:     	mov	x0, x22
100b37b18:     	ldr	x1, [sp, #0x68]
100b37b1c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b37b20:     	cbz	x0, 0x100b37da0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1a04>
100b37b24:     	mov	x20, x0
100b37b28:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b37b2c:     	ldr	x21, [x8, #0xf28]
100b37b30:     	mov	x0, x27
100b37b34:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b37b38:     	cbz	x0, 0x100b37cf8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x195c>
100b37b3c:     	mov	x28, x0
100b37b40:     	mov	w8, #0xd1               ; =209
100b37b44:     	str	w8, [x23, #0x28]
100b37b48:     	stp	x21, x0, [x29, #-0xa0]
100b37b4c:     	sub	x2, x29, #0xa0
100b37b50:     	mov	x0, x22
100b37b54:     	mov	x1, x20
100b37b58:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100b37b5c:     	str	x0, [sp, #0x50]
100b37b60:     	ldr	x8, [x20]
100b37b64:     	subs	x8, x8, #0x1
100b37b68:     	str	x8, [x20]
100b37b6c:     	b.eq	0x100b37d68 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x19cc>
100b37b70:     	ldr	x8, [x28]
100b37b74:     	subs	x8, x8, #0x1
100b37b78:     	str	x8, [x28]
100b37b7c:     	b.eq	0x100b37d88 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x19ec>
100b37b80:     	ldr	x8, [sp, #0x50]
100b37b84:     	cbnz	x8, 0x100b37ea4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1b08>
100b37b88:     	b	0x100b37da0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1a04>
100b37b8c:     	ldr	x1, [x27, #0x8]
100b37b90:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b37b94:     	ldr	x8, [x8, #0xe0]
100b37b98:     	ldr	x2, [x8]
100b37b9c:     	mov	x0, x22
100b37ba0:     	bl	0x100b32224 <_EXCEPTION_MATCH_BOOL>
100b37ba4:     	cbz	w0, 0x100b37d34 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1998>
100b37ba8:     	ldr	x27, [x22, #0x140]
100b37bac:     	ldr	x8, [x27]
100b37bb0:     	add	x8, x8, #0x1
100b37bb4:     	str	x8, [x27]
100b37bb8:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b37bbc:     	ldr	x2, [x8, #0xec0]
100b37bc0:     	mov	x0, x22
100b37bc4:     	ldr	x1, [sp, #0x68]
100b37bc8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b37bcc:     	str	x0, [sp, #0x48]
100b37bd0:     	cbz	x0, 0x100b37f00 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1b64>
100b37bd4:     	adrp	x21, 0x102613000 <_mod_consts+0x22d0>
100b37bd8:     	add	x21, x21, #0xe00
100b37bdc:     	ldr	x28, [x21, #0xc8]
100b37be0:     	mov	w0, #0x5                ; =5
100b37be4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100b37be8:     	mov	x20, x0
100b37bec:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b37bf0:     	ldr	x2, [x2, #0x380]
100b37bf4:     	mov	x1, x28
100b37bf8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b37bfc:     	ldr	x21, [x21]
100b37c00:     	mov	x0, x27
100b37c04:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b37c08:     	cbz	x0, 0x100b37e08 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1a6c>
100b37c0c:     	mov	x28, x0
100b37c10:     	mov	x0, x20
100b37c14:     	mov	x1, x21
100b37c18:     	mov	x2, x28
100b37c1c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b37c20:     	ldr	x8, [x28]
100b37c24:     	subs	x8, x8, #0x1
100b37c28:     	str	x8, [x28]
100b37c2c:     	b.ne	0x100b37c40 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x18a4>
100b37c30:     	ldr	x8, [x28, #0x8]
100b37c34:     	ldr	x8, [x8, #0x30]
100b37c38:     	mov	x0, x28
100b37c3c:     	blr	x8
100b37c40:     	adrp	x21, 0x102613000 <_mod_consts+0x22d0>
100b37c44:     	add	x21, x21, #0xe18
100b37c48:     	ldr	x1, [x21, #0x1d0]
100b37c4c:     	mov	x0, x20
100b37c50:     	mov	x2, x25
100b37c54:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b37c58:     	ldr	x1, [x21]
100b37c5c:     	ldr	x2, [x21, #0x1d8]
100b37c60:     	mov	x0, x20
100b37c64:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b37c68:     	ldr	x21, [x21, #0x1e0]
100b37c6c:     	mov	x0, x22
100b37c70:     	mov	x1, #0x0                ; =0
100b37c74:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100b37c78:     	mov	x28, x0
100b37c7c:     	mov	x0, x20
100b37c80:     	mov	x1, x21
100b37c84:     	mov	x2, x28
100b37c88:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b37c8c:     	ldr	x8, [x28]
100b37c90:     	subs	x8, x8, #0x1
100b37c94:     	str	x8, [x28]
100b37c98:     	b.ne	0x100b37cac <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1910>
100b37c9c:     	ldr	x8, [x28, #0x8]
100b37ca0:     	ldr	x8, [x8, #0x30]
100b37ca4:     	mov	x0, x28
100b37ca8:     	blr	x8
100b37cac:     	mov	w8, #0xd3               ; =211
100b37cb0:     	str	w8, [x23, #0x28]
100b37cb4:     	mov	x0, x22
100b37cb8:     	ldr	x21, [sp, #0x48]
100b37cbc:     	mov	x1, x21
100b37cc0:     	mov	x2, x20
100b37cc4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b37cc8:     	str	x0, [sp, #0x50]
100b37ccc:     	ldr	x8, [x21]
100b37cd0:     	subs	x8, x8, #0x1
100b37cd4:     	str	x8, [x21]
100b37cd8:     	b.eq	0x100b37e6c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1ad0>
100b37cdc:     	ldr	x8, [x20]
100b37ce0:     	subs	x8, x8, #0x1
100b37ce4:     	str	x8, [x20]
100b37ce8:     	b.eq	0x100b37e8c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1af0>
100b37cec:     	ldr	x8, [sp, #0x50]
100b37cf0:     	cbnz	x8, 0x100b37ea4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1b08>
100b37cf4:     	b	0x100b37f00 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1b64>
100b37cf8:     	ldr	q0, [x22, #0x60]
100b37cfc:     	str	q0, [sp, #0xb0]
100b37d00:     	ldr	x8, [x22, #0x70]
100b37d04:     	str	x8, [sp, #0xc0]
100b37d08:     	stp	xzr, xzr, [x22, #0x68]
100b37d0c:     	str	xzr, [x22, #0x60]
100b37d10:     	ldr	x8, [x20]
100b37d14:     	subs	x8, x8, #0x1
100b37d18:     	str	x8, [x20]
100b37d1c:     	b.ne	0x100b37db8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1a1c>
100b37d20:     	ldr	x8, [x20, #0x8]
100b37d24:     	ldr	x8, [x8, #0x30]
100b37d28:     	mov	x0, x20
100b37d2c:     	blr	x8
100b37d30:     	b	0x100b37db8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1a1c>
100b37d34:     	add	x1, sp, #0xb0
100b37d38:     	mov	x0, x22
100b37d3c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100b37d40:     	tbz	w0, #0x0, 0x100b37fdc <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1c40>
100b37d44:     	mov	w20, #0x0               ; =0
100b37d48:     	ldr	x8, [sp, #0xc0]
100b37d4c:     	cbz	x8, 0x100b37f64 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1bc8>
100b37d50:     	ldr	x9, [x8, #0x18]
100b37d54:     	cmp	x9, x23
100b37d58:     	b.ne	0x100b37f64 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1bc8>
100b37d5c:     	ldr	w8, [x8, #0x24]
100b37d60:     	str	w8, [x23, #0x28]
100b37d64:     	b	0x100b37f64 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1bc8>
100b37d68:     	ldr	x8, [x20, #0x8]
100b37d6c:     	ldr	x8, [x8, #0x30]
100b37d70:     	mov	x0, x20
100b37d74:     	blr	x8
100b37d78:     	ldr	x8, [x28]
100b37d7c:     	subs	x8, x8, #0x1
100b37d80:     	str	x8, [x28]
100b37d84:     	b.ne	0x100b37b80 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x17e4>
100b37d88:     	ldr	x8, [x28, #0x8]
100b37d8c:     	ldr	x8, [x8, #0x30]
100b37d90:     	mov	x0, x28
100b37d94:     	blr	x8
100b37d98:     	ldr	x8, [sp, #0x50]
100b37d9c:     	cbnz	x8, 0x100b37ea4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1b08>
100b37da0:     	ldr	q0, [x22, #0x60]
100b37da4:     	str	q0, [sp, #0xb0]
100b37da8:     	ldr	x8, [x22, #0x70]
100b37dac:     	str	x8, [sp, #0xc0]
100b37db0:     	stp	xzr, xzr, [x22, #0x68]
100b37db4:     	str	xzr, [x22, #0x60]
100b37db8:     	ldr	q0, [sp, #0xb0]
100b37dbc:     	stur	q0, [x29, #-0xa0]
100b37dc0:     	ldr	x8, [sp, #0xc0]
100b37dc4:     	stur	x8, [x29, #-0x90]
100b37dc8:     	stp	xzr, xzr, [sp, #0xb8]
100b37dcc:     	str	xzr, [sp, #0xb0]
100b37dd0:     	ldr	x8, [x27]
100b37dd4:     	subs	x8, x8, #0x1
100b37dd8:     	str	x8, [x27]
100b37ddc:     	b.ne	0x100b37df0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1a54>
100b37de0:     	ldr	x8, [x27, #0x8]
100b37de4:     	ldr	x8, [x8, #0x30]
100b37de8:     	mov	x0, x27
100b37dec:     	blr	x8
100b37df0:     	ldur	q0, [x29, #-0xa0]
100b37df4:     	str	q0, [sp, #0xb0]
100b37df8:     	ldur	x8, [x29, #-0x90]
100b37dfc:     	str	x8, [sp, #0xc0]
100b37e00:     	mov	w20, #0xd1              ; =209
100b37e04:     	b	0x100b37f64 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1bc8>
100b37e08:     	ldr	q0, [x22, #0x60]
100b37e0c:     	str	q0, [sp, #0xb0]
100b37e10:     	ldr	x8, [x22, #0x70]
100b37e14:     	str	x8, [sp, #0xc0]
100b37e18:     	stp	xzr, xzr, [x22, #0x68]
100b37e1c:     	str	xzr, [x22, #0x60]
100b37e20:     	ldr	x9, [sp, #0x48]
100b37e24:     	ldr	x8, [x9]
100b37e28:     	subs	x8, x8, #0x1
100b37e2c:     	str	x8, [x9]
100b37e30:     	b.ne	0x100b37e44 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1aa8>
100b37e34:     	ldr	x0, [sp, #0x48]
100b37e38:     	ldr	x8, [x0, #0x8]
100b37e3c:     	ldr	x8, [x8, #0x30]
100b37e40:     	blr	x8
100b37e44:     	ldr	x8, [x20]
100b37e48:     	subs	x8, x8, #0x1
100b37e4c:     	str	x8, [x20]
100b37e50:     	b.ne	0x100b37e64 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1ac8>
100b37e54:     	ldr	x8, [x20, #0x8]
100b37e58:     	ldr	x8, [x8, #0x30]
100b37e5c:     	mov	x0, x20
100b37e60:     	blr	x8
100b37e64:     	mov	w20, #0xd6              ; =214
100b37e68:     	b	0x100b37f1c <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1b80>
100b37e6c:     	ldr	x0, [sp, #0x48]
100b37e70:     	ldr	x8, [x0, #0x8]
100b37e74:     	ldr	x8, [x8, #0x30]
100b37e78:     	blr	x8
100b37e7c:     	ldr	x8, [x20]
100b37e80:     	subs	x8, x8, #0x1
100b37e84:     	str	x8, [x20]
100b37e88:     	b.ne	0x100b37cec <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1950>
100b37e8c:     	ldr	x8, [x20, #0x8]
100b37e90:     	ldr	x8, [x8, #0x30]
100b37e94:     	mov	x0, x20
100b37e98:     	blr	x8
100b37e9c:     	ldr	x8, [sp, #0x50]
100b37ea0:     	cbz	x8, 0x100b37f00 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1b64>
100b37ea4:     	ldr	x8, [x27]
100b37ea8:     	subs	x8, x8, #0x1
100b37eac:     	str	x8, [x27]
100b37eb0:     	b.ne	0x100b37ec4 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1b28>
100b37eb4:     	ldr	x8, [x27, #0x8]
100b37eb8:     	ldr	x8, [x8, #0x30]
100b37ebc:     	mov	x0, x27
100b37ec0:     	blr	x8
100b37ec4:     	ldr	x0, [x22, #0x140]
100b37ec8:     	ldr	x8, [sp, #0x58]
100b37ecc:     	str	x8, [x22, #0x140]
100b37ed0:     	cbz	x0, 0x100b37ef0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1b54>
100b37ed4:     	ldr	x8, [x0]
100b37ed8:     	subs	x8, x8, #0x1
100b37edc:     	str	x8, [x0]
100b37ee0:     	b.ne	0x100b37ef0 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1b54>
100b37ee4:     	ldr	x8, [x0, #0x8]
100b37ee8:     	ldr	x8, [x8, #0x30]
100b37eec:     	blr	x8
100b37ef0:     	mov	x28, #0x0               ; =0
100b37ef4:     	mov	x27, #0x0               ; =0
100b37ef8:     	ldr	x0, [sp, #0x50]
100b37efc:     	b	0x100b36e24 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xa88>
100b37f00:     	ldr	q0, [x22, #0x60]
100b37f04:     	str	q0, [sp, #0xb0]
100b37f08:     	ldr	x8, [x22, #0x70]
100b37f0c:     	str	x8, [sp, #0xc0]
100b37f10:     	stp	xzr, xzr, [x22, #0x68]
100b37f14:     	str	xzr, [x22, #0x60]
100b37f18:     	mov	w20, #0xd3              ; =211
100b37f1c:     	ldr	q0, [sp, #0xb0]
100b37f20:     	stur	q0, [x29, #-0xa0]
100b37f24:     	ldr	x8, [sp, #0xc0]
100b37f28:     	stur	x8, [x29, #-0x90]
100b37f2c:     	stp	xzr, xzr, [sp, #0xb8]
100b37f30:     	str	xzr, [sp, #0xb0]
100b37f34:     	ldr	x8, [x27]
100b37f38:     	subs	x8, x8, #0x1
100b37f3c:     	str	x8, [x27]
100b37f40:     	b.ne	0x100b37f54 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1bb8>
100b37f44:     	ldr	x8, [x27, #0x8]
100b37f48:     	ldr	x8, [x8, #0x30]
100b37f4c:     	mov	x0, x27
100b37f50:     	blr	x8
100b37f54:     	ldur	q0, [x29, #-0xa0]
100b37f58:     	str	q0, [sp, #0xb0]
100b37f5c:     	ldur	x8, [x29, #-0x90]
100b37f60:     	str	x8, [sp, #0xc0]
100b37f64:     	ldr	q0, [sp, #0xb0]
100b37f68:     	str	q0, [sp, #0x90]
100b37f6c:     	ldr	x8, [sp, #0xc0]
100b37f70:     	str	x8, [sp, #0xa0]
100b37f74:     	stp	xzr, xzr, [sp, #0xb8]
100b37f78:     	str	xzr, [sp, #0xb0]
100b37f7c:     	ldr	x0, [x22, #0x140]
100b37f80:     	ldr	x8, [sp, #0x58]
100b37f84:     	str	x8, [x22, #0x140]
100b37f88:     	cbz	x0, 0x100b37fa8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1c0c>
100b37f8c:     	ldr	x8, [x0]
100b37f90:     	subs	x8, x8, #0x1
100b37f94:     	str	x8, [x0]
100b37f98:     	b.ne	0x100b37fa8 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1c0c>
100b37f9c:     	ldr	x8, [x0, #0x8]
100b37fa0:     	ldr	x8, [x8, #0x30]
100b37fa4:     	blr	x8
100b37fa8:     	mov	x28, #0x0               ; =0
100b37fac:     	mov	x27, #0x0               ; =0
100b37fb0:     	ldr	q0, [sp, #0x90]
100b37fb4:     	str	q0, [sp, #0xb0]
100b37fb8:     	ldr	x8, [sp, #0xa0]
100b37fbc:     	str	x8, [sp, #0xc0]
100b37fc0:     	b	0x100b37388 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0xfec>
100b37fc4:     	ldr	x0, [sp, #0x58]
100b37fc8:     	ldr	x8, [x0, #0x8]
100b37fcc:     	ldr	x8, [x8, #0x30]
100b37fd0:     	blr	x8
100b37fd4:     	mov	w1, #0xc8               ; =200
100b37fd8:     	b	0x100b37a50 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x16b4>
100b37fdc:     	mov	w20, #0xc6              ; =198
100b37fe0:     	ldr	x8, [sp, #0xc0]
100b37fe4:     	cbnz	x8, 0x100b37d50 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x19b4>
100b37fe8:     	b	0x100b37f64 <_impl_backend$services$dreamina_route_service$$$function__14_handle_get+0x1bc8>

0000000100b37fec <_impl_backend$services$dreamina_route_service$$$function__15_handle_post>:
100b37fec:     	sub	sp, sp, #0x1c0
100b37ff0:     	stp	x28, x27, [sp, #0x160]
100b37ff4:     	stp	x26, x25, [sp, #0x170]
100b37ff8:     	stp	x24, x23, [sp, #0x180]
100b37ffc:     	stp	x22, x21, [sp, #0x190]
100b38000:     	stp	x20, x19, [sp, #0x1a0]
100b38004:     	stp	x29, x30, [sp, #0x1b0]
100b38008:     	add	x29, sp, #0x1b0
100b3800c:     	mov	x23, x0
100b38010:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b38014:     	ldr	x8, [x8, #0x10]
100b38018:     	ldr	x8, [x8]
100b3801c:     	stur	x8, [x29, #-0x60]
100b38020:     	ldp	x22, x27, [x2]
100b38024:     	ldp	x26, x25, [x2, #0x10]
100b38028:     	stp	xzr, xzr, [x29, #-0xc0]
100b3802c:     	stur	xzr, [x29, #-0xb0]
100b38030:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b38034:     	ldr	x24, [x8, #0xdb0]
100b38038:     	cbz	x24, 0x100b38078 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x8c>
100b3803c:     	ldr	x8, [x24]
100b38040:     	cmp	x8, #0x2
100b38044:     	b.lt	0x100b38054 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x68>
100b38048:     	sub	x8, x8, #0x1
100b3804c:     	str	x8, [x24]
100b38050:     	b	0x100b38078 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x8c>
100b38054:     	ldr	x9, [x24, #0x10]
100b38058:     	cbz	x9, 0x100b380a0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xb4>
100b3805c:     	subs	x8, x8, #0x1
100b38060:     	str	x8, [x24]
100b38064:     	b.ne	0x100b38078 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x8c>
100b38068:     	ldr	x8, [x24, #0x8]
100b3806c:     	ldr	x8, [x8, #0x30]
100b38070:     	mov	x0, x24
100b38074:     	blr	x8
100b38078:     	adrp	x19, 0x102613000 <_mod_consts+0x22d0>
100b3807c:     	add	x19, x19, #0xd28
100b38080:     	ldr	x1, [x19]
100b38084:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100b38088:     	ldr	x2, [x8, #0xc40]
100b3808c:     	mov	x0, x23
100b38090:     	mov	w3, #0x68               ; =104
100b38094:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100b38098:     	mov	x24, x0
100b3809c:     	str	x0, [x19, #0x88]
100b380a0:     	ldr	x9, [x23, #0x38]
100b380a4:     	add	x10, x24, #0x58
100b380a8:     	ldr	x8, [x9, #0x8]
100b380ac:     	str	x8, [x24, #0x88]
100b380b0:     	str	x10, [x9, #0x8]
100b380b4:     	cbz	x8, 0x100b38100 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x114>
100b380b8:     	ldrb	w9, [x8, #0x45]
100b380bc:     	cmp	w9, #0x1
100b380c0:     	b.eq	0x100b380e0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xf4>
100b380c4:     	ldr	x9, [x8, #0x38]
100b380c8:     	ldr	x10, [x8, #0x20]
100b380cc:     	ldrsw	x11, [x10, #0xa8]
100b380d0:     	add	x10, x10, x11, lsl #1
100b380d4:     	add	x10, x10, #0xb8
100b380d8:     	cmp	x9, x10
100b380dc:     	b.lo	0x100b38100 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x114>
100b380e0:     	ldr	x9, [x24, #0x80]
100b380e4:     	cbz	x9, 0x100b38100 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x114>
100b380e8:     	ldr	x8, [x8, #0x28]
100b380ec:     	str	x8, [x9, #0x10]
100b380f0:     	cbz	x8, 0x100b38100 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x114>
100b380f4:     	ldr	x9, [x8]
100b380f8:     	add	x9, x9, #0x1
100b380fc:     	str	x9, [x8]
100b38100:     	str	wzr, [x24, #0x40]
100b38104:     	ldr	x8, [x24]
100b38108:     	add	x8, x8, #0x1
100b3810c:     	str	x8, [x24]
100b38110:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b38114:     	ldr	x1, [x8]
100b38118:     	mov	x0, x26
100b3811c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100b38120:     	cmp	w0, #0x1
100b38124:     	stp	x26, x25, [sp, #0x98]
100b38128:     	stp	x23, x27, [sp, #0x88]
100b3812c:     	str	x22, [sp, #0xa8]
100b38130:     	b.eq	0x100b3817c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x190>
100b38134:     	cmn	w0, #0x1
100b38138:     	b.ne	0x100b381fc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x210>
100b3813c:     	mov	x13, #0x0               ; =0
100b38140:     	mov	x26, #0x0               ; =0
100b38144:     	mov	x22, #0x0               ; =0
100b38148:     	mov	x12, #0x0               ; =0
100b3814c:     	mov	x27, #0x0               ; =0
100b38150:     	mov	x28, #0x0               ; =0
100b38154:     	mov	x11, #0x0               ; =0
100b38158:     	mov	x9, #0x0                ; =0
100b3815c:     	ldr	q0, [x23, #0x60]
100b38160:     	stur	q0, [x29, #-0xc0]
100b38164:     	ldr	x8, [x23, #0x70]
100b38168:     	stur	x8, [x29, #-0xb0]
100b3816c:     	stp	xzr, xzr, [x23, #0x68]
100b38170:     	str	xzr, [x23, #0x60]
100b38174:     	mov	w1, #0xe0               ; =224
100b38178:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b3817c:     	mov	w8, #0xe1               ; =225
100b38180:     	str	w8, [x24, #0x28]
100b38184:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b38188:     	ldr	x2, [x8, #0x8]
100b3818c:     	mov	x0, x23
100b38190:     	mov	x1, x22
100b38194:     	mov	x3, x25
100b38198:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100b3819c:     	cbnz	x0, 0x100b3841c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x430>
100b381a0:     	ldr	q0, [x23, #0x60]
100b381a4:     	stur	q0, [x29, #-0xc0]
100b381a8:     	ldr	x8, [x23, #0x70]
100b381ac:     	stur	x8, [x29, #-0xb0]
100b381b0:     	stp	xzr, xzr, [x23, #0x68]
100b381b4:     	str	xzr, [x23, #0x60]
100b381b8:     	stur	x8, [x29, #-0x90]
100b381bc:     	ldur	q0, [x29, #-0xc0]
100b381c0:     	stur	q0, [x29, #-0xa0]
100b381c4:     	mov	x13, #0x0               ; =0
100b381c8:     	mov	x26, #0x0               ; =0
100b381cc:     	mov	x22, #0x0               ; =0
100b381d0:     	mov	x12, #0x0               ; =0
100b381d4:     	mov	x27, #0x0               ; =0
100b381d8:     	mov	x28, #0x0               ; =0
100b381dc:     	mov	x11, #0x0               ; =0
100b381e0:     	mov	x9, #0x0                ; =0
100b381e4:     	ldur	q0, [x29, #-0xa0]
100b381e8:     	stur	q0, [x29, #-0xc0]
100b381ec:     	ldur	x8, [x29, #-0x90]
100b381f0:     	stur	x8, [x29, #-0xb0]
100b381f4:     	mov	w1, #0xe1               ; =225
100b381f8:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b381fc:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b38200:     	ldr	x1, [x8, #0x20]
100b38204:     	mov	x0, x26
100b38208:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100b3820c:     	cmp	w0, #0x1
100b38210:     	b.eq	0x100b3825c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x270>
100b38214:     	cmn	w0, #0x1
100b38218:     	b.ne	0x100b382dc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2f0>
100b3821c:     	mov	x13, #0x0               ; =0
100b38220:     	mov	x26, #0x0               ; =0
100b38224:     	mov	x22, #0x0               ; =0
100b38228:     	mov	x12, #0x0               ; =0
100b3822c:     	mov	x27, #0x0               ; =0
100b38230:     	mov	x28, #0x0               ; =0
100b38234:     	mov	x11, #0x0               ; =0
100b38238:     	mov	x9, #0x0                ; =0
100b3823c:     	ldr	q0, [x23, #0x60]
100b38240:     	stur	q0, [x29, #-0xc0]
100b38244:     	ldr	x8, [x23, #0x70]
100b38248:     	stur	x8, [x29, #-0xb0]
100b3824c:     	stp	xzr, xzr, [x23, #0x68]
100b38250:     	str	xzr, [x23, #0x60]
100b38254:     	mov	w1, #0xe9               ; =233
100b38258:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b3825c:     	mov	w8, #0xea               ; =234
100b38260:     	str	w8, [x24, #0x28]
100b38264:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b38268:     	ldr	x2, [x8, #0x8]
100b3826c:     	mov	x0, x23
100b38270:     	mov	x1, x22
100b38274:     	mov	x3, x25
100b38278:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100b3827c:     	cbnz	x0, 0x100b385e0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x5f4>
100b38280:     	ldr	q0, [x23, #0x60]
100b38284:     	stur	q0, [x29, #-0xc0]
100b38288:     	ldr	x8, [x23, #0x70]
100b3828c:     	stur	x8, [x29, #-0xb0]
100b38290:     	stp	xzr, xzr, [x23, #0x68]
100b38294:     	str	xzr, [x23, #0x60]
100b38298:     	stur	x8, [x29, #-0x90]
100b3829c:     	ldur	q0, [x29, #-0xc0]
100b382a0:     	stur	q0, [x29, #-0xa0]
100b382a4:     	mov	x13, #0x0               ; =0
100b382a8:     	mov	x26, #0x0               ; =0
100b382ac:     	mov	x22, #0x0               ; =0
100b382b0:     	mov	x12, #0x0               ; =0
100b382b4:     	mov	x27, #0x0               ; =0
100b382b8:     	mov	x28, #0x0               ; =0
100b382bc:     	mov	x11, #0x0               ; =0
100b382c0:     	mov	x9, #0x0                ; =0
100b382c4:     	ldur	q0, [x29, #-0xa0]
100b382c8:     	stur	q0, [x29, #-0xc0]
100b382cc:     	ldur	x8, [x29, #-0x90]
100b382d0:     	stur	x8, [x29, #-0xb0]
100b382d4:     	mov	w1, #0xea               ; =234
100b382d8:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b382dc:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b382e0:     	ldr	x1, [x8, #0x28]
100b382e4:     	mov	x0, x26
100b382e8:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100b382ec:     	cmp	w0, #0x1
100b382f0:     	b.eq	0x100b3833c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x350>
100b382f4:     	cmn	w0, #0x1
100b382f8:     	b.ne	0x100b383bc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x3d0>
100b382fc:     	mov	x13, #0x0               ; =0
100b38300:     	mov	x26, #0x0               ; =0
100b38304:     	mov	x22, #0x0               ; =0
100b38308:     	mov	x12, #0x0               ; =0
100b3830c:     	mov	x27, #0x0               ; =0
100b38310:     	mov	x28, #0x0               ; =0
100b38314:     	mov	x11, #0x0               ; =0
100b38318:     	mov	x9, #0x0                ; =0
100b3831c:     	ldr	q0, [x23, #0x60]
100b38320:     	stur	q0, [x29, #-0xc0]
100b38324:     	ldr	x8, [x23, #0x70]
100b38328:     	stur	x8, [x29, #-0xb0]
100b3832c:     	stp	xzr, xzr, [x23, #0x68]
100b38330:     	str	xzr, [x23, #0x60]
100b38334:     	mov	w1, #0xf2               ; =242
100b38338:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b3833c:     	mov	w8, #0xf3               ; =243
100b38340:     	str	w8, [x24, #0x28]
100b38344:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b38348:     	ldr	x2, [x8, #0x8]
100b3834c:     	mov	x0, x23
100b38350:     	mov	x1, x22
100b38354:     	mov	x3, x25
100b38358:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100b3835c:     	cbnz	x0, 0x100b388bc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x8d0>
100b38360:     	ldr	q0, [x23, #0x60]
100b38364:     	stur	q0, [x29, #-0xc0]
100b38368:     	ldr	x8, [x23, #0x70]
100b3836c:     	stur	x8, [x29, #-0xb0]
100b38370:     	stp	xzr, xzr, [x23, #0x68]
100b38374:     	str	xzr, [x23, #0x60]
100b38378:     	stur	x8, [x29, #-0x90]
100b3837c:     	ldur	q0, [x29, #-0xc0]
100b38380:     	stur	q0, [x29, #-0xa0]
100b38384:     	mov	x13, #0x0               ; =0
100b38388:     	mov	x26, #0x0               ; =0
100b3838c:     	mov	x22, #0x0               ; =0
100b38390:     	mov	x12, #0x0               ; =0
100b38394:     	mov	x27, #0x0               ; =0
100b38398:     	mov	x28, #0x0               ; =0
100b3839c:     	mov	x11, #0x0               ; =0
100b383a0:     	mov	x9, #0x0                ; =0
100b383a4:     	ldur	q0, [x29, #-0xa0]
100b383a8:     	stur	q0, [x29, #-0xc0]
100b383ac:     	ldur	x8, [x29, #-0x90]
100b383b0:     	stur	x8, [x29, #-0xb0]
100b383b4:     	mov	w1, #0xf3               ; =243
100b383b8:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b383bc:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b383c0:     	ldr	x1, [x8, #0x48]
100b383c4:     	mov	x0, x26
100b383c8:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100b383cc:     	cmp	w0, #0x1
100b383d0:     	b.eq	0x100b38500 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x514>
100b383d4:     	cmn	w0, #0x1
100b383d8:     	b.ne	0x100b38580 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x594>
100b383dc:     	mov	x13, #0x0               ; =0
100b383e0:     	mov	x26, #0x0               ; =0
100b383e4:     	mov	x22, #0x0               ; =0
100b383e8:     	mov	x12, #0x0               ; =0
100b383ec:     	mov	x27, #0x0               ; =0
100b383f0:     	mov	x28, #0x0               ; =0
100b383f4:     	mov	x11, #0x0               ; =0
100b383f8:     	mov	x9, #0x0                ; =0
100b383fc:     	ldr	q0, [x23, #0x60]
100b38400:     	stur	q0, [x29, #-0xc0]
100b38404:     	ldr	x8, [x23, #0x70]
100b38408:     	stur	x8, [x29, #-0xb0]
100b3840c:     	stp	xzr, xzr, [x23, #0x68]
100b38410:     	str	xzr, [x23, #0x60]
100b38414:     	mov	w1, #0xfb               ; =251
100b38418:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b3841c:     	mov	x21, x0
100b38420:     	bl	0x1024b3708 <_MAKE_UNPACK_ITERATOR>
100b38424:     	mov	x20, x0
100b38428:     	ldr	x8, [x21]
100b3842c:     	subs	x8, x8, #0x1
100b38430:     	str	x8, [x21]
100b38434:     	b.ne	0x100b38448 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x45c>
100b38438:     	ldr	x8, [x21, #0x8]
100b3843c:     	ldr	x8, [x8, #0x30]
100b38440:     	mov	x0, x21
100b38444:     	blr	x8
100b38448:     	cbz	x20, 0x100b381a0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1b4>
100b3844c:     	ldr	x8, [x20, #0x8]
100b38450:     	ldr	x8, [x8, #0xe0]
100b38454:     	mov	x0, x20
100b38458:     	blr	x8
100b3845c:     	str	x0, [sp, #0x78]
100b38460:     	cbz	x0, 0x100b39b14 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1b28>
100b38464:     	ldr	x8, [x20, #0x8]
100b38468:     	ldr	x8, [x8, #0xe0]
100b3846c:     	mov	x0, x20
100b38470:     	blr	x8
100b38474:     	cbz	x0, 0x100b39b28 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1b3c>
100b38478:     	mov	x19, x0
100b3847c:     	sub	x1, x29, #0xc0
100b38480:     	mov	x0, x23
100b38484:     	mov	x2, x20
100b38488:     	bl	0x100b3b0ac <_UNPACK_ITERATOR_CHECK>
100b3848c:     	tbz	w0, #0x0, 0x100b39b3c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1b50>
100b38490:     	ldr	x8, [x20]
100b38494:     	subs	x8, x8, #0x1
100b38498:     	str	x8, [x20]
100b3849c:     	ldr	x8, [sp, #0x78]
100b384a0:     	b.eq	0x100b38778 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x78c>
100b384a4:     	ldr	x8, [x8]
100b384a8:     	cbz	x8, 0x100b38794 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x7a8>
100b384ac:     	mov	x0, x19
100b384b0:     	ldr	x8, [x19]
100b384b4:     	cbz	x8, 0x100b387b0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x7c4>
100b384b8:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b384bc:     	cbz	w0, 0x100b387cc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x7e0>
100b384c0:     	cmn	w0, #0x1
100b384c4:     	b.ne	0x100b38cc0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xcd4>
100b384c8:     	mov	x13, #0x0               ; =0
100b384cc:     	mov	x26, #0x0               ; =0
100b384d0:     	mov	x22, #0x0               ; =0
100b384d4:     	mov	x12, #0x0               ; =0
100b384d8:     	mov	x27, #0x0               ; =0
100b384dc:     	mov	x28, #0x0               ; =0
100b384e0:     	ldr	q0, [x23, #0x60]
100b384e4:     	stur	q0, [x29, #-0xc0]
100b384e8:     	ldr	x8, [x23, #0x70]
100b384ec:     	stur	x8, [x29, #-0xb0]
100b384f0:     	stp	xzr, xzr, [x23, #0x68]
100b384f4:     	str	xzr, [x23, #0x60]
100b384f8:     	mov	w1, #0xe2               ; =226
100b384fc:     	b	0x100b39c74 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c88>
100b38500:     	mov	w8, #0xfc               ; =252
100b38504:     	str	w8, [x24, #0x28]
100b38508:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b3850c:     	ldr	x2, [x8, #0x8]
100b38510:     	mov	x0, x23
100b38514:     	mov	x1, x22
100b38518:     	mov	x3, x25
100b3851c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100b38520:     	cbnz	x0, 0x100b38bd0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xbe4>
100b38524:     	ldr	q0, [x23, #0x60]
100b38528:     	stur	q0, [x29, #-0xc0]
100b3852c:     	ldr	x8, [x23, #0x70]
100b38530:     	stur	x8, [x29, #-0xb0]
100b38534:     	stp	xzr, xzr, [x23, #0x68]
100b38538:     	str	xzr, [x23, #0x60]
100b3853c:     	stur	x8, [x29, #-0x90]
100b38540:     	ldur	q0, [x29, #-0xc0]
100b38544:     	stur	q0, [x29, #-0xa0]
100b38548:     	mov	x13, #0x0               ; =0
100b3854c:     	mov	x26, #0x0               ; =0
100b38550:     	mov	x22, #0x0               ; =0
100b38554:     	mov	x12, #0x0               ; =0
100b38558:     	mov	x27, #0x0               ; =0
100b3855c:     	mov	x28, #0x0               ; =0
100b38560:     	mov	x11, #0x0               ; =0
100b38564:     	mov	x9, #0x0                ; =0
100b38568:     	ldur	q0, [x29, #-0xa0]
100b3856c:     	stur	q0, [x29, #-0xc0]
100b38570:     	ldur	x8, [x29, #-0x90]
100b38574:     	stur	x8, [x29, #-0xb0]
100b38578:     	mov	w1, #0xfc               ; =252
100b3857c:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b38580:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b38584:     	ldr	x1, [x8, #0x58]
100b38588:     	mov	x0, x26
100b3858c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100b38590:     	cmp	w0, #0x1
100b38594:     	b.eq	0x100b386c8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x6dc>
100b38598:     	cmn	w0, #0x1
100b3859c:     	b.ne	0x100b38718 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x72c>
100b385a0:     	mov	x13, #0x0               ; =0
100b385a4:     	mov	x26, #0x0               ; =0
100b385a8:     	mov	x22, #0x0               ; =0
100b385ac:     	mov	x12, #0x0               ; =0
100b385b0:     	mov	x27, #0x0               ; =0
100b385b4:     	mov	x28, #0x0               ; =0
100b385b8:     	mov	x11, #0x0               ; =0
100b385bc:     	mov	x9, #0x0                ; =0
100b385c0:     	ldr	q0, [x23, #0x60]
100b385c4:     	stur	q0, [x29, #-0xc0]
100b385c8:     	ldr	x8, [x23, #0x70]
100b385cc:     	stur	x8, [x29, #-0xb0]
100b385d0:     	stp	xzr, xzr, [x23, #0x68]
100b385d4:     	str	xzr, [x23, #0x60]
100b385d8:     	mov	w1, #0x101              ; =257
100b385dc:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b385e0:     	mov	x21, x0
100b385e4:     	bl	0x1024b3708 <_MAKE_UNPACK_ITERATOR>
100b385e8:     	mov	x20, x0
100b385ec:     	ldr	x8, [x21]
100b385f0:     	subs	x8, x8, #0x1
100b385f4:     	str	x8, [x21]
100b385f8:     	b.ne	0x100b3860c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x620>
100b385fc:     	ldr	x8, [x21, #0x8]
100b38600:     	ldr	x8, [x8, #0x30]
100b38604:     	mov	x0, x21
100b38608:     	blr	x8
100b3860c:     	cbz	x20, 0x100b38280 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x294>
100b38610:     	ldr	x8, [x20, #0x8]
100b38614:     	ldr	x8, [x8, #0xe0]
100b38618:     	mov	x0, x20
100b3861c:     	blr	x8
100b38620:     	str	x0, [sp, #0x78]
100b38624:     	sub	x1, x29, #0xc0
100b38628:     	cbz	x0, 0x100b3a380 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2394>
100b3862c:     	mov	x0, x23
100b38630:     	mov	x2, x20
100b38634:     	mov	w3, #0x1                ; =1
100b38638:     	bl	0x100b3b044 <_UNPACK_NEXT>
100b3863c:     	cbz	x0, 0x100b389ec <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xa00>
100b38640:     	mov	x19, x0
100b38644:     	sub	x1, x29, #0xc0
100b38648:     	mov	x0, x23
100b3864c:     	mov	x2, x20
100b38650:     	bl	0x100b3b0ac <_UNPACK_ITERATOR_CHECK>
100b38654:     	tbz	w0, #0x0, 0x100b389f0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xa04>
100b38658:     	ldr	x8, [x20]
100b3865c:     	subs	x8, x8, #0x1
100b38660:     	str	x8, [x20]
100b38664:     	ldr	x8, [sp, #0x78]
100b38668:     	b.eq	0x100b38f30 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xf44>
100b3866c:     	ldr	x8, [x8]
100b38670:     	cbz	x8, 0x100b38f4c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xf60>
100b38674:     	mov	x0, x19
100b38678:     	ldr	x8, [x19]
100b3867c:     	cbz	x8, 0x100b38f68 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xf7c>
100b38680:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b38684:     	cbz	w0, 0x100b38f84 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xf98>
100b38688:     	cmn	w0, #0x1
100b3868c:     	b.ne	0x100b38cc0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xcd4>
100b38690:     	mov	x13, #0x0               ; =0
100b38694:     	mov	x26, #0x0               ; =0
100b38698:     	mov	x22, #0x0               ; =0
100b3869c:     	mov	x12, #0x0               ; =0
100b386a0:     	mov	x27, #0x0               ; =0
100b386a4:     	mov	x28, #0x0               ; =0
100b386a8:     	ldr	q0, [x23, #0x60]
100b386ac:     	stur	q0, [x29, #-0xc0]
100b386b0:     	ldr	x8, [x23, #0x70]
100b386b4:     	stur	x8, [x29, #-0xb0]
100b386b8:     	stp	xzr, xzr, [x23, #0x68]
100b386bc:     	str	xzr, [x23, #0x60]
100b386c0:     	mov	w1, #0xeb               ; =235
100b386c4:     	b	0x100b39c74 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c88>
100b386c8:     	mov	w8, #0x102              ; =258
100b386cc:     	str	w8, [x24, #0x28]
100b386d0:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b386d4:     	ldr	x2, [x8, #0x60]
100b386d8:     	mov	x0, x23
100b386dc:     	mov	x1, x22
100b386e0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100b386e4:     	cbz	x0, 0x100b389ac <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x9c0>
100b386e8:     	mov	x20, x0
100b386ec:     	mov	x28, #0x0               ; =0
100b386f0:     	mov	x21, #0x0               ; =0
100b386f4:     	ldr	x0, [x23, #0x38]
100b386f8:     	bl	0x100b2dfac <_popFrameStack>
100b386fc:     	str	xzr, [sp, #0x80]
100b38700:     	mov	x26, #0x0               ; =0
100b38704:     	mov	x22, #0x0               ; =0
100b38708:     	mov	x25, #0x0               ; =0
100b3870c:     	mov	x0, x20
100b38710:     	cbnz	x21, 0x100b38d1c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xd30>
100b38714:     	b	0x100b38d78 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xd8c>
100b38718:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b3871c:     	ldr	x1, [x8, #0x68]
100b38720:     	mov	x0, x26
100b38724:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100b38728:     	cmp	w0, #0x1
100b3872c:     	b.eq	0x100b38a94 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xaa8>
100b38730:     	cmn	w0, #0x1
100b38734:     	b.ne	0x100b38b14 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xb28>
100b38738:     	mov	x13, #0x0               ; =0
100b3873c:     	mov	x26, #0x0               ; =0
100b38740:     	mov	x22, #0x0               ; =0
100b38744:     	mov	x12, #0x0               ; =0
100b38748:     	mov	x27, #0x0               ; =0
100b3874c:     	mov	x28, #0x0               ; =0
100b38750:     	mov	x11, #0x0               ; =0
100b38754:     	mov	x9, #0x0                ; =0
100b38758:     	ldr	q0, [x23, #0x60]
100b3875c:     	stur	q0, [x29, #-0xc0]
100b38760:     	ldr	x8, [x23, #0x70]
100b38764:     	stur	x8, [x29, #-0xb0]
100b38768:     	stp	xzr, xzr, [x23, #0x68]
100b3876c:     	str	xzr, [x23, #0x60]
100b38770:     	mov	w1, #0x104              ; =260
100b38774:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b38778:     	ldr	x8, [x20, #0x8]
100b3877c:     	ldr	x8, [x8, #0x30]
100b38780:     	mov	x0, x20
100b38784:     	blr	x8
100b38788:     	ldr	x8, [sp, #0x78]
100b3878c:     	ldr	x8, [x8]
100b38790:     	cbnz	x8, 0x100b384ac <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x4c0>
100b38794:     	ldr	x0, [sp, #0x78]
100b38798:     	ldr	x8, [x0, #0x8]
100b3879c:     	ldr	x8, [x8, #0x30]
100b387a0:     	blr	x8
100b387a4:     	mov	x0, x19
100b387a8:     	ldr	x8, [x19]
100b387ac:     	cbnz	x8, 0x100b384b8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x4cc>
100b387b0:     	ldr	x8, [x0, #0x8]
100b387b4:     	ldr	x8, [x8, #0x30]
100b387b8:     	mov	x0, x19
100b387bc:     	blr	x8
100b387c0:     	mov	x0, x19
100b387c4:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b387c8:     	cbnz	w0, 0x100b384c0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x4d4>
100b387cc:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b387d0:     	ldr	x2, [x8, #0x10]
100b387d4:     	mov	x0, x23
100b387d8:     	mov	x1, x22
100b387dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b387e0:     	cbz	x0, 0x100b395c4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x15d8>
100b387e4:     	mov	x20, x0
100b387e8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b387ec:     	add	x8, x8, #0xf78
100b387f0:     	ldr	x2, [x8, #0x160]
100b387f4:     	mov	x0, x23
100b387f8:     	ldr	x1, [sp, #0x78]
100b387fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b38800:     	cbz	x0, 0x100b392b0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x12c4>
100b38804:     	mov	x22, x0
100b38808:     	mov	w8, #0xe6               ; =230
100b3880c:     	str	w8, [x24, #0x28]
100b38810:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b38814:     	ldr	x2, [x8, #0x18]
100b38818:     	mov	x0, x23
100b3881c:     	mov	x1, x22
100b38820:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100b38824:     	mov	x21, x0
100b38828:     	ldr	x8, [x22]
100b3882c:     	subs	x8, x8, #0x1
100b38830:     	str	x8, [x22]
100b38834:     	b.ne	0x100b38848 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x85c>
100b38838:     	ldr	x8, [x22, #0x8]
100b3883c:     	ldr	x8, [x8, #0x30]
100b38840:     	mov	x0, x22
100b38844:     	blr	x8
100b38848:     	cbz	x21, 0x100b392b0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x12c4>
100b3884c:     	mov	x0, x21
100b38850:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b38854:     	cmp	w0, #0x1
100b38858:     	b.eq	0x100b3922c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1240>
100b3885c:     	cmn	w0, #0x1
100b38860:     	b.ne	0x100b391f8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x120c>
100b38864:     	ldr	q0, [x23, #0x60]
100b38868:     	stur	q0, [x29, #-0xc0]
100b3886c:     	ldr	x8, [x23, #0x70]
100b38870:     	stur	x8, [x29, #-0xb0]
100b38874:     	stp	xzr, xzr, [x23, #0x68]
100b38878:     	str	xzr, [x23, #0x60]
100b3887c:     	ldr	x8, [x20]
100b38880:     	subs	x8, x8, #0x1
100b38884:     	str	x8, [x20]
100b38888:     	b.ne	0x100b3889c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x8b0>
100b3888c:     	ldr	x8, [x20, #0x8]
100b38890:     	ldr	x8, [x8, #0x30]
100b38894:     	mov	x0, x20
100b38898:     	blr	x8
100b3889c:     	ldr	x8, [x21]
100b388a0:     	subs	x8, x8, #0x1
100b388a4:     	str	x8, [x21]
100b388a8:     	b.ne	0x100b392e8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x12fc>
100b388ac:     	ldr	x8, [x21, #0x8]
100b388b0:     	ldr	x8, [x8, #0x30]
100b388b4:     	mov	x0, x21
100b388b8:     	b	0x100b392e4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x12f8>
100b388bc:     	mov	x21, x0
100b388c0:     	bl	0x1024b3708 <_MAKE_UNPACK_ITERATOR>
100b388c4:     	mov	x20, x0
100b388c8:     	ldr	x8, [x21]
100b388cc:     	subs	x8, x8, #0x1
100b388d0:     	str	x8, [x21]
100b388d4:     	b.ne	0x100b388e8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x8fc>
100b388d8:     	ldr	x8, [x21, #0x8]
100b388dc:     	ldr	x8, [x8, #0x30]
100b388e0:     	mov	x0, x21
100b388e4:     	blr	x8
100b388e8:     	cbz	x20, 0x100b38360 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x374>
100b388ec:     	sub	x1, x29, #0xc0
100b388f0:     	mov	x0, x23
100b388f4:     	mov	x2, x20
100b388f8:     	mov	w3, #0x0                ; =0
100b388fc:     	bl	0x100b3b044 <_UNPACK_NEXT>
100b38900:     	mov	x9, x0
100b38904:     	cbz	x0, 0x100b38f28 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xf3c>
100b38908:     	str	x9, [sp, #0x78]
100b3890c:     	sub	x1, x29, #0xc0
100b38910:     	mov	x0, x23
100b38914:     	mov	x2, x20
100b38918:     	mov	w3, #0x1                ; =1
100b3891c:     	bl	0x100b3b044 <_UNPACK_NEXT>
100b38920:     	cbz	x0, 0x100b3907c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1090>
100b38924:     	mov	x19, x0
100b38928:     	sub	x1, x29, #0xc0
100b3892c:     	mov	x0, x23
100b38930:     	mov	x2, x20
100b38934:     	bl	0x100b3b0ac <_UNPACK_ITERATOR_CHECK>
100b38938:     	tbz	w0, #0x0, 0x100b39080 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1094>
100b3893c:     	ldr	x8, [x20]
100b38940:     	subs	x8, x8, #0x1
100b38944:     	str	x8, [x20]
100b38948:     	b.eq	0x100b39308 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x131c>
100b3894c:     	ldr	x8, [sp, #0x78]
100b38950:     	ldr	x8, [x8]
100b38954:     	cbz	x8, 0x100b39324 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1338>
100b38958:     	mov	x0, x19
100b3895c:     	ldr	x8, [x19]
100b38960:     	cbz	x8, 0x100b39340 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1354>
100b38964:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b38968:     	cbz	w0, 0x100b3935c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1370>
100b3896c:     	cmn	w0, #0x1
100b38970:     	b.ne	0x100b38cc0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xcd4>
100b38974:     	mov	x13, #0x0               ; =0
100b38978:     	mov	x26, #0x0               ; =0
100b3897c:     	mov	x22, #0x0               ; =0
100b38980:     	mov	x12, #0x0               ; =0
100b38984:     	mov	x27, #0x0               ; =0
100b38988:     	mov	x28, #0x0               ; =0
100b3898c:     	ldr	q0, [x23, #0x60]
100b38990:     	stur	q0, [x29, #-0xc0]
100b38994:     	ldr	x8, [x23, #0x70]
100b38998:     	stur	x8, [x29, #-0xb0]
100b3899c:     	stp	xzr, xzr, [x23, #0x68]
100b389a0:     	str	xzr, [x23, #0x60]
100b389a4:     	mov	w1, #0xf4               ; =244
100b389a8:     	b	0x100b39c74 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c88>
100b389ac:     	mov	x13, #0x0               ; =0
100b389b0:     	mov	x26, #0x0               ; =0
100b389b4:     	mov	x22, #0x0               ; =0
100b389b8:     	mov	x12, #0x0               ; =0
100b389bc:     	mov	x27, #0x0               ; =0
100b389c0:     	mov	x28, #0x0               ; =0
100b389c4:     	mov	x11, #0x0               ; =0
100b389c8:     	mov	x9, #0x0                ; =0
100b389cc:     	ldr	q0, [x23, #0x60]
100b389d0:     	stur	q0, [x29, #-0xc0]
100b389d4:     	ldr	x8, [x23, #0x70]
100b389d8:     	stur	x8, [x29, #-0xb0]
100b389dc:     	stp	xzr, xzr, [x23, #0x68]
100b389e0:     	str	xzr, [x23, #0x60]
100b389e4:     	mov	w1, #0x102              ; =258
100b389e8:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b389ec:     	mov	x19, #0x0               ; =0
100b389f0:     	ldr	x9, [sp, #0x78]
100b389f4:     	ldur	q0, [x29, #-0xc0]
100b389f8:     	stur	q0, [x29, #-0x80]
100b389fc:     	ldur	x8, [x29, #-0xb0]
100b38a00:     	stur	x8, [x29, #-0x70]
100b38a04:     	stp	xzr, xzr, [x29, #-0xb8]
100b38a08:     	stur	xzr, [x29, #-0xc0]
100b38a0c:     	ldr	x8, [x20]
100b38a10:     	subs	x8, x8, #0x1
100b38a14:     	str	x8, [x20]
100b38a18:     	b.ne	0x100b38a30 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xa44>
100b38a1c:     	ldr	x8, [x20, #0x8]
100b38a20:     	ldr	x8, [x8, #0x30]
100b38a24:     	mov	x0, x20
100b38a28:     	blr	x8
100b38a2c:     	ldr	x9, [sp, #0x78]
100b38a30:     	ldur	q0, [x29, #-0x80]
100b38a34:     	stur	q0, [x29, #-0xa0]
100b38a38:     	ldur	x8, [x29, #-0x70]
100b38a3c:     	stur	x8, [x29, #-0x90]
100b38a40:     	stp	xzr, xzr, [x29, #-0xb8]
100b38a44:     	stur	xzr, [x29, #-0xc0]
100b38a48:     	cbz	x9, 0x100b38a6c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xa80>
100b38a4c:     	ldr	x8, [x9]
100b38a50:     	subs	x8, x8, #0x1
100b38a54:     	str	x8, [x9]
100b38a58:     	b.ne	0x100b38a6c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xa80>
100b38a5c:     	ldr	x8, [x9, #0x8]
100b38a60:     	ldr	x8, [x8, #0x30]
100b38a64:     	mov	x0, x9
100b38a68:     	blr	x8
100b38a6c:     	cbz	x19, 0x100b382a4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2b8>
100b38a70:     	ldr	x8, [x19]
100b38a74:     	subs	x8, x8, #0x1
100b38a78:     	str	x8, [x19]
100b38a7c:     	b.ne	0x100b382a4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2b8>
100b38a80:     	ldr	x8, [x19, #0x8]
100b38a84:     	ldr	x8, [x8, #0x30]
100b38a88:     	mov	x0, x19
100b38a8c:     	blr	x8
100b38a90:     	b	0x100b382a4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2b8>
100b38a94:     	mov	w8, #0x105              ; =261
100b38a98:     	str	w8, [x24, #0x28]
100b38a9c:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b38aa0:     	ldr	x2, [x8, #0x8]
100b38aa4:     	mov	x0, x23
100b38aa8:     	mov	x1, x22
100b38aac:     	mov	x3, x25
100b38ab0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100b38ab4:     	cbnz	x0, 0x100b39490 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x14a4>
100b38ab8:     	ldr	q0, [x23, #0x60]
100b38abc:     	stur	q0, [x29, #-0xc0]
100b38ac0:     	ldr	x8, [x23, #0x70]
100b38ac4:     	stur	x8, [x29, #-0xb0]
100b38ac8:     	stp	xzr, xzr, [x23, #0x68]
100b38acc:     	str	xzr, [x23, #0x60]
100b38ad0:     	stur	x8, [x29, #-0x90]
100b38ad4:     	ldur	q0, [x29, #-0xc0]
100b38ad8:     	stur	q0, [x29, #-0xa0]
100b38adc:     	mov	x13, #0x0               ; =0
100b38ae0:     	mov	x26, #0x0               ; =0
100b38ae4:     	mov	x22, #0x0               ; =0
100b38ae8:     	mov	x12, #0x0               ; =0
100b38aec:     	mov	x27, #0x0               ; =0
100b38af0:     	mov	x28, #0x0               ; =0
100b38af4:     	mov	x11, #0x0               ; =0
100b38af8:     	mov	x9, #0x0                ; =0
100b38afc:     	ldur	q0, [x29, #-0xa0]
100b38b00:     	stur	q0, [x29, #-0xc0]
100b38b04:     	ldur	x8, [x29, #-0x90]
100b38b08:     	stur	x8, [x29, #-0xb0]
100b38b0c:     	mov	w1, #0x105              ; =261
100b38b10:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b38b14:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b38b18:     	ldr	x1, [x8, #0x78]
100b38b1c:     	mov	x0, x23
100b38b20:     	bl	0x10240e0dc <_DICT_COPY>
100b38b24:     	mov	x28, x0
100b38b28:     	mov	x0, x23
100b38b2c:     	mov	x1, x28
100b38b30:     	mov	x2, x26
100b38b34:     	bl	0x10256c0bc <_DICT_GET_ITEM_WITH_HASH_ERROR1>
100b38b38:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b38b3c:     	ldr	x8, [x8, #0x388]
100b38b40:     	cbz	x0, 0x100b38ee4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xef8>
100b38b44:     	mov	x27, x0
100b38b48:     	mov	x21, x28
100b38b4c:     	cmp	x0, x8
100b38b50:     	b.eq	0x100b39074 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1088>
100b38b54:     	mov	w8, #0x11f              ; =287
100b38b58:     	str	w8, [x24, #0x28]
100b38b5c:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b38b60:     	ldr	x2, [x8, #0x8]
100b38b64:     	mov	x0, x23
100b38b68:     	mov	x1, x22
100b38b6c:     	mov	x3, x25
100b38b70:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100b38b74:     	cbnz	x0, 0x100b397e0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x17f4>
100b38b78:     	ldr	q0, [x23, #0x60]
100b38b7c:     	stur	q0, [x29, #-0xc0]
100b38b80:     	ldr	x8, [x23, #0x70]
100b38b84:     	stur	x8, [x29, #-0xb0]
100b38b88:     	stp	xzr, xzr, [x23, #0x68]
100b38b8c:     	str	xzr, [x23, #0x60]
100b38b90:     	stur	x8, [x29, #-0x90]
100b38b94:     	ldur	q0, [x29, #-0xc0]
100b38b98:     	stur	q0, [x29, #-0xa0]
100b38b9c:     	mov	x13, #0x0               ; =0
100b38ba0:     	mov	x26, #0x0               ; =0
100b38ba4:     	mov	x22, #0x0               ; =0
100b38ba8:     	mov	x12, #0x0               ; =0
100b38bac:     	mov	x11, #0x0               ; =0
100b38bb0:     	mov	x9, #0x0                ; =0
100b38bb4:     	ldur	q0, [x29, #-0xa0]
100b38bb8:     	stur	q0, [x29, #-0xc0]
100b38bbc:     	ldur	x8, [x29, #-0x90]
100b38bc0:     	stur	x8, [x29, #-0xb0]
100b38bc4:     	mov	w1, #0x11f              ; =287
100b38bc8:     	mov	x28, x21
100b38bcc:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b38bd0:     	mov	x21, x0
100b38bd4:     	bl	0x1024b3708 <_MAKE_UNPACK_ITERATOR>
100b38bd8:     	mov	x20, x0
100b38bdc:     	ldr	x8, [x21]
100b38be0:     	subs	x8, x8, #0x1
100b38be4:     	str	x8, [x21]
100b38be8:     	b.ne	0x100b38bfc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xc10>
100b38bec:     	ldr	x8, [x21, #0x8]
100b38bf0:     	ldr	x8, [x8, #0x30]
100b38bf4:     	mov	x0, x21
100b38bf8:     	blr	x8
100b38bfc:     	cbz	x20, 0x100b38524 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x538>
100b38c00:     	sub	x1, x29, #0xc0
100b38c04:     	mov	x0, x23
100b38c08:     	mov	x2, x20
100b38c0c:     	mov	w3, #0x0                ; =0
100b38c10:     	bl	0x100b3b044 <_UNPACK_NEXT>
100b38c14:     	mov	x9, x0
100b38c18:     	cbz	x0, 0x100b39150 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1164>
100b38c1c:     	str	x9, [sp, #0x78]
100b38c20:     	sub	x1, x29, #0xc0
100b38c24:     	mov	x0, x23
100b38c28:     	mov	x2, x20
100b38c2c:     	mov	w3, #0x1                ; =1
100b38c30:     	bl	0x100b3b044 <_UNPACK_NEXT>
100b38c34:     	mov	x19, x0
100b38c38:     	cbz	x0, 0x100b39128 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x113c>
100b38c3c:     	sub	x1, x29, #0xc0
100b38c40:     	mov	x0, x23
100b38c44:     	mov	x2, x20
100b38c48:     	bl	0x100b3b0ac <_UNPACK_ITERATOR_CHECK>
100b38c4c:     	tbz	w0, #0x0, 0x100b39128 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x113c>
100b38c50:     	ldr	x8, [x20]
100b38c54:     	subs	x8, x8, #0x1
100b38c58:     	str	x8, [x20]
100b38c5c:     	b.eq	0x100b39748 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x175c>
100b38c60:     	ldr	x8, [sp, #0x78]
100b38c64:     	ldr	x8, [x8]
100b38c68:     	cbz	x8, 0x100b39764 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1778>
100b38c6c:     	mov	x0, x19
100b38c70:     	ldr	x8, [x19]
100b38c74:     	cbz	x8, 0x100b39780 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1794>
100b38c78:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b38c7c:     	cbz	w0, 0x100b3979c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x17b0>
100b38c80:     	cmn	w0, #0x1
100b38c84:     	b.ne	0x100b38cc0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xcd4>
100b38c88:     	mov	x13, #0x0               ; =0
100b38c8c:     	mov	x26, #0x0               ; =0
100b38c90:     	mov	x22, #0x0               ; =0
100b38c94:     	mov	x12, #0x0               ; =0
100b38c98:     	mov	x27, #0x0               ; =0
100b38c9c:     	mov	x28, #0x0               ; =0
100b38ca0:     	ldr	q0, [x23, #0x60]
100b38ca4:     	stur	q0, [x29, #-0xc0]
100b38ca8:     	ldr	x8, [x23, #0x70]
100b38cac:     	stur	x8, [x29, #-0xb0]
100b38cb0:     	stp	xzr, xzr, [x23, #0x68]
100b38cb4:     	str	xzr, [x23, #0x60]
100b38cb8:     	mov	w1, #0xfd               ; =253
100b38cbc:     	b	0x100b39c74 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c88>
100b38cc0:     	str	xzr, [sp, #0x80]
100b38cc4:     	mov	x26, #0x0               ; =0
100b38cc8:     	mov	x22, #0x0               ; =0
100b38ccc:     	mov	x25, #0x0               ; =0
100b38cd0:     	mov	x28, #0x0               ; =0
100b38cd4:     	mov	x21, #0x0               ; =0
100b38cd8:     	mov	x20, x19
100b38cdc:     	ldr	x8, [x19]
100b38ce0:     	add	x8, x8, #0x1
100b38ce4:     	str	x8, [x19]
100b38ce8:     	ldr	x0, [x23, #0x38]
100b38cec:     	bl	0x100b2dfac <_popFrameStack>
100b38cf0:     	ldr	x0, [sp, #0x78]
100b38cf4:     	ldr	x8, [x0]
100b38cf8:     	subs	x8, x8, #0x1
100b38cfc:     	str	x8, [x0]
100b38d00:     	b.eq	0x100b38d44 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xd58>
100b38d04:     	ldr	x8, [x19]
100b38d08:     	subs	x8, x8, #0x1
100b38d0c:     	str	x8, [x19]
100b38d10:     	b.eq	0x100b38d60 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xd74>
100b38d14:     	mov	x0, x20
100b38d18:     	cbz	x21, 0x100b38d78 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xd8c>
100b38d1c:     	ldr	x8, [x21]
100b38d20:     	subs	x8, x8, #0x1
100b38d24:     	str	x8, [x21]
100b38d28:     	b.ne	0x100b38d78 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xd8c>
100b38d2c:     	ldr	x8, [x21, #0x8]
100b38d30:     	ldr	x8, [x8, #0x30]
100b38d34:     	mov	x0, x21
100b38d38:     	blr	x8
100b38d3c:     	mov	x0, x20
100b38d40:     	b	0x100b38d78 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xd8c>
100b38d44:     	ldr	x8, [x0, #0x8]
100b38d48:     	ldr	x8, [x8, #0x30]
100b38d4c:     	blr	x8
100b38d50:     	ldr	x8, [x19]
100b38d54:     	subs	x8, x8, #0x1
100b38d58:     	str	x8, [x19]
100b38d5c:     	b.ne	0x100b38d14 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xd28>
100b38d60:     	ldr	x8, [x19, #0x8]
100b38d64:     	ldr	x8, [x8, #0x30]
100b38d68:     	mov	x0, x19
100b38d6c:     	blr	x8
100b38d70:     	mov	x0, x20
100b38d74:     	cbnz	x21, 0x100b38d1c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xd30>
100b38d78:     	cbz	x28, 0x100b38da0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xdb4>
100b38d7c:     	ldr	x8, [x28]
100b38d80:     	subs	x8, x8, #0x1
100b38d84:     	str	x8, [x28]
100b38d88:     	b.ne	0x100b38da0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xdb4>
100b38d8c:     	ldr	x8, [x28, #0x8]
100b38d90:     	ldr	x8, [x8, #0x30]
100b38d94:     	mov	x0, x28
100b38d98:     	blr	x8
100b38d9c:     	mov	x0, x20
100b38da0:     	cbz	x25, 0x100b38dc8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xddc>
100b38da4:     	ldr	x8, [x25]
100b38da8:     	subs	x8, x8, #0x1
100b38dac:     	str	x8, [x25]
100b38db0:     	b.ne	0x100b38dc8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xddc>
100b38db4:     	ldr	x8, [x25, #0x8]
100b38db8:     	ldr	x8, [x8, #0x30]
100b38dbc:     	mov	x0, x25
100b38dc0:     	blr	x8
100b38dc4:     	mov	x0, x20
100b38dc8:     	ldp	x23, x19, [sp, #0x90]
100b38dcc:     	cbz	x22, 0x100b38df4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xe08>
100b38dd0:     	ldr	x8, [x22]
100b38dd4:     	subs	x8, x8, #0x1
100b38dd8:     	str	x8, [x22]
100b38ddc:     	b.ne	0x100b38df4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xe08>
100b38de0:     	ldr	x8, [x22, #0x8]
100b38de4:     	ldr	x8, [x8, #0x30]
100b38de8:     	mov	x0, x22
100b38dec:     	blr	x8
100b38df0:     	mov	x0, x20
100b38df4:     	ldr	x21, [sp, #0xa0]
100b38df8:     	ldr	x22, [sp, #0x80]
100b38dfc:     	cbz	x26, 0x100b38e24 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xe38>
100b38e00:     	ldr	x8, [x26]
100b38e04:     	subs	x8, x8, #0x1
100b38e08:     	str	x8, [x26]
100b38e0c:     	b.ne	0x100b38e24 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xe38>
100b38e10:     	ldr	x8, [x26, #0x8]
100b38e14:     	ldr	x8, [x8, #0x30]
100b38e18:     	mov	x0, x26
100b38e1c:     	blr	x8
100b38e20:     	mov	x0, x20
100b38e24:     	cbz	x22, 0x100b38e4c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xe60>
100b38e28:     	ldr	x8, [x22]
100b38e2c:     	subs	x8, x8, #0x1
100b38e30:     	str	x8, [x22]
100b38e34:     	b.ne	0x100b38e4c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xe60>
100b38e38:     	ldr	x8, [x22, #0x8]
100b38e3c:     	ldr	x8, [x8, #0x30]
100b38e40:     	mov	x0, x22
100b38e44:     	blr	x8
100b38e48:     	mov	x0, x20
100b38e4c:     	ldr	x9, [sp, #0xa8]
100b38e50:     	ldr	x8, [x9]
100b38e54:     	subs	x8, x8, #0x1
100b38e58:     	str	x8, [x9]
100b38e5c:     	b.eq	0x100b38e84 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xe98>
100b38e60:     	ldr	x8, [x23]
100b38e64:     	subs	x8, x8, #0x1
100b38e68:     	str	x8, [x23]
100b38e6c:     	b.eq	0x100b38ea8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xebc>
100b38e70:     	ldr	x8, [x19]
100b38e74:     	subs	x8, x8, #0x1
100b38e78:     	str	x8, [x19]
100b38e7c:     	b.ne	0x100b3a040 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2054>
100b38e80:     	b	0x100b38ecc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xee0>
100b38e84:     	ldr	x8, [x9, #0x8]
100b38e88:     	ldr	x8, [x8, #0x30]
100b38e8c:     	mov	x0, x9
100b38e90:     	blr	x8
100b38e94:     	mov	x0, x20
100b38e98:     	ldr	x8, [x23]
100b38e9c:     	subs	x8, x8, #0x1
100b38ea0:     	str	x8, [x23]
100b38ea4:     	b.ne	0x100b38e70 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xe84>
100b38ea8:     	ldr	x8, [x23, #0x8]
100b38eac:     	ldr	x8, [x8, #0x30]
100b38eb0:     	mov	x0, x23
100b38eb4:     	blr	x8
100b38eb8:     	mov	x0, x20
100b38ebc:     	ldr	x8, [x19]
100b38ec0:     	subs	x8, x8, #0x1
100b38ec4:     	str	x8, [x19]
100b38ec8:     	b.ne	0x100b3a040 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2054>
100b38ecc:     	ldr	x8, [x19, #0x8]
100b38ed0:     	ldr	x8, [x8, #0x30]
100b38ed4:     	mov	x0, x19
100b38ed8:     	blr	x8
100b38edc:     	mov	x0, x20
100b38ee0:     	b	0x100b3a040 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2054>
100b38ee4:     	mov	x9, x23
100b38ee8:     	ldr	x10, [x9, #0x60]!
100b38eec:     	cbz	x10, 0x100b39130 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1144>
100b38ef0:     	mov	x13, #0x0               ; =0
100b38ef4:     	mov	x26, #0x0               ; =0
100b38ef8:     	mov	x22, #0x0               ; =0
100b38efc:     	mov	x12, #0x0               ; =0
100b38f00:     	mov	x27, #0x0               ; =0
100b38f04:     	mov	x11, #0x0               ; =0
100b38f08:     	stur	x10, [x29, #-0xc0]
100b38f0c:     	ldur	q0, [x23, #0x68]
100b38f10:     	stur	q0, [x29, #-0xb8]
100b38f14:     	stp	xzr, xzr, [x9]
100b38f18:     	str	xzr, [x9, #0x10]
100b38f1c:     	mov	x9, #0x0                ; =0
100b38f20:     	mov	w1, #0x11b              ; =283
100b38f24:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b38f28:     	mov	x19, #0x0               ; =0
100b38f2c:     	b	0x100b39084 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1098>
100b38f30:     	ldr	x8, [x20, #0x8]
100b38f34:     	ldr	x8, [x8, #0x30]
100b38f38:     	mov	x0, x20
100b38f3c:     	blr	x8
100b38f40:     	ldr	x8, [sp, #0x78]
100b38f44:     	ldr	x8, [x8]
100b38f48:     	cbnz	x8, 0x100b38674 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x688>
100b38f4c:     	ldr	x0, [sp, #0x78]
100b38f50:     	ldr	x8, [x0, #0x8]
100b38f54:     	ldr	x8, [x8, #0x30]
100b38f58:     	blr	x8
100b38f5c:     	mov	x0, x19
100b38f60:     	ldr	x8, [x19]
100b38f64:     	cbnz	x8, 0x100b38680 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x694>
100b38f68:     	ldr	x8, [x0, #0x8]
100b38f6c:     	ldr	x8, [x8, #0x30]
100b38f70:     	mov	x0, x19
100b38f74:     	blr	x8
100b38f78:     	mov	x0, x19
100b38f7c:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b38f80:     	cbnz	w0, 0x100b38688 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x69c>
100b38f84:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b38f88:     	ldr	x2, [x8, #0x10]
100b38f8c:     	mov	x0, x23
100b38f90:     	mov	x1, x22
100b38f94:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b38f98:     	cbz	x0, 0x100b399f4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1a08>
100b38f9c:     	mov	x21, x0
100b38fa0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b38fa4:     	add	x8, x8, #0xf78
100b38fa8:     	ldr	x2, [x8, #0x160]
100b38fac:     	mov	x0, x23
100b38fb0:     	ldr	x1, [sp, #0x78]
100b38fb4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b38fb8:     	cbz	x0, 0x100b396b8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x16cc>
100b38fbc:     	mov	x22, x0
100b38fc0:     	mov	w8, #0xef               ; =239
100b38fc4:     	str	w8, [x24, #0x28]
100b38fc8:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b38fcc:     	ldr	x2, [x8, #0x18]
100b38fd0:     	mov	x0, x23
100b38fd4:     	mov	x1, x22
100b38fd8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100b38fdc:     	mov	x20, x0
100b38fe0:     	ldr	x8, [x22]
100b38fe4:     	subs	x8, x8, #0x1
100b38fe8:     	str	x8, [x22]
100b38fec:     	b.ne	0x100b39000 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1014>
100b38ff0:     	ldr	x8, [x22, #0x8]
100b38ff4:     	ldr	x8, [x8, #0x30]
100b38ff8:     	mov	x0, x22
100b38ffc:     	blr	x8
100b39000:     	cbz	x20, 0x100b396b8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x16cc>
100b39004:     	mov	x0, x20
100b39008:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b3900c:     	cmp	w0, #0x1
100b39010:     	b.eq	0x100b39630 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1644>
100b39014:     	cmn	w0, #0x1
100b39018:     	b.ne	0x100b395fc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1610>
100b3901c:     	ldr	q0, [x23, #0x60]
100b39020:     	stur	q0, [x29, #-0xc0]
100b39024:     	ldr	x8, [x23, #0x70]
100b39028:     	stur	x8, [x29, #-0xb0]
100b3902c:     	stp	xzr, xzr, [x23, #0x68]
100b39030:     	str	xzr, [x23, #0x60]
100b39034:     	ldr	x8, [x21]
100b39038:     	subs	x8, x8, #0x1
100b3903c:     	str	x8, [x21]
100b39040:     	b.ne	0x100b39054 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1068>
100b39044:     	ldr	x8, [x21, #0x8]
100b39048:     	ldr	x8, [x8, #0x30]
100b3904c:     	mov	x0, x21
100b39050:     	blr	x8
100b39054:     	ldr	x8, [x20]
100b39058:     	subs	x8, x8, #0x1
100b3905c:     	str	x8, [x20]
100b39060:     	b.ne	0x100b396f0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1704>
100b39064:     	ldr	x8, [x20, #0x8]
100b39068:     	ldr	x8, [x8, #0x30]
100b3906c:     	mov	x0, x20
100b39070:     	b	0x100b396ec <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1700>
100b39074:     	ldr	x9, [x8]
100b39078:     	b	0x100b3913c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1150>
100b3907c:     	mov	x19, #0x0               ; =0
100b39080:     	ldr	x9, [sp, #0x78]
100b39084:     	ldur	q0, [x29, #-0xc0]
100b39088:     	stur	q0, [x29, #-0x80]
100b3908c:     	ldur	x8, [x29, #-0xb0]
100b39090:     	stur	x8, [x29, #-0x70]
100b39094:     	stp	xzr, xzr, [x29, #-0xb8]
100b39098:     	stur	xzr, [x29, #-0xc0]
100b3909c:     	ldr	x8, [x20]
100b390a0:     	subs	x8, x8, #0x1
100b390a4:     	str	x8, [x20]
100b390a8:     	b.ne	0x100b390c4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x10d8>
100b390ac:     	ldr	x8, [x20, #0x8]
100b390b0:     	ldr	x8, [x8, #0x30]
100b390b4:     	mov	x0, x20
100b390b8:     	mov	x20, x9
100b390bc:     	blr	x8
100b390c0:     	mov	x9, x20
100b390c4:     	ldur	q0, [x29, #-0x80]
100b390c8:     	stur	q0, [x29, #-0xa0]
100b390cc:     	ldur	x8, [x29, #-0x70]
100b390d0:     	stur	x8, [x29, #-0x90]
100b390d4:     	stp	xzr, xzr, [x29, #-0xb8]
100b390d8:     	stur	xzr, [x29, #-0xc0]
100b390dc:     	cbz	x9, 0x100b39100 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1114>
100b390e0:     	ldr	x8, [x9]
100b390e4:     	subs	x8, x8, #0x1
100b390e8:     	str	x8, [x9]
100b390ec:     	b.ne	0x100b39100 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1114>
100b390f0:     	ldr	x8, [x9, #0x8]
100b390f4:     	ldr	x8, [x8, #0x30]
100b390f8:     	mov	x0, x9
100b390fc:     	blr	x8
100b39100:     	cbz	x19, 0x100b38384 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x398>
100b39104:     	ldr	x8, [x19]
100b39108:     	subs	x8, x8, #0x1
100b3910c:     	str	x8, [x19]
100b39110:     	b.ne	0x100b38384 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x398>
100b39114:     	ldr	x8, [x19, #0x8]
100b39118:     	ldr	x8, [x8, #0x30]
100b3911c:     	mov	x0, x19
100b39120:     	blr	x8
100b39124:     	b	0x100b38384 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x398>
100b39128:     	ldr	x9, [sp, #0x78]
100b3912c:     	b	0x100b39154 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1168>
100b39130:     	mov	x21, x28
100b39134:     	ldr	x9, [x8]
100b39138:     	add	x9, x9, #0x1
100b3913c:     	add	x9, x9, #0x1
100b39140:     	str	x9, [x8]
100b39144:     	mov	x20, x8
100b39148:     	mov	x28, x8
100b3914c:     	b	0x100b386f4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x708>
100b39150:     	mov	x19, #0x0               ; =0
100b39154:     	ldur	q0, [x29, #-0xc0]
100b39158:     	stur	q0, [x29, #-0x80]
100b3915c:     	ldur	x8, [x29, #-0xb0]
100b39160:     	stur	x8, [x29, #-0x70]
100b39164:     	stp	xzr, xzr, [x29, #-0xb8]
100b39168:     	stur	xzr, [x29, #-0xc0]
100b3916c:     	ldr	x8, [x20]
100b39170:     	subs	x8, x8, #0x1
100b39174:     	str	x8, [x20]
100b39178:     	b.ne	0x100b39194 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x11a8>
100b3917c:     	ldr	x8, [x20, #0x8]
100b39180:     	ldr	x8, [x8, #0x30]
100b39184:     	mov	x0, x20
100b39188:     	mov	x20, x9
100b3918c:     	blr	x8
100b39190:     	mov	x9, x20
100b39194:     	ldur	q0, [x29, #-0x80]
100b39198:     	stur	q0, [x29, #-0xa0]
100b3919c:     	ldur	x8, [x29, #-0x70]
100b391a0:     	stur	x8, [x29, #-0x90]
100b391a4:     	stp	xzr, xzr, [x29, #-0xb8]
100b391a8:     	stur	xzr, [x29, #-0xc0]
100b391ac:     	cbz	x9, 0x100b391d0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x11e4>
100b391b0:     	ldr	x8, [x9]
100b391b4:     	subs	x8, x8, #0x1
100b391b8:     	str	x8, [x9]
100b391bc:     	b.ne	0x100b391d0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x11e4>
100b391c0:     	ldr	x8, [x9, #0x8]
100b391c4:     	ldr	x8, [x8, #0x30]
100b391c8:     	mov	x0, x9
100b391cc:     	blr	x8
100b391d0:     	cbz	x19, 0x100b38548 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x55c>
100b391d4:     	ldr	x8, [x19]
100b391d8:     	subs	x8, x8, #0x1
100b391dc:     	str	x8, [x19]
100b391e0:     	b.ne	0x100b38548 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x55c>
100b391e4:     	ldr	x8, [x19, #0x8]
100b391e8:     	ldr	x8, [x8, #0x30]
100b391ec:     	mov	x0, x19
100b391f0:     	blr	x8
100b391f4:     	b	0x100b38548 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x55c>
100b391f8:     	ldr	x8, [x21]
100b391fc:     	subs	x8, x8, #0x1
100b39200:     	str	x8, [x21]
100b39204:     	b.ne	0x100b39218 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x122c>
100b39208:     	ldr	x8, [x21, #0x8]
100b3920c:     	ldr	x8, [x8, #0x30]
100b39210:     	mov	x0, x21
100b39214:     	blr	x8
100b39218:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3921c:     	ldr	x21, [x8, #0xeb0]
100b39220:     	ldr	x8, [x21]
100b39224:     	add	x8, x8, #0x1
100b39228:     	str	x8, [x21]
100b3922c:     	mov	x0, x21
100b39230:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b39234:     	mov	x22, x0
100b39238:     	ldr	x8, [x21]
100b3923c:     	subs	x8, x8, #0x1
100b39240:     	str	x8, [x21]
100b39244:     	b.ne	0x100b39258 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x126c>
100b39248:     	ldr	x8, [x21, #0x8]
100b3924c:     	ldr	x8, [x8, #0x30]
100b39250:     	mov	x0, x21
100b39254:     	blr	x8
100b39258:     	cbz	x22, 0x100b392b0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x12c4>
100b3925c:     	mov	w8, #0xe4               ; =228
100b39260:     	str	w8, [x24, #0x28]
100b39264:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b39268:     	ldr	x8, [x8, #0x380]
100b3926c:     	stp	x8, x22, [x29, #-0x80]
100b39270:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b39274:     	ldr	x3, [x8, #0xeb8]
100b39278:     	sub	x2, x29, #0x80
100b3927c:     	mov	x0, x23
100b39280:     	mov	x1, x20
100b39284:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100b39288:     	ldr	x8, [x20]
100b3928c:     	subs	x8, x8, #0x1
100b39290:     	str	x8, [x20]
100b39294:     	b.eq	0x100b39580 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1594>
100b39298:     	ldr	x8, [x22]
100b3929c:     	subs	x8, x8, #0x1
100b392a0:     	str	x8, [x22]
100b392a4:     	b.eq	0x100b395a8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x15bc>
100b392a8:     	cbnz	x0, 0x100b397c0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x17d4>
100b392ac:     	b	0x100b395c4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x15d8>
100b392b0:     	ldr	q0, [x23, #0x60]
100b392b4:     	stur	q0, [x29, #-0xc0]
100b392b8:     	ldr	x8, [x23, #0x70]
100b392bc:     	stur	x8, [x29, #-0xb0]
100b392c0:     	stp	xzr, xzr, [x23, #0x68]
100b392c4:     	str	xzr, [x23, #0x60]
100b392c8:     	ldr	x8, [x20]
100b392cc:     	subs	x8, x8, #0x1
100b392d0:     	str	x8, [x20]
100b392d4:     	b.ne	0x100b392e8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x12fc>
100b392d8:     	ldr	x8, [x20, #0x8]
100b392dc:     	ldr	x8, [x8, #0x30]
100b392e0:     	mov	x0, x20
100b392e4:     	blr	x8
100b392e8:     	mov	x13, #0x0               ; =0
100b392ec:     	mov	x26, #0x0               ; =0
100b392f0:     	mov	x22, #0x0               ; =0
100b392f4:     	mov	x12, #0x0               ; =0
100b392f8:     	mov	x27, #0x0               ; =0
100b392fc:     	mov	x28, #0x0               ; =0
100b39300:     	mov	w1, #0xe6               ; =230
100b39304:     	b	0x100b39c74 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c88>
100b39308:     	ldr	x8, [x20, #0x8]
100b3930c:     	ldr	x8, [x8, #0x30]
100b39310:     	mov	x0, x20
100b39314:     	blr	x8
100b39318:     	ldr	x8, [sp, #0x78]
100b3931c:     	ldr	x8, [x8]
100b39320:     	cbnz	x8, 0x100b38958 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x96c>
100b39324:     	ldr	x0, [sp, #0x78]
100b39328:     	ldr	x8, [x0, #0x8]
100b3932c:     	ldr	x8, [x8, #0x30]
100b39330:     	blr	x8
100b39334:     	mov	x0, x19
100b39338:     	ldr	x8, [x19]
100b3933c:     	cbnz	x8, 0x100b38964 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x978>
100b39340:     	ldr	x8, [x0, #0x8]
100b39344:     	ldr	x8, [x8, #0x30]
100b39348:     	mov	x0, x19
100b3934c:     	blr	x8
100b39350:     	mov	x0, x19
100b39354:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b39358:     	cbnz	w0, 0x100b3896c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x980>
100b3935c:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b39360:     	ldr	x2, [x8, #0x10]
100b39364:     	mov	x0, x23
100b39368:     	mov	x1, x22
100b3936c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b39370:     	cbz	x0, 0x100b39710 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1724>
100b39374:     	mov	x21, x0
100b39378:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b3937c:     	ldr	x2, [x8, #0x30]
100b39380:     	mov	x0, x23
100b39384:     	ldr	x1, [sp, #0xa8]
100b39388:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3938c:     	cbz	x0, 0x100b39c1c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c30>
100b39390:     	mov	x20, x0
100b39394:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b39398:     	add	x8, x8, #0xf78
100b3939c:     	ldr	x2, [x8, #0x160]
100b393a0:     	ldr	x0, [sp, #0x88]
100b393a4:     	ldr	x1, [sp, #0x78]
100b393a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b393ac:     	cbz	x0, 0x100b398bc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x18d0>
100b393b0:     	mov	x22, x0
100b393b4:     	mov	w8, #0xf7               ; =247
100b393b8:     	str	w8, [x24, #0x28]
100b393bc:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b393c0:     	ldr	x2, [x8, #0x38]
100b393c4:     	ldr	x0, [sp, #0x88]
100b393c8:     	mov	x1, x22
100b393cc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100b393d0:     	mov	x25, x0
100b393d4:     	ldr	x8, [x22]
100b393d8:     	subs	x8, x8, #0x1
100b393dc:     	str	x8, [x22]
100b393e0:     	b.ne	0x100b393f4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1408>
100b393e4:     	ldr	x8, [x22, #0x8]
100b393e8:     	ldr	x8, [x8, #0x30]
100b393ec:     	mov	x0, x22
100b393f0:     	blr	x8
100b393f4:     	cbz	x25, 0x100b398bc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x18d0>
100b393f8:     	mov	w8, #0xf7               ; =247
100b393fc:     	str	w8, [x24, #0x28]
100b39400:     	ldr	x0, [sp, #0x88]
100b39404:     	mov	x1, x20
100b39408:     	mov	x2, x25
100b3940c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b39410:     	mov	x22, x0
100b39414:     	ldr	x8, [x20]
100b39418:     	subs	x8, x8, #0x1
100b3941c:     	str	x8, [x20]
100b39420:     	b.eq	0x100b39be8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1bfc>
100b39424:     	ldr	x8, [x25]
100b39428:     	subs	x8, x8, #0x1
100b3942c:     	str	x8, [x25]
100b39430:     	b.eq	0x100b39c08 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c1c>
100b39434:     	cbz	x22, 0x100b39c1c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c30>
100b39438:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3943c:     	add	x8, x8, #0xeb8
100b39440:     	ldr	x9, [x8, #0x188]
100b39444:     	mov	w10, #0xf6              ; =246
100b39448:     	str	w10, [x24, #0x28]
100b3944c:     	stp	x22, x9, [x29, #-0x80]
100b39450:     	ldr	x3, [x8]
100b39454:     	sub	x2, x29, #0x80
100b39458:     	ldr	x0, [sp, #0x88]
100b3945c:     	mov	x1, x21
100b39460:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100b39464:     	mov	x20, x0
100b39468:     	ldr	x8, [x21]
100b3946c:     	subs	x8, x8, #0x1
100b39470:     	str	x8, [x21]
100b39474:     	b.eq	0x100b3a30c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2320>
100b39478:     	ldr	x8, [x22]
100b3947c:     	subs	x8, x8, #0x1
100b39480:     	str	x8, [x22]
100b39484:     	b.eq	0x100b3a32c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2340>
100b39488:     	cbnz	x20, 0x100b3a340 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2354>
100b3948c:     	b	0x100b3a360 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2374>
100b39490:     	mov	x21, x0
100b39494:     	bl	0x1024b3708 <_MAKE_UNPACK_ITERATOR>
100b39498:     	mov	x20, x0
100b3949c:     	ldr	x8, [x21]
100b394a0:     	subs	x8, x8, #0x1
100b394a4:     	str	x8, [x21]
100b394a8:     	b.ne	0x100b394bc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x14d0>
100b394ac:     	mov	x0, x21
100b394b0:     	ldr	x8, [x21, #0x8]
100b394b4:     	ldr	x8, [x8, #0x30]
100b394b8:     	blr	x8
100b394bc:     	cbz	x20, 0x100b38ab8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xacc>
100b394c0:     	sub	x1, x29, #0xc0
100b394c4:     	mov	x0, x23
100b394c8:     	mov	x2, x20
100b394cc:     	mov	w3, #0x0                ; =0
100b394d0:     	bl	0x100b3b044 <_UNPACK_NEXT>
100b394d4:     	str	x0, [sp, #0x78]
100b394d8:     	cbz	x0, 0x100b39918 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x192c>
100b394dc:     	sub	x1, x29, #0xc0
100b394e0:     	ldr	x0, [sp, #0x88]
100b394e4:     	mov	x2, x20
100b394e8:     	mov	w3, #0x1                ; =1
100b394ec:     	bl	0x100b3b044 <_UNPACK_NEXT>
100b394f0:     	mov	x19, x0
100b394f4:     	cbz	x0, 0x100b3991c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1930>
100b394f8:     	sub	x1, x29, #0xc0
100b394fc:     	ldr	x0, [sp, #0x88]
100b39500:     	mov	x2, x20
100b39504:     	bl	0x100b3b0ac <_UNPACK_ITERATOR_CHECK>
100b39508:     	tbz	w0, #0x0, 0x100b3991c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1930>
100b3950c:     	ldr	x8, [x20]
100b39510:     	subs	x8, x8, #0x1
100b39514:     	str	x8, [x20]
100b39518:     	b.eq	0x100b3a130 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2144>
100b3951c:     	ldr	x8, [sp, #0x78]
100b39520:     	ldr	x8, [x8]
100b39524:     	cbz	x8, 0x100b3a14c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2160>
100b39528:     	ldr	x8, [x19]
100b3952c:     	cbz	x8, 0x100b3a164 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2178>
100b39530:     	mov	x0, x19
100b39534:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b39538:     	cbz	w0, 0x100b3a180 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2194>
100b3953c:     	cmn	w0, #0x1
100b39540:     	b.ne	0x100b3a2dc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x22f0>
100b39544:     	mov	x13, #0x0               ; =0
100b39548:     	mov	x26, #0x0               ; =0
100b3954c:     	mov	x22, #0x0               ; =0
100b39550:     	mov	x12, #0x0               ; =0
100b39554:     	mov	x27, #0x0               ; =0
100b39558:     	mov	x28, #0x0               ; =0
100b3955c:     	ldr	x23, [sp, #0x88]
100b39560:     	ldr	q0, [x23, #0x60]
100b39564:     	stur	q0, [x29, #-0xc0]
100b39568:     	ldr	x8, [x23, #0x70]
100b3956c:     	stur	x8, [x29, #-0xb0]
100b39570:     	stp	xzr, xzr, [x23, #0x68]
100b39574:     	str	xzr, [x23, #0x60]
100b39578:     	mov	w1, #0x106              ; =262
100b3957c:     	b	0x100b39c74 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c88>
100b39580:     	ldr	x8, [x20, #0x8]
100b39584:     	ldr	x8, [x8, #0x30]
100b39588:     	mov	x21, x0
100b3958c:     	mov	x0, x20
100b39590:     	blr	x8
100b39594:     	mov	x0, x21
100b39598:     	ldr	x8, [x22]
100b3959c:     	subs	x8, x8, #0x1
100b395a0:     	str	x8, [x22]
100b395a4:     	b.ne	0x100b392a8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x12bc>
100b395a8:     	ldr	x8, [x22, #0x8]
100b395ac:     	ldr	x8, [x8, #0x30]
100b395b0:     	mov	x20, x0
100b395b4:     	mov	x0, x22
100b395b8:     	blr	x8
100b395bc:     	mov	x0, x20
100b395c0:     	cbnz	x20, 0x100b397c0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x17d4>
100b395c4:     	mov	x13, #0x0               ; =0
100b395c8:     	mov	x26, #0x0               ; =0
100b395cc:     	mov	x22, #0x0               ; =0
100b395d0:     	mov	x12, #0x0               ; =0
100b395d4:     	mov	x27, #0x0               ; =0
100b395d8:     	mov	x28, #0x0               ; =0
100b395dc:     	ldr	q0, [x23, #0x60]
100b395e0:     	stur	q0, [x29, #-0xc0]
100b395e4:     	ldr	x8, [x23, #0x70]
100b395e8:     	stur	x8, [x29, #-0xb0]
100b395ec:     	stp	xzr, xzr, [x23, #0x68]
100b395f0:     	str	xzr, [x23, #0x60]
100b395f4:     	mov	w1, #0xe4               ; =228
100b395f8:     	b	0x100b39c74 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c88>
100b395fc:     	ldr	x8, [x20]
100b39600:     	subs	x8, x8, #0x1
100b39604:     	str	x8, [x20]
100b39608:     	b.ne	0x100b3961c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1630>
100b3960c:     	ldr	x8, [x20, #0x8]
100b39610:     	ldr	x8, [x8, #0x30]
100b39614:     	mov	x0, x20
100b39618:     	blr	x8
100b3961c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b39620:     	ldr	x20, [x8, #0xeb0]
100b39624:     	ldr	x8, [x20]
100b39628:     	add	x8, x8, #0x1
100b3962c:     	str	x8, [x20]
100b39630:     	mov	x0, x20
100b39634:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b39638:     	mov	x22, x0
100b3963c:     	ldr	x8, [x20]
100b39640:     	subs	x8, x8, #0x1
100b39644:     	str	x8, [x20]
100b39648:     	b.ne	0x100b3965c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1670>
100b3964c:     	ldr	x8, [x20, #0x8]
100b39650:     	ldr	x8, [x8, #0x30]
100b39654:     	mov	x0, x20
100b39658:     	blr	x8
100b3965c:     	cbz	x22, 0x100b396b8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x16cc>
100b39660:     	mov	w8, #0xed               ; =237
100b39664:     	str	w8, [x24, #0x28]
100b39668:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3966c:     	ldr	x8, [x8, #0x3a0]
100b39670:     	stp	x8, x22, [x29, #-0x80]
100b39674:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b39678:     	ldr	x3, [x8, #0xeb8]
100b3967c:     	sub	x2, x29, #0x80
100b39680:     	mov	x0, x23
100b39684:     	mov	x1, x21
100b39688:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100b3968c:     	mov	x20, x0
100b39690:     	ldr	x8, [x21]
100b39694:     	subs	x8, x8, #0x1
100b39698:     	str	x8, [x21]
100b3969c:     	b.eq	0x100b399c0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x19d4>
100b396a0:     	ldr	x8, [x22]
100b396a4:     	subs	x8, x8, #0x1
100b396a8:     	str	x8, [x22]
100b396ac:     	b.eq	0x100b399e0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x19f4>
100b396b0:     	cbnz	x20, 0x100b397c4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x17d8>
100b396b4:     	b	0x100b399f4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1a08>
100b396b8:     	ldr	q0, [x23, #0x60]
100b396bc:     	stur	q0, [x29, #-0xc0]
100b396c0:     	ldr	x8, [x23, #0x70]
100b396c4:     	stur	x8, [x29, #-0xb0]
100b396c8:     	stp	xzr, xzr, [x23, #0x68]
100b396cc:     	str	xzr, [x23, #0x60]
100b396d0:     	ldr	x8, [x21]
100b396d4:     	subs	x8, x8, #0x1
100b396d8:     	str	x8, [x21]
100b396dc:     	b.ne	0x100b396f0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1704>
100b396e0:     	ldr	x8, [x21, #0x8]
100b396e4:     	ldr	x8, [x8, #0x30]
100b396e8:     	mov	x0, x21
100b396ec:     	blr	x8
100b396f0:     	mov	x13, #0x0               ; =0
100b396f4:     	mov	x26, #0x0               ; =0
100b396f8:     	mov	x22, #0x0               ; =0
100b396fc:     	mov	x12, #0x0               ; =0
100b39700:     	mov	x27, #0x0               ; =0
100b39704:     	mov	x28, #0x0               ; =0
100b39708:     	mov	w1, #0xef               ; =239
100b3970c:     	b	0x100b39c74 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c88>
100b39710:     	mov	x13, #0x0               ; =0
100b39714:     	mov	x26, #0x0               ; =0
100b39718:     	mov	x22, #0x0               ; =0
100b3971c:     	mov	x12, #0x0               ; =0
100b39720:     	mov	x27, #0x0               ; =0
100b39724:     	mov	x28, #0x0               ; =0
100b39728:     	ldr	q0, [x23, #0x60]
100b3972c:     	stur	q0, [x29, #-0xc0]
100b39730:     	ldr	x8, [x23, #0x70]
100b39734:     	stur	x8, [x29, #-0xb0]
100b39738:     	stp	xzr, xzr, [x23, #0x68]
100b3973c:     	str	xzr, [x23, #0x60]
100b39740:     	mov	w1, #0xf6               ; =246
100b39744:     	b	0x100b39c74 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c88>
100b39748:     	ldr	x8, [x20, #0x8]
100b3974c:     	ldr	x8, [x8, #0x30]
100b39750:     	mov	x0, x20
100b39754:     	blr	x8
100b39758:     	ldr	x8, [sp, #0x78]
100b3975c:     	ldr	x8, [x8]
100b39760:     	cbnz	x8, 0x100b38c6c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xc80>
100b39764:     	ldr	x0, [sp, #0x78]
100b39768:     	ldr	x8, [x0, #0x8]
100b3976c:     	ldr	x8, [x8, #0x30]
100b39770:     	blr	x8
100b39774:     	mov	x0, x19
100b39778:     	ldr	x8, [x19]
100b3977c:     	cbnz	x8, 0x100b38c78 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xc8c>
100b39780:     	ldr	x8, [x0, #0x8]
100b39784:     	ldr	x8, [x8, #0x30]
100b39788:     	mov	x0, x19
100b3978c:     	blr	x8
100b39790:     	mov	x0, x19
100b39794:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b39798:     	cbnz	w0, 0x100b38c80 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xc94>
100b3979c:     	mov	w8, #0xff               ; =255
100b397a0:     	str	w8, [x24, #0x28]
100b397a4:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b397a8:     	ldr	x2, [x8, #0x50]
100b397ac:     	mov	x0, x23
100b397b0:     	ldr	x1, [sp, #0xa8]
100b397b4:     	ldr	x3, [sp, #0x78]
100b397b8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100b397bc:     	cbz	x0, 0x100b39a2c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1a40>
100b397c0:     	mov	x20, x0
100b397c4:     	str	xzr, [sp, #0x80]
100b397c8:     	mov	x26, #0x0               ; =0
100b397cc:     	mov	x22, #0x0               ; =0
100b397d0:     	mov	x25, #0x0               ; =0
100b397d4:     	mov	x28, #0x0               ; =0
100b397d8:     	mov	x21, #0x0               ; =0
100b397dc:     	b	0x100b38ce8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xcfc>
100b397e0:     	str	x24, [sp, #0x70]
100b397e4:     	mov	x28, x27
100b397e8:     	mov	x19, x0
100b397ec:     	bl	0x1024b3708 <_MAKE_UNPACK_ITERATOR>
100b397f0:     	mov	x20, x0
100b397f4:     	ldr	x8, [x19]
100b397f8:     	subs	x8, x8, #0x1
100b397fc:     	str	x8, [x19]
100b39800:     	b.ne	0x100b39814 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1828>
100b39804:     	mov	x0, x19
100b39808:     	ldr	x8, [x19, #0x8]
100b3980c:     	ldr	x8, [x8, #0x30]
100b39810:     	blr	x8
100b39814:     	mov	x27, x28
100b39818:     	ldr	x23, [sp, #0x88]
100b3981c:     	ldr	x24, [sp, #0x70]
100b39820:     	cbz	x20, 0x100b38b78 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xb8c>
100b39824:     	sub	x1, x29, #0xc0
100b39828:     	mov	x0, x23
100b3982c:     	mov	x2, x20
100b39830:     	mov	w3, #0x0                ; =0
100b39834:     	bl	0x100b3b044 <_UNPACK_NEXT>
100b39838:     	str	x0, [sp, #0x78]
100b3983c:     	cbz	x0, 0x100b39a64 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1a78>
100b39840:     	sub	x1, x29, #0xc0
100b39844:     	ldr	x0, [sp, #0x88]
100b39848:     	mov	x2, x20
100b3984c:     	mov	w3, #0x1                ; =1
100b39850:     	bl	0x100b3b044 <_UNPACK_NEXT>
100b39854:     	mov	x19, x0
100b39858:     	cbz	x0, 0x100b39a68 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1a7c>
100b3985c:     	sub	x1, x29, #0xc0
100b39860:     	ldr	x0, [sp, #0x88]
100b39864:     	mov	x2, x20
100b39868:     	bl	0x100b3b0ac <_UNPACK_ITERATOR_CHECK>
100b3986c:     	tbz	w0, #0x0, 0x100b39a68 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1a7c>
100b39870:     	ldr	x8, [x20]
100b39874:     	subs	x8, x8, #0x1
100b39878:     	str	x8, [x20]
100b3987c:     	b.eq	0x100b3a394 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x23a8>
100b39880:     	ldr	x8, [sp, #0x78]
100b39884:     	ldr	x8, [x8]
100b39888:     	cbz	x8, 0x100b3a3b0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x23c4>
100b3988c:     	ldr	x8, [x19]
100b39890:     	cbz	x8, 0x100b3a3c8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x23dc>
100b39894:     	mov	x0, x19
100b39898:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b3989c:     	cmn	w0, #0x1
100b398a0:     	b.eq	0x100b3a3e8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x23fc>
100b398a4:     	cbz	w0, 0x100b3a50c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2520>
100b398a8:     	str	xzr, [sp, #0x80]
100b398ac:     	mov	x26, #0x0               ; =0
100b398b0:     	mov	x22, #0x0               ; =0
100b398b4:     	mov	x25, #0x0               ; =0
100b398b8:     	b	0x100b3a2f4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2308>
100b398bc:     	ldr	x9, [sp, #0x88]
100b398c0:     	ldr	q0, [x9, #0x60]
100b398c4:     	stur	q0, [x29, #-0xc0]
100b398c8:     	ldr	x8, [x9, #0x70]
100b398cc:     	stur	x8, [x29, #-0xb0]
100b398d0:     	stp	xzr, xzr, [x9, #0x68]
100b398d4:     	str	xzr, [x9, #0x60]
100b398d8:     	ldr	x8, [x21]
100b398dc:     	subs	x8, x8, #0x1
100b398e0:     	str	x8, [x21]
100b398e4:     	b.ne	0x100b398f8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x190c>
100b398e8:     	ldr	x8, [x21, #0x8]
100b398ec:     	ldr	x8, [x8, #0x30]
100b398f0:     	mov	x0, x21
100b398f4:     	blr	x8
100b398f8:     	ldr	x8, [x20]
100b398fc:     	subs	x8, x8, #0x1
100b39900:     	str	x8, [x20]
100b39904:     	b.ne	0x100b39c58 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c6c>
100b39908:     	ldr	x8, [x20, #0x8]
100b3990c:     	ldr	x8, [x8, #0x30]
100b39910:     	mov	x0, x20
100b39914:     	b	0x100b39c54 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c68>
100b39918:     	mov	x19, #0x0               ; =0
100b3991c:     	ldur	q0, [x29, #-0xc0]
100b39920:     	stur	q0, [x29, #-0x80]
100b39924:     	ldur	x8, [x29, #-0xb0]
100b39928:     	stur	x8, [x29, #-0x70]
100b3992c:     	stp	xzr, xzr, [x29, #-0xb8]
100b39930:     	stur	xzr, [x29, #-0xc0]
100b39934:     	ldr	x8, [x20]
100b39938:     	subs	x8, x8, #0x1
100b3993c:     	str	x8, [x20]
100b39940:     	b.ne	0x100b39954 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1968>
100b39944:     	ldr	x8, [x20, #0x8]
100b39948:     	ldr	x8, [x8, #0x30]
100b3994c:     	mov	x0, x20
100b39950:     	blr	x8
100b39954:     	ldur	q0, [x29, #-0x80]
100b39958:     	stur	q0, [x29, #-0xa0]
100b3995c:     	ldur	x8, [x29, #-0x70]
100b39960:     	stur	x8, [x29, #-0x90]
100b39964:     	stp	xzr, xzr, [x29, #-0xb8]
100b39968:     	stur	xzr, [x29, #-0xc0]
100b3996c:     	ldr	x8, [sp, #0x78]
100b39970:     	cbz	x8, 0x100b39998 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x19ac>
100b39974:     	ldr	x9, [sp, #0x78]
100b39978:     	ldr	x8, [x9]
100b3997c:     	subs	x8, x8, #0x1
100b39980:     	str	x8, [x9]
100b39984:     	b.ne	0x100b39998 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x19ac>
100b39988:     	ldr	x0, [sp, #0x78]
100b3998c:     	ldr	x8, [x0, #0x8]
100b39990:     	ldr	x8, [x8, #0x30]
100b39994:     	blr	x8
100b39998:     	cbz	x19, 0x100b38adc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xaf0>
100b3999c:     	ldr	x8, [x19]
100b399a0:     	subs	x8, x8, #0x1
100b399a4:     	str	x8, [x19]
100b399a8:     	b.ne	0x100b38adc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xaf0>
100b399ac:     	ldr	x8, [x19, #0x8]
100b399b0:     	ldr	x8, [x8, #0x30]
100b399b4:     	mov	x0, x19
100b399b8:     	blr	x8
100b399bc:     	b	0x100b38adc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xaf0>
100b399c0:     	ldr	x8, [x21, #0x8]
100b399c4:     	ldr	x8, [x8, #0x30]
100b399c8:     	mov	x0, x21
100b399cc:     	blr	x8
100b399d0:     	ldr	x8, [x22]
100b399d4:     	subs	x8, x8, #0x1
100b399d8:     	str	x8, [x22]
100b399dc:     	b.ne	0x100b396b0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x16c4>
100b399e0:     	ldr	x8, [x22, #0x8]
100b399e4:     	ldr	x8, [x8, #0x30]
100b399e8:     	mov	x0, x22
100b399ec:     	blr	x8
100b399f0:     	cbnz	x20, 0x100b397c4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x17d8>
100b399f4:     	mov	x13, #0x0               ; =0
100b399f8:     	mov	x26, #0x0               ; =0
100b399fc:     	mov	x22, #0x0               ; =0
100b39a00:     	mov	x12, #0x0               ; =0
100b39a04:     	mov	x27, #0x0               ; =0
100b39a08:     	mov	x28, #0x0               ; =0
100b39a0c:     	ldr	q0, [x23, #0x60]
100b39a10:     	stur	q0, [x29, #-0xc0]
100b39a14:     	ldr	x8, [x23, #0x70]
100b39a18:     	stur	x8, [x29, #-0xb0]
100b39a1c:     	stp	xzr, xzr, [x23, #0x68]
100b39a20:     	str	xzr, [x23, #0x60]
100b39a24:     	mov	w1, #0xed               ; =237
100b39a28:     	b	0x100b39c74 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c88>
100b39a2c:     	mov	x13, #0x0               ; =0
100b39a30:     	mov	x26, #0x0               ; =0
100b39a34:     	mov	x22, #0x0               ; =0
100b39a38:     	mov	x12, #0x0               ; =0
100b39a3c:     	mov	x27, #0x0               ; =0
100b39a40:     	mov	x28, #0x0               ; =0
100b39a44:     	ldr	q0, [x23, #0x60]
100b39a48:     	stur	q0, [x29, #-0xc0]
100b39a4c:     	ldr	x8, [x23, #0x70]
100b39a50:     	stur	x8, [x29, #-0xb0]
100b39a54:     	stp	xzr, xzr, [x23, #0x68]
100b39a58:     	str	xzr, [x23, #0x60]
100b39a5c:     	mov	w1, #0xff               ; =255
100b39a60:     	b	0x100b39c74 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c88>
100b39a64:     	mov	x19, #0x0               ; =0
100b39a68:     	ldur	q0, [x29, #-0xc0]
100b39a6c:     	stur	q0, [x29, #-0x80]
100b39a70:     	ldur	x8, [x29, #-0xb0]
100b39a74:     	stur	x8, [x29, #-0x70]
100b39a78:     	stp	xzr, xzr, [x29, #-0xb8]
100b39a7c:     	stur	xzr, [x29, #-0xc0]
100b39a80:     	ldr	x8, [x20]
100b39a84:     	subs	x8, x8, #0x1
100b39a88:     	str	x8, [x20]
100b39a8c:     	b.ne	0x100b39aa0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1ab4>
100b39a90:     	ldr	x8, [x20, #0x8]
100b39a94:     	ldr	x8, [x8, #0x30]
100b39a98:     	mov	x0, x20
100b39a9c:     	blr	x8
100b39aa0:     	ldur	q0, [x29, #-0x80]
100b39aa4:     	stur	q0, [x29, #-0xa0]
100b39aa8:     	ldur	x8, [x29, #-0x70]
100b39aac:     	stur	x8, [x29, #-0x90]
100b39ab0:     	stp	xzr, xzr, [x29, #-0xb8]
100b39ab4:     	stur	xzr, [x29, #-0xc0]
100b39ab8:     	ldr	x8, [sp, #0x78]
100b39abc:     	cbz	x8, 0x100b39ae4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1af8>
100b39ac0:     	ldr	x9, [sp, #0x78]
100b39ac4:     	ldr	x8, [x9]
100b39ac8:     	subs	x8, x8, #0x1
100b39acc:     	str	x8, [x9]
100b39ad0:     	b.ne	0x100b39ae4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1af8>
100b39ad4:     	ldr	x0, [sp, #0x78]
100b39ad8:     	ldr	x8, [x0, #0x8]
100b39adc:     	ldr	x8, [x8, #0x30]
100b39ae0:     	blr	x8
100b39ae4:     	mov	x27, x28
100b39ae8:     	ldr	x24, [sp, #0x70]
100b39aec:     	cbz	x19, 0x100b38b9c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xbb0>
100b39af0:     	ldr	x8, [x19]
100b39af4:     	subs	x8, x8, #0x1
100b39af8:     	str	x8, [x19]
100b39afc:     	b.ne	0x100b38b9c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xbb0>
100b39b00:     	ldr	x8, [x19, #0x8]
100b39b04:     	ldr	x8, [x8, #0x30]
100b39b08:     	mov	x0, x19
100b39b0c:     	blr	x8
100b39b10:     	b	0x100b38b9c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xbb0>
100b39b14:     	sub	x1, x29, #0xc0
100b39b18:     	sub	x2, x29, #0x80
100b39b1c:     	mov	x0, x23
100b39b20:     	bl	0x1024b3b9c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.2>
100b39b24:     	b	0x100b39b38 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1b4c>
100b39b28:     	sub	x1, x29, #0xc0
100b39b2c:     	sub	x2, x29, #0x80
100b39b30:     	mov	x0, x23
100b39b34:     	bl	0x1024b3b24 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.1>
100b39b38:     	ldur	x19, [x29, #-0x80]
100b39b3c:     	ldr	x9, [sp, #0x78]
100b39b40:     	ldur	q0, [x29, #-0xc0]
100b39b44:     	stur	q0, [x29, #-0x80]
100b39b48:     	ldur	x8, [x29, #-0xb0]
100b39b4c:     	stur	x8, [x29, #-0x70]
100b39b50:     	stp	xzr, xzr, [x29, #-0xb8]
100b39b54:     	stur	xzr, [x29, #-0xc0]
100b39b58:     	ldr	x8, [x20]
100b39b5c:     	subs	x8, x8, #0x1
100b39b60:     	str	x8, [x20]
100b39b64:     	mov	x0, x19
100b39b68:     	b.ne	0x100b39b84 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1b98>
100b39b6c:     	ldr	x8, [x20, #0x8]
100b39b70:     	ldr	x8, [x8, #0x30]
100b39b74:     	mov	x0, x20
100b39b78:     	blr	x8
100b39b7c:     	ldr	x9, [sp, #0x78]
100b39b80:     	mov	x0, x19
100b39b84:     	ldur	q0, [x29, #-0x80]
100b39b88:     	stur	q0, [x29, #-0xa0]
100b39b8c:     	ldur	x8, [x29, #-0x70]
100b39b90:     	stur	x8, [x29, #-0x90]
100b39b94:     	stp	xzr, xzr, [x29, #-0xb8]
100b39b98:     	stur	xzr, [x29, #-0xc0]
100b39b9c:     	cbz	x9, 0x100b39bc4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1bd8>
100b39ba0:     	ldr	x8, [x9]
100b39ba4:     	subs	x8, x8, #0x1
100b39ba8:     	str	x8, [x9]
100b39bac:     	b.ne	0x100b39bc4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1bd8>
100b39bb0:     	ldr	x8, [x9, #0x8]
100b39bb4:     	ldr	x8, [x8, #0x30]
100b39bb8:     	mov	x0, x9
100b39bbc:     	blr	x8
100b39bc0:     	mov	x0, x19
100b39bc4:     	cbz	x0, 0x100b381c4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1d8>
100b39bc8:     	ldr	x8, [x0]
100b39bcc:     	subs	x8, x8, #0x1
100b39bd0:     	str	x8, [x0]
100b39bd4:     	b.ne	0x100b381c4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1d8>
100b39bd8:     	ldr	x8, [x0, #0x8]
100b39bdc:     	ldr	x8, [x8, #0x30]
100b39be0:     	blr	x8
100b39be4:     	b	0x100b381c4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1d8>
100b39be8:     	ldr	x8, [x20, #0x8]
100b39bec:     	ldr	x8, [x8, #0x30]
100b39bf0:     	mov	x0, x20
100b39bf4:     	blr	x8
100b39bf8:     	ldr	x8, [x25]
100b39bfc:     	subs	x8, x8, #0x1
100b39c00:     	str	x8, [x25]
100b39c04:     	b.ne	0x100b39434 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1448>
100b39c08:     	ldr	x8, [x25, #0x8]
100b39c0c:     	ldr	x8, [x8, #0x30]
100b39c10:     	mov	x0, x25
100b39c14:     	blr	x8
100b39c18:     	cbnz	x22, 0x100b39438 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x144c>
100b39c1c:     	ldr	x9, [sp, #0x88]
100b39c20:     	ldr	q0, [x9, #0x60]
100b39c24:     	stur	q0, [x29, #-0xc0]
100b39c28:     	ldr	x8, [x9, #0x70]
100b39c2c:     	stur	x8, [x29, #-0xb0]
100b39c30:     	stp	xzr, xzr, [x9, #0x68]
100b39c34:     	str	xzr, [x9, #0x60]
100b39c38:     	ldr	x8, [x21]
100b39c3c:     	subs	x8, x8, #0x1
100b39c40:     	str	x8, [x21]
100b39c44:     	b.ne	0x100b39c58 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c6c>
100b39c48:     	ldr	x8, [x21, #0x8]
100b39c4c:     	ldr	x8, [x8, #0x30]
100b39c50:     	mov	x0, x21
100b39c54:     	blr	x8
100b39c58:     	mov	x13, #0x0               ; =0
100b39c5c:     	mov	x26, #0x0               ; =0
100b39c60:     	mov	x22, #0x0               ; =0
100b39c64:     	mov	x12, #0x0               ; =0
100b39c68:     	mov	x27, #0x0               ; =0
100b39c6c:     	mov	x28, #0x0               ; =0
100b39c70:     	mov	w1, #0xf7               ; =247
100b39c74:     	mov	x11, x19
100b39c78:     	ldr	x9, [sp, #0x78]
100b39c7c:     	ldur	x19, [x29, #-0xb0]
100b39c80:     	str	x13, [sp, #0x80]
100b39c84:     	cbz	x19, 0x100b39cd8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1cec>
100b39c88:     	ldr	x8, [x19, #0x18]
100b39c8c:     	cmp	x8, x24
100b39c90:     	b.eq	0x100b39d58 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1d6c>
100b39c94:     	mov	x23, x12
100b39c98:     	mov	x25, x26
100b39c9c:     	mov	x26, x22
100b39ca0:     	mov	x22, x28
100b39ca4:     	mov	x21, x27
100b39ca8:     	mov	x28, x9
100b39cac:     	mov	x27, x11
100b39cb0:     	mov	x20, x24
100b39cb4:     	mov	x0, x24
100b39cb8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b39cbc:     	str	x19, [x0, #0x10]
100b39cc0:     	ldr	x8, [x19]
100b39cc4:     	add	x8, x8, #0x1
100b39cc8:     	str	x8, [x19]
100b39ccc:     	ldur	x8, [x29, #-0xb0]
100b39cd0:     	cbnz	x8, 0x100b39d08 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1d1c>
100b39cd4:     	b	0x100b39d30 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1d44>
100b39cd8:     	mov	x23, x12
100b39cdc:     	mov	x25, x26
100b39ce0:     	mov	x26, x22
100b39ce4:     	mov	x22, x28
100b39ce8:     	mov	x21, x27
100b39cec:     	mov	x28, x9
100b39cf0:     	mov	x27, x11
100b39cf4:     	mov	x20, x24
100b39cf8:     	mov	x0, x24
100b39cfc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b39d00:     	ldur	x8, [x29, #-0xb0]
100b39d04:     	cbz	x8, 0x100b39d30 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1d44>
100b39d08:     	ldr	x9, [x8]
100b39d0c:     	subs	x9, x9, #0x1
100b39d10:     	str	x9, [x8]
100b39d14:     	b.ne	0x100b39d30 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1d44>
100b39d18:     	ldr	x9, [x8, #0x8]
100b39d1c:     	ldr	x9, [x9, #0x30]
100b39d20:     	mov	x19, x0
100b39d24:     	mov	x0, x8
100b39d28:     	blr	x9
100b39d2c:     	mov	x0, x19
100b39d30:     	stur	x0, [x29, #-0xb0]
100b39d34:     	mov	x11, x27
100b39d38:     	mov	x9, x28
100b39d3c:     	mov	x27, x21
100b39d40:     	mov	x28, x22
100b39d44:     	mov	x22, x26
100b39d48:     	mov	x26, x25
100b39d4c:     	mov	x12, x23
100b39d50:     	ldr	x13, [sp, #0x80]
100b39d54:     	mov	x24, x20
100b39d58:     	stp	x26, x13, [sp, #0x58]
100b39d5c:     	mov	x25, x26
100b39d60:     	mov	x26, x22
100b39d64:     	stp	x12, x22, [sp, #0x48]
100b39d68:     	mov	x23, x12
100b39d6c:     	mov	x21, x27
100b39d70:     	stp	x28, x27, [sp, #0x38]
100b39d74:     	mov	x22, x28
100b39d78:     	stp	x11, xzr, [sp, #0x28]
100b39d7c:     	mov	x27, x11
100b39d80:     	mov	x28, x9
100b39d84:     	ldp	x8, x10, [sp, #0x98]
100b39d88:     	stp	x10, x9, [sp, #0x18]
100b39d8c:     	str	x8, [sp, #0x10]
100b39d90:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100b39d94:     	add	x1, x1, #0xef2
100b39d98:     	ldr	x9, [sp, #0x90]
100b39d9c:     	ldr	x8, [sp, #0xa8]
100b39da0:     	stp	x8, x9, [sp]
100b39da4:     	mov	x0, x24
100b39da8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100b39dac:     	adrp	x19, 0x102613000 <_mod_consts+0x22d0>
100b39db0:     	ldr	x0, [x19, #0xdb0]
100b39db4:     	cmp	x24, x0
100b39db8:     	b.ne	0x100b39ddc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1df0>
100b39dbc:     	ldr	x8, [x0]
100b39dc0:     	subs	x8, x8, #0x1
100b39dc4:     	str	x8, [x0]
100b39dc8:     	b.ne	0x100b39dd8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1dec>
100b39dcc:     	ldr	x8, [x0, #0x8]
100b39dd0:     	ldr	x8, [x8, #0x30]
100b39dd4:     	blr	x8
100b39dd8:     	str	xzr, [x19, #0xdb0]
100b39ddc:     	ldr	x8, [sp, #0x88]
100b39de0:     	ldr	x8, [x8, #0x38]
100b39de4:     	ldr	x9, [x8, #0x8]
100b39de8:     	ldp	x20, x9, [x9, #0x28]
100b39dec:     	str	x9, [x8, #0x8]
100b39df0:     	mov	w8, #-0x1               ; =-1
100b39df4:     	str	w8, [x20, #0x40]
100b39df8:     	ldr	x0, [x20, #0x10]
100b39dfc:     	cbz	x0, 0x100b39e14 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1e28>
100b39e00:     	str	xzr, [x20, #0x10]
100b39e04:     	ldr	x8, [x0]
100b39e08:     	subs	x8, x8, #0x1
100b39e0c:     	str	x8, [x0]
100b39e10:     	b.eq	0x100b3a110 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2124>
100b39e14:     	ldr	x8, [x20]
100b39e18:     	subs	x8, x8, #0x1
100b39e1c:     	str	x8, [x20]
100b39e20:     	b.ne	0x100b39e34 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1e48>
100b39e24:     	ldr	x8, [x20, #0x8]
100b39e28:     	ldr	x8, [x8, #0x30]
100b39e2c:     	mov	x0, x20
100b39e30:     	blr	x8
100b39e34:     	str	xzr, [x20, #0x88]
100b39e38:     	ldur	q0, [x29, #-0xc0]
100b39e3c:     	str	q0, [sp, #0xb0]
100b39e40:     	ldur	x8, [x29, #-0xb0]
100b39e44:     	str	x8, [sp, #0xc0]
100b39e48:     	stp	xzr, xzr, [x29, #-0xc0]
100b39e4c:     	stur	xzr, [x29, #-0xb0]
100b39e50:     	cbz	x28, 0x100b39e74 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1e88>
100b39e54:     	ldr	x8, [x28]
100b39e58:     	subs	x8, x8, #0x1
100b39e5c:     	str	x8, [x28]
100b39e60:     	b.ne	0x100b39e74 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1e88>
100b39e64:     	ldr	x8, [x28, #0x8]
100b39e68:     	ldr	x8, [x8, #0x30]
100b39e6c:     	mov	x0, x28
100b39e70:     	blr	x8
100b39e74:     	cbz	x27, 0x100b39e98 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1eac>
100b39e78:     	ldr	x8, [x27]
100b39e7c:     	subs	x8, x8, #0x1
100b39e80:     	str	x8, [x27]
100b39e84:     	b.ne	0x100b39e98 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1eac>
100b39e88:     	ldr	x8, [x27, #0x8]
100b39e8c:     	ldr	x8, [x8, #0x30]
100b39e90:     	mov	x0, x27
100b39e94:     	blr	x8
100b39e98:     	mov	x19, x21
100b39e9c:     	cbz	x22, 0x100b39ec0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1ed4>
100b39ea0:     	ldr	x8, [x22]
100b39ea4:     	subs	x8, x8, #0x1
100b39ea8:     	str	x8, [x22]
100b39eac:     	b.ne	0x100b39ec0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1ed4>
100b39eb0:     	ldr	x8, [x22, #0x8]
100b39eb4:     	ldr	x8, [x8, #0x30]
100b39eb8:     	mov	x0, x22
100b39ebc:     	blr	x8
100b39ec0:     	mov	x22, x25
100b39ec4:     	cbz	x19, 0x100b39ee8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1efc>
100b39ec8:     	ldr	x8, [x19]
100b39ecc:     	subs	x8, x8, #0x1
100b39ed0:     	str	x8, [x19]
100b39ed4:     	b.ne	0x100b39ee8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1efc>
100b39ed8:     	ldr	x8, [x19, #0x8]
100b39edc:     	ldr	x8, [x8, #0x30]
100b39ee0:     	mov	x0, x19
100b39ee4:     	blr	x8
100b39ee8:     	ldr	x25, [sp, #0x80]
100b39eec:     	cbz	x23, 0x100b39f10 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1f24>
100b39ef0:     	ldr	x8, [x23]
100b39ef4:     	subs	x8, x8, #0x1
100b39ef8:     	str	x8, [x23]
100b39efc:     	b.ne	0x100b39f10 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1f24>
100b39f00:     	ldr	x8, [x23, #0x8]
100b39f04:     	ldr	x8, [x8, #0x30]
100b39f08:     	mov	x0, x23
100b39f0c:     	blr	x8
100b39f10:     	ldp	x24, x20, [sp, #0x90]
100b39f14:     	ldr	x23, [sp, #0x88]
100b39f18:     	cbz	x26, 0x100b39f3c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1f50>
100b39f1c:     	ldr	x8, [x26]
100b39f20:     	subs	x8, x8, #0x1
100b39f24:     	str	x8, [x26]
100b39f28:     	b.ne	0x100b39f3c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1f50>
100b39f2c:     	ldr	x8, [x26, #0x8]
100b39f30:     	ldr	x8, [x8, #0x30]
100b39f34:     	mov	x0, x26
100b39f38:     	blr	x8
100b39f3c:     	ldr	x19, [sp, #0xa0]
100b39f40:     	cbz	x22, 0x100b39f64 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1f78>
100b39f44:     	ldr	x8, [x22]
100b39f48:     	subs	x8, x8, #0x1
100b39f4c:     	str	x8, [x22]
100b39f50:     	b.ne	0x100b39f64 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1f78>
100b39f54:     	ldr	x8, [x22, #0x8]
100b39f58:     	ldr	x8, [x8, #0x30]
100b39f5c:     	mov	x0, x22
100b39f60:     	blr	x8
100b39f64:     	cbz	x25, 0x100b39f88 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1f9c>
100b39f68:     	ldr	x8, [x25]
100b39f6c:     	subs	x8, x8, #0x1
100b39f70:     	str	x8, [x25]
100b39f74:     	b.ne	0x100b39f88 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1f9c>
100b39f78:     	ldr	x8, [x25, #0x8]
100b39f7c:     	ldr	x8, [x8, #0x30]
100b39f80:     	mov	x0, x25
100b39f84:     	blr	x8
100b39f88:     	ldr	q0, [sp, #0xb0]
100b39f8c:     	stur	q0, [x29, #-0xc0]
100b39f90:     	ldr	x8, [sp, #0xc0]
100b39f94:     	stur	x8, [x29, #-0xb0]
100b39f98:     	ldr	x0, [sp, #0xa8]
100b39f9c:     	ldr	x8, [x0]
100b39fa0:     	subs	x8, x8, #0x1
100b39fa4:     	str	x8, [x0]
100b39fa8:     	b.eq	0x100b3a0a0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x20b4>
100b39fac:     	ldr	x8, [x24]
100b39fb0:     	subs	x8, x8, #0x1
100b39fb4:     	str	x8, [x24]
100b39fb8:     	b.eq	0x100b3a0bc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x20d0>
100b39fbc:     	ldr	x8, [x20]
100b39fc0:     	subs	x8, x8, #0x1
100b39fc4:     	str	x8, [x20]
100b39fc8:     	b.eq	0x100b3a0dc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x20f0>
100b39fcc:     	ldr	x8, [x19]
100b39fd0:     	subs	x8, x8, #0x1
100b39fd4:     	str	x8, [x19]
100b39fd8:     	b.eq	0x100b3a0fc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2110>
100b39fdc:     	ldur	x8, [x29, #-0xb0]
100b39fe0:     	ldp	x0, x20, [x23, #0x60]
100b39fe4:     	ldr	x21, [x23, #0x70]
100b39fe8:     	ldur	q0, [x29, #-0xc0]
100b39fec:     	str	q0, [x23, #0x60]
100b39ff0:     	str	x8, [x23, #0x70]
100b39ff4:     	cbz	x0, 0x100b3a014 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2028>
100b39ff8:     	ldr	x8, [x0]
100b39ffc:     	subs	x8, x8, #0x1
100b3a000:     	str	x8, [x0]
100b3a004:     	b.ne	0x100b3a014 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2028>
100b3a008:     	ldr	x8, [x0, #0x8]
100b3a00c:     	ldr	x8, [x8, #0x30]
100b3a010:     	blr	x8
100b3a014:     	cbz	x20, 0x100b3a038 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x204c>
100b3a018:     	ldr	x8, [x20]
100b3a01c:     	subs	x8, x8, #0x1
100b3a020:     	str	x8, [x20]
100b3a024:     	b.ne	0x100b3a038 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x204c>
100b3a028:     	ldr	x8, [x20, #0x8]
100b3a02c:     	ldr	x8, [x8, #0x30]
100b3a030:     	mov	x0, x20
100b3a034:     	blr	x8
100b3a038:     	mov	x0, #0x0                ; =0
100b3a03c:     	cbz	x21, 0x100b3a068 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x207c>
100b3a040:     	ldr	x8, [x21]
100b3a044:     	subs	x8, x8, #0x1
100b3a048:     	str	x8, [x21]
100b3a04c:     	b.ne	0x100b3a068 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x207c>
100b3a050:     	ldr	x8, [x21, #0x8]
100b3a054:     	ldr	x8, [x8, #0x30]
100b3a058:     	mov	x19, x0
100b3a05c:     	mov	x0, x21
100b3a060:     	blr	x8
100b3a064:     	mov	x0, x19
100b3a068:     	ldur	x8, [x29, #-0x60]
100b3a06c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3a070:     	ldr	x9, [x9, #0x10]
100b3a074:     	ldr	x9, [x9]
100b3a078:     	cmp	x9, x8
100b3a07c:     	b.ne	0x100b3a42c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2440>
100b3a080:     	ldp	x29, x30, [sp, #0x1b0]
100b3a084:     	ldp	x20, x19, [sp, #0x1a0]
100b3a088:     	ldp	x22, x21, [sp, #0x190]
100b3a08c:     	ldp	x24, x23, [sp, #0x180]
100b3a090:     	ldp	x26, x25, [sp, #0x170]
100b3a094:     	ldp	x28, x27, [sp, #0x160]
100b3a098:     	add	sp, sp, #0x1c0
100b3a09c:     	ret
100b3a0a0:     	ldr	x8, [x0, #0x8]
100b3a0a4:     	ldr	x8, [x8, #0x30]
100b3a0a8:     	blr	x8
100b3a0ac:     	ldr	x8, [x24]
100b3a0b0:     	subs	x8, x8, #0x1
100b3a0b4:     	str	x8, [x24]
100b3a0b8:     	b.ne	0x100b39fbc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1fd0>
100b3a0bc:     	ldr	x8, [x24, #0x8]
100b3a0c0:     	ldr	x8, [x8, #0x30]
100b3a0c4:     	mov	x0, x24
100b3a0c8:     	blr	x8
100b3a0cc:     	ldr	x8, [x20]
100b3a0d0:     	subs	x8, x8, #0x1
100b3a0d4:     	str	x8, [x20]
100b3a0d8:     	b.ne	0x100b39fcc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1fe0>
100b3a0dc:     	ldr	x8, [x20, #0x8]
100b3a0e0:     	ldr	x8, [x8, #0x30]
100b3a0e4:     	mov	x0, x20
100b3a0e8:     	blr	x8
100b3a0ec:     	ldr	x8, [x19]
100b3a0f0:     	subs	x8, x8, #0x1
100b3a0f4:     	str	x8, [x19]
100b3a0f8:     	b.ne	0x100b39fdc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1ff0>
100b3a0fc:     	ldr	x8, [x19, #0x8]
100b3a100:     	ldr	x8, [x8, #0x30]
100b3a104:     	mov	x0, x19
100b3a108:     	blr	x8
100b3a10c:     	b	0x100b39fdc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1ff0>
100b3a110:     	ldr	x8, [x0, #0x8]
100b3a114:     	ldr	x8, [x8, #0x30]
100b3a118:     	blr	x8
100b3a11c:     	ldr	x8, [x20]
100b3a120:     	subs	x8, x8, #0x1
100b3a124:     	str	x8, [x20]
100b3a128:     	b.ne	0x100b39e34 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1e48>
100b3a12c:     	b	0x100b39e24 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1e38>
100b3a130:     	ldr	x8, [x20, #0x8]
100b3a134:     	ldr	x8, [x8, #0x30]
100b3a138:     	mov	x0, x20
100b3a13c:     	blr	x8
100b3a140:     	ldr	x8, [sp, #0x78]
100b3a144:     	ldr	x8, [x8]
100b3a148:     	cbnz	x8, 0x100b39528 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x153c>
100b3a14c:     	ldr	x0, [sp, #0x78]
100b3a150:     	ldr	x8, [x0, #0x8]
100b3a154:     	ldr	x8, [x8, #0x30]
100b3a158:     	blr	x8
100b3a15c:     	ldr	x8, [x19]
100b3a160:     	cbnz	x8, 0x100b39530 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1544>
100b3a164:     	mov	x0, x19
100b3a168:     	ldr	x8, [x19, #0x8]
100b3a16c:     	ldr	x8, [x8, #0x30]
100b3a170:     	blr	x8
100b3a174:     	mov	x0, x19
100b3a178:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b3a17c:     	cbnz	w0, 0x100b3953c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1550>
100b3a180:     	adrp	x26, 0x102613000 <_mod_consts+0x22d0>
100b3a184:     	ldr	x2, [x26, #0xec0]
100b3a188:     	ldr	x0, [sp, #0x88]
100b3a18c:     	ldr	x1, [sp, #0xa8]
100b3a190:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3a194:     	cbz	x0, 0x100b3a6a8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x26bc>
100b3a198:     	mov	x21, x0
100b3a19c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3a1a0:     	ldr	x2, [x8, #0xdb8]
100b3a1a4:     	ldr	x0, [sp, #0x88]
100b3a1a8:     	ldr	x1, [sp, #0xa8]
100b3a1ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3a1b0:     	cbz	x0, 0x100b3a4c0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x24d4>
100b3a1b4:     	mov	x22, x0
100b3a1b8:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b3a1bc:     	ldr	x2, [x8, #0x70]
100b3a1c0:     	ldr	x0, [sp, #0x88]
100b3a1c4:     	mov	x1, x22
100b3a1c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3a1cc:     	mov	x20, x0
100b3a1d0:     	ldr	x8, [x22]
100b3a1d4:     	subs	x8, x8, #0x1
100b3a1d8:     	str	x8, [x22]
100b3a1dc:     	b.ne	0x100b3a1f0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2204>
100b3a1e0:     	ldr	x8, [x22, #0x8]
100b3a1e4:     	ldr	x8, [x8, #0x30]
100b3a1e8:     	mov	x0, x22
100b3a1ec:     	blr	x8
100b3a1f0:     	cbz	x20, 0x100b3a4c0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x24d4>
100b3a1f4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b3a1f8:     	add	x8, x8, #0xf78
100b3a1fc:     	ldr	x2, [x8, #0x160]
100b3a200:     	ldr	x0, [sp, #0x88]
100b3a204:     	ldr	x1, [sp, #0x78]
100b3a208:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3a20c:     	cbz	x0, 0x100b3a430 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2444>
100b3a210:     	mov	x22, x0
100b3a214:     	mov	w8, #0x10a              ; =266
100b3a218:     	str	w8, [x24, #0x28]
100b3a21c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3a220:     	ldr	x2, [x8, #0xfc0]
100b3a224:     	ldr	x0, [sp, #0x88]
100b3a228:     	mov	x1, x22
100b3a22c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100b3a230:     	mov	x25, x0
100b3a234:     	ldr	x8, [x22]
100b3a238:     	subs	x8, x8, #0x1
100b3a23c:     	str	x8, [x22]
100b3a240:     	b.ne	0x100b3a254 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2268>
100b3a244:     	ldr	x8, [x22, #0x8]
100b3a248:     	ldr	x8, [x8, #0x30]
100b3a24c:     	mov	x0, x22
100b3a250:     	blr	x8
100b3a254:     	cbz	x25, 0x100b3a430 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2444>
100b3a258:     	mov	w8, #0x10a              ; =266
100b3a25c:     	str	w8, [x24, #0x28]
100b3a260:     	ldr	x0, [sp, #0x88]
100b3a264:     	mov	x1, x20
100b3a268:     	mov	x2, x25
100b3a26c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b3a270:     	mov	x22, x0
100b3a274:     	ldr	x8, [x20]
100b3a278:     	subs	x8, x8, #0x1
100b3a27c:     	str	x8, [x20]
100b3a280:     	b.eq	0x100b3a48c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x24a0>
100b3a284:     	ldr	x8, [x25]
100b3a288:     	subs	x8, x8, #0x1
100b3a28c:     	str	x8, [x25]
100b3a290:     	b.eq	0x100b3a4ac <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x24c0>
100b3a294:     	cbz	x22, 0x100b3a4c0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x24d4>
100b3a298:     	mov	w8, #0x109              ; =265
100b3a29c:     	str	w8, [x24, #0x28]
100b3a2a0:     	ldr	x0, [sp, #0x88]
100b3a2a4:     	mov	x1, x21
100b3a2a8:     	mov	x2, x22
100b3a2ac:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b3a2b0:     	mov	x20, x0
100b3a2b4:     	ldr	x8, [x21]
100b3a2b8:     	subs	x8, x8, #0x1
100b3a2bc:     	str	x8, [x21]
100b3a2c0:     	b.eq	0x100b3a674 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2688>
100b3a2c4:     	ldr	x8, [x22]
100b3a2c8:     	subs	x8, x8, #0x1
100b3a2cc:     	str	x8, [x22]
100b3a2d0:     	b.eq	0x100b3a694 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x26a8>
100b3a2d4:     	cbnz	x20, 0x100b3a340 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2354>
100b3a2d8:     	b	0x100b3a6a8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x26bc>
100b3a2dc:     	str	xzr, [sp, #0x80]
100b3a2e0:     	mov	x26, #0x0               ; =0
100b3a2e4:     	mov	x22, #0x0               ; =0
100b3a2e8:     	mov	x25, #0x0               ; =0
100b3a2ec:     	mov	x28, #0x0               ; =0
100b3a2f0:     	mov	x21, #0x0               ; =0
100b3a2f4:     	mov	x20, x19
100b3a2f8:     	ldr	x8, [x19]
100b3a2fc:     	add	x8, x8, #0x1
100b3a300:     	str	x8, [x19]
100b3a304:     	ldr	x23, [sp, #0x88]
100b3a308:     	b	0x100b38ce8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xcfc>
100b3a30c:     	ldr	x8, [x21, #0x8]
100b3a310:     	ldr	x8, [x8, #0x30]
100b3a314:     	mov	x0, x21
100b3a318:     	blr	x8
100b3a31c:     	ldr	x8, [x22]
100b3a320:     	subs	x8, x8, #0x1
100b3a324:     	str	x8, [x22]
100b3a328:     	b.ne	0x100b39488 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x149c>
100b3a32c:     	ldr	x8, [x22, #0x8]
100b3a330:     	ldr	x8, [x8, #0x30]
100b3a334:     	mov	x0, x22
100b3a338:     	blr	x8
100b3a33c:     	cbz	x20, 0x100b3a360 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2374>
100b3a340:     	str	xzr, [sp, #0x80]
100b3a344:     	mov	x26, #0x0               ; =0
100b3a348:     	mov	x22, #0x0               ; =0
100b3a34c:     	mov	x25, #0x0               ; =0
100b3a350:     	mov	x28, #0x0               ; =0
100b3a354:     	mov	x21, #0x0               ; =0
100b3a358:     	ldr	x23, [sp, #0x88]
100b3a35c:     	b	0x100b38ce8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xcfc>
100b3a360:     	mov	x13, #0x0               ; =0
100b3a364:     	mov	x26, #0x0               ; =0
100b3a368:     	mov	x22, #0x0               ; =0
100b3a36c:     	mov	x12, #0x0               ; =0
100b3a370:     	mov	x27, #0x0               ; =0
100b3a374:     	mov	x28, #0x0               ; =0
100b3a378:     	ldr	x23, [sp, #0x88]
100b3a37c:     	b	0x100b39728 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x173c>
100b3a380:     	sub	x2, x29, #0x80
100b3a384:     	mov	x0, x23
100b3a388:     	bl	0x1024b3c10 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.3>
100b3a38c:     	ldur	x19, [x29, #-0x80]
100b3a390:     	b	0x100b389f0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xa04>
100b3a394:     	ldr	x8, [x20, #0x8]
100b3a398:     	ldr	x8, [x8, #0x30]
100b3a39c:     	mov	x0, x20
100b3a3a0:     	blr	x8
100b3a3a4:     	ldr	x8, [sp, #0x78]
100b3a3a8:     	ldr	x8, [x8]
100b3a3ac:     	cbnz	x8, 0x100b3988c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x18a0>
100b3a3b0:     	ldr	x0, [sp, #0x78]
100b3a3b4:     	ldr	x8, [x0, #0x8]
100b3a3b8:     	ldr	x8, [x8, #0x30]
100b3a3bc:     	blr	x8
100b3a3c0:     	ldr	x8, [x19]
100b3a3c4:     	cbnz	x8, 0x100b39894 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x18a8>
100b3a3c8:     	mov	x0, x19
100b3a3cc:     	ldr	x8, [x19, #0x8]
100b3a3d0:     	ldr	x8, [x8, #0x30]
100b3a3d4:     	blr	x8
100b3a3d8:     	mov	x0, x19
100b3a3dc:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b3a3e0:     	cmn	w0, #0x1
100b3a3e4:     	b.ne	0x100b398a4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x18b8>
100b3a3e8:     	mov	x13, #0x0               ; =0
100b3a3ec:     	mov	x26, #0x0               ; =0
100b3a3f0:     	mov	x22, #0x0               ; =0
100b3a3f4:     	mov	x12, #0x0               ; =0
100b3a3f8:     	ldr	x23, [sp, #0x88]
100b3a3fc:     	ldr	q0, [x23, #0x60]
100b3a400:     	stur	q0, [x29, #-0xc0]
100b3a404:     	ldr	x8, [x23, #0x70]
100b3a408:     	stur	x8, [x29, #-0xb0]
100b3a40c:     	stp	xzr, xzr, [x23, #0x68]
100b3a410:     	str	xzr, [x23, #0x60]
100b3a414:     	mov	w1, #0x120              ; =288
100b3a418:     	mov	x11, x19
100b3a41c:     	ldp	x24, x9, [sp, #0x70]
100b3a420:     	mov	x27, x28
100b3a424:     	mov	x28, x21
100b3a428:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b3a42c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100b3a430:     	ldr	x9, [sp, #0x88]
100b3a434:     	ldr	q0, [x9, #0x60]
100b3a438:     	stur	q0, [x29, #-0xc0]
100b3a43c:     	ldr	x8, [x9, #0x70]
100b3a440:     	stur	x8, [x29, #-0xb0]
100b3a444:     	stp	xzr, xzr, [x9, #0x68]
100b3a448:     	str	xzr, [x9, #0x60]
100b3a44c:     	ldr	x8, [x21]
100b3a450:     	subs	x8, x8, #0x1
100b3a454:     	str	x8, [x21]
100b3a458:     	b.ne	0x100b3a46c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2480>
100b3a45c:     	ldr	x8, [x21, #0x8]
100b3a460:     	ldr	x8, [x8, #0x30]
100b3a464:     	mov	x0, x21
100b3a468:     	blr	x8
100b3a46c:     	ldr	x8, [x20]
100b3a470:     	subs	x8, x8, #0x1
100b3a474:     	str	x8, [x20]
100b3a478:     	b.ne	0x100b3a4ec <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2500>
100b3a47c:     	ldr	x8, [x20, #0x8]
100b3a480:     	ldr	x8, [x8, #0x30]
100b3a484:     	mov	x0, x20
100b3a488:     	b	0x100b3a500 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2514>
100b3a48c:     	ldr	x8, [x20, #0x8]
100b3a490:     	ldr	x8, [x8, #0x30]
100b3a494:     	mov	x0, x20
100b3a498:     	blr	x8
100b3a49c:     	ldr	x8, [x25]
100b3a4a0:     	subs	x8, x8, #0x1
100b3a4a4:     	str	x8, [x25]
100b3a4a8:     	b.ne	0x100b3a294 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x22a8>
100b3a4ac:     	ldr	x8, [x25, #0x8]
100b3a4b0:     	ldr	x8, [x8, #0x30]
100b3a4b4:     	mov	x0, x25
100b3a4b8:     	blr	x8
100b3a4bc:     	cbnz	x22, 0x100b3a298 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x22ac>
100b3a4c0:     	ldr	x9, [sp, #0x88]
100b3a4c4:     	ldr	q0, [x9, #0x60]
100b3a4c8:     	stur	q0, [x29, #-0xc0]
100b3a4cc:     	ldr	x8, [x9, #0x70]
100b3a4d0:     	stur	x8, [x29, #-0xb0]
100b3a4d4:     	stp	xzr, xzr, [x9, #0x68]
100b3a4d8:     	str	xzr, [x9, #0x60]
100b3a4dc:     	ldr	x8, [x21]
100b3a4e0:     	subs	x8, x8, #0x1
100b3a4e4:     	str	x8, [x21]
100b3a4e8:     	b.eq	0x100b3a4f4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2508>
100b3a4ec:     	mov	w1, #0x10a              ; =266
100b3a4f0:     	b	0x100b3a6c8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x26dc>
100b3a4f4:     	ldr	x8, [x21, #0x8]
100b3a4f8:     	ldr	x8, [x8, #0x30]
100b3a4fc:     	mov	x0, x21
100b3a500:     	blr	x8
100b3a504:     	mov	w1, #0x10a              ; =266
100b3a508:     	b	0x100b3a6c8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x26dc>
100b3a50c:     	mov	x0, x28
100b3a510:     	bl	0x1024b3708 <_MAKE_UNPACK_ITERATOR>
100b3a514:     	cbz	x0, 0x100b3abb8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2bcc>
100b3a518:     	mov	x20, x0
100b3a51c:     	sub	x1, x29, #0xc0
100b3a520:     	ldr	x0, [sp, #0x88]
100b3a524:     	mov	x2, x20
100b3a528:     	mov	w3, #0x0                ; =0
100b3a52c:     	bl	0x100b3b044 <_UNPACK_NEXT>
100b3a530:     	mov	x25, x0
100b3a534:     	cbz	x0, 0x100b3abe4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2bf8>
100b3a538:     	sub	x1, x29, #0xc0
100b3a53c:     	ldr	x0, [sp, #0x88]
100b3a540:     	mov	x2, x20
100b3a544:     	mov	w3, #0x1                ; =1
100b3a548:     	bl	0x100b3b044 <_UNPACK_NEXT>
100b3a54c:     	mov	x22, x0
100b3a550:     	cbz	x0, 0x100b3abe8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2bfc>
100b3a554:     	sub	x1, x29, #0xc0
100b3a558:     	ldr	x0, [sp, #0x88]
100b3a55c:     	mov	x2, x20
100b3a560:     	bl	0x100b3b0ac <_UNPACK_ITERATOR_CHECK>
100b3a564:     	tbz	w0, #0x0, 0x100b3abe8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2bfc>
100b3a568:     	ldr	x8, [x20]
100b3a56c:     	subs	x8, x8, #0x1
100b3a570:     	str	x8, [x20]
100b3a574:     	b.eq	0x100b3aca8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2cbc>
100b3a578:     	ldr	x8, [x25]
100b3a57c:     	cbz	x8, 0x100b3acc0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2cd4>
100b3a580:     	ldr	x8, [x22]
100b3a584:     	cbz	x8, 0x100b3acd8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2cec>
100b3a588:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3a58c:     	ldr	x2, [x8, #0xdb8]
100b3a590:     	ldr	x0, [sp, #0x88]
100b3a594:     	ldr	x1, [sp, #0xa8]
100b3a598:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3a59c:     	cbz	x0, 0x100b3ad00 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2d14>
100b3a5a0:     	mov	x20, x0
100b3a5a4:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3a5a8:     	ldr	x3, [x3, #0x388]
100b3a5ac:     	ldr	x0, [sp, #0x88]
100b3a5b0:     	mov	x1, x20
100b3a5b4:     	mov	x2, x25
100b3a5b8:     	str	x3, [sp, #0x80]
100b3a5bc:     	bl	0x10240d60c <_BUILTIN_GETATTR>
100b3a5c0:     	mov	x26, x0
100b3a5c4:     	ldr	x8, [x20]
100b3a5c8:     	subs	x8, x8, #0x1
100b3a5cc:     	str	x8, [x20]
100b3a5d0:     	b.ne	0x100b3a5e4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x25f8>
100b3a5d4:     	ldr	x8, [x20, #0x8]
100b3a5d8:     	ldr	x8, [x8, #0x30]
100b3a5dc:     	mov	x0, x20
100b3a5e0:     	blr	x8
100b3a5e4:     	cbz	x26, 0x100b3ad0c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2d20>
100b3a5e8:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b3a5ec:     	ldr	x0, [x8, #0x80]
100b3a5f0:     	bl	0x100b3b238 <_LOOKUP_BUILTIN>
100b3a5f4:     	mov	x1, x0
100b3a5f8:     	mov	w8, #0x124              ; =292
100b3a5fc:     	ldr	x9, [sp, #0x70]
100b3a600:     	str	w8, [x9, #0x28]
100b3a604:     	ldr	x0, [sp, #0x88]
100b3a608:     	mov	x2, x26
100b3a60c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b3a610:     	cbz	x0, 0x100b3a64c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2660>
100b3a614:     	mov	x20, x0
100b3a618:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b3a61c:     	mov	x23, x0
100b3a620:     	ldr	x8, [x20]
100b3a624:     	subs	x8, x8, #0x1
100b3a628:     	str	x8, [x20]
100b3a62c:     	b.ne	0x100b3a640 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2654>
100b3a630:     	ldr	x8, [x20, #0x8]
100b3a634:     	ldr	x8, [x8, #0x30]
100b3a638:     	mov	x0, x20
100b3a63c:     	blr	x8
100b3a640:     	cbz	w23, 0x100b3ad48 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2d5c>
100b3a644:     	cmn	w23, #0x1
100b3a648:     	b.ne	0x100b3ae3c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2e50>
100b3a64c:     	mov	x13, #0x0               ; =0
100b3a650:     	ldr	x23, [sp, #0x88]
100b3a654:     	ldr	q0, [x23, #0x60]
100b3a658:     	stur	q0, [x29, #-0xc0]
100b3a65c:     	ldr	x8, [x23, #0x70]
100b3a660:     	stur	x8, [x29, #-0xb0]
100b3a664:     	stp	xzr, xzr, [x23, #0x68]
100b3a668:     	str	xzr, [x23, #0x60]
100b3a66c:     	mov	w1, #0x124              ; =292
100b3a670:     	b	0x100b3ad30 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2d44>
100b3a674:     	ldr	x8, [x21, #0x8]
100b3a678:     	ldr	x8, [x8, #0x30]
100b3a67c:     	mov	x0, x21
100b3a680:     	blr	x8
100b3a684:     	ldr	x8, [x22]
100b3a688:     	subs	x8, x8, #0x1
100b3a68c:     	str	x8, [x22]
100b3a690:     	b.ne	0x100b3a2d4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x22e8>
100b3a694:     	ldr	x8, [x22, #0x8]
100b3a698:     	ldr	x8, [x8, #0x30]
100b3a69c:     	mov	x0, x22
100b3a6a0:     	blr	x8
100b3a6a4:     	cbnz	x20, 0x100b3a340 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2354>
100b3a6a8:     	ldr	x9, [sp, #0x88]
100b3a6ac:     	ldr	q0, [x9, #0x60]
100b3a6b0:     	stur	q0, [x29, #-0xc0]
100b3a6b4:     	ldr	x8, [x9, #0x70]
100b3a6b8:     	stur	x8, [x29, #-0xb0]
100b3a6bc:     	stp	xzr, xzr, [x9, #0x68]
100b3a6c0:     	str	xzr, [x9, #0x60]
100b3a6c4:     	mov	w1, #0x109              ; =265
100b3a6c8:     	ldur	q0, [x29, #-0xc0]
100b3a6cc:     	stur	q0, [x29, #-0x80]
100b3a6d0:     	ldur	x8, [x29, #-0xb0]
100b3a6d4:     	stur	x8, [x29, #-0x70]
100b3a6d8:     	stp	xzr, xzr, [x29, #-0xb8]
100b3a6dc:     	stur	xzr, [x29, #-0xc0]
100b3a6e0:     	ldr	x8, [sp, #0x88]
100b3a6e4:     	ldr	x27, [x8, #0x140]
100b3a6e8:     	cbz	x27, 0x100b3a6f8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x270c>
100b3a6ec:     	ldr	x8, [x27]
100b3a6f0:     	add	x8, x8, #0x1
100b3a6f4:     	str	x8, [x27]
100b3a6f8:     	ldur	x20, [x29, #-0x70]
100b3a6fc:     	mov	x0, x24
100b3a700:     	bl	0x102443930 <_MAKE_TRACEBACK>
100b3a704:     	mov	x21, x0
100b3a708:     	cbz	x20, 0x100b3a728 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x273c>
100b3a70c:     	str	x20, [x21, #0x10]
100b3a710:     	ldr	x8, [x20]
100b3a714:     	cbnz	x8, 0x100b3a728 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x273c>
100b3a718:     	ldr	x8, [x20, #0x8]
100b3a71c:     	ldr	x8, [x8, #0x30]
100b3a720:     	mov	x0, x20
100b3a724:     	blr	x8
100b3a728:     	stur	x21, [x29, #-0x70]
100b3a72c:     	sub	x1, x29, #0x80
100b3a730:     	ldr	x20, [sp, #0x88]
100b3a734:     	mov	x0, x20
100b3a738:     	bl	0x100b320e4 <_PUBLISH_CURRENT_EXCEPTION>
100b3a73c:     	ldr	x8, [x20, #0x140]
100b3a740:     	ldr	x1, [x8, #0x8]
100b3a744:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3a748:     	ldr	x8, [x8, #0x1e8]
100b3a74c:     	ldr	x2, [x8]
100b3a750:     	mov	x0, x20
100b3a754:     	bl	0x100b32224 <_EXCEPTION_MATCH_BOOL>
100b3a758:     	ldr	x21, [x20, #0x140]
100b3a75c:     	cbz	w0, 0x100b3a7e8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x27fc>
100b3a760:     	ldr	x8, [x21]
100b3a764:     	add	x8, x8, #0x1
100b3a768:     	str	x8, [x21]
100b3a76c:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3a770:     	ldr	x2, [x8, #0xe98]
100b3a774:     	ldr	x0, [sp, #0x88]
100b3a778:     	ldr	x1, [sp, #0xa8]
100b3a77c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3a780:     	cbz	x0, 0x100b3a984 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2998>
100b3a784:     	mov	x22, x0
100b3a788:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3a78c:     	ldr	x20, [x8, #0xf28]
100b3a790:     	mov	x0, x21
100b3a794:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b3a798:     	cbz	x0, 0x100b3a8dc <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x28f0>
100b3a79c:     	mov	x25, x0
100b3a7a0:     	mov	w8, #0x10d              ; =269
100b3a7a4:     	str	w8, [x24, #0x28]
100b3a7a8:     	stp	x20, x0, [x29, #-0xa0]
100b3a7ac:     	sub	x2, x29, #0xa0
100b3a7b0:     	ldr	x0, [sp, #0x88]
100b3a7b4:     	mov	x1, x22
100b3a7b8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100b3a7bc:     	mov	x20, x0
100b3a7c0:     	ldr	x8, [x22]
100b3a7c4:     	subs	x8, x8, #0x1
100b3a7c8:     	str	x8, [x22]
100b3a7cc:     	b.eq	0x100b3a950 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2964>
100b3a7d0:     	ldr	x8, [x25]
100b3a7d4:     	subs	x8, x8, #0x1
100b3a7d8:     	str	x8, [x25]
100b3a7dc:     	b.eq	0x100b3a970 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2984>
100b3a7e0:     	cbnz	x20, 0x100b3aa84 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2a98>
100b3a7e4:     	b	0x100b3a984 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2998>
100b3a7e8:     	ldr	x1, [x21, #0x8]
100b3a7ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3a7f0:     	ldr	x8, [x8, #0xe0]
100b3a7f4:     	ldr	x2, [x8]
100b3a7f8:     	ldr	x0, [sp, #0x88]
100b3a7fc:     	bl	0x100b32224 <_EXCEPTION_MATCH_BOOL>
100b3a800:     	cbz	w0, 0x100b3a91c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2930>
100b3a804:     	ldr	x0, [sp, #0x88]
100b3a808:     	ldr	x21, [x0, #0x140]
100b3a80c:     	ldr	x8, [x21]
100b3a810:     	add	x8, x8, #0x1
100b3a814:     	str	x8, [x21]
100b3a818:     	ldr	x2, [x26, #0xec0]
100b3a81c:     	ldr	x1, [sp, #0xa8]
100b3a820:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3a824:     	cbz	x0, 0x100b3aad4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2ae8>
100b3a828:     	mov	x25, x0
100b3a82c:     	adrp	x26, 0x102613000 <_mod_consts+0x22d0>
100b3a830:     	add	x26, x26, #0xe00
100b3a834:     	ldr	x20, [x26, #0xc8]
100b3a838:     	mov	w0, #0x2                ; =2
100b3a83c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100b3a840:     	mov	x22, x0
100b3a844:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3a848:     	ldr	x2, [x2, #0x380]
100b3a84c:     	mov	x1, x20
100b3a850:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b3a854:     	ldr	x26, [x26]
100b3a858:     	mov	x0, x21
100b3a85c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100b3a860:     	cbz	x0, 0x100b3a9f0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2a04>
100b3a864:     	mov	x20, x0
100b3a868:     	mov	x0, x22
100b3a86c:     	mov	x1, x26
100b3a870:     	mov	x2, x20
100b3a874:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100b3a878:     	ldr	x8, [x20]
100b3a87c:     	subs	x8, x8, #0x1
100b3a880:     	str	x8, [x20]
100b3a884:     	b.ne	0x100b3a898 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x28ac>
100b3a888:     	ldr	x8, [x20, #0x8]
100b3a88c:     	ldr	x8, [x8, #0x30]
100b3a890:     	mov	x0, x20
100b3a894:     	blr	x8
100b3a898:     	mov	w8, #0x10f              ; =271
100b3a89c:     	str	w8, [x24, #0x28]
100b3a8a0:     	ldr	x0, [sp, #0x88]
100b3a8a4:     	mov	x1, x25
100b3a8a8:     	mov	x2, x22
100b3a8ac:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100b3a8b0:     	mov	x20, x0
100b3a8b4:     	ldr	x8, [x25]
100b3a8b8:     	subs	x8, x8, #0x1
100b3a8bc:     	str	x8, [x25]
100b3a8c0:     	b.eq	0x100b3aa50 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2a64>
100b3a8c4:     	ldr	x8, [x22]
100b3a8c8:     	subs	x8, x8, #0x1
100b3a8cc:     	str	x8, [x22]
100b3a8d0:     	b.eq	0x100b3aa70 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2a84>
100b3a8d4:     	cbnz	x20, 0x100b3aa84 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2a98>
100b3a8d8:     	b	0x100b3aad4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2ae8>
100b3a8dc:     	ldr	x9, [sp, #0x88]
100b3a8e0:     	ldr	q0, [x9, #0x60]
100b3a8e4:     	stur	q0, [x29, #-0xc0]
100b3a8e8:     	ldr	x8, [x9, #0x70]
100b3a8ec:     	stur	x8, [x29, #-0xb0]
100b3a8f0:     	stp	xzr, xzr, [x9, #0x68]
100b3a8f4:     	str	xzr, [x9, #0x60]
100b3a8f8:     	ldr	x8, [x22]
100b3a8fc:     	subs	x8, x8, #0x1
100b3a900:     	str	x8, [x22]
100b3a904:     	b.ne	0x100b3a9a0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x29b4>
100b3a908:     	ldr	x8, [x22, #0x8]
100b3a90c:     	ldr	x8, [x8, #0x30]
100b3a910:     	mov	x0, x22
100b3a914:     	blr	x8
100b3a918:     	b	0x100b3a9a0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x29b4>
100b3a91c:     	sub	x1, x29, #0xc0
100b3a920:     	ldr	x0, [sp, #0x88]
100b3a924:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100b3a928:     	tbz	w0, #0x0, 0x100b3af78 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2f8c>
100b3a92c:     	mov	w20, #0x0               ; =0
100b3a930:     	ldur	x8, [x29, #-0xb0]
100b3a934:     	cbz	x8, 0x100b3ab3c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2b50>
100b3a938:     	ldr	x9, [x8, #0x18]
100b3a93c:     	cmp	x9, x24
100b3a940:     	b.ne	0x100b3ab3c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2b50>
100b3a944:     	ldr	w8, [x8, #0x24]
100b3a948:     	str	w8, [x24, #0x28]
100b3a94c:     	b	0x100b3ab3c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2b50>
100b3a950:     	ldr	x8, [x22, #0x8]
100b3a954:     	ldr	x8, [x8, #0x30]
100b3a958:     	mov	x0, x22
100b3a95c:     	blr	x8
100b3a960:     	ldr	x8, [x25]
100b3a964:     	subs	x8, x8, #0x1
100b3a968:     	str	x8, [x25]
100b3a96c:     	b.ne	0x100b3a7e0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x27f4>
100b3a970:     	ldr	x8, [x25, #0x8]
100b3a974:     	ldr	x8, [x8, #0x30]
100b3a978:     	mov	x0, x25
100b3a97c:     	blr	x8
100b3a980:     	cbnz	x20, 0x100b3aa84 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2a98>
100b3a984:     	ldr	x9, [sp, #0x88]
100b3a988:     	ldr	q0, [x9, #0x60]
100b3a98c:     	stur	q0, [x29, #-0xc0]
100b3a990:     	ldr	x8, [x9, #0x70]
100b3a994:     	stur	x8, [x29, #-0xb0]
100b3a998:     	stp	xzr, xzr, [x9, #0x68]
100b3a99c:     	str	xzr, [x9, #0x60]
100b3a9a0:     	ldur	q0, [x29, #-0xc0]
100b3a9a4:     	stur	q0, [x29, #-0xa0]
100b3a9a8:     	ldur	x8, [x29, #-0xb0]
100b3a9ac:     	stur	x8, [x29, #-0x90]
100b3a9b0:     	stp	xzr, xzr, [x29, #-0xb8]
100b3a9b4:     	stur	xzr, [x29, #-0xc0]
100b3a9b8:     	ldr	x8, [x21]
100b3a9bc:     	subs	x8, x8, #0x1
100b3a9c0:     	str	x8, [x21]
100b3a9c4:     	b.ne	0x100b3a9d8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x29ec>
100b3a9c8:     	ldr	x8, [x21, #0x8]
100b3a9cc:     	ldr	x8, [x8, #0x30]
100b3a9d0:     	mov	x0, x21
100b3a9d4:     	blr	x8
100b3a9d8:     	ldur	q0, [x29, #-0xa0]
100b3a9dc:     	stur	q0, [x29, #-0xc0]
100b3a9e0:     	ldur	x8, [x29, #-0x90]
100b3a9e4:     	stur	x8, [x29, #-0xb0]
100b3a9e8:     	mov	w20, #0x10d             ; =269
100b3a9ec:     	b	0x100b3ab3c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2b50>
100b3a9f0:     	ldr	x9, [sp, #0x88]
100b3a9f4:     	ldr	q0, [x9, #0x60]
100b3a9f8:     	stur	q0, [x29, #-0xc0]
100b3a9fc:     	ldr	x8, [x9, #0x70]
100b3aa00:     	stur	x8, [x29, #-0xb0]
100b3aa04:     	stp	xzr, xzr, [x9, #0x68]
100b3aa08:     	str	xzr, [x9, #0x60]
100b3aa0c:     	ldr	x8, [x25]
100b3aa10:     	subs	x8, x8, #0x1
100b3aa14:     	str	x8, [x25]
100b3aa18:     	b.ne	0x100b3aa2c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2a40>
100b3aa1c:     	ldr	x8, [x25, #0x8]
100b3aa20:     	ldr	x8, [x8, #0x30]
100b3aa24:     	mov	x0, x25
100b3aa28:     	blr	x8
100b3aa2c:     	ldr	x8, [x22]
100b3aa30:     	subs	x8, x8, #0x1
100b3aa34:     	str	x8, [x22]
100b3aa38:     	b.ne	0x100b3aaf0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2b04>
100b3aa3c:     	ldr	x8, [x22, #0x8]
100b3aa40:     	ldr	x8, [x8, #0x30]
100b3aa44:     	mov	x0, x22
100b3aa48:     	blr	x8
100b3aa4c:     	b	0x100b3aaf0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2b04>
100b3aa50:     	ldr	x8, [x25, #0x8]
100b3aa54:     	ldr	x8, [x8, #0x30]
100b3aa58:     	mov	x0, x25
100b3aa5c:     	blr	x8
100b3aa60:     	ldr	x8, [x22]
100b3aa64:     	subs	x8, x8, #0x1
100b3aa68:     	str	x8, [x22]
100b3aa6c:     	b.ne	0x100b3a8d4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x28e8>
100b3aa70:     	ldr	x8, [x22, #0x8]
100b3aa74:     	ldr	x8, [x8, #0x30]
100b3aa78:     	mov	x0, x22
100b3aa7c:     	blr	x8
100b3aa80:     	cbz	x20, 0x100b3aad4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2ae8>
100b3aa84:     	ldr	x8, [x21]
100b3aa88:     	subs	x8, x8, #0x1
100b3aa8c:     	str	x8, [x21]
100b3aa90:     	b.ne	0x100b3aaa4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2ab8>
100b3aa94:     	ldr	x8, [x21, #0x8]
100b3aa98:     	ldr	x8, [x8, #0x30]
100b3aa9c:     	mov	x0, x21
100b3aaa0:     	blr	x8
100b3aaa4:     	ldr	x8, [sp, #0x88]
100b3aaa8:     	ldr	x0, [x8, #0x140]
100b3aaac:     	str	x27, [x8, #0x140]
100b3aab0:     	cbz	x0, 0x100b3a340 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2354>
100b3aab4:     	ldr	x8, [x0]
100b3aab8:     	subs	x8, x8, #0x1
100b3aabc:     	str	x8, [x0]
100b3aac0:     	b.ne	0x100b3a340 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2354>
100b3aac4:     	ldr	x8, [x0, #0x8]
100b3aac8:     	ldr	x8, [x8, #0x30]
100b3aacc:     	blr	x8
100b3aad0:     	b	0x100b3a340 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2354>
100b3aad4:     	ldr	x9, [sp, #0x88]
100b3aad8:     	ldr	q0, [x9, #0x60]
100b3aadc:     	stur	q0, [x29, #-0xc0]
100b3aae0:     	ldr	x8, [x9, #0x70]
100b3aae4:     	stur	x8, [x29, #-0xb0]
100b3aae8:     	stp	xzr, xzr, [x9, #0x68]
100b3aaec:     	str	xzr, [x9, #0x60]
100b3aaf0:     	ldur	q0, [x29, #-0xc0]
100b3aaf4:     	stur	q0, [x29, #-0xa0]
100b3aaf8:     	ldur	x8, [x29, #-0xb0]
100b3aafc:     	stur	x8, [x29, #-0x90]
100b3ab00:     	stp	xzr, xzr, [x29, #-0xb8]
100b3ab04:     	stur	xzr, [x29, #-0xc0]
100b3ab08:     	ldr	x8, [x21]
100b3ab0c:     	subs	x8, x8, #0x1
100b3ab10:     	str	x8, [x21]
100b3ab14:     	b.ne	0x100b3ab28 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2b3c>
100b3ab18:     	ldr	x8, [x21, #0x8]
100b3ab1c:     	ldr	x8, [x8, #0x30]
100b3ab20:     	mov	x0, x21
100b3ab24:     	blr	x8
100b3ab28:     	ldur	q0, [x29, #-0xa0]
100b3ab2c:     	stur	q0, [x29, #-0xc0]
100b3ab30:     	ldur	x8, [x29, #-0x90]
100b3ab34:     	stur	x8, [x29, #-0xb0]
100b3ab38:     	mov	w20, #0x10f             ; =271
100b3ab3c:     	ldur	q0, [x29, #-0xc0]
100b3ab40:     	str	q0, [sp, #0xd0]
100b3ab44:     	ldur	x8, [x29, #-0xb0]
100b3ab48:     	str	x8, [sp, #0xe0]
100b3ab4c:     	stp	xzr, xzr, [x29, #-0xb8]
100b3ab50:     	stur	xzr, [x29, #-0xc0]
100b3ab54:     	ldr	x8, [sp, #0x88]
100b3ab58:     	ldr	x0, [x8, #0x140]
100b3ab5c:     	str	x27, [x8, #0x140]
100b3ab60:     	cbz	x0, 0x100b3ab80 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2b94>
100b3ab64:     	ldr	x8, [x0]
100b3ab68:     	subs	x8, x8, #0x1
100b3ab6c:     	str	x8, [x0]
100b3ab70:     	b.ne	0x100b3ab80 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2b94>
100b3ab74:     	ldr	x8, [x0, #0x8]
100b3ab78:     	ldr	x8, [x8, #0x30]
100b3ab7c:     	blr	x8
100b3ab80:     	mov	x13, #0x0               ; =0
100b3ab84:     	mov	x26, #0x0               ; =0
100b3ab88:     	mov	x22, #0x0               ; =0
100b3ab8c:     	mov	x12, #0x0               ; =0
100b3ab90:     	mov	x27, #0x0               ; =0
100b3ab94:     	mov	x28, #0x0               ; =0
100b3ab98:     	ldr	q0, [sp, #0xd0]
100b3ab9c:     	stur	q0, [x29, #-0xc0]
100b3aba0:     	ldr	x8, [sp, #0xe0]
100b3aba4:     	stur	x8, [x29, #-0xb0]
100b3aba8:     	mov	x11, x19
100b3abac:     	ldr	x9, [sp, #0x78]
100b3abb0:     	mov	x1, x20
100b3abb4:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b3abb8:     	ldr	x9, [sp, #0x88]
100b3abbc:     	ldr	q0, [x9, #0x60]
100b3abc0:     	stur	q0, [x29, #-0xc0]
100b3abc4:     	ldr	x8, [x9, #0x70]
100b3abc8:     	stur	x8, [x29, #-0xb0]
100b3abcc:     	stp	xzr, xzr, [x9, #0x68]
100b3abd0:     	str	xzr, [x9, #0x60]
100b3abd4:     	stur	x8, [x29, #-0x90]
100b3abd8:     	ldur	q0, [x29, #-0xc0]
100b3abdc:     	stur	q0, [x29, #-0xa0]
100b3abe0:     	b	0x100b3ac80 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2c94>
100b3abe4:     	mov	x22, #0x0               ; =0
100b3abe8:     	ldur	q0, [x29, #-0xc0]
100b3abec:     	stur	q0, [x29, #-0x80]
100b3abf0:     	ldur	x8, [x29, #-0xb0]
100b3abf4:     	stur	x8, [x29, #-0x70]
100b3abf8:     	stp	xzr, xzr, [x29, #-0xb8]
100b3abfc:     	stur	xzr, [x29, #-0xc0]
100b3ac00:     	ldr	x8, [x20]
100b3ac04:     	subs	x8, x8, #0x1
100b3ac08:     	str	x8, [x20]
100b3ac0c:     	b.ne	0x100b3ac20 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2c34>
100b3ac10:     	ldr	x8, [x20, #0x8]
100b3ac14:     	ldr	x8, [x8, #0x30]
100b3ac18:     	mov	x0, x20
100b3ac1c:     	blr	x8
100b3ac20:     	ldur	q0, [x29, #-0x80]
100b3ac24:     	stur	q0, [x29, #-0xa0]
100b3ac28:     	ldur	x8, [x29, #-0x70]
100b3ac2c:     	stur	x8, [x29, #-0x90]
100b3ac30:     	stp	xzr, xzr, [x29, #-0xb8]
100b3ac34:     	stur	xzr, [x29, #-0xc0]
100b3ac38:     	cbz	x25, 0x100b3ac5c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2c70>
100b3ac3c:     	ldr	x8, [x25]
100b3ac40:     	subs	x8, x8, #0x1
100b3ac44:     	str	x8, [x25]
100b3ac48:     	b.ne	0x100b3ac5c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2c70>
100b3ac4c:     	ldr	x8, [x25, #0x8]
100b3ac50:     	ldr	x8, [x8, #0x30]
100b3ac54:     	mov	x0, x25
100b3ac58:     	blr	x8
100b3ac5c:     	cbz	x22, 0x100b3ac80 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2c94>
100b3ac60:     	ldr	x8, [x22]
100b3ac64:     	subs	x8, x8, #0x1
100b3ac68:     	str	x8, [x22]
100b3ac6c:     	b.ne	0x100b3ac80 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2c94>
100b3ac70:     	ldr	x8, [x22, #0x8]
100b3ac74:     	ldr	x8, [x8, #0x30]
100b3ac78:     	mov	x0, x22
100b3ac7c:     	blr	x8
100b3ac80:     	mov	x13, #0x0               ; =0
100b3ac84:     	mov	x26, #0x0               ; =0
100b3ac88:     	mov	x22, #0x0               ; =0
100b3ac8c:     	mov	x12, #0x0               ; =0
100b3ac90:     	ldur	q0, [x29, #-0xa0]
100b3ac94:     	stur	q0, [x29, #-0xc0]
100b3ac98:     	ldur	x8, [x29, #-0x90]
100b3ac9c:     	stur	x8, [x29, #-0xb0]
100b3aca0:     	mov	w1, #0x122              ; =290
100b3aca4:     	b	0x100b3a418 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x242c>
100b3aca8:     	ldr	x8, [x20, #0x8]
100b3acac:     	ldr	x8, [x8, #0x30]
100b3acb0:     	mov	x0, x20
100b3acb4:     	blr	x8
100b3acb8:     	ldr	x8, [x25]
100b3acbc:     	cbnz	x8, 0x100b3a580 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2594>
100b3acc0:     	mov	x0, x25
100b3acc4:     	ldr	x8, [x25, #0x8]
100b3acc8:     	ldr	x8, [x8, #0x30]
100b3accc:     	blr	x8
100b3acd0:     	ldr	x8, [x22]
100b3acd4:     	cbnz	x8, 0x100b3a588 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x259c>
100b3acd8:     	mov	x0, x22
100b3acdc:     	ldr	x8, [x22, #0x8]
100b3ace0:     	ldr	x8, [x8, #0x30]
100b3ace4:     	blr	x8
100b3ace8:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3acec:     	ldr	x2, [x8, #0xdb8]
100b3acf0:     	ldr	x0, [sp, #0x88]
100b3acf4:     	ldr	x1, [sp, #0xa8]
100b3acf8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3acfc:     	cbnz	x0, 0x100b3a5a0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x25b4>
100b3ad00:     	mov	x13, #0x0               ; =0
100b3ad04:     	mov	x26, #0x0               ; =0
100b3ad08:     	b	0x100b3ad10 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2d24>
100b3ad0c:     	mov	x13, #0x0               ; =0
100b3ad10:     	ldr	x23, [sp, #0x88]
100b3ad14:     	ldr	q0, [x23, #0x60]
100b3ad18:     	stur	q0, [x29, #-0xc0]
100b3ad1c:     	ldr	x8, [x23, #0x70]
100b3ad20:     	stur	x8, [x29, #-0xb0]
100b3ad24:     	stp	xzr, xzr, [x23, #0x68]
100b3ad28:     	str	xzr, [x23, #0x60]
100b3ad2c:     	mov	w1, #0x123              ; =291
100b3ad30:     	mov	x11, x19
100b3ad34:     	ldp	x24, x9, [sp, #0x70]
100b3ad38:     	mov	x27, x28
100b3ad3c:     	mov	x28, x21
100b3ad40:     	mov	x12, x25
100b3ad44:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b3ad48:     	adrp	x8, 0x102613000 <_mod_consts+0x22d0>
100b3ad4c:     	ldr	x2, [x8, #0xe98]
100b3ad50:     	ldr	x0, [sp, #0x88]
100b3ad54:     	ldr	x1, [sp, #0xa8]
100b3ad58:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100b3ad5c:     	cbz	x0, 0x100b3aff4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x3008>
100b3ad60:     	mov	x24, x0
100b3ad64:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b3ad68:     	add	x8, x8, #0x88
100b3ad6c:     	ldp	x9, x27, [x8]
100b3ad70:     	str	x9, [sp, #0x80]
100b3ad74:     	ldr	x23, [sp, #0x88]
100b3ad78:     	mov	x0, x23
100b3ad7c:     	mov	w1, #0x2                ; =2
100b3ad80:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100b3ad84:     	mov	x20, x0
100b3ad88:     	ldr	x8, [x27]
100b3ad8c:     	add	x8, x8, #0x1
100b3ad90:     	str	x8, [x27]
100b3ad94:     	str	x27, [x0, #0x18]
100b3ad98:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100b3ad9c:     	add	x27, x27, #0xf78
100b3ada0:     	ldr	x2, [x27, #0x48]
100b3ada4:     	mov	x0, x23
100b3ada8:     	mov	x1, x25
100b3adac:     	bl	0x10241882c <_BUILTIN_FORMAT>
100b3adb0:     	cbz	x0, 0x100b3af14 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2f28>
100b3adb4:     	str	x0, [x20, #0x20]
100b3adb8:     	ldr	x0, [x27, #0x48]
100b3adbc:     	mov	x1, x20
100b3adc0:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100b3adc4:     	mov	x23, x0
100b3adc8:     	ldr	x8, [x20]
100b3adcc:     	subs	x8, x8, #0x1
100b3add0:     	str	x8, [x20]
100b3add4:     	b.ne	0x100b3ade8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2dfc>
100b3add8:     	ldr	x8, [x20, #0x8]
100b3addc:     	ldr	x8, [x8, #0x30]
100b3ade0:     	mov	x0, x20
100b3ade4:     	blr	x8
100b3ade8:     	mov	w8, #0x125              ; =293
100b3adec:     	ldr	x9, [sp, #0x70]
100b3adf0:     	str	w8, [x9, #0x28]
100b3adf4:     	ldp	x8, x0, [sp, #0x80]
100b3adf8:     	stp	x8, x23, [x29, #-0x80]
100b3adfc:     	sub	x2, x29, #0x80
100b3ae00:     	mov	x1, x24
100b3ae04:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100b3ae08:     	mov	x20, x0
100b3ae0c:     	ldr	x8, [x24]
100b3ae10:     	subs	x8, x8, #0x1
100b3ae14:     	str	x8, [x24]
100b3ae18:     	b.eq	0x100b3afc0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2fd4>
100b3ae1c:     	ldr	x8, [x23]
100b3ae20:     	subs	x8, x8, #0x1
100b3ae24:     	str	x8, [x23]
100b3ae28:     	b.eq	0x100b3afe0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2ff4>
100b3ae2c:     	cbz	x20, 0x100b3aff4 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x3008>
100b3ae30:     	str	xzr, [sp, #0x80]
100b3ae34:     	ldr	x23, [sp, #0x88]
100b3ae38:     	b	0x100b38ce8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xcfc>
100b3ae3c:     	mov	x0, x22
100b3ae40:     	bl	0x100b2e748 <_CHECK_IF_TRUE>
100b3ae44:     	cbz	w0, 0x100b3ae78 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2e8c>
100b3ae48:     	cmn	w0, #0x1
100b3ae4c:     	b.ne	0x100b3aeb8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2ecc>
100b3ae50:     	mov	x13, #0x0               ; =0
100b3ae54:     	ldr	x23, [sp, #0x88]
100b3ae58:     	ldr	q0, [x23, #0x60]
100b3ae5c:     	stur	q0, [x29, #-0xc0]
100b3ae60:     	ldr	x8, [x23, #0x70]
100b3ae64:     	stur	x8, [x29, #-0xb0]
100b3ae68:     	stp	xzr, xzr, [x23, #0x68]
100b3ae6c:     	str	xzr, [x23, #0x60]
100b3ae70:     	mov	w1, #0x126              ; =294
100b3ae74:     	b	0x100b3ad30 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2d44>
100b3ae78:     	str	xzr, [sp, #0x80]
100b3ae7c:     	mov	w8, #0x12a              ; =298
100b3ae80:     	ldr	x9, [sp, #0x70]
100b3ae84:     	str	w8, [x9, #0x28]
100b3ae88:     	ldr	x8, [sp, #0x78]
100b3ae8c:     	stp	x8, x26, [x29, #-0x80]
100b3ae90:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b3ae94:     	ldr	x2, [x8, #0xa0]
100b3ae98:     	sub	x3, x29, #0x80
100b3ae9c:     	ldr	x0, [sp, #0x88]
100b3aea0:     	ldr	x1, [sp, #0xa8]
100b3aea4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100b3aea8:     	cbz	x0, 0x100b3af88 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2f9c>
100b3aeac:     	mov	x20, x0
100b3aeb0:     	ldr	x23, [sp, #0x88]
100b3aeb4:     	b	0x100b38ce8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xcfc>
100b3aeb8:     	mov	w8, #0x127              ; =295
100b3aebc:     	ldr	x9, [sp, #0x70]
100b3aec0:     	str	w8, [x9, #0x28]
100b3aec4:     	ldp	x0, x9, [sp, #0x88]
100b3aec8:     	ldr	x8, [sp, #0x78]
100b3aecc:     	stp	x9, x8, [x29, #-0x80]
100b3aed0:     	adrp	x8, 0x102614000 <__MergedGlobals.80+0x360>
100b3aed4:     	ldr	x2, [x8, #0x98]
100b3aed8:     	sub	x3, x29, #0x80
100b3aedc:     	ldr	x1, [sp, #0xa8]
100b3aee0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100b3aee4:     	cbz	x0, 0x100b3b01c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x3030>
100b3aee8:     	mov	x20, x0
100b3aeec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100b3aef0:     	ldr	x8, [x8, #0x388]
100b3aef4:     	cmp	x0, x8
100b3aef8:     	b.eq	0x100b3ae7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2e90>
100b3aefc:     	ldr	x8, [x20]
100b3af00:     	add	x8, x8, #0x1
100b3af04:     	str	x8, [x20]
100b3af08:     	str	x20, [sp, #0x80]
100b3af0c:     	ldr	x23, [sp, #0x88]
100b3af10:     	b	0x100b38ce8 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0xcfc>
100b3af14:     	ldr	x9, [sp, #0x88]
100b3af18:     	ldr	q0, [x9, #0x60]
100b3af1c:     	stur	q0, [x29, #-0xc0]
100b3af20:     	ldr	x8, [x9, #0x70]
100b3af24:     	stur	x8, [x29, #-0xb0]
100b3af28:     	stp	xzr, xzr, [x9, #0x68]
100b3af2c:     	str	xzr, [x9, #0x60]
100b3af30:     	ldr	x8, [x24]
100b3af34:     	subs	x8, x8, #0x1
100b3af38:     	str	x8, [x24]
100b3af3c:     	b.ne	0x100b3af50 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2f64>
100b3af40:     	ldr	x8, [x24, #0x8]
100b3af44:     	ldr	x8, [x8, #0x30]
100b3af48:     	mov	x0, x24
100b3af4c:     	blr	x8
100b3af50:     	ldr	x8, [x20]
100b3af54:     	subs	x8, x8, #0x1
100b3af58:     	str	x8, [x20]
100b3af5c:     	b.ne	0x100b3af70 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2f84>
100b3af60:     	ldr	x8, [x20, #0x8]
100b3af64:     	ldr	x8, [x8, #0x30]
100b3af68:     	mov	x0, x20
100b3af6c:     	blr	x8
100b3af70:     	mov	x13, #0x0               ; =0
100b3af74:     	b	0x100b3b014 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x3028>
100b3af78:     	mov	w20, #0x108             ; =264
100b3af7c:     	ldur	x8, [x29, #-0xb0]
100b3af80:     	cbnz	x8, 0x100b3a938 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x294c>
100b3af84:     	b	0x100b3ab3c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2b50>
100b3af88:     	ldp	x13, x23, [sp, #0x80]
100b3af8c:     	ldr	q0, [x23, #0x60]
100b3af90:     	stur	q0, [x29, #-0xc0]
100b3af94:     	ldr	x8, [x23, #0x70]
100b3af98:     	stur	x8, [x29, #-0xb0]
100b3af9c:     	stp	xzr, xzr, [x23, #0x68]
100b3afa0:     	str	xzr, [x23, #0x60]
100b3afa4:     	mov	w1, #0x12a              ; =298
100b3afa8:     	mov	x11, x19
100b3afac:     	ldp	x24, x9, [sp, #0x70]
100b3afb0:     	mov	x27, x28
100b3afb4:     	mov	x28, x21
100b3afb8:     	mov	x12, x25
100b3afbc:     	b	0x100b39c7c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x1c90>
100b3afc0:     	ldr	x8, [x24, #0x8]
100b3afc4:     	ldr	x8, [x8, #0x30]
100b3afc8:     	mov	x0, x24
100b3afcc:     	blr	x8
100b3afd0:     	ldr	x8, [x23]
100b3afd4:     	subs	x8, x8, #0x1
100b3afd8:     	str	x8, [x23]
100b3afdc:     	b.ne	0x100b3ae2c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2e40>
100b3afe0:     	ldr	x8, [x23, #0x8]
100b3afe4:     	ldr	x8, [x8, #0x30]
100b3afe8:     	mov	x0, x23
100b3afec:     	blr	x8
100b3aff0:     	cbnz	x20, 0x100b3ae30 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2e44>
100b3aff4:     	mov	x13, #0x0               ; =0
100b3aff8:     	ldr	x23, [sp, #0x88]
100b3affc:     	ldr	q0, [x23, #0x60]
100b3b000:     	stur	q0, [x29, #-0xc0]
100b3b004:     	ldr	x8, [x23, #0x70]
100b3b008:     	stur	x8, [x29, #-0xb0]
100b3b00c:     	stp	xzr, xzr, [x23, #0x68]
100b3b010:     	str	xzr, [x23, #0x60]
100b3b014:     	mov	w1, #0x125              ; =293
100b3b018:     	b	0x100b3ad30 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2d44>
100b3b01c:     	mov	x13, #0x0               ; =0
100b3b020:     	ldr	x23, [sp, #0x88]
100b3b024:     	ldr	q0, [x23, #0x60]
100b3b028:     	stur	q0, [x29, #-0xc0]
100b3b02c:     	ldr	x8, [x23, #0x70]
100b3b030:     	stur	x8, [x29, #-0xb0]
100b3b034:     	stp	xzr, xzr, [x23, #0x68]
100b3b038:     	str	xzr, [x23, #0x60]
100b3b03c:     	mov	w1, #0x127              ; =295
100b3b040:     	b	0x100b3ad30 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post+0x2d44>

00000001024b3b24 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.1>:
1024b3b24:     	sub	sp, sp, #0x40
1024b3b28:     	stp	x22, x21, [sp, #0x10]
1024b3b2c:     	stp	x20, x19, [sp, #0x20]
1024b3b30:     	stp	x29, x30, [sp, #0x30]
1024b3b34:     	add	x29, sp, #0x30
1024b3b38:     	bl	0x100b3b3e4 <_OUTLINED_FUNCTION_2>
1024b3b3c:     	cbz	x0, 0x1024b3b58 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.1+0x34>
1024b3b40:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b3b44:     	ldr	x8, [x8, #0x198]
1024b3b48:     	ldr	x1, [x8]
1024b3b4c:     	bl	0x100b3b2d4 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024b3b50:     	cbz	w0, 0x1024b3b8c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.1+0x68>
1024b3b54:     	bl	0x100b3b41c <_OUTLINED_FUNCTION_5>
1024b3b58:     	mov	w8, #0x1                ; =1
1024b3b5c:     	mov	w9, #0x2                ; =2
1024b3b60:     	stp	x9, x8, [sp]
1024b3b64:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024b3b68:     	add	x0, x0, #0xa98
1024b3b6c:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024b3b70:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b3b74:     	ldr	x8, [x8, #0x1e8]
1024b3b78:     	ldr	x8, [x8]
1024b3b7c:     	bl	0x100b3b3fc <_OUTLINED_FUNCTION_3>
1024b3b80:     	stp	x8, x0, [x20]
1024b3b84:     	str	xzr, [x20, #0x10]
1024b3b88:     	b	0x1024b3b90 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.1+0x6c>
1024b3b8c:     	bl	0x100b3b3c8 <_OUTLINED_FUNCTION_1>
1024b3b90:     	str	xzr, [x19]
1024b3b94:     	ldp	x29, x30, [sp, #0x30]
1024b3b98:     	b	0x100b3b3b8 <_OUTLINED_FUNCTION_0>

00000001024b3b9c <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.2>:
1024b3b9c:     	sub	sp, sp, #0x40
1024b3ba0:     	stp	x22, x21, [sp, #0x10]
1024b3ba4:     	stp	x20, x19, [sp, #0x20]
1024b3ba8:     	stp	x29, x30, [sp, #0x30]
1024b3bac:     	add	x29, sp, #0x30
1024b3bb0:     	bl	0x100b3b3e4 <_OUTLINED_FUNCTION_2>
1024b3bb4:     	cbz	x0, 0x1024b3bd0 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.2+0x34>
1024b3bb8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b3bbc:     	ldr	x8, [x8, #0x198]
1024b3bc0:     	ldr	x1, [x8]
1024b3bc4:     	bl	0x100b3b2d4 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024b3bc8:     	cbz	w0, 0x1024b3c00 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.2+0x64>
1024b3bcc:     	bl	0x100b3b41c <_OUTLINED_FUNCTION_5>
1024b3bd0:     	mov	w8, #0x2                ; =2
1024b3bd4:     	stp	x8, xzr, [sp]
1024b3bd8:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024b3bdc:     	add	x0, x0, #0xa98
1024b3be0:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024b3be4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b3be8:     	ldr	x8, [x8, #0x1e8]
1024b3bec:     	ldr	x8, [x8]
1024b3bf0:     	bl	0x100b3b3fc <_OUTLINED_FUNCTION_3>
1024b3bf4:     	stp	x8, x0, [x20]
1024b3bf8:     	str	xzr, [x20, #0x10]
1024b3bfc:     	b	0x1024b3c04 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.2+0x68>
1024b3c00:     	bl	0x100b3b3c8 <_OUTLINED_FUNCTION_1>
1024b3c04:     	str	xzr, [x19]
1024b3c08:     	ldp	x29, x30, [sp, #0x30]
1024b3c0c:     	b	0x100b3b3b8 <_OUTLINED_FUNCTION_0>

00000001024b3c10 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.3>:
1024b3c10:     	sub	sp, sp, #0x40
1024b3c14:     	stp	x22, x21, [sp, #0x10]
1024b3c18:     	stp	x20, x19, [sp, #0x20]
1024b3c1c:     	stp	x29, x30, [sp, #0x30]
1024b3c20:     	add	x29, sp, #0x30
1024b3c24:     	bl	0x100b3b3e4 <_OUTLINED_FUNCTION_2>
1024b3c28:     	cbz	x0, 0x1024b3c44 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.3+0x34>
1024b3c2c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b3c30:     	ldr	x8, [x8, #0x198]
1024b3c34:     	ldr	x1, [x8]
1024b3c38:     	bl	0x100b3b2d4 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024b3c3c:     	cbz	w0, 0x1024b3c74 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.3+0x64>
1024b3c40:     	bl	0x100b3b41c <_OUTLINED_FUNCTION_5>
1024b3c44:     	mov	w8, #0x2                ; =2
1024b3c48:     	stp	x8, xzr, [sp]
1024b3c4c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024b3c50:     	add	x0, x0, #0xa98
1024b3c54:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024b3c58:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b3c5c:     	ldr	x8, [x8, #0x1e8]
1024b3c60:     	ldr	x8, [x8]
1024b3c64:     	bl	0x100b3b3fc <_OUTLINED_FUNCTION_3>
1024b3c68:     	stp	x8, x0, [x20]
1024b3c6c:     	str	xzr, [x20, #0x10]
1024b3c70:     	b	0x1024b3c78 <_impl_backend$services$dreamina_route_service$$$function__15_handle_post.cold.3+0x68>
1024b3c74:     	bl	0x100b3b3c8 <_OUTLINED_FUNCTION_1>
1024b3c78:     	str	xzr, [x19]
1024b3c7c:     	ldp	x29, x30, [sp, #0x30]
1024b3c80:     	b	0x100b3b3b8 <_OUTLINED_FUNCTION_0>

