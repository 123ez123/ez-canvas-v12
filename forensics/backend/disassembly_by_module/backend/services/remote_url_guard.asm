; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.remote_url_guard
; NOT original source code.

0000000100dbefb4 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host>:
100dbefb4:     	sub	sp, sp, #0x70
100dbefb8:     	stp	x26, x25, [sp, #0x20]
100dbefbc:     	stp	x24, x23, [sp, #0x30]
100dbefc0:     	stp	x22, x21, [sp, #0x40]
100dbefc4:     	stp	x20, x19, [sp, #0x50]
100dbefc8:     	stp	x29, x30, [sp, #0x60]
100dbefcc:     	add	x29, sp, #0x60
100dbefd0:     	mov	x20, x0
100dbefd4:     	ldr	x19, [x2]
100dbefd8:     	adrp	x24, 0x102620000 <_mod_consts+0x1008>
100dbefdc:     	ldr	x21, [x24, #0xaf0]
100dbefe0:     	cbz	x21, 0x100dbf020 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x6c>
100dbefe4:     	ldr	x8, [x21]
100dbefe8:     	cmp	x8, #0x2
100dbefec:     	b.lt	0x100dbeffc <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x48>
100dbeff0:     	sub	x8, x8, #0x1
100dbeff4:     	str	x8, [x21]
100dbeff8:     	b	0x100dbf020 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x6c>
100dbeffc:     	ldr	x9, [x21, #0x10]
100dbf000:     	cbz	x9, 0x100dbf048 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x94>
100dbf004:     	subs	x8, x8, #0x1
100dbf008:     	str	x8, [x21]
100dbf00c:     	b.ne	0x100dbf020 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x6c>
100dbf010:     	ldr	x8, [x21, #0x8]
100dbf014:     	ldr	x8, [x8, #0x30]
100dbf018:     	mov	x0, x21
100dbf01c:     	blr	x8
100dbf020:     	adrp	x22, 0x102620000 <_mod_consts+0x1008>
100dbf024:     	add	x22, x22, #0xac0
100dbf028:     	ldr	x1, [x22]
100dbf02c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dbf030:     	ldr	x2, [x8, #0xd60]
100dbf034:     	mov	x0, x20
100dbf038:     	mov	w3, #0x8                ; =8
100dbf03c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100dbf040:     	mov	x21, x0
100dbf044:     	str	x0, [x22, #0x30]
100dbf048:     	ldr	x9, [x20, #0x38]
100dbf04c:     	add	x10, x21, #0x58
100dbf050:     	ldr	x8, [x9, #0x8]
100dbf054:     	str	x8, [x21, #0x88]
100dbf058:     	str	x10, [x9, #0x8]
100dbf05c:     	cbz	x8, 0x100dbf0a8 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0xf4>
100dbf060:     	ldrb	w9, [x8, #0x45]
100dbf064:     	cmp	w9, #0x1
100dbf068:     	b.eq	0x100dbf088 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0xd4>
100dbf06c:     	ldr	x9, [x8, #0x38]
100dbf070:     	ldr	x10, [x8, #0x20]
100dbf074:     	ldrsw	x11, [x10, #0xa8]
100dbf078:     	add	x10, x10, x11, lsl #1
100dbf07c:     	add	x10, x10, #0xb8
100dbf080:     	cmp	x9, x10
100dbf084:     	b.lo	0x100dbf0a8 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0xf4>
100dbf088:     	ldr	x9, [x21, #0x80]
100dbf08c:     	cbz	x9, 0x100dbf0a8 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0xf4>
100dbf090:     	ldr	x8, [x8, #0x28]
100dbf094:     	str	x8, [x9, #0x10]
100dbf098:     	cbz	x8, 0x100dbf0a8 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0xf4>
100dbf09c:     	ldr	x9, [x8]
100dbf0a0:     	add	x9, x9, #0x1
100dbf0a4:     	str	x9, [x8]
100dbf0a8:     	str	wzr, [x21, #0x40]
100dbf0ac:     	ldr	x8, [x21]
100dbf0b0:     	add	x8, x8, #0x1
100dbf0b4:     	str	x8, [x21]
100dbf0b8:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dbf0bc:     	ldr	x0, [x0, #0x3a0]
100dbf0c0:     	cmp	x19, x0
100dbf0c4:     	b.eq	0x100dbf184 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x1d0>
100dbf0c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dbf0cc:     	ldr	x8, [x8, #0x380]
100dbf0d0:     	cmp	x19, x8
100dbf0d4:     	b.eq	0x100dbf178 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x1c4>
100dbf0d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dbf0dc:     	ldr	x8, [x8, #0x388]
100dbf0e0:     	cmp	x19, x8
100dbf0e4:     	b.eq	0x100dbf178 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x1c4>
100dbf0e8:     	ldr	x8, [x19, #0x8]
100dbf0ec:     	ldr	x9, [x8, #0x60]
100dbf0f0:     	cbz	x9, 0x100dbf118 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x164>
100dbf0f4:     	ldr	x9, [x9, #0x48]
100dbf0f8:     	cbz	x9, 0x100dbf118 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x164>
100dbf0fc:     	mov	x0, x19
100dbf100:     	blr	x9
100dbf104:     	sxtw	x8, w0
100dbf108:     	mov	x0, x19
100dbf10c:     	cmp	x8, #0x0
100dbf110:     	b.gt	0x100dbf184 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x1d0>
100dbf114:     	b	0x100dbf174 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x1c0>
100dbf118:     	ldr	x9, [x8, #0x70]
100dbf11c:     	cbz	x9, 0x100dbf144 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x190>
100dbf120:     	ldr	x9, [x9]
100dbf124:     	cbz	x9, 0x100dbf144 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x190>
100dbf128:     	mov	x0, x19
100dbf12c:     	blr	x9
100dbf130:     	mov	x8, x0
100dbf134:     	mov	x0, x19
100dbf138:     	cmp	x8, #0x0
100dbf13c:     	b.gt	0x100dbf184 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x1d0>
100dbf140:     	b	0x100dbf174 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x1c0>
100dbf144:     	ldr	x8, [x8, #0x68]
100dbf148:     	mov	x0, x19
100dbf14c:     	cbz	x8, 0x100dbf184 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x1d0>
100dbf150:     	ldr	x8, [x8]
100dbf154:     	mov	x0, x19
100dbf158:     	cbz	x8, 0x100dbf184 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x1d0>
100dbf15c:     	mov	x0, x19
100dbf160:     	blr	x8
100dbf164:     	mov	x8, x0
100dbf168:     	mov	x0, x19
100dbf16c:     	cmp	x8, #0x0
100dbf170:     	b.gt	0x100dbf184 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x1d0>
100dbf174:     	cbnz	x8, 0x100dbf420 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x46c>
100dbf178:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dbf17c:     	add	x8, x8, #0xf78
100dbf180:     	ldr	x0, [x8, #0x48]
100dbf184:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100dbf188:     	cbz	x0, 0x100dbf420 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x46c>
100dbf18c:     	mov	x23, x0
100dbf190:     	adrp	x25, 0x102620000 <_mod_consts+0x1008>
100dbf194:     	ldr	x2, [x25, #0xb88]
100dbf198:     	mov	x0, x20
100dbf19c:     	mov	x1, x23
100dbf1a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dbf1a4:     	mov	x22, x0
100dbf1a8:     	ldr	x8, [x23]
100dbf1ac:     	subs	x8, x8, #0x1
100dbf1b0:     	str	x8, [x23]
100dbf1b4:     	b.eq	0x100dbf1c0 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x20c>
100dbf1b8:     	cbnz	x22, 0x100dbf1d4 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x220>
100dbf1bc:     	b	0x100dbf420 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x46c>
100dbf1c0:     	ldr	x8, [x23, #0x8]
100dbf1c4:     	ldr	x8, [x8, #0x30]
100dbf1c8:     	mov	x0, x23
100dbf1cc:     	blr	x8
100dbf1d0:     	cbz	x22, 0x100dbf420 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x46c>
100dbf1d4:     	mov	w8, #0x14               ; =20
100dbf1d8:     	str	w8, [x21, #0x28]
100dbf1dc:     	mov	x0, x20
100dbf1e0:     	mov	x1, x22
100dbf1e4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100dbf1e8:     	mov	x23, x0
100dbf1ec:     	ldr	x8, [x22]
100dbf1f0:     	subs	x8, x8, #0x1
100dbf1f4:     	str	x8, [x22]
100dbf1f8:     	b.eq	0x100dbf204 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x250>
100dbf1fc:     	cbnz	x23, 0x100dbf218 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x264>
100dbf200:     	b	0x100dbf420 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x46c>
100dbf204:     	ldr	x8, [x22, #0x8]
100dbf208:     	ldr	x8, [x8, #0x30]
100dbf20c:     	mov	x0, x22
100dbf210:     	blr	x8
100dbf214:     	cbz	x23, 0x100dbf420 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x46c>
100dbf218:     	ldr	x2, [x25, #0xb88]
100dbf21c:     	mov	x0, x20
100dbf220:     	mov	x1, x23
100dbf224:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dbf228:     	mov	x22, x0
100dbf22c:     	ldr	x8, [x23]
100dbf230:     	subs	x8, x8, #0x1
100dbf234:     	str	x8, [x23]
100dbf238:     	b.eq	0x100dbf244 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x290>
100dbf23c:     	cbnz	x22, 0x100dbf258 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x2a4>
100dbf240:     	b	0x100dbf420 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x46c>
100dbf244:     	ldr	x8, [x23, #0x8]
100dbf248:     	ldr	x8, [x8, #0x30]
100dbf24c:     	mov	x0, x23
100dbf250:     	blr	x8
100dbf254:     	cbz	x22, 0x100dbf420 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x46c>
100dbf258:     	mov	w8, #0x14               ; =20
100dbf25c:     	str	w8, [x21, #0x28]
100dbf260:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dbf264:     	ldr	x2, [x8, #0xb90]
100dbf268:     	mov	x0, x20
100dbf26c:     	mov	x1, x22
100dbf270:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100dbf274:     	mov	x23, x0
100dbf278:     	ldr	x8, [x22]
100dbf27c:     	subs	x8, x8, #0x1
100dbf280:     	str	x8, [x22]
100dbf284:     	b.eq	0x100dbf290 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x2dc>
100dbf288:     	cbnz	x23, 0x100dbf2a4 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x2f0>
100dbf28c:     	b	0x100dbf420 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x46c>
100dbf290:     	ldr	x8, [x22, #0x8]
100dbf294:     	ldr	x8, [x8, #0x30]
100dbf298:     	mov	x0, x22
100dbf29c:     	blr	x8
100dbf2a0:     	cbz	x23, 0x100dbf420 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x46c>
100dbf2a4:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dbf2a8:     	ldr	x2, [x8, #0xb98]
100dbf2ac:     	mov	x0, x20
100dbf2b0:     	mov	x1, x23
100dbf2b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dbf2b8:     	mov	x22, x0
100dbf2bc:     	ldr	x8, [x23]
100dbf2c0:     	subs	x8, x8, #0x1
100dbf2c4:     	str	x8, [x23]
100dbf2c8:     	b.ne	0x100dbf2dc <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x328>
100dbf2cc:     	ldr	x8, [x23, #0x8]
100dbf2d0:     	ldr	x8, [x8, #0x30]
100dbf2d4:     	mov	x0, x23
100dbf2d8:     	blr	x8
100dbf2dc:     	cbz	x22, 0x100dbf420 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x46c>
100dbf2e0:     	mov	w8, #0x14               ; =20
100dbf2e4:     	str	w8, [x21, #0x28]
100dbf2e8:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dbf2ec:     	ldr	x2, [x8, #0xba0]
100dbf2f0:     	mov	x0, x20
100dbf2f4:     	mov	x1, x22
100dbf2f8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100dbf2fc:     	mov	x23, x0
100dbf300:     	ldr	x8, [x22]
100dbf304:     	subs	x8, x8, #0x1
100dbf308:     	str	x8, [x22]
100dbf30c:     	b.ne	0x100dbf320 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x36c>
100dbf310:     	ldr	x8, [x22, #0x8]
100dbf314:     	ldr	x8, [x8, #0x30]
100dbf318:     	mov	x0, x22
100dbf31c:     	blr	x8
100dbf320:     	cbz	x23, 0x100dbf420 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x46c>
100dbf324:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dbf328:     	add	x8, x8, #0xf78
100dbf32c:     	ldr	x2, [x8, #0x1b8]
100dbf330:     	mov	x0, x20
100dbf334:     	mov	x1, x23
100dbf338:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dbf33c:     	mov	x22, x0
100dbf340:     	ldr	x8, [x23]
100dbf344:     	subs	x8, x8, #0x1
100dbf348:     	str	x8, [x23]
100dbf34c:     	b.ne	0x100dbf360 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x3ac>
100dbf350:     	ldr	x8, [x23, #0x8]
100dbf354:     	ldr	x8, [x8, #0x30]
100dbf358:     	mov	x0, x23
100dbf35c:     	blr	x8
100dbf360:     	cbz	x22, 0x100dbf420 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x46c>
100dbf364:     	mov	w8, #0x14               ; =20
100dbf368:     	str	w8, [x21, #0x28]
100dbf36c:     	mov	x0, x20
100dbf370:     	mov	x1, x22
100dbf374:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100dbf378:     	ldr	x8, [x22]
100dbf37c:     	subs	x8, x8, #0x1
100dbf380:     	str	x8, [x22]
100dbf384:     	b.ne	0x100dbf3a0 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x3ec>
100dbf388:     	ldr	x8, [x22, #0x8]
100dbf38c:     	ldr	x8, [x8, #0x30]
100dbf390:     	mov	x23, x0
100dbf394:     	mov	x0, x22
100dbf398:     	blr	x8
100dbf39c:     	mov	x0, x23
100dbf3a0:     	cbz	x0, 0x100dbf420 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x46c>
100dbf3a4:     	ldr	x8, [x20, #0x38]
100dbf3a8:     	ldr	x9, [x8, #0x8]
100dbf3ac:     	ldp	x20, x9, [x9, #0x28]
100dbf3b0:     	str	x9, [x8, #0x8]
100dbf3b4:     	mov	w8, #-0x1               ; =-1
100dbf3b8:     	str	w8, [x20, #0x40]
100dbf3bc:     	ldr	x8, [x20, #0x10]
100dbf3c0:     	cbz	x8, 0x100dbf3f0 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x43c>
100dbf3c4:     	str	xzr, [x20, #0x10]
100dbf3c8:     	ldr	x9, [x8]
100dbf3cc:     	subs	x9, x9, #0x1
100dbf3d0:     	str	x9, [x8]
100dbf3d4:     	b.ne	0x100dbf3f0 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x43c>
100dbf3d8:     	ldr	x9, [x8, #0x8]
100dbf3dc:     	ldr	x9, [x9, #0x30]
100dbf3e0:     	mov	x21, x0
100dbf3e4:     	mov	x0, x8
100dbf3e8:     	blr	x9
100dbf3ec:     	mov	x0, x21
100dbf3f0:     	ldr	x8, [x20]
100dbf3f4:     	subs	x8, x8, #0x1
100dbf3f8:     	str	x8, [x20]
100dbf3fc:     	b.ne	0x100dbf418 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x464>
100dbf400:     	ldr	x8, [x20, #0x8]
100dbf404:     	ldr	x8, [x8, #0x30]
100dbf408:     	mov	x21, x0
100dbf40c:     	mov	x0, x20
100dbf410:     	blr	x8
100dbf414:     	mov	x0, x21
100dbf418:     	str	xzr, [x20, #0x88]
100dbf41c:     	b	0x100dbf5f0 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x63c>
100dbf420:     	ldr	q0, [x20, #0x60]
100dbf424:     	str	q0, [sp, #0x10]
100dbf428:     	ldr	x23, [x20, #0x70]
100dbf42c:     	stp	xzr, xzr, [x20, #0x68]
100dbf430:     	str	xzr, [x20, #0x60]
100dbf434:     	cbz	x23, 0x100dbf474 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x4c0>
100dbf438:     	ldr	x8, [x23, #0x18]
100dbf43c:     	cmp	x8, x21
100dbf440:     	b.eq	0x100dbf488 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x4d4>
100dbf444:     	mov	x0, x21
100dbf448:     	mov	w1, #0x14               ; =20
100dbf44c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dbf450:     	mov	x22, x0
100dbf454:     	str	x23, [x0, #0x10]
100dbf458:     	ldr	x8, [x23]
100dbf45c:     	cbnz	x8, 0x100dbf48c <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x4d8>
100dbf460:     	ldr	x8, [x23, #0x8]
100dbf464:     	ldr	x8, [x8, #0x30]
100dbf468:     	mov	x0, x23
100dbf46c:     	blr	x8
100dbf470:     	b	0x100dbf48c <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x4d8>
100dbf474:     	mov	x0, x21
100dbf478:     	mov	w1, #0x14               ; =20
100dbf47c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dbf480:     	mov	x22, x0
100dbf484:     	b	0x100dbf48c <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x4d8>
100dbf488:     	mov	x22, x23
100dbf48c:     	str	x19, [sp]
100dbf490:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100dbf494:     	add	x1, x1, #0xb26
100dbf498:     	mov	x0, x21
100dbf49c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100dbf4a0:     	ldr	x0, [x24, #0xaf0]
100dbf4a4:     	cmp	x21, x0
100dbf4a8:     	b.ne	0x100dbf4cc <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x518>
100dbf4ac:     	ldr	x8, [x0]
100dbf4b0:     	subs	x8, x8, #0x1
100dbf4b4:     	str	x8, [x0]
100dbf4b8:     	b.ne	0x100dbf4c8 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x514>
100dbf4bc:     	ldr	x8, [x0, #0x8]
100dbf4c0:     	ldr	x8, [x8, #0x30]
100dbf4c4:     	blr	x8
100dbf4c8:     	str	xzr, [x24, #0xaf0]
100dbf4cc:     	ldr	x8, [x20, #0x38]
100dbf4d0:     	ldr	x9, [x8, #0x8]
100dbf4d4:     	ldp	x21, x9, [x9, #0x28]
100dbf4d8:     	str	x9, [x8, #0x8]
100dbf4dc:     	mov	w8, #-0x1               ; =-1
100dbf4e0:     	str	w8, [x21, #0x40]
100dbf4e4:     	ldr	x0, [x21, #0x10]
100dbf4e8:     	cbz	x0, 0x100dbf500 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x54c>
100dbf4ec:     	str	xzr, [x21, #0x10]
100dbf4f0:     	ldr	x8, [x0]
100dbf4f4:     	subs	x8, x8, #0x1
100dbf4f8:     	str	x8, [x0]
100dbf4fc:     	b.eq	0x100dbf540 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x58c>
100dbf500:     	ldr	x8, [x21]
100dbf504:     	subs	x8, x8, #0x1
100dbf508:     	str	x8, [x21]
100dbf50c:     	b.eq	0x100dbf55c <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x5a8>
100dbf510:     	str	xzr, [x21, #0x88]
100dbf514:     	ldr	x8, [x19]
100dbf518:     	subs	x8, x8, #0x1
100dbf51c:     	str	x8, [x19]
100dbf520:     	b.eq	0x100dbf580 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x5cc>
100dbf524:     	ldp	x0, x21, [x20, #0x60]
100dbf528:     	ldr	x19, [x20, #0x70]
100dbf52c:     	ldr	q0, [sp, #0x10]
100dbf530:     	str	q0, [x20, #0x60]
100dbf534:     	str	x22, [x20, #0x70]
100dbf538:     	cbnz	x0, 0x100dbf5a8 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x5f4>
100dbf53c:     	b	0x100dbf5c4 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x610>
100dbf540:     	ldr	x8, [x0, #0x8]
100dbf544:     	ldr	x8, [x8, #0x30]
100dbf548:     	blr	x8
100dbf54c:     	ldr	x8, [x21]
100dbf550:     	subs	x8, x8, #0x1
100dbf554:     	str	x8, [x21]
100dbf558:     	b.ne	0x100dbf510 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x55c>
100dbf55c:     	ldr	x8, [x21, #0x8]
100dbf560:     	ldr	x8, [x8, #0x30]
100dbf564:     	mov	x0, x21
100dbf568:     	blr	x8
100dbf56c:     	str	xzr, [x21, #0x88]
100dbf570:     	ldr	x8, [x19]
100dbf574:     	subs	x8, x8, #0x1
100dbf578:     	str	x8, [x19]
100dbf57c:     	b.ne	0x100dbf524 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x570>
100dbf580:     	ldr	x8, [x19, #0x8]
100dbf584:     	ldr	x8, [x8, #0x30]
100dbf588:     	mov	x0, x19
100dbf58c:     	blr	x8
100dbf590:     	ldp	x0, x21, [x20, #0x60]
100dbf594:     	ldr	x19, [x20, #0x70]
100dbf598:     	ldr	q0, [sp, #0x10]
100dbf59c:     	str	q0, [x20, #0x60]
100dbf5a0:     	str	x22, [x20, #0x70]
100dbf5a4:     	cbz	x0, 0x100dbf5c4 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x610>
100dbf5a8:     	ldr	x8, [x0]
100dbf5ac:     	subs	x8, x8, #0x1
100dbf5b0:     	str	x8, [x0]
100dbf5b4:     	b.ne	0x100dbf5c4 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x610>
100dbf5b8:     	ldr	x8, [x0, #0x8]
100dbf5bc:     	ldr	x8, [x8, #0x30]
100dbf5c0:     	blr	x8
100dbf5c4:     	cbz	x21, 0x100dbf5e8 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x634>
100dbf5c8:     	ldr	x8, [x21]
100dbf5cc:     	subs	x8, x8, #0x1
100dbf5d0:     	str	x8, [x21]
100dbf5d4:     	b.ne	0x100dbf5e8 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x634>
100dbf5d8:     	ldr	x8, [x21, #0x8]
100dbf5dc:     	ldr	x8, [x8, #0x30]
100dbf5e0:     	mov	x0, x21
100dbf5e4:     	blr	x8
100dbf5e8:     	mov	x0, #0x0                ; =0
100dbf5ec:     	cbz	x19, 0x100dbf618 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x664>
100dbf5f0:     	ldr	x8, [x19]
100dbf5f4:     	subs	x8, x8, #0x1
100dbf5f8:     	str	x8, [x19]
100dbf5fc:     	b.ne	0x100dbf618 <_impl_backend$services$remote_url_guard$$$function__1__normalize_host+0x664>
100dbf600:     	ldr	x8, [x19, #0x8]
100dbf604:     	ldr	x8, [x8, #0x30]
100dbf608:     	mov	x20, x0
100dbf60c:     	mov	x0, x19
100dbf610:     	blr	x8
100dbf614:     	mov	x0, x20
100dbf618:     	ldp	x29, x30, [sp, #0x60]
100dbf61c:     	ldp	x20, x19, [sp, #0x50]
100dbf620:     	ldp	x22, x21, [sp, #0x40]
100dbf624:     	ldp	x24, x23, [sp, #0x30]
100dbf628:     	ldp	x26, x25, [sp, #0x20]
100dbf62c:     	add	sp, sp, #0x70
100dbf630:     	ret

0000000100dbf6f4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address>:
100dbf6f4:     	sub	sp, sp, #0xd0
100dbf6f8:     	stp	x28, x27, [sp, #0x70]
100dbf6fc:     	stp	x26, x25, [sp, #0x80]
100dbf700:     	stp	x24, x23, [sp, #0x90]
100dbf704:     	stp	x22, x21, [sp, #0xa0]
100dbf708:     	stp	x20, x19, [sp, #0xb0]
100dbf70c:     	stp	x29, x30, [sp, #0xc0]
100dbf710:     	add	x29, sp, #0xc0
100dbf714:     	mov	x20, x0
100dbf718:     	ldr	x19, [x2]
100dbf71c:     	stp	xzr, xzr, [sp, #0x50]
100dbf720:     	str	xzr, [sp, #0x60]
100dbf724:     	adrp	x26, 0x102620000 <_mod_consts+0x1008>
100dbf728:     	ldr	x21, [x26, #0xaf8]
100dbf72c:     	cbz	x21, 0x100dbf76c <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x78>
100dbf730:     	ldr	x8, [x21]
100dbf734:     	cmp	x8, #0x2
100dbf738:     	b.lt	0x100dbf748 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x54>
100dbf73c:     	sub	x8, x8, #0x1
100dbf740:     	str	x8, [x21]
100dbf744:     	b	0x100dbf76c <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x78>
100dbf748:     	ldr	x9, [x21, #0x10]
100dbf74c:     	cbz	x9, 0x100dbf794 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0xa0>
100dbf750:     	subs	x8, x8, #0x1
100dbf754:     	str	x8, [x21]
100dbf758:     	b.ne	0x100dbf76c <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x78>
100dbf75c:     	ldr	x8, [x21, #0x8]
100dbf760:     	ldr	x8, [x8, #0x30]
100dbf764:     	mov	x0, x21
100dbf768:     	blr	x8
100dbf76c:     	adrp	x22, 0x102620000 <_mod_consts+0x1008>
100dbf770:     	add	x22, x22, #0xac8
100dbf774:     	ldr	x1, [x22]
100dbf778:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dbf77c:     	ldr	x2, [x8, #0xd60]
100dbf780:     	mov	x0, x20
100dbf784:     	mov	w3, #0x8                ; =8
100dbf788:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100dbf78c:     	mov	x21, x0
100dbf790:     	str	x0, [x22, #0x30]
100dbf794:     	ldr	x9, [x20, #0x38]
100dbf798:     	add	x10, x21, #0x58
100dbf79c:     	ldr	x8, [x9, #0x8]
100dbf7a0:     	str	x8, [x21, #0x88]
100dbf7a4:     	str	x10, [x9, #0x8]
100dbf7a8:     	cbz	x8, 0x100dbf7f4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x100>
100dbf7ac:     	ldrb	w9, [x8, #0x45]
100dbf7b0:     	cmp	w9, #0x1
100dbf7b4:     	b.eq	0x100dbf7d4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0xe0>
100dbf7b8:     	ldr	x9, [x8, #0x38]
100dbf7bc:     	ldr	x10, [x8, #0x20]
100dbf7c0:     	ldrsw	x11, [x10, #0xa8]
100dbf7c4:     	add	x10, x10, x11, lsl #1
100dbf7c8:     	add	x10, x10, #0xb8
100dbf7cc:     	cmp	x9, x10
100dbf7d0:     	b.lo	0x100dbf7f4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x100>
100dbf7d4:     	ldr	x9, [x21, #0x80]
100dbf7d8:     	cbz	x9, 0x100dbf7f4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x100>
100dbf7dc:     	ldr	x8, [x8, #0x28]
100dbf7e0:     	str	x8, [x9, #0x10]
100dbf7e4:     	cbz	x8, 0x100dbf7f4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x100>
100dbf7e8:     	ldr	x9, [x8]
100dbf7ec:     	add	x9, x9, #0x1
100dbf7f0:     	str	x9, [x8]
100dbf7f4:     	str	wzr, [x21, #0x40]
100dbf7f8:     	ldr	x8, [x21]
100dbf7fc:     	add	x8, x8, #0x1
100dbf800:     	str	x8, [x21]
100dbf804:     	bl	0x100dbebac <_module_var_accessor_backend$services$remote_url_guard$ipaddress>
100dbf808:     	cbz	x0, 0x100dbfea8 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x7b4>
100dbf80c:     	mov	x1, x0
100dbf810:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dbf814:     	ldr	x2, [x8, #0xbb0]
100dbf818:     	mov	x0, x20
100dbf81c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dbf820:     	cbz	x0, 0x100dbfa88 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x394>
100dbf824:     	mov	x22, x0
100dbf828:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dbf82c:     	ldr	x0, [x0, #0x3a0]
100dbf830:     	cmp	x19, x0
100dbf834:     	b.eq	0x100dbf8f4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x200>
100dbf838:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dbf83c:     	ldr	x8, [x8, #0x380]
100dbf840:     	cmp	x19, x8
100dbf844:     	b.eq	0x100dbf8e8 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x1f4>
100dbf848:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dbf84c:     	ldr	x8, [x8, #0x388]
100dbf850:     	cmp	x19, x8
100dbf854:     	b.eq	0x100dbf8e8 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x1f4>
100dbf858:     	ldr	x8, [x19, #0x8]
100dbf85c:     	ldr	x9, [x8, #0x60]
100dbf860:     	cbz	x9, 0x100dbf888 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x194>
100dbf864:     	ldr	x9, [x9, #0x48]
100dbf868:     	cbz	x9, 0x100dbf888 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x194>
100dbf86c:     	mov	x0, x19
100dbf870:     	blr	x9
100dbf874:     	sxtw	x8, w0
100dbf878:     	mov	x0, x19
100dbf87c:     	cmp	x8, #0x0
100dbf880:     	b.gt	0x100dbf8f4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x200>
100dbf884:     	b	0x100dbf8e4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x1f0>
100dbf888:     	ldr	x9, [x8, #0x70]
100dbf88c:     	cbz	x9, 0x100dbf8b4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x1c0>
100dbf890:     	ldr	x9, [x9]
100dbf894:     	cbz	x9, 0x100dbf8b4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x1c0>
100dbf898:     	mov	x0, x19
100dbf89c:     	blr	x9
100dbf8a0:     	mov	x8, x0
100dbf8a4:     	mov	x0, x19
100dbf8a8:     	cmp	x8, #0x0
100dbf8ac:     	b.gt	0x100dbf8f4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x200>
100dbf8b0:     	b	0x100dbf8e4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x1f0>
100dbf8b4:     	ldr	x8, [x8, #0x68]
100dbf8b8:     	mov	x0, x19
100dbf8bc:     	cbz	x8, 0x100dbf8f4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x200>
100dbf8c0:     	ldr	x8, [x8]
100dbf8c4:     	mov	x0, x19
100dbf8c8:     	cbz	x8, 0x100dbf8f4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x200>
100dbf8cc:     	mov	x0, x19
100dbf8d0:     	blr	x8
100dbf8d4:     	mov	x8, x0
100dbf8d8:     	mov	x0, x19
100dbf8dc:     	cmp	x8, #0x0
100dbf8e0:     	b.gt	0x100dbf8f4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x200>
100dbf8e4:     	cbnz	x8, 0x100dbfa18 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x324>
100dbf8e8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dbf8ec:     	add	x8, x8, #0xf78
100dbf8f0:     	ldr	x0, [x8, #0x48]
100dbf8f4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100dbf8f8:     	cbz	x0, 0x100dbfa18 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x324>
100dbf8fc:     	mov	x24, x0
100dbf900:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dbf904:     	add	x27, x27, #0xf78
100dbf908:     	ldr	x2, [x27, #0x348]
100dbf90c:     	mov	x0, x20
100dbf910:     	mov	x1, x24
100dbf914:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dbf918:     	mov	x23, x0
100dbf91c:     	ldr	x8, [x24]
100dbf920:     	subs	x8, x8, #0x1
100dbf924:     	str	x8, [x24]
100dbf928:     	b.eq	0x100dbf934 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x240>
100dbf92c:     	cbnz	x23, 0x100dbf948 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x254>
100dbf930:     	b	0x100dbfa18 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x324>
100dbf934:     	ldr	x8, [x24, #0x8]
100dbf938:     	ldr	x8, [x8, #0x30]
100dbf93c:     	mov	x0, x24
100dbf940:     	blr	x8
100dbf944:     	cbz	x23, 0x100dbfa18 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x324>
100dbf948:     	mov	w8, #0x19               ; =25
100dbf94c:     	str	w8, [x21, #0x28]
100dbf950:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dbf954:     	ldr	x2, [x8, #0xbb8]
100dbf958:     	mov	x0, x20
100dbf95c:     	mov	x1, x23
100dbf960:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100dbf964:     	mov	x25, x0
100dbf968:     	ldr	x8, [x23]
100dbf96c:     	subs	x8, x8, #0x1
100dbf970:     	str	x8, [x23]
100dbf974:     	b.eq	0x100dbf980 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x28c>
100dbf978:     	cbnz	x25, 0x100dbf994 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x2a0>
100dbf97c:     	b	0x100dbfa18 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x324>
100dbf980:     	ldr	x8, [x23, #0x8]
100dbf984:     	ldr	x8, [x8, #0x30]
100dbf988:     	mov	x0, x23
100dbf98c:     	blr	x8
100dbf990:     	cbz	x25, 0x100dbfa18 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x324>
100dbf994:     	ldr	x2, [x27, #0x10]
100dbf998:     	mov	x0, x20
100dbf99c:     	mov	x1, x25
100dbf9a0:     	mov	x3, #0x0                ; =0
100dbf9a4:     	bl	0x100dbfed0 <_LOOKUP_SUBSCRIPT_CONST>
100dbf9a8:     	mov	x24, x0
100dbf9ac:     	ldr	x8, [x25]
100dbf9b0:     	subs	x8, x8, #0x1
100dbf9b4:     	str	x8, [x25]
100dbf9b8:     	b.eq	0x100dbfa04 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x310>
100dbf9bc:     	cbz	x24, 0x100dbfa18 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x324>
100dbf9c0:     	mov	w8, #0x19               ; =25
100dbf9c4:     	str	w8, [x21, #0x28]
100dbf9c8:     	mov	x0, x20
100dbf9cc:     	mov	x1, x22
100dbf9d0:     	mov	x2, x24
100dbf9d4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100dbf9d8:     	mov	x23, x0
100dbf9dc:     	ldr	x8, [x22]
100dbf9e0:     	subs	x8, x8, #0x1
100dbf9e4:     	str	x8, [x22]
100dbf9e8:     	b.eq	0x100dbfa54 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x360>
100dbf9ec:     	ldr	x8, [x24]
100dbf9f0:     	subs	x8, x8, #0x1
100dbf9f4:     	str	x8, [x24]
100dbf9f8:     	b.eq	0x100dbfa74 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x380>
100dbf9fc:     	cbnz	x23, 0x100dbfb8c <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x498>
100dbfa00:     	b	0x100dbfa88 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x394>
100dbfa04:     	ldr	x8, [x25, #0x8]
100dbfa08:     	ldr	x8, [x8, #0x30]
100dbfa0c:     	mov	x0, x25
100dbfa10:     	blr	x8
100dbfa14:     	cbnz	x24, 0x100dbf9c0 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x2cc>
100dbfa18:     	ldr	q0, [x20, #0x60]
100dbfa1c:     	str	q0, [sp, #0x50]
100dbfa20:     	ldr	x8, [x20, #0x70]
100dbfa24:     	str	x8, [sp, #0x60]
100dbfa28:     	stp	xzr, xzr, [x20, #0x68]
100dbfa2c:     	str	xzr, [x20, #0x60]
100dbfa30:     	ldr	x8, [x22]
100dbfa34:     	subs	x8, x8, #0x1
100dbfa38:     	str	x8, [x22]
100dbfa3c:     	b.ne	0x100dbfaa0 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x3ac>
100dbfa40:     	ldr	x8, [x22, #0x8]
100dbfa44:     	ldr	x8, [x8, #0x30]
100dbfa48:     	mov	x0, x22
100dbfa4c:     	blr	x8
100dbfa50:     	b	0x100dbfaa0 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x3ac>
100dbfa54:     	ldr	x8, [x22, #0x8]
100dbfa58:     	ldr	x8, [x8, #0x30]
100dbfa5c:     	mov	x0, x22
100dbfa60:     	blr	x8
100dbfa64:     	ldr	x8, [x24]
100dbfa68:     	subs	x8, x8, #0x1
100dbfa6c:     	str	x8, [x24]
100dbfa70:     	b.ne	0x100dbf9fc <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x308>
100dbfa74:     	ldr	x8, [x24, #0x8]
100dbfa78:     	ldr	x8, [x8, #0x30]
100dbfa7c:     	mov	x0, x24
100dbfa80:     	blr	x8
100dbfa84:     	cbnz	x23, 0x100dbfb8c <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x498>
100dbfa88:     	ldr	q0, [x20, #0x60]
100dbfa8c:     	str	q0, [sp, #0x50]
100dbfa90:     	ldr	x8, [x20, #0x70]
100dbfa94:     	str	x8, [sp, #0x60]
100dbfa98:     	stp	xzr, xzr, [x20, #0x68]
100dbfa9c:     	str	xzr, [x20, #0x60]
100dbfaa0:     	ldr	q0, [sp, #0x50]
100dbfaa4:     	str	q0, [sp, #0x30]
100dbfaa8:     	ldr	x8, [sp, #0x60]
100dbfaac:     	str	x8, [sp, #0x40]
100dbfab0:     	stp	xzr, xzr, [sp, #0x58]
100dbfab4:     	str	xzr, [sp, #0x50]
100dbfab8:     	ldr	x22, [x20, #0x140]
100dbfabc:     	cbz	x22, 0x100dbfacc <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x3d8>
100dbfac0:     	ldr	x8, [x22]
100dbfac4:     	add	x8, x8, #0x1
100dbfac8:     	str	x8, [x22]
100dbfacc:     	ldr	x23, [sp, #0x40]
100dbfad0:     	mov	x0, x21
100dbfad4:     	mov	w1, #0x19               ; =25
100dbfad8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dbfadc:     	cbz	x23, 0x100dbfaf0 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x3fc>
100dbfae0:     	str	x23, [x0, #0x10]
100dbfae4:     	ldr	x8, [x23]
100dbfae8:     	add	x8, x8, #0x1
100dbfaec:     	str	x8, [x23]
100dbfaf0:     	ldr	x8, [sp, #0x40]
100dbfaf4:     	cbz	x8, 0x100dbfb20 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x42c>
100dbfaf8:     	ldr	x9, [x8]
100dbfafc:     	subs	x9, x9, #0x1
100dbfb00:     	str	x9, [x8]
100dbfb04:     	b.ne	0x100dbfb20 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x42c>
100dbfb08:     	ldr	x9, [x8, #0x8]
100dbfb0c:     	ldr	x9, [x9, #0x30]
100dbfb10:     	mov	x23, x0
100dbfb14:     	mov	x0, x8
100dbfb18:     	blr	x9
100dbfb1c:     	mov	x0, x23
100dbfb20:     	str	x0, [sp, #0x40]
100dbfb24:     	add	x1, sp, #0x30
100dbfb28:     	mov	x0, x20
100dbfb2c:     	bl	0x100dc0168 <_PUBLISH_CURRENT_EXCEPTION>
100dbfb30:     	ldr	x8, [x20, #0x140]
100dbfb34:     	ldr	x1, [x8, #0x8]
100dbfb38:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dbfb3c:     	ldr	x8, [x8, #0xe0]
100dbfb40:     	ldr	x2, [x8]
100dbfb44:     	mov	x0, x20
100dbfb48:     	bl	0x100dc02a8 <_EXCEPTION_MATCH_BOOL>
100dbfb4c:     	cbz	w0, 0x100dbfbe8 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x4f4>
100dbfb50:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dbfb54:     	ldr	x23, [x23, #0x388]
100dbfb58:     	ldr	x8, [x23]
100dbfb5c:     	add	x8, x8, #0x1
100dbfb60:     	str	x8, [x23]
100dbfb64:     	ldr	x0, [x20, #0x140]
100dbfb68:     	str	x22, [x20, #0x140]
100dbfb6c:     	cbz	x0, 0x100dbfb8c <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x498>
100dbfb70:     	ldr	x8, [x0]
100dbfb74:     	subs	x8, x8, #0x1
100dbfb78:     	str	x8, [x0]
100dbfb7c:     	b.ne	0x100dbfb8c <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x498>
100dbfb80:     	ldr	x8, [x0, #0x8]
100dbfb84:     	ldr	x8, [x8, #0x30]
100dbfb88:     	blr	x8
100dbfb8c:     	ldr	x8, [x20, #0x38]
100dbfb90:     	ldr	x9, [x8, #0x8]
100dbfb94:     	ldp	x20, x9, [x9, #0x28]
100dbfb98:     	str	x9, [x8, #0x8]
100dbfb9c:     	mov	w8, #-0x1               ; =-1
100dbfba0:     	str	w8, [x20, #0x40]
100dbfba4:     	ldr	x0, [x20, #0x10]
100dbfba8:     	cbz	x0, 0x100dbfbc0 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x4cc>
100dbfbac:     	str	xzr, [x20, #0x10]
100dbfbb0:     	ldr	x8, [x0]
100dbfbb4:     	subs	x8, x8, #0x1
100dbfbb8:     	str	x8, [x0]
100dbfbbc:     	b.eq	0x100dbfc90 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x59c>
100dbfbc0:     	ldr	x8, [x20]
100dbfbc4:     	subs	x8, x8, #0x1
100dbfbc8:     	str	x8, [x20]
100dbfbcc:     	b.ne	0x100dbfbe0 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x4ec>
100dbfbd0:     	ldr	x8, [x20, #0x8]
100dbfbd4:     	ldr	x8, [x8, #0x30]
100dbfbd8:     	mov	x0, x20
100dbfbdc:     	blr	x8
100dbfbe0:     	str	xzr, [x20, #0x88]
100dbfbe4:     	b	0x100dbfe10 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x71c>
100dbfbe8:     	add	x1, sp, #0x50
100dbfbec:     	mov	x0, x20
100dbfbf0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100dbfbf4:     	tbz	w0, #0x0, 0x100dbfec0 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x7cc>
100dbfbf8:     	mov	w1, #0x0                ; =0
100dbfbfc:     	ldr	x8, [sp, #0x60]
100dbfc00:     	cbz	x8, 0x100dbfc18 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x524>
100dbfc04:     	ldr	x9, [x8, #0x18]
100dbfc08:     	cmp	x9, x21
100dbfc0c:     	b.ne	0x100dbfc18 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x524>
100dbfc10:     	ldr	w8, [x8, #0x24]
100dbfc14:     	str	w8, [x21, #0x28]
100dbfc18:     	ldr	q0, [sp, #0x50]
100dbfc1c:     	str	q0, [sp, #0x10]
100dbfc20:     	ldr	x8, [sp, #0x60]
100dbfc24:     	str	x8, [sp, #0x20]
100dbfc28:     	stp	xzr, xzr, [sp, #0x58]
100dbfc2c:     	str	xzr, [sp, #0x50]
100dbfc30:     	ldr	x0, [x20, #0x140]
100dbfc34:     	str	x22, [x20, #0x140]
100dbfc38:     	cbz	x0, 0x100dbfc4c <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x558>
100dbfc3c:     	ldr	x8, [x0]
100dbfc40:     	subs	x8, x8, #0x1
100dbfc44:     	str	x8, [x0]
100dbfc48:     	b.eq	0x100dbfcb0 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x5bc>
100dbfc4c:     	ldr	q0, [sp, #0x10]
100dbfc50:     	str	q0, [sp, #0x50]
100dbfc54:     	ldr	x22, [sp, #0x20]
100dbfc58:     	str	x22, [sp, #0x60]
100dbfc5c:     	cbz	x22, 0x100dbfcd8 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x5e4>
100dbfc60:     	ldr	x8, [x22, #0x18]
100dbfc64:     	cmp	x8, x21
100dbfc68:     	b.eq	0x100dbfd14 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x620>
100dbfc6c:     	mov	x0, x21
100dbfc70:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dbfc74:     	str	x22, [x0, #0x10]
100dbfc78:     	ldr	x8, [x22]
100dbfc7c:     	add	x8, x8, #0x1
100dbfc80:     	str	x8, [x22]
100dbfc84:     	ldr	x8, [sp, #0x60]
100dbfc88:     	cbnz	x8, 0x100dbfce8 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x5f4>
100dbfc8c:     	b	0x100dbfd10 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x61c>
100dbfc90:     	ldr	x8, [x0, #0x8]
100dbfc94:     	ldr	x8, [x8, #0x30]
100dbfc98:     	blr	x8
100dbfc9c:     	ldr	x8, [x20]
100dbfca0:     	subs	x8, x8, #0x1
100dbfca4:     	str	x8, [x20]
100dbfca8:     	b.ne	0x100dbfbe0 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x4ec>
100dbfcac:     	b	0x100dbfbd0 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x4dc>
100dbfcb0:     	ldr	x8, [x0, #0x8]
100dbfcb4:     	ldr	x8, [x8, #0x30]
100dbfcb8:     	mov	x22, x1
100dbfcbc:     	blr	x8
100dbfcc0:     	mov	x1, x22
100dbfcc4:     	ldr	q0, [sp, #0x10]
100dbfcc8:     	str	q0, [sp, #0x50]
100dbfccc:     	ldr	x22, [sp, #0x20]
100dbfcd0:     	str	x22, [sp, #0x60]
100dbfcd4:     	cbnz	x22, 0x100dbfc60 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x56c>
100dbfcd8:     	mov	x0, x21
100dbfcdc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dbfce0:     	ldr	x8, [sp, #0x60]
100dbfce4:     	cbz	x8, 0x100dbfd10 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x61c>
100dbfce8:     	ldr	x9, [x8]
100dbfcec:     	subs	x9, x9, #0x1
100dbfcf0:     	str	x9, [x8]
100dbfcf4:     	b.ne	0x100dbfd10 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x61c>
100dbfcf8:     	ldr	x9, [x8, #0x8]
100dbfcfc:     	ldr	x9, [x9, #0x30]
100dbfd00:     	mov	x22, x0
100dbfd04:     	mov	x0, x8
100dbfd08:     	blr	x9
100dbfd0c:     	mov	x0, x22
100dbfd10:     	str	x0, [sp, #0x60]
100dbfd14:     	str	x19, [sp]
100dbfd18:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100dbfd1c:     	add	x1, x1, #0xb26
100dbfd20:     	mov	x0, x21
100dbfd24:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100dbfd28:     	ldr	x0, [x26, #0xaf8]
100dbfd2c:     	cmp	x21, x0
100dbfd30:     	b.ne	0x100dbfd54 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x660>
100dbfd34:     	ldr	x8, [x0]
100dbfd38:     	subs	x8, x8, #0x1
100dbfd3c:     	str	x8, [x0]
100dbfd40:     	b.ne	0x100dbfd50 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x65c>
100dbfd44:     	ldr	x8, [x0, #0x8]
100dbfd48:     	ldr	x8, [x8, #0x30]
100dbfd4c:     	blr	x8
100dbfd50:     	str	xzr, [x26, #0xaf8]
100dbfd54:     	ldr	x8, [x20, #0x38]
100dbfd58:     	ldr	x9, [x8, #0x8]
100dbfd5c:     	ldp	x21, x9, [x9, #0x28]
100dbfd60:     	str	x9, [x8, #0x8]
100dbfd64:     	mov	w8, #-0x1               ; =-1
100dbfd68:     	str	w8, [x21, #0x40]
100dbfd6c:     	ldr	x0, [x21, #0x10]
100dbfd70:     	cbz	x0, 0x100dbfd88 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x694>
100dbfd74:     	str	xzr, [x21, #0x10]
100dbfd78:     	ldr	x8, [x0]
100dbfd7c:     	subs	x8, x8, #0x1
100dbfd80:     	str	x8, [x0]
100dbfd84:     	b.eq	0x100dbfe54 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x760>
100dbfd88:     	ldr	x8, [x21]
100dbfd8c:     	subs	x8, x8, #0x1
100dbfd90:     	str	x8, [x21]
100dbfd94:     	b.eq	0x100dbfe70 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x77c>
100dbfd98:     	str	xzr, [x21, #0x88]
100dbfd9c:     	ldr	x8, [x19]
100dbfda0:     	subs	x8, x8, #0x1
100dbfda4:     	str	x8, [x19]
100dbfda8:     	b.eq	0x100dbfe94 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x7a0>
100dbfdac:     	ldr	x8, [sp, #0x60]
100dbfdb0:     	ldp	x0, x21, [x20, #0x60]
100dbfdb4:     	ldr	x19, [x20, #0x70]
100dbfdb8:     	ldr	q0, [sp, #0x50]
100dbfdbc:     	str	q0, [x20, #0x60]
100dbfdc0:     	str	x8, [x20, #0x70]
100dbfdc4:     	cbz	x0, 0x100dbfde4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x6f0>
100dbfdc8:     	ldr	x8, [x0]
100dbfdcc:     	subs	x8, x8, #0x1
100dbfdd0:     	str	x8, [x0]
100dbfdd4:     	b.ne	0x100dbfde4 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x6f0>
100dbfdd8:     	ldr	x8, [x0, #0x8]
100dbfddc:     	ldr	x8, [x8, #0x30]
100dbfde0:     	blr	x8
100dbfde4:     	cbz	x21, 0x100dbfe08 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x714>
100dbfde8:     	ldr	x8, [x21]
100dbfdec:     	subs	x8, x8, #0x1
100dbfdf0:     	str	x8, [x21]
100dbfdf4:     	b.ne	0x100dbfe08 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x714>
100dbfdf8:     	ldr	x8, [x21, #0x8]
100dbfdfc:     	ldr	x8, [x8, #0x30]
100dbfe00:     	mov	x0, x21
100dbfe04:     	blr	x8
100dbfe08:     	mov	x23, #0x0               ; =0
100dbfe0c:     	cbz	x19, 0x100dbfe30 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x73c>
100dbfe10:     	ldr	x8, [x19]
100dbfe14:     	subs	x8, x8, #0x1
100dbfe18:     	str	x8, [x19]
100dbfe1c:     	b.ne	0x100dbfe30 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x73c>
100dbfe20:     	ldr	x8, [x19, #0x8]
100dbfe24:     	ldr	x8, [x8, #0x30]
100dbfe28:     	mov	x0, x19
100dbfe2c:     	blr	x8
100dbfe30:     	mov	x0, x23
100dbfe34:     	ldp	x29, x30, [sp, #0xc0]
100dbfe38:     	ldp	x20, x19, [sp, #0xb0]
100dbfe3c:     	ldp	x22, x21, [sp, #0xa0]
100dbfe40:     	ldp	x24, x23, [sp, #0x90]
100dbfe44:     	ldp	x26, x25, [sp, #0x80]
100dbfe48:     	ldp	x28, x27, [sp, #0x70]
100dbfe4c:     	add	sp, sp, #0xd0
100dbfe50:     	ret
100dbfe54:     	ldr	x8, [x0, #0x8]
100dbfe58:     	ldr	x8, [x8, #0x30]
100dbfe5c:     	blr	x8
100dbfe60:     	ldr	x8, [x21]
100dbfe64:     	subs	x8, x8, #0x1
100dbfe68:     	str	x8, [x21]
100dbfe6c:     	b.ne	0x100dbfd98 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x6a4>
100dbfe70:     	ldr	x8, [x21, #0x8]
100dbfe74:     	ldr	x8, [x8, #0x30]
100dbfe78:     	mov	x0, x21
100dbfe7c:     	blr	x8
100dbfe80:     	str	xzr, [x21, #0x88]
100dbfe84:     	ldr	x8, [x19]
100dbfe88:     	subs	x8, x8, #0x1
100dbfe8c:     	str	x8, [x19]
100dbfe90:     	b.ne	0x100dbfdac <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x6b8>
100dbfe94:     	ldr	x8, [x19, #0x8]
100dbfe98:     	ldr	x8, [x8, #0x30]
100dbfe9c:     	mov	x0, x19
100dbfea0:     	blr	x8
100dbfea4:     	b	0x100dbfdac <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x6b8>
100dbfea8:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dbfeac:     	ldr	x2, [x8, #0xba8]
100dbfeb0:     	add	x1, sp, #0x50
100dbfeb4:     	mov	x0, x20
100dbfeb8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dbfebc:     	b	0x100dbfaa0 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x3ac>
100dbfec0:     	mov	w1, #0x18               ; =24
100dbfec4:     	ldr	x8, [sp, #0x60]
100dbfec8:     	cbnz	x8, 0x100dbfc04 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x510>
100dbfecc:     	b	0x100dbfc18 <_impl_backend$services$remote_url_guard$$$function__2__parse_ip_address+0x524>

0000000100dc04a8 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address>:
100dc04a8:     	sub	sp, sp, #0xb0
100dc04ac:     	stp	x28, x27, [sp, #0x50]
100dc04b0:     	stp	x26, x25, [sp, #0x60]
100dc04b4:     	stp	x24, x23, [sp, #0x70]
100dc04b8:     	stp	x22, x21, [sp, #0x80]
100dc04bc:     	stp	x20, x19, [sp, #0x90]
100dc04c0:     	stp	x29, x30, [sp, #0xa0]
100dc04c4:     	add	x29, sp, #0xa0
100dc04c8:     	mov	x20, x0
100dc04cc:     	ldr	x19, [x2]
100dc04d0:     	stp	xzr, xzr, [sp, #0x30]
100dc04d4:     	str	xzr, [sp, #0x40]
100dc04d8:     	adrp	x24, 0x102620000 <_mod_consts+0x1008>
100dc04dc:     	ldr	x22, [x24, #0xb00]
100dc04e0:     	cbz	x22, 0x100dc0520 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x78>
100dc04e4:     	ldr	x8, [x22]
100dc04e8:     	cmp	x8, #0x2
100dc04ec:     	b.lt	0x100dc04fc <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x54>
100dc04f0:     	sub	x8, x8, #0x1
100dc04f4:     	str	x8, [x22]
100dc04f8:     	b	0x100dc0520 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x78>
100dc04fc:     	ldr	x9, [x22, #0x10]
100dc0500:     	cbz	x9, 0x100dc0548 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0xa0>
100dc0504:     	subs	x8, x8, #0x1
100dc0508:     	str	x8, [x22]
100dc050c:     	b.ne	0x100dc0520 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x78>
100dc0510:     	ldr	x8, [x22, #0x8]
100dc0514:     	ldr	x8, [x8, #0x30]
100dc0518:     	mov	x0, x22
100dc051c:     	blr	x8
100dc0520:     	adrp	x21, 0x102620000 <_mod_consts+0x1008>
100dc0524:     	add	x21, x21, #0xab0
100dc0528:     	ldr	x1, [x21]
100dc052c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dc0530:     	ldr	x2, [x8, #0xd60]
100dc0534:     	mov	x0, x20
100dc0538:     	mov	w3, #0x10               ; =16
100dc053c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100dc0540:     	mov	x22, x0
100dc0544:     	str	x0, [x21, #0x50]
100dc0548:     	ldr	x9, [x20, #0x38]
100dc054c:     	add	x10, x22, #0x58
100dc0550:     	ldr	x8, [x9, #0x8]
100dc0554:     	str	x8, [x22, #0x88]
100dc0558:     	str	x10, [x9, #0x8]
100dc055c:     	cbz	x8, 0x100dc05a8 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x100>
100dc0560:     	ldrb	w9, [x8, #0x45]
100dc0564:     	cmp	w9, #0x1
100dc0568:     	b.eq	0x100dc0588 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0xe0>
100dc056c:     	ldr	x9, [x8, #0x38]
100dc0570:     	ldr	x10, [x8, #0x20]
100dc0574:     	ldrsw	x11, [x10, #0xa8]
100dc0578:     	add	x10, x10, x11, lsl #1
100dc057c:     	add	x10, x10, #0xb8
100dc0580:     	cmp	x9, x10
100dc0584:     	b.lo	0x100dc05a8 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x100>
100dc0588:     	ldr	x9, [x22, #0x80]
100dc058c:     	cbz	x9, 0x100dc05a8 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x100>
100dc0590:     	ldr	x8, [x8, #0x28]
100dc0594:     	str	x8, [x9, #0x10]
100dc0598:     	cbz	x8, 0x100dc05a8 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x100>
100dc059c:     	ldr	x9, [x8]
100dc05a0:     	add	x9, x9, #0x1
100dc05a4:     	str	x9, [x8]
100dc05a8:     	str	wzr, [x22, #0x40]
100dc05ac:     	ldr	x8, [x22]
100dc05b0:     	add	x8, x8, #0x1
100dc05b4:     	str	x8, [x22]
100dc05b8:     	bl	0x100dc0a78 <_module_var_accessor_backend$services$remote_url_guard$_parse_ip_address>
100dc05bc:     	cbz	x0, 0x100dc0a50 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x5a8>
100dc05c0:     	mov	x1, x0
100dc05c4:     	mov	w8, #0x1f               ; =31
100dc05c8:     	str	w8, [x22, #0x28]
100dc05cc:     	mov	x0, x20
100dc05d0:     	mov	x2, x19
100dc05d4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100dc05d8:     	mov	x21, x0
100dc05dc:     	cbz	x0, 0x100dc0658 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x1b0>
100dc05e0:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc05e4:     	ldr	x23, [x23, #0x380]
100dc05e8:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc05ec:     	ldr	x27, [x27, #0x388]
100dc05f0:     	cmp	x21, x27
100dc05f4:     	b.eq	0x100dc0710 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x268>
100dc05f8:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc05fc:     	ldr	x2, [x8, #0xbc8]
100dc0600:     	mov	x0, x20
100dc0604:     	mov	x1, x21
100dc0608:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc060c:     	cbz	x0, 0x100dc0828 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x380>
100dc0610:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc0614:     	ldr	x25, [x25, #0x3a0]
100dc0618:     	cmp	x0, x25
100dc061c:     	b.eq	0x100dc06ec <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x244>
100dc0620:     	mov	w26, #0x0               ; =0
100dc0624:     	cmp	x0, x23
100dc0628:     	b.eq	0x100dc06f0 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x248>
100dc062c:     	cmp	x0, x27
100dc0630:     	b.eq	0x100dc06f0 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x248>
100dc0634:     	ldr	x8, [x0, #0x8]
100dc0638:     	ldr	x9, [x8, #0x60]
100dc063c:     	cbz	x9, 0x100dc06a8 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x200>
100dc0640:     	ldr	x9, [x9, #0x48]
100dc0644:     	cbz	x9, 0x100dc06a8 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x200>
100dc0648:     	mov	x27, x0
100dc064c:     	blr	x9
100dc0650:     	sxtw	x0, w0
100dc0654:     	b	0x100dc06dc <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x234>
100dc0658:     	ldr	q0, [x20, #0x60]
100dc065c:     	str	q0, [sp, #0x30]
100dc0660:     	ldr	x23, [x20, #0x70]
100dc0664:     	str	x23, [sp, #0x40]
100dc0668:     	stp	xzr, xzr, [x20, #0x68]
100dc066c:     	str	xzr, [x20, #0x60]
100dc0670:     	mov	w1, #0x1f               ; =31
100dc0674:     	cbz	x23, 0x100dc0848 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x3a0>
100dc0678:     	ldr	x8, [x23, #0x18]
100dc067c:     	cmp	x8, x22
100dc0680:     	b.eq	0x100dc0884 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x3dc>
100dc0684:     	mov	x0, x22
100dc0688:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc068c:     	str	x23, [x0, #0x10]
100dc0690:     	ldr	x8, [x23]
100dc0694:     	add	x8, x8, #0x1
100dc0698:     	str	x8, [x23]
100dc069c:     	ldr	x8, [sp, #0x40]
100dc06a0:     	cbnz	x8, 0x100dc0858 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x3b0>
100dc06a4:     	b	0x100dc0880 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x3d8>
100dc06a8:     	ldr	x9, [x8, #0x70]
100dc06ac:     	cbz	x9, 0x100dc06c4 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x21c>
100dc06b0:     	ldr	x9, [x9]
100dc06b4:     	cbz	x9, 0x100dc06c4 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x21c>
100dc06b8:     	mov	x27, x0
100dc06bc:     	blr	x9
100dc06c0:     	b	0x100dc06dc <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x234>
100dc06c4:     	ldr	x8, [x8, #0x68]
100dc06c8:     	cbz	x8, 0x100dc06ec <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x244>
100dc06cc:     	ldr	x8, [x8]
100dc06d0:     	cbz	x8, 0x100dc06ec <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x244>
100dc06d4:     	mov	x27, x0
100dc06d8:     	blr	x8
100dc06dc:     	cmp	x0, #0x0
100dc06e0:     	b.le	0x100dc07fc <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x354>
100dc06e4:     	mov	w26, #0x1               ; =1
100dc06e8:     	b	0x100dc0800 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x358>
100dc06ec:     	mov	w26, #0x1               ; =1
100dc06f0:     	ldr	x8, [x0]
100dc06f4:     	subs	x8, x8, #0x1
100dc06f8:     	str	x8, [x0]
100dc06fc:     	b.eq	0x100dc0814 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x36c>
100dc0700:     	cmn	w26, #0x1
100dc0704:     	b.eq	0x100dc0828 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x380>
100dc0708:     	cmp	w26, #0x0
100dc070c:     	csel	x23, x25, x23, eq
100dc0710:     	ldr	x8, [x23]
100dc0714:     	add	x8, x8, #0x1
100dc0718:     	str	x8, [x23]
100dc071c:     	ldr	x8, [x20, #0x38]
100dc0720:     	ldr	x9, [x8, #0x8]
100dc0724:     	ldp	x20, x9, [x9, #0x28]
100dc0728:     	str	x9, [x8, #0x8]
100dc072c:     	mov	w8, #-0x1               ; =-1
100dc0730:     	str	w8, [x20, #0x40]
100dc0734:     	ldr	x0, [x20, #0x10]
100dc0738:     	cbz	x0, 0x100dc0750 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x2a8>
100dc073c:     	str	xzr, [x20, #0x10]
100dc0740:     	ldr	x8, [x0]
100dc0744:     	subs	x8, x8, #0x1
100dc0748:     	str	x8, [x0]
100dc074c:     	b.eq	0x100dc0788 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x2e0>
100dc0750:     	ldr	x8, [x20]
100dc0754:     	subs	x8, x8, #0x1
100dc0758:     	str	x8, [x20]
100dc075c:     	b.eq	0x100dc07a4 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x2fc>
100dc0760:     	str	xzr, [x20, #0x88]
100dc0764:     	ldr	x8, [x21]
100dc0768:     	subs	x8, x8, #0x1
100dc076c:     	str	x8, [x21]
100dc0770:     	b.eq	0x100dc07c8 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x320>
100dc0774:     	ldr	x8, [x19]
100dc0778:     	subs	x8, x8, #0x1
100dc077c:     	str	x8, [x19]
100dc0780:     	b.ne	0x100dc0a0c <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x564>
100dc0784:     	b	0x100dc07e8 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x340>
100dc0788:     	ldr	x8, [x0, #0x8]
100dc078c:     	ldr	x8, [x8, #0x30]
100dc0790:     	blr	x8
100dc0794:     	ldr	x8, [x20]
100dc0798:     	subs	x8, x8, #0x1
100dc079c:     	str	x8, [x20]
100dc07a0:     	b.ne	0x100dc0760 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x2b8>
100dc07a4:     	ldr	x8, [x20, #0x8]
100dc07a8:     	ldr	x8, [x8, #0x30]
100dc07ac:     	mov	x0, x20
100dc07b0:     	blr	x8
100dc07b4:     	str	xzr, [x20, #0x88]
100dc07b8:     	ldr	x8, [x21]
100dc07bc:     	subs	x8, x8, #0x1
100dc07c0:     	str	x8, [x21]
100dc07c4:     	b.ne	0x100dc0774 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x2cc>
100dc07c8:     	ldr	x8, [x21, #0x8]
100dc07cc:     	ldr	x8, [x8, #0x30]
100dc07d0:     	mov	x0, x21
100dc07d4:     	blr	x8
100dc07d8:     	ldr	x8, [x19]
100dc07dc:     	subs	x8, x8, #0x1
100dc07e0:     	str	x8, [x19]
100dc07e4:     	b.ne	0x100dc0a0c <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x564>
100dc07e8:     	ldr	x8, [x19, #0x8]
100dc07ec:     	ldr	x8, [x8, #0x30]
100dc07f0:     	mov	x0, x19
100dc07f4:     	blr	x8
100dc07f8:     	b	0x100dc0a0c <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x564>
100dc07fc:     	csetm	w26, ne
100dc0800:     	mov	x0, x27
100dc0804:     	ldr	x8, [x27]
100dc0808:     	subs	x8, x8, #0x1
100dc080c:     	str	x8, [x27]
100dc0810:     	b.ne	0x100dc0700 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x258>
100dc0814:     	ldr	x8, [x0, #0x8]
100dc0818:     	ldr	x8, [x8, #0x30]
100dc081c:     	blr	x8
100dc0820:     	cmn	w26, #0x1
100dc0824:     	b.ne	0x100dc0708 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x260>
100dc0828:     	ldr	q0, [x20, #0x60]
100dc082c:     	str	q0, [sp, #0x30]
100dc0830:     	ldr	x23, [x20, #0x70]
100dc0834:     	str	x23, [sp, #0x40]
100dc0838:     	stp	xzr, xzr, [x20, #0x68]
100dc083c:     	str	xzr, [x20, #0x60]
100dc0840:     	mov	w1, #0x22               ; =34
100dc0844:     	cbnz	x23, 0x100dc0678 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x1d0>
100dc0848:     	mov	x0, x22
100dc084c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc0850:     	ldr	x8, [sp, #0x40]
100dc0854:     	cbz	x8, 0x100dc0880 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x3d8>
100dc0858:     	ldr	x9, [x8]
100dc085c:     	subs	x9, x9, #0x1
100dc0860:     	str	x9, [x8]
100dc0864:     	b.ne	0x100dc0880 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x3d8>
100dc0868:     	ldr	x9, [x8, #0x8]
100dc086c:     	ldr	x9, [x9, #0x30]
100dc0870:     	mov	x23, x0
100dc0874:     	mov	x0, x8
100dc0878:     	blr	x9
100dc087c:     	mov	x0, x23
100dc0880:     	str	x0, [sp, #0x40]
100dc0884:     	stp	x19, x21, [sp]
100dc0888:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100dc088c:     	add	x1, x1, #0x9e6
100dc0890:     	mov	x0, x22
100dc0894:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100dc0898:     	ldr	x0, [x24, #0xb00]
100dc089c:     	cmp	x22, x0
100dc08a0:     	b.ne	0x100dc08c4 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x41c>
100dc08a4:     	ldr	x8, [x0]
100dc08a8:     	subs	x8, x8, #0x1
100dc08ac:     	str	x8, [x0]
100dc08b0:     	b.ne	0x100dc08c0 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x418>
100dc08b4:     	ldr	x8, [x0, #0x8]
100dc08b8:     	ldr	x8, [x8, #0x30]
100dc08bc:     	blr	x8
100dc08c0:     	str	xzr, [x24, #0xb00]
100dc08c4:     	ldr	x8, [x20, #0x38]
100dc08c8:     	ldr	x9, [x8, #0x8]
100dc08cc:     	ldp	x22, x9, [x9, #0x28]
100dc08d0:     	str	x9, [x8, #0x8]
100dc08d4:     	mov	w8, #-0x1               ; =-1
100dc08d8:     	str	w8, [x22, #0x40]
100dc08dc:     	ldr	x0, [x22, #0x10]
100dc08e0:     	cbz	x0, 0x100dc08f8 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x450>
100dc08e4:     	str	xzr, [x22, #0x10]
100dc08e8:     	ldr	x8, [x0]
100dc08ec:     	subs	x8, x8, #0x1
100dc08f0:     	str	x8, [x0]
100dc08f4:     	b.eq	0x100dc0a30 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x588>
100dc08f8:     	ldr	x8, [x22]
100dc08fc:     	subs	x8, x8, #0x1
100dc0900:     	str	x8, [x22]
100dc0904:     	b.ne	0x100dc0918 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x470>
100dc0908:     	ldr	x8, [x22, #0x8]
100dc090c:     	ldr	x8, [x8, #0x30]
100dc0910:     	mov	x0, x22
100dc0914:     	blr	x8
100dc0918:     	str	xzr, [x22, #0x88]
100dc091c:     	ldr	q0, [sp, #0x30]
100dc0920:     	str	q0, [sp, #0x10]
100dc0924:     	ldr	x8, [sp, #0x40]
100dc0928:     	str	x8, [sp, #0x20]
100dc092c:     	stp	xzr, xzr, [sp, #0x30]
100dc0930:     	str	xzr, [sp, #0x40]
100dc0934:     	cbz	x21, 0x100dc0958 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x4b0>
100dc0938:     	ldr	x8, [x21]
100dc093c:     	subs	x8, x8, #0x1
100dc0940:     	str	x8, [x21]
100dc0944:     	b.ne	0x100dc0958 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x4b0>
100dc0948:     	ldr	x8, [x21, #0x8]
100dc094c:     	ldr	x8, [x8, #0x30]
100dc0950:     	mov	x0, x21
100dc0954:     	blr	x8
100dc0958:     	ldr	q0, [sp, #0x10]
100dc095c:     	str	q0, [sp, #0x30]
100dc0960:     	ldr	x8, [sp, #0x20]
100dc0964:     	str	x8, [sp, #0x40]
100dc0968:     	ldr	x8, [x19]
100dc096c:     	subs	x8, x8, #0x1
100dc0970:     	str	x8, [x19]
100dc0974:     	b.ne	0x100dc0988 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x4e0>
100dc0978:     	ldr	x8, [x19, #0x8]
100dc097c:     	ldr	x8, [x8, #0x30]
100dc0980:     	mov	x0, x19
100dc0984:     	blr	x8
100dc0988:     	ldr	x8, [sp, #0x40]
100dc098c:     	ldp	x0, x21, [x20, #0x60]
100dc0990:     	ldr	x19, [x20, #0x70]
100dc0994:     	ldr	q0, [sp, #0x30]
100dc0998:     	str	q0, [x20, #0x60]
100dc099c:     	str	x8, [x20, #0x70]
100dc09a0:     	cbz	x0, 0x100dc09c0 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x518>
100dc09a4:     	ldr	x8, [x0]
100dc09a8:     	subs	x8, x8, #0x1
100dc09ac:     	str	x8, [x0]
100dc09b0:     	b.ne	0x100dc09c0 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x518>
100dc09b4:     	ldr	x8, [x0, #0x8]
100dc09b8:     	ldr	x8, [x8, #0x30]
100dc09bc:     	blr	x8
100dc09c0:     	cbz	x21, 0x100dc09e4 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x53c>
100dc09c4:     	ldr	x8, [x21]
100dc09c8:     	subs	x8, x8, #0x1
100dc09cc:     	str	x8, [x21]
100dc09d0:     	b.ne	0x100dc09e4 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x53c>
100dc09d4:     	ldr	x8, [x21, #0x8]
100dc09d8:     	ldr	x8, [x8, #0x30]
100dc09dc:     	mov	x0, x21
100dc09e0:     	blr	x8
100dc09e4:     	cbz	x19, 0x100dc0a08 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x560>
100dc09e8:     	ldr	x8, [x19]
100dc09ec:     	subs	x8, x8, #0x1
100dc09f0:     	str	x8, [x19]
100dc09f4:     	b.ne	0x100dc0a08 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x560>
100dc09f8:     	ldr	x8, [x19, #0x8]
100dc09fc:     	ldr	x8, [x8, #0x30]
100dc0a00:     	mov	x0, x19
100dc0a04:     	blr	x8
100dc0a08:     	mov	x23, #0x0               ; =0
100dc0a0c:     	mov	x0, x23
100dc0a10:     	ldp	x29, x30, [sp, #0xa0]
100dc0a14:     	ldp	x20, x19, [sp, #0x90]
100dc0a18:     	ldp	x22, x21, [sp, #0x80]
100dc0a1c:     	ldp	x24, x23, [sp, #0x70]
100dc0a20:     	ldp	x26, x25, [sp, #0x60]
100dc0a24:     	ldp	x28, x27, [sp, #0x50]
100dc0a28:     	add	sp, sp, #0xb0
100dc0a2c:     	ret
100dc0a30:     	ldr	x8, [x0, #0x8]
100dc0a34:     	ldr	x8, [x8, #0x30]
100dc0a38:     	blr	x8
100dc0a3c:     	ldr	x8, [x22]
100dc0a40:     	subs	x8, x8, #0x1
100dc0a44:     	str	x8, [x22]
100dc0a48:     	b.ne	0x100dc0918 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x470>
100dc0a4c:     	b	0x100dc0908 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x460>
100dc0a50:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc0a54:     	ldr	x2, [x8, #0xbc0]
100dc0a58:     	add	x1, sp, #0x30
100dc0a5c:     	mov	x0, x20
100dc0a60:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dc0a64:     	mov	x21, #0x0               ; =0
100dc0a68:     	mov	w1, #0x1f               ; =31
100dc0a6c:     	ldr	x23, [sp, #0x40]
100dc0a70:     	cbnz	x23, 0x100dc0678 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x1d0>
100dc0a74:     	b	0x100dc0848 <_impl_backend$services$remote_url_guard$$$function__3__is_blocked_ip_address+0x3a0>

0000000100dc0b9c <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address>:
100dc0b9c:     	sub	sp, sp, #0xa0
100dc0ba0:     	stp	x26, x25, [sp, #0x50]
100dc0ba4:     	stp	x24, x23, [sp, #0x60]
100dc0ba8:     	stp	x22, x21, [sp, #0x70]
100dc0bac:     	stp	x20, x19, [sp, #0x80]
100dc0bb0:     	stp	x29, x30, [sp, #0x90]
100dc0bb4:     	add	x29, sp, #0x90
100dc0bb8:     	mov	x21, x0
100dc0bbc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc0bc0:     	ldr	x8, [x8, #0x10]
100dc0bc4:     	ldr	x8, [x8]
100dc0bc8:     	str	x8, [sp, #0x48]
100dc0bcc:     	ldr	x19, [x2]
100dc0bd0:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
100dc0bd4:     	mov	x20, x0
100dc0bd8:     	stp	xzr, xzr, [sp, #0x10]
100dc0bdc:     	str	xzr, [sp, #0x20]
100dc0be0:     	adrp	x25, 0x102620000 <_mod_consts+0x1008>
100dc0be4:     	ldr	x22, [x25, #0xb10]
100dc0be8:     	cbz	x22, 0x100dc0c28 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x8c>
100dc0bec:     	ldr	x8, [x22]
100dc0bf0:     	cmp	x8, #0x2
100dc0bf4:     	b.lt	0x100dc0c04 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x68>
100dc0bf8:     	sub	x8, x8, #0x1
100dc0bfc:     	str	x8, [x22]
100dc0c00:     	b	0x100dc0c28 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x8c>
100dc0c04:     	ldr	x9, [x22, #0x10]
100dc0c08:     	cbz	x9, 0x100dc0c50 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0xb4>
100dc0c0c:     	subs	x8, x8, #0x1
100dc0c10:     	str	x8, [x22]
100dc0c14:     	b.ne	0x100dc0c28 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x8c>
100dc0c18:     	ldr	x8, [x22, #0x8]
100dc0c1c:     	ldr	x8, [x8, #0x30]
100dc0c20:     	mov	x0, x22
100dc0c24:     	blr	x8
100dc0c28:     	adrp	x23, 0x102620000 <_mod_consts+0x1008>
100dc0c2c:     	add	x23, x23, #0xad0
100dc0c30:     	ldr	x1, [x23]
100dc0c34:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dc0c38:     	ldr	x2, [x8, #0xd60]
100dc0c3c:     	mov	x0, x21
100dc0c40:     	mov	w3, #0x10               ; =16
100dc0c44:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100dc0c48:     	mov	x22, x0
100dc0c4c:     	str	x0, [x23, #0x40]
100dc0c50:     	ldr	x9, [x21, #0x38]
100dc0c54:     	add	x10, x22, #0x58
100dc0c58:     	ldr	x8, [x9, #0x8]
100dc0c5c:     	str	x8, [x22, #0x88]
100dc0c60:     	str	x10, [x9, #0x8]
100dc0c64:     	cbz	x8, 0x100dc0cb0 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x114>
100dc0c68:     	ldrb	w9, [x8, #0x45]
100dc0c6c:     	cmp	w9, #0x1
100dc0c70:     	b.eq	0x100dc0c90 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0xf4>
100dc0c74:     	ldr	x9, [x8, #0x38]
100dc0c78:     	ldr	x10, [x8, #0x20]
100dc0c7c:     	ldrsw	x11, [x10, #0xa8]
100dc0c80:     	add	x10, x10, x11, lsl #1
100dc0c84:     	add	x10, x10, #0xb8
100dc0c88:     	cmp	x9, x10
100dc0c8c:     	b.lo	0x100dc0cb0 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x114>
100dc0c90:     	ldr	x9, [x22, #0x80]
100dc0c94:     	cbz	x9, 0x100dc0cb0 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x114>
100dc0c98:     	ldr	x8, [x8, #0x28]
100dc0c9c:     	str	x8, [x9, #0x10]
100dc0ca0:     	cbz	x8, 0x100dc0cb0 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x114>
100dc0ca4:     	ldr	x9, [x8]
100dc0ca8:     	add	x9, x9, #0x1
100dc0cac:     	str	x9, [x8]
100dc0cb0:     	str	wzr, [x22, #0x40]
100dc0cb4:     	ldr	x8, [x22]
100dc0cb8:     	add	x8, x8, #0x1
100dc0cbc:     	str	x8, [x22]
100dc0cc0:     	bl	0x100dc0a78 <_module_var_accessor_backend$services$remote_url_guard$_parse_ip_address>
100dc0cc4:     	cbz	x0, 0x100dc11ac <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x610>
100dc0cc8:     	mov	x1, x0
100dc0ccc:     	mov	w8, #0x26               ; =38
100dc0cd0:     	str	w8, [x22, #0x28]
100dc0cd4:     	mov	x0, x21
100dc0cd8:     	mov	x2, x19
100dc0cdc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100dc0ce0:     	cbz	x0, 0x100dc0d94 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x1f8>
100dc0ce4:     	ldr	x8, [x20, #0x10]
100dc0ce8:     	str	x0, [x20, #0x10]
100dc0cec:     	cbz	x8, 0x100dc0d14 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x178>
100dc0cf0:     	ldr	x9, [x8]
100dc0cf4:     	subs	x9, x9, #0x1
100dc0cf8:     	str	x9, [x8]
100dc0cfc:     	b.ne	0x100dc0d14 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x178>
100dc0d00:     	ldr	x9, [x8, #0x8]
100dc0d04:     	ldr	x9, [x9, #0x30]
100dc0d08:     	mov	x0, x8
100dc0d0c:     	blr	x9
100dc0d10:     	ldr	x0, [x20, #0x10]
100dc0d14:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc0d18:     	ldr	x8, [x8, #0x388]
100dc0d1c:     	cmp	x0, x8
100dc0d20:     	b.ne	0x100dc1054 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x4b8>
100dc0d24:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc0d28:     	ldr	x23, [x23, #0x380]
100dc0d2c:     	ldr	x8, [x23]
100dc0d30:     	add	x8, x8, #0x1
100dc0d34:     	str	x8, [x23]
100dc0d38:     	ldr	x8, [x21, #0x38]
100dc0d3c:     	ldr	x9, [x8, #0x8]
100dc0d40:     	ldp	x21, x9, [x9, #0x28]
100dc0d44:     	str	x9, [x8, #0x8]
100dc0d48:     	mov	w8, #-0x1               ; =-1
100dc0d4c:     	str	w8, [x21, #0x40]
100dc0d50:     	ldr	x0, [x21, #0x10]
100dc0d54:     	cbz	x0, 0x100dc0d6c <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x1d0>
100dc0d58:     	str	xzr, [x21, #0x10]
100dc0d5c:     	ldr	x8, [x0]
100dc0d60:     	subs	x8, x8, #0x1
100dc0d64:     	str	x8, [x0]
100dc0d68:     	b.eq	0x100dc0f8c <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x3f0>
100dc0d6c:     	ldr	x8, [x21]
100dc0d70:     	subs	x8, x8, #0x1
100dc0d74:     	str	x8, [x21]
100dc0d78:     	b.eq	0x100dc0fa8 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x40c>
100dc0d7c:     	str	xzr, [x21, #0x88]
100dc0d80:     	ldr	x8, [x20]
100dc0d84:     	subs	x8, x8, #0x1
100dc0d88:     	str	x8, [x20]
100dc0d8c:     	b.ne	0x100dc0fdc <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x440>
100dc0d90:     	b	0x100dc0fcc <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x430>
100dc0d94:     	ldr	q0, [x21, #0x60]
100dc0d98:     	str	q0, [sp, #0x10]
100dc0d9c:     	ldr	x8, [x21, #0x70]
100dc0da0:     	str	x8, [sp, #0x20]
100dc0da4:     	stp	xzr, xzr, [x21, #0x68]
100dc0da8:     	str	xzr, [x21, #0x60]
100dc0dac:     	mov	w1, #0x26               ; =38
100dc0db0:     	ldr	x23, [sp, #0x20]
100dc0db4:     	cbz	x23, 0x100dc0de8 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x24c>
100dc0db8:     	ldr	x8, [x23, #0x18]
100dc0dbc:     	cmp	x8, x22
100dc0dc0:     	b.eq	0x100dc0e24 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x288>
100dc0dc4:     	mov	x0, x22
100dc0dc8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc0dcc:     	str	x23, [x0, #0x10]
100dc0dd0:     	ldr	x8, [x23]
100dc0dd4:     	add	x8, x8, #0x1
100dc0dd8:     	str	x8, [x23]
100dc0ddc:     	ldr	x8, [sp, #0x20]
100dc0de0:     	cbnz	x8, 0x100dc0df8 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x25c>
100dc0de4:     	b	0x100dc0e20 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x284>
100dc0de8:     	mov	x0, x22
100dc0dec:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc0df0:     	ldr	x8, [sp, #0x20]
100dc0df4:     	cbz	x8, 0x100dc0e20 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x284>
100dc0df8:     	ldr	x9, [x8]
100dc0dfc:     	subs	x9, x9, #0x1
100dc0e00:     	str	x9, [x8]
100dc0e04:     	b.ne	0x100dc0e20 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x284>
100dc0e08:     	ldr	x9, [x8, #0x8]
100dc0e0c:     	ldr	x9, [x9, #0x30]
100dc0e10:     	mov	x23, x0
100dc0e14:     	mov	x0, x8
100dc0e18:     	blr	x9
100dc0e1c:     	mov	x0, x23
100dc0e20:     	str	x0, [sp, #0x20]
100dc0e24:     	stp	x19, x20, [sp]
100dc0e28:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100dc0e2c:     	add	x1, x1, #0xc28
100dc0e30:     	mov	x0, x22
100dc0e34:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100dc0e38:     	ldr	x0, [x25, #0xb10]
100dc0e3c:     	cmp	x22, x0
100dc0e40:     	b.ne	0x100dc0e64 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x2c8>
100dc0e44:     	ldr	x8, [x0]
100dc0e48:     	subs	x8, x8, #0x1
100dc0e4c:     	str	x8, [x0]
100dc0e50:     	b.ne	0x100dc0e60 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x2c4>
100dc0e54:     	ldr	x8, [x0, #0x8]
100dc0e58:     	ldr	x8, [x8, #0x30]
100dc0e5c:     	blr	x8
100dc0e60:     	str	xzr, [x25, #0xb10]
100dc0e64:     	ldr	x8, [x21, #0x38]
100dc0e68:     	ldr	x9, [x8, #0x8]
100dc0e6c:     	ldp	x22, x9, [x9, #0x28]
100dc0e70:     	str	x9, [x8, #0x8]
100dc0e74:     	mov	w8, #-0x1               ; =-1
100dc0e78:     	str	w8, [x22, #0x40]
100dc0e7c:     	ldr	x0, [x22, #0x10]
100dc0e80:     	cbz	x0, 0x100dc0e98 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x2fc>
100dc0e84:     	str	xzr, [x22, #0x10]
100dc0e88:     	ldr	x8, [x0]
100dc0e8c:     	subs	x8, x8, #0x1
100dc0e90:     	str	x8, [x0]
100dc0e94:     	b.eq	0x100dc1034 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x498>
100dc0e98:     	ldr	x8, [x22]
100dc0e9c:     	subs	x8, x8, #0x1
100dc0ea0:     	str	x8, [x22]
100dc0ea4:     	b.ne	0x100dc0eb8 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x31c>
100dc0ea8:     	ldr	x8, [x22, #0x8]
100dc0eac:     	ldr	x8, [x8, #0x30]
100dc0eb0:     	mov	x0, x22
100dc0eb4:     	blr	x8
100dc0eb8:     	str	xzr, [x22, #0x88]
100dc0ebc:     	ldr	q0, [sp, #0x10]
100dc0ec0:     	str	q0, [sp, #0x30]
100dc0ec4:     	ldr	x8, [sp, #0x20]
100dc0ec8:     	str	x8, [sp, #0x40]
100dc0ecc:     	stp	xzr, xzr, [sp, #0x10]
100dc0ed0:     	str	xzr, [sp, #0x20]
100dc0ed4:     	ldr	x8, [x20]
100dc0ed8:     	subs	x8, x8, #0x1
100dc0edc:     	str	x8, [x20]
100dc0ee0:     	b.ne	0x100dc0ef4 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x358>
100dc0ee4:     	ldr	x8, [x20, #0x8]
100dc0ee8:     	ldr	x8, [x8, #0x30]
100dc0eec:     	mov	x0, x20
100dc0ef0:     	blr	x8
100dc0ef4:     	ldr	q0, [sp, #0x30]
100dc0ef8:     	str	q0, [sp, #0x10]
100dc0efc:     	ldr	x8, [sp, #0x40]
100dc0f00:     	str	x8, [sp, #0x20]
100dc0f04:     	ldr	x8, [x19]
100dc0f08:     	subs	x8, x8, #0x1
100dc0f0c:     	str	x8, [x19]
100dc0f10:     	b.ne	0x100dc0f24 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x388>
100dc0f14:     	ldr	x8, [x19, #0x8]
100dc0f18:     	ldr	x8, [x8, #0x30]
100dc0f1c:     	mov	x0, x19
100dc0f20:     	blr	x8
100dc0f24:     	ldr	x8, [sp, #0x20]
100dc0f28:     	ldp	x0, x20, [x21, #0x60]
100dc0f2c:     	ldr	x19, [x21, #0x70]
100dc0f30:     	ldr	q0, [sp, #0x10]
100dc0f34:     	str	q0, [x21, #0x60]
100dc0f38:     	str	x8, [x21, #0x70]
100dc0f3c:     	cbz	x0, 0x100dc0f5c <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x3c0>
100dc0f40:     	ldr	x8, [x0]
100dc0f44:     	subs	x8, x8, #0x1
100dc0f48:     	str	x8, [x0]
100dc0f4c:     	b.ne	0x100dc0f5c <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x3c0>
100dc0f50:     	ldr	x8, [x0, #0x8]
100dc0f54:     	ldr	x8, [x8, #0x30]
100dc0f58:     	blr	x8
100dc0f5c:     	cbz	x20, 0x100dc0f80 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x3e4>
100dc0f60:     	ldr	x8, [x20]
100dc0f64:     	subs	x8, x8, #0x1
100dc0f68:     	str	x8, [x20]
100dc0f6c:     	b.ne	0x100dc0f80 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x3e4>
100dc0f70:     	ldr	x8, [x20, #0x8]
100dc0f74:     	ldr	x8, [x8, #0x30]
100dc0f78:     	mov	x0, x20
100dc0f7c:     	blr	x8
100dc0f80:     	mov	x23, #0x0               ; =0
100dc0f84:     	cbnz	x19, 0x100dc0fdc <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x440>
100dc0f88:     	b	0x100dc0ffc <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x460>
100dc0f8c:     	ldr	x8, [x0, #0x8]
100dc0f90:     	ldr	x8, [x8, #0x30]
100dc0f94:     	blr	x8
100dc0f98:     	ldr	x8, [x21]
100dc0f9c:     	subs	x8, x8, #0x1
100dc0fa0:     	str	x8, [x21]
100dc0fa4:     	b.ne	0x100dc0d7c <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x1e0>
100dc0fa8:     	ldr	x8, [x21, #0x8]
100dc0fac:     	ldr	x8, [x8, #0x30]
100dc0fb0:     	mov	x0, x21
100dc0fb4:     	blr	x8
100dc0fb8:     	str	xzr, [x21, #0x88]
100dc0fbc:     	ldr	x8, [x20]
100dc0fc0:     	subs	x8, x8, #0x1
100dc0fc4:     	str	x8, [x20]
100dc0fc8:     	b.ne	0x100dc0fdc <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x440>
100dc0fcc:     	ldr	x8, [x20, #0x8]
100dc0fd0:     	ldr	x8, [x8, #0x30]
100dc0fd4:     	mov	x0, x20
100dc0fd8:     	blr	x8
100dc0fdc:     	ldr	x8, [x19]
100dc0fe0:     	subs	x8, x8, #0x1
100dc0fe4:     	str	x8, [x19]
100dc0fe8:     	b.ne	0x100dc0ffc <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x460>
100dc0fec:     	ldr	x8, [x19, #0x8]
100dc0ff0:     	ldr	x8, [x8, #0x30]
100dc0ff4:     	mov	x0, x19
100dc0ff8:     	blr	x8
100dc0ffc:     	ldr	x8, [sp, #0x48]
100dc1000:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc1004:     	ldr	x9, [x9, #0x10]
100dc1008:     	ldr	x9, [x9]
100dc100c:     	cmp	x9, x8
100dc1010:     	b.ne	0x100dc1228 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x68c>
100dc1014:     	mov	x0, x23
100dc1018:     	ldp	x29, x30, [sp, #0x90]
100dc101c:     	ldp	x20, x19, [sp, #0x80]
100dc1020:     	ldp	x22, x21, [sp, #0x70]
100dc1024:     	ldp	x24, x23, [sp, #0x60]
100dc1028:     	ldp	x26, x25, [sp, #0x50]
100dc102c:     	add	sp, sp, #0xa0
100dc1030:     	ret
100dc1034:     	ldr	x8, [x0, #0x8]
100dc1038:     	ldr	x8, [x8, #0x30]
100dc103c:     	blr	x8
100dc1040:     	ldr	x8, [x22]
100dc1044:     	subs	x8, x8, #0x1
100dc1048:     	str	x8, [x22]
100dc104c:     	b.ne	0x100dc0eb8 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x31c>
100dc1050:     	b	0x100dc0ea8 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x30c>
100dc1054:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dc1058:     	ldr	x0, [x8, #0xd68]
100dc105c:     	ldr	x23, [x0, #0x20]
100dc1060:     	ldrb	w8, [x23, #0xa]
100dc1064:     	cbz	w8, 0x100dc11c4 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x628>
100dc1068:     	ldr	w8, [x23, #0xc]
100dc106c:     	cbnz	w8, 0x100dc1084 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x4e8>
100dc1070:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100dc1074:     	ldr	w8, [x9, #0xfc]
100dc1078:     	add	w10, w8, #0x1
100dc107c:     	str	w10, [x9, #0xfc]
100dc1080:     	str	w8, [x23, #0xc]
100dc1084:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100dc1088:     	ldr	w10, [x9, #0x104]
100dc108c:     	cmp	w8, w10
100dc1090:     	b.ne	0x100dc10a0 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x504>
100dc1094:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc1098:     	ldr	x0, [x8, #0xb18]
100dc109c:     	b	0x100dc10c0 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x524>
100dc10a0:     	str	w8, [x9, #0x104]
100dc10a4:     	adrp	x24, 0x102620000 <_mod_consts+0x1008>
100dc10a8:     	add	x24, x24, #0xb18
100dc10ac:     	ldr	x1, [x24, #0xb8]
100dc10b0:     	ldr	x2, [x1, #0x18]
100dc10b4:     	mov	x0, x23
100dc10b8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100dc10bc:     	str	x0, [x24]
100dc10c0:     	tbnz	x0, #0x3f, 0x100dc1204 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x668>
100dc10c4:     	ldrb	w8, [x23, #0x9]
100dc10c8:     	mov	w9, #0x1                ; =1
100dc10cc:     	lsl	x8, x9, x8
100dc10d0:     	add	x8, x23, x8
100dc10d4:     	add	x24, x8, #0x20
100dc10d8:     	add	x8, x24, x0, lsl #4
100dc10dc:     	ldr	x0, [x8, #0x8]
100dc10e0:     	cbz	x0, 0x100dc11d8 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x63c>
100dc10e4:     	bl	0x1024bf648 <_MAKE_ITERATOR>
100dc10e8:     	cbz	x0, 0x100dc118c <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x5f0>
100dc10ec:     	mov	x23, x0
100dc10f0:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100dc10f4:     	stp	x0, x20, [sp, #0x30]
100dc10f8:     	ldr	x8, [x20]
100dc10fc:     	add	x8, x8, #0x1
100dc1100:     	str	x8, [x20]
100dc1104:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dc1108:     	ldr	x1, [x8, #0xd60]
100dc110c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc1110:     	add	x8, x8, #0xaa8
100dc1114:     	ldp	x2, x3, [x8, #0x140]
100dc1118:     	ldr	x4, [x8]
100dc111c:     	adrp	x0, 0x100dc1000 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x464>
100dc1120:     	add	x0, x0, #0x22c
100dc1124:     	add	x5, sp, #0x30
100dc1128:     	mov	w6, #0x2                ; =2
100dc112c:     	mov	w7, #0x478              ; =1144
100dc1130:     	bl	0x102405f44 <_Nuitka_Generator_New>
100dc1134:     	mov	x24, x0
100dc1138:     	ldr	x8, [x23]
100dc113c:     	subs	x8, x8, #0x1
100dc1140:     	str	x8, [x23]
100dc1144:     	b.ne	0x100dc1158 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x5bc>
100dc1148:     	ldr	x8, [x23, #0x8]
100dc114c:     	ldr	x8, [x8, #0x30]
100dc1150:     	mov	x0, x23
100dc1154:     	blr	x8
100dc1158:     	mov	x0, x21
100dc115c:     	mov	x1, x24
100dc1160:     	bl	0x10256facc <_BUILTIN_ANY>
100dc1164:     	mov	x23, x0
100dc1168:     	ldr	x8, [x24]
100dc116c:     	subs	x8, x8, #0x1
100dc1170:     	str	x8, [x24]
100dc1174:     	b.ne	0x100dc1188 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x5ec>
100dc1178:     	ldr	x8, [x24, #0x8]
100dc117c:     	ldr	x8, [x8, #0x30]
100dc1180:     	mov	x0, x24
100dc1184:     	blr	x8
100dc1188:     	cbnz	x23, 0x100dc0d38 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x19c>
100dc118c:     	ldr	q0, [x21, #0x60]
100dc1190:     	str	q0, [sp, #0x10]
100dc1194:     	ldr	x8, [x21, #0x70]
100dc1198:     	str	x8, [sp, #0x20]
100dc119c:     	stp	xzr, xzr, [x21, #0x68]
100dc11a0:     	str	xzr, [x21, #0x60]
100dc11a4:     	mov	w1, #0x29               ; =41
100dc11a8:     	b	0x100dc0db0 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x214>
100dc11ac:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc11b0:     	ldr	x2, [x8, #0xbc0]
100dc11b4:     	add	x1, sp, #0x10
100dc11b8:     	mov	x0, x21
100dc11bc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dc11c0:     	b	0x100dc0dac <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x210>
100dc11c4:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc11c8:     	ldr	x1, [x8, #0xbd0]
100dc11cc:     	bl	0x100dbe9f8 <_GET_STRING_DICT_VALUE>
100dc11d0:     	cbnz	x0, 0x100dc10e4 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x548>
100dc11d4:     	b	0x100dc1204 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x668>
100dc11d8:     	adrp	x26, 0x102620000 <_mod_consts+0x1008>
100dc11dc:     	add	x26, x26, #0xb18
100dc11e0:     	ldr	x1, [x26, #0xb8]
100dc11e4:     	ldr	x2, [x1, #0x18]
100dc11e8:     	mov	x0, x23
100dc11ec:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100dc11f0:     	str	x0, [x26]
100dc11f4:     	tbnz	x0, #0x3f, 0x100dc1204 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x668>
100dc11f8:     	add	x8, x24, x0, lsl #4
100dc11fc:     	ldr	x0, [x8, #0x8]
100dc1200:     	cbnz	x0, 0x100dc10e4 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x548>
100dc1204:     	add	x1, sp, #0x10
100dc1208:     	add	x2, sp, #0x30
100dc120c:     	mov	x0, x21
100dc1210:     	bl	0x1024bf90c <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address.cold.1>
100dc1214:     	tbz	w0, #0x0, 0x100dc1220 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x684>
100dc1218:     	mov	w1, #0x2b               ; =43
100dc121c:     	b	0x100dc0db0 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x214>
100dc1220:     	ldr	x0, [sp, #0x30]
100dc1224:     	b	0x100dc10e4 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address+0x548>
100dc1228:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100dc2158 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant>:
100dc2158:     	sub	sp, sp, #0x90
100dc215c:     	stp	x26, x25, [sp, #0x40]
100dc2160:     	stp	x24, x23, [sp, #0x50]
100dc2164:     	stp	x22, x21, [sp, #0x60]
100dc2168:     	stp	x20, x19, [sp, #0x70]
100dc216c:     	stp	x29, x30, [sp, #0x80]
100dc2170:     	add	x29, sp, #0x80
100dc2174:     	mov	x20, x0
100dc2178:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc217c:     	ldr	x8, [x8, #0x10]
100dc2180:     	ldr	x8, [x8]
100dc2184:     	str	x8, [sp, #0x38]
100dc2188:     	ldr	x19, [x2]
100dc218c:     	adrp	x26, 0x102620000 <_mod_consts+0x1008>
100dc2190:     	ldr	x21, [x26, #0xb28]
100dc2194:     	cbz	x21, 0x100dc21d4 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x7c>
100dc2198:     	ldr	x8, [x21]
100dc219c:     	cmp	x8, #0x2
100dc21a0:     	b.lt	0x100dc21b0 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x58>
100dc21a4:     	sub	x8, x8, #0x1
100dc21a8:     	str	x8, [x21]
100dc21ac:     	b	0x100dc21d4 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x7c>
100dc21b0:     	ldr	x9, [x21, #0x10]
100dc21b4:     	cbz	x9, 0x100dc21fc <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0xa4>
100dc21b8:     	subs	x8, x8, #0x1
100dc21bc:     	str	x8, [x21]
100dc21c0:     	b.ne	0x100dc21d4 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x7c>
100dc21c4:     	ldr	x8, [x21, #0x8]
100dc21c8:     	ldr	x8, [x8, #0x30]
100dc21cc:     	mov	x0, x21
100dc21d0:     	blr	x8
100dc21d4:     	adrp	x22, 0x102620000 <_mod_consts+0x1008>
100dc21d8:     	add	x22, x22, #0xab8
100dc21dc:     	ldr	x1, [x22]
100dc21e0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dc21e4:     	ldr	x2, [x8, #0xd60]
100dc21e8:     	mov	x0, x20
100dc21ec:     	mov	w3, #0x18               ; =24
100dc21f0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100dc21f4:     	mov	x21, x0
100dc21f8:     	str	x0, [x22, #0x70]
100dc21fc:     	ldr	x9, [x20, #0x38]
100dc2200:     	add	x10, x21, #0x58
100dc2204:     	ldr	x8, [x9, #0x8]
100dc2208:     	str	x8, [x21, #0x88]
100dc220c:     	str	x10, [x9, #0x8]
100dc2210:     	cbz	x8, 0x100dc225c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x104>
100dc2214:     	ldrb	w9, [x8, #0x45]
100dc2218:     	cmp	w9, #0x1
100dc221c:     	b.eq	0x100dc223c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0xe4>
100dc2220:     	ldr	x9, [x8, #0x38]
100dc2224:     	ldr	x10, [x8, #0x20]
100dc2228:     	ldrsw	x11, [x10, #0xa8]
100dc222c:     	add	x10, x10, x11, lsl #1
100dc2230:     	add	x10, x10, #0xb8
100dc2234:     	cmp	x9, x10
100dc2238:     	b.lo	0x100dc225c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x104>
100dc223c:     	ldr	x9, [x21, #0x80]
100dc2240:     	cbz	x9, 0x100dc225c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x104>
100dc2244:     	ldr	x8, [x8, #0x28]
100dc2248:     	str	x8, [x9, #0x10]
100dc224c:     	cbz	x8, 0x100dc225c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x104>
100dc2250:     	ldr	x9, [x8]
100dc2254:     	add	x9, x9, #0x1
100dc2258:     	str	x9, [x8]
100dc225c:     	str	wzr, [x21, #0x40]
100dc2260:     	ldr	x8, [x21]
100dc2264:     	add	x8, x8, #0x1
100dc2268:     	str	x8, [x21]
100dc226c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc2270:     	ldr	x25, [x25, #0x3a0]
100dc2274:     	cmp	x19, x25
100dc2278:     	b.eq	0x100dc22cc <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x174>
100dc227c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc2280:     	ldr	x8, [x8, #0x380]
100dc2284:     	cmp	x19, x8
100dc2288:     	b.eq	0x100dc231c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x1c4>
100dc228c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc2290:     	ldr	x8, [x8, #0x388]
100dc2294:     	cmp	x19, x8
100dc2298:     	b.eq	0x100dc231c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x1c4>
100dc229c:     	ldr	x8, [x19, #0x8]
100dc22a0:     	ldr	x9, [x8, #0x60]
100dc22a4:     	cbz	x9, 0x100dc22d4 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x17c>
100dc22a8:     	ldr	x9, [x9, #0x48]
100dc22ac:     	cbz	x9, 0x100dc22d4 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x17c>
100dc22b0:     	mov	x0, x19
100dc22b4:     	blr	x9
100dc22b8:     	sxtw	x0, w0
100dc22bc:     	mov	x8, x19
100dc22c0:     	cmp	x0, #0x0
100dc22c4:     	b.gt	0x100dc2328 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x1d0>
100dc22c8:     	b	0x100dc2310 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x1b8>
100dc22cc:     	mov	x8, x25
100dc22d0:     	b	0x100dc2328 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x1d0>
100dc22d4:     	ldr	x9, [x8, #0x70]
100dc22d8:     	cbz	x9, 0x100dc22e4 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x18c>
100dc22dc:     	ldr	x9, [x9]
100dc22e0:     	cbnz	x9, 0x100dc22fc <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x1a4>
100dc22e4:     	ldr	x9, [x8, #0x68]
100dc22e8:     	mov	x8, x19
100dc22ec:     	cbz	x9, 0x100dc2328 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x1d0>
100dc22f0:     	ldr	x9, [x9]
100dc22f4:     	mov	x8, x19
100dc22f8:     	cbz	x9, 0x100dc2328 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x1d0>
100dc22fc:     	mov	x0, x19
100dc2300:     	blr	x9
100dc2304:     	mov	x8, x19
100dc2308:     	cmp	x0, #0x0
100dc230c:     	b.gt	0x100dc2328 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x1d0>
100dc2310:     	cbz	x0, 0x100dc231c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x1c4>
100dc2314:     	mov	x22, #0x0               ; =0
100dc2318:     	b	0x100dc249c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x344>
100dc231c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc2320:     	add	x8, x8, #0xf78
100dc2324:     	ldr	x8, [x8, #0x48]
100dc2328:     	mov	x0, x8
100dc232c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100dc2330:     	mov	x22, x0
100dc2334:     	cbz	x0, 0x100dc249c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x344>
100dc2338:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc233c:     	ldr	x2, [x8, #0xb88]
100dc2340:     	mov	x0, x20
100dc2344:     	mov	x1, x22
100dc2348:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc234c:     	mov	x23, x0
100dc2350:     	ldr	x8, [x22]
100dc2354:     	subs	x8, x8, #0x1
100dc2358:     	str	x8, [x22]
100dc235c:     	b.eq	0x100dc2368 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x210>
100dc2360:     	cbnz	x23, 0x100dc237c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x224>
100dc2364:     	b	0x100dc2480 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x328>
100dc2368:     	ldr	x8, [x22, #0x8]
100dc236c:     	ldr	x8, [x8, #0x30]
100dc2370:     	mov	x0, x22
100dc2374:     	blr	x8
100dc2378:     	cbz	x23, 0x100dc2480 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x328>
100dc237c:     	mov	w8, #0x30               ; =48
100dc2380:     	str	w8, [x21, #0x28]
100dc2384:     	mov	x0, x20
100dc2388:     	mov	x1, x23
100dc238c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100dc2390:     	mov	x22, x0
100dc2394:     	ldr	x8, [x23]
100dc2398:     	subs	x8, x8, #0x1
100dc239c:     	str	x8, [x23]
100dc23a0:     	b.eq	0x100dc23ac <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x254>
100dc23a4:     	cbnz	x22, 0x100dc23c0 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x268>
100dc23a8:     	b	0x100dc249c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x344>
100dc23ac:     	ldr	x8, [x23, #0x8]
100dc23b0:     	ldr	x8, [x8, #0x30]
100dc23b4:     	mov	x0, x23
100dc23b8:     	blr	x8
100dc23bc:     	cbz	x22, 0x100dc249c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x344>
100dc23c0:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc23c4:     	add	x24, x24, #0xf78
100dc23c8:     	ldr	x2, [x24, #0x1b8]
100dc23cc:     	mov	x0, x20
100dc23d0:     	mov	x1, x22
100dc23d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc23d8:     	mov	x23, x0
100dc23dc:     	ldr	x8, [x22]
100dc23e0:     	subs	x8, x8, #0x1
100dc23e4:     	str	x8, [x22]
100dc23e8:     	b.eq	0x100dc246c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x314>
100dc23ec:     	cbz	x23, 0x100dc2480 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x328>
100dc23f0:     	mov	w8, #0x30               ; =48
100dc23f4:     	str	w8, [x21, #0x28]
100dc23f8:     	mov	x0, x20
100dc23fc:     	mov	x1, x23
100dc2400:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100dc2404:     	mov	x22, x0
100dc2408:     	ldr	x8, [x23]
100dc240c:     	subs	x8, x8, #0x1
100dc2410:     	str	x8, [x23]
100dc2414:     	b.eq	0x100dc2488 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x330>
100dc2418:     	cbz	x22, 0x100dc249c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x344>
100dc241c:     	cmp	x22, x25
100dc2420:     	b.eq	0x100dc2738 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x5e0>
100dc2424:     	mov	x23, #0x0               ; =0
100dc2428:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc242c:     	ldr	x8, [x8, #0x380]
100dc2430:     	cmp	x22, x8
100dc2434:     	b.eq	0x100dc2824 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x6cc>
100dc2438:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc243c:     	ldr	x8, [x8, #0x388]
100dc2440:     	cmp	x22, x8
100dc2444:     	b.eq	0x100dc2824 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x6cc>
100dc2448:     	ldr	x8, [x22, #0x8]
100dc244c:     	ldr	x9, [x8, #0x60]
100dc2450:     	cbz	x9, 0x100dc26fc <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x5a4>
100dc2454:     	ldr	x9, [x9, #0x48]
100dc2458:     	cbz	x9, 0x100dc26fc <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x5a4>
100dc245c:     	mov	x0, x22
100dc2460:     	blr	x9
100dc2464:     	sxtw	x0, w0
100dc2468:     	b	0x100dc2730 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x5d8>
100dc246c:     	ldr	x8, [x22, #0x8]
100dc2470:     	ldr	x8, [x8, #0x30]
100dc2474:     	mov	x0, x22
100dc2478:     	blr	x8
100dc247c:     	cbnz	x23, 0x100dc23f0 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x298>
100dc2480:     	mov	x22, #0x0               ; =0
100dc2484:     	b	0x100dc24a0 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x348>
100dc2488:     	ldr	x8, [x23, #0x8]
100dc248c:     	ldr	x8, [x8, #0x30]
100dc2490:     	mov	x0, x23
100dc2494:     	blr	x8
100dc2498:     	cbnz	x22, 0x100dc241c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x2c4>
100dc249c:     	mov	x23, #0x0               ; =0
100dc24a0:     	ldr	q0, [x20, #0x60]
100dc24a4:     	str	q0, [sp, #0x20]
100dc24a8:     	ldr	x24, [x20, #0x70]
100dc24ac:     	str	xzr, [x20, #0x70]
100dc24b0:     	mov	w1, #0x30               ; =48
100dc24b4:     	stp	xzr, xzr, [x20, #0x60]
100dc24b8:     	cbz	x24, 0x100dc24f4 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x39c>
100dc24bc:     	ldr	x8, [x24, #0x18]
100dc24c0:     	cmp	x8, x21
100dc24c4:     	b.eq	0x100dc2504 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x3ac>
100dc24c8:     	mov	x0, x21
100dc24cc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc24d0:     	mov	x25, x0
100dc24d4:     	str	x24, [x0, #0x10]
100dc24d8:     	ldr	x8, [x24]
100dc24dc:     	cbnz	x8, 0x100dc2508 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x3b0>
100dc24e0:     	ldr	x8, [x24, #0x8]
100dc24e4:     	ldr	x8, [x8, #0x30]
100dc24e8:     	mov	x0, x24
100dc24ec:     	blr	x8
100dc24f0:     	b	0x100dc2508 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x3b0>
100dc24f4:     	mov	x0, x21
100dc24f8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc24fc:     	mov	x25, x0
100dc2500:     	b	0x100dc2508 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x3b0>
100dc2504:     	mov	x25, x24
100dc2508:     	stp	x22, x23, [sp, #0x8]
100dc250c:     	str	x19, [sp]
100dc2510:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100dc2514:     	add	x1, x1, #0x97d
100dc2518:     	mov	x0, x21
100dc251c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100dc2520:     	ldr	x0, [x26, #0xb28]
100dc2524:     	cmp	x21, x0
100dc2528:     	b.ne	0x100dc254c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x3f4>
100dc252c:     	ldr	x8, [x0]
100dc2530:     	subs	x8, x8, #0x1
100dc2534:     	str	x8, [x0]
100dc2538:     	b.ne	0x100dc2548 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x3f0>
100dc253c:     	ldr	x8, [x0, #0x8]
100dc2540:     	ldr	x8, [x8, #0x30]
100dc2544:     	blr	x8
100dc2548:     	str	xzr, [x26, #0xb28]
100dc254c:     	ldr	x8, [x20, #0x38]
100dc2550:     	ldr	x9, [x8, #0x8]
100dc2554:     	ldp	x21, x9, [x9, #0x28]
100dc2558:     	str	x9, [x8, #0x8]
100dc255c:     	mov	w8, #-0x1               ; =-1
100dc2560:     	str	w8, [x21, #0x40]
100dc2564:     	ldr	x0, [x21, #0x10]
100dc2568:     	cbz	x0, 0x100dc2580 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x428>
100dc256c:     	str	xzr, [x21, #0x10]
100dc2570:     	ldr	x8, [x0]
100dc2574:     	subs	x8, x8, #0x1
100dc2578:     	str	x8, [x0]
100dc257c:     	b.eq	0x100dc26b8 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x560>
100dc2580:     	ldr	x8, [x21]
100dc2584:     	subs	x8, x8, #0x1
100dc2588:     	str	x8, [x21]
100dc258c:     	b.ne	0x100dc25a0 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x448>
100dc2590:     	ldr	x8, [x21, #0x8]
100dc2594:     	ldr	x8, [x8, #0x30]
100dc2598:     	mov	x0, x21
100dc259c:     	blr	x8
100dc25a0:     	str	xzr, [x21, #0x88]
100dc25a4:     	cbz	x22, 0x100dc25c8 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x470>
100dc25a8:     	ldr	x8, [x22]
100dc25ac:     	subs	x8, x8, #0x1
100dc25b0:     	str	x8, [x22]
100dc25b4:     	b.ne	0x100dc25c8 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x470>
100dc25b8:     	ldr	x8, [x22, #0x8]
100dc25bc:     	ldr	x8, [x8, #0x30]
100dc25c0:     	mov	x0, x22
100dc25c4:     	blr	x8
100dc25c8:     	cbz	x23, 0x100dc25dc <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x484>
100dc25cc:     	ldr	x8, [x23]
100dc25d0:     	subs	x8, x8, #0x1
100dc25d4:     	str	x8, [x23]
100dc25d8:     	b.eq	0x100dc26d8 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x580>
100dc25dc:     	ldr	x8, [x19]
100dc25e0:     	subs	x8, x8, #0x1
100dc25e4:     	str	x8, [x19]
100dc25e8:     	b.ne	0x100dc25fc <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x4a4>
100dc25ec:     	ldr	x8, [x19, #0x8]
100dc25f0:     	ldr	x8, [x8, #0x30]
100dc25f4:     	mov	x0, x19
100dc25f8:     	blr	x8
100dc25fc:     	ldp	x0, x21, [x20, #0x60]
100dc2600:     	ldr	x19, [x20, #0x70]
100dc2604:     	ldr	q0, [sp, #0x20]
100dc2608:     	str	q0, [x20, #0x60]
100dc260c:     	str	x25, [x20, #0x70]
100dc2610:     	cbz	x0, 0x100dc2630 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x4d8>
100dc2614:     	ldr	x8, [x0]
100dc2618:     	subs	x8, x8, #0x1
100dc261c:     	str	x8, [x0]
100dc2620:     	b.ne	0x100dc2630 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x4d8>
100dc2624:     	ldr	x8, [x0, #0x8]
100dc2628:     	ldr	x8, [x8, #0x30]
100dc262c:     	blr	x8
100dc2630:     	cbz	x21, 0x100dc2654 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x4fc>
100dc2634:     	ldr	x8, [x21]
100dc2638:     	subs	x8, x8, #0x1
100dc263c:     	str	x8, [x21]
100dc2640:     	b.ne	0x100dc2654 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x4fc>
100dc2644:     	ldr	x8, [x21, #0x8]
100dc2648:     	ldr	x8, [x8, #0x30]
100dc264c:     	mov	x0, x21
100dc2650:     	blr	x8
100dc2654:     	mov	x0, #0x0                ; =0
100dc2658:     	cbz	x19, 0x100dc2684 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x52c>
100dc265c:     	ldr	x8, [x19]
100dc2660:     	subs	x8, x8, #0x1
100dc2664:     	str	x8, [x19]
100dc2668:     	b.ne	0x100dc2684 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x52c>
100dc266c:     	ldr	x8, [x19, #0x8]
100dc2670:     	ldr	x8, [x8, #0x30]
100dc2674:     	mov	x20, x0
100dc2678:     	mov	x0, x19
100dc267c:     	blr	x8
100dc2680:     	mov	x0, x20
100dc2684:     	ldr	x8, [sp, #0x38]
100dc2688:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc268c:     	ldr	x9, [x9, #0x10]
100dc2690:     	ldr	x9, [x9]
100dc2694:     	cmp	x9, x8
100dc2698:     	b.ne	0x100dc2ae8 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x990>
100dc269c:     	ldp	x29, x30, [sp, #0x80]
100dc26a0:     	ldp	x20, x19, [sp, #0x70]
100dc26a4:     	ldp	x22, x21, [sp, #0x60]
100dc26a8:     	ldp	x24, x23, [sp, #0x50]
100dc26ac:     	ldp	x26, x25, [sp, #0x40]
100dc26b0:     	add	sp, sp, #0x90
100dc26b4:     	ret
100dc26b8:     	ldr	x8, [x0, #0x8]
100dc26bc:     	ldr	x8, [x8, #0x30]
100dc26c0:     	blr	x8
100dc26c4:     	ldr	x8, [x21]
100dc26c8:     	subs	x8, x8, #0x1
100dc26cc:     	str	x8, [x21]
100dc26d0:     	b.ne	0x100dc25a0 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x448>
100dc26d4:     	b	0x100dc2590 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x438>
100dc26d8:     	ldr	x8, [x23, #0x8]
100dc26dc:     	ldr	x8, [x8, #0x30]
100dc26e0:     	mov	x0, x23
100dc26e4:     	blr	x8
100dc26e8:     	ldr	x8, [x19]
100dc26ec:     	subs	x8, x8, #0x1
100dc26f0:     	str	x8, [x19]
100dc26f4:     	b.ne	0x100dc25fc <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x4a4>
100dc26f8:     	b	0x100dc25ec <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x494>
100dc26fc:     	ldr	x9, [x8, #0x70]
100dc2700:     	cbz	x9, 0x100dc2718 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x5c0>
100dc2704:     	ldr	x9, [x9]
100dc2708:     	cbz	x9, 0x100dc2718 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x5c0>
100dc270c:     	mov	x0, x22
100dc2710:     	blr	x9
100dc2714:     	b	0x100dc2730 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x5d8>
100dc2718:     	ldr	x8, [x8, #0x68]
100dc271c:     	cbz	x8, 0x100dc2738 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x5e0>
100dc2720:     	ldr	x8, [x8]
100dc2724:     	cbz	x8, 0x100dc2738 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x5e0>
100dc2728:     	mov	x0, x22
100dc272c:     	blr	x8
100dc2730:     	cmp	x0, #0x0
100dc2734:     	b.le	0x100dc2800 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x6a8>
100dc2738:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc273c:     	ldr	x1, [x8, #0xbf8]
100dc2740:     	mov	x0, x22
100dc2744:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100dc2748:     	cmp	w0, #0x1
100dc274c:     	b.eq	0x100dc2820 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x6c8>
100dc2750:     	cmn	w0, #0x1
100dc2754:     	b.eq	0x100dc2804 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x6ac>
100dc2758:     	ldr	x2, [x24, #0x348]
100dc275c:     	mov	x0, x20
100dc2760:     	mov	x1, x22
100dc2764:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc2768:     	cbz	x0, 0x100dc2924 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x7cc>
100dc276c:     	mov	x24, x0
100dc2770:     	mov	w8, #0x33               ; =51
100dc2774:     	str	w8, [x21, #0x28]
100dc2778:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc277c:     	ldr	x2, [x8, #0xba0]
100dc2780:     	mov	x0, x20
100dc2784:     	mov	x1, x24
100dc2788:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100dc278c:     	mov	x23, x0
100dc2790:     	ldr	x8, [x24]
100dc2794:     	subs	x8, x8, #0x1
100dc2798:     	str	x8, [x24]
100dc279c:     	b.ne	0x100dc27b0 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x658>
100dc27a0:     	ldr	x8, [x24, #0x8]
100dc27a4:     	ldr	x8, [x8, #0x30]
100dc27a8:     	mov	x0, x24
100dc27ac:     	blr	x8
100dc27b0:     	cbz	x23, 0x100dc2928 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x7d0>
100dc27b4:     	cmp	x23, x25
100dc27b8:     	b.eq	0x100dc2998 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x840>
100dc27bc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc27c0:     	ldr	x8, [x8, #0x380]
100dc27c4:     	cmp	x23, x8
100dc27c8:     	b.eq	0x100dc2824 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x6cc>
100dc27cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc27d0:     	ldr	x8, [x8, #0x388]
100dc27d4:     	cmp	x23, x8
100dc27d8:     	b.eq	0x100dc2824 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x6cc>
100dc27dc:     	ldr	x8, [x23, #0x8]
100dc27e0:     	ldr	x9, [x8, #0x60]
100dc27e4:     	cbz	x9, 0x100dc2940 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x7e8>
100dc27e8:     	ldr	x9, [x9, #0x48]
100dc27ec:     	cbz	x9, 0x100dc2940 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x7e8>
100dc27f0:     	mov	x0, x23
100dc27f4:     	blr	x9
100dc27f8:     	sxtw	x0, w0
100dc27fc:     	b	0x100dc2974 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x81c>
100dc2800:     	cbz	x0, 0x100dc2820 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x6c8>
100dc2804:     	mov	x23, #0x0               ; =0
100dc2808:     	ldr	q0, [x20, #0x60]
100dc280c:     	str	q0, [sp, #0x20]
100dc2810:     	ldr	x24, [x20, #0x70]
100dc2814:     	str	xzr, [x20, #0x70]
100dc2818:     	mov	w1, #0x31               ; =49
100dc281c:     	b	0x100dc24b4 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x35c>
100dc2820:     	mov	x23, #0x0               ; =0
100dc2824:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc2828:     	ldr	x0, [x0, #0x380]
100dc282c:     	ldr	x8, [x0]
100dc2830:     	add	x8, x8, #0x1
100dc2834:     	str	x8, [x0]
100dc2838:     	ldr	x8, [x20, #0x38]
100dc283c:     	ldr	x9, [x8, #0x8]
100dc2840:     	ldp	x20, x9, [x9, #0x28]
100dc2844:     	str	x9, [x8, #0x8]
100dc2848:     	mov	w8, #-0x1               ; =-1
100dc284c:     	str	w8, [x20, #0x40]
100dc2850:     	ldr	x8, [x20, #0x10]
100dc2854:     	cbz	x8, 0x100dc2884 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x72c>
100dc2858:     	str	xzr, [x20, #0x10]
100dc285c:     	ldr	x9, [x8]
100dc2860:     	subs	x9, x9, #0x1
100dc2864:     	str	x9, [x8]
100dc2868:     	b.ne	0x100dc2884 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x72c>
100dc286c:     	ldr	x9, [x8, #0x8]
100dc2870:     	ldr	x9, [x9, #0x30]
100dc2874:     	mov	x21, x0
100dc2878:     	mov	x0, x8
100dc287c:     	blr	x9
100dc2880:     	mov	x0, x21
100dc2884:     	ldr	x8, [x20]
100dc2888:     	subs	x8, x8, #0x1
100dc288c:     	str	x8, [x20]
100dc2890:     	b.eq	0x100dc28b0 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x758>
100dc2894:     	str	xzr, [x20, #0x88]
100dc2898:     	ldr	x8, [x22]
100dc289c:     	subs	x8, x8, #0x1
100dc28a0:     	str	x8, [x22]
100dc28a4:     	b.eq	0x100dc28dc <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x784>
100dc28a8:     	cbnz	x23, 0x100dc28f8 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x7a0>
100dc28ac:     	b	0x100dc265c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x504>
100dc28b0:     	ldr	x8, [x20, #0x8]
100dc28b4:     	ldr	x8, [x8, #0x30]
100dc28b8:     	mov	x21, x0
100dc28bc:     	mov	x0, x20
100dc28c0:     	blr	x8
100dc28c4:     	mov	x0, x21
100dc28c8:     	str	xzr, [x20, #0x88]
100dc28cc:     	ldr	x8, [x22]
100dc28d0:     	subs	x8, x8, #0x1
100dc28d4:     	str	x8, [x22]
100dc28d8:     	b.ne	0x100dc28a8 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x750>
100dc28dc:     	ldr	x8, [x22, #0x8]
100dc28e0:     	ldr	x8, [x8, #0x30]
100dc28e4:     	mov	x20, x0
100dc28e8:     	mov	x0, x22
100dc28ec:     	blr	x8
100dc28f0:     	mov	x0, x20
100dc28f4:     	cbz	x23, 0x100dc265c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x504>
100dc28f8:     	ldr	x8, [x23]
100dc28fc:     	subs	x8, x8, #0x1
100dc2900:     	str	x8, [x23]
100dc2904:     	b.ne	0x100dc265c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x504>
100dc2908:     	ldr	x8, [x23, #0x8]
100dc290c:     	ldr	x8, [x8, #0x30]
100dc2910:     	mov	x20, x0
100dc2914:     	mov	x0, x23
100dc2918:     	blr	x8
100dc291c:     	mov	x0, x20
100dc2920:     	b	0x100dc265c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x504>
100dc2924:     	mov	x23, #0x0               ; =0
100dc2928:     	ldr	q0, [x20, #0x60]
100dc292c:     	str	q0, [sp, #0x20]
100dc2930:     	ldr	x24, [x20, #0x70]
100dc2934:     	str	xzr, [x20, #0x70]
100dc2938:     	mov	w1, #0x33               ; =51
100dc293c:     	b	0x100dc24b4 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x35c>
100dc2940:     	ldr	x9, [x8, #0x70]
100dc2944:     	cbz	x9, 0x100dc295c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x804>
100dc2948:     	ldr	x9, [x9]
100dc294c:     	cbz	x9, 0x100dc295c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x804>
100dc2950:     	mov	x0, x23
100dc2954:     	blr	x9
100dc2958:     	b	0x100dc2974 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x81c>
100dc295c:     	ldr	x8, [x8, #0x68]
100dc2960:     	cbz	x8, 0x100dc2998 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x840>
100dc2964:     	ldr	x8, [x8]
100dc2968:     	cbz	x8, 0x100dc2998 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x840>
100dc296c:     	mov	x0, x23
100dc2970:     	blr	x8
100dc2974:     	cmp	x0, #0x0
100dc2978:     	b.gt	0x100dc2998 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x840>
100dc297c:     	cbz	x0, 0x100dc2824 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x6cc>
100dc2980:     	ldr	q0, [x20, #0x60]
100dc2984:     	str	q0, [sp, #0x20]
100dc2988:     	ldr	x24, [x20, #0x70]
100dc298c:     	str	xzr, [x20, #0x70]
100dc2990:     	mov	w1, #0x34               ; =52
100dc2994:     	b	0x100dc24b4 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x35c>
100dc2998:     	mov	x0, x23
100dc299c:     	bl	0x1024bf648 <_MAKE_ITERATOR>
100dc29a0:     	cbz	x0, 0x100dc2980 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x828>
100dc29a4:     	mov	x24, x0
100dc29a8:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100dc29ac:     	str	x0, [sp, #0x30]
100dc29b0:     	add	x0, sp, #0x30
100dc29b4:     	bl	0x100dc2aec <_MAKE_GENERATOR_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant$$$genexpr__1_genexpr>
100dc29b8:     	mov	x25, x0
100dc29bc:     	ldr	x8, [x24]
100dc29c0:     	subs	x8, x8, #0x1
100dc29c4:     	str	x8, [x24]
100dc29c8:     	b.ne	0x100dc29dc <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x884>
100dc29cc:     	ldr	x8, [x24, #0x8]
100dc29d0:     	ldr	x8, [x8, #0x30]
100dc29d4:     	mov	x0, x24
100dc29d8:     	blr	x8
100dc29dc:     	mov	x0, x20
100dc29e0:     	mov	x1, x25
100dc29e4:     	bl	0x10256facc <_BUILTIN_ANY>
100dc29e8:     	mov	x24, x0
100dc29ec:     	ldr	x8, [x25]
100dc29f0:     	subs	x8, x8, #0x1
100dc29f4:     	str	x8, [x25]
100dc29f8:     	b.ne	0x100dc2a0c <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x8b4>
100dc29fc:     	ldr	x8, [x25, #0x8]
100dc2a00:     	ldr	x8, [x8, #0x30]
100dc2a04:     	mov	x0, x25
100dc2a08:     	blr	x8
100dc2a0c:     	cbz	x24, 0x100dc2980 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x828>
100dc2a10:     	mov	x0, x24
100dc2a14:     	bl	0x100dbf634 <_CHECK_IF_TRUE>
100dc2a18:     	ldr	x8, [x24]
100dc2a1c:     	subs	x8, x8, #0x1
100dc2a20:     	str	x8, [x24]
100dc2a24:     	b.eq	0x100dc2a34 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x8dc>
100dc2a28:     	cmp	w0, #0x1
100dc2a2c:     	b.eq	0x100dc2824 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x6cc>
100dc2a30:     	b	0x100dc2a50 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x8f8>
100dc2a34:     	ldr	x8, [x24, #0x8]
100dc2a38:     	ldr	x8, [x8, #0x30]
100dc2a3c:     	mov	x25, x0
100dc2a40:     	mov	x0, x24
100dc2a44:     	blr	x8
100dc2a48:     	cmp	w25, #0x1
100dc2a4c:     	b.eq	0x100dc2824 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x6cc>
100dc2a50:     	mov	x0, x23
100dc2a54:     	bl	0x1024bf648 <_MAKE_ITERATOR>
100dc2a58:     	cbz	x0, 0x100dc2ad0 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x978>
100dc2a5c:     	mov	x25, x0
100dc2a60:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100dc2a64:     	str	x0, [sp, #0x30]
100dc2a68:     	add	x0, sp, #0x30
100dc2a6c:     	bl	0x100dc2b20 <_MAKE_GENERATOR_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant$$$genexpr__2_genexpr>
100dc2a70:     	mov	x24, x0
100dc2a74:     	ldr	x8, [x25]
100dc2a78:     	subs	x8, x8, #0x1
100dc2a7c:     	str	x8, [x25]
100dc2a80:     	b.ne	0x100dc2a94 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x93c>
100dc2a84:     	ldr	x8, [x25, #0x8]
100dc2a88:     	ldr	x8, [x8, #0x30]
100dc2a8c:     	mov	x0, x25
100dc2a90:     	blr	x8
100dc2a94:     	mov	x0, x20
100dc2a98:     	mov	x1, x24
100dc2a9c:     	bl	0x10256f960 <_BUILTIN_ALL>
100dc2aa0:     	mov	x25, x0
100dc2aa4:     	ldr	x8, [x24]
100dc2aa8:     	subs	x8, x8, #0x1
100dc2aac:     	str	x8, [x24]
100dc2ab0:     	b.ne	0x100dc2ac4 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x96c>
100dc2ab4:     	ldr	x8, [x24, #0x8]
100dc2ab8:     	ldr	x8, [x8, #0x30]
100dc2abc:     	mov	x0, x24
100dc2ac0:     	blr	x8
100dc2ac4:     	cbz	x25, 0x100dc2ad0 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x978>
100dc2ac8:     	mov	x0, x25
100dc2acc:     	b	0x100dc2838 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x6e0>
100dc2ad0:     	ldr	q0, [x20, #0x60]
100dc2ad4:     	str	q0, [sp, #0x20]
100dc2ad8:     	ldr	x24, [x20, #0x70]
100dc2adc:     	str	xzr, [x20, #0x70]
100dc2ae0:     	mov	w1, #0x36               ; =54
100dc2ae4:     	b	0x100dc24b4 <_impl_backend$services$remote_url_guard$$$function__5__is_numeric_ipv4_literal_variant+0x35c>
100dc2ae8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100dc3838 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses>:
100dc3838:     	sub	sp, sp, #0x160
100dc383c:     	stp	x28, x27, [sp, #0x100]
100dc3840:     	stp	x26, x25, [sp, #0x110]
100dc3844:     	stp	x24, x23, [sp, #0x120]
100dc3848:     	stp	x22, x21, [sp, #0x130]
100dc384c:     	stp	x20, x19, [sp, #0x140]
100dc3850:     	stp	x29, x30, [sp, #0x150]
100dc3854:     	add	x29, sp, #0x150
100dc3858:     	mov	x21, x0
100dc385c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc3860:     	ldr	x8, [x8, #0x10]
100dc3864:     	ldr	x8, [x8]
100dc3868:     	stur	x8, [x29, #-0x60]
100dc386c:     	ldp	x27, x19, [x2]
100dc3870:     	stp	xzr, xzr, [x29, #-0xa0]
100dc3874:     	stur	xzr, [x29, #-0x90]
100dc3878:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc387c:     	ldr	x22, [x8, #0xb40]
100dc3880:     	cbz	x22, 0x100dc38c0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x88>
100dc3884:     	ldr	x8, [x22]
100dc3888:     	cmp	x8, #0x2
100dc388c:     	b.lt	0x100dc389c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x64>
100dc3890:     	sub	x8, x8, #0x1
100dc3894:     	str	x8, [x22]
100dc3898:     	b	0x100dc38c0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x88>
100dc389c:     	ldr	x9, [x22, #0x10]
100dc38a0:     	cbz	x9, 0x100dc38e8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xb0>
100dc38a4:     	subs	x8, x8, #0x1
100dc38a8:     	str	x8, [x22]
100dc38ac:     	b.ne	0x100dc38c0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x88>
100dc38b0:     	ldr	x8, [x22, #0x8]
100dc38b4:     	ldr	x8, [x8, #0x30]
100dc38b8:     	mov	x0, x22
100dc38bc:     	blr	x8
100dc38c0:     	adrp	x20, 0x102620000 <_mod_consts+0x1008>
100dc38c4:     	add	x20, x20, #0xae0
100dc38c8:     	ldr	x1, [x20]
100dc38cc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dc38d0:     	ldr	x2, [x8, #0xd60]
100dc38d4:     	mov	x0, x21
100dc38d8:     	mov	w3, #0x38               ; =56
100dc38dc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100dc38e0:     	mov	x22, x0
100dc38e4:     	str	x0, [x20, #0x60]
100dc38e8:     	ldr	x9, [x21, #0x38]
100dc38ec:     	add	x10, x22, #0x58
100dc38f0:     	ldr	x8, [x9, #0x8]
100dc38f4:     	str	x8, [x22, #0x88]
100dc38f8:     	str	x10, [x9, #0x8]
100dc38fc:     	cbz	x8, 0x100dc3948 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x110>
100dc3900:     	ldrb	w9, [x8, #0x45]
100dc3904:     	cmp	w9, #0x1
100dc3908:     	b.eq	0x100dc3928 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xf0>
100dc390c:     	ldr	x9, [x8, #0x38]
100dc3910:     	ldr	x10, [x8, #0x20]
100dc3914:     	ldrsw	x11, [x10, #0xa8]
100dc3918:     	add	x10, x10, x11, lsl #1
100dc391c:     	add	x10, x10, #0xb8
100dc3920:     	cmp	x9, x10
100dc3924:     	b.lo	0x100dc3948 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x110>
100dc3928:     	ldr	x9, [x22, #0x80]
100dc392c:     	cbz	x9, 0x100dc3948 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x110>
100dc3930:     	ldr	x8, [x8, #0x28]
100dc3934:     	str	x8, [x9, #0x10]
100dc3938:     	cbz	x8, 0x100dc3948 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x110>
100dc393c:     	ldr	x9, [x8]
100dc3940:     	add	x9, x9, #0x1
100dc3944:     	str	x9, [x8]
100dc3948:     	str	wzr, [x22, #0x40]
100dc394c:     	ldr	x8, [x22]
100dc3950:     	add	x8, x8, #0x1
100dc3954:     	str	x8, [x22]
100dc3958:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc395c:     	ldr	x8, [x8, #0x3a0]
100dc3960:     	cmp	x19, x8
100dc3964:     	str	x27, [sp, #0x48]
100dc3968:     	b.eq	0x100dc3a0c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x1d4>
100dc396c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc3970:     	ldr	x8, [x8, #0x380]
100dc3974:     	cmp	x19, x8
100dc3978:     	b.eq	0x100dc3a04 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x1cc>
100dc397c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc3980:     	ldr	x8, [x8, #0x388]
100dc3984:     	cmp	x19, x8
100dc3988:     	b.eq	0x100dc3a04 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x1cc>
100dc398c:     	ldr	x8, [x19, #0x8]
100dc3990:     	ldr	x9, [x8, #0x60]
100dc3994:     	cbz	x9, 0x100dc39bc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x184>
100dc3998:     	ldr	x9, [x9, #0x48]
100dc399c:     	cbz	x9, 0x100dc39bc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x184>
100dc39a0:     	mov	x0, x19
100dc39a4:     	blr	x9
100dc39a8:     	sxtw	x0, w0
100dc39ac:     	mov	x8, x19
100dc39b0:     	cmp	x0, #0x0
100dc39b4:     	b.gt	0x100dc3a0c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x1d4>
100dc39b8:     	b	0x100dc39f8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x1c0>
100dc39bc:     	ldr	x9, [x8, #0x70]
100dc39c0:     	cbz	x9, 0x100dc39cc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x194>
100dc39c4:     	ldr	x9, [x9]
100dc39c8:     	cbnz	x9, 0x100dc39e4 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x1ac>
100dc39cc:     	ldr	x9, [x8, #0x68]
100dc39d0:     	mov	x8, x19
100dc39d4:     	cbz	x9, 0x100dc3a0c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x1d4>
100dc39d8:     	ldr	x9, [x9]
100dc39dc:     	mov	x8, x19
100dc39e0:     	cbz	x9, 0x100dc3a0c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x1d4>
100dc39e4:     	mov	x0, x19
100dc39e8:     	blr	x9
100dc39ec:     	mov	x8, x19
100dc39f0:     	cmp	x0, #0x0
100dc39f4:     	b.gt	0x100dc3a0c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x1d4>
100dc39f8:     	cbz	x0, 0x100dc3a04 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x1cc>
100dc39fc:     	mov	x23, #0x0               ; =0
100dc3a00:     	b	0x100dc3a58 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x220>
100dc3a04:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc3a08:     	ldr	x8, [x8, #0xc10]
100dc3a0c:     	mov	x0, x8
100dc3a10:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100dc3a14:     	mov	x23, x0
100dc3a18:     	cbz	x0, 0x100dc3a58 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x220>
100dc3a1c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dc3a20:     	ldr	x0, [x8, #0xd68]
100dc3a24:     	ldr	x24, [x0, #0x20]
100dc3a28:     	ldrb	w8, [x24, #0xa]
100dc3a2c:     	cbz	w8, 0x100dc4418 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xbe0>
100dc3a30:     	ldr	w8, [x24, #0xc]
100dc3a34:     	cbz	w8, 0x100dc3a88 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x250>
100dc3a38:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100dc3a3c:     	ldr	w10, [x9, #0x108]
100dc3a40:     	cmp	w8, w10
100dc3a44:     	b.ne	0x100dc3aac <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x274>
100dc3a48:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc3a4c:     	ldr	x0, [x8, #0xb48]
100dc3a50:     	tbz	x0, #0x3f, 0x100dc3ad0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x298>
100dc3a54:     	b	0x100dc4458 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xc20>
100dc3a58:     	mov	x25, #0x0               ; =0
100dc3a5c:     	mov	x28, #0x0               ; =0
100dc3a60:     	mov	x24, #0x0               ; =0
100dc3a64:     	mov	x26, #0x0               ; =0
100dc3a68:     	ldr	q0, [x21, #0x60]
100dc3a6c:     	stur	q0, [x29, #-0xa0]
100dc3a70:     	ldr	x8, [x21, #0x70]
100dc3a74:     	stur	x8, [x29, #-0x90]
100dc3a78:     	stp	xzr, xzr, [x21, #0x68]
100dc3a7c:     	str	xzr, [x21, #0x60]
100dc3a80:     	mov	w27, #0x3a              ; =58
100dc3a84:     	b	0x100dc3b40 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x308>
100dc3a88:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100dc3a8c:     	ldr	w8, [x9, #0xfc]
100dc3a90:     	add	w10, w8, #0x1
100dc3a94:     	str	w10, [x9, #0xfc]
100dc3a98:     	str	w8, [x24, #0xc]
100dc3a9c:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100dc3aa0:     	ldr	w10, [x9, #0x108]
100dc3aa4:     	cmp	w8, w10
100dc3aa8:     	b.eq	0x100dc3a48 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x210>
100dc3aac:     	str	w8, [x9, #0x108]
100dc3ab0:     	adrp	x20, 0x102620000 <_mod_consts+0x1008>
100dc3ab4:     	add	x20, x20, #0xb48
100dc3ab8:     	ldr	x1, [x20, #0xd0]
100dc3abc:     	ldr	x2, [x1, #0x18]
100dc3ac0:     	mov	x0, x24
100dc3ac4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100dc3ac8:     	str	x0, [x20]
100dc3acc:     	tbnz	x0, #0x3f, 0x100dc4458 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xc20>
100dc3ad0:     	ldrb	w8, [x24, #0x9]
100dc3ad4:     	mov	w9, #0x1                ; =1
100dc3ad8:     	lsl	x8, x9, x8
100dc3adc:     	add	x8, x24, x8
100dc3ae0:     	add	x25, x8, #0x20
100dc3ae4:     	add	x8, x25, x0, lsl #4
100dc3ae8:     	ldr	x1, [x8, #0x8]
100dc3aec:     	cbz	x1, 0x100dc442c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xbf4>
100dc3af0:     	mov	w8, #0x3b               ; =59
100dc3af4:     	str	w8, [x22, #0x28]
100dc3af8:     	stp	x27, x23, [x29, #-0x80]
100dc3afc:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc3b00:     	ldr	x2, [x8, #0xc20]
100dc3b04:     	sub	x3, x29, #0x80
100dc3b08:     	mov	x0, x21
100dc3b0c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100dc3b10:     	mov	x26, x0
100dc3b14:     	cbnz	x0, 0x100dc3e78 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x640>
100dc3b18:     	mov	x25, #0x0               ; =0
100dc3b1c:     	mov	x28, #0x0               ; =0
100dc3b20:     	mov	x24, #0x0               ; =0
100dc3b24:     	ldr	q0, [x21, #0x60]
100dc3b28:     	stur	q0, [x29, #-0xa0]
100dc3b2c:     	ldr	x8, [x21, #0x70]
100dc3b30:     	stur	x8, [x29, #-0x90]
100dc3b34:     	stp	xzr, xzr, [x21, #0x68]
100dc3b38:     	str	xzr, [x21, #0x60]
100dc3b3c:     	mov	w27, #0x3b              ; =59
100dc3b40:     	ldur	x20, [x29, #-0x90]
100dc3b44:     	cbz	x20, 0x100dc3b7c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x344>
100dc3b48:     	ldr	x8, [x20, #0x18]
100dc3b4c:     	cmp	x8, x22
100dc3b50:     	b.eq	0x100dc3bbc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x384>
100dc3b54:     	mov	x0, x22
100dc3b58:     	mov	x1, x27
100dc3b5c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc3b60:     	str	x20, [x0, #0x10]
100dc3b64:     	ldr	x8, [x20]
100dc3b68:     	add	x8, x8, #0x1
100dc3b6c:     	str	x8, [x20]
100dc3b70:     	ldur	x8, [x29, #-0x90]
100dc3b74:     	cbnz	x8, 0x100dc3b90 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x358>
100dc3b78:     	b	0x100dc3bb8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x380>
100dc3b7c:     	mov	x0, x22
100dc3b80:     	mov	x1, x27
100dc3b84:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc3b88:     	ldur	x8, [x29, #-0x90]
100dc3b8c:     	cbz	x8, 0x100dc3bb8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x380>
100dc3b90:     	ldr	x9, [x8]
100dc3b94:     	subs	x9, x9, #0x1
100dc3b98:     	str	x9, [x8]
100dc3b9c:     	b.ne	0x100dc3bb8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x380>
100dc3ba0:     	ldr	x9, [x8, #0x8]
100dc3ba4:     	ldr	x9, [x9, #0x30]
100dc3ba8:     	mov	x20, x0
100dc3bac:     	mov	x0, x8
100dc3bb0:     	blr	x9
100dc3bb4:     	mov	x0, x20
100dc3bb8:     	stur	x0, [x29, #-0x90]
100dc3bbc:     	stp	x28, x25, [sp, #0x28]
100dc3bc0:     	stp	x26, x24, [sp, #0x18]
100dc3bc4:     	stp	x19, x23, [sp, #0x8]
100dc3bc8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100dc3bcc:     	add	x1, x1, #0xbb8
100dc3bd0:     	ldr	x20, [sp, #0x48]
100dc3bd4:     	str	x20, [sp]
100dc3bd8:     	mov	x0, x22
100dc3bdc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100dc3be0:     	adrp	x27, 0x102620000 <_mod_consts+0x1008>
100dc3be4:     	ldr	x0, [x27, #0xb40]
100dc3be8:     	cmp	x22, x0
100dc3bec:     	b.ne	0x100dc3c10 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x3d8>
100dc3bf0:     	ldr	x8, [x0]
100dc3bf4:     	subs	x8, x8, #0x1
100dc3bf8:     	str	x8, [x0]
100dc3bfc:     	b.ne	0x100dc3c0c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x3d4>
100dc3c00:     	ldr	x8, [x0, #0x8]
100dc3c04:     	ldr	x8, [x8, #0x30]
100dc3c08:     	blr	x8
100dc3c0c:     	str	xzr, [x27, #0xb40]
100dc3c10:     	ldr	x8, [x21, #0x38]
100dc3c14:     	ldr	x9, [x8, #0x8]
100dc3c18:     	ldp	x22, x9, [x9, #0x28]
100dc3c1c:     	str	x9, [x8, #0x8]
100dc3c20:     	mov	w8, #-0x1               ; =-1
100dc3c24:     	str	w8, [x22, #0x40]
100dc3c28:     	ldr	x0, [x22, #0x10]
100dc3c2c:     	cbz	x0, 0x100dc3c44 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x40c>
100dc3c30:     	str	xzr, [x22, #0x10]
100dc3c34:     	ldr	x8, [x0]
100dc3c38:     	subs	x8, x8, #0x1
100dc3c3c:     	str	x8, [x0]
100dc3c40:     	b.eq	0x100dc3e58 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x620>
100dc3c44:     	ldr	x8, [x22]
100dc3c48:     	subs	x8, x8, #0x1
100dc3c4c:     	str	x8, [x22]
100dc3c50:     	b.ne	0x100dc3c64 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x42c>
100dc3c54:     	ldr	x8, [x22, #0x8]
100dc3c58:     	ldr	x8, [x8, #0x30]
100dc3c5c:     	mov	x0, x22
100dc3c60:     	blr	x8
100dc3c64:     	str	xzr, [x22, #0x88]
100dc3c68:     	ldur	q0, [x29, #-0xa0]
100dc3c6c:     	str	q0, [sp, #0x50]
100dc3c70:     	ldur	x8, [x29, #-0x90]
100dc3c74:     	str	x8, [sp, #0x60]
100dc3c78:     	stp	xzr, xzr, [x29, #-0xa0]
100dc3c7c:     	stur	xzr, [x29, #-0x90]
100dc3c80:     	cbz	x23, 0x100dc3ca4 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x46c>
100dc3c84:     	ldr	x8, [x23]
100dc3c88:     	subs	x8, x8, #0x1
100dc3c8c:     	str	x8, [x23]
100dc3c90:     	b.ne	0x100dc3ca4 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x46c>
100dc3c94:     	ldr	x8, [x23, #0x8]
100dc3c98:     	ldr	x8, [x8, #0x30]
100dc3c9c:     	mov	x0, x23
100dc3ca0:     	blr	x8
100dc3ca4:     	cbz	x26, 0x100dc3cc8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x490>
100dc3ca8:     	ldr	x8, [x26]
100dc3cac:     	subs	x8, x8, #0x1
100dc3cb0:     	str	x8, [x26]
100dc3cb4:     	b.ne	0x100dc3cc8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x490>
100dc3cb8:     	ldr	x8, [x26, #0x8]
100dc3cbc:     	ldr	x8, [x8, #0x30]
100dc3cc0:     	mov	x0, x26
100dc3cc4:     	blr	x8
100dc3cc8:     	cbz	x24, 0x100dc3cec <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x4b4>
100dc3ccc:     	ldr	x8, [x24]
100dc3cd0:     	subs	x8, x8, #0x1
100dc3cd4:     	str	x8, [x24]
100dc3cd8:     	b.ne	0x100dc3cec <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x4b4>
100dc3cdc:     	ldr	x8, [x24, #0x8]
100dc3ce0:     	ldr	x8, [x8, #0x30]
100dc3ce4:     	mov	x0, x24
100dc3ce8:     	blr	x8
100dc3cec:     	cbz	x28, 0x100dc3d10 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x4d8>
100dc3cf0:     	ldr	x8, [x28]
100dc3cf4:     	subs	x8, x8, #0x1
100dc3cf8:     	str	x8, [x28]
100dc3cfc:     	b.ne	0x100dc3d10 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x4d8>
100dc3d00:     	ldr	x8, [x28, #0x8]
100dc3d04:     	ldr	x8, [x8, #0x30]
100dc3d08:     	mov	x0, x28
100dc3d0c:     	blr	x8
100dc3d10:     	cbz	x25, 0x100dc3d34 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x4fc>
100dc3d14:     	ldr	x8, [x25]
100dc3d18:     	subs	x8, x8, #0x1
100dc3d1c:     	str	x8, [x25]
100dc3d20:     	b.ne	0x100dc3d34 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x4fc>
100dc3d24:     	ldr	x8, [x25, #0x8]
100dc3d28:     	ldr	x8, [x8, #0x30]
100dc3d2c:     	mov	x0, x25
100dc3d30:     	blr	x8
100dc3d34:     	ldr	q0, [sp, #0x50]
100dc3d38:     	stur	q0, [x29, #-0xa0]
100dc3d3c:     	ldr	x8, [sp, #0x60]
100dc3d40:     	stur	x8, [x29, #-0x90]
100dc3d44:     	ldr	x8, [x20]
100dc3d48:     	subs	x8, x8, #0x1
100dc3d4c:     	str	x8, [x20]
100dc3d50:     	b.eq	0x100dc3e24 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x5ec>
100dc3d54:     	ldr	x8, [x19]
100dc3d58:     	subs	x8, x8, #0x1
100dc3d5c:     	str	x8, [x19]
100dc3d60:     	b.eq	0x100dc3e44 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x60c>
100dc3d64:     	ldur	x8, [x29, #-0x90]
100dc3d68:     	ldp	x0, x20, [x21, #0x60]
100dc3d6c:     	ldr	x19, [x21, #0x70]
100dc3d70:     	ldur	q0, [x29, #-0xa0]
100dc3d74:     	str	q0, [x21, #0x60]
100dc3d78:     	str	x8, [x21, #0x70]
100dc3d7c:     	cbz	x0, 0x100dc3d9c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x564>
100dc3d80:     	ldr	x8, [x0]
100dc3d84:     	subs	x8, x8, #0x1
100dc3d88:     	str	x8, [x0]
100dc3d8c:     	b.ne	0x100dc3d9c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x564>
100dc3d90:     	ldr	x8, [x0, #0x8]
100dc3d94:     	ldr	x8, [x8, #0x30]
100dc3d98:     	blr	x8
100dc3d9c:     	cbz	x20, 0x100dc3dc0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x588>
100dc3da0:     	ldr	x8, [x20]
100dc3da4:     	subs	x8, x8, #0x1
100dc3da8:     	str	x8, [x20]
100dc3dac:     	b.ne	0x100dc3dc0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x588>
100dc3db0:     	ldr	x8, [x20, #0x8]
100dc3db4:     	ldr	x8, [x8, #0x30]
100dc3db8:     	mov	x0, x20
100dc3dbc:     	blr	x8
100dc3dc0:     	mov	x24, #0x0               ; =0
100dc3dc4:     	cbz	x19, 0x100dc3de8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x5b0>
100dc3dc8:     	ldr	x8, [x19]
100dc3dcc:     	subs	x8, x8, #0x1
100dc3dd0:     	str	x8, [x19]
100dc3dd4:     	b.ne	0x100dc3de8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x5b0>
100dc3dd8:     	ldr	x8, [x19, #0x8]
100dc3ddc:     	ldr	x8, [x8, #0x30]
100dc3de0:     	mov	x0, x19
100dc3de4:     	blr	x8
100dc3de8:     	ldur	x8, [x29, #-0x60]
100dc3dec:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc3df0:     	ldr	x9, [x9, #0x10]
100dc3df4:     	ldr	x9, [x9]
100dc3df8:     	cmp	x9, x8
100dc3dfc:     	b.ne	0x100dc4748 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xf10>
100dc3e00:     	mov	x0, x24
100dc3e04:     	ldp	x29, x30, [sp, #0x150]
100dc3e08:     	ldp	x20, x19, [sp, #0x140]
100dc3e0c:     	ldp	x22, x21, [sp, #0x130]
100dc3e10:     	ldp	x24, x23, [sp, #0x120]
100dc3e14:     	ldp	x26, x25, [sp, #0x110]
100dc3e18:     	ldp	x28, x27, [sp, #0x100]
100dc3e1c:     	add	sp, sp, #0x160
100dc3e20:     	ret
100dc3e24:     	ldr	x8, [x20, #0x8]
100dc3e28:     	ldr	x8, [x8, #0x30]
100dc3e2c:     	mov	x0, x20
100dc3e30:     	blr	x8
100dc3e34:     	ldr	x8, [x19]
100dc3e38:     	subs	x8, x8, #0x1
100dc3e3c:     	str	x8, [x19]
100dc3e40:     	b.ne	0x100dc3d64 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x52c>
100dc3e44:     	ldr	x8, [x19, #0x8]
100dc3e48:     	ldr	x8, [x8, #0x30]
100dc3e4c:     	mov	x0, x19
100dc3e50:     	blr	x8
100dc3e54:     	b	0x100dc3d64 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x52c>
100dc3e58:     	ldr	x8, [x0, #0x8]
100dc3e5c:     	ldr	x8, [x8, #0x30]
100dc3e60:     	blr	x8
100dc3e64:     	ldr	x8, [x22]
100dc3e68:     	subs	x8, x8, #0x1
100dc3e6c:     	str	x8, [x22]
100dc3e70:     	b.ne	0x100dc3c64 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x42c>
100dc3e74:     	b	0x100dc3c54 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x41c>
100dc3e78:     	mov	x0, x21
100dc3e7c:     	mov	x1, #0x0                ; =0
100dc3e80:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100dc3e84:     	mov	x24, x0
100dc3e88:     	mov	x0, x26
100dc3e8c:     	bl	0x1024bf648 <_MAKE_ITERATOR>
100dc3e90:     	cbz	x0, 0x100dc4260 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xa28>
100dc3e94:     	mov	x20, x0
100dc3e98:     	mov	x25, #0x0               ; =0
100dc3e9c:     	mov	x28, #0x0               ; =0
100dc3ea0:     	str	x0, [sp, #0x38]
100dc3ea4:     	b	0x100dc3eb4 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x67c>
100dc3ea8:     	ldr	x1, [x21, #0x90]
100dc3eac:     	ldp	x28, x27, [sp, #0x40]
100dc3eb0:     	cbnz	x1, 0x100dc4690 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xe58>
100dc3eb4:     	ldr	x8, [x20, #0x8]
100dc3eb8:     	ldr	x8, [x8, #0xe0]
100dc3ebc:     	cbz	x8, 0x100dc4488 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xc50>
100dc3ec0:     	mov	x0, x20
100dc3ec4:     	blr	x8
100dc3ec8:     	cbz	x0, 0x100dc4498 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xc60>
100dc3ecc:     	mov	x1, x0
100dc3ed0:     	cbz	x28, 0x100dc3f40 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x708>
100dc3ed4:     	ldr	x8, [x28]
100dc3ed8:     	subs	x8, x8, #0x1
100dc3edc:     	str	x8, [x28]
100dc3ee0:     	b.ne	0x100dc3f00 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x6c8>
100dc3ee4:     	ldr	x8, [x28, #0x8]
100dc3ee8:     	ldr	x8, [x8, #0x30]
100dc3eec:     	mov	x0, x28
100dc3ef0:     	mov	x20, x1
100dc3ef4:     	blr	x8
100dc3ef8:     	mov	x1, x20
100dc3efc:     	ldr	x20, [sp, #0x38]
100dc3f00:     	ldr	x8, [x1]
100dc3f04:     	add	x8, x8, #0x1
100dc3f08:     	str	x8, [x1]
100dc3f0c:     	ldr	x8, [x28]
100dc3f10:     	subs	x8, x8, #0x1
100dc3f14:     	str	x8, [x28]
100dc3f18:     	b.ne	0x100dc3f4c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x714>
100dc3f1c:     	ldr	x8, [x28, #0x8]
100dc3f20:     	ldr	x8, [x8, #0x30]
100dc3f24:     	mov	x0, x28
100dc3f28:     	mov	x27, x20
100dc3f2c:     	mov	x20, x1
100dc3f30:     	blr	x8
100dc3f34:     	mov	x1, x20
100dc3f38:     	mov	x20, x27
100dc3f3c:     	b	0x100dc3f4c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x714>
100dc3f40:     	ldr	x8, [x1]
100dc3f44:     	add	x8, x8, #0x1
100dc3f48:     	str	x8, [x1]
100dc3f4c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc3f50:     	ldr	x2, [x8, #0xc28]
100dc3f54:     	mov	x0, x21
100dc3f58:     	str	x1, [sp, #0x40]
100dc3f5c:     	mov	w3, #0x4                ; =4
100dc3f60:     	bl	0x100dbfed0 <_LOOKUP_SUBSCRIPT_CONST>
100dc3f64:     	cbz	x0, 0x100dc3fdc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x7a4>
100dc3f68:     	mov	x28, x0
100dc3f6c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc3f70:     	add	x8, x8, #0xf78
100dc3f74:     	ldr	x2, [x8, #0x10]
100dc3f78:     	mov	x0, x21
100dc3f7c:     	mov	x1, x28
100dc3f80:     	mov	x3, #0x0                ; =0
100dc3f84:     	bl	0x100dbfed0 <_LOOKUP_SUBSCRIPT_CONST>
100dc3f88:     	mov	x27, x0
100dc3f8c:     	ldr	x8, [x28]
100dc3f90:     	subs	x8, x8, #0x1
100dc3f94:     	str	x8, [x28]
100dc3f98:     	b.eq	0x100dc3fc8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x790>
100dc3f9c:     	cbz	x27, 0x100dc3fdc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x7a4>
100dc3fa0:     	cbz	x25, 0x100dc4120 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x8e8>
100dc3fa4:     	ldr	x8, [x25]
100dc3fa8:     	subs	x8, x8, #0x1
100dc3fac:     	str	x8, [x25]
100dc3fb0:     	mov	x0, x25
100dc3fb4:     	mov	x25, x27
100dc3fb8:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc3fbc:     	ldr	x28, [x28, #0x3a0]
100dc3fc0:     	b.ne	0x100dc4114 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x8dc>
100dc3fc4:     	b	0x100dc4104 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x8cc>
100dc3fc8:     	ldr	x8, [x28, #0x8]
100dc3fcc:     	ldr	x8, [x8, #0x30]
100dc3fd0:     	mov	x0, x28
100dc3fd4:     	blr	x8
100dc3fd8:     	cbnz	x27, 0x100dc3fa0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x768>
100dc3fdc:     	ldr	q0, [x21, #0x60]
100dc3fe0:     	stur	q0, [x29, #-0xa0]
100dc3fe4:     	ldr	x8, [x21, #0x70]
100dc3fe8:     	stp	xzr, xzr, [x21, #0x68]
100dc3fec:     	stur	xzr, [x21, #0x60]
100dc3ff0:     	stur	x8, [x29, #-0x70]
100dc3ff4:     	ldur	q0, [x29, #-0xa0]
100dc3ff8:     	stur	q0, [x29, #-0x80]
100dc3ffc:     	stp	xzr, xzr, [x29, #-0x98]
100dc4000:     	stur	xzr, [x29, #-0xa0]
100dc4004:     	ldr	x28, [x21, #0x140]
100dc4008:     	cbz	x28, 0x100dc4018 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x7e0>
100dc400c:     	ldr	x8, [x28]
100dc4010:     	add	x8, x8, #0x1
100dc4014:     	str	x8, [x28]
100dc4018:     	ldur	x20, [x29, #-0x70]
100dc401c:     	mov	x0, x22
100dc4020:     	mov	w1, #0x3f               ; =63
100dc4024:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc4028:     	cbz	x20, 0x100dc403c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x804>
100dc402c:     	str	x20, [x0, #0x10]
100dc4030:     	ldr	x8, [x20]
100dc4034:     	add	x8, x8, #0x1
100dc4038:     	str	x8, [x20]
100dc403c:     	ldur	x8, [x29, #-0x70]
100dc4040:     	cbz	x8, 0x100dc406c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x834>
100dc4044:     	ldr	x9, [x8]
100dc4048:     	subs	x9, x9, #0x1
100dc404c:     	str	x9, [x8]
100dc4050:     	b.ne	0x100dc406c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x834>
100dc4054:     	ldr	x9, [x8, #0x8]
100dc4058:     	ldr	x9, [x9, #0x30]
100dc405c:     	mov	x20, x0
100dc4060:     	mov	x0, x8
100dc4064:     	blr	x9
100dc4068:     	mov	x0, x20
100dc406c:     	stur	x0, [x29, #-0x70]
100dc4070:     	sub	x1, x29, #0x80
100dc4074:     	mov	x0, x21
100dc4078:     	bl	0x100dc0168 <_PUBLISH_CURRENT_EXCEPTION>
100dc407c:     	ldr	x8, [x21, #0x140]
100dc4080:     	ldr	x1, [x8, #0x8]
100dc4084:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc4088:     	ldr	x8, [x8, #0xe0]
100dc408c:     	ldr	x2, [x8]
100dc4090:     	mov	x0, x21
100dc4094:     	bl	0x100dc02a8 <_EXCEPTION_MATCH_BOOL>
100dc4098:     	cbz	w0, 0x100dc4288 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xa50>
100dc409c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc40a0:     	add	x8, x8, #0xf78
100dc40a4:     	ldr	x27, [x8, #0x48]
100dc40a8:     	ldr	x8, [x27]
100dc40ac:     	add	x8, x8, #0x1
100dc40b0:     	str	x8, [x27]
100dc40b4:     	ldr	x20, [sp, #0x38]
100dc40b8:     	cbz	x25, 0x100dc40dc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x8a4>
100dc40bc:     	ldr	x8, [x25]
100dc40c0:     	subs	x8, x8, #0x1
100dc40c4:     	str	x8, [x25]
100dc40c8:     	b.ne	0x100dc40dc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x8a4>
100dc40cc:     	ldr	x8, [x25, #0x8]
100dc40d0:     	ldr	x8, [x8, #0x30]
100dc40d4:     	mov	x0, x25
100dc40d8:     	blr	x8
100dc40dc:     	ldr	x0, [x21, #0x140]
100dc40e0:     	str	x28, [x21, #0x140]
100dc40e4:     	cbz	x0, 0x100dc4120 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x8e8>
100dc40e8:     	ldr	x8, [x0]
100dc40ec:     	mov	x25, x27
100dc40f0:     	subs	x8, x8, #0x1
100dc40f4:     	str	x8, [x0]
100dc40f8:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc40fc:     	ldr	x28, [x28, #0x3a0]
100dc4100:     	b.ne	0x100dc4114 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x8dc>
100dc4104:     	ldr	x8, [x0, #0x8]
100dc4108:     	ldr	x8, [x8, #0x30]
100dc410c:     	blr	x8
100dc4110:     	mov	x25, x27
100dc4114:     	cmp	x25, x28
100dc4118:     	b.ne	0x100dc4134 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x8fc>
100dc411c:     	b	0x100dc41b0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x978>
100dc4120:     	mov	x25, x27
100dc4124:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc4128:     	ldr	x28, [x28, #0x3a0]
100dc412c:     	cmp	x27, x28
100dc4130:     	b.eq	0x100dc41b0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x978>
100dc4134:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc4138:     	ldr	x8, [x8, #0x380]
100dc413c:     	cmp	x25, x8
100dc4140:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc4144:     	ldr	x8, [x8, #0x388]
100dc4148:     	ccmp	x25, x8, #0x4, ne
100dc414c:     	b.eq	0x100dc41cc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x994>
100dc4150:     	ldr	x8, [x25, #0x8]
100dc4154:     	ldr	x9, [x8, #0x60]
100dc4158:     	cbz	x9, 0x100dc4174 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x93c>
100dc415c:     	ldr	x9, [x9, #0x48]
100dc4160:     	cbz	x9, 0x100dc4174 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x93c>
100dc4164:     	mov	x0, x25
100dc4168:     	blr	x9
100dc416c:     	sxtw	x0, w0
100dc4170:     	b	0x100dc41a8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x970>
100dc4174:     	ldr	x9, [x8, #0x70]
100dc4178:     	cbz	x9, 0x100dc4190 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x958>
100dc417c:     	ldr	x9, [x9]
100dc4180:     	cbz	x9, 0x100dc4190 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x958>
100dc4184:     	mov	x0, x25
100dc4188:     	blr	x9
100dc418c:     	b	0x100dc41a8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x970>
100dc4190:     	ldr	x8, [x8, #0x68]
100dc4194:     	cbz	x8, 0x100dc41b0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x978>
100dc4198:     	ldr	x8, [x8]
100dc419c:     	cbz	x8, 0x100dc41b0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x978>
100dc41a0:     	mov	x0, x25
100dc41a4:     	blr	x8
100dc41a8:     	cmp	x0, #0x0
100dc41ac:     	b.le	0x100dc423c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xa04>
100dc41b0:     	cbz	x24, 0x100dc4318 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xae0>
100dc41b4:     	mov	x0, x24
100dc41b8:     	mov	x1, x25
100dc41bc:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100dc41c0:     	cbz	w0, 0x100dc41e4 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x9ac>
100dc41c4:     	cmn	w0, #0x1
100dc41c8:     	b.eq	0x100dc4240 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xa08>
100dc41cc:     	ldr	x27, [x21, #0x10]
100dc41d0:     	ldr	x8, [x27, #0x28]
100dc41d4:     	add	x8, x8, #0x160
100dc41d8:     	ldar	w8, [x8]
100dc41dc:     	cbnz	w8, 0x100dc4210 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x9d8>
100dc41e0:     	b	0x100dc4204 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x9cc>
100dc41e4:     	mov	x0, x24
100dc41e8:     	mov	x1, x25
100dc41ec:     	bl	0x102411a30 <_LIST_APPEND0>
100dc41f0:     	ldr	x27, [x21, #0x10]
100dc41f4:     	ldr	x8, [x27, #0x28]
100dc41f8:     	add	x8, x8, #0x160
100dc41fc:     	ldar	w8, [x8]
100dc4200:     	cbnz	w8, 0x100dc4210 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x9d8>
100dc4204:     	add	x8, x27, #0x78
100dc4208:     	ldar	w8, [x8]
100dc420c:     	cbz	w8, 0x100dc4220 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x9e8>
100dc4210:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100dc4214:     	tbz	w0, #0x1f, 0x100dc4220 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x9e8>
100dc4218:     	ldur	x8, [x21, #0x60]
100dc421c:     	cbnz	x8, 0x100dc46a0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xe68>
100dc4220:     	add	x8, x27, #0x68
100dc4224:     	ldar	w8, [x8]
100dc4228:     	cbz	w8, 0x100dc3ea8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x670>
100dc422c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100dc4230:     	mov	x0, x21
100dc4234:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100dc4238:     	b	0x100dc3ea8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x670>
100dc423c:     	cbz	x0, 0x100dc41cc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x994>
100dc4240:     	ldr	q0, [x21, #0x60]
100dc4244:     	stur	q0, [x29, #-0xa0]
100dc4248:     	ldr	x8, [x21, #0x70]
100dc424c:     	stur	x8, [x29, #-0x90]
100dc4250:     	stp	xzr, xzr, [x21, #0x68]
100dc4254:     	stur	xzr, [x21, #0x60]
100dc4258:     	mov	w27, #0x42              ; =66
100dc425c:     	b	0x100dc46b8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xe80>
100dc4260:     	mov	x25, #0x0               ; =0
100dc4264:     	mov	x28, #0x0               ; =0
100dc4268:     	ldr	q0, [x21, #0x60]
100dc426c:     	stur	q0, [x29, #-0xa0]
100dc4270:     	ldr	x8, [x21, #0x70]
100dc4274:     	stur	x8, [x29, #-0x90]
100dc4278:     	stp	xzr, xzr, [x21, #0x68]
100dc427c:     	str	xzr, [x21, #0x60]
100dc4280:     	mov	w27, #0x3d              ; =61
100dc4284:     	b	0x100dc3b40 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x308>
100dc4288:     	sub	x1, x29, #0xa0
100dc428c:     	mov	x0, x21
100dc4290:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100dc4294:     	ldr	x20, [sp, #0x38]
100dc4298:     	tbz	w0, #0x0, 0x100dc4734 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xefc>
100dc429c:     	mov	w27, #0x0               ; =0
100dc42a0:     	ldr	x10, [sp, #0x40]
100dc42a4:     	ldur	x8, [x29, #-0x90]
100dc42a8:     	cbz	x8, 0x100dc42c0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xa88>
100dc42ac:     	ldr	x9, [x8, #0x18]
100dc42b0:     	cmp	x9, x22
100dc42b4:     	b.ne	0x100dc42c0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xa88>
100dc42b8:     	ldr	w8, [x8, #0x24]
100dc42bc:     	str	w8, [x22, #0x28]
100dc42c0:     	ldur	q0, [x29, #-0xa0]
100dc42c4:     	str	q0, [sp, #0x90]
100dc42c8:     	ldur	x8, [x29, #-0x90]
100dc42cc:     	str	x8, [sp, #0xa0]
100dc42d0:     	stp	xzr, xzr, [x29, #-0x98]
100dc42d4:     	stur	xzr, [x29, #-0xa0]
100dc42d8:     	ldr	x0, [x21, #0x140]
100dc42dc:     	str	x28, [x21, #0x140]
100dc42e0:     	cbz	x0, 0x100dc4304 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xacc>
100dc42e4:     	ldr	x8, [x0]
100dc42e8:     	subs	x8, x8, #0x1
100dc42ec:     	str	x8, [x0]
100dc42f0:     	b.ne	0x100dc4304 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xacc>
100dc42f4:     	ldr	x8, [x0, #0x8]
100dc42f8:     	ldr	x8, [x8, #0x30]
100dc42fc:     	blr	x8
100dc4300:     	ldr	x10, [sp, #0x40]
100dc4304:     	ldr	q0, [sp, #0x90]
100dc4308:     	stur	q0, [x29, #-0xa0]
100dc430c:     	ldr	x8, [sp, #0xa0]
100dc4310:     	stur	x8, [x29, #-0x90]
100dc4314:     	b	0x100dc46bc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xe84>
100dc4318:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc431c:     	ldr	x2, [x8, #0xc30]
100dc4320:     	sub	x1, x29, #0xa0
100dc4324:     	mov	x0, x21
100dc4328:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100dc432c:     	ldur	x8, [x29, #-0xa0]
100dc4330:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc4334:     	ldr	x9, [x9, #0x388]
100dc4338:     	cmp	x8, x9
100dc433c:     	b.eq	0x100dc435c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xb24>
100dc4340:     	cbz	x8, 0x100dc435c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xb24>
100dc4344:     	sub	x1, x29, #0xa0
100dc4348:     	sub	x8, x29, #0xa0
100dc434c:     	orr	x2, x8, #0x8
100dc4350:     	add	x3, x8, #0x10
100dc4354:     	mov	x0, x21
100dc4358:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100dc435c:     	ldur	x28, [x29, #-0x98]
100dc4360:     	ldr	x9, [x21, #0x140]
100dc4364:     	mov	w27, #0x42              ; =66
100dc4368:     	cmp	x9, x28
100dc436c:     	b.eq	0x100dc46b8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xe80>
100dc4370:     	ldr	x10, [sp, #0x40]
100dc4374:     	cbz	x9, 0x100dc46bc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xe84>
100dc4378:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc437c:     	ldr	x8, [x8, #0x388]
100dc4380:     	cmp	x9, x8
100dc4384:     	b.eq	0x100dc46bc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xe84>
100dc4388:     	mov	x0, x9
100dc438c:     	mov	x8, x0
100dc4390:     	ldr	x0, [x0, #0x30]
100dc4394:     	cbz	x0, 0x100dc43cc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xb94>
100dc4398:     	cmp	x0, x28
100dc439c:     	b.ne	0x100dc438c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xb54>
100dc43a0:     	str	xzr, [x8, #0x30]
100dc43a4:     	ldr	x8, [x0]
100dc43a8:     	subs	x8, x8, #0x1
100dc43ac:     	str	x8, [x0]
100dc43b0:     	b.ne	0x100dc43cc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xb94>
100dc43b4:     	ldr	x8, [x0, #0x8]
100dc43b8:     	ldr	x8, [x8, #0x30]
100dc43bc:     	mov	x27, x9
100dc43c0:     	blr	x8
100dc43c4:     	mov	x9, x27
100dc43c8:     	ldr	x10, [sp, #0x40]
100dc43cc:     	ldr	x8, [x9]
100dc43d0:     	add	x8, x8, #0x1
100dc43d4:     	str	x8, [x9]
100dc43d8:     	ldr	x0, [x28, #0x30]
100dc43dc:     	str	x9, [x28, #0x30]
100dc43e0:     	cbz	x0, 0x100dc43f4 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xbbc>
100dc43e4:     	ldr	x8, [x0]
100dc43e8:     	subs	x8, x8, #0x1
100dc43ec:     	str	x8, [x0]
100dc43f0:     	b.eq	0x100dc4400 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xbc8>
100dc43f4:     	mov	w27, #0x42              ; =66
100dc43f8:     	mov	x28, x10
100dc43fc:     	b	0x100dc4554 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xd1c>
100dc4400:     	ldr	x8, [x0, #0x8]
100dc4404:     	ldr	x8, [x8, #0x30]
100dc4408:     	mov	x28, x10
100dc440c:     	blr	x8
100dc4410:     	mov	w27, #0x42              ; =66
100dc4414:     	b	0x100dc4554 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xd1c>
100dc4418:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc441c:     	ldr	x1, [x8, #0xc18]
100dc4420:     	bl	0x100dbe9f8 <_GET_STRING_DICT_VALUE>
100dc4424:     	mov	x1, x0
100dc4428:     	b	0x100dc4454 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xc1c>
100dc442c:     	adrp	x20, 0x102620000 <_mod_consts+0x1008>
100dc4430:     	add	x20, x20, #0xb48
100dc4434:     	ldr	x1, [x20, #0xd0]
100dc4438:     	ldr	x2, [x1, #0x18]
100dc443c:     	mov	x0, x24
100dc4440:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100dc4444:     	str	x0, [x20]
100dc4448:     	tbnz	x0, #0x3f, 0x100dc4458 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xc20>
100dc444c:     	add	x8, x25, x0, lsl #4
100dc4450:     	ldr	x1, [x8, #0x8]
100dc4454:     	cbnz	x1, 0x100dc3af0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x2b8>
100dc4458:     	sub	x1, x29, #0xa0
100dc445c:     	sub	x2, x29, #0x80
100dc4460:     	mov	x0, x21
100dc4464:     	bl	0x1024bf9ac <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses.cold.1>
100dc4468:     	tbz	w0, #0x0, 0x100dc4480 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xc48>
100dc446c:     	mov	x25, #0x0               ; =0
100dc4470:     	mov	x28, #0x0               ; =0
100dc4474:     	mov	x24, #0x0               ; =0
100dc4478:     	mov	x26, #0x0               ; =0
100dc447c:     	b	0x100dc3b3c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x304>
100dc4480:     	ldur	x1, [x29, #-0x80]
100dc4484:     	b	0x100dc3af0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x2b8>
100dc4488:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100dc448c:     	add	x0, x0, #0x9c7
100dc4490:     	mov	x1, x20
100dc4494:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100dc4498:     	mov	x0, x21
100dc449c:     	bl	0x100dc1c70 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100dc44a0:     	tbz	w0, #0x0, 0x100dc4538 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xd00>
100dc44a4:     	cbz	x28, 0x100dc44c8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xc90>
100dc44a8:     	ldr	x8, [x28]
100dc44ac:     	subs	x8, x8, #0x1
100dc44b0:     	str	x8, [x28]
100dc44b4:     	b.ne	0x100dc44c8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xc90>
100dc44b8:     	ldr	x8, [x28, #0x8]
100dc44bc:     	ldr	x8, [x8, #0x30]
100dc44c0:     	mov	x0, x28
100dc44c4:     	blr	x8
100dc44c8:     	ldr	x8, [x20]
100dc44cc:     	subs	x8, x8, #0x1
100dc44d0:     	str	x8, [x20]
100dc44d4:     	b.ne	0x100dc44e8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xcb0>
100dc44d8:     	ldr	x8, [x20, #0x8]
100dc44dc:     	ldr	x8, [x8, #0x30]
100dc44e0:     	mov	x0, x20
100dc44e4:     	blr	x8
100dc44e8:     	cbz	x24, 0x100dc4578 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xd40>
100dc44ec:     	ldr	x8, [x24]
100dc44f0:     	add	x8, x8, #0x1
100dc44f4:     	str	x8, [x24]
100dc44f8:     	ldr	x0, [x21, #0x38]
100dc44fc:     	bl	0x100dbecd0 <_popFrameStack>
100dc4500:     	ldr	x8, [x23]
100dc4504:     	subs	x8, x8, #0x1
100dc4508:     	str	x8, [x23]
100dc450c:     	b.eq	0x100dc45d4 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xd9c>
100dc4510:     	ldr	x8, [x26]
100dc4514:     	subs	x8, x8, #0x1
100dc4518:     	str	x8, [x26]
100dc451c:     	b.eq	0x100dc45f4 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xdbc>
100dc4520:     	ldr	x8, [x24]
100dc4524:     	subs	x8, x8, #0x1
100dc4528:     	str	x8, [x24]
100dc452c:     	b.eq	0x100dc4614 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xddc>
100dc4530:     	cbnz	x28, 0x100dc4628 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xdf0>
100dc4534:     	b	0x100dc4648 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xe10>
100dc4538:     	ldr	q0, [x21, #0x60]
100dc453c:     	stur	q0, [x29, #-0xa0]
100dc4540:     	ldr	x8, [x21, #0x70]
100dc4544:     	stur	x8, [x29, #-0x90]
100dc4548:     	stp	xzr, xzr, [x21, #0x68]
100dc454c:     	stur	xzr, [x21, #0x60]
100dc4550:     	mov	w27, #0x3d              ; =61
100dc4554:     	ldur	q0, [x29, #-0xa0]
100dc4558:     	str	q0, [sp, #0x70]
100dc455c:     	ldur	x8, [x29, #-0x90]
100dc4560:     	str	x8, [sp, #0x80]
100dc4564:     	stp	xzr, xzr, [x29, #-0x98]
100dc4568:     	stur	xzr, [x29, #-0xa0]
100dc456c:     	cbz	x28, 0x100dc4700 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xec8>
100dc4570:     	mov	x10, x28
100dc4574:     	b	0x100dc46d4 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xe9c>
100dc4578:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc457c:     	ldr	x2, [x8, #0xc30]
100dc4580:     	sub	x1, x29, #0xa0
100dc4584:     	mov	x0, x21
100dc4588:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100dc458c:     	ldur	x8, [x29, #-0xa0]
100dc4590:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc4594:     	ldr	x9, [x9, #0x388]
100dc4598:     	cmp	x8, x9
100dc459c:     	b.eq	0x100dc45bc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xd84>
100dc45a0:     	cbz	x8, 0x100dc45bc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xd84>
100dc45a4:     	sub	x1, x29, #0xa0
100dc45a8:     	sub	x8, x29, #0xa0
100dc45ac:     	orr	x2, x8, #0x8
100dc45b0:     	add	x3, x8, #0x10
100dc45b4:     	mov	x0, x21
100dc45b8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100dc45bc:     	ldur	x1, [x29, #-0x98]
100dc45c0:     	ldr	x0, [x21, #0x140]
100dc45c4:     	bl	0x100dc1d88 <_CHAIN_EXCEPTION>
100dc45c8:     	mov	x24, #0x0               ; =0
100dc45cc:     	mov	w27, #0x44              ; =68
100dc45d0:     	b	0x100dc3b40 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x308>
100dc45d4:     	ldr	x8, [x23, #0x8]
100dc45d8:     	ldr	x8, [x8, #0x30]
100dc45dc:     	mov	x0, x23
100dc45e0:     	blr	x8
100dc45e4:     	ldr	x8, [x26]
100dc45e8:     	subs	x8, x8, #0x1
100dc45ec:     	str	x8, [x26]
100dc45f0:     	b.ne	0x100dc4520 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xce8>
100dc45f4:     	ldr	x8, [x26, #0x8]
100dc45f8:     	ldr	x8, [x8, #0x30]
100dc45fc:     	mov	x0, x26
100dc4600:     	blr	x8
100dc4604:     	ldr	x8, [x24]
100dc4608:     	subs	x8, x8, #0x1
100dc460c:     	str	x8, [x24]
100dc4610:     	b.ne	0x100dc4530 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xcf8>
100dc4614:     	ldr	x8, [x24, #0x8]
100dc4618:     	ldr	x8, [x8, #0x30]
100dc461c:     	mov	x0, x24
100dc4620:     	blr	x8
100dc4624:     	cbz	x28, 0x100dc4648 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xe10>
100dc4628:     	ldr	x8, [x28]
100dc462c:     	subs	x8, x8, #0x1
100dc4630:     	str	x8, [x28]
100dc4634:     	b.ne	0x100dc4648 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xe10>
100dc4638:     	ldr	x8, [x28, #0x8]
100dc463c:     	ldr	x8, [x8, #0x30]
100dc4640:     	mov	x0, x28
100dc4644:     	blr	x8
100dc4648:     	cbz	x25, 0x100dc466c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xe34>
100dc464c:     	ldr	x8, [x25]
100dc4650:     	subs	x8, x8, #0x1
100dc4654:     	str	x8, [x25]
100dc4658:     	b.ne	0x100dc466c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xe34>
100dc465c:     	ldr	x8, [x25, #0x8]
100dc4660:     	ldr	x8, [x8, #0x30]
100dc4664:     	mov	x0, x25
100dc4668:     	blr	x8
100dc466c:     	ldr	x8, [x27]
100dc4670:     	subs	x8, x8, #0x1
100dc4674:     	str	x8, [x27]
100dc4678:     	b.ne	0x100dc3dc8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x590>
100dc467c:     	ldr	x8, [x27, #0x8]
100dc4680:     	ldr	x8, [x8, #0x30]
100dc4684:     	mov	x0, x27
100dc4688:     	blr	x8
100dc468c:     	b	0x100dc3dc8 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x590>
100dc4690:     	str	xzr, [x21, #0x90]
100dc4694:     	mov	x0, x21
100dc4698:     	bl	0x100dc20a8 <_SET_CURRENT_EXCEPTION_TYPE0>
100dc469c:     	ldr	x8, [x21, #0x60]
100dc46a0:     	stur	x8, [x29, #-0xa0]
100dc46a4:     	ldur	q0, [x21, #0x68]
100dc46a8:     	stur	q0, [x29, #-0x98]
100dc46ac:     	stp	xzr, xzr, [x21, #0x60]
100dc46b0:     	stur	xzr, [x21, #0x70]
100dc46b4:     	mov	w27, #0x3d              ; =61
100dc46b8:     	ldr	x10, [sp, #0x40]
100dc46bc:     	ldur	q0, [x29, #-0xa0]
100dc46c0:     	str	q0, [sp, #0x70]
100dc46c4:     	ldur	x8, [x29, #-0x90]
100dc46c8:     	str	x8, [sp, #0x80]
100dc46cc:     	stp	xzr, xzr, [x29, #-0x98]
100dc46d0:     	stur	xzr, [x29, #-0xa0]
100dc46d4:     	ldr	x8, [x10]
100dc46d8:     	subs	x8, x8, #0x1
100dc46dc:     	str	x8, [x10]
100dc46e0:     	b.eq	0x100dc46ec <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xeb4>
100dc46e4:     	mov	x28, x10
100dc46e8:     	b	0x100dc4700 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xec8>
100dc46ec:     	ldr	x8, [x10, #0x8]
100dc46f0:     	ldr	x8, [x8, #0x30]
100dc46f4:     	mov	x0, x10
100dc46f8:     	mov	x28, x10
100dc46fc:     	blr	x8
100dc4700:     	ldr	x8, [x20]
100dc4704:     	subs	x8, x8, #0x1
100dc4708:     	str	x8, [x20]
100dc470c:     	b.ne	0x100dc4720 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xee8>
100dc4710:     	ldr	x8, [x20, #0x8]
100dc4714:     	ldr	x8, [x8, #0x30]
100dc4718:     	mov	x0, x20
100dc471c:     	blr	x8
100dc4720:     	ldr	q0, [sp, #0x70]
100dc4724:     	stur	q0, [x29, #-0xa0]
100dc4728:     	ldr	x8, [sp, #0x80]
100dc472c:     	stur	x8, [x29, #-0x90]
100dc4730:     	b	0x100dc3b40 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0x308>
100dc4734:     	mov	w27, #0x3e              ; =62
100dc4738:     	ldr	x10, [sp, #0x40]
100dc473c:     	ldur	x8, [x29, #-0x90]
100dc4740:     	cbnz	x8, 0x100dc42ac <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xa74>
100dc4744:     	b	0x100dc42c0 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses+0xa88>
100dc4748:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100dc474c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url>:
100dc474c:     	sub	sp, sp, #0x190
100dc4750:     	stp	x28, x27, [sp, #0x130]
100dc4754:     	stp	x26, x25, [sp, #0x140]
100dc4758:     	stp	x24, x23, [sp, #0x150]
100dc475c:     	stp	x22, x21, [sp, #0x160]
100dc4760:     	stp	x20, x19, [sp, #0x170]
100dc4764:     	stp	x29, x30, [sp, #0x180]
100dc4768:     	add	x29, sp, #0x180
100dc476c:     	mov	x21, x0
100dc4770:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc4774:     	ldr	x8, [x8, #0x10]
100dc4778:     	ldr	x8, [x8]
100dc477c:     	stur	x8, [x29, #-0x60]
100dc4780:     	ldp	x26, x22, [x2]
100dc4784:     	stp	xzr, xzr, [x29, #-0xa0]
100dc4788:     	stur	xzr, [x29, #-0x90]
100dc478c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc4790:     	ldr	x23, [x8, #0xb50]
100dc4794:     	cbz	x23, 0x100dc47d4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x88>
100dc4798:     	ldr	x8, [x23]
100dc479c:     	cmp	x8, #0x2
100dc47a0:     	b.lt	0x100dc47b0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x64>
100dc47a4:     	sub	x8, x8, #0x1
100dc47a8:     	str	x8, [x23]
100dc47ac:     	b	0x100dc47d4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x88>
100dc47b0:     	ldr	x9, [x23, #0x10]
100dc47b4:     	cbz	x9, 0x100dc47fc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xb0>
100dc47b8:     	subs	x8, x8, #0x1
100dc47bc:     	str	x8, [x23]
100dc47c0:     	b.ne	0x100dc47d4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x88>
100dc47c4:     	ldr	x8, [x23, #0x8]
100dc47c8:     	ldr	x8, [x8, #0x30]
100dc47cc:     	mov	x0, x23
100dc47d0:     	blr	x8
100dc47d4:     	adrp	x19, 0x102620000 <_mod_consts+0x1008>
100dc47d8:     	add	x19, x19, #0xad8
100dc47dc:     	ldr	x1, [x19]
100dc47e0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dc47e4:     	ldr	x2, [x8, #0xd60]
100dc47e8:     	mov	x0, x21
100dc47ec:     	mov	w3, #0x58               ; =88
100dc47f0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100dc47f4:     	mov	x23, x0
100dc47f8:     	str	x0, [x19, #0x78]
100dc47fc:     	ldr	x9, [x21, #0x38]
100dc4800:     	add	x10, x23, #0x58
100dc4804:     	ldr	x8, [x9, #0x8]
100dc4808:     	str	x8, [x23, #0x88]
100dc480c:     	str	x10, [x9, #0x8]
100dc4810:     	cbz	x8, 0x100dc485c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x110>
100dc4814:     	ldrb	w9, [x8, #0x45]
100dc4818:     	cmp	w9, #0x1
100dc481c:     	b.eq	0x100dc483c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xf0>
100dc4820:     	ldr	x9, [x8, #0x38]
100dc4824:     	ldr	x10, [x8, #0x20]
100dc4828:     	ldrsw	x11, [x10, #0xa8]
100dc482c:     	add	x10, x10, x11, lsl #1
100dc4830:     	add	x10, x10, #0xb8
100dc4834:     	cmp	x9, x10
100dc4838:     	b.lo	0x100dc485c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x110>
100dc483c:     	ldr	x9, [x23, #0x80]
100dc4840:     	cbz	x9, 0x100dc485c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x110>
100dc4844:     	ldr	x8, [x8, #0x28]
100dc4848:     	str	x8, [x9, #0x10]
100dc484c:     	cbz	x8, 0x100dc485c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x110>
100dc4850:     	ldr	x9, [x8]
100dc4854:     	add	x9, x9, #0x1
100dc4858:     	str	x9, [x8]
100dc485c:     	str	wzr, [x23, #0x40]
100dc4860:     	ldr	x8, [x23]
100dc4864:     	add	x8, x8, #0x1
100dc4868:     	str	x8, [x23]
100dc486c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc4870:     	ldr	x25, [x25, #0x3a0]
100dc4874:     	cmp	x26, x25
100dc4878:     	str	x26, [sp, #0x80]
100dc487c:     	stp	x22, x21, [sp, #0x90]
100dc4880:     	b.eq	0x100dc48d4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x188>
100dc4884:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc4888:     	ldr	x8, [x8, #0x380]
100dc488c:     	cmp	x26, x8
100dc4890:     	b.eq	0x100dc491c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1d0>
100dc4894:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc4898:     	ldr	x8, [x8, #0x388]
100dc489c:     	cmp	x26, x8
100dc48a0:     	b.eq	0x100dc491c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1d0>
100dc48a4:     	ldr	x8, [x26, #0x8]
100dc48a8:     	ldr	x9, [x8, #0x60]
100dc48ac:     	cbz	x9, 0x100dc48dc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x190>
100dc48b0:     	ldr	x9, [x9, #0x48]
100dc48b4:     	cbz	x9, 0x100dc48dc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x190>
100dc48b8:     	mov	x0, x26
100dc48bc:     	blr	x9
100dc48c0:     	sxtw	x0, w0
100dc48c4:     	mov	x8, x26
100dc48c8:     	cmp	x0, #0x0
100dc48cc:     	b.gt	0x100dc4928 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1dc>
100dc48d0:     	b	0x100dc4918 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1cc>
100dc48d4:     	mov	x8, x25
100dc48d8:     	b	0x100dc4928 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1dc>
100dc48dc:     	ldr	x9, [x8, #0x70]
100dc48e0:     	cbz	x9, 0x100dc48ec <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1a0>
100dc48e4:     	ldr	x9, [x9]
100dc48e8:     	cbnz	x9, 0x100dc4904 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1b8>
100dc48ec:     	ldr	x9, [x8, #0x68]
100dc48f0:     	mov	x8, x26
100dc48f4:     	cbz	x9, 0x100dc4928 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1dc>
100dc48f8:     	ldr	x9, [x9]
100dc48fc:     	mov	x8, x26
100dc4900:     	cbz	x9, 0x100dc4928 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1dc>
100dc4904:     	mov	x0, x26
100dc4908:     	blr	x9
100dc490c:     	mov	x8, x26
100dc4910:     	cmp	x0, #0x0
100dc4914:     	b.gt	0x100dc4928 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1dc>
100dc4918:     	cbnz	x0, 0x100dc4aa0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x354>
100dc491c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc4920:     	add	x8, x8, #0xf78
100dc4924:     	ldr	x8, [x8, #0x48]
100dc4928:     	mov	x0, x8
100dc492c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100dc4930:     	cbz	x0, 0x100dc4aa0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x354>
100dc4934:     	mov	x24, x0
100dc4938:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc493c:     	ldr	x2, [x8, #0xb88]
100dc4940:     	mov	x0, x21
100dc4944:     	mov	x1, x24
100dc4948:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc494c:     	mov	x19, x0
100dc4950:     	ldr	x8, [x24]
100dc4954:     	subs	x8, x8, #0x1
100dc4958:     	str	x8, [x24]
100dc495c:     	b.eq	0x100dc4968 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x21c>
100dc4960:     	cbnz	x19, 0x100dc497c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x230>
100dc4964:     	b	0x100dc4aa0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x354>
100dc4968:     	ldr	x8, [x24, #0x8]
100dc496c:     	ldr	x8, [x8, #0x30]
100dc4970:     	mov	x0, x24
100dc4974:     	blr	x8
100dc4978:     	cbz	x19, 0x100dc4aa0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x354>
100dc497c:     	mov	w8, #0x48               ; =72
100dc4980:     	str	w8, [x23, #0x28]
100dc4984:     	mov	x0, x21
100dc4988:     	mov	x1, x19
100dc498c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100dc4990:     	mov	x24, x0
100dc4994:     	ldr	x8, [x19]
100dc4998:     	subs	x8, x8, #0x1
100dc499c:     	str	x8, [x19]
100dc49a0:     	b.eq	0x100dc49ac <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x260>
100dc49a4:     	cbnz	x24, 0x100dc49c0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x274>
100dc49a8:     	b	0x100dc4aa0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x354>
100dc49ac:     	ldr	x8, [x19, #0x8]
100dc49b0:     	ldr	x8, [x8, #0x30]
100dc49b4:     	mov	x0, x19
100dc49b8:     	blr	x8
100dc49bc:     	cbz	x24, 0x100dc4aa0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x354>
100dc49c0:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc49c4:     	ldr	x2, [x8, #0xb98]
100dc49c8:     	mov	x0, x21
100dc49cc:     	mov	x1, x24
100dc49d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc49d4:     	mov	x19, x0
100dc49d8:     	ldr	x8, [x24]
100dc49dc:     	subs	x8, x8, #0x1
100dc49e0:     	str	x8, [x24]
100dc49e4:     	b.eq	0x100dc49f0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x2a4>
100dc49e8:     	cbnz	x19, 0x100dc4a04 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x2b8>
100dc49ec:     	b	0x100dc4aa0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x354>
100dc49f0:     	ldr	x8, [x24, #0x8]
100dc49f4:     	ldr	x8, [x8, #0x30]
100dc49f8:     	mov	x0, x24
100dc49fc:     	blr	x8
100dc4a00:     	cbz	x19, 0x100dc4aa0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x354>
100dc4a04:     	mov	w8, #0x48               ; =72
100dc4a08:     	str	w8, [x23, #0x28]
100dc4a0c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc4a10:     	ldr	x2, [x8, #0xc38]
100dc4a14:     	mov	x0, x21
100dc4a18:     	mov	x1, x19
100dc4a1c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100dc4a20:     	mov	x20, x0
100dc4a24:     	ldr	x8, [x19]
100dc4a28:     	subs	x8, x8, #0x1
100dc4a2c:     	str	x8, [x19]
100dc4a30:     	b.eq	0x100dc4a8c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x340>
100dc4a34:     	cbz	x20, 0x100dc4aa0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x354>
100dc4a38:     	str	x20, [sp, #0x88]
100dc4a3c:     	cmp	x20, x25
100dc4a40:     	b.eq	0x100dc4f68 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x81c>
100dc4a44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc4a48:     	ldr	x8, [x8, #0x380]
100dc4a4c:     	ldr	x9, [sp, #0x88]
100dc4a50:     	cmp	x9, x8
100dc4a54:     	b.eq	0x100dc52e0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xb94>
100dc4a58:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc4a5c:     	ldr	x8, [x8, #0x388]
100dc4a60:     	cmp	x9, x8
100dc4a64:     	b.eq	0x100dc52e0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xb94>
100dc4a68:     	ldr	x8, [x9, #0x8]
100dc4a6c:     	ldr	x9, [x8, #0x60]
100dc4a70:     	cbz	x9, 0x100dc4f2c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x7e0>
100dc4a74:     	ldr	x9, [x9, #0x48]
100dc4a78:     	cbz	x9, 0x100dc4f2c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x7e0>
100dc4a7c:     	ldr	x0, [sp, #0x88]
100dc4a80:     	blr	x9
100dc4a84:     	sxtw	x0, w0
100dc4a88:     	b	0x100dc4f60 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x814>
100dc4a8c:     	ldr	x8, [x19, #0x8]
100dc4a90:     	ldr	x8, [x8, #0x30]
100dc4a94:     	mov	x0, x19
100dc4a98:     	blr	x8
100dc4a9c:     	cbnz	x20, 0x100dc4a38 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x2ec>
100dc4aa0:     	str	xzr, [sp, #0x88]
100dc4aa4:     	mov	x26, #0x0               ; =0
100dc4aa8:     	mov	x14, #0x0               ; =0
100dc4aac:     	mov	x12, #0x0               ; =0
100dc4ab0:     	mov	x11, #0x0               ; =0
100dc4ab4:     	mov	x10, #0x0               ; =0
100dc4ab8:     	mov	x28, #0x0               ; =0
100dc4abc:     	mov	x27, #0x0               ; =0
100dc4ac0:     	mov	x9, #0x0                ; =0
100dc4ac4:     	ldr	q0, [x21, #0x60]
100dc4ac8:     	stur	q0, [x29, #-0xa0]
100dc4acc:     	ldr	x8, [x21, #0x70]
100dc4ad0:     	stur	x8, [x29, #-0x90]
100dc4ad4:     	stp	xzr, xzr, [x21, #0x68]
100dc4ad8:     	str	xzr, [x21, #0x60]
100dc4adc:     	mov	w1, #0x48               ; =72
100dc4ae0:     	ldur	x20, [x29, #-0x90]
100dc4ae4:     	cbz	x20, 0x100dc4b34 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x3e8>
100dc4ae8:     	ldr	x8, [x20, #0x18]
100dc4aec:     	cmp	x8, x23
100dc4af0:     	b.eq	0x100dc4ba8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x45c>
100dc4af4:     	mov	x0, x23
100dc4af8:     	mov	x19, x14
100dc4afc:     	mov	x21, x12
100dc4b00:     	mov	x25, x11
100dc4b04:     	mov	x24, x10
100dc4b08:     	mov	x22, x28
100dc4b0c:     	mov	x28, x27
100dc4b10:     	mov	x27, x9
100dc4b14:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc4b18:     	str	x20, [x0, #0x10]
100dc4b1c:     	ldr	x8, [x20]
100dc4b20:     	add	x8, x8, #0x1
100dc4b24:     	str	x8, [x20]
100dc4b28:     	ldur	x8, [x29, #-0x90]
100dc4b2c:     	cbnz	x8, 0x100dc4b60 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x414>
100dc4b30:     	b	0x100dc4b88 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x43c>
100dc4b34:     	mov	x0, x23
100dc4b38:     	mov	x19, x14
100dc4b3c:     	mov	x21, x12
100dc4b40:     	mov	x25, x11
100dc4b44:     	mov	x24, x10
100dc4b48:     	mov	x22, x28
100dc4b4c:     	mov	x28, x27
100dc4b50:     	mov	x27, x9
100dc4b54:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc4b58:     	ldur	x8, [x29, #-0x90]
100dc4b5c:     	cbz	x8, 0x100dc4b88 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x43c>
100dc4b60:     	ldr	x9, [x8]
100dc4b64:     	subs	x9, x9, #0x1
100dc4b68:     	str	x9, [x8]
100dc4b6c:     	b.ne	0x100dc4b88 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x43c>
100dc4b70:     	ldr	x9, [x8, #0x8]
100dc4b74:     	ldr	x9, [x9, #0x30]
100dc4b78:     	mov	x20, x0
100dc4b7c:     	mov	x0, x8
100dc4b80:     	blr	x9
100dc4b84:     	mov	x0, x20
100dc4b88:     	stur	x0, [x29, #-0x90]
100dc4b8c:     	mov	x9, x27
100dc4b90:     	mov	x27, x28
100dc4b94:     	mov	x28, x22
100dc4b98:     	mov	x10, x24
100dc4b9c:     	mov	x11, x25
100dc4ba0:     	mov	x12, x21
100dc4ba4:     	mov	x14, x19
100dc4ba8:     	stp	x14, x26, [sp, #0x70]
100dc4bac:     	stp	x14, x26, [sp, #0x48]
100dc4bb0:     	mov	x21, x12
100dc4bb4:     	stp	x11, x12, [sp, #0x38]
100dc4bb8:     	mov	x25, x11
100dc4bbc:     	mov	x24, x10
100dc4bc0:     	stp	x28, x10, [sp, #0x28]
100dc4bc4:     	mov	x22, x28
100dc4bc8:     	mov	x28, x27
100dc4bcc:     	stp	x9, x27, [sp, #0x18]
100dc4bd0:     	mov	x27, x9
100dc4bd4:     	ldp	x26, x8, [sp, #0x88]
100dc4bd8:     	stp	x8, x26, [sp, #0x8]
100dc4bdc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100dc4be0:     	add	x1, x1, #0xbc0
100dc4be4:     	ldr	x20, [sp, #0x80]
100dc4be8:     	str	x20, [sp]
100dc4bec:     	mov	x0, x23
100dc4bf0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100dc4bf4:     	adrp	x9, 0x102620000 <_mod_consts+0x1008>
100dc4bf8:     	ldr	x0, [x9, #0xb50]
100dc4bfc:     	cmp	x23, x0
100dc4c00:     	b.ne	0x100dc4c28 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x4dc>
100dc4c04:     	ldr	x8, [x0]
100dc4c08:     	subs	x8, x8, #0x1
100dc4c0c:     	str	x8, [x0]
100dc4c10:     	b.ne	0x100dc4c24 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x4d8>
100dc4c14:     	ldr	x8, [x0, #0x8]
100dc4c18:     	ldr	x8, [x8, #0x30]
100dc4c1c:     	blr	x8
100dc4c20:     	adrp	x9, 0x102620000 <_mod_consts+0x1008>
100dc4c24:     	str	xzr, [x9, #0xb50]
100dc4c28:     	ldr	x8, [sp, #0x98]
100dc4c2c:     	ldr	x8, [x8, #0x38]
100dc4c30:     	ldr	x9, [x8, #0x8]
100dc4c34:     	ldp	x23, x9, [x9, #0x28]
100dc4c38:     	str	x9, [x8, #0x8]
100dc4c3c:     	mov	w8, #-0x1               ; =-1
100dc4c40:     	str	w8, [x23, #0x40]
100dc4c44:     	ldr	x0, [x23, #0x10]
100dc4c48:     	cbz	x0, 0x100dc4c60 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x514>
100dc4c4c:     	str	xzr, [x23, #0x10]
100dc4c50:     	ldr	x8, [x0]
100dc4c54:     	subs	x8, x8, #0x1
100dc4c58:     	str	x8, [x0]
100dc4c5c:     	b.eq	0x100dc4f0c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x7c0>
100dc4c60:     	ldr	x8, [x23]
100dc4c64:     	subs	x8, x8, #0x1
100dc4c68:     	str	x8, [x23]
100dc4c6c:     	b.ne	0x100dc4c80 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x534>
100dc4c70:     	ldr	x8, [x23, #0x8]
100dc4c74:     	ldr	x8, [x8, #0x30]
100dc4c78:     	mov	x0, x23
100dc4c7c:     	blr	x8
100dc4c80:     	str	xzr, [x23, #0x88]
100dc4c84:     	ldur	q0, [x29, #-0xa0]
100dc4c88:     	str	q0, [sp, #0xa0]
100dc4c8c:     	ldur	x8, [x29, #-0x90]
100dc4c90:     	str	x8, [sp, #0xb0]
100dc4c94:     	stp	xzr, xzr, [x29, #-0xa0]
100dc4c98:     	stur	xzr, [x29, #-0x90]
100dc4c9c:     	cbz	x26, 0x100dc4cc0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x574>
100dc4ca0:     	ldr	x8, [x26]
100dc4ca4:     	subs	x8, x8, #0x1
100dc4ca8:     	str	x8, [x26]
100dc4cac:     	b.ne	0x100dc4cc0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x574>
100dc4cb0:     	ldr	x8, [x26, #0x8]
100dc4cb4:     	ldr	x8, [x8, #0x30]
100dc4cb8:     	mov	x0, x26
100dc4cbc:     	blr	x8
100dc4cc0:     	cbz	x27, 0x100dc4ce4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x598>
100dc4cc4:     	ldr	x8, [x27]
100dc4cc8:     	subs	x8, x8, #0x1
100dc4ccc:     	str	x8, [x27]
100dc4cd0:     	b.ne	0x100dc4ce4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x598>
100dc4cd4:     	ldr	x8, [x27, #0x8]
100dc4cd8:     	ldr	x8, [x8, #0x30]
100dc4cdc:     	mov	x0, x27
100dc4ce0:     	blr	x8
100dc4ce4:     	cbz	x28, 0x100dc4d08 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x5bc>
100dc4ce8:     	ldr	x8, [x28]
100dc4cec:     	subs	x8, x8, #0x1
100dc4cf0:     	str	x8, [x28]
100dc4cf4:     	b.ne	0x100dc4d08 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x5bc>
100dc4cf8:     	ldr	x8, [x28, #0x8]
100dc4cfc:     	ldr	x8, [x8, #0x30]
100dc4d00:     	mov	x0, x28
100dc4d04:     	blr	x8
100dc4d08:     	cbz	x22, 0x100dc4d2c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x5e0>
100dc4d0c:     	ldr	x8, [x22]
100dc4d10:     	subs	x8, x8, #0x1
100dc4d14:     	str	x8, [x22]
100dc4d18:     	b.ne	0x100dc4d2c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x5e0>
100dc4d1c:     	ldr	x8, [x22, #0x8]
100dc4d20:     	ldr	x8, [x8, #0x30]
100dc4d24:     	mov	x0, x22
100dc4d28:     	blr	x8
100dc4d2c:     	ldr	x22, [sp, #0x90]
100dc4d30:     	cbz	x24, 0x100dc4d54 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x608>
100dc4d34:     	ldr	x8, [x24]
100dc4d38:     	subs	x8, x8, #0x1
100dc4d3c:     	str	x8, [x24]
100dc4d40:     	b.ne	0x100dc4d54 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x608>
100dc4d44:     	ldr	x8, [x24, #0x8]
100dc4d48:     	ldr	x8, [x8, #0x30]
100dc4d4c:     	mov	x0, x24
100dc4d50:     	blr	x8
100dc4d54:     	cbz	x25, 0x100dc4d78 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x62c>
100dc4d58:     	ldr	x8, [x25]
100dc4d5c:     	subs	x8, x8, #0x1
100dc4d60:     	str	x8, [x25]
100dc4d64:     	b.ne	0x100dc4d78 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x62c>
100dc4d68:     	ldr	x8, [x25, #0x8]
100dc4d6c:     	ldr	x8, [x8, #0x30]
100dc4d70:     	mov	x0, x25
100dc4d74:     	blr	x8
100dc4d78:     	cbz	x21, 0x100dc4d9c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x650>
100dc4d7c:     	ldr	x8, [x21]
100dc4d80:     	subs	x8, x8, #0x1
100dc4d84:     	str	x8, [x21]
100dc4d88:     	b.ne	0x100dc4d9c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x650>
100dc4d8c:     	ldr	x8, [x21, #0x8]
100dc4d90:     	ldr	x8, [x8, #0x30]
100dc4d94:     	mov	x0, x21
100dc4d98:     	blr	x8
100dc4d9c:     	ldr	x21, [sp, #0x98]
100dc4da0:     	ldr	x0, [sp, #0x70]
100dc4da4:     	cbz	x0, 0x100dc4dc4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x678>
100dc4da8:     	ldr	x8, [x0]
100dc4dac:     	subs	x8, x8, #0x1
100dc4db0:     	str	x8, [x0]
100dc4db4:     	b.ne	0x100dc4dc4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x678>
100dc4db8:     	ldr	x8, [x0, #0x8]
100dc4dbc:     	ldr	x8, [x8, #0x30]
100dc4dc0:     	blr	x8
100dc4dc4:     	ldr	x0, [sp, #0x78]
100dc4dc8:     	cbz	x0, 0x100dc4de8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x69c>
100dc4dcc:     	ldr	x8, [x0]
100dc4dd0:     	subs	x8, x8, #0x1
100dc4dd4:     	str	x8, [x0]
100dc4dd8:     	b.ne	0x100dc4de8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x69c>
100dc4ddc:     	ldr	x8, [x0, #0x8]
100dc4de0:     	ldr	x8, [x8, #0x30]
100dc4de4:     	blr	x8
100dc4de8:     	ldr	q0, [sp, #0xa0]
100dc4dec:     	stur	q0, [x29, #-0xa0]
100dc4df0:     	ldr	x8, [sp, #0xb0]
100dc4df4:     	stur	x8, [x29, #-0x90]
100dc4df8:     	ldr	x8, [x20]
100dc4dfc:     	subs	x8, x8, #0x1
100dc4e00:     	str	x8, [x20]
100dc4e04:     	b.eq	0x100dc4ed8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x78c>
100dc4e08:     	ldr	x8, [x22]
100dc4e0c:     	subs	x8, x8, #0x1
100dc4e10:     	str	x8, [x22]
100dc4e14:     	b.eq	0x100dc4ef8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x7ac>
100dc4e18:     	ldur	x8, [x29, #-0x90]
100dc4e1c:     	ldp	x0, x19, [x21, #0x60]
100dc4e20:     	ldr	x22, [x21, #0x70]
100dc4e24:     	ldur	q0, [x29, #-0xa0]
100dc4e28:     	str	q0, [x21, #0x60]
100dc4e2c:     	str	x8, [x21, #0x70]
100dc4e30:     	cbz	x0, 0x100dc4e50 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x704>
100dc4e34:     	ldr	x8, [x0]
100dc4e38:     	subs	x8, x8, #0x1
100dc4e3c:     	str	x8, [x0]
100dc4e40:     	b.ne	0x100dc4e50 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x704>
100dc4e44:     	ldr	x8, [x0, #0x8]
100dc4e48:     	ldr	x8, [x8, #0x30]
100dc4e4c:     	blr	x8
100dc4e50:     	cbz	x19, 0x100dc4e74 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x728>
100dc4e54:     	ldr	x8, [x19]
100dc4e58:     	subs	x8, x8, #0x1
100dc4e5c:     	str	x8, [x19]
100dc4e60:     	b.ne	0x100dc4e74 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x728>
100dc4e64:     	ldr	x8, [x19, #0x8]
100dc4e68:     	ldr	x8, [x8, #0x30]
100dc4e6c:     	mov	x0, x19
100dc4e70:     	blr	x8
100dc4e74:     	mov	x23, #0x0               ; =0
100dc4e78:     	cbz	x22, 0x100dc4e9c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x750>
100dc4e7c:     	ldr	x8, [x22]
100dc4e80:     	subs	x8, x8, #0x1
100dc4e84:     	str	x8, [x22]
100dc4e88:     	b.ne	0x100dc4e9c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x750>
100dc4e8c:     	ldr	x8, [x22, #0x8]
100dc4e90:     	ldr	x8, [x8, #0x30]
100dc4e94:     	mov	x0, x22
100dc4e98:     	blr	x8
100dc4e9c:     	ldur	x8, [x29, #-0x60]
100dc4ea0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc4ea4:     	ldr	x9, [x9, #0x10]
100dc4ea8:     	ldr	x9, [x9]
100dc4eac:     	cmp	x9, x8
100dc4eb0:     	b.ne	0x100dc5b98 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x144c>
100dc4eb4:     	mov	x0, x23
100dc4eb8:     	ldp	x29, x30, [sp, #0x180]
100dc4ebc:     	ldp	x20, x19, [sp, #0x170]
100dc4ec0:     	ldp	x22, x21, [sp, #0x160]
100dc4ec4:     	ldp	x24, x23, [sp, #0x150]
100dc4ec8:     	ldp	x26, x25, [sp, #0x140]
100dc4ecc:     	ldp	x28, x27, [sp, #0x130]
100dc4ed0:     	add	sp, sp, #0x190
100dc4ed4:     	ret
100dc4ed8:     	ldr	x8, [x20, #0x8]
100dc4edc:     	ldr	x8, [x8, #0x30]
100dc4ee0:     	mov	x0, x20
100dc4ee4:     	blr	x8
100dc4ee8:     	ldr	x8, [x22]
100dc4eec:     	subs	x8, x8, #0x1
100dc4ef0:     	str	x8, [x22]
100dc4ef4:     	b.ne	0x100dc4e18 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x6cc>
100dc4ef8:     	ldr	x8, [x22, #0x8]
100dc4efc:     	ldr	x8, [x8, #0x30]
100dc4f00:     	mov	x0, x22
100dc4f04:     	blr	x8
100dc4f08:     	b	0x100dc4e18 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x6cc>
100dc4f0c:     	ldr	x8, [x0, #0x8]
100dc4f10:     	ldr	x8, [x8, #0x30]
100dc4f14:     	blr	x8
100dc4f18:     	ldr	x8, [x23]
100dc4f1c:     	subs	x8, x8, #0x1
100dc4f20:     	str	x8, [x23]
100dc4f24:     	b.ne	0x100dc4c80 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x534>
100dc4f28:     	b	0x100dc4c70 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x524>
100dc4f2c:     	ldr	x9, [x8, #0x70]
100dc4f30:     	cbz	x9, 0x100dc4f48 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x7fc>
100dc4f34:     	ldr	x9, [x9]
100dc4f38:     	cbz	x9, 0x100dc4f48 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x7fc>
100dc4f3c:     	ldr	x0, [sp, #0x88]
100dc4f40:     	blr	x9
100dc4f44:     	b	0x100dc4f60 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x814>
100dc4f48:     	ldr	x8, [x8, #0x68]
100dc4f4c:     	cbz	x8, 0x100dc4f68 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x81c>
100dc4f50:     	ldr	x8, [x8]
100dc4f54:     	cbz	x8, 0x100dc4f68 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x81c>
100dc4f58:     	ldr	x0, [sp, #0x88]
100dc4f5c:     	blr	x8
100dc4f60:     	cmp	x0, #0x0
100dc4f64:     	b.le	0x100dc529c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xb50>
100dc4f68:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dc4f6c:     	ldr	x0, [x8, #0xd68]
100dc4f70:     	ldr	x19, [x0, #0x20]
100dc4f74:     	ldrb	w8, [x19, #0xa]
100dc4f78:     	cbz	w8, 0x100dc5984 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1238>
100dc4f7c:     	ldr	w8, [x19, #0xc]
100dc4f80:     	cbnz	w8, 0x100dc4f98 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x84c>
100dc4f84:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100dc4f88:     	ldr	w8, [x9, #0xfc]
100dc4f8c:     	add	w10, w8, #0x1
100dc4f90:     	str	w10, [x9, #0xfc]
100dc4f94:     	str	w8, [x19, #0xc]
100dc4f98:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100dc4f9c:     	ldr	w10, [x9, #0x10c]
100dc4fa0:     	cmp	w8, w10
100dc4fa4:     	b.ne	0x100dc4fb4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x868>
100dc4fa8:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc4fac:     	ldr	x0, [x8, #0xb58]
100dc4fb0:     	b	0x100dc4fd4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x888>
100dc4fb4:     	str	w8, [x9, #0x10c]
100dc4fb8:     	adrp	x20, 0x102620000 <_mod_consts+0x1008>
100dc4fbc:     	add	x20, x20, #0xb58
100dc4fc0:     	ldr	x1, [x20, #0xf0]
100dc4fc4:     	ldr	x2, [x1, #0x18]
100dc4fc8:     	mov	x0, x19
100dc4fcc:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100dc4fd0:     	str	x0, [x20]
100dc4fd4:     	tbnz	x0, #0x3f, 0x100dc59c4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1278>
100dc4fd8:     	ldrb	w8, [x19, #0x9]
100dc4fdc:     	mov	w9, #0x1                ; =1
100dc4fe0:     	lsl	x8, x9, x8
100dc4fe4:     	add	x8, x19, x8
100dc4fe8:     	add	x24, x8, #0x20
100dc4fec:     	add	x8, x24, x0, lsl #4
100dc4ff0:     	ldr	x1, [x8, #0x8]
100dc4ff4:     	cbz	x1, 0x100dc5998 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x124c>
100dc4ff8:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc4ffc:     	ldr	x2, [x8, #0xc50]
100dc5000:     	mov	x0, x21
100dc5004:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc5008:     	cbz	x0, 0x100dc50c8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x97c>
100dc500c:     	mov	x19, x0
100dc5010:     	mov	w8, #0x4d               ; =77
100dc5014:     	str	w8, [x23, #0x28]
100dc5018:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc501c:     	ldr	x2, [x8, #0xc58]
100dc5020:     	mov	x0, x21
100dc5024:     	mov	x1, x19
100dc5028:     	ldr	x3, [sp, #0x88]
100dc502c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100dc5030:     	ldr	x8, [x19]
100dc5034:     	subs	x8, x8, #0x1
100dc5038:     	str	x8, [x19]
100dc503c:     	b.ne	0x100dc5058 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x90c>
100dc5040:     	ldr	x8, [x19, #0x8]
100dc5044:     	ldr	x8, [x8, #0x30]
100dc5048:     	mov	x20, x0
100dc504c:     	mov	x0, x19
100dc5050:     	blr	x8
100dc5054:     	mov	x0, x20
100dc5058:     	cbz	x0, 0x100dc50c8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x97c>
100dc505c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5060:     	ldr	x2, [x8, #0xc68]
100dc5064:     	mov	x1, x0
100dc5068:     	mov	x0, x21
100dc506c:     	str	x1, [sp, #0x78]
100dc5070:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc5074:     	cbz	x0, 0x100dc56b4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xf68>
100dc5078:     	mov	x19, x0
100dc507c:     	cmp	x0, x25
100dc5080:     	b.eq	0x100dc54d8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xd8c>
100dc5084:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc5088:     	ldr	x8, [x8, #0x380]
100dc508c:     	cmp	x19, x8
100dc5090:     	b.eq	0x100dc5578 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xe2c>
100dc5094:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc5098:     	ldr	x8, [x8, #0x388]
100dc509c:     	cmp	x19, x8
100dc50a0:     	b.eq	0x100dc5578 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xe2c>
100dc50a4:     	ldr	x8, [x19, #0x8]
100dc50a8:     	ldr	x9, [x8, #0x60]
100dc50ac:     	cbz	x9, 0x100dc54e0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xd94>
100dc50b0:     	ldr	x9, [x9, #0x48]
100dc50b4:     	cbz	x9, 0x100dc54e0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xd94>
100dc50b8:     	mov	x0, x19
100dc50bc:     	blr	x9
100dc50c0:     	sxtw	x0, w0
100dc50c4:     	b	0x100dc5514 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xdc8>
100dc50c8:     	mov	x8, x21
100dc50cc:     	ldr	q0, [x8, #0x60]!
100dc50d0:     	stur	q0, [x29, #-0xa0]
100dc50d4:     	ldr	x9, [x21, #0x70]
100dc50d8:     	stur	x9, [x29, #-0x90]
100dc50dc:     	stp	xzr, xzr, [x8]
100dc50e0:     	str	xzr, [x8, #0x10]
100dc50e4:     	ldur	q0, [x29, #-0xa0]
100dc50e8:     	stur	q0, [x29, #-0x80]
100dc50ec:     	ldur	x8, [x29, #-0x90]
100dc50f0:     	stur	x8, [x29, #-0x70]
100dc50f4:     	stp	xzr, xzr, [x29, #-0x98]
100dc50f8:     	stur	xzr, [x29, #-0xa0]
100dc50fc:     	ldr	x19, [x21, #0x140]
100dc5100:     	cbz	x19, 0x100dc5110 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x9c4>
100dc5104:     	ldr	x8, [x19]
100dc5108:     	add	x8, x8, #0x1
100dc510c:     	str	x8, [x19]
100dc5110:     	ldur	x20, [x29, #-0x70]
100dc5114:     	mov	x0, x23
100dc5118:     	mov	w1, #0x4d               ; =77
100dc511c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc5120:     	cbz	x20, 0x100dc5134 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x9e8>
100dc5124:     	str	x20, [x0, #0x10]
100dc5128:     	ldr	x8, [x20]
100dc512c:     	add	x8, x8, #0x1
100dc5130:     	str	x8, [x20]
100dc5134:     	ldur	x8, [x29, #-0x70]
100dc5138:     	cbz	x8, 0x100dc5164 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xa18>
100dc513c:     	ldr	x9, [x8]
100dc5140:     	subs	x9, x9, #0x1
100dc5144:     	str	x9, [x8]
100dc5148:     	b.ne	0x100dc5164 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xa18>
100dc514c:     	ldr	x9, [x8, #0x8]
100dc5150:     	ldr	x9, [x9, #0x30]
100dc5154:     	mov	x20, x0
100dc5158:     	mov	x0, x8
100dc515c:     	blr	x9
100dc5160:     	mov	x0, x20
100dc5164:     	stur	x0, [x29, #-0x70]
100dc5168:     	sub	x1, x29, #0x80
100dc516c:     	mov	x0, x21
100dc5170:     	bl	0x100dc0168 <_PUBLISH_CURRENT_EXCEPTION>
100dc5174:     	ldr	x8, [x21, #0x140]
100dc5178:     	ldr	x1, [x8, #0x8]
100dc517c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc5180:     	ldr	x8, [x8, #0xe0]
100dc5184:     	ldr	x2, [x8]
100dc5188:     	mov	x0, x21
100dc518c:     	bl	0x100dc02a8 <_EXCEPTION_MATCH_BOOL>
100dc5190:     	cbz	w0, 0x100dc51f0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xaa4>
100dc5194:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5198:     	ldr	x23, [x8, #0xc60]
100dc519c:     	ldr	x8, [x23]
100dc51a0:     	add	x8, x8, #0x1
100dc51a4:     	str	x8, [x23]
100dc51a8:     	ldr	x0, [x21, #0x140]
100dc51ac:     	str	x19, [x21, #0x140]
100dc51b0:     	cbz	x0, 0x100dc51d0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xa84>
100dc51b4:     	ldr	x8, [x0]
100dc51b8:     	subs	x8, x8, #0x1
100dc51bc:     	str	x8, [x0]
100dc51c0:     	b.ne	0x100dc51d0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xa84>
100dc51c4:     	ldr	x8, [x0, #0x8]
100dc51c8:     	ldr	x8, [x8, #0x30]
100dc51cc:     	blr	x8
100dc51d0:     	mov	x20, #0x0               ; =0
100dc51d4:     	mov	x19, #0x0               ; =0
100dc51d8:     	mov	x25, #0x0               ; =0
100dc51dc:     	mov	x24, #0x0               ; =0
100dc51e0:     	stp	xzr, xzr, [sp, #0x70]
100dc51e4:     	mov	x28, #0x0               ; =0
100dc51e8:     	mov	x27, #0x0               ; =0
100dc51ec:     	b	0x100dc5310 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xbc4>
100dc51f0:     	sub	x1, x29, #0xa0
100dc51f4:     	mov	x0, x21
100dc51f8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100dc51fc:     	tbz	w0, #0x0, 0x100dc59fc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x12b0>
100dc5200:     	mov	w1, #0x0                ; =0
100dc5204:     	ldur	x8, [x29, #-0x90]
100dc5208:     	cbz	x8, 0x100dc5220 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xad4>
100dc520c:     	ldr	x9, [x8, #0x18]
100dc5210:     	cmp	x9, x23
100dc5214:     	b.ne	0x100dc5220 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xad4>
100dc5218:     	ldr	w8, [x8, #0x24]
100dc521c:     	str	w8, [x23, #0x28]
100dc5220:     	ldur	q0, [x29, #-0xa0]
100dc5224:     	str	q0, [sp, #0xc0]
100dc5228:     	ldur	x8, [x29, #-0x90]
100dc522c:     	str	x8, [sp, #0xd0]
100dc5230:     	stp	xzr, xzr, [x29, #-0x98]
100dc5234:     	stur	xzr, [x29, #-0xa0]
100dc5238:     	ldr	x0, [x21, #0x140]
100dc523c:     	str	x19, [x21, #0x140]
100dc5240:     	cbz	x0, 0x100dc5268 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xb1c>
100dc5244:     	ldr	x8, [x0]
100dc5248:     	subs	x8, x8, #0x1
100dc524c:     	str	x8, [x0]
100dc5250:     	b.ne	0x100dc5268 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xb1c>
100dc5254:     	ldr	x8, [x0, #0x8]
100dc5258:     	ldr	x8, [x8, #0x30]
100dc525c:     	mov	x19, x1
100dc5260:     	blr	x8
100dc5264:     	mov	x1, x19
100dc5268:     	mov	x26, #0x0               ; =0
100dc526c:     	mov	x14, #0x0               ; =0
100dc5270:     	mov	x12, #0x0               ; =0
100dc5274:     	mov	x11, #0x0               ; =0
100dc5278:     	mov	x10, #0x0               ; =0
100dc527c:     	mov	x28, #0x0               ; =0
100dc5280:     	mov	x27, #0x0               ; =0
100dc5284:     	mov	x9, #0x0                ; =0
100dc5288:     	ldr	q0, [sp, #0xc0]
100dc528c:     	stur	q0, [x29, #-0xa0]
100dc5290:     	ldr	x8, [sp, #0xd0]
100dc5294:     	stur	x8, [x29, #-0x90]
100dc5298:     	b	0x100dc4ae0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x394>
100dc529c:     	cbz	x0, 0x100dc52e0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xb94>
100dc52a0:     	mov	x26, #0x0               ; =0
100dc52a4:     	mov	x14, #0x0               ; =0
100dc52a8:     	mov	x12, #0x0               ; =0
100dc52ac:     	mov	x11, #0x0               ; =0
100dc52b0:     	mov	x10, #0x0               ; =0
100dc52b4:     	mov	x28, #0x0               ; =0
100dc52b8:     	mov	x27, #0x0               ; =0
100dc52bc:     	mov	x9, #0x0                ; =0
100dc52c0:     	ldr	q0, [x21, #0x60]
100dc52c4:     	stur	q0, [x29, #-0xa0]
100dc52c8:     	ldr	x8, [x21, #0x70]
100dc52cc:     	stur	x8, [x29, #-0x90]
100dc52d0:     	stp	xzr, xzr, [x21, #0x68]
100dc52d4:     	str	xzr, [x21, #0x60]
100dc52d8:     	mov	w1, #0x49               ; =73
100dc52dc:     	b	0x100dc4ae0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x394>
100dc52e0:     	mov	x20, #0x0               ; =0
100dc52e4:     	mov	x19, #0x0               ; =0
100dc52e8:     	mov	x25, #0x0               ; =0
100dc52ec:     	mov	x24, #0x0               ; =0
100dc52f0:     	stp	xzr, xzr, [sp, #0x70]
100dc52f4:     	mov	x28, #0x0               ; =0
100dc52f8:     	mov	x27, #0x0               ; =0
100dc52fc:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5300:     	ldr	x23, [x8, #0xc40]
100dc5304:     	ldr	x8, [x23]
100dc5308:     	add	x8, x8, #0x1
100dc530c:     	str	x8, [x23]
100dc5310:     	ldr	x8, [x21, #0x38]
100dc5314:     	ldr	x9, [x8, #0x8]
100dc5318:     	ldp	x21, x9, [x9, #0x28]
100dc531c:     	str	x9, [x8, #0x8]
100dc5320:     	mov	w8, #-0x1               ; =-1
100dc5324:     	str	w8, [x21, #0x40]
100dc5328:     	ldr	x0, [x21, #0x10]
100dc532c:     	cbz	x0, 0x100dc5350 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xc04>
100dc5330:     	str	xzr, [x21, #0x10]
100dc5334:     	ldr	x8, [x0]
100dc5338:     	subs	x8, x8, #0x1
100dc533c:     	str	x8, [x0]
100dc5340:     	b.ne	0x100dc5350 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xc04>
100dc5344:     	ldr	x8, [x0, #0x8]
100dc5348:     	ldr	x8, [x8, #0x30]
100dc534c:     	blr	x8
100dc5350:     	ldr	x8, [x21]
100dc5354:     	subs	x8, x8, #0x1
100dc5358:     	str	x8, [x21]
100dc535c:     	b.ne	0x100dc5370 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xc24>
100dc5360:     	ldr	x8, [x21, #0x8]
100dc5364:     	ldr	x8, [x8, #0x30]
100dc5368:     	mov	x0, x21
100dc536c:     	blr	x8
100dc5370:     	str	xzr, [x21, #0x88]
100dc5374:     	ldr	x0, [sp, #0x88]
100dc5378:     	ldr	x8, [x0]
100dc537c:     	subs	x8, x8, #0x1
100dc5380:     	str	x8, [x0]
100dc5384:     	b.ne	0x100dc5394 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xc48>
100dc5388:     	ldr	x8, [x0, #0x8]
100dc538c:     	ldr	x8, [x8, #0x30]
100dc5390:     	blr	x8
100dc5394:     	ldr	x0, [sp, #0x78]
100dc5398:     	cbz	x0, 0x100dc53b8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xc6c>
100dc539c:     	ldr	x8, [x0]
100dc53a0:     	subs	x8, x8, #0x1
100dc53a4:     	str	x8, [x0]
100dc53a8:     	b.ne	0x100dc53b8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xc6c>
100dc53ac:     	ldr	x8, [x0, #0x8]
100dc53b0:     	ldr	x8, [x8, #0x30]
100dc53b4:     	blr	x8
100dc53b8:     	cbz	x27, 0x100dc53dc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xc90>
100dc53bc:     	ldr	x8, [x27]
100dc53c0:     	subs	x8, x8, #0x1
100dc53c4:     	str	x8, [x27]
100dc53c8:     	b.ne	0x100dc53dc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xc90>
100dc53cc:     	ldr	x8, [x27, #0x8]
100dc53d0:     	ldr	x8, [x8, #0x30]
100dc53d4:     	mov	x0, x27
100dc53d8:     	blr	x8
100dc53dc:     	cbz	x28, 0x100dc5400 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xcb4>
100dc53e0:     	ldr	x8, [x28]
100dc53e4:     	subs	x8, x8, #0x1
100dc53e8:     	str	x8, [x28]
100dc53ec:     	b.ne	0x100dc5400 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xcb4>
100dc53f0:     	ldr	x8, [x28, #0x8]
100dc53f4:     	ldr	x8, [x8, #0x30]
100dc53f8:     	mov	x0, x28
100dc53fc:     	blr	x8
100dc5400:     	ldr	x0, [sp, #0x70]
100dc5404:     	cbz	x0, 0x100dc5424 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xcd8>
100dc5408:     	ldr	x8, [x0]
100dc540c:     	subs	x8, x8, #0x1
100dc5410:     	str	x8, [x0]
100dc5414:     	b.ne	0x100dc5424 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xcd8>
100dc5418:     	ldr	x8, [x0, #0x8]
100dc541c:     	ldr	x8, [x8, #0x30]
100dc5420:     	blr	x8
100dc5424:     	cbz	x24, 0x100dc5448 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xcfc>
100dc5428:     	ldr	x8, [x24]
100dc542c:     	subs	x8, x8, #0x1
100dc5430:     	str	x8, [x24]
100dc5434:     	b.ne	0x100dc5448 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xcfc>
100dc5438:     	ldr	x8, [x24, #0x8]
100dc543c:     	ldr	x8, [x8, #0x30]
100dc5440:     	mov	x0, x24
100dc5444:     	blr	x8
100dc5448:     	cbz	x25, 0x100dc546c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xd20>
100dc544c:     	ldr	x8, [x25]
100dc5450:     	subs	x8, x8, #0x1
100dc5454:     	str	x8, [x25]
100dc5458:     	b.ne	0x100dc546c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xd20>
100dc545c:     	ldr	x8, [x25, #0x8]
100dc5460:     	ldr	x8, [x8, #0x30]
100dc5464:     	mov	x0, x25
100dc5468:     	blr	x8
100dc546c:     	cbz	x19, 0x100dc5490 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xd44>
100dc5470:     	ldr	x8, [x19]
100dc5474:     	subs	x8, x8, #0x1
100dc5478:     	str	x8, [x19]
100dc547c:     	b.ne	0x100dc5490 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xd44>
100dc5480:     	ldr	x8, [x19, #0x8]
100dc5484:     	ldr	x8, [x8, #0x30]
100dc5488:     	mov	x0, x19
100dc548c:     	blr	x8
100dc5490:     	cbz	x20, 0x100dc54b4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xd68>
100dc5494:     	ldr	x8, [x20]
100dc5498:     	subs	x8, x8, #0x1
100dc549c:     	str	x8, [x20]
100dc54a0:     	b.ne	0x100dc54b4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xd68>
100dc54a4:     	ldr	x8, [x20, #0x8]
100dc54a8:     	ldr	x8, [x8, #0x30]
100dc54ac:     	mov	x0, x20
100dc54b0:     	blr	x8
100dc54b4:     	ldr	x8, [x26]
100dc54b8:     	subs	x8, x8, #0x1
100dc54bc:     	str	x8, [x26]
100dc54c0:     	b.ne	0x100dc4e7c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x730>
100dc54c4:     	ldr	x8, [x26, #0x8]
100dc54c8:     	ldr	x8, [x8, #0x30]
100dc54cc:     	mov	x0, x26
100dc54d0:     	blr	x8
100dc54d4:     	b	0x100dc4e7c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x730>
100dc54d8:     	mov	x19, x25
100dc54dc:     	b	0x100dc55b0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xe64>
100dc54e0:     	ldr	x9, [x8, #0x70]
100dc54e4:     	cbz	x9, 0x100dc54fc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xdb0>
100dc54e8:     	ldr	x9, [x9]
100dc54ec:     	cbz	x9, 0x100dc54fc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xdb0>
100dc54f0:     	mov	x0, x19
100dc54f4:     	blr	x9
100dc54f8:     	b	0x100dc5514 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xdc8>
100dc54fc:     	ldr	x8, [x8, #0x68]
100dc5500:     	cbz	x8, 0x100dc55b0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xe64>
100dc5504:     	ldr	x8, [x8]
100dc5508:     	cbz	x8, 0x100dc55b0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xe64>
100dc550c:     	mov	x0, x19
100dc5510:     	blr	x8
100dc5514:     	cmp	x0, #0x0
100dc5518:     	b.gt	0x100dc55b0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xe64>
100dc551c:     	cbz	x0, 0x100dc5578 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xe2c>
100dc5520:     	ldr	q0, [x21, #0x60]
100dc5524:     	stur	q0, [x29, #-0xa0]
100dc5528:     	ldr	x8, [x21, #0x70]
100dc552c:     	stur	x8, [x29, #-0x90]
100dc5530:     	stp	xzr, xzr, [x21, #0x68]
100dc5534:     	str	xzr, [x21, #0x60]
100dc5538:     	ldr	x8, [x19]
100dc553c:     	subs	x8, x8, #0x1
100dc5540:     	str	x8, [x19]
100dc5544:     	b.ne	0x100dc5558 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xe0c>
100dc5548:     	ldr	x8, [x19, #0x8]
100dc554c:     	ldr	x8, [x8, #0x30]
100dc5550:     	mov	x0, x19
100dc5554:     	blr	x8
100dc5558:     	mov	x26, #0x0               ; =0
100dc555c:     	mov	x14, #0x0               ; =0
100dc5560:     	mov	x12, #0x0               ; =0
100dc5564:     	mov	x11, #0x0               ; =0
100dc5568:     	mov	x10, #0x0               ; =0
100dc556c:     	mov	x28, #0x0               ; =0
100dc5570:     	mov	x27, #0x0               ; =0
100dc5574:     	b	0x100dc56e8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xf9c>
100dc5578:     	ldr	x8, [x19]
100dc557c:     	subs	x8, x8, #0x1
100dc5580:     	str	x8, [x19]
100dc5584:     	b.ne	0x100dc5598 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xe4c>
100dc5588:     	ldr	x8, [x19, #0x8]
100dc558c:     	ldr	x8, [x8, #0x30]
100dc5590:     	mov	x0, x19
100dc5594:     	blr	x8
100dc5598:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc559c:     	add	x8, x8, #0xf78
100dc55a0:     	ldr	x19, [x8, #0x48]
100dc55a4:     	ldr	x8, [x19]
100dc55a8:     	add	x8, x8, #0x1
100dc55ac:     	str	x8, [x19]
100dc55b0:     	mov	x0, x19
100dc55b4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100dc55b8:     	mov	x24, x0
100dc55bc:     	ldr	x8, [x19]
100dc55c0:     	subs	x8, x8, #0x1
100dc55c4:     	str	x8, [x19]
100dc55c8:     	b.ne	0x100dc55dc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xe90>
100dc55cc:     	ldr	x8, [x19, #0x8]
100dc55d0:     	ldr	x8, [x8, #0x30]
100dc55d4:     	mov	x0, x19
100dc55d8:     	blr	x8
100dc55dc:     	cbz	x24, 0x100dc56b4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xf68>
100dc55e0:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc55e4:     	add	x25, x25, #0xf78
100dc55e8:     	ldr	x2, [x25, #0x1b8]
100dc55ec:     	mov	x0, x21
100dc55f0:     	mov	x1, x24
100dc55f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc55f8:     	mov	x19, x0
100dc55fc:     	ldr	x8, [x24]
100dc5600:     	subs	x8, x8, #0x1
100dc5604:     	str	x8, [x24]
100dc5608:     	b.ne	0x100dc561c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xed0>
100dc560c:     	ldr	x8, [x24, #0x8]
100dc5610:     	ldr	x8, [x8, #0x30]
100dc5614:     	mov	x0, x24
100dc5618:     	blr	x8
100dc561c:     	cbz	x19, 0x100dc56b4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xf68>
100dc5620:     	mov	w8, #0x51               ; =81
100dc5624:     	str	w8, [x23, #0x28]
100dc5628:     	mov	x0, x21
100dc562c:     	mov	x1, x19
100dc5630:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100dc5634:     	mov	x27, x0
100dc5638:     	ldr	x8, [x19]
100dc563c:     	subs	x8, x8, #0x1
100dc5640:     	str	x8, [x19]
100dc5644:     	b.ne	0x100dc5658 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xf0c>
100dc5648:     	ldr	x8, [x19, #0x8]
100dc564c:     	ldr	x8, [x8, #0x30]
100dc5650:     	mov	x0, x19
100dc5654:     	blr	x8
100dc5658:     	cbz	x27, 0x100dc56f4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xfa8>
100dc565c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5660:     	ldr	x0, [x8, #0xc70]
100dc5664:     	mov	x1, x27
100dc5668:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100dc566c:     	cbz	w0, 0x100dc5764 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1018>
100dc5670:     	cmn	w0, #0x1
100dc5674:     	b.ne	0x100dc5710 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xfc4>
100dc5678:     	mov	x26, #0x0               ; =0
100dc567c:     	mov	x14, #0x0               ; =0
100dc5680:     	mov	x12, #0x0               ; =0
100dc5684:     	mov	x11, #0x0               ; =0
100dc5688:     	mov	x10, #0x0               ; =0
100dc568c:     	mov	x28, #0x0               ; =0
100dc5690:     	ldr	q0, [x21, #0x60]
100dc5694:     	stur	q0, [x29, #-0xa0]
100dc5698:     	ldr	x8, [x21, #0x70]
100dc569c:     	stur	x8, [x29, #-0x90]
100dc56a0:     	stp	xzr, xzr, [x21, #0x68]
100dc56a4:     	str	xzr, [x21, #0x60]
100dc56a8:     	mov	w1, #0x52               ; =82
100dc56ac:     	ldr	x9, [sp, #0x78]
100dc56b0:     	b	0x100dc4ae0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x394>
100dc56b4:     	mov	x26, #0x0               ; =0
100dc56b8:     	mov	x14, #0x0               ; =0
100dc56bc:     	mov	x12, #0x0               ; =0
100dc56c0:     	mov	x11, #0x0               ; =0
100dc56c4:     	mov	x10, #0x0               ; =0
100dc56c8:     	mov	x28, #0x0               ; =0
100dc56cc:     	mov	x27, #0x0               ; =0
100dc56d0:     	ldr	q0, [x21, #0x60]
100dc56d4:     	stur	q0, [x29, #-0xa0]
100dc56d8:     	ldr	x8, [x21, #0x70]
100dc56dc:     	stur	x8, [x29, #-0x90]
100dc56e0:     	stp	xzr, xzr, [x21, #0x68]
100dc56e4:     	str	xzr, [x21, #0x60]
100dc56e8:     	mov	w1, #0x51               ; =81
100dc56ec:     	ldr	x9, [sp, #0x78]
100dc56f0:     	b	0x100dc4ae0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x394>
100dc56f4:     	mov	x26, #0x0               ; =0
100dc56f8:     	mov	x14, #0x0               ; =0
100dc56fc:     	mov	x12, #0x0               ; =0
100dc5700:     	mov	x11, #0x0               ; =0
100dc5704:     	mov	x10, #0x0               ; =0
100dc5708:     	mov	x28, #0x0               ; =0
100dc570c:     	b	0x100dc56d0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xf84>
100dc5710:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5714:     	ldr	x2, [x8, #0xc78]
100dc5718:     	mov	x0, x21
100dc571c:     	ldr	x1, [sp, #0x78]
100dc5720:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc5724:     	cbz	x0, 0x100dc58f0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x11a4>
100dc5728:     	mov	x19, x0
100dc572c:     	bl	0x100dbf634 <_CHECK_IF_TRUE>
100dc5730:     	cmn	w0, #0x1
100dc5734:     	b.eq	0x100dc5788 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x103c>
100dc5738:     	ldr	x8, [x19]
100dc573c:     	subs	x8, x8, #0x1
100dc5740:     	str	x8, [x19]
100dc5744:     	b.ne	0x100dc5760 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1014>
100dc5748:     	ldr	x8, [x19, #0x8]
100dc574c:     	ldr	x8, [x8, #0x30]
100dc5750:     	mov	x24, x0
100dc5754:     	mov	x0, x19
100dc5758:     	blr	x8
100dc575c:     	mov	x0, x24
100dc5760:     	cbz	w0, 0x100dc57dc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1090>
100dc5764:     	mov	x20, #0x0               ; =0
100dc5768:     	mov	x19, #0x0               ; =0
100dc576c:     	mov	x25, #0x0               ; =0
100dc5770:     	mov	x24, #0x0               ; =0
100dc5774:     	str	xzr, [sp, #0x70]
100dc5778:     	mov	x28, #0x0               ; =0
100dc577c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5780:     	ldr	x23, [x8, #0xc60]
100dc5784:     	b	0x100dc5304 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xbb8>
100dc5788:     	ldr	q0, [x21, #0x60]
100dc578c:     	stur	q0, [x29, #-0xa0]
100dc5790:     	ldr	x8, [x21, #0x70]
100dc5794:     	stur	x8, [x29, #-0x90]
100dc5798:     	stp	xzr, xzr, [x21, #0x68]
100dc579c:     	str	xzr, [x21, #0x60]
100dc57a0:     	ldr	x8, [x19]
100dc57a4:     	subs	x8, x8, #0x1
100dc57a8:     	str	x8, [x19]
100dc57ac:     	b.ne	0x100dc57c0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1074>
100dc57b0:     	ldr	x8, [x19, #0x8]
100dc57b4:     	ldr	x8, [x8, #0x30]
100dc57b8:     	mov	x0, x19
100dc57bc:     	blr	x8
100dc57c0:     	mov	x26, #0x0               ; =0
100dc57c4:     	mov	x14, #0x0               ; =0
100dc57c8:     	mov	x12, #0x0               ; =0
100dc57cc:     	mov	x11, #0x0               ; =0
100dc57d0:     	mov	x10, #0x0               ; =0
100dc57d4:     	mov	x28, #0x0               ; =0
100dc57d8:     	b	0x100dc5920 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x11d4>
100dc57dc:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc57e0:     	ldr	x2, [x8, #0xc80]
100dc57e4:     	mov	x0, x21
100dc57e8:     	ldr	x1, [sp, #0x78]
100dc57ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc57f0:     	cbz	x0, 0x100dc58f0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x11a4>
100dc57f4:     	mov	x19, x0
100dc57f8:     	str	x27, [sp, #0x68]
100dc57fc:     	bl	0x100dbf634 <_CHECK_IF_TRUE>
100dc5800:     	cmn	w0, #0x1
100dc5804:     	b.eq	0x100dc592c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x11e0>
100dc5808:     	mov	x24, x0
100dc580c:     	ldr	x8, [x19]
100dc5810:     	subs	x8, x8, #0x1
100dc5814:     	str	x8, [x19]
100dc5818:     	b.ne	0x100dc582c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x10e0>
100dc581c:     	ldr	x8, [x19, #0x8]
100dc5820:     	ldr	x8, [x8, #0x30]
100dc5824:     	mov	x0, x19
100dc5828:     	blr	x8
100dc582c:     	ldr	x26, [sp, #0x80]
100dc5830:     	ldr	x27, [sp, #0x68]
100dc5834:     	ldp	x22, x21, [sp, #0x90]
100dc5838:     	cbnz	w24, 0x100dc5764 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1018>
100dc583c:     	bl	0x100dc68c8 <_module_var_accessor_backend$services$remote_url_guard$_normalize_host>
100dc5840:     	cbz	x0, 0x100dc5e50 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1704>
100dc5844:     	mov	x24, x0
100dc5848:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc584c:     	ldr	x2, [x8, #0xc90]
100dc5850:     	ldr	x0, [sp, #0x98]
100dc5854:     	ldr	x1, [sp, #0x78]
100dc5858:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc585c:     	cbz	x0, 0x100dc59e0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1294>
100dc5860:     	mov	x19, x0
100dc5864:     	mov	w8, #0x57               ; =87
100dc5868:     	str	w8, [x23, #0x28]
100dc586c:     	ldr	x0, [sp, #0x98]
100dc5870:     	mov	x1, x24
100dc5874:     	mov	x2, x19
100dc5878:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100dc587c:     	mov	x28, x0
100dc5880:     	ldr	x8, [x19]
100dc5884:     	subs	x8, x8, #0x1
100dc5888:     	str	x8, [x19]
100dc588c:     	b.ne	0x100dc58a0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1154>
100dc5890:     	ldr	x8, [x19, #0x8]
100dc5894:     	ldr	x8, [x8, #0x30]
100dc5898:     	mov	x0, x19
100dc589c:     	blr	x8
100dc58a0:     	cbz	x28, 0x100dc5a0c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x12c0>
100dc58a4:     	mov	x0, x28
100dc58a8:     	bl	0x100dbf634 <_CHECK_IF_TRUE>
100dc58ac:     	cbz	w0, 0x100dc5a4c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1300>
100dc58b0:     	cmn	w0, #0x1
100dc58b4:     	b.ne	0x100dc5a6c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1320>
100dc58b8:     	mov	x26, #0x0               ; =0
100dc58bc:     	mov	x14, #0x0               ; =0
100dc58c0:     	mov	x12, #0x0               ; =0
100dc58c4:     	mov	x11, #0x0               ; =0
100dc58c8:     	mov	x10, #0x0               ; =0
100dc58cc:     	ldr	x21, [sp, #0x98]
100dc58d0:     	ldr	q0, [x21, #0x60]
100dc58d4:     	stur	q0, [x29, #-0xa0]
100dc58d8:     	ldr	x8, [x21, #0x70]
100dc58dc:     	stur	x8, [x29, #-0x90]
100dc58e0:     	stp	xzr, xzr, [x21, #0x68]
100dc58e4:     	str	xzr, [x21, #0x60]
100dc58e8:     	mov	w1, #0x58               ; =88
100dc58ec:     	b	0x100dc5a40 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x12f4>
100dc58f0:     	mov	x26, #0x0               ; =0
100dc58f4:     	mov	x14, #0x0               ; =0
100dc58f8:     	mov	x12, #0x0               ; =0
100dc58fc:     	mov	x11, #0x0               ; =0
100dc5900:     	mov	x10, #0x0               ; =0
100dc5904:     	mov	x28, #0x0               ; =0
100dc5908:     	ldr	q0, [x21, #0x60]
100dc590c:     	stur	q0, [x29, #-0xa0]
100dc5910:     	ldr	x8, [x21, #0x70]
100dc5914:     	stur	x8, [x29, #-0x90]
100dc5918:     	stp	xzr, xzr, [x21, #0x68]
100dc591c:     	str	xzr, [x21, #0x60]
100dc5920:     	mov	w1, #0x54               ; =84
100dc5924:     	ldr	x9, [sp, #0x78]
100dc5928:     	b	0x100dc4ae0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x394>
100dc592c:     	ldr	q0, [x21, #0x60]
100dc5930:     	stur	q0, [x29, #-0xa0]
100dc5934:     	ldr	x8, [x21, #0x70]
100dc5938:     	stur	x8, [x29, #-0x90]
100dc593c:     	stp	xzr, xzr, [x21, #0x68]
100dc5940:     	str	xzr, [x21, #0x60]
100dc5944:     	ldr	x8, [x19]
100dc5948:     	subs	x8, x8, #0x1
100dc594c:     	str	x8, [x19]
100dc5950:     	b.ne	0x100dc5964 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1218>
100dc5954:     	ldr	x8, [x19, #0x8]
100dc5958:     	ldr	x8, [x8, #0x30]
100dc595c:     	mov	x0, x19
100dc5960:     	blr	x8
100dc5964:     	mov	x26, #0x0               ; =0
100dc5968:     	mov	x14, #0x0               ; =0
100dc596c:     	mov	x12, #0x0               ; =0
100dc5970:     	mov	x11, #0x0               ; =0
100dc5974:     	mov	x10, #0x0               ; =0
100dc5978:     	mov	x28, #0x0               ; =0
100dc597c:     	mov	w1, #0x54               ; =84
100dc5980:     	b	0x100dc5a40 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x12f4>
100dc5984:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5988:     	ldr	x1, [x8, #0xc48]
100dc598c:     	bl	0x100dbe9f8 <_GET_STRING_DICT_VALUE>
100dc5990:     	mov	x1, x0
100dc5994:     	b	0x100dc59c0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1274>
100dc5998:     	adrp	x20, 0x102620000 <_mod_consts+0x1008>
100dc599c:     	add	x20, x20, #0xb58
100dc59a0:     	ldr	x1, [x20, #0xf0]
100dc59a4:     	ldr	x2, [x1, #0x18]
100dc59a8:     	mov	x0, x19
100dc59ac:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100dc59b0:     	str	x0, [x20]
100dc59b4:     	tbnz	x0, #0x3f, 0x100dc59c4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1278>
100dc59b8:     	add	x8, x24, x0, lsl #4
100dc59bc:     	ldr	x1, [x8, #0x8]
100dc59c0:     	cbnz	x1, 0x100dc4ff8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x8ac>
100dc59c4:     	sub	x1, x29, #0xa0
100dc59c8:     	sub	x2, x29, #0x80
100dc59cc:     	mov	x0, x21
100dc59d0:     	bl	0x1024bfa4c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url.cold.1>
100dc59d4:     	tbnz	w0, #0x0, 0x100dc50e4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x998>
100dc59d8:     	ldur	x1, [x29, #-0x80]
100dc59dc:     	b	0x100dc4ff8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x8ac>
100dc59e0:     	mov	x26, #0x0               ; =0
100dc59e4:     	mov	x14, #0x0               ; =0
100dc59e8:     	mov	x12, #0x0               ; =0
100dc59ec:     	mov	x11, #0x0               ; =0
100dc59f0:     	mov	x10, #0x0               ; =0
100dc59f4:     	mov	x28, #0x0               ; =0
100dc59f8:     	b	0x100dc5a20 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x12d4>
100dc59fc:     	mov	w1, #0x4c               ; =76
100dc5a00:     	ldur	x8, [x29, #-0x90]
100dc5a04:     	cbnz	x8, 0x100dc520c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xac0>
100dc5a08:     	b	0x100dc5220 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xad4>
100dc5a0c:     	mov	x26, #0x0               ; =0
100dc5a10:     	mov	x14, #0x0               ; =0
100dc5a14:     	mov	x12, #0x0               ; =0
100dc5a18:     	mov	x11, #0x0               ; =0
100dc5a1c:     	mov	x10, #0x0               ; =0
100dc5a20:     	ldr	x21, [sp, #0x98]
100dc5a24:     	ldr	q0, [x21, #0x60]
100dc5a28:     	stur	q0, [x29, #-0xa0]
100dc5a2c:     	ldr	x8, [x21, #0x70]
100dc5a30:     	stur	x8, [x29, #-0x90]
100dc5a34:     	stp	xzr, xzr, [x21, #0x68]
100dc5a38:     	str	xzr, [x21, #0x60]
100dc5a3c:     	mov	w1, #0x57               ; =87
100dc5a40:     	ldr	x9, [sp, #0x78]
100dc5a44:     	ldr	x27, [sp, #0x68]
100dc5a48:     	b	0x100dc4ae0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x394>
100dc5a4c:     	mov	x20, #0x0               ; =0
100dc5a50:     	mov	x19, #0x0               ; =0
100dc5a54:     	mov	x25, #0x0               ; =0
100dc5a58:     	mov	x24, #0x0               ; =0
100dc5a5c:     	str	xzr, [sp, #0x70]
100dc5a60:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5a64:     	ldr	x23, [x8, #0xc60]
100dc5a68:     	b	0x100dc5b40 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x13f4>
100dc5a6c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5a70:     	ldr	x1, [x8, #0xc98]
100dc5a74:     	mov	x0, x28
100dc5a78:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100dc5a7c:     	cmp	w0, #0x1
100dc5a80:     	b.eq	0x100dc5b24 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x13d8>
100dc5a84:     	cmn	w0, #0x1
100dc5a88:     	b.eq	0x100dc5b60 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1414>
100dc5a8c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5a90:     	ldr	x2, [x8, #0xca0]
100dc5a94:     	ldr	x0, [sp, #0x98]
100dc5a98:     	mov	x1, x28
100dc5a9c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc5aa0:     	cbz	x0, 0x100dc5b60 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1414>
100dc5aa4:     	mov	x24, x0
100dc5aa8:     	mov	w8, #0x5a               ; =90
100dc5aac:     	str	w8, [x23, #0x28]
100dc5ab0:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5ab4:     	ldr	x2, [x8, #0xca8]
100dc5ab8:     	ldr	x0, [sp, #0x98]
100dc5abc:     	mov	x1, x24
100dc5ac0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100dc5ac4:     	mov	x19, x0
100dc5ac8:     	ldr	x8, [x24]
100dc5acc:     	subs	x8, x8, #0x1
100dc5ad0:     	str	x8, [x24]
100dc5ad4:     	b.ne	0x100dc5ae8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x139c>
100dc5ad8:     	ldr	x8, [x24, #0x8]
100dc5adc:     	ldr	x8, [x8, #0x30]
100dc5ae0:     	mov	x0, x24
100dc5ae4:     	blr	x8
100dc5ae8:     	cbz	x19, 0x100dc5b60 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1414>
100dc5aec:     	mov	x0, x19
100dc5af0:     	bl	0x100dbf634 <_CHECK_IF_TRUE>
100dc5af4:     	cmn	w0, #0x1
100dc5af8:     	b.eq	0x100dc5b9c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1450>
100dc5afc:     	mov	x24, x0
100dc5b00:     	ldr	x8, [x19]
100dc5b04:     	subs	x8, x8, #0x1
100dc5b08:     	str	x8, [x19]
100dc5b0c:     	b.ne	0x100dc5b20 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x13d4>
100dc5b10:     	ldr	x8, [x19, #0x8]
100dc5b14:     	ldr	x8, [x8, #0x30]
100dc5b18:     	mov	x0, x19
100dc5b1c:     	blr	x8
100dc5b20:     	cbz	w24, 0x100dc5bf4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x14a8>
100dc5b24:     	mov	x20, #0x0               ; =0
100dc5b28:     	mov	x19, #0x0               ; =0
100dc5b2c:     	mov	x25, #0x0               ; =0
100dc5b30:     	mov	x24, #0x0               ; =0
100dc5b34:     	str	xzr, [sp, #0x70]
100dc5b38:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5b3c:     	ldr	x23, [x8, #0xcb0]
100dc5b40:     	ldr	x8, [x23]
100dc5b44:     	add	x8, x8, #0x1
100dc5b48:     	str	x8, [x23]
100dc5b4c:     	ldr	x26, [sp, #0x80]
100dc5b50:     	ldr	x27, [sp, #0x68]
100dc5b54:     	ldr	x22, [sp, #0x90]
100dc5b58:     	ldr	x21, [sp, #0x98]
100dc5b5c:     	b	0x100dc5310 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xbc4>
100dc5b60:     	mov	x26, #0x0               ; =0
100dc5b64:     	mov	x14, #0x0               ; =0
100dc5b68:     	mov	x12, #0x0               ; =0
100dc5b6c:     	mov	x11, #0x0               ; =0
100dc5b70:     	mov	x10, #0x0               ; =0
100dc5b74:     	ldr	x21, [sp, #0x98]
100dc5b78:     	ldr	q0, [x21, #0x60]
100dc5b7c:     	stur	q0, [x29, #-0xa0]
100dc5b80:     	ldr	x8, [x21, #0x70]
100dc5b84:     	stur	x8, [x29, #-0x90]
100dc5b88:     	stp	xzr, xzr, [x21, #0x68]
100dc5b8c:     	str	xzr, [x21, #0x60]
100dc5b90:     	mov	w1, #0x5a               ; =90
100dc5b94:     	b	0x100dc5a40 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x12f4>
100dc5b98:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100dc5b9c:     	ldr	x9, [sp, #0x98]
100dc5ba0:     	ldr	q0, [x9, #0x60]
100dc5ba4:     	stur	q0, [x29, #-0xa0]
100dc5ba8:     	ldr	x8, [x9, #0x70]
100dc5bac:     	stur	x8, [x29, #-0x90]
100dc5bb0:     	stp	xzr, xzr, [x9, #0x68]
100dc5bb4:     	str	xzr, [x9, #0x60]
100dc5bb8:     	ldr	x8, [x19]
100dc5bbc:     	subs	x8, x8, #0x1
100dc5bc0:     	str	x8, [x19]
100dc5bc4:     	b.ne	0x100dc5bd8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x148c>
100dc5bc8:     	ldr	x8, [x19, #0x8]
100dc5bcc:     	ldr	x8, [x8, #0x30]
100dc5bd0:     	mov	x0, x19
100dc5bd4:     	blr	x8
100dc5bd8:     	mov	x26, #0x0               ; =0
100dc5bdc:     	mov	x14, #0x0               ; =0
100dc5be0:     	mov	x12, #0x0               ; =0
100dc5be4:     	mov	x11, #0x0               ; =0
100dc5be8:     	mov	x10, #0x0               ; =0
100dc5bec:     	mov	w1, #0x5a               ; =90
100dc5bf0:     	b	0x100dc5a40 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x12f4>
100dc5bf4:     	ldr	x1, [x25, #0x268]
100dc5bf8:     	mov	x0, x28
100dc5bfc:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100dc5c00:     	cbnz	w0, 0x100dc5c18 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x14cc>
100dc5c04:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5c08:     	ldr	x1, [x8, #0xbf8]
100dc5c0c:     	mov	x0, x28
100dc5c10:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100dc5c14:     	cbz	w0, 0x100dc5b24 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x13d8>
100dc5c18:     	cmn	w0, #0x1
100dc5c1c:     	b.ne	0x100dc5c58 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x150c>
100dc5c20:     	mov	x26, #0x0               ; =0
100dc5c24:     	mov	x14, #0x0               ; =0
100dc5c28:     	mov	x12, #0x0               ; =0
100dc5c2c:     	mov	x11, #0x0               ; =0
100dc5c30:     	mov	x10, #0x0               ; =0
100dc5c34:     	ldr	x21, [sp, #0x98]
100dc5c38:     	ldr	q0, [x21, #0x60]
100dc5c3c:     	stur	q0, [x29, #-0xa0]
100dc5c40:     	ldr	x8, [x21, #0x70]
100dc5c44:     	stur	x8, [x29, #-0x90]
100dc5c48:     	stp	xzr, xzr, [x21, #0x68]
100dc5c4c:     	str	xzr, [x21, #0x60]
100dc5c50:     	mov	w1, #0x5c               ; =92
100dc5c54:     	b	0x100dc5a40 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x12f4>
100dc5c58:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5c5c:     	ldr	x2, [x8, #0xcb8]
100dc5c60:     	ldr	x0, [sp, #0x98]
100dc5c64:     	ldr	x1, [sp, #0x78]
100dc5c68:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc5c6c:     	str	x0, [sp, #0x70]
100dc5c70:     	cbz	x0, 0x100dc5d38 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x15ec>
100dc5c74:     	bl	0x100dc0a78 <_module_var_accessor_backend$services$remote_url_guard$_parse_ip_address>
100dc5c78:     	cbz	x0, 0x100dc655c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1e10>
100dc5c7c:     	mov	x1, x0
100dc5c80:     	mov	w8, #0x64               ; =100
100dc5c84:     	str	w8, [x23, #0x28]
100dc5c88:     	ldr	x0, [sp, #0x98]
100dc5c8c:     	mov	x2, x28
100dc5c90:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100dc5c94:     	str	x0, [sp, #0x60]
100dc5c98:     	cbz	x0, 0x100dc5e80 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1734>
100dc5c9c:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc5ca0:     	ldr	x26, [x26, #0x388]
100dc5ca4:     	ldr	x8, [sp, #0x60]
100dc5ca8:     	cmp	x8, x26
100dc5cac:     	b.eq	0x100dc5eb4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1768>
100dc5cb0:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5cb4:     	ldr	x2, [x8, #0xbc8]
100dc5cb8:     	ldr	x0, [sp, #0x98]
100dc5cbc:     	ldr	x1, [sp, #0x60]
100dc5cc0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc5cc4:     	cbz	x0, 0x100dc5d00 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x15b4>
100dc5cc8:     	mov	x22, x0
100dc5ccc:     	bl	0x100dbf634 <_CHECK_IF_TRUE>
100dc5cd0:     	mov	x24, x0
100dc5cd4:     	ldr	x8, [x22]
100dc5cd8:     	subs	x8, x8, #0x1
100dc5cdc:     	str	x8, [x22]
100dc5ce0:     	b.ne	0x100dc5cf4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x15a8>
100dc5ce4:     	ldr	x8, [x22, #0x8]
100dc5ce8:     	ldr	x8, [x8, #0x30]
100dc5cec:     	mov	x0, x22
100dc5cf0:     	blr	x8
100dc5cf4:     	cbz	w24, 0x100dc6060 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1914>
100dc5cf8:     	cmn	w24, #0x1
100dc5cfc:     	b.ne	0x100dc5fe4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1898>
100dc5d00:     	mov	x26, #0x0               ; =0
100dc5d04:     	mov	x14, #0x0               ; =0
100dc5d08:     	mov	x12, #0x0               ; =0
100dc5d0c:     	ldr	x21, [sp, #0x98]
100dc5d10:     	ldr	q0, [x21, #0x60]
100dc5d14:     	stur	q0, [x29, #-0xa0]
100dc5d18:     	ldr	x8, [x21, #0x70]
100dc5d1c:     	stur	x8, [x29, #-0x90]
100dc5d20:     	stp	xzr, xzr, [x21, #0x68]
100dc5d24:     	str	xzr, [x21, #0x60]
100dc5d28:     	mov	w1, #0x65               ; =101
100dc5d2c:     	ldp	x10, x9, [sp, #0x70]
100dc5d30:     	ldp	x11, x27, [sp, #0x60]
100dc5d34:     	b	0x100dc4ae0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x394>
100dc5d38:     	ldr	x9, [sp, #0x98]
100dc5d3c:     	ldr	q0, [x9, #0x60]
100dc5d40:     	stur	q0, [x29, #-0xa0]
100dc5d44:     	ldr	x8, [x9, #0x70]
100dc5d48:     	stp	xzr, xzr, [x9, #0x68]
100dc5d4c:     	str	xzr, [x9, #0x60]
100dc5d50:     	stur	x8, [x29, #-0x70]
100dc5d54:     	ldur	q0, [x29, #-0xa0]
100dc5d58:     	stur	q0, [x29, #-0x80]
100dc5d5c:     	stp	xzr, xzr, [x29, #-0x98]
100dc5d60:     	stur	xzr, [x29, #-0xa0]
100dc5d64:     	ldr	x24, [x9, #0x140]
100dc5d68:     	cbz	x24, 0x100dc5d78 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x162c>
100dc5d6c:     	ldr	x8, [x24]
100dc5d70:     	add	x8, x8, #0x1
100dc5d74:     	str	x8, [x24]
100dc5d78:     	ldur	x25, [x29, #-0x70]
100dc5d7c:     	mov	x0, x23
100dc5d80:     	mov	w1, #0x60               ; =96
100dc5d84:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc5d88:     	mov	x19, x0
100dc5d8c:     	cbz	x25, 0x100dc5da0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1654>
100dc5d90:     	str	x25, [x19, #0x10]
100dc5d94:     	ldr	x8, [x25]
100dc5d98:     	add	x8, x8, #0x1
100dc5d9c:     	str	x8, [x25]
100dc5da0:     	ldur	x0, [x29, #-0x70]
100dc5da4:     	cbz	x0, 0x100dc5dc4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1678>
100dc5da8:     	ldr	x8, [x0]
100dc5dac:     	subs	x8, x8, #0x1
100dc5db0:     	str	x8, [x0]
100dc5db4:     	b.ne	0x100dc5dc4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1678>
100dc5db8:     	ldr	x8, [x0, #0x8]
100dc5dbc:     	ldr	x8, [x8, #0x30]
100dc5dc0:     	blr	x8
100dc5dc4:     	stur	x19, [x29, #-0x70]
100dc5dc8:     	sub	x1, x29, #0x80
100dc5dcc:     	ldr	x19, [sp, #0x98]
100dc5dd0:     	mov	x0, x19
100dc5dd4:     	bl	0x100dc0168 <_PUBLISH_CURRENT_EXCEPTION>
100dc5dd8:     	ldr	x8, [x19, #0x140]
100dc5ddc:     	ldr	x1, [x8, #0x8]
100dc5de0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc5de4:     	ldr	x8, [x8, #0x1e8]
100dc5de8:     	ldr	x2, [x8]
100dc5dec:     	mov	x0, x19
100dc5df0:     	bl	0x100dc02a8 <_EXCEPTION_MATCH_BOOL>
100dc5df4:     	cbz	w0, 0x100dc5f3c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x17f0>
100dc5df8:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5dfc:     	ldr	x23, [x8, #0xc60]
100dc5e00:     	ldr	x8, [x23]
100dc5e04:     	add	x8, x8, #0x1
100dc5e08:     	str	x8, [x23]
100dc5e0c:     	ldr	x8, [sp, #0x98]
100dc5e10:     	ldr	x0, [x8, #0x140]
100dc5e14:     	str	x24, [x8, #0x140]
100dc5e18:     	cbz	x0, 0x100dc5e38 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x16ec>
100dc5e1c:     	ldr	x8, [x0]
100dc5e20:     	subs	x8, x8, #0x1
100dc5e24:     	str	x8, [x0]
100dc5e28:     	b.ne	0x100dc5e38 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x16ec>
100dc5e2c:     	ldr	x8, [x0, #0x8]
100dc5e30:     	ldr	x8, [x8, #0x30]
100dc5e34:     	blr	x8
100dc5e38:     	mov	x20, #0x0               ; =0
100dc5e3c:     	mov	x19, #0x0               ; =0
100dc5e40:     	mov	x25, #0x0               ; =0
100dc5e44:     	mov	x24, #0x0               ; =0
100dc5e48:     	str	xzr, [sp, #0x70]
100dc5e4c:     	b	0x100dc5b4c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1400>
100dc5e50:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5e54:     	ldr	x2, [x8, #0xc88]
100dc5e58:     	sub	x1, x29, #0xa0
100dc5e5c:     	ldr	x0, [sp, #0x98]
100dc5e60:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dc5e64:     	mov	x26, #0x0               ; =0
100dc5e68:     	mov	x14, #0x0               ; =0
100dc5e6c:     	mov	x12, #0x0               ; =0
100dc5e70:     	mov	x11, #0x0               ; =0
100dc5e74:     	mov	x10, #0x0               ; =0
100dc5e78:     	mov	x28, #0x0               ; =0
100dc5e7c:     	b	0x100dc5a3c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x12f0>
100dc5e80:     	mov	x26, #0x0               ; =0
100dc5e84:     	mov	x14, #0x0               ; =0
100dc5e88:     	mov	x12, #0x0               ; =0
100dc5e8c:     	mov	x11, #0x0               ; =0
100dc5e90:     	ldr	x21, [sp, #0x98]
100dc5e94:     	ldr	q0, [x21, #0x60]
100dc5e98:     	stur	q0, [x29, #-0xa0]
100dc5e9c:     	ldr	x8, [x21, #0x70]
100dc5ea0:     	stur	x8, [x29, #-0x90]
100dc5ea4:     	stp	xzr, xzr, [x21, #0x68]
100dc5ea8:     	str	xzr, [x21, #0x60]
100dc5eac:     	mov	w1, #0x64               ; =100
100dc5eb0:     	b	0x100dc60e0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1994>
100dc5eb4:     	bl	0x100dc69ec <_module_var_accessor_backend$services$remote_url_guard$_is_numeric_ipv4_literal_variant>
100dc5eb8:     	cbz	x0, 0x100dc668c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1f40>
100dc5ebc:     	mov	x1, x0
100dc5ec0:     	mov	w8, #0x67               ; =103
100dc5ec4:     	str	w8, [x23, #0x28]
100dc5ec8:     	ldr	x0, [sp, #0x98]
100dc5ecc:     	mov	x2, x28
100dc5ed0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100dc5ed4:     	cbz	x0, 0x100dc6034 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x18e8>
100dc5ed8:     	mov	x22, x0
100dc5edc:     	bl	0x100dbf634 <_CHECK_IF_TRUE>
100dc5ee0:     	cmn	w0, #0x1
100dc5ee4:     	b.eq	0x100dc608c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1940>
100dc5ee8:     	mov	x24, x0
100dc5eec:     	ldr	x8, [x22]
100dc5ef0:     	subs	x8, x8, #0x1
100dc5ef4:     	str	x8, [x22]
100dc5ef8:     	b.ne	0x100dc5f0c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x17c0>
100dc5efc:     	ldr	x8, [x22, #0x8]
100dc5f00:     	ldr	x8, [x8, #0x30]
100dc5f04:     	mov	x0, x22
100dc5f08:     	blr	x8
100dc5f0c:     	cbz	w24, 0x100dc5fe4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1898>
100dc5f10:     	mov	x20, #0x0               ; =0
100dc5f14:     	mov	x19, #0x0               ; =0
100dc5f18:     	mov	x25, #0x0               ; =0
100dc5f1c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc5f20:     	ldr	x23, [x8, #0xcb0]
100dc5f24:     	ldr	x8, [x23]
100dc5f28:     	add	x8, x8, #0x1
100dc5f2c:     	str	x8, [x23]
100dc5f30:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc5f34:     	ldr	x24, [x24, #0x388]
100dc5f38:     	b	0x100dc5b4c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1400>
100dc5f3c:     	sub	x1, x29, #0xa0
100dc5f40:     	ldr	x0, [sp, #0x98]
100dc5f44:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100dc5f48:     	tbz	w0, #0x0, 0x100dc66a4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1f58>
100dc5f4c:     	mov	w19, #0x0               ; =0
100dc5f50:     	ldur	x8, [x29, #-0x90]
100dc5f54:     	cbz	x8, 0x100dc5f6c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1820>
100dc5f58:     	ldr	x9, [x8, #0x18]
100dc5f5c:     	cmp	x9, x23
100dc5f60:     	b.ne	0x100dc5f6c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1820>
100dc5f64:     	ldr	w8, [x8, #0x24]
100dc5f68:     	str	w8, [x23, #0x28]
100dc5f6c:     	ldur	q0, [x29, #-0xa0]
100dc5f70:     	str	q0, [sp, #0xc0]
100dc5f74:     	ldur	x8, [x29, #-0x90]
100dc5f78:     	str	x8, [sp, #0xd0]
100dc5f7c:     	stp	xzr, xzr, [x29, #-0x98]
100dc5f80:     	stur	xzr, [x29, #-0xa0]
100dc5f84:     	ldr	x8, [sp, #0x98]
100dc5f88:     	ldr	x0, [x8, #0x140]
100dc5f8c:     	str	x24, [x8, #0x140]
100dc5f90:     	cbz	x0, 0x100dc5fb0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1864>
100dc5f94:     	ldr	x8, [x0]
100dc5f98:     	subs	x8, x8, #0x1
100dc5f9c:     	str	x8, [x0]
100dc5fa0:     	b.ne	0x100dc5fb0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1864>
100dc5fa4:     	ldr	x8, [x0, #0x8]
100dc5fa8:     	ldr	x8, [x8, #0x30]
100dc5fac:     	blr	x8
100dc5fb0:     	mov	x26, #0x0               ; =0
100dc5fb4:     	mov	x14, #0x0               ; =0
100dc5fb8:     	mov	x12, #0x0               ; =0
100dc5fbc:     	mov	x11, #0x0               ; =0
100dc5fc0:     	mov	x10, #0x0               ; =0
100dc5fc4:     	ldr	q0, [sp, #0xc0]
100dc5fc8:     	stur	q0, [x29, #-0xa0]
100dc5fcc:     	ldr	x8, [sp, #0xd0]
100dc5fd0:     	stur	x8, [x29, #-0x90]
100dc5fd4:     	ldr	x9, [sp, #0x78]
100dc5fd8:     	ldr	x27, [sp, #0x68]
100dc5fdc:     	mov	x1, x19
100dc5fe0:     	b	0x100dc4ae0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x394>
100dc5fe4:     	ldr	x22, [sp, #0x90]
100dc5fe8:     	mov	x0, x22
100dc5fec:     	bl	0x100dbf634 <_CHECK_IF_TRUE>
100dc5ff0:     	str	x22, [sp, #0x58]
100dc5ff4:     	cmp	w0, #0x1
100dc5ff8:     	b.eq	0x100dc60f8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x19ac>
100dc5ffc:     	cmn	w0, #0x1
100dc6000:     	b.ne	0x100dc60ec <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x19a0>
100dc6004:     	mov	x26, #0x0               ; =0
100dc6008:     	mov	x14, #0x0               ; =0
100dc600c:     	mov	x12, #0x0               ; =0
100dc6010:     	ldr	x21, [sp, #0x98]
100dc6014:     	ldr	q0, [x21, #0x60]
100dc6018:     	stur	q0, [x29, #-0xa0]
100dc601c:     	ldr	x8, [x21, #0x70]
100dc6020:     	stur	x8, [x29, #-0x90]
100dc6024:     	stp	xzr, xzr, [x21, #0x68]
100dc6028:     	str	xzr, [x21, #0x60]
100dc602c:     	mov	w1, #0x6a               ; =106
100dc6030:     	b	0x100dc5d2c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x15e0>
100dc6034:     	mov	x26, #0x0               ; =0
100dc6038:     	mov	x14, #0x0               ; =0
100dc603c:     	mov	x12, #0x0               ; =0
100dc6040:     	ldr	x21, [sp, #0x98]
100dc6044:     	ldr	q0, [x21, #0x60]
100dc6048:     	stur	q0, [x29, #-0xa0]
100dc604c:     	ldr	x8, [x21, #0x70]
100dc6050:     	stur	x8, [x29, #-0x90]
100dc6054:     	stp	xzr, xzr, [x21, #0x68]
100dc6058:     	str	xzr, [x21, #0x60]
100dc605c:     	b	0x100dc60d4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1988>
100dc6060:     	mov	x20, #0x0               ; =0
100dc6064:     	mov	x19, #0x0               ; =0
100dc6068:     	mov	x25, #0x0               ; =0
100dc606c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc6070:     	ldr	x23, [x8, #0xcb0]
100dc6074:     	ldr	x8, [x23]
100dc6078:     	add	x8, x8, #0x1
100dc607c:     	str	x8, [x23]
100dc6080:     	ldr	x26, [sp, #0x80]
100dc6084:     	ldp	x24, x27, [sp, #0x60]
100dc6088:     	b	0x100dc5b54 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1408>
100dc608c:     	ldr	x9, [sp, #0x98]
100dc6090:     	ldr	q0, [x9, #0x60]
100dc6094:     	stur	q0, [x29, #-0xa0]
100dc6098:     	ldr	x8, [x9, #0x70]
100dc609c:     	stur	x8, [x29, #-0x90]
100dc60a0:     	stp	xzr, xzr, [x9, #0x68]
100dc60a4:     	str	xzr, [x9, #0x60]
100dc60a8:     	ldr	x8, [x22]
100dc60ac:     	subs	x8, x8, #0x1
100dc60b0:     	str	x8, [x22]
100dc60b4:     	b.ne	0x100dc60c8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x197c>
100dc60b8:     	ldr	x8, [x22, #0x8]
100dc60bc:     	ldr	x8, [x8, #0x30]
100dc60c0:     	mov	x0, x22
100dc60c4:     	blr	x8
100dc60c8:     	mov	x26, #0x0               ; =0
100dc60cc:     	mov	x14, #0x0               ; =0
100dc60d0:     	mov	x12, #0x0               ; =0
100dc60d4:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc60d8:     	ldr	x11, [x11, #0x388]
100dc60dc:     	mov	w1, #0x67               ; =103
100dc60e0:     	ldp	x10, x9, [sp, #0x70]
100dc60e4:     	ldr	x27, [sp, #0x68]
100dc60e8:     	b	0x100dc4ae0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x394>
100dc60ec:     	bl	0x100dc6b10 <_module_var_accessor_backend$services$remote_url_guard$resolve_host_addresses>
100dc60f0:     	str	x0, [sp, #0x58]
100dc60f4:     	cbz	x0, 0x100dc6808 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x20bc>
100dc60f8:     	ldr	x1, [sp, #0x58]
100dc60fc:     	ldr	x8, [x1]
100dc6100:     	add	x8, x8, #0x1
100dc6104:     	str	x8, [x1]
100dc6108:     	mov	w8, #0x6c               ; =108
100dc610c:     	str	w8, [x23, #0x28]
100dc6110:     	ldr	x8, [sp, #0x70]
100dc6114:     	stp	x28, x8, [x29, #-0x80]
100dc6118:     	sub	x2, x29, #0x80
100dc611c:     	ldr	x0, [sp, #0x98]
100dc6120:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dc6124:     	cbz	x0, 0x100dc6164 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1a18>
100dc6128:     	mov	x19, x0
100dc612c:     	bl	0x100dbf634 <_CHECK_IF_TRUE>
100dc6130:     	cbz	w0, 0x100dc6270 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1b24>
100dc6134:     	cmn	w0, #0x1
100dc6138:     	b.ne	0x100dc629c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1b50>
100dc613c:     	mov	x26, #0x0               ; =0
100dc6140:     	ldr	x21, [sp, #0x98]
100dc6144:     	ldr	q0, [x21, #0x60]
100dc6148:     	stur	q0, [x29, #-0xa0]
100dc614c:     	ldr	x8, [x21, #0x70]
100dc6150:     	stur	x8, [x29, #-0x90]
100dc6154:     	stp	xzr, xzr, [x21, #0x68]
100dc6158:     	str	xzr, [x21, #0x60]
100dc615c:     	mov	w1, #0x6f               ; =111
100dc6160:     	b	0x100dc62d0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1b84>
100dc6164:     	ldr	x9, [sp, #0x98]
100dc6168:     	ldr	q0, [x9, #0x60]
100dc616c:     	stur	q0, [x29, #-0xa0]
100dc6170:     	ldr	x8, [x9, #0x70]
100dc6174:     	stp	xzr, xzr, [x9, #0x68]
100dc6178:     	str	xzr, [x9, #0x60]
100dc617c:     	stur	x8, [x29, #-0x70]
100dc6180:     	ldur	q0, [x29, #-0xa0]
100dc6184:     	stur	q0, [x29, #-0x80]
100dc6188:     	stp	xzr, xzr, [x29, #-0x98]
100dc618c:     	stur	xzr, [x29, #-0xa0]
100dc6190:     	ldr	x25, [x9, #0x140]
100dc6194:     	cbz	x25, 0x100dc61a4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1a58>
100dc6198:     	ldr	x8, [x25]
100dc619c:     	add	x8, x8, #0x1
100dc61a0:     	str	x8, [x25]
100dc61a4:     	ldur	x26, [x29, #-0x70]
100dc61a8:     	mov	x0, x23
100dc61ac:     	mov	w1, #0x6c               ; =108
100dc61b0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc61b4:     	mov	x24, x0
100dc61b8:     	cbz	x26, 0x100dc61cc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1a80>
100dc61bc:     	str	x26, [x24, #0x10]
100dc61c0:     	ldr	x8, [x26]
100dc61c4:     	add	x8, x8, #0x1
100dc61c8:     	str	x8, [x26]
100dc61cc:     	ldur	x0, [x29, #-0x70]
100dc61d0:     	cbz	x0, 0x100dc61f0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1aa4>
100dc61d4:     	ldr	x8, [x0]
100dc61d8:     	subs	x8, x8, #0x1
100dc61dc:     	str	x8, [x0]
100dc61e0:     	b.ne	0x100dc61f0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1aa4>
100dc61e4:     	ldr	x8, [x0, #0x8]
100dc61e8:     	ldr	x8, [x8, #0x30]
100dc61ec:     	blr	x8
100dc61f0:     	stur	x24, [x29, #-0x70]
100dc61f4:     	sub	x1, x29, #0x80
100dc61f8:     	ldr	x21, [sp, #0x98]
100dc61fc:     	mov	x0, x21
100dc6200:     	bl	0x100dc0168 <_PUBLISH_CURRENT_EXCEPTION>
100dc6204:     	ldr	x8, [x21, #0x140]
100dc6208:     	ldr	x1, [x8, #0x8]
100dc620c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc6210:     	ldr	x8, [x8, #0xe0]
100dc6214:     	ldr	x2, [x8]
100dc6218:     	mov	x0, x21
100dc621c:     	bl	0x100dc02a8 <_EXCEPTION_MATCH_BOOL>
100dc6220:     	cbz	w0, 0x100dc62e4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1b98>
100dc6224:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc6228:     	ldr	x23, [x8, #0xcd0]
100dc622c:     	ldr	x8, [x23]
100dc6230:     	add	x8, x8, #0x1
100dc6234:     	str	x8, [x23]
100dc6238:     	ldr	x8, [sp, #0x98]
100dc623c:     	ldr	x0, [x8, #0x140]
100dc6240:     	str	x25, [x8, #0x140]
100dc6244:     	cbz	x0, 0x100dc6264 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1b18>
100dc6248:     	ldr	x8, [x0]
100dc624c:     	subs	x8, x8, #0x1
100dc6250:     	str	x8, [x0]
100dc6254:     	b.ne	0x100dc6264 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1b18>
100dc6258:     	ldr	x8, [x0, #0x8]
100dc625c:     	ldr	x8, [x8, #0x30]
100dc6260:     	blr	x8
100dc6264:     	mov	x20, #0x0               ; =0
100dc6268:     	mov	x19, #0x0               ; =0
100dc626c:     	b	0x100dc6288 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1b3c>
100dc6270:     	mov	x20, #0x0               ; =0
100dc6274:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc6278:     	ldr	x23, [x8, #0xcd0]
100dc627c:     	ldr	x8, [x23]
100dc6280:     	add	x8, x8, #0x1
100dc6284:     	str	x8, [x23]
100dc6288:     	ldr	x26, [sp, #0x80]
100dc628c:     	ldp	x24, x27, [sp, #0x60]
100dc6290:     	ldr	x22, [sp, #0x90]
100dc6294:     	ldr	x25, [sp, #0x58]
100dc6298:     	b	0x100dc5b58 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x140c>
100dc629c:     	mov	x0, x19
100dc62a0:     	bl	0x100dbf634 <_CHECK_IF_TRUE>
100dc62a4:     	cmn	w0, #0x1
100dc62a8:     	b.ne	0x100dc6384 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1c38>
100dc62ac:     	mov	x26, #0x0               ; =0
100dc62b0:     	ldr	x21, [sp, #0x98]
100dc62b4:     	ldr	q0, [x21, #0x60]
100dc62b8:     	stur	q0, [x29, #-0xa0]
100dc62bc:     	ldr	x8, [x21, #0x70]
100dc62c0:     	stur	x8, [x29, #-0x90]
100dc62c4:     	stp	xzr, xzr, [x21, #0x68]
100dc62c8:     	str	xzr, [x21, #0x60]
100dc62cc:     	mov	w1, #0x71               ; =113
100dc62d0:     	ldp	x10, x9, [sp, #0x70]
100dc62d4:     	ldp	x11, x27, [sp, #0x60]
100dc62d8:     	ldr	x12, [sp, #0x58]
100dc62dc:     	mov	x14, x19
100dc62e0:     	b	0x100dc4ae0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x394>
100dc62e4:     	sub	x1, x29, #0xa0
100dc62e8:     	ldr	x0, [sp, #0x98]
100dc62ec:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100dc62f0:     	tbz	w0, #0x0, 0x100dc6884 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x2138>
100dc62f4:     	mov	w19, #0x0               ; =0
100dc62f8:     	ldur	x8, [x29, #-0x90]
100dc62fc:     	cbz	x8, 0x100dc6314 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1bc8>
100dc6300:     	ldr	x9, [x8, #0x18]
100dc6304:     	cmp	x9, x23
100dc6308:     	b.ne	0x100dc6314 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1bc8>
100dc630c:     	ldr	w8, [x8, #0x24]
100dc6310:     	str	w8, [x23, #0x28]
100dc6314:     	ldur	q0, [x29, #-0xa0]
100dc6318:     	str	q0, [sp, #0xc0]
100dc631c:     	ldur	x8, [x29, #-0x90]
100dc6320:     	str	x8, [sp, #0xd0]
100dc6324:     	stp	xzr, xzr, [x29, #-0x98]
100dc6328:     	stur	xzr, [x29, #-0xa0]
100dc632c:     	ldr	x8, [sp, #0x98]
100dc6330:     	ldr	x0, [x8, #0x140]
100dc6334:     	str	x25, [x8, #0x140]
100dc6338:     	cbz	x0, 0x100dc6358 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1c0c>
100dc633c:     	ldr	x8, [x0]
100dc6340:     	subs	x8, x8, #0x1
100dc6344:     	str	x8, [x0]
100dc6348:     	b.ne	0x100dc6358 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1c0c>
100dc634c:     	ldr	x8, [x0, #0x8]
100dc6350:     	ldr	x8, [x8, #0x30]
100dc6354:     	blr	x8
100dc6358:     	mov	x26, #0x0               ; =0
100dc635c:     	mov	x14, #0x0               ; =0
100dc6360:     	ldr	q0, [sp, #0xc0]
100dc6364:     	stur	q0, [x29, #-0xa0]
100dc6368:     	ldr	x8, [sp, #0xd0]
100dc636c:     	stur	x8, [x29, #-0x90]
100dc6370:     	ldp	x10, x9, [sp, #0x70]
100dc6374:     	ldp	x11, x27, [sp, #0x60]
100dc6378:     	ldr	x12, [sp, #0x58]
100dc637c:     	mov	x1, x19
100dc6380:     	b	0x100dc4ae0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x394>
100dc6384:     	cmp	w0, #0x1
100dc6388:     	b.ne	0x100dc63a0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1c54>
100dc638c:     	mov	x25, x19
100dc6390:     	ldr	x8, [x19]
100dc6394:     	add	x8, x8, #0x1
100dc6398:     	str	x8, [x19]
100dc639c:     	b	0x100dc63b0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1c64>
100dc63a0:     	ldr	x0, [sp, #0x98]
100dc63a4:     	mov	x1, #0x0                ; =0
100dc63a8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100dc63ac:     	mov	x25, x0
100dc63b0:     	mov	x0, x25
100dc63b4:     	bl	0x1024bf648 <_MAKE_ITERATOR>
100dc63b8:     	mov	x21, x0
100dc63bc:     	ldr	x8, [x25]
100dc63c0:     	subs	x8, x8, #0x1
100dc63c4:     	str	x8, [x25]
100dc63c8:     	b.ne	0x100dc63dc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1c90>
100dc63cc:     	ldr	x8, [x25, #0x8]
100dc63d0:     	ldr	x8, [x8, #0x30]
100dc63d4:     	mov	x0, x25
100dc63d8:     	blr	x8
100dc63dc:     	cbz	x21, 0x100dc62ac <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1b60>
100dc63e0:     	ldr	x8, [x21, #0x8]
100dc63e4:     	ldr	x8, [x8, #0xe0]
100dc63e8:     	cbz	x8, 0x100dc682c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x20e0>
100dc63ec:     	mov	x25, #0x0               ; =0
100dc63f0:     	mov	w22, #0x73              ; =115
100dc63f4:     	mov	w24, #0x75              ; =117
100dc63f8:     	b	0x100dc640c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1cc0>
100dc63fc:     	ldr	x8, [x21, #0x8]
100dc6400:     	ldr	x8, [x8, #0xe0]
100dc6404:     	mov	x25, x20
100dc6408:     	cbz	x8, 0x100dc6830 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x20e4>
100dc640c:     	mov	x0, x21
100dc6410:     	blr	x8
100dc6414:     	cbz	x0, 0x100dc6584 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1e38>
100dc6418:     	mov	x20, x0
100dc641c:     	cbz	x25, 0x100dc6470 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1d24>
100dc6420:     	ldr	x8, [x25]
100dc6424:     	subs	x8, x8, #0x1
100dc6428:     	str	x8, [x25]
100dc642c:     	b.ne	0x100dc6440 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1cf4>
100dc6430:     	ldr	x8, [x25, #0x8]
100dc6434:     	ldr	x8, [x8, #0x30]
100dc6438:     	mov	x0, x25
100dc643c:     	blr	x8
100dc6440:     	ldr	x8, [x20]
100dc6444:     	add	x8, x8, #0x1
100dc6448:     	str	x8, [x20]
100dc644c:     	ldr	x8, [x25]
100dc6450:     	subs	x8, x8, #0x1
100dc6454:     	str	x8, [x25]
100dc6458:     	b.ne	0x100dc647c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1d30>
100dc645c:     	ldr	x8, [x25, #0x8]
100dc6460:     	ldr	x8, [x8, #0x30]
100dc6464:     	mov	x0, x25
100dc6468:     	blr	x8
100dc646c:     	b	0x100dc647c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1d30>
100dc6470:     	ldr	x8, [x20]
100dc6474:     	add	x8, x8, #0x1
100dc6478:     	str	x8, [x20]
100dc647c:     	bl	0x100dc6c34 <_module_var_accessor_backend$services$remote_url_guard$is_proxy_fake_ip_address>
100dc6480:     	cbz	x0, 0x100dc6894 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x2148>
100dc6484:     	mov	x1, x0
100dc6488:     	str	w22, [x23, #0x28]
100dc648c:     	ldr	x0, [sp, #0x98]
100dc6490:     	mov	x2, x20
100dc6494:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100dc6498:     	cbz	x0, 0x100dc6634 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1ee8>
100dc649c:     	mov	x25, x0
100dc64a0:     	bl	0x100dbf634 <_CHECK_IF_TRUE>
100dc64a4:     	cmn	w0, #0x1
100dc64a8:     	b.eq	0x100dc6658 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1f0c>
100dc64ac:     	mov	x27, x0
100dc64b0:     	ldr	x8, [x25]
100dc64b4:     	subs	x8, x8, #0x1
100dc64b8:     	str	x8, [x25]
100dc64bc:     	b.ne	0x100dc64d0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1d84>
100dc64c0:     	ldr	x8, [x25, #0x8]
100dc64c4:     	ldr	x8, [x8, #0x30]
100dc64c8:     	mov	x0, x25
100dc64cc:     	blr	x8
100dc64d0:     	cbnz	w27, 0x100dc63fc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1cb0>
100dc64d4:     	bl	0x100dc6d58 <_module_var_accessor_backend$services$remote_url_guard$_is_blocked_ip_address>
100dc64d8:     	cbz	x0, 0x100dc68b0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x2164>
100dc64dc:     	mov	x1, x0
100dc64e0:     	str	w24, [x23, #0x28]
100dc64e4:     	ldr	x0, [sp, #0x98]
100dc64e8:     	mov	x2, x20
100dc64ec:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100dc64f0:     	cbz	x0, 0x100dc66cc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1f80>
100dc64f4:     	mov	x25, x0
100dc64f8:     	bl	0x100dbf634 <_CHECK_IF_TRUE>
100dc64fc:     	cmn	w0, #0x1
100dc6500:     	b.eq	0x100dc66ec <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1fa0>
100dc6504:     	mov	x27, x0
100dc6508:     	ldr	x8, [x25]
100dc650c:     	subs	x8, x8, #0x1
100dc6510:     	str	x8, [x25]
100dc6514:     	b.ne	0x100dc6528 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1ddc>
100dc6518:     	ldr	x8, [x25, #0x8]
100dc651c:     	ldr	x8, [x8, #0x30]
100dc6520:     	mov	x0, x25
100dc6524:     	blr	x8
100dc6528:     	cbnz	w27, 0x100dc67b0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x2064>
100dc652c:     	ldr	x0, [sp, #0x98]
100dc6530:     	bl	0x100dc1e58 <_CONSIDER_THREADING>
100dc6534:     	cbnz	w0, 0x100dc63fc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1cb0>
100dc6538:     	ldr	x9, [sp, #0x98]
100dc653c:     	ldr	q0, [x9, #0x60]
100dc6540:     	stur	q0, [x29, #-0xa0]
100dc6544:     	ldr	x8, [x9, #0x70]
100dc6548:     	stur	x8, [x29, #-0x90]
100dc654c:     	stp	xzr, xzr, [x9, #0x68]
100dc6550:     	str	xzr, [x9, #0x60]
100dc6554:     	mov	w24, #0x71              ; =113
100dc6558:     	b	0x100dc672c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1fe0>
100dc655c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc6560:     	ldr	x2, [x8, #0xbc0]
100dc6564:     	sub	x1, x29, #0xa0
100dc6568:     	ldr	x0, [sp, #0x98]
100dc656c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dc6570:     	mov	x26, #0x0               ; =0
100dc6574:     	mov	x14, #0x0               ; =0
100dc6578:     	mov	x12, #0x0               ; =0
100dc657c:     	mov	x11, #0x0               ; =0
100dc6580:     	b	0x100dc5eac <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1760>
100dc6584:     	mov	x20, x25
100dc6588:     	ldr	x0, [sp, #0x98]
100dc658c:     	bl	0x100dc1c70 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100dc6590:     	tbz	w0, #0x0, 0x100dc684c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x2100>
100dc6594:     	ldr	x8, [sp, #0x98]
100dc6598:     	ldr	x0, [x8, #0x38]
100dc659c:     	bl	0x100dbecd0 <_popFrameStack>
100dc65a0:     	cbz	x20, 0x100dc65c4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1e78>
100dc65a4:     	ldr	x8, [x20]
100dc65a8:     	subs	x8, x8, #0x1
100dc65ac:     	str	x8, [x20]
100dc65b0:     	b.ne	0x100dc65c4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1e78>
100dc65b4:     	mov	x0, x20
100dc65b8:     	ldr	x8, [x20, #0x8]
100dc65bc:     	ldr	x8, [x8, #0x30]
100dc65c0:     	blr	x8
100dc65c4:     	ldr	x8, [x21]
100dc65c8:     	subs	x8, x8, #0x1
100dc65cc:     	str	x8, [x21]
100dc65d0:     	b.ne	0x100dc65e4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1e98>
100dc65d4:     	ldr	x8, [x21, #0x8]
100dc65d8:     	ldr	x8, [x8, #0x30]
100dc65dc:     	mov	x0, x21
100dc65e0:     	blr	x8
100dc65e4:     	ldr	x0, [sp, #0x98]
100dc65e8:     	mov	w1, #0x2                ; =2
100dc65ec:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100dc65f0:     	mov	x23, x0
100dc65f4:     	ldp	x9, x22, [sp, #0x88]
100dc65f8:     	ldr	x8, [x9]
100dc65fc:     	add	x8, x8, #0x1
100dc6600:     	str	x8, [x9]
100dc6604:     	ldr	x8, [x26]
100dc6608:     	add	x8, x8, #0x1
100dc660c:     	str	x8, [x26]
100dc6610:     	stp	x9, x26, [x0, #0x18]
100dc6614:     	ldp	x26, x0, [sp, #0x80]
100dc6618:     	ldp	x24, x27, [sp, #0x60]
100dc661c:     	ldr	x25, [sp, #0x58]
100dc6620:     	ldr	x8, [x0]
100dc6624:     	subs	x8, x8, #0x1
100dc6628:     	str	x8, [x0]
100dc662c:     	b.ne	0x100dc5394 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xc48>
100dc6630:     	b	0x100dc5388 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0xc3c>
100dc6634:     	ldr	x9, [sp, #0x98]
100dc6638:     	ldr	q0, [x9, #0x60]
100dc663c:     	stur	q0, [x29, #-0xa0]
100dc6640:     	ldr	x8, [x9, #0x70]
100dc6644:     	stur	x8, [x29, #-0x90]
100dc6648:     	stp	xzr, xzr, [x9, #0x68]
100dc664c:     	str	xzr, [x9, #0x60]
100dc6650:     	mov	w24, #0x73              ; =115
100dc6654:     	b	0x100dc672c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1fe0>
100dc6658:     	ldr	x9, [sp, #0x98]
100dc665c:     	ldr	q0, [x9, #0x60]
100dc6660:     	stur	q0, [x29, #-0xa0]
100dc6664:     	ldr	x8, [x9, #0x70]
100dc6668:     	stur	x8, [x29, #-0x90]
100dc666c:     	stp	xzr, xzr, [x9, #0x68]
100dc6670:     	str	xzr, [x9, #0x60]
100dc6674:     	ldr	x8, [x25]
100dc6678:     	subs	x8, x8, #0x1
100dc667c:     	str	x8, [x25]
100dc6680:     	b.eq	0x100dc66b4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1f68>
100dc6684:     	mov	w24, #0x73              ; =115
100dc6688:     	b	0x100dc672c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1fe0>
100dc668c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc6690:     	ldr	x2, [x8, #0xcc0]
100dc6694:     	sub	x1, x29, #0xa0
100dc6698:     	ldr	x0, [sp, #0x98]
100dc669c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dc66a0:     	b	0x100dc60c8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x197c>
100dc66a4:     	mov	w19, #0x5f              ; =95
100dc66a8:     	ldur	x8, [x29, #-0x90]
100dc66ac:     	cbnz	x8, 0x100dc5f58 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x180c>
100dc66b0:     	b	0x100dc5f6c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1820>
100dc66b4:     	ldr	x8, [x25, #0x8]
100dc66b8:     	ldr	x8, [x8, #0x30]
100dc66bc:     	mov	x0, x25
100dc66c0:     	blr	x8
100dc66c4:     	mov	w24, #0x73              ; =115
100dc66c8:     	b	0x100dc672c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1fe0>
100dc66cc:     	ldr	x9, [sp, #0x98]
100dc66d0:     	ldr	q0, [x9, #0x60]
100dc66d4:     	stur	q0, [x29, #-0xa0]
100dc66d8:     	ldr	x8, [x9, #0x70]
100dc66dc:     	stur	x8, [x29, #-0x90]
100dc66e0:     	stp	xzr, xzr, [x9, #0x68]
100dc66e4:     	str	xzr, [x9, #0x60]
100dc66e8:     	b	0x100dc6728 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1fdc>
100dc66ec:     	ldr	x9, [sp, #0x98]
100dc66f0:     	ldr	q0, [x9, #0x60]
100dc66f4:     	stur	q0, [x29, #-0xa0]
100dc66f8:     	ldr	x8, [x9, #0x70]
100dc66fc:     	stur	x8, [x29, #-0x90]
100dc6700:     	stp	xzr, xzr, [x9, #0x68]
100dc6704:     	str	xzr, [x9, #0x60]
100dc6708:     	ldr	x8, [x25]
100dc670c:     	subs	x8, x8, #0x1
100dc6710:     	str	x8, [x25]
100dc6714:     	b.ne	0x100dc6728 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1fdc>
100dc6718:     	ldr	x8, [x25, #0x8]
100dc671c:     	ldr	x8, [x8, #0x30]
100dc6720:     	mov	x0, x25
100dc6724:     	blr	x8
100dc6728:     	mov	w24, #0x75              ; =117
100dc672c:     	ldur	q0, [x29, #-0xa0]
100dc6730:     	stur	q0, [x29, #-0x80]
100dc6734:     	ldur	x8, [x29, #-0x90]
100dc6738:     	stur	x8, [x29, #-0x70]
100dc673c:     	stp	xzr, xzr, [x29, #-0x98]
100dc6740:     	stur	xzr, [x29, #-0xa0]
100dc6744:     	ldr	x8, [x20]
100dc6748:     	subs	x8, x8, #0x1
100dc674c:     	str	x8, [x20]
100dc6750:     	b.ne	0x100dc6764 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x2018>
100dc6754:     	mov	x0, x20
100dc6758:     	ldr	x8, [x20, #0x8]
100dc675c:     	ldr	x8, [x8, #0x30]
100dc6760:     	blr	x8
100dc6764:     	ldr	x8, [x21]
100dc6768:     	subs	x8, x8, #0x1
100dc676c:     	str	x8, [x21]
100dc6770:     	b.ne	0x100dc6784 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x2038>
100dc6774:     	ldr	x8, [x21, #0x8]
100dc6778:     	ldr	x8, [x8, #0x30]
100dc677c:     	mov	x0, x21
100dc6780:     	blr	x8
100dc6784:     	ldur	q0, [x29, #-0x80]
100dc6788:     	stur	q0, [x29, #-0xa0]
100dc678c:     	ldur	x8, [x29, #-0x70]
100dc6790:     	stur	x8, [x29, #-0x90]
100dc6794:     	ldp	x10, x9, [sp, #0x70]
100dc6798:     	ldp	x11, x27, [sp, #0x60]
100dc679c:     	ldr	x12, [sp, #0x58]
100dc67a0:     	mov	x26, x20
100dc67a4:     	mov	x14, x19
100dc67a8:     	mov	x1, x24
100dc67ac:     	b	0x100dc4ae0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x394>
100dc67b0:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc67b4:     	ldr	x23, [x8, #0xcb0]
100dc67b8:     	ldr	x8, [x23]
100dc67bc:     	add	x8, x8, #0x1
100dc67c0:     	str	x8, [x23]
100dc67c4:     	ldr	x8, [x20]
100dc67c8:     	subs	x8, x8, #0x1
100dc67cc:     	str	x8, [x20]
100dc67d0:     	b.ne	0x100dc67e4 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x2098>
100dc67d4:     	mov	x0, x20
100dc67d8:     	ldr	x8, [x20, #0x8]
100dc67dc:     	ldr	x8, [x8, #0x30]
100dc67e0:     	blr	x8
100dc67e4:     	ldr	x8, [x21]
100dc67e8:     	subs	x8, x8, #0x1
100dc67ec:     	str	x8, [x21]
100dc67f0:     	b.ne	0x100dc6288 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1b3c>
100dc67f4:     	ldr	x8, [x21, #0x8]
100dc67f8:     	ldr	x8, [x8, #0x30]
100dc67fc:     	mov	x0, x21
100dc6800:     	blr	x8
100dc6804:     	b	0x100dc6288 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1b3c>
100dc6808:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc680c:     	ldr	x2, [x8, #0xcc8]
100dc6810:     	sub	x1, x29, #0xa0
100dc6814:     	ldr	x0, [sp, #0x98]
100dc6818:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dc681c:     	mov	x26, #0x0               ; =0
100dc6820:     	mov	x14, #0x0               ; =0
100dc6824:     	mov	x12, #0x0               ; =0
100dc6828:     	b	0x100dc602c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x18e0>
100dc682c:     	mov	x20, #0x0               ; =0
100dc6830:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100dc6834:     	add	x0, x0, #0x9c7
100dc6838:     	mov	x1, x21
100dc683c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100dc6840:     	ldr	x0, [sp, #0x98]
100dc6844:     	bl	0x100dc1c70 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100dc6848:     	tbnz	w0, #0x0, 0x100dc6594 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1e48>
100dc684c:     	ldr	x9, [sp, #0x98]
100dc6850:     	ldr	q0, [x9, #0x60]
100dc6854:     	stur	q0, [x29, #-0xa0]
100dc6858:     	ldr	x8, [x9, #0x70]
100dc685c:     	stp	xzr, xzr, [x9, #0x68]
100dc6860:     	str	xzr, [x9, #0x60]
100dc6864:     	stur	x8, [x29, #-0x70]
100dc6868:     	ldur	q0, [x29, #-0xa0]
100dc686c:     	stur	q0, [x29, #-0x80]
100dc6870:     	stp	xzr, xzr, [x29, #-0x98]
100dc6874:     	stur	xzr, [x29, #-0xa0]
100dc6878:     	mov	w24, #0x71              ; =113
100dc687c:     	cbnz	x20, 0x100dc6744 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1ff8>
100dc6880:     	b	0x100dc6764 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x2018>
100dc6884:     	mov	w19, #0x6b              ; =107
100dc6888:     	ldur	x8, [x29, #-0x90]
100dc688c:     	cbnz	x8, 0x100dc6300 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1bb4>
100dc6890:     	b	0x100dc6314 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1bc8>
100dc6894:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc6898:     	ldr	x2, [x8, #0xcd8]
100dc689c:     	sub	x1, x29, #0xa0
100dc68a0:     	ldr	x0, [sp, #0x98]
100dc68a4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dc68a8:     	mov	w24, #0x73              ; =115
100dc68ac:     	b	0x100dc672c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1fe0>
100dc68b0:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc68b4:     	ldr	x2, [x8, #0xce0]
100dc68b8:     	sub	x1, x29, #0xa0
100dc68bc:     	ldr	x0, [sp, #0x98]
100dc68c0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dc68c4:     	b	0x100dc6728 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url+0x1fdc>

00000001024bf90c <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address.cold.1>:
1024bf90c:     	sub	sp, sp, #0x50
1024bf910:     	stp	x24, x23, [sp, #0x10]
1024bf914:     	stp	x22, x21, [sp, #0x20]
1024bf918:     	stp	x20, x19, [sp, #0x30]
1024bf91c:     	stp	x29, x30, [sp, #0x40]
1024bf920:     	add	x29, sp, #0x40
1024bf924:     	bl	0x100dc6ecc <_OUTLINED_FUNCTION_5>
1024bf928:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024bf92c:     	add	x8, x8, #0x390
1024bf930:     	ldr	x22, [x8]
1024bf934:     	adrp	x24, 0x102620000 <_mod_consts+0x1008>
1024bf938:     	ldr	x23, [x24, #0xbd0]
1024bf93c:     	ldr	x2, [x23, #0x18]
1024bf940:     	cmn	x2, #0x1
1024bf944:     	b.ne	0x1024bf95c <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address.cold.1+0x50>
1024bf948:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024bf94c:     	ldr	x8, [x8, #0x2c0]
1024bf950:     	ldr	x8, [x8, #0x78]
1024bf954:     	bl	0x100dc6edc <_OUTLINED_FUNCTION_6>
1024bf958:     	mov	x2, x0
1024bf95c:     	ldr	x8, [x22, #0x20]
1024bf960:     	ldrb	w8, [x8, #0xa]
1024bf964:     	cbz	w8, 0x1024bf9a0 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address.cold.1+0x94>
1024bf968:     	bl	0x100dc6e90 <_OUTLINED_FUNCTION_1>
1024bf96c:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024bf970:     	ldr	x8, [sp, #0x8]
1024bf974:     	cbz	x8, 0x1024bf98c <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address.cold.1+0x80>
1024bf978:     	ldr	x8, [x8]
1024bf97c:     	str	x8, [x21]
1024bf980:     	cbz	x8, 0x1024bf98c <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address.cold.1+0x80>
1024bf984:     	mov	w0, #0x0                ; =0
1024bf988:     	b	0x1024bf998 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address.cold.1+0x8c>
1024bf98c:     	ldr	x2, [x24, #0xbd0]
1024bf990:     	bl	0x100dc6ea0 <_OUTLINED_FUNCTION_2>
1024bf994:     	mov	w0, #0x1                ; =1
1024bf998:     	ldp	x29, x30, [sp, #0x40]
1024bf99c:     	b	0x100dc6e7c <_OUTLINED_FUNCTION_0>
1024bf9a0:     	bl	0x100dc6e90 <_OUTLINED_FUNCTION_1>
1024bf9a4:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024bf9a8:     	b	0x1024bf970 <_impl_backend$services$remote_url_guard$$$function__4_is_proxy_fake_ip_address.cold.1+0x64>

00000001024bf9ac <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses.cold.1>:
1024bf9ac:     	sub	sp, sp, #0x50
1024bf9b0:     	stp	x24, x23, [sp, #0x10]
1024bf9b4:     	stp	x22, x21, [sp, #0x20]
1024bf9b8:     	stp	x20, x19, [sp, #0x30]
1024bf9bc:     	stp	x29, x30, [sp, #0x40]
1024bf9c0:     	add	x29, sp, #0x40
1024bf9c4:     	bl	0x100dc6ecc <_OUTLINED_FUNCTION_5>
1024bf9c8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024bf9cc:     	add	x8, x8, #0x390
1024bf9d0:     	ldr	x22, [x8]
1024bf9d4:     	adrp	x24, 0x102620000 <_mod_consts+0x1008>
1024bf9d8:     	ldr	x23, [x24, #0xc18]
1024bf9dc:     	ldr	x2, [x23, #0x18]
1024bf9e0:     	cmn	x2, #0x1
1024bf9e4:     	b.ne	0x1024bf9fc <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses.cold.1+0x50>
1024bf9e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024bf9ec:     	ldr	x8, [x8, #0x2c0]
1024bf9f0:     	ldr	x8, [x8, #0x78]
1024bf9f4:     	bl	0x100dc6edc <_OUTLINED_FUNCTION_6>
1024bf9f8:     	mov	x2, x0
1024bf9fc:     	ldr	x8, [x22, #0x20]
1024bfa00:     	ldrb	w8, [x8, #0xa]
1024bfa04:     	cbz	w8, 0x1024bfa40 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses.cold.1+0x94>
1024bfa08:     	bl	0x100dc6e90 <_OUTLINED_FUNCTION_1>
1024bfa0c:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024bfa10:     	ldr	x8, [sp, #0x8]
1024bfa14:     	cbz	x8, 0x1024bfa2c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses.cold.1+0x80>
1024bfa18:     	ldr	x8, [x8]
1024bfa1c:     	str	x8, [x21]
1024bfa20:     	cbz	x8, 0x1024bfa2c <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses.cold.1+0x80>
1024bfa24:     	mov	w0, #0x0                ; =0
1024bfa28:     	b	0x1024bfa38 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses.cold.1+0x8c>
1024bfa2c:     	ldr	x2, [x24, #0xc18]
1024bfa30:     	bl	0x100dc6ea0 <_OUTLINED_FUNCTION_2>
1024bfa34:     	mov	w0, #0x1                ; =1
1024bfa38:     	ldp	x29, x30, [sp, #0x40]
1024bfa3c:     	b	0x100dc6e7c <_OUTLINED_FUNCTION_0>
1024bfa40:     	bl	0x100dc6e90 <_OUTLINED_FUNCTION_1>
1024bfa44:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024bfa48:     	b	0x1024bfa10 <_impl_backend$services$remote_url_guard$$$function__6_resolve_host_addresses.cold.1+0x64>

00000001024bfa4c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url.cold.1>:
1024bfa4c:     	sub	sp, sp, #0x50
1024bfa50:     	stp	x24, x23, [sp, #0x10]
1024bfa54:     	stp	x22, x21, [sp, #0x20]
1024bfa58:     	stp	x20, x19, [sp, #0x30]
1024bfa5c:     	stp	x29, x30, [sp, #0x40]
1024bfa60:     	add	x29, sp, #0x40
1024bfa64:     	bl	0x100dc6ecc <_OUTLINED_FUNCTION_5>
1024bfa68:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024bfa6c:     	add	x8, x8, #0x390
1024bfa70:     	ldr	x22, [x8]
1024bfa74:     	adrp	x24, 0x102620000 <_mod_consts+0x1008>
1024bfa78:     	ldr	x23, [x24, #0xc48]
1024bfa7c:     	ldr	x2, [x23, #0x18]
1024bfa80:     	cmn	x2, #0x1
1024bfa84:     	b.ne	0x1024bfa9c <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url.cold.1+0x50>
1024bfa88:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024bfa8c:     	ldr	x8, [x8, #0x2c0]
1024bfa90:     	ldr	x8, [x8, #0x78]
1024bfa94:     	bl	0x100dc6edc <_OUTLINED_FUNCTION_6>
1024bfa98:     	mov	x2, x0
1024bfa9c:     	ldr	x8, [x22, #0x20]
1024bfaa0:     	ldrb	w8, [x8, #0xa]
1024bfaa4:     	cbz	w8, 0x1024bfae0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url.cold.1+0x94>
1024bfaa8:     	bl	0x100dc6e90 <_OUTLINED_FUNCTION_1>
1024bfaac:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024bfab0:     	ldr	x8, [sp, #0x8]
1024bfab4:     	cbz	x8, 0x1024bfacc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url.cold.1+0x80>
1024bfab8:     	ldr	x8, [x8]
1024bfabc:     	str	x8, [x21]
1024bfac0:     	cbz	x8, 0x1024bfacc <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url.cold.1+0x80>
1024bfac4:     	mov	w0, #0x0                ; =0
1024bfac8:     	b	0x1024bfad8 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url.cold.1+0x8c>
1024bfacc:     	ldr	x2, [x24, #0xc48]
1024bfad0:     	bl	0x100dc6ea0 <_OUTLINED_FUNCTION_2>
1024bfad4:     	mov	w0, #0x1                ; =1
1024bfad8:     	ldp	x29, x30, [sp, #0x40]
1024bfadc:     	b	0x100dc6e7c <_OUTLINED_FUNCTION_0>
1024bfae0:     	bl	0x100dc6e90 <_OUTLINED_FUNCTION_1>
1024bfae4:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024bfae8:     	b	0x1024bfab0 <_impl_backend$services$remote_url_guard$$$function__7_normalize_remote_proxy_url.cold.1+0x64>

