; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.cli_providers.codex_cli_adapter
; NOT original source code.

00000001007f7ff0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__1_version_args>:
1007f7ff0:     	stp	x20, x19, [sp, #-0x20]!
1007f7ff4:     	stp	x29, x30, [sp, #0x10]
1007f7ff8:     	add	x29, sp, #0x10
1007f7ffc:     	ldr	x19, [x2]
1007f8000:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f8004:     	ldr	x1, [x8, #0x600]
1007f8008:     	bl	0x1024129d4 <_MAKE_LIST1>
1007f800c:     	ldr	x8, [x19]
1007f8010:     	subs	x8, x8, #0x1
1007f8014:     	str	x8, [x19]
1007f8018:     	b.eq	0x1007f8028 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__1_version_args+0x38>
1007f801c:     	ldp	x29, x30, [sp, #0x10]
1007f8020:     	ldp	x20, x19, [sp], #0x20
1007f8024:     	ret
1007f8028:     	ldr	x8, [x19, #0x8]
1007f802c:     	ldr	x8, [x8, #0x30]
1007f8030:     	mov	x20, x0
1007f8034:     	mov	x0, x19
1007f8038:     	blr	x8
1007f803c:     	mov	x0, x20
1007f8040:     	ldp	x29, x30, [sp, #0x10]
1007f8044:     	ldp	x20, x19, [sp], #0x20
1007f8048:     	ret

00000001007f804c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version>:
1007f804c:     	sub	sp, sp, #0xd0
1007f8050:     	stp	x28, x27, [sp, #0x70]
1007f8054:     	stp	x26, x25, [sp, #0x80]
1007f8058:     	stp	x24, x23, [sp, #0x90]
1007f805c:     	stp	x22, x21, [sp, #0xa0]
1007f8060:     	stp	x20, x19, [sp, #0xb0]
1007f8064:     	stp	x29, x30, [sp, #0xc0]
1007f8068:     	add	x29, sp, #0xc0
1007f806c:     	mov	x21, x0
1007f8070:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f8074:     	ldr	x8, [x8, #0x10]
1007f8078:     	ldr	x8, [x8]
1007f807c:     	stur	x8, [x29, #-0x58]
1007f8080:     	ldp	x20, x19, [x2]
1007f8084:     	stp	xzr, xzr, [sp, #0x30]
1007f8088:     	str	xzr, [sp, #0x40]
1007f808c:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
1007f8090:     	ldr	x22, [x27, #0x560]
1007f8094:     	cbz	x22, 0x1007f80d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x88>
1007f8098:     	ldr	x8, [x22]
1007f809c:     	cmp	x8, #0x2
1007f80a0:     	b.lt	0x1007f80b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x64>
1007f80a4:     	sub	x8, x8, #0x1
1007f80a8:     	str	x8, [x22]
1007f80ac:     	b	0x1007f80d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x88>
1007f80b0:     	ldr	x9, [x22, #0x10]
1007f80b4:     	cbz	x9, 0x1007f80fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xb0>
1007f80b8:     	subs	x8, x8, #0x1
1007f80bc:     	str	x8, [x22]
1007f80c0:     	b.ne	0x1007f80d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x88>
1007f80c4:     	ldr	x8, [x22, #0x8]
1007f80c8:     	ldr	x8, [x8, #0x30]
1007f80cc:     	mov	x0, x22
1007f80d0:     	blr	x8
1007f80d4:     	adrp	x23, 0x102604000 <__MergedGlobals.83+0x480>
1007f80d8:     	add	x23, x23, #0x530
1007f80dc:     	ldr	x1, [x23]
1007f80e0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007f80e4:     	ldr	x2, [x8, #0xad0]
1007f80e8:     	mov	x0, x21
1007f80ec:     	mov	w3, #0x28               ; =40
1007f80f0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007f80f4:     	mov	x22, x0
1007f80f8:     	str	x0, [x23, #0x30]
1007f80fc:     	ldr	x9, [x21, #0x38]
1007f8100:     	add	x10, x22, #0x58
1007f8104:     	ldr	x8, [x9, #0x8]
1007f8108:     	str	x8, [x22, #0x88]
1007f810c:     	str	x10, [x9, #0x8]
1007f8110:     	cbz	x8, 0x1007f815c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x110>
1007f8114:     	ldrb	w9, [x8, #0x45]
1007f8118:     	cmp	w9, #0x1
1007f811c:     	b.eq	0x1007f813c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xf0>
1007f8120:     	ldr	x9, [x8, #0x38]
1007f8124:     	ldr	x10, [x8, #0x20]
1007f8128:     	ldrsw	x11, [x10, #0xa8]
1007f812c:     	add	x10, x10, x11, lsl #1
1007f8130:     	add	x10, x10, #0xb8
1007f8134:     	cmp	x9, x10
1007f8138:     	b.lo	0x1007f815c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x110>
1007f813c:     	ldr	x9, [x22, #0x80]
1007f8140:     	cbz	x9, 0x1007f815c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x110>
1007f8144:     	ldr	x8, [x8, #0x28]
1007f8148:     	str	x8, [x9, #0x10]
1007f814c:     	cbz	x8, 0x1007f815c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x110>
1007f8150:     	ldr	x9, [x8]
1007f8154:     	add	x9, x9, #0x1
1007f8158:     	str	x9, [x8]
1007f815c:     	str	wzr, [x22, #0x40]
1007f8160:     	ldr	x8, [x22]
1007f8164:     	add	x8, x8, #0x1
1007f8168:     	str	x8, [x22]
1007f816c:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
1007f8170:     	ldr	x2, [x26, #0x608]
1007f8174:     	mov	x0, x21
1007f8178:     	mov	x1, x20
1007f817c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f8180:     	mov	x24, x0
1007f8184:     	cbz	x0, 0x1007f82ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x2a0>
1007f8188:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f818c:     	ldr	x2, [x8, #0x610]
1007f8190:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007f8194:     	add	x28, x28, #0xf78
1007f8198:     	ldr	x3, [x28, #0x48]
1007f819c:     	mov	x0, x21
1007f81a0:     	mov	x1, x19
1007f81a4:     	bl	0x10240d60c <_BUILTIN_GETATTR>
1007f81a8:     	cbz	x0, 0x1007f82f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x2ac>
1007f81ac:     	mov	x25, x0
1007f81b0:     	mov	w8, #0x23               ; =35
1007f81b4:     	str	w8, [x22, #0x28]
1007f81b8:     	mov	x0, x21
1007f81bc:     	mov	x1, x24
1007f81c0:     	mov	x2, x25
1007f81c4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f81c8:     	mov	x23, x0
1007f81cc:     	ldr	x8, [x24]
1007f81d0:     	subs	x8, x8, #0x1
1007f81d4:     	str	x8, [x24]
1007f81d8:     	b.eq	0x1007f8340 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x2f4>
1007f81dc:     	ldr	x8, [x25]
1007f81e0:     	subs	x8, x8, #0x1
1007f81e4:     	str	x8, [x25]
1007f81e8:     	b.eq	0x1007f8360 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x314>
1007f81ec:     	cbz	x23, 0x1007f8374 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x328>
1007f81f0:     	ldr	x2, [x26, #0x608]
1007f81f4:     	mov	x0, x21
1007f81f8:     	mov	x1, x20
1007f81fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f8200:     	mov	x25, x0
1007f8204:     	cbz	x0, 0x1007f8670 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x624>
1007f8208:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f820c:     	ldr	x2, [x8, #0x618]
1007f8210:     	ldr	x3, [x28, #0x48]
1007f8214:     	mov	x0, x21
1007f8218:     	mov	x1, x19
1007f821c:     	bl	0x10240d60c <_BUILTIN_GETATTR>
1007f8220:     	cbz	x0, 0x1007f8678 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x62c>
1007f8224:     	mov	x26, x0
1007f8228:     	mov	w8, #0x24               ; =36
1007f822c:     	str	w8, [x22, #0x28]
1007f8230:     	mov	x0, x21
1007f8234:     	mov	x1, x25
1007f8238:     	mov	x2, x26
1007f823c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f8240:     	mov	x24, x0
1007f8244:     	ldr	x8, [x25]
1007f8248:     	subs	x8, x8, #0x1
1007f824c:     	str	x8, [x25]
1007f8250:     	b.eq	0x1007f86c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x674>
1007f8254:     	ldr	x8, [x26]
1007f8258:     	subs	x8, x8, #0x1
1007f825c:     	str	x8, [x26]
1007f8260:     	b.eq	0x1007f86e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x694>
1007f8264:     	cbz	x24, 0x1007f86f4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x6a8>
1007f8268:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f826c:     	ldr	x2, [x8, #0x620]
1007f8270:     	ldr	x3, [x28, #0x18]
1007f8274:     	mov	x0, x21
1007f8278:     	mov	x1, x19
1007f827c:     	bl	0x10240d60c <_BUILTIN_GETATTR>
1007f8280:     	mov	x25, x0
1007f8284:     	cbz	x0, 0x1007f82cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x280>
1007f8288:     	ldr	x1, [x28, #0x10]
1007f828c:     	mov	x0, x25
1007f8290:     	bl	0x10258a248 <_RICH_COMPARE_NE_NBOOL_OBJECT_LONG>
1007f8294:     	mov	x26, x0
1007f8298:     	ldr	x8, [x25]
1007f829c:     	subs	x8, x8, #0x1
1007f82a0:     	str	x8, [x25]
1007f82a4:     	b.ne	0x1007f82b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x26c>
1007f82a8:     	ldr	x8, [x25, #0x8]
1007f82ac:     	ldr	x8, [x8, #0x30]
1007f82b0:     	mov	x0, x25
1007f82b4:     	blr	x8
1007f82b8:     	cmp	w26, #0x1
1007f82bc:     	b.eq	0x1007f8718 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x6cc>
1007f82c0:     	cmn	w26, #0x1
1007f82c4:     	b.ne	0x1007f8798 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x74c>
1007f82c8:     	mov	x25, #0x0               ; =0
1007f82cc:     	ldr	q0, [x21, #0x60]
1007f82d0:     	str	q0, [sp, #0x30]
1007f82d4:     	ldr	x8, [x21, #0x70]
1007f82d8:     	str	x8, [sp, #0x40]
1007f82dc:     	stp	xzr, xzr, [x21, #0x68]
1007f82e0:     	str	xzr, [x21, #0x60]
1007f82e4:     	mov	w1, #0x25               ; =37
1007f82e8:     	b	0x1007f8398 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x34c>
1007f82ec:     	mov	x23, #0x0               ; =0
1007f82f0:     	mov	x25, #0x0               ; =0
1007f82f4:     	b	0x1007f837c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x330>
1007f82f8:     	ldr	q0, [x21, #0x60]
1007f82fc:     	str	q0, [sp, #0x30]
1007f8300:     	ldr	x8, [x21, #0x70]
1007f8304:     	str	x8, [sp, #0x40]
1007f8308:     	stp	xzr, xzr, [x21, #0x68]
1007f830c:     	str	xzr, [x21, #0x60]
1007f8310:     	ldr	x8, [x24]
1007f8314:     	subs	x8, x8, #0x1
1007f8318:     	str	x8, [x24]
1007f831c:     	b.ne	0x1007f8330 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x2e4>
1007f8320:     	ldr	x8, [x24, #0x8]
1007f8324:     	ldr	x8, [x8, #0x30]
1007f8328:     	mov	x0, x24
1007f832c:     	blr	x8
1007f8330:     	mov	x23, #0x0               ; =0
1007f8334:     	mov	x25, #0x0               ; =0
1007f8338:     	mov	x24, #0x0               ; =0
1007f833c:     	b	0x1007f8394 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x348>
1007f8340:     	ldr	x8, [x24, #0x8]
1007f8344:     	ldr	x8, [x8, #0x30]
1007f8348:     	mov	x0, x24
1007f834c:     	blr	x8
1007f8350:     	ldr	x8, [x25]
1007f8354:     	subs	x8, x8, #0x1
1007f8358:     	str	x8, [x25]
1007f835c:     	b.ne	0x1007f81ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x1a0>
1007f8360:     	ldr	x8, [x25, #0x8]
1007f8364:     	ldr	x8, [x8, #0x30]
1007f8368:     	mov	x0, x25
1007f836c:     	blr	x8
1007f8370:     	cbnz	x23, 0x1007f81f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x1a4>
1007f8374:     	mov	x25, #0x0               ; =0
1007f8378:     	mov	x24, #0x0               ; =0
1007f837c:     	ldr	q0, [x21, #0x60]
1007f8380:     	str	q0, [sp, #0x30]
1007f8384:     	ldr	x8, [x21, #0x70]
1007f8388:     	str	x8, [sp, #0x40]
1007f838c:     	stp	xzr, xzr, [x21, #0x68]
1007f8390:     	str	xzr, [x21, #0x60]
1007f8394:     	mov	w1, #0x23               ; =35
1007f8398:     	ldr	x26, [sp, #0x40]
1007f839c:     	cbz	x26, 0x1007f83d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x384>
1007f83a0:     	ldr	x8, [x26, #0x18]
1007f83a4:     	cmp	x8, x22
1007f83a8:     	b.eq	0x1007f840c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x3c0>
1007f83ac:     	mov	x0, x22
1007f83b0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007f83b4:     	str	x26, [x0, #0x10]
1007f83b8:     	ldr	x8, [x26]
1007f83bc:     	add	x8, x8, #0x1
1007f83c0:     	str	x8, [x26]
1007f83c4:     	ldr	x8, [sp, #0x40]
1007f83c8:     	cbnz	x8, 0x1007f83e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x394>
1007f83cc:     	b	0x1007f8408 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x3bc>
1007f83d0:     	mov	x0, x22
1007f83d4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007f83d8:     	ldr	x8, [sp, #0x40]
1007f83dc:     	cbz	x8, 0x1007f8408 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x3bc>
1007f83e0:     	ldr	x9, [x8]
1007f83e4:     	subs	x9, x9, #0x1
1007f83e8:     	str	x9, [x8]
1007f83ec:     	b.ne	0x1007f8408 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x3bc>
1007f83f0:     	ldr	x9, [x8, #0x8]
1007f83f4:     	ldr	x9, [x9, #0x30]
1007f83f8:     	mov	x26, x0
1007f83fc:     	mov	x0, x8
1007f8400:     	blr	x9
1007f8404:     	mov	x0, x26
1007f8408:     	str	x0, [sp, #0x40]
1007f840c:     	stp	x24, x25, [sp, #0x18]
1007f8410:     	stp	x19, x23, [sp, #0x8]
1007f8414:     	str	x20, [sp]
1007f8418:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007f841c:     	add	x1, x1, #0xbcc
1007f8420:     	mov	x0, x22
1007f8424:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007f8428:     	ldr	x0, [x27, #0x560]
1007f842c:     	cmp	x22, x0
1007f8430:     	b.ne	0x1007f8454 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x408>
1007f8434:     	ldr	x8, [x0]
1007f8438:     	subs	x8, x8, #0x1
1007f843c:     	str	x8, [x0]
1007f8440:     	b.ne	0x1007f8450 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x404>
1007f8444:     	ldr	x8, [x0, #0x8]
1007f8448:     	ldr	x8, [x8, #0x30]
1007f844c:     	blr	x8
1007f8450:     	str	xzr, [x27, #0x560]
1007f8454:     	ldr	x8, [x21, #0x38]
1007f8458:     	ldr	x9, [x8, #0x8]
1007f845c:     	ldp	x22, x9, [x9, #0x28]
1007f8460:     	str	x9, [x8, #0x8]
1007f8464:     	mov	w8, #-0x1               ; =-1
1007f8468:     	str	w8, [x22, #0x40]
1007f846c:     	ldr	x0, [x22, #0x10]
1007f8470:     	cbz	x0, 0x1007f8488 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x43c>
1007f8474:     	str	xzr, [x22, #0x10]
1007f8478:     	ldr	x8, [x0]
1007f847c:     	subs	x8, x8, #0x1
1007f8480:     	str	x8, [x0]
1007f8484:     	b.eq	0x1007f8650 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x604>
1007f8488:     	ldr	x8, [x22]
1007f848c:     	subs	x8, x8, #0x1
1007f8490:     	str	x8, [x22]
1007f8494:     	b.ne	0x1007f84a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x45c>
1007f8498:     	ldr	x8, [x22, #0x8]
1007f849c:     	ldr	x8, [x8, #0x30]
1007f84a0:     	mov	x0, x22
1007f84a4:     	blr	x8
1007f84a8:     	str	xzr, [x22, #0x88]
1007f84ac:     	ldr	q0, [sp, #0x30]
1007f84b0:     	str	q0, [sp, #0x50]
1007f84b4:     	ldr	x8, [sp, #0x40]
1007f84b8:     	str	x8, [sp, #0x60]
1007f84bc:     	stp	xzr, xzr, [sp, #0x30]
1007f84c0:     	str	xzr, [sp, #0x40]
1007f84c4:     	cbz	x23, 0x1007f84e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x49c>
1007f84c8:     	ldr	x8, [x23]
1007f84cc:     	subs	x8, x8, #0x1
1007f84d0:     	str	x8, [x23]
1007f84d4:     	b.ne	0x1007f84e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x49c>
1007f84d8:     	ldr	x8, [x23, #0x8]
1007f84dc:     	ldr	x8, [x8, #0x30]
1007f84e0:     	mov	x0, x23
1007f84e4:     	blr	x8
1007f84e8:     	cbz	x24, 0x1007f850c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x4c0>
1007f84ec:     	ldr	x8, [x24]
1007f84f0:     	subs	x8, x8, #0x1
1007f84f4:     	str	x8, [x24]
1007f84f8:     	b.ne	0x1007f850c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x4c0>
1007f84fc:     	ldr	x8, [x24, #0x8]
1007f8500:     	ldr	x8, [x8, #0x30]
1007f8504:     	mov	x0, x24
1007f8508:     	blr	x8
1007f850c:     	cbz	x25, 0x1007f8530 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x4e4>
1007f8510:     	ldr	x8, [x25]
1007f8514:     	subs	x8, x8, #0x1
1007f8518:     	str	x8, [x25]
1007f851c:     	b.ne	0x1007f8530 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x4e4>
1007f8520:     	ldr	x8, [x25, #0x8]
1007f8524:     	ldr	x8, [x8, #0x30]
1007f8528:     	mov	x0, x25
1007f852c:     	blr	x8
1007f8530:     	ldr	q0, [sp, #0x50]
1007f8534:     	str	q0, [sp, #0x30]
1007f8538:     	ldr	x8, [sp, #0x60]
1007f853c:     	str	x8, [sp, #0x40]
1007f8540:     	ldr	x8, [x20]
1007f8544:     	subs	x8, x8, #0x1
1007f8548:     	str	x8, [x20]
1007f854c:     	b.eq	0x1007f861c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x5d0>
1007f8550:     	ldr	x8, [x19]
1007f8554:     	subs	x8, x8, #0x1
1007f8558:     	str	x8, [x19]
1007f855c:     	b.eq	0x1007f863c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x5f0>
1007f8560:     	ldr	x8, [sp, #0x40]
1007f8564:     	ldp	x0, x20, [x21, #0x60]
1007f8568:     	ldr	x19, [x21, #0x70]
1007f856c:     	ldr	q0, [sp, #0x30]
1007f8570:     	str	q0, [x21, #0x60]
1007f8574:     	str	x8, [x21, #0x70]
1007f8578:     	cbz	x0, 0x1007f8598 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x54c>
1007f857c:     	ldr	x8, [x0]
1007f8580:     	subs	x8, x8, #0x1
1007f8584:     	str	x8, [x0]
1007f8588:     	b.ne	0x1007f8598 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x54c>
1007f858c:     	ldr	x8, [x0, #0x8]
1007f8590:     	ldr	x8, [x8, #0x30]
1007f8594:     	blr	x8
1007f8598:     	cbz	x20, 0x1007f85bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x570>
1007f859c:     	ldr	x8, [x20]
1007f85a0:     	subs	x8, x8, #0x1
1007f85a4:     	str	x8, [x20]
1007f85a8:     	b.ne	0x1007f85bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x570>
1007f85ac:     	ldr	x8, [x20, #0x8]
1007f85b0:     	ldr	x8, [x8, #0x30]
1007f85b4:     	mov	x0, x20
1007f85b8:     	blr	x8
1007f85bc:     	cbz	x19, 0x1007f85e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x594>
1007f85c0:     	ldr	x8, [x19]
1007f85c4:     	subs	x8, x8, #0x1
1007f85c8:     	str	x8, [x19]
1007f85cc:     	b.ne	0x1007f85e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x594>
1007f85d0:     	ldr	x8, [x19, #0x8]
1007f85d4:     	ldr	x8, [x8, #0x30]
1007f85d8:     	mov	x0, x19
1007f85dc:     	blr	x8
1007f85e0:     	mov	x0, #0x0                ; =0
1007f85e4:     	ldur	x8, [x29, #-0x58]
1007f85e8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f85ec:     	ldr	x9, [x9, #0x10]
1007f85f0:     	ldr	x9, [x9]
1007f85f4:     	cmp	x9, x8
1007f85f8:     	b.ne	0x1007f8bb0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xb64>
1007f85fc:     	ldp	x29, x30, [sp, #0xc0]
1007f8600:     	ldp	x20, x19, [sp, #0xb0]
1007f8604:     	ldp	x22, x21, [sp, #0xa0]
1007f8608:     	ldp	x24, x23, [sp, #0x90]
1007f860c:     	ldp	x26, x25, [sp, #0x80]
1007f8610:     	ldp	x28, x27, [sp, #0x70]
1007f8614:     	add	sp, sp, #0xd0
1007f8618:     	ret
1007f861c:     	ldr	x8, [x20, #0x8]
1007f8620:     	ldr	x8, [x8, #0x30]
1007f8624:     	mov	x0, x20
1007f8628:     	blr	x8
1007f862c:     	ldr	x8, [x19]
1007f8630:     	subs	x8, x8, #0x1
1007f8634:     	str	x8, [x19]
1007f8638:     	b.ne	0x1007f8560 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x514>
1007f863c:     	ldr	x8, [x19, #0x8]
1007f8640:     	ldr	x8, [x8, #0x30]
1007f8644:     	mov	x0, x19
1007f8648:     	blr	x8
1007f864c:     	b	0x1007f8560 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x514>
1007f8650:     	ldr	x8, [x0, #0x8]
1007f8654:     	ldr	x8, [x8, #0x30]
1007f8658:     	blr	x8
1007f865c:     	ldr	x8, [x22]
1007f8660:     	subs	x8, x8, #0x1
1007f8664:     	str	x8, [x22]
1007f8668:     	b.ne	0x1007f84a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x45c>
1007f866c:     	b	0x1007f8498 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x44c>
1007f8670:     	mov	x24, #0x0               ; =0
1007f8674:     	b	0x1007f86f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x6ac>
1007f8678:     	ldr	q0, [x21, #0x60]
1007f867c:     	str	q0, [sp, #0x30]
1007f8680:     	ldr	x8, [x21, #0x70]
1007f8684:     	str	x8, [sp, #0x40]
1007f8688:     	stp	xzr, xzr, [x21, #0x68]
1007f868c:     	str	xzr, [x21, #0x60]
1007f8690:     	ldr	x8, [x25]
1007f8694:     	subs	x8, x8, #0x1
1007f8698:     	str	x8, [x25]
1007f869c:     	b.ne	0x1007f86b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x664>
1007f86a0:     	ldr	x8, [x25, #0x8]
1007f86a4:     	ldr	x8, [x8, #0x30]
1007f86a8:     	mov	x0, x25
1007f86ac:     	blr	x8
1007f86b0:     	mov	x25, #0x0               ; =0
1007f86b4:     	mov	x24, #0x0               ; =0
1007f86b8:     	mov	w1, #0x24               ; =36
1007f86bc:     	b	0x1007f8398 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x34c>
1007f86c0:     	ldr	x8, [x25, #0x8]
1007f86c4:     	ldr	x8, [x8, #0x30]
1007f86c8:     	mov	x0, x25
1007f86cc:     	blr	x8
1007f86d0:     	ldr	x8, [x26]
1007f86d4:     	subs	x8, x8, #0x1
1007f86d8:     	str	x8, [x26]
1007f86dc:     	b.ne	0x1007f8264 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x218>
1007f86e0:     	ldr	x8, [x26, #0x8]
1007f86e4:     	ldr	x8, [x8, #0x30]
1007f86e8:     	mov	x0, x26
1007f86ec:     	blr	x8
1007f86f0:     	cbnz	x24, 0x1007f8268 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x21c>
1007f86f4:     	mov	x25, #0x0               ; =0
1007f86f8:     	ldr	q0, [x21, #0x60]
1007f86fc:     	str	q0, [sp, #0x30]
1007f8700:     	ldr	x8, [x21, #0x70]
1007f8704:     	str	x8, [sp, #0x40]
1007f8708:     	stp	xzr, xzr, [x21, #0x68]
1007f870c:     	str	xzr, [x21, #0x60]
1007f8710:     	mov	w1, #0x24               ; =36
1007f8714:     	b	0x1007f8398 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x34c>
1007f8718:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f871c:     	ldr	x2, [x8, #0x628]
1007f8720:     	mov	x0, x21
1007f8724:     	mov	x1, x20
1007f8728:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f872c:     	mov	x25, x0
1007f8730:     	cbz	x0, 0x1007f895c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x910>
1007f8734:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f8738:     	ldr	x26, [x8, #0x630]
1007f873c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f8740:     	ldr	x8, [x8, #0x3a0]
1007f8744:     	cmp	x24, x8
1007f8748:     	b.eq	0x1007f88b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x864>
1007f874c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f8750:     	ldr	x9, [x9, #0x380]
1007f8754:     	mov	x8, x23
1007f8758:     	cmp	x24, x9
1007f875c:     	b.eq	0x1007f88b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x864>
1007f8760:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f8764:     	ldr	x9, [x9, #0x388]
1007f8768:     	mov	x8, x23
1007f876c:     	cmp	x24, x9
1007f8770:     	b.eq	0x1007f88b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x864>
1007f8774:     	ldr	x8, [x24, #0x8]
1007f8778:     	ldr	x9, [x8, #0x60]
1007f877c:     	cbz	x9, 0x1007f8874 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x828>
1007f8780:     	ldr	x9, [x9, #0x48]
1007f8784:     	cbz	x9, 0x1007f8874 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x828>
1007f8788:     	mov	x0, x24
1007f878c:     	blr	x9
1007f8790:     	sxtw	x0, w0
1007f8794:     	b	0x1007f88a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x858>
1007f8798:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f879c:     	ldr	x2, [x8, #0x638]
1007f87a0:     	mov	x0, x21
1007f87a4:     	mov	x1, x20
1007f87a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f87ac:     	cbz	x0, 0x1007f8850 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x804>
1007f87b0:     	mov	x26, x0
1007f87b4:     	mov	w8, #0x28               ; =40
1007f87b8:     	str	w8, [x22, #0x28]
1007f87bc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f87c0:     	ldr	x2, [x8, #0x640]
1007f87c4:     	mov	x0, x21
1007f87c8:     	mov	x1, x26
1007f87cc:     	mov	x3, x23
1007f87d0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007f87d4:     	mov	x25, x0
1007f87d8:     	ldr	x8, [x26]
1007f87dc:     	subs	x8, x8, #0x1
1007f87e0:     	str	x8, [x26]
1007f87e4:     	b.ne	0x1007f87f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x7ac>
1007f87e8:     	ldr	x8, [x26, #0x8]
1007f87ec:     	ldr	x8, [x8, #0x30]
1007f87f0:     	mov	x0, x26
1007f87f4:     	blr	x8
1007f87f8:     	cbz	x25, 0x1007f8854 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x808>
1007f87fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f8800:     	ldr	x8, [x8, #0x3a0]
1007f8804:     	cmp	x25, x8
1007f8808:     	b.eq	0x1007f89fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x9b0>
1007f880c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f8810:     	ldr	x8, [x8, #0x380]
1007f8814:     	cmp	x25, x8
1007f8818:     	b.eq	0x1007f8b74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xb28>
1007f881c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f8820:     	ldr	x8, [x8, #0x388]
1007f8824:     	cmp	x25, x8
1007f8828:     	b.eq	0x1007f8b74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xb28>
1007f882c:     	ldr	x8, [x25, #0x8]
1007f8830:     	ldr	x9, [x8, #0x60]
1007f8834:     	cbz	x9, 0x1007f897c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x930>
1007f8838:     	ldr	x9, [x9, #0x48]
1007f883c:     	cbz	x9, 0x1007f897c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x930>
1007f8840:     	mov	x0, x25
1007f8844:     	blr	x9
1007f8848:     	sxtw	x0, w0
1007f884c:     	b	0x1007f89f4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x9a8>
1007f8850:     	mov	x25, #0x0               ; =0
1007f8854:     	ldr	q0, [x21, #0x60]
1007f8858:     	str	q0, [sp, #0x30]
1007f885c:     	ldr	x8, [x21, #0x70]
1007f8860:     	str	x8, [sp, #0x40]
1007f8864:     	stp	xzr, xzr, [x21, #0x68]
1007f8868:     	str	xzr, [x21, #0x60]
1007f886c:     	mov	w1, #0x28               ; =40
1007f8870:     	b	0x1007f8398 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x34c>
1007f8874:     	ldr	x9, [x8, #0x70]
1007f8878:     	cbz	x9, 0x1007f8884 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x838>
1007f887c:     	ldr	x9, [x9]
1007f8880:     	cbnz	x9, 0x1007f889c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x850>
1007f8884:     	ldr	x9, [x8, #0x68]
1007f8888:     	mov	x8, x24
1007f888c:     	cbz	x9, 0x1007f88b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x864>
1007f8890:     	ldr	x9, [x9]
1007f8894:     	mov	x8, x24
1007f8898:     	cbz	x9, 0x1007f88b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x864>
1007f889c:     	mov	x0, x24
1007f88a0:     	blr	x9
1007f88a4:     	mov	x8, x24
1007f88a8:     	cmp	x0, #0x0
1007f88ac:     	b.le	0x1007f8998 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x94c>
1007f88b0:     	mov	w9, #0x26               ; =38
1007f88b4:     	str	w9, [x22, #0x28]
1007f88b8:     	stp	x26, x8, [sp, #0x50]
1007f88bc:     	add	x2, sp, #0x50
1007f88c0:     	mov	x0, x21
1007f88c4:     	mov	x1, x25
1007f88c8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007f88cc:     	mov	x26, x0
1007f88d0:     	ldr	x8, [x25]
1007f88d4:     	subs	x8, x8, #0x1
1007f88d8:     	str	x8, [x25]
1007f88dc:     	b.ne	0x1007f88f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x8a4>
1007f88e0:     	ldr	x8, [x25, #0x8]
1007f88e4:     	ldr	x8, [x8, #0x30]
1007f88e8:     	mov	x0, x25
1007f88ec:     	blr	x8
1007f88f0:     	cbz	x26, 0x1007f8958 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x90c>
1007f88f4:     	mov	w8, #0x26               ; =38
1007f88f8:     	str	w8, [x22, #0x28]
1007f88fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f8900:     	ldr	x8, [x8, #0x1e8]
1007f8904:     	ldr	x1, [x8]
1007f8908:     	mov	x0, x21
1007f890c:     	mov	x2, x26
1007f8910:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f8914:     	ldr	x8, [x26]
1007f8918:     	subs	x8, x8, #0x1
1007f891c:     	str	x8, [x26]
1007f8920:     	b.ne	0x1007f893c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x8f0>
1007f8924:     	ldr	x8, [x26, #0x8]
1007f8928:     	ldr	x8, [x8, #0x30]
1007f892c:     	mov	x25, x0
1007f8930:     	mov	x0, x26
1007f8934:     	blr	x8
1007f8938:     	mov	x0, x25
1007f893c:     	str	x0, [sp, #0x30]
1007f8940:     	add	x1, sp, #0x30
1007f8944:     	mov	x0, x21
1007f8948:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007f894c:     	mov	x25, #0x0               ; =0
1007f8950:     	mov	w1, #0x26               ; =38
1007f8954:     	b	0x1007f8398 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x34c>
1007f8958:     	mov	x25, #0x0               ; =0
1007f895c:     	ldr	q0, [x21, #0x60]
1007f8960:     	str	q0, [sp, #0x30]
1007f8964:     	ldr	x8, [x21, #0x70]
1007f8968:     	str	x8, [sp, #0x40]
1007f896c:     	stp	xzr, xzr, [x21, #0x68]
1007f8970:     	str	xzr, [x21, #0x60]
1007f8974:     	mov	w1, #0x26               ; =38
1007f8978:     	b	0x1007f8398 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x34c>
1007f897c:     	ldr	x9, [x8, #0x70]
1007f8980:     	cbz	x9, 0x1007f89dc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x990>
1007f8984:     	ldr	x9, [x9]
1007f8988:     	cbz	x9, 0x1007f89dc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x990>
1007f898c:     	mov	x0, x25
1007f8990:     	blr	x9
1007f8994:     	b	0x1007f89f4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x9a8>
1007f8998:     	mov	x8, x23
1007f899c:     	cbz	x0, 0x1007f88b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x864>
1007f89a0:     	ldr	q0, [x21, #0x60]
1007f89a4:     	str	q0, [sp, #0x30]
1007f89a8:     	ldr	x8, [x21, #0x70]
1007f89ac:     	str	x8, [sp, #0x40]
1007f89b0:     	stp	xzr, xzr, [x21, #0x68]
1007f89b4:     	str	xzr, [x21, #0x60]
1007f89b8:     	ldr	x8, [x25]
1007f89bc:     	subs	x8, x8, #0x1
1007f89c0:     	str	x8, [x25]
1007f89c4:     	b.ne	0x1007f894c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x900>
1007f89c8:     	ldr	x8, [x25, #0x8]
1007f89cc:     	ldr	x8, [x8, #0x30]
1007f89d0:     	mov	x0, x25
1007f89d4:     	blr	x8
1007f89d8:     	b	0x1007f894c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x900>
1007f89dc:     	ldr	x8, [x8, #0x68]
1007f89e0:     	cbz	x8, 0x1007f89fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x9b0>
1007f89e4:     	ldr	x8, [x8]
1007f89e8:     	cbz	x8, 0x1007f89fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x9b0>
1007f89ec:     	mov	x0, x25
1007f89f0:     	blr	x8
1007f89f4:     	cmp	x0, #0x0
1007f89f8:     	b.le	0x1007f8b50 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xb04>
1007f89fc:     	mov	w8, #0x2b               ; =43
1007f8a00:     	str	w8, [x22, #0x28]
1007f8a04:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f8a08:     	add	x8, x8, #0x650
1007f8a0c:     	ldp	x2, x8, [x8]
1007f8a10:     	ldr	x3, [x8, #0x18]
1007f8a14:     	mov	x0, x21
1007f8a18:     	mov	x1, x25
1007f8a1c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007f8a20:     	cbz	x0, 0x1007f8a88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xa3c>
1007f8a24:     	mov	x22, x0
1007f8a28:     	ldr	x0, [x21, #0x38]
1007f8a2c:     	bl	0x1007f76b4 <_popFrameStack>
1007f8a30:     	ldr	x8, [x23]
1007f8a34:     	subs	x8, x8, #0x1
1007f8a38:     	str	x8, [x23]
1007f8a3c:     	b.eq	0x1007f8aa8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xa5c>
1007f8a40:     	ldr	x8, [x24]
1007f8a44:     	subs	x8, x8, #0x1
1007f8a48:     	str	x8, [x24]
1007f8a4c:     	mov	x0, x22
1007f8a50:     	b.eq	0x1007f8acc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xa80>
1007f8a54:     	ldr	x8, [x25]
1007f8a58:     	subs	x8, x8, #0x1
1007f8a5c:     	str	x8, [x25]
1007f8a60:     	b.eq	0x1007f8af0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xaa4>
1007f8a64:     	ldr	x8, [x20]
1007f8a68:     	subs	x8, x8, #0x1
1007f8a6c:     	str	x8, [x20]
1007f8a70:     	b.eq	0x1007f8b14 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xac8>
1007f8a74:     	ldr	x8, [x19]
1007f8a78:     	subs	x8, x8, #0x1
1007f8a7c:     	str	x8, [x19]
1007f8a80:     	b.ne	0x1007f85e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x598>
1007f8a84:     	b	0x1007f8b38 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xaec>
1007f8a88:     	ldr	q0, [x21, #0x60]
1007f8a8c:     	str	q0, [sp, #0x30]
1007f8a90:     	ldr	x8, [x21, #0x70]
1007f8a94:     	str	x8, [sp, #0x40]
1007f8a98:     	stp	xzr, xzr, [x21, #0x68]
1007f8a9c:     	str	xzr, [x21, #0x60]
1007f8aa0:     	mov	w1, #0x2b               ; =43
1007f8aa4:     	b	0x1007f8398 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x34c>
1007f8aa8:     	ldr	x8, [x23, #0x8]
1007f8aac:     	ldr	x8, [x8, #0x30]
1007f8ab0:     	mov	x0, x23
1007f8ab4:     	blr	x8
1007f8ab8:     	ldr	x8, [x24]
1007f8abc:     	subs	x8, x8, #0x1
1007f8ac0:     	str	x8, [x24]
1007f8ac4:     	mov	x0, x22
1007f8ac8:     	b.ne	0x1007f8a54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xa08>
1007f8acc:     	ldr	x8, [x24, #0x8]
1007f8ad0:     	ldr	x8, [x8, #0x30]
1007f8ad4:     	mov	x0, x24
1007f8ad8:     	blr	x8
1007f8adc:     	mov	x0, x22
1007f8ae0:     	ldr	x8, [x25]
1007f8ae4:     	subs	x8, x8, #0x1
1007f8ae8:     	str	x8, [x25]
1007f8aec:     	b.ne	0x1007f8a64 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xa18>
1007f8af0:     	ldr	x8, [x25, #0x8]
1007f8af4:     	ldr	x8, [x8, #0x30]
1007f8af8:     	mov	x0, x25
1007f8afc:     	blr	x8
1007f8b00:     	mov	x0, x22
1007f8b04:     	ldr	x8, [x20]
1007f8b08:     	subs	x8, x8, #0x1
1007f8b0c:     	str	x8, [x20]
1007f8b10:     	b.ne	0x1007f8a74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xa28>
1007f8b14:     	ldr	x8, [x20, #0x8]
1007f8b18:     	ldr	x8, [x8, #0x30]
1007f8b1c:     	mov	x0, x20
1007f8b20:     	blr	x8
1007f8b24:     	mov	x0, x22
1007f8b28:     	ldr	x8, [x19]
1007f8b2c:     	subs	x8, x8, #0x1
1007f8b30:     	str	x8, [x19]
1007f8b34:     	b.ne	0x1007f85e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x598>
1007f8b38:     	ldr	x8, [x19, #0x8]
1007f8b3c:     	ldr	x8, [x8, #0x30]
1007f8b40:     	mov	x0, x19
1007f8b44:     	blr	x8
1007f8b48:     	mov	x0, x22
1007f8b4c:     	b	0x1007f85e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x598>
1007f8b50:     	cbz	x0, 0x1007f8b74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0xb28>
1007f8b54:     	ldr	q0, [x21, #0x60]
1007f8b58:     	str	q0, [sp, #0x30]
1007f8b5c:     	ldr	x8, [x21, #0x70]
1007f8b60:     	str	x8, [sp, #0x40]
1007f8b64:     	stp	xzr, xzr, [x21, #0x68]
1007f8b68:     	str	xzr, [x21, #0x60]
1007f8b6c:     	mov	w1, #0x29               ; =41
1007f8b70:     	b	0x1007f8398 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x34c>
1007f8b74:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f8b78:     	ldr	x2, [x8, #0x648]
1007f8b7c:     	mov	w8, #0x2a               ; =42
1007f8b80:     	str	w8, [x22, #0x28]
1007f8b84:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f8b88:     	ldr	x8, [x8, #0x1e8]
1007f8b8c:     	ldr	x1, [x8]
1007f8b90:     	mov	x0, x21
1007f8b94:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f8b98:     	str	x0, [sp, #0x30]
1007f8b9c:     	add	x1, sp, #0x30
1007f8ba0:     	mov	x0, x21
1007f8ba4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007f8ba8:     	mov	w1, #0x2a               ; =42
1007f8bac:     	b	0x1007f8398 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__2_parse_version+0x34c>
1007f8bb0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001007f8c74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__3_status_args>:
1007f8c74:     	stp	x20, x19, [sp, #-0x20]!
1007f8c78:     	stp	x29, x30, [sp, #0x10]
1007f8c7c:     	add	x29, sp, #0x10
1007f8c80:     	ldr	x19, [x2]
1007f8c84:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f8c88:     	add	x8, x8, #0x660
1007f8c8c:     	ldp	x1, x2, [x8]
1007f8c90:     	bl	0x102412ae0 <_MAKE_LIST2>
1007f8c94:     	ldr	x8, [x19]
1007f8c98:     	subs	x8, x8, #0x1
1007f8c9c:     	str	x8, [x19]
1007f8ca0:     	b.eq	0x1007f8cb0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__3_status_args+0x3c>
1007f8ca4:     	ldp	x29, x30, [sp, #0x10]
1007f8ca8:     	ldp	x20, x19, [sp], #0x20
1007f8cac:     	ret
1007f8cb0:     	ldr	x8, [x19, #0x8]
1007f8cb4:     	ldr	x8, [x8, #0x30]
1007f8cb8:     	mov	x20, x0
1007f8cbc:     	mov	x0, x19
1007f8cc0:     	blr	x8
1007f8cc4:     	mov	x0, x20
1007f8cc8:     	ldp	x29, x30, [sp, #0x10]
1007f8ccc:     	ldp	x20, x19, [sp], #0x20
1007f8cd0:     	ret

00000001007f8cd4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status>:
1007f8cd4:     	sub	sp, sp, #0xf0
1007f8cd8:     	stp	x28, x27, [sp, #0x90]
1007f8cdc:     	stp	x26, x25, [sp, #0xa0]
1007f8ce0:     	stp	x24, x23, [sp, #0xb0]
1007f8ce4:     	stp	x22, x21, [sp, #0xc0]
1007f8ce8:     	stp	x20, x19, [sp, #0xd0]
1007f8cec:     	stp	x29, x30, [sp, #0xe0]
1007f8cf0:     	add	x29, sp, #0xe0
1007f8cf4:     	mov	x22, x0
1007f8cf8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f8cfc:     	ldr	x8, [x8, #0x10]
1007f8d00:     	ldr	x8, [x8]
1007f8d04:     	stur	x8, [x29, #-0x58]
1007f8d08:     	ldp	x20, x19, [x2]
1007f8d0c:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
1007f8d10:     	mov	x21, x0
1007f8d14:     	stp	xzr, xzr, [sp, #0x50]
1007f8d18:     	str	xzr, [sp, #0x60]
1007f8d1c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f8d20:     	ldr	x24, [x8, #0x568]
1007f8d24:     	cbz	x24, 0x1007f8d64 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x90>
1007f8d28:     	ldr	x8, [x24]
1007f8d2c:     	cmp	x8, #0x2
1007f8d30:     	b.lt	0x1007f8d40 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x6c>
1007f8d34:     	sub	x8, x8, #0x1
1007f8d38:     	str	x8, [x24]
1007f8d3c:     	b	0x1007f8d64 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x90>
1007f8d40:     	ldr	x9, [x24, #0x10]
1007f8d44:     	cbz	x9, 0x1007f8d8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xb8>
1007f8d48:     	subs	x8, x8, #0x1
1007f8d4c:     	str	x8, [x24]
1007f8d50:     	b.ne	0x1007f8d64 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x90>
1007f8d54:     	ldr	x8, [x24, #0x8]
1007f8d58:     	ldr	x8, [x8, #0x30]
1007f8d5c:     	mov	x0, x24
1007f8d60:     	blr	x8
1007f8d64:     	adrp	x23, 0x102604000 <__MergedGlobals.83+0x480>
1007f8d68:     	add	x23, x23, #0x528
1007f8d6c:     	ldr	x1, [x23]
1007f8d70:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007f8d74:     	ldr	x2, [x8, #0xad0]
1007f8d78:     	mov	x0, x22
1007f8d7c:     	mov	w3, #0x40               ; =64
1007f8d80:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007f8d84:     	mov	x24, x0
1007f8d88:     	str	x0, [x23, #0x40]
1007f8d8c:     	ldr	x9, [x22, #0x38]
1007f8d90:     	add	x10, x24, #0x58
1007f8d94:     	ldr	x8, [x9, #0x8]
1007f8d98:     	str	x8, [x24, #0x88]
1007f8d9c:     	str	x10, [x9, #0x8]
1007f8da0:     	cbz	x8, 0x1007f8dec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x118>
1007f8da4:     	ldrb	w9, [x8, #0x45]
1007f8da8:     	cmp	w9, #0x1
1007f8dac:     	b.eq	0x1007f8dcc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xf8>
1007f8db0:     	ldr	x9, [x8, #0x38]
1007f8db4:     	ldr	x10, [x8, #0x20]
1007f8db8:     	ldrsw	x11, [x10, #0xa8]
1007f8dbc:     	add	x10, x10, x11, lsl #1
1007f8dc0:     	add	x10, x10, #0xb8
1007f8dc4:     	cmp	x9, x10
1007f8dc8:     	b.lo	0x1007f8dec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x118>
1007f8dcc:     	ldr	x9, [x24, #0x80]
1007f8dd0:     	cbz	x9, 0x1007f8dec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x118>
1007f8dd4:     	ldr	x8, [x8, #0x28]
1007f8dd8:     	str	x8, [x9, #0x10]
1007f8ddc:     	cbz	x8, 0x1007f8dec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x118>
1007f8de0:     	ldr	x9, [x8]
1007f8de4:     	add	x9, x9, #0x1
1007f8de8:     	str	x9, [x8]
1007f8dec:     	str	wzr, [x24, #0x40]
1007f8df0:     	ldr	x8, [x24]
1007f8df4:     	add	x8, x8, #0x1
1007f8df8:     	str	x8, [x24]
1007f8dfc:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
1007f8e00:     	ldr	x2, [x27, #0x608]
1007f8e04:     	mov	x0, x22
1007f8e08:     	mov	x1, x20
1007f8e0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f8e10:     	mov	x25, x0
1007f8e14:     	cbz	x0, 0x1007f8f54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x280>
1007f8e18:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f8e1c:     	ldr	x2, [x8, #0x610]
1007f8e20:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007f8e24:     	add	x28, x28, #0xf78
1007f8e28:     	ldr	x3, [x28, #0x48]
1007f8e2c:     	mov	x0, x22
1007f8e30:     	mov	x1, x19
1007f8e34:     	bl	0x10240d60c <_BUILTIN_GETATTR>
1007f8e38:     	cbz	x0, 0x1007f8f64 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x290>
1007f8e3c:     	mov	x26, x0
1007f8e40:     	mov	w8, #0x31               ; =49
1007f8e44:     	str	w8, [x24, #0x28]
1007f8e48:     	mov	x0, x22
1007f8e4c:     	mov	x1, x25
1007f8e50:     	mov	x2, x26
1007f8e54:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f8e58:     	mov	x23, x0
1007f8e5c:     	ldr	x8, [x25]
1007f8e60:     	subs	x8, x8, #0x1
1007f8e64:     	str	x8, [x25]
1007f8e68:     	b.eq	0x1007f8fb0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x2dc>
1007f8e6c:     	ldr	x8, [x26]
1007f8e70:     	subs	x8, x8, #0x1
1007f8e74:     	str	x8, [x26]
1007f8e78:     	b.eq	0x1007f8fd0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x2fc>
1007f8e7c:     	cbz	x23, 0x1007f8fe4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x310>
1007f8e80:     	ldr	x2, [x27, #0x608]
1007f8e84:     	mov	x0, x22
1007f8e88:     	mov	x1, x20
1007f8e8c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f8e90:     	mov	x26, x0
1007f8e94:     	cbz	x0, 0x1007f9350 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x67c>
1007f8e98:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f8e9c:     	ldr	x2, [x8, #0x618]
1007f8ea0:     	ldr	x3, [x28, #0x48]
1007f8ea4:     	mov	x0, x22
1007f8ea8:     	mov	x1, x19
1007f8eac:     	bl	0x10240d60c <_BUILTIN_GETATTR>
1007f8eb0:     	cbz	x0, 0x1007f935c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x688>
1007f8eb4:     	mov	x27, x0
1007f8eb8:     	mov	w8, #0x32               ; =50
1007f8ebc:     	str	w8, [x24, #0x28]
1007f8ec0:     	mov	x0, x22
1007f8ec4:     	mov	x1, x26
1007f8ec8:     	mov	x2, x27
1007f8ecc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f8ed0:     	mov	x25, x0
1007f8ed4:     	ldr	x8, [x26]
1007f8ed8:     	subs	x8, x8, #0x1
1007f8edc:     	str	x8, [x26]
1007f8ee0:     	b.eq	0x1007f93a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x6d4>
1007f8ee4:     	ldr	x8, [x27]
1007f8ee8:     	subs	x8, x8, #0x1
1007f8eec:     	str	x8, [x27]
1007f8ef0:     	b.eq	0x1007f93c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x6f4>
1007f8ef4:     	cbz	x25, 0x1007f93dc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x708>
1007f8ef8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f8efc:     	ldr	x1, [x1, #0x3a0]
1007f8f00:     	cmp	x23, x1
1007f8f04:     	b.eq	0x1007f944c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x778>
1007f8f08:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f8f0c:     	ldr	x8, [x8, #0x380]
1007f8f10:     	mov	x1, x25
1007f8f14:     	cmp	x23, x8
1007f8f18:     	b.eq	0x1007f944c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x778>
1007f8f1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f8f20:     	ldr	x8, [x8, #0x388]
1007f8f24:     	mov	x1, x25
1007f8f28:     	cmp	x23, x8
1007f8f2c:     	b.eq	0x1007f944c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x778>
1007f8f30:     	ldr	x8, [x23, #0x8]
1007f8f34:     	ldr	x9, [x8, #0x60]
1007f8f38:     	cbz	x9, 0x1007f9404 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x730>
1007f8f3c:     	ldr	x9, [x9, #0x48]
1007f8f40:     	cbz	x9, 0x1007f9404 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x730>
1007f8f44:     	mov	x0, x23
1007f8f48:     	blr	x9
1007f8f4c:     	sxtw	x0, w0
1007f8f50:     	b	0x1007f9440 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x76c>
1007f8f54:     	mov	x23, #0x0               ; =0
1007f8f58:     	mov	x26, #0x0               ; =0
1007f8f5c:     	mov	x27, #0x0               ; =0
1007f8f60:     	b	0x1007f8ff0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x31c>
1007f8f64:     	ldr	q0, [x22, #0x60]
1007f8f68:     	str	q0, [sp, #0x50]
1007f8f6c:     	ldr	x28, [x22, #0x70]
1007f8f70:     	str	x28, [sp, #0x60]
1007f8f74:     	stp	xzr, xzr, [x22, #0x68]
1007f8f78:     	str	xzr, [x22, #0x60]
1007f8f7c:     	ldr	x8, [x25]
1007f8f80:     	subs	x8, x8, #0x1
1007f8f84:     	str	x8, [x25]
1007f8f88:     	b.ne	0x1007f8f9c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x2c8>
1007f8f8c:     	ldr	x8, [x25, #0x8]
1007f8f90:     	ldr	x8, [x8, #0x30]
1007f8f94:     	mov	x0, x25
1007f8f98:     	blr	x8
1007f8f9c:     	mov	x23, #0x0               ; =0
1007f8fa0:     	mov	x26, #0x0               ; =0
1007f8fa4:     	mov	x27, #0x0               ; =0
1007f8fa8:     	mov	x25, #0x0               ; =0
1007f8fac:     	b	0x1007f9008 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x334>
1007f8fb0:     	ldr	x8, [x25, #0x8]
1007f8fb4:     	ldr	x8, [x8, #0x30]
1007f8fb8:     	mov	x0, x25
1007f8fbc:     	blr	x8
1007f8fc0:     	ldr	x8, [x26]
1007f8fc4:     	subs	x8, x8, #0x1
1007f8fc8:     	str	x8, [x26]
1007f8fcc:     	b.ne	0x1007f8e7c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x1a8>
1007f8fd0:     	ldr	x8, [x26, #0x8]
1007f8fd4:     	ldr	x8, [x8, #0x30]
1007f8fd8:     	mov	x0, x26
1007f8fdc:     	blr	x8
1007f8fe0:     	cbnz	x23, 0x1007f8e80 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x1ac>
1007f8fe4:     	mov	x26, #0x0               ; =0
1007f8fe8:     	mov	x27, #0x0               ; =0
1007f8fec:     	mov	x25, #0x0               ; =0
1007f8ff0:     	ldr	q0, [x22, #0x60]
1007f8ff4:     	str	q0, [sp, #0x50]
1007f8ff8:     	ldr	x28, [x22, #0x70]
1007f8ffc:     	str	x28, [sp, #0x60]
1007f9000:     	stp	xzr, xzr, [x22, #0x68]
1007f9004:     	str	xzr, [x22, #0x60]
1007f9008:     	mov	w1, #0x31               ; =49
1007f900c:     	cbz	x28, 0x1007f9040 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x36c>
1007f9010:     	ldr	x8, [x28, #0x18]
1007f9014:     	cmp	x8, x24
1007f9018:     	b.eq	0x1007f907c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x3a8>
1007f901c:     	mov	x0, x24
1007f9020:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007f9024:     	str	x28, [x0, #0x10]
1007f9028:     	ldr	x8, [x28]
1007f902c:     	add	x8, x8, #0x1
1007f9030:     	str	x8, [x28]
1007f9034:     	ldr	x8, [sp, #0x60]
1007f9038:     	cbnz	x8, 0x1007f9050 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x37c>
1007f903c:     	b	0x1007f9078 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x3a4>
1007f9040:     	mov	x0, x24
1007f9044:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007f9048:     	ldr	x8, [sp, #0x60]
1007f904c:     	cbz	x8, 0x1007f9078 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x3a4>
1007f9050:     	ldr	x9, [x8]
1007f9054:     	subs	x9, x9, #0x1
1007f9058:     	str	x9, [x8]
1007f905c:     	b.ne	0x1007f9078 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x3a4>
1007f9060:     	ldr	x9, [x8, #0x8]
1007f9064:     	ldr	x9, [x9, #0x30]
1007f9068:     	mov	x28, x0
1007f906c:     	mov	x0, x8
1007f9070:     	blr	x9
1007f9074:     	mov	x0, x28
1007f9078:     	str	x0, [sp, #0x60]
1007f907c:     	stp	x21, xzr, [sp, #0x30]
1007f9080:     	stp	x27, x26, [sp, #0x20]
1007f9084:     	stp	x23, x25, [sp, #0x10]
1007f9088:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1007f908c:     	add	x1, x1, #0x41e
1007f9090:     	stp	x20, x19, [sp]
1007f9094:     	mov	x0, x24
1007f9098:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007f909c:     	adrp	x28, 0x102604000 <__MergedGlobals.83+0x480>
1007f90a0:     	ldr	x0, [x28, #0x568]
1007f90a4:     	cmp	x24, x0
1007f90a8:     	b.ne	0x1007f90cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x3f8>
1007f90ac:     	ldr	x8, [x0]
1007f90b0:     	subs	x8, x8, #0x1
1007f90b4:     	str	x8, [x0]
1007f90b8:     	b.ne	0x1007f90c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x3f4>
1007f90bc:     	ldr	x8, [x0, #0x8]
1007f90c0:     	ldr	x8, [x8, #0x30]
1007f90c4:     	blr	x8
1007f90c8:     	str	xzr, [x28, #0x568]
1007f90cc:     	ldr	x8, [x22, #0x38]
1007f90d0:     	ldr	x9, [x8, #0x8]
1007f90d4:     	ldp	x24, x9, [x9, #0x28]
1007f90d8:     	str	x9, [x8, #0x8]
1007f90dc:     	mov	w8, #-0x1               ; =-1
1007f90e0:     	str	w8, [x24, #0x40]
1007f90e4:     	ldr	x0, [x24, #0x10]
1007f90e8:     	cbz	x0, 0x1007f9100 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x42c>
1007f90ec:     	str	xzr, [x24, #0x10]
1007f90f0:     	ldr	x8, [x0]
1007f90f4:     	subs	x8, x8, #0x1
1007f90f8:     	str	x8, [x0]
1007f90fc:     	b.eq	0x1007f92f4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x620>
1007f9100:     	ldr	x8, [x24]
1007f9104:     	subs	x8, x8, #0x1
1007f9108:     	str	x8, [x24]
1007f910c:     	b.ne	0x1007f9120 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x44c>
1007f9110:     	ldr	x8, [x24, #0x8]
1007f9114:     	ldr	x8, [x8, #0x30]
1007f9118:     	mov	x0, x24
1007f911c:     	blr	x8
1007f9120:     	str	xzr, [x24, #0x88]
1007f9124:     	ldr	q0, [sp, #0x50]
1007f9128:     	str	q0, [sp, #0x70]
1007f912c:     	ldr	x8, [sp, #0x60]
1007f9130:     	str	x8, [sp, #0x80]
1007f9134:     	stp	xzr, xzr, [sp, #0x50]
1007f9138:     	str	xzr, [sp, #0x60]
1007f913c:     	cbz	x23, 0x1007f9160 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x48c>
1007f9140:     	ldr	x8, [x23]
1007f9144:     	subs	x8, x8, #0x1
1007f9148:     	str	x8, [x23]
1007f914c:     	b.ne	0x1007f9160 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x48c>
1007f9150:     	ldr	x8, [x23, #0x8]
1007f9154:     	ldr	x8, [x8, #0x30]
1007f9158:     	mov	x0, x23
1007f915c:     	blr	x8
1007f9160:     	cbz	x25, 0x1007f9184 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x4b0>
1007f9164:     	ldr	x8, [x25]
1007f9168:     	subs	x8, x8, #0x1
1007f916c:     	str	x8, [x25]
1007f9170:     	b.ne	0x1007f9184 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x4b0>
1007f9174:     	ldr	x8, [x25, #0x8]
1007f9178:     	ldr	x8, [x8, #0x30]
1007f917c:     	mov	x0, x25
1007f9180:     	blr	x8
1007f9184:     	cbz	x27, 0x1007f9198 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x4c4>
1007f9188:     	ldr	x8, [x27]
1007f918c:     	subs	x8, x8, #0x1
1007f9190:     	str	x8, [x27]
1007f9194:     	b.eq	0x1007f9314 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x640>
1007f9198:     	cbz	x26, 0x1007f91ac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x4d8>
1007f919c:     	ldr	x8, [x26]
1007f91a0:     	subs	x8, x8, #0x1
1007f91a4:     	str	x8, [x26]
1007f91a8:     	b.eq	0x1007f932c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x658>
1007f91ac:     	ldr	x8, [x21]
1007f91b0:     	subs	x8, x8, #0x1
1007f91b4:     	str	x8, [x21]
1007f91b8:     	b.ne	0x1007f91cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x4f8>
1007f91bc:     	ldr	x8, [x21, #0x8]
1007f91c0:     	ldr	x8, [x8, #0x30]
1007f91c4:     	mov	x0, x21
1007f91c8:     	blr	x8
1007f91cc:     	ldr	q0, [sp, #0x70]
1007f91d0:     	str	q0, [sp, #0x50]
1007f91d4:     	ldr	x8, [sp, #0x80]
1007f91d8:     	str	x8, [sp, #0x60]
1007f91dc:     	ldr	x8, [x20]
1007f91e0:     	subs	x8, x8, #0x1
1007f91e4:     	str	x8, [x20]
1007f91e8:     	b.eq	0x1007f92c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x5ec>
1007f91ec:     	ldr	x8, [x19]
1007f91f0:     	subs	x8, x8, #0x1
1007f91f4:     	str	x8, [x19]
1007f91f8:     	b.eq	0x1007f92e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x60c>
1007f91fc:     	ldr	x8, [sp, #0x60]
1007f9200:     	ldp	x0, x20, [x22, #0x60]
1007f9204:     	ldr	x19, [x22, #0x70]
1007f9208:     	ldr	q0, [sp, #0x50]
1007f920c:     	str	q0, [x22, #0x60]
1007f9210:     	str	x8, [x22, #0x70]
1007f9214:     	cbz	x0, 0x1007f9234 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x560>
1007f9218:     	ldr	x8, [x0]
1007f921c:     	subs	x8, x8, #0x1
1007f9220:     	str	x8, [x0]
1007f9224:     	b.ne	0x1007f9234 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x560>
1007f9228:     	ldr	x8, [x0, #0x8]
1007f922c:     	ldr	x8, [x8, #0x30]
1007f9230:     	blr	x8
1007f9234:     	cbz	x20, 0x1007f9258 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x584>
1007f9238:     	ldr	x8, [x20]
1007f923c:     	subs	x8, x8, #0x1
1007f9240:     	str	x8, [x20]
1007f9244:     	b.ne	0x1007f9258 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x584>
1007f9248:     	ldr	x8, [x20, #0x8]
1007f924c:     	ldr	x8, [x8, #0x30]
1007f9250:     	mov	x0, x20
1007f9254:     	blr	x8
1007f9258:     	mov	x0, #0x0                ; =0
1007f925c:     	cbz	x19, 0x1007f9288 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x5b4>
1007f9260:     	ldr	x8, [x19]
1007f9264:     	subs	x8, x8, #0x1
1007f9268:     	str	x8, [x19]
1007f926c:     	b.ne	0x1007f9288 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x5b4>
1007f9270:     	ldr	x8, [x19, #0x8]
1007f9274:     	ldr	x8, [x8, #0x30]
1007f9278:     	mov	x20, x0
1007f927c:     	mov	x0, x19
1007f9280:     	blr	x8
1007f9284:     	mov	x0, x20
1007f9288:     	ldur	x8, [x29, #-0x58]
1007f928c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f9290:     	ldr	x9, [x9, #0x10]
1007f9294:     	ldr	x9, [x9]
1007f9298:     	cmp	x9, x8
1007f929c:     	b.ne	0x1007f9b60 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xe8c>
1007f92a0:     	ldp	x29, x30, [sp, #0xe0]
1007f92a4:     	ldp	x20, x19, [sp, #0xd0]
1007f92a8:     	ldp	x22, x21, [sp, #0xc0]
1007f92ac:     	ldp	x24, x23, [sp, #0xb0]
1007f92b0:     	ldp	x26, x25, [sp, #0xa0]
1007f92b4:     	ldp	x28, x27, [sp, #0x90]
1007f92b8:     	add	sp, sp, #0xf0
1007f92bc:     	ret
1007f92c0:     	ldr	x8, [x20, #0x8]
1007f92c4:     	ldr	x8, [x8, #0x30]
1007f92c8:     	mov	x0, x20
1007f92cc:     	blr	x8
1007f92d0:     	ldr	x8, [x19]
1007f92d4:     	subs	x8, x8, #0x1
1007f92d8:     	str	x8, [x19]
1007f92dc:     	b.ne	0x1007f91fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x528>
1007f92e0:     	ldr	x8, [x19, #0x8]
1007f92e4:     	ldr	x8, [x8, #0x30]
1007f92e8:     	mov	x0, x19
1007f92ec:     	blr	x8
1007f92f0:     	b	0x1007f91fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x528>
1007f92f4:     	ldr	x8, [x0, #0x8]
1007f92f8:     	ldr	x8, [x8, #0x30]
1007f92fc:     	blr	x8
1007f9300:     	ldr	x8, [x24]
1007f9304:     	subs	x8, x8, #0x1
1007f9308:     	str	x8, [x24]
1007f930c:     	b.ne	0x1007f9120 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x44c>
1007f9310:     	b	0x1007f9110 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x43c>
1007f9314:     	ldr	x8, [x27, #0x8]
1007f9318:     	ldr	x8, [x8, #0x30]
1007f931c:     	mov	x0, x27
1007f9320:     	blr	x8
1007f9324:     	cbnz	x26, 0x1007f919c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x4c8>
1007f9328:     	b	0x1007f91ac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x4d8>
1007f932c:     	ldr	x8, [x26, #0x8]
1007f9330:     	ldr	x8, [x8, #0x30]
1007f9334:     	mov	x0, x26
1007f9338:     	blr	x8
1007f933c:     	ldr	x8, [x21]
1007f9340:     	subs	x8, x8, #0x1
1007f9344:     	str	x8, [x21]
1007f9348:     	b.ne	0x1007f91cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x4f8>
1007f934c:     	b	0x1007f91bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x4e8>
1007f9350:     	mov	x27, #0x0               ; =0
1007f9354:     	mov	x25, #0x0               ; =0
1007f9358:     	b	0x1007f93e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x710>
1007f935c:     	ldr	q0, [x22, #0x60]
1007f9360:     	str	q0, [sp, #0x50]
1007f9364:     	ldr	x28, [x22, #0x70]
1007f9368:     	str	x28, [sp, #0x60]
1007f936c:     	stp	xzr, xzr, [x22, #0x68]
1007f9370:     	str	xzr, [x22, #0x60]
1007f9374:     	ldr	x8, [x26]
1007f9378:     	subs	x8, x8, #0x1
1007f937c:     	str	x8, [x26]
1007f9380:     	b.ne	0x1007f9394 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x6c0>
1007f9384:     	ldr	x8, [x26, #0x8]
1007f9388:     	ldr	x8, [x8, #0x30]
1007f938c:     	mov	x0, x26
1007f9390:     	blr	x8
1007f9394:     	mov	x26, #0x0               ; =0
1007f9398:     	mov	x27, #0x0               ; =0
1007f939c:     	mov	x25, #0x0               ; =0
1007f93a0:     	mov	w1, #0x32               ; =50
1007f93a4:     	b	0x1007f900c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x338>
1007f93a8:     	ldr	x8, [x26, #0x8]
1007f93ac:     	ldr	x8, [x8, #0x30]
1007f93b0:     	mov	x0, x26
1007f93b4:     	blr	x8
1007f93b8:     	ldr	x8, [x27]
1007f93bc:     	subs	x8, x8, #0x1
1007f93c0:     	str	x8, [x27]
1007f93c4:     	b.ne	0x1007f8ef4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x220>
1007f93c8:     	ldr	x8, [x27, #0x8]
1007f93cc:     	ldr	x8, [x8, #0x30]
1007f93d0:     	mov	x0, x27
1007f93d4:     	blr	x8
1007f93d8:     	cbnz	x25, 0x1007f8ef8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x224>
1007f93dc:     	mov	x26, #0x0               ; =0
1007f93e0:     	mov	x27, #0x0               ; =0
1007f93e4:     	ldr	q0, [x22, #0x60]
1007f93e8:     	str	q0, [sp, #0x50]
1007f93ec:     	ldr	x28, [x22, #0x70]
1007f93f0:     	str	x28, [sp, #0x60]
1007f93f4:     	stp	xzr, xzr, [x22, #0x68]
1007f93f8:     	str	xzr, [x22, #0x60]
1007f93fc:     	mov	w1, #0x32               ; =50
1007f9400:     	b	0x1007f900c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x338>
1007f9404:     	ldr	x9, [x8, #0x70]
1007f9408:     	cbz	x9, 0x1007f9420 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x74c>
1007f940c:     	ldr	x9, [x9]
1007f9410:     	cbz	x9, 0x1007f9420 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x74c>
1007f9414:     	mov	x0, x23
1007f9418:     	blr	x9
1007f941c:     	b	0x1007f9440 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x76c>
1007f9420:     	ldr	x8, [x8, #0x68]
1007f9424:     	mov	x1, x23
1007f9428:     	cbz	x8, 0x1007f944c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x778>
1007f942c:     	ldr	x8, [x8]
1007f9430:     	mov	x1, x23
1007f9434:     	cbz	x8, 0x1007f944c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x778>
1007f9438:     	mov	x0, x23
1007f943c:     	blr	x8
1007f9440:     	mov	x1, x23
1007f9444:     	cmp	x0, #0x0
1007f9448:     	b.le	0x1007f9524 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x850>
1007f944c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f9450:     	ldr	x2, [x8, #0x670]
1007f9454:     	mov	x0, x22
1007f9458:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f945c:     	mov	x26, x0
1007f9460:     	cbz	x0, 0x1007f9530 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x85c>
1007f9464:     	mov	w8, #0x33               ; =51
1007f9468:     	str	w8, [x24, #0x28]
1007f946c:     	mov	x0, x22
1007f9470:     	mov	x1, x26
1007f9474:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007f9478:     	mov	x27, x0
1007f947c:     	ldr	x8, [x26]
1007f9480:     	subs	x8, x8, #0x1
1007f9484:     	str	x8, [x26]
1007f9488:     	b.ne	0x1007f949c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x7c8>
1007f948c:     	ldr	x8, [x26, #0x8]
1007f9490:     	ldr	x8, [x8, #0x30]
1007f9494:     	mov	x0, x26
1007f9498:     	blr	x8
1007f949c:     	cbz	x27, 0x1007f94fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x828>
1007f94a0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f94a4:     	ldr	x2, [x8, #0x620]
1007f94a8:     	ldr	x3, [x28, #0x18]
1007f94ac:     	mov	x0, x22
1007f94b0:     	mov	x1, x19
1007f94b4:     	bl	0x10240d60c <_BUILTIN_GETATTR>
1007f94b8:     	mov	x26, x0
1007f94bc:     	cbz	x0, 0x1007f9504 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x830>
1007f94c0:     	ldr	x1, [x28, #0x10]
1007f94c4:     	mov	x0, x26
1007f94c8:     	bl	0x10257fa44 <_RICH_COMPARE_EQ_NBOOL_OBJECT_LONG>
1007f94cc:     	cmp	w0, #0x1
1007f94d0:     	b.eq	0x1007f9554 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x880>
1007f94d4:     	cmn	w0, #0x1
1007f94d8:     	b.ne	0x1007f9620 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x94c>
1007f94dc:     	ldr	q0, [x22, #0x60]
1007f94e0:     	str	q0, [sp, #0x50]
1007f94e4:     	ldr	x28, [x22, #0x70]
1007f94e8:     	str	x28, [sp, #0x60]
1007f94ec:     	stp	xzr, xzr, [x22, #0x68]
1007f94f0:     	str	xzr, [x22, #0x60]
1007f94f4:     	mov	w1, #0x36               ; =54
1007f94f8:     	b	0x1007f900c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x338>
1007f94fc:     	mov	x26, #0x0               ; =0
1007f9500:     	b	0x1007f9534 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x860>
1007f9504:     	ldr	q0, [x22, #0x60]
1007f9508:     	str	q0, [sp, #0x50]
1007f950c:     	ldr	x28, [x22, #0x70]
1007f9510:     	str	x28, [sp, #0x60]
1007f9514:     	stp	xzr, xzr, [x22, #0x68]
1007f9518:     	str	xzr, [x22, #0x60]
1007f951c:     	mov	w1, #0x34               ; =52
1007f9520:     	b	0x1007f900c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x338>
1007f9524:     	mov	x1, x25
1007f9528:     	cbz	x0, 0x1007f944c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x778>
1007f952c:     	mov	x26, #0x0               ; =0
1007f9530:     	mov	x27, #0x0               ; =0
1007f9534:     	ldr	q0, [x22, #0x60]
1007f9538:     	str	q0, [sp, #0x50]
1007f953c:     	ldr	x28, [x22, #0x70]
1007f9540:     	str	x28, [sp, #0x60]
1007f9544:     	stp	xzr, xzr, [x22, #0x68]
1007f9548:     	str	xzr, [x22, #0x60]
1007f954c:     	mov	w1, #0x33               ; =51
1007f9550:     	b	0x1007f900c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x338>
1007f9554:     	ldr	x2, [x28, #0x1b8]
1007f9558:     	mov	x0, x22
1007f955c:     	mov	x1, x27
1007f9560:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f9564:     	cbz	x0, 0x1007f97d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xb04>
1007f9568:     	mov	x28, x0
1007f956c:     	mov	w8, #0x37               ; =55
1007f9570:     	str	w8, [x24, #0x28]
1007f9574:     	mov	x0, x22
1007f9578:     	mov	x1, x28
1007f957c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007f9580:     	ldr	x8, [x28]
1007f9584:     	subs	x8, x8, #0x1
1007f9588:     	str	x8, [x28]
1007f958c:     	b.ne	0x1007f95ac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x8d8>
1007f9590:     	ldr	x8, [x28, #0x8]
1007f9594:     	ldr	x8, [x8, #0x30]
1007f9598:     	mov	x9, x28
1007f959c:     	mov	x28, x0
1007f95a0:     	mov	x0, x9
1007f95a4:     	blr	x8
1007f95a8:     	mov	x0, x28
1007f95ac:     	cbz	x0, 0x1007f97d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xb04>
1007f95b0:     	ldr	x8, [x21, #0x10]
1007f95b4:     	str	x0, [x21, #0x10]
1007f95b8:     	cbz	x8, 0x1007f95e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x90c>
1007f95bc:     	ldr	x9, [x8]
1007f95c0:     	subs	x9, x9, #0x1
1007f95c4:     	str	x9, [x8]
1007f95c8:     	b.ne	0x1007f95e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x90c>
1007f95cc:     	ldr	x9, [x8, #0x8]
1007f95d0:     	ldr	x9, [x9, #0x30]
1007f95d4:     	mov	x0, x8
1007f95d8:     	blr	x9
1007f95dc:     	ldr	x0, [x21, #0x10]
1007f95e0:     	adrp	x28, 0x102604000 <__MergedGlobals.83+0x480>
1007f95e4:     	add	x28, x28, #0x678
1007f95e8:     	ldr	x1, [x28]
1007f95ec:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1007f95f0:     	cmp	w0, #0x1
1007f95f4:     	b.eq	0x1007f99a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xcd0>
1007f95f8:     	cmn	w0, #0x1
1007f95fc:     	b.ne	0x1007f9838 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xb64>
1007f9600:     	ldr	q0, [x22, #0x60]
1007f9604:     	str	q0, [sp, #0x50]
1007f9608:     	ldr	x28, [x22, #0x70]
1007f960c:     	str	x28, [sp, #0x60]
1007f9610:     	stp	xzr, xzr, [x22, #0x68]
1007f9614:     	str	xzr, [x22, #0x60]
1007f9618:     	mov	w1, #0x38               ; =56
1007f961c:     	b	0x1007f900c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x338>
1007f9620:     	ldr	x2, [x28, #0x1b8]
1007f9624:     	mov	x0, x22
1007f9628:     	mov	x1, x27
1007f962c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007f9630:     	cbz	x0, 0x1007f97f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xb24>
1007f9634:     	mov	x28, x0
1007f9638:     	mov	w8, #0x46               ; =70
1007f963c:     	str	w8, [x24, #0x28]
1007f9640:     	mov	x0, x22
1007f9644:     	mov	x1, x28
1007f9648:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007f964c:     	mov	x9, x0
1007f9650:     	ldr	x8, [x28]
1007f9654:     	subs	x8, x8, #0x1
1007f9658:     	str	x8, [x28]
1007f965c:     	b.ne	0x1007f9678 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x9a4>
1007f9660:     	ldr	x8, [x28, #0x8]
1007f9664:     	ldr	x8, [x8, #0x30]
1007f9668:     	mov	x0, x28
1007f966c:     	mov	x28, x9
1007f9670:     	blr	x8
1007f9674:     	mov	x9, x28
1007f9678:     	cbz	x9, 0x1007f97f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xb24>
1007f967c:     	ldr	x0, [x21, #0x10]
1007f9680:     	str	x9, [x21, #0x10]
1007f9684:     	cbz	x0, 0x1007f96a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x9d0>
1007f9688:     	ldr	x8, [x0]
1007f968c:     	subs	x8, x8, #0x1
1007f9690:     	str	x8, [x0]
1007f9694:     	b.ne	0x1007f96a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x9d0>
1007f9698:     	ldr	x8, [x0, #0x8]
1007f969c:     	ldr	x8, [x8, #0x30]
1007f96a0:     	blr	x8
1007f96a4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f96a8:     	ldr	x0, [x8, #0x6c8]
1007f96ac:     	bl	0x1007f9b64 <_MAKE_ITERATOR_INFALLIBLE>
1007f96b0:     	str	x0, [sp, #0x48]
1007f96b4:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
1007f96b8:     	stp	x0, x21, [sp, #0x70]
1007f96bc:     	ldr	x8, [x21]
1007f96c0:     	add	x8, x8, #0x1
1007f96c4:     	str	x8, [x21]
1007f96c8:     	add	x0, sp, #0x70
1007f96cc:     	bl	0x1007f9c48 <_MAKE_GENERATOR_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status$$$genexpr__1_genexpr>
1007f96d0:     	mov	x28, x0
1007f96d4:     	ldr	x0, [sp, #0x48]
1007f96d8:     	ldr	x8, [x0]
1007f96dc:     	subs	x8, x8, #0x1
1007f96e0:     	str	x8, [x0]
1007f96e4:     	b.ne	0x1007f96f4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xa20>
1007f96e8:     	ldr	x8, [x0, #0x8]
1007f96ec:     	ldr	x8, [x8, #0x30]
1007f96f0:     	blr	x8
1007f96f4:     	mov	x0, x22
1007f96f8:     	mov	x1, x28
1007f96fc:     	bl	0x10256facc <_BUILTIN_ANY>
1007f9700:     	mov	x9, x0
1007f9704:     	ldr	x8, [x28]
1007f9708:     	subs	x8, x8, #0x1
1007f970c:     	str	x8, [x28]
1007f9710:     	b.ne	0x1007f972c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xa58>
1007f9714:     	ldr	x8, [x28, #0x8]
1007f9718:     	ldr	x8, [x8, #0x30]
1007f971c:     	mov	x0, x28
1007f9720:     	mov	x28, x9
1007f9724:     	blr	x8
1007f9728:     	mov	x9, x28
1007f972c:     	cbz	x9, 0x1007f9818 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xb44>
1007f9730:     	mov	x0, x9
1007f9734:     	mov	x28, x9
1007f9738:     	bl	0x1007f8bb4 <_CHECK_IF_TRUE>
1007f973c:     	ldr	x8, [x28]
1007f9740:     	subs	x8, x8, #0x1
1007f9744:     	str	x8, [x28]
1007f9748:     	b.ne	0x1007f9768 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xa94>
1007f974c:     	mov	x9, x28
1007f9750:     	ldr	x8, [x28, #0x8]
1007f9754:     	ldr	x8, [x8, #0x30]
1007f9758:     	mov	x28, x0
1007f975c:     	mov	x0, x9
1007f9760:     	blr	x8
1007f9764:     	mov	x0, x28
1007f9768:     	cmp	w0, #0x1
1007f976c:     	b.ne	0x1007f98a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xbcc>
1007f9770:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f9774:     	add	x8, x8, #0x6b0
1007f9778:     	ldr	x24, [x8]
1007f977c:     	mov	w0, #0x3                ; =3
1007f9780:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007f9784:     	mov	x28, x0
1007f9788:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f978c:     	ldr	x2, [x2, #0x380]
1007f9790:     	mov	x1, x24
1007f9794:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007f9798:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f979c:     	add	x8, x8, #0x6b0
1007f97a0:     	ldr	x1, [x8, #0x8]
1007f97a4:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f97a8:     	ldr	x2, [x2, #0x388]
1007f97ac:     	mov	x0, x28
1007f97b0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007f97b4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f97b8:     	add	x8, x8, #0x6b0
1007f97bc:     	ldr	x1, [x8, #0x10]
1007f97c0:     	str	x28, [sp, #0x48]
1007f97c4:     	mov	x0, x28
1007f97c8:     	mov	x2, x27
1007f97cc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007f97d0:     	mov	x24, #0x0               ; =0
1007f97d4:     	b	0x1007f9a14 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xd40>
1007f97d8:     	ldr	q0, [x22, #0x60]
1007f97dc:     	str	q0, [sp, #0x50]
1007f97e0:     	ldr	x28, [x22, #0x70]
1007f97e4:     	str	x28, [sp, #0x60]
1007f97e8:     	stp	xzr, xzr, [x22, #0x68]
1007f97ec:     	str	xzr, [x22, #0x60]
1007f97f0:     	mov	w1, #0x37               ; =55
1007f97f4:     	b	0x1007f900c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x338>
1007f97f8:     	ldr	q0, [x22, #0x60]
1007f97fc:     	str	q0, [sp, #0x50]
1007f9800:     	ldr	x28, [x22, #0x70]
1007f9804:     	str	x28, [sp, #0x60]
1007f9808:     	stp	xzr, xzr, [x22, #0x68]
1007f980c:     	str	xzr, [x22, #0x60]
1007f9810:     	mov	w1, #0x46               ; =70
1007f9814:     	b	0x1007f900c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x338>
1007f9818:     	ldr	q0, [x22, #0x60]
1007f981c:     	str	q0, [sp, #0x50]
1007f9820:     	ldr	x28, [x22, #0x70]
1007f9824:     	str	x28, [sp, #0x60]
1007f9828:     	stp	xzr, xzr, [x22, #0x68]
1007f982c:     	str	xzr, [x22, #0x60]
1007f9830:     	mov	w1, #0x47               ; =71
1007f9834:     	b	0x1007f900c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x338>
1007f9838:     	adrp	x28, 0x102604000 <__MergedGlobals.83+0x480>
1007f983c:     	add	x28, x28, #0x680
1007f9840:     	ldr	x1, [x28], #0x10
1007f9844:     	ldr	x0, [x21, #0x10]
1007f9848:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1007f984c:     	cmp	w0, #0x1
1007f9850:     	b.eq	0x1007f99a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xcd0>
1007f9854:     	cmn	w0, #0x1
1007f9858:     	b.eq	0x1007f9880 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xbac>
1007f985c:     	adrp	x28, 0x102604000 <__MergedGlobals.83+0x480>
1007f9860:     	add	x28, x28, #0x688
1007f9864:     	ldr	x1, [x28], #0x8
1007f9868:     	ldr	x0, [x21, #0x10]
1007f986c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1007f9870:     	cmp	w0, #0x1
1007f9874:     	b.eq	0x1007f99a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xcd0>
1007f9878:     	cmn	w0, #0x1
1007f987c:     	b.ne	0x1007f9958 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xc84>
1007f9880:     	ldr	q0, [x22, #0x60]
1007f9884:     	str	q0, [sp, #0x50]
1007f9888:     	ldr	x28, [x22, #0x70]
1007f988c:     	str	x28, [sp, #0x60]
1007f9890:     	stp	xzr, xzr, [x22, #0x68]
1007f9894:     	str	xzr, [x22, #0x60]
1007f9898:     	mov	w1, #0x3a               ; =58
1007f989c:     	b	0x1007f900c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x338>
1007f98a0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f98a4:     	add	x8, x8, #0x628
1007f98a8:     	ldr	x9, [x8, #0xa8]
1007f98ac:     	mov	w28, #0x50              ; =80
1007f98b0:     	str	w28, [x24, #0x28]
1007f98b4:     	stp	x9, x27, [sp, #0x70]
1007f98b8:     	ldr	x2, [x8]
1007f98bc:     	add	x3, sp, #0x70
1007f98c0:     	mov	x0, x22
1007f98c4:     	mov	x1, x20
1007f98c8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007f98cc:     	cbz	x0, 0x1007f9938 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xc64>
1007f98d0:     	mov	x9, x0
1007f98d4:     	str	w28, [x24, #0x28]
1007f98d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f98dc:     	ldr	x8, [x8, #0x1e8]
1007f98e0:     	ldr	x1, [x8]
1007f98e4:     	mov	x0, x22
1007f98e8:     	mov	x28, x9
1007f98ec:     	mov	x2, x9
1007f98f0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007f98f4:     	mov	x9, x28
1007f98f8:     	mov	x28, x0
1007f98fc:     	ldr	x8, [x9]
1007f9900:     	subs	x8, x8, #0x1
1007f9904:     	str	x8, [x9]
1007f9908:     	b.ne	0x1007f991c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xc48>
1007f990c:     	ldr	x8, [x9, #0x8]
1007f9910:     	ldr	x8, [x8, #0x30]
1007f9914:     	mov	x0, x9
1007f9918:     	blr	x8
1007f991c:     	str	x28, [sp, #0x50]
1007f9920:     	add	x1, sp, #0x50
1007f9924:     	mov	x0, x22
1007f9928:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007f992c:     	mov	w1, #0x50               ; =80
1007f9930:     	ldr	x28, [sp, #0x60]
1007f9934:     	b	0x1007f900c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x338>
1007f9938:     	ldr	q0, [x22, #0x60]
1007f993c:     	str	q0, [sp, #0x50]
1007f9940:     	ldr	x28, [x22, #0x70]
1007f9944:     	str	x28, [sp, #0x60]
1007f9948:     	stp	xzr, xzr, [x22, #0x68]
1007f994c:     	str	xzr, [x22, #0x60]
1007f9950:     	mov	w1, #0x50               ; =80
1007f9954:     	b	0x1007f900c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x338>
1007f9958:     	adrp	x28, 0x102604000 <__MergedGlobals.83+0x480>
1007f995c:     	add	x28, x28, #0x698
1007f9960:     	ldr	x1, [x28], #0x8
1007f9964:     	ldr	x0, [x21, #0x10]
1007f9968:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1007f996c:     	cmp	w0, #0x1
1007f9970:     	b.eq	0x1007f99a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xcd0>
1007f9974:     	cmn	w0, #0x1
1007f9978:     	b.ne	0x1007f999c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xcc8>
1007f997c:     	ldr	q0, [x22, #0x60]
1007f9980:     	str	q0, [sp, #0x50]
1007f9984:     	ldr	x28, [x22, #0x70]
1007f9988:     	str	x28, [sp, #0x60]
1007f998c:     	stp	xzr, xzr, [x22, #0x68]
1007f9990:     	str	xzr, [x22, #0x60]
1007f9994:     	mov	w1, #0x3c               ; =60
1007f9998:     	b	0x1007f900c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x338>
1007f999c:     	adrp	x28, 0x102604000 <__MergedGlobals.83+0x480>
1007f99a0:     	add	x28, x28, #0x6a8
1007f99a4:     	ldr	x24, [x28]
1007f99a8:     	ldr	x8, [x24]
1007f99ac:     	add	x8, x8, #0x1
1007f99b0:     	str	x8, [x24]
1007f99b4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f99b8:     	add	x8, x8, #0x6b0
1007f99bc:     	ldr	x8, [x8]
1007f99c0:     	str	x8, [sp, #0x48]
1007f99c4:     	mov	w0, #0x3                ; =3
1007f99c8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007f99cc:     	mov	x28, x0
1007f99d0:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007f99d4:     	ldr	x2, [x2, #0x3a0]
1007f99d8:     	ldr	x1, [sp, #0x48]
1007f99dc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007f99e0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f99e4:     	add	x8, x8, #0x6b0
1007f99e8:     	ldr	x1, [x8, #0x8]
1007f99ec:     	mov	x0, x28
1007f99f0:     	mov	x2, x24
1007f99f4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007f99f8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007f99fc:     	add	x8, x8, #0x6b0
1007f9a00:     	ldr	x1, [x8, #0x10]
1007f9a04:     	str	x28, [sp, #0x48]
1007f9a08:     	mov	x0, x28
1007f9a0c:     	mov	x2, x27
1007f9a10:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007f9a14:     	ldr	x0, [x22, #0x38]
1007f9a18:     	bl	0x1007f76b4 <_popFrameStack>
1007f9a1c:     	ldr	x8, [x23]
1007f9a20:     	subs	x8, x8, #0x1
1007f9a24:     	str	x8, [x23]
1007f9a28:     	b.eq	0x1007f9a74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xda0>
1007f9a2c:     	ldr	x8, [x25]
1007f9a30:     	subs	x8, x8, #0x1
1007f9a34:     	str	x8, [x25]
1007f9a38:     	b.eq	0x1007f9a94 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xdc0>
1007f9a3c:     	ldr	x8, [x27]
1007f9a40:     	subs	x8, x8, #0x1
1007f9a44:     	str	x8, [x27]
1007f9a48:     	b.eq	0x1007f9ab4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xde0>
1007f9a4c:     	ldr	x8, [x26]
1007f9a50:     	subs	x8, x8, #0x1
1007f9a54:     	str	x8, [x26]
1007f9a58:     	b.eq	0x1007f9ad4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xe00>
1007f9a5c:     	ldr	x8, [x21]
1007f9a60:     	subs	x8, x8, #0x1
1007f9a64:     	str	x8, [x21]
1007f9a68:     	b.eq	0x1007f9af4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xe20>
1007f9a6c:     	cbnz	x24, 0x1007f9b08 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xe34>
1007f9a70:     	b	0x1007f9b28 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xe54>
1007f9a74:     	ldr	x8, [x23, #0x8]
1007f9a78:     	ldr	x8, [x8, #0x30]
1007f9a7c:     	mov	x0, x23
1007f9a80:     	blr	x8
1007f9a84:     	ldr	x8, [x25]
1007f9a88:     	subs	x8, x8, #0x1
1007f9a8c:     	str	x8, [x25]
1007f9a90:     	b.ne	0x1007f9a3c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xd68>
1007f9a94:     	ldr	x8, [x25, #0x8]
1007f9a98:     	ldr	x8, [x8, #0x30]
1007f9a9c:     	mov	x0, x25
1007f9aa0:     	blr	x8
1007f9aa4:     	ldr	x8, [x27]
1007f9aa8:     	subs	x8, x8, #0x1
1007f9aac:     	str	x8, [x27]
1007f9ab0:     	b.ne	0x1007f9a4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xd78>
1007f9ab4:     	ldr	x8, [x27, #0x8]
1007f9ab8:     	ldr	x8, [x8, #0x30]
1007f9abc:     	mov	x0, x27
1007f9ac0:     	blr	x8
1007f9ac4:     	ldr	x8, [x26]
1007f9ac8:     	subs	x8, x8, #0x1
1007f9acc:     	str	x8, [x26]
1007f9ad0:     	b.ne	0x1007f9a5c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xd88>
1007f9ad4:     	ldr	x8, [x26, #0x8]
1007f9ad8:     	ldr	x8, [x8, #0x30]
1007f9adc:     	mov	x0, x26
1007f9ae0:     	blr	x8
1007f9ae4:     	ldr	x8, [x21]
1007f9ae8:     	subs	x8, x8, #0x1
1007f9aec:     	str	x8, [x21]
1007f9af0:     	b.ne	0x1007f9a6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xd98>
1007f9af4:     	ldr	x8, [x21, #0x8]
1007f9af8:     	ldr	x8, [x8, #0x30]
1007f9afc:     	mov	x0, x21
1007f9b00:     	blr	x8
1007f9b04:     	cbz	x24, 0x1007f9b28 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xe54>
1007f9b08:     	ldr	x8, [x24]
1007f9b0c:     	subs	x8, x8, #0x1
1007f9b10:     	str	x8, [x24]
1007f9b14:     	b.ne	0x1007f9b28 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xe54>
1007f9b18:     	ldr	x8, [x24, #0x8]
1007f9b1c:     	ldr	x8, [x8, #0x30]
1007f9b20:     	mov	x0, x24
1007f9b24:     	blr	x8
1007f9b28:     	ldr	x8, [x20]
1007f9b2c:     	subs	x8, x8, #0x1
1007f9b30:     	str	x8, [x20]
1007f9b34:     	b.ne	0x1007f9b48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0xe74>
1007f9b38:     	ldr	x8, [x20, #0x8]
1007f9b3c:     	ldr	x8, [x8, #0x30]
1007f9b40:     	mov	x0, x20
1007f9b44:     	blr	x8
1007f9b48:     	ldr	x8, [x19]
1007f9b4c:     	subs	x8, x8, #0x1
1007f9b50:     	str	x8, [x19]
1007f9b54:     	ldr	x0, [sp, #0x48]
1007f9b58:     	b.ne	0x1007f9288 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x5b4>
1007f9b5c:     	b	0x1007f9270 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__4_parse_status+0x59c>
1007f9b60:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001007fa928 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__5_login_args>:
1007fa928:     	stp	x20, x19, [sp, #-0x20]!
1007fa92c:     	stp	x29, x30, [sp, #0x10]
1007fa930:     	add	x29, sp, #0x10
1007fa934:     	ldr	x19, [x2]
1007fa938:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fa93c:     	ldr	x1, [x8, #0x660]
1007fa940:     	bl	0x1024129d4 <_MAKE_LIST1>
1007fa944:     	ldr	x8, [x19]
1007fa948:     	subs	x8, x8, #0x1
1007fa94c:     	str	x8, [x19]
1007fa950:     	b.eq	0x1007fa960 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__5_login_args+0x38>
1007fa954:     	ldp	x29, x30, [sp, #0x10]
1007fa958:     	ldp	x20, x19, [sp], #0x20
1007fa95c:     	ret
1007fa960:     	ldr	x8, [x19, #0x8]
1007fa964:     	ldr	x8, [x8, #0x30]
1007fa968:     	mov	x20, x0
1007fa96c:     	mov	x0, x19
1007fa970:     	blr	x8
1007fa974:     	mov	x0, x20
1007fa978:     	ldp	x29, x30, [sp, #0x10]
1007fa97c:     	ldp	x20, x19, [sp], #0x20
1007fa980:     	ret

00000001007fa984 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__6_logout_args>:
1007fa984:     	stp	x20, x19, [sp, #-0x20]!
1007fa988:     	stp	x29, x30, [sp, #0x10]
1007fa98c:     	add	x29, sp, #0x10
1007fa990:     	ldr	x19, [x2]
1007fa994:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fa998:     	ldr	x1, [x8, #0x6f0]
1007fa99c:     	bl	0x1024129d4 <_MAKE_LIST1>
1007fa9a0:     	ldr	x8, [x19]
1007fa9a4:     	subs	x8, x8, #0x1
1007fa9a8:     	str	x8, [x19]
1007fa9ac:     	b.eq	0x1007fa9bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__6_logout_args+0x38>
1007fa9b0:     	ldp	x29, x30, [sp, #0x10]
1007fa9b4:     	ldp	x20, x19, [sp], #0x20
1007fa9b8:     	ret
1007fa9bc:     	ldr	x8, [x19, #0x8]
1007fa9c0:     	ldr	x8, [x8, #0x30]
1007fa9c4:     	mov	x20, x0
1007fa9c8:     	mov	x0, x19
1007fa9cc:     	blr	x8
1007fa9d0:     	mov	x0, x20
1007fa9d4:     	ldp	x29, x30, [sp, #0x10]
1007fa9d8:     	ldp	x20, x19, [sp], #0x20
1007fa9dc:     	ret

00000001007fa9e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args>:
1007fa9e0:     	sub	sp, sp, #0x140
1007fa9e4:     	stp	x28, x27, [sp, #0xe0]
1007fa9e8:     	stp	x26, x25, [sp, #0xf0]
1007fa9ec:     	stp	x24, x23, [sp, #0x100]
1007fa9f0:     	stp	x22, x21, [sp, #0x110]
1007fa9f4:     	stp	x20, x19, [sp, #0x120]
1007fa9f8:     	stp	x29, x30, [sp, #0x130]
1007fa9fc:     	add	x29, sp, #0x130
1007faa00:     	mov	x24, x0
1007faa04:     	ldp	x23, x25, [x2]
1007faa08:     	ldp	x22, x21, [x2, #0x10]
1007faa0c:     	ldr	x20, [x2, #0x20]
1007faa10:     	stp	xzr, xzr, [x29, #-0x70]
1007faa14:     	stur	xzr, [x29, #-0x60]
1007faa18:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007faa1c:     	ldr	x28, [x8, #0x578]
1007faa20:     	cbz	x28, 0x1007faa60 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x80>
1007faa24:     	ldr	x8, [x28]
1007faa28:     	cmp	x8, #0x2
1007faa2c:     	b.lt	0x1007faa3c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x5c>
1007faa30:     	sub	x8, x8, #0x1
1007faa34:     	str	x8, [x28]
1007faa38:     	b	0x1007faa60 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x80>
1007faa3c:     	ldr	x9, [x28, #0x10]
1007faa40:     	cbz	x9, 0x1007faa88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xa8>
1007faa44:     	subs	x8, x8, #0x1
1007faa48:     	str	x8, [x28]
1007faa4c:     	b.ne	0x1007faa60 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x80>
1007faa50:     	ldr	x8, [x28, #0x8]
1007faa54:     	ldr	x8, [x8, #0x30]
1007faa58:     	mov	x0, x28
1007faa5c:     	blr	x8
1007faa60:     	adrp	x19, 0x102604000 <__MergedGlobals.83+0x480>
1007faa64:     	add	x19, x19, #0x4c8
1007faa68:     	ldr	x1, [x19]
1007faa6c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007faa70:     	ldr	x2, [x8, #0xad0]
1007faa74:     	mov	x0, x24
1007faa78:     	mov	w3, #0x50               ; =80
1007faa7c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007faa80:     	mov	x28, x0
1007faa84:     	str	x0, [x19, #0xb0]
1007faa88:     	ldr	x9, [x24, #0x38]
1007faa8c:     	add	x10, x28, #0x58
1007faa90:     	ldr	x8, [x9, #0x8]
1007faa94:     	str	x8, [x28, #0x88]
1007faa98:     	str	x10, [x9, #0x8]
1007faa9c:     	cbz	x8, 0x1007faae8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x108>
1007faaa0:     	ldrb	w9, [x8, #0x45]
1007faaa4:     	cmp	w9, #0x1
1007faaa8:     	b.eq	0x1007faac8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xe8>
1007faaac:     	ldr	x9, [x8, #0x38]
1007faab0:     	ldr	x10, [x8, #0x20]
1007faab4:     	ldrsw	x11, [x10, #0xa8]
1007faab8:     	add	x10, x10, x11, lsl #1
1007faabc:     	add	x10, x10, #0xb8
1007faac0:     	cmp	x9, x10
1007faac4:     	b.lo	0x1007faae8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x108>
1007faac8:     	ldr	x9, [x28, #0x80]
1007faacc:     	cbz	x9, 0x1007faae8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x108>
1007faad0:     	ldr	x8, [x8, #0x28]
1007faad4:     	str	x8, [x9, #0x10]
1007faad8:     	cbz	x8, 0x1007faae8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x108>
1007faadc:     	ldr	x9, [x8]
1007faae0:     	add	x9, x9, #0x1
1007faae4:     	str	x9, [x8]
1007faae8:     	stp	x20, x25, [sp, #0x60]
1007faaec:     	str	wzr, [x28, #0x40]
1007faaf0:     	ldr	x8, [x28]
1007faaf4:     	add	x8, x8, #0x1
1007faaf8:     	str	x8, [x28]
1007faafc:     	mov	w8, #0x60               ; =96
1007fab00:     	str	w8, [x28, #0x28]
1007fab04:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fab08:     	ldr	x2, [x8, #0x6f8]
1007fab0c:     	mov	x0, x24
1007fab10:     	mov	x1, x23
1007fab14:     	mov	x3, x25
1007fab18:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007fab1c:     	mov	x27, x0
1007fab20:     	stp	x22, x21, [sp, #0x70]
1007fab24:     	cbz	x0, 0x1007fabc8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x1e8>
1007fab28:     	mov	w8, #0x61               ; =97
1007fab2c:     	str	w8, [x28, #0x28]
1007fab30:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fab34:     	ldr	x2, [x8, #0x700]
1007fab38:     	mov	x0, x24
1007fab3c:     	mov	x1, x23
1007fab40:     	mov	x3, x22
1007fab44:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007fab48:     	mov	x26, x0
1007fab4c:     	cbz	x0, 0x1007fabf8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x218>
1007fab50:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fab54:     	add	x8, x8, #0x708
1007fab58:     	ldp	x1, x2, [x8]
1007fab5c:     	ldr	x3, [x8, #0x10]
1007fab60:     	mov	x0, x24
1007fab64:     	bl	0x102412c0c <_MAKE_LIST3>
1007fab68:     	mov	x25, x0
1007fab6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fab70:     	ldr	x8, [x8, #0x3a0]
1007fab74:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fab78:     	ldr	x22, [x22, #0x380]
1007fab7c:     	cmp	x27, x8
1007fab80:     	b.eq	0x1007fac68 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x288>
1007fab84:     	cmp	x27, x22
1007fab88:     	b.eq	0x1007fad3c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x35c>
1007fab8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fab90:     	ldr	x8, [x8, #0x388]
1007fab94:     	cmp	x27, x8
1007fab98:     	b.eq	0x1007fad3c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x35c>
1007fab9c:     	ldr	x8, [x27, #0x8]
1007faba0:     	ldr	x9, [x8, #0x60]
1007faba4:     	cbz	x9, 0x1007fac24 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x244>
1007faba8:     	ldr	x9, [x9, #0x48]
1007fabac:     	cbz	x9, 0x1007fac24 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x244>
1007fabb0:     	mov	x0, x27
1007fabb4:     	blr	x9
1007fabb8:     	sxtw	x0, w0
1007fabbc:     	cmp	x0, #0x0
1007fabc0:     	b.gt	0x1007fac68 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x288>
1007fabc4:     	b	0x1007fad10 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x330>
1007fabc8:     	mov	x20, #0x0               ; =0
1007fabcc:     	mov	x19, #0x0               ; =0
1007fabd0:     	mov	x25, #0x0               ; =0
1007fabd4:     	mov	x26, #0x0               ; =0
1007fabd8:     	ldr	q0, [x24, #0x60]
1007fabdc:     	stur	q0, [x29, #-0x70]
1007fabe0:     	ldr	x8, [x24, #0x70]
1007fabe4:     	stur	x8, [x29, #-0x60]
1007fabe8:     	stp	xzr, xzr, [x24, #0x68]
1007fabec:     	str	xzr, [x24, #0x60]
1007fabf0:     	mov	w21, #0x60              ; =96
1007fabf4:     	b	0x1007fb0a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6c8>
1007fabf8:     	mov	x20, #0x0               ; =0
1007fabfc:     	mov	x19, #0x0               ; =0
1007fac00:     	mov	x25, #0x0               ; =0
1007fac04:     	ldr	q0, [x24, #0x60]
1007fac08:     	stur	q0, [x29, #-0x70]
1007fac0c:     	ldr	x8, [x24, #0x70]
1007fac10:     	stur	x8, [x29, #-0x60]
1007fac14:     	stp	xzr, xzr, [x24, #0x68]
1007fac18:     	str	xzr, [x24, #0x60]
1007fac1c:     	mov	w21, #0x61              ; =97
1007fac20:     	b	0x1007fb0a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6c8>
1007fac24:     	ldr	x9, [x8, #0x70]
1007fac28:     	cbz	x9, 0x1007fac48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x268>
1007fac2c:     	ldr	x9, [x9]
1007fac30:     	cbz	x9, 0x1007fac48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x268>
1007fac34:     	mov	x0, x27
1007fac38:     	blr	x9
1007fac3c:     	cmp	x0, #0x0
1007fac40:     	b.gt	0x1007fac68 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x288>
1007fac44:     	b	0x1007fad10 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x330>
1007fac48:     	ldr	x8, [x8, #0x68]
1007fac4c:     	cbz	x8, 0x1007fac68 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x288>
1007fac50:     	ldr	x8, [x8]
1007fac54:     	cbz	x8, 0x1007fac68 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x288>
1007fac58:     	mov	x0, x27
1007fac5c:     	blr	x8
1007fac60:     	cmp	x0, #0x0
1007fac64:     	b.le	0x1007fad10 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x330>
1007fac68:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fac6c:     	ldr	x19, [x8, #0x720]
1007fac70:     	mov	x0, x24
1007fac74:     	mov	w1, #0x2                ; =2
1007fac78:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1007fac7c:     	mov	x20, x0
1007fac80:     	ldr	x8, [x19]
1007fac84:     	add	x8, x8, #0x1
1007fac88:     	str	x8, [x19]
1007fac8c:     	ldr	x8, [x0, #0x18]
1007fac90:     	str	x19, [x8]
1007fac94:     	ldr	x8, [x27]
1007fac98:     	add	x8, x8, #0x1
1007fac9c:     	str	x8, [x27]
1007faca0:     	ldr	x8, [x0, #0x18]
1007faca4:     	str	x27, [x8, #0x8]
1007faca8:     	mov	x0, x24
1007facac:     	mov	x1, x25
1007facb0:     	mov	x2, x20
1007facb4:     	bl	0x1024117d4 <_LIST_EXTEND_FROM_ITERABLE>
1007facb8:     	mov	x19, x0
1007facbc:     	ldr	x8, [x20]
1007facc0:     	subs	x8, x8, #0x1
1007facc4:     	str	x8, [x20]
1007facc8:     	b.eq	0x1007facd4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x2f4>
1007faccc:     	tbz	w19, #0x0, 0x1007face8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x308>
1007facd0:     	b	0x1007fad3c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x35c>
1007facd4:     	ldr	x8, [x20, #0x8]
1007facd8:     	ldr	x8, [x8, #0x30]
1007facdc:     	mov	x0, x20
1007face0:     	blr	x8
1007face4:     	tbnz	w19, #0x0, 0x1007fad3c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x35c>
1007face8:     	mov	x20, #0x0               ; =0
1007facec:     	mov	x19, #0x0               ; =0
1007facf0:     	ldr	q0, [x24, #0x60]
1007facf4:     	stur	q0, [x29, #-0x70]
1007facf8:     	ldr	x8, [x24, #0x70]
1007facfc:     	stur	x8, [x29, #-0x60]
1007fad00:     	stp	xzr, xzr, [x24, #0x68]
1007fad04:     	str	xzr, [x24, #0x60]
1007fad08:     	mov	w21, #0x68              ; =104
1007fad0c:     	b	0x1007fb0a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6c8>
1007fad10:     	cbz	x0, 0x1007fad3c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x35c>
1007fad14:     	mov	x20, #0x0               ; =0
1007fad18:     	mov	x19, #0x0               ; =0
1007fad1c:     	ldr	q0, [x24, #0x60]
1007fad20:     	stur	q0, [x29, #-0x70]
1007fad24:     	ldr	x8, [x24, #0x70]
1007fad28:     	stur	x8, [x29, #-0x60]
1007fad2c:     	stp	xzr, xzr, [x24, #0x68]
1007fad30:     	str	xzr, [x24, #0x60]
1007fad34:     	mov	w21, #0x67              ; =103
1007fad38:     	b	0x1007fb0a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6c8>
1007fad3c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fad40:     	ldr	x8, [x8, #0x3a0]
1007fad44:     	cmp	x26, x8
1007fad48:     	b.eq	0x1007fadc4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x3e4>
1007fad4c:     	cmp	x26, x22
1007fad50:     	b.eq	0x1007faf8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x5ac>
1007fad54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fad58:     	ldr	x8, [x8, #0x388]
1007fad5c:     	cmp	x26, x8
1007fad60:     	b.eq	0x1007faf8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x5ac>
1007fad64:     	ldr	x8, [x26, #0x8]
1007fad68:     	ldr	x9, [x8, #0x60]
1007fad6c:     	cbz	x9, 0x1007fad88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x3a8>
1007fad70:     	ldr	x9, [x9, #0x48]
1007fad74:     	cbz	x9, 0x1007fad88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x3a8>
1007fad78:     	mov	x0, x26
1007fad7c:     	blr	x9
1007fad80:     	sxtw	x0, w0
1007fad84:     	b	0x1007fadbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x3dc>
1007fad88:     	ldr	x9, [x8, #0x70]
1007fad8c:     	cbz	x9, 0x1007fada4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x3c4>
1007fad90:     	ldr	x9, [x9]
1007fad94:     	cbz	x9, 0x1007fada4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x3c4>
1007fad98:     	mov	x0, x26
1007fad9c:     	blr	x9
1007fada0:     	b	0x1007fadbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x3dc>
1007fada4:     	ldr	x8, [x8, #0x68]
1007fada8:     	cbz	x8, 0x1007fadc4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x3e4>
1007fadac:     	ldr	x8, [x8]
1007fadb0:     	cbz	x8, 0x1007fadc4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x3e4>
1007fadb4:     	mov	x0, x26
1007fadb8:     	blr	x8
1007fadbc:     	cmp	x0, #0x0
1007fadc0:     	b.le	0x1007faf60 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x580>
1007fadc4:     	adrp	x20, 0x102604000 <__MergedGlobals.83+0x480>
1007fadc8:     	add	x20, x20, #0x728
1007fadcc:     	ldr	x21, [x20]
1007fadd0:     	mov	x0, x24
1007fadd4:     	mov	w1, #0x2                ; =2
1007fadd8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1007faddc:     	mov	x19, x0
1007fade0:     	ldr	x8, [x21]
1007fade4:     	add	x8, x8, #0x1
1007fade8:     	str	x8, [x21]
1007fadec:     	ldr	x8, [x0, #0x18]
1007fadf0:     	str	x21, [x8]
1007fadf4:     	ldr	x21, [x20, #0x8]
1007fadf8:     	mov	x0, x24
1007fadfc:     	mov	w1, #0x3                ; =3
1007fae00:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007fae04:     	mov	x20, x0
1007fae08:     	ldr	x8, [x21]
1007fae0c:     	add	x8, x8, #0x1
1007fae10:     	str	x8, [x21]
1007fae14:     	str	x21, [x0, #0x18]
1007fae18:     	adrp	x21, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fae1c:     	add	x21, x21, #0xf78
1007fae20:     	ldr	x2, [x21, #0x48]
1007fae24:     	mov	x0, x24
1007fae28:     	mov	x1, x26
1007fae2c:     	bl	0x10241882c <_BUILTIN_FORMAT>
1007fae30:     	cbz	x0, 0x1007faeb8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x4d8>
1007fae34:     	str	x0, [x20, #0x20]
1007fae38:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fae3c:     	ldr	x8, [x8, #0x738]
1007fae40:     	ldr	x9, [x8]
1007fae44:     	add	x9, x9, #0x1
1007fae48:     	str	x9, [x8]
1007fae4c:     	str	x8, [x20, #0x28]
1007fae50:     	ldr	x0, [x21, #0x48]
1007fae54:     	mov	x1, x20
1007fae58:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
1007fae5c:     	mov	x21, x0
1007fae60:     	ldr	x8, [x20]
1007fae64:     	subs	x8, x8, #0x1
1007fae68:     	str	x8, [x20]
1007fae6c:     	b.ne	0x1007fae80 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x4a0>
1007fae70:     	ldr	x8, [x20, #0x8]
1007fae74:     	ldr	x8, [x8, #0x30]
1007fae78:     	mov	x0, x20
1007fae7c:     	blr	x8
1007fae80:     	ldr	x8, [x19, #0x18]
1007fae84:     	str	x21, [x8, #0x8]
1007fae88:     	mov	x0, x24
1007fae8c:     	mov	x1, x25
1007fae90:     	mov	x2, x19
1007fae94:     	bl	0x1024117d4 <_LIST_EXTEND_FROM_ITERABLE>
1007fae98:     	mov	x20, x0
1007fae9c:     	ldr	x8, [x19]
1007faea0:     	subs	x8, x8, #0x1
1007faea4:     	str	x8, [x19]
1007faea8:     	b.eq	0x1007faf20 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x540>
1007faeac:     	ldr	x21, [sp, #0x78]
1007faeb0:     	tbz	w20, #0x0, 0x1007faf38 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x558>
1007faeb4:     	b	0x1007faf8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x5ac>
1007faeb8:     	ldr	q0, [x24, #0x60]
1007faebc:     	stur	q0, [x29, #-0x70]
1007faec0:     	ldr	x8, [x24, #0x70]
1007faec4:     	stur	x8, [x29, #-0x60]
1007faec8:     	stp	xzr, xzr, [x24, #0x68]
1007faecc:     	str	xzr, [x24, #0x60]
1007faed0:     	ldr	x8, [x20]
1007faed4:     	subs	x8, x8, #0x1
1007faed8:     	str	x8, [x20]
1007faedc:     	b.ne	0x1007faef0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x510>
1007faee0:     	ldr	x8, [x20, #0x8]
1007faee4:     	ldr	x8, [x8, #0x30]
1007faee8:     	mov	x0, x20
1007faeec:     	blr	x8
1007faef0:     	ldr	x8, [x19]
1007faef4:     	subs	x8, x8, #0x1
1007faef8:     	str	x8, [x19]
1007faefc:     	b.ne	0x1007faf10 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x530>
1007faf00:     	ldr	x8, [x19, #0x8]
1007faf04:     	ldr	x8, [x8, #0x30]
1007faf08:     	mov	x0, x19
1007faf0c:     	blr	x8
1007faf10:     	mov	x20, #0x0               ; =0
1007faf14:     	mov	x19, #0x0               ; =0
1007faf18:     	mov	w21, #0x6b              ; =107
1007faf1c:     	b	0x1007fb0a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6c8>
1007faf20:     	ldr	x8, [x19, #0x8]
1007faf24:     	ldr	x8, [x8, #0x30]
1007faf28:     	mov	x0, x19
1007faf2c:     	blr	x8
1007faf30:     	ldr	x21, [sp, #0x78]
1007faf34:     	tbnz	w20, #0x0, 0x1007faf8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x5ac>
1007faf38:     	mov	x20, #0x0               ; =0
1007faf3c:     	mov	x19, #0x0               ; =0
1007faf40:     	ldr	q0, [x24, #0x60]
1007faf44:     	stur	q0, [x29, #-0x70]
1007faf48:     	ldr	x8, [x24, #0x70]
1007faf4c:     	stur	x8, [x29, #-0x60]
1007faf50:     	stp	xzr, xzr, [x24, #0x68]
1007faf54:     	str	xzr, [x24, #0x60]
1007faf58:     	mov	w21, #0x6b              ; =107
1007faf5c:     	b	0x1007fb0a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6c8>
1007faf60:     	cbz	x0, 0x1007faf8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x5ac>
1007faf64:     	mov	x20, #0x0               ; =0
1007faf68:     	mov	x19, #0x0               ; =0
1007faf6c:     	ldr	q0, [x24, #0x60]
1007faf70:     	stur	q0, [x29, #-0x70]
1007faf74:     	ldr	x8, [x24, #0x70]
1007faf78:     	stur	x8, [x29, #-0x60]
1007faf7c:     	stp	xzr, xzr, [x24, #0x68]
1007faf80:     	str	xzr, [x24, #0x60]
1007faf84:     	mov	w21, #0x69              ; =105
1007faf88:     	b	0x1007fb0a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6c8>
1007faf8c:     	mov	w8, #0x6d               ; =109
1007faf90:     	str	w8, [x28, #0x28]
1007faf94:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007faf98:     	ldr	x2, [x8, #0x608]
1007faf9c:     	mov	x0, x24
1007fafa0:     	mov	x1, x23
1007fafa4:     	mov	x3, x21
1007fafa8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007fafac:     	mov	x19, x0
1007fafb0:     	cbz	x0, 0x1007fb080 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6a0>
1007fafb4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fafb8:     	ldr	x2, [x8, #0x670]
1007fafbc:     	mov	x0, x24
1007fafc0:     	mov	x1, x19
1007fafc4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fafc8:     	mov	x20, x0
1007fafcc:     	ldr	x8, [x19]
1007fafd0:     	subs	x8, x8, #0x1
1007fafd4:     	str	x8, [x19]
1007fafd8:     	b.ne	0x1007fafec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x60c>
1007fafdc:     	ldr	x8, [x19, #0x8]
1007fafe0:     	ldr	x8, [x8, #0x30]
1007fafe4:     	mov	x0, x19
1007fafe8:     	blr	x8
1007fafec:     	cbz	x20, 0x1007fb088 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6a8>
1007faff0:     	mov	x21, x22
1007faff4:     	mov	w8, #0x6d               ; =109
1007faff8:     	str	w8, [x28, #0x28]
1007faffc:     	mov	x0, x24
1007fb000:     	mov	x1, x20
1007fb004:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007fb008:     	mov	x19, x0
1007fb00c:     	ldr	x8, [x20]
1007fb010:     	subs	x8, x8, #0x1
1007fb014:     	str	x8, [x20]
1007fb018:     	b.ne	0x1007fb02c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x64c>
1007fb01c:     	ldr	x8, [x20, #0x8]
1007fb020:     	ldr	x8, [x8, #0x30]
1007fb024:     	mov	x0, x20
1007fb028:     	blr	x8
1007fb02c:     	ldr	x22, [sp, #0x60]
1007fb030:     	cbz	x19, 0x1007fb080 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6a0>
1007fb034:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fb038:     	ldr	x8, [x8, #0x3a0]
1007fb03c:     	cmp	x19, x8
1007fb040:     	b.eq	0x1007fb4a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xac8>
1007fb044:     	cmp	x19, x21
1007fb048:     	b.eq	0x1007fb56c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xb8c>
1007fb04c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fb050:     	ldr	x8, [x8, #0x388]
1007fb054:     	cmp	x19, x8
1007fb058:     	b.eq	0x1007fb56c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xb8c>
1007fb05c:     	ldr	x8, [x19, #0x8]
1007fb060:     	ldr	x9, [x8, #0x60]
1007fb064:     	cbz	x9, 0x1007fb46c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xa8c>
1007fb068:     	ldr	x9, [x9, #0x48]
1007fb06c:     	cbz	x9, 0x1007fb46c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xa8c>
1007fb070:     	mov	x0, x19
1007fb074:     	blr	x9
1007fb078:     	sxtw	x0, w0
1007fb07c:     	b	0x1007fb4a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xac0>
1007fb080:     	mov	x20, #0x0               ; =0
1007fb084:     	b	0x1007fb08c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6ac>
1007fb088:     	mov	x19, #0x0               ; =0
1007fb08c:     	ldr	q0, [x24, #0x60]
1007fb090:     	stur	q0, [x29, #-0x70]
1007fb094:     	ldr	x8, [x24, #0x70]
1007fb098:     	stur	x8, [x29, #-0x60]
1007fb09c:     	stp	xzr, xzr, [x24, #0x68]
1007fb0a0:     	str	xzr, [x24, #0x60]
1007fb0a4:     	mov	w21, #0x6d              ; =109
1007fb0a8:     	ldur	x22, [x29, #-0x60]
1007fb0ac:     	cbz	x22, 0x1007fb0e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x704>
1007fb0b0:     	ldr	x8, [x22, #0x18]
1007fb0b4:     	cmp	x8, x28
1007fb0b8:     	b.eq	0x1007fb124 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x744>
1007fb0bc:     	mov	x0, x28
1007fb0c0:     	mov	x1, x21
1007fb0c4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007fb0c8:     	str	x22, [x0, #0x10]
1007fb0cc:     	ldr	x8, [x22]
1007fb0d0:     	add	x8, x8, #0x1
1007fb0d4:     	str	x8, [x22]
1007fb0d8:     	ldur	x8, [x29, #-0x60]
1007fb0dc:     	cbnz	x8, 0x1007fb0f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x718>
1007fb0e0:     	b	0x1007fb120 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x740>
1007fb0e4:     	mov	x0, x28
1007fb0e8:     	mov	x1, x21
1007fb0ec:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007fb0f0:     	ldur	x8, [x29, #-0x60]
1007fb0f4:     	cbz	x8, 0x1007fb120 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x740>
1007fb0f8:     	ldr	x9, [x8]
1007fb0fc:     	subs	x9, x9, #0x1
1007fb100:     	str	x9, [x8]
1007fb104:     	b.ne	0x1007fb120 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x740>
1007fb108:     	ldr	x9, [x8, #0x8]
1007fb10c:     	ldr	x9, [x9, #0x30]
1007fb110:     	mov	x21, x0
1007fb114:     	mov	x0, x8
1007fb118:     	blr	x9
1007fb11c:     	mov	x0, x21
1007fb120:     	stur	x0, [x29, #-0x60]
1007fb124:     	stp	x19, x20, [sp, #0x40]
1007fb128:     	stp	x26, x25, [sp, #0x30]
1007fb12c:     	ldr	x22, [sp, #0x60]
1007fb130:     	stp	x22, x27, [sp, #0x20]
1007fb134:     	ldp	x8, x9, [sp, #0x70]
1007fb138:     	stp	x8, x9, [sp, #0x10]
1007fb13c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007fb140:     	add	x1, x1, #0xcc9
1007fb144:     	ldr	x8, [sp, #0x68]
1007fb148:     	stp	x23, x8, [sp]
1007fb14c:     	mov	x0, x28
1007fb150:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007fb154:     	adrp	x21, 0x102604000 <__MergedGlobals.83+0x480>
1007fb158:     	ldr	x0, [x21, #0x578]
1007fb15c:     	cmp	x28, x0
1007fb160:     	b.ne	0x1007fb184 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x7a4>
1007fb164:     	ldr	x8, [x0]
1007fb168:     	subs	x8, x8, #0x1
1007fb16c:     	str	x8, [x0]
1007fb170:     	b.ne	0x1007fb180 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x7a0>
1007fb174:     	ldr	x8, [x0, #0x8]
1007fb178:     	ldr	x8, [x8, #0x30]
1007fb17c:     	blr	x8
1007fb180:     	str	xzr, [x21, #0x578]
1007fb184:     	ldr	x8, [x24, #0x38]
1007fb188:     	ldr	x9, [x8, #0x8]
1007fb18c:     	ldp	x21, x9, [x9, #0x28]
1007fb190:     	str	x9, [x8, #0x8]
1007fb194:     	mov	w8, #-0x1               ; =-1
1007fb198:     	str	w8, [x21, #0x40]
1007fb19c:     	ldr	x0, [x21, #0x10]
1007fb1a0:     	cbz	x0, 0x1007fb1b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x7d8>
1007fb1a4:     	str	xzr, [x21, #0x10]
1007fb1a8:     	ldr	x8, [x0]
1007fb1ac:     	subs	x8, x8, #0x1
1007fb1b0:     	str	x8, [x0]
1007fb1b4:     	b.eq	0x1007fb44c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xa6c>
1007fb1b8:     	ldr	x8, [x21]
1007fb1bc:     	subs	x8, x8, #0x1
1007fb1c0:     	str	x8, [x21]
1007fb1c4:     	b.ne	0x1007fb1d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x7f8>
1007fb1c8:     	ldr	x8, [x21, #0x8]
1007fb1cc:     	ldr	x8, [x8, #0x30]
1007fb1d0:     	mov	x0, x21
1007fb1d4:     	blr	x8
1007fb1d8:     	str	xzr, [x21, #0x88]
1007fb1dc:     	ldur	q0, [x29, #-0x70]
1007fb1e0:     	str	q0, [sp, #0x80]
1007fb1e4:     	ldur	x8, [x29, #-0x60]
1007fb1e8:     	str	x8, [sp, #0x90]
1007fb1ec:     	stp	xzr, xzr, [x29, #-0x70]
1007fb1f0:     	stur	xzr, [x29, #-0x60]
1007fb1f4:     	cbz	x27, 0x1007fb218 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x838>
1007fb1f8:     	ldr	x8, [x27]
1007fb1fc:     	subs	x8, x8, #0x1
1007fb200:     	str	x8, [x27]
1007fb204:     	b.ne	0x1007fb218 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x838>
1007fb208:     	ldr	x8, [x27, #0x8]
1007fb20c:     	ldr	x8, [x8, #0x30]
1007fb210:     	mov	x0, x27
1007fb214:     	blr	x8
1007fb218:     	ldr	x21, [sp, #0x78]
1007fb21c:     	cbz	x26, 0x1007fb240 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x860>
1007fb220:     	ldr	x8, [x26]
1007fb224:     	subs	x8, x8, #0x1
1007fb228:     	str	x8, [x26]
1007fb22c:     	b.ne	0x1007fb240 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x860>
1007fb230:     	ldr	x8, [x26, #0x8]
1007fb234:     	ldr	x8, [x8, #0x30]
1007fb238:     	mov	x0, x26
1007fb23c:     	blr	x8
1007fb240:     	cbz	x25, 0x1007fb264 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x884>
1007fb244:     	ldr	x8, [x25]
1007fb248:     	subs	x8, x8, #0x1
1007fb24c:     	str	x8, [x25]
1007fb250:     	b.ne	0x1007fb264 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x884>
1007fb254:     	ldr	x8, [x25, #0x8]
1007fb258:     	ldr	x8, [x8, #0x30]
1007fb25c:     	mov	x0, x25
1007fb260:     	blr	x8
1007fb264:     	ldp	x26, x25, [sp, #0x68]
1007fb268:     	cbz	x19, 0x1007fb28c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x8ac>
1007fb26c:     	ldr	x8, [x19]
1007fb270:     	subs	x8, x8, #0x1
1007fb274:     	str	x8, [x19]
1007fb278:     	b.ne	0x1007fb28c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x8ac>
1007fb27c:     	ldr	x8, [x19, #0x8]
1007fb280:     	ldr	x8, [x8, #0x30]
1007fb284:     	mov	x0, x19
1007fb288:     	blr	x8
1007fb28c:     	cbz	x20, 0x1007fb2b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x8d0>
1007fb290:     	ldr	x8, [x20]
1007fb294:     	subs	x8, x8, #0x1
1007fb298:     	str	x8, [x20]
1007fb29c:     	b.ne	0x1007fb2b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x8d0>
1007fb2a0:     	ldr	x8, [x20, #0x8]
1007fb2a4:     	ldr	x8, [x8, #0x30]
1007fb2a8:     	mov	x0, x20
1007fb2ac:     	blr	x8
1007fb2b0:     	ldr	q0, [sp, #0x80]
1007fb2b4:     	stur	q0, [x29, #-0x70]
1007fb2b8:     	ldr	x8, [sp, #0x90]
1007fb2bc:     	stur	x8, [x29, #-0x60]
1007fb2c0:     	ldr	x8, [x23]
1007fb2c4:     	subs	x8, x8, #0x1
1007fb2c8:     	str	x8, [x23]
1007fb2cc:     	b.eq	0x1007fb3b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x9d8>
1007fb2d0:     	ldr	x8, [x26]
1007fb2d4:     	subs	x8, x8, #0x1
1007fb2d8:     	str	x8, [x26]
1007fb2dc:     	b.eq	0x1007fb3d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x9f8>
1007fb2e0:     	ldr	x8, [x25]
1007fb2e4:     	subs	x8, x8, #0x1
1007fb2e8:     	str	x8, [x25]
1007fb2ec:     	b.eq	0x1007fb3f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xa18>
1007fb2f0:     	ldr	x8, [x21]
1007fb2f4:     	subs	x8, x8, #0x1
1007fb2f8:     	str	x8, [x21]
1007fb2fc:     	b.eq	0x1007fb418 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xa38>
1007fb300:     	ldr	x8, [x22]
1007fb304:     	subs	x8, x8, #0x1
1007fb308:     	str	x8, [x22]
1007fb30c:     	b.eq	0x1007fb438 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xa58>
1007fb310:     	ldur	x8, [x29, #-0x60]
1007fb314:     	ldp	x0, x20, [x24, #0x60]
1007fb318:     	ldr	x19, [x24, #0x70]
1007fb31c:     	ldur	q0, [x29, #-0x70]
1007fb320:     	str	q0, [x24, #0x60]
1007fb324:     	str	x8, [x24, #0x70]
1007fb328:     	cbz	x0, 0x1007fb348 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x968>
1007fb32c:     	ldr	x8, [x0]
1007fb330:     	subs	x8, x8, #0x1
1007fb334:     	str	x8, [x0]
1007fb338:     	b.ne	0x1007fb348 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x968>
1007fb33c:     	ldr	x8, [x0, #0x8]
1007fb340:     	ldr	x8, [x8, #0x30]
1007fb344:     	blr	x8
1007fb348:     	cbz	x20, 0x1007fb36c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x98c>
1007fb34c:     	ldr	x8, [x20]
1007fb350:     	subs	x8, x8, #0x1
1007fb354:     	str	x8, [x20]
1007fb358:     	b.ne	0x1007fb36c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x98c>
1007fb35c:     	ldr	x8, [x20, #0x8]
1007fb360:     	ldr	x8, [x8, #0x30]
1007fb364:     	mov	x0, x20
1007fb368:     	blr	x8
1007fb36c:     	cbz	x19, 0x1007fb390 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x9b0>
1007fb370:     	ldr	x8, [x19]
1007fb374:     	subs	x8, x8, #0x1
1007fb378:     	str	x8, [x19]
1007fb37c:     	b.ne	0x1007fb390 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x9b0>
1007fb380:     	ldr	x8, [x19, #0x8]
1007fb384:     	ldr	x8, [x8, #0x30]
1007fb388:     	mov	x0, x19
1007fb38c:     	blr	x8
1007fb390:     	mov	x25, #0x0               ; =0
1007fb394:     	mov	x0, x25
1007fb398:     	ldp	x29, x30, [sp, #0x130]
1007fb39c:     	ldp	x20, x19, [sp, #0x120]
1007fb3a0:     	ldp	x22, x21, [sp, #0x110]
1007fb3a4:     	ldp	x24, x23, [sp, #0x100]
1007fb3a8:     	ldp	x26, x25, [sp, #0xf0]
1007fb3ac:     	ldp	x28, x27, [sp, #0xe0]
1007fb3b0:     	add	sp, sp, #0x140
1007fb3b4:     	ret
1007fb3b8:     	ldr	x8, [x23, #0x8]
1007fb3bc:     	ldr	x8, [x8, #0x30]
1007fb3c0:     	mov	x0, x23
1007fb3c4:     	blr	x8
1007fb3c8:     	ldr	x8, [x26]
1007fb3cc:     	subs	x8, x8, #0x1
1007fb3d0:     	str	x8, [x26]
1007fb3d4:     	b.ne	0x1007fb2e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x900>
1007fb3d8:     	ldr	x8, [x26, #0x8]
1007fb3dc:     	ldr	x8, [x8, #0x30]
1007fb3e0:     	mov	x0, x26
1007fb3e4:     	blr	x8
1007fb3e8:     	ldr	x8, [x25]
1007fb3ec:     	subs	x8, x8, #0x1
1007fb3f0:     	str	x8, [x25]
1007fb3f4:     	b.ne	0x1007fb2f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x910>
1007fb3f8:     	ldr	x8, [x25, #0x8]
1007fb3fc:     	ldr	x8, [x8, #0x30]
1007fb400:     	mov	x0, x25
1007fb404:     	blr	x8
1007fb408:     	ldr	x8, [x21]
1007fb40c:     	subs	x8, x8, #0x1
1007fb410:     	str	x8, [x21]
1007fb414:     	b.ne	0x1007fb300 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x920>
1007fb418:     	ldr	x8, [x21, #0x8]
1007fb41c:     	ldr	x8, [x8, #0x30]
1007fb420:     	mov	x0, x21
1007fb424:     	blr	x8
1007fb428:     	ldr	x8, [x22]
1007fb42c:     	subs	x8, x8, #0x1
1007fb430:     	str	x8, [x22]
1007fb434:     	b.ne	0x1007fb310 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x930>
1007fb438:     	ldr	x8, [x22, #0x8]
1007fb43c:     	ldr	x8, [x8, #0x30]
1007fb440:     	mov	x0, x22
1007fb444:     	blr	x8
1007fb448:     	b	0x1007fb310 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x930>
1007fb44c:     	ldr	x8, [x0, #0x8]
1007fb450:     	ldr	x8, [x8, #0x30]
1007fb454:     	blr	x8
1007fb458:     	ldr	x8, [x21]
1007fb45c:     	subs	x8, x8, #0x1
1007fb460:     	str	x8, [x21]
1007fb464:     	b.ne	0x1007fb1d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x7f8>
1007fb468:     	b	0x1007fb1c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x7e8>
1007fb46c:     	ldr	x9, [x8, #0x70]
1007fb470:     	cbz	x9, 0x1007fb488 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xaa8>
1007fb474:     	ldr	x9, [x9]
1007fb478:     	cbz	x9, 0x1007fb488 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xaa8>
1007fb47c:     	mov	x0, x19
1007fb480:     	blr	x9
1007fb484:     	b	0x1007fb4a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xac0>
1007fb488:     	ldr	x8, [x8, #0x68]
1007fb48c:     	cbz	x8, 0x1007fb4a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xac8>
1007fb490:     	ldr	x8, [x8]
1007fb494:     	cbz	x8, 0x1007fb4a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xac8>
1007fb498:     	mov	x0, x19
1007fb49c:     	blr	x8
1007fb4a0:     	cmp	x0, #0x0
1007fb4a4:     	b.le	0x1007fb544 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xb64>
1007fb4a8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fb4ac:     	ldr	x20, [x8, #0x740]
1007fb4b0:     	mov	x0, x24
1007fb4b4:     	mov	w1, #0x2                ; =2
1007fb4b8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1007fb4bc:     	mov	x21, x0
1007fb4c0:     	ldr	x8, [x20]
1007fb4c4:     	add	x8, x8, #0x1
1007fb4c8:     	str	x8, [x20]
1007fb4cc:     	ldr	x8, [x0, #0x18]
1007fb4d0:     	str	x20, [x8]
1007fb4d4:     	ldr	x8, [x19]
1007fb4d8:     	add	x8, x8, #0x1
1007fb4dc:     	str	x8, [x19]
1007fb4e0:     	ldr	x8, [x0, #0x18]
1007fb4e4:     	str	x19, [x8, #0x8]
1007fb4e8:     	mov	x0, x24
1007fb4ec:     	mov	x1, x25
1007fb4f0:     	mov	x2, x21
1007fb4f4:     	bl	0x1024117d4 <_LIST_EXTEND_FROM_ITERABLE>
1007fb4f8:     	mov	x20, x0
1007fb4fc:     	ldr	x8, [x21]
1007fb500:     	subs	x8, x8, #0x1
1007fb504:     	str	x8, [x21]
1007fb508:     	b.ne	0x1007fb51c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xb3c>
1007fb50c:     	ldr	x8, [x21, #0x8]
1007fb510:     	ldr	x8, [x8, #0x30]
1007fb514:     	mov	x0, x21
1007fb518:     	blr	x8
1007fb51c:     	tbnz	w20, #0x0, 0x1007fb56c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xb8c>
1007fb520:     	mov	x20, #0x0               ; =0
1007fb524:     	ldr	q0, [x24, #0x60]
1007fb528:     	stur	q0, [x29, #-0x70]
1007fb52c:     	ldr	x8, [x24, #0x70]
1007fb530:     	stur	x8, [x29, #-0x60]
1007fb534:     	stp	xzr, xzr, [x24, #0x68]
1007fb538:     	str	xzr, [x24, #0x60]
1007fb53c:     	mov	w21, #0x6f              ; =111
1007fb540:     	b	0x1007fb0a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6c8>
1007fb544:     	cbz	x0, 0x1007fb56c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xb8c>
1007fb548:     	mov	x20, #0x0               ; =0
1007fb54c:     	ldr	q0, [x24, #0x60]
1007fb550:     	stur	q0, [x29, #-0x70]
1007fb554:     	ldr	x8, [x24, #0x70]
1007fb558:     	stur	x8, [x29, #-0x60]
1007fb55c:     	stp	xzr, xzr, [x24, #0x68]
1007fb560:     	str	xzr, [x24, #0x60]
1007fb564:     	mov	w21, #0x6e              ; =110
1007fb568:     	b	0x1007fb0a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6c8>
1007fb56c:     	mov	x0, x22
1007fb570:     	bl	0x10249ee14 <_MAKE_ITERATOR>
1007fb574:     	cbz	x0, 0x1007fb6bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xcdc>
1007fb578:     	mov	x9, x0
1007fb57c:     	str	x0, [sp, #0x58]
1007fb580:     	cbz	x25, 0x1007fb6e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xd00>
1007fb584:     	mov	x20, #0x0               ; =0
1007fb588:     	ldr	x8, [x9, #0x8]
1007fb58c:     	ldr	x8, [x8, #0xe0]
1007fb590:     	cbz	x8, 0x1007fb848 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xe68>
1007fb594:     	mov	x0, x9
1007fb598:     	blr	x8
1007fb59c:     	cbz	x0, 0x1007fb858 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xe78>
1007fb5a0:     	cbz	x20, 0x1007fb600 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xc20>
1007fb5a4:     	ldr	x8, [x20]
1007fb5a8:     	subs	x8, x8, #0x1
1007fb5ac:     	str	x8, [x20]
1007fb5b0:     	b.ne	0x1007fb5cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xbec>
1007fb5b4:     	ldr	x8, [x20, #0x8]
1007fb5b8:     	ldr	x8, [x8, #0x30]
1007fb5bc:     	mov	x21, x0
1007fb5c0:     	mov	x0, x20
1007fb5c4:     	blr	x8
1007fb5c8:     	mov	x0, x21
1007fb5cc:     	ldr	x8, [x0]
1007fb5d0:     	add	x8, x8, #0x1
1007fb5d4:     	str	x8, [x0]
1007fb5d8:     	ldr	x8, [x20]
1007fb5dc:     	subs	x8, x8, #0x1
1007fb5e0:     	str	x8, [x20]
1007fb5e4:     	mov	x22, x0
1007fb5e8:     	b.ne	0x1007fb610 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xc30>
1007fb5ec:     	ldr	x8, [x20, #0x8]
1007fb5f0:     	ldr	x8, [x8, #0x30]
1007fb5f4:     	mov	x0, x20
1007fb5f8:     	blr	x8
1007fb5fc:     	b	0x1007fb610 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xc30>
1007fb600:     	ldr	x8, [x0]
1007fb604:     	add	x8, x8, #0x1
1007fb608:     	str	x8, [x0]
1007fb60c:     	mov	x22, x0
1007fb610:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fb614:     	ldr	x21, [x8, #0x748]
1007fb618:     	mov	x0, x24
1007fb61c:     	mov	w1, #0x2                ; =2
1007fb620:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1007fb624:     	mov	x20, x0
1007fb628:     	ldr	x8, [x21]
1007fb62c:     	add	x8, x8, #0x1
1007fb630:     	str	x8, [x21]
1007fb634:     	ldr	x8, [x0, #0x18]
1007fb638:     	str	x21, [x8]
1007fb63c:     	mov	x0, x22
1007fb640:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1007fb644:     	cbz	x0, 0x1007fb760 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xd80>
1007fb648:     	ldr	x8, [x20, #0x18]
1007fb64c:     	str	x0, [x8, #0x8]
1007fb650:     	mov	x0, x24
1007fb654:     	mov	x1, x25
1007fb658:     	mov	x2, x20
1007fb65c:     	bl	0x1024117d4 <_LIST_EXTEND_FROM_ITERABLE>
1007fb660:     	mov	x21, x0
1007fb664:     	ldr	x8, [x20]
1007fb668:     	subs	x8, x8, #0x1
1007fb66c:     	str	x8, [x20]
1007fb670:     	b.ne	0x1007fb684 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xca4>
1007fb674:     	ldr	x8, [x20, #0x8]
1007fb678:     	ldr	x8, [x8, #0x30]
1007fb67c:     	mov	x0, x20
1007fb680:     	blr	x8
1007fb684:     	tbz	w21, #0x0, 0x1007fb79c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xdbc>
1007fb688:     	mov	x0, x24
1007fb68c:     	bl	0x1007fa5e8 <_CONSIDER_THREADING>
1007fb690:     	mov	x20, x22
1007fb694:     	ldr	x9, [sp, #0x58]
1007fb698:     	tbnz	w0, #0x0, 0x1007fb588 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xba8>
1007fb69c:     	ldr	q0, [x24, #0x60]
1007fb6a0:     	stur	q0, [x29, #-0x70]
1007fb6a4:     	ldr	x8, [x24, #0x70]
1007fb6a8:     	stur	x8, [x29, #-0x60]
1007fb6ac:     	stp	xzr, xzr, [x24, #0x68]
1007fb6b0:     	str	xzr, [x24, #0x60]
1007fb6b4:     	mov	w21, #0x70              ; =112
1007fb6b8:     	b	0x1007fb7bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xddc>
1007fb6bc:     	mov	x20, #0x0               ; =0
1007fb6c0:     	ldr	q0, [x24, #0x60]
1007fb6c4:     	stur	q0, [x29, #-0x70]
1007fb6c8:     	ldr	x8, [x24, #0x70]
1007fb6cc:     	stur	x8, [x29, #-0x60]
1007fb6d0:     	stp	xzr, xzr, [x24, #0x68]
1007fb6d4:     	str	xzr, [x24, #0x60]
1007fb6d8:     	mov	w21, #0x70              ; =112
1007fb6dc:     	b	0x1007fb0a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6c8>
1007fb6e0:     	ldr	x8, [x9, #0x8]
1007fb6e4:     	ldr	x8, [x8, #0xe0]
1007fb6e8:     	cbz	x8, 0x1007fb844 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xe64>
1007fb6ec:     	mov	x0, x9
1007fb6f0:     	blr	x8
1007fb6f4:     	cbz	x0, 0x1007fb830 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xe50>
1007fb6f8:     	ldr	x8, [x0]
1007fb6fc:     	add	x8, x8, #0x1
1007fb700:     	mov	x22, x0
1007fb704:     	str	x8, [x0]
1007fb708:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fb70c:     	add	x8, x8, #0xf78
1007fb710:     	ldr	x2, [x8, #0x350]
1007fb714:     	sub	x1, x29, #0x70
1007fb718:     	mov	x0, x24
1007fb71c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007fb720:     	ldur	x8, [x29, #-0x70]
1007fb724:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fb728:     	ldr	x9, [x9, #0x388]
1007fb72c:     	cmp	x8, x9
1007fb730:     	b.eq	0x1007fb750 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xd70>
1007fb734:     	cbz	x8, 0x1007fb750 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xd70>
1007fb738:     	sub	x8, x29, #0x70
1007fb73c:     	sub	x1, x29, #0x70
1007fb740:     	orr	x2, x8, #0x8
1007fb744:     	add	x3, x8, #0x10
1007fb748:     	mov	x0, x24
1007fb74c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007fb750:     	ldur	x1, [x29, #-0x68]
1007fb754:     	ldr	x0, [x24, #0x140]
1007fb758:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
1007fb75c:     	b	0x1007fb7b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xdd4>
1007fb760:     	ldr	q0, [x24, #0x60]
1007fb764:     	stur	q0, [x29, #-0x70]
1007fb768:     	ldr	x8, [x24, #0x70]
1007fb76c:     	stur	x8, [x29, #-0x60]
1007fb770:     	stp	xzr, xzr, [x24, #0x68]
1007fb774:     	str	xzr, [x24, #0x60]
1007fb778:     	ldr	x8, [x20]
1007fb77c:     	subs	x8, x8, #0x1
1007fb780:     	str	x8, [x20]
1007fb784:     	b.ne	0x1007fb7b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xdd4>
1007fb788:     	ldr	x8, [x20, #0x8]
1007fb78c:     	ldr	x8, [x8, #0x30]
1007fb790:     	mov	x0, x20
1007fb794:     	blr	x8
1007fb798:     	b	0x1007fb7b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xdd4>
1007fb79c:     	ldr	q0, [x24, #0x60]
1007fb7a0:     	stur	q0, [x29, #-0x70]
1007fb7a4:     	ldr	x8, [x24, #0x70]
1007fb7a8:     	stur	x8, [x29, #-0x60]
1007fb7ac:     	stp	xzr, xzr, [x24, #0x68]
1007fb7b0:     	str	xzr, [x24, #0x60]
1007fb7b4:     	mov	w21, #0x71              ; =113
1007fb7b8:     	ldr	x9, [sp, #0x58]
1007fb7bc:     	ldur	q0, [x29, #-0x70]
1007fb7c0:     	stur	q0, [x29, #-0x90]
1007fb7c4:     	ldur	x8, [x29, #-0x60]
1007fb7c8:     	stur	x8, [x29, #-0x80]
1007fb7cc:     	stp	xzr, xzr, [x29, #-0x68]
1007fb7d0:     	stur	xzr, [x29, #-0x70]
1007fb7d4:     	mov	x20, x22
1007fb7d8:     	ldr	x8, [x20]
1007fb7dc:     	subs	x8, x8, #0x1
1007fb7e0:     	str	x8, [x20]
1007fb7e4:     	b.ne	0x1007fb7fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xe1c>
1007fb7e8:     	ldr	x8, [x20, #0x8]
1007fb7ec:     	ldr	x8, [x8, #0x30]
1007fb7f0:     	mov	x0, x20
1007fb7f4:     	blr	x8
1007fb7f8:     	ldr	x9, [sp, #0x58]
1007fb7fc:     	ldr	x8, [x9]
1007fb800:     	subs	x8, x8, #0x1
1007fb804:     	str	x8, [x9]
1007fb808:     	b.ne	0x1007fb81c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xe3c>
1007fb80c:     	ldr	x8, [x9, #0x8]
1007fb810:     	ldr	x8, [x8, #0x30]
1007fb814:     	mov	x0, x9
1007fb818:     	blr	x8
1007fb81c:     	ldur	q0, [x29, #-0x90]
1007fb820:     	stur	q0, [x29, #-0x70]
1007fb824:     	ldur	x8, [x29, #-0x80]
1007fb828:     	stur	x8, [x29, #-0x60]
1007fb82c:     	b	0x1007fb0a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6c8>
1007fb830:     	mov	x0, x24
1007fb834:     	bl	0x1007fa400 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1007fb838:     	mov	x20, #0x0               ; =0
1007fb83c:     	tbz	w0, #0x0, 0x1007fb890 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xeb0>
1007fb840:     	b	0x1007fb8c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xee8>
1007fb844:     	mov	x20, #0x0               ; =0
1007fb848:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1007fb84c:     	add	x0, x0, #0x9c7
1007fb850:     	ldr	x1, [sp, #0x58]
1007fb854:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1007fb858:     	mov	x0, x24
1007fb85c:     	bl	0x1007fa400 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1007fb860:     	tbz	w0, #0x0, 0x1007fb890 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xeb0>
1007fb864:     	cbz	x20, 0x1007fb8c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xee8>
1007fb868:     	ldr	x8, [x20]
1007fb86c:     	subs	x8, x8, #0x1
1007fb870:     	str	x8, [x20]
1007fb874:     	b.ne	0x1007fb888 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xea8>
1007fb878:     	ldr	x8, [x20, #0x8]
1007fb87c:     	ldr	x8, [x8, #0x30]
1007fb880:     	mov	x0, x20
1007fb884:     	blr	x8
1007fb888:     	mov	w22, #0x0               ; =0
1007fb88c:     	b	0x1007fb8cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xeec>
1007fb890:     	ldr	x9, [sp, #0x58]
1007fb894:     	ldr	q0, [x24, #0x60]
1007fb898:     	stur	q0, [x29, #-0x70]
1007fb89c:     	ldr	x8, [x24, #0x70]
1007fb8a0:     	stp	xzr, xzr, [x24, #0x68]
1007fb8a4:     	str	xzr, [x24, #0x60]
1007fb8a8:     	stur	x8, [x29, #-0x80]
1007fb8ac:     	ldur	q0, [x29, #-0x70]
1007fb8b0:     	stur	q0, [x29, #-0x90]
1007fb8b4:     	stp	xzr, xzr, [x29, #-0x68]
1007fb8b8:     	stur	xzr, [x29, #-0x70]
1007fb8bc:     	mov	w21, #0x70              ; =112
1007fb8c0:     	cbnz	x20, 0x1007fb7d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xdf8>
1007fb8c4:     	b	0x1007fb7fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xe1c>
1007fb8c8:     	mov	w22, #0x1               ; =1
1007fb8cc:     	ldr	x0, [sp, #0x58]
1007fb8d0:     	ldr	x8, [x0]
1007fb8d4:     	subs	x8, x8, #0x1
1007fb8d8:     	str	x8, [x0]
1007fb8dc:     	b.ne	0x1007fb8ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xf0c>
1007fb8e0:     	ldr	x8, [x0, #0x8]
1007fb8e4:     	ldr	x8, [x8, #0x30]
1007fb8e8:     	blr	x8
1007fb8ec:     	cbz	x25, 0x1007fb9a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xfc0>
1007fb8f0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fb8f4:     	ldr	x1, [x8, #0x750]
1007fb8f8:     	mov	x0, x24
1007fb8fc:     	bl	0x102413764 <_MAKE_LIST10>
1007fb900:     	mov	x21, x0
1007fb904:     	mov	x0, x24
1007fb908:     	mov	x1, x25
1007fb90c:     	mov	x2, x21
1007fb910:     	bl	0x1024117d4 <_LIST_EXTEND_FROM_ITERABLE>
1007fb914:     	mov	x9, x0
1007fb918:     	ldr	x8, [x21]
1007fb91c:     	subs	x8, x8, #0x1
1007fb920:     	str	x8, [x21]
1007fb924:     	b.ne	0x1007fb940 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xf60>
1007fb928:     	ldr	x8, [x21, #0x8]
1007fb92c:     	ldr	x8, [x8, #0x30]
1007fb930:     	mov	x0, x21
1007fb934:     	mov	x21, x9
1007fb938:     	blr	x8
1007fb93c:     	mov	x9, x21
1007fb940:     	tbz	w9, #0x0, 0x1007fba00 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x1020>
1007fb944:     	ldr	x8, [x25]
1007fb948:     	add	x8, x8, #0x1
1007fb94c:     	str	x8, [x25]
1007fb950:     	ldr	x0, [x24, #0x38]
1007fb954:     	bl	0x1007f76b4 <_popFrameStack>
1007fb958:     	ldr	x8, [x27]
1007fb95c:     	subs	x8, x8, #0x1
1007fb960:     	str	x8, [x27]
1007fb964:     	b.eq	0x1007fba20 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x1040>
1007fb968:     	ldr	x8, [x26]
1007fb96c:     	subs	x8, x8, #0x1
1007fb970:     	str	x8, [x26]
1007fb974:     	b.eq	0x1007fba40 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x1060>
1007fb978:     	ldr	x8, [x25]
1007fb97c:     	subs	x8, x8, #0x1
1007fb980:     	str	x8, [x25]
1007fb984:     	b.eq	0x1007fba60 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x1080>
1007fb988:     	ldr	x8, [x19]
1007fb98c:     	subs	x8, x8, #0x1
1007fb990:     	str	x8, [x19]
1007fb994:     	b.eq	0x1007fba80 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x10a0>
1007fb998:     	tbz	w22, #0x0, 0x1007fba94 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x10b4>
1007fb99c:     	b	0x1007fbab4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x10d4>
1007fb9a0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fb9a4:     	add	x8, x8, #0xf78
1007fb9a8:     	ldr	x2, [x8, #0x350]
1007fb9ac:     	sub	x1, x29, #0x70
1007fb9b0:     	mov	x0, x24
1007fb9b4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007fb9b8:     	ldur	x8, [x29, #-0x70]
1007fb9bc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fb9c0:     	ldr	x9, [x9, #0x388]
1007fb9c4:     	cmp	x8, x9
1007fb9c8:     	b.eq	0x1007fb9e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x1008>
1007fb9cc:     	cbz	x8, 0x1007fb9e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x1008>
1007fb9d0:     	sub	x8, x29, #0x70
1007fb9d4:     	sub	x1, x29, #0x70
1007fb9d8:     	orr	x2, x8, #0x8
1007fb9dc:     	add	x3, x8, #0x10
1007fb9e0:     	mov	x0, x24
1007fb9e4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007fb9e8:     	ldur	x1, [x29, #-0x68]
1007fb9ec:     	ldr	x0, [x24, #0x140]
1007fb9f0:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
1007fb9f4:     	mov	x25, #0x0               ; =0
1007fb9f8:     	mov	w21, #0x72              ; =114
1007fb9fc:     	b	0x1007fb0a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6c8>
1007fba00:     	ldr	q0, [x24, #0x60]
1007fba04:     	stur	q0, [x29, #-0x70]
1007fba08:     	ldr	x8, [x24, #0x70]
1007fba0c:     	stur	x8, [x29, #-0x60]
1007fba10:     	stp	xzr, xzr, [x24, #0x68]
1007fba14:     	str	xzr, [x24, #0x60]
1007fba18:     	mov	w21, #0x72              ; =114
1007fba1c:     	b	0x1007fb0a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x6c8>
1007fba20:     	ldr	x8, [x27, #0x8]
1007fba24:     	ldr	x8, [x8, #0x30]
1007fba28:     	mov	x0, x27
1007fba2c:     	blr	x8
1007fba30:     	ldr	x8, [x26]
1007fba34:     	subs	x8, x8, #0x1
1007fba38:     	str	x8, [x26]
1007fba3c:     	b.ne	0x1007fb978 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xf98>
1007fba40:     	ldr	x8, [x26, #0x8]
1007fba44:     	ldr	x8, [x8, #0x30]
1007fba48:     	mov	x0, x26
1007fba4c:     	blr	x8
1007fba50:     	ldr	x8, [x25]
1007fba54:     	subs	x8, x8, #0x1
1007fba58:     	str	x8, [x25]
1007fba5c:     	b.ne	0x1007fb988 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xfa8>
1007fba60:     	ldr	x8, [x25, #0x8]
1007fba64:     	ldr	x8, [x8, #0x30]
1007fba68:     	mov	x0, x25
1007fba6c:     	blr	x8
1007fba70:     	ldr	x8, [x19]
1007fba74:     	subs	x8, x8, #0x1
1007fba78:     	str	x8, [x19]
1007fba7c:     	b.ne	0x1007fb998 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0xfb8>
1007fba80:     	ldr	x8, [x19, #0x8]
1007fba84:     	ldr	x8, [x8, #0x30]
1007fba88:     	mov	x0, x19
1007fba8c:     	blr	x8
1007fba90:     	tbnz	w22, #0x0, 0x1007fbab4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x10d4>
1007fba94:     	ldr	x8, [x20]
1007fba98:     	subs	x8, x8, #0x1
1007fba9c:     	str	x8, [x20]
1007fbaa0:     	b.ne	0x1007fbab4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x10d4>
1007fbaa4:     	ldr	x8, [x20, #0x8]
1007fbaa8:     	ldr	x8, [x8, #0x30]
1007fbaac:     	mov	x0, x20
1007fbab0:     	blr	x8
1007fbab4:     	ldr	x8, [x23]
1007fbab8:     	subs	x8, x8, #0x1
1007fbabc:     	str	x8, [x23]
1007fbac0:     	b.eq	0x1007fbb18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x1138>
1007fbac4:     	ldr	x0, [sp, #0x68]
1007fbac8:     	ldr	x8, [x0]
1007fbacc:     	subs	x8, x8, #0x1
1007fbad0:     	str	x8, [x0]
1007fbad4:     	b.eq	0x1007fbb3c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x115c>
1007fbad8:     	ldr	x0, [sp, #0x70]
1007fbadc:     	ldr	x8, [x0]
1007fbae0:     	subs	x8, x8, #0x1
1007fbae4:     	str	x8, [x0]
1007fbae8:     	b.eq	0x1007fbb5c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x117c>
1007fbaec:     	ldr	x0, [sp, #0x78]
1007fbaf0:     	ldr	x8, [x0]
1007fbaf4:     	subs	x8, x8, #0x1
1007fbaf8:     	str	x8, [x0]
1007fbafc:     	b.eq	0x1007fbb7c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x119c>
1007fbb00:     	ldr	x0, [sp, #0x60]
1007fbb04:     	ldr	x8, [x0]
1007fbb08:     	subs	x8, x8, #0x1
1007fbb0c:     	str	x8, [x0]
1007fbb10:     	b.ne	0x1007fb394 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x9b4>
1007fbb14:     	b	0x1007fbb9c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x11bc>
1007fbb18:     	ldr	x8, [x23, #0x8]
1007fbb1c:     	ldr	x8, [x8, #0x30]
1007fbb20:     	mov	x0, x23
1007fbb24:     	blr	x8
1007fbb28:     	ldr	x0, [sp, #0x68]
1007fbb2c:     	ldr	x8, [x0]
1007fbb30:     	subs	x8, x8, #0x1
1007fbb34:     	str	x8, [x0]
1007fbb38:     	b.ne	0x1007fbad8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x10f8>
1007fbb3c:     	ldr	x8, [x0, #0x8]
1007fbb40:     	ldr	x8, [x8, #0x30]
1007fbb44:     	blr	x8
1007fbb48:     	ldr	x0, [sp, #0x70]
1007fbb4c:     	ldr	x8, [x0]
1007fbb50:     	subs	x8, x8, #0x1
1007fbb54:     	str	x8, [x0]
1007fbb58:     	b.ne	0x1007fbaec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x110c>
1007fbb5c:     	ldr	x8, [x0, #0x8]
1007fbb60:     	ldr	x8, [x8, #0x30]
1007fbb64:     	blr	x8
1007fbb68:     	ldr	x0, [sp, #0x78]
1007fbb6c:     	ldr	x8, [x0]
1007fbb70:     	subs	x8, x8, #0x1
1007fbb74:     	str	x8, [x0]
1007fbb78:     	b.ne	0x1007fbb00 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x1120>
1007fbb7c:     	ldr	x8, [x0, #0x8]
1007fbb80:     	ldr	x8, [x8, #0x30]
1007fbb84:     	blr	x8
1007fbb88:     	ldr	x0, [sp, #0x60]
1007fbb8c:     	ldr	x8, [x0]
1007fbb90:     	subs	x8, x8, #0x1
1007fbb94:     	str	x8, [x0]
1007fbb98:     	b.ne	0x1007fb394 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x9b4>
1007fbb9c:     	ldr	x8, [x0, #0x8]
1007fbba0:     	ldr	x8, [x8, #0x30]
1007fbba4:     	blr	x8
1007fbba8:     	b	0x1007fb394 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__7_generation_args+0x9b4>

00000001007fbbac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__8_model_catalog_args>:
1007fbbac:     	stp	x20, x19, [sp, #-0x20]!
1007fbbb0:     	stp	x29, x30, [sp, #0x10]
1007fbbb4:     	add	x29, sp, #0x10
1007fbbb8:     	ldr	x19, [x2]
1007fbbbc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fbbc0:     	add	x8, x8, #0x758
1007fbbc4:     	ldp	x1, x2, [x8]
1007fbbc8:     	bl	0x102412ae0 <_MAKE_LIST2>
1007fbbcc:     	ldr	x8, [x19]
1007fbbd0:     	subs	x8, x8, #0x1
1007fbbd4:     	str	x8, [x19]
1007fbbd8:     	b.eq	0x1007fbbe8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__8_model_catalog_args+0x3c>
1007fbbdc:     	ldp	x29, x30, [sp, #0x10]
1007fbbe0:     	ldp	x20, x19, [sp], #0x20
1007fbbe4:     	ret
1007fbbe8:     	ldr	x8, [x19, #0x8]
1007fbbec:     	ldr	x8, [x8, #0x30]
1007fbbf0:     	mov	x20, x0
1007fbbf4:     	mov	x0, x19
1007fbbf8:     	blr	x8
1007fbbfc:     	mov	x0, x20
1007fbc00:     	ldp	x29, x30, [sp, #0x10]
1007fbc04:     	ldp	x20, x19, [sp], #0x20
1007fbc08:     	ret

00000001007fbc0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol>:
1007fbc0c:     	sub	sp, sp, #0xa0
1007fbc10:     	stp	x26, x25, [sp, #0x50]
1007fbc14:     	stp	x24, x23, [sp, #0x60]
1007fbc18:     	stp	x22, x21, [sp, #0x70]
1007fbc1c:     	stp	x20, x19, [sp, #0x80]
1007fbc20:     	stp	x29, x30, [sp, #0x90]
1007fbc24:     	add	x29, sp, #0x90
1007fbc28:     	mov	x21, x0
1007fbc2c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fbc30:     	ldr	x8, [x8, #0x10]
1007fbc34:     	ldr	x8, [x8]
1007fbc38:     	str	x8, [sp, #0x48]
1007fbc3c:     	ldp	x20, x19, [x2]
1007fbc40:     	stp	xzr, xzr, [sp, #0x10]
1007fbc44:     	str	xzr, [sp, #0x20]
1007fbc48:     	adrp	x25, 0x102604000 <__MergedGlobals.83+0x480>
1007fbc4c:     	ldr	x22, [x25, #0x580]
1007fbc50:     	cbz	x22, 0x1007fbc90 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x84>
1007fbc54:     	ldr	x8, [x22]
1007fbc58:     	cmp	x8, #0x2
1007fbc5c:     	b.lt	0x1007fbc6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x60>
1007fbc60:     	sub	x8, x8, #0x1
1007fbc64:     	str	x8, [x22]
1007fbc68:     	b	0x1007fbc90 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x84>
1007fbc6c:     	ldr	x9, [x22, #0x10]
1007fbc70:     	cbz	x9, 0x1007fbcb8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0xac>
1007fbc74:     	subs	x8, x8, #0x1
1007fbc78:     	str	x8, [x22]
1007fbc7c:     	b.ne	0x1007fbc90 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x84>
1007fbc80:     	ldr	x8, [x22, #0x8]
1007fbc84:     	ldr	x8, [x8, #0x30]
1007fbc88:     	mov	x0, x22
1007fbc8c:     	blr	x8
1007fbc90:     	adrp	x23, 0x102604000 <__MergedGlobals.83+0x480>
1007fbc94:     	add	x23, x23, #0x548
1007fbc98:     	ldr	x1, [x23]
1007fbc9c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007fbca0:     	ldr	x2, [x8, #0xad0]
1007fbca4:     	mov	x0, x21
1007fbca8:     	mov	w3, #0x10               ; =16
1007fbcac:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007fbcb0:     	mov	x22, x0
1007fbcb4:     	str	x0, [x23, #0x38]
1007fbcb8:     	ldr	x9, [x21, #0x38]
1007fbcbc:     	add	x10, x22, #0x58
1007fbcc0:     	ldr	x8, [x9, #0x8]
1007fbcc4:     	str	x8, [x22, #0x88]
1007fbcc8:     	str	x10, [x9, #0x8]
1007fbccc:     	cbz	x8, 0x1007fbd18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x10c>
1007fbcd0:     	ldrb	w9, [x8, #0x45]
1007fbcd4:     	cmp	w9, #0x1
1007fbcd8:     	b.eq	0x1007fbcf8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0xec>
1007fbcdc:     	ldr	x9, [x8, #0x38]
1007fbce0:     	ldr	x10, [x8, #0x20]
1007fbce4:     	ldrsw	x11, [x10, #0xa8]
1007fbce8:     	add	x10, x10, x11, lsl #1
1007fbcec:     	add	x10, x10, #0xb8
1007fbcf0:     	cmp	x9, x10
1007fbcf4:     	b.lo	0x1007fbd18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x10c>
1007fbcf8:     	ldr	x9, [x22, #0x80]
1007fbcfc:     	cbz	x9, 0x1007fbd18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x10c>
1007fbd00:     	ldr	x8, [x8, #0x28]
1007fbd04:     	str	x8, [x9, #0x10]
1007fbd08:     	cbz	x8, 0x1007fbd18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x10c>
1007fbd0c:     	ldr	x9, [x8]
1007fbd10:     	add	x9, x9, #0x1
1007fbd14:     	str	x9, [x8]
1007fbd18:     	str	wzr, [x22, #0x40]
1007fbd1c:     	ldr	x8, [x22]
1007fbd20:     	add	x8, x8, #0x1
1007fbd24:     	str	x8, [x22]
1007fbd28:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007fbd2c:     	ldr	x0, [x8, #0xad8]
1007fbd30:     	ldr	x23, [x0, #0x20]
1007fbd34:     	ldrb	w8, [x23, #0xa]
1007fbd38:     	cbz	w8, 0x1007fbdf8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x1ec>
1007fbd3c:     	ldr	w8, [x23, #0xc]
1007fbd40:     	cbz	w8, 0x1007fbd64 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x158>
1007fbd44:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007fbd48:     	ldr	w10, [x9, #0xad0]
1007fbd4c:     	cmp	w8, w10
1007fbd50:     	b.ne	0x1007fbd88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x17c>
1007fbd54:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fbd58:     	ldr	x0, [x8, #0x588]
1007fbd5c:     	tbz	x0, #0x3f, 0x1007fbdac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x1a0>
1007fbd60:     	b	0x1007fbe0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x200>
1007fbd64:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007fbd68:     	ldr	w8, [x9, #0xacc]
1007fbd6c:     	add	w10, w8, #0x1
1007fbd70:     	str	w10, [x9, #0xacc]
1007fbd74:     	str	w8, [x23, #0xc]
1007fbd78:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007fbd7c:     	ldr	w10, [x9, #0xad0]
1007fbd80:     	cmp	w8, w10
1007fbd84:     	b.eq	0x1007fbd54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x148>
1007fbd88:     	str	w8, [x9, #0xad0]
1007fbd8c:     	adrp	x24, 0x102604000 <__MergedGlobals.83+0x480>
1007fbd90:     	add	x24, x24, #0x588
1007fbd94:     	ldr	x1, [x24, #0x1e0]
1007fbd98:     	ldr	x2, [x1, #0x18]
1007fbd9c:     	mov	x0, x23
1007fbda0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007fbda4:     	str	x0, [x24]
1007fbda8:     	tbnz	x0, #0x3f, 0x1007fbe0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x200>
1007fbdac:     	ldrb	w8, [x23, #0x9]
1007fbdb0:     	mov	w9, #0x1                ; =1
1007fbdb4:     	lsl	x8, x9, x8
1007fbdb8:     	add	x8, x23, x8
1007fbdbc:     	add	x26, x8, #0x20
1007fbdc0:     	add	x8, x26, x0, lsl #4
1007fbdc4:     	ldr	x24, [x8, #0x8]
1007fbdc8:     	cbnz	x24, 0x1007fbe70 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x264>
1007fbdcc:     	adrp	x24, 0x102604000 <__MergedGlobals.83+0x480>
1007fbdd0:     	add	x24, x24, #0x588
1007fbdd4:     	ldr	x1, [x24, #0x1e0]
1007fbdd8:     	ldr	x2, [x1, #0x18]
1007fbddc:     	mov	x0, x23
1007fbde0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007fbde4:     	str	x0, [x24]
1007fbde8:     	tbnz	x0, #0x3f, 0x1007fbe0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x200>
1007fbdec:     	add	x8, x26, x0, lsl #4
1007fbdf0:     	ldr	x24, [x8, #0x8]
1007fbdf4:     	b	0x1007fbe08 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x1fc>
1007fbdf8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fbdfc:     	ldr	x1, [x8, #0x768]
1007fbe00:     	bl	0x1007f736c <_GET_STRING_DICT_VALUE>
1007fbe04:     	mov	x24, x0
1007fbe08:     	cbnz	x24, 0x1007fbe70 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x264>
1007fbe0c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007fbe10:     	add	x8, x8, #0x390
1007fbe14:     	ldr	x23, [x8]
1007fbe18:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
1007fbe1c:     	ldr	x24, [x26, #0x768]
1007fbe20:     	ldr	x2, [x24, #0x18]
1007fbe24:     	cmn	x2, #0x1
1007fbe28:     	b.ne	0x1007fbe44 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x238>
1007fbe2c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fbe30:     	ldr	x8, [x8, #0x2c0]
1007fbe34:     	ldr	x8, [x8, #0x78]
1007fbe38:     	mov	x0, x24
1007fbe3c:     	blr	x8
1007fbe40:     	mov	x2, x0
1007fbe44:     	ldr	x8, [x23, #0x20]
1007fbe48:     	ldrb	w8, [x8, #0xa]
1007fbe4c:     	cbz	w8, 0x1007fbfc0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x3b4>
1007fbe50:     	add	x3, sp, #0x30
1007fbe54:     	mov	x0, x23
1007fbe58:     	mov	x1, x24
1007fbe5c:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1007fbe60:     	ldr	x8, [sp, #0x30]
1007fbe64:     	cbz	x8, 0x1007fbfd8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x3cc>
1007fbe68:     	ldr	x24, [x8]
1007fbe6c:     	cbz	x24, 0x1007fbfd8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x3cc>
1007fbe70:     	mov	x0, x21
1007fbe74:     	mov	w1, #0x1                ; =1
1007fbe78:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1007fbe7c:     	ldr	x8, [x20]
1007fbe80:     	add	x8, x8, #0x1
1007fbe84:     	str	x8, [x20]
1007fbe88:     	str	x20, [x0, #0x18]
1007fbe8c:     	ldr	x8, [x24]
1007fbe90:     	add	x8, x8, #0x1
1007fbe94:     	str	x8, [x24]
1007fbe98:     	ldr	x8, [x19]
1007fbe9c:     	add	x8, x8, #0x1
1007fbea0:     	str	x8, [x19]
1007fbea4:     	stp	x24, x0, [sp, #0x30]
1007fbea8:     	str	x19, [sp, #0x40]
1007fbeac:     	add	x1, sp, #0x30
1007fbeb0:     	mov	x0, x21
1007fbeb4:     	bl	0x10055d098 <_impl___main__$$$helper_function_complex_call_helper_pos_star_dict>
1007fbeb8:     	cbz	x0, 0x1007fbf1c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x310>
1007fbebc:     	mov	x23, x0
1007fbec0:     	ldr	x8, [x21, #0x38]
1007fbec4:     	ldr	x9, [x8, #0x8]
1007fbec8:     	ldp	x21, x9, [x9, #0x28]
1007fbecc:     	str	x9, [x8, #0x8]
1007fbed0:     	mov	w8, #-0x1               ; =-1
1007fbed4:     	str	w8, [x21, #0x40]
1007fbed8:     	ldr	x0, [x21, #0x10]
1007fbedc:     	cbz	x0, 0x1007fbef4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x2e8>
1007fbee0:     	str	xzr, [x21, #0x10]
1007fbee4:     	ldr	x8, [x0]
1007fbee8:     	subs	x8, x8, #0x1
1007fbeec:     	str	x8, [x0]
1007fbef0:     	b.eq	0x1007fbf6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x360>
1007fbef4:     	ldr	x8, [x21]
1007fbef8:     	subs	x8, x8, #0x1
1007fbefc:     	str	x8, [x21]
1007fbf00:     	b.eq	0x1007fbf88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x37c>
1007fbf04:     	str	xzr, [x21, #0x88]
1007fbf08:     	ldr	x8, [x20]
1007fbf0c:     	subs	x8, x8, #0x1
1007fbf10:     	str	x8, [x20]
1007fbf14:     	b.ne	0x1007fc13c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x530>
1007fbf18:     	b	0x1007fbfac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x3a0>
1007fbf1c:     	ldr	q0, [x21, #0x60]
1007fbf20:     	str	q0, [sp, #0x10]
1007fbf24:     	ldr	x23, [x21, #0x70]
1007fbf28:     	str	x23, [sp, #0x20]
1007fbf2c:     	stp	xzr, xzr, [x21, #0x68]
1007fbf30:     	str	xzr, [x21, #0x60]
1007fbf34:     	cbz	x23, 0x1007fbff0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x3e4>
1007fbf38:     	ldr	x8, [x23, #0x18]
1007fbf3c:     	cmp	x8, x22
1007fbf40:     	b.eq	0x1007fc030 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x424>
1007fbf44:     	mov	x0, x22
1007fbf48:     	mov	w1, #0x86               ; =134
1007fbf4c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007fbf50:     	str	x23, [x0, #0x10]
1007fbf54:     	ldr	x8, [x23]
1007fbf58:     	add	x8, x8, #0x1
1007fbf5c:     	str	x8, [x23]
1007fbf60:     	ldr	x8, [sp, #0x20]
1007fbf64:     	cbnz	x8, 0x1007fc004 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x3f8>
1007fbf68:     	b	0x1007fc02c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x420>
1007fbf6c:     	ldr	x8, [x0, #0x8]
1007fbf70:     	ldr	x8, [x8, #0x30]
1007fbf74:     	blr	x8
1007fbf78:     	ldr	x8, [x21]
1007fbf7c:     	subs	x8, x8, #0x1
1007fbf80:     	str	x8, [x21]
1007fbf84:     	b.ne	0x1007fbf04 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x2f8>
1007fbf88:     	ldr	x8, [x21, #0x8]
1007fbf8c:     	ldr	x8, [x8, #0x30]
1007fbf90:     	mov	x0, x21
1007fbf94:     	blr	x8
1007fbf98:     	str	xzr, [x21, #0x88]
1007fbf9c:     	ldr	x8, [x20]
1007fbfa0:     	subs	x8, x8, #0x1
1007fbfa4:     	str	x8, [x20]
1007fbfa8:     	b.ne	0x1007fc13c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x530>
1007fbfac:     	ldr	x8, [x20, #0x8]
1007fbfb0:     	ldr	x8, [x8, #0x30]
1007fbfb4:     	mov	x0, x20
1007fbfb8:     	blr	x8
1007fbfbc:     	b	0x1007fc13c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x530>
1007fbfc0:     	add	x3, sp, #0x30
1007fbfc4:     	mov	x0, x23
1007fbfc8:     	mov	x1, x24
1007fbfcc:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1007fbfd0:     	ldr	x8, [sp, #0x30]
1007fbfd4:     	cbnz	x8, 0x1007fbe68 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x25c>
1007fbfd8:     	ldr	x2, [x26, #0x768]
1007fbfdc:     	add	x1, sp, #0x10
1007fbfe0:     	mov	x0, x21
1007fbfe4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007fbfe8:     	ldr	x23, [sp, #0x20]
1007fbfec:     	cbnz	x23, 0x1007fbf38 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x32c>
1007fbff0:     	mov	x0, x22
1007fbff4:     	mov	w1, #0x86               ; =134
1007fbff8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007fbffc:     	ldr	x8, [sp, #0x20]
1007fc000:     	cbz	x8, 0x1007fc02c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x420>
1007fc004:     	ldr	x9, [x8]
1007fc008:     	subs	x9, x9, #0x1
1007fc00c:     	str	x9, [x8]
1007fc010:     	b.ne	0x1007fc02c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x420>
1007fc014:     	ldr	x9, [x8, #0x8]
1007fc018:     	ldr	x9, [x9, #0x30]
1007fc01c:     	mov	x23, x0
1007fc020:     	mov	x0, x8
1007fc024:     	blr	x9
1007fc028:     	mov	x0, x23
1007fc02c:     	str	x0, [sp, #0x20]
1007fc030:     	stp	x20, x19, [sp]
1007fc034:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007fc038:     	add	x1, x1, #0x9e6
1007fc03c:     	mov	x0, x22
1007fc040:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007fc044:     	ldr	x0, [x25, #0x580]
1007fc048:     	cmp	x22, x0
1007fc04c:     	b.ne	0x1007fc070 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x464>
1007fc050:     	ldr	x8, [x0]
1007fc054:     	subs	x8, x8, #0x1
1007fc058:     	str	x8, [x0]
1007fc05c:     	b.ne	0x1007fc06c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x460>
1007fc060:     	ldr	x8, [x0, #0x8]
1007fc064:     	ldr	x8, [x8, #0x30]
1007fc068:     	blr	x8
1007fc06c:     	str	xzr, [x25, #0x580]
1007fc070:     	ldr	x8, [x21, #0x38]
1007fc074:     	ldr	x9, [x8, #0x8]
1007fc078:     	ldp	x22, x9, [x9, #0x28]
1007fc07c:     	str	x9, [x8, #0x8]
1007fc080:     	mov	w8, #-0x1               ; =-1
1007fc084:     	str	w8, [x22, #0x40]
1007fc088:     	ldr	x0, [x22, #0x10]
1007fc08c:     	cbz	x0, 0x1007fc0a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x498>
1007fc090:     	str	xzr, [x22, #0x10]
1007fc094:     	ldr	x8, [x0]
1007fc098:     	subs	x8, x8, #0x1
1007fc09c:     	str	x8, [x0]
1007fc0a0:     	b.eq	0x1007fc194 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x588>
1007fc0a4:     	ldr	x8, [x22]
1007fc0a8:     	subs	x8, x8, #0x1
1007fc0ac:     	str	x8, [x22]
1007fc0b0:     	b.eq	0x1007fc1b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x5a4>
1007fc0b4:     	str	xzr, [x22, #0x88]
1007fc0b8:     	ldr	x8, [x20]
1007fc0bc:     	subs	x8, x8, #0x1
1007fc0c0:     	str	x8, [x20]
1007fc0c4:     	b.eq	0x1007fc1d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x5c8>
1007fc0c8:     	ldr	x8, [x19]
1007fc0cc:     	subs	x8, x8, #0x1
1007fc0d0:     	str	x8, [x19]
1007fc0d4:     	b.eq	0x1007fc1f4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x5e8>
1007fc0d8:     	ldr	x8, [sp, #0x20]
1007fc0dc:     	ldp	x0, x20, [x21, #0x60]
1007fc0e0:     	ldr	x19, [x21, #0x70]
1007fc0e4:     	ldr	q0, [sp, #0x10]
1007fc0e8:     	str	q0, [x21, #0x60]
1007fc0ec:     	str	x8, [x21, #0x70]
1007fc0f0:     	cbz	x0, 0x1007fc110 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x504>
1007fc0f4:     	ldr	x8, [x0]
1007fc0f8:     	subs	x8, x8, #0x1
1007fc0fc:     	str	x8, [x0]
1007fc100:     	b.ne	0x1007fc110 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x504>
1007fc104:     	ldr	x8, [x0, #0x8]
1007fc108:     	ldr	x8, [x8, #0x30]
1007fc10c:     	blr	x8
1007fc110:     	cbz	x20, 0x1007fc134 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x528>
1007fc114:     	ldr	x8, [x20]
1007fc118:     	subs	x8, x8, #0x1
1007fc11c:     	str	x8, [x20]
1007fc120:     	b.ne	0x1007fc134 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x528>
1007fc124:     	ldr	x8, [x20, #0x8]
1007fc128:     	ldr	x8, [x8, #0x30]
1007fc12c:     	mov	x0, x20
1007fc130:     	blr	x8
1007fc134:     	mov	x23, #0x0               ; =0
1007fc138:     	cbz	x19, 0x1007fc15c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x550>
1007fc13c:     	ldr	x8, [x19]
1007fc140:     	subs	x8, x8, #0x1
1007fc144:     	str	x8, [x19]
1007fc148:     	b.ne	0x1007fc15c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x550>
1007fc14c:     	ldr	x8, [x19, #0x8]
1007fc150:     	ldr	x8, [x8, #0x30]
1007fc154:     	mov	x0, x19
1007fc158:     	blr	x8
1007fc15c:     	ldr	x8, [sp, #0x48]
1007fc160:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fc164:     	ldr	x9, [x9, #0x10]
1007fc168:     	ldr	x9, [x9]
1007fc16c:     	cmp	x9, x8
1007fc170:     	b.ne	0x1007fc208 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x5fc>
1007fc174:     	mov	x0, x23
1007fc178:     	ldp	x29, x30, [sp, #0x90]
1007fc17c:     	ldp	x20, x19, [sp, #0x80]
1007fc180:     	ldp	x22, x21, [sp, #0x70]
1007fc184:     	ldp	x24, x23, [sp, #0x60]
1007fc188:     	ldp	x26, x25, [sp, #0x50]
1007fc18c:     	add	sp, sp, #0xa0
1007fc190:     	ret
1007fc194:     	ldr	x8, [x0, #0x8]
1007fc198:     	ldr	x8, [x8, #0x30]
1007fc19c:     	blr	x8
1007fc1a0:     	ldr	x8, [x22]
1007fc1a4:     	subs	x8, x8, #0x1
1007fc1a8:     	str	x8, [x22]
1007fc1ac:     	b.ne	0x1007fc0b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x4a8>
1007fc1b0:     	ldr	x8, [x22, #0x8]
1007fc1b4:     	ldr	x8, [x8, #0x30]
1007fc1b8:     	mov	x0, x22
1007fc1bc:     	blr	x8
1007fc1c0:     	str	xzr, [x22, #0x88]
1007fc1c4:     	ldr	x8, [x20]
1007fc1c8:     	subs	x8, x8, #0x1
1007fc1cc:     	str	x8, [x20]
1007fc1d0:     	b.ne	0x1007fc0c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x4bc>
1007fc1d4:     	ldr	x8, [x20, #0x8]
1007fc1d8:     	ldr	x8, [x8, #0x30]
1007fc1dc:     	mov	x0, x20
1007fc1e0:     	blr	x8
1007fc1e4:     	ldr	x8, [x19]
1007fc1e8:     	subs	x8, x8, #0x1
1007fc1ec:     	str	x8, [x19]
1007fc1f0:     	b.ne	0x1007fc0d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x4cc>
1007fc1f4:     	ldr	x8, [x19, #0x8]
1007fc1f8:     	ldr	x8, [x8, #0x30]
1007fc1fc:     	mov	x0, x19
1007fc200:     	blr	x8
1007fc204:     	b	0x1007fc0d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__9_text_stream_protocol+0x4cc>
1007fc208:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001007fc20c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__10_model_catalog_initialize_request>:
1007fc20c:     	stp	x24, x23, [sp, #-0x40]!
1007fc210:     	stp	x22, x21, [sp, #0x10]
1007fc214:     	stp	x20, x19, [sp, #0x20]
1007fc218:     	stp	x29, x30, [sp, #0x30]
1007fc21c:     	add	x29, sp, #0x30
1007fc220:     	mov	x21, x0
1007fc224:     	ldr	x19, [x2]
1007fc228:     	adrp	x23, 0x102604000 <__MergedGlobals.83+0x480>
1007fc22c:     	add	x23, x23, #0x770
1007fc230:     	ldr	x22, [x23]
1007fc234:     	mov	w0, #0x3                ; =3
1007fc238:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007fc23c:     	mov	x20, x0
1007fc240:     	mov	x1, x22
1007fc244:     	mov	x2, x19
1007fc248:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fc24c:     	ldp	x1, x2, [x23, #0x8]
1007fc250:     	mov	x0, x20
1007fc254:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fc258:     	ldp	x22, x1, [x23, #0x18]
1007fc25c:     	mov	x0, x21
1007fc260:     	bl	0x10240e5d4 <_DEEP_COPY_DICT>
1007fc264:     	mov	x21, x0
1007fc268:     	mov	x0, x20
1007fc26c:     	mov	x1, x22
1007fc270:     	mov	x2, x21
1007fc274:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fc278:     	ldr	x8, [x21]
1007fc27c:     	subs	x8, x8, #0x1
1007fc280:     	str	x8, [x21]
1007fc284:     	b.eq	0x1007fc2b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__10_model_catalog_initialize_request+0xa4>
1007fc288:     	ldr	x8, [x19]
1007fc28c:     	subs	x8, x8, #0x1
1007fc290:     	str	x8, [x19]
1007fc294:     	b.eq	0x1007fc2d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__10_model_catalog_initialize_request+0xc4>
1007fc298:     	mov	x0, x20
1007fc29c:     	ldp	x29, x30, [sp, #0x30]
1007fc2a0:     	ldp	x20, x19, [sp, #0x20]
1007fc2a4:     	ldp	x22, x21, [sp, #0x10]
1007fc2a8:     	ldp	x24, x23, [sp], #0x40
1007fc2ac:     	ret
1007fc2b0:     	ldr	x8, [x21, #0x8]
1007fc2b4:     	ldr	x8, [x8, #0x30]
1007fc2b8:     	mov	x0, x21
1007fc2bc:     	blr	x8
1007fc2c0:     	ldr	x8, [x19]
1007fc2c4:     	subs	x8, x8, #0x1
1007fc2c8:     	str	x8, [x19]
1007fc2cc:     	b.ne	0x1007fc298 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__10_model_catalog_initialize_request+0x8c>
1007fc2d0:     	ldr	x8, [x19, #0x8]
1007fc2d4:     	ldr	x8, [x8, #0x30]
1007fc2d8:     	mov	x0, x19
1007fc2dc:     	blr	x8
1007fc2e0:     	mov	x0, x20
1007fc2e4:     	ldp	x29, x30, [sp, #0x30]
1007fc2e8:     	ldp	x20, x19, [sp, #0x20]
1007fc2ec:     	ldp	x22, x21, [sp, #0x10]
1007fc2f0:     	ldp	x24, x23, [sp], #0x40
1007fc2f4:     	ret

00000001007fc2f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__11_model_catalog_initialized_notification>:
1007fc2f8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fc2fc:     	ldr	x1, [x8, #0x798]
1007fc300:     	b	0x10240e5d4 <_DEEP_COPY_DICT>

00000001007fc304 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__12_model_catalog_request>:
1007fc304:     	stp	x24, x23, [sp, #-0x40]!
1007fc308:     	stp	x22, x21, [sp, #0x10]
1007fc30c:     	stp	x20, x19, [sp, #0x20]
1007fc310:     	stp	x29, x30, [sp, #0x30]
1007fc314:     	add	x29, sp, #0x30
1007fc318:     	mov	x21, x0
1007fc31c:     	ldr	x19, [x2]
1007fc320:     	adrp	x23, 0x102604000 <__MergedGlobals.83+0x480>
1007fc324:     	add	x23, x23, #0x770
1007fc328:     	ldr	x22, [x23]
1007fc32c:     	mov	w0, #0x3                ; =3
1007fc330:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007fc334:     	mov	x20, x0
1007fc338:     	mov	x1, x22
1007fc33c:     	mov	x2, x19
1007fc340:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fc344:     	ldr	x1, [x23, #0x8]
1007fc348:     	ldr	x2, [x23, #0x30]
1007fc34c:     	mov	x0, x20
1007fc350:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fc354:     	ldr	x22, [x23, #0x18]
1007fc358:     	ldr	x1, [x23, #0x38]
1007fc35c:     	mov	x0, x21
1007fc360:     	bl	0x10240e0dc <_DICT_COPY>
1007fc364:     	mov	x21, x0
1007fc368:     	mov	x0, x20
1007fc36c:     	mov	x1, x22
1007fc370:     	mov	x2, x21
1007fc374:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fc378:     	ldr	x8, [x21]
1007fc37c:     	subs	x8, x8, #0x1
1007fc380:     	str	x8, [x21]
1007fc384:     	b.eq	0x1007fc3b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__12_model_catalog_request+0xac>
1007fc388:     	ldr	x8, [x19]
1007fc38c:     	subs	x8, x8, #0x1
1007fc390:     	str	x8, [x19]
1007fc394:     	b.eq	0x1007fc3d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__12_model_catalog_request+0xcc>
1007fc398:     	mov	x0, x20
1007fc39c:     	ldp	x29, x30, [sp, #0x30]
1007fc3a0:     	ldp	x20, x19, [sp, #0x20]
1007fc3a4:     	ldp	x22, x21, [sp, #0x10]
1007fc3a8:     	ldp	x24, x23, [sp], #0x40
1007fc3ac:     	ret
1007fc3b0:     	ldr	x8, [x21, #0x8]
1007fc3b4:     	ldr	x8, [x8, #0x30]
1007fc3b8:     	mov	x0, x21
1007fc3bc:     	blr	x8
1007fc3c0:     	ldr	x8, [x19]
1007fc3c4:     	subs	x8, x8, #0x1
1007fc3c8:     	str	x8, [x19]
1007fc3cc:     	b.ne	0x1007fc398 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__12_model_catalog_request+0x94>
1007fc3d0:     	ldr	x8, [x19, #0x8]
1007fc3d4:     	ldr	x8, [x8, #0x30]
1007fc3d8:     	mov	x0, x19
1007fc3dc:     	blr	x8
1007fc3e0:     	mov	x0, x20
1007fc3e4:     	ldp	x29, x30, [sp, #0x30]
1007fc3e8:     	ldp	x20, x19, [sp, #0x20]
1007fc3ec:     	ldp	x22, x21, [sp, #0x10]
1007fc3f0:     	ldp	x24, x23, [sp], #0x40
1007fc3f4:     	ret

00000001007fc3f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog>:
1007fc3f8:     	stp	x28, x27, [sp, #-0x60]!
1007fc3fc:     	stp	x26, x25, [sp, #0x10]
1007fc400:     	stp	x24, x23, [sp, #0x20]
1007fc404:     	stp	x22, x21, [sp, #0x30]
1007fc408:     	stp	x20, x19, [sp, #0x40]
1007fc40c:     	stp	x29, x30, [sp, #0x50]
1007fc410:     	add	x29, sp, #0x50
1007fc414:     	sub	sp, sp, #0x1c0
1007fc418:     	mov	x21, x0
1007fc41c:     	ldp	x23, x20, [x2]
1007fc420:     	stp	xzr, xzr, [x29, #-0x70]
1007fc424:     	stur	xzr, [x29, #-0x60]
1007fc428:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fc42c:     	ldr	x24, [x8, #0x590]
1007fc430:     	cbz	x24, 0x1007fc470 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x78>
1007fc434:     	ldr	x8, [x24]
1007fc438:     	cmp	x8, #0x2
1007fc43c:     	b.lt	0x1007fc44c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x54>
1007fc440:     	sub	x8, x8, #0x1
1007fc444:     	str	x8, [x24]
1007fc448:     	b	0x1007fc470 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x78>
1007fc44c:     	ldr	x9, [x24, #0x10]
1007fc450:     	cbz	x9, 0x1007fc498 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xa0>
1007fc454:     	subs	x8, x8, #0x1
1007fc458:     	str	x8, [x24]
1007fc45c:     	b.ne	0x1007fc470 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x78>
1007fc460:     	ldr	x8, [x24, #0x8]
1007fc464:     	ldr	x8, [x8, #0x30]
1007fc468:     	mov	x0, x24
1007fc46c:     	blr	x8
1007fc470:     	adrp	x19, 0x102604000 <__MergedGlobals.83+0x480>
1007fc474:     	add	x19, x19, #0x520
1007fc478:     	ldr	x1, [x19]
1007fc47c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007fc480:     	ldr	x2, [x8, #0xad0]
1007fc484:     	mov	x0, x21
1007fc488:     	mov	w3, #0x80               ; =128
1007fc48c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007fc490:     	mov	x24, x0
1007fc494:     	str	x0, [x19, #0x70]
1007fc498:     	ldr	x9, [x21, #0x38]
1007fc49c:     	add	x10, x24, #0x58
1007fc4a0:     	ldr	x8, [x9, #0x8]
1007fc4a4:     	str	x8, [x24, #0x88]
1007fc4a8:     	str	x10, [x9, #0x8]
1007fc4ac:     	cbz	x8, 0x1007fc4f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x100>
1007fc4b0:     	ldrb	w9, [x8, #0x45]
1007fc4b4:     	cmp	w9, #0x1
1007fc4b8:     	b.eq	0x1007fc4d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xe0>
1007fc4bc:     	ldr	x9, [x8, #0x38]
1007fc4c0:     	ldr	x10, [x8, #0x20]
1007fc4c4:     	ldrsw	x11, [x10, #0xa8]
1007fc4c8:     	add	x10, x10, x11, lsl #1
1007fc4cc:     	add	x10, x10, #0xb8
1007fc4d0:     	cmp	x9, x10
1007fc4d4:     	b.lo	0x1007fc4f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x100>
1007fc4d8:     	ldr	x9, [x24, #0x80]
1007fc4dc:     	cbz	x9, 0x1007fc4f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x100>
1007fc4e0:     	ldr	x8, [x8, #0x28]
1007fc4e4:     	str	x8, [x9, #0x10]
1007fc4e8:     	cbz	x8, 0x1007fc4f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x100>
1007fc4ec:     	ldr	x9, [x8]
1007fc4f0:     	add	x9, x9, #0x1
1007fc4f4:     	str	x9, [x8]
1007fc4f8:     	str	wzr, [x24, #0x40]
1007fc4fc:     	ldr	x8, [x24]
1007fc500:     	add	x8, x8, #0x1
1007fc504:     	str	x8, [x24]
1007fc508:     	bl	0x1007ff9ec <_module_var_accessor_backend$services$cli_providers$codex_cli_adapter$Mapping>
1007fc50c:     	str	x20, [sp, #0xd8]
1007fc510:     	stp	x21, x23, [x29, #-0x100]
1007fc514:     	cbz	x0, 0x1007fe74c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2354>
1007fc518:     	mov	x1, x0
1007fc51c:     	mov	x0, x20
1007fc520:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007fc524:     	cbz	w0, 0x1007fc588 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x190>
1007fc528:     	cmn	w0, #0x1
1007fc52c:     	b.ne	0x1007fc5fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x204>
1007fc530:     	mov	x0, #0x0                ; =0
1007fc534:     	mov	x23, #0x0               ; =0
1007fc538:     	mov	x9, #0x0                ; =0
1007fc53c:     	mov	x12, #0x0               ; =0
1007fc540:     	mov	x22, #0x0               ; =0
1007fc544:     	mov	x28, #0x0               ; =0
1007fc548:     	mov	x25, #0x0               ; =0
1007fc54c:     	mov	x14, #0x0               ; =0
1007fc550:     	mov	x13, #0x0               ; =0
1007fc554:     	mov	x27, #0x0               ; =0
1007fc558:     	mov	x16, #0x0               ; =0
1007fc55c:     	mov	x26, #0x0               ; =0
1007fc560:     	mov	x11, #0x0               ; =0
1007fc564:     	mov	x10, #0x0               ; =0
1007fc568:     	ldr	q0, [x21, #0x60]
1007fc56c:     	stur	q0, [x29, #-0x70]
1007fc570:     	ldr	x8, [x21, #0x70]
1007fc574:     	stur	x8, [x29, #-0x60]
1007fc578:     	stp	xzr, xzr, [x21, #0x68]
1007fc57c:     	str	xzr, [x21, #0x60]
1007fc580:     	mov	w1, #0xa4               ; =164
1007fc584:     	b	0x1007fc79c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3a4>
1007fc588:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fc58c:     	ldr	x2, [x8, #0x7b8]
1007fc590:     	mov	w8, #0xa5               ; =165
1007fc594:     	str	w8, [x24, #0x28]
1007fc598:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fc59c:     	ldr	x8, [x8, #0x1e8]
1007fc5a0:     	ldr	x1, [x8]
1007fc5a4:     	mov	x0, x21
1007fc5a8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007fc5ac:     	stur	x0, [x29, #-0x70]
1007fc5b0:     	sub	x1, x29, #0x70
1007fc5b4:     	mov	x0, x21
1007fc5b8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007fc5bc:     	mov	w1, #0xa5               ; =165
1007fc5c0:     	mov	x0, #0x0                ; =0
1007fc5c4:     	mov	x23, #0x0               ; =0
1007fc5c8:     	mov	x9, #0x0                ; =0
1007fc5cc:     	mov	x12, #0x0               ; =0
1007fc5d0:     	mov	x22, #0x0               ; =0
1007fc5d4:     	mov	x28, #0x0               ; =0
1007fc5d8:     	mov	x25, #0x0               ; =0
1007fc5dc:     	mov	x14, #0x0               ; =0
1007fc5e0:     	mov	x13, #0x0               ; =0
1007fc5e4:     	mov	x27, #0x0               ; =0
1007fc5e8:     	mov	x16, #0x0               ; =0
1007fc5ec:     	mov	x26, #0x0               ; =0
1007fc5f0:     	mov	x11, #0x0               ; =0
1007fc5f4:     	mov	x10, #0x0               ; =0
1007fc5f8:     	b	0x1007fc79c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3a4>
1007fc5fc:     	adrp	x22, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fc600:     	add	x22, x22, #0xf78
1007fc604:     	ldr	x2, [x22, #0x160]
1007fc608:     	mov	x0, x21
1007fc60c:     	mov	x1, x20
1007fc610:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fc614:     	cbz	x0, 0x1007fc6d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e0>
1007fc618:     	mov	x19, x0
1007fc61c:     	mov	w8, #0xa6               ; =166
1007fc620:     	str	w8, [x24, #0x28]
1007fc624:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fc628:     	ldr	x2, [x8, #0x7c0]
1007fc62c:     	mov	x0, x21
1007fc630:     	mov	x1, x19
1007fc634:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007fc638:     	ldr	x8, [x19]
1007fc63c:     	subs	x8, x8, #0x1
1007fc640:     	str	x8, [x19]
1007fc644:     	b.eq	0x1007fc6bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c4>
1007fc648:     	cbz	x0, 0x1007fc6d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e0>
1007fc64c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fc650:     	ldr	x1, [x1, #0x230]
1007fc654:     	str	x0, [sp, #0xb8]
1007fc658:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007fc65c:     	cbz	w0, 0x1007fc72c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x334>
1007fc660:     	cmn	w0, #0x1
1007fc664:     	b.ne	0x1007fccd0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x8d8>
1007fc668:     	mov	x0, #0x0                ; =0
1007fc66c:     	mov	x23, #0x0               ; =0
1007fc670:     	mov	x9, #0x0                ; =0
1007fc674:     	mov	x12, #0x0               ; =0
1007fc678:     	mov	x22, #0x0               ; =0
1007fc67c:     	mov	x28, #0x0               ; =0
1007fc680:     	mov	x25, #0x0               ; =0
1007fc684:     	mov	x14, #0x0               ; =0
1007fc688:     	mov	x13, #0x0               ; =0
1007fc68c:     	mov	x27, #0x0               ; =0
1007fc690:     	mov	x16, #0x0               ; =0
1007fc694:     	mov	x26, #0x0               ; =0
1007fc698:     	mov	x11, #0x0               ; =0
1007fc69c:     	ldr	q0, [x21, #0x60]
1007fc6a0:     	stur	q0, [x29, #-0x70]
1007fc6a4:     	ldr	x8, [x21, #0x70]
1007fc6a8:     	stur	x8, [x29, #-0x60]
1007fc6ac:     	stp	xzr, xzr, [x21, #0x68]
1007fc6b0:     	str	xzr, [x21, #0x60]
1007fc6b4:     	mov	w1, #0xa7               ; =167
1007fc6b8:     	b	0x1007fc798 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3a0>
1007fc6bc:     	ldr	x8, [x19, #0x8]
1007fc6c0:     	ldr	x8, [x8, #0x30]
1007fc6c4:     	mov	x20, x0
1007fc6c8:     	mov	x0, x19
1007fc6cc:     	blr	x8
1007fc6d0:     	mov	x0, x20
1007fc6d4:     	cbnz	x20, 0x1007fc64c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x254>
1007fc6d8:     	mov	x23, #0x0               ; =0
1007fc6dc:     	mov	x9, #0x0                ; =0
1007fc6e0:     	mov	x12, #0x0               ; =0
1007fc6e4:     	mov	x22, #0x0               ; =0
1007fc6e8:     	mov	x28, #0x0               ; =0
1007fc6ec:     	mov	x25, #0x0               ; =0
1007fc6f0:     	mov	x14, #0x0               ; =0
1007fc6f4:     	mov	x13, #0x0               ; =0
1007fc6f8:     	mov	x27, #0x0               ; =0
1007fc6fc:     	mov	x16, #0x0               ; =0
1007fc700:     	mov	x26, #0x0               ; =0
1007fc704:     	mov	x11, #0x0               ; =0
1007fc708:     	mov	x10, #0x0               ; =0
1007fc70c:     	ldr	q0, [x21, #0x60]
1007fc710:     	stur	q0, [x29, #-0x70]
1007fc714:     	ldr	x8, [x21, #0x70]
1007fc718:     	stur	x8, [x29, #-0x60]
1007fc71c:     	stp	xzr, xzr, [x21, #0x68]
1007fc720:     	str	xzr, [x21, #0x60]
1007fc724:     	mov	w1, #0xa6               ; =166
1007fc728:     	b	0x1007fc79c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3a4>
1007fc72c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fc730:     	ldr	x2, [x8, #0x7c8]
1007fc734:     	mov	w8, #0xa8               ; =168
1007fc738:     	str	w8, [x24, #0x28]
1007fc73c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fc740:     	ldr	x8, [x8, #0x1e8]
1007fc744:     	ldr	x1, [x8]
1007fc748:     	mov	x0, x21
1007fc74c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007fc750:     	stur	x0, [x29, #-0x70]
1007fc754:     	sub	x1, x29, #0x70
1007fc758:     	mov	x0, x21
1007fc75c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007fc760:     	mov	w1, #0xa8               ; =168
1007fc764:     	mov	x0, #0x0                ; =0
1007fc768:     	mov	x23, #0x0               ; =0
1007fc76c:     	mov	x9, #0x0                ; =0
1007fc770:     	mov	x12, #0x0               ; =0
1007fc774:     	mov	x22, #0x0               ; =0
1007fc778:     	mov	x28, #0x0               ; =0
1007fc77c:     	mov	x25, #0x0               ; =0
1007fc780:     	mov	x14, #0x0               ; =0
1007fc784:     	mov	x13, #0x0               ; =0
1007fc788:     	mov	x27, #0x0               ; =0
1007fc78c:     	mov	x16, #0x0               ; =0
1007fc790:     	mov	x26, #0x0               ; =0
1007fc794:     	mov	x11, #0x0               ; =0
1007fc798:     	ldr	x10, [sp, #0xb8]
1007fc79c:     	ldur	x19, [x29, #-0x60]
1007fc7a0:     	stp	x0, x14, [sp, #0x100]
1007fc7a4:     	stp	x25, x23, [sp, #0xf0]
1007fc7a8:     	cbz	x19, 0x1007fc804 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x40c>
1007fc7ac:     	ldr	x8, [x19, #0x18]
1007fc7b0:     	cmp	x8, x24
1007fc7b4:     	b.eq	0x1007fc898 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x4a0>
1007fc7b8:     	stp	x13, x16, [sp, #0xc8]
1007fc7bc:     	str	x28, [sp, #0xc0]
1007fc7c0:     	mov	x20, x12
1007fc7c4:     	mov	x21, x22
1007fc7c8:     	mov	x22, x27
1007fc7cc:     	mov	x27, x11
1007fc7d0:     	mov	x28, x26
1007fc7d4:     	mov	x26, x10
1007fc7d8:     	mov	x25, x9
1007fc7dc:     	mov	x23, x24
1007fc7e0:     	mov	x0, x24
1007fc7e4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007fc7e8:     	str	x19, [x0, #0x10]
1007fc7ec:     	ldr	x8, [x19]
1007fc7f0:     	add	x8, x8, #0x1
1007fc7f4:     	str	x8, [x19]
1007fc7f8:     	ldur	x8, [x29, #-0x60]
1007fc7fc:     	cbnz	x8, 0x1007fc83c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x444>
1007fc800:     	b	0x1007fc864 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x46c>
1007fc804:     	stp	x13, x16, [sp, #0xc8]
1007fc808:     	str	x28, [sp, #0xc0]
1007fc80c:     	mov	x20, x12
1007fc810:     	mov	x21, x22
1007fc814:     	mov	x22, x27
1007fc818:     	mov	x27, x11
1007fc81c:     	mov	x28, x26
1007fc820:     	mov	x26, x10
1007fc824:     	mov	x25, x9
1007fc828:     	mov	x23, x24
1007fc82c:     	mov	x0, x24
1007fc830:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007fc834:     	ldur	x8, [x29, #-0x60]
1007fc838:     	cbz	x8, 0x1007fc864 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x46c>
1007fc83c:     	ldr	x9, [x8]
1007fc840:     	subs	x9, x9, #0x1
1007fc844:     	str	x9, [x8]
1007fc848:     	b.ne	0x1007fc864 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x46c>
1007fc84c:     	ldr	x9, [x8, #0x8]
1007fc850:     	ldr	x9, [x9, #0x30]
1007fc854:     	mov	x19, x0
1007fc858:     	mov	x0, x8
1007fc85c:     	blr	x9
1007fc860:     	mov	x0, x19
1007fc864:     	stur	x0, [x29, #-0x60]
1007fc868:     	mov	x9, x25
1007fc86c:     	mov	x10, x26
1007fc870:     	mov	x26, x28
1007fc874:     	mov	x11, x27
1007fc878:     	mov	x27, x22
1007fc87c:     	mov	x22, x21
1007fc880:     	mov	x12, x20
1007fc884:     	ldp	x28, x13, [sp, #0xc0]
1007fc888:     	mov	x24, x23
1007fc88c:     	ldp	x0, x14, [sp, #0x100]
1007fc890:     	ldp	x25, x23, [sp, #0xf0]
1007fc894:     	ldr	x16, [sp, #0xd0]
1007fc898:     	stp	x23, x0, [sp, #0x70]
1007fc89c:     	stp	x12, x9, [sp, #0xe0]
1007fc8a0:     	stp	x12, x9, [sp, #0x60]
1007fc8a4:     	str	x22, [sp, #0xd0]
1007fc8a8:     	stp	x28, x22, [sp, #0x50]
1007fc8ac:     	mov	x21, x28
1007fc8b0:     	stp	x14, x25, [sp, #0x40]
1007fc8b4:     	mov	x25, x13
1007fc8b8:     	stp	x27, x13, [sp, #0x30]
1007fc8bc:     	mov	x22, x27
1007fc8c0:     	mov	x20, x16
1007fc8c4:     	stp	x26, x16, [sp, #0x20]
1007fc8c8:     	mov	x28, x26
1007fc8cc:     	mov	x27, x11
1007fc8d0:     	stp	x10, x11, [sp, #0x10]
1007fc8d4:     	mov	x26, x10
1007fc8d8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007fc8dc:     	add	x1, x1, #0xeab
1007fc8e0:     	ldr	x23, [sp, #0xd8]
1007fc8e4:     	str	x23, [sp, #0x8]
1007fc8e8:     	ldur	x8, [x29, #-0xf8]
1007fc8ec:     	str	x8, [sp]
1007fc8f0:     	mov	x0, x24
1007fc8f4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007fc8f8:     	adrp	x19, 0x102604000 <__MergedGlobals.83+0x480>
1007fc8fc:     	ldr	x0, [x19, #0x590]
1007fc900:     	cmp	x24, x0
1007fc904:     	b.ne	0x1007fc928 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x530>
1007fc908:     	ldr	x8, [x0]
1007fc90c:     	subs	x8, x8, #0x1
1007fc910:     	str	x8, [x0]
1007fc914:     	b.ne	0x1007fc924 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x52c>
1007fc918:     	ldr	x8, [x0, #0x8]
1007fc91c:     	ldr	x8, [x8, #0x30]
1007fc920:     	blr	x8
1007fc924:     	str	xzr, [x19, #0x590]
1007fc928:     	ldur	x8, [x29, #-0x100]
1007fc92c:     	ldr	x8, [x8, #0x38]
1007fc930:     	ldr	x9, [x8, #0x8]
1007fc934:     	ldp	x19, x9, [x9, #0x28]
1007fc938:     	str	x9, [x8, #0x8]
1007fc93c:     	mov	w8, #-0x1               ; =-1
1007fc940:     	str	w8, [x19, #0x40]
1007fc944:     	ldr	x0, [x19, #0x10]
1007fc948:     	cbz	x0, 0x1007fc960 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x568>
1007fc94c:     	str	xzr, [x19, #0x10]
1007fc950:     	ldr	x8, [x0]
1007fc954:     	subs	x8, x8, #0x1
1007fc958:     	str	x8, [x0]
1007fc95c:     	b.eq	0x1007fccb0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x8b8>
1007fc960:     	ldr	x8, [x19]
1007fc964:     	subs	x8, x8, #0x1
1007fc968:     	str	x8, [x19]
1007fc96c:     	b.ne	0x1007fc980 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x588>
1007fc970:     	ldr	x8, [x19, #0x8]
1007fc974:     	ldr	x8, [x8, #0x30]
1007fc978:     	mov	x0, x19
1007fc97c:     	blr	x8
1007fc980:     	str	xzr, [x19, #0x88]
1007fc984:     	ldur	q0, [x29, #-0x70]
1007fc988:     	stur	q0, [x29, #-0xf0]
1007fc98c:     	ldur	x8, [x29, #-0x60]
1007fc990:     	stur	x8, [x29, #-0xe0]
1007fc994:     	stp	xzr, xzr, [x29, #-0x70]
1007fc998:     	stur	xzr, [x29, #-0x60]
1007fc99c:     	cbz	x26, 0x1007fc9c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x5c8>
1007fc9a0:     	ldr	x8, [x26]
1007fc9a4:     	subs	x8, x8, #0x1
1007fc9a8:     	str	x8, [x26]
1007fc9ac:     	b.ne	0x1007fc9c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x5c8>
1007fc9b0:     	ldr	x8, [x26, #0x8]
1007fc9b4:     	ldr	x8, [x8, #0x30]
1007fc9b8:     	mov	x0, x26
1007fc9bc:     	blr	x8
1007fc9c0:     	cbz	x27, 0x1007fc9e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x5ec>
1007fc9c4:     	ldr	x8, [x27]
1007fc9c8:     	subs	x8, x8, #0x1
1007fc9cc:     	str	x8, [x27]
1007fc9d0:     	b.ne	0x1007fc9e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x5ec>
1007fc9d4:     	ldr	x8, [x27, #0x8]
1007fc9d8:     	ldr	x8, [x8, #0x30]
1007fc9dc:     	mov	x0, x27
1007fc9e0:     	blr	x8
1007fc9e4:     	mov	x24, x21
1007fc9e8:     	cbz	x28, 0x1007fca0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x614>
1007fc9ec:     	ldr	x8, [x28]
1007fc9f0:     	subs	x8, x8, #0x1
1007fc9f4:     	str	x8, [x28]
1007fc9f8:     	b.ne	0x1007fca0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x614>
1007fc9fc:     	ldr	x8, [x28, #0x8]
1007fca00:     	ldr	x8, [x8, #0x30]
1007fca04:     	mov	x0, x28
1007fca08:     	blr	x8
1007fca0c:     	cbz	x20, 0x1007fca30 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x638>
1007fca10:     	ldr	x8, [x20]
1007fca14:     	subs	x8, x8, #0x1
1007fca18:     	str	x8, [x20]
1007fca1c:     	b.ne	0x1007fca30 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x638>
1007fca20:     	ldr	x8, [x20, #0x8]
1007fca24:     	ldr	x8, [x8, #0x30]
1007fca28:     	mov	x0, x20
1007fca2c:     	blr	x8
1007fca30:     	cbz	x22, 0x1007fca54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x65c>
1007fca34:     	ldr	x8, [x22]
1007fca38:     	subs	x8, x8, #0x1
1007fca3c:     	str	x8, [x22]
1007fca40:     	b.ne	0x1007fca54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x65c>
1007fca44:     	ldr	x8, [x22, #0x8]
1007fca48:     	ldr	x8, [x8, #0x30]
1007fca4c:     	mov	x0, x22
1007fca50:     	blr	x8
1007fca54:     	ldur	x19, [x29, #-0xf8]
1007fca58:     	cbz	x25, 0x1007fca7c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x684>
1007fca5c:     	ldr	x8, [x25]
1007fca60:     	subs	x8, x8, #0x1
1007fca64:     	str	x8, [x25]
1007fca68:     	b.ne	0x1007fca7c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x684>
1007fca6c:     	ldr	x8, [x25, #0x8]
1007fca70:     	ldr	x8, [x8, #0x30]
1007fca74:     	mov	x0, x25
1007fca78:     	blr	x8
1007fca7c:     	ldr	x22, [sp, #0xd0]
1007fca80:     	ldr	x0, [sp, #0x108]
1007fca84:     	cbz	x0, 0x1007fcaa4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x6ac>
1007fca88:     	ldr	x8, [x0]
1007fca8c:     	subs	x8, x8, #0x1
1007fca90:     	str	x8, [x0]
1007fca94:     	b.ne	0x1007fcaa4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x6ac>
1007fca98:     	ldr	x8, [x0, #0x8]
1007fca9c:     	ldr	x8, [x8, #0x30]
1007fcaa0:     	blr	x8
1007fcaa4:     	ldur	x21, [x29, #-0x100]
1007fcaa8:     	ldr	x0, [sp, #0xf0]
1007fcaac:     	cbz	x0, 0x1007fcacc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x6d4>
1007fcab0:     	ldr	x8, [x0]
1007fcab4:     	subs	x8, x8, #0x1
1007fcab8:     	str	x8, [x0]
1007fcabc:     	b.ne	0x1007fcacc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x6d4>
1007fcac0:     	ldr	x8, [x0, #0x8]
1007fcac4:     	ldr	x8, [x8, #0x30]
1007fcac8:     	blr	x8
1007fcacc:     	cbz	x24, 0x1007fcaf0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x6f8>
1007fcad0:     	ldr	x8, [x24]
1007fcad4:     	subs	x8, x8, #0x1
1007fcad8:     	str	x8, [x24]
1007fcadc:     	b.ne	0x1007fcaf0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x6f8>
1007fcae0:     	ldr	x8, [x24, #0x8]
1007fcae4:     	ldr	x8, [x8, #0x30]
1007fcae8:     	mov	x0, x24
1007fcaec:     	blr	x8
1007fcaf0:     	cbz	x22, 0x1007fcb14 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x71c>
1007fcaf4:     	ldr	x8, [x22]
1007fcaf8:     	subs	x8, x8, #0x1
1007fcafc:     	str	x8, [x22]
1007fcb00:     	b.ne	0x1007fcb14 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x71c>
1007fcb04:     	ldr	x8, [x22, #0x8]
1007fcb08:     	ldr	x8, [x8, #0x30]
1007fcb0c:     	mov	x0, x22
1007fcb10:     	blr	x8
1007fcb14:     	ldr	x0, [sp, #0xe0]
1007fcb18:     	cbz	x0, 0x1007fcb38 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x740>
1007fcb1c:     	ldr	x8, [x0]
1007fcb20:     	subs	x8, x8, #0x1
1007fcb24:     	str	x8, [x0]
1007fcb28:     	b.ne	0x1007fcb38 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x740>
1007fcb2c:     	ldr	x8, [x0, #0x8]
1007fcb30:     	ldr	x8, [x8, #0x30]
1007fcb34:     	blr	x8
1007fcb38:     	ldr	x0, [sp, #0xe8]
1007fcb3c:     	cbz	x0, 0x1007fcb5c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x764>
1007fcb40:     	ldr	x8, [x0]
1007fcb44:     	subs	x8, x8, #0x1
1007fcb48:     	str	x8, [x0]
1007fcb4c:     	b.ne	0x1007fcb5c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x764>
1007fcb50:     	ldr	x8, [x0, #0x8]
1007fcb54:     	ldr	x8, [x8, #0x30]
1007fcb58:     	blr	x8
1007fcb5c:     	ldr	x0, [sp, #0xf8]
1007fcb60:     	cbz	x0, 0x1007fcb80 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x788>
1007fcb64:     	ldr	x8, [x0]
1007fcb68:     	subs	x8, x8, #0x1
1007fcb6c:     	str	x8, [x0]
1007fcb70:     	b.ne	0x1007fcb80 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x788>
1007fcb74:     	ldr	x8, [x0, #0x8]
1007fcb78:     	ldr	x8, [x8, #0x30]
1007fcb7c:     	blr	x8
1007fcb80:     	ldr	x0, [sp, #0x100]
1007fcb84:     	cbz	x0, 0x1007fcba4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x7ac>
1007fcb88:     	ldr	x8, [x0]
1007fcb8c:     	subs	x8, x8, #0x1
1007fcb90:     	str	x8, [x0]
1007fcb94:     	b.ne	0x1007fcba4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x7ac>
1007fcb98:     	ldr	x8, [x0, #0x8]
1007fcb9c:     	ldr	x8, [x8, #0x30]
1007fcba0:     	blr	x8
1007fcba4:     	ldur	q0, [x29, #-0xf0]
1007fcba8:     	stur	q0, [x29, #-0x70]
1007fcbac:     	ldur	x8, [x29, #-0xe0]
1007fcbb0:     	stur	x8, [x29, #-0x60]
1007fcbb4:     	ldr	x8, [x19]
1007fcbb8:     	subs	x8, x8, #0x1
1007fcbbc:     	str	x8, [x19]
1007fcbc0:     	b.eq	0x1007fcc7c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x884>
1007fcbc4:     	ldr	x8, [x23]
1007fcbc8:     	subs	x8, x8, #0x1
1007fcbcc:     	str	x8, [x23]
1007fcbd0:     	b.eq	0x1007fcc9c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x8a4>
1007fcbd4:     	ldur	x8, [x29, #-0x60]
1007fcbd8:     	ldp	x0, x20, [x21, #0x60]
1007fcbdc:     	ldr	x19, [x21, #0x70]
1007fcbe0:     	ldur	q0, [x29, #-0x70]
1007fcbe4:     	str	q0, [x21, #0x60]
1007fcbe8:     	str	x8, [x21, #0x70]
1007fcbec:     	cbz	x0, 0x1007fcc0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x814>
1007fcbf0:     	ldr	x8, [x0]
1007fcbf4:     	subs	x8, x8, #0x1
1007fcbf8:     	str	x8, [x0]
1007fcbfc:     	b.ne	0x1007fcc0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x814>
1007fcc00:     	ldr	x8, [x0, #0x8]
1007fcc04:     	ldr	x8, [x8, #0x30]
1007fcc08:     	blr	x8
1007fcc0c:     	cbz	x20, 0x1007fcc30 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x838>
1007fcc10:     	ldr	x8, [x20]
1007fcc14:     	subs	x8, x8, #0x1
1007fcc18:     	str	x8, [x20]
1007fcc1c:     	b.ne	0x1007fcc30 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x838>
1007fcc20:     	ldr	x8, [x20, #0x8]
1007fcc24:     	ldr	x8, [x8, #0x30]
1007fcc28:     	mov	x0, x20
1007fcc2c:     	blr	x8
1007fcc30:     	cbz	x19, 0x1007fcc58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x860>
1007fcc34:     	ldr	x8, [x19]
1007fcc38:     	subs	x8, x8, #0x1
1007fcc3c:     	str	x8, [x19]
1007fcc40:     	b.ne	0x1007fcc54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x85c>
1007fcc44:     	ldr	x8, [x19, #0x8]
1007fcc48:     	ldr	x8, [x8, #0x30]
1007fcc4c:     	mov	x0, x19
1007fcc50:     	blr	x8
1007fcc54:     	mov	x19, #0x0               ; =0
1007fcc58:     	mov	x0, x19
1007fcc5c:     	add	sp, sp, #0x1c0
1007fcc60:     	ldp	x29, x30, [sp, #0x50]
1007fcc64:     	ldp	x20, x19, [sp, #0x40]
1007fcc68:     	ldp	x22, x21, [sp, #0x30]
1007fcc6c:     	ldp	x24, x23, [sp, #0x20]
1007fcc70:     	ldp	x26, x25, [sp, #0x10]
1007fcc74:     	ldp	x28, x27, [sp], #0x60
1007fcc78:     	ret
1007fcc7c:     	ldr	x8, [x19, #0x8]
1007fcc80:     	ldr	x8, [x8, #0x30]
1007fcc84:     	mov	x0, x19
1007fcc88:     	blr	x8
1007fcc8c:     	ldr	x8, [x23]
1007fcc90:     	subs	x8, x8, #0x1
1007fcc94:     	str	x8, [x23]
1007fcc98:     	b.ne	0x1007fcbd4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x7dc>
1007fcc9c:     	ldr	x8, [x23, #0x8]
1007fcca0:     	ldr	x8, [x8, #0x30]
1007fcca4:     	mov	x0, x23
1007fcca8:     	blr	x8
1007fccac:     	b	0x1007fcbd4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x7dc>
1007fccb0:     	ldr	x8, [x0, #0x8]
1007fccb4:     	ldr	x8, [x8, #0x30]
1007fccb8:     	blr	x8
1007fccbc:     	ldr	x8, [x19]
1007fccc0:     	subs	x8, x8, #0x1
1007fccc4:     	str	x8, [x19]
1007fccc8:     	b.ne	0x1007fc980 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x588>
1007fcccc:     	b	0x1007fc970 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x578>
1007fccd0:     	mov	x0, x21
1007fccd4:     	mov	x1, #0x0                ; =0
1007fccd8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1007fccdc:     	str	x0, [sp, #0xb0]
1007fcce0:     	mov	x0, #0x0                ; =0
1007fcce4:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
1007fcce8:     	mov	x26, x0
1007fccec:     	ldr	x9, [x22, #0x48]
1007fccf0:     	ldr	x8, [x9]
1007fccf4:     	add	x8, x8, #0x1
1007fccf8:     	str	x9, [sp, #0xd0]
1007fccfc:     	str	x8, [x9]
1007fcd00:     	ldr	x0, [sp, #0xb8]
1007fcd04:     	bl	0x10249ee14 <_MAKE_ITERATOR>
1007fcd08:     	cbz	x0, 0x1007fe4b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x20c0>
1007fcd0c:     	mov	x20, x0
1007fcd10:     	ldur	x8, [x29, #-0xf8]
1007fcd14:     	cbz	x8, 0x1007fe504 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x210c>
1007fcd18:     	str	xzr, [sp, #0xa8]
1007fcd1c:     	mov	x23, #0x0               ; =0
1007fcd20:     	stp	xzr, xzr, [sp, #0xe0]
1007fcd24:     	mov	x22, #0x0               ; =0
1007fcd28:     	mov	x28, #0x0               ; =0
1007fcd2c:     	mov	x19, #0x0               ; =0
1007fcd30:     	mov	x9, #0x0                ; =0
1007fcd34:     	mov	x25, #0x0               ; =0
1007fcd38:     	mov	x27, #0x0               ; =0
1007fcd3c:     	ldr	x16, [sp, #0xd0]
1007fcd40:     	stp	x16, x19, [sp, #0x98]
1007fcd44:     	str	x9, [sp, #0xc0]
1007fcd48:     	mov	x19, x27
1007fcd4c:     	ldr	x8, [x20, #0x8]
1007fcd50:     	ldr	x8, [x8, #0xe0]
1007fcd54:     	cbz	x8, 0x1007fedf4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x29fc>
1007fcd58:     	mov	x0, x20
1007fcd5c:     	blr	x8
1007fcd60:     	cbz	x0, 0x1007fe5d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x21dc>
1007fcd64:     	mov	x27, x0
1007fcd68:     	cbz	x19, 0x1007fcdbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x9c4>
1007fcd6c:     	ldr	x8, [x19]
1007fcd70:     	subs	x8, x8, #0x1
1007fcd74:     	str	x8, [x19]
1007fcd78:     	b.ne	0x1007fcd8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x994>
1007fcd7c:     	ldr	x8, [x19, #0x8]
1007fcd80:     	ldr	x8, [x8, #0x30]
1007fcd84:     	mov	x0, x19
1007fcd88:     	blr	x8
1007fcd8c:     	ldr	x8, [x27]
1007fcd90:     	add	x8, x8, #0x1
1007fcd94:     	str	x8, [x27]
1007fcd98:     	ldr	x8, [x19]
1007fcd9c:     	subs	x8, x8, #0x1
1007fcda0:     	str	x8, [x19]
1007fcda4:     	b.ne	0x1007fcdc8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x9d0>
1007fcda8:     	ldr	x8, [x19, #0x8]
1007fcdac:     	ldr	x8, [x8, #0x30]
1007fcdb0:     	mov	x0, x19
1007fcdb4:     	blr	x8
1007fcdb8:     	b	0x1007fcdc8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x9d0>
1007fcdbc:     	ldr	x8, [x27]
1007fcdc0:     	add	x8, x8, #0x1
1007fcdc4:     	str	x8, [x27]
1007fcdc8:     	bl	0x1007ff9ec <_module_var_accessor_backend$services$cli_providers$codex_cli_adapter$Mapping>
1007fcdcc:     	cbz	x0, 0x1007fee00 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2a08>
1007fcdd0:     	mov	x1, x0
1007fcdd4:     	mov	x0, x27
1007fcdd8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007fcddc:     	mov	x19, x27
1007fcde0:     	cbz	w0, 0x1007fcd4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x954>
1007fcde4:     	cmn	w0, #0x1
1007fcde8:     	b.eq	0x1007fe714 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x231c>
1007fcdec:     	str	x23, [sp, #0x88]
1007fcdf0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fcdf4:     	ldr	x2, [x8, #0x608]
1007fcdf8:     	mov	x0, x21
1007fcdfc:     	ldur	x1, [x29, #-0xf8]
1007fce00:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fce04:     	cbz	x0, 0x1007fea2c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2634>
1007fce08:     	mov	x19, x0
1007fce0c:     	str	x20, [sp, #0x90]
1007fce10:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fce14:     	add	x8, x8, #0xf78
1007fce18:     	ldr	x2, [x8, #0x160]
1007fce1c:     	mov	x0, x21
1007fce20:     	mov	x1, x27
1007fce24:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fce28:     	cbz	x0, 0x1007fe960 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2568>
1007fce2c:     	mov	x23, x0
1007fce30:     	mov	w8, #0xb1               ; =177
1007fce34:     	str	w8, [x24, #0x28]
1007fce38:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fce3c:     	ldr	x2, [x8, #0x7d8]
1007fce40:     	mov	x0, x21
1007fce44:     	mov	x1, x23
1007fce48:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007fce4c:     	mov	x20, x0
1007fce50:     	ldr	x8, [x23]
1007fce54:     	subs	x8, x8, #0x1
1007fce58:     	str	x8, [x23]
1007fce5c:     	b.ne	0x1007fce70 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xa78>
1007fce60:     	ldr	x8, [x23, #0x8]
1007fce64:     	ldr	x8, [x8, #0x30]
1007fce68:     	mov	x0, x23
1007fce6c:     	blr	x8
1007fce70:     	cbz	x20, 0x1007fe960 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2568>
1007fce74:     	mov	x0, x20
1007fce78:     	bl	0x1007f8bb4 <_CHECK_IF_TRUE>
1007fce7c:     	cmp	w0, #0x1
1007fce80:     	b.eq	0x1007fcf10 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xb18>
1007fce84:     	cmn	w0, #0x1
1007fce88:     	b.eq	0x1007fee94 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2a9c>
1007fce8c:     	ldr	x8, [x20]
1007fce90:     	subs	x8, x8, #0x1
1007fce94:     	str	x8, [x20]
1007fce98:     	b.ne	0x1007fceac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xab4>
1007fce9c:     	ldr	x8, [x20, #0x8]
1007fcea0:     	ldr	x8, [x8, #0x30]
1007fcea4:     	mov	x0, x20
1007fcea8:     	blr	x8
1007fceac:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fceb0:     	add	x8, x8, #0xf78
1007fceb4:     	ldr	x2, [x8, #0x160]
1007fceb8:     	mov	x0, x21
1007fcebc:     	mov	x1, x27
1007fcec0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fcec4:     	cbz	x0, 0x1007fe960 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2568>
1007fcec8:     	mov	x23, x0
1007fcecc:     	mov	w8, #0xb1               ; =177
1007fced0:     	str	w8, [x24, #0x28]
1007fced4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fced8:     	ldr	x2, [x8, #0x7e0]
1007fcedc:     	mov	x0, x21
1007fcee0:     	mov	x1, x23
1007fcee4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007fcee8:     	mov	x20, x0
1007fceec:     	ldr	x8, [x23]
1007fcef0:     	subs	x8, x8, #0x1
1007fcef4:     	str	x8, [x23]
1007fcef8:     	b.ne	0x1007fcf0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xb14>
1007fcefc:     	ldr	x8, [x23, #0x8]
1007fcf00:     	ldr	x8, [x8, #0x30]
1007fcf04:     	mov	x0, x23
1007fcf08:     	blr	x8
1007fcf0c:     	cbz	x20, 0x1007fe960 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2568>
1007fcf10:     	mov	w8, #0xb0               ; =176
1007fcf14:     	str	w8, [x24, #0x28]
1007fcf18:     	mov	x0, x21
1007fcf1c:     	mov	x1, x19
1007fcf20:     	mov	x2, x20
1007fcf24:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007fcf28:     	mov	x23, x0
1007fcf2c:     	ldr	x8, [x19]
1007fcf30:     	subs	x8, x8, #0x1
1007fcf34:     	str	x8, [x19]
1007fcf38:     	b.eq	0x1007fcf54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xb5c>
1007fcf3c:     	ldr	x8, [x20]
1007fcf40:     	subs	x8, x8, #0x1
1007fcf44:     	str	x8, [x20]
1007fcf48:     	b.eq	0x1007fcf74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xb7c>
1007fcf4c:     	cbnz	x23, 0x1007fcf88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xb90>
1007fcf50:     	b	0x1007fec88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2890>
1007fcf54:     	ldr	x8, [x19, #0x8]
1007fcf58:     	ldr	x8, [x8, #0x30]
1007fcf5c:     	mov	x0, x19
1007fcf60:     	blr	x8
1007fcf64:     	ldr	x8, [x20]
1007fcf68:     	subs	x8, x8, #0x1
1007fcf6c:     	str	x8, [x20]
1007fcf70:     	b.ne	0x1007fcf4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xb54>
1007fcf74:     	ldr	x8, [x20, #0x8]
1007fcf78:     	ldr	x8, [x8, #0x30]
1007fcf7c:     	mov	x0, x20
1007fcf80:     	blr	x8
1007fcf84:     	cbz	x23, 0x1007fec88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2890>
1007fcf88:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fcf8c:     	ldr	x2, [x8, #0x670]
1007fcf90:     	mov	x0, x21
1007fcf94:     	mov	x1, x23
1007fcf98:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fcf9c:     	mov	x19, x0
1007fcfa0:     	ldr	x8, [x23]
1007fcfa4:     	subs	x8, x8, #0x1
1007fcfa8:     	str	x8, [x23]
1007fcfac:     	ldr	x20, [sp, #0x90]
1007fcfb0:     	b.ne	0x1007fcfc4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xbcc>
1007fcfb4:     	ldr	x8, [x23, #0x8]
1007fcfb8:     	ldr	x8, [x8, #0x30]
1007fcfbc:     	mov	x0, x23
1007fcfc0:     	blr	x8
1007fcfc4:     	cbz	x19, 0x1007fea2c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2634>
1007fcfc8:     	mov	w8, #0xb0               ; =176
1007fcfcc:     	str	w8, [x24, #0x28]
1007fcfd0:     	mov	x0, x21
1007fcfd4:     	mov	x1, x19
1007fcfd8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007fcfdc:     	ldr	x8, [x19]
1007fcfe0:     	subs	x8, x8, #0x1
1007fcfe4:     	str	x8, [x19]
1007fcfe8:     	str	x0, [sp, #0xc8]
1007fcfec:     	ldr	x23, [sp, #0x88]
1007fcff0:     	b.ne	0x1007fd008 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xc10>
1007fcff4:     	ldr	x8, [x19, #0x8]
1007fcff8:     	ldr	x8, [x8, #0x30]
1007fcffc:     	mov	x0, x19
1007fd000:     	blr	x8
1007fd004:     	ldr	x0, [sp, #0xc8]
1007fd008:     	cbz	x0, 0x1007fedb8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x29c0>
1007fd00c:     	cbz	x25, 0x1007fd034 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xc3c>
1007fd010:     	ldr	x8, [x25]
1007fd014:     	subs	x8, x8, #0x1
1007fd018:     	str	x8, [x25]
1007fd01c:     	b.ne	0x1007fd034 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xc3c>
1007fd020:     	ldr	x8, [x25, #0x8]
1007fd024:     	ldr	x8, [x8, #0x30]
1007fd028:     	mov	x0, x25
1007fd02c:     	blr	x8
1007fd030:     	ldr	x0, [sp, #0xc8]
1007fd034:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fd038:     	ldr	x8, [x8, #0x3a0]
1007fd03c:     	cmp	x0, x8
1007fd040:     	b.eq	0x1007fd0d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xcd8>
1007fd044:     	ldr	x10, [sp, #0xc8]
1007fd048:     	mov	x25, x10
1007fd04c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fd050:     	ldr	x8, [x8, #0x380]
1007fd054:     	cmp	x10, x8
1007fd058:     	b.eq	0x1007fcd48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x950>
1007fd05c:     	mov	x25, x10
1007fd060:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fd064:     	ldr	x8, [x8, #0x388]
1007fd068:     	cmp	x10, x8
1007fd06c:     	b.eq	0x1007fcd48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x950>
1007fd070:     	ldr	x8, [x10, #0x8]
1007fd074:     	ldr	x9, [x8, #0x60]
1007fd078:     	cbz	x9, 0x1007fd094 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xc9c>
1007fd07c:     	ldr	x9, [x9, #0x48]
1007fd080:     	cbz	x9, 0x1007fd094 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xc9c>
1007fd084:     	mov	x0, x10
1007fd088:     	blr	x9
1007fd08c:     	sxtw	x0, w0
1007fd090:     	b	0x1007fd0c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xcd0>
1007fd094:     	ldr	x9, [x8, #0x70]
1007fd098:     	cbz	x9, 0x1007fd0b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xcb8>
1007fd09c:     	ldr	x9, [x9]
1007fd0a0:     	cbz	x9, 0x1007fd0b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xcb8>
1007fd0a4:     	ldr	x0, [sp, #0xc8]
1007fd0a8:     	blr	x9
1007fd0ac:     	b	0x1007fd0c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xcd0>
1007fd0b0:     	ldr	x8, [x8, #0x68]
1007fd0b4:     	cbz	x8, 0x1007fd0d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xcd8>
1007fd0b8:     	ldr	x8, [x8]
1007fd0bc:     	cbz	x8, 0x1007fd0d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xcd8>
1007fd0c0:     	ldr	x0, [sp, #0xc8]
1007fd0c4:     	blr	x8
1007fd0c8:     	cmp	x0, #0x0
1007fd0cc:     	b.le	0x1007fd198 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xda0>
1007fd0d0:     	cbz	x26, 0x1007fee0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2a14>
1007fd0d4:     	mov	x0, x26
1007fd0d8:     	ldr	x25, [sp, #0xc8]
1007fd0dc:     	mov	x1, x25
1007fd0e0:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
1007fd0e4:     	cmp	w0, #0x1
1007fd0e8:     	b.eq	0x1007fcd48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x950>
1007fd0ec:     	cmn	w0, #0x1
1007fd0f0:     	b.eq	0x1007fefb4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2bbc>
1007fd0f4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fd0f8:     	ldr	x2, [x8, #0x7f0]
1007fd0fc:     	mov	x0, x21
1007fd100:     	ldur	x1, [x29, #-0xf8]
1007fd104:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fd108:     	cbz	x0, 0x1007feeec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2af4>
1007fd10c:     	mov	x20, x0
1007fd110:     	mov	w8, #0xb5               ; =181
1007fd114:     	str	w8, [x24, #0x28]
1007fd118:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fd11c:     	ldr	x2, [x8, #0x7f8]
1007fd120:     	mov	x0, x21
1007fd124:     	mov	x1, x20
1007fd128:     	ldr	x3, [sp, #0xc8]
1007fd12c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007fd130:     	mov	x19, x0
1007fd134:     	ldr	x8, [x20]
1007fd138:     	subs	x8, x8, #0x1
1007fd13c:     	str	x8, [x20]
1007fd140:     	b.ne	0x1007fd154 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xd5c>
1007fd144:     	ldr	x8, [x20, #0x8]
1007fd148:     	ldr	x8, [x8, #0x30]
1007fd14c:     	mov	x0, x20
1007fd150:     	blr	x8
1007fd154:     	cbz	x19, 0x1007feeec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2af4>
1007fd158:     	mov	x0, x19
1007fd15c:     	bl	0x1007f8bb4 <_CHECK_IF_TRUE>
1007fd160:     	ldr	x8, [x19]
1007fd164:     	subs	x8, x8, #0x1
1007fd168:     	str	x8, [x19]
1007fd16c:     	b.ne	0x1007fd188 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xd90>
1007fd170:     	ldr	x8, [x19, #0x8]
1007fd174:     	ldr	x8, [x8, #0x30]
1007fd178:     	mov	x20, x0
1007fd17c:     	mov	x0, x19
1007fd180:     	blr	x8
1007fd184:     	mov	x0, x20
1007fd188:     	ldr	x25, [sp, #0xc8]
1007fd18c:     	ldr	x20, [sp, #0x90]
1007fd190:     	cbz	w0, 0x1007fcd48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x950>
1007fd194:     	b	0x1007fd1a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xdb0>
1007fd198:     	ldr	x13, [sp, #0xc8]
1007fd19c:     	mov	x25, x13
1007fd1a0:     	cbz	x0, 0x1007fcd48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x950>
1007fd1a4:     	b	0x1007ff020 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c28>
1007fd1a8:     	cmn	w0, #0x1
1007fd1ac:     	b.eq	0x1007fefe8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2bf0>
1007fd1b0:     	mov	w8, #0xb7               ; =183
1007fd1b4:     	str	w8, [x24, #0x28]
1007fd1b8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fd1bc:     	ldr	x2, [x8, #0x800]
1007fd1c0:     	ldur	x0, [x29, #-0x100]
1007fd1c4:     	mov	x1, x26
1007fd1c8:     	ldr	x3, [sp, #0xc8]
1007fd1cc:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007fd1d0:     	cbz	x0, 0x1007ff178 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d80>
1007fd1d4:     	ldr	x8, [x0]
1007fd1d8:     	subs	x8, x8, #0x1
1007fd1dc:     	str	x8, [x0]
1007fd1e0:     	b.ne	0x1007fd1f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xdf8>
1007fd1e4:     	ldr	x8, [x0, #0x8]
1007fd1e8:     	ldr	x8, [x8, #0x30]
1007fd1ec:     	blr	x8
1007fd1f0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fd1f4:     	add	x8, x8, #0xf78
1007fd1f8:     	ldr	x2, [x8, #0x160]
1007fd1fc:     	ldur	x0, [x29, #-0x100]
1007fd200:     	mov	x1, x27
1007fd204:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fd208:     	cbz	x0, 0x1007ff068 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c70>
1007fd20c:     	mov	x20, x0
1007fd210:     	mov	w8, #0xb8               ; =184
1007fd214:     	str	w8, [x24, #0x28]
1007fd218:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fd21c:     	ldr	x2, [x8, #0x808]
1007fd220:     	ldur	x0, [x29, #-0x100]
1007fd224:     	mov	x1, x20
1007fd228:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007fd22c:     	mov	x19, x0
1007fd230:     	ldr	x8, [x20]
1007fd234:     	subs	x8, x8, #0x1
1007fd238:     	str	x8, [x20]
1007fd23c:     	b.ne	0x1007fd250 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xe58>
1007fd240:     	ldr	x8, [x20, #0x8]
1007fd244:     	ldr	x8, [x8, #0x30]
1007fd248:     	mov	x0, x20
1007fd24c:     	blr	x8
1007fd250:     	cbz	x19, 0x1007ff068 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c70>
1007fd254:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fd258:     	ldr	x8, [x8, #0x3a0]
1007fd25c:     	cmp	x19, x8
1007fd260:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fd264:     	ldr	x9, [x9, #0x380]
1007fd268:     	csel	x8, x8, x9, eq
1007fd26c:     	str	x8, [sp, #0x108]
1007fd270:     	ldr	x8, [x19]
1007fd274:     	subs	x8, x8, #0x1
1007fd278:     	str	x8, [x19]
1007fd27c:     	b.ne	0x1007fd290 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xe98>
1007fd280:     	ldr	x8, [x19, #0x8]
1007fd284:     	ldr	x8, [x8, #0x30]
1007fd288:     	mov	x0, x19
1007fd28c:     	blr	x8
1007fd290:     	ldr	x9, [sp, #0x108]
1007fd294:     	ldr	x8, [x9]
1007fd298:     	add	x8, x8, #0x1
1007fd29c:     	str	x8, [x9]
1007fd2a0:     	ldr	x8, [sp, #0xc0]
1007fd2a4:     	cbz	x8, 0x1007fd2cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xed4>
1007fd2a8:     	ldr	x9, [sp, #0xc0]
1007fd2ac:     	ldr	x8, [x9]
1007fd2b0:     	subs	x8, x8, #0x1
1007fd2b4:     	str	x8, [x9]
1007fd2b8:     	b.ne	0x1007fd2cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xed4>
1007fd2bc:     	ldr	x0, [sp, #0xc0]
1007fd2c0:     	ldr	x8, [x0, #0x8]
1007fd2c4:     	ldr	x8, [x8, #0x30]
1007fd2c8:     	blr	x8
1007fd2cc:     	ldr	x0, [sp, #0x108]
1007fd2d0:     	bl	0x1007f8bb4 <_CHECK_IF_TRUE>
1007fd2d4:     	cmp	w0, #0x1
1007fd2d8:     	b.ne	0x1007fd2f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xf00>
1007fd2dc:     	ldr	x8, [sp, #0x98]
1007fd2e0:     	cbz	x8, 0x1007ff3f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3000>
1007fd2e4:     	ldr	x0, [sp, #0x98]
1007fd2e8:     	bl	0x1007f8bb4 <_CHECK_IF_TRUE>
1007fd2ec:     	cbz	w0, 0x1007fd8a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x14ac>
1007fd2f0:     	cmn	w0, #0x1
1007fd2f4:     	b.eq	0x1007ff560 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3168>
1007fd2f8:     	ldr	x8, [sp, #0x98]
1007fd2fc:     	str	x8, [sp, #0x80]
1007fd300:     	ldur	x0, [x29, #-0x100]
1007fd304:     	mov	x1, #0x0                ; =0
1007fd308:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1007fd30c:     	str	x0, [sp, #0xf0]
1007fd310:     	ldr	x8, [sp, #0xa0]
1007fd314:     	cbz	x8, 0x1007fd33c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xf44>
1007fd318:     	ldr	x9, [sp, #0xa0]
1007fd31c:     	ldr	x8, [x9]
1007fd320:     	subs	x8, x8, #0x1
1007fd324:     	str	x8, [x9]
1007fd328:     	b.ne	0x1007fd33c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xf44>
1007fd32c:     	ldr	x0, [sp, #0xa0]
1007fd330:     	ldr	x8, [x0, #0x8]
1007fd334:     	ldr	x8, [x8, #0x30]
1007fd338:     	blr	x8
1007fd33c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fd340:     	add	x8, x8, #0xf78
1007fd344:     	ldr	x2, [x8, #0x160]
1007fd348:     	ldur	x0, [x29, #-0x100]
1007fd34c:     	mov	x1, x27
1007fd350:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fd354:     	cbz	x0, 0x1007ff08c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c94>
1007fd358:     	mov	x19, x0
1007fd35c:     	mov	w8, #0xbc               ; =188
1007fd360:     	str	w8, [x24, #0x28]
1007fd364:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fd368:     	ldr	x2, [x8, #0x818]
1007fd36c:     	ldur	x0, [x29, #-0x100]
1007fd370:     	mov	x1, x19
1007fd374:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007fd378:     	str	x0, [sp, #0xc0]
1007fd37c:     	ldr	x8, [x19]
1007fd380:     	subs	x8, x8, #0x1
1007fd384:     	str	x8, [x19]
1007fd388:     	b.ne	0x1007fd39c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xfa4>
1007fd38c:     	ldr	x8, [x19, #0x8]
1007fd390:     	ldr	x8, [x8, #0x30]
1007fd394:     	mov	x0, x19
1007fd398:     	blr	x8
1007fd39c:     	ldr	x8, [sp, #0xc0]
1007fd3a0:     	cbz	x8, 0x1007ff08c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c94>
1007fd3a4:     	cbz	x28, 0x1007fd3c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xfd0>
1007fd3a8:     	ldr	x8, [x28]
1007fd3ac:     	subs	x8, x8, #0x1
1007fd3b0:     	str	x8, [x28]
1007fd3b4:     	b.ne	0x1007fd3c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xfd0>
1007fd3b8:     	ldr	x8, [x28, #0x8]
1007fd3bc:     	ldr	x8, [x8, #0x30]
1007fd3c0:     	mov	x0, x28
1007fd3c4:     	blr	x8
1007fd3c8:     	ldr	x0, [sp, #0xc0]
1007fd3cc:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fd3d0:     	ldr	x1, [x1, #0x230]
1007fd3d4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007fd3d8:     	cbnz	w0, 0x1007fdc3c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1844>
1007fd3dc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fd3e0:     	ldr	x2, [x8, #0x608]
1007fd3e4:     	ldp	x0, x1, [x29, #-0x100]
1007fd3e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fd3ec:     	cbz	x0, 0x1007ff044 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c4c>
1007fd3f0:     	mov	x19, x0
1007fd3f4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fd3f8:     	add	x8, x8, #0xf78
1007fd3fc:     	ldr	x2, [x8, #0x160]
1007fd400:     	ldur	x0, [x29, #-0x100]
1007fd404:     	mov	x1, x27
1007fd408:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fd40c:     	cbz	x0, 0x1007ff0d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2cdc>
1007fd410:     	mov	x23, x0
1007fd414:     	mov	w8, #0xc9               ; =201
1007fd418:     	str	w8, [x24, #0x28]
1007fd41c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fd420:     	ldr	x2, [x8, #0x848]
1007fd424:     	ldur	x0, [x29, #-0x100]
1007fd428:     	mov	x1, x23
1007fd42c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007fd430:     	mov	x20, x0
1007fd434:     	ldr	x8, [x23]
1007fd438:     	subs	x8, x8, #0x1
1007fd43c:     	str	x8, [x23]
1007fd440:     	b.ne	0x1007fd454 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x105c>
1007fd444:     	ldr	x8, [x23, #0x8]
1007fd448:     	ldr	x8, [x8, #0x30]
1007fd44c:     	mov	x0, x23
1007fd450:     	blr	x8
1007fd454:     	cbz	x20, 0x1007ff0d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2cdc>
1007fd458:     	mov	w8, #0xc8               ; =200
1007fd45c:     	str	w8, [x24, #0x28]
1007fd460:     	ldur	x0, [x29, #-0x100]
1007fd464:     	mov	x1, x19
1007fd468:     	mov	x2, x20
1007fd46c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007fd470:     	mov	x23, x0
1007fd474:     	ldr	x8, [x19]
1007fd478:     	subs	x8, x8, #0x1
1007fd47c:     	str	x8, [x19]
1007fd480:     	b.eq	0x1007fd49c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x10a4>
1007fd484:     	ldr	x8, [x20]
1007fd488:     	subs	x8, x8, #0x1
1007fd48c:     	str	x8, [x20]
1007fd490:     	b.eq	0x1007fd4bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x10c4>
1007fd494:     	cbnz	x23, 0x1007fd4d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x10d8>
1007fd498:     	b	0x1007ff044 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c4c>
1007fd49c:     	ldr	x8, [x19, #0x8]
1007fd4a0:     	ldr	x8, [x8, #0x30]
1007fd4a4:     	mov	x0, x19
1007fd4a8:     	blr	x8
1007fd4ac:     	ldr	x8, [x20]
1007fd4b0:     	subs	x8, x8, #0x1
1007fd4b4:     	str	x8, [x20]
1007fd4b8:     	b.ne	0x1007fd494 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x109c>
1007fd4bc:     	ldr	x8, [x20, #0x8]
1007fd4c0:     	ldr	x8, [x8, #0x30]
1007fd4c4:     	mov	x0, x20
1007fd4c8:     	blr	x8
1007fd4cc:     	cbz	x23, 0x1007ff044 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c4c>
1007fd4d0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fd4d4:     	ldr	x2, [x8, #0x670]
1007fd4d8:     	ldur	x0, [x29, #-0x100]
1007fd4dc:     	mov	x1, x23
1007fd4e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fd4e4:     	mov	x20, x0
1007fd4e8:     	ldr	x8, [x23]
1007fd4ec:     	subs	x8, x8, #0x1
1007fd4f0:     	str	x8, [x23]
1007fd4f4:     	b.ne	0x1007fd508 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1110>
1007fd4f8:     	ldr	x8, [x23, #0x8]
1007fd4fc:     	ldr	x8, [x8, #0x30]
1007fd500:     	mov	x0, x23
1007fd504:     	blr	x8
1007fd508:     	cbz	x20, 0x1007ff044 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c4c>
1007fd50c:     	mov	w8, #0xc8               ; =200
1007fd510:     	str	w8, [x24, #0x28]
1007fd514:     	ldur	x0, [x29, #-0x100]
1007fd518:     	mov	x1, x20
1007fd51c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007fd520:     	mov	x19, x0
1007fd524:     	ldr	x8, [x20]
1007fd528:     	subs	x8, x8, #0x1
1007fd52c:     	str	x8, [x20]
1007fd530:     	b.ne	0x1007fd544 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x114c>
1007fd534:     	ldr	x8, [x20, #0x8]
1007fd538:     	ldr	x8, [x8, #0x30]
1007fd53c:     	mov	x0, x20
1007fd540:     	blr	x8
1007fd544:     	cbz	x19, 0x1007ff044 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c4c>
1007fd548:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fd54c:     	add	x8, x8, #0xf78
1007fd550:     	ldr	x2, [x8, #0x1b8]
1007fd554:     	ldur	x0, [x29, #-0x100]
1007fd558:     	mov	x1, x19
1007fd55c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fd560:     	mov	x20, x0
1007fd564:     	ldr	x8, [x19]
1007fd568:     	subs	x8, x8, #0x1
1007fd56c:     	str	x8, [x19]
1007fd570:     	b.ne	0x1007fd584 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x118c>
1007fd574:     	ldr	x8, [x19, #0x8]
1007fd578:     	ldr	x8, [x8, #0x30]
1007fd57c:     	mov	x0, x19
1007fd580:     	blr	x8
1007fd584:     	cbz	x20, 0x1007ff044 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c4c>
1007fd588:     	mov	w8, #0xc8               ; =200
1007fd58c:     	str	w8, [x24, #0x28]
1007fd590:     	ldur	x0, [x29, #-0x100]
1007fd594:     	mov	x1, x20
1007fd598:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007fd59c:     	mov	x19, x0
1007fd5a0:     	ldr	x8, [x20]
1007fd5a4:     	subs	x8, x8, #0x1
1007fd5a8:     	str	x8, [x20]
1007fd5ac:     	b.ne	0x1007fd5c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x11c8>
1007fd5b0:     	ldr	x8, [x20, #0x8]
1007fd5b4:     	ldr	x8, [x8, #0x30]
1007fd5b8:     	mov	x0, x20
1007fd5bc:     	blr	x8
1007fd5c0:     	cbz	x19, 0x1007ff044 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c4c>
1007fd5c4:     	ldr	x8, [sp, #0xe8]
1007fd5c8:     	cbz	x8, 0x1007fd5f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x11f8>
1007fd5cc:     	ldr	x9, [sp, #0xe8]
1007fd5d0:     	ldr	x8, [x9]
1007fd5d4:     	subs	x8, x8, #0x1
1007fd5d8:     	str	x8, [x9]
1007fd5dc:     	b.ne	0x1007fd5f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x11f8>
1007fd5e0:     	ldr	x0, [sp, #0xe8]
1007fd5e4:     	ldr	x8, [x0, #0x8]
1007fd5e8:     	ldr	x8, [x8, #0x30]
1007fd5ec:     	blr	x8
1007fd5f0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fd5f4:     	ldr	x2, [x8, #0x838]
1007fd5f8:     	ldp	x0, x1, [x29, #-0x100]
1007fd5fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fd600:     	cbz	x0, 0x1007ff1d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2dd8>
1007fd604:     	mov	x20, x0
1007fd608:     	mov	x1, x19
1007fd60c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1007fd610:     	mov	x23, x0
1007fd614:     	ldr	x8, [x20]
1007fd618:     	subs	x8, x8, #0x1
1007fd61c:     	str	x8, [x20]
1007fd620:     	b.ne	0x1007fd634 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x123c>
1007fd624:     	ldr	x8, [x20, #0x8]
1007fd628:     	ldr	x8, [x8, #0x30]
1007fd62c:     	mov	x0, x20
1007fd630:     	blr	x8
1007fd634:     	cbz	w23, 0x1007fd648 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1250>
1007fd638:     	cmn	w23, #0x1
1007fd63c:     	b.eq	0x1007ff1d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2dd8>
1007fd640:     	str	x19, [sp, #0xe8]
1007fd644:     	b	0x1007fd684 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x128c>
1007fd648:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fd64c:     	add	x8, x8, #0xf78
1007fd650:     	ldr	x9, [x8, #0x48]
1007fd654:     	ldr	x8, [x9]
1007fd658:     	add	x8, x8, #0x1
1007fd65c:     	str	x9, [sp, #0xe8]
1007fd660:     	str	x8, [x9]
1007fd664:     	ldr	x8, [x19]
1007fd668:     	subs	x8, x8, #0x1
1007fd66c:     	str	x8, [x19]
1007fd670:     	b.ne	0x1007fd684 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x128c>
1007fd674:     	ldr	x8, [x19, #0x8]
1007fd678:     	ldr	x8, [x8, #0x30]
1007fd67c:     	mov	x0, x19
1007fd680:     	blr	x8
1007fd684:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fd688:     	add	x8, x8, #0xf78
1007fd68c:     	ldr	x2, [x8, #0x160]
1007fd690:     	ldur	x0, [x29, #-0x100]
1007fd694:     	mov	x1, x27
1007fd698:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fd69c:     	cbz	x0, 0x1007ff13c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d44>
1007fd6a0:     	mov	x19, x0
1007fd6a4:     	mov	w8, #0xcd               ; =205
1007fd6a8:     	str	w8, [x24, #0x28]
1007fd6ac:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fd6b0:     	ldr	x2, [x8, #0x850]
1007fd6b4:     	ldur	x0, [x29, #-0x100]
1007fd6b8:     	mov	x1, x19
1007fd6bc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007fd6c0:     	str	x0, [sp, #0xf8]
1007fd6c4:     	ldr	x8, [x19]
1007fd6c8:     	subs	x8, x8, #0x1
1007fd6cc:     	str	x8, [x19]
1007fd6d0:     	b.ne	0x1007fd6e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x12ec>
1007fd6d4:     	ldr	x8, [x19, #0x8]
1007fd6d8:     	ldr	x8, [x8, #0x30]
1007fd6dc:     	mov	x0, x19
1007fd6e0:     	blr	x8
1007fd6e4:     	ldr	x8, [sp, #0xf8]
1007fd6e8:     	cbz	x8, 0x1007ff13c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d44>
1007fd6ec:     	ldr	x8, [sp, #0x88]
1007fd6f0:     	cbz	x8, 0x1007fd718 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1320>
1007fd6f4:     	ldr	x9, [sp, #0x88]
1007fd6f8:     	ldr	x8, [x9]
1007fd6fc:     	subs	x8, x8, #0x1
1007fd700:     	str	x8, [x9]
1007fd704:     	b.ne	0x1007fd718 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1320>
1007fd708:     	ldr	x0, [sp, #0x88]
1007fd70c:     	ldr	x8, [x0, #0x8]
1007fd710:     	ldr	x8, [x8, #0x30]
1007fd714:     	blr	x8
1007fd718:     	ldur	x0, [x29, #-0x100]
1007fd71c:     	mov	x1, #0x0                ; =0
1007fd720:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1007fd724:     	str	x0, [sp, #0x100]
1007fd728:     	ldr	x8, [sp, #0xa8]
1007fd72c:     	cbz	x8, 0x1007fd754 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x135c>
1007fd730:     	ldr	x9, [sp, #0xa8]
1007fd734:     	ldr	x8, [x9]
1007fd738:     	subs	x8, x8, #0x1
1007fd73c:     	str	x8, [x9]
1007fd740:     	b.ne	0x1007fd754 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x135c>
1007fd744:     	ldr	x0, [sp, #0xa8]
1007fd748:     	ldr	x8, [x0, #0x8]
1007fd74c:     	ldr	x8, [x8, #0x30]
1007fd750:     	blr	x8
1007fd754:     	ldr	x0, [sp, #0xf8]
1007fd758:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fd75c:     	ldr	x1, [x1, #0x230]
1007fd760:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007fd764:     	cbnz	w0, 0x1007fe088 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1c90>
1007fd768:     	ldr	x8, [sp, #0x100]
1007fd76c:     	str	x8, [sp, #0xa8]
1007fd770:     	ldr	x8, [sp, #0xb0]
1007fd774:     	cbz	x8, 0x1007ff394 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2f9c>
1007fd778:     	adrp	x20, 0x102604000 <__MergedGlobals.83+0x480>
1007fd77c:     	add	x20, x20, #0x608
1007fd780:     	ldr	x19, [x20, #0x168]
1007fd784:     	mov	w0, #0x7                ; =7
1007fd788:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007fd78c:     	mov	x21, x0
1007fd790:     	mov	x1, x19
1007fd794:     	ldr	x2, [sp, #0xc8]
1007fd798:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fd79c:     	ldr	x25, [x20, #0x258]
1007fd7a0:     	ldr	x2, [x20]
1007fd7a4:     	ldp	x0, x1, [x29, #-0x100]
1007fd7a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fd7ac:     	cbz	x0, 0x1007ff0b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2cb8>
1007fd7b0:     	mov	x23, x0
1007fd7b4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fd7b8:     	add	x8, x8, #0xf78
1007fd7bc:     	ldr	x2, [x8, #0x160]
1007fd7c0:     	ldur	x0, [x29, #-0x100]
1007fd7c4:     	mov	x1, x27
1007fd7c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fd7cc:     	cbz	x0, 0x1007ff19c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2da4>
1007fd7d0:     	mov	x19, x0
1007fd7d4:     	mov	w8, #0xd8               ; =216
1007fd7d8:     	str	w8, [x24, #0x28]
1007fd7dc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fd7e0:     	ldr	x2, [x8, #0x7e0]
1007fd7e4:     	ldur	x0, [x29, #-0x100]
1007fd7e8:     	mov	x1, x19
1007fd7ec:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007fd7f0:     	mov	x20, x0
1007fd7f4:     	ldr	x8, [x19]
1007fd7f8:     	subs	x8, x8, #0x1
1007fd7fc:     	str	x8, [x19]
1007fd800:     	b.ne	0x1007fd814 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x141c>
1007fd804:     	ldr	x8, [x19, #0x8]
1007fd808:     	ldr	x8, [x8, #0x30]
1007fd80c:     	mov	x0, x19
1007fd810:     	blr	x8
1007fd814:     	cbz	x20, 0x1007ff19c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2da4>
1007fd818:     	mov	x0, x20
1007fd81c:     	bl	0x1007f8bb4 <_CHECK_IF_TRUE>
1007fd820:     	cmp	w0, #0x1
1007fd824:     	b.eq	0x1007fd860 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1468>
1007fd828:     	cmn	w0, #0x1
1007fd82c:     	b.eq	0x1007ff59c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x31a4>
1007fd830:     	ldr	x8, [x20]
1007fd834:     	subs	x8, x8, #0x1
1007fd838:     	str	x8, [x20]
1007fd83c:     	b.ne	0x1007fd850 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1458>
1007fd840:     	ldr	x8, [x20, #0x8]
1007fd844:     	ldr	x8, [x8, #0x30]
1007fd848:     	mov	x0, x20
1007fd84c:     	blr	x8
1007fd850:     	ldr	x20, [sp, #0xc8]
1007fd854:     	ldr	x8, [x20]
1007fd858:     	add	x8, x8, #0x1
1007fd85c:     	str	x8, [x20]
1007fd860:     	mov	w8, #0xd8               ; =216
1007fd864:     	str	w8, [x24, #0x28]
1007fd868:     	ldur	x0, [x29, #-0x100]
1007fd86c:     	mov	x1, x23
1007fd870:     	mov	x2, x20
1007fd874:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007fd878:     	mov	x19, x0
1007fd87c:     	ldr	x8, [x23]
1007fd880:     	subs	x8, x8, #0x1
1007fd884:     	str	x8, [x23]
1007fd888:     	b.eq	0x1007fd8e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x14ec>
1007fd88c:     	ldr	x8, [x20]
1007fd890:     	subs	x8, x8, #0x1
1007fd894:     	str	x8, [x20]
1007fd898:     	b.eq	0x1007fd904 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x150c>
1007fd89c:     	cbnz	x19, 0x1007fd918 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1520>
1007fd8a0:     	b	0x1007ff0b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2cb8>
1007fd8a4:     	ldr	x9, [sp, #0xc8]
1007fd8a8:     	ldr	x8, [x9]
1007fd8ac:     	add	x8, x8, #0x1
1007fd8b0:     	str	x8, [x9]
1007fd8b4:     	ldr	x10, [sp, #0x98]
1007fd8b8:     	ldr	x8, [x10]
1007fd8bc:     	str	x9, [sp, #0x80]
1007fd8c0:     	subs	x8, x8, #0x1
1007fd8c4:     	str	x8, [x10]
1007fd8c8:     	b.ne	0x1007fd300 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xf08>
1007fd8cc:     	ldr	x0, [sp, #0x98]
1007fd8d0:     	ldr	x8, [x0, #0x8]
1007fd8d4:     	ldr	x8, [x8, #0x30]
1007fd8d8:     	blr	x8
1007fd8dc:     	ldr	x8, [sp, #0xc8]
1007fd8e0:     	b	0x1007fd2fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xf04>
1007fd8e4:     	ldr	x8, [x23, #0x8]
1007fd8e8:     	ldr	x8, [x8, #0x30]
1007fd8ec:     	mov	x0, x23
1007fd8f0:     	blr	x8
1007fd8f4:     	ldr	x8, [x20]
1007fd8f8:     	subs	x8, x8, #0x1
1007fd8fc:     	str	x8, [x20]
1007fd900:     	b.ne	0x1007fd89c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x14a4>
1007fd904:     	ldr	x8, [x20, #0x8]
1007fd908:     	ldr	x8, [x8, #0x30]
1007fd90c:     	mov	x0, x20
1007fd910:     	blr	x8
1007fd914:     	cbz	x19, 0x1007ff0b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2cb8>
1007fd918:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fd91c:     	ldr	x2, [x8, #0x670]
1007fd920:     	ldur	x0, [x29, #-0x100]
1007fd924:     	mov	x1, x19
1007fd928:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fd92c:     	mov	x20, x0
1007fd930:     	ldr	x8, [x19]
1007fd934:     	subs	x8, x8, #0x1
1007fd938:     	str	x8, [x19]
1007fd93c:     	b.ne	0x1007fd950 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1558>
1007fd940:     	ldr	x8, [x19, #0x8]
1007fd944:     	ldr	x8, [x8, #0x30]
1007fd948:     	mov	x0, x19
1007fd94c:     	blr	x8
1007fd950:     	cbz	x20, 0x1007ff0b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2cb8>
1007fd954:     	mov	w8, #0xd8               ; =216
1007fd958:     	str	w8, [x24, #0x28]
1007fd95c:     	ldur	x0, [x29, #-0x100]
1007fd960:     	mov	x1, x20
1007fd964:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007fd968:     	mov	x19, x0
1007fd96c:     	ldr	x8, [x20]
1007fd970:     	subs	x8, x8, #0x1
1007fd974:     	str	x8, [x20]
1007fd978:     	b.ne	0x1007fd98c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1594>
1007fd97c:     	ldr	x8, [x20, #0x8]
1007fd980:     	ldr	x8, [x8, #0x30]
1007fd984:     	mov	x0, x20
1007fd988:     	blr	x8
1007fd98c:     	cbz	x19, 0x1007ff0b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2cb8>
1007fd990:     	mov	x0, x21
1007fd994:     	mov	x1, x25
1007fd998:     	mov	x2, x19
1007fd99c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fd9a0:     	ldr	x8, [x19]
1007fd9a4:     	subs	x8, x8, #0x1
1007fd9a8:     	str	x8, [x19]
1007fd9ac:     	b.ne	0x1007fd9c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x15c8>
1007fd9b0:     	ldr	x8, [x19, #0x8]
1007fd9b4:     	ldr	x8, [x8, #0x30]
1007fd9b8:     	mov	x0, x19
1007fd9bc:     	blr	x8
1007fd9c0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fd9c4:     	add	x8, x8, #0x608
1007fd9c8:     	ldr	x25, [x8, #0x260]
1007fd9cc:     	ldr	x2, [x8]
1007fd9d0:     	ldp	x0, x1, [x29, #-0x100]
1007fd9d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fd9d8:     	cbz	x0, 0x1007ff118 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d20>
1007fd9dc:     	mov	x23, x0
1007fd9e0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fd9e4:     	add	x8, x8, #0xf78
1007fd9e8:     	ldr	x2, [x8, #0x160]
1007fd9ec:     	ldur	x0, [x29, #-0x100]
1007fd9f0:     	mov	x1, x27
1007fd9f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fd9f8:     	cbz	x0, 0x1007ff24c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e54>
1007fd9fc:     	mov	x19, x0
1007fda00:     	mov	w8, #0xda               ; =218
1007fda04:     	str	w8, [x24, #0x28]
1007fda08:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fda0c:     	ldr	x2, [x8, #0x870]
1007fda10:     	ldur	x0, [x29, #-0x100]
1007fda14:     	mov	x1, x19
1007fda18:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007fda1c:     	mov	x20, x0
1007fda20:     	ldr	x8, [x19]
1007fda24:     	subs	x8, x8, #0x1
1007fda28:     	str	x8, [x19]
1007fda2c:     	b.ne	0x1007fda40 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1648>
1007fda30:     	ldr	x8, [x19, #0x8]
1007fda34:     	ldr	x8, [x8, #0x30]
1007fda38:     	mov	x0, x19
1007fda3c:     	blr	x8
1007fda40:     	cbz	x20, 0x1007ff24c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e54>
1007fda44:     	mov	x0, x20
1007fda48:     	bl	0x1007f8bb4 <_CHECK_IF_TRUE>
1007fda4c:     	cmp	w0, #0x1
1007fda50:     	b.eq	0x1007fda8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1694>
1007fda54:     	cmn	w0, #0x1
1007fda58:     	b.eq	0x1007ff61c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3224>
1007fda5c:     	ldr	x8, [x20]
1007fda60:     	subs	x8, x8, #0x1
1007fda64:     	str	x8, [x20]
1007fda68:     	b.ne	0x1007fda7c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1684>
1007fda6c:     	ldr	x8, [x20, #0x8]
1007fda70:     	ldr	x8, [x8, #0x30]
1007fda74:     	mov	x0, x20
1007fda78:     	blr	x8
1007fda7c:     	ldr	x20, [sp, #0xc8]
1007fda80:     	ldr	x8, [x20]
1007fda84:     	add	x8, x8, #0x1
1007fda88:     	str	x8, [x20]
1007fda8c:     	mov	w8, #0xd9               ; =217
1007fda90:     	str	w8, [x24, #0x28]
1007fda94:     	ldur	x0, [x29, #-0x100]
1007fda98:     	mov	x1, x23
1007fda9c:     	mov	x2, x20
1007fdaa0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007fdaa4:     	mov	x19, x0
1007fdaa8:     	ldr	x8, [x23]
1007fdaac:     	subs	x8, x8, #0x1
1007fdab0:     	str	x8, [x23]
1007fdab4:     	b.eq	0x1007fdad0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x16d8>
1007fdab8:     	ldr	x8, [x20]
1007fdabc:     	subs	x8, x8, #0x1
1007fdac0:     	str	x8, [x20]
1007fdac4:     	b.eq	0x1007fdaf0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x16f8>
1007fdac8:     	cbnz	x19, 0x1007fdb04 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x170c>
1007fdacc:     	b	0x1007ff118 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d20>
1007fdad0:     	ldr	x8, [x23, #0x8]
1007fdad4:     	ldr	x8, [x8, #0x30]
1007fdad8:     	mov	x0, x23
1007fdadc:     	blr	x8
1007fdae0:     	ldr	x8, [x20]
1007fdae4:     	subs	x8, x8, #0x1
1007fdae8:     	str	x8, [x20]
1007fdaec:     	b.ne	0x1007fdac8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x16d0>
1007fdaf0:     	ldr	x8, [x20, #0x8]
1007fdaf4:     	ldr	x8, [x8, #0x30]
1007fdaf8:     	mov	x0, x20
1007fdafc:     	blr	x8
1007fdb00:     	cbz	x19, 0x1007ff118 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d20>
1007fdb04:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fdb08:     	ldr	x2, [x8, #0x670]
1007fdb0c:     	ldur	x0, [x29, #-0x100]
1007fdb10:     	mov	x1, x19
1007fdb14:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fdb18:     	mov	x20, x0
1007fdb1c:     	ldr	x8, [x19]
1007fdb20:     	subs	x8, x8, #0x1
1007fdb24:     	str	x8, [x19]
1007fdb28:     	b.ne	0x1007fdb3c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1744>
1007fdb2c:     	ldr	x8, [x19, #0x8]
1007fdb30:     	ldr	x8, [x8, #0x30]
1007fdb34:     	mov	x0, x19
1007fdb38:     	blr	x8
1007fdb3c:     	cbz	x20, 0x1007ff118 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d20>
1007fdb40:     	mov	w8, #0xd9               ; =217
1007fdb44:     	str	w8, [x24, #0x28]
1007fdb48:     	ldur	x0, [x29, #-0x100]
1007fdb4c:     	mov	x1, x20
1007fdb50:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007fdb54:     	mov	x19, x0
1007fdb58:     	ldr	x8, [x20]
1007fdb5c:     	subs	x8, x8, #0x1
1007fdb60:     	str	x8, [x20]
1007fdb64:     	b.ne	0x1007fdb78 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1780>
1007fdb68:     	ldr	x8, [x20, #0x8]
1007fdb6c:     	ldr	x8, [x8, #0x30]
1007fdb70:     	mov	x0, x20
1007fdb74:     	blr	x8
1007fdb78:     	cbz	x19, 0x1007ff118 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d20>
1007fdb7c:     	mov	x0, x21
1007fdb80:     	mov	x1, x25
1007fdb84:     	mov	x2, x19
1007fdb88:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fdb8c:     	ldr	x8, [x19]
1007fdb90:     	subs	x8, x8, #0x1
1007fdb94:     	str	x8, [x19]
1007fdb98:     	b.ne	0x1007fdbac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x17b4>
1007fdb9c:     	ldr	x8, [x19, #0x8]
1007fdba0:     	ldr	x8, [x8, #0x30]
1007fdba4:     	mov	x0, x19
1007fdba8:     	blr	x8
1007fdbac:     	adrp	x19, 0x102604000 <__MergedGlobals.83+0x480>
1007fdbb0:     	add	x19, x19, #0x878
1007fdbb4:     	ldr	x1, [x19]
1007fdbb8:     	mov	x0, x21
1007fdbbc:     	ldr	x2, [sp, #0x108]
1007fdbc0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fdbc4:     	ldr	x1, [x19, #0x8]
1007fdbc8:     	mov	x0, x21
1007fdbcc:     	ldr	x2, [sp, #0xe8]
1007fdbd0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fdbd4:     	ldr	x8, [sp, #0xf0]
1007fdbd8:     	cbz	x8, 0x1007ff470 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3078>
1007fdbdc:     	adrp	x20, 0x102604000 <__MergedGlobals.83+0x480>
1007fdbe0:     	add	x20, x20, #0x888
1007fdbe4:     	ldr	x1, [x20]
1007fdbe8:     	mov	x0, x21
1007fdbec:     	ldr	x19, [sp, #0xf0]
1007fdbf0:     	mov	x2, x19
1007fdbf4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fdbf8:     	ldr	x1, [x20, #0x8]
1007fdbfc:     	mov	x0, x21
1007fdc00:     	ldr	x2, [sp, #0xa8]
1007fdc04:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fdc08:     	ldr	x0, [sp, #0xb0]
1007fdc0c:     	mov	x1, x21
1007fdc10:     	bl	0x10241197c <_LIST_APPEND1>
1007fdc14:     	ldur	x21, [x29, #-0x100]
1007fdc18:     	mov	x0, x21
1007fdc1c:     	bl	0x1007fa5e8 <_CONSIDER_THREADING>
1007fdc20:     	ldr	x20, [sp, #0x90]
1007fdc24:     	ldp	x28, x25, [sp, #0xc0]
1007fdc28:     	ldr	x9, [sp, #0x108]
1007fdc2c:     	ldr	x16, [sp, #0x80]
1007fdc30:     	ldr	x23, [sp, #0xf8]
1007fdc34:     	cbnz	w0, 0x1007fcd40 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x948>
1007fdc38:     	b	0x1007ff538 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3140>
1007fdc3c:     	cmn	w0, #0x1
1007fdc40:     	b.eq	0x1007ff204 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e0c>
1007fdc44:     	ldr	x0, [sp, #0xc0]
1007fdc48:     	bl	0x10249ee14 <_MAKE_ITERATOR>
1007fdc4c:     	cbz	x0, 0x1007ff7e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x33f0>
1007fdc50:     	mov	x28, x0
1007fdc54:     	mov	x20, #0x0               ; =0
1007fdc58:     	ldr	x25, [sp, #0xe0]
1007fdc5c:     	mov	x19, x20
1007fdc60:     	ldr	x8, [x28, #0x8]
1007fdc64:     	ldr	x8, [x8, #0xe0]
1007fdc68:     	cbz	x8, 0x1007fe344 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1f4c>
1007fdc6c:     	mov	x0, x28
1007fdc70:     	blr	x8
1007fdc74:     	cbz	x0, 0x1007fe354 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1f5c>
1007fdc78:     	mov	x20, x0
1007fdc7c:     	cbz	x19, 0x1007fdca0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x18a8>
1007fdc80:     	ldr	x8, [x19]
1007fdc84:     	subs	x8, x8, #0x1
1007fdc88:     	str	x8, [x19]
1007fdc8c:     	b.ne	0x1007fdca0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x18a8>
1007fdc90:     	ldr	x8, [x19, #0x8]
1007fdc94:     	ldr	x8, [x8, #0x30]
1007fdc98:     	mov	x0, x19
1007fdc9c:     	blr	x8
1007fdca0:     	ldr	x8, [x20]
1007fdca4:     	add	x8, x8, #0x1
1007fdca8:     	str	x8, [x20]
1007fdcac:     	cbz	x22, 0x1007fdcd0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x18d8>
1007fdcb0:     	ldr	x8, [x22]
1007fdcb4:     	subs	x8, x8, #0x1
1007fdcb8:     	str	x8, [x22]
1007fdcbc:     	b.ne	0x1007fdcd0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x18d8>
1007fdcc0:     	ldr	x8, [x22, #0x8]
1007fdcc4:     	ldr	x8, [x8, #0x30]
1007fdcc8:     	mov	x0, x22
1007fdccc:     	blr	x8
1007fdcd0:     	bl	0x1007ff9ec <_module_var_accessor_backend$services$cli_providers$codex_cli_adapter$Mapping>
1007fdcd4:     	cbz	x0, 0x1007ff9d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x35dc>
1007fdcd8:     	mov	x1, x0
1007fdcdc:     	mov	x0, x20
1007fdce0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007fdce4:     	mov	x22, x20
1007fdce8:     	cbz	w0, 0x1007fdeb0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1ab8>
1007fdcec:     	cmn	w0, #0x1
1007fdcf0:     	b.eq	0x1007ff730 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3338>
1007fdcf4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fdcf8:     	add	x8, x8, #0xf78
1007fdcfc:     	ldr	x2, [x8, #0x160]
1007fdd00:     	ldur	x0, [x29, #-0x100]
1007fdd04:     	mov	x1, x20
1007fdd08:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fdd0c:     	cbz	x0, 0x1007ff6a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x32b0>
1007fdd10:     	mov	x19, x0
1007fdd14:     	mov	w8, #0xc1               ; =193
1007fdd18:     	str	w8, [x24, #0x28]
1007fdd1c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fdd20:     	ldr	x2, [x8, #0x820]
1007fdd24:     	ldur	x0, [x29, #-0x100]
1007fdd28:     	mov	x1, x19
1007fdd2c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007fdd30:     	mov	x22, x0
1007fdd34:     	ldr	x8, [x19]
1007fdd38:     	subs	x8, x8, #0x1
1007fdd3c:     	str	x8, [x19]
1007fdd40:     	b.ne	0x1007fdd54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x195c>
1007fdd44:     	ldr	x8, [x19, #0x8]
1007fdd48:     	ldr	x8, [x8, #0x30]
1007fdd4c:     	mov	x0, x19
1007fdd50:     	blr	x8
1007fdd54:     	cbz	x22, 0x1007ff6a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x32b0>
1007fdd58:     	mov	x0, x22
1007fdd5c:     	bl	0x1007f8bb4 <_CHECK_IF_TRUE>
1007fdd60:     	cmp	w0, #0x1
1007fdd64:     	b.eq	0x1007fde90 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1a98>
1007fdd68:     	cmn	w0, #0x1
1007fdd6c:     	b.eq	0x1007ff80c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3414>
1007fdd70:     	ldr	x8, [x22]
1007fdd74:     	subs	x8, x8, #0x1
1007fdd78:     	str	x8, [x22]
1007fdd7c:     	b.ne	0x1007fdd90 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1998>
1007fdd80:     	ldr	x8, [x22, #0x8]
1007fdd84:     	ldr	x8, [x8, #0x30]
1007fdd88:     	mov	x0, x22
1007fdd8c:     	blr	x8
1007fdd90:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fdd94:     	add	x8, x8, #0xf78
1007fdd98:     	ldr	x2, [x8, #0x160]
1007fdd9c:     	ldur	x0, [x29, #-0x100]
1007fdda0:     	mov	x1, x20
1007fdda4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fdda8:     	cbz	x0, 0x1007ff764 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x336c>
1007fddac:     	mov	x19, x0
1007fddb0:     	mov	w8, #0xc2               ; =194
1007fddb4:     	str	w8, [x24, #0x28]
1007fddb8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fddbc:     	ldr	x2, [x8, #0x828]
1007fddc0:     	ldur	x0, [x29, #-0x100]
1007fddc4:     	mov	x1, x19
1007fddc8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007fddcc:     	mov	x22, x0
1007fddd0:     	ldr	x8, [x19]
1007fddd4:     	subs	x8, x8, #0x1
1007fddd8:     	str	x8, [x19]
1007fdddc:     	b.ne	0x1007fddf0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x19f8>
1007fdde0:     	ldr	x8, [x19, #0x8]
1007fdde4:     	ldr	x8, [x8, #0x30]
1007fdde8:     	mov	x0, x19
1007fddec:     	blr	x8
1007fddf0:     	cbz	x22, 0x1007ff764 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x336c>
1007fddf4:     	mov	x0, x22
1007fddf8:     	bl	0x1007f8bb4 <_CHECK_IF_TRUE>
1007fddfc:     	cmp	w0, #0x1
1007fde00:     	b.eq	0x1007fde90 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1a98>
1007fde04:     	cmn	w0, #0x1
1007fde08:     	b.eq	0x1007ff890 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3498>
1007fde0c:     	ldr	x8, [x22]
1007fde10:     	subs	x8, x8, #0x1
1007fde14:     	str	x8, [x22]
1007fde18:     	b.ne	0x1007fde2c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1a34>
1007fde1c:     	ldr	x8, [x22, #0x8]
1007fde20:     	ldr	x8, [x8, #0x30]
1007fde24:     	mov	x0, x22
1007fde28:     	blr	x8
1007fde2c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fde30:     	add	x8, x8, #0xf78
1007fde34:     	ldr	x2, [x8, #0x160]
1007fde38:     	ldur	x0, [x29, #-0x100]
1007fde3c:     	mov	x1, x20
1007fde40:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fde44:     	cbz	x0, 0x1007ff86c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3474>
1007fde48:     	mov	x19, x0
1007fde4c:     	mov	w8, #0xc3               ; =195
1007fde50:     	str	w8, [x24, #0x28]
1007fde54:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fde58:     	ldr	x2, [x8, #0x830]
1007fde5c:     	ldur	x0, [x29, #-0x100]
1007fde60:     	mov	x1, x19
1007fde64:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007fde68:     	mov	x22, x0
1007fde6c:     	ldr	x8, [x19]
1007fde70:     	subs	x8, x8, #0x1
1007fde74:     	str	x8, [x19]
1007fde78:     	b.ne	0x1007fde8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1a94>
1007fde7c:     	ldr	x8, [x19, #0x8]
1007fde80:     	ldr	x8, [x8, #0x30]
1007fde84:     	mov	x0, x19
1007fde88:     	blr	x8
1007fde8c:     	cbz	x22, 0x1007ff86c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3474>
1007fde90:     	ldr	x8, [x20]
1007fde94:     	subs	x8, x8, #0x1
1007fde98:     	str	x8, [x20]
1007fde9c:     	b.ne	0x1007fdeb0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1ab8>
1007fdea0:     	ldr	x8, [x20, #0x8]
1007fdea4:     	ldr	x8, [x8, #0x30]
1007fdea8:     	mov	x0, x20
1007fdeac:     	blr	x8
1007fdeb0:     	mov	w8, #0xc5               ; =197
1007fdeb4:     	str	w8, [x24, #0x28]
1007fdeb8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fdebc:     	ldr	x2, [x8, #0x608]
1007fdec0:     	ldp	x0, x1, [x29, #-0x100]
1007fdec4:     	mov	x3, x22
1007fdec8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007fdecc:     	cbz	x0, 0x1007ff348 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2f50>
1007fded0:     	mov	x19, x0
1007fded4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fded8:     	ldr	x2, [x8, #0x670]
1007fdedc:     	ldur	x0, [x29, #-0x100]
1007fdee0:     	mov	x1, x19
1007fdee4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fdee8:     	mov	x23, x0
1007fdeec:     	ldr	x8, [x19]
1007fdef0:     	subs	x8, x8, #0x1
1007fdef4:     	str	x8, [x19]
1007fdef8:     	b.ne	0x1007fdf0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1b14>
1007fdefc:     	ldr	x8, [x19, #0x8]
1007fdf00:     	ldr	x8, [x8, #0x30]
1007fdf04:     	mov	x0, x19
1007fdf08:     	blr	x8
1007fdf0c:     	cbz	x23, 0x1007ff348 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2f50>
1007fdf10:     	mov	w8, #0xc5               ; =197
1007fdf14:     	str	w8, [x24, #0x28]
1007fdf18:     	ldur	x0, [x29, #-0x100]
1007fdf1c:     	mov	x1, x23
1007fdf20:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007fdf24:     	mov	x19, x0
1007fdf28:     	ldr	x8, [x23]
1007fdf2c:     	subs	x8, x8, #0x1
1007fdf30:     	str	x8, [x23]
1007fdf34:     	b.ne	0x1007fdf48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1b50>
1007fdf38:     	ldr	x8, [x23, #0x8]
1007fdf3c:     	ldr	x8, [x8, #0x30]
1007fdf40:     	mov	x0, x23
1007fdf44:     	blr	x8
1007fdf48:     	cbz	x19, 0x1007ff348 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2f50>
1007fdf4c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fdf50:     	add	x8, x8, #0xf78
1007fdf54:     	ldr	x2, [x8, #0x1b8]
1007fdf58:     	ldur	x0, [x29, #-0x100]
1007fdf5c:     	mov	x1, x19
1007fdf60:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fdf64:     	mov	x23, x0
1007fdf68:     	ldr	x8, [x19]
1007fdf6c:     	subs	x8, x8, #0x1
1007fdf70:     	str	x8, [x19]
1007fdf74:     	b.ne	0x1007fdf88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1b90>
1007fdf78:     	ldr	x8, [x19, #0x8]
1007fdf7c:     	ldr	x8, [x8, #0x30]
1007fdf80:     	mov	x0, x19
1007fdf84:     	blr	x8
1007fdf88:     	cbz	x23, 0x1007ff348 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2f50>
1007fdf8c:     	mov	w8, #0xc5               ; =197
1007fdf90:     	str	w8, [x24, #0x28]
1007fdf94:     	ldur	x0, [x29, #-0x100]
1007fdf98:     	mov	x1, x23
1007fdf9c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007fdfa0:     	str	x0, [sp, #0xe0]
1007fdfa4:     	ldr	x8, [x23]
1007fdfa8:     	subs	x8, x8, #0x1
1007fdfac:     	str	x8, [x23]
1007fdfb0:     	b.ne	0x1007fdfc4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1bcc>
1007fdfb4:     	ldr	x8, [x23, #0x8]
1007fdfb8:     	ldr	x8, [x8, #0x30]
1007fdfbc:     	mov	x0, x23
1007fdfc0:     	blr	x8
1007fdfc4:     	ldr	x8, [sp, #0xe0]
1007fdfc8:     	cbz	x8, 0x1007ff348 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2f50>
1007fdfcc:     	cbz	x25, 0x1007fdff0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1bf8>
1007fdfd0:     	ldr	x8, [x25]
1007fdfd4:     	subs	x8, x8, #0x1
1007fdfd8:     	str	x8, [x25]
1007fdfdc:     	b.ne	0x1007fdff0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1bf8>
1007fdfe0:     	ldr	x8, [x25, #0x8]
1007fdfe4:     	ldr	x8, [x8, #0x30]
1007fdfe8:     	mov	x0, x25
1007fdfec:     	blr	x8
1007fdff0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fdff4:     	ldr	x2, [x8, #0x838]
1007fdff8:     	ldp	x0, x1, [x29, #-0x100]
1007fdffc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fe000:     	cbz	x0, 0x1007ff5f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3200>
1007fe004:     	mov	x19, x0
1007fe008:     	ldr	x1, [sp, #0xe0]
1007fe00c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1007fe010:     	mov	x23, x0
1007fe014:     	ldr	x8, [x19]
1007fe018:     	subs	x8, x8, #0x1
1007fe01c:     	str	x8, [x19]
1007fe020:     	b.ne	0x1007fe034 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1c3c>
1007fe024:     	ldr	x8, [x19, #0x8]
1007fe028:     	ldr	x8, [x8, #0x30]
1007fe02c:     	mov	x0, x19
1007fe030:     	blr	x8
1007fe034:     	cmp	w23, #0x1
1007fe038:     	b.eq	0x1007fe048 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1c50>
1007fe03c:     	cmn	w23, #0x1
1007fe040:     	b.ne	0x1007fe078 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1c80>
1007fe044:     	b	0x1007ff5f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3200>
1007fe048:     	ldr	x8, [sp, #0xf0]
1007fe04c:     	cbz	x8, 0x1007ff788 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3390>
1007fe050:     	ldr	x0, [sp, #0xf0]
1007fe054:     	ldr	x1, [sp, #0xe0]
1007fe058:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1007fe05c:     	cbz	w0, 0x1007fe06c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1c74>
1007fe060:     	cmn	w0, #0x1
1007fe064:     	b.ne	0x1007fe078 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1c80>
1007fe068:     	b	0x1007ff5f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3200>
1007fe06c:     	ldr	x0, [sp, #0xf0]
1007fe070:     	ldr	x1, [sp, #0xe0]
1007fe074:     	bl	0x102411a30 <_LIST_APPEND0>
1007fe078:     	ldur	x0, [x29, #-0x100]
1007fe07c:     	bl	0x1007fa5e8 <_CONSIDER_THREADING>
1007fe080:     	tbnz	w0, #0x0, 0x1007fdc58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1860>
1007fe084:     	b	0x1007ff6cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x32d4>
1007fe088:     	cmn	w0, #0x1
1007fe08c:     	b.eq	0x1007ff370 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2f78>
1007fe090:     	ldr	x0, [sp, #0xf8]
1007fe094:     	bl	0x10249ee14 <_MAKE_ITERATOR>
1007fe098:     	cbz	x0, 0x1007ff840 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3448>
1007fe09c:     	mov	x20, x0
1007fe0a0:     	ldur	x0, [x29, #-0x100]
1007fe0a4:     	mov	x1, #0x0                ; =0
1007fe0a8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1007fe0ac:     	str	x0, [sp, #0xa8]
1007fe0b0:     	mov	x19, #0x0               ; =0
1007fe0b4:     	b	0x1007fe0c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1cd0>
1007fe0b8:     	ldur	x0, [x29, #-0x100]
1007fe0bc:     	bl	0x1007fa5e8 <_CONSIDER_THREADING>
1007fe0c0:     	mov	x19, x21
1007fe0c4:     	tbz	w0, #0x0, 0x1007ff28c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e94>
1007fe0c8:     	ldr	x8, [x20, #0x8]
1007fe0cc:     	ldr	x8, [x8, #0xe0]
1007fe0d0:     	cbz	x8, 0x1007fe3c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1fc8>
1007fe0d4:     	mov	x0, x20
1007fe0d8:     	blr	x8
1007fe0dc:     	cbz	x0, 0x1007fe3d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1fd8>
1007fe0e0:     	mov	x21, x0
1007fe0e4:     	cbz	x19, 0x1007fe138 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1d40>
1007fe0e8:     	ldr	x8, [x19]
1007fe0ec:     	subs	x8, x8, #0x1
1007fe0f0:     	str	x8, [x19]
1007fe0f4:     	b.ne	0x1007fe108 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1d10>
1007fe0f8:     	ldr	x8, [x19, #0x8]
1007fe0fc:     	ldr	x8, [x8, #0x30]
1007fe100:     	mov	x0, x19
1007fe104:     	blr	x8
1007fe108:     	ldr	x8, [x21]
1007fe10c:     	add	x8, x8, #0x1
1007fe110:     	str	x8, [x21]
1007fe114:     	ldr	x8, [x19]
1007fe118:     	subs	x8, x8, #0x1
1007fe11c:     	str	x8, [x19]
1007fe120:     	b.ne	0x1007fe144 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1d4c>
1007fe124:     	ldr	x8, [x19, #0x8]
1007fe128:     	ldr	x8, [x8, #0x30]
1007fe12c:     	mov	x0, x19
1007fe130:     	blr	x8
1007fe134:     	b	0x1007fe144 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1d4c>
1007fe138:     	ldr	x8, [x21]
1007fe13c:     	add	x8, x8, #0x1
1007fe140:     	str	x8, [x21]
1007fe144:     	mov	w8, #0xd3               ; =211
1007fe148:     	str	w8, [x24, #0x28]
1007fe14c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fe150:     	ldr	x2, [x8, #0x608]
1007fe154:     	ldp	x0, x1, [x29, #-0x100]
1007fe158:     	mov	x3, x21
1007fe15c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007fe160:     	cbz	x0, 0x1007ff28c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e94>
1007fe164:     	mov	x19, x0
1007fe168:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fe16c:     	ldr	x2, [x8, #0x670]
1007fe170:     	ldur	x0, [x29, #-0x100]
1007fe174:     	mov	x1, x19
1007fe178:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fe17c:     	mov	x23, x0
1007fe180:     	ldr	x8, [x19]
1007fe184:     	subs	x8, x8, #0x1
1007fe188:     	str	x8, [x19]
1007fe18c:     	b.ne	0x1007fe1a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1da8>
1007fe190:     	ldr	x8, [x19, #0x8]
1007fe194:     	ldr	x8, [x8, #0x30]
1007fe198:     	mov	x0, x19
1007fe19c:     	blr	x8
1007fe1a0:     	cbz	x23, 0x1007ff28c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e94>
1007fe1a4:     	mov	w8, #0xd3               ; =211
1007fe1a8:     	str	w8, [x24, #0x28]
1007fe1ac:     	ldur	x0, [x29, #-0x100]
1007fe1b0:     	mov	x1, x23
1007fe1b4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007fe1b8:     	mov	x19, x0
1007fe1bc:     	ldr	x8, [x23]
1007fe1c0:     	subs	x8, x8, #0x1
1007fe1c4:     	str	x8, [x23]
1007fe1c8:     	b.ne	0x1007fe1dc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1de4>
1007fe1cc:     	ldr	x8, [x23, #0x8]
1007fe1d0:     	ldr	x8, [x8, #0x30]
1007fe1d4:     	mov	x0, x23
1007fe1d8:     	blr	x8
1007fe1dc:     	cbz	x19, 0x1007ff28c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e94>
1007fe1e0:     	mov	x0, x19
1007fe1e4:     	bl	0x1007f8bb4 <_CHECK_IF_TRUE>
1007fe1e8:     	cmn	w0, #0x1
1007fe1ec:     	b.eq	0x1007ff6f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x32f8>
1007fe1f0:     	mov	x23, x0
1007fe1f4:     	ldr	x8, [x19]
1007fe1f8:     	subs	x8, x8, #0x1
1007fe1fc:     	str	x8, [x19]
1007fe200:     	b.ne	0x1007fe214 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1e1c>
1007fe204:     	ldr	x8, [x19, #0x8]
1007fe208:     	ldr	x8, [x8, #0x30]
1007fe20c:     	mov	x0, x19
1007fe210:     	blr	x8
1007fe214:     	cbz	w23, 0x1007fe0b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1cc0>
1007fe218:     	mov	w8, #0xd1               ; =209
1007fe21c:     	str	w8, [x24, #0x28]
1007fe220:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fe224:     	ldr	x2, [x8, #0x608]
1007fe228:     	ldp	x0, x1, [x29, #-0x100]
1007fe22c:     	mov	x3, x21
1007fe230:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007fe234:     	cbz	x0, 0x1007ff28c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e94>
1007fe238:     	mov	x19, x0
1007fe23c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fe240:     	ldr	x2, [x8, #0x670]
1007fe244:     	ldur	x0, [x29, #-0x100]
1007fe248:     	mov	x1, x19
1007fe24c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fe250:     	mov	x23, x0
1007fe254:     	ldr	x8, [x19]
1007fe258:     	subs	x8, x8, #0x1
1007fe25c:     	str	x8, [x19]
1007fe260:     	b.ne	0x1007fe274 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1e7c>
1007fe264:     	ldr	x8, [x19, #0x8]
1007fe268:     	ldr	x8, [x8, #0x30]
1007fe26c:     	mov	x0, x19
1007fe270:     	blr	x8
1007fe274:     	cbz	x23, 0x1007ff28c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e94>
1007fe278:     	mov	w8, #0xd1               ; =209
1007fe27c:     	str	w8, [x24, #0x28]
1007fe280:     	ldur	x0, [x29, #-0x100]
1007fe284:     	mov	x1, x23
1007fe288:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007fe28c:     	mov	x19, x0
1007fe290:     	ldr	x8, [x23]
1007fe294:     	subs	x8, x8, #0x1
1007fe298:     	str	x8, [x23]
1007fe29c:     	b.ne	0x1007fe2b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1eb8>
1007fe2a0:     	ldr	x8, [x23, #0x8]
1007fe2a4:     	ldr	x8, [x8, #0x30]
1007fe2a8:     	mov	x0, x23
1007fe2ac:     	blr	x8
1007fe2b0:     	cbz	x19, 0x1007ff28c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e94>
1007fe2b4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007fe2b8:     	add	x8, x8, #0xf78
1007fe2bc:     	ldr	x2, [x8, #0x1b8]
1007fe2c0:     	ldur	x0, [x29, #-0x100]
1007fe2c4:     	mov	x1, x19
1007fe2c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fe2cc:     	mov	x23, x0
1007fe2d0:     	ldr	x8, [x19]
1007fe2d4:     	subs	x8, x8, #0x1
1007fe2d8:     	str	x8, [x19]
1007fe2dc:     	b.ne	0x1007fe2f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1ef8>
1007fe2e0:     	ldr	x8, [x19, #0x8]
1007fe2e4:     	ldr	x8, [x8, #0x30]
1007fe2e8:     	mov	x0, x19
1007fe2ec:     	blr	x8
1007fe2f0:     	cbz	x23, 0x1007ff28c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e94>
1007fe2f4:     	mov	w8, #0xd1               ; =209
1007fe2f8:     	str	w8, [x24, #0x28]
1007fe2fc:     	ldur	x0, [x29, #-0x100]
1007fe300:     	mov	x1, x23
1007fe304:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007fe308:     	mov	x19, x0
1007fe30c:     	ldr	x8, [x23]
1007fe310:     	subs	x8, x8, #0x1
1007fe314:     	str	x8, [x23]
1007fe318:     	b.ne	0x1007fe32c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1f34>
1007fe31c:     	ldr	x8, [x23, #0x8]
1007fe320:     	ldr	x8, [x8, #0x30]
1007fe324:     	mov	x0, x23
1007fe328:     	blr	x8
1007fe32c:     	cbz	x19, 0x1007ff28c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e94>
1007fe330:     	ldr	x0, [sp, #0xa8]
1007fe334:     	mov	x1, x19
1007fe338:     	bl	0x10241197c <_LIST_APPEND1>
1007fe33c:     	tbnz	w0, #0x0, 0x1007fe0b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1cc0>
1007fe340:     	b	0x1007ff28c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e94>
1007fe344:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1007fe348:     	add	x0, x0, #0x9c7
1007fe34c:     	mov	x1, x28
1007fe350:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1007fe354:     	ldur	x0, [x29, #-0x100]
1007fe358:     	bl	0x1007fa400 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1007fe35c:     	tbz	w0, #0x0, 0x1007ff978 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3580>
1007fe360:     	cbz	x19, 0x1007fe384 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1f8c>
1007fe364:     	ldr	x8, [x19]
1007fe368:     	subs	x8, x8, #0x1
1007fe36c:     	str	x8, [x19]
1007fe370:     	b.ne	0x1007fe384 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1f8c>
1007fe374:     	ldr	x8, [x19, #0x8]
1007fe378:     	ldr	x8, [x8, #0x30]
1007fe37c:     	mov	x0, x19
1007fe380:     	blr	x8
1007fe384:     	ldr	x8, [x28]
1007fe388:     	subs	x8, x8, #0x1
1007fe38c:     	str	x8, [x28]
1007fe390:     	b.ne	0x1007fe3a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1fac>
1007fe394:     	ldr	x8, [x28, #0x8]
1007fe398:     	ldr	x8, [x8, #0x30]
1007fe39c:     	mov	x0, x28
1007fe3a0:     	blr	x8
1007fe3a4:     	str	x25, [sp, #0xe0]
1007fe3a8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fe3ac:     	ldr	x2, [x8, #0x608]
1007fe3b0:     	ldp	x0, x1, [x29, #-0x100]
1007fe3b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fe3b8:     	cbnz	x0, 0x1007fd3f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0xff8>
1007fe3bc:     	b	0x1007ff044 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c4c>
1007fe3c0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1007fe3c4:     	add	x0, x0, #0x9c7
1007fe3c8:     	mov	x1, x20
1007fe3cc:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1007fe3d0:     	ldur	x0, [x29, #-0x100]
1007fe3d4:     	bl	0x1007fa400 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1007fe3d8:     	tbz	w0, #0x0, 0x1007ff9b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x35bc>
1007fe3dc:     	ldr	x9, [sp, #0xa8]
1007fe3e0:     	ldr	x8, [x9]
1007fe3e4:     	add	x8, x8, #0x1
1007fe3e8:     	str	x8, [x9]
1007fe3ec:     	ldr	x8, [x20]
1007fe3f0:     	subs	x8, x8, #0x1
1007fe3f4:     	str	x8, [x20]
1007fe3f8:     	b.eq	0x1007fe418 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2020>
1007fe3fc:     	ldr	x9, [sp, #0xa8]
1007fe400:     	ldr	x8, [x9]
1007fe404:     	subs	x8, x8, #0x1
1007fe408:     	str	x8, [x9]
1007fe40c:     	b.eq	0x1007fe43c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2044>
1007fe410:     	cbnz	x19, 0x1007fe450 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2058>
1007fe414:     	b	0x1007fe490 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2098>
1007fe418:     	ldr	x8, [x20, #0x8]
1007fe41c:     	ldr	x8, [x8, #0x30]
1007fe420:     	mov	x0, x20
1007fe424:     	blr	x8
1007fe428:     	ldr	x9, [sp, #0xa8]
1007fe42c:     	ldr	x8, [x9]
1007fe430:     	subs	x8, x8, #0x1
1007fe434:     	str	x8, [x9]
1007fe438:     	b.ne	0x1007fe410 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2018>
1007fe43c:     	ldr	x0, [sp, #0xa8]
1007fe440:     	ldr	x8, [x0, #0x8]
1007fe444:     	ldr	x8, [x8, #0x30]
1007fe448:     	blr	x8
1007fe44c:     	cbz	x19, 0x1007fe490 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2098>
1007fe450:     	ldr	x8, [x19]
1007fe454:     	subs	x8, x8, #0x1
1007fe458:     	str	x8, [x19]
1007fe45c:     	b.ne	0x1007fe474 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x207c>
1007fe460:     	ldr	x8, [x19, #0x8]
1007fe464:     	ldr	x8, [x8, #0x30]
1007fe468:     	mov	x0, x19
1007fe46c:     	blr	x8
1007fe470:     	ldr	x8, [x19]
1007fe474:     	subs	x8, x8, #0x1
1007fe478:     	str	x8, [x19]
1007fe47c:     	b.ne	0x1007fe490 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2098>
1007fe480:     	ldr	x8, [x19, #0x8]
1007fe484:     	ldr	x8, [x8, #0x30]
1007fe488:     	mov	x0, x19
1007fe48c:     	blr	x8
1007fe490:     	ldr	x9, [sp, #0x100]
1007fe494:     	ldr	x8, [x9]
1007fe498:     	subs	x8, x8, #0x1
1007fe49c:     	str	x8, [x9]
1007fe4a0:     	b.ne	0x1007fd770 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1378>
1007fe4a4:     	ldr	x0, [sp, #0x100]
1007fe4a8:     	ldr	x8, [x0, #0x8]
1007fe4ac:     	ldr	x8, [x8, #0x30]
1007fe4b0:     	blr	x8
1007fe4b4:     	b	0x1007fd770 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x1378>
1007fe4b8:     	mov	x23, #0x0               ; =0
1007fe4bc:     	mov	x9, #0x0                ; =0
1007fe4c0:     	mov	x12, #0x0               ; =0
1007fe4c4:     	mov	x22, #0x0               ; =0
1007fe4c8:     	mov	x28, #0x0               ; =0
1007fe4cc:     	mov	x25, #0x0               ; =0
1007fe4d0:     	mov	x14, #0x0               ; =0
1007fe4d4:     	mov	x13, #0x0               ; =0
1007fe4d8:     	mov	x27, #0x0               ; =0
1007fe4dc:     	ldr	q0, [x21, #0x60]
1007fe4e0:     	stur	q0, [x29, #-0x70]
1007fe4e4:     	ldr	x8, [x21, #0x70]
1007fe4e8:     	stur	x8, [x29, #-0x60]
1007fe4ec:     	stp	xzr, xzr, [x21, #0x68]
1007fe4f0:     	str	xzr, [x21, #0x60]
1007fe4f4:     	mov	w1, #0xad               ; =173
1007fe4f8:     	ldp	x11, x10, [sp, #0xb0]
1007fe4fc:     	ldr	x16, [sp, #0xd0]
1007fe500:     	b	0x1007fc79c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3a4>
1007fe504:     	mov	x19, #0x0               ; =0
1007fe508:     	ldr	x8, [x20, #0x8]
1007fe50c:     	ldr	x8, [x8, #0xe0]
1007fe510:     	cbz	x8, 0x1007fef0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2b14>
1007fe514:     	mov	x0, x20
1007fe518:     	blr	x8
1007fe51c:     	cbz	x0, 0x1007fe7a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x23a8>
1007fe520:     	mov	x27, x0
1007fe524:     	cbz	x19, 0x1007fe578 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2180>
1007fe528:     	ldr	x8, [x19]
1007fe52c:     	subs	x8, x8, #0x1
1007fe530:     	str	x8, [x19]
1007fe534:     	b.ne	0x1007fe548 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2150>
1007fe538:     	ldr	x8, [x19, #0x8]
1007fe53c:     	ldr	x8, [x8, #0x30]
1007fe540:     	mov	x0, x19
1007fe544:     	blr	x8
1007fe548:     	ldr	x8, [x27]
1007fe54c:     	add	x8, x8, #0x1
1007fe550:     	str	x8, [x27]
1007fe554:     	ldr	x8, [x19]
1007fe558:     	subs	x8, x8, #0x1
1007fe55c:     	str	x8, [x19]
1007fe560:     	b.ne	0x1007fe584 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x218c>
1007fe564:     	ldr	x8, [x19, #0x8]
1007fe568:     	ldr	x8, [x8, #0x30]
1007fe56c:     	mov	x0, x19
1007fe570:     	blr	x8
1007fe574:     	b	0x1007fe584 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x218c>
1007fe578:     	ldr	x8, [x27]
1007fe57c:     	add	x8, x8, #0x1
1007fe580:     	str	x8, [x27]
1007fe584:     	bl	0x1007ff9ec <_module_var_accessor_backend$services$cli_providers$codex_cli_adapter$Mapping>
1007fe588:     	cbz	x0, 0x1007fef68 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2b70>
1007fe58c:     	mov	x1, x0
1007fe590:     	mov	x0, x27
1007fe594:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007fe598:     	mov	x19, x27
1007fe59c:     	cbz	w0, 0x1007fe508 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2110>
1007fe5a0:     	cmn	w0, #0x1
1007fe5a4:     	b.ne	0x1007fe820 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2428>
1007fe5a8:     	mov	x0, #0x0                ; =0
1007fe5ac:     	mov	x23, #0x0               ; =0
1007fe5b0:     	mov	x9, #0x0                ; =0
1007fe5b4:     	mov	x12, #0x0               ; =0
1007fe5b8:     	mov	x22, #0x0               ; =0
1007fe5bc:     	mov	x28, #0x0               ; =0
1007fe5c0:     	mov	x15, #0x0               ; =0
1007fe5c4:     	mov	x14, #0x0               ; =0
1007fe5c8:     	mov	x13, #0x0               ; =0
1007fe5cc:     	ldr	x16, [sp, #0xd0]
1007fe5d0:     	b	0x1007fe728 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2330>
1007fe5d4:     	ldp	x8, x9, [sp, #0xa0]
1007fe5d8:     	stp	x23, x9, [sp, #0xf8]
1007fe5dc:     	str	x8, [sp, #0xf0]
1007fe5e0:     	ldr	x8, [sp, #0xc0]
1007fe5e4:     	str	x8, [sp, #0x108]
1007fe5e8:     	ldr	x8, [sp, #0x98]
1007fe5ec:     	stp	x25, x8, [sp, #0xc8]
1007fe5f0:     	mov	x27, x19
1007fe5f4:     	mov	x0, x21
1007fe5f8:     	bl	0x1007fa400 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1007fe5fc:     	tbz	w0, #0x0, 0x1007fe7cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x23d4>
1007fe600:     	cbz	x27, 0x1007fe624 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x222c>
1007fe604:     	ldr	x8, [x27]
1007fe608:     	subs	x8, x8, #0x1
1007fe60c:     	str	x8, [x27]
1007fe610:     	b.ne	0x1007fe624 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x222c>
1007fe614:     	ldr	x8, [x27, #0x8]
1007fe618:     	ldr	x8, [x8, #0x30]
1007fe61c:     	mov	x0, x27
1007fe620:     	blr	x8
1007fe624:     	ldr	x8, [x20]
1007fe628:     	subs	x8, x8, #0x1
1007fe62c:     	str	x8, [x20]
1007fe630:     	b.ne	0x1007fe644 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x224c>
1007fe634:     	ldr	x8, [x20, #0x8]
1007fe638:     	ldr	x8, [x8, #0x30]
1007fe63c:     	mov	x0, x20
1007fe640:     	blr	x8
1007fe644:     	ldur	x1, [x29, #-0xf8]
1007fe648:     	cbz	x1, 0x1007fe8a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x24ac>
1007fe64c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fe650:     	ldr	x20, [x8, #0x898]
1007fe654:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fe658:     	ldr	x2, [x8, #0x8a0]
1007fe65c:     	mov	x0, x21
1007fe660:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007fe664:     	cbz	x0, 0x1007fe8f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2500>
1007fe668:     	mov	x23, x0
1007fe66c:     	mov	w0, #0x3                ; =3
1007fe670:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007fe674:     	mov	x19, x0
1007fe678:     	mov	x1, x20
1007fe67c:     	mov	x2, x23
1007fe680:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fe684:     	ldr	x8, [x23]
1007fe688:     	subs	x8, x8, #0x1
1007fe68c:     	str	x8, [x23]
1007fe690:     	b.ne	0x1007fe6a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x22ac>
1007fe694:     	ldr	x8, [x23, #0x8]
1007fe698:     	ldr	x8, [x8, #0x30]
1007fe69c:     	mov	x0, x23
1007fe6a0:     	blr	x8
1007fe6a4:     	ldr	x2, [sp, #0xd0]
1007fe6a8:     	cbz	x2, 0x1007fe92c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2534>
1007fe6ac:     	adrp	x23, 0x102604000 <__MergedGlobals.83+0x480>
1007fe6b0:     	add	x23, x23, #0x858
1007fe6b4:     	ldr	x1, [x23, #0x50]
1007fe6b8:     	mov	x0, x19
1007fe6bc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fe6c0:     	ldr	x2, [x23]
1007fe6c4:     	ldr	x8, [sp, #0xb0]
1007fe6c8:     	cbz	x8, 0x1007fe9a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x25a8>
1007fe6cc:     	mov	x0, x19
1007fe6d0:     	mov	x1, x2
1007fe6d4:     	ldr	x2, [sp, #0xb0]
1007fe6d8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007fe6dc:     	ldr	x0, [x21, #0x38]
1007fe6e0:     	bl	0x1007f76b4 <_popFrameStack>
1007fe6e4:     	ldr	x9, [sp, #0xb8]
1007fe6e8:     	ldr	x8, [x9]
1007fe6ec:     	subs	x8, x8, #0x1
1007fe6f0:     	str	x8, [x9]
1007fe6f4:     	b.eq	0x1007fea58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2660>
1007fe6f8:     	ldr	x9, [sp, #0xb0]
1007fe6fc:     	ldr	x8, [x9]
1007fe700:     	subs	x8, x8, #0x1
1007fe704:     	str	x8, [x9]
1007fe708:     	b.eq	0x1007fea7c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2684>
1007fe70c:     	cbnz	x26, 0x1007fea90 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2698>
1007fe710:     	b	0x1007feab0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x26b8>
1007fe714:     	ldp	x16, x15, [sp, #0x98]
1007fe718:     	ldp	x12, x9, [sp, #0xe0]
1007fe71c:     	ldr	x0, [sp, #0xa8]
1007fe720:     	ldr	x14, [sp, #0xc0]
1007fe724:     	mov	x13, x25
1007fe728:     	ldr	q0, [x21, #0x60]
1007fe72c:     	stur	q0, [x29, #-0x70]
1007fe730:     	ldr	x8, [x21, #0x70]
1007fe734:     	stur	x8, [x29, #-0x60]
1007fe738:     	stp	xzr, xzr, [x21, #0x68]
1007fe73c:     	str	xzr, [x21, #0x60]
1007fe740:     	mov	w1, #0xae               ; =174
1007fe744:     	ldp	x11, x10, [sp, #0xb0]
1007fe748:     	b	0x1007fecc0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x28c8>
1007fe74c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fe750:     	ldr	x2, [x8, #0x7b0]
1007fe754:     	sub	x1, x29, #0x70
1007fe758:     	mov	x0, x21
1007fe75c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007fe760:     	mov	x0, #0x0                ; =0
1007fe764:     	mov	x23, #0x0               ; =0
1007fe768:     	mov	x9, #0x0                ; =0
1007fe76c:     	mov	x12, #0x0               ; =0
1007fe770:     	mov	x22, #0x0               ; =0
1007fe774:     	mov	x28, #0x0               ; =0
1007fe778:     	mov	x25, #0x0               ; =0
1007fe77c:     	mov	x14, #0x0               ; =0
1007fe780:     	mov	x13, #0x0               ; =0
1007fe784:     	mov	x27, #0x0               ; =0
1007fe788:     	mov	x16, #0x0               ; =0
1007fe78c:     	mov	x26, #0x0               ; =0
1007fe790:     	mov	x11, #0x0               ; =0
1007fe794:     	mov	x10, #0x0               ; =0
1007fe798:     	mov	w1, #0xa4               ; =164
1007fe79c:     	b	0x1007fc79c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3a4>
1007fe7a0:     	stp	xzr, xzr, [sp, #0xf8]
1007fe7a4:     	stp	xzr, xzr, [sp, #0xe0]
1007fe7a8:     	mov	x22, #0x0               ; =0
1007fe7ac:     	mov	x28, #0x0               ; =0
1007fe7b0:     	str	xzr, [sp, #0xf0]
1007fe7b4:     	str	xzr, [sp, #0x108]
1007fe7b8:     	str	xzr, [sp, #0xc8]
1007fe7bc:     	mov	x27, x19
1007fe7c0:     	mov	x0, x21
1007fe7c4:     	bl	0x1007fa400 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1007fe7c8:     	tbnz	w0, #0x0, 0x1007fe600 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2208>
1007fe7cc:     	ldr	q0, [x21, #0x60]
1007fe7d0:     	stur	q0, [x29, #-0x70]
1007fe7d4:     	ldr	x8, [x21, #0x70]
1007fe7d8:     	stur	x8, [x29, #-0x60]
1007fe7dc:     	stp	xzr, xzr, [x21, #0x68]
1007fe7e0:     	str	xzr, [x21, #0x60]
1007fe7e4:     	mov	w1, #0xad               ; =173
1007fe7e8:     	ldr	x16, [sp, #0xd0]
1007fe7ec:     	ldur	q0, [x29, #-0x70]
1007fe7f0:     	stur	q0, [x29, #-0xd0]
1007fe7f4:     	ldur	x8, [x29, #-0x60]
1007fe7f8:     	stur	x8, [x29, #-0xc0]
1007fe7fc:     	stp	xzr, xzr, [x29, #-0x68]
1007fe800:     	stur	xzr, [x29, #-0x70]
1007fe804:     	ldp	x12, x9, [sp, #0xe0]
1007fe808:     	ldp	x11, x10, [sp, #0xb0]
1007fe80c:     	ldr	x13, [sp, #0xc8]
1007fe810:     	ldp	x0, x14, [sp, #0x100]
1007fe814:     	ldp	x25, x23, [sp, #0xf0]
1007fe818:     	cbnz	x27, 0x1007fecdc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x28e4>
1007fe81c:     	b	0x1007fed58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2960>
1007fe820:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fe824:     	ldr	x2, [x8, #0x7d0]
1007fe828:     	sub	x1, x29, #0x70
1007fe82c:     	mov	x0, x21
1007fe830:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007fe834:     	ldur	x8, [x29, #-0x70]
1007fe838:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fe83c:     	ldr	x9, [x9, #0x388]
1007fe840:     	cmp	x8, x9
1007fe844:     	b.eq	0x1007fe864 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x246c>
1007fe848:     	cbz	x8, 0x1007fe864 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x246c>
1007fe84c:     	sub	x8, x29, #0x70
1007fe850:     	sub	x1, x29, #0x70
1007fe854:     	orr	x2, x8, #0x8
1007fe858:     	add	x3, x8, #0x10
1007fe85c:     	mov	x0, x21
1007fe860:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007fe864:     	ldur	x1, [x29, #-0x68]
1007fe868:     	ldr	x0, [x21, #0x140]
1007fe86c:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
1007fe870:     	mov	x0, #0x0                ; =0
1007fe874:     	mov	x23, #0x0               ; =0
1007fe878:     	mov	x9, #0x0                ; =0
1007fe87c:     	mov	x12, #0x0               ; =0
1007fe880:     	mov	x22, #0x0               ; =0
1007fe884:     	mov	x28, #0x0               ; =0
1007fe888:     	mov	x15, #0x0               ; =0
1007fe88c:     	mov	x14, #0x0               ; =0
1007fe890:     	mov	x13, #0x0               ; =0
1007fe894:     	mov	w1, #0xb0               ; =176
1007fe898:     	ldp	x11, x10, [sp, #0xb0]
1007fe89c:     	ldr	x16, [sp, #0xd0]
1007fe8a0:     	b	0x1007fecc0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x28c8>
1007fe8a4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fe8a8:     	ldr	x2, [x8, #0x7d0]
1007fe8ac:     	sub	x1, x29, #0x70
1007fe8b0:     	mov	x0, x21
1007fe8b4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007fe8b8:     	ldur	x8, [x29, #-0x70]
1007fe8bc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fe8c0:     	ldr	x9, [x9, #0x388]
1007fe8c4:     	cmp	x8, x9
1007fe8c8:     	b.eq	0x1007fe8e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x24f0>
1007fe8cc:     	cbz	x8, 0x1007fe8e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x24f0>
1007fe8d0:     	sub	x8, x29, #0x70
1007fe8d4:     	sub	x1, x29, #0x70
1007fe8d8:     	orr	x2, x8, #0x8
1007fe8dc:     	add	x3, x8, #0x10
1007fe8e0:     	mov	x0, x21
1007fe8e4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007fe8e8:     	ldur	x1, [x29, #-0x68]
1007fe8ec:     	ldr	x0, [x21, #0x140]
1007fe8f0:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
1007fe8f4:     	b	0x1007fe910 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2518>
1007fe8f8:     	ldr	q0, [x21, #0x60]
1007fe8fc:     	stur	q0, [x29, #-0x70]
1007fe900:     	ldr	x8, [x21, #0x70]
1007fe904:     	stur	x8, [x29, #-0x60]
1007fe908:     	stp	xzr, xzr, [x21, #0x68]
1007fe90c:     	str	xzr, [x21, #0x60]
1007fe910:     	mov	w1, #0xe3               ; =227
1007fe914:     	ldp	x12, x9, [sp, #0xe0]
1007fe918:     	ldp	x11, x10, [sp, #0xb0]
1007fe91c:     	ldp	x13, x16, [sp, #0xc8]
1007fe920:     	ldp	x0, x14, [sp, #0x100]
1007fe924:     	ldp	x25, x23, [sp, #0xf0]
1007fe928:     	b	0x1007fc79c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3a4>
1007fe92c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fe930:     	ldr	x2, [x8, #0x810]
1007fe934:     	sub	x1, x29, #0x70
1007fe938:     	mov	x0, x21
1007fe93c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007fe940:     	ldur	x8, [x29, #-0x70]
1007fe944:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fe948:     	ldr	x9, [x9, #0x388]
1007fe94c:     	mov	w20, #0xe4              ; =228
1007fe950:     	cmp	x8, x9
1007fe954:     	b.eq	0x1007fe9e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x25ec>
1007fe958:     	cbnz	x8, 0x1007fe9cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x25d4>
1007fe95c:     	b	0x1007fe9e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x25ec>
1007fe960:     	ldr	q0, [x21, #0x60]
1007fe964:     	stur	q0, [x29, #-0x70]
1007fe968:     	ldr	x8, [x21, #0x70]
1007fe96c:     	stur	x8, [x29, #-0x60]
1007fe970:     	stp	xzr, xzr, [x21, #0x68]
1007fe974:     	str	xzr, [x21, #0x60]
1007fe978:     	ldr	x8, [x19]
1007fe97c:     	subs	x8, x8, #0x1
1007fe980:     	str	x8, [x19]
1007fe984:     	b.ne	0x1007fe998 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x25a0>
1007fe988:     	ldr	x8, [x19, #0x8]
1007fe98c:     	ldr	x8, [x8, #0x30]
1007fe990:     	mov	x0, x19
1007fe994:     	blr	x8
1007fe998:     	mov	w1, #0xb1               ; =177
1007fe99c:     	b	0x1007feca4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x28ac>
1007fe9a0:     	sub	x1, x29, #0x70
1007fe9a4:     	mov	x0, x21
1007fe9a8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007fe9ac:     	ldur	x8, [x29, #-0x70]
1007fe9b0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fe9b4:     	ldr	x9, [x9, #0x388]
1007fe9b8:     	mov	w20, #0xe5              ; =229
1007fe9bc:     	cmp	x8, x9
1007fe9c0:     	b.eq	0x1007fedec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x29f4>
1007fe9c4:     	ldur	x21, [x29, #-0x100]
1007fe9c8:     	cbz	x8, 0x1007fe9e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x25ec>
1007fe9cc:     	sub	x8, x29, #0x70
1007fe9d0:     	sub	x1, x29, #0x70
1007fe9d4:     	orr	x2, x8, #0x8
1007fe9d8:     	add	x3, x8, #0x10
1007fe9dc:     	mov	x0, x21
1007fe9e0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007fe9e4:     	ldur	x1, [x29, #-0x68]
1007fe9e8:     	ldr	x0, [x21, #0x140]
1007fe9ec:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
1007fe9f0:     	ldr	x8, [x19]
1007fe9f4:     	subs	x8, x8, #0x1
1007fe9f8:     	str	x8, [x19]
1007fe9fc:     	b.ne	0x1007fea10 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2618>
1007fea00:     	ldr	x8, [x19, #0x8]
1007fea04:     	ldr	x8, [x8, #0x30]
1007fea08:     	mov	x0, x19
1007fea0c:     	blr	x8
1007fea10:     	ldp	x12, x9, [sp, #0xe0]
1007fea14:     	ldp	x11, x10, [sp, #0xb0]
1007fea18:     	ldp	x13, x16, [sp, #0xc8]
1007fea1c:     	ldp	x0, x14, [sp, #0x100]
1007fea20:     	ldp	x25, x23, [sp, #0xf0]
1007fea24:     	mov	x1, x20
1007fea28:     	b	0x1007fc79c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3a4>
1007fea2c:     	ldr	q0, [x21, #0x60]
1007fea30:     	stur	q0, [x29, #-0x70]
1007fea34:     	ldr	x8, [x21, #0x70]
1007fea38:     	stur	x8, [x29, #-0x60]
1007fea3c:     	stp	xzr, xzr, [x21, #0x68]
1007fea40:     	str	xzr, [x21, #0x60]
1007fea44:     	mov	w1, #0xb0               ; =176
1007fea48:     	ldp	x10, x14, [sp, #0xb8]
1007fea4c:     	mov	x13, x25
1007fea50:     	ldr	x16, [sp, #0x98]
1007fea54:     	b	0x1007fecb0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x28b8>
1007fea58:     	ldr	x0, [sp, #0xb8]
1007fea5c:     	ldr	x8, [x0, #0x8]
1007fea60:     	ldr	x8, [x8, #0x30]
1007fea64:     	blr	x8
1007fea68:     	ldr	x9, [sp, #0xb0]
1007fea6c:     	ldr	x8, [x9]
1007fea70:     	subs	x8, x8, #0x1
1007fea74:     	str	x8, [x9]
1007fea78:     	b.ne	0x1007fe70c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2314>
1007fea7c:     	ldr	x0, [sp, #0xb0]
1007fea80:     	ldr	x8, [x0, #0x8]
1007fea84:     	ldr	x8, [x8, #0x30]
1007fea88:     	blr	x8
1007fea8c:     	cbz	x26, 0x1007feab0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x26b8>
1007fea90:     	ldr	x8, [x26]
1007fea94:     	subs	x8, x8, #0x1
1007fea98:     	str	x8, [x26]
1007fea9c:     	b.ne	0x1007feab0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x26b8>
1007feaa0:     	ldr	x8, [x26, #0x8]
1007feaa4:     	ldr	x8, [x8, #0x30]
1007feaa8:     	mov	x0, x26
1007feaac:     	blr	x8
1007feab0:     	ldr	x9, [sp, #0xd0]
1007feab4:     	ldr	x8, [x9]
1007feab8:     	subs	x8, x8, #0x1
1007feabc:     	str	x8, [x9]
1007feac0:     	b.ne	0x1007fead4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x26dc>
1007feac4:     	ldr	x0, [sp, #0xd0]
1007feac8:     	ldr	x8, [x0, #0x8]
1007feacc:     	ldr	x8, [x8, #0x30]
1007fead0:     	blr	x8
1007fead4:     	cbz	x27, 0x1007feaf8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2700>
1007fead8:     	ldr	x8, [x27]
1007feadc:     	subs	x8, x8, #0x1
1007feae0:     	str	x8, [x27]
1007feae4:     	b.ne	0x1007feaf8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2700>
1007feae8:     	ldr	x8, [x27, #0x8]
1007feaec:     	ldr	x8, [x8, #0x30]
1007feaf0:     	mov	x0, x27
1007feaf4:     	blr	x8
1007feaf8:     	ldr	x0, [sp, #0xc8]
1007feafc:     	cbz	x0, 0x1007feb1c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2724>
1007feb00:     	ldr	x8, [x0]
1007feb04:     	subs	x8, x8, #0x1
1007feb08:     	str	x8, [x0]
1007feb0c:     	b.ne	0x1007feb1c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2724>
1007feb10:     	ldr	x8, [x0, #0x8]
1007feb14:     	ldr	x8, [x8, #0x30]
1007feb18:     	blr	x8
1007feb1c:     	ldr	x0, [sp, #0x108]
1007feb20:     	cbz	x0, 0x1007feb40 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2748>
1007feb24:     	ldr	x8, [x0]
1007feb28:     	subs	x8, x8, #0x1
1007feb2c:     	str	x8, [x0]
1007feb30:     	b.ne	0x1007feb40 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2748>
1007feb34:     	ldr	x8, [x0, #0x8]
1007feb38:     	ldr	x8, [x8, #0x30]
1007feb3c:     	blr	x8
1007feb40:     	ldr	x0, [sp, #0xf0]
1007feb44:     	cbz	x0, 0x1007feb64 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x276c>
1007feb48:     	ldr	x8, [x0]
1007feb4c:     	subs	x8, x8, #0x1
1007feb50:     	str	x8, [x0]
1007feb54:     	b.ne	0x1007feb64 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x276c>
1007feb58:     	ldr	x8, [x0, #0x8]
1007feb5c:     	ldr	x8, [x8, #0x30]
1007feb60:     	blr	x8
1007feb64:     	cbz	x28, 0x1007feb88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2790>
1007feb68:     	ldr	x8, [x28]
1007feb6c:     	subs	x8, x8, #0x1
1007feb70:     	str	x8, [x28]
1007feb74:     	b.ne	0x1007feb88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2790>
1007feb78:     	ldr	x8, [x28, #0x8]
1007feb7c:     	ldr	x8, [x8, #0x30]
1007feb80:     	mov	x0, x28
1007feb84:     	blr	x8
1007feb88:     	cbz	x22, 0x1007febac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x27b4>
1007feb8c:     	ldr	x8, [x22]
1007feb90:     	subs	x8, x8, #0x1
1007feb94:     	str	x8, [x22]
1007feb98:     	b.ne	0x1007febac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x27b4>
1007feb9c:     	ldr	x8, [x22, #0x8]
1007feba0:     	ldr	x8, [x8, #0x30]
1007feba4:     	mov	x0, x22
1007feba8:     	blr	x8
1007febac:     	ldr	x0, [sp, #0xe0]
1007febb0:     	cbz	x0, 0x1007febd0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x27d8>
1007febb4:     	ldr	x8, [x0]
1007febb8:     	subs	x8, x8, #0x1
1007febbc:     	str	x8, [x0]
1007febc0:     	b.ne	0x1007febd0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x27d8>
1007febc4:     	ldr	x8, [x0, #0x8]
1007febc8:     	ldr	x8, [x8, #0x30]
1007febcc:     	blr	x8
1007febd0:     	ldr	x0, [sp, #0xe8]
1007febd4:     	cbz	x0, 0x1007febf4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x27fc>
1007febd8:     	ldr	x8, [x0]
1007febdc:     	subs	x8, x8, #0x1
1007febe0:     	str	x8, [x0]
1007febe4:     	b.ne	0x1007febf4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x27fc>
1007febe8:     	ldr	x8, [x0, #0x8]
1007febec:     	ldr	x8, [x8, #0x30]
1007febf0:     	blr	x8
1007febf4:     	ldr	x0, [sp, #0xf8]
1007febf8:     	cbz	x0, 0x1007fec18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2820>
1007febfc:     	ldr	x8, [x0]
1007fec00:     	subs	x8, x8, #0x1
1007fec04:     	str	x8, [x0]
1007fec08:     	b.ne	0x1007fec18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2820>
1007fec0c:     	ldr	x8, [x0, #0x8]
1007fec10:     	ldr	x8, [x8, #0x30]
1007fec14:     	blr	x8
1007fec18:     	ldr	x0, [sp, #0x100]
1007fec1c:     	cbz	x0, 0x1007fec3c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2844>
1007fec20:     	ldr	x8, [x0]
1007fec24:     	subs	x8, x8, #0x1
1007fec28:     	str	x8, [x0]
1007fec2c:     	b.ne	0x1007fec3c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2844>
1007fec30:     	ldr	x8, [x0, #0x8]
1007fec34:     	ldr	x8, [x8, #0x30]
1007fec38:     	blr	x8
1007fec3c:     	ldur	x9, [x29, #-0xf8]
1007fec40:     	ldr	x8, [x9]
1007fec44:     	subs	x8, x8, #0x1
1007fec48:     	str	x8, [x9]
1007fec4c:     	b.ne	0x1007fec60 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2868>
1007fec50:     	ldur	x0, [x29, #-0xf8]
1007fec54:     	ldr	x8, [x0, #0x8]
1007fec58:     	ldr	x8, [x8, #0x30]
1007fec5c:     	blr	x8
1007fec60:     	ldr	x9, [sp, #0xd8]
1007fec64:     	ldr	x8, [x9]
1007fec68:     	subs	x8, x8, #0x1
1007fec6c:     	str	x8, [x9]
1007fec70:     	b.ne	0x1007fcc58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x860>
1007fec74:     	ldr	x0, [sp, #0xd8]
1007fec78:     	ldr	x8, [x0, #0x8]
1007fec7c:     	ldr	x8, [x8, #0x30]
1007fec80:     	blr	x8
1007fec84:     	b	0x1007fcc58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x860>
1007fec88:     	ldr	q0, [x21, #0x60]
1007fec8c:     	stur	q0, [x29, #-0x70]
1007fec90:     	ldr	x8, [x21, #0x70]
1007fec94:     	stur	x8, [x29, #-0x60]
1007fec98:     	stp	xzr, xzr, [x21, #0x68]
1007fec9c:     	str	xzr, [x21, #0x60]
1007feca0:     	mov	w1, #0xb0               ; =176
1007feca4:     	ldp	x10, x14, [sp, #0xb8]
1007feca8:     	mov	x13, x25
1007fecac:     	ldp	x20, x16, [sp, #0x90]
1007fecb0:     	ldp	x12, x9, [sp, #0xe0]
1007fecb4:     	ldr	x11, [sp, #0xb0]
1007fecb8:     	ldr	x23, [sp, #0x88]
1007fecbc:     	ldp	x15, x0, [sp, #0xa0]
1007fecc0:     	ldur	q0, [x29, #-0x70]
1007fecc4:     	stur	q0, [x29, #-0xd0]
1007fecc8:     	ldur	x8, [x29, #-0x60]
1007feccc:     	stur	x8, [x29, #-0xc0]
1007fecd0:     	stp	xzr, xzr, [x29, #-0x68]
1007fecd4:     	stur	xzr, [x29, #-0x70]
1007fecd8:     	mov	x25, x15
1007fecdc:     	str	x28, [sp, #0xc0]
1007fece0:     	ldr	x8, [x27]
1007fece4:     	subs	x8, x8, #0x1
1007fece8:     	str	x8, [x27]
1007fecec:     	b.ne	0x1007fed54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x295c>
1007fecf0:     	ldr	x8, [x27, #0x8]
1007fecf4:     	ldr	x8, [x8, #0x30]
1007fecf8:     	mov	x19, x9
1007fecfc:     	str	x20, [sp, #0x90]
1007fed00:     	mov	x20, x12
1007fed04:     	str	x24, [sp, #0x108]
1007fed08:     	mov	x24, x13
1007fed0c:     	mov	x28, x14
1007fed10:     	stp	x25, x23, [sp, #0xf0]
1007fed14:     	mov	x21, x16
1007fed18:     	mov	x23, x0
1007fed1c:     	mov	x0, x27
1007fed20:     	mov	x25, x1
1007fed24:     	blr	x8
1007fed28:     	mov	x1, x25
1007fed2c:     	mov	x0, x23
1007fed30:     	ldp	x25, x23, [sp, #0xf0]
1007fed34:     	mov	x16, x21
1007fed38:     	mov	x14, x28
1007fed3c:     	mov	x13, x24
1007fed40:     	ldr	x24, [sp, #0x108]
1007fed44:     	mov	x12, x20
1007fed48:     	ldr	x20, [sp, #0x90]
1007fed4c:     	ldp	x11, x10, [sp, #0xb0]
1007fed50:     	mov	x9, x19
1007fed54:     	ldr	x28, [sp, #0xc0]
1007fed58:     	ldr	x8, [x20]
1007fed5c:     	subs	x8, x8, #0x1
1007fed60:     	str	x8, [x20]
1007fed64:     	b.ne	0x1007feda4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x29ac>
1007fed68:     	ldr	x8, [x20, #0x8]
1007fed6c:     	ldr	x8, [x8, #0x30]
1007fed70:     	mov	x19, x9
1007fed74:     	stp	x13, x16, [sp, #0xc8]
1007fed78:     	stp	x0, x14, [sp, #0x100]
1007fed7c:     	mov	x0, x20
1007fed80:     	mov	x20, x12
1007fed84:     	mov	x21, x1
1007fed88:     	blr	x8
1007fed8c:     	mov	x1, x21
1007fed90:     	ldp	x0, x14, [sp, #0x100]
1007fed94:     	ldp	x13, x16, [sp, #0xc8]
1007fed98:     	mov	x12, x20
1007fed9c:     	ldp	x11, x10, [sp, #0xb0]
1007feda0:     	mov	x9, x19
1007feda4:     	ldur	q0, [x29, #-0xd0]
1007feda8:     	stur	q0, [x29, #-0x70]
1007fedac:     	ldur	x8, [x29, #-0xc0]
1007fedb0:     	stur	x8, [x29, #-0x60]
1007fedb4:     	b	0x1007fc79c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3a4>
1007fedb8:     	ldr	q0, [x21, #0x60]
1007fedbc:     	stur	q0, [x29, #-0x70]
1007fedc0:     	ldr	x8, [x21, #0x70]
1007fedc4:     	stur	x8, [x29, #-0x60]
1007fedc8:     	stp	xzr, xzr, [x21, #0x68]
1007fedcc:     	str	xzr, [x21, #0x60]
1007fedd0:     	mov	w1, #0xb0               ; =176
1007fedd4:     	ldr	x14, [sp, #0xc0]
1007fedd8:     	mov	x13, x25
1007feddc:     	ldr	x16, [sp, #0x98]
1007fede0:     	ldp	x12, x9, [sp, #0xe0]
1007fede4:     	ldp	x11, x10, [sp, #0xb0]
1007fede8:     	b	0x1007fecbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x28c4>
1007fedec:     	ldur	x21, [x29, #-0x100]
1007fedf0:     	b	0x1007fe9e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x25ec>
1007fedf4:     	ldr	x8, [sp, #0x98]
1007fedf8:     	str	x8, [sp, #0xd0]
1007fedfc:     	b	0x1007fef28 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2b30>
1007fee00:     	ldr	x8, [sp, #0x98]
1007fee04:     	str	x8, [sp, #0xd0]
1007fee08:     	b	0x1007fef84 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2b8c>
1007fee0c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fee10:     	ldr	x2, [x8, #0x7e8]
1007fee14:     	sub	x1, x29, #0x70
1007fee18:     	mov	x0, x21
1007fee1c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007fee20:     	ldur	x8, [x29, #-0x70]
1007fee24:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fee28:     	ldr	x9, [x9, #0x388]
1007fee2c:     	cmp	x8, x9
1007fee30:     	b.eq	0x1007fee50 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2a58>
1007fee34:     	cbz	x8, 0x1007fee50 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2a58>
1007fee38:     	sub	x8, x29, #0x70
1007fee3c:     	sub	x1, x29, #0x70
1007fee40:     	orr	x2, x8, #0x8
1007fee44:     	add	x3, x8, #0x10
1007fee48:     	ldur	x0, [x29, #-0x100]
1007fee4c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007fee50:     	ldur	x1, [x29, #-0x68]
1007fee54:     	ldur	x8, [x29, #-0x100]
1007fee58:     	ldr	x0, [x8, #0x140]
1007fee5c:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
1007fee60:     	mov	x0, #0x0                ; =0
1007fee64:     	mov	x23, #0x0               ; =0
1007fee68:     	mov	x9, #0x0                ; =0
1007fee6c:     	mov	x12, #0x0               ; =0
1007fee70:     	mov	x22, #0x0               ; =0
1007fee74:     	mov	x28, #0x0               ; =0
1007fee78:     	mov	x15, #0x0               ; =0
1007fee7c:     	mov	x14, #0x0               ; =0
1007fee80:     	mov	w1, #0xb3               ; =179
1007fee84:     	ldp	x11, x10, [sp, #0xb0]
1007fee88:     	ldr	x20, [sp, #0x90]
1007fee8c:     	ldr	x13, [sp, #0xc8]
1007fee90:     	b	0x1007fe89c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x24a4>
1007fee94:     	ldr	q0, [x21, #0x60]
1007fee98:     	stur	q0, [x29, #-0x70]
1007fee9c:     	ldr	x8, [x21, #0x70]
1007feea0:     	stur	x8, [x29, #-0x60]
1007feea4:     	stp	xzr, xzr, [x21, #0x68]
1007feea8:     	str	xzr, [x21, #0x60]
1007feeac:     	ldr	x8, [x19]
1007feeb0:     	subs	x8, x8, #0x1
1007feeb4:     	str	x8, [x19]
1007feeb8:     	b.ne	0x1007feecc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2ad4>
1007feebc:     	ldr	x8, [x19, #0x8]
1007feec0:     	ldr	x8, [x8, #0x30]
1007feec4:     	mov	x0, x19
1007feec8:     	blr	x8
1007feecc:     	ldr	x8, [x20]
1007feed0:     	subs	x8, x8, #0x1
1007feed4:     	str	x8, [x20]
1007feed8:     	b.ne	0x1007fe998 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x25a0>
1007feedc:     	ldr	x8, [x20, #0x8]
1007feee0:     	ldr	x8, [x8, #0x30]
1007feee4:     	mov	x0, x20
1007feee8:     	b	0x1007fe994 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x259c>
1007feeec:     	ldr	q0, [x21, #0x60]
1007feef0:     	stur	q0, [x29, #-0x70]
1007feef4:     	ldr	x8, [x21, #0x70]
1007feef8:     	stur	x8, [x29, #-0x60]
1007feefc:     	stp	xzr, xzr, [x21, #0x68]
1007fef00:     	str	xzr, [x21, #0x60]
1007fef04:     	mov	w1, #0xb5               ; =181
1007fef08:     	b	0x1007fefd0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2bd8>
1007fef0c:     	stp	xzr, xzr, [sp, #0xa0]
1007fef10:     	mov	x23, #0x0               ; =0
1007fef14:     	stp	xzr, xzr, [sp, #0xe0]
1007fef18:     	mov	x22, #0x0               ; =0
1007fef1c:     	mov	x28, #0x0               ; =0
1007fef20:     	str	xzr, [sp, #0xc0]
1007fef24:     	mov	x25, #0x0               ; =0
1007fef28:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1007fef2c:     	add	x0, x0, #0x9c7
1007fef30:     	mov	x1, x20
1007fef34:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1007fef38:     	ldp	x8, x9, [sp, #0xa0]
1007fef3c:     	stp	x23, x9, [sp, #0xf8]
1007fef40:     	str	x8, [sp, #0xf0]
1007fef44:     	ldr	x8, [sp, #0xc0]
1007fef48:     	str	x8, [sp, #0x108]
1007fef4c:     	str	x25, [sp, #0xc8]
1007fef50:     	mov	x27, x19
1007fef54:     	ldur	x21, [x29, #-0x100]
1007fef58:     	mov	x0, x21
1007fef5c:     	bl	0x1007fa400 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1007fef60:     	tbnz	w0, #0x0, 0x1007fe600 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2208>
1007fef64:     	b	0x1007fe7cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x23d4>
1007fef68:     	stp	xzr, xzr, [sp, #0xa0]
1007fef6c:     	mov	x23, #0x0               ; =0
1007fef70:     	stp	xzr, xzr, [sp, #0xe0]
1007fef74:     	mov	x22, #0x0               ; =0
1007fef78:     	mov	x28, #0x0               ; =0
1007fef7c:     	str	xzr, [sp, #0xc0]
1007fef80:     	mov	x25, #0x0               ; =0
1007fef84:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007fef88:     	ldr	x2, [x8, #0x7b0]
1007fef8c:     	sub	x1, x29, #0x70
1007fef90:     	ldur	x0, [x29, #-0x100]
1007fef94:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007fef98:     	mov	w1, #0xae               ; =174
1007fef9c:     	ldp	x10, x14, [sp, #0xb8]
1007fefa0:     	mov	x13, x25
1007fefa4:     	ldp	x12, x9, [sp, #0xe0]
1007fefa8:     	ldr	x11, [sp, #0xb0]
1007fefac:     	ldr	x16, [sp, #0xd0]
1007fefb0:     	b	0x1007fecbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x28c4>
1007fefb4:     	ldr	q0, [x21, #0x60]
1007fefb8:     	stur	q0, [x29, #-0x70]
1007fefbc:     	ldr	x8, [x21, #0x70]
1007fefc0:     	stur	x8, [x29, #-0x60]
1007fefc4:     	stp	xzr, xzr, [x21, #0x68]
1007fefc8:     	str	xzr, [x21, #0x60]
1007fefcc:     	mov	w1, #0xb3               ; =179
1007fefd0:     	ldp	x10, x14, [sp, #0xb8]
1007fefd4:     	ldp	x20, x16, [sp, #0x90]
1007fefd8:     	ldp	x12, x9, [sp, #0xe0]
1007fefdc:     	ldr	x11, [sp, #0xb0]
1007fefe0:     	ldr	x13, [sp, #0xc8]
1007fefe4:     	b	0x1007fecbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x28c4>
1007fefe8:     	ldur	x9, [x29, #-0x100]
1007fefec:     	ldr	q0, [x9, #0x60]
1007feff0:     	stur	q0, [x29, #-0x70]
1007feff4:     	ldr	x8, [x9, #0x70]
1007feff8:     	stur	x8, [x29, #-0x60]
1007feffc:     	stp	xzr, xzr, [x9, #0x68]
1007ff000:     	str	xzr, [x9, #0x60]
1007ff004:     	mov	w1, #0xb5               ; =181
1007ff008:     	ldp	x10, x14, [sp, #0xb8]
1007ff00c:     	ldp	x20, x16, [sp, #0x90]
1007ff010:     	ldp	x12, x9, [sp, #0xe0]
1007ff014:     	ldr	x11, [sp, #0xb0]
1007ff018:     	ldr	x13, [sp, #0xc8]
1007ff01c:     	b	0x1007fecb8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x28c0>
1007ff020:     	ldr	q0, [x21, #0x60]
1007ff024:     	stur	q0, [x29, #-0x70]
1007ff028:     	ldr	x8, [x21, #0x70]
1007ff02c:     	stur	x8, [x29, #-0x60]
1007ff030:     	stp	xzr, xzr, [x21, #0x68]
1007ff034:     	str	xzr, [x21, #0x60]
1007ff038:     	mov	w1, #0xb3               ; =179
1007ff03c:     	ldr	x14, [sp, #0xc0]
1007ff040:     	b	0x1007feddc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x29e4>
1007ff044:     	ldur	x9, [x29, #-0x100]
1007ff048:     	ldr	q0, [x9, #0x60]
1007ff04c:     	stur	q0, [x29, #-0x70]
1007ff050:     	ldr	x8, [x9, #0x70]
1007ff054:     	stur	x8, [x29, #-0x60]
1007ff058:     	stp	xzr, xzr, [x9, #0x68]
1007ff05c:     	str	xzr, [x9, #0x60]
1007ff060:     	mov	w1, #0xc8               ; =200
1007ff064:     	b	0x1007ff15c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d64>
1007ff068:     	ldur	x9, [x29, #-0x100]
1007ff06c:     	ldr	q0, [x9, #0x60]
1007ff070:     	stur	q0, [x29, #-0x70]
1007ff074:     	ldr	x8, [x9, #0x70]
1007ff078:     	stur	x8, [x29, #-0x60]
1007ff07c:     	stp	xzr, xzr, [x9, #0x68]
1007ff080:     	str	xzr, [x9, #0x60]
1007ff084:     	mov	w1, #0xb8               ; =184
1007ff088:     	b	0x1007ff008 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c10>
1007ff08c:     	ldur	x9, [x29, #-0x100]
1007ff090:     	ldr	q0, [x9, #0x60]
1007ff094:     	stur	q0, [x29, #-0x70]
1007ff098:     	ldr	x8, [x9, #0x70]
1007ff09c:     	stur	x8, [x29, #-0x60]
1007ff0a0:     	stp	xzr, xzr, [x9, #0x68]
1007ff0a4:     	str	xzr, [x9, #0x60]
1007ff0a8:     	mov	w1, #0xbc               ; =188
1007ff0ac:     	b	0x1007ff228 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e30>
1007ff0b0:     	ldur	x9, [x29, #-0x100]
1007ff0b4:     	ldr	q0, [x9, #0x60]
1007ff0b8:     	stur	q0, [x29, #-0x70]
1007ff0bc:     	ldr	x8, [x9, #0x70]
1007ff0c0:     	stur	x8, [x29, #-0x60]
1007ff0c4:     	stp	xzr, xzr, [x9, #0x68]
1007ff0c8:     	str	xzr, [x9, #0x60]
1007ff0cc:     	mov	w19, #0xd8              ; =216
1007ff0d0:     	b	0x1007ff66c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3274>
1007ff0d4:     	ldur	x9, [x29, #-0x100]
1007ff0d8:     	ldr	q0, [x9, #0x60]
1007ff0dc:     	stur	q0, [x29, #-0x70]
1007ff0e0:     	ldr	x8, [x9, #0x70]
1007ff0e4:     	stur	x8, [x29, #-0x60]
1007ff0e8:     	stp	xzr, xzr, [x9, #0x68]
1007ff0ec:     	str	xzr, [x9, #0x60]
1007ff0f0:     	ldr	x8, [x19]
1007ff0f4:     	subs	x8, x8, #0x1
1007ff0f8:     	str	x8, [x19]
1007ff0fc:     	b.ne	0x1007ff110 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d18>
1007ff100:     	ldr	x8, [x19, #0x8]
1007ff104:     	ldr	x8, [x8, #0x30]
1007ff108:     	mov	x0, x19
1007ff10c:     	blr	x8
1007ff110:     	mov	w1, #0xc9               ; =201
1007ff114:     	b	0x1007ff15c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d64>
1007ff118:     	ldur	x9, [x29, #-0x100]
1007ff11c:     	ldr	q0, [x9, #0x60]
1007ff120:     	stur	q0, [x29, #-0x70]
1007ff124:     	ldr	x8, [x9, #0x70]
1007ff128:     	stur	x8, [x29, #-0x60]
1007ff12c:     	stp	xzr, xzr, [x9, #0x68]
1007ff130:     	str	xzr, [x9, #0x60]
1007ff134:     	mov	w19, #0xd9              ; =217
1007ff138:     	b	0x1007ff66c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3274>
1007ff13c:     	ldur	x9, [x29, #-0x100]
1007ff140:     	ldr	q0, [x9, #0x60]
1007ff144:     	stur	q0, [x29, #-0x70]
1007ff148:     	ldr	x8, [x9, #0x70]
1007ff14c:     	stur	x8, [x29, #-0x60]
1007ff150:     	stp	xzr, xzr, [x9, #0x68]
1007ff154:     	str	xzr, [x9, #0x60]
1007ff158:     	mov	w1, #0xcd               ; =205
1007ff15c:     	ldr	x9, [sp, #0xa8]
1007ff160:     	ldr	x8, [sp, #0x88]
1007ff164:     	stp	x8, x9, [sp, #0xf8]
1007ff168:     	ldr	x20, [sp, #0x90]
1007ff16c:     	ldr	x28, [sp, #0xc0]
1007ff170:     	ldr	x16, [sp, #0x80]
1007ff174:     	b	0x1007fe7ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x23f4>
1007ff178:     	ldur	x9, [x29, #-0x100]
1007ff17c:     	ldr	q0, [x9, #0x60]
1007ff180:     	stur	q0, [x29, #-0x70]
1007ff184:     	ldr	x8, [x9, #0x70]
1007ff188:     	stur	x8, [x29, #-0x60]
1007ff18c:     	stp	xzr, xzr, [x9, #0x68]
1007ff190:     	str	xzr, [x9, #0x60]
1007ff194:     	mov	w1, #0xb7               ; =183
1007ff198:     	b	0x1007ff008 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2c10>
1007ff19c:     	ldur	x9, [x29, #-0x100]
1007ff1a0:     	ldr	q0, [x9, #0x60]
1007ff1a4:     	stur	q0, [x29, #-0x70]
1007ff1a8:     	ldr	x8, [x9, #0x70]
1007ff1ac:     	stur	x8, [x29, #-0x60]
1007ff1b0:     	stp	xzr, xzr, [x9, #0x68]
1007ff1b4:     	str	xzr, [x9, #0x60]
1007ff1b8:     	ldr	x8, [x23]
1007ff1bc:     	subs	x8, x8, #0x1
1007ff1c0:     	str	x8, [x23]
1007ff1c4:     	b.eq	0x1007ff458 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3060>
1007ff1c8:     	mov	w19, #0xd8              ; =216
1007ff1cc:     	b	0x1007ff66c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3274>
1007ff1d0:     	ldur	x9, [x29, #-0x100]
1007ff1d4:     	ldr	q0, [x9, #0x60]
1007ff1d8:     	stur	q0, [x29, #-0x70]
1007ff1dc:     	ldr	x8, [x9, #0x70]
1007ff1e0:     	stur	x8, [x29, #-0x60]
1007ff1e4:     	stp	xzr, xzr, [x9, #0x68]
1007ff1e8:     	str	xzr, [x9, #0x60]
1007ff1ec:     	mov	w1, #0xcb               ; =203
1007ff1f0:     	ldr	x9, [sp, #0xa8]
1007ff1f4:     	ldr	x8, [sp, #0x88]
1007ff1f8:     	stp	x8, x9, [sp, #0xf8]
1007ff1fc:     	str	x19, [sp, #0xe8]
1007ff200:     	b	0x1007ff168 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d70>
1007ff204:     	ldur	x9, [x29, #-0x100]
1007ff208:     	ldr	q0, [x9, #0x60]
1007ff20c:     	stur	q0, [x29, #-0x70]
1007ff210:     	ldr	x8, [x9, #0x70]
1007ff214:     	stur	x8, [x29, #-0x60]
1007ff218:     	stp	xzr, xzr, [x9, #0x68]
1007ff21c:     	str	xzr, [x9, #0x60]
1007ff220:     	mov	w1, #0xbd               ; =189
1007ff224:     	ldr	x28, [sp, #0xc0]
1007ff228:     	ldp	x9, x15, [sp, #0xe8]
1007ff22c:     	ldp	x16, x23, [sp, #0x80]
1007ff230:     	ldp	x11, x10, [sp, #0xb0]
1007ff234:     	ldr	x12, [sp, #0xe0]
1007ff238:     	ldr	x20, [sp, #0x90]
1007ff23c:     	ldr	x13, [sp, #0xc8]
1007ff240:     	ldr	x14, [sp, #0x108]
1007ff244:     	ldr	x0, [sp, #0xa8]
1007ff248:     	b	0x1007fecc0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x28c8>
1007ff24c:     	ldur	x9, [x29, #-0x100]
1007ff250:     	ldr	q0, [x9, #0x60]
1007ff254:     	stur	q0, [x29, #-0x70]
1007ff258:     	ldr	x8, [x9, #0x70]
1007ff25c:     	stur	x8, [x29, #-0x60]
1007ff260:     	stp	xzr, xzr, [x9, #0x68]
1007ff264:     	str	xzr, [x9, #0x60]
1007ff268:     	ldr	x8, [x23]
1007ff26c:     	subs	x8, x8, #0x1
1007ff270:     	str	x8, [x23]
1007ff274:     	b.ne	0x1007ff668 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3270>
1007ff278:     	ldr	x8, [x23, #0x8]
1007ff27c:     	ldr	x8, [x8, #0x30]
1007ff280:     	mov	x0, x23
1007ff284:     	blr	x8
1007ff288:     	b	0x1007ff668 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3270>
1007ff28c:     	ldur	x9, [x29, #-0x100]
1007ff290:     	ldr	q0, [x9, #0x60]
1007ff294:     	stur	q0, [x29, #-0x70]
1007ff298:     	ldr	x8, [x9, #0x70]
1007ff29c:     	stur	x8, [x29, #-0x60]
1007ff2a0:     	stp	xzr, xzr, [x9, #0x68]
1007ff2a4:     	str	xzr, [x9, #0x60]
1007ff2a8:     	mov	x19, x21
1007ff2ac:     	ldur	q0, [x29, #-0x70]
1007ff2b0:     	stur	q0, [x29, #-0x90]
1007ff2b4:     	ldur	x8, [x29, #-0x60]
1007ff2b8:     	stur	x8, [x29, #-0x80]
1007ff2bc:     	stp	xzr, xzr, [x29, #-0x68]
1007ff2c0:     	stur	xzr, [x29, #-0x70]
1007ff2c4:     	ldr	x8, [x20]
1007ff2c8:     	subs	x8, x8, #0x1
1007ff2cc:     	str	x8, [x20]
1007ff2d0:     	b.eq	0x1007ff4d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x30d8>
1007ff2d4:     	ldr	x9, [sp, #0xa8]
1007ff2d8:     	ldr	x8, [x9]
1007ff2dc:     	subs	x8, x8, #0x1
1007ff2e0:     	str	x8, [x9]
1007ff2e4:     	b.eq	0x1007ff4f4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x30fc>
1007ff2e8:     	cbz	x19, 0x1007ff508 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3110>
1007ff2ec:     	ldr	x8, [x19]
1007ff2f0:     	subs	x8, x8, #0x1
1007ff2f4:     	str	x8, [x19]
1007ff2f8:     	b.ne	0x1007ff30c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2f14>
1007ff2fc:     	ldr	x8, [x19, #0x8]
1007ff300:     	ldr	x8, [x8, #0x30]
1007ff304:     	mov	x0, x19
1007ff308:     	blr	x8
1007ff30c:     	ldur	q0, [x29, #-0x90]
1007ff310:     	stur	q0, [x29, #-0xb0]
1007ff314:     	ldur	x8, [x29, #-0x80]
1007ff318:     	stur	x8, [x29, #-0xa0]
1007ff31c:     	stp	xzr, xzr, [x29, #-0x68]
1007ff320:     	stur	xzr, [x29, #-0x70]
1007ff324:     	ldr	x8, [x19]
1007ff328:     	subs	x8, x8, #0x1
1007ff32c:     	str	x8, [x19]
1007ff330:     	b.ne	0x1007ff520 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3128>
1007ff334:     	ldr	x8, [x19, #0x8]
1007ff338:     	ldr	x8, [x8, #0x30]
1007ff33c:     	mov	x0, x19
1007ff340:     	blr	x8
1007ff344:     	b	0x1007ff520 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3128>
1007ff348:     	ldur	x9, [x29, #-0x100]
1007ff34c:     	ldr	q0, [x9, #0x60]
1007ff350:     	stur	q0, [x29, #-0x70]
1007ff354:     	ldr	x8, [x9, #0x70]
1007ff358:     	stur	x8, [x29, #-0x60]
1007ff35c:     	stp	xzr, xzr, [x9, #0x68]
1007ff360:     	str	xzr, [x9, #0x60]
1007ff364:     	mov	w21, #0xc5              ; =197
1007ff368:     	str	x25, [sp, #0xe0]
1007ff36c:     	b	0x1007ff8ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x34f4>
1007ff370:     	ldur	x9, [x29, #-0x100]
1007ff374:     	ldr	q0, [x9, #0x60]
1007ff378:     	stur	q0, [x29, #-0x70]
1007ff37c:     	ldr	x8, [x9, #0x70]
1007ff380:     	stur	x8, [x29, #-0x60]
1007ff384:     	stp	xzr, xzr, [x9, #0x68]
1007ff388:     	str	xzr, [x9, #0x60]
1007ff38c:     	mov	w1, #0xcf               ; =207
1007ff390:     	b	0x1007ff168 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d70>
1007ff394:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ff398:     	ldr	x2, [x8, #0x858]
1007ff39c:     	sub	x1, x29, #0x70
1007ff3a0:     	ldur	x0, [x29, #-0x100]
1007ff3a4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007ff3a8:     	ldur	x8, [x29, #-0x70]
1007ff3ac:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ff3b0:     	ldr	x9, [x9, #0x388]
1007ff3b4:     	cmp	x8, x9
1007ff3b8:     	b.eq	0x1007ff3d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2fe0>
1007ff3bc:     	cbz	x8, 0x1007ff3d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2fe0>
1007ff3c0:     	sub	x8, x29, #0x70
1007ff3c4:     	sub	x1, x29, #0x70
1007ff3c8:     	orr	x2, x8, #0x8
1007ff3cc:     	add	x3, x8, #0x10
1007ff3d0:     	ldur	x0, [x29, #-0x100]
1007ff3d4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007ff3d8:     	ldur	x1, [x29, #-0x68]
1007ff3dc:     	ldur	x8, [x29, #-0x100]
1007ff3e0:     	ldr	x0, [x8, #0x140]
1007ff3e4:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
1007ff3e8:     	mov	w1, #0xd5               ; =213
1007ff3ec:     	ldr	x8, [sp, #0xa8]
1007ff3f0:     	str	x8, [sp, #0x100]
1007ff3f4:     	b	0x1007ff168 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d70>
1007ff3f8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ff3fc:     	ldr	x2, [x8, #0x810]
1007ff400:     	sub	x1, x29, #0x70
1007ff404:     	ldur	x0, [x29, #-0x100]
1007ff408:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007ff40c:     	ldur	x8, [x29, #-0x70]
1007ff410:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ff414:     	ldr	x9, [x9, #0x388]
1007ff418:     	cmp	x8, x9
1007ff41c:     	b.eq	0x1007ff43c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3044>
1007ff420:     	cbz	x8, 0x1007ff43c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3044>
1007ff424:     	sub	x8, x29, #0x70
1007ff428:     	sub	x1, x29, #0x70
1007ff42c:     	orr	x2, x8, #0x8
1007ff430:     	add	x3, x8, #0x10
1007ff434:     	ldur	x0, [x29, #-0x100]
1007ff438:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007ff43c:     	ldur	x1, [x29, #-0x68]
1007ff440:     	ldur	x8, [x29, #-0x100]
1007ff444:     	ldr	x0, [x8, #0x140]
1007ff448:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
1007ff44c:     	mov	x16, #0x0               ; =0
1007ff450:     	mov	w1, #0xb9               ; =185
1007ff454:     	b	0x1007ff584 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x318c>
1007ff458:     	ldr	x8, [x23, #0x8]
1007ff45c:     	ldr	x8, [x8, #0x30]
1007ff460:     	mov	x0, x23
1007ff464:     	blr	x8
1007ff468:     	mov	w19, #0xd8              ; =216
1007ff46c:     	b	0x1007ff66c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3274>
1007ff470:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ff474:     	ldr	x2, [x8, #0x840]
1007ff478:     	sub	x1, x29, #0x70
1007ff47c:     	ldur	x0, [x29, #-0x100]
1007ff480:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007ff484:     	ldur	x8, [x29, #-0x70]
1007ff488:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ff48c:     	ldr	x9, [x9, #0x388]
1007ff490:     	cmp	x8, x9
1007ff494:     	b.eq	0x1007ff4b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x30bc>
1007ff498:     	cbz	x8, 0x1007ff4b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x30bc>
1007ff49c:     	sub	x8, x29, #0x70
1007ff4a0:     	sub	x1, x29, #0x70
1007ff4a4:     	orr	x2, x8, #0x8
1007ff4a8:     	add	x3, x8, #0x10
1007ff4ac:     	ldur	x0, [x29, #-0x100]
1007ff4b0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007ff4b4:     	ldur	x1, [x29, #-0x68]
1007ff4b8:     	ldur	x8, [x29, #-0x100]
1007ff4bc:     	ldr	x0, [x8, #0x140]
1007ff4c0:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
1007ff4c4:     	str	xzr, [sp, #0xf0]
1007ff4c8:     	mov	w19, #0xde              ; =222
1007ff4cc:     	b	0x1007ff66c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3274>
1007ff4d0:     	ldr	x8, [x20, #0x8]
1007ff4d4:     	ldr	x8, [x8, #0x30]
1007ff4d8:     	mov	x0, x20
1007ff4dc:     	blr	x8
1007ff4e0:     	ldr	x9, [sp, #0xa8]
1007ff4e4:     	ldr	x8, [x9]
1007ff4e8:     	subs	x8, x8, #0x1
1007ff4ec:     	str	x8, [x9]
1007ff4f0:     	b.ne	0x1007ff2e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2ef0>
1007ff4f4:     	ldr	x0, [sp, #0xa8]
1007ff4f8:     	ldr	x8, [x0, #0x8]
1007ff4fc:     	ldr	x8, [x8, #0x30]
1007ff500:     	blr	x8
1007ff504:     	cbnz	x19, 0x1007ff2ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2ef4>
1007ff508:     	ldur	q0, [x29, #-0x90]
1007ff50c:     	stur	q0, [x29, #-0xb0]
1007ff510:     	ldur	x8, [x29, #-0x80]
1007ff514:     	stur	x8, [x29, #-0xa0]
1007ff518:     	stp	xzr, xzr, [x29, #-0x68]
1007ff51c:     	stur	xzr, [x29, #-0x70]
1007ff520:     	ldur	q0, [x29, #-0xb0]
1007ff524:     	stur	q0, [x29, #-0x70]
1007ff528:     	ldur	x8, [x29, #-0xa0]
1007ff52c:     	stur	x8, [x29, #-0x60]
1007ff530:     	mov	w1, #0xd0               ; =208
1007ff534:     	b	0x1007ff168 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2d70>
1007ff538:     	ldr	q0, [x21, #0x60]
1007ff53c:     	stur	q0, [x29, #-0x70]
1007ff540:     	ldr	x8, [x21, #0x70]
1007ff544:     	stur	x8, [x29, #-0x60]
1007ff548:     	stp	xzr, xzr, [x21, #0x68]
1007ff54c:     	str	xzr, [x21, #0x60]
1007ff550:     	mov	w1, #0xad               ; =173
1007ff554:     	ldr	x8, [sp, #0xa8]
1007ff558:     	str	x8, [sp, #0x100]
1007ff55c:     	b	0x1007fe7ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x23f4>
1007ff560:     	ldur	x9, [x29, #-0x100]
1007ff564:     	ldr	q0, [x9, #0x60]
1007ff568:     	stur	q0, [x29, #-0x70]
1007ff56c:     	ldr	x8, [x9, #0x70]
1007ff570:     	stur	x8, [x29, #-0x60]
1007ff574:     	stp	xzr, xzr, [x9, #0x68]
1007ff578:     	str	xzr, [x9, #0x60]
1007ff57c:     	mov	w1, #0xb9               ; =185
1007ff580:     	ldr	x16, [sp, #0x98]
1007ff584:     	ldp	x12, x9, [sp, #0xe0]
1007ff588:     	ldp	x11, x10, [sp, #0xb0]
1007ff58c:     	ldr	x20, [sp, #0x90]
1007ff590:     	ldr	x13, [sp, #0xc8]
1007ff594:     	ldr	x14, [sp, #0x108]
1007ff598:     	b	0x1007fecb8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x28c0>
1007ff59c:     	ldur	x9, [x29, #-0x100]
1007ff5a0:     	ldr	q0, [x9, #0x60]
1007ff5a4:     	stur	q0, [x29, #-0x70]
1007ff5a8:     	ldr	x8, [x9, #0x70]
1007ff5ac:     	stur	x8, [x29, #-0x60]
1007ff5b0:     	stp	xzr, xzr, [x9, #0x68]
1007ff5b4:     	str	xzr, [x9, #0x60]
1007ff5b8:     	ldr	x8, [x23]
1007ff5bc:     	subs	x8, x8, #0x1
1007ff5c0:     	str	x8, [x23]
1007ff5c4:     	b.ne	0x1007ff5d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x31e0>
1007ff5c8:     	ldr	x8, [x23, #0x8]
1007ff5cc:     	ldr	x8, [x8, #0x30]
1007ff5d0:     	mov	x0, x23
1007ff5d4:     	blr	x8
1007ff5d8:     	ldr	x8, [x20]
1007ff5dc:     	subs	x8, x8, #0x1
1007ff5e0:     	str	x8, [x20]
1007ff5e4:     	b.ne	0x1007ff1c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2dd0>
1007ff5e8:     	ldr	x8, [x20, #0x8]
1007ff5ec:     	ldr	x8, [x8, #0x30]
1007ff5f0:     	mov	x0, x20
1007ff5f4:     	b	0x1007ff464 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x306c>
1007ff5f8:     	ldur	x9, [x29, #-0x100]
1007ff5fc:     	ldr	q0, [x9, #0x60]
1007ff600:     	stur	q0, [x29, #-0x70]
1007ff604:     	ldr	x8, [x9, #0x70]
1007ff608:     	stur	x8, [x29, #-0x60]
1007ff60c:     	stp	xzr, xzr, [x9, #0x68]
1007ff610:     	str	xzr, [x9, #0x60]
1007ff614:     	mov	w21, #0xc6              ; =198
1007ff618:     	b	0x1007ff8ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x34f4>
1007ff61c:     	ldur	x9, [x29, #-0x100]
1007ff620:     	ldr	q0, [x9, #0x60]
1007ff624:     	stur	q0, [x29, #-0x70]
1007ff628:     	ldr	x8, [x9, #0x70]
1007ff62c:     	stur	x8, [x29, #-0x60]
1007ff630:     	stp	xzr, xzr, [x9, #0x68]
1007ff634:     	str	xzr, [x9, #0x60]
1007ff638:     	ldr	x8, [x23]
1007ff63c:     	subs	x8, x8, #0x1
1007ff640:     	str	x8, [x23]
1007ff644:     	b.ne	0x1007ff658 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3260>
1007ff648:     	ldr	x8, [x23, #0x8]
1007ff64c:     	ldr	x8, [x8, #0x30]
1007ff650:     	mov	x0, x23
1007ff654:     	blr	x8
1007ff658:     	ldr	x8, [x20]
1007ff65c:     	subs	x8, x8, #0x1
1007ff660:     	str	x8, [x20]
1007ff664:     	b.eq	0x1007ff754 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x335c>
1007ff668:     	mov	w19, #0xda              ; =218
1007ff66c:     	ldr	x8, [x21]
1007ff670:     	subs	x8, x8, #0x1
1007ff674:     	str	x8, [x21]
1007ff678:     	b.ne	0x1007ff68c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3294>
1007ff67c:     	ldr	x8, [x21, #0x8]
1007ff680:     	ldr	x8, [x8, #0x30]
1007ff684:     	mov	x0, x21
1007ff688:     	blr	x8
1007ff68c:     	ldr	x8, [sp, #0xa8]
1007ff690:     	str	x8, [sp, #0x100]
1007ff694:     	ldr	x20, [sp, #0x90]
1007ff698:     	ldr	x28, [sp, #0xc0]
1007ff69c:     	ldr	x16, [sp, #0x80]
1007ff6a0:     	mov	x1, x19
1007ff6a4:     	b	0x1007fe7ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x23f4>
1007ff6a8:     	ldur	x9, [x29, #-0x100]
1007ff6ac:     	ldr	q0, [x9, #0x60]
1007ff6b0:     	stur	q0, [x29, #-0x70]
1007ff6b4:     	ldr	x8, [x9, #0x70]
1007ff6b8:     	stur	x8, [x29, #-0x60]
1007ff6bc:     	stp	xzr, xzr, [x9, #0x68]
1007ff6c0:     	str	xzr, [x9, #0x60]
1007ff6c4:     	mov	w21, #0xc1              ; =193
1007ff6c8:     	b	0x1007ff8e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x34ec>
1007ff6cc:     	ldur	x9, [x29, #-0x100]
1007ff6d0:     	ldr	q0, [x9, #0x60]
1007ff6d4:     	stur	q0, [x29, #-0x70]
1007ff6d8:     	ldr	x8, [x9, #0x70]
1007ff6dc:     	stur	x8, [x29, #-0x60]
1007ff6e0:     	stp	xzr, xzr, [x9, #0x68]
1007ff6e4:     	str	xzr, [x9, #0x60]
1007ff6e8:     	mov	w21, #0xbe              ; =190
1007ff6ec:     	b	0x1007ff8ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x34f4>
1007ff6f0:     	ldur	x9, [x29, #-0x100]
1007ff6f4:     	ldr	q0, [x9, #0x60]
1007ff6f8:     	stur	q0, [x29, #-0x70]
1007ff6fc:     	ldr	x8, [x9, #0x70]
1007ff700:     	stur	x8, [x29, #-0x60]
1007ff704:     	stp	xzr, xzr, [x9, #0x68]
1007ff708:     	str	xzr, [x9, #0x60]
1007ff70c:     	ldr	x8, [x19]
1007ff710:     	subs	x8, x8, #0x1
1007ff714:     	str	x8, [x19]
1007ff718:     	b.ne	0x1007ff2a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2eb0>
1007ff71c:     	ldr	x8, [x19, #0x8]
1007ff720:     	ldr	x8, [x8, #0x30]
1007ff724:     	mov	x0, x19
1007ff728:     	blr	x8
1007ff72c:     	b	0x1007ff2a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2eb0>
1007ff730:     	ldur	x9, [x29, #-0x100]
1007ff734:     	ldr	q0, [x9, #0x60]
1007ff738:     	stur	q0, [x29, #-0x70]
1007ff73c:     	ldr	x8, [x9, #0x70]
1007ff740:     	stur	x8, [x29, #-0x60]
1007ff744:     	stp	xzr, xzr, [x9, #0x68]
1007ff748:     	str	xzr, [x9, #0x60]
1007ff74c:     	mov	w21, #0xbf              ; =191
1007ff750:     	b	0x1007ff8e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x34ec>
1007ff754:     	ldr	x8, [x20, #0x8]
1007ff758:     	ldr	x8, [x8, #0x30]
1007ff75c:     	mov	x0, x20
1007ff760:     	b	0x1007ff284 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e8c>
1007ff764:     	ldur	x9, [x29, #-0x100]
1007ff768:     	ldr	q0, [x9, #0x60]
1007ff76c:     	stur	q0, [x29, #-0x70]
1007ff770:     	ldr	x8, [x9, #0x70]
1007ff774:     	stur	x8, [x29, #-0x60]
1007ff778:     	stp	xzr, xzr, [x9, #0x68]
1007ff77c:     	str	xzr, [x9, #0x60]
1007ff780:     	mov	w21, #0xc2              ; =194
1007ff784:     	b	0x1007ff8e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x34ec>
1007ff788:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ff78c:     	ldr	x2, [x8, #0x840]
1007ff790:     	sub	x1, x29, #0x70
1007ff794:     	ldur	x0, [x29, #-0x100]
1007ff798:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007ff79c:     	ldur	x8, [x29, #-0x70]
1007ff7a0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ff7a4:     	ldr	x9, [x9, #0x388]
1007ff7a8:     	cmp	x8, x9
1007ff7ac:     	b.eq	0x1007ff7cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x33d4>
1007ff7b0:     	cbz	x8, 0x1007ff7cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x33d4>
1007ff7b4:     	sub	x8, x29, #0x70
1007ff7b8:     	sub	x1, x29, #0x70
1007ff7bc:     	orr	x2, x8, #0x8
1007ff7c0:     	add	x3, x8, #0x10
1007ff7c4:     	ldur	x0, [x29, #-0x100]
1007ff7c8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007ff7cc:     	ldur	x1, [x29, #-0x68]
1007ff7d0:     	ldur	x8, [x29, #-0x100]
1007ff7d4:     	ldr	x0, [x8, #0x140]
1007ff7d8:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
1007ff7dc:     	str	xzr, [sp, #0xf0]
1007ff7e0:     	mov	w21, #0xc6              ; =198
1007ff7e4:     	b	0x1007ff8ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x34f4>
1007ff7e8:     	ldur	x9, [x29, #-0x100]
1007ff7ec:     	ldr	q0, [x9, #0x60]
1007ff7f0:     	stur	q0, [x29, #-0x70]
1007ff7f4:     	ldr	x8, [x9, #0x70]
1007ff7f8:     	stur	x8, [x29, #-0x60]
1007ff7fc:     	stp	xzr, xzr, [x9, #0x68]
1007ff800:     	str	xzr, [x9, #0x60]
1007ff804:     	mov	w1, #0xbe               ; =190
1007ff808:     	b	0x1007ff224 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2e2c>
1007ff80c:     	ldur	x9, [x29, #-0x100]
1007ff810:     	ldr	q0, [x9, #0x60]
1007ff814:     	stur	q0, [x29, #-0x70]
1007ff818:     	ldr	x8, [x9, #0x70]
1007ff81c:     	stur	x8, [x29, #-0x60]
1007ff820:     	stp	xzr, xzr, [x9, #0x68]
1007ff824:     	str	xzr, [x9, #0x60]
1007ff828:     	ldr	x8, [x22]
1007ff82c:     	subs	x8, x8, #0x1
1007ff830:     	str	x8, [x22]
1007ff834:     	b.eq	0x1007ff8d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x34d8>
1007ff838:     	mov	w21, #0xc1              ; =193
1007ff83c:     	b	0x1007ff8e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x34ec>
1007ff840:     	ldur	x9, [x29, #-0x100]
1007ff844:     	ldr	q0, [x9, #0x60]
1007ff848:     	stur	q0, [x29, #-0x70]
1007ff84c:     	ldr	x8, [x9, #0x70]
1007ff850:     	stur	x8, [x29, #-0x60]
1007ff854:     	stp	xzr, xzr, [x9, #0x68]
1007ff858:     	str	xzr, [x9, #0x60]
1007ff85c:     	stur	x8, [x29, #-0xa0]
1007ff860:     	ldur	q0, [x29, #-0x70]
1007ff864:     	stur	q0, [x29, #-0xb0]
1007ff868:     	b	0x1007ff520 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3128>
1007ff86c:     	ldur	x9, [x29, #-0x100]
1007ff870:     	ldr	q0, [x9, #0x60]
1007ff874:     	stur	q0, [x29, #-0x70]
1007ff878:     	ldr	x8, [x9, #0x70]
1007ff87c:     	stur	x8, [x29, #-0x60]
1007ff880:     	stp	xzr, xzr, [x9, #0x68]
1007ff884:     	str	xzr, [x9, #0x60]
1007ff888:     	mov	w21, #0xc3              ; =195
1007ff88c:     	b	0x1007ff8e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x34ec>
1007ff890:     	ldur	x9, [x29, #-0x100]
1007ff894:     	ldr	q0, [x9, #0x60]
1007ff898:     	stur	q0, [x29, #-0x70]
1007ff89c:     	ldr	x8, [x9, #0x70]
1007ff8a0:     	stur	x8, [x29, #-0x60]
1007ff8a4:     	stp	xzr, xzr, [x9, #0x68]
1007ff8a8:     	str	xzr, [x9, #0x60]
1007ff8ac:     	ldr	x8, [x22]
1007ff8b0:     	subs	x8, x8, #0x1
1007ff8b4:     	str	x8, [x22]
1007ff8b8:     	b.ne	0x1007ff780 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3388>
1007ff8bc:     	ldr	x8, [x22, #0x8]
1007ff8c0:     	ldr	x8, [x8, #0x30]
1007ff8c4:     	mov	x0, x22
1007ff8c8:     	blr	x8
1007ff8cc:     	b	0x1007ff780 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3388>
1007ff8d0:     	ldr	x8, [x22, #0x8]
1007ff8d4:     	ldr	x8, [x8, #0x30]
1007ff8d8:     	mov	x0, x22
1007ff8dc:     	blr	x8
1007ff8e0:     	mov	w21, #0xc1              ; =193
1007ff8e4:     	str	x25, [sp, #0xe0]
1007ff8e8:     	mov	x22, x20
1007ff8ec:     	ldur	q0, [x29, #-0x70]
1007ff8f0:     	stur	q0, [x29, #-0x90]
1007ff8f4:     	ldur	x8, [x29, #-0x60]
1007ff8f8:     	stur	x8, [x29, #-0x80]
1007ff8fc:     	stp	xzr, xzr, [x29, #-0x68]
1007ff900:     	stur	xzr, [x29, #-0x70]
1007ff904:     	ldr	x25, [sp, #0xe0]
1007ff908:     	ldr	x8, [x20]
1007ff90c:     	subs	x8, x8, #0x1
1007ff910:     	str	x8, [x20]
1007ff914:     	b.ne	0x1007ff928 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3530>
1007ff918:     	ldr	x8, [x20, #0x8]
1007ff91c:     	ldr	x8, [x8, #0x30]
1007ff920:     	mov	x0, x20
1007ff924:     	blr	x8
1007ff928:     	ldr	x8, [x28]
1007ff92c:     	subs	x8, x8, #0x1
1007ff930:     	str	x8, [x28]
1007ff934:     	b.ne	0x1007ff948 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3550>
1007ff938:     	ldr	x8, [x28, #0x8]
1007ff93c:     	ldr	x8, [x8, #0x30]
1007ff940:     	mov	x0, x28
1007ff944:     	blr	x8
1007ff948:     	ldur	q0, [x29, #-0x90]
1007ff94c:     	stur	q0, [x29, #-0x70]
1007ff950:     	ldur	x8, [x29, #-0x80]
1007ff954:     	stur	x8, [x29, #-0x60]
1007ff958:     	ldr	x9, [sp, #0xa8]
1007ff95c:     	ldp	x8, x20, [sp, #0x88]
1007ff960:     	stp	x8, x9, [sp, #0xf8]
1007ff964:     	str	x25, [sp, #0xe0]
1007ff968:     	ldr	x28, [sp, #0xc0]
1007ff96c:     	ldr	x16, [sp, #0x80]
1007ff970:     	mov	x1, x21
1007ff974:     	b	0x1007fe7ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x23f4>
1007ff978:     	ldur	x9, [x29, #-0x100]
1007ff97c:     	ldr	q0, [x9, #0x60]
1007ff980:     	stur	q0, [x29, #-0x70]
1007ff984:     	ldr	x8, [x9, #0x70]
1007ff988:     	stp	xzr, xzr, [x9, #0x68]
1007ff98c:     	str	xzr, [x9, #0x60]
1007ff990:     	stur	x8, [x29, #-0x80]
1007ff994:     	ldur	q0, [x29, #-0x70]
1007ff998:     	stur	q0, [x29, #-0x90]
1007ff99c:     	stp	xzr, xzr, [x29, #-0x68]
1007ff9a0:     	stur	xzr, [x29, #-0x70]
1007ff9a4:     	mov	w21, #0xbe              ; =190
1007ff9a8:     	mov	x20, x19
1007ff9ac:     	cbnz	x19, 0x1007ff908 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3510>
1007ff9b0:     	b	0x1007ff928 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3530>
1007ff9b4:     	ldur	x9, [x29, #-0x100]
1007ff9b8:     	ldr	q0, [x9, #0x60]
1007ff9bc:     	stur	q0, [x29, #-0x70]
1007ff9c0:     	ldr	x8, [x9, #0x70]
1007ff9c4:     	stur	x8, [x29, #-0x60]
1007ff9c8:     	stp	xzr, xzr, [x9, #0x68]
1007ff9cc:     	str	xzr, [x9, #0x60]
1007ff9d0:     	b	0x1007ff2ac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x2eb4>
1007ff9d4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ff9d8:     	ldr	x2, [x8, #0x7b0]
1007ff9dc:     	sub	x1, x29, #0x70
1007ff9e0:     	ldur	x0, [x29, #-0x100]
1007ff9e4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007ff9e8:     	b	0x1007ff74c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__13_parse_model_catalog+0x3354>

00000001007ffb10 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args>:
1007ffb10:     	sub	sp, sp, #0xb0
1007ffb14:     	stp	x26, x25, [sp, #0x60]
1007ffb18:     	stp	x24, x23, [sp, #0x70]
1007ffb1c:     	stp	x22, x21, [sp, #0x80]
1007ffb20:     	stp	x20, x19, [sp, #0x90]
1007ffb24:     	stp	x29, x30, [sp, #0xa0]
1007ffb28:     	add	x29, sp, #0xa0
1007ffb2c:     	mov	x21, x0
1007ffb30:     	ldp	x20, x19, [x2]
1007ffb34:     	stp	xzr, xzr, [sp, #0x40]
1007ffb38:     	str	xzr, [sp, #0x50]
1007ffb3c:     	adrp	x25, 0x102604000 <__MergedGlobals.83+0x480>
1007ffb40:     	ldr	x23, [x25, #0x5a0]
1007ffb44:     	cbz	x23, 0x1007ffb84 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x74>
1007ffb48:     	ldr	x8, [x23]
1007ffb4c:     	cmp	x8, #0x2
1007ffb50:     	b.lt	0x1007ffb60 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x50>
1007ffb54:     	sub	x8, x8, #0x1
1007ffb58:     	str	x8, [x23]
1007ffb5c:     	b	0x1007ffb84 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x74>
1007ffb60:     	ldr	x9, [x23, #0x10]
1007ffb64:     	cbz	x9, 0x1007ffbac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x9c>
1007ffb68:     	subs	x8, x8, #0x1
1007ffb6c:     	str	x8, [x23]
1007ffb70:     	b.ne	0x1007ffb84 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x74>
1007ffb74:     	ldr	x8, [x23, #0x8]
1007ffb78:     	ldr	x8, [x8, #0x30]
1007ffb7c:     	mov	x0, x23
1007ffb80:     	blr	x8
1007ffb84:     	adrp	x22, 0x102604000 <__MergedGlobals.83+0x480>
1007ffb88:     	add	x22, x22, #0x4d0
1007ffb8c:     	ldr	x1, [x22]
1007ffb90:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007ffb94:     	ldr	x2, [x8, #0xad0]
1007ffb98:     	mov	x0, x21
1007ffb9c:     	mov	w3, #0x20               ; =32
1007ffba0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007ffba4:     	mov	x23, x0
1007ffba8:     	str	x0, [x22, #0xd0]
1007ffbac:     	ldr	x9, [x21, #0x38]
1007ffbb0:     	add	x10, x23, #0x58
1007ffbb4:     	ldr	x8, [x9, #0x8]
1007ffbb8:     	str	x8, [x23, #0x88]
1007ffbbc:     	str	x10, [x9, #0x8]
1007ffbc0:     	cbz	x8, 0x1007ffc0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0xfc>
1007ffbc4:     	ldrb	w9, [x8, #0x45]
1007ffbc8:     	cmp	w9, #0x1
1007ffbcc:     	b.eq	0x1007ffbec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0xdc>
1007ffbd0:     	ldr	x9, [x8, #0x38]
1007ffbd4:     	ldr	x10, [x8, #0x20]
1007ffbd8:     	ldrsw	x11, [x10, #0xa8]
1007ffbdc:     	add	x10, x10, x11, lsl #1
1007ffbe0:     	add	x10, x10, #0xb8
1007ffbe4:     	cmp	x9, x10
1007ffbe8:     	b.lo	0x1007ffc0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0xfc>
1007ffbec:     	ldr	x9, [x23, #0x80]
1007ffbf0:     	cbz	x9, 0x1007ffc0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0xfc>
1007ffbf4:     	ldr	x8, [x8, #0x28]
1007ffbf8:     	str	x8, [x9, #0x10]
1007ffbfc:     	cbz	x8, 0x1007ffc0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0xfc>
1007ffc00:     	ldr	x9, [x8]
1007ffc04:     	add	x9, x9, #0x1
1007ffc08:     	str	x9, [x8]
1007ffc0c:     	str	wzr, [x23, #0x40]
1007ffc10:     	ldr	x8, [x23]
1007ffc14:     	add	x8, x8, #0x1
1007ffc18:     	str	x8, [x23]
1007ffc1c:     	mov	w8, #0xec               ; =236
1007ffc20:     	str	w8, [x23, #0x28]
1007ffc24:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ffc28:     	ldr	x2, [x8, #0x608]
1007ffc2c:     	mov	x0, x21
1007ffc30:     	mov	x1, x20
1007ffc34:     	mov	x3, x19
1007ffc38:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007ffc3c:     	mov	x22, x0
1007ffc40:     	cbz	x0, 0x1007ffcb8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x1a8>
1007ffc44:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ffc48:     	ldr	x2, [x8, #0x670]
1007ffc4c:     	mov	x0, x21
1007ffc50:     	mov	x1, x22
1007ffc54:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007ffc58:     	mov	x24, x0
1007ffc5c:     	ldr	x8, [x22]
1007ffc60:     	subs	x8, x8, #0x1
1007ffc64:     	str	x8, [x22]
1007ffc68:     	b.eq	0x1007ffca0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x190>
1007ffc6c:     	cbz	x24, 0x1007ffcb4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x1a4>
1007ffc70:     	mov	w8, #0xec               ; =236
1007ffc74:     	str	w8, [x23, #0x28]
1007ffc78:     	mov	x0, x21
1007ffc7c:     	mov	x1, x24
1007ffc80:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007ffc84:     	mov	x22, x0
1007ffc88:     	ldr	x8, [x24]
1007ffc8c:     	subs	x8, x8, #0x1
1007ffc90:     	str	x8, [x24]
1007ffc94:     	b.eq	0x1007fff40 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x430>
1007ffc98:     	cbnz	x22, 0x1007fff54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x444>
1007ffc9c:     	b	0x1007ffcb8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x1a8>
1007ffca0:     	ldr	x8, [x22, #0x8]
1007ffca4:     	ldr	x8, [x8, #0x30]
1007ffca8:     	mov	x0, x22
1007ffcac:     	blr	x8
1007ffcb0:     	cbnz	x24, 0x1007ffc70 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x160>
1007ffcb4:     	mov	x22, #0x0               ; =0
1007ffcb8:     	ldr	q0, [x21, #0x60]
1007ffcbc:     	str	q0, [sp, #0x40]
1007ffcc0:     	ldr	x24, [x21, #0x70]
1007ffcc4:     	str	x24, [sp, #0x50]
1007ffcc8:     	stp	xzr, xzr, [x21, #0x68]
1007ffccc:     	str	xzr, [x21, #0x60]
1007ffcd0:     	mov	w1, #0xec               ; =236
1007ffcd4:     	cbz	x24, 0x1007ffd08 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x1f8>
1007ffcd8:     	ldr	x8, [x24, #0x18]
1007ffcdc:     	cmp	x8, x23
1007ffce0:     	b.eq	0x1007ffd44 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x234>
1007ffce4:     	mov	x0, x23
1007ffce8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007ffcec:     	str	x24, [x0, #0x10]
1007ffcf0:     	ldr	x8, [x24]
1007ffcf4:     	add	x8, x8, #0x1
1007ffcf8:     	str	x8, [x24]
1007ffcfc:     	ldr	x8, [sp, #0x50]
1007ffd00:     	cbnz	x8, 0x1007ffd18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x208>
1007ffd04:     	b	0x1007ffd40 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x230>
1007ffd08:     	mov	x0, x23
1007ffd0c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007ffd10:     	ldr	x8, [sp, #0x50]
1007ffd14:     	cbz	x8, 0x1007ffd40 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x230>
1007ffd18:     	ldr	x9, [x8]
1007ffd1c:     	subs	x9, x9, #0x1
1007ffd20:     	str	x9, [x8]
1007ffd24:     	b.ne	0x1007ffd40 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x230>
1007ffd28:     	ldr	x9, [x8, #0x8]
1007ffd2c:     	ldr	x9, [x9, #0x30]
1007ffd30:     	mov	x24, x0
1007ffd34:     	mov	x0, x8
1007ffd38:     	blr	x9
1007ffd3c:     	mov	x0, x24
1007ffd40:     	str	x0, [sp, #0x50]
1007ffd44:     	stp	x22, xzr, [sp, #0x10]
1007ffd48:     	stp	x20, x19, [sp]
1007ffd4c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007ffd50:     	add	x1, x1, #0xc2b
1007ffd54:     	mov	x0, x23
1007ffd58:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007ffd5c:     	ldr	x0, [x25, #0x5a0]
1007ffd60:     	cmp	x23, x0
1007ffd64:     	b.ne	0x1007ffd88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x278>
1007ffd68:     	ldr	x8, [x0]
1007ffd6c:     	subs	x8, x8, #0x1
1007ffd70:     	str	x8, [x0]
1007ffd74:     	b.ne	0x1007ffd84 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x274>
1007ffd78:     	ldr	x8, [x0, #0x8]
1007ffd7c:     	ldr	x8, [x8, #0x30]
1007ffd80:     	blr	x8
1007ffd84:     	str	xzr, [x25, #0x5a0]
1007ffd88:     	ldr	x8, [x21, #0x38]
1007ffd8c:     	ldr	x9, [x8, #0x8]
1007ffd90:     	ldp	x23, x9, [x9, #0x28]
1007ffd94:     	str	x9, [x8, #0x8]
1007ffd98:     	mov	w8, #-0x1               ; =-1
1007ffd9c:     	str	w8, [x23, #0x40]
1007ffda0:     	ldr	x0, [x23, #0x10]
1007ffda4:     	cbz	x0, 0x1007ffdbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x2ac>
1007ffda8:     	str	xzr, [x23, #0x10]
1007ffdac:     	ldr	x8, [x0]
1007ffdb0:     	subs	x8, x8, #0x1
1007ffdb4:     	str	x8, [x0]
1007ffdb8:     	b.eq	0x1007fff20 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x410>
1007ffdbc:     	ldr	x8, [x23]
1007ffdc0:     	subs	x8, x8, #0x1
1007ffdc4:     	str	x8, [x23]
1007ffdc8:     	b.ne	0x1007ffddc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x2cc>
1007ffdcc:     	ldr	x8, [x23, #0x8]
1007ffdd0:     	ldr	x8, [x8, #0x30]
1007ffdd4:     	mov	x0, x23
1007ffdd8:     	blr	x8
1007ffddc:     	str	xzr, [x23, #0x88]
1007ffde0:     	ldr	q0, [sp, #0x40]
1007ffde4:     	str	q0, [sp, #0x20]
1007ffde8:     	ldr	x8, [sp, #0x50]
1007ffdec:     	str	x8, [sp, #0x30]
1007ffdf0:     	stp	xzr, xzr, [sp, #0x40]
1007ffdf4:     	str	xzr, [sp, #0x50]
1007ffdf8:     	cbz	x22, 0x1007ffe1c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x30c>
1007ffdfc:     	ldr	x8, [x22]
1007ffe00:     	subs	x8, x8, #0x1
1007ffe04:     	str	x8, [x22]
1007ffe08:     	b.ne	0x1007ffe1c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x30c>
1007ffe0c:     	ldr	x8, [x22, #0x8]
1007ffe10:     	ldr	x8, [x8, #0x30]
1007ffe14:     	mov	x0, x22
1007ffe18:     	blr	x8
1007ffe1c:     	ldr	q0, [sp, #0x20]
1007ffe20:     	str	q0, [sp, #0x40]
1007ffe24:     	ldr	x8, [sp, #0x30]
1007ffe28:     	str	x8, [sp, #0x50]
1007ffe2c:     	ldr	x8, [x20]
1007ffe30:     	subs	x8, x8, #0x1
1007ffe34:     	str	x8, [x20]
1007ffe38:     	b.eq	0x1007ffeec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x3dc>
1007ffe3c:     	ldr	x8, [x19]
1007ffe40:     	subs	x8, x8, #0x1
1007ffe44:     	str	x8, [x19]
1007ffe48:     	b.eq	0x1007fff0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x3fc>
1007ffe4c:     	ldr	x8, [sp, #0x50]
1007ffe50:     	ldp	x0, x20, [x21, #0x60]
1007ffe54:     	ldr	x19, [x21, #0x70]
1007ffe58:     	ldr	q0, [sp, #0x40]
1007ffe5c:     	str	q0, [x21, #0x60]
1007ffe60:     	str	x8, [x21, #0x70]
1007ffe64:     	cbz	x0, 0x1007ffe84 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x374>
1007ffe68:     	ldr	x8, [x0]
1007ffe6c:     	subs	x8, x8, #0x1
1007ffe70:     	str	x8, [x0]
1007ffe74:     	b.ne	0x1007ffe84 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x374>
1007ffe78:     	ldr	x8, [x0, #0x8]
1007ffe7c:     	ldr	x8, [x8, #0x30]
1007ffe80:     	blr	x8
1007ffe84:     	cbz	x20, 0x1007ffea8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x398>
1007ffe88:     	ldr	x8, [x20]
1007ffe8c:     	subs	x8, x8, #0x1
1007ffe90:     	str	x8, [x20]
1007ffe94:     	b.ne	0x1007ffea8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x398>
1007ffe98:     	ldr	x8, [x20, #0x8]
1007ffe9c:     	ldr	x8, [x8, #0x30]
1007ffea0:     	mov	x0, x20
1007ffea4:     	blr	x8
1007ffea8:     	cbz	x19, 0x1007ffecc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x3bc>
1007ffeac:     	ldr	x8, [x19]
1007ffeb0:     	subs	x8, x8, #0x1
1007ffeb4:     	str	x8, [x19]
1007ffeb8:     	b.ne	0x1007ffecc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x3bc>
1007ffebc:     	ldr	x8, [x19, #0x8]
1007ffec0:     	ldr	x8, [x8, #0x30]
1007ffec4:     	mov	x0, x19
1007ffec8:     	blr	x8
1007ffecc:     	mov	x0, #0x0                ; =0
1007ffed0:     	ldp	x29, x30, [sp, #0xa0]
1007ffed4:     	ldp	x20, x19, [sp, #0x90]
1007ffed8:     	ldp	x22, x21, [sp, #0x80]
1007ffedc:     	ldp	x24, x23, [sp, #0x70]
1007ffee0:     	ldp	x26, x25, [sp, #0x60]
1007ffee4:     	add	sp, sp, #0xb0
1007ffee8:     	ret
1007ffeec:     	ldr	x8, [x20, #0x8]
1007ffef0:     	ldr	x8, [x8, #0x30]
1007ffef4:     	mov	x0, x20
1007ffef8:     	blr	x8
1007ffefc:     	ldr	x8, [x19]
1007fff00:     	subs	x8, x8, #0x1
1007fff04:     	str	x8, [x19]
1007fff08:     	b.ne	0x1007ffe4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x33c>
1007fff0c:     	ldr	x8, [x19, #0x8]
1007fff10:     	ldr	x8, [x8, #0x30]
1007fff14:     	mov	x0, x19
1007fff18:     	blr	x8
1007fff1c:     	b	0x1007ffe4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x33c>
1007fff20:     	ldr	x8, [x0, #0x8]
1007fff24:     	ldr	x8, [x8, #0x30]
1007fff28:     	blr	x8
1007fff2c:     	ldr	x8, [x23]
1007fff30:     	subs	x8, x8, #0x1
1007fff34:     	str	x8, [x23]
1007fff38:     	b.ne	0x1007ffddc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x2cc>
1007fff3c:     	b	0x1007ffdcc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x2bc>
1007fff40:     	ldr	x8, [x24, #0x8]
1007fff44:     	ldr	x8, [x8, #0x30]
1007fff48:     	mov	x0, x24
1007fff4c:     	blr	x8
1007fff50:     	cbz	x22, 0x1007ffcb8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x1a8>
1007fff54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fff58:     	ldr	x8, [x8, #0x3a0]
1007fff5c:     	cmp	x22, x8
1007fff60:     	b.eq	0x1007fffe4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x4d4>
1007fff64:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fff68:     	ldr	x8, [x8, #0x380]
1007fff6c:     	cmp	x22, x8
1007fff70:     	b.eq	0x1008002e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x7d0>
1007fff74:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007fff78:     	ldr	x8, [x8, #0x388]
1007fff7c:     	cmp	x22, x8
1007fff80:     	b.eq	0x1008002e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x7d0>
1007fff84:     	ldr	x8, [x22, #0x8]
1007fff88:     	ldr	x9, [x8, #0x60]
1007fff8c:     	cbz	x9, 0x1007fffa8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x498>
1007fff90:     	ldr	x9, [x9, #0x48]
1007fff94:     	cbz	x9, 0x1007fffa8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x498>
1007fff98:     	mov	x0, x22
1007fff9c:     	blr	x9
1007fffa0:     	sxtw	x0, w0
1007fffa4:     	b	0x1007fffdc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x4cc>
1007fffa8:     	ldr	x9, [x8, #0x70]
1007fffac:     	cbz	x9, 0x1007fffc4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x4b4>
1007fffb0:     	ldr	x9, [x9]
1007fffb4:     	cbz	x9, 0x1007fffc4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x4b4>
1007fffb8:     	mov	x0, x22
1007fffbc:     	blr	x9
1007fffc0:     	b	0x1007fffdc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x4cc>
1007fffc4:     	ldr	x8, [x8, #0x68]
1007fffc8:     	cbz	x8, 0x1007fffe4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x4d4>
1007fffcc:     	ldr	x8, [x8]
1007fffd0:     	cbz	x8, 0x1007fffe4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x4d4>
1007fffd4:     	mov	x0, x22
1007fffd8:     	blr	x8
1007fffdc:     	cmp	x0, #0x0
1007fffe0:     	b.le	0x1008002bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x7ac>
1007fffe4:     	ldr	x8, [x21, #0x38]
1007fffe8:     	ldr	x9, [x8, #0x8]
1007fffec:     	ldp	x23, x9, [x9, #0x28]
1007ffff0:     	str	x9, [x8, #0x8]
1007ffff4:     	mov	w8, #-0x1               ; =-1
1007ffff8:     	str	w8, [x23, #0x40]
1007ffffc:     	ldr	x0, [x23, #0x10]
100800000:     	cbz	x0, 0x100800024 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x514>
100800004:     	str	xzr, [x23, #0x10]
100800008:     	ldr	x8, [x0]
10080000c:     	subs	x8, x8, #0x1
100800010:     	str	x8, [x0]
100800014:     	b.ne	0x100800024 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x514>
100800018:     	ldr	x8, [x0, #0x8]
10080001c:     	ldr	x8, [x8, #0x30]
100800020:     	blr	x8
100800024:     	ldr	x8, [x23]
100800028:     	subs	x8, x8, #0x1
10080002c:     	str	x8, [x23]
100800030:     	b.ne	0x100800044 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x534>
100800034:     	ldr	x8, [x23, #0x8]
100800038:     	ldr	x8, [x8, #0x30]
10080003c:     	mov	x0, x23
100800040:     	blr	x8
100800044:     	str	xzr, [x23, #0x88]
100800048:     	adrp	x23, 0x102604000 <__MergedGlobals.83+0x480>
10080004c:     	add	x23, x23, #0x708
100800050:     	ldr	x24, [x23]
100800054:     	mov	x0, x21
100800058:     	mov	w1, #0x10               ; =16
10080005c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100800060:     	mov	x21, x0
100800064:     	ldr	x8, [x24]
100800068:     	add	x8, x8, #0x1
10080006c:     	str	x8, [x24]
100800070:     	ldr	x8, [x0, #0x18]
100800074:     	str	x24, [x8]
100800078:     	ldr	x8, [x23, #0x8]
10080007c:     	ldr	x9, [x8]
100800080:     	add	x9, x9, #0x1
100800084:     	str	x9, [x8]
100800088:     	ldr	x9, [x0, #0x18]
10080008c:     	str	x8, [x9, #0x8]
100800090:     	ldr	x8, [x23, #0x10]
100800094:     	ldr	x9, [x8]
100800098:     	add	x9, x9, #0x1
10080009c:     	str	x9, [x8]
1008000a0:     	ldr	x9, [x0, #0x18]
1008000a4:     	str	x8, [x9, #0x10]
1008000a8:     	ldr	x8, [x23, #0x1b0]
1008000ac:     	ldr	x9, [x8]
1008000b0:     	add	x9, x9, #0x1
1008000b4:     	str	x9, [x8]
1008000b8:     	ldr	x9, [x0, #0x18]
1008000bc:     	str	x8, [x9, #0x18]
1008000c0:     	ldr	x8, [x23, #0x1b8]
1008000c4:     	ldr	x9, [x8]
1008000c8:     	add	x9, x9, #0x1
1008000cc:     	str	x9, [x8]
1008000d0:     	ldr	x9, [x0, #0x18]
1008000d4:     	str	x8, [x9, #0x20]
1008000d8:     	ldr	x8, [x23, #0x1c0]
1008000dc:     	ldr	x9, [x8]
1008000e0:     	add	x9, x9, #0x1
1008000e4:     	str	x9, [x8]
1008000e8:     	ldr	x9, [x0, #0x18]
1008000ec:     	str	x8, [x9, #0x28]
1008000f0:     	ldr	x8, [x23, #0x1c8]
1008000f4:     	ldr	x9, [x8]
1008000f8:     	add	x9, x9, #0x1
1008000fc:     	str	x9, [x8]
100800100:     	ldr	x9, [x0, #0x18]
100800104:     	str	x8, [x9, #0x30]
100800108:     	ldr	x8, [x23, #0x1d0]
10080010c:     	ldr	x9, [x8]
100800110:     	add	x9, x9, #0x1
100800114:     	str	x9, [x8]
100800118:     	ldr	x9, [x0, #0x18]
10080011c:     	str	x8, [x9, #0x38]
100800120:     	ldr	x8, [x23, #0x1d8]
100800124:     	ldr	x9, [x8]
100800128:     	add	x9, x9, #0x1
10080012c:     	str	x9, [x8]
100800130:     	ldr	x9, [x0, #0x18]
100800134:     	str	x8, [x9, #0x40]
100800138:     	ldr	x8, [x23, #0x1e0]
10080013c:     	ldr	x9, [x8]
100800140:     	add	x9, x9, #0x1
100800144:     	str	x9, [x8]
100800148:     	ldr	x9, [x0, #0x18]
10080014c:     	str	x8, [x9, #0x48]
100800150:     	ldr	x8, [x23, #0x1e8]
100800154:     	ldr	x9, [x8]
100800158:     	add	x9, x9, #0x1
10080015c:     	str	x9, [x8]
100800160:     	ldr	x9, [x0, #0x18]
100800164:     	str	x8, [x9, #0x50]
100800168:     	ldr	x8, [x23, #0x1f0]
10080016c:     	ldr	x9, [x8]
100800170:     	add	x9, x9, #0x1
100800174:     	str	x9, [x8]
100800178:     	ldr	x9, [x0, #0x18]
10080017c:     	str	x8, [x9, #0x58]
100800180:     	ldr	x8, [x23, #0x1f8]
100800184:     	ldr	x9, [x8]
100800188:     	add	x9, x9, #0x1
10080018c:     	str	x9, [x8]
100800190:     	ldr	x9, [x0, #0x18]
100800194:     	str	x8, [x9, #0x60]
100800198:     	ldr	x8, [x23, #0x8]
10080019c:     	ldr	x9, [x8]
1008001a0:     	add	x9, x9, #0x1
1008001a4:     	str	x9, [x8]
1008001a8:     	ldr	x9, [x0, #0x18]
1008001ac:     	str	x8, [x9, #0x68]
1008001b0:     	ldr	x8, [x23, #0x38]
1008001b4:     	ldr	x9, [x8]
1008001b8:     	add	x9, x9, #0x1
1008001bc:     	str	x9, [x8]
1008001c0:     	ldr	x9, [x0, #0x18]
1008001c4:     	str	x8, [x9, #0x70]
1008001c8:     	ldr	x8, [x22]
1008001cc:     	add	x8, x8, #0x1
1008001d0:     	str	x8, [x22]
1008001d4:     	ldr	x8, [x0, #0x18]
1008001d8:     	str	x22, [x8, #0x78]
1008001dc:     	ldr	x1, [x23, #0x200]
1008001e0:     	bl	0x102411a30 <_LIST_APPEND0>
1008001e4:     	mov	x0, x21
1008001e8:     	ldr	x8, [x21]
1008001ec:     	add	x8, x8, #0x1
1008001f0:     	str	x8, [x21]
1008001f4:     	ldr	x8, [x22]
1008001f8:     	subs	x8, x8, #0x1
1008001fc:     	str	x8, [x22]
100800200:     	b.eq	0x100800238 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x728>
100800204:     	ldr	x8, [x0]
100800208:     	subs	x8, x8, #0x1
10080020c:     	str	x8, [x0]
100800210:     	b.eq	0x10080025c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x74c>
100800214:     	ldr	x8, [x20]
100800218:     	subs	x8, x8, #0x1
10080021c:     	str	x8, [x20]
100800220:     	b.eq	0x100800280 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x770>
100800224:     	ldr	x8, [x19]
100800228:     	subs	x8, x8, #0x1
10080022c:     	str	x8, [x19]
100800230:     	b.ne	0x1007ffed0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x3c0>
100800234:     	b	0x1008002a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x794>
100800238:     	ldr	x8, [x22, #0x8]
10080023c:     	ldr	x8, [x8, #0x30]
100800240:     	mov	x0, x22
100800244:     	blr	x8
100800248:     	mov	x0, x21
10080024c:     	ldr	x8, [x21]
100800250:     	subs	x8, x8, #0x1
100800254:     	str	x8, [x21]
100800258:     	b.ne	0x100800214 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x704>
10080025c:     	ldr	x8, [x0, #0x8]
100800260:     	ldr	x8, [x8, #0x30]
100800264:     	mov	x0, x21
100800268:     	blr	x8
10080026c:     	mov	x0, x21
100800270:     	ldr	x8, [x20]
100800274:     	subs	x8, x8, #0x1
100800278:     	str	x8, [x20]
10080027c:     	b.ne	0x100800224 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x714>
100800280:     	ldr	x8, [x20, #0x8]
100800284:     	ldr	x8, [x8, #0x30]
100800288:     	mov	x0, x20
10080028c:     	blr	x8
100800290:     	mov	x0, x21
100800294:     	ldr	x8, [x19]
100800298:     	subs	x8, x8, #0x1
10080029c:     	str	x8, [x19]
1008002a0:     	b.ne	0x1007ffed0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x3c0>
1008002a4:     	ldr	x8, [x19, #0x8]
1008002a8:     	ldr	x8, [x8, #0x30]
1008002ac:     	mov	x0, x19
1008002b0:     	blr	x8
1008002b4:     	mov	x0, x21
1008002b8:     	b	0x1007ffed0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x3c0>
1008002bc:     	cbz	x0, 0x1008002e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x7d0>
1008002c0:     	ldr	q0, [x21, #0x60]
1008002c4:     	str	q0, [sp, #0x40]
1008002c8:     	ldr	x24, [x21, #0x70]
1008002cc:     	str	x24, [sp, #0x50]
1008002d0:     	stp	xzr, xzr, [x21, #0x68]
1008002d4:     	str	xzr, [x21, #0x60]
1008002d8:     	mov	w1, #0xed               ; =237
1008002dc:     	b	0x1007ffcd4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x1c4>
1008002e0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008002e4:     	ldr	x2, [x8, #0x8b0]
1008002e8:     	mov	w8, #0xee               ; =238
1008002ec:     	str	w8, [x23, #0x28]
1008002f0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008002f4:     	ldr	x8, [x8, #0x1e8]
1008002f8:     	ldr	x1, [x8]
1008002fc:     	mov	x0, x21
100800300:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100800304:     	str	x0, [sp, #0x40]
100800308:     	add	x1, sp, #0x40
10080030c:     	mov	x0, x21
100800310:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100800314:     	mov	w1, #0xee               ; =238
100800318:     	ldr	x24, [sp, #0x50]
10080031c:     	b	0x1007ffcd4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__14_image_generation_args+0x1c4>

0000000100800320 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env>:
100800320:     	sub	sp, sp, #0x130
100800324:     	stp	x28, x27, [sp, #0xd0]
100800328:     	stp	x26, x25, [sp, #0xe0]
10080032c:     	stp	x24, x23, [sp, #0xf0]
100800330:     	stp	x22, x21, [sp, #0x100]
100800334:     	stp	x20, x19, [sp, #0x110]
100800338:     	stp	x29, x30, [sp, #0x120]
10080033c:     	add	x29, sp, #0x120
100800340:     	mov	x21, x0
100800344:     	ldp	x20, x19, [x2]
100800348:     	stp	xzr, xzr, [x29, #-0x70]
10080034c:     	stur	xzr, [x29, #-0x60]
100800350:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
100800354:     	ldr	x22, [x27, #0x5a8]
100800358:     	cbz	x22, 0x100800398 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x78>
10080035c:     	ldr	x8, [x22]
100800360:     	cmp	x8, #0x2
100800364:     	b.lt	0x100800374 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x54>
100800368:     	sub	x8, x8, #0x1
10080036c:     	str	x8, [x22]
100800370:     	b	0x100800398 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x78>
100800374:     	ldr	x9, [x22, #0x10]
100800378:     	cbz	x9, 0x1008003c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xa0>
10080037c:     	subs	x8, x8, #0x1
100800380:     	str	x8, [x22]
100800384:     	b.ne	0x100800398 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x78>
100800388:     	ldr	x8, [x22, #0x8]
10080038c:     	ldr	x8, [x8, #0x30]
100800390:     	mov	x0, x22
100800394:     	blr	x8
100800398:     	adrp	x23, 0x102604000 <__MergedGlobals.83+0x480>
10080039c:     	add	x23, x23, #0x538
1008003a0:     	ldr	x1, [x23]
1008003a4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1008003a8:     	ldr	x2, [x8, #0xad0]
1008003ac:     	mov	x0, x21
1008003b0:     	mov	w3, #0x10               ; =16
1008003b4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1008003b8:     	mov	x22, x0
1008003bc:     	str	x0, [x23, #0x70]
1008003c0:     	ldr	x9, [x21, #0x38]
1008003c4:     	add	x10, x22, #0x58
1008003c8:     	ldr	x8, [x9, #0x8]
1008003cc:     	str	x8, [x22, #0x88]
1008003d0:     	str	x10, [x9, #0x8]
1008003d4:     	cbz	x8, 0x100800420 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x100>
1008003d8:     	ldrb	w9, [x8, #0x45]
1008003dc:     	cmp	w9, #0x1
1008003e0:     	b.eq	0x100800400 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xe0>
1008003e4:     	ldr	x9, [x8, #0x38]
1008003e8:     	ldr	x10, [x8, #0x20]
1008003ec:     	ldrsw	x11, [x10, #0xa8]
1008003f0:     	add	x10, x10, x11, lsl #1
1008003f4:     	add	x10, x10, #0xb8
1008003f8:     	cmp	x9, x10
1008003fc:     	b.lo	0x100800420 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x100>
100800400:     	ldr	x9, [x22, #0x80]
100800404:     	cbz	x9, 0x100800420 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x100>
100800408:     	ldr	x8, [x8, #0x28]
10080040c:     	str	x8, [x9, #0x10]
100800410:     	cbz	x8, 0x100800420 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x100>
100800414:     	ldr	x9, [x8]
100800418:     	add	x9, x9, #0x1
10080041c:     	str	x9, [x8]
100800420:     	str	wzr, [x22, #0x40]
100800424:     	ldr	x8, [x22]
100800428:     	add	x8, x8, #0x1
10080042c:     	str	x8, [x22]
100800430:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100800434:     	ldr	x2, [x8, #0x910]
100800438:     	mov	x0, x21
10080043c:     	mov	x1, x19
100800440:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100800444:     	cbz	x0, 0x100800488 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x168>
100800448:     	mov	x24, x0
10080044c:     	mov	w8, #0x107              ; =263
100800450:     	str	w8, [x22, #0x28]
100800454:     	mov	x0, x21
100800458:     	mov	x1, x24
10080045c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100800460:     	mov	x23, x0
100800464:     	ldr	x8, [x24]
100800468:     	subs	x8, x8, #0x1
10080046c:     	str	x8, [x24]
100800470:     	b.ne	0x100800484 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x164>
100800474:     	ldr	x8, [x24, #0x8]
100800478:     	ldr	x8, [x8, #0x30]
10080047c:     	mov	x0, x24
100800480:     	blr	x8
100800484:     	cbnz	x23, 0x1008006f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x3d8>
100800488:     	mov	x8, x21
10080048c:     	ldr	x11, [x8, #0x60]!
100800490:     	ldp	x9, x10, [x21, #0x68]
100800494:     	stp	x11, x9, [x29, #-0x70]
100800498:     	stur	x10, [x29, #-0x60]
10080049c:     	stp	xzr, xzr, [x8, #0x8]
1008004a0:     	str	xzr, [x8]
1008004a4:     	str	x10, [sp, #0x40]
1008004a8:     	ldur	q0, [x29, #-0x70]
1008004ac:     	str	q0, [sp, #0x30]
1008004b0:     	ldr	q0, [sp, #0x30]
1008004b4:     	stur	q0, [x29, #-0x70]
1008004b8:     	ldr	x23, [sp, #0x40]
1008004bc:     	stur	x23, [x29, #-0x60]
1008004c0:     	cbz	x23, 0x1008004f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x1d8>
1008004c4:     	ldr	x8, [x23, #0x18]
1008004c8:     	cmp	x8, x22
1008004cc:     	b.eq	0x100800538 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x218>
1008004d0:     	mov	x0, x22
1008004d4:     	mov	w1, #0x105              ; =261
1008004d8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008004dc:     	str	x23, [x0, #0x10]
1008004e0:     	ldr	x8, [x23]
1008004e4:     	add	x8, x8, #0x1
1008004e8:     	str	x8, [x23]
1008004ec:     	ldur	x8, [x29, #-0x60]
1008004f0:     	cbnz	x8, 0x10080050c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x1ec>
1008004f4:     	b	0x100800534 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x214>
1008004f8:     	mov	x0, x22
1008004fc:     	mov	w1, #0x105              ; =261
100800500:     	bl	0x102443930 <_MAKE_TRACEBACK>
100800504:     	ldur	x8, [x29, #-0x60]
100800508:     	cbz	x8, 0x100800534 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x214>
10080050c:     	ldr	x9, [x8]
100800510:     	subs	x9, x9, #0x1
100800514:     	str	x9, [x8]
100800518:     	b.ne	0x100800534 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x214>
10080051c:     	ldr	x9, [x8, #0x8]
100800520:     	ldr	x9, [x9, #0x30]
100800524:     	mov	x23, x0
100800528:     	mov	x0, x8
10080052c:     	blr	x9
100800530:     	mov	x0, x23
100800534:     	stur	x0, [x29, #-0x60]
100800538:     	stp	x20, x19, [sp]
10080053c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100800540:     	add	x1, x1, #0x9e6
100800544:     	mov	x0, x22
100800548:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10080054c:     	ldr	x0, [x27, #0x5a8]
100800550:     	cmp	x22, x0
100800554:     	b.ne	0x100800578 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x258>
100800558:     	ldr	x8, [x0]
10080055c:     	subs	x8, x8, #0x1
100800560:     	str	x8, [x0]
100800564:     	b.ne	0x100800574 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x254>
100800568:     	ldr	x8, [x0, #0x8]
10080056c:     	ldr	x8, [x8, #0x30]
100800570:     	blr	x8
100800574:     	str	xzr, [x27, #0x5a8]
100800578:     	ldr	x8, [x21, #0x38]
10080057c:     	ldr	x9, [x8, #0x8]
100800580:     	ldp	x22, x9, [x9, #0x28]
100800584:     	str	x9, [x8, #0x8]
100800588:     	mov	w8, #-0x1               ; =-1
10080058c:     	str	w8, [x22, #0x40]
100800590:     	ldr	x0, [x22, #0x10]
100800594:     	cbz	x0, 0x1008005ac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x28c>
100800598:     	str	xzr, [x22, #0x10]
10080059c:     	ldr	x8, [x0]
1008005a0:     	subs	x8, x8, #0x1
1008005a4:     	str	x8, [x0]
1008005a8:     	b.eq	0x100800684 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x364>
1008005ac:     	ldr	x8, [x22]
1008005b0:     	subs	x8, x8, #0x1
1008005b4:     	str	x8, [x22]
1008005b8:     	b.eq	0x1008006a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x380>
1008005bc:     	str	xzr, [x22, #0x88]
1008005c0:     	ldr	x8, [x20]
1008005c4:     	subs	x8, x8, #0x1
1008005c8:     	str	x8, [x20]
1008005cc:     	b.eq	0x1008006c4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x3a4>
1008005d0:     	ldr	x8, [x19]
1008005d4:     	subs	x8, x8, #0x1
1008005d8:     	str	x8, [x19]
1008005dc:     	b.eq	0x1008006e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x3c4>
1008005e0:     	ldur	x8, [x29, #-0x60]
1008005e4:     	ldp	x0, x20, [x21, #0x60]
1008005e8:     	ldr	x19, [x21, #0x70]
1008005ec:     	ldur	q0, [x29, #-0x70]
1008005f0:     	str	q0, [x21, #0x60]
1008005f4:     	str	x8, [x21, #0x70]
1008005f8:     	cbz	x0, 0x100800618 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x2f8>
1008005fc:     	ldr	x8, [x0]
100800600:     	subs	x8, x8, #0x1
100800604:     	str	x8, [x0]
100800608:     	b.ne	0x100800618 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x2f8>
10080060c:     	ldr	x8, [x0, #0x8]
100800610:     	ldr	x8, [x8, #0x30]
100800614:     	blr	x8
100800618:     	cbz	x20, 0x10080063c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x31c>
10080061c:     	ldr	x8, [x20]
100800620:     	subs	x8, x8, #0x1
100800624:     	str	x8, [x20]
100800628:     	b.ne	0x10080063c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x31c>
10080062c:     	ldr	x8, [x20, #0x8]
100800630:     	ldr	x8, [x8, #0x30]
100800634:     	mov	x0, x20
100800638:     	blr	x8
10080063c:     	cbz	x19, 0x100800660 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x340>
100800640:     	ldr	x8, [x19]
100800644:     	subs	x8, x8, #0x1
100800648:     	str	x8, [x19]
10080064c:     	b.ne	0x100800660 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x340>
100800650:     	ldr	x8, [x19, #0x8]
100800654:     	ldr	x8, [x8, #0x30]
100800658:     	mov	x0, x19
10080065c:     	blr	x8
100800660:     	mov	x0, #0x0                ; =0
100800664:     	ldp	x29, x30, [sp, #0x120]
100800668:     	ldp	x20, x19, [sp, #0x110]
10080066c:     	ldp	x22, x21, [sp, #0x100]
100800670:     	ldp	x24, x23, [sp, #0xf0]
100800674:     	ldp	x26, x25, [sp, #0xe0]
100800678:     	ldp	x28, x27, [sp, #0xd0]
10080067c:     	add	sp, sp, #0x130
100800680:     	ret
100800684:     	ldr	x8, [x0, #0x8]
100800688:     	ldr	x8, [x8, #0x30]
10080068c:     	blr	x8
100800690:     	ldr	x8, [x22]
100800694:     	subs	x8, x8, #0x1
100800698:     	str	x8, [x22]
10080069c:     	b.ne	0x1008005bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x29c>
1008006a0:     	ldr	x8, [x22, #0x8]
1008006a4:     	ldr	x8, [x8, #0x30]
1008006a8:     	mov	x0, x22
1008006ac:     	blr	x8
1008006b0:     	str	xzr, [x22, #0x88]
1008006b4:     	ldr	x8, [x20]
1008006b8:     	subs	x8, x8, #0x1
1008006bc:     	str	x8, [x20]
1008006c0:     	b.ne	0x1008005d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x2b0>
1008006c4:     	ldr	x8, [x20, #0x8]
1008006c8:     	ldr	x8, [x8, #0x30]
1008006cc:     	mov	x0, x20
1008006d0:     	blr	x8
1008006d4:     	ldr	x8, [x19]
1008006d8:     	subs	x8, x8, #0x1
1008006dc:     	str	x8, [x19]
1008006e0:     	b.ne	0x1008005e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x2c0>
1008006e4:     	ldr	x8, [x19, #0x8]
1008006e8:     	ldr	x8, [x8, #0x30]
1008006ec:     	mov	x0, x19
1008006f0:     	blr	x8
1008006f4:     	b	0x1008005e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x2c0>
1008006f8:     	mov	x0, x23
1008006fc:     	bl	0x10249ee14 <_MAKE_ITERATOR>
100800700:     	mov	x24, x0
100800704:     	ldr	x8, [x23]
100800708:     	subs	x8, x8, #0x1
10080070c:     	str	x8, [x23]
100800710:     	b.ne	0x100800724 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x404>
100800714:     	ldr	x8, [x23, #0x8]
100800718:     	ldr	x8, [x8, #0x30]
10080071c:     	mov	x0, x23
100800720:     	blr	x8
100800724:     	cbz	x24, 0x100800488 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x168>
100800728:     	str	x24, [sp, #0x20]
10080072c:     	mov	x0, x21
100800730:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100800734:     	mov	x25, #0x0               ; =0
100800738:     	mov	x28, #0x0               ; =0
10080073c:     	mov	x24, #0x0               ; =0
100800740:     	str	x0, [sp, #0x28]
100800744:     	ldr	x26, [sp, #0x20]
100800748:     	ldr	x8, [x26, #0x8]
10080074c:     	ldr	x8, [x8, #0xe0]
100800750:     	cbz	x8, 0x100800bfc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x8dc>
100800754:     	mov	x0, x26
100800758:     	blr	x8
10080075c:     	cbz	x0, 0x100800c0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x8ec>
100800760:     	mov	x23, x0
100800764:     	cbz	x25, 0x100800788 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x468>
100800768:     	ldr	x8, [x25]
10080076c:     	subs	x8, x8, #0x1
100800770:     	str	x8, [x25]
100800774:     	b.ne	0x100800788 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x468>
100800778:     	ldr	x8, [x25, #0x8]
10080077c:     	ldr	x8, [x8, #0x30]
100800780:     	mov	x0, x25
100800784:     	blr	x8
100800788:     	mov	x0, x23
10080078c:     	bl	0x10249ef14 <_MAKE_UNPACK_ITERATOR>
100800790:     	str	x23, [sp, #0x18]
100800794:     	cbz	x0, 0x100800a34 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x714>
100800798:     	mov	x25, x0
10080079c:     	ldr	x8, [x0, #0x8]
1008007a0:     	ldr	x8, [x8, #0xe0]
1008007a4:     	blr	x8
1008007a8:     	mov	x26, x0
1008007ac:     	cbz	x0, 0x100800e04 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xae4>
1008007b0:     	ldr	x8, [x25, #0x8]
1008007b4:     	ldr	x8, [x8, #0xe0]
1008007b8:     	mov	x0, x25
1008007bc:     	blr	x8
1008007c0:     	cbz	x0, 0x100800e1c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xafc>
1008007c4:     	mov	x23, x0
1008007c8:     	sub	x1, x29, #0x70
1008007cc:     	mov	x0, x21
1008007d0:     	mov	x2, x25
1008007d4:     	bl	0x100800fec <_UNPACK_ITERATOR_CHECK>
1008007d8:     	tbz	w0, #0x0, 0x100800e34 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xb14>
1008007dc:     	ldr	x8, [x25]
1008007e0:     	subs	x8, x8, #0x1
1008007e4:     	str	x8, [x25]
1008007e8:     	b.ne	0x1008007fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x4dc>
1008007ec:     	ldr	x8, [x25, #0x8]
1008007f0:     	ldr	x8, [x8, #0x30]
1008007f4:     	mov	x0, x25
1008007f8:     	blr	x8
1008007fc:     	ldr	x8, [x26]
100800800:     	add	x8, x8, #0x1
100800804:     	str	x8, [x26]
100800808:     	cbz	x24, 0x10080082c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x50c>
10080080c:     	ldr	x8, [x24]
100800810:     	subs	x8, x8, #0x1
100800814:     	str	x8, [x24]
100800818:     	b.ne	0x10080082c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x50c>
10080081c:     	ldr	x8, [x24, #0x8]
100800820:     	ldr	x8, [x8, #0x30]
100800824:     	mov	x0, x24
100800828:     	blr	x8
10080082c:     	ldr	x8, [x26]
100800830:     	subs	x8, x8, #0x1
100800834:     	str	x8, [x26]
100800838:     	b.ne	0x10080084c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x52c>
10080083c:     	ldr	x8, [x26, #0x8]
100800840:     	ldr	x8, [x8, #0x30]
100800844:     	mov	x0, x26
100800848:     	blr	x8
10080084c:     	ldr	x8, [x23]
100800850:     	add	x8, x8, #0x1
100800854:     	str	x8, [x23]
100800858:     	cbz	x28, 0x10080087c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x55c>
10080085c:     	ldr	x8, [x28]
100800860:     	subs	x8, x8, #0x1
100800864:     	str	x8, [x28]
100800868:     	b.ne	0x10080087c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x55c>
10080086c:     	ldr	x8, [x28, #0x8]
100800870:     	ldr	x8, [x8, #0x30]
100800874:     	mov	x0, x28
100800878:     	blr	x8
10080087c:     	ldr	x8, [x23]
100800880:     	subs	x8, x8, #0x1
100800884:     	str	x8, [x23]
100800888:     	b.ne	0x10080089c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x57c>
10080088c:     	ldr	x8, [x23, #0x8]
100800890:     	ldr	x8, [x8, #0x30]
100800894:     	mov	x0, x23
100800898:     	blr	x8
10080089c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008008a0:     	ldr	x2, [x8, #0x918]
1008008a4:     	mov	x0, x21
1008008a8:     	mov	x1, x26
1008008ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008008b0:     	cbz	x0, 0x100800a60 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x740>
1008008b4:     	mov	x25, x0
1008008b8:     	mov	w8, #0x108              ; =264
1008008bc:     	str	w8, [x22, #0x28]
1008008c0:     	mov	x0, x21
1008008c4:     	mov	x1, x25
1008008c8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1008008cc:     	mov	x24, x0
1008008d0:     	ldr	x8, [x25]
1008008d4:     	subs	x8, x8, #0x1
1008008d8:     	str	x8, [x25]
1008008dc:     	b.ne	0x1008008f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x5d0>
1008008e0:     	ldr	x8, [x25, #0x8]
1008008e4:     	ldr	x8, [x8, #0x30]
1008008e8:     	mov	x0, x25
1008008ec:     	blr	x8
1008008f0:     	ldr	x0, [sp, #0x28]
1008008f4:     	cbz	x24, 0x100800bd4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x8b4>
1008008f8:     	cbz	x20, 0x100800a88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x768>
1008008fc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100800900:     	ldr	x2, [x8, #0x920]
100800904:     	mov	x0, x21
100800908:     	mov	x1, x20
10080090c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100800910:     	cbz	x0, 0x100800b8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x86c>
100800914:     	mov	x25, x0
100800918:     	mov	x1, x24
10080091c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100800920:     	mov	x28, x0
100800924:     	ldr	x8, [x24]
100800928:     	subs	x8, x8, #0x1
10080092c:     	str	x8, [x24]
100800930:     	b.eq	0x100800958 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x638>
100800934:     	ldr	x8, [x25]
100800938:     	subs	x8, x8, #0x1
10080093c:     	str	x8, [x25]
100800940:     	b.eq	0x100800978 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x658>
100800944:     	cbz	w28, 0x10080098c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x66c>
100800948:     	cmn	w28, #0x1
10080094c:     	ldr	x0, [sp, #0x28]
100800950:     	b.ne	0x1008009a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x684>
100800954:     	b	0x100800bd4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x8b4>
100800958:     	ldr	x8, [x24, #0x8]
10080095c:     	ldr	x8, [x8, #0x30]
100800960:     	mov	x0, x24
100800964:     	blr	x8
100800968:     	ldr	x8, [x25]
10080096c:     	subs	x8, x8, #0x1
100800970:     	str	x8, [x25]
100800974:     	b.ne	0x100800944 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x624>
100800978:     	ldr	x8, [x25, #0x8]
10080097c:     	ldr	x8, [x8, #0x30]
100800980:     	mov	x0, x25
100800984:     	blr	x8
100800988:     	cbnz	w28, 0x100800948 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x628>
10080098c:     	ldr	x24, [sp, #0x28]
100800990:     	mov	x0, x24
100800994:     	mov	x1, x26
100800998:     	mov	x2, x23
10080099c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1008009a0:     	cbnz	w0, 0x100800bd0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x8b0>
1008009a4:     	ldr	x24, [x21, #0x10]
1008009a8:     	ldr	x8, [x24, #0x28]
1008009ac:     	add	x8, x8, #0x160
1008009b0:     	ldar	w8, [x8]
1008009b4:     	cbnz	w8, 0x1008009c4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x6a4>
1008009b8:     	add	x8, x24, #0x78
1008009bc:     	ldar	w8, [x8]
1008009c0:     	cbz	w8, 0x1008009dc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x6bc>
1008009c4:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1008009c8:     	mov	x8, x0
1008009cc:     	ldr	x0, [sp, #0x28]
1008009d0:     	tbz	w8, #0x1f, 0x1008009dc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x6bc>
1008009d4:     	ldur	x8, [x21, #0x60]
1008009d8:     	cbnz	x8, 0x100800a1c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x6fc>
1008009dc:     	add	x8, x24, #0x68
1008009e0:     	ldar	w8, [x8]
1008009e4:     	cbz	w8, 0x1008009f4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x6d4>
1008009e8:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1008009ec:     	mov	x0, x21
1008009f0:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1008009f4:     	ldr	x1, [x21, #0x90]
1008009f8:     	ldr	x25, [sp, #0x18]
1008009fc:     	mov	x28, x23
100800a00:     	mov	x24, x26
100800a04:     	cbz	x1, 0x100800744 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x424>
100800a08:     	str	xzr, [x21, #0x90]
100800a0c:     	mov	x0, x21
100800a10:     	bl	0x1007fa878 <_SET_CURRENT_EXCEPTION_TYPE0>
100800a14:     	ldr	x0, [sp, #0x28]
100800a18:     	ldr	x8, [x21, #0x60]
100800a1c:     	stur	x8, [x29, #-0x70]
100800a20:     	ldur	q0, [x21, #0x68]
100800a24:     	stur	q0, [x29, #-0x68]
100800a28:     	stp	xzr, xzr, [x21, #0x60]
100800a2c:     	stur	xzr, [x21, #0x70]
100800a30:     	b	0x100800bec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x8cc>
100800a34:     	ldr	q0, [x21, #0x60]
100800a38:     	stur	q0, [x29, #-0x70]
100800a3c:     	ldr	x8, [x21, #0x70]
100800a40:     	stur	x8, [x29, #-0x60]
100800a44:     	stp	xzr, xzr, [x21, #0x68]
100800a48:     	stur	xzr, [x21, #0x60]
100800a4c:     	str	x8, [sp, #0x80]
100800a50:     	ldur	q0, [x29, #-0x70]
100800a54:     	str	q0, [sp, #0x70]
100800a58:     	ldr	x0, [sp, #0x28]
100800a5c:     	b	0x100800ecc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xbac>
100800a60:     	ldr	q0, [x21, #0x60]
100800a64:     	stur	q0, [x29, #-0x70]
100800a68:     	ldr	x8, [x21, #0x70]
100800a6c:     	stur	x8, [x29, #-0x60]
100800a70:     	stp	xzr, xzr, [x21, #0x68]
100800a74:     	stur	xzr, [x21, #0x60]
100800a78:     	mov	x28, x23
100800a7c:     	mov	x24, x26
100800a80:     	ldp	x26, x0, [sp, #0x20]
100800a84:     	b	0x100800edc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xbbc>
100800a88:     	ldr	x8, [x24]
100800a8c:     	subs	x8, x8, #0x1
100800a90:     	str	x8, [x24]
100800a94:     	b.ne	0x100800aa8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x788>
100800a98:     	ldr	x8, [x24, #0x8]
100800a9c:     	ldr	x8, [x8, #0x30]
100800aa0:     	mov	x0, x24
100800aa4:     	blr	x8
100800aa8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100800aac:     	ldr	x2, [x8, #0x7d0]
100800ab0:     	sub	x1, x29, #0x70
100800ab4:     	mov	x0, x21
100800ab8:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100800abc:     	ldur	x8, [x29, #-0x70]
100800ac0:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100800ac4:     	ldr	x28, [x28, #0x388]
100800ac8:     	cmp	x8, x28
100800acc:     	b.eq	0x100800aec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x7cc>
100800ad0:     	cbz	x8, 0x100800aec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x7cc>
100800ad4:     	sub	x8, x29, #0x70
100800ad8:     	sub	x1, x29, #0x70
100800adc:     	orr	x2, x8, #0x8
100800ae0:     	add	x3, x8, #0x10
100800ae4:     	mov	x0, x21
100800ae8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100800aec:     	ldur	x24, [x29, #-0x68]
100800af0:     	ldr	x25, [x21, #0x140]
100800af4:     	cmp	x25, x24
100800af8:     	b.eq	0x100800a78 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x758>
100800afc:     	ldr	x0, [sp, #0x28]
100800b00:     	cbz	x25, 0x100800bec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x8cc>
100800b04:     	cmp	x25, x28
100800b08:     	b.eq	0x100800bec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x8cc>
100800b0c:     	mov	x8, x25
100800b10:     	mov	x9, x8
100800b14:     	ldr	x8, [x8, #0x30]
100800b18:     	cbz	x8, 0x100800b4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x82c>
100800b1c:     	cmp	x8, x24
100800b20:     	b.ne	0x100800b10 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x7f0>
100800b24:     	str	xzr, [x9, #0x30]
100800b28:     	ldr	x9, [x8]
100800b2c:     	subs	x9, x9, #0x1
100800b30:     	str	x9, [x8]
100800b34:     	b.ne	0x100800b4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x82c>
100800b38:     	ldr	x9, [x8, #0x8]
100800b3c:     	ldr	x9, [x9, #0x30]
100800b40:     	mov	x0, x8
100800b44:     	blr	x9
100800b48:     	ldr	x0, [sp, #0x28]
100800b4c:     	ldr	x8, [x25]
100800b50:     	add	x8, x8, #0x1
100800b54:     	str	x8, [x25]
100800b58:     	ldr	x8, [x24, #0x30]
100800b5c:     	str	x25, [x24, #0x30]
100800b60:     	cbz	x8, 0x100800bec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x8cc>
100800b64:     	ldr	x9, [x8]
100800b68:     	subs	x9, x9, #0x1
100800b6c:     	str	x9, [x8]
100800b70:     	b.ne	0x100800bec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x8cc>
100800b74:     	ldr	x9, [x8, #0x8]
100800b78:     	ldr	x9, [x9, #0x30]
100800b7c:     	mov	x0, x8
100800b80:     	blr	x9
100800b84:     	ldr	x0, [sp, #0x28]
100800b88:     	b	0x100800bec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x8cc>
100800b8c:     	ldr	q0, [x21, #0x60]
100800b90:     	stur	q0, [x29, #-0x70]
100800b94:     	ldr	x8, [x21, #0x70]
100800b98:     	stur	x8, [x29, #-0x60]
100800b9c:     	stp	xzr, xzr, [x21, #0x68]
100800ba0:     	stur	xzr, [x21, #0x60]
100800ba4:     	ldr	x8, [x24]
100800ba8:     	subs	x8, x8, #0x1
100800bac:     	str	x8, [x24]
100800bb0:     	ldr	x0, [sp, #0x28]
100800bb4:     	b.ne	0x100800bec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x8cc>
100800bb8:     	ldr	x8, [x24, #0x8]
100800bbc:     	ldr	x8, [x8, #0x30]
100800bc0:     	mov	x0, x24
100800bc4:     	blr	x8
100800bc8:     	ldr	x0, [sp, #0x28]
100800bcc:     	b	0x100800bec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x8cc>
100800bd0:     	mov	x0, x24
100800bd4:     	ldr	q0, [x21, #0x60]
100800bd8:     	stur	q0, [x29, #-0x70]
100800bdc:     	ldr	x8, [x21, #0x70]
100800be0:     	stur	x8, [x29, #-0x60]
100800be4:     	stp	xzr, xzr, [x21, #0x68]
100800be8:     	stur	xzr, [x21, #0x60]
100800bec:     	mov	x28, x23
100800bf0:     	mov	x24, x26
100800bf4:     	ldr	x26, [sp, #0x20]
100800bf8:     	b	0x100800edc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xbbc>
100800bfc:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100800c00:     	add	x0, x0, #0x9c7
100800c04:     	mov	x1, x26
100800c08:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100800c0c:     	mov	x0, x21
100800c10:     	bl	0x1007fa400 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100800c14:     	tbz	w0, #0x0, 0x100800c50 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x930>
100800c18:     	ldr	x0, [sp, #0x28]
100800c1c:     	ldr	x8, [x0]
100800c20:     	add	x8, x8, #0x1
100800c24:     	str	x8, [x0]
100800c28:     	ldr	x8, [x26]
100800c2c:     	subs	x8, x8, #0x1
100800c30:     	str	x8, [x26]
100800c34:     	b.eq	0x100800c70 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x950>
100800c38:     	ldr	x8, [x0]
100800c3c:     	subs	x8, x8, #0x1
100800c40:     	str	x8, [x0]
100800c44:     	b.eq	0x100800c94 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x974>
100800c48:     	cbnz	x25, 0x100800cac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x98c>
100800c4c:     	b	0x100800cd0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x9b0>
100800c50:     	ldr	q0, [x21, #0x60]
100800c54:     	stur	q0, [x29, #-0x70]
100800c58:     	ldr	x8, [x21, #0x70]
100800c5c:     	stur	x8, [x29, #-0x60]
100800c60:     	stp	xzr, xzr, [x21, #0x68]
100800c64:     	stur	xzr, [x21, #0x60]
100800c68:     	ldr	x0, [sp, #0x28]
100800c6c:     	b	0x100800ee0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xbc0>
100800c70:     	ldr	x8, [x26, #0x8]
100800c74:     	ldr	x8, [x8, #0x30]
100800c78:     	mov	x0, x26
100800c7c:     	blr	x8
100800c80:     	ldr	x0, [sp, #0x28]
100800c84:     	ldr	x8, [x0]
100800c88:     	subs	x8, x8, #0x1
100800c8c:     	str	x8, [x0]
100800c90:     	b.ne	0x100800c48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x928>
100800c94:     	ldr	x8, [x0, #0x8]
100800c98:     	ldr	x8, [x8, #0x30]
100800c9c:     	ldr	x0, [sp, #0x28]
100800ca0:     	blr	x8
100800ca4:     	ldr	x0, [sp, #0x28]
100800ca8:     	cbz	x25, 0x100800cd0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x9b0>
100800cac:     	ldr	x8, [x25]
100800cb0:     	subs	x8, x8, #0x1
100800cb4:     	str	x8, [x25]
100800cb8:     	b.ne	0x100800cd0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x9b0>
100800cbc:     	ldr	x8, [x25, #0x8]
100800cc0:     	ldr	x8, [x8, #0x30]
100800cc4:     	mov	x0, x25
100800cc8:     	blr	x8
100800ccc:     	ldr	x0, [sp, #0x28]
100800cd0:     	cbz	x24, 0x100800cf8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x9d8>
100800cd4:     	ldr	x8, [x24]
100800cd8:     	subs	x8, x8, #0x1
100800cdc:     	str	x8, [x24]
100800ce0:     	b.ne	0x100800cf8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x9d8>
100800ce4:     	ldr	x8, [x24, #0x8]
100800ce8:     	ldr	x8, [x8, #0x30]
100800cec:     	mov	x0, x24
100800cf0:     	blr	x8
100800cf4:     	ldr	x0, [sp, #0x28]
100800cf8:     	cbz	x28, 0x100800d20 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xa00>
100800cfc:     	ldr	x8, [x28]
100800d00:     	subs	x8, x8, #0x1
100800d04:     	str	x8, [x28]
100800d08:     	b.ne	0x100800d20 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xa00>
100800d0c:     	ldr	x8, [x28, #0x8]
100800d10:     	ldr	x8, [x8, #0x30]
100800d14:     	mov	x0, x28
100800d18:     	blr	x8
100800d1c:     	ldr	x0, [sp, #0x28]
100800d20:     	ldr	x8, [x21, #0x38]
100800d24:     	ldr	x9, [x8, #0x8]
100800d28:     	ldp	x21, x9, [x9, #0x28]
100800d2c:     	str	x9, [x8, #0x8]
100800d30:     	mov	w8, #-0x1               ; =-1
100800d34:     	str	w8, [x21, #0x40]
100800d38:     	ldr	x8, [x21, #0x10]
100800d3c:     	cbz	x8, 0x100800d68 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xa48>
100800d40:     	str	xzr, [x21, #0x10]
100800d44:     	ldr	x9, [x8]
100800d48:     	subs	x9, x9, #0x1
100800d4c:     	str	x9, [x8]
100800d50:     	b.ne	0x100800d68 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xa48>
100800d54:     	ldr	x9, [x8, #0x8]
100800d58:     	ldr	x9, [x9, #0x30]
100800d5c:     	mov	x0, x8
100800d60:     	blr	x9
100800d64:     	ldr	x0, [sp, #0x28]
100800d68:     	ldr	x8, [x21]
100800d6c:     	subs	x8, x8, #0x1
100800d70:     	str	x8, [x21]
100800d74:     	b.eq	0x100800da0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xa80>
100800d78:     	str	xzr, [x21, #0x88]
100800d7c:     	ldr	x8, [x20]
100800d80:     	subs	x8, x8, #0x1
100800d84:     	str	x8, [x20]
100800d88:     	b.eq	0x100800dc8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xaa8>
100800d8c:     	ldr	x8, [x19]
100800d90:     	subs	x8, x8, #0x1
100800d94:     	str	x8, [x19]
100800d98:     	b.ne	0x100800664 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x344>
100800d9c:     	b	0x100800dec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xacc>
100800da0:     	ldr	x8, [x21, #0x8]
100800da4:     	ldr	x8, [x8, #0x30]
100800da8:     	mov	x0, x21
100800dac:     	blr	x8
100800db0:     	ldr	x0, [sp, #0x28]
100800db4:     	str	xzr, [x21, #0x88]
100800db8:     	ldr	x8, [x20]
100800dbc:     	subs	x8, x8, #0x1
100800dc0:     	str	x8, [x20]
100800dc4:     	b.ne	0x100800d8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xa6c>
100800dc8:     	ldr	x8, [x20, #0x8]
100800dcc:     	ldr	x8, [x8, #0x30]
100800dd0:     	mov	x0, x20
100800dd4:     	blr	x8
100800dd8:     	ldr	x0, [sp, #0x28]
100800ddc:     	ldr	x8, [x19]
100800de0:     	subs	x8, x8, #0x1
100800de4:     	str	x8, [x19]
100800de8:     	b.ne	0x100800664 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x344>
100800dec:     	ldr	x8, [x19, #0x8]
100800df0:     	ldr	x8, [x8, #0x30]
100800df4:     	mov	x0, x19
100800df8:     	blr	x8
100800dfc:     	ldr	x0, [sp, #0x28]
100800e00:     	b	0x100800664 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x344>
100800e04:     	add	x0, x21, #0x60
100800e08:     	sub	x1, x29, #0x70
100800e0c:     	add	x3, sp, #0x90
100800e10:     	mov	x2, x21
100800e14:     	bl	0x10249f304 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env.cold.2>
100800e18:     	b	0x100800e30 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xb10>
100800e1c:     	add	x0, x21, #0x60
100800e20:     	sub	x1, x29, #0x70
100800e24:     	add	x3, sp, #0x90
100800e28:     	mov	x2, x21
100800e2c:     	bl	0x10249f290 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env.cold.1>
100800e30:     	ldr	x23, [sp, #0x90]
100800e34:     	ldr	x0, [sp, #0x28]
100800e38:     	ldur	q0, [x29, #-0x70]
100800e3c:     	str	q0, [sp, #0x90]
100800e40:     	ldur	x8, [x29, #-0x60]
100800e44:     	str	x8, [sp, #0xa0]
100800e48:     	stp	xzr, xzr, [x29, #-0x68]
100800e4c:     	stur	xzr, [x29, #-0x70]
100800e50:     	ldr	x8, [x25]
100800e54:     	subs	x8, x8, #0x1
100800e58:     	str	x8, [x25]
100800e5c:     	b.ne	0x100800e74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xb54>
100800e60:     	ldr	x8, [x25, #0x8]
100800e64:     	ldr	x8, [x8, #0x30]
100800e68:     	mov	x0, x25
100800e6c:     	blr	x8
100800e70:     	ldr	x0, [sp, #0x28]
100800e74:     	ldr	q0, [sp, #0x90]
100800e78:     	str	q0, [sp, #0x70]
100800e7c:     	ldr	x8, [sp, #0xa0]
100800e80:     	str	x8, [sp, #0x80]
100800e84:     	stp	xzr, xzr, [x29, #-0x68]
100800e88:     	stur	xzr, [x29, #-0x70]
100800e8c:     	cbz	x26, 0x100800eb4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xb94>
100800e90:     	ldr	x8, [x26]
100800e94:     	subs	x8, x8, #0x1
100800e98:     	str	x8, [x26]
100800e9c:     	b.ne	0x100800eb4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xb94>
100800ea0:     	ldr	x8, [x26, #0x8]
100800ea4:     	ldr	x8, [x8, #0x30]
100800ea8:     	mov	x0, x26
100800eac:     	blr	x8
100800eb0:     	ldr	x0, [sp, #0x28]
100800eb4:     	ldr	x26, [sp, #0x20]
100800eb8:     	cbz	x23, 0x100800ecc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xbac>
100800ebc:     	ldr	x8, [x23]
100800ec0:     	subs	x8, x8, #0x1
100800ec4:     	str	x8, [x23]
100800ec8:     	b.eq	0x100800fd8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xcb8>
100800ecc:     	ldr	q0, [sp, #0x70]
100800ed0:     	stur	q0, [x29, #-0x70]
100800ed4:     	ldr	x8, [sp, #0x80]
100800ed8:     	stur	x8, [x29, #-0x60]
100800edc:     	ldr	x25, [sp, #0x18]
100800ee0:     	ldur	q0, [x29, #-0x70]
100800ee4:     	str	q0, [sp, #0x50]
100800ee8:     	ldur	x8, [x29, #-0x60]
100800eec:     	str	x8, [sp, #0x60]
100800ef0:     	stp	xzr, xzr, [x29, #-0x68]
100800ef4:     	stur	xzr, [x29, #-0x70]
100800ef8:     	ldr	x8, [x26]
100800efc:     	subs	x8, x8, #0x1
100800f00:     	str	x8, [x26]
100800f04:     	b.eq	0x100800f20 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xc00>
100800f08:     	ldr	x8, [x0]
100800f0c:     	subs	x8, x8, #0x1
100800f10:     	str	x8, [x0]
100800f14:     	b.eq	0x100800f44 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xc24>
100800f18:     	cbnz	x25, 0x100800f54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xc34>
100800f1c:     	b	0x100800f74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xc54>
100800f20:     	ldr	x8, [x26, #0x8]
100800f24:     	ldr	x8, [x8, #0x30]
100800f28:     	mov	x0, x26
100800f2c:     	blr	x8
100800f30:     	ldr	x0, [sp, #0x28]
100800f34:     	ldr	x8, [x0]
100800f38:     	subs	x8, x8, #0x1
100800f3c:     	str	x8, [x0]
100800f40:     	b.ne	0x100800f18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xbf8>
100800f44:     	ldr	x8, [x0, #0x8]
100800f48:     	ldr	x8, [x8, #0x30]
100800f4c:     	blr	x8
100800f50:     	cbz	x25, 0x100800f74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xc54>
100800f54:     	ldr	x8, [x25]
100800f58:     	subs	x8, x8, #0x1
100800f5c:     	str	x8, [x25]
100800f60:     	b.ne	0x100800f74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xc54>
100800f64:     	ldr	x8, [x25, #0x8]
100800f68:     	ldr	x8, [x8, #0x30]
100800f6c:     	mov	x0, x25
100800f70:     	blr	x8
100800f74:     	ldr	q0, [sp, #0x50]
100800f78:     	str	q0, [sp, #0x30]
100800f7c:     	ldr	x8, [sp, #0x60]
100800f80:     	str	x8, [sp, #0x40]
100800f84:     	stp	xzr, xzr, [x29, #-0x68]
100800f88:     	stur	xzr, [x29, #-0x70]
100800f8c:     	cbz	x24, 0x100800fb0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xc90>
100800f90:     	ldr	x8, [x24]
100800f94:     	subs	x8, x8, #0x1
100800f98:     	str	x8, [x24]
100800f9c:     	b.ne	0x100800fb0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0xc90>
100800fa0:     	ldr	x8, [x24, #0x8]
100800fa4:     	ldr	x8, [x8, #0x30]
100800fa8:     	mov	x0, x24
100800fac:     	blr	x8
100800fb0:     	cbz	x28, 0x1008004b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x190>
100800fb4:     	ldr	x8, [x28]
100800fb8:     	subs	x8, x8, #0x1
100800fbc:     	str	x8, [x28]
100800fc0:     	b.ne	0x1008004b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x190>
100800fc4:     	ldr	x8, [x28, #0x8]
100800fc8:     	ldr	x8, [x8, #0x30]
100800fcc:     	mov	x0, x28
100800fd0:     	blr	x8
100800fd4:     	b	0x1008004b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x190>
100800fd8:     	ldr	x8, [x23, #0x8]
100800fdc:     	ldr	x8, [x8, #0x30]
100800fe0:     	mov	x0, x23
100800fe4:     	blr	x8
100800fe8:     	b	0x100800a58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__15_sanitize_env+0x738>

000000010080121c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation>:
10080121c:     	stp	x28, x27, [sp, #-0x60]!
100801220:     	stp	x26, x25, [sp, #0x10]
100801224:     	stp	x24, x23, [sp, #0x20]
100801228:     	stp	x22, x21, [sp, #0x30]
10080122c:     	stp	x20, x19, [sp, #0x40]
100801230:     	stp	x29, x30, [sp, #0x50]
100801234:     	add	x29, sp, #0x50
100801238:     	sub	sp, sp, #0x1b0
10080123c:     	mov	x21, x0
100801240:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100801244:     	ldr	x8, [x8, #0x10]
100801248:     	ldr	x8, [x8]
10080124c:     	stur	x8, [x29, #-0x60]
100801250:     	ldp	x22, x19, [x2]
100801254:     	stp	xzr, xzr, [x29, #-0xa0]
100801258:     	stur	xzr, [x29, #-0x90]
10080125c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100801260:     	ldr	x23, [x8, #0x5b0]
100801264:     	cbz	x23, 0x1008012a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x88>
100801268:     	ldr	x8, [x23]
10080126c:     	cmp	x8, #0x2
100801270:     	b.lt	0x100801280 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x64>
100801274:     	sub	x8, x8, #0x1
100801278:     	str	x8, [x23]
10080127c:     	b	0x1008012a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x88>
100801280:     	ldr	x9, [x23, #0x10]
100801284:     	cbz	x9, 0x1008012cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xb0>
100801288:     	subs	x8, x8, #0x1
10080128c:     	str	x8, [x23]
100801290:     	b.ne	0x1008012a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x88>
100801294:     	ldr	x8, [x23, #0x8]
100801298:     	ldr	x8, [x8, #0x30]
10080129c:     	mov	x0, x23
1008012a0:     	blr	x8
1008012a4:     	adrp	x20, 0x102604000 <__MergedGlobals.83+0x480>
1008012a8:     	add	x20, x20, #0x508
1008012ac:     	ldr	x1, [x20]
1008012b0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1008012b4:     	ldr	x2, [x8, #0xad0]
1008012b8:     	mov	x0, x21
1008012bc:     	mov	w3, #0x6c               ; =108
1008012c0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1008012c4:     	mov	x23, x0
1008012c8:     	str	x0, [x20, #0xa8]
1008012cc:     	ldr	x9, [x21, #0x38]
1008012d0:     	add	x10, x23, #0x58
1008012d4:     	ldr	x8, [x9, #0x8]
1008012d8:     	str	x8, [x23, #0x88]
1008012dc:     	str	x10, [x9, #0x8]
1008012e0:     	cbz	x8, 0x10080132c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x110>
1008012e4:     	ldrb	w9, [x8, #0x45]
1008012e8:     	cmp	w9, #0x1
1008012ec:     	b.eq	0x10080130c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xf0>
1008012f0:     	ldr	x9, [x8, #0x38]
1008012f4:     	ldr	x10, [x8, #0x20]
1008012f8:     	ldrsw	x11, [x10, #0xa8]
1008012fc:     	add	x10, x10, x11, lsl #1
100801300:     	add	x10, x10, #0xb8
100801304:     	cmp	x9, x10
100801308:     	b.lo	0x10080132c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x110>
10080130c:     	ldr	x9, [x23, #0x80]
100801310:     	cbz	x9, 0x10080132c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x110>
100801314:     	ldr	x8, [x8, #0x28]
100801318:     	str	x8, [x9, #0x10]
10080131c:     	cbz	x8, 0x10080132c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x110>
100801320:     	ldr	x9, [x8]
100801324:     	add	x9, x9, #0x1
100801328:     	str	x9, [x8]
10080132c:     	str	wzr, [x23, #0x40]
100801330:     	ldr	x8, [x23]
100801334:     	add	x8, x8, #0x1
100801338:     	str	x8, [x23]
10080133c:     	mov	w8, #0x10c              ; =268
100801340:     	str	w8, [x23, #0x28]
100801344:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100801348:     	ldr	x2, [x8, #0x608]
10080134c:     	mov	x0, x21
100801350:     	mov	x1, x22
100801354:     	mov	x3, x19
100801358:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10080135c:     	stp	x0, x22, [sp, #0xb0]
100801360:     	stp	x19, x21, [sp, #0xc8]
100801364:     	cbz	x0, 0x10080143c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x220>
100801368:     	mov	x1, x0
10080136c:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100801370:     	ldr	x22, [x22, #0x388]
100801374:     	ldr	x8, [x22]
100801378:     	add	x8, x8, #0x2
10080137c:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100801380:     	ldr	x25, [x25, #0x380]
100801384:     	str	x8, [x22]
100801388:     	ldr	x8, [x25]
10080138c:     	add	x8, x8, #0x1
100801390:     	str	x8, [x25]
100801394:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100801398:     	ldr	x2, [x8, #0x928]
10080139c:     	mov	x0, x21
1008013a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008013a4:     	mov	x24, x0
1008013a8:     	cbz	x0, 0x100801434 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x218>
1008013ac:     	mov	w8, #0x112              ; =274
1008013b0:     	str	w8, [x23, #0x28]
1008013b4:     	mov	x0, x21
1008013b8:     	mov	x1, x24
1008013bc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1008013c0:     	mov	x20, x0
1008013c4:     	ldr	x8, [x24]
1008013c8:     	subs	x8, x8, #0x1
1008013cc:     	str	x8, [x24]
1008013d0:     	b.eq	0x100801484 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x268>
1008013d4:     	cbz	x20, 0x100801498 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x27c>
1008013d8:     	mov	w8, #0x112              ; =274
1008013dc:     	str	w8, [x23, #0x28]
1008013e0:     	stur	x20, [x29, #-0x80]
1008013e4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008013e8:     	add	x8, x8, #0x658
1008013ec:     	ldr	x9, [x8]
1008013f0:     	ldr	x4, [x8, #0x2d8]
1008013f4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008013f8:     	ldr	x1, [x1, #0xa8]
1008013fc:     	sub	x2, x29, #0x80
100801400:     	add	x3, x9, #0x18
100801404:     	mov	x0, x21
100801408:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
10080140c:     	mov	x24, x0
100801410:     	ldr	x8, [x20]
100801414:     	subs	x8, x8, #0x1
100801418:     	str	x8, [x20]
10080141c:     	b.ne	0x100801430 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x214>
100801420:     	ldr	x8, [x20, #0x8]
100801424:     	ldr	x8, [x8, #0x30]
100801428:     	mov	x0, x20
10080142c:     	blr	x8
100801430:     	cbnz	x24, 0x10080197c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x760>
100801434:     	mov	x25, #0x0               ; =0
100801438:     	b	0x1008014a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x284>
10080143c:     	mov	x25, #0x0               ; =0
100801440:     	mov	x24, #0x0               ; =0
100801444:     	mov	x11, #0x0               ; =0
100801448:     	mov	x28, #0x0               ; =0
10080144c:     	mov	x13, #0x0               ; =0
100801450:     	mov	x14, #0x0               ; =0
100801454:     	mov	x9, #0x0                ; =0
100801458:     	mov	x10, #0x0               ; =0
10080145c:     	str	xzr, [sp, #0xd8]
100801460:     	ldr	q0, [x21, #0x60]
100801464:     	stur	q0, [x29, #-0xa0]
100801468:     	ldr	x8, [x21, #0x70]
10080146c:     	stur	x8, [x29, #-0x90]
100801470:     	stp	xzr, xzr, [x21, #0x68]
100801474:     	str	xzr, [x21, #0x60]
100801478:     	mov	w12, #0x2               ; =2
10080147c:     	mov	w1, #0x10c              ; =268
100801480:     	b	0x1008014e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2c8>
100801484:     	ldr	x8, [x24, #0x8]
100801488:     	ldr	x8, [x8, #0x30]
10080148c:     	mov	x0, x24
100801490:     	blr	x8
100801494:     	cbnz	x20, 0x1008013d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1bc>
100801498:     	mov	x25, #0x0               ; =0
10080149c:     	mov	x24, #0x0               ; =0
1008014a0:     	mov	x11, #0x0               ; =0
1008014a4:     	mov	x28, #0x0               ; =0
1008014a8:     	mov	x13, #0x0               ; =0
1008014ac:     	mov	x14, #0x0               ; =0
1008014b0:     	mov	w12, #0x0               ; =0
1008014b4:     	ldr	q0, [x21, #0x60]
1008014b8:     	stur	q0, [x29, #-0xa0]
1008014bc:     	ldr	x8, [x21, #0x70]
1008014c0:     	stur	x8, [x29, #-0x90]
1008014c4:     	stp	xzr, xzr, [x21, #0x68]
1008014c8:     	str	xzr, [x21, #0x60]
1008014cc:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008014d0:     	ldr	x10, [x10, #0x388]
1008014d4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008014d8:     	ldr	x9, [x9, #0x380]
1008014dc:     	mov	w1, #0x112              ; =274
1008014e0:     	str	x10, [sp, #0xd8]
1008014e4:     	ldur	x22, [x29, #-0x90]
1008014e8:     	cbz	x22, 0x100801540 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x324>
1008014ec:     	ldr	x8, [x22, #0x18]
1008014f0:     	cmp	x8, x23
1008014f4:     	b.eq	0x1008015c4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x3a8>
1008014f8:     	mov	x0, x23
1008014fc:     	str	x14, [sp, #0xc0]
100801500:     	mov	x21, x13
100801504:     	mov	x26, x28
100801508:     	mov	x28, x12
10080150c:     	mov	x27, x11
100801510:     	mov	x20, x24
100801514:     	mov	x19, x25
100801518:     	mov	x25, x10
10080151c:     	mov	x24, x9
100801520:     	bl	0x102443930 <_MAKE_TRACEBACK>
100801524:     	str	x22, [x0, #0x10]
100801528:     	ldr	x8, [x22]
10080152c:     	add	x8, x8, #0x1
100801530:     	str	x8, [x22]
100801534:     	ldur	x8, [x29, #-0x90]
100801538:     	cbnz	x8, 0x100801574 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x358>
10080153c:     	b	0x10080159c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x380>
100801540:     	mov	x0, x23
100801544:     	str	x14, [sp, #0xc0]
100801548:     	mov	x21, x13
10080154c:     	mov	x26, x28
100801550:     	mov	x28, x12
100801554:     	mov	x27, x11
100801558:     	mov	x20, x24
10080155c:     	mov	x19, x25
100801560:     	mov	x25, x10
100801564:     	mov	x24, x9
100801568:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080156c:     	ldur	x8, [x29, #-0x90]
100801570:     	cbz	x8, 0x10080159c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x380>
100801574:     	ldr	x9, [x8]
100801578:     	subs	x9, x9, #0x1
10080157c:     	str	x9, [x8]
100801580:     	b.ne	0x10080159c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x380>
100801584:     	ldr	x9, [x8, #0x8]
100801588:     	ldr	x9, [x9, #0x30]
10080158c:     	mov	x22, x0
100801590:     	mov	x0, x8
100801594:     	blr	x9
100801598:     	mov	x0, x22
10080159c:     	stur	x0, [x29, #-0x90]
1008015a0:     	mov	x9, x24
1008015a4:     	mov	x10, x25
1008015a8:     	mov	x25, x19
1008015ac:     	mov	x24, x20
1008015b0:     	mov	x11, x27
1008015b4:     	mov	x12, x28
1008015b8:     	mov	x28, x26
1008015bc:     	mov	x13, x21
1008015c0:     	ldr	x14, [sp, #0xc0]
1008015c4:     	mov	x19, x25
1008015c8:     	stp	x24, x25, [sp, #0x60]
1008015cc:     	mov	x26, x24
1008015d0:     	stp	x11, xzr, [sp, #0x50]
1008015d4:     	str	x11, [sp, #0xc0]
1008015d8:     	mov	x20, x28
1008015dc:     	stp	x13, x28, [sp, #0x40]
1008015e0:     	mov	x21, x13
1008015e4:     	mov	x27, x14
1008015e8:     	stp	x12, x14, [sp, #0x30]
1008015ec:     	mov	x24, x9
1008015f0:     	ldp	x28, x22, [sp, #0xb0]
1008015f4:     	stp	x28, x9, [sp, #0x20]
1008015f8:     	mov	x25, x10
1008015fc:     	ldr	x8, [sp, #0xd8]
100801600:     	stp	x8, x10, [sp, #0x10]
100801604:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100801608:     	add	x1, x1, #0x427
10080160c:     	ldr	x8, [sp, #0xc8]
100801610:     	stp	x22, x8, [sp]
100801614:     	mov	x0, x23
100801618:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10080161c:     	adrp	x9, 0x102604000 <__MergedGlobals.83+0x480>
100801620:     	ldr	x0, [x9, #0x5b0]
100801624:     	cmp	x23, x0
100801628:     	b.ne	0x100801650 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x434>
10080162c:     	ldr	x8, [x0]
100801630:     	subs	x8, x8, #0x1
100801634:     	str	x8, [x0]
100801638:     	b.ne	0x10080164c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x430>
10080163c:     	ldr	x8, [x0, #0x8]
100801640:     	ldr	x8, [x8, #0x30]
100801644:     	blr	x8
100801648:     	adrp	x9, 0x102604000 <__MergedGlobals.83+0x480>
10080164c:     	str	xzr, [x9, #0x5b0]
100801650:     	ldr	x8, [sp, #0xd0]
100801654:     	ldr	x8, [x8, #0x38]
100801658:     	ldr	x9, [x8, #0x8]
10080165c:     	ldp	x23, x9, [x9, #0x28]
100801660:     	str	x9, [x8, #0x8]
100801664:     	mov	w8, #-0x1               ; =-1
100801668:     	str	w8, [x23, #0x40]
10080166c:     	ldr	x0, [x23, #0x10]
100801670:     	cbz	x0, 0x100801688 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x46c>
100801674:     	str	xzr, [x23, #0x10]
100801678:     	ldr	x8, [x0]
10080167c:     	subs	x8, x8, #0x1
100801680:     	str	x8, [x0]
100801684:     	b.eq	0x10080195c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x740>
100801688:     	ldr	x8, [x23]
10080168c:     	subs	x8, x8, #0x1
100801690:     	str	x8, [x23]
100801694:     	b.ne	0x1008016a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x48c>
100801698:     	ldr	x8, [x23, #0x8]
10080169c:     	ldr	x8, [x8, #0x30]
1008016a0:     	mov	x0, x23
1008016a4:     	blr	x8
1008016a8:     	str	xzr, [x23, #0x88]
1008016ac:     	ldur	q0, [x29, #-0xa0]
1008016b0:     	str	q0, [sp, #0xe0]
1008016b4:     	ldur	x8, [x29, #-0x90]
1008016b8:     	str	x8, [sp, #0xf0]
1008016bc:     	stp	xzr, xzr, [x29, #-0xa0]
1008016c0:     	stur	xzr, [x29, #-0x90]
1008016c4:     	ldr	x0, [sp, #0xd8]
1008016c8:     	cbz	x0, 0x1008016e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x4cc>
1008016cc:     	ldr	x8, [x0]
1008016d0:     	subs	x8, x8, #0x1
1008016d4:     	str	x8, [x0]
1008016d8:     	b.ne	0x1008016e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x4cc>
1008016dc:     	ldr	x8, [x0, #0x8]
1008016e0:     	ldr	x8, [x8, #0x30]
1008016e4:     	blr	x8
1008016e8:     	cbz	x25, 0x10080170c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x4f0>
1008016ec:     	ldr	x8, [x25]
1008016f0:     	subs	x8, x8, #0x1
1008016f4:     	str	x8, [x25]
1008016f8:     	b.ne	0x10080170c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x4f0>
1008016fc:     	ldr	x8, [x25, #0x8]
100801700:     	ldr	x8, [x8, #0x30]
100801704:     	mov	x0, x25
100801708:     	blr	x8
10080170c:     	mov	x23, x19
100801710:     	cbz	x28, 0x100801734 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x518>
100801714:     	ldr	x8, [x28]
100801718:     	subs	x8, x8, #0x1
10080171c:     	str	x8, [x28]
100801720:     	b.ne	0x100801734 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x518>
100801724:     	ldr	x8, [x28, #0x8]
100801728:     	ldr	x8, [x8, #0x30]
10080172c:     	mov	x0, x28
100801730:     	blr	x8
100801734:     	cbz	x24, 0x100801758 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x53c>
100801738:     	ldr	x8, [x24]
10080173c:     	subs	x8, x8, #0x1
100801740:     	str	x8, [x24]
100801744:     	b.ne	0x100801758 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x53c>
100801748:     	ldr	x8, [x24, #0x8]
10080174c:     	ldr	x8, [x8, #0x30]
100801750:     	mov	x0, x24
100801754:     	blr	x8
100801758:     	cbz	x27, 0x10080177c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x560>
10080175c:     	ldr	x8, [x27]
100801760:     	subs	x8, x8, #0x1
100801764:     	str	x8, [x27]
100801768:     	b.ne	0x10080177c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x560>
10080176c:     	ldr	x8, [x27, #0x8]
100801770:     	ldr	x8, [x8, #0x30]
100801774:     	mov	x0, x27
100801778:     	blr	x8
10080177c:     	cbz	x21, 0x1008017a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x584>
100801780:     	ldr	x8, [x21]
100801784:     	subs	x8, x8, #0x1
100801788:     	str	x8, [x21]
10080178c:     	b.ne	0x1008017a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x584>
100801790:     	ldr	x8, [x21, #0x8]
100801794:     	ldr	x8, [x8, #0x30]
100801798:     	mov	x0, x21
10080179c:     	blr	x8
1008017a0:     	ldp	x19, x21, [sp, #0xc8]
1008017a4:     	cbz	x20, 0x1008017c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x5ac>
1008017a8:     	ldr	x8, [x20]
1008017ac:     	subs	x8, x8, #0x1
1008017b0:     	str	x8, [x20]
1008017b4:     	b.ne	0x1008017c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x5ac>
1008017b8:     	ldr	x8, [x20, #0x8]
1008017bc:     	ldr	x8, [x8, #0x30]
1008017c0:     	mov	x0, x20
1008017c4:     	blr	x8
1008017c8:     	ldr	x0, [sp, #0xc0]
1008017cc:     	cbz	x0, 0x1008017ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x5d0>
1008017d0:     	ldr	x8, [x0]
1008017d4:     	subs	x8, x8, #0x1
1008017d8:     	str	x8, [x0]
1008017dc:     	b.ne	0x1008017ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x5d0>
1008017e0:     	ldr	x8, [x0, #0x8]
1008017e4:     	ldr	x8, [x8, #0x30]
1008017e8:     	blr	x8
1008017ec:     	cbz	x26, 0x100801810 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x5f4>
1008017f0:     	ldr	x8, [x26]
1008017f4:     	subs	x8, x8, #0x1
1008017f8:     	str	x8, [x26]
1008017fc:     	b.ne	0x100801810 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x5f4>
100801800:     	ldr	x8, [x26, #0x8]
100801804:     	ldr	x8, [x8, #0x30]
100801808:     	mov	x0, x26
10080180c:     	blr	x8
100801810:     	cbz	x23, 0x100801834 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x618>
100801814:     	ldr	x8, [x23]
100801818:     	subs	x8, x8, #0x1
10080181c:     	str	x8, [x23]
100801820:     	b.ne	0x100801834 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x618>
100801824:     	ldr	x8, [x23, #0x8]
100801828:     	ldr	x8, [x8, #0x30]
10080182c:     	mov	x0, x23
100801830:     	blr	x8
100801834:     	ldr	q0, [sp, #0xe0]
100801838:     	stur	q0, [x29, #-0xa0]
10080183c:     	ldr	x8, [sp, #0xf0]
100801840:     	stur	x8, [x29, #-0x90]
100801844:     	ldr	x8, [x22]
100801848:     	subs	x8, x8, #0x1
10080184c:     	str	x8, [x22]
100801850:     	b.eq	0x100801928 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x70c>
100801854:     	ldr	x8, [x19]
100801858:     	subs	x8, x8, #0x1
10080185c:     	str	x8, [x19]
100801860:     	b.eq	0x100801948 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x72c>
100801864:     	ldur	x8, [x29, #-0x90]
100801868:     	ldp	x0, x20, [x21, #0x60]
10080186c:     	ldr	x19, [x21, #0x70]
100801870:     	ldur	q0, [x29, #-0xa0]
100801874:     	str	q0, [x21, #0x60]
100801878:     	str	x8, [x21, #0x70]
10080187c:     	cbz	x0, 0x10080189c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x680>
100801880:     	ldr	x8, [x0]
100801884:     	subs	x8, x8, #0x1
100801888:     	str	x8, [x0]
10080188c:     	b.ne	0x10080189c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x680>
100801890:     	ldr	x8, [x0, #0x8]
100801894:     	ldr	x8, [x8, #0x30]
100801898:     	blr	x8
10080189c:     	cbz	x20, 0x1008018c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x6a4>
1008018a0:     	ldr	x8, [x20]
1008018a4:     	subs	x8, x8, #0x1
1008018a8:     	str	x8, [x20]
1008018ac:     	b.ne	0x1008018c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x6a4>
1008018b0:     	ldr	x8, [x20, #0x8]
1008018b4:     	ldr	x8, [x8, #0x30]
1008018b8:     	mov	x0, x20
1008018bc:     	blr	x8
1008018c0:     	mov	x0, #0x0                ; =0
1008018c4:     	cbz	x19, 0x1008018f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x6d4>
1008018c8:     	ldr	x8, [x19]
1008018cc:     	subs	x8, x8, #0x1
1008018d0:     	str	x8, [x19]
1008018d4:     	b.ne	0x1008018f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x6d4>
1008018d8:     	ldr	x8, [x19, #0x8]
1008018dc:     	ldr	x8, [x8, #0x30]
1008018e0:     	mov	x20, x0
1008018e4:     	mov	x0, x19
1008018e8:     	blr	x8
1008018ec:     	mov	x0, x20
1008018f0:     	ldur	x8, [x29, #-0x60]
1008018f4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008018f8:     	ldr	x9, [x9, #0x10]
1008018fc:     	ldr	x9, [x9]
100801900:     	cmp	x9, x8
100801904:     	b.ne	0x100803470 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2254>
100801908:     	add	sp, sp, #0x1b0
10080190c:     	ldp	x29, x30, [sp, #0x50]
100801910:     	ldp	x20, x19, [sp, #0x40]
100801914:     	ldp	x22, x21, [sp, #0x30]
100801918:     	ldp	x24, x23, [sp, #0x20]
10080191c:     	ldp	x26, x25, [sp, #0x10]
100801920:     	ldp	x28, x27, [sp], #0x60
100801924:     	ret
100801928:     	ldr	x8, [x22, #0x8]
10080192c:     	ldr	x8, [x8, #0x30]
100801930:     	mov	x0, x22
100801934:     	blr	x8
100801938:     	ldr	x8, [x19]
10080193c:     	subs	x8, x8, #0x1
100801940:     	str	x8, [x19]
100801944:     	b.ne	0x100801864 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x648>
100801948:     	ldr	x8, [x19, #0x8]
10080194c:     	ldr	x8, [x8, #0x30]
100801950:     	mov	x0, x19
100801954:     	blr	x8
100801958:     	b	0x100801864 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x648>
10080195c:     	ldr	x8, [x0, #0x8]
100801960:     	ldr	x8, [x8, #0x30]
100801964:     	blr	x8
100801968:     	ldr	x8, [x23]
10080196c:     	subs	x8, x8, #0x1
100801970:     	str	x8, [x23]
100801974:     	b.ne	0x1008016a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x48c>
100801978:     	b	0x100801698 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x47c>
10080197c:     	mov	x0, x24
100801980:     	bl	0x10249ee14 <_MAKE_ITERATOR>
100801984:     	ldr	x8, [x24]
100801988:     	subs	x8, x8, #0x1
10080198c:     	str	x8, [x24]
100801990:     	b.ne	0x1008019ac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x790>
100801994:     	ldr	x8, [x24, #0x8]
100801998:     	ldr	x8, [x8, #0x30]
10080199c:     	mov	x20, x0
1008019a0:     	mov	x0, x24
1008019a4:     	blr	x8
1008019a8:     	mov	x0, x20
1008019ac:     	cbz	x0, 0x1008023a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x118c>
1008019b0:     	str	xzr, [sp, #0x88]
1008019b4:     	mov	x27, #0x0               ; =0
1008019b8:     	mov	x26, #0x0               ; =0
1008019bc:     	mov	x20, #0x0               ; =0
1008019c0:     	mov	x12, #0x0               ; =0
1008019c4:     	stp	x0, xzr, [sp, #0xa0]
1008019c8:     	str	xzr, [sp, #0x78]
1008019cc:     	mov	w11, #0x0               ; =0
1008019d0:     	mov	x8, x25
1008019d4:     	mov	x9, x22
1008019d8:     	str	x22, [sp, #0xd8]
1008019dc:     	str	x8, [sp, #0x80]
1008019e0:     	ldr	x8, [x0, #0x8]
1008019e4:     	ldr	x8, [x8, #0xe0]
1008019e8:     	cbz	x8, 0x1008031b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1f9c>
1008019ec:     	mov	x25, x27
1008019f0:     	mov	x10, x20
1008019f4:     	mov	x20, x9
1008019f8:     	ldr	x27, [sp, #0x78]
1008019fc:     	stp	x20, x11, [sp, #0x90]
100801a00:     	str	x10, [sp, #0xc0]
100801a04:     	mov	x24, x26
100801a08:     	ldr	x19, [sp, #0x88]
100801a0c:     	ldr	x20, [sp, #0xa8]
100801a10:     	mov	x28, x19
100801a14:     	mov	x22, x12
100801a18:     	str	x20, [sp, #0xa8]
100801a1c:     	mov	x26, x27
100801a20:     	blr	x8
100801a24:     	cbz	x0, 0x100802304 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x10e8>
100801a28:     	mov	x19, x0
100801a2c:     	cbz	x28, 0x100801a50 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x834>
100801a30:     	ldr	x8, [x28]
100801a34:     	subs	x8, x8, #0x1
100801a38:     	str	x8, [x28]
100801a3c:     	b.ne	0x100801a50 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x834>
100801a40:     	ldr	x8, [x28, #0x8]
100801a44:     	ldr	x8, [x8, #0x30]
100801a48:     	mov	x0, x28
100801a4c:     	blr	x8
100801a50:     	mov	x0, x19
100801a54:     	bl	0x10249ef14 <_MAKE_UNPACK_ITERATOR>
100801a58:     	cbz	x0, 0x1008024f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x12d4>
100801a5c:     	mov	x28, x0
100801a60:     	ldr	x8, [x0, #0x8]
100801a64:     	ldr	x8, [x8, #0xe0]
100801a68:     	blr	x8
100801a6c:     	mov	x27, x0
100801a70:     	cbz	x0, 0x100802f20 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1d04>
100801a74:     	ldr	x8, [x28, #0x8]
100801a78:     	ldr	x8, [x8, #0xe0]
100801a7c:     	mov	x0, x28
100801a80:     	blr	x8
100801a84:     	cbz	x0, 0x100802f38 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1d1c>
100801a88:     	mov	x20, x0
100801a8c:     	sub	x1, x29, #0xa0
100801a90:     	mov	x0, x21
100801a94:     	mov	x2, x28
100801a98:     	bl	0x100800fec <_UNPACK_ITERATOR_CHECK>
100801a9c:     	tbz	w0, #0x0, 0x100802f50 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1d34>
100801aa0:     	ldr	x8, [x28]
100801aa4:     	subs	x8, x8, #0x1
100801aa8:     	str	x8, [x28]
100801aac:     	b.ne	0x100801ac0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x8a4>
100801ab0:     	ldr	x8, [x28, #0x8]
100801ab4:     	ldr	x8, [x8, #0x30]
100801ab8:     	mov	x0, x28
100801abc:     	blr	x8
100801ac0:     	ldr	x8, [x27]
100801ac4:     	add	x8, x8, #0x1
100801ac8:     	str	x8, [x27]
100801acc:     	cbz	x26, 0x100801af0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x8d4>
100801ad0:     	ldr	x8, [x26]
100801ad4:     	subs	x8, x8, #0x1
100801ad8:     	str	x8, [x26]
100801adc:     	b.ne	0x100801af0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x8d4>
100801ae0:     	ldr	x8, [x26, #0x8]
100801ae4:     	ldr	x8, [x8, #0x30]
100801ae8:     	mov	x0, x26
100801aec:     	blr	x8
100801af0:     	ldr	x8, [x27]
100801af4:     	subs	x8, x8, #0x1
100801af8:     	str	x8, [x27]
100801afc:     	mov	x28, x22
100801b00:     	b.ne	0x100801b14 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x8f8>
100801b04:     	ldr	x8, [x27, #0x8]
100801b08:     	ldr	x8, [x8, #0x30]
100801b0c:     	mov	x0, x27
100801b10:     	blr	x8
100801b14:     	ldr	x8, [x20]
100801b18:     	add	x8, x8, #0x1
100801b1c:     	str	x8, [x20]
100801b20:     	ldr	x0, [sp, #0xa8]
100801b24:     	cbz	x0, 0x100801b44 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x928>
100801b28:     	ldr	x8, [x0]
100801b2c:     	subs	x8, x8, #0x1
100801b30:     	str	x8, [x0]
100801b34:     	b.ne	0x100801b44 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x928>
100801b38:     	ldr	x8, [x0, #0x8]
100801b3c:     	ldr	x8, [x8, #0x30]
100801b40:     	blr	x8
100801b44:     	ldr	x8, [x20]
100801b48:     	subs	x8, x8, #0x1
100801b4c:     	str	x8, [x20]
100801b50:     	b.ne	0x100801b64 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x948>
100801b54:     	ldr	x8, [x20, #0x8]
100801b58:     	ldr	x8, [x8, #0x30]
100801b5c:     	mov	x0, x20
100801b60:     	blr	x8
100801b64:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100801b68:     	ldr	x2, [x8, #0x670]
100801b6c:     	mov	x0, x21
100801b70:     	mov	x1, x20
100801b74:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100801b78:     	cbz	x0, 0x100802480 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1264>
100801b7c:     	mov	x26, x0
100801b80:     	mov	w8, #0x113              ; =275
100801b84:     	str	w8, [x23, #0x28]
100801b88:     	mov	x0, x21
100801b8c:     	mov	x1, x26
100801b90:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100801b94:     	mov	x12, x0
100801b98:     	ldr	x8, [x26]
100801b9c:     	subs	x8, x8, #0x1
100801ba0:     	str	x8, [x26]
100801ba4:     	b.ne	0x100801bc0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x9a4>
100801ba8:     	ldr	x8, [x26, #0x8]
100801bac:     	ldr	x8, [x8, #0x30]
100801bb0:     	mov	x0, x26
100801bb4:     	mov	x26, x12
100801bb8:     	blr	x8
100801bbc:     	mov	x12, x26
100801bc0:     	cbz	x12, 0x100802480 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1264>
100801bc4:     	cbz	x28, 0x100801bf0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x9d4>
100801bc8:     	ldr	x8, [x28]
100801bcc:     	subs	x8, x8, #0x1
100801bd0:     	str	x8, [x28]
100801bd4:     	b.ne	0x100801bf0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x9d4>
100801bd8:     	ldr	x8, [x28, #0x8]
100801bdc:     	ldr	x8, [x8, #0x30]
100801be0:     	mov	x0, x28
100801be4:     	mov	x26, x12
100801be8:     	blr	x8
100801bec:     	mov	x12, x26
100801bf0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100801bf4:     	ldr	x8, [x8, #0x3a0]
100801bf8:     	cmp	x12, x8
100801bfc:     	b.eq	0x100801ca8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xa8c>
100801c00:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100801c04:     	ldr	x8, [x8, #0x380]
100801c08:     	cmp	x12, x8
100801c0c:     	b.eq	0x100801c94 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xa78>
100801c10:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100801c14:     	ldr	x8, [x8, #0x388]
100801c18:     	cmp	x12, x8
100801c1c:     	b.eq	0x100801c94 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xa78>
100801c20:     	ldr	x8, [x12, #0x8]
100801c24:     	ldr	x9, [x8, #0x60]
100801c28:     	cbz	x9, 0x100801c48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xa2c>
100801c2c:     	ldr	x9, [x9, #0x48]
100801c30:     	cbz	x9, 0x100801c48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xa2c>
100801c34:     	mov	x26, x12
100801c38:     	mov	x0, x12
100801c3c:     	blr	x9
100801c40:     	sxtw	x0, w0
100801c44:     	b	0x100801c84 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xa68>
100801c48:     	ldr	x9, [x8, #0x70]
100801c4c:     	cbz	x9, 0x100801c68 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xa4c>
100801c50:     	ldr	x9, [x9]
100801c54:     	cbz	x9, 0x100801c68 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xa4c>
100801c58:     	mov	x26, x12
100801c5c:     	mov	x0, x12
100801c60:     	blr	x9
100801c64:     	b	0x100801c84 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xa68>
100801c68:     	ldr	x8, [x8, #0x68]
100801c6c:     	cbz	x8, 0x100801ca8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xa8c>
100801c70:     	ldr	x8, [x8]
100801c74:     	cbz	x8, 0x100801ca8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xa8c>
100801c78:     	mov	x26, x12
100801c7c:     	mov	x0, x12
100801c80:     	blr	x8
100801c84:     	cmp	x0, #0x0
100801c88:     	mov	x12, x26
100801c8c:     	b.gt	0x100801ca8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xa8c>
100801c90:     	cbnz	x0, 0x10080258c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1370>
100801c94:     	ldr	x0, [sp, #0xa0]
100801c98:     	ldr	x8, [x0, #0x8]
100801c9c:     	ldr	x8, [x8, #0xe0]
100801ca0:     	cbnz	x8, 0x100801a10 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x7f4>
100801ca4:     	b	0x100803058 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1e3c>
100801ca8:     	str	x12, [sp, #0x70]
100801cac:     	str	x20, [sp, #0xa8]
100801cb0:     	str	x19, [sp, #0x88]
100801cb4:     	bl	0x100803594 <_module_var_accessor_backend$services$cli_providers$codex_cli_adapter$json>
100801cb8:     	cbz	x0, 0x100803474 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2258>
100801cbc:     	mov	x1, x0
100801cc0:     	mov	w8, #0x118              ; =280
100801cc4:     	str	w8, [x23, #0x28]
100801cc8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100801ccc:     	ldr	x2, [x8, #0x940]
100801cd0:     	mov	x0, x21
100801cd4:     	ldr	x3, [sp, #0x70]
100801cd8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100801cdc:     	cbz	x0, 0x100802940 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1724>
100801ce0:     	mov	x20, x0
100801ce4:     	ldr	x0, [sp, #0xc0]
100801ce8:     	cbz	x0, 0x100801d08 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xaec>
100801cec:     	ldr	x8, [x0]
100801cf0:     	subs	x8, x8, #0x1
100801cf4:     	str	x8, [x0]
100801cf8:     	b.ne	0x100801d08 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xaec>
100801cfc:     	ldr	x8, [x0, #0x8]
100801d00:     	ldr	x8, [x8, #0x30]
100801d04:     	blr	x8
100801d08:     	mov	x0, x20
100801d0c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100801d10:     	ldr	x1, [x1, #0x98]
100801d14:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100801d18:     	cbz	w0, 0x100802abc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x18a0>
100801d1c:     	mov	x19, x24
100801d20:     	cmn	w0, #0x1
100801d24:     	b.eq	0x100802a7c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1860>
100801d28:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100801d2c:     	add	x8, x8, #0xf78
100801d30:     	ldr	x2, [x8, #0x160]
100801d34:     	mov	x0, x21
100801d38:     	mov	x1, x20
100801d3c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100801d40:     	cbz	x0, 0x1008028d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x16bc>
100801d44:     	mov	x24, x0
100801d48:     	mov	w8, #0x122              ; =290
100801d4c:     	str	w8, [x23, #0x28]
100801d50:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100801d54:     	ldr	x2, [x8, #0x960]
100801d58:     	mov	x0, x21
100801d5c:     	mov	x1, x24
100801d60:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100801d64:     	mov	x26, x0
100801d68:     	ldr	x8, [x24]
100801d6c:     	subs	x8, x8, #0x1
100801d70:     	str	x8, [x24]
100801d74:     	b.ne	0x100801d88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xb6c>
100801d78:     	ldr	x8, [x24, #0x8]
100801d7c:     	ldr	x8, [x8, #0x30]
100801d80:     	mov	x0, x24
100801d84:     	blr	x8
100801d88:     	cbz	x26, 0x1008028d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x16bc>
100801d8c:     	cbz	x19, 0x100801db0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xb94>
100801d90:     	mov	x0, x19
100801d94:     	ldr	x8, [x19]
100801d98:     	subs	x8, x8, #0x1
100801d9c:     	str	x8, [x19]
100801da0:     	b.ne	0x100801db0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xb94>
100801da4:     	ldr	x8, [x0, #0x8]
100801da8:     	ldr	x8, [x8, #0x30]
100801dac:     	blr	x8
100801db0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100801db4:     	ldr	x1, [x8, #0x968]
100801db8:     	mov	x0, x26
100801dbc:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100801dc0:     	cmp	w0, #0x1
100801dc4:     	b.eq	0x100802bf0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x19d4>
100801dc8:     	cmn	w0, #0x1
100801dcc:     	b.eq	0x100802ba8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x198c>
100801dd0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100801dd4:     	ldr	x1, [x8, #0x978]
100801dd8:     	mov	x0, x26
100801ddc:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100801de0:     	cmp	w0, #0x1
100801de4:     	b.ne	0x100801e38 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xc1c>
100801de8:     	ldr	x8, [x20]
100801dec:     	add	x8, x8, #0x1
100801df0:     	str	x8, [x20]
100801df4:     	ldr	x0, [sp, #0x90]
100801df8:     	ldr	x8, [x0]
100801dfc:     	subs	x8, x8, #0x1
100801e00:     	str	x8, [x0]
100801e04:     	ldr	x12, [sp, #0x70]
100801e08:     	b.ne	0x100801e1c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xc00>
100801e0c:     	ldr	x8, [x0, #0x8]
100801e10:     	ldr	x8, [x8, #0x30]
100801e14:     	blr	x8
100801e18:     	ldr	x12, [sp, #0x70]
100801e1c:     	ldr	x0, [sp, #0xa0]
100801e20:     	ldr	x8, [x0, #0x8]
100801e24:     	ldr	x8, [x8, #0xe0]
100801e28:     	mov	w11, #0x1               ; =1
100801e2c:     	mov	x10, x20
100801e30:     	cbnz	x8, 0x1008019fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x7e0>
100801e34:     	b	0x1008031ac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1f90>
100801e38:     	mov	x22, x23
100801e3c:     	str	x27, [sp, #0x78]
100801e40:     	ldr	x19, [sp, #0xa0]
100801e44:     	cmn	w0, #0x1
100801e48:     	b.eq	0x100802c84 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1a68>
100801e4c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100801e50:     	add	x8, x8, #0xf78
100801e54:     	ldr	x2, [x8, #0x160]
100801e58:     	ldr	x0, [sp, #0xd0]
100801e5c:     	mov	x1, x20
100801e60:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100801e64:     	cbz	x0, 0x10080344c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2230>
100801e68:     	mov	x24, x0
100801e6c:     	mov	w8, #0x12a              ; =298
100801e70:     	str	w8, [x22, #0x28]
100801e74:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100801e78:     	ldr	x2, [x8, #0x980]
100801e7c:     	ldr	x0, [sp, #0xd0]
100801e80:     	mov	x1, x24
100801e84:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100801e88:     	mov	x27, x0
100801e8c:     	ldr	x8, [x24]
100801e90:     	subs	x8, x8, #0x1
100801e94:     	str	x8, [x24]
100801e98:     	b.ne	0x100801eac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xc90>
100801e9c:     	ldr	x8, [x24, #0x8]
100801ea0:     	ldr	x8, [x8, #0x30]
100801ea4:     	mov	x0, x24
100801ea8:     	blr	x8
100801eac:     	cbz	x27, 0x10080344c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2230>
100801eb0:     	cbz	x25, 0x100801ed4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xcb8>
100801eb4:     	ldr	x8, [x25]
100801eb8:     	subs	x8, x8, #0x1
100801ebc:     	str	x8, [x25]
100801ec0:     	b.ne	0x100801ed4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xcb8>
100801ec4:     	mov	x0, x25
100801ec8:     	ldr	x8, [x25, #0x8]
100801ecc:     	ldr	x8, [x8, #0x30]
100801ed0:     	blr	x8
100801ed4:     	mov	x0, x27
100801ed8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100801edc:     	ldr	x1, [x1, #0x98]
100801ee0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100801ee4:     	cbz	w0, 0x100801ff0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xdd4>
100801ee8:     	cmn	w0, #0x1
100801eec:     	b.eq	0x100803324 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2108>
100801ef0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100801ef4:     	add	x8, x8, #0xf78
100801ef8:     	ldr	x2, [x8, #0x160]
100801efc:     	ldr	x0, [sp, #0xd0]
100801f00:     	mov	x1, x27
100801f04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100801f08:     	cbz	x0, 0x100803324 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2108>
100801f0c:     	mov	x28, x0
100801f10:     	mov	w8, #0x12b              ; =299
100801f14:     	str	w8, [x22, #0x28]
100801f18:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100801f1c:     	ldr	x2, [x8, #0x960]
100801f20:     	ldr	x0, [sp, #0xd0]
100801f24:     	mov	x1, x28
100801f28:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100801f2c:     	mov	x24, x0
100801f30:     	ldr	x8, [x28]
100801f34:     	subs	x8, x8, #0x1
100801f38:     	str	x8, [x28]
100801f3c:     	b.ne	0x100801f50 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xd34>
100801f40:     	ldr	x8, [x28, #0x8]
100801f44:     	ldr	x8, [x8, #0x30]
100801f48:     	mov	x0, x28
100801f4c:     	blr	x8
100801f50:     	cbz	x24, 0x100803324 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2108>
100801f54:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100801f58:     	ldr	x1, [x8, #0x978]
100801f5c:     	mov	x0, x24
100801f60:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100801f64:     	mov	x28, x0
100801f68:     	ldr	x8, [x24]
100801f6c:     	subs	x8, x8, #0x1
100801f70:     	str	x8, [x24]
100801f74:     	b.ne	0x100801f88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xd6c>
100801f78:     	ldr	x8, [x24, #0x8]
100801f7c:     	ldr	x8, [x8, #0x30]
100801f80:     	mov	x0, x24
100801f84:     	blr	x8
100801f88:     	cmp	w28, #0x1
100801f8c:     	b.ne	0x100801fe8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xdcc>
100801f90:     	ldr	x8, [x20]
100801f94:     	add	x8, x8, #0x1
100801f98:     	str	x8, [x20]
100801f9c:     	ldr	x9, [sp, #0x90]
100801fa0:     	ldr	x8, [x9]
100801fa4:     	subs	x8, x8, #0x1
100801fa8:     	str	x8, [x9]
100801fac:     	b.ne	0x100801fc0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xda4>
100801fb0:     	ldr	x0, [sp, #0x90]
100801fb4:     	ldr	x8, [x0, #0x8]
100801fb8:     	ldr	x8, [x8, #0x30]
100801fbc:     	blr	x8
100801fc0:     	mov	x0, x19
100801fc4:     	ldr	x8, [x19, #0x8]
100801fc8:     	ldr	x8, [x8, #0xe0]
100801fcc:     	mov	w11, #0x1               ; =1
100801fd0:     	mov	x9, x20
100801fd4:     	ldr	x12, [sp, #0x70]
100801fd8:     	ldr	x21, [sp, #0xd0]
100801fdc:     	mov	x23, x22
100801fe0:     	cbnz	x8, 0x1008019ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x7d0>
100801fe4:     	b	0x1008031b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1f9c>
100801fe8:     	cmn	w28, #0x1
100801fec:     	b.eq	0x100803324 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2108>
100801ff0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100801ff4:     	ldr	x1, [x8, #0x988]
100801ff8:     	mov	x0, x26
100801ffc:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100802000:     	cmp	w0, #0x1
100802004:     	b.eq	0x10080205c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xe40>
100802008:     	mov	x24, x0
10080200c:     	cmn	w0, #0x1
100802010:     	b.eq	0x1008034b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2298>
100802014:     	cmp	w24, #0x1
100802018:     	b.ne	0x100802124 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xf08>
10080201c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100802020:     	ldr	x2, [x8, #0x9a0]
100802024:     	ldr	x0, [sp, #0xd0]
100802028:     	mov	x1, x27
10080202c:     	bl	0x10080391c <_LOOKUP_SUBSCRIPT>
100802030:     	cbz	x0, 0x1008034f4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x22d8>
100802034:     	mov	x24, x0
100802038:     	ldr	x8, [sp, #0xd8]
10080203c:     	cbz	x8, 0x100802194 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xf78>
100802040:     	ldr	x0, [sp, #0xd8]
100802044:     	ldr	x8, [x0]
100802048:     	subs	x8, x8, #0x1
10080204c:     	str	x8, [x0]
100802050:     	str	x24, [sp, #0xd8]
100802054:     	b.ne	0x100802254 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1038>
100802058:     	b	0x100802188 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xf6c>
10080205c:     	mov	x0, x27
100802060:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100802064:     	ldr	x1, [x1, #0x98]
100802068:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10080206c:     	cbz	w0, 0x100802124 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xf08>
100802070:     	cmn	w0, #0x1
100802074:     	b.eq	0x100803560 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2344>
100802078:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080207c:     	add	x8, x8, #0xf78
100802080:     	ldr	x2, [x8, #0x160]
100802084:     	ldr	x0, [sp, #0xd0]
100802088:     	mov	x1, x27
10080208c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100802090:     	cbz	x0, 0x100803490 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2274>
100802094:     	mov	x24, x0
100802098:     	mov	w8, #0x132              ; =306
10080209c:     	str	w8, [x22, #0x28]
1008020a0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008020a4:     	ldr	x2, [x8, #0x960]
1008020a8:     	ldr	x0, [sp, #0xd0]
1008020ac:     	mov	x1, x24
1008020b0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1008020b4:     	mov	x28, x0
1008020b8:     	ldr	x8, [x24]
1008020bc:     	subs	x8, x8, #0x1
1008020c0:     	str	x8, [x24]
1008020c4:     	b.ne	0x1008020d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xebc>
1008020c8:     	ldr	x8, [x24, #0x8]
1008020cc:     	ldr	x8, [x8, #0x30]
1008020d0:     	mov	x0, x24
1008020d4:     	blr	x8
1008020d8:     	cbz	x28, 0x100803490 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2274>
1008020dc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008020e0:     	ldr	x1, [x8, #0x990]
1008020e4:     	mov	x0, x28
1008020e8:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
1008020ec:     	mov	x24, x0
1008020f0:     	ldr	x8, [x28]
1008020f4:     	subs	x8, x8, #0x1
1008020f8:     	str	x8, [x28]
1008020fc:     	b.ne	0x100802110 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xef4>
100802100:     	ldr	x8, [x28, #0x8]
100802104:     	ldr	x8, [x8, #0x30]
100802108:     	mov	x0, x28
10080210c:     	blr	x8
100802110:     	cmp	w24, #0x1
100802114:     	b.eq	0x10080219c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xf80>
100802118:     	cmn	w24, #0x1
10080211c:     	b.ne	0x100802014 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xdf8>
100802120:     	b	0x100803490 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2274>
100802124:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100802128:     	ldr	x1, [x8, #0x9a8]
10080212c:     	mov	x0, x26
100802130:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100802134:     	cmp	w0, #0x1
100802138:     	b.eq	0x100802148 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xf2c>
10080213c:     	cmn	w0, #0x1
100802140:     	b.ne	0x100802254 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1038>
100802144:     	b	0x10080353c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2320>
100802148:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080214c:     	ldr	x9, [x9, #0x3a0]
100802150:     	ldr	x8, [x9]
100802154:     	add	x8, x8, #0x1
100802158:     	str	x8, [x9]
10080215c:     	ldr	x8, [sp, #0x80]
100802160:     	cbz	x8, 0x100802248 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x102c>
100802164:     	ldr	x0, [sp, #0x80]
100802168:     	ldr	x8, [x0]
10080216c:     	ldr	x24, [sp, #0xd8]
100802170:     	subs	x8, x8, #0x1
100802174:     	str	x8, [x0]
100802178:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080217c:     	ldr	x8, [x8, #0x3a0]
100802180:     	str	x8, [sp, #0x80]
100802184:     	b.ne	0x100802254 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1038>
100802188:     	ldr	x8, [x0, #0x8]
10080218c:     	ldr	x8, [x8, #0x30]
100802190:     	blr	x8
100802194:     	str	x24, [sp, #0xd8]
100802198:     	b	0x100802254 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1038>
10080219c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008021a0:     	add	x8, x8, #0xf78
1008021a4:     	ldr	x2, [x8, #0x160]
1008021a8:     	ldr	x0, [sp, #0xd0]
1008021ac:     	mov	x1, x27
1008021b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008021b4:     	cbz	x0, 0x100803518 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x22fc>
1008021b8:     	mov	x28, x0
1008021bc:     	mov	w8, #0x133              ; =307
1008021c0:     	str	w8, [x22, #0x28]
1008021c4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008021c8:     	ldr	x2, [x8, #0x998]
1008021cc:     	ldr	x0, [sp, #0xd0]
1008021d0:     	mov	x1, x28
1008021d4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1008021d8:     	mov	x24, x0
1008021dc:     	ldr	x8, [x28]
1008021e0:     	subs	x8, x8, #0x1
1008021e4:     	str	x8, [x28]
1008021e8:     	b.ne	0x1008021fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xfe0>
1008021ec:     	ldr	x8, [x28, #0x8]
1008021f0:     	ldr	x8, [x8, #0x30]
1008021f4:     	mov	x0, x28
1008021f8:     	blr	x8
1008021fc:     	cbz	x24, 0x100803518 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x22fc>
100802200:     	mov	x0, x24
100802204:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100802208:     	ldr	x1, [x1, #0x2c0]
10080220c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100802210:     	mov	x28, x0
100802214:     	ldr	x8, [x24]
100802218:     	subs	x8, x8, #0x1
10080221c:     	str	x8, [x24]
100802220:     	b.ne	0x100802234 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1018>
100802224:     	ldr	x8, [x24, #0x8]
100802228:     	ldr	x8, [x8, #0x30]
10080222c:     	mov	x0, x24
100802230:     	blr	x8
100802234:     	cmn	w28, #0x1
100802238:     	b.eq	0x100803518 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x22fc>
10080223c:     	cmp	w28, #0x0
100802240:     	cset	w24, ne
100802244:     	b	0x100802014 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0xdf8>
100802248:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080224c:     	ldr	x8, [x8, #0x3a0]
100802250:     	str	x8, [sp, #0x80]
100802254:     	ldr	x8, [sp, #0xd0]
100802258:     	ldr	x24, [x8, #0x10]
10080225c:     	ldr	x8, [x24, #0x28]
100802260:     	add	x8, x8, #0x160
100802264:     	ldar	w8, [x8]
100802268:     	cbnz	w8, 0x100802278 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x105c>
10080226c:     	add	x8, x24, #0x78
100802270:     	ldar	w8, [x8]
100802274:     	cbz	w8, 0x10080228c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1070>
100802278:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10080227c:     	tbz	w0, #0x1f, 0x10080228c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1070>
100802280:     	ldr	x8, [sp, #0xd0]
100802284:     	ldur	x8, [x8, #0x60]
100802288:     	cbnz	x8, 0x1008022d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x10bc>
10080228c:     	add	x8, x24, #0x68
100802290:     	ldar	w8, [x8]
100802294:     	cbz	w8, 0x1008022a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1088>
100802298:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10080229c:     	ldr	x0, [sp, #0xd0]
1008022a0:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1008022a4:     	ldr	x21, [sp, #0xd0]
1008022a8:     	ldr	x1, [x21, #0x90]
1008022ac:     	mov	w11, #0x1               ; =1
1008022b0:     	ldr	x8, [sp, #0x80]
1008022b4:     	ldr	x9, [sp, #0x90]
1008022b8:     	mov	x0, x19
1008022bc:     	ldr	x12, [sp, #0x70]
1008022c0:     	mov	x23, x22
1008022c4:     	cbz	x1, 0x1008019dc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x7c0>
1008022c8:     	str	xzr, [x21, #0x90]
1008022cc:     	mov	x0, x21
1008022d0:     	bl	0x1007fa878 <_SET_CURRENT_EXCEPTION_TYPE0>
1008022d4:     	ldr	x8, [x21, #0x60]
1008022d8:     	stur	x8, [x29, #-0xa0]
1008022dc:     	ldr	x8, [sp, #0xd0]
1008022e0:     	ldur	q0, [x8, #0x68]
1008022e4:     	stur	q0, [x29, #-0x98]
1008022e8:     	mov	w12, #0x1               ; =1
1008022ec:     	mov	w1, #0x112              ; =274
1008022f0:     	mov	x25, x27
1008022f4:     	mov	x24, x26
1008022f8:     	stp	xzr, xzr, [x8, #0x60]
1008022fc:     	stur	xzr, [x8, #0x70]
100802300:     	b	0x100802cac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1a90>
100802304:     	mov	x19, x28
100802308:     	mov	x28, x22
10080230c:     	mov	x0, x21
100802310:     	bl	0x1007fa400 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100802314:     	tbz	w0, #0x0, 0x1008031f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1fd4>
100802318:     	cbz	x19, 0x10080233c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1120>
10080231c:     	ldr	x8, [x19]
100802320:     	subs	x8, x8, #0x1
100802324:     	str	x8, [x19]
100802328:     	b.ne	0x10080233c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1120>
10080232c:     	ldr	x8, [x19, #0x8]
100802330:     	ldr	x8, [x8, #0x30]
100802334:     	mov	x0, x19
100802338:     	blr	x8
10080233c:     	ldr	x0, [sp, #0xa0]
100802340:     	ldr	x8, [x0]
100802344:     	subs	x8, x8, #0x1
100802348:     	str	x8, [x0]
10080234c:     	b.ne	0x10080235c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1140>
100802350:     	ldr	x8, [x0, #0x8]
100802354:     	ldr	x8, [x8, #0x30]
100802358:     	blr	x8
10080235c:     	ldr	x8, [sp, #0x98]
100802360:     	cmp	w8, #0x0
100802364:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100802368:     	ldr	x8, [x8, #0x380]
10080236c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100802370:     	ldr	x9, [x9, #0x3a0]
100802374:     	csel	x0, x8, x9, eq
100802378:     	bl	0x1007f8bb4 <_CHECK_IF_TRUE>
10080237c:     	cbz	w0, 0x1008023e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x11c4>
100802380:     	cmn	w0, #0x1
100802384:     	b.ne	0x100802434 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1218>
100802388:     	ldr	q0, [x21, #0x60]
10080238c:     	stur	q0, [x29, #-0xa0]
100802390:     	ldr	x8, [x21, #0x70]
100802394:     	stur	x8, [x29, #-0x90]
100802398:     	stp	xzr, xzr, [x21, #0x68]
10080239c:     	stur	xzr, [x21, #0x60]
1008023a0:     	mov	w1, #0x139              ; =313
1008023a4:     	b	0x100802418 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x11fc>
1008023a8:     	mov	x25, #0x0               ; =0
1008023ac:     	mov	x24, #0x0               ; =0
1008023b0:     	mov	x11, #0x0               ; =0
1008023b4:     	mov	x28, #0x0               ; =0
1008023b8:     	mov	x13, #0x0               ; =0
1008023bc:     	mov	x14, #0x0               ; =0
1008023c0:     	mov	w12, #0x0               ; =0
1008023c4:     	ldr	q0, [x21, #0x60]
1008023c8:     	stur	q0, [x29, #-0xa0]
1008023cc:     	ldr	x8, [x21, #0x70]
1008023d0:     	stur	x8, [x29, #-0x90]
1008023d4:     	stp	xzr, xzr, [x21, #0x68]
1008023d8:     	stur	xzr, [x21, #0x60]
1008023dc:     	b	0x1008014cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2b0>
1008023e0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008023e4:     	ldr	x2, [x8, #0x9b8]
1008023e8:     	mov	w8, #0x13a              ; =314
1008023ec:     	str	w8, [x23, #0x28]
1008023f0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008023f4:     	ldr	x8, [x8, #0x1e8]
1008023f8:     	ldr	x1, [x8]
1008023fc:     	mov	x0, x21
100802400:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100802404:     	stur	x0, [x29, #-0xa0]
100802408:     	sub	x1, x29, #0xa0
10080240c:     	mov	x0, x21
100802410:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100802414:     	mov	w1, #0x13a              ; =314
100802418:     	ldr	x9, [sp, #0x80]
10080241c:     	ldr	x10, [sp, #0x90]
100802420:     	ldr	x11, [sp, #0xc0]
100802424:     	ldr	x12, [sp, #0x98]
100802428:     	ldr	x13, [sp, #0xa8]
10080242c:     	mov	x14, x26
100802430:     	b	0x1008014e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2c8>
100802434:     	ldr	x8, [sp, #0x90]
100802438:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080243c:     	ldr	x9, [x9, #0x388]
100802440:     	cmp	x8, x9
100802444:     	ldr	x22, [sp, #0xb8]
100802448:     	ldr	x0, [sp, #0x80]
10080244c:     	b.eq	0x1008024b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x129c>
100802450:     	cbz	x0, 0x100802530 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1314>
100802454:     	bl	0x1007f8bb4 <_CHECK_IF_TRUE>
100802458:     	cbz	w0, 0x10080262c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1410>
10080245c:     	cmn	w0, #0x1
100802460:     	b.ne	0x100802614 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x13f8>
100802464:     	ldr	q0, [x21, #0x60]
100802468:     	stur	q0, [x29, #-0xa0]
10080246c:     	ldr	x8, [x21, #0x70]
100802470:     	stur	x8, [x29, #-0x90]
100802474:     	stp	xzr, xzr, [x21, #0x68]
100802478:     	stur	xzr, [x21, #0x60]
10080247c:     	b	0x100802834 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1618>
100802480:     	ldr	q0, [x21, #0x60]
100802484:     	stur	q0, [x29, #-0xa0]
100802488:     	ldr	x8, [x21, #0x70]
10080248c:     	stur	x8, [x29, #-0x90]
100802490:     	stp	xzr, xzr, [x21, #0x68]
100802494:     	stur	xzr, [x21, #0x60]
100802498:     	mov	w1, #0x113              ; =275
10080249c:     	mov	x13, x20
1008024a0:     	mov	x14, x27
1008024a4:     	ldr	x9, [sp, #0x80]
1008024a8:     	ldp	x10, x12, [sp, #0x90]
1008024ac:     	ldr	x11, [sp, #0xc0]
1008024b0:     	ldr	x0, [sp, #0xa0]
1008024b4:     	b	0x10080303c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1e20>
1008024b8:     	cbz	x0, 0x1008025b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1394>
1008024bc:     	ldr	x0, [sp, #0x80]
1008024c0:     	bl	0x1007f8bb4 <_CHECK_IF_TRUE>
1008024c4:     	cbz	w0, 0x1008026f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x14d4>
1008024c8:     	cmn	w0, #0x1
1008024cc:     	b.ne	0x10080272c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1510>
1008024d0:     	ldr	q0, [x21, #0x60]
1008024d4:     	stur	q0, [x29, #-0xa0]
1008024d8:     	ldr	x8, [x21, #0x70]
1008024dc:     	stur	x8, [x29, #-0x90]
1008024e0:     	stp	xzr, xzr, [x21, #0x68]
1008024e4:     	stur	xzr, [x21, #0x60]
1008024e8:     	mov	w1, #0x13d              ; =317
1008024ec:     	b	0x100802418 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x11fc>
1008024f0:     	ldr	q0, [x21, #0x60]
1008024f4:     	stur	q0, [x29, #-0xa0]
1008024f8:     	ldr	x8, [x21, #0x70]
1008024fc:     	stur	x8, [x29, #-0x90]
100802500:     	stp	xzr, xzr, [x21, #0x68]
100802504:     	stur	xzr, [x21, #0x60]
100802508:     	stur	x8, [x29, #-0xb0]
10080250c:     	ldur	q0, [x29, #-0xa0]
100802510:     	stur	q0, [x29, #-0xc0]
100802514:     	ldr	x9, [sp, #0x80]
100802518:     	ldp	x10, x12, [sp, #0x90]
10080251c:     	ldr	x11, [sp, #0xc0]
100802520:     	mov	x28, x22
100802524:     	ldp	x0, x13, [sp, #0xa0]
100802528:     	mov	x14, x26
10080252c:     	b	0x100803028 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1e0c>
100802530:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100802534:     	ldr	x2, [x8, #0x9c8]
100802538:     	sub	x1, x29, #0xa0
10080253c:     	mov	x0, x21
100802540:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100802544:     	ldur	x8, [x29, #-0xa0]
100802548:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080254c:     	ldr	x9, [x9, #0x388]
100802550:     	cmp	x8, x9
100802554:     	b.eq	0x100802574 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1358>
100802558:     	cbz	x8, 0x100802574 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1358>
10080255c:     	sub	x8, x29, #0xa0
100802560:     	sub	x1, x29, #0xa0
100802564:     	orr	x2, x8, #0x8
100802568:     	add	x3, x8, #0x10
10080256c:     	mov	x0, x21
100802570:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100802574:     	ldur	x1, [x29, #-0x98]
100802578:     	ldr	x0, [x21, #0x140]
10080257c:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
100802580:     	mov	x9, #0x0                ; =0
100802584:     	mov	w1, #0x13b              ; =315
100802588:     	b	0x10080241c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1200>
10080258c:     	ldr	q0, [x21, #0x60]
100802590:     	stur	q0, [x29, #-0xa0]
100802594:     	ldr	x8, [x21, #0x70]
100802598:     	stur	x8, [x29, #-0x90]
10080259c:     	stp	xzr, xzr, [x21, #0x68]
1008025a0:     	stur	xzr, [x21, #0x60]
1008025a4:     	mov	w1, #0x114              ; =276
1008025a8:     	mov	x28, x12
1008025ac:     	b	0x10080249c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1280>
1008025b0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008025b4:     	ldr	x2, [x8, #0x9c8]
1008025b8:     	sub	x1, x29, #0xa0
1008025bc:     	mov	x0, x21
1008025c0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1008025c4:     	ldur	x8, [x29, #-0xa0]
1008025c8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008025cc:     	ldr	x9, [x9, #0x388]
1008025d0:     	cmp	x8, x9
1008025d4:     	b.eq	0x1008025f4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x13d8>
1008025d8:     	cbz	x8, 0x1008025f4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x13d8>
1008025dc:     	sub	x8, x29, #0xa0
1008025e0:     	sub	x1, x29, #0xa0
1008025e4:     	orr	x2, x8, #0x8
1008025e8:     	add	x3, x8, #0x10
1008025ec:     	mov	x0, x21
1008025f0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008025f4:     	ldur	x1, [x29, #-0x98]
1008025f8:     	ldr	x0, [x21, #0x140]
1008025fc:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
100802600:     	mov	x9, #0x0                ; =0
100802604:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100802608:     	ldr	x10, [x10, #0x388]
10080260c:     	mov	w1, #0x13d              ; =317
100802610:     	b	0x100802420 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1204>
100802614:     	ldr	x8, [sp, #0xd8]
100802618:     	cbz	x8, 0x1008027e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x15c4>
10080261c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100802620:     	ldr	x9, [x9, #0x388]
100802624:     	cmp	x8, x9
100802628:     	b.ne	0x1008024bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x12a0>
10080262c:     	mov	x19, x28
100802630:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100802634:     	ldr	x2, [x8, #0x970]
100802638:     	mov	x0, x21
10080263c:     	mov	x1, x22
100802640:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100802644:     	cbz	x0, 0x1008027b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1594>
100802648:     	mov	x28, x0
10080264c:     	mov	w8, #0x13c              ; =316
100802650:     	mov	x20, x23
100802654:     	str	w8, [x23, #0x28]
100802658:     	mov	x0, x21
10080265c:     	mov	x1, x28
100802660:     	ldr	x2, [sp, #0x90]
100802664:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100802668:     	mov	x21, x0
10080266c:     	ldr	x8, [x28]
100802670:     	subs	x8, x8, #0x1
100802674:     	str	x8, [x28]
100802678:     	b.ne	0x10080268c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1470>
10080267c:     	ldr	x8, [x28, #0x8]
100802680:     	ldr	x8, [x8, #0x30]
100802684:     	mov	x0, x28
100802688:     	blr	x8
10080268c:     	cbz	x21, 0x10080283c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1620>
100802690:     	mov	w8, #0x13c              ; =316
100802694:     	mov	x23, x20
100802698:     	str	w8, [x20, #0x28]
10080269c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008026a0:     	ldr	x8, [x8, #0x1e8]
1008026a4:     	ldr	x1, [x8]
1008026a8:     	ldr	x20, [sp, #0xd0]
1008026ac:     	mov	x0, x20
1008026b0:     	mov	x2, x21
1008026b4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1008026b8:     	mov	x28, x0
1008026bc:     	ldr	x8, [x21]
1008026c0:     	subs	x8, x8, #0x1
1008026c4:     	str	x8, [x21]
1008026c8:     	b.ne	0x1008026dc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x14c0>
1008026cc:     	ldr	x8, [x21, #0x8]
1008026d0:     	ldr	x8, [x8, #0x30]
1008026d4:     	mov	x0, x21
1008026d8:     	blr	x8
1008026dc:     	stur	x28, [x29, #-0xa0]
1008026e0:     	sub	x1, x29, #0xa0
1008026e4:     	mov	x0, x20
1008026e8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1008026ec:     	b	0x1008027c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x15ac>
1008026f0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008026f4:     	ldr	x2, [x8, #0x9d8]
1008026f8:     	mov	w8, #0x13e              ; =318
1008026fc:     	str	w8, [x23, #0x28]
100802700:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100802704:     	ldr	x8, [x8, #0x1e8]
100802708:     	ldr	x1, [x8]
10080270c:     	mov	x0, x21
100802710:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100802714:     	stur	x0, [x29, #-0xa0]
100802718:     	sub	x1, x29, #0xa0
10080271c:     	mov	x0, x21
100802720:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100802724:     	mov	w1, #0x13e              ; =318
100802728:     	b	0x100802418 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x11fc>
10080272c:     	ldr	x8, [sp, #0xd8]
100802730:     	cbz	x8, 0x10080287c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1660>
100802734:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100802738:     	ldr	x9, [x9, #0x388]
10080273c:     	cmp	x8, x9
100802740:     	b.eq	0x1008028f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x16dc>
100802744:     	ldr	x22, [sp, #0xd8]
100802748:     	ldr	x8, [x22]
10080274c:     	add	x8, x8, #0x1
100802750:     	str	x8, [x22]
100802754:     	ldr	x0, [x21, #0x38]
100802758:     	bl	0x1007f76b4 <_popFrameStack>
10080275c:     	ldr	x8, [x22]
100802760:     	subs	x8, x8, #0x1
100802764:     	str	x8, [x22]
100802768:     	b.eq	0x100802ccc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1ab0>
10080276c:     	ldr	x9, [sp, #0x90]
100802770:     	ldr	x8, [x9]
100802774:     	subs	x8, x8, #0x1
100802778:     	str	x8, [x9]
10080277c:     	b.eq	0x100802cf0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1ad4>
100802780:     	ldr	x9, [sp, #0xb0]
100802784:     	ldr	x8, [x9]
100802788:     	subs	x8, x8, #0x1
10080278c:     	str	x8, [x9]
100802790:     	b.eq	0x100802d14 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1af8>
100802794:     	ldr	x9, [sp, #0x80]
100802798:     	ldr	x8, [x9]
10080279c:     	subs	x8, x8, #0x1
1008027a0:     	str	x8, [x9]
1008027a4:     	b.eq	0x100802d38 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1b1c>
1008027a8:     	cbnz	x26, 0x100802d4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1b30>
1008027ac:     	b	0x100802d6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1b50>
1008027b0:     	ldr	q0, [x21, #0x60]
1008027b4:     	stur	q0, [x29, #-0xa0]
1008027b8:     	ldr	x8, [x21, #0x70]
1008027bc:     	stur	x8, [x29, #-0x90]
1008027c0:     	stp	xzr, xzr, [x21, #0x68]
1008027c4:     	stur	xzr, [x21, #0x60]
1008027c8:     	mov	w1, #0x13c              ; =316
1008027cc:     	ldr	x9, [sp, #0x80]
1008027d0:     	ldp	x10, x12, [sp, #0x90]
1008027d4:     	ldr	x11, [sp, #0xc0]
1008027d8:     	mov	x28, x19
1008027dc:     	b	0x100802428 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x120c>
1008027e0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008027e4:     	ldr	x2, [x8, #0x9d0]
1008027e8:     	sub	x1, x29, #0xa0
1008027ec:     	mov	x0, x21
1008027f0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1008027f4:     	ldur	x8, [x29, #-0xa0]
1008027f8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008027fc:     	ldr	x9, [x9, #0x388]
100802800:     	cmp	x8, x9
100802804:     	b.eq	0x100802824 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1608>
100802808:     	cbz	x8, 0x100802824 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1608>
10080280c:     	sub	x8, x29, #0xa0
100802810:     	sub	x1, x29, #0xa0
100802814:     	orr	x2, x8, #0x8
100802818:     	add	x3, x8, #0x10
10080281c:     	mov	x0, x21
100802820:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100802824:     	ldur	x1, [x29, #-0x98]
100802828:     	ldr	x0, [x21, #0x140]
10080282c:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
100802830:     	str	xzr, [sp, #0xd8]
100802834:     	mov	w1, #0x13b              ; =315
100802838:     	b	0x100802418 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x11fc>
10080283c:     	ldr	x9, [sp, #0xd0]
100802840:     	ldr	q0, [x9, #0x60]
100802844:     	stur	q0, [x29, #-0xa0]
100802848:     	ldr	x8, [x9, #0x70]
10080284c:     	stur	x8, [x29, #-0x90]
100802850:     	stp	xzr, xzr, [x9, #0x68]
100802854:     	stur	xzr, [x9, #0x60]
100802858:     	mov	w1, #0x13c              ; =316
10080285c:     	ldr	x9, [sp, #0x80]
100802860:     	ldp	x10, x12, [sp, #0x90]
100802864:     	ldr	x11, [sp, #0xc0]
100802868:     	mov	x28, x19
10080286c:     	ldr	x13, [sp, #0xa8]
100802870:     	mov	x14, x26
100802874:     	mov	x23, x20
100802878:     	b	0x1008014e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2c8>
10080287c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100802880:     	ldr	x2, [x8, #0x9d0]
100802884:     	sub	x1, x29, #0xa0
100802888:     	mov	x0, x21
10080288c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100802890:     	ldur	x8, [x29, #-0xa0]
100802894:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100802898:     	ldr	x9, [x9, #0x388]
10080289c:     	cmp	x8, x9
1008028a0:     	b.eq	0x1008028c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x16a4>
1008028a4:     	cbz	x8, 0x1008028c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x16a4>
1008028a8:     	sub	x8, x29, #0xa0
1008028ac:     	sub	x1, x29, #0xa0
1008028b0:     	orr	x2, x8, #0x8
1008028b4:     	add	x3, x8, #0x10
1008028b8:     	mov	x0, x21
1008028bc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1008028c0:     	ldur	x1, [x29, #-0x98]
1008028c4:     	ldr	x0, [x21, #0x140]
1008028c8:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
1008028cc:     	str	xzr, [sp, #0xd8]
1008028d0:     	mov	w1, #0x13f              ; =319
1008028d4:     	b	0x100802418 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x11fc>
1008028d8:     	ldr	q0, [x21, #0x60]
1008028dc:     	stur	q0, [x29, #-0xa0]
1008028e0:     	ldr	x8, [x21, #0x70]
1008028e4:     	stur	x8, [x29, #-0x90]
1008028e8:     	stur	xzr, [x21, #0x70]
1008028ec:     	mov	w12, #0x1               ; =1
1008028f0:     	mov	w1, #0x122              ; =290
1008028f4:     	b	0x100802a98 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x187c>
1008028f8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008028fc:     	ldr	x2, [x8, #0x9e0]
100802900:     	mov	w8, #0x140              ; =320
100802904:     	str	w8, [x23, #0x28]
100802908:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080290c:     	ldr	x8, [x8, #0x1e8]
100802910:     	ldr	x1, [x8]
100802914:     	mov	x0, x21
100802918:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10080291c:     	stur	x0, [x29, #-0xa0]
100802920:     	sub	x1, x29, #0xa0
100802924:     	mov	x0, x21
100802928:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10080292c:     	mov	w1, #0x140              ; =320
100802930:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100802934:     	ldr	x8, [x8, #0x388]
100802938:     	str	x8, [sp, #0xd8]
10080293c:     	b	0x100802418 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x11fc>
100802940:     	mov	x19, x27
100802944:     	ldr	q0, [x21, #0x60]
100802948:     	stur	q0, [x29, #-0xa0]
10080294c:     	ldr	x8, [x21, #0x70]
100802950:     	stur	x8, [x29, #-0x90]
100802954:     	stp	xzr, xzr, [x21, #0x68]
100802958:     	stur	xzr, [x21, #0x60]
10080295c:     	ldur	q0, [x29, #-0xa0]
100802960:     	stur	q0, [x29, #-0x80]
100802964:     	ldur	x8, [x29, #-0x90]
100802968:     	stur	x8, [x29, #-0x70]
10080296c:     	stp	xzr, xzr, [x29, #-0x98]
100802970:     	stur	xzr, [x29, #-0xa0]
100802974:     	ldr	x8, [sp, #0xd0]
100802978:     	ldr	x27, [x8, #0x140]
10080297c:     	cbz	x27, 0x10080298c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1770>
100802980:     	ldr	x8, [x27]
100802984:     	add	x8, x8, #0x1
100802988:     	str	x8, [x27]
10080298c:     	ldur	x22, [x29, #-0x70]
100802990:     	mov	x0, x23
100802994:     	mov	w1, #0x118              ; =280
100802998:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080299c:     	mov	x20, x0
1008029a0:     	cbz	x22, 0x1008029b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1798>
1008029a4:     	str	x22, [x20, #0x10]
1008029a8:     	ldr	x8, [x22]
1008029ac:     	add	x8, x8, #0x1
1008029b0:     	str	x8, [x22]
1008029b4:     	ldur	x0, [x29, #-0x70]
1008029b8:     	cbz	x0, 0x1008029d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x17bc>
1008029bc:     	ldr	x8, [x0]
1008029c0:     	subs	x8, x8, #0x1
1008029c4:     	str	x8, [x0]
1008029c8:     	b.ne	0x1008029d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x17bc>
1008029cc:     	ldr	x8, [x0, #0x8]
1008029d0:     	ldr	x8, [x8, #0x30]
1008029d4:     	blr	x8
1008029d8:     	stur	x20, [x29, #-0x70]
1008029dc:     	sub	x1, x29, #0x80
1008029e0:     	ldr	x20, [sp, #0xd0]
1008029e4:     	mov	x0, x20
1008029e8:     	bl	0x1008036b8 <_PUBLISH_CURRENT_EXCEPTION>
1008029ec:     	ldr	x8, [x20, #0x140]
1008029f0:     	ldr	x20, [x8, #0x8]
1008029f4:     	bl	0x100803594 <_module_var_accessor_backend$services$cli_providers$codex_cli_adapter$json>
1008029f8:     	cbz	x0, 0x1008034d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x22bc>
1008029fc:     	mov	x1, x0
100802a00:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100802a04:     	ldr	x2, [x8, #0x948]
100802a08:     	ldr	x0, [sp, #0xd0]
100802a0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100802a10:     	cbz	x0, 0x100802a58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x183c>
100802a14:     	mov	x26, x0
100802a18:     	ldr	x0, [sp, #0xd0]
100802a1c:     	mov	x1, x20
100802a20:     	mov	x2, x26
100802a24:     	bl	0x1008037f8 <_EXCEPTION_MATCH_BOOL>
100802a28:     	mov	x20, x0
100802a2c:     	ldr	x8, [x26]
100802a30:     	subs	x8, x8, #0x1
100802a34:     	str	x8, [x26]
100802a38:     	b.ne	0x100802a4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1830>
100802a3c:     	ldr	x8, [x26, #0x8]
100802a40:     	ldr	x8, [x8, #0x30]
100802a44:     	mov	x0, x26
100802a48:     	blr	x8
100802a4c:     	cbz	w20, 0x100803078 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1e5c>
100802a50:     	cmn	w20, #0x1
100802a54:     	b.ne	0x1008030ac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1e90>
100802a58:     	ldr	x9, [sp, #0xd0]
100802a5c:     	ldr	q0, [x9, #0x60]
100802a60:     	stur	q0, [x29, #-0xa0]
100802a64:     	ldr	x8, [x9, #0x70]
100802a68:     	stur	x8, [x29, #-0x90]
100802a6c:     	stp	xzr, xzr, [x9, #0x68]
100802a70:     	stur	xzr, [x9, #0x60]
100802a74:     	mov	w21, #0x119             ; =281
100802a78:     	b	0x1008033d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x21b8>
100802a7c:     	ldr	q0, [x21, #0x60]
100802a80:     	stur	q0, [x29, #-0xa0]
100802a84:     	ldr	x8, [x21, #0x70]
100802a88:     	stur	x8, [x29, #-0x90]
100802a8c:     	stur	xzr, [x21, #0x70]
100802a90:     	mov	w12, #0x1               ; =1
100802a94:     	mov	w1, #0x11d              ; =285
100802a98:     	stp	xzr, xzr, [x21, #0x60]
100802a9c:     	mov	x11, x20
100802aa0:     	ldr	x28, [sp, #0x70]
100802aa4:     	ldr	x13, [sp, #0xa8]
100802aa8:     	mov	x14, x27
100802aac:     	ldr	x9, [sp, #0x80]
100802ab0:     	ldr	x10, [sp, #0x90]
100802ab4:     	mov	x24, x19
100802ab8:     	b	0x100802be4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x19c8>
100802abc:     	ldr	x19, [sp, #0xa0]
100802ac0:     	str	x24, [sp, #0xc0]
100802ac4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100802ac8:     	ldr	x22, [x8, #0x958]
100802acc:     	mov	x0, x21
100802ad0:     	mov	w1, #0x2                ; =2
100802ad4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100802ad8:     	mov	x24, x0
100802adc:     	ldr	x8, [x22]
100802ae0:     	add	x8, x8, #0x1
100802ae4:     	str	x8, [x22]
100802ae8:     	str	x22, [x0, #0x18]
100802aec:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100802af0:     	add	x8, x8, #0xf78
100802af4:     	ldr	x2, [x8, #0x48]
100802af8:     	mov	x0, x21
100802afc:     	mov	x22, x27
100802b00:     	mov	x1, x27
100802b04:     	bl	0x10241882c <_BUILTIN_FORMAT>
100802b08:     	cbz	x0, 0x100802e70 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1c54>
100802b0c:     	str	x0, [x24, #0x20]
100802b10:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100802b14:     	add	x8, x8, #0xf78
100802b18:     	ldr	x0, [x8, #0x48]
100802b1c:     	mov	x1, x24
100802b20:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100802b24:     	mov	x26, x0
100802b28:     	ldr	x8, [x24]
100802b2c:     	subs	x8, x8, #0x1
100802b30:     	str	x8, [x24]
100802b34:     	b.ne	0x100802b48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x192c>
100802b38:     	ldr	x8, [x24, #0x8]
100802b3c:     	ldr	x8, [x8, #0x30]
100802b40:     	mov	x0, x24
100802b44:     	blr	x8
100802b48:     	mov	w8, #0x11e              ; =286
100802b4c:     	str	w8, [x23, #0x28]
100802b50:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100802b54:     	ldr	x8, [x8, #0x1e8]
100802b58:     	ldr	x1, [x8]
100802b5c:     	ldr	x0, [sp, #0xd0]
100802b60:     	mov	x2, x26
100802b64:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100802b68:     	mov	x24, x0
100802b6c:     	ldr	x8, [x26]
100802b70:     	subs	x8, x8, #0x1
100802b74:     	str	x8, [x26]
100802b78:     	b.ne	0x100802b8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1970>
100802b7c:     	ldr	x8, [x26, #0x8]
100802b80:     	ldr	x8, [x8, #0x30]
100802b84:     	mov	x0, x26
100802b88:     	blr	x8
100802b8c:     	stur	x24, [x29, #-0xa0]
100802b90:     	sub	x1, x29, #0xa0
100802b94:     	ldr	x0, [sp, #0xd0]
100802b98:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100802b9c:     	mov	w12, #0x1               ; =1
100802ba0:     	mov	w1, #0x11e              ; =286
100802ba4:     	b	0x100802eb4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1c98>
100802ba8:     	ldr	q0, [x21, #0x60]
100802bac:     	stur	q0, [x29, #-0xa0]
100802bb0:     	ldr	x8, [x21, #0x70]
100802bb4:     	stur	x8, [x29, #-0x90]
100802bb8:     	stp	xzr, xzr, [x21, #0x68]
100802bbc:     	mov	w12, #0x1               ; =1
100802bc0:     	mov	w1, #0x123              ; =291
100802bc4:     	mov	x24, x26
100802bc8:     	stur	xzr, [x21, #0x60]
100802bcc:     	mov	x11, x20
100802bd0:     	ldr	x28, [sp, #0x70]
100802bd4:     	ldr	x13, [sp, #0xa8]
100802bd8:     	mov	x14, x27
100802bdc:     	ldr	x9, [sp, #0x80]
100802be0:     	ldr	x10, [sp, #0x90]
100802be4:     	ldr	x19, [sp, #0x88]
100802be8:     	ldr	x0, [sp, #0xa0]
100802bec:     	b	0x10080303c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1e20>
100802bf0:     	mov	x19, x27
100802bf4:     	mov	w22, #0x124             ; =292
100802bf8:     	str	x23, [sp, #0xc0]
100802bfc:     	str	w22, [x23, #0x28]
100802c00:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100802c04:     	ldr	x2, [x8, #0x970]
100802c08:     	mov	x0, x21
100802c0c:     	ldr	x1, [sp, #0xb8]
100802c10:     	mov	x3, x20
100802c14:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100802c18:     	cbz	x0, 0x100802ed8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1cbc>
100802c1c:     	mov	x24, x0
100802c20:     	ldr	x8, [sp, #0xc0]
100802c24:     	str	w22, [x8, #0x28]
100802c28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100802c2c:     	ldr	x8, [x8, #0x1e8]
100802c30:     	ldr	x1, [x8]
100802c34:     	ldr	x0, [sp, #0xd0]
100802c38:     	mov	x2, x24
100802c3c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100802c40:     	mov	x27, x0
100802c44:     	ldr	x8, [x24]
100802c48:     	subs	x8, x8, #0x1
100802c4c:     	str	x8, [x24]
100802c50:     	b.ne	0x100802c64 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1a48>
100802c54:     	ldr	x8, [x24, #0x8]
100802c58:     	ldr	x8, [x8, #0x30]
100802c5c:     	mov	x0, x24
100802c60:     	blr	x8
100802c64:     	stur	x27, [x29, #-0xa0]
100802c68:     	sub	x1, x29, #0xa0
100802c6c:     	ldr	x0, [sp, #0xd0]
100802c70:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100802c74:     	mov	w12, #0x1               ; =1
100802c78:     	mov	w1, #0x124              ; =292
100802c7c:     	mov	x24, x26
100802c80:     	b	0x100802f00 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1ce4>
100802c84:     	ldr	x9, [sp, #0xd0]
100802c88:     	ldr	q0, [x9, #0x60]
100802c8c:     	stur	q0, [x29, #-0xa0]
100802c90:     	ldr	x8, [x9, #0x70]
100802c94:     	stur	x8, [x29, #-0x90]
100802c98:     	stur	xzr, [x9, #0x70]
100802c9c:     	mov	w12, #0x1               ; =1
100802ca0:     	mov	w1, #0x125              ; =293
100802ca4:     	mov	x24, x26
100802ca8:     	stp	xzr, xzr, [x9, #0x60]
100802cac:     	mov	x11, x20
100802cb0:     	ldp	x28, x14, [sp, #0x70]
100802cb4:     	ldr	x13, [sp, #0xa8]
100802cb8:     	ldr	x10, [sp, #0x90]
100802cbc:     	mov	x0, x19
100802cc0:     	ldp	x9, x19, [sp, #0x80]
100802cc4:     	mov	x23, x22
100802cc8:     	b	0x10080303c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1e20>
100802ccc:     	ldr	x0, [sp, #0xd8]
100802cd0:     	ldr	x8, [x0, #0x8]
100802cd4:     	ldr	x8, [x8, #0x30]
100802cd8:     	blr	x8
100802cdc:     	ldr	x9, [sp, #0x90]
100802ce0:     	ldr	x8, [x9]
100802ce4:     	subs	x8, x8, #0x1
100802ce8:     	str	x8, [x9]
100802cec:     	b.ne	0x100802780 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1564>
100802cf0:     	ldr	x0, [sp, #0x90]
100802cf4:     	ldr	x8, [x0, #0x8]
100802cf8:     	ldr	x8, [x8, #0x30]
100802cfc:     	blr	x8
100802d00:     	ldr	x9, [sp, #0xb0]
100802d04:     	ldr	x8, [x9]
100802d08:     	subs	x8, x8, #0x1
100802d0c:     	str	x8, [x9]
100802d10:     	b.ne	0x100802794 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1578>
100802d14:     	ldr	x0, [sp, #0xb0]
100802d18:     	ldr	x8, [x0, #0x8]
100802d1c:     	ldr	x8, [x8, #0x30]
100802d20:     	blr	x8
100802d24:     	ldr	x9, [sp, #0x80]
100802d28:     	ldr	x8, [x9]
100802d2c:     	subs	x8, x8, #0x1
100802d30:     	str	x8, [x9]
100802d34:     	b.ne	0x1008027a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x158c>
100802d38:     	ldr	x0, [sp, #0x80]
100802d3c:     	ldr	x8, [x0, #0x8]
100802d40:     	ldr	x8, [x8, #0x30]
100802d44:     	blr	x8
100802d48:     	cbz	x26, 0x100802d6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1b50>
100802d4c:     	ldr	x8, [x26]
100802d50:     	subs	x8, x8, #0x1
100802d54:     	str	x8, [x26]
100802d58:     	b.ne	0x100802d6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1b50>
100802d5c:     	ldr	x8, [x26, #0x8]
100802d60:     	ldr	x8, [x8, #0x30]
100802d64:     	mov	x0, x26
100802d68:     	blr	x8
100802d6c:     	ldr	x8, [sp, #0xa8]
100802d70:     	cbz	x8, 0x100802d98 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1b7c>
100802d74:     	ldr	x9, [sp, #0xa8]
100802d78:     	ldr	x8, [x9]
100802d7c:     	subs	x8, x8, #0x1
100802d80:     	str	x8, [x9]
100802d84:     	b.ne	0x100802d98 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1b7c>
100802d88:     	ldr	x0, [sp, #0xa8]
100802d8c:     	ldr	x8, [x0, #0x8]
100802d90:     	ldr	x8, [x8, #0x30]
100802d94:     	blr	x8
100802d98:     	cbz	x28, 0x100802dbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1ba0>
100802d9c:     	ldr	x8, [x28]
100802da0:     	subs	x8, x8, #0x1
100802da4:     	str	x8, [x28]
100802da8:     	b.ne	0x100802dbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1ba0>
100802dac:     	ldr	x8, [x28, #0x8]
100802db0:     	ldr	x8, [x8, #0x30]
100802db4:     	mov	x0, x28
100802db8:     	blr	x8
100802dbc:     	ldr	x8, [sp, #0xc0]
100802dc0:     	cbz	x8, 0x100802de8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1bcc>
100802dc4:     	ldr	x9, [sp, #0xc0]
100802dc8:     	ldr	x8, [x9]
100802dcc:     	subs	x8, x8, #0x1
100802dd0:     	str	x8, [x9]
100802dd4:     	b.ne	0x100802de8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1bcc>
100802dd8:     	ldr	x0, [sp, #0xc0]
100802ddc:     	ldr	x8, [x0, #0x8]
100802de0:     	ldr	x8, [x8, #0x30]
100802de4:     	blr	x8
100802de8:     	cbz	x24, 0x100802e0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1bf0>
100802dec:     	ldr	x8, [x24]
100802df0:     	subs	x8, x8, #0x1
100802df4:     	str	x8, [x24]
100802df8:     	b.ne	0x100802e0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1bf0>
100802dfc:     	mov	x0, x24
100802e00:     	ldr	x8, [x24, #0x8]
100802e04:     	ldr	x8, [x8, #0x30]
100802e08:     	blr	x8
100802e0c:     	cbz	x25, 0x100802e30 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1c14>
100802e10:     	ldr	x8, [x25]
100802e14:     	subs	x8, x8, #0x1
100802e18:     	str	x8, [x25]
100802e1c:     	b.ne	0x100802e30 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1c14>
100802e20:     	mov	x0, x25
100802e24:     	ldr	x8, [x25, #0x8]
100802e28:     	ldr	x8, [x8, #0x30]
100802e2c:     	blr	x8
100802e30:     	ldr	x9, [sp, #0xb8]
100802e34:     	ldr	x8, [x9]
100802e38:     	subs	x8, x8, #0x1
100802e3c:     	str	x8, [x9]
100802e40:     	b.ne	0x100802e54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1c38>
100802e44:     	ldr	x0, [sp, #0xb8]
100802e48:     	ldr	x8, [x0, #0x8]
100802e4c:     	ldr	x8, [x8, #0x30]
100802e50:     	blr	x8
100802e54:     	ldr	x19, [sp, #0xc8]
100802e58:     	ldr	x8, [x19]
100802e5c:     	subs	x8, x8, #0x1
100802e60:     	str	x8, [x19]
100802e64:     	ldr	x0, [sp, #0xd8]
100802e68:     	b.ne	0x1008018f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x6d4>
100802e6c:     	b	0x1008018d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x6bc>
100802e70:     	ldr	x9, [sp, #0xd0]
100802e74:     	ldr	q0, [x9, #0x60]
100802e78:     	stur	q0, [x29, #-0xa0]
100802e7c:     	ldr	x8, [x9, #0x70]
100802e80:     	stur	x8, [x29, #-0x90]
100802e84:     	stp	xzr, xzr, [x9, #0x68]
100802e88:     	stur	xzr, [x9, #0x60]
100802e8c:     	ldr	x8, [x24]
100802e90:     	subs	x8, x8, #0x1
100802e94:     	str	x8, [x24]
100802e98:     	b.ne	0x100802eac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1c90>
100802e9c:     	ldr	x8, [x24, #0x8]
100802ea0:     	ldr	x8, [x8, #0x30]
100802ea4:     	mov	x0, x24
100802ea8:     	blr	x8
100802eac:     	mov	w12, #0x1               ; =1
100802eb0:     	mov	w1, #0x11f              ; =287
100802eb4:     	mov	x11, x20
100802eb8:     	ldr	x28, [sp, #0x70]
100802ebc:     	ldr	x13, [sp, #0xa8]
100802ec0:     	mov	x14, x22
100802ec4:     	ldr	x10, [sp, #0x90]
100802ec8:     	ldr	x24, [sp, #0xc0]
100802ecc:     	mov	x0, x19
100802ed0:     	ldp	x9, x19, [sp, #0x80]
100802ed4:     	b	0x10080303c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1e20>
100802ed8:     	ldr	x9, [sp, #0xd0]
100802edc:     	ldr	q0, [x9, #0x60]
100802ee0:     	stur	q0, [x29, #-0xa0]
100802ee4:     	ldr	x8, [x9, #0x70]
100802ee8:     	stur	x8, [x29, #-0x90]
100802eec:     	stp	xzr, xzr, [x9, #0x68]
100802ef0:     	mov	w12, #0x1               ; =1
100802ef4:     	mov	w1, #0x124              ; =292
100802ef8:     	mov	x24, x26
100802efc:     	stur	xzr, [x9, #0x60]
100802f00:     	mov	x11, x20
100802f04:     	ldr	x28, [sp, #0x70]
100802f08:     	ldp	x0, x13, [sp, #0xa0]
100802f0c:     	mov	x14, x19
100802f10:     	ldp	x9, x19, [sp, #0x80]
100802f14:     	ldr	x10, [sp, #0x90]
100802f18:     	ldr	x23, [sp, #0xc0]
100802f1c:     	b	0x10080303c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1e20>
100802f20:     	add	x0, x21, #0x60
100802f24:     	sub	x1, x29, #0xa0
100802f28:     	sub	x3, x29, #0x80
100802f2c:     	mov	x2, x21
100802f30:     	bl	0x10249f45c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation.cold.2>
100802f34:     	b	0x100802f4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1d30>
100802f38:     	add	x0, x21, #0x60
100802f3c:     	sub	x1, x29, #0xa0
100802f40:     	sub	x3, x29, #0x80
100802f44:     	mov	x2, x21
100802f48:     	bl	0x10249f3e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation.cold.1>
100802f4c:     	ldur	x20, [x29, #-0x80]
100802f50:     	ldur	q0, [x29, #-0xa0]
100802f54:     	stur	q0, [x29, #-0x80]
100802f58:     	ldur	x8, [x29, #-0x90]
100802f5c:     	stur	x8, [x29, #-0x70]
100802f60:     	stp	xzr, xzr, [x29, #-0x98]
100802f64:     	stur	xzr, [x29, #-0xa0]
100802f68:     	ldr	x8, [x28]
100802f6c:     	subs	x8, x8, #0x1
100802f70:     	str	x8, [x28]
100802f74:     	b.ne	0x100802f88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1d6c>
100802f78:     	ldr	x8, [x28, #0x8]
100802f7c:     	ldr	x8, [x8, #0x30]
100802f80:     	mov	x0, x28
100802f84:     	blr	x8
100802f88:     	ldur	q0, [x29, #-0x80]
100802f8c:     	stur	q0, [x29, #-0xc0]
100802f90:     	ldur	x8, [x29, #-0x70]
100802f94:     	stur	x8, [x29, #-0xb0]
100802f98:     	stp	xzr, xzr, [x29, #-0x98]
100802f9c:     	stur	xzr, [x29, #-0xa0]
100802fa0:     	ldr	x9, [sp, #0x80]
100802fa4:     	ldp	x10, x12, [sp, #0x90]
100802fa8:     	ldr	x11, [sp, #0xc0]
100802fac:     	ldp	x0, x13, [sp, #0xa0]
100802fb0:     	mov	x14, x26
100802fb4:     	cbz	x27, 0x100802fec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1dd0>
100802fb8:     	ldr	x8, [x27]
100802fbc:     	subs	x8, x8, #0x1
100802fc0:     	str	x8, [x27]
100802fc4:     	b.ne	0x100802fec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1dd0>
100802fc8:     	ldr	x8, [x27, #0x8]
100802fcc:     	ldr	x8, [x8, #0x30]
100802fd0:     	mov	x0, x27
100802fd4:     	blr	x8
100802fd8:     	ldp	x0, x13, [sp, #0xa0]
100802fdc:     	mov	x14, x26
100802fe0:     	ldp	x10, x12, [sp, #0x90]
100802fe4:     	ldr	x11, [sp, #0xc0]
100802fe8:     	ldr	x9, [sp, #0x80]
100802fec:     	mov	x28, x22
100802ff0:     	cbz	x20, 0x100803028 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1e0c>
100802ff4:     	ldr	x8, [x20]
100802ff8:     	subs	x8, x8, #0x1
100802ffc:     	str	x8, [x20]
100803000:     	b.ne	0x100803028 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1e0c>
100803004:     	ldr	x8, [x20, #0x8]
100803008:     	ldr	x8, [x8, #0x30]
10080300c:     	mov	x0, x20
100803010:     	blr	x8
100803014:     	ldp	x0, x13, [sp, #0xa0]
100803018:     	mov	x14, x26
10080301c:     	ldp	x10, x12, [sp, #0x90]
100803020:     	ldr	x11, [sp, #0xc0]
100803024:     	ldr	x9, [sp, #0x80]
100803028:     	ldur	q0, [x29, #-0xc0]
10080302c:     	stur	q0, [x29, #-0xa0]
100803030:     	ldur	x8, [x29, #-0xb0]
100803034:     	stur	x8, [x29, #-0x90]
100803038:     	mov	w1, #0x112              ; =274
10080303c:     	ldur	q0, [x29, #-0xa0]
100803040:     	str	q0, [sp, #0x100]
100803044:     	ldur	x8, [x29, #-0x90]
100803048:     	str	x8, [sp, #0x110]
10080304c:     	stp	xzr, xzr, [x29, #-0x98]
100803050:     	stur	xzr, [x29, #-0xa0]
100803054:     	b	0x100803234 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2018>
100803058:     	str	x20, [sp, #0xa8]
10080305c:     	str	x27, [sp, #0x78]
100803060:     	str	x19, [sp, #0x88]
100803064:     	mov	x27, x25
100803068:     	mov	x26, x24
10080306c:     	ldr	x20, [sp, #0xc0]
100803070:     	ldp	x9, x11, [sp, #0x90]
100803074:     	b	0x1008031b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1f9c>
100803078:     	sub	x1, x29, #0xa0
10080307c:     	ldr	x0, [sp, #0xd0]
100803080:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100803084:     	tbz	w0, #0x0, 0x100803584 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2368>
100803088:     	mov	w21, #0x0               ; =0
10080308c:     	ldur	x8, [x29, #-0x90]
100803090:     	cbz	x8, 0x1008033d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x21b8>
100803094:     	ldr	x9, [x8, #0x18]
100803098:     	cmp	x9, x23
10080309c:     	b.ne	0x1008033d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x21b8>
1008030a0:     	ldr	w8, [x8, #0x24]
1008030a4:     	str	w8, [x23, #0x28]
1008030a8:     	b	0x1008033d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x21b8>
1008030ac:     	ldr	x21, [sp, #0xd0]
1008030b0:     	ldr	x20, [x21, #0x140]
1008030b4:     	ldr	x8, [x20]
1008030b8:     	add	x8, x8, #0x1
1008030bc:     	str	x8, [x20]
1008030c0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008030c4:     	ldr	x22, [x8, #0x950]
1008030c8:     	mov	x0, x21
1008030cc:     	mov	w1, #0x2                ; =2
1008030d0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1008030d4:     	mov	x26, x0
1008030d8:     	ldr	x8, [x22]
1008030dc:     	add	x8, x8, #0x1
1008030e0:     	str	x8, [x22]
1008030e4:     	str	x22, [x0, #0x18]
1008030e8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008030ec:     	add	x8, x8, #0xf78
1008030f0:     	ldr	x2, [x8, #0x48]
1008030f4:     	mov	x0, x21
1008030f8:     	mov	x1, x19
1008030fc:     	bl	0x10241882c <_BUILTIN_FORMAT>
100803100:     	cbz	x0, 0x10080334c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2130>
100803104:     	str	x0, [x26, #0x20]
100803108:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10080310c:     	add	x8, x8, #0xf78
100803110:     	ldr	x0, [x8, #0x48]
100803114:     	mov	x1, x26
100803118:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
10080311c:     	mov	x28, x0
100803120:     	ldr	x8, [x26]
100803124:     	subs	x8, x8, #0x1
100803128:     	str	x8, [x26]
10080312c:     	b.ne	0x100803140 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1f24>
100803130:     	ldr	x8, [x26, #0x8]
100803134:     	ldr	x8, [x8, #0x30]
100803138:     	mov	x0, x26
10080313c:     	blr	x8
100803140:     	mov	w8, #0x11a              ; =282
100803144:     	str	w8, [x23, #0x28]
100803148:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080314c:     	ldr	x8, [x8, #0x1e8]
100803150:     	ldr	x1, [x8]
100803154:     	ldr	x0, [sp, #0xd0]
100803158:     	mov	x2, x28
10080315c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100803160:     	mov	x26, x0
100803164:     	ldr	x8, [x28]
100803168:     	subs	x8, x8, #0x1
10080316c:     	str	x8, [x28]
100803170:     	b.ne	0x100803184 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1f68>
100803174:     	ldr	x8, [x28, #0x8]
100803178:     	ldr	x8, [x8, #0x30]
10080317c:     	mov	x0, x28
100803180:     	blr	x8
100803184:     	stur	x26, [x29, #-0xa0]
100803188:     	ldr	x8, [x20]
10080318c:     	add	x8, x8, #0x1
100803190:     	str	x8, [x20]
100803194:     	sub	x1, x29, #0xa0
100803198:     	ldr	x0, [sp, #0xd0]
10080319c:     	mov	x2, x20
1008031a0:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
1008031a4:     	mov	w21, #0x11c             ; =284
1008031a8:     	b	0x10080338c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2170>
1008031ac:     	str	x27, [sp, #0x78]
1008031b0:     	mov	x27, x25
1008031b4:     	mov	x9, x20
1008031b8:     	stp	x9, x11, [sp, #0x90]
1008031bc:     	mov	x1, x0
1008031c0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1008031c4:     	add	x0, x0, #0x9c7
1008031c8:     	mov	x28, x12
1008031cc:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1008031d0:     	mov	x25, x27
1008031d4:     	mov	x24, x26
1008031d8:     	str	x20, [sp, #0xc0]
1008031dc:     	ldr	x26, [sp, #0x78]
1008031e0:     	ldr	x19, [sp, #0x88]
1008031e4:     	mov	x0, x21
1008031e8:     	bl	0x1007fa400 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1008031ec:     	tbnz	w0, #0x0, 0x100802318 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x10fc>
1008031f0:     	ldr	q0, [x21, #0x60]
1008031f4:     	stur	q0, [x29, #-0xa0]
1008031f8:     	ldr	x8, [x21, #0x70]
1008031fc:     	stp	xzr, xzr, [x21, #0x68]
100803200:     	stur	xzr, [x21, #0x60]
100803204:     	str	x8, [sp, #0x110]
100803208:     	ldur	q0, [x29, #-0xa0]
10080320c:     	str	q0, [sp, #0x100]
100803210:     	stp	xzr, xzr, [x29, #-0x98]
100803214:     	stur	xzr, [x29, #-0xa0]
100803218:     	mov	w1, #0x112              ; =274
10080321c:     	ldr	x9, [sp, #0x80]
100803220:     	ldp	x10, x12, [sp, #0x90]
100803224:     	ldr	x11, [sp, #0xc0]
100803228:     	ldp	x0, x13, [sp, #0xa0]
10080322c:     	mov	x14, x26
100803230:     	cbz	x19, 0x1008032ac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2090>
100803234:     	ldr	x8, [x19]
100803238:     	subs	x8, x8, #0x1
10080323c:     	str	x8, [x19]
100803240:     	b.ne	0x1008032ac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2090>
100803244:     	ldr	x8, [x19, #0x8]
100803248:     	ldr	x8, [x8, #0x30]
10080324c:     	mov	x27, x11
100803250:     	str	x28, [sp, #0xa8]
100803254:     	mov	x28, x12
100803258:     	mov	x21, x13
10080325c:     	str	x23, [sp, #0xc0]
100803260:     	mov	x23, x14
100803264:     	mov	x20, x0
100803268:     	mov	x0, x19
10080326c:     	mov	x22, x9
100803270:     	mov	x19, x24
100803274:     	mov	x24, x10
100803278:     	mov	x26, x1
10080327c:     	blr	x8
100803280:     	mov	x1, x26
100803284:     	mov	x14, x23
100803288:     	ldr	x23, [sp, #0xc0]
10080328c:     	mov	x13, x21
100803290:     	mov	x12, x28
100803294:     	ldr	x28, [sp, #0xa8]
100803298:     	mov	x11, x27
10080329c:     	mov	x10, x24
1008032a0:     	mov	x24, x19
1008032a4:     	mov	x9, x22
1008032a8:     	mov	x0, x20
1008032ac:     	ldr	x8, [x0]
1008032b0:     	subs	x8, x8, #0x1
1008032b4:     	str	x8, [x0]
1008032b8:     	b.ne	0x100803310 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x20f4>
1008032bc:     	ldr	x8, [x0, #0x8]
1008032c0:     	ldr	x8, [x8, #0x30]
1008032c4:     	mov	x20, x11
1008032c8:     	mov	x27, x12
1008032cc:     	mov	x21, x13
1008032d0:     	str	x23, [sp, #0xc0]
1008032d4:     	mov	x23, x14
1008032d8:     	mov	x22, x9
1008032dc:     	mov	x19, x24
1008032e0:     	mov	x24, x10
1008032e4:     	mov	x26, x1
1008032e8:     	blr	x8
1008032ec:     	mov	x1, x26
1008032f0:     	mov	x14, x23
1008032f4:     	ldr	x23, [sp, #0xc0]
1008032f8:     	mov	x13, x21
1008032fc:     	mov	x12, x27
100803300:     	mov	x11, x20
100803304:     	mov	x10, x24
100803308:     	mov	x24, x19
10080330c:     	mov	x9, x22
100803310:     	ldr	q0, [sp, #0x100]
100803314:     	stur	q0, [x29, #-0xa0]
100803318:     	ldr	x8, [sp, #0x110]
10080331c:     	stur	x8, [x29, #-0x90]
100803320:     	b	0x1008014e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2c8>
100803324:     	ldr	x9, [sp, #0xd0]
100803328:     	ldr	q0, [x9, #0x60]
10080332c:     	stur	q0, [x29, #-0xa0]
100803330:     	ldr	x8, [x9, #0x70]
100803334:     	stur	x8, [x29, #-0x90]
100803338:     	stur	xzr, [x9, #0x70]
10080333c:     	mov	w12, #0x1               ; =1
100803340:     	mov	w1, #0x12b              ; =299
100803344:     	mov	x25, x27
100803348:     	b	0x100802ca4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1a88>
10080334c:     	ldr	x9, [sp, #0xd0]
100803350:     	ldr	q0, [x9, #0x60]
100803354:     	stur	q0, [x29, #-0xa0]
100803358:     	ldr	x8, [x9, #0x70]
10080335c:     	stur	x8, [x29, #-0x90]
100803360:     	stp	xzr, xzr, [x9, #0x68]
100803364:     	stur	xzr, [x9, #0x60]
100803368:     	ldr	x8, [x26]
10080336c:     	subs	x8, x8, #0x1
100803370:     	str	x8, [x26]
100803374:     	b.ne	0x100803388 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x216c>
100803378:     	ldr	x8, [x26, #0x8]
10080337c:     	ldr	x8, [x8, #0x30]
100803380:     	mov	x0, x26
100803384:     	blr	x8
100803388:     	mov	w21, #0x11b             ; =283
10080338c:     	ldur	q0, [x29, #-0xa0]
100803390:     	stur	q0, [x29, #-0xc0]
100803394:     	ldur	x8, [x29, #-0x90]
100803398:     	stur	x8, [x29, #-0xb0]
10080339c:     	stp	xzr, xzr, [x29, #-0x98]
1008033a0:     	stur	xzr, [x29, #-0xa0]
1008033a4:     	ldr	x8, [x20]
1008033a8:     	subs	x8, x8, #0x1
1008033ac:     	str	x8, [x20]
1008033b0:     	b.ne	0x1008033c4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x21a8>
1008033b4:     	ldr	x8, [x20, #0x8]
1008033b8:     	ldr	x8, [x8, #0x30]
1008033bc:     	mov	x0, x20
1008033c0:     	blr	x8
1008033c4:     	ldur	q0, [x29, #-0xc0]
1008033c8:     	stur	q0, [x29, #-0xa0]
1008033cc:     	ldur	x8, [x29, #-0xb0]
1008033d0:     	stur	x8, [x29, #-0x90]
1008033d4:     	ldur	q0, [x29, #-0xa0]
1008033d8:     	stur	q0, [x29, #-0xe0]
1008033dc:     	ldur	x8, [x29, #-0x90]
1008033e0:     	stur	x8, [x29, #-0xd0]
1008033e4:     	stp	xzr, xzr, [x29, #-0x98]
1008033e8:     	stur	xzr, [x29, #-0xa0]
1008033ec:     	ldr	x8, [sp, #0xd0]
1008033f0:     	ldr	x0, [x8, #0x140]
1008033f4:     	str	x27, [x8, #0x140]
1008033f8:     	cbz	x0, 0x100803418 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x21fc>
1008033fc:     	ldr	x8, [x0]
100803400:     	subs	x8, x8, #0x1
100803404:     	str	x8, [x0]
100803408:     	b.ne	0x100803418 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x21fc>
10080340c:     	ldr	x8, [x0, #0x8]
100803410:     	ldr	x8, [x8, #0x30]
100803414:     	blr	x8
100803418:     	ldur	q0, [x29, #-0xe0]
10080341c:     	stur	q0, [x29, #-0xa0]
100803420:     	ldur	x8, [x29, #-0xd0]
100803424:     	stur	x8, [x29, #-0x90]
100803428:     	mov	w12, #0x1               ; =1
10080342c:     	ldr	x28, [sp, #0x70]
100803430:     	ldp	x0, x13, [sp, #0xa0]
100803434:     	mov	x14, x19
100803438:     	ldp	x9, x19, [sp, #0x80]
10080343c:     	ldr	x10, [sp, #0x90]
100803440:     	ldr	x11, [sp, #0xc0]
100803444:     	mov	x1, x21
100803448:     	b	0x10080303c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1e20>
10080344c:     	ldr	x9, [sp, #0xd0]
100803450:     	ldr	q0, [x9, #0x60]
100803454:     	stur	q0, [x29, #-0xa0]
100803458:     	ldr	x8, [x9, #0x70]
10080345c:     	stur	x8, [x29, #-0x90]
100803460:     	stur	xzr, [x9, #0x70]
100803464:     	mov	w12, #0x1               ; =1
100803468:     	mov	w1, #0x12a              ; =298
10080346c:     	b	0x100802ca4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1a88>
100803470:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100803474:     	mov	x19, x27
100803478:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080347c:     	ldr	x2, [x8, #0x938]
100803480:     	sub	x1, x29, #0xa0
100803484:     	mov	x0, x21
100803488:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10080348c:     	b	0x10080295c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1740>
100803490:     	ldr	x9, [sp, #0xd0]
100803494:     	ldr	q0, [x9, #0x60]
100803498:     	stur	q0, [x29, #-0xa0]
10080349c:     	ldr	x8, [x9, #0x70]
1008034a0:     	stur	x8, [x29, #-0x90]
1008034a4:     	stur	xzr, [x9, #0x70]
1008034a8:     	mov	w12, #0x1               ; =1
1008034ac:     	mov	w1, #0x132              ; =306
1008034b0:     	b	0x100803344 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2128>
1008034b4:     	ldr	x9, [sp, #0xd0]
1008034b8:     	ldr	q0, [x9, #0x60]
1008034bc:     	stur	q0, [x29, #-0xa0]
1008034c0:     	ldr	x8, [x9, #0x70]
1008034c4:     	stur	x8, [x29, #-0x90]
1008034c8:     	stur	xzr, [x9, #0x70]
1008034cc:     	mov	w12, #0x1               ; =1
1008034d0:     	mov	w1, #0x130              ; =304
1008034d4:     	b	0x100803344 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2128>
1008034d8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008034dc:     	ldr	x2, [x8, #0x938]
1008034e0:     	sub	x1, x29, #0xa0
1008034e4:     	ldr	x0, [sp, #0xd0]
1008034e8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1008034ec:     	mov	w21, #0x119             ; =281
1008034f0:     	b	0x1008033d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x21b8>
1008034f4:     	ldr	x9, [sp, #0xd0]
1008034f8:     	ldr	q0, [x9, #0x60]
1008034fc:     	stur	q0, [x29, #-0xa0]
100803500:     	ldr	x8, [x9, #0x70]
100803504:     	stur	x8, [x29, #-0x90]
100803508:     	stur	xzr, [x9, #0x70]
10080350c:     	mov	w12, #0x1               ; =1
100803510:     	mov	w1, #0x135              ; =309
100803514:     	b	0x100803344 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2128>
100803518:     	ldr	x9, [sp, #0xd0]
10080351c:     	ldr	q0, [x9, #0x60]
100803520:     	stur	q0, [x29, #-0xa0]
100803524:     	ldr	x8, [x9, #0x70]
100803528:     	stur	x8, [x29, #-0x90]
10080352c:     	stur	xzr, [x9, #0x70]
100803530:     	mov	w12, #0x1               ; =1
100803534:     	mov	w1, #0x133              ; =307
100803538:     	b	0x100803344 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2128>
10080353c:     	ldr	x9, [sp, #0xd0]
100803540:     	ldr	q0, [x9, #0x60]
100803544:     	stur	q0, [x29, #-0xa0]
100803548:     	ldr	x8, [x9, #0x70]
10080354c:     	stur	x8, [x29, #-0x90]
100803550:     	stur	xzr, [x9, #0x70]
100803554:     	mov	w12, #0x1               ; =1
100803558:     	mov	w1, #0x136              ; =310
10080355c:     	b	0x100803344 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2128>
100803560:     	ldr	x9, [sp, #0xd0]
100803564:     	ldr	q0, [x9, #0x60]
100803568:     	stur	q0, [x29, #-0xa0]
10080356c:     	ldr	x8, [x9, #0x70]
100803570:     	stur	x8, [x29, #-0x90]
100803574:     	stur	xzr, [x9, #0x70]
100803578:     	mov	w12, #0x1               ; =1
10080357c:     	mov	w1, #0x131              ; =305
100803580:     	b	0x100803344 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x2128>
100803584:     	mov	w21, #0x117             ; =279
100803588:     	ldur	x8, [x29, #-0x90]
10080358c:     	cbnz	x8, 0x100803094 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x1e78>
100803590:     	b	0x1008033d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__16_parse_generation+0x21b8>

0000000100803c54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure>:
100803c54:     	sub	sp, sp, #0x160
100803c58:     	stp	x28, x27, [sp, #0x100]
100803c5c:     	stp	x26, x25, [sp, #0x110]
100803c60:     	stp	x24, x23, [sp, #0x120]
100803c64:     	stp	x22, x21, [sp, #0x130]
100803c68:     	stp	x20, x19, [sp, #0x140]
100803c6c:     	stp	x29, x30, [sp, #0x150]
100803c70:     	add	x29, sp, #0x150
100803c74:     	mov	x21, x0
100803c78:     	ldp	x22, x19, [x2]
100803c7c:     	stp	xzr, xzr, [x29, #-0x70]
100803c80:     	stur	xzr, [x29, #-0x60]
100803c84:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100803c88:     	ldr	x24, [x8, #0x5c0]
100803c8c:     	cbz	x24, 0x100803ccc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x78>
100803c90:     	ldr	x8, [x24]
100803c94:     	cmp	x8, #0x2
100803c98:     	b.lt	0x100803ca8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x54>
100803c9c:     	sub	x8, x8, #0x1
100803ca0:     	str	x8, [x24]
100803ca4:     	b	0x100803ccc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x78>
100803ca8:     	ldr	x9, [x24, #0x10]
100803cac:     	cbz	x9, 0x100803cf4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xa0>
100803cb0:     	subs	x8, x8, #0x1
100803cb4:     	str	x8, [x24]
100803cb8:     	b.ne	0x100803ccc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x78>
100803cbc:     	ldr	x8, [x24, #0x8]
100803cc0:     	ldr	x8, [x8, #0x30]
100803cc4:     	mov	x0, x24
100803cc8:     	blr	x8
100803ccc:     	adrp	x20, 0x102604000 <__MergedGlobals.83+0x480>
100803cd0:     	add	x20, x20, #0x510
100803cd4:     	ldr	x1, [x20]
100803cd8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100803cdc:     	ldr	x2, [x8, #0xad0]
100803ce0:     	mov	x0, x21
100803ce4:     	mov	w3, #0x38               ; =56
100803ce8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100803cec:     	mov	x24, x0
100803cf0:     	str	x0, [x20, #0xb0]
100803cf4:     	ldr	x9, [x21, #0x38]
100803cf8:     	add	x10, x24, #0x58
100803cfc:     	ldr	x8, [x9, #0x8]
100803d00:     	str	x8, [x24, #0x88]
100803d04:     	str	x10, [x9, #0x8]
100803d08:     	cbz	x8, 0x100803d54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x100>
100803d0c:     	ldrb	w9, [x8, #0x45]
100803d10:     	cmp	w9, #0x1
100803d14:     	b.eq	0x100803d34 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xe0>
100803d18:     	ldr	x9, [x8, #0x38]
100803d1c:     	ldr	x10, [x8, #0x20]
100803d20:     	ldrsw	x11, [x10, #0xa8]
100803d24:     	add	x10, x10, x11, lsl #1
100803d28:     	add	x10, x10, #0xb8
100803d2c:     	cmp	x9, x10
100803d30:     	b.lo	0x100803d54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x100>
100803d34:     	ldr	x9, [x24, #0x80]
100803d38:     	cbz	x9, 0x100803d54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x100>
100803d3c:     	ldr	x8, [x8, #0x28]
100803d40:     	str	x8, [x9, #0x10]
100803d44:     	cbz	x8, 0x100803d54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x100>
100803d48:     	ldr	x9, [x8]
100803d4c:     	add	x9, x9, #0x1
100803d50:     	str	x9, [x8]
100803d54:     	str	wzr, [x24, #0x40]
100803d58:     	ldr	x8, [x24]
100803d5c:     	add	x8, x8, #0x1
100803d60:     	str	x8, [x24]
100803d64:     	mov	w8, #0x144              ; =324
100803d68:     	str	w8, [x24, #0x28]
100803d6c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100803d70:     	ldr	x2, [x8, #0x608]
100803d74:     	mov	x0, x21
100803d78:     	mov	x1, x22
100803d7c:     	mov	x3, x19
100803d80:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100803d84:     	mov	x23, x0
100803d88:     	str	x22, [sp, #0x58]
100803d8c:     	cbz	x0, 0x100803e2c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x1d8>
100803d90:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100803d94:     	add	x8, x8, #0xf78
100803d98:     	ldr	x22, [x8, #0x48]
100803d9c:     	ldr	x8, [x22]
100803da0:     	add	x8, x8, #0x1
100803da4:     	str	x8, [x22]
100803da8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100803dac:     	ldr	x2, [x8, #0x928]
100803db0:     	mov	x0, x21
100803db4:     	mov	x1, x23
100803db8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100803dbc:     	mov	x26, x0
100803dc0:     	cbz	x0, 0x100803e04 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x1b0>
100803dc4:     	mov	w8, #0x146              ; =326
100803dc8:     	str	w8, [x24, #0x28]
100803dcc:     	mov	x0, x21
100803dd0:     	mov	x1, x26
100803dd4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100803dd8:     	mov	x25, x0
100803ddc:     	ldr	x8, [x26]
100803de0:     	subs	x8, x8, #0x1
100803de4:     	str	x8, [x26]
100803de8:     	b.ne	0x100803dfc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x1a8>
100803dec:     	ldr	x8, [x26, #0x8]
100803df0:     	ldr	x8, [x8, #0x30]
100803df4:     	mov	x0, x26
100803df8:     	blr	x8
100803dfc:     	cbnz	x25, 0x100804178 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x524>
100803e00:     	mov	x26, #0x0               ; =0
100803e04:     	mov	x28, #0x0               ; =0
100803e08:     	mov	x27, #0x0               ; =0
100803e0c:     	ldr	q0, [x21, #0x60]
100803e10:     	stur	q0, [x29, #-0x70]
100803e14:     	ldr	x8, [x21, #0x70]
100803e18:     	stur	x8, [x29, #-0x60]
100803e1c:     	stp	xzr, xzr, [x21, #0x68]
100803e20:     	str	xzr, [x21, #0x60]
100803e24:     	mov	w25, #0x146             ; =326
100803e28:     	b	0x100803e58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x204>
100803e2c:     	mov	x26, #0x0               ; =0
100803e30:     	mov	x28, #0x0               ; =0
100803e34:     	mov	x27, #0x0               ; =0
100803e38:     	mov	x22, #0x0               ; =0
100803e3c:     	ldr	q0, [x21, #0x60]
100803e40:     	stur	q0, [x29, #-0x70]
100803e44:     	ldr	x8, [x21, #0x70]
100803e48:     	stur	x8, [x29, #-0x60]
100803e4c:     	stp	xzr, xzr, [x21, #0x68]
100803e50:     	str	xzr, [x21, #0x60]
100803e54:     	mov	w25, #0x144             ; =324
100803e58:     	ldur	x20, [x29, #-0x60]
100803e5c:     	cbz	x20, 0x100803e94 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x240>
100803e60:     	ldr	x8, [x20, #0x18]
100803e64:     	cmp	x8, x24
100803e68:     	b.eq	0x100803ed4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x280>
100803e6c:     	mov	x0, x24
100803e70:     	mov	x1, x25
100803e74:     	bl	0x102443930 <_MAKE_TRACEBACK>
100803e78:     	str	x20, [x0, #0x10]
100803e7c:     	ldr	x8, [x20]
100803e80:     	add	x8, x8, #0x1
100803e84:     	str	x8, [x20]
100803e88:     	ldur	x8, [x29, #-0x60]
100803e8c:     	cbnz	x8, 0x100803ea8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x254>
100803e90:     	b	0x100803ed0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x27c>
100803e94:     	mov	x0, x24
100803e98:     	mov	x1, x25
100803e9c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100803ea0:     	ldur	x8, [x29, #-0x60]
100803ea4:     	cbz	x8, 0x100803ed0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x27c>
100803ea8:     	ldr	x9, [x8]
100803eac:     	subs	x9, x9, #0x1
100803eb0:     	str	x9, [x8]
100803eb4:     	b.ne	0x100803ed0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x27c>
100803eb8:     	ldr	x9, [x8, #0x8]
100803ebc:     	ldr	x9, [x9, #0x30]
100803ec0:     	mov	x20, x0
100803ec4:     	mov	x0, x8
100803ec8:     	blr	x9
100803ecc:     	mov	x0, x20
100803ed0:     	stur	x0, [x29, #-0x60]
100803ed4:     	stp	x28, x26, [sp, #0x28]
100803ed8:     	stp	x22, x27, [sp, #0x18]
100803edc:     	stp	x19, x23, [sp, #0x8]
100803ee0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100803ee4:     	add	x1, x1, #0xbb8
100803ee8:     	ldr	x20, [sp, #0x58]
100803eec:     	str	x20, [sp]
100803ef0:     	mov	x0, x24
100803ef4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100803ef8:     	adrp	x25, 0x102604000 <__MergedGlobals.83+0x480>
100803efc:     	ldr	x0, [x25, #0x5c0]
100803f00:     	cmp	x24, x0
100803f04:     	b.ne	0x100803f28 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x2d4>
100803f08:     	ldr	x8, [x0]
100803f0c:     	subs	x8, x8, #0x1
100803f10:     	str	x8, [x0]
100803f14:     	b.ne	0x100803f24 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x2d0>
100803f18:     	ldr	x8, [x0, #0x8]
100803f1c:     	ldr	x8, [x8, #0x30]
100803f20:     	blr	x8
100803f24:     	str	xzr, [x25, #0x5c0]
100803f28:     	ldr	x8, [x21, #0x38]
100803f2c:     	ldr	x9, [x8, #0x8]
100803f30:     	ldp	x24, x9, [x9, #0x28]
100803f34:     	str	x9, [x8, #0x8]
100803f38:     	mov	w8, #-0x1               ; =-1
100803f3c:     	str	w8, [x24, #0x40]
100803f40:     	ldr	x0, [x24, #0x10]
100803f44:     	cbz	x0, 0x100803f5c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x308>
100803f48:     	str	xzr, [x24, #0x10]
100803f4c:     	ldr	x8, [x0]
100803f50:     	subs	x8, x8, #0x1
100803f54:     	str	x8, [x0]
100803f58:     	b.eq	0x100804158 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x504>
100803f5c:     	ldr	x8, [x24]
100803f60:     	subs	x8, x8, #0x1
100803f64:     	str	x8, [x24]
100803f68:     	b.ne	0x100803f7c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x328>
100803f6c:     	ldr	x8, [x24, #0x8]
100803f70:     	ldr	x8, [x8, #0x30]
100803f74:     	mov	x0, x24
100803f78:     	blr	x8
100803f7c:     	str	xzr, [x24, #0x88]
100803f80:     	ldur	q0, [x29, #-0x70]
100803f84:     	str	q0, [sp, #0x60]
100803f88:     	ldur	x8, [x29, #-0x60]
100803f8c:     	str	x8, [sp, #0x70]
100803f90:     	stp	xzr, xzr, [x29, #-0x70]
100803f94:     	stur	xzr, [x29, #-0x60]
100803f98:     	cbz	x23, 0x100803fbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x368>
100803f9c:     	ldr	x8, [x23]
100803fa0:     	subs	x8, x8, #0x1
100803fa4:     	str	x8, [x23]
100803fa8:     	b.ne	0x100803fbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x368>
100803fac:     	ldr	x8, [x23, #0x8]
100803fb0:     	ldr	x8, [x8, #0x30]
100803fb4:     	mov	x0, x23
100803fb8:     	blr	x8
100803fbc:     	cbz	x22, 0x100803fe0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x38c>
100803fc0:     	ldr	x8, [x22]
100803fc4:     	subs	x8, x8, #0x1
100803fc8:     	str	x8, [x22]
100803fcc:     	b.ne	0x100803fe0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x38c>
100803fd0:     	ldr	x8, [x22, #0x8]
100803fd4:     	ldr	x8, [x8, #0x30]
100803fd8:     	mov	x0, x22
100803fdc:     	blr	x8
100803fe0:     	cbz	x27, 0x100804004 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x3b0>
100803fe4:     	ldr	x8, [x27]
100803fe8:     	subs	x8, x8, #0x1
100803fec:     	str	x8, [x27]
100803ff0:     	b.ne	0x100804004 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x3b0>
100803ff4:     	ldr	x8, [x27, #0x8]
100803ff8:     	ldr	x8, [x8, #0x30]
100803ffc:     	mov	x0, x27
100804000:     	blr	x8
100804004:     	cbz	x28, 0x100804028 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x3d4>
100804008:     	ldr	x8, [x28]
10080400c:     	subs	x8, x8, #0x1
100804010:     	str	x8, [x28]
100804014:     	b.ne	0x100804028 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x3d4>
100804018:     	ldr	x8, [x28, #0x8]
10080401c:     	ldr	x8, [x8, #0x30]
100804020:     	mov	x0, x28
100804024:     	blr	x8
100804028:     	cbz	x26, 0x10080404c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x3f8>
10080402c:     	ldr	x8, [x26]
100804030:     	subs	x8, x8, #0x1
100804034:     	str	x8, [x26]
100804038:     	b.ne	0x10080404c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x3f8>
10080403c:     	ldr	x8, [x26, #0x8]
100804040:     	ldr	x8, [x8, #0x30]
100804044:     	mov	x0, x26
100804048:     	blr	x8
10080404c:     	ldr	q0, [sp, #0x60]
100804050:     	stur	q0, [x29, #-0x70]
100804054:     	ldr	x8, [sp, #0x70]
100804058:     	stur	x8, [x29, #-0x60]
10080405c:     	ldr	x8, [x20]
100804060:     	subs	x8, x8, #0x1
100804064:     	str	x8, [x20]
100804068:     	b.eq	0x100804124 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x4d0>
10080406c:     	ldr	x8, [x19]
100804070:     	subs	x8, x8, #0x1
100804074:     	str	x8, [x19]
100804078:     	b.eq	0x100804144 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x4f0>
10080407c:     	ldur	x8, [x29, #-0x60]
100804080:     	ldp	x0, x20, [x21, #0x60]
100804084:     	ldr	x19, [x21, #0x70]
100804088:     	ldur	q0, [x29, #-0x70]
10080408c:     	str	q0, [x21, #0x60]
100804090:     	str	x8, [x21, #0x70]
100804094:     	cbz	x0, 0x1008040b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x460>
100804098:     	ldr	x8, [x0]
10080409c:     	subs	x8, x8, #0x1
1008040a0:     	str	x8, [x0]
1008040a4:     	b.ne	0x1008040b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x460>
1008040a8:     	ldr	x8, [x0, #0x8]
1008040ac:     	ldr	x8, [x8, #0x30]
1008040b0:     	blr	x8
1008040b4:     	cbz	x20, 0x1008040d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x484>
1008040b8:     	ldr	x8, [x20]
1008040bc:     	subs	x8, x8, #0x1
1008040c0:     	str	x8, [x20]
1008040c4:     	b.ne	0x1008040d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x484>
1008040c8:     	ldr	x8, [x20, #0x8]
1008040cc:     	ldr	x8, [x8, #0x30]
1008040d0:     	mov	x0, x20
1008040d4:     	blr	x8
1008040d8:     	mov	x22, #0x0               ; =0
1008040dc:     	cbz	x19, 0x100804100 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x4ac>
1008040e0:     	ldr	x8, [x19]
1008040e4:     	subs	x8, x8, #0x1
1008040e8:     	str	x8, [x19]
1008040ec:     	b.ne	0x100804100 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x4ac>
1008040f0:     	ldr	x8, [x19, #0x8]
1008040f4:     	ldr	x8, [x8, #0x30]
1008040f8:     	mov	x0, x19
1008040fc:     	blr	x8
100804100:     	mov	x0, x22
100804104:     	ldp	x29, x30, [sp, #0x150]
100804108:     	ldp	x20, x19, [sp, #0x140]
10080410c:     	ldp	x22, x21, [sp, #0x130]
100804110:     	ldp	x24, x23, [sp, #0x120]
100804114:     	ldp	x26, x25, [sp, #0x110]
100804118:     	ldp	x28, x27, [sp, #0x100]
10080411c:     	add	sp, sp, #0x160
100804120:     	ret
100804124:     	ldr	x8, [x20, #0x8]
100804128:     	ldr	x8, [x8, #0x30]
10080412c:     	mov	x0, x20
100804130:     	blr	x8
100804134:     	ldr	x8, [x19]
100804138:     	subs	x8, x8, #0x1
10080413c:     	str	x8, [x19]
100804140:     	b.ne	0x10080407c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x428>
100804144:     	ldr	x8, [x19, #0x8]
100804148:     	ldr	x8, [x8, #0x30]
10080414c:     	mov	x0, x19
100804150:     	blr	x8
100804154:     	b	0x10080407c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x428>
100804158:     	ldr	x8, [x0, #0x8]
10080415c:     	ldr	x8, [x8, #0x30]
100804160:     	blr	x8
100804164:     	ldr	x8, [x24]
100804168:     	subs	x8, x8, #0x1
10080416c:     	str	x8, [x24]
100804170:     	b.ne	0x100803f7c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x328>
100804174:     	b	0x100803f6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x318>
100804178:     	mov	x0, x25
10080417c:     	bl	0x10249ee14 <_MAKE_ITERATOR>
100804180:     	ldr	x8, [x25]
100804184:     	subs	x8, x8, #0x1
100804188:     	str	x8, [x25]
10080418c:     	str	x0, [sp, #0x48]
100804190:     	b.ne	0x1008041a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x554>
100804194:     	ldr	x8, [x25, #0x8]
100804198:     	ldr	x8, [x8, #0x30]
10080419c:     	mov	x0, x25
1008041a0:     	blr	x8
1008041a4:     	ldr	x0, [sp, #0x48]
1008041a8:     	cbz	x0, 0x100803e00 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x1ac>
1008041ac:     	mov	x26, #0x0               ; =0
1008041b0:     	mov	x27, #0x0               ; =0
1008041b4:     	mov	x25, #0x0               ; =0
1008041b8:     	str	x23, [sp, #0x40]
1008041bc:     	ldr	x20, [sp, #0x58]
1008041c0:     	mov	x28, x27
1008041c4:     	mov	x27, x25
1008041c8:     	ldr	x0, [sp, #0x48]
1008041cc:     	ldr	x8, [x0, #0x8]
1008041d0:     	ldr	x8, [x8, #0xe0]
1008041d4:     	cbz	x8, 0x100804880 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xc2c>
1008041d8:     	blr	x8
1008041dc:     	cbz	x0, 0x100804890 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xc3c>
1008041e0:     	mov	x25, x0
1008041e4:     	cbz	x27, 0x100804238 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x5e4>
1008041e8:     	ldr	x8, [x27]
1008041ec:     	subs	x8, x8, #0x1
1008041f0:     	str	x8, [x27]
1008041f4:     	b.ne	0x100804208 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x5b4>
1008041f8:     	ldr	x8, [x27, #0x8]
1008041fc:     	ldr	x8, [x8, #0x30]
100804200:     	mov	x0, x27
100804204:     	blr	x8
100804208:     	ldr	x8, [x25]
10080420c:     	add	x8, x8, #0x1
100804210:     	str	x8, [x25]
100804214:     	ldr	x8, [x27]
100804218:     	subs	x8, x8, #0x1
10080421c:     	str	x8, [x27]
100804220:     	b.ne	0x100804244 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x5f0>
100804224:     	ldr	x8, [x27, #0x8]
100804228:     	ldr	x8, [x8, #0x30]
10080422c:     	mov	x0, x27
100804230:     	blr	x8
100804234:     	b	0x100804244 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x5f0>
100804238:     	ldr	x8, [x25]
10080423c:     	add	x8, x8, #0x1
100804240:     	str	x8, [x25]
100804244:     	bl	0x100803594 <_module_var_accessor_backend$services$cli_providers$codex_cli_adapter$json>
100804248:     	str	x25, [sp, #0x50]
10080424c:     	cbz	x0, 0x1008043fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x7a8>
100804250:     	mov	x1, x0
100804254:     	mov	w8, #0x148              ; =328
100804258:     	str	w8, [x24, #0x28]
10080425c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100804260:     	ldr	x2, [x8, #0x940]
100804264:     	mov	x0, x21
100804268:     	mov	x3, x25
10080426c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100804270:     	cbnz	x0, 0x100804414 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x7c0>
100804274:     	ldr	q0, [x21, #0x60]
100804278:     	stur	q0, [x29, #-0x70]
10080427c:     	ldr	x8, [x21, #0x70]
100804280:     	stur	x8, [x29, #-0x60]
100804284:     	stp	xzr, xzr, [x21, #0x68]
100804288:     	stur	xzr, [x21, #0x60]
10080428c:     	ldur	q0, [x29, #-0x70]
100804290:     	stur	q0, [x29, #-0x90]
100804294:     	ldur	x8, [x29, #-0x60]
100804298:     	stur	x8, [x29, #-0x80]
10080429c:     	stp	xzr, xzr, [x29, #-0x68]
1008042a0:     	stur	xzr, [x29, #-0x70]
1008042a4:     	ldr	x23, [x21, #0x140]
1008042a8:     	cbz	x23, 0x1008042b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x664>
1008042ac:     	ldr	x8, [x23]
1008042b0:     	add	x8, x8, #0x1
1008042b4:     	str	x8, [x23]
1008042b8:     	ldur	x20, [x29, #-0x80]
1008042bc:     	mov	x0, x24
1008042c0:     	mov	w1, #0x148              ; =328
1008042c4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008042c8:     	cbz	x20, 0x1008042dc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x688>
1008042cc:     	str	x20, [x0, #0x10]
1008042d0:     	ldr	x8, [x20]
1008042d4:     	add	x8, x8, #0x1
1008042d8:     	str	x8, [x20]
1008042dc:     	ldur	x8, [x29, #-0x80]
1008042e0:     	cbz	x8, 0x10080430c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x6b8>
1008042e4:     	ldr	x9, [x8]
1008042e8:     	subs	x9, x9, #0x1
1008042ec:     	str	x9, [x8]
1008042f0:     	b.ne	0x10080430c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x6b8>
1008042f4:     	ldr	x9, [x8, #0x8]
1008042f8:     	ldr	x9, [x9, #0x30]
1008042fc:     	mov	x20, x0
100804300:     	mov	x0, x8
100804304:     	blr	x9
100804308:     	mov	x0, x20
10080430c:     	stur	x0, [x29, #-0x80]
100804310:     	sub	x1, x29, #0x90
100804314:     	mov	x0, x21
100804318:     	bl	0x1008036b8 <_PUBLISH_CURRENT_EXCEPTION>
10080431c:     	ldr	x8, [x21, #0x140]
100804320:     	ldr	x25, [x8, #0x8]
100804324:     	bl	0x100803594 <_module_var_accessor_backend$services$cli_providers$codex_cli_adapter$json>
100804328:     	cbz	x0, 0x100804b00 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xeac>
10080432c:     	mov	x1, x0
100804330:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100804334:     	ldr	x2, [x8, #0x948]
100804338:     	mov	x0, x21
10080433c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100804340:     	cbz	x0, 0x100804744 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xaf0>
100804344:     	mov	x27, x0
100804348:     	mov	x0, x21
10080434c:     	mov	w1, #0x2                ; =2
100804350:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100804354:     	mov	x20, x0
100804358:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080435c:     	ldr	x8, [x8, #0x1c0]
100804360:     	ldr	x8, [x8]
100804364:     	ldr	x9, [x8]
100804368:     	add	x9, x9, #0x1
10080436c:     	str	x9, [x8]
100804370:     	stp	x27, x8, [x0, #0x18]
100804374:     	mov	x0, x21
100804378:     	mov	x1, x25
10080437c:     	mov	x2, x20
100804380:     	bl	0x1008037f8 <_EXCEPTION_MATCH_BOOL>
100804384:     	ldr	x9, [x20]
100804388:     	subs	x9, x9, #0x1
10080438c:     	str	x9, [x20]
100804390:     	b.ne	0x1008043b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x75c>
100804394:     	mov	x8, x20
100804398:     	ldr	x9, [x20, #0x8]
10080439c:     	ldr	x9, [x9, #0x30]
1008043a0:     	mov	x20, x0
1008043a4:     	mov	x0, x8
1008043a8:     	blr	x9
1008043ac:     	mov	x0, x20
1008043b0:     	ldp	x25, x20, [sp, #0x50]
1008043b4:     	cbz	w0, 0x100804824 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xbd0>
1008043b8:     	cmn	w0, #0x1
1008043bc:     	b.eq	0x100804744 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xaf0>
1008043c0:     	ldr	x0, [x21, #0x140]
1008043c4:     	str	x23, [x21, #0x140]
1008043c8:     	mov	x27, x25
1008043cc:     	ldr	x23, [sp, #0x40]
1008043d0:     	cbz	x0, 0x1008041c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x574>
1008043d4:     	ldr	x8, [x0]
1008043d8:     	mov	x27, x25
1008043dc:     	subs	x8, x8, #0x1
1008043e0:     	str	x8, [x0]
1008043e4:     	b.ne	0x1008041c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x574>
1008043e8:     	ldr	x8, [x0, #0x8]
1008043ec:     	ldr	x8, [x8, #0x30]
1008043f0:     	blr	x8
1008043f4:     	mov	x27, x25
1008043f8:     	b	0x1008041c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x574>
1008043fc:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100804400:     	ldr	x2, [x8, #0x938]
100804404:     	sub	x1, x29, #0x70
100804408:     	mov	x0, x21
10080440c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100804410:     	b	0x10080428c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x638>
100804414:     	cbz	x28, 0x100804440 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x7ec>
100804418:     	ldr	x8, [x28]
10080441c:     	subs	x8, x8, #0x1
100804420:     	str	x8, [x28]
100804424:     	b.ne	0x100804440 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x7ec>
100804428:     	ldr	x8, [x28, #0x8]
10080442c:     	ldr	x8, [x8, #0x30]
100804430:     	mov	x27, x0
100804434:     	mov	x0, x28
100804438:     	blr	x8
10080443c:     	mov	x0, x27
100804440:     	mov	x27, x0
100804444:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100804448:     	ldr	x1, [x1, #0x98]
10080444c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100804450:     	cbz	w0, 0x1008041c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x56c>
100804454:     	cmn	w0, #0x1
100804458:     	b.eq	0x100804858 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xc04>
10080445c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100804460:     	add	x8, x8, #0xf78
100804464:     	ldr	x2, [x8, #0x160]
100804468:     	mov	x0, x21
10080446c:     	mov	x1, x27
100804470:     	mov	x28, x27
100804474:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100804478:     	cbz	x0, 0x100804b38 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xee4>
10080447c:     	mov	x25, x0
100804480:     	mov	w8, #0x14d              ; =333
100804484:     	str	w8, [x24, #0x28]
100804488:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080448c:     	ldr	x2, [x8, #0x980]
100804490:     	mov	x0, x21
100804494:     	mov	x1, x25
100804498:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10080449c:     	ldr	x8, [x25]
1008044a0:     	subs	x8, x8, #0x1
1008044a4:     	str	x8, [x25]
1008044a8:     	b.ne	0x1008044c4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x870>
1008044ac:     	ldr	x8, [x25, #0x8]
1008044b0:     	ldr	x8, [x8, #0x30]
1008044b4:     	mov	x20, x0
1008044b8:     	mov	x0, x25
1008044bc:     	blr	x8
1008044c0:     	mov	x0, x20
1008044c4:     	str	x0, [sp, #0x38]
1008044c8:     	cbz	x0, 0x100804b38 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xee4>
1008044cc:     	cbz	x26, 0x1008044f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x89c>
1008044d0:     	ldr	x8, [x26]
1008044d4:     	subs	x8, x8, #0x1
1008044d8:     	str	x8, [x26]
1008044dc:     	b.ne	0x1008044f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x89c>
1008044e0:     	ldr	x8, [x26, #0x8]
1008044e4:     	ldr	x8, [x8, #0x30]
1008044e8:     	mov	x0, x26
1008044ec:     	blr	x8
1008044f0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008044f4:     	add	x8, x8, #0xf78
1008044f8:     	ldr	x2, [x8, #0x160]
1008044fc:     	mov	x0, x21
100804500:     	mov	x1, x28
100804504:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100804508:     	cbz	x0, 0x100804b18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xec4>
10080450c:     	mov	x26, x0
100804510:     	mov	w8, #0x14e              ; =334
100804514:     	str	w8, [x24, #0x28]
100804518:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080451c:     	ldr	x2, [x8, #0x960]
100804520:     	mov	x0, x21
100804524:     	mov	x1, x26
100804528:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10080452c:     	mov	x25, x0
100804530:     	ldr	x8, [x26]
100804534:     	subs	x8, x8, #0x1
100804538:     	str	x8, [x26]
10080453c:     	b.ne	0x100804550 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x8fc>
100804540:     	ldr	x8, [x26, #0x8]
100804544:     	ldr	x8, [x8, #0x30]
100804548:     	mov	x0, x26
10080454c:     	blr	x8
100804550:     	cbz	x25, 0x100804b18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xec4>
100804554:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100804558:     	ldr	x0, [x8, #0x9e8]
10080455c:     	mov	x1, x25
100804560:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
100804564:     	ldr	x8, [x25]
100804568:     	subs	x8, x8, #0x1
10080456c:     	str	x8, [x25]
100804570:     	b.ne	0x10080458c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x938>
100804574:     	ldr	x8, [x25, #0x8]
100804578:     	ldr	x8, [x8, #0x30]
10080457c:     	mov	x20, x0
100804580:     	mov	x0, x25
100804584:     	blr	x8
100804588:     	mov	x0, x20
10080458c:     	cmp	w0, #0x1
100804590:     	b.eq	0x100804664 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xa10>
100804594:     	cmn	w0, #0x1
100804598:     	b.eq	0x100804b18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xec4>
10080459c:     	ldr	x0, [sp, #0x38]
1008045a0:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008045a4:     	ldr	x1, [x1, #0x98]
1008045a8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1008045ac:     	cbz	w0, 0x1008046bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xa68>
1008045b0:     	cmn	w0, #0x1
1008045b4:     	b.eq	0x100804b58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xf04>
1008045b8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008045bc:     	add	x8, x8, #0xf78
1008045c0:     	ldr	x2, [x8, #0x160]
1008045c4:     	mov	x0, x21
1008045c8:     	ldr	x1, [sp, #0x38]
1008045cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008045d0:     	cbz	x0, 0x100804b58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xf04>
1008045d4:     	mov	x26, x0
1008045d8:     	mov	w8, #0x14f              ; =335
1008045dc:     	str	w8, [x24, #0x28]
1008045e0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008045e4:     	ldr	x2, [x8, #0x960]
1008045e8:     	mov	x0, x21
1008045ec:     	mov	x1, x26
1008045f0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1008045f4:     	mov	x25, x0
1008045f8:     	ldr	x8, [x26]
1008045fc:     	subs	x8, x8, #0x1
100804600:     	str	x8, [x26]
100804604:     	b.ne	0x100804618 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x9c4>
100804608:     	ldr	x8, [x26, #0x8]
10080460c:     	ldr	x8, [x8, #0x30]
100804610:     	mov	x0, x26
100804614:     	blr	x8
100804618:     	cbz	x25, 0x100804b58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xf04>
10080461c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100804620:     	ldr	x1, [x8, #0x978]
100804624:     	mov	x0, x25
100804628:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10080462c:     	mov	x26, x0
100804630:     	ldr	x8, [x25]
100804634:     	subs	x8, x8, #0x1
100804638:     	str	x8, [x25]
10080463c:     	b.ne	0x100804650 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x9fc>
100804640:     	ldr	x8, [x25, #0x8]
100804644:     	ldr	x8, [x8, #0x30]
100804648:     	mov	x0, x25
10080464c:     	blr	x8
100804650:     	cmp	w26, #0x1
100804654:     	b.eq	0x100804664 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xa10>
100804658:     	cmn	w26, #0x1
10080465c:     	b.ne	0x1008046bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xa68>
100804660:     	b	0x100804b58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xf04>
100804664:     	ldr	x8, [sp, #0x58]
100804668:     	cbz	x8, 0x100804b78 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xf24>
10080466c:     	mov	w8, #0x151              ; =337
100804670:     	str	w8, [x24, #0x28]
100804674:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100804678:     	ldr	x2, [x8, #0x970]
10080467c:     	mov	x0, x21
100804680:     	ldr	x1, [sp, #0x58]
100804684:     	mov	x3, x28
100804688:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10080468c:     	cbz	x0, 0x100804c58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x1004>
100804690:     	mov	x25, x0
100804694:     	cbz	x22, 0x1008046b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xa64>
100804698:     	ldr	x8, [x22]
10080469c:     	subs	x8, x8, #0x1
1008046a0:     	str	x8, [x22]
1008046a4:     	b.ne	0x1008046b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xa64>
1008046a8:     	ldr	x8, [x22, #0x8]
1008046ac:     	ldr	x8, [x8, #0x30]
1008046b0:     	mov	x0, x22
1008046b4:     	blr	x8
1008046b8:     	mov	x22, x25
1008046bc:     	ldr	x20, [x21, #0x10]
1008046c0:     	ldr	x8, [x20, #0x28]
1008046c4:     	add	x8, x8, #0x160
1008046c8:     	ldar	w8, [x8]
1008046cc:     	cbnz	w8, 0x1008046dc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xa88>
1008046d0:     	add	x8, x20, #0x78
1008046d4:     	ldar	w8, [x8]
1008046d8:     	cbz	w8, 0x1008046ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xa98>
1008046dc:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1008046e0:     	tbz	w0, #0x1f, 0x1008046ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xa98>
1008046e4:     	ldur	x8, [x21, #0x60]
1008046e8:     	cbnz	x8, 0x100804728 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xad4>
1008046ec:     	add	x8, x20, #0x68
1008046f0:     	ldar	w8, [x8]
1008046f4:     	cbz	w8, 0x100804704 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xab0>
1008046f8:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1008046fc:     	mov	x0, x21
100804700:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100804704:     	ldr	x1, [x21, #0x90]
100804708:     	ldr	x25, [sp, #0x50]
10080470c:     	mov	x27, x28
100804710:     	ldp	x26, x23, [sp, #0x38]
100804714:     	cbz	x1, 0x1008041bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x568>
100804718:     	str	xzr, [x21, #0x90]
10080471c:     	mov	x0, x21
100804720:     	bl	0x1007fa878 <_SET_CURRENT_EXCEPTION_TYPE0>
100804724:     	ldr	x8, [x21, #0x60]
100804728:     	stur	x8, [x29, #-0x70]
10080472c:     	ldur	q0, [x21, #0x68]
100804730:     	stur	q0, [x29, #-0x68]
100804734:     	stp	xzr, xzr, [x21, #0x60]
100804738:     	stur	xzr, [x21, #0x70]
10080473c:     	mov	w25, #0x146             ; =326
100804740:     	b	0x100804c74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x1020>
100804744:     	ldr	q0, [x21, #0x60]
100804748:     	stur	q0, [x29, #-0x70]
10080474c:     	ldr	x8, [x21, #0x70]
100804750:     	stur	x8, [x29, #-0x60]
100804754:     	stp	xzr, xzr, [x21, #0x68]
100804758:     	stur	xzr, [x21, #0x60]
10080475c:     	mov	w25, #0x149             ; =329
100804760:     	ldur	q0, [x29, #-0x70]
100804764:     	str	q0, [sp, #0xa0]
100804768:     	ldur	x8, [x29, #-0x60]
10080476c:     	str	x8, [sp, #0xb0]
100804770:     	stp	xzr, xzr, [x29, #-0x68]
100804774:     	stur	xzr, [x29, #-0x70]
100804778:     	ldr	x0, [x21, #0x140]
10080477c:     	str	x23, [x21, #0x140]
100804780:     	cbz	x0, 0x1008047a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xb4c>
100804784:     	ldr	x8, [x0]
100804788:     	subs	x8, x8, #0x1
10080478c:     	str	x8, [x0]
100804790:     	b.ne	0x1008047a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xb4c>
100804794:     	ldr	x8, [x0, #0x8]
100804798:     	ldr	x8, [x8, #0x30]
10080479c:     	blr	x8
1008047a0:     	ldr	q0, [sp, #0xa0]
1008047a4:     	stur	q0, [x29, #-0x70]
1008047a8:     	ldr	x8, [sp, #0xb0]
1008047ac:     	stur	x8, [x29, #-0x60]
1008047b0:     	ldp	x23, x0, [sp, #0x40]
1008047b4:     	ldur	q0, [x29, #-0x70]
1008047b8:     	str	q0, [sp, #0x80]
1008047bc:     	ldur	x8, [x29, #-0x60]
1008047c0:     	str	x8, [sp, #0x90]
1008047c4:     	stp	xzr, xzr, [x29, #-0x68]
1008047c8:     	stur	xzr, [x29, #-0x70]
1008047cc:     	ldr	x27, [sp, #0x50]
1008047d0:     	ldr	x8, [x27]
1008047d4:     	subs	x8, x8, #0x1
1008047d8:     	str	x8, [x27]
1008047dc:     	b.ne	0x1008047f4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xba0>
1008047e0:     	ldr	x8, [x27, #0x8]
1008047e4:     	ldr	x8, [x8, #0x30]
1008047e8:     	mov	x0, x27
1008047ec:     	blr	x8
1008047f0:     	ldr	x0, [sp, #0x48]
1008047f4:     	ldr	x8, [x0]
1008047f8:     	subs	x8, x8, #0x1
1008047fc:     	str	x8, [x0]
100804800:     	b.ne	0x100804810 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xbbc>
100804804:     	ldr	x8, [x0, #0x8]
100804808:     	ldr	x8, [x8, #0x30]
10080480c:     	blr	x8
100804810:     	ldr	q0, [sp, #0x80]
100804814:     	stur	q0, [x29, #-0x70]
100804818:     	ldr	x8, [sp, #0x90]
10080481c:     	stur	x8, [x29, #-0x60]
100804820:     	b	0x100803e58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x204>
100804824:     	sub	x1, x29, #0x70
100804828:     	mov	x0, x21
10080482c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100804830:     	tbz	w0, #0x0, 0x100804c7c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x1028>
100804834:     	mov	w25, #0x0               ; =0
100804838:     	ldur	x8, [x29, #-0x60]
10080483c:     	cbz	x8, 0x100804760 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xb0c>
100804840:     	ldr	x9, [x8, #0x18]
100804844:     	cmp	x9, x24
100804848:     	b.ne	0x100804760 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xb0c>
10080484c:     	ldr	w8, [x8, #0x24]
100804850:     	str	w8, [x24, #0x28]
100804854:     	b	0x100804760 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xb0c>
100804858:     	ldr	q0, [x21, #0x60]
10080485c:     	stur	q0, [x29, #-0x70]
100804860:     	ldr	x8, [x21, #0x70]
100804864:     	stur	x8, [x29, #-0x60]
100804868:     	stp	xzr, xzr, [x21, #0x68]
10080486c:     	stur	xzr, [x21, #0x60]
100804870:     	mov	w25, #0x14b             ; =331
100804874:     	mov	x28, x27
100804878:     	ldr	x0, [sp, #0x48]
10080487c:     	b	0x1008047b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xb60>
100804880:     	mov	x1, x0
100804884:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100804888:     	add	x0, x0, #0x9c7
10080488c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100804890:     	mov	x0, x21
100804894:     	bl	0x1007fa400 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100804898:     	tbz	w0, #0x0, 0x10080496c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xd18>
10080489c:     	cbz	x27, 0x1008048c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xc6c>
1008048a0:     	ldr	x8, [x27]
1008048a4:     	subs	x8, x8, #0x1
1008048a8:     	str	x8, [x27]
1008048ac:     	b.ne	0x1008048c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xc6c>
1008048b0:     	ldr	x8, [x27, #0x8]
1008048b4:     	ldr	x8, [x8, #0x30]
1008048b8:     	mov	x0, x27
1008048bc:     	blr	x8
1008048c0:     	ldr	x0, [sp, #0x48]
1008048c4:     	ldr	x8, [x0]
1008048c8:     	subs	x8, x8, #0x1
1008048cc:     	str	x8, [x0]
1008048d0:     	b.ne	0x1008048e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xc8c>
1008048d4:     	ldr	x8, [x0, #0x8]
1008048d8:     	ldr	x8, [x8, #0x30]
1008048dc:     	blr	x8
1008048e0:     	cbz	x22, 0x1008049c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xd6c>
1008048e4:     	ldr	x8, [x22]
1008048e8:     	add	x8, x8, #0x1
1008048ec:     	str	x8, [x22]
1008048f0:     	ldr	x8, [x21, #0x38]
1008048f4:     	ldr	x9, [x8, #0x8]
1008048f8:     	ldp	x21, x9, [x9, #0x28]
1008048fc:     	str	x9, [x8, #0x8]
100804900:     	mov	w8, #-0x1               ; =-1
100804904:     	str	w8, [x21, #0x40]
100804908:     	ldr	x0, [x21, #0x10]
10080490c:     	cbz	x0, 0x100804930 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xcdc>
100804910:     	str	xzr, [x21, #0x10]
100804914:     	ldr	x8, [x0]
100804918:     	subs	x8, x8, #0x1
10080491c:     	str	x8, [x0]
100804920:     	b.ne	0x100804930 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xcdc>
100804924:     	ldr	x8, [x0, #0x8]
100804928:     	ldr	x8, [x8, #0x30]
10080492c:     	blr	x8
100804930:     	ldr	x8, [x21]
100804934:     	subs	x8, x8, #0x1
100804938:     	str	x8, [x21]
10080493c:     	b.eq	0x100804a1c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xdc8>
100804940:     	str	xzr, [x21, #0x88]
100804944:     	ldr	x8, [x23]
100804948:     	subs	x8, x8, #0x1
10080494c:     	str	x8, [x23]
100804950:     	b.eq	0x100804a40 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xdec>
100804954:     	ldr	x8, [x22]
100804958:     	subs	x8, x8, #0x1
10080495c:     	str	x8, [x22]
100804960:     	b.eq	0x100804a60 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xe0c>
100804964:     	cbnz	x27, 0x100804a74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xe20>
100804968:     	b	0x100804a94 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xe40>
10080496c:     	ldr	q0, [x21, #0x60]
100804970:     	stur	q0, [x29, #-0x70]
100804974:     	ldr	x8, [x21, #0x70]
100804978:     	stur	x8, [x29, #-0x60]
10080497c:     	stp	xzr, xzr, [x21, #0x68]
100804980:     	stur	xzr, [x21, #0x60]
100804984:     	mov	w25, #0x146             ; =326
100804988:     	ldur	q0, [x29, #-0x70]
10080498c:     	str	q0, [sp, #0x80]
100804990:     	ldur	x8, [x29, #-0x60]
100804994:     	str	x8, [sp, #0x90]
100804998:     	stp	xzr, xzr, [x29, #-0x68]
10080499c:     	stur	xzr, [x29, #-0x70]
1008049a0:     	ldr	x0, [sp, #0x48]
1008049a4:     	cbz	x27, 0x1008047f4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xba0>
1008049a8:     	str	x27, [sp, #0x50]
1008049ac:     	ldr	x8, [x27]
1008049b0:     	subs	x8, x8, #0x1
1008049b4:     	str	x8, [x27]
1008049b8:     	b.ne	0x1008047f4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xba0>
1008049bc:     	b	0x1008047e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xb8c>
1008049c0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008049c4:     	ldr	x2, [x8, #0x9f0]
1008049c8:     	sub	x1, x29, #0x70
1008049cc:     	mov	x0, x21
1008049d0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1008049d4:     	ldur	x8, [x29, #-0x70]
1008049d8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008049dc:     	ldr	x9, [x9, #0x388]
1008049e0:     	cmp	x8, x9
1008049e4:     	b.eq	0x100804a04 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xdb0>
1008049e8:     	cbz	x8, 0x100804a04 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xdb0>
1008049ec:     	sub	x1, x29, #0x70
1008049f0:     	sub	x8, x29, #0x70
1008049f4:     	orr	x2, x8, #0x8
1008049f8:     	add	x3, x8, #0x10
1008049fc:     	mov	x0, x21
100804a00:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100804a04:     	ldur	x1, [x29, #-0x68]
100804a08:     	ldr	x0, [x21, #0x140]
100804a0c:     	bl	0x1007fa518 <_CHAIN_EXCEPTION>
100804a10:     	mov	x22, #0x0               ; =0
100804a14:     	mov	w25, #0x152             ; =338
100804a18:     	b	0x100803e58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x204>
100804a1c:     	ldr	x8, [x21, #0x8]
100804a20:     	ldr	x8, [x8, #0x30]
100804a24:     	mov	x0, x21
100804a28:     	blr	x8
100804a2c:     	str	xzr, [x21, #0x88]
100804a30:     	ldr	x8, [x23]
100804a34:     	subs	x8, x8, #0x1
100804a38:     	str	x8, [x23]
100804a3c:     	b.ne	0x100804954 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xd00>
100804a40:     	ldr	x8, [x23, #0x8]
100804a44:     	ldr	x8, [x8, #0x30]
100804a48:     	mov	x0, x23
100804a4c:     	blr	x8
100804a50:     	ldr	x8, [x22]
100804a54:     	subs	x8, x8, #0x1
100804a58:     	str	x8, [x22]
100804a5c:     	b.ne	0x100804964 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xd10>
100804a60:     	ldr	x8, [x22, #0x8]
100804a64:     	ldr	x8, [x8, #0x30]
100804a68:     	mov	x0, x22
100804a6c:     	blr	x8
100804a70:     	cbz	x27, 0x100804a94 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xe40>
100804a74:     	ldr	x8, [x27]
100804a78:     	subs	x8, x8, #0x1
100804a7c:     	str	x8, [x27]
100804a80:     	b.ne	0x100804a94 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xe40>
100804a84:     	ldr	x8, [x27, #0x8]
100804a88:     	ldr	x8, [x8, #0x30]
100804a8c:     	mov	x0, x27
100804a90:     	blr	x8
100804a94:     	cbz	x28, 0x100804ab8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xe64>
100804a98:     	ldr	x8, [x28]
100804a9c:     	subs	x8, x8, #0x1
100804aa0:     	str	x8, [x28]
100804aa4:     	b.ne	0x100804ab8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xe64>
100804aa8:     	ldr	x8, [x28, #0x8]
100804aac:     	ldr	x8, [x8, #0x30]
100804ab0:     	mov	x0, x28
100804ab4:     	blr	x8
100804ab8:     	cbz	x26, 0x100804adc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xe88>
100804abc:     	ldr	x8, [x26]
100804ac0:     	subs	x8, x8, #0x1
100804ac4:     	str	x8, [x26]
100804ac8:     	b.ne	0x100804adc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xe88>
100804acc:     	ldr	x8, [x26, #0x8]
100804ad0:     	ldr	x8, [x8, #0x30]
100804ad4:     	mov	x0, x26
100804ad8:     	blr	x8
100804adc:     	ldr	x8, [x20]
100804ae0:     	subs	x8, x8, #0x1
100804ae4:     	str	x8, [x20]
100804ae8:     	b.ne	0x1008040e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x48c>
100804aec:     	ldr	x8, [x20, #0x8]
100804af0:     	ldr	x8, [x8, #0x30]
100804af4:     	mov	x0, x20
100804af8:     	blr	x8
100804afc:     	b	0x1008040e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x48c>
100804b00:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100804b04:     	ldr	x2, [x8, #0x938]
100804b08:     	sub	x1, x29, #0x70
100804b0c:     	mov	x0, x21
100804b10:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100804b14:     	b	0x10080475c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xb08>
100804b18:     	ldr	q0, [x21, #0x60]
100804b1c:     	stur	q0, [x29, #-0x70]
100804b20:     	ldr	x8, [x21, #0x70]
100804b24:     	stur	x8, [x29, #-0x60]
100804b28:     	stp	xzr, xzr, [x21, #0x68]
100804b2c:     	stur	xzr, [x21, #0x60]
100804b30:     	mov	w25, #0x14e             ; =334
100804b34:     	b	0x100804c74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x1020>
100804b38:     	ldr	q0, [x21, #0x60]
100804b3c:     	stur	q0, [x29, #-0x70]
100804b40:     	ldr	x8, [x21, #0x70]
100804b44:     	stur	x8, [x29, #-0x60]
100804b48:     	stp	xzr, xzr, [x21, #0x68]
100804b4c:     	stur	xzr, [x21, #0x60]
100804b50:     	mov	w25, #0x14d             ; =333
100804b54:     	b	0x1008047b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xb5c>
100804b58:     	ldr	q0, [x21, #0x60]
100804b5c:     	stur	q0, [x29, #-0x70]
100804b60:     	ldr	x8, [x21, #0x70]
100804b64:     	stur	x8, [x29, #-0x60]
100804b68:     	stp	xzr, xzr, [x21, #0x68]
100804b6c:     	stur	xzr, [x21, #0x60]
100804b70:     	mov	w25, #0x14f             ; =335
100804b74:     	b	0x100804c74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x1020>
100804b78:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100804b7c:     	ldr	x2, [x8, #0x7d0]
100804b80:     	sub	x1, x29, #0x70
100804b84:     	mov	x0, x21
100804b88:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100804b8c:     	ldur	x8, [x29, #-0x70]
100804b90:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100804b94:     	ldr	x27, [x27, #0x388]
100804b98:     	cmp	x8, x27
100804b9c:     	b.eq	0x100804bbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xf68>
100804ba0:     	cbz	x8, 0x100804bbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xf68>
100804ba4:     	sub	x1, x29, #0x70
100804ba8:     	sub	x8, x29, #0x70
100804bac:     	orr	x2, x8, #0x8
100804bb0:     	add	x3, x8, #0x10
100804bb4:     	mov	x0, x21
100804bb8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100804bbc:     	ldur	x20, [x29, #-0x68]
100804bc0:     	ldr	x26, [x21, #0x140]
100804bc4:     	mov	w25, #0x151             ; =337
100804bc8:     	cmp	x26, x20
100804bcc:     	b.eq	0x100804c74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x1020>
100804bd0:     	cbz	x26, 0x100804c74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x1020>
100804bd4:     	cmp	x26, x27
100804bd8:     	b.eq	0x100804c74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0x1020>
100804bdc:     	mov	x0, x26
100804be0:     	mov	x8, x0
100804be4:     	ldr	x0, [x0, #0x30]
100804be8:     	cbz	x0, 0x100804c14 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xfc0>
100804bec:     	cmp	x0, x20
100804bf0:     	b.ne	0x100804be0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xf8c>
100804bf4:     	str	xzr, [x8, #0x30]
100804bf8:     	ldr	x8, [x0]
100804bfc:     	subs	x8, x8, #0x1
100804c00:     	str	x8, [x0]
100804c04:     	b.ne	0x100804c14 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xfc0>
100804c08:     	ldr	x8, [x0, #0x8]
100804c0c:     	ldr	x8, [x8, #0x30]
100804c10:     	blr	x8
100804c14:     	ldr	x8, [x26]
100804c18:     	add	x8, x8, #0x1
100804c1c:     	str	x8, [x26]
100804c20:     	ldr	x0, [x20, #0x30]
100804c24:     	str	x26, [x20, #0x30]
100804c28:     	cbz	x0, 0x100804c48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xff4>
100804c2c:     	ldr	x8, [x0]
100804c30:     	subs	x8, x8, #0x1
100804c34:     	str	x8, [x0]
100804c38:     	b.ne	0x100804c48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xff4>
100804c3c:     	ldr	x8, [x0, #0x8]
100804c40:     	ldr	x8, [x8, #0x30]
100804c44:     	blr	x8
100804c48:     	mov	w25, #0x151             ; =337
100804c4c:     	ldr	x27, [sp, #0x50]
100804c50:     	ldp	x26, x23, [sp, #0x38]
100804c54:     	b	0x100804988 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xd34>
100804c58:     	ldr	q0, [x21, #0x60]
100804c5c:     	stur	q0, [x29, #-0x70]
100804c60:     	ldr	x8, [x21, #0x70]
100804c64:     	stur	x8, [x29, #-0x60]
100804c68:     	stp	xzr, xzr, [x21, #0x68]
100804c6c:     	stur	xzr, [x21, #0x60]
100804c70:     	mov	w25, #0x151             ; =337
100804c74:     	ldr	x26, [sp, #0x38]
100804c78:     	b	0x1008047b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xb5c>
100804c7c:     	mov	w25, #0x147             ; =327
100804c80:     	ldur	x8, [x29, #-0x60]
100804c84:     	cbnz	x8, 0x100804840 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xbec>
100804c88:     	b	0x100804760 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__17_parse_generation_failure+0xb0c>

0000000100804c8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation>:
100804c8c:     	sub	sp, sp, #0x140
100804c90:     	stp	x28, x27, [sp, #0xe0]
100804c94:     	stp	x26, x25, [sp, #0xf0]
100804c98:     	stp	x24, x23, [sp, #0x100]
100804c9c:     	stp	x22, x21, [sp, #0x110]
100804ca0:     	stp	x20, x19, [sp, #0x120]
100804ca4:     	stp	x29, x30, [sp, #0x130]
100804ca8:     	add	x29, sp, #0x130
100804cac:     	mov	x21, x0
100804cb0:     	ldp	x20, x19, [x2]
100804cb4:     	stp	xzr, xzr, [x29, #-0x70]
100804cb8:     	stur	xzr, [x29, #-0x60]
100804cbc:     	adrp	x28, 0x102604000 <__MergedGlobals.83+0x480>
100804cc0:     	ldr	x22, [x28, #0x5c8]
100804cc4:     	cbz	x22, 0x100804d04 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x78>
100804cc8:     	ldr	x8, [x22]
100804ccc:     	cmp	x8, #0x2
100804cd0:     	b.lt	0x100804ce0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x54>
100804cd4:     	sub	x8, x8, #0x1
100804cd8:     	str	x8, [x22]
100804cdc:     	b	0x100804d04 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x78>
100804ce0:     	ldr	x9, [x22, #0x10]
100804ce4:     	cbz	x9, 0x100804d2c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xa0>
100804ce8:     	subs	x8, x8, #0x1
100804cec:     	str	x8, [x22]
100804cf0:     	b.ne	0x100804d04 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x78>
100804cf4:     	ldr	x8, [x22, #0x8]
100804cf8:     	ldr	x8, [x8, #0x30]
100804cfc:     	mov	x0, x22
100804d00:     	blr	x8
100804d04:     	adrp	x23, 0x102604000 <__MergedGlobals.83+0x480>
100804d08:     	add	x23, x23, #0x518
100804d0c:     	ldr	x1, [x23]
100804d10:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100804d14:     	ldr	x2, [x8, #0xad0]
100804d18:     	mov	x0, x21
100804d1c:     	mov	w3, #0x30               ; =48
100804d20:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100804d24:     	mov	x22, x0
100804d28:     	str	x0, [x23, #0xb0]
100804d2c:     	ldr	x9, [x21, #0x38]
100804d30:     	add	x10, x22, #0x58
100804d34:     	ldr	x8, [x9, #0x8]
100804d38:     	str	x8, [x22, #0x88]
100804d3c:     	str	x10, [x9, #0x8]
100804d40:     	cbz	x8, 0x100804d8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x100>
100804d44:     	ldrb	w9, [x8, #0x45]
100804d48:     	cmp	w9, #0x1
100804d4c:     	b.eq	0x100804d6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xe0>
100804d50:     	ldr	x9, [x8, #0x38]
100804d54:     	ldr	x10, [x8, #0x20]
100804d58:     	ldrsw	x11, [x10, #0xa8]
100804d5c:     	add	x10, x10, x11, lsl #1
100804d60:     	add	x10, x10, #0xb8
100804d64:     	cmp	x9, x10
100804d68:     	b.lo	0x100804d8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x100>
100804d6c:     	ldr	x9, [x22, #0x80]
100804d70:     	cbz	x9, 0x100804d8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x100>
100804d74:     	ldr	x8, [x8, #0x28]
100804d78:     	str	x8, [x9, #0x10]
100804d7c:     	cbz	x8, 0x100804d8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x100>
100804d80:     	ldr	x9, [x8]
100804d84:     	add	x9, x9, #0x1
100804d88:     	str	x9, [x8]
100804d8c:     	str	wzr, [x22, #0x40]
100804d90:     	ldr	x8, [x22]
100804d94:     	add	x8, x8, #0x1
100804d98:     	str	x8, [x22]
100804d9c:     	mov	w8, #0x155              ; =341
100804da0:     	str	w8, [x22, #0x28]
100804da4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100804da8:     	ldr	x2, [x8, #0x9f8]
100804dac:     	mov	x0, x21
100804db0:     	mov	x1, x20
100804db4:     	mov	x3, x19
100804db8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100804dbc:     	mov	x23, x0
100804dc0:     	cbz	x0, 0x100804ebc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x230>
100804dc4:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
100804dc8:     	ldr	x2, [x26, #0x670]
100804dcc:     	mov	x0, x21
100804dd0:     	mov	x1, x23
100804dd4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100804dd8:     	mov	x24, x0
100804ddc:     	ldr	x8, [x23]
100804de0:     	subs	x8, x8, #0x1
100804de4:     	str	x8, [x23]
100804de8:     	b.eq	0x100804e88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x1fc>
100804dec:     	cbz	x24, 0x100804e9c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x210>
100804df0:     	mov	w8, #0x155              ; =341
100804df4:     	str	w8, [x22, #0x28]
100804df8:     	mov	x0, x21
100804dfc:     	mov	x1, x24
100804e00:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100804e04:     	mov	x23, x0
100804e08:     	ldr	x8, [x24]
100804e0c:     	subs	x8, x8, #0x1
100804e10:     	str	x8, [x24]
100804e14:     	b.eq	0x100804ea8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x21c>
100804e18:     	cbz	x23, 0x100804ebc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x230>
100804e1c:     	bl	0x100803594 <_module_var_accessor_backend$services$cli_providers$codex_cli_adapter$json>
100804e20:     	cbz	x0, 0x100805824 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xb98>
100804e24:     	mov	x1, x0
100804e28:     	mov	w8, #0x157              ; =343
100804e2c:     	str	w8, [x22, #0x28]
100804e30:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100804e34:     	ldr	x2, [x8, #0x940]
100804e38:     	mov	x0, x21
100804e3c:     	mov	x3, x23
100804e40:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100804e44:     	cbz	x0, 0x1008051a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x518>
100804e48:     	mov	x24, x0
100804e4c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100804e50:     	ldr	x1, [x1, #0x98]
100804e54:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100804e58:     	cbz	w0, 0x1008052d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x64c>
100804e5c:     	cmn	w0, #0x1
100804e60:     	b.ne	0x100805318 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x68c>
100804e64:     	mov	x25, #0x0               ; =0
100804e68:     	ldr	q0, [x21, #0x60]
100804e6c:     	stur	q0, [x29, #-0x70]
100804e70:     	ldr	x8, [x21, #0x70]
100804e74:     	stur	x8, [x29, #-0x60]
100804e78:     	stp	xzr, xzr, [x21, #0x68]
100804e7c:     	str	xzr, [x21, #0x60]
100804e80:     	mov	w1, #0x15a              ; =346
100804e84:     	b	0x100804ee0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x254>
100804e88:     	ldr	x8, [x23, #0x8]
100804e8c:     	ldr	x8, [x8, #0x30]
100804e90:     	mov	x0, x23
100804e94:     	blr	x8
100804e98:     	cbnz	x24, 0x100804df0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x164>
100804e9c:     	mov	x23, #0x0               ; =0
100804ea0:     	mov	x25, #0x0               ; =0
100804ea4:     	b	0x100804ec4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x238>
100804ea8:     	ldr	x8, [x24, #0x8]
100804eac:     	ldr	x8, [x8, #0x30]
100804eb0:     	mov	x0, x24
100804eb4:     	blr	x8
100804eb8:     	cbnz	x23, 0x100804e1c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x190>
100804ebc:     	mov	x25, #0x0               ; =0
100804ec0:     	mov	x24, #0x0               ; =0
100804ec4:     	ldr	q0, [x21, #0x60]
100804ec8:     	stur	q0, [x29, #-0x70]
100804ecc:     	ldr	x8, [x21, #0x70]
100804ed0:     	stur	x8, [x29, #-0x60]
100804ed4:     	stp	xzr, xzr, [x21, #0x68]
100804ed8:     	str	xzr, [x21, #0x60]
100804edc:     	mov	w1, #0x155              ; =341
100804ee0:     	ldur	x26, [x29, #-0x60]
100804ee4:     	cbz	x26, 0x100804f18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x28c>
100804ee8:     	ldr	x8, [x26, #0x18]
100804eec:     	cmp	x8, x22
100804ef0:     	b.eq	0x100804f54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x2c8>
100804ef4:     	mov	x0, x22
100804ef8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100804efc:     	str	x26, [x0, #0x10]
100804f00:     	ldr	x8, [x26]
100804f04:     	add	x8, x8, #0x1
100804f08:     	str	x8, [x26]
100804f0c:     	ldur	x8, [x29, #-0x60]
100804f10:     	cbnz	x8, 0x100804f28 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x29c>
100804f14:     	b	0x100804f50 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x2c4>
100804f18:     	mov	x0, x22
100804f1c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100804f20:     	ldur	x8, [x29, #-0x60]
100804f24:     	cbz	x8, 0x100804f50 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x2c4>
100804f28:     	ldr	x9, [x8]
100804f2c:     	subs	x9, x9, #0x1
100804f30:     	str	x9, [x8]
100804f34:     	b.ne	0x100804f50 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x2c4>
100804f38:     	ldr	x9, [x8, #0x8]
100804f3c:     	ldr	x9, [x9, #0x30]
100804f40:     	mov	x26, x0
100804f44:     	mov	x0, x8
100804f48:     	blr	x9
100804f4c:     	mov	x0, x26
100804f50:     	stur	x0, [x29, #-0x60]
100804f54:     	stp	xzr, x25, [sp, #0x20]
100804f58:     	stp	x23, x24, [sp, #0x10]
100804f5c:     	stp	x20, x19, [sp]
100804f60:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100804f64:     	add	x1, x1, #0xd69
100804f68:     	mov	x0, x22
100804f6c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100804f70:     	ldr	x0, [x28, #0x5c8]
100804f74:     	cmp	x22, x0
100804f78:     	b.ne	0x100804f9c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x310>
100804f7c:     	ldr	x8, [x0]
100804f80:     	subs	x8, x8, #0x1
100804f84:     	str	x8, [x0]
100804f88:     	b.ne	0x100804f98 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x30c>
100804f8c:     	ldr	x8, [x0, #0x8]
100804f90:     	ldr	x8, [x8, #0x30]
100804f94:     	blr	x8
100804f98:     	str	xzr, [x28, #0x5c8]
100804f9c:     	ldr	x8, [x21, #0x38]
100804fa0:     	ldr	x9, [x8, #0x8]
100804fa4:     	ldp	x22, x9, [x9, #0x28]
100804fa8:     	str	x9, [x8, #0x8]
100804fac:     	mov	w8, #-0x1               ; =-1
100804fb0:     	str	w8, [x22, #0x40]
100804fb4:     	ldr	x0, [x22, #0x10]
100804fb8:     	cbz	x0, 0x100804fd0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x344>
100804fbc:     	str	xzr, [x22, #0x10]
100804fc0:     	ldr	x8, [x0]
100804fc4:     	subs	x8, x8, #0x1
100804fc8:     	str	x8, [x0]
100804fcc:     	b.eq	0x100805184 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x4f8>
100804fd0:     	ldr	x8, [x22]
100804fd4:     	subs	x8, x8, #0x1
100804fd8:     	str	x8, [x22]
100804fdc:     	b.ne	0x100804ff0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x364>
100804fe0:     	ldr	x8, [x22, #0x8]
100804fe4:     	ldr	x8, [x8, #0x30]
100804fe8:     	mov	x0, x22
100804fec:     	blr	x8
100804ff0:     	str	xzr, [x22, #0x88]
100804ff4:     	ldur	q0, [x29, #-0x70]
100804ff8:     	str	q0, [sp, #0x40]
100804ffc:     	ldur	x8, [x29, #-0x60]
100805000:     	str	x8, [sp, #0x50]
100805004:     	stp	xzr, xzr, [x29, #-0x70]
100805008:     	stur	xzr, [x29, #-0x60]
10080500c:     	cbz	x23, 0x100805030 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x3a4>
100805010:     	ldr	x8, [x23]
100805014:     	subs	x8, x8, #0x1
100805018:     	str	x8, [x23]
10080501c:     	b.ne	0x100805030 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x3a4>
100805020:     	ldr	x8, [x23, #0x8]
100805024:     	ldr	x8, [x8, #0x30]
100805028:     	mov	x0, x23
10080502c:     	blr	x8
100805030:     	cbz	x24, 0x100805054 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x3c8>
100805034:     	ldr	x8, [x24]
100805038:     	subs	x8, x8, #0x1
10080503c:     	str	x8, [x24]
100805040:     	b.ne	0x100805054 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x3c8>
100805044:     	ldr	x8, [x24, #0x8]
100805048:     	ldr	x8, [x8, #0x30]
10080504c:     	mov	x0, x24
100805050:     	blr	x8
100805054:     	cbz	x25, 0x100805078 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x3ec>
100805058:     	ldr	x8, [x25]
10080505c:     	subs	x8, x8, #0x1
100805060:     	str	x8, [x25]
100805064:     	b.ne	0x100805078 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x3ec>
100805068:     	ldr	x8, [x25, #0x8]
10080506c:     	ldr	x8, [x8, #0x30]
100805070:     	mov	x0, x25
100805074:     	blr	x8
100805078:     	ldr	q0, [sp, #0x40]
10080507c:     	stur	q0, [x29, #-0x70]
100805080:     	ldr	x8, [sp, #0x50]
100805084:     	stur	x8, [x29, #-0x60]
100805088:     	ldr	x8, [x20]
10080508c:     	subs	x8, x8, #0x1
100805090:     	str	x8, [x20]
100805094:     	b.eq	0x100805150 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x4c4>
100805098:     	ldr	x8, [x19]
10080509c:     	subs	x8, x8, #0x1
1008050a0:     	str	x8, [x19]
1008050a4:     	b.eq	0x100805170 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x4e4>
1008050a8:     	ldur	x8, [x29, #-0x60]
1008050ac:     	ldp	x0, x20, [x21, #0x60]
1008050b0:     	ldr	x19, [x21, #0x70]
1008050b4:     	ldur	q0, [x29, #-0x70]
1008050b8:     	str	q0, [x21, #0x60]
1008050bc:     	str	x8, [x21, #0x70]
1008050c0:     	cbz	x0, 0x1008050e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x454>
1008050c4:     	ldr	x8, [x0]
1008050c8:     	subs	x8, x8, #0x1
1008050cc:     	str	x8, [x0]
1008050d0:     	b.ne	0x1008050e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x454>
1008050d4:     	ldr	x8, [x0, #0x8]
1008050d8:     	ldr	x8, [x8, #0x30]
1008050dc:     	blr	x8
1008050e0:     	cbz	x20, 0x100805104 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x478>
1008050e4:     	ldr	x8, [x20]
1008050e8:     	subs	x8, x8, #0x1
1008050ec:     	str	x8, [x20]
1008050f0:     	b.ne	0x100805104 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x478>
1008050f4:     	ldr	x8, [x20, #0x8]
1008050f8:     	ldr	x8, [x8, #0x30]
1008050fc:     	mov	x0, x20
100805100:     	blr	x8
100805104:     	cbz	x19, 0x100805128 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x49c>
100805108:     	ldr	x8, [x19]
10080510c:     	subs	x8, x8, #0x1
100805110:     	str	x8, [x19]
100805114:     	b.ne	0x100805128 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x49c>
100805118:     	ldr	x8, [x19, #0x8]
10080511c:     	ldr	x8, [x8, #0x30]
100805120:     	mov	x0, x19
100805124:     	blr	x8
100805128:     	mov	x25, #0x0               ; =0
10080512c:     	mov	x0, x25
100805130:     	ldp	x29, x30, [sp, #0x130]
100805134:     	ldp	x20, x19, [sp, #0x120]
100805138:     	ldp	x22, x21, [sp, #0x110]
10080513c:     	ldp	x24, x23, [sp, #0x100]
100805140:     	ldp	x26, x25, [sp, #0xf0]
100805144:     	ldp	x28, x27, [sp, #0xe0]
100805148:     	add	sp, sp, #0x140
10080514c:     	ret
100805150:     	ldr	x8, [x20, #0x8]
100805154:     	ldr	x8, [x8, #0x30]
100805158:     	mov	x0, x20
10080515c:     	blr	x8
100805160:     	ldr	x8, [x19]
100805164:     	subs	x8, x8, #0x1
100805168:     	str	x8, [x19]
10080516c:     	b.ne	0x1008050a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x41c>
100805170:     	ldr	x8, [x19, #0x8]
100805174:     	ldr	x8, [x8, #0x30]
100805178:     	mov	x0, x19
10080517c:     	blr	x8
100805180:     	b	0x1008050a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x41c>
100805184:     	ldr	x8, [x0, #0x8]
100805188:     	ldr	x8, [x8, #0x30]
10080518c:     	blr	x8
100805190:     	ldr	x8, [x22]
100805194:     	subs	x8, x8, #0x1
100805198:     	str	x8, [x22]
10080519c:     	b.ne	0x100804ff0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x364>
1008051a0:     	b	0x100804fe0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x354>
1008051a4:     	ldr	q0, [x21, #0x60]
1008051a8:     	stur	q0, [x29, #-0x70]
1008051ac:     	ldr	x8, [x21, #0x70]
1008051b0:     	stur	x8, [x29, #-0x60]
1008051b4:     	stp	xzr, xzr, [x21, #0x68]
1008051b8:     	str	xzr, [x21, #0x60]
1008051bc:     	ldur	q0, [x29, #-0x70]
1008051c0:     	stur	q0, [x29, #-0x90]
1008051c4:     	ldur	x8, [x29, #-0x60]
1008051c8:     	stur	x8, [x29, #-0x80]
1008051cc:     	stp	xzr, xzr, [x29, #-0x68]
1008051d0:     	stur	xzr, [x29, #-0x70]
1008051d4:     	ldr	x26, [x21, #0x140]
1008051d8:     	cbz	x26, 0x1008051e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x55c>
1008051dc:     	ldr	x8, [x26]
1008051e0:     	add	x8, x8, #0x1
1008051e4:     	str	x8, [x26]
1008051e8:     	ldur	x24, [x29, #-0x80]
1008051ec:     	mov	x0, x22
1008051f0:     	mov	w1, #0x157              ; =343
1008051f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008051f8:     	cbz	x24, 0x10080520c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x580>
1008051fc:     	str	x24, [x0, #0x10]
100805200:     	ldr	x8, [x24]
100805204:     	add	x8, x8, #0x1
100805208:     	str	x8, [x24]
10080520c:     	ldur	x8, [x29, #-0x80]
100805210:     	cbz	x8, 0x10080523c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x5b0>
100805214:     	ldr	x9, [x8]
100805218:     	subs	x9, x9, #0x1
10080521c:     	str	x9, [x8]
100805220:     	b.ne	0x10080523c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x5b0>
100805224:     	ldr	x9, [x8, #0x8]
100805228:     	ldr	x9, [x9, #0x30]
10080522c:     	mov	x24, x0
100805230:     	mov	x0, x8
100805234:     	blr	x9
100805238:     	mov	x0, x24
10080523c:     	stur	x0, [x29, #-0x80]
100805240:     	sub	x1, x29, #0x90
100805244:     	mov	x0, x21
100805248:     	bl	0x1008036b8 <_PUBLISH_CURRENT_EXCEPTION>
10080524c:     	ldr	x8, [x21, #0x140]
100805250:     	ldr	x24, [x8, #0x8]
100805254:     	bl	0x100803594 <_module_var_accessor_backend$services$cli_providers$codex_cli_adapter$json>
100805258:     	cbz	x0, 0x10080583c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xbb0>
10080525c:     	mov	x1, x0
100805260:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100805264:     	ldr	x2, [x8, #0x948]
100805268:     	mov	x0, x21
10080526c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100805270:     	cbz	x0, 0x1008052b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x62c>
100805274:     	mov	x25, x0
100805278:     	mov	x0, x21
10080527c:     	mov	x1, x24
100805280:     	mov	x2, x25
100805284:     	bl	0x1008037f8 <_EXCEPTION_MATCH_BOOL>
100805288:     	mov	x24, x0
10080528c:     	ldr	x8, [x25]
100805290:     	subs	x8, x8, #0x1
100805294:     	str	x8, [x25]
100805298:     	b.ne	0x1008052ac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x620>
10080529c:     	ldr	x8, [x25, #0x8]
1008052a0:     	ldr	x8, [x8, #0x30]
1008052a4:     	mov	x0, x25
1008052a8:     	blr	x8
1008052ac:     	cbz	w24, 0x100805430 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x7a4>
1008052b0:     	cmn	w24, #0x1
1008052b4:     	b.ne	0x100805464 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x7d8>
1008052b8:     	ldr	q0, [x21, #0x60]
1008052bc:     	stur	q0, [x29, #-0x70]
1008052c0:     	ldr	x8, [x21, #0x70]
1008052c4:     	stur	x8, [x29, #-0x60]
1008052c8:     	stp	xzr, xzr, [x21, #0x68]
1008052cc:     	str	xzr, [x21, #0x60]
1008052d0:     	mov	w1, #0x158              ; =344
1008052d4:     	b	0x100805504 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x878>
1008052d8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008052dc:     	ldr	x2, [x8, #0xa08]
1008052e0:     	mov	w8, #0x15b              ; =347
1008052e4:     	str	w8, [x22, #0x28]
1008052e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008052ec:     	ldr	x8, [x8, #0x1e8]
1008052f0:     	ldr	x1, [x8]
1008052f4:     	mov	x0, x21
1008052f8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1008052fc:     	stur	x0, [x29, #-0x70]
100805300:     	sub	x1, x29, #0x70
100805304:     	mov	x0, x21
100805308:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10080530c:     	mov	w1, #0x15b              ; =347
100805310:     	mov	x25, #0x0               ; =0
100805314:     	b	0x100804ee0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x254>
100805318:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080531c:     	ldr	x2, [x8, #0x608]
100805320:     	mov	x0, x21
100805324:     	mov	x1, x20
100805328:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080532c:     	mov	x25, x0
100805330:     	cbz	x0, 0x10080566c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x9e0>
100805334:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100805338:     	add	x8, x8, #0xf78
10080533c:     	ldr	x2, [x8, #0x160]
100805340:     	mov	x0, x21
100805344:     	mov	x1, x24
100805348:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080534c:     	cbz	x0, 0x1008053ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x760>
100805350:     	mov	x27, x0
100805354:     	mov	w8, #0x15c              ; =348
100805358:     	str	w8, [x22, #0x28]
10080535c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100805360:     	ldr	x2, [x8, #0xa10]
100805364:     	mov	x0, x21
100805368:     	mov	x1, x27
10080536c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100805370:     	mov	x9, x0
100805374:     	ldr	x8, [x27]
100805378:     	subs	x8, x8, #0x1
10080537c:     	str	x8, [x27]
100805380:     	b.ne	0x10080539c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x710>
100805384:     	ldr	x8, [x27, #0x8]
100805388:     	ldr	x8, [x8, #0x30]
10080538c:     	mov	x0, x27
100805390:     	mov	x27, x9
100805394:     	blr	x8
100805398:     	mov	x9, x27
10080539c:     	cbz	x9, 0x1008053ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x760>
1008053a0:     	mov	w8, #0x15c              ; =348
1008053a4:     	str	w8, [x22, #0x28]
1008053a8:     	mov	x0, x21
1008053ac:     	mov	x1, x25
1008053b0:     	mov	x27, x9
1008053b4:     	mov	x2, x9
1008053b8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1008053bc:     	str	x0, [sp, #0x38]
1008053c0:     	ldr	x8, [x25]
1008053c4:     	subs	x8, x8, #0x1
1008053c8:     	str	x8, [x25]
1008053cc:     	b.eq	0x100805568 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x8dc>
1008053d0:     	ldr	x8, [x27]
1008053d4:     	subs	x8, x8, #0x1
1008053d8:     	str	x8, [x27]
1008053dc:     	b.eq	0x100805588 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x8fc>
1008053e0:     	ldr	x25, [sp, #0x38]
1008053e4:     	cbnz	x25, 0x1008055a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x914>
1008053e8:     	b	0x10080566c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x9e0>
1008053ec:     	ldr	q0, [x21, #0x60]
1008053f0:     	stur	q0, [x29, #-0x70]
1008053f4:     	ldr	x8, [x21, #0x70]
1008053f8:     	stur	x8, [x29, #-0x60]
1008053fc:     	stp	xzr, xzr, [x21, #0x68]
100805400:     	str	xzr, [x21, #0x60]
100805404:     	ldr	x8, [x25]
100805408:     	subs	x8, x8, #0x1
10080540c:     	str	x8, [x25]
100805410:     	b.ne	0x100805424 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x798>
100805414:     	ldr	x8, [x25, #0x8]
100805418:     	ldr	x8, [x8, #0x30]
10080541c:     	mov	x0, x25
100805420:     	blr	x8
100805424:     	mov	x25, #0x0               ; =0
100805428:     	mov	w1, #0x15c              ; =348
10080542c:     	b	0x100804ee0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x254>
100805430:     	sub	x1, x29, #0x70
100805434:     	mov	x0, x21
100805438:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10080543c:     	tbz	w0, #0x0, 0x100805858 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xbcc>
100805440:     	mov	w1, #0x0                ; =0
100805444:     	ldur	x8, [x29, #-0x60]
100805448:     	cbz	x8, 0x100805504 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x878>
10080544c:     	ldr	x9, [x8, #0x18]
100805450:     	cmp	x9, x22
100805454:     	b.ne	0x100805504 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x878>
100805458:     	ldr	w8, [x8, #0x24]
10080545c:     	str	w8, [x22, #0x28]
100805460:     	b	0x100805504 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x878>
100805464:     	ldr	x24, [x21, #0x140]
100805468:     	ldr	x8, [x24]
10080546c:     	add	x8, x8, #0x1
100805470:     	str	x8, [x24]
100805474:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100805478:     	ldr	x2, [x8, #0xa00]
10080547c:     	mov	w8, #0x159              ; =345
100805480:     	str	w8, [x22, #0x28]
100805484:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100805488:     	ldr	x8, [x8, #0x1e8]
10080548c:     	ldr	x1, [x8]
100805490:     	mov	x0, x21
100805494:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100805498:     	stur	x0, [x29, #-0x70]
10080549c:     	ldr	x8, [x24]
1008054a0:     	add	x8, x8, #0x1
1008054a4:     	str	x8, [x24]
1008054a8:     	sub	x1, x29, #0x70
1008054ac:     	mov	x0, x21
1008054b0:     	mov	x2, x24
1008054b4:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
1008054b8:     	ldur	q0, [x29, #-0x70]
1008054bc:     	str	q0, [sp, #0x80]
1008054c0:     	ldur	x8, [x29, #-0x60]
1008054c4:     	str	x8, [sp, #0x90]
1008054c8:     	stp	xzr, xzr, [x29, #-0x68]
1008054cc:     	stur	xzr, [x29, #-0x70]
1008054d0:     	ldr	x8, [x24]
1008054d4:     	subs	x8, x8, #0x1
1008054d8:     	str	x8, [x24]
1008054dc:     	b.ne	0x1008054f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x864>
1008054e0:     	ldr	x8, [x24, #0x8]
1008054e4:     	ldr	x8, [x8, #0x30]
1008054e8:     	mov	x0, x24
1008054ec:     	blr	x8
1008054f0:     	ldr	q0, [sp, #0x80]
1008054f4:     	stur	q0, [x29, #-0x70]
1008054f8:     	ldr	x8, [sp, #0x90]
1008054fc:     	stur	x8, [x29, #-0x60]
100805500:     	mov	w1, #0x159              ; =345
100805504:     	ldur	q0, [x29, #-0x70]
100805508:     	str	q0, [sp, #0x60]
10080550c:     	ldur	x8, [x29, #-0x60]
100805510:     	str	x8, [sp, #0x70]
100805514:     	stp	xzr, xzr, [x29, #-0x68]
100805518:     	stur	xzr, [x29, #-0x70]
10080551c:     	ldr	x0, [x21, #0x140]
100805520:     	str	x26, [x21, #0x140]
100805524:     	cbz	x0, 0x10080554c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x8c0>
100805528:     	ldr	x8, [x0]
10080552c:     	subs	x8, x8, #0x1
100805530:     	str	x8, [x0]
100805534:     	b.ne	0x10080554c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x8c0>
100805538:     	ldr	x8, [x0, #0x8]
10080553c:     	ldr	x8, [x8, #0x30]
100805540:     	mov	x24, x1
100805544:     	blr	x8
100805548:     	mov	x1, x24
10080554c:     	mov	x25, #0x0               ; =0
100805550:     	mov	x24, #0x0               ; =0
100805554:     	ldr	q0, [sp, #0x60]
100805558:     	stur	q0, [x29, #-0x70]
10080555c:     	ldr	x8, [sp, #0x70]
100805560:     	stur	x8, [x29, #-0x60]
100805564:     	b	0x100804ee0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x254>
100805568:     	ldr	x8, [x25, #0x8]
10080556c:     	ldr	x8, [x8, #0x30]
100805570:     	mov	x0, x25
100805574:     	blr	x8
100805578:     	ldr	x8, [x27]
10080557c:     	subs	x8, x8, #0x1
100805580:     	str	x8, [x27]
100805584:     	b.ne	0x1008053e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x754>
100805588:     	ldr	x8, [x27, #0x8]
10080558c:     	ldr	x8, [x8, #0x30]
100805590:     	mov	x0, x27
100805594:     	blr	x8
100805598:     	ldr	x25, [sp, #0x38]
10080559c:     	cbz	x25, 0x10080566c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x9e0>
1008055a0:     	ldr	x2, [x26, #0x670]
1008055a4:     	mov	x0, x21
1008055a8:     	mov	x1, x25
1008055ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008055b0:     	mov	x26, x0
1008055b4:     	ldr	x8, [x25]
1008055b8:     	subs	x8, x8, #0x1
1008055bc:     	str	x8, [x25]
1008055c0:     	b.ne	0x1008055d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x948>
1008055c4:     	ldr	x8, [x25, #0x8]
1008055c8:     	ldr	x8, [x8, #0x30]
1008055cc:     	mov	x0, x25
1008055d0:     	blr	x8
1008055d4:     	cbz	x26, 0x100805668 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x9dc>
1008055d8:     	mov	w8, #0x15c              ; =348
1008055dc:     	str	w8, [x22, #0x28]
1008055e0:     	mov	x0, x21
1008055e4:     	mov	x1, x26
1008055e8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1008055ec:     	mov	x25, x0
1008055f0:     	ldr	x8, [x26]
1008055f4:     	subs	x8, x8, #0x1
1008055f8:     	str	x8, [x26]
1008055fc:     	b.ne	0x100805610 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x984>
100805600:     	ldr	x8, [x26, #0x8]
100805604:     	ldr	x8, [x8, #0x30]
100805608:     	mov	x0, x26
10080560c:     	blr	x8
100805610:     	cbz	x25, 0x10080566c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x9e0>
100805614:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100805618:     	ldr	x8, [x8, #0x3a0]
10080561c:     	cmp	x25, x8
100805620:     	b.eq	0x1008056c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xa3c>
100805624:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100805628:     	ldr	x8, [x8, #0x380]
10080562c:     	cmp	x25, x8
100805630:     	b.eq	0x1008057e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xb5c>
100805634:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100805638:     	ldr	x8, [x8, #0x388]
10080563c:     	cmp	x25, x8
100805640:     	b.eq	0x1008057e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xb5c>
100805644:     	ldr	x8, [x25, #0x8]
100805648:     	ldr	x9, [x8, #0x60]
10080564c:     	cbz	x9, 0x10080568c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xa00>
100805650:     	ldr	x9, [x9, #0x48]
100805654:     	cbz	x9, 0x10080568c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xa00>
100805658:     	mov	x0, x25
10080565c:     	blr	x9
100805660:     	sxtw	x0, w0
100805664:     	b	0x1008056c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xa34>
100805668:     	mov	x25, #0x0               ; =0
10080566c:     	ldr	q0, [x21, #0x60]
100805670:     	stur	q0, [x29, #-0x70]
100805674:     	ldr	x8, [x21, #0x70]
100805678:     	stur	x8, [x29, #-0x60]
10080567c:     	stp	xzr, xzr, [x21, #0x68]
100805680:     	str	xzr, [x21, #0x60]
100805684:     	mov	w1, #0x15c              ; =348
100805688:     	b	0x100804ee0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x254>
10080568c:     	ldr	x9, [x8, #0x70]
100805690:     	cbz	x9, 0x1008056a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xa1c>
100805694:     	ldr	x9, [x9]
100805698:     	cbz	x9, 0x1008056a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xa1c>
10080569c:     	mov	x0, x25
1008056a0:     	blr	x9
1008056a4:     	b	0x1008056c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xa34>
1008056a8:     	ldr	x8, [x8, #0x68]
1008056ac:     	cbz	x8, 0x1008056c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xa3c>
1008056b0:     	ldr	x8, [x8]
1008056b4:     	cbz	x8, 0x1008056c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xa3c>
1008056b8:     	mov	x0, x25
1008056bc:     	blr	x8
1008056c0:     	cmp	x0, #0x0
1008056c4:     	b.le	0x1008057c4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xb38>
1008056c8:     	ldr	x0, [x21, #0x38]
1008056cc:     	bl	0x1007f76b4 <_popFrameStack>
1008056d0:     	ldr	x8, [x25]
1008056d4:     	add	x8, x8, #0x1
1008056d8:     	str	x8, [x25]
1008056dc:     	ldr	x8, [x23]
1008056e0:     	subs	x8, x8, #0x1
1008056e4:     	str	x8, [x23]
1008056e8:     	b.eq	0x100805730 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xaa4>
1008056ec:     	ldr	x8, [x24]
1008056f0:     	subs	x8, x8, #0x1
1008056f4:     	str	x8, [x24]
1008056f8:     	b.eq	0x100805750 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xac4>
1008056fc:     	ldr	x8, [x25]
100805700:     	subs	x8, x8, #0x1
100805704:     	str	x8, [x25]
100805708:     	b.eq	0x100805770 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xae4>
10080570c:     	ldr	x8, [x20]
100805710:     	subs	x8, x8, #0x1
100805714:     	str	x8, [x20]
100805718:     	b.eq	0x100805790 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xb04>
10080571c:     	ldr	x8, [x19]
100805720:     	subs	x8, x8, #0x1
100805724:     	str	x8, [x19]
100805728:     	b.ne	0x10080512c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x4a0>
10080572c:     	b	0x1008057b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xb24>
100805730:     	ldr	x8, [x23, #0x8]
100805734:     	ldr	x8, [x8, #0x30]
100805738:     	mov	x0, x23
10080573c:     	blr	x8
100805740:     	ldr	x8, [x24]
100805744:     	subs	x8, x8, #0x1
100805748:     	str	x8, [x24]
10080574c:     	b.ne	0x1008056fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xa70>
100805750:     	ldr	x8, [x24, #0x8]
100805754:     	ldr	x8, [x8, #0x30]
100805758:     	mov	x0, x24
10080575c:     	blr	x8
100805760:     	ldr	x8, [x25]
100805764:     	subs	x8, x8, #0x1
100805768:     	str	x8, [x25]
10080576c:     	b.ne	0x10080570c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xa80>
100805770:     	ldr	x8, [x25, #0x8]
100805774:     	ldr	x8, [x8, #0x30]
100805778:     	mov	x0, x25
10080577c:     	blr	x8
100805780:     	ldr	x8, [x20]
100805784:     	subs	x8, x8, #0x1
100805788:     	str	x8, [x20]
10080578c:     	b.ne	0x10080571c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xa90>
100805790:     	ldr	x8, [x20, #0x8]
100805794:     	ldr	x8, [x8, #0x30]
100805798:     	mov	x0, x20
10080579c:     	blr	x8
1008057a0:     	ldr	x8, [x19]
1008057a4:     	subs	x8, x8, #0x1
1008057a8:     	str	x8, [x19]
1008057ac:     	b.ne	0x10080512c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x4a0>
1008057b0:     	ldr	x8, [x19, #0x8]
1008057b4:     	ldr	x8, [x8, #0x30]
1008057b8:     	mov	x0, x19
1008057bc:     	blr	x8
1008057c0:     	b	0x10080512c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x4a0>
1008057c4:     	cbz	x0, 0x1008057e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0xb5c>
1008057c8:     	ldr	q0, [x21, #0x60]
1008057cc:     	stur	q0, [x29, #-0x70]
1008057d0:     	ldr	x8, [x21, #0x70]
1008057d4:     	stur	x8, [x29, #-0x60]
1008057d8:     	stp	xzr, xzr, [x21, #0x68]
1008057dc:     	str	xzr, [x21, #0x60]
1008057e0:     	mov	w1, #0x15d              ; =349
1008057e4:     	b	0x100804ee0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x254>
1008057e8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008057ec:     	ldr	x2, [x8, #0xa18]
1008057f0:     	mov	w8, #0x15e              ; =350
1008057f4:     	str	w8, [x22, #0x28]
1008057f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008057fc:     	ldr	x8, [x8, #0x1e8]
100805800:     	ldr	x1, [x8]
100805804:     	mov	x0, x21
100805808:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10080580c:     	stur	x0, [x29, #-0x70]
100805810:     	sub	x1, x29, #0x70
100805814:     	mov	x0, x21
100805818:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10080581c:     	mov	w1, #0x15e              ; =350
100805820:     	b	0x100804ee0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x254>
100805824:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100805828:     	ldr	x2, [x8, #0x938]
10080582c:     	sub	x1, x29, #0x70
100805830:     	mov	x0, x21
100805834:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100805838:     	b	0x1008051bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x530>
10080583c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100805840:     	ldr	x2, [x8, #0x938]
100805844:     	sub	x1, x29, #0x70
100805848:     	mov	x0, x21
10080584c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100805850:     	mov	w1, #0x158              ; =344
100805854:     	b	0x100805504 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x878>
100805858:     	mov	w1, #0x156              ; =342
10080585c:     	ldur	x8, [x29, #-0x60]
100805860:     	cbnz	x8, 0x10080544c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x7c0>
100805864:     	b	0x100805504 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__18_parse_image_generation+0x878>

0000000100805868 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id>:
100805868:     	sub	sp, sp, #0xc0
10080586c:     	stp	x28, x27, [sp, #0x60]
100805870:     	stp	x26, x25, [sp, #0x70]
100805874:     	stp	x24, x23, [sp, #0x80]
100805878:     	stp	x22, x21, [sp, #0x90]
10080587c:     	stp	x20, x19, [sp, #0xa0]
100805880:     	stp	x29, x30, [sp, #0xb0]
100805884:     	add	x29, sp, #0xb0
100805888:     	mov	x21, x0
10080588c:     	ldp	x20, x19, [x2]
100805890:     	stp	xzr, xzr, [sp, #0x40]
100805894:     	str	xzr, [sp, #0x50]
100805898:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
10080589c:     	ldr	x23, [x26, #0x5d0]
1008058a0:     	cbz	x23, 0x1008058e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x78>
1008058a4:     	ldr	x8, [x23]
1008058a8:     	cmp	x8, #0x2
1008058ac:     	b.lt	0x1008058bc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x54>
1008058b0:     	sub	x8, x8, #0x1
1008058b4:     	str	x8, [x23]
1008058b8:     	b	0x1008058e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x78>
1008058bc:     	ldr	x9, [x23, #0x10]
1008058c0:     	cbz	x9, 0x100805908 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0xa0>
1008058c4:     	subs	x8, x8, #0x1
1008058c8:     	str	x8, [x23]
1008058cc:     	b.ne	0x1008058e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x78>
1008058d0:     	ldr	x8, [x23, #0x8]
1008058d4:     	ldr	x8, [x8, #0x30]
1008058d8:     	mov	x0, x23
1008058dc:     	blr	x8
1008058e0:     	adrp	x22, 0x102604000 <__MergedGlobals.83+0x480>
1008058e4:     	add	x22, x22, #0x4b8
1008058e8:     	ldr	x1, [x22]
1008058ec:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1008058f0:     	ldr	x2, [x8, #0xad0]
1008058f4:     	mov	x0, x21
1008058f8:     	mov	w3, #0x18               ; =24
1008058fc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100805900:     	mov	x23, x0
100805904:     	str	x0, [x22, #0x118]
100805908:     	ldr	x9, [x21, #0x38]
10080590c:     	add	x10, x23, #0x58
100805910:     	ldr	x8, [x9, #0x8]
100805914:     	str	x8, [x23, #0x88]
100805918:     	str	x10, [x9, #0x8]
10080591c:     	cbz	x8, 0x100805968 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x100>
100805920:     	ldrb	w9, [x8, #0x45]
100805924:     	cmp	w9, #0x1
100805928:     	b.eq	0x100805948 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0xe0>
10080592c:     	ldr	x9, [x8, #0x38]
100805930:     	ldr	x10, [x8, #0x20]
100805934:     	ldrsw	x11, [x10, #0xa8]
100805938:     	add	x10, x10, x11, lsl #1
10080593c:     	add	x10, x10, #0xb8
100805940:     	cmp	x9, x10
100805944:     	b.lo	0x100805968 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x100>
100805948:     	ldr	x9, [x23, #0x80]
10080594c:     	cbz	x9, 0x100805968 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x100>
100805950:     	ldr	x8, [x8, #0x28]
100805954:     	str	x8, [x9, #0x10]
100805958:     	cbz	x8, 0x100805968 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x100>
10080595c:     	ldr	x9, [x8]
100805960:     	add	x9, x9, #0x1
100805964:     	str	x9, [x8]
100805968:     	str	wzr, [x23, #0x40]
10080596c:     	ldr	x8, [x23]
100805970:     	add	x8, x8, #0x1
100805974:     	str	x8, [x23]
100805978:     	mov	w8, #0x163              ; =355
10080597c:     	str	w8, [x23, #0x28]
100805980:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100805984:     	ldr	x2, [x8, #0x608]
100805988:     	mov	x0, x21
10080598c:     	mov	x1, x20
100805990:     	mov	x3, x19
100805994:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100805998:     	mov	x22, x0
10080599c:     	cbz	x0, 0x100805a14 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x1ac>
1008059a0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008059a4:     	ldr	x2, [x8, #0x670]
1008059a8:     	mov	x0, x21
1008059ac:     	mov	x1, x22
1008059b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008059b4:     	mov	x24, x0
1008059b8:     	ldr	x8, [x22]
1008059bc:     	subs	x8, x8, #0x1
1008059c0:     	str	x8, [x22]
1008059c4:     	b.eq	0x1008059fc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x194>
1008059c8:     	cbz	x24, 0x100805a10 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x1a8>
1008059cc:     	mov	w8, #0x163              ; =355
1008059d0:     	str	w8, [x23, #0x28]
1008059d4:     	mov	x0, x21
1008059d8:     	mov	x1, x24
1008059dc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1008059e0:     	mov	x22, x0
1008059e4:     	ldr	x8, [x24]
1008059e8:     	subs	x8, x8, #0x1
1008059ec:     	str	x8, [x24]
1008059f0:     	b.eq	0x100805ca0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x438>
1008059f4:     	cbnz	x22, 0x100805cb4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x44c>
1008059f8:     	b	0x100805a14 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x1ac>
1008059fc:     	ldr	x8, [x22, #0x8]
100805a00:     	ldr	x8, [x8, #0x30]
100805a04:     	mov	x0, x22
100805a08:     	blr	x8
100805a0c:     	cbnz	x24, 0x1008059cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x164>
100805a10:     	mov	x22, #0x0               ; =0
100805a14:     	ldr	q0, [x21, #0x60]
100805a18:     	str	q0, [sp, #0x40]
100805a1c:     	ldr	x24, [x21, #0x70]
100805a20:     	str	x24, [sp, #0x50]
100805a24:     	stp	xzr, xzr, [x21, #0x68]
100805a28:     	str	xzr, [x21, #0x60]
100805a2c:     	mov	w1, #0x163              ; =355
100805a30:     	cbz	x24, 0x100805a64 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x1fc>
100805a34:     	ldr	x8, [x24, #0x18]
100805a38:     	cmp	x8, x23
100805a3c:     	b.eq	0x100805aa0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x238>
100805a40:     	mov	x0, x23
100805a44:     	bl	0x102443930 <_MAKE_TRACEBACK>
100805a48:     	str	x24, [x0, #0x10]
100805a4c:     	ldr	x8, [x24]
100805a50:     	add	x8, x8, #0x1
100805a54:     	str	x8, [x24]
100805a58:     	ldr	x8, [sp, #0x50]
100805a5c:     	cbnz	x8, 0x100805a74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x20c>
100805a60:     	b	0x100805a9c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x234>
100805a64:     	mov	x0, x23
100805a68:     	bl	0x102443930 <_MAKE_TRACEBACK>
100805a6c:     	ldr	x8, [sp, #0x50]
100805a70:     	cbz	x8, 0x100805a9c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x234>
100805a74:     	ldr	x9, [x8]
100805a78:     	subs	x9, x9, #0x1
100805a7c:     	str	x9, [x8]
100805a80:     	b.ne	0x100805a9c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x234>
100805a84:     	ldr	x9, [x8, #0x8]
100805a88:     	ldr	x9, [x9, #0x30]
100805a8c:     	mov	x24, x0
100805a90:     	mov	x0, x8
100805a94:     	blr	x9
100805a98:     	mov	x0, x24
100805a9c:     	str	x0, [sp, #0x50]
100805aa0:     	stp	x19, x22, [sp, #0x8]
100805aa4:     	str	x20, [sp]
100805aa8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100805aac:     	add	x1, x1, #0x97d
100805ab0:     	mov	x0, x23
100805ab4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100805ab8:     	ldr	x0, [x26, #0x5d0]
100805abc:     	cmp	x23, x0
100805ac0:     	b.ne	0x100805ae4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x27c>
100805ac4:     	ldr	x8, [x0]
100805ac8:     	subs	x8, x8, #0x1
100805acc:     	str	x8, [x0]
100805ad0:     	b.ne	0x100805ae0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x278>
100805ad4:     	ldr	x8, [x0, #0x8]
100805ad8:     	ldr	x8, [x8, #0x30]
100805adc:     	blr	x8
100805ae0:     	str	xzr, [x26, #0x5d0]
100805ae4:     	ldr	x8, [x21, #0x38]
100805ae8:     	ldr	x9, [x8, #0x8]
100805aec:     	ldp	x23, x9, [x9, #0x28]
100805af0:     	str	x9, [x8, #0x8]
100805af4:     	mov	w8, #-0x1               ; =-1
100805af8:     	str	w8, [x23, #0x40]
100805afc:     	ldr	x0, [x23, #0x10]
100805b00:     	cbz	x0, 0x100805b18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x2b0>
100805b04:     	str	xzr, [x23, #0x10]
100805b08:     	ldr	x8, [x0]
100805b0c:     	subs	x8, x8, #0x1
100805b10:     	str	x8, [x0]
100805b14:     	b.eq	0x100805c80 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x418>
100805b18:     	ldr	x8, [x23]
100805b1c:     	subs	x8, x8, #0x1
100805b20:     	str	x8, [x23]
100805b24:     	b.ne	0x100805b38 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x2d0>
100805b28:     	ldr	x8, [x23, #0x8]
100805b2c:     	ldr	x8, [x8, #0x30]
100805b30:     	mov	x0, x23
100805b34:     	blr	x8
100805b38:     	str	xzr, [x23, #0x88]
100805b3c:     	ldr	q0, [sp, #0x40]
100805b40:     	str	q0, [sp, #0x20]
100805b44:     	ldr	x8, [sp, #0x50]
100805b48:     	str	x8, [sp, #0x30]
100805b4c:     	stp	xzr, xzr, [sp, #0x40]
100805b50:     	str	xzr, [sp, #0x50]
100805b54:     	cbz	x22, 0x100805b78 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x310>
100805b58:     	ldr	x8, [x22]
100805b5c:     	subs	x8, x8, #0x1
100805b60:     	str	x8, [x22]
100805b64:     	b.ne	0x100805b78 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x310>
100805b68:     	ldr	x8, [x22, #0x8]
100805b6c:     	ldr	x8, [x8, #0x30]
100805b70:     	mov	x0, x22
100805b74:     	blr	x8
100805b78:     	ldr	q0, [sp, #0x20]
100805b7c:     	str	q0, [sp, #0x40]
100805b80:     	ldr	x8, [sp, #0x30]
100805b84:     	str	x8, [sp, #0x50]
100805b88:     	ldr	x8, [x20]
100805b8c:     	subs	x8, x8, #0x1
100805b90:     	str	x8, [x20]
100805b94:     	b.eq	0x100805c4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x3e4>
100805b98:     	ldr	x8, [x19]
100805b9c:     	subs	x8, x8, #0x1
100805ba0:     	str	x8, [x19]
100805ba4:     	b.eq	0x100805c6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x404>
100805ba8:     	ldr	x8, [sp, #0x50]
100805bac:     	ldp	x0, x20, [x21, #0x60]
100805bb0:     	ldr	x19, [x21, #0x70]
100805bb4:     	ldr	q0, [sp, #0x40]
100805bb8:     	str	q0, [x21, #0x60]
100805bbc:     	str	x8, [x21, #0x70]
100805bc0:     	cbz	x0, 0x100805be0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x378>
100805bc4:     	ldr	x8, [x0]
100805bc8:     	subs	x8, x8, #0x1
100805bcc:     	str	x8, [x0]
100805bd0:     	b.ne	0x100805be0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x378>
100805bd4:     	ldr	x8, [x0, #0x8]
100805bd8:     	ldr	x8, [x8, #0x30]
100805bdc:     	blr	x8
100805be0:     	cbz	x20, 0x100805c04 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x39c>
100805be4:     	ldr	x8, [x20]
100805be8:     	subs	x8, x8, #0x1
100805bec:     	str	x8, [x20]
100805bf0:     	b.ne	0x100805c04 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x39c>
100805bf4:     	ldr	x8, [x20, #0x8]
100805bf8:     	ldr	x8, [x8, #0x30]
100805bfc:     	mov	x0, x20
100805c00:     	blr	x8
100805c04:     	cbz	x19, 0x100805c28 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x3c0>
100805c08:     	ldr	x8, [x19]
100805c0c:     	subs	x8, x8, #0x1
100805c10:     	str	x8, [x19]
100805c14:     	b.ne	0x100805c28 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x3c0>
100805c18:     	ldr	x8, [x19, #0x8]
100805c1c:     	ldr	x8, [x8, #0x30]
100805c20:     	mov	x0, x19
100805c24:     	blr	x8
100805c28:     	mov	x0, #0x0                ; =0
100805c2c:     	ldp	x29, x30, [sp, #0xb0]
100805c30:     	ldp	x20, x19, [sp, #0xa0]
100805c34:     	ldp	x22, x21, [sp, #0x90]
100805c38:     	ldp	x24, x23, [sp, #0x80]
100805c3c:     	ldp	x26, x25, [sp, #0x70]
100805c40:     	ldp	x28, x27, [sp, #0x60]
100805c44:     	add	sp, sp, #0xc0
100805c48:     	ret
100805c4c:     	ldr	x8, [x20, #0x8]
100805c50:     	ldr	x8, [x8, #0x30]
100805c54:     	mov	x0, x20
100805c58:     	blr	x8
100805c5c:     	ldr	x8, [x19]
100805c60:     	subs	x8, x8, #0x1
100805c64:     	str	x8, [x19]
100805c68:     	b.ne	0x100805ba8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x340>
100805c6c:     	ldr	x8, [x19, #0x8]
100805c70:     	ldr	x8, [x8, #0x30]
100805c74:     	mov	x0, x19
100805c78:     	blr	x8
100805c7c:     	b	0x100805ba8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x340>
100805c80:     	ldr	x8, [x0, #0x8]
100805c84:     	ldr	x8, [x8, #0x30]
100805c88:     	blr	x8
100805c8c:     	ldr	x8, [x23]
100805c90:     	subs	x8, x8, #0x1
100805c94:     	str	x8, [x23]
100805c98:     	b.ne	0x100805b38 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x2d0>
100805c9c:     	b	0x100805b28 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x2c0>
100805ca0:     	ldr	x8, [x24, #0x8]
100805ca4:     	ldr	x8, [x8, #0x30]
100805ca8:     	mov	x0, x24
100805cac:     	blr	x8
100805cb0:     	cbz	x22, 0x100805a14 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x1ac>
100805cb4:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100805cb8:     	ldr	x27, [x27, #0x3a0]
100805cbc:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100805cc0:     	add	x28, x28, #0xf78
100805cc4:     	cmp	x22, x27
100805cc8:     	b.eq	0x100805d4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x4e4>
100805ccc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100805cd0:     	ldr	x8, [x8, #0x380]
100805cd4:     	cmp	x22, x8
100805cd8:     	b.eq	0x100805ebc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x654>
100805cdc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100805ce0:     	ldr	x8, [x8, #0x388]
100805ce4:     	cmp	x22, x8
100805ce8:     	b.eq	0x100805ebc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x654>
100805cec:     	ldr	x8, [x22, #0x8]
100805cf0:     	ldr	x9, [x8, #0x60]
100805cf4:     	cbz	x9, 0x100805d10 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x4a8>
100805cf8:     	ldr	x9, [x9, #0x48]
100805cfc:     	cbz	x9, 0x100805d10 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x4a8>
100805d00:     	mov	x0, x22
100805d04:     	blr	x9
100805d08:     	sxtw	x0, w0
100805d0c:     	b	0x100805d44 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x4dc>
100805d10:     	ldr	x9, [x8, #0x70]
100805d14:     	cbz	x9, 0x100805d2c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x4c4>
100805d18:     	ldr	x9, [x9]
100805d1c:     	cbz	x9, 0x100805d2c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x4c4>
100805d20:     	mov	x0, x22
100805d24:     	blr	x9
100805d28:     	b	0x100805d44 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x4dc>
100805d2c:     	ldr	x8, [x8, #0x68]
100805d30:     	cbz	x8, 0x100805d4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x4e4>
100805d34:     	ldr	x8, [x8]
100805d38:     	cbz	x8, 0x100805d4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x4e4>
100805d3c:     	mov	x0, x22
100805d40:     	blr	x8
100805d44:     	cmp	x0, #0x0
100805d48:     	b.le	0x100805e98 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x630>
100805d4c:     	ldr	x2, [x28, #0x1b8]
100805d50:     	mov	x0, x21
100805d54:     	mov	x1, x22
100805d58:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100805d5c:     	cbz	x0, 0x100805e9c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x634>
100805d60:     	mov	x25, x0
100805d64:     	mov	w8, #0x164              ; =356
100805d68:     	str	w8, [x23, #0x28]
100805d6c:     	mov	x0, x21
100805d70:     	mov	x1, x25
100805d74:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100805d78:     	mov	x24, x0
100805d7c:     	ldr	x8, [x25]
100805d80:     	subs	x8, x8, #0x1
100805d84:     	str	x8, [x25]
100805d88:     	b.ne	0x100805d9c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x534>
100805d8c:     	ldr	x8, [x25, #0x8]
100805d90:     	ldr	x8, [x8, #0x30]
100805d94:     	mov	x0, x25
100805d98:     	blr	x8
100805d9c:     	cbz	x24, 0x100805e9c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x634>
100805da0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100805da4:     	ldr	x1, [x8, #0xa20]
100805da8:     	mov	x0, x24
100805dac:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100805db0:     	mov	x25, x0
100805db4:     	ldr	x8, [x24]
100805db8:     	subs	x8, x8, #0x1
100805dbc:     	str	x8, [x24]
100805dc0:     	b.ne	0x100805dd4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x56c>
100805dc4:     	ldr	x8, [x24, #0x8]
100805dc8:     	ldr	x8, [x8, #0x30]
100805dcc:     	mov	x0, x24
100805dd0:     	blr	x8
100805dd4:     	cmp	w25, #0x1
100805dd8:     	b.eq	0x100805ebc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x654>
100805ddc:     	cmn	w25, #0x1
100805de0:     	b.eq	0x100805e9c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x634>
100805de4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100805de8:     	ldr	x2, [x8, #0x7f0]
100805dec:     	mov	x0, x21
100805df0:     	mov	x1, x20
100805df4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100805df8:     	cbz	x0, 0x100806040 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x7d8>
100805dfc:     	mov	x25, x0
100805e00:     	mov	w8, #0x166              ; =358
100805e04:     	str	w8, [x23, #0x28]
100805e08:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100805e0c:     	ldr	x2, [x8, #0x7f8]
100805e10:     	mov	x0, x21
100805e14:     	mov	x1, x25
100805e18:     	mov	x3, x22
100805e1c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100805e20:     	mov	x24, x0
100805e24:     	ldr	x8, [x25]
100805e28:     	subs	x8, x8, #0x1
100805e2c:     	str	x8, [x25]
100805e30:     	b.ne	0x100805e44 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x5dc>
100805e34:     	ldr	x8, [x25, #0x8]
100805e38:     	ldr	x8, [x8, #0x30]
100805e3c:     	mov	x0, x25
100805e40:     	blr	x8
100805e44:     	cbz	x24, 0x100806040 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x7d8>
100805e48:     	cmp	x24, x27
100805e4c:     	b.eq	0x100806010 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x7a8>
100805e50:     	mov	w25, #0x0               ; =0
100805e54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100805e58:     	ldr	x8, [x8, #0x380]
100805e5c:     	cmp	x24, x8
100805e60:     	b.eq	0x100806014 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x7ac>
100805e64:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100805e68:     	ldr	x8, [x8, #0x388]
100805e6c:     	cmp	x24, x8
100805e70:     	b.eq	0x100806014 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x7ac>
100805e74:     	ldr	x8, [x24, #0x8]
100805e78:     	ldr	x9, [x8, #0x60]
100805e7c:     	cbz	x9, 0x100805fd4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x76c>
100805e80:     	ldr	x9, [x9, #0x48]
100805e84:     	cbz	x9, 0x100805fd4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x76c>
100805e88:     	mov	x0, x24
100805e8c:     	blr	x9
100805e90:     	sxtw	x0, w0
100805e94:     	b	0x100806008 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x7a0>
100805e98:     	cbz	x0, 0x100805ebc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x654>
100805e9c:     	ldr	q0, [x21, #0x60]
100805ea0:     	str	q0, [sp, #0x40]
100805ea4:     	ldr	x24, [x21, #0x70]
100805ea8:     	str	x24, [sp, #0x50]
100805eac:     	stp	xzr, xzr, [x21, #0x68]
100805eb0:     	str	xzr, [x21, #0x60]
100805eb4:     	mov	w1, #0x164              ; =356
100805eb8:     	b	0x100805a30 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x1c8>
100805ebc:     	ldr	x0, [x28, #0x48]
100805ec0:     	ldr	x8, [x0]
100805ec4:     	add	x8, x8, #0x1
100805ec8:     	str	x8, [x0]
100805ecc:     	ldr	x8, [x21, #0x38]
100805ed0:     	ldr	x9, [x8, #0x8]
100805ed4:     	ldp	x21, x9, [x9, #0x28]
100805ed8:     	str	x9, [x8, #0x8]
100805edc:     	mov	w8, #-0x1               ; =-1
100805ee0:     	str	w8, [x21, #0x40]
100805ee4:     	ldr	x8, [x21, #0x10]
100805ee8:     	cbz	x8, 0x100805f18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x6b0>
100805eec:     	str	xzr, [x21, #0x10]
100805ef0:     	ldr	x9, [x8]
100805ef4:     	subs	x9, x9, #0x1
100805ef8:     	str	x9, [x8]
100805efc:     	b.ne	0x100805f18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x6b0>
100805f00:     	ldr	x9, [x8, #0x8]
100805f04:     	ldr	x9, [x9, #0x30]
100805f08:     	mov	x23, x0
100805f0c:     	mov	x0, x8
100805f10:     	blr	x9
100805f14:     	mov	x0, x23
100805f18:     	ldr	x8, [x21]
100805f1c:     	subs	x8, x8, #0x1
100805f20:     	str	x8, [x21]
100805f24:     	b.ne	0x100805f40 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x6d8>
100805f28:     	ldr	x8, [x21, #0x8]
100805f2c:     	ldr	x8, [x8, #0x30]
100805f30:     	mov	x23, x0
100805f34:     	mov	x0, x21
100805f38:     	blr	x8
100805f3c:     	mov	x0, x23
100805f40:     	str	xzr, [x21, #0x88]
100805f44:     	ldr	x8, [x22]
100805f48:     	sub	x8, x8, #0x1
100805f4c:     	str	x8, [x22]
100805f50:     	cbnz	x8, 0x100805f6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x704>
100805f54:     	ldr	x8, [x22, #0x8]
100805f58:     	ldr	x8, [x8, #0x30]
100805f5c:     	mov	x21, x0
100805f60:     	mov	x0, x22
100805f64:     	blr	x8
100805f68:     	mov	x0, x21
100805f6c:     	ldr	x8, [x20]
100805f70:     	subs	x8, x8, #0x1
100805f74:     	str	x8, [x20]
100805f78:     	b.eq	0x100805f90 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x728>
100805f7c:     	ldr	x8, [x19]
100805f80:     	subs	x8, x8, #0x1
100805f84:     	str	x8, [x19]
100805f88:     	b.ne	0x100805c2c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x3c4>
100805f8c:     	b	0x100805fb8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x750>
100805f90:     	ldr	x8, [x20, #0x8]
100805f94:     	ldr	x8, [x8, #0x30]
100805f98:     	mov	x21, x0
100805f9c:     	mov	x0, x20
100805fa0:     	blr	x8
100805fa4:     	mov	x0, x21
100805fa8:     	ldr	x8, [x19]
100805fac:     	subs	x8, x8, #0x1
100805fb0:     	str	x8, [x19]
100805fb4:     	b.ne	0x100805c2c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x3c4>
100805fb8:     	ldr	x8, [x19, #0x8]
100805fbc:     	ldr	x8, [x8, #0x30]
100805fc0:     	mov	x20, x0
100805fc4:     	mov	x0, x19
100805fc8:     	blr	x8
100805fcc:     	mov	x0, x20
100805fd0:     	b	0x100805c2c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x3c4>
100805fd4:     	ldr	x9, [x8, #0x70]
100805fd8:     	cbz	x9, 0x100805ff0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x788>
100805fdc:     	ldr	x9, [x9]
100805fe0:     	cbz	x9, 0x100805ff0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x788>
100805fe4:     	mov	x0, x24
100805fe8:     	blr	x9
100805fec:     	b	0x100806008 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x7a0>
100805ff0:     	ldr	x8, [x8, #0x68]
100805ff4:     	cbz	x8, 0x100806010 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x7a8>
100805ff8:     	ldr	x8, [x8]
100805ffc:     	cbz	x8, 0x100806010 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x7a8>
100806000:     	mov	x0, x24
100806004:     	blr	x8
100806008:     	cmp	x0, #0x0
10080600c:     	b.le	0x100806118 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x8b0>
100806010:     	mov	w25, #0x1               ; =1
100806014:     	ldr	x8, [x24]
100806018:     	subs	x8, x8, #0x1
10080601c:     	str	x8, [x24]
100806020:     	b.ne	0x100806034 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x7cc>
100806024:     	ldr	x8, [x24, #0x8]
100806028:     	ldr	x8, [x8, #0x30]
10080602c:     	mov	x0, x24
100806030:     	blr	x8
100806034:     	cbz	w25, 0x100806060 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x7f8>
100806038:     	cmn	w25, #0x1
10080603c:     	b.ne	0x1008060a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x838>
100806040:     	ldr	q0, [x21, #0x60]
100806044:     	str	q0, [sp, #0x40]
100806048:     	ldr	x24, [x21, #0x70]
10080604c:     	str	x24, [sp, #0x50]
100806050:     	stp	xzr, xzr, [x21, #0x68]
100806054:     	str	xzr, [x21, #0x60]
100806058:     	mov	w1, #0x166              ; =358
10080605c:     	b	0x100805a30 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x1c8>
100806060:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100806064:     	ldr	x2, [x8, #0xa28]
100806068:     	mov	w8, #0x167              ; =359
10080606c:     	str	w8, [x23, #0x28]
100806070:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100806074:     	ldr	x8, [x8, #0x1e8]
100806078:     	ldr	x1, [x8]
10080607c:     	mov	x0, x21
100806080:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100806084:     	str	x0, [sp, #0x40]
100806088:     	add	x1, sp, #0x40
10080608c:     	mov	x0, x21
100806090:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100806094:     	mov	w1, #0x167              ; =359
100806098:     	ldr	x24, [sp, #0x50]
10080609c:     	b	0x100805a30 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x1c8>
1008060a0:     	ldr	x8, [x21, #0x38]
1008060a4:     	ldr	x9, [x8, #0x8]
1008060a8:     	ldp	x21, x9, [x9, #0x28]
1008060ac:     	str	x9, [x8, #0x8]
1008060b0:     	mov	w8, #-0x1               ; =-1
1008060b4:     	str	w8, [x21, #0x40]
1008060b8:     	ldr	x0, [x21, #0x10]
1008060bc:     	cbz	x0, 0x1008060e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x878>
1008060c0:     	str	xzr, [x21, #0x10]
1008060c4:     	ldr	x8, [x0]
1008060c8:     	subs	x8, x8, #0x1
1008060cc:     	str	x8, [x0]
1008060d0:     	b.ne	0x1008060e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x878>
1008060d4:     	ldr	x8, [x0, #0x8]
1008060d8:     	ldr	x8, [x8, #0x30]
1008060dc:     	blr	x8
1008060e0:     	ldr	x8, [x21]
1008060e4:     	subs	x8, x8, #0x1
1008060e8:     	str	x8, [x21]
1008060ec:     	b.ne	0x100806100 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x898>
1008060f0:     	ldr	x8, [x21, #0x8]
1008060f4:     	ldr	x8, [x8, #0x30]
1008060f8:     	mov	x0, x21
1008060fc:     	blr	x8
100806100:     	str	xzr, [x21, #0x88]
100806104:     	ldr	x8, [x22]
100806108:     	mov	x0, x22
10080610c:     	str	x8, [x22]
100806110:     	cbnz	x8, 0x100805f6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x704>
100806114:     	b	0x100805f54 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x6ec>
100806118:     	csetm	w25, ne
10080611c:     	ldr	x8, [x24]
100806120:     	subs	x8, x8, #0x1
100806124:     	str	x8, [x24]
100806128:     	b.ne	0x100806034 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x7cc>
10080612c:     	b	0x100806024 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__19__normalize_model_id+0x7bc>

0000000100806130 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort>:
100806130:     	sub	sp, sp, #0xb0
100806134:     	stp	x26, x25, [sp, #0x60]
100806138:     	stp	x24, x23, [sp, #0x70]
10080613c:     	stp	x22, x21, [sp, #0x80]
100806140:     	stp	x20, x19, [sp, #0x90]
100806144:     	stp	x29, x30, [sp, #0xa0]
100806148:     	add	x29, sp, #0xa0
10080614c:     	mov	x21, x0
100806150:     	ldp	x20, x19, [x2]
100806154:     	stp	xzr, xzr, [sp, #0x40]
100806158:     	str	xzr, [sp, #0x50]
10080615c:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
100806160:     	ldr	x23, [x26, #0x5d8]
100806164:     	cbz	x23, 0x1008061a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x74>
100806168:     	ldr	x8, [x23]
10080616c:     	cmp	x8, #0x2
100806170:     	b.lt	0x100806180 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x50>
100806174:     	sub	x8, x8, #0x1
100806178:     	str	x8, [x23]
10080617c:     	b	0x1008061a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x74>
100806180:     	ldr	x9, [x23, #0x10]
100806184:     	cbz	x9, 0x1008061cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x9c>
100806188:     	subs	x8, x8, #0x1
10080618c:     	str	x8, [x23]
100806190:     	b.ne	0x1008061a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x74>
100806194:     	ldr	x8, [x23, #0x8]
100806198:     	ldr	x8, [x8, #0x30]
10080619c:     	mov	x0, x23
1008061a0:     	blr	x8
1008061a4:     	adrp	x22, 0x102604000 <__MergedGlobals.83+0x480>
1008061a8:     	add	x22, x22, #0x4c0
1008061ac:     	ldr	x1, [x22]
1008061b0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1008061b4:     	ldr	x2, [x8, #0xad0]
1008061b8:     	mov	x0, x21
1008061bc:     	mov	w3, #0x18               ; =24
1008061c0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1008061c4:     	mov	x23, x0
1008061c8:     	str	x0, [x22, #0x118]
1008061cc:     	ldr	x9, [x21, #0x38]
1008061d0:     	add	x10, x23, #0x58
1008061d4:     	ldr	x8, [x9, #0x8]
1008061d8:     	str	x8, [x23, #0x88]
1008061dc:     	str	x10, [x9, #0x8]
1008061e0:     	cbz	x8, 0x10080622c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0xfc>
1008061e4:     	ldrb	w9, [x8, #0x45]
1008061e8:     	cmp	w9, #0x1
1008061ec:     	b.eq	0x10080620c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0xdc>
1008061f0:     	ldr	x9, [x8, #0x38]
1008061f4:     	ldr	x10, [x8, #0x20]
1008061f8:     	ldrsw	x11, [x10, #0xa8]
1008061fc:     	add	x10, x10, x11, lsl #1
100806200:     	add	x10, x10, #0xb8
100806204:     	cmp	x9, x10
100806208:     	b.lo	0x10080622c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0xfc>
10080620c:     	ldr	x9, [x23, #0x80]
100806210:     	cbz	x9, 0x10080622c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0xfc>
100806214:     	ldr	x8, [x8, #0x28]
100806218:     	str	x8, [x9, #0x10]
10080621c:     	cbz	x8, 0x10080622c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0xfc>
100806220:     	ldr	x9, [x8]
100806224:     	add	x9, x9, #0x1
100806228:     	str	x9, [x8]
10080622c:     	str	wzr, [x23, #0x40]
100806230:     	ldr	x8, [x23]
100806234:     	add	x8, x8, #0x1
100806238:     	str	x8, [x23]
10080623c:     	mov	w8, #0x16c              ; =364
100806240:     	str	w8, [x23, #0x28]
100806244:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100806248:     	ldr	x2, [x8, #0x608]
10080624c:     	mov	x0, x21
100806250:     	mov	x1, x20
100806254:     	mov	x3, x19
100806258:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10080625c:     	mov	x22, x0
100806260:     	cbz	x0, 0x100806364 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x234>
100806264:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100806268:     	ldr	x2, [x8, #0x670]
10080626c:     	mov	x0, x21
100806270:     	mov	x1, x22
100806274:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100806278:     	mov	x24, x0
10080627c:     	ldr	x8, [x22]
100806280:     	subs	x8, x8, #0x1
100806284:     	str	x8, [x22]
100806288:     	b.eq	0x100806294 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x164>
10080628c:     	cbnz	x24, 0x1008062a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x178>
100806290:     	b	0x100806360 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x230>
100806294:     	ldr	x8, [x22, #0x8]
100806298:     	ldr	x8, [x8, #0x30]
10080629c:     	mov	x0, x22
1008062a0:     	blr	x8
1008062a4:     	cbz	x24, 0x100806360 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x230>
1008062a8:     	mov	w8, #0x16c              ; =364
1008062ac:     	str	w8, [x23, #0x28]
1008062b0:     	mov	x0, x21
1008062b4:     	mov	x1, x24
1008062b8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1008062bc:     	mov	x22, x0
1008062c0:     	ldr	x8, [x24]
1008062c4:     	subs	x8, x8, #0x1
1008062c8:     	str	x8, [x24]
1008062cc:     	b.eq	0x1008062d8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x1a8>
1008062d0:     	cbnz	x22, 0x1008062ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x1bc>
1008062d4:     	b	0x100806364 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x234>
1008062d8:     	ldr	x8, [x24, #0x8]
1008062dc:     	ldr	x8, [x8, #0x30]
1008062e0:     	mov	x0, x24
1008062e4:     	blr	x8
1008062e8:     	cbz	x22, 0x100806364 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x234>
1008062ec:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008062f0:     	add	x25, x25, #0xf78
1008062f4:     	ldr	x2, [x25, #0x1b8]
1008062f8:     	mov	x0, x21
1008062fc:     	mov	x1, x22
100806300:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100806304:     	mov	x24, x0
100806308:     	ldr	x8, [x22]
10080630c:     	subs	x8, x8, #0x1
100806310:     	str	x8, [x22]
100806314:     	b.eq	0x10080634c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x21c>
100806318:     	cbz	x24, 0x100806360 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x230>
10080631c:     	mov	w8, #0x16c              ; =364
100806320:     	str	w8, [x23, #0x28]
100806324:     	mov	x0, x21
100806328:     	mov	x1, x24
10080632c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100806330:     	mov	x22, x0
100806334:     	ldr	x8, [x24]
100806338:     	subs	x8, x8, #0x1
10080633c:     	str	x8, [x24]
100806340:     	b.eq	0x1008065ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x4bc>
100806344:     	cbnz	x22, 0x100806600 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x4d0>
100806348:     	b	0x100806364 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x234>
10080634c:     	ldr	x8, [x22, #0x8]
100806350:     	ldr	x8, [x8, #0x30]
100806354:     	mov	x0, x22
100806358:     	blr	x8
10080635c:     	cbnz	x24, 0x10080631c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x1ec>
100806360:     	mov	x22, #0x0               ; =0
100806364:     	ldr	q0, [x21, #0x60]
100806368:     	str	q0, [sp, #0x40]
10080636c:     	ldr	x24, [x21, #0x70]
100806370:     	str	x24, [sp, #0x50]
100806374:     	stp	xzr, xzr, [x21, #0x68]
100806378:     	str	xzr, [x21, #0x60]
10080637c:     	mov	w1, #0x16c              ; =364
100806380:     	cbz	x24, 0x1008063b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x284>
100806384:     	ldr	x8, [x24, #0x18]
100806388:     	cmp	x8, x23
10080638c:     	b.eq	0x1008063f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x2c0>
100806390:     	mov	x0, x23
100806394:     	bl	0x102443930 <_MAKE_TRACEBACK>
100806398:     	str	x24, [x0, #0x10]
10080639c:     	ldr	x8, [x24]
1008063a0:     	add	x8, x8, #0x1
1008063a4:     	str	x8, [x24]
1008063a8:     	ldr	x8, [sp, #0x50]
1008063ac:     	cbnz	x8, 0x1008063c4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x294>
1008063b0:     	b	0x1008063ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x2bc>
1008063b4:     	mov	x0, x23
1008063b8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008063bc:     	ldr	x8, [sp, #0x50]
1008063c0:     	cbz	x8, 0x1008063ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x2bc>
1008063c4:     	ldr	x9, [x8]
1008063c8:     	subs	x9, x9, #0x1
1008063cc:     	str	x9, [x8]
1008063d0:     	b.ne	0x1008063ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x2bc>
1008063d4:     	ldr	x9, [x8, #0x8]
1008063d8:     	ldr	x9, [x9, #0x30]
1008063dc:     	mov	x24, x0
1008063e0:     	mov	x0, x8
1008063e4:     	blr	x9
1008063e8:     	mov	x0, x24
1008063ec:     	str	x0, [sp, #0x50]
1008063f0:     	stp	x19, x22, [sp, #0x8]
1008063f4:     	str	x20, [sp]
1008063f8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1008063fc:     	add	x1, x1, #0x97d
100806400:     	mov	x0, x23
100806404:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100806408:     	ldr	x0, [x26, #0x5d8]
10080640c:     	cmp	x23, x0
100806410:     	b.ne	0x100806434 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x304>
100806414:     	ldr	x8, [x0]
100806418:     	subs	x8, x8, #0x1
10080641c:     	str	x8, [x0]
100806420:     	b.ne	0x100806430 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x300>
100806424:     	ldr	x8, [x0, #0x8]
100806428:     	ldr	x8, [x8, #0x30]
10080642c:     	blr	x8
100806430:     	str	xzr, [x26, #0x5d8]
100806434:     	ldr	x8, [x21, #0x38]
100806438:     	ldr	x9, [x8, #0x8]
10080643c:     	ldp	x23, x9, [x9, #0x28]
100806440:     	str	x9, [x8, #0x8]
100806444:     	mov	w8, #-0x1               ; =-1
100806448:     	str	w8, [x23, #0x40]
10080644c:     	ldr	x0, [x23, #0x10]
100806450:     	cbz	x0, 0x100806468 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x338>
100806454:     	str	xzr, [x23, #0x10]
100806458:     	ldr	x8, [x0]
10080645c:     	subs	x8, x8, #0x1
100806460:     	str	x8, [x0]
100806464:     	b.eq	0x1008065cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x49c>
100806468:     	ldr	x8, [x23]
10080646c:     	subs	x8, x8, #0x1
100806470:     	str	x8, [x23]
100806474:     	b.ne	0x100806488 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x358>
100806478:     	ldr	x8, [x23, #0x8]
10080647c:     	ldr	x8, [x8, #0x30]
100806480:     	mov	x0, x23
100806484:     	blr	x8
100806488:     	str	xzr, [x23, #0x88]
10080648c:     	ldr	q0, [sp, #0x40]
100806490:     	str	q0, [sp, #0x20]
100806494:     	ldr	x8, [sp, #0x50]
100806498:     	str	x8, [sp, #0x30]
10080649c:     	stp	xzr, xzr, [sp, #0x40]
1008064a0:     	str	xzr, [sp, #0x50]
1008064a4:     	cbz	x22, 0x1008064c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x398>
1008064a8:     	ldr	x8, [x22]
1008064ac:     	subs	x8, x8, #0x1
1008064b0:     	str	x8, [x22]
1008064b4:     	b.ne	0x1008064c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x398>
1008064b8:     	ldr	x8, [x22, #0x8]
1008064bc:     	ldr	x8, [x8, #0x30]
1008064c0:     	mov	x0, x22
1008064c4:     	blr	x8
1008064c8:     	ldr	q0, [sp, #0x20]
1008064cc:     	str	q0, [sp, #0x40]
1008064d0:     	ldr	x8, [sp, #0x30]
1008064d4:     	str	x8, [sp, #0x50]
1008064d8:     	ldr	x8, [x20]
1008064dc:     	subs	x8, x8, #0x1
1008064e0:     	str	x8, [x20]
1008064e4:     	b.eq	0x100806598 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x468>
1008064e8:     	ldr	x8, [x19]
1008064ec:     	subs	x8, x8, #0x1
1008064f0:     	str	x8, [x19]
1008064f4:     	b.eq	0x1008065b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x488>
1008064f8:     	ldr	x8, [sp, #0x50]
1008064fc:     	ldp	x0, x20, [x21, #0x60]
100806500:     	ldr	x19, [x21, #0x70]
100806504:     	ldr	q0, [sp, #0x40]
100806508:     	str	q0, [x21, #0x60]
10080650c:     	str	x8, [x21, #0x70]
100806510:     	cbz	x0, 0x100806530 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x400>
100806514:     	ldr	x8, [x0]
100806518:     	subs	x8, x8, #0x1
10080651c:     	str	x8, [x0]
100806520:     	b.ne	0x100806530 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x400>
100806524:     	ldr	x8, [x0, #0x8]
100806528:     	ldr	x8, [x8, #0x30]
10080652c:     	blr	x8
100806530:     	cbz	x20, 0x100806554 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x424>
100806534:     	ldr	x8, [x20]
100806538:     	subs	x8, x8, #0x1
10080653c:     	str	x8, [x20]
100806540:     	b.ne	0x100806554 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x424>
100806544:     	ldr	x8, [x20, #0x8]
100806548:     	ldr	x8, [x8, #0x30]
10080654c:     	mov	x0, x20
100806550:     	blr	x8
100806554:     	cbz	x19, 0x100806578 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x448>
100806558:     	ldr	x8, [x19]
10080655c:     	subs	x8, x8, #0x1
100806560:     	str	x8, [x19]
100806564:     	b.ne	0x100806578 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x448>
100806568:     	ldr	x8, [x19, #0x8]
10080656c:     	ldr	x8, [x8, #0x30]
100806570:     	mov	x0, x19
100806574:     	blr	x8
100806578:     	mov	x0, #0x0                ; =0
10080657c:     	ldp	x29, x30, [sp, #0xa0]
100806580:     	ldp	x20, x19, [sp, #0x90]
100806584:     	ldp	x22, x21, [sp, #0x80]
100806588:     	ldp	x24, x23, [sp, #0x70]
10080658c:     	ldp	x26, x25, [sp, #0x60]
100806590:     	add	sp, sp, #0xb0
100806594:     	ret
100806598:     	ldr	x8, [x20, #0x8]
10080659c:     	ldr	x8, [x8, #0x30]
1008065a0:     	mov	x0, x20
1008065a4:     	blr	x8
1008065a8:     	ldr	x8, [x19]
1008065ac:     	subs	x8, x8, #0x1
1008065b0:     	str	x8, [x19]
1008065b4:     	b.ne	0x1008064f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x3c8>
1008065b8:     	ldr	x8, [x19, #0x8]
1008065bc:     	ldr	x8, [x8, #0x30]
1008065c0:     	mov	x0, x19
1008065c4:     	blr	x8
1008065c8:     	b	0x1008064f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x3c8>
1008065cc:     	ldr	x8, [x0, #0x8]
1008065d0:     	ldr	x8, [x8, #0x30]
1008065d4:     	blr	x8
1008065d8:     	ldr	x8, [x23]
1008065dc:     	subs	x8, x8, #0x1
1008065e0:     	str	x8, [x23]
1008065e4:     	b.ne	0x100806488 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x358>
1008065e8:     	b	0x100806478 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x348>
1008065ec:     	ldr	x8, [x24, #0x8]
1008065f0:     	ldr	x8, [x8, #0x30]
1008065f4:     	mov	x0, x24
1008065f8:     	blr	x8
1008065fc:     	cbz	x22, 0x100806364 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x234>
100806600:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100806604:     	ldr	x8, [x8, #0x3a0]
100806608:     	cmp	x22, x8
10080660c:     	b.eq	0x100806690 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x560>
100806610:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100806614:     	ldr	x8, [x8, #0x380]
100806618:     	cmp	x22, x8
10080661c:     	b.eq	0x100806748 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x618>
100806620:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100806624:     	ldr	x8, [x8, #0x388]
100806628:     	cmp	x22, x8
10080662c:     	b.eq	0x100806748 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x618>
100806630:     	ldr	x8, [x22, #0x8]
100806634:     	ldr	x9, [x8, #0x60]
100806638:     	cbz	x9, 0x100806654 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x524>
10080663c:     	ldr	x9, [x9, #0x48]
100806640:     	cbz	x9, 0x100806654 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x524>
100806644:     	mov	x0, x22
100806648:     	blr	x9
10080664c:     	sxtw	x0, w0
100806650:     	b	0x100806688 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x558>
100806654:     	ldr	x9, [x8, #0x70]
100806658:     	cbz	x9, 0x100806670 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x540>
10080665c:     	ldr	x9, [x9]
100806660:     	cbz	x9, 0x100806670 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x540>
100806664:     	mov	x0, x22
100806668:     	blr	x9
10080666c:     	b	0x100806688 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x558>
100806670:     	ldr	x8, [x8, #0x68]
100806674:     	cbz	x8, 0x100806690 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x560>
100806678:     	ldr	x8, [x8]
10080667c:     	cbz	x8, 0x100806690 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x560>
100806680:     	mov	x0, x22
100806684:     	blr	x8
100806688:     	cmp	x0, #0x0
10080668c:     	b.le	0x100806724 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x5f4>
100806690:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100806694:     	ldr	x1, [x8, #0xa20]
100806698:     	mov	x0, x22
10080669c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
1008066a0:     	cmp	w0, #0x1
1008066a4:     	b.eq	0x100806748 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x618>
1008066a8:     	cmn	w0, #0x1
1008066ac:     	b.eq	0x100806728 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x5f8>
1008066b0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1008066b4:     	ldr	x2, [x8, #0x838]
1008066b8:     	mov	x0, x21
1008066bc:     	mov	x1, x20
1008066c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008066c4:     	cbz	x0, 0x100806704 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x5d4>
1008066c8:     	mov	x24, x0
1008066cc:     	mov	x1, x22
1008066d0:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1008066d4:     	mov	x25, x0
1008066d8:     	ldr	x8, [x24]
1008066dc:     	subs	x8, x8, #0x1
1008066e0:     	str	x8, [x24]
1008066e4:     	b.ne	0x1008066f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x5c8>
1008066e8:     	ldr	x8, [x24, #0x8]
1008066ec:     	ldr	x8, [x8, #0x30]
1008066f0:     	mov	x0, x24
1008066f4:     	blr	x8
1008066f8:     	cbz	w25, 0x100806860 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x730>
1008066fc:     	cmn	w25, #0x1
100806700:     	b.ne	0x1008068a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x770>
100806704:     	ldr	q0, [x21, #0x60]
100806708:     	str	q0, [sp, #0x40]
10080670c:     	ldr	x24, [x21, #0x70]
100806710:     	str	x24, [sp, #0x50]
100806714:     	stp	xzr, xzr, [x21, #0x68]
100806718:     	str	xzr, [x21, #0x60]
10080671c:     	mov	w1, #0x16f              ; =367
100806720:     	b	0x100806380 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x250>
100806724:     	cbz	x0, 0x100806748 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x618>
100806728:     	ldr	q0, [x21, #0x60]
10080672c:     	str	q0, [sp, #0x40]
100806730:     	ldr	x24, [x21, #0x70]
100806734:     	str	x24, [sp, #0x50]
100806738:     	stp	xzr, xzr, [x21, #0x68]
10080673c:     	str	xzr, [x21, #0x60]
100806740:     	mov	w1, #0x16d              ; =365
100806744:     	b	0x100806380 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x250>
100806748:     	ldr	x0, [x25, #0x48]
10080674c:     	ldr	x8, [x0]
100806750:     	add	x8, x8, #0x1
100806754:     	str	x8, [x0]
100806758:     	ldr	x8, [x21, #0x38]
10080675c:     	ldr	x9, [x8, #0x8]
100806760:     	ldp	x21, x9, [x9, #0x28]
100806764:     	str	x9, [x8, #0x8]
100806768:     	mov	w8, #-0x1               ; =-1
10080676c:     	str	w8, [x21, #0x40]
100806770:     	ldr	x8, [x21, #0x10]
100806774:     	cbz	x8, 0x1008067a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x674>
100806778:     	str	xzr, [x21, #0x10]
10080677c:     	ldr	x9, [x8]
100806780:     	subs	x9, x9, #0x1
100806784:     	str	x9, [x8]
100806788:     	b.ne	0x1008067a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x674>
10080678c:     	ldr	x9, [x8, #0x8]
100806790:     	ldr	x9, [x9, #0x30]
100806794:     	mov	x23, x0
100806798:     	mov	x0, x8
10080679c:     	blr	x9
1008067a0:     	mov	x0, x23
1008067a4:     	ldr	x8, [x21]
1008067a8:     	subs	x8, x8, #0x1
1008067ac:     	str	x8, [x21]
1008067b0:     	b.ne	0x1008067cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x69c>
1008067b4:     	ldr	x8, [x21, #0x8]
1008067b8:     	ldr	x8, [x8, #0x30]
1008067bc:     	mov	x23, x0
1008067c0:     	mov	x0, x21
1008067c4:     	blr	x8
1008067c8:     	mov	x0, x23
1008067cc:     	str	xzr, [x21, #0x88]
1008067d0:     	ldr	x8, [x22]
1008067d4:     	sub	x8, x8, #0x1
1008067d8:     	str	x8, [x22]
1008067dc:     	cbnz	x8, 0x1008067f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x6c8>
1008067e0:     	ldr	x8, [x22, #0x8]
1008067e4:     	ldr	x8, [x8, #0x30]
1008067e8:     	mov	x21, x0
1008067ec:     	mov	x0, x22
1008067f0:     	blr	x8
1008067f4:     	mov	x0, x21
1008067f8:     	ldr	x8, [x20]
1008067fc:     	subs	x8, x8, #0x1
100806800:     	str	x8, [x20]
100806804:     	b.eq	0x10080681c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x6ec>
100806808:     	ldr	x8, [x19]
10080680c:     	subs	x8, x8, #0x1
100806810:     	str	x8, [x19]
100806814:     	b.ne	0x10080657c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x44c>
100806818:     	b	0x100806844 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x714>
10080681c:     	ldr	x8, [x20, #0x8]
100806820:     	ldr	x8, [x8, #0x30]
100806824:     	mov	x21, x0
100806828:     	mov	x0, x20
10080682c:     	blr	x8
100806830:     	mov	x0, x21
100806834:     	ldr	x8, [x19]
100806838:     	subs	x8, x8, #0x1
10080683c:     	str	x8, [x19]
100806840:     	b.ne	0x10080657c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x44c>
100806844:     	ldr	x8, [x19, #0x8]
100806848:     	ldr	x8, [x8, #0x30]
10080684c:     	mov	x20, x0
100806850:     	mov	x0, x19
100806854:     	blr	x8
100806858:     	mov	x0, x20
10080685c:     	b	0x10080657c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x44c>
100806860:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100806864:     	ldr	x2, [x8, #0xa30]
100806868:     	mov	w8, #0x170              ; =368
10080686c:     	str	w8, [x23, #0x28]
100806870:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100806874:     	ldr	x8, [x8, #0x1e8]
100806878:     	ldr	x1, [x8]
10080687c:     	mov	x0, x21
100806880:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100806884:     	str	x0, [sp, #0x40]
100806888:     	add	x1, sp, #0x40
10080688c:     	mov	x0, x21
100806890:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100806894:     	mov	w1, #0x170              ; =368
100806898:     	ldr	x24, [sp, #0x50]
10080689c:     	b	0x100806380 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x250>
1008068a0:     	ldr	x8, [x21, #0x38]
1008068a4:     	ldr	x9, [x8, #0x8]
1008068a8:     	ldp	x21, x9, [x9, #0x28]
1008068ac:     	str	x9, [x8, #0x8]
1008068b0:     	mov	w8, #-0x1               ; =-1
1008068b4:     	str	w8, [x21, #0x40]
1008068b8:     	ldr	x0, [x21, #0x10]
1008068bc:     	cbz	x0, 0x1008068e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x7b0>
1008068c0:     	str	xzr, [x21, #0x10]
1008068c4:     	ldr	x8, [x0]
1008068c8:     	subs	x8, x8, #0x1
1008068cc:     	str	x8, [x0]
1008068d0:     	b.ne	0x1008068e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x7b0>
1008068d4:     	ldr	x8, [x0, #0x8]
1008068d8:     	ldr	x8, [x8, #0x30]
1008068dc:     	blr	x8
1008068e0:     	ldr	x8, [x21]
1008068e4:     	subs	x8, x8, #0x1
1008068e8:     	str	x8, [x21]
1008068ec:     	b.ne	0x100806900 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x7d0>
1008068f0:     	ldr	x8, [x21, #0x8]
1008068f4:     	ldr	x8, [x8, #0x30]
1008068f8:     	mov	x0, x21
1008068fc:     	blr	x8
100806900:     	str	xzr, [x21, #0x88]
100806904:     	ldr	x8, [x22]
100806908:     	mov	x0, x22
10080690c:     	str	x8, [x22]
100806910:     	cbnz	x8, 0x1008067f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x6c8>
100806914:     	b	0x1008067e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__20__normalize_reasoning_effort+0x6b0>

0000000100806918 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text>:
100806918:     	sub	sp, sp, #0x60
10080691c:     	stp	x24, x23, [sp, #0x20]
100806920:     	stp	x22, x21, [sp, #0x30]
100806924:     	stp	x20, x19, [sp, #0x40]
100806928:     	stp	x29, x30, [sp, #0x50]
10080692c:     	add	x29, sp, #0x50
100806930:     	mov	x20, x0
100806934:     	ldr	x19, [x2]
100806938:     	adrp	x24, 0x102604000 <__MergedGlobals.83+0x480>
10080693c:     	ldr	x21, [x24, #0x5e0]
100806940:     	cbz	x21, 0x100806980 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x68>
100806944:     	ldr	x8, [x21]
100806948:     	cmp	x8, #0x2
10080694c:     	b.lt	0x10080695c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x44>
100806950:     	sub	x8, x8, #0x1
100806954:     	str	x8, [x21]
100806958:     	b	0x100806980 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x68>
10080695c:     	ldr	x9, [x21, #0x10]
100806960:     	cbz	x9, 0x1008069a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x90>
100806964:     	subs	x8, x8, #0x1
100806968:     	str	x8, [x21]
10080696c:     	b.ne	0x100806980 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x68>
100806970:     	ldr	x8, [x21, #0x8]
100806974:     	ldr	x8, [x8, #0x30]
100806978:     	mov	x0, x21
10080697c:     	blr	x8
100806980:     	adrp	x22, 0x102604000 <__MergedGlobals.83+0x480>
100806984:     	add	x22, x22, #0x4a0
100806988:     	ldr	x1, [x22]
10080698c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100806990:     	ldr	x2, [x8, #0xad0]
100806994:     	mov	x0, x20
100806998:     	mov	w3, #0x8                ; =8
10080699c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1008069a0:     	mov	x21, x0
1008069a4:     	str	x0, [x22, #0x140]
1008069a8:     	ldr	x9, [x20, #0x38]
1008069ac:     	add	x10, x21, #0x58
1008069b0:     	ldr	x8, [x9, #0x8]
1008069b4:     	str	x8, [x21, #0x88]
1008069b8:     	str	x10, [x9, #0x8]
1008069bc:     	cbz	x8, 0x100806a08 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0xf0>
1008069c0:     	ldrb	w9, [x8, #0x45]
1008069c4:     	cmp	w9, #0x1
1008069c8:     	b.eq	0x1008069e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0xd0>
1008069cc:     	ldr	x9, [x8, #0x38]
1008069d0:     	ldr	x10, [x8, #0x20]
1008069d4:     	ldrsw	x11, [x10, #0xa8]
1008069d8:     	add	x10, x10, x11, lsl #1
1008069dc:     	add	x10, x10, #0xb8
1008069e0:     	cmp	x9, x10
1008069e4:     	b.lo	0x100806a08 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0xf0>
1008069e8:     	ldr	x9, [x21, #0x80]
1008069ec:     	cbz	x9, 0x100806a08 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0xf0>
1008069f0:     	ldr	x8, [x8, #0x28]
1008069f4:     	str	x8, [x9, #0x10]
1008069f8:     	cbz	x8, 0x100806a08 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0xf0>
1008069fc:     	ldr	x9, [x8]
100806a00:     	add	x9, x9, #0x1
100806a04:     	str	x9, [x8]
100806a08:     	str	wzr, [x21, #0x40]
100806a0c:     	ldr	x8, [x21]
100806a10:     	add	x8, x8, #0x1
100806a14:     	str	x8, [x21]
100806a18:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100806a1c:     	ldr	x1, [x1, #0x48]
100806a20:     	mov	x0, x19
100806a24:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100806a28:     	cmn	w0, #0x1
100806a2c:     	b.eq	0x100806a5c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x144>
100806a30:     	cbnz	w0, 0x100806a64 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x14c>
100806a34:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100806a38:     	ldr	x8, [x8, #0x388]
100806a3c:     	cmp	x19, x8
100806a40:     	b.eq	0x100806ac0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x1a8>
100806a44:     	mov	x0, x19
100806a48:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100806a4c:     	mov	x22, x0
100806a50:     	cbnz	x0, 0x100806af0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x1d8>
100806a54:     	mov	w1, #0x179              ; =377
100806a58:     	b	0x100806b70 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x258>
100806a5c:     	mov	w1, #0x175              ; =373
100806a60:     	b	0x100806b70 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x258>
100806a64:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100806a68:     	ldr	x2, [x8, #0xa38]
100806a6c:     	mov	x0, x20
100806a70:     	mov	x1, x19
100806a74:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100806a78:     	mov	w1, #0x176              ; =374
100806a7c:     	cbz	x0, 0x100806b70 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x258>
100806a80:     	mov	x23, x0
100806a84:     	str	w1, [x21, #0x28]
100806a88:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100806a8c:     	add	x8, x8, #0xa40
100806a90:     	ldp	x9, x3, [x8]
100806a94:     	add	x2, x9, #0x18
100806a98:     	mov	x0, x20
100806a9c:     	mov	x1, x23
100806aa0:     	bl	0x10241b5fc <_CALL_FUNCTION_WITH_ARGS1_VECTORCALL>
100806aa4:     	mov	x22, x0
100806aa8:     	ldr	x8, [x23]
100806aac:     	subs	x8, x8, #0x1
100806ab0:     	str	x8, [x23]
100806ab4:     	b.eq	0x100806adc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x1c4>
100806ab8:     	cbnz	x22, 0x100806af0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x1d8>
100806abc:     	b	0x100806b6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x254>
100806ac0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100806ac4:     	add	x8, x8, #0xf78
100806ac8:     	ldr	x22, [x8, #0x48]
100806acc:     	ldr	x8, [x22]
100806ad0:     	add	x8, x8, #0x1
100806ad4:     	str	x8, [x22]
100806ad8:     	b	0x100806af0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x1d8>
100806adc:     	ldr	x8, [x23, #0x8]
100806ae0:     	ldr	x8, [x8, #0x30]
100806ae4:     	mov	x0, x23
100806ae8:     	blr	x8
100806aec:     	cbz	x22, 0x100806b6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x254>
100806af0:     	ldr	x8, [x20, #0x38]
100806af4:     	ldr	x9, [x8, #0x8]
100806af8:     	ldp	x20, x9, [x9, #0x28]
100806afc:     	str	x9, [x8, #0x8]
100806b00:     	mov	w8, #-0x1               ; =-1
100806b04:     	str	w8, [x20, #0x40]
100806b08:     	ldr	x0, [x20, #0x10]
100806b0c:     	cbz	x0, 0x100806b24 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x20c>
100806b10:     	str	xzr, [x20, #0x10]
100806b14:     	ldr	x8, [x0]
100806b18:     	subs	x8, x8, #0x1
100806b1c:     	str	x8, [x0]
100806b20:     	b.eq	0x100806b4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x234>
100806b24:     	ldr	x8, [x20]
100806b28:     	subs	x8, x8, #0x1
100806b2c:     	str	x8, [x20]
100806b30:     	b.ne	0x100806b44 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x22c>
100806b34:     	ldr	x8, [x20, #0x8]
100806b38:     	ldr	x8, [x8, #0x30]
100806b3c:     	mov	x0, x20
100806b40:     	blr	x8
100806b44:     	str	xzr, [x20, #0x88]
100806b48:     	b	0x100806d38 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x420>
100806b4c:     	ldr	x8, [x0, #0x8]
100806b50:     	ldr	x8, [x8, #0x30]
100806b54:     	blr	x8
100806b58:     	ldr	x8, [x20]
100806b5c:     	subs	x8, x8, #0x1
100806b60:     	str	x8, [x20]
100806b64:     	b.ne	0x100806b44 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x22c>
100806b68:     	b	0x100806b34 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x21c>
100806b6c:     	mov	w1, #0x176              ; =374
100806b70:     	ldr	q0, [x20, #0x60]
100806b74:     	str	q0, [sp, #0x10]
100806b78:     	ldr	x23, [x20, #0x70]
100806b7c:     	stp	xzr, xzr, [x20, #0x68]
100806b80:     	str	xzr, [x20, #0x60]
100806b84:     	cbz	x23, 0x100806bc0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x2a8>
100806b88:     	ldr	x8, [x23, #0x18]
100806b8c:     	cmp	x8, x21
100806b90:     	b.eq	0x100806bd0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x2b8>
100806b94:     	mov	x0, x21
100806b98:     	bl	0x102443930 <_MAKE_TRACEBACK>
100806b9c:     	mov	x22, x0
100806ba0:     	str	x23, [x0, #0x10]
100806ba4:     	ldr	x8, [x23]
100806ba8:     	cbnz	x8, 0x100806bd4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x2bc>
100806bac:     	ldr	x8, [x23, #0x8]
100806bb0:     	ldr	x8, [x8, #0x30]
100806bb4:     	mov	x0, x23
100806bb8:     	blr	x8
100806bbc:     	b	0x100806bd4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x2bc>
100806bc0:     	mov	x0, x21
100806bc4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100806bc8:     	mov	x22, x0
100806bcc:     	b	0x100806bd4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x2bc>
100806bd0:     	mov	x22, x23
100806bd4:     	str	x19, [sp]
100806bd8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100806bdc:     	add	x1, x1, #0xb26
100806be0:     	mov	x0, x21
100806be4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100806be8:     	ldr	x0, [x24, #0x5e0]
100806bec:     	cmp	x21, x0
100806bf0:     	b.ne	0x100806c14 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x2fc>
100806bf4:     	ldr	x8, [x0]
100806bf8:     	subs	x8, x8, #0x1
100806bfc:     	str	x8, [x0]
100806c00:     	b.ne	0x100806c10 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x2f8>
100806c04:     	ldr	x8, [x0, #0x8]
100806c08:     	ldr	x8, [x8, #0x30]
100806c0c:     	blr	x8
100806c10:     	str	xzr, [x24, #0x5e0]
100806c14:     	ldr	x8, [x20, #0x38]
100806c18:     	ldr	x9, [x8, #0x8]
100806c1c:     	ldp	x21, x9, [x9, #0x28]
100806c20:     	str	x9, [x8, #0x8]
100806c24:     	mov	w8, #-0x1               ; =-1
100806c28:     	str	w8, [x21, #0x40]
100806c2c:     	ldr	x0, [x21, #0x10]
100806c30:     	cbz	x0, 0x100806c48 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x330>
100806c34:     	str	xzr, [x21, #0x10]
100806c38:     	ldr	x8, [x0]
100806c3c:     	subs	x8, x8, #0x1
100806c40:     	str	x8, [x0]
100806c44:     	b.eq	0x100806c88 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x370>
100806c48:     	ldr	x8, [x21]
100806c4c:     	subs	x8, x8, #0x1
100806c50:     	str	x8, [x21]
100806c54:     	b.eq	0x100806ca4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x38c>
100806c58:     	str	xzr, [x21, #0x88]
100806c5c:     	ldr	x8, [x19]
100806c60:     	subs	x8, x8, #0x1
100806c64:     	str	x8, [x19]
100806c68:     	b.eq	0x100806cc8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x3b0>
100806c6c:     	ldp	x0, x21, [x20, #0x60]
100806c70:     	ldr	x19, [x20, #0x70]
100806c74:     	ldr	q0, [sp, #0x10]
100806c78:     	str	q0, [x20, #0x60]
100806c7c:     	str	x22, [x20, #0x70]
100806c80:     	cbnz	x0, 0x100806cf0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x3d8>
100806c84:     	b	0x100806d0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x3f4>
100806c88:     	ldr	x8, [x0, #0x8]
100806c8c:     	ldr	x8, [x8, #0x30]
100806c90:     	blr	x8
100806c94:     	ldr	x8, [x21]
100806c98:     	subs	x8, x8, #0x1
100806c9c:     	str	x8, [x21]
100806ca0:     	b.ne	0x100806c58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x340>
100806ca4:     	ldr	x8, [x21, #0x8]
100806ca8:     	ldr	x8, [x8, #0x30]
100806cac:     	mov	x0, x21
100806cb0:     	blr	x8
100806cb4:     	str	xzr, [x21, #0x88]
100806cb8:     	ldr	x8, [x19]
100806cbc:     	subs	x8, x8, #0x1
100806cc0:     	str	x8, [x19]
100806cc4:     	b.ne	0x100806c6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x354>
100806cc8:     	ldr	x8, [x19, #0x8]
100806ccc:     	ldr	x8, [x8, #0x30]
100806cd0:     	mov	x0, x19
100806cd4:     	blr	x8
100806cd8:     	ldp	x0, x21, [x20, #0x60]
100806cdc:     	ldr	x19, [x20, #0x70]
100806ce0:     	ldr	q0, [sp, #0x10]
100806ce4:     	str	q0, [x20, #0x60]
100806ce8:     	str	x22, [x20, #0x70]
100806cec:     	cbz	x0, 0x100806d0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x3f4>
100806cf0:     	ldr	x8, [x0]
100806cf4:     	subs	x8, x8, #0x1
100806cf8:     	str	x8, [x0]
100806cfc:     	b.ne	0x100806d0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x3f4>
100806d00:     	ldr	x8, [x0, #0x8]
100806d04:     	ldr	x8, [x8, #0x30]
100806d08:     	blr	x8
100806d0c:     	cbz	x21, 0x100806d30 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x418>
100806d10:     	ldr	x8, [x21]
100806d14:     	subs	x8, x8, #0x1
100806d18:     	str	x8, [x21]
100806d1c:     	b.ne	0x100806d30 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x418>
100806d20:     	ldr	x8, [x21, #0x8]
100806d24:     	ldr	x8, [x8, #0x30]
100806d28:     	mov	x0, x21
100806d2c:     	blr	x8
100806d30:     	mov	x22, #0x0               ; =0
100806d34:     	cbz	x19, 0x100806d58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x440>
100806d38:     	ldr	x8, [x19]
100806d3c:     	subs	x8, x8, #0x1
100806d40:     	str	x8, [x19]
100806d44:     	b.ne	0x100806d58 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__21__as_text+0x440>
100806d48:     	ldr	x8, [x19, #0x8]
100806d4c:     	ldr	x8, [x8, #0x30]
100806d50:     	mov	x0, x19
100806d54:     	blr	x8
100806d58:     	mov	x0, x22
100806d5c:     	ldp	x29, x30, [sp, #0x50]
100806d60:     	ldp	x20, x19, [sp, #0x40]
100806d64:     	ldp	x22, x21, [sp, #0x30]
100806d68:     	ldp	x24, x23, [sp, #0x20]
100806d6c:     	add	sp, sp, #0x60
100806d70:     	ret

0000000100806d74 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error>:
100806d74:     	sub	sp, sp, #0x90
100806d78:     	stp	x28, x27, [sp, #0x30]
100806d7c:     	stp	x26, x25, [sp, #0x40]
100806d80:     	stp	x24, x23, [sp, #0x50]
100806d84:     	stp	x22, x21, [sp, #0x60]
100806d88:     	stp	x20, x19, [sp, #0x70]
100806d8c:     	stp	x29, x30, [sp, #0x80]
100806d90:     	add	x29, sp, #0x80
100806d94:     	mov	x21, x0
100806d98:     	ldp	x20, x19, [x2]
100806d9c:     	adrp	x26, 0x102604000 <__MergedGlobals.83+0x480>
100806da0:     	ldr	x23, [x26, #0x5e8]
100806da4:     	cbz	x23, 0x100806de4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x70>
100806da8:     	ldr	x8, [x23]
100806dac:     	cmp	x8, #0x2
100806db0:     	b.lt	0x100806dc0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x4c>
100806db4:     	sub	x8, x8, #0x1
100806db8:     	str	x8, [x23]
100806dbc:     	b	0x100806de4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x70>
100806dc0:     	ldr	x9, [x23, #0x10]
100806dc4:     	cbz	x9, 0x100806e0c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x98>
100806dc8:     	subs	x8, x8, #0x1
100806dcc:     	str	x8, [x23]
100806dd0:     	b.ne	0x100806de4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x70>
100806dd4:     	ldr	x8, [x23, #0x8]
100806dd8:     	ldr	x8, [x8, #0x30]
100806ddc:     	mov	x0, x23
100806de0:     	blr	x8
100806de4:     	adrp	x22, 0x102604000 <__MergedGlobals.83+0x480>
100806de8:     	add	x22, x22, #0x4a8
100806dec:     	ldr	x1, [x22]
100806df0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100806df4:     	ldr	x2, [x8, #0xad0]
100806df8:     	mov	x0, x21
100806dfc:     	mov	w3, #0x18               ; =24
100806e00:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100806e04:     	mov	x23, x0
100806e08:     	str	x0, [x22, #0x140]
100806e0c:     	ldr	x9, [x21, #0x38]
100806e10:     	add	x10, x23, #0x58
100806e14:     	ldr	x8, [x9, #0x8]
100806e18:     	str	x8, [x23, #0x88]
100806e1c:     	str	x10, [x9, #0x8]
100806e20:     	cbz	x8, 0x100806e6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0xf8>
100806e24:     	ldrb	w9, [x8, #0x45]
100806e28:     	cmp	w9, #0x1
100806e2c:     	b.eq	0x100806e4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0xd8>
100806e30:     	ldr	x9, [x8, #0x38]
100806e34:     	ldr	x10, [x8, #0x20]
100806e38:     	ldrsw	x11, [x10, #0xa8]
100806e3c:     	add	x10, x10, x11, lsl #1
100806e40:     	add	x10, x10, #0xb8
100806e44:     	cmp	x9, x10
100806e48:     	b.lo	0x100806e6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0xf8>
100806e4c:     	ldr	x9, [x23, #0x80]
100806e50:     	cbz	x9, 0x100806e6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0xf8>
100806e54:     	ldr	x8, [x8, #0x28]
100806e58:     	str	x8, [x9, #0x10]
100806e5c:     	cbz	x8, 0x100806e6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0xf8>
100806e60:     	ldr	x9, [x8]
100806e64:     	add	x9, x9, #0x1
100806e68:     	str	x9, [x8]
100806e6c:     	str	wzr, [x23, #0x40]
100806e70:     	ldr	x8, [x23]
100806e74:     	add	x8, x8, #0x1
100806e78:     	str	x8, [x23]
100806e7c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100806e80:     	ldr	x2, [x8, #0x670]
100806e84:     	mov	x0, x21
100806e88:     	mov	x1, x19
100806e8c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100806e90:     	cbz	x0, 0x100806ec8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x154>
100806e94:     	mov	x24, x0
100806e98:     	mov	w8, #0x17d              ; =381
100806e9c:     	str	w8, [x23, #0x28]
100806ea0:     	mov	x0, x21
100806ea4:     	mov	x1, x24
100806ea8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100806eac:     	mov	x22, x0
100806eb0:     	ldr	x8, [x24]
100806eb4:     	subs	x8, x8, #0x1
100806eb8:     	str	x8, [x24]
100806ebc:     	b.eq	0x100806f20 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x1ac>
100806ec0:     	cbnz	x22, 0x100806f34 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x1c0>
100806ec4:     	b	0x100806ecc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x158>
100806ec8:     	mov	x22, #0x0               ; =0
100806ecc:     	ldr	q0, [x21, #0x60]
100806ed0:     	str	q0, [sp, #0x20]
100806ed4:     	ldr	x25, [x21, #0x70]
100806ed8:     	str	xzr, [x21, #0x70]
100806edc:     	mov	w1, #0x17d              ; =381
100806ee0:     	stp	xzr, xzr, [x21, #0x60]
100806ee4:     	cbz	x25, 0x1008070d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x360>
100806ee8:     	ldr	x8, [x25, #0x18]
100806eec:     	cmp	x8, x23
100806ef0:     	b.eq	0x100806f90 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x21c>
100806ef4:     	mov	x0, x23
100806ef8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100806efc:     	mov	x24, x0
100806f00:     	str	x25, [x0, #0x10]
100806f04:     	ldr	x8, [x25]
100806f08:     	cbnz	x8, 0x1008070e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x36c>
100806f0c:     	ldr	x8, [x25, #0x8]
100806f10:     	ldr	x8, [x8, #0x30]
100806f14:     	mov	x0, x25
100806f18:     	blr	x8
100806f1c:     	b	0x1008070e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x36c>
100806f20:     	ldr	x8, [x24, #0x8]
100806f24:     	ldr	x8, [x8, #0x30]
100806f28:     	mov	x0, x24
100806f2c:     	blr	x8
100806f30:     	cbz	x22, 0x100806ecc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x158>
100806f34:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100806f38:     	ldr	x8, [x8, #0x3a0]
100806f3c:     	cmp	x22, x8
100806f40:     	b.eq	0x100806fdc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x268>
100806f44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100806f48:     	ldr	x8, [x8, #0x380]
100806f4c:     	cmp	x22, x8
100806f50:     	b.eq	0x1008072a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x52c>
100806f54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100806f58:     	ldr	x8, [x8, #0x388]
100806f5c:     	cmp	x22, x8
100806f60:     	b.eq	0x1008072a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x52c>
100806f64:     	ldr	x8, [x22, #0x8]
100806f68:     	ldr	x9, [x8, #0x60]
100806f6c:     	cbz	x9, 0x100806f98 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x224>
100806f70:     	ldr	x9, [x9, #0x48]
100806f74:     	cbz	x9, 0x100806f98 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x224>
100806f78:     	mov	x0, x22
100806f7c:     	blr	x9
100806f80:     	sxtw	x0, w0
100806f84:     	cmp	x0, #0x0
100806f88:     	b.gt	0x100806fdc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x268>
100806f8c:     	b	0x1008070b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x340>
100806f90:     	mov	x24, x25
100806f94:     	b	0x1008070e0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x36c>
100806f98:     	ldr	x9, [x8, #0x70]
100806f9c:     	cbz	x9, 0x100806fbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x248>
100806fa0:     	ldr	x9, [x9]
100806fa4:     	cbz	x9, 0x100806fbc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x248>
100806fa8:     	mov	x0, x22
100806fac:     	blr	x9
100806fb0:     	cmp	x0, #0x0
100806fb4:     	b.gt	0x100806fdc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x268>
100806fb8:     	b	0x1008070b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x340>
100806fbc:     	ldr	x8, [x8, #0x68]
100806fc0:     	cbz	x8, 0x100806fdc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x268>
100806fc4:     	ldr	x8, [x8]
100806fc8:     	cbz	x8, 0x100806fdc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x268>
100806fcc:     	mov	x0, x22
100806fd0:     	blr	x8
100806fd4:     	cmp	x0, #0x0
100806fd8:     	b.le	0x1008070b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x340>
100806fdc:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100806fe0:     	add	x27, x27, #0xf78
100806fe4:     	ldr	x2, [x27, #0x48]
100806fe8:     	mov	x0, x21
100806fec:     	mov	x1, x20
100806ff0:     	bl	0x10241882c <_BUILTIN_FORMAT>
100806ff4:     	cbz	x0, 0x1008070b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x344>
100806ff8:     	mov	x25, x0
100806ffc:     	mov	x0, x21
100807000:     	mov	w1, #0x3                ; =3
100807004:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100807008:     	mov	x24, x0
10080700c:     	str	x25, [x0, #0x18]
100807010:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100807014:     	ldr	x8, [x8, #0xa50]
100807018:     	ldr	x9, [x8]
10080701c:     	add	x9, x9, #0x1
100807020:     	str	x9, [x8]
100807024:     	str	x8, [x0, #0x20]
100807028:     	ldr	x2, [x27, #0x48]
10080702c:     	mov	x0, x21
100807030:     	mov	x1, x22
100807034:     	bl	0x10241882c <_BUILTIN_FORMAT>
100807038:     	cbz	x0, 0x100807074 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x300>
10080703c:     	str	x0, [x24, #0x28]
100807040:     	ldr	x0, [x27, #0x48]
100807044:     	mov	x1, x24
100807048:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
10080704c:     	mov	x23, x0
100807050:     	ldr	x8, [x24]
100807054:     	subs	x8, x8, #0x1
100807058:     	str	x8, [x24]
10080705c:     	b.ne	0x1008072b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x53c>
100807060:     	ldr	x8, [x24, #0x8]
100807064:     	ldr	x8, [x8, #0x30]
100807068:     	mov	x0, x24
10080706c:     	blr	x8
100807070:     	b	0x1008072b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x53c>
100807074:     	ldr	q0, [x21, #0x60]
100807078:     	str	q0, [sp, #0x20]
10080707c:     	ldr	x25, [x21, #0x70]
100807080:     	stp	xzr, xzr, [x21, #0x68]
100807084:     	str	xzr, [x21, #0x60]
100807088:     	ldr	x8, [x24]
10080708c:     	subs	x8, x8, #0x1
100807090:     	str	x8, [x24]
100807094:     	b.ne	0x1008070a8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x334>
100807098:     	ldr	x8, [x24, #0x8]
10080709c:     	ldr	x8, [x8, #0x30]
1008070a0:     	mov	x0, x24
1008070a4:     	blr	x8
1008070a8:     	mov	w1, #0x17e              ; =382
1008070ac:     	cbnz	x25, 0x100806ee8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x174>
1008070b0:     	b	0x1008070d4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x360>
1008070b4:     	cbz	x0, 0x1008072a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x52c>
1008070b8:     	ldr	q0, [x21, #0x60]
1008070bc:     	str	q0, [sp, #0x20]
1008070c0:     	ldr	x25, [x21, #0x70]
1008070c4:     	str	xzr, [x21, #0x70]
1008070c8:     	mov	w1, #0x17e              ; =382
1008070cc:     	stp	xzr, xzr, [x21, #0x60]
1008070d0:     	cbnz	x25, 0x100806ee8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x174>
1008070d4:     	mov	x0, x23
1008070d8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1008070dc:     	mov	x24, x0
1008070e0:     	stp	x19, x22, [sp, #0x8]
1008070e4:     	str	x20, [sp]
1008070e8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1008070ec:     	add	x1, x1, #0x97d
1008070f0:     	mov	x0, x23
1008070f4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1008070f8:     	ldr	x0, [x26, #0x5e8]
1008070fc:     	cmp	x23, x0
100807100:     	b.ne	0x100807124 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x3b0>
100807104:     	ldr	x8, [x0]
100807108:     	subs	x8, x8, #0x1
10080710c:     	str	x8, [x0]
100807110:     	b.ne	0x100807120 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x3ac>
100807114:     	ldr	x8, [x0, #0x8]
100807118:     	ldr	x8, [x8, #0x30]
10080711c:     	blr	x8
100807120:     	str	xzr, [x26, #0x5e8]
100807124:     	ldr	x8, [x21, #0x38]
100807128:     	ldr	x9, [x8, #0x8]
10080712c:     	ldp	x23, x9, [x9, #0x28]
100807130:     	str	x9, [x8, #0x8]
100807134:     	mov	w8, #-0x1               ; =-1
100807138:     	str	w8, [x23, #0x40]
10080713c:     	ldr	x0, [x23, #0x10]
100807140:     	cbz	x0, 0x100807158 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x3e4>
100807144:     	str	xzr, [x23, #0x10]
100807148:     	ldr	x8, [x0]
10080714c:     	subs	x8, x8, #0x1
100807150:     	str	x8, [x0]
100807154:     	b.eq	0x1008071cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x458>
100807158:     	ldr	x8, [x23]
10080715c:     	subs	x8, x8, #0x1
100807160:     	str	x8, [x23]
100807164:     	b.ne	0x100807178 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x404>
100807168:     	ldr	x8, [x23, #0x8]
10080716c:     	ldr	x8, [x8, #0x30]
100807170:     	mov	x0, x23
100807174:     	blr	x8
100807178:     	str	xzr, [x23, #0x88]
10080717c:     	cbz	x22, 0x100807190 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x41c>
100807180:     	ldr	x8, [x22]
100807184:     	subs	x8, x8, #0x1
100807188:     	str	x8, [x22]
10080718c:     	b.eq	0x1008071ec <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x478>
100807190:     	ldr	x8, [x20]
100807194:     	subs	x8, x8, #0x1
100807198:     	str	x8, [x20]
10080719c:     	b.eq	0x10080720c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x498>
1008071a0:     	ldr	x8, [x19]
1008071a4:     	subs	x8, x8, #0x1
1008071a8:     	str	x8, [x19]
1008071ac:     	b.eq	0x10080722c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x4b8>
1008071b0:     	ldp	x0, x20, [x21, #0x60]
1008071b4:     	ldr	x19, [x21, #0x70]
1008071b8:     	ldr	q0, [sp, #0x20]
1008071bc:     	str	q0, [x21, #0x60]
1008071c0:     	str	x24, [x21, #0x70]
1008071c4:     	cbnz	x0, 0x100807254 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x4e0>
1008071c8:     	b	0x100807270 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x4fc>
1008071cc:     	ldr	x8, [x0, #0x8]
1008071d0:     	ldr	x8, [x8, #0x30]
1008071d4:     	blr	x8
1008071d8:     	ldr	x8, [x23]
1008071dc:     	subs	x8, x8, #0x1
1008071e0:     	str	x8, [x23]
1008071e4:     	b.ne	0x100807178 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x404>
1008071e8:     	b	0x100807168 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x3f4>
1008071ec:     	ldr	x8, [x22, #0x8]
1008071f0:     	ldr	x8, [x8, #0x30]
1008071f4:     	mov	x0, x22
1008071f8:     	blr	x8
1008071fc:     	ldr	x8, [x20]
100807200:     	subs	x8, x8, #0x1
100807204:     	str	x8, [x20]
100807208:     	b.ne	0x1008071a0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x42c>
10080720c:     	ldr	x8, [x20, #0x8]
100807210:     	ldr	x8, [x8, #0x30]
100807214:     	mov	x0, x20
100807218:     	blr	x8
10080721c:     	ldr	x8, [x19]
100807220:     	subs	x8, x8, #0x1
100807224:     	str	x8, [x19]
100807228:     	b.ne	0x1008071b0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x43c>
10080722c:     	ldr	x8, [x19, #0x8]
100807230:     	ldr	x8, [x8, #0x30]
100807234:     	mov	x0, x19
100807238:     	blr	x8
10080723c:     	ldp	x0, x20, [x21, #0x60]
100807240:     	ldr	x19, [x21, #0x70]
100807244:     	ldr	q0, [sp, #0x20]
100807248:     	str	q0, [x21, #0x60]
10080724c:     	str	x24, [x21, #0x70]
100807250:     	cbz	x0, 0x100807270 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x4fc>
100807254:     	ldr	x8, [x0]
100807258:     	subs	x8, x8, #0x1
10080725c:     	str	x8, [x0]
100807260:     	b.ne	0x100807270 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x4fc>
100807264:     	ldr	x8, [x0, #0x8]
100807268:     	ldr	x8, [x8, #0x30]
10080726c:     	blr	x8
100807270:     	cbz	x20, 0x100807294 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x520>
100807274:     	ldr	x8, [x20]
100807278:     	subs	x8, x8, #0x1
10080727c:     	str	x8, [x20]
100807280:     	b.ne	0x100807294 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x520>
100807284:     	ldr	x8, [x20, #0x8]
100807288:     	ldr	x8, [x8, #0x30]
10080728c:     	mov	x0, x20
100807290:     	blr	x8
100807294:     	mov	x23, #0x0               ; =0
100807298:     	cbnz	x19, 0x100807324 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x5b0>
10080729c:     	b	0x100807344 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x5d0>
1008072a0:     	ldr	x8, [x20]
1008072a4:     	add	x8, x8, #0x1
1008072a8:     	str	x8, [x20]
1008072ac:     	mov	x23, x20
1008072b0:     	ldr	x8, [x21, #0x38]
1008072b4:     	ldr	x9, [x8, #0x8]
1008072b8:     	ldp	x21, x9, [x9, #0x28]
1008072bc:     	str	x9, [x8, #0x8]
1008072c0:     	mov	w8, #-0x1               ; =-1
1008072c4:     	str	w8, [x21, #0x40]
1008072c8:     	ldr	x0, [x21, #0x10]
1008072cc:     	cbz	x0, 0x1008072f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x57c>
1008072d0:     	str	xzr, [x21, #0x10]
1008072d4:     	ldr	x8, [x0]
1008072d8:     	subs	x8, x8, #0x1
1008072dc:     	str	x8, [x0]
1008072e0:     	b.ne	0x1008072f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x57c>
1008072e4:     	ldr	x8, [x0, #0x8]
1008072e8:     	ldr	x8, [x8, #0x30]
1008072ec:     	blr	x8
1008072f0:     	ldr	x8, [x21]
1008072f4:     	subs	x8, x8, #0x1
1008072f8:     	str	x8, [x21]
1008072fc:     	b.eq	0x100807368 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x5f4>
100807300:     	str	xzr, [x21, #0x88]
100807304:     	ldr	x8, [x22]
100807308:     	subs	x8, x8, #0x1
10080730c:     	str	x8, [x22]
100807310:     	b.eq	0x10080738c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x618>
100807314:     	ldr	x8, [x20]
100807318:     	subs	x8, x8, #0x1
10080731c:     	str	x8, [x20]
100807320:     	b.eq	0x1008073ac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x638>
100807324:     	ldr	x8, [x19]
100807328:     	subs	x8, x8, #0x1
10080732c:     	str	x8, [x19]
100807330:     	b.ne	0x100807344 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x5d0>
100807334:     	ldr	x8, [x19, #0x8]
100807338:     	ldr	x8, [x8, #0x30]
10080733c:     	mov	x0, x19
100807340:     	blr	x8
100807344:     	mov	x0, x23
100807348:     	ldp	x29, x30, [sp, #0x80]
10080734c:     	ldp	x20, x19, [sp, #0x70]
100807350:     	ldp	x22, x21, [sp, #0x60]
100807354:     	ldp	x24, x23, [sp, #0x50]
100807358:     	ldp	x26, x25, [sp, #0x40]
10080735c:     	ldp	x28, x27, [sp, #0x30]
100807360:     	add	sp, sp, #0x90
100807364:     	ret
100807368:     	ldr	x8, [x21, #0x8]
10080736c:     	ldr	x8, [x8, #0x30]
100807370:     	mov	x0, x21
100807374:     	blr	x8
100807378:     	str	xzr, [x21, #0x88]
10080737c:     	ldr	x8, [x22]
100807380:     	subs	x8, x8, #0x1
100807384:     	str	x8, [x22]
100807388:     	b.ne	0x100807314 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x5a0>
10080738c:     	ldr	x8, [x22, #0x8]
100807390:     	ldr	x8, [x8, #0x30]
100807394:     	mov	x0, x22
100807398:     	blr	x8
10080739c:     	ldr	x8, [x20]
1008073a0:     	subs	x8, x8, #0x1
1008073a4:     	str	x8, [x20]
1008073a8:     	b.ne	0x100807324 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x5b0>
1008073ac:     	ldr	x8, [x20, #0x8]
1008073b0:     	ldr	x8, [x8, #0x30]
1008073b4:     	mov	x0, x20
1008073b8:     	blr	x8
1008073bc:     	ldr	x8, [x19]
1008073c0:     	subs	x8, x8, #0x1
1008073c4:     	str	x8, [x19]
1008073c8:     	b.ne	0x100807344 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x5d0>
1008073cc:     	b	0x100807334 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x5c0>

00000001008073d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error>:
1008073d0:     	sub	sp, sp, #0xc0
1008073d4:     	stp	x28, x27, [sp, #0x60]
1008073d8:     	stp	x26, x25, [sp, #0x70]
1008073dc:     	stp	x24, x23, [sp, #0x80]
1008073e0:     	stp	x22, x21, [sp, #0x90]
1008073e4:     	stp	x20, x19, [sp, #0xa0]
1008073e8:     	stp	x29, x30, [sp, #0xb0]
1008073ec:     	add	x29, sp, #0xb0
1008073f0:     	mov	x19, x2
1008073f4:     	mov	x20, x0
1008073f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1008073fc:     	ldr	x8, [x8, #0x10]
100807400:     	ldr	x8, [x8]
100807404:     	str	x8, [sp, #0x58]
100807408:     	ldr	x0, [x2]
10080740c:     	bl	0x102408a88 <_Nuitka_Cell_New1>
100807410:     	mov	x21, x0
100807414:     	ldr	x19, [x19, #0x8]
100807418:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
10080741c:     	ldr	x24, [x8, #0x5f0]
100807420:     	cbz	x24, 0x100807460 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x90>
100807424:     	ldr	x8, [x24]
100807428:     	cmp	x8, #0x2
10080742c:     	b.lt	0x10080743c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x6c>
100807430:     	sub	x8, x8, #0x1
100807434:     	str	x8, [x24]
100807438:     	b	0x100807460 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x90>
10080743c:     	ldr	x9, [x24, #0x10]
100807440:     	cbz	x9, 0x100807488 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0xb8>
100807444:     	subs	x8, x8, #0x1
100807448:     	str	x8, [x24]
10080744c:     	b.ne	0x100807460 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x90>
100807450:     	ldr	x8, [x24, #0x8]
100807454:     	ldr	x8, [x8, #0x30]
100807458:     	mov	x0, x24
10080745c:     	blr	x8
100807460:     	adrp	x22, 0x102604000 <__MergedGlobals.83+0x480>
100807464:     	add	x22, x22, #0x4b0
100807468:     	ldr	x1, [x22]
10080746c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100807470:     	ldr	x2, [x8, #0xad0]
100807474:     	mov	x0, x20
100807478:     	mov	w3, #0x30               ; =48
10080747c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100807480:     	mov	x24, x0
100807484:     	str	x0, [x22, #0x140]
100807488:     	ldr	x9, [x20, #0x38]
10080748c:     	add	x10, x24, #0x58
100807490:     	ldr	x8, [x9, #0x8]
100807494:     	str	x8, [x24, #0x88]
100807498:     	str	x10, [x9, #0x8]
10080749c:     	cbz	x8, 0x1008074e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x118>
1008074a0:     	ldrb	w9, [x8, #0x45]
1008074a4:     	cmp	w9, #0x1
1008074a8:     	b.eq	0x1008074c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0xf8>
1008074ac:     	ldr	x9, [x8, #0x38]
1008074b0:     	ldr	x10, [x8, #0x20]
1008074b4:     	ldrsw	x11, [x10, #0xa8]
1008074b8:     	add	x10, x10, x11, lsl #1
1008074bc:     	add	x10, x10, #0xb8
1008074c0:     	cmp	x9, x10
1008074c4:     	b.lo	0x1008074e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x118>
1008074c8:     	ldr	x9, [x24, #0x80]
1008074cc:     	cbz	x9, 0x1008074e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x118>
1008074d0:     	ldr	x8, [x8, #0x28]
1008074d4:     	str	x8, [x9, #0x10]
1008074d8:     	cbz	x8, 0x1008074e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x118>
1008074dc:     	ldr	x9, [x8]
1008074e0:     	add	x9, x9, #0x1
1008074e4:     	str	x9, [x8]
1008074e8:     	str	wzr, [x24, #0x40]
1008074ec:     	ldr	x8, [x24]
1008074f0:     	add	x8, x8, #0x1
1008074f4:     	str	x8, [x24]
1008074f8:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1008074fc:     	add	x28, x28, #0xf78
100807500:     	ldr	x2, [x28, #0x160]
100807504:     	mov	x0, x20
100807508:     	mov	x1, x19
10080750c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100807510:     	mov	x23, x0
100807514:     	cbz	x0, 0x10080763c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x26c>
100807518:     	mov	w8, #0x182              ; =386
10080751c:     	str	w8, [x24, #0x28]
100807520:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100807524:     	ldr	x2, [x8, #0x980]
100807528:     	mov	x0, x20
10080752c:     	mov	x1, x23
100807530:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100807534:     	mov	x22, x0
100807538:     	ldr	x8, [x23]
10080753c:     	subs	x8, x8, #0x1
100807540:     	str	x8, [x23]
100807544:     	b.eq	0x10080764c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x27c>
100807548:     	cbz	x22, 0x100807660 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x290>
10080754c:     	ldr	x2, [x28, #0x160]
100807550:     	mov	x0, x20
100807554:     	mov	x1, x19
100807558:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10080755c:     	mov	x25, x0
100807560:     	cbz	x0, 0x100807684 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x2b4>
100807564:     	mov	w8, #0x183              ; =387
100807568:     	str	w8, [x24, #0x28]
10080756c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100807570:     	ldr	x2, [x8, #0xa58]
100807574:     	mov	x0, x20
100807578:     	mov	x1, x25
10080757c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100807580:     	mov	x23, x0
100807584:     	ldr	x8, [x25]
100807588:     	subs	x8, x8, #0x1
10080758c:     	str	x8, [x25]
100807590:     	b.eq	0x100807690 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x2c0>
100807594:     	cbz	x23, 0x1008076a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x2d4>
100807598:     	ldr	x2, [x28, #0x160]
10080759c:     	mov	x0, x20
1008075a0:     	mov	x1, x19
1008075a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008075a8:     	mov	x25, x0
1008075ac:     	cbz	x0, 0x1008076c4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x2f4>
1008075b0:     	mov	w8, #0x185              ; =389
1008075b4:     	str	w8, [x24, #0x28]
1008075b8:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
1008075bc:     	ldr	x2, [x27, #0xa60]
1008075c0:     	mov	x0, x20
1008075c4:     	mov	x1, x25
1008075c8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1008075cc:     	mov	x26, x0
1008075d0:     	ldr	x8, [x25]
1008075d4:     	subs	x8, x8, #0x1
1008075d8:     	str	x8, [x25]
1008075dc:     	b.ne	0x1008075f0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x220>
1008075e0:     	ldr	x8, [x25, #0x8]
1008075e4:     	ldr	x8, [x8, #0x30]
1008075e8:     	mov	x0, x25
1008075ec:     	blr	x8
1008075f0:     	cbz	x26, 0x1008076cc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x2fc>
1008075f4:     	mov	x0, x20
1008075f8:     	mov	w1, #0x3                ; =3
1008075fc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100807600:     	mov	x25, x0
100807604:     	str	x26, [x0, #0x18]
100807608:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10080760c:     	ldr	x1, [x1, #0x98]
100807610:     	mov	x0, x22
100807614:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100807618:     	cmn	w0, #0x1
10080761c:     	b.eq	0x100807a9c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x6cc>
100807620:     	cbnz	w0, 0x1008079c0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x5f0>
100807624:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100807628:     	ldr	x0, [x0, #0x388]
10080762c:     	ldr	x8, [x0]
100807630:     	add	x8, x8, #0x1
100807634:     	str	x8, [x0]
100807638:     	b	0x100807a1c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x64c>
10080763c:     	mov	x22, #0x0               ; =0
100807640:     	mov	x26, #0x0               ; =0
100807644:     	mov	x25, #0x0               ; =0
100807648:     	b	0x10080766c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x29c>
10080764c:     	ldr	x8, [x23, #0x8]
100807650:     	ldr	x8, [x8, #0x30]
100807654:     	mov	x0, x23
100807658:     	blr	x8
10080765c:     	cbnz	x22, 0x10080754c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x17c>
100807660:     	mov	x26, #0x0               ; =0
100807664:     	mov	x25, #0x0               ; =0
100807668:     	mov	x23, #0x0               ; =0
10080766c:     	ldr	q0, [x20, #0x60]
100807670:     	str	q0, [sp, #0x30]
100807674:     	ldr	x27, [x20, #0x70]
100807678:     	str	xzr, [x20, #0x70]
10080767c:     	mov	w1, #0x182              ; =386
100807680:     	b	0x1008076e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x314>
100807684:     	mov	x26, #0x0               ; =0
100807688:     	mov	x23, #0x0               ; =0
10080768c:     	b	0x1008076ac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x2dc>
100807690:     	ldr	x8, [x25, #0x8]
100807694:     	ldr	x8, [x8, #0x30]
100807698:     	mov	x0, x25
10080769c:     	blr	x8
1008076a0:     	cbnz	x23, 0x100807598 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x1c8>
1008076a4:     	mov	x26, #0x0               ; =0
1008076a8:     	mov	x25, #0x0               ; =0
1008076ac:     	ldr	q0, [x20, #0x60]
1008076b0:     	str	q0, [sp, #0x30]
1008076b4:     	ldr	x27, [x20, #0x70]
1008076b8:     	str	xzr, [x20, #0x70]
1008076bc:     	mov	w1, #0x183              ; =387
1008076c0:     	b	0x1008076e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x314>
1008076c4:     	mov	x26, #0x0               ; =0
1008076c8:     	b	0x1008076d0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x300>
1008076cc:     	mov	x25, #0x0               ; =0
1008076d0:     	ldr	q0, [x20, #0x60]
1008076d4:     	str	q0, [sp, #0x30]
1008076d8:     	ldr	x27, [x20, #0x70]
1008076dc:     	str	xzr, [x20, #0x70]
1008076e0:     	mov	w1, #0x185              ; =389
1008076e4:     	stp	xzr, xzr, [x20, #0x60]
1008076e8:     	cbz	x27, 0x100807724 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x354>
1008076ec:     	ldr	x8, [x27, #0x18]
1008076f0:     	cmp	x8, x24
1008076f4:     	b.eq	0x100807734 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x364>
1008076f8:     	mov	x0, x24
1008076fc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100807700:     	mov	x28, x0
100807704:     	str	x27, [x0, #0x10]
100807708:     	ldr	x8, [x27]
10080770c:     	cbnz	x8, 0x100807738 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x368>
100807710:     	ldr	x8, [x27, #0x8]
100807714:     	ldr	x8, [x8, #0x30]
100807718:     	mov	x0, x27
10080771c:     	blr	x8
100807720:     	b	0x100807738 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x368>
100807724:     	mov	x0, x24
100807728:     	bl	0x102443930 <_MAKE_TRACEBACK>
10080772c:     	mov	x28, x0
100807730:     	b	0x100807738 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x368>
100807734:     	mov	x28, x27
100807738:     	stp	x25, x26, [sp, #0x20]
10080773c:     	stp	x22, x23, [sp, #0x10]
100807740:     	stp	x21, x19, [sp]
100807744:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100807748:     	add	x1, x1, #0x436
10080774c:     	mov	x0, x24
100807750:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100807754:     	adrp	x27, 0x102604000 <__MergedGlobals.83+0x480>
100807758:     	ldr	x0, [x27, #0x5f0]
10080775c:     	cmp	x24, x0
100807760:     	b.ne	0x100807784 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x3b4>
100807764:     	ldr	x8, [x0]
100807768:     	subs	x8, x8, #0x1
10080776c:     	str	x8, [x0]
100807770:     	b.ne	0x100807780 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x3b0>
100807774:     	ldr	x8, [x0, #0x8]
100807778:     	ldr	x8, [x8, #0x30]
10080777c:     	blr	x8
100807780:     	str	xzr, [x27, #0x5f0]
100807784:     	ldr	x8, [x20, #0x38]
100807788:     	ldr	x9, [x8, #0x8]
10080778c:     	ldp	x24, x9, [x9, #0x28]
100807790:     	str	x9, [x8, #0x8]
100807794:     	mov	w8, #-0x1               ; =-1
100807798:     	str	w8, [x24, #0x40]
10080779c:     	ldr	x0, [x24, #0x10]
1008077a0:     	cbz	x0, 0x1008077b8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x3e8>
1008077a4:     	str	xzr, [x24, #0x10]
1008077a8:     	ldr	x8, [x0]
1008077ac:     	subs	x8, x8, #0x1
1008077b0:     	str	x8, [x0]
1008077b4:     	b.eq	0x1008077e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x414>
1008077b8:     	ldr	x8, [x24]
1008077bc:     	subs	x8, x8, #0x1
1008077c0:     	str	x8, [x24]
1008077c4:     	b.eq	0x100807800 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x430>
1008077c8:     	str	xzr, [x24, #0x88]
1008077cc:     	ldr	x8, [x21]
1008077d0:     	subs	x8, x8, #0x1
1008077d4:     	str	x8, [x21]
1008077d8:     	b.eq	0x100807824 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x454>
1008077dc:     	cbnz	x22, 0x100807838 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x468>
1008077e0:     	b	0x100807858 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x488>
1008077e4:     	ldr	x8, [x0, #0x8]
1008077e8:     	ldr	x8, [x8, #0x30]
1008077ec:     	blr	x8
1008077f0:     	ldr	x8, [x24]
1008077f4:     	subs	x8, x8, #0x1
1008077f8:     	str	x8, [x24]
1008077fc:     	b.ne	0x1008077c8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x3f8>
100807800:     	ldr	x8, [x24, #0x8]
100807804:     	ldr	x8, [x8, #0x30]
100807808:     	mov	x0, x24
10080780c:     	blr	x8
100807810:     	str	xzr, [x24, #0x88]
100807814:     	ldr	x8, [x21]
100807818:     	subs	x8, x8, #0x1
10080781c:     	str	x8, [x21]
100807820:     	b.ne	0x1008077dc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x40c>
100807824:     	ldr	x8, [x21, #0x8]
100807828:     	ldr	x8, [x8, #0x30]
10080782c:     	mov	x0, x21
100807830:     	blr	x8
100807834:     	cbz	x22, 0x100807858 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x488>
100807838:     	ldr	x8, [x22]
10080783c:     	subs	x8, x8, #0x1
100807840:     	str	x8, [x22]
100807844:     	b.ne	0x100807858 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x488>
100807848:     	ldr	x8, [x22, #0x8]
10080784c:     	ldr	x8, [x8, #0x30]
100807850:     	mov	x0, x22
100807854:     	blr	x8
100807858:     	cbz	x23, 0x10080787c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x4ac>
10080785c:     	ldr	x8, [x23]
100807860:     	subs	x8, x8, #0x1
100807864:     	str	x8, [x23]
100807868:     	b.ne	0x10080787c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x4ac>
10080786c:     	ldr	x8, [x23, #0x8]
100807870:     	ldr	x8, [x8, #0x30]
100807874:     	mov	x0, x23
100807878:     	blr	x8
10080787c:     	cbz	x25, 0x100807890 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x4c0>
100807880:     	ldr	x8, [x25]
100807884:     	subs	x8, x8, #0x1
100807888:     	str	x8, [x25]
10080788c:     	b.eq	0x100807984 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x5b4>
100807890:     	cbz	x26, 0x1008078a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x4d4>
100807894:     	ldr	x8, [x26]
100807898:     	subs	x8, x8, #0x1
10080789c:     	str	x8, [x26]
1008078a0:     	b.eq	0x10080799c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x5cc>
1008078a4:     	ldr	x8, [x19]
1008078a8:     	subs	x8, x8, #0x1
1008078ac:     	str	x8, [x19]
1008078b0:     	b.ne	0x1008078c4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x4f4>
1008078b4:     	ldr	x8, [x19, #0x8]
1008078b8:     	ldr	x8, [x8, #0x30]
1008078bc:     	mov	x0, x19
1008078c0:     	blr	x8
1008078c4:     	ldp	x0, x21, [x20, #0x60]
1008078c8:     	ldr	x19, [x20, #0x70]
1008078cc:     	ldr	q0, [sp, #0x30]
1008078d0:     	str	q0, [x20, #0x60]
1008078d4:     	str	x28, [x20, #0x70]
1008078d8:     	cbz	x0, 0x1008078f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x528>
1008078dc:     	ldr	x8, [x0]
1008078e0:     	subs	x8, x8, #0x1
1008078e4:     	str	x8, [x0]
1008078e8:     	b.ne	0x1008078f8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x528>
1008078ec:     	ldr	x8, [x0, #0x8]
1008078f0:     	ldr	x8, [x8, #0x30]
1008078f4:     	blr	x8
1008078f8:     	cbz	x21, 0x10080791c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x54c>
1008078fc:     	ldr	x8, [x21]
100807900:     	subs	x8, x8, #0x1
100807904:     	str	x8, [x21]
100807908:     	b.ne	0x10080791c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x54c>
10080790c:     	ldr	x8, [x21, #0x8]
100807910:     	ldr	x8, [x8, #0x30]
100807914:     	mov	x0, x21
100807918:     	blr	x8
10080791c:     	mov	x0, #0x0                ; =0
100807920:     	cbz	x19, 0x10080794c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x57c>
100807924:     	ldr	x8, [x19]
100807928:     	subs	x8, x8, #0x1
10080792c:     	str	x8, [x19]
100807930:     	b.ne	0x10080794c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x57c>
100807934:     	ldr	x8, [x19, #0x8]
100807938:     	ldr	x8, [x8, #0x30]
10080793c:     	mov	x20, x0
100807940:     	mov	x0, x19
100807944:     	blr	x8
100807948:     	mov	x0, x20
10080794c:     	ldr	x8, [sp, #0x58]
100807950:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100807954:     	ldr	x9, [x9, #0x10]
100807958:     	ldr	x9, [x9]
10080795c:     	cmp	x9, x8
100807960:     	b.ne	0x100807dc4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x9f4>
100807964:     	ldp	x29, x30, [sp, #0xb0]
100807968:     	ldp	x20, x19, [sp, #0xa0]
10080796c:     	ldp	x22, x21, [sp, #0x90]
100807970:     	ldp	x24, x23, [sp, #0x80]
100807974:     	ldp	x26, x25, [sp, #0x70]
100807978:     	ldp	x28, x27, [sp, #0x60]
10080797c:     	add	sp, sp, #0xc0
100807980:     	ret
100807984:     	ldr	x8, [x25, #0x8]
100807988:     	ldr	x8, [x8, #0x30]
10080798c:     	mov	x0, x25
100807990:     	blr	x8
100807994:     	cbnz	x26, 0x100807894 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x4c4>
100807998:     	b	0x1008078a4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x4d4>
10080799c:     	ldr	x8, [x26, #0x8]
1008079a0:     	ldr	x8, [x8, #0x30]
1008079a4:     	mov	x0, x26
1008079a8:     	blr	x8
1008079ac:     	ldr	x8, [x19]
1008079b0:     	subs	x8, x8, #0x1
1008079b4:     	str	x8, [x19]
1008079b8:     	b.ne	0x1008078c4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x4f4>
1008079bc:     	b	0x1008078b4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x4e4>
1008079c0:     	ldr	x2, [x28, #0x160]
1008079c4:     	mov	x0, x20
1008079c8:     	mov	x1, x22
1008079cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1008079d0:     	mov	w1, #0x186              ; =390
1008079d4:     	cbz	x0, 0x100807aa0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x6d0>
1008079d8:     	mov	x26, x0
1008079dc:     	str	w1, [x24, #0x28]
1008079e0:     	ldr	x2, [x27, #0xa60]
1008079e4:     	mov	x0, x20
1008079e8:     	mov	x1, x26
1008079ec:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1008079f0:     	ldr	x8, [x26]
1008079f4:     	subs	x8, x8, #0x1
1008079f8:     	str	x8, [x26]
1008079fc:     	b.ne	0x100807a18 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x648>
100807a00:     	ldr	x8, [x26, #0x8]
100807a04:     	ldr	x8, [x8, #0x30]
100807a08:     	str	x0, [sp, #0x30]
100807a0c:     	mov	x0, x26
100807a10:     	blr	x8
100807a14:     	ldr	x0, [sp, #0x30]
100807a18:     	cbz	x0, 0x100807a9c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x6cc>
100807a1c:     	str	x0, [x25, #0x20]
100807a20:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100807a24:     	ldr	x1, [x1, #0x98]
100807a28:     	mov	x0, x23
100807a2c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100807a30:     	cmn	w0, #0x1
100807a34:     	b.eq	0x100807a94 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x6c4>
100807a38:     	cbz	w0, 0x100807af4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x724>
100807a3c:     	ldr	x2, [x28, #0x160]
100807a40:     	mov	x0, x20
100807a44:     	mov	x1, x23
100807a48:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100807a4c:     	mov	w1, #0x187              ; =391
100807a50:     	cbz	x0, 0x100807aa0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x6d0>
100807a54:     	mov	x26, x0
100807a58:     	str	w1, [x24, #0x28]
100807a5c:     	ldr	x2, [x27, #0xa60]
100807a60:     	mov	x0, x20
100807a64:     	mov	x1, x26
100807a68:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100807a6c:     	mov	x27, x0
100807a70:     	ldr	x8, [x26]
100807a74:     	subs	x8, x8, #0x1
100807a78:     	str	x8, [x26]
100807a7c:     	b.ne	0x100807a90 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x6c0>
100807a80:     	ldr	x8, [x26, #0x8]
100807a84:     	ldr	x8, [x8, #0x30]
100807a88:     	mov	x0, x26
100807a8c:     	blr	x8
100807a90:     	cbnz	x27, 0x100807b04 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x734>
100807a94:     	mov	w1, #0x187              ; =391
100807a98:     	b	0x100807aa0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x6d0>
100807a9c:     	mov	w1, #0x186              ; =390
100807aa0:     	ldr	q0, [x20, #0x60]
100807aa4:     	str	q0, [sp, #0x30]
100807aa8:     	ldr	x27, [x20, #0x70]
100807aac:     	stp	xzr, xzr, [x20, #0x68]
100807ab0:     	str	xzr, [x20, #0x60]
100807ab4:     	ldr	x8, [x25]
100807ab8:     	subs	x8, x8, #0x1
100807abc:     	str	x8, [x25]
100807ac0:     	b.eq	0x100807ad0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x700>
100807ac4:     	mov	x26, #0x0               ; =0
100807ac8:     	mov	x25, #0x0               ; =0
100807acc:     	b	0x1008076e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x318>
100807ad0:     	ldr	x8, [x25, #0x8]
100807ad4:     	ldr	x8, [x8, #0x30]
100807ad8:     	mov	x0, x25
100807adc:     	mov	x25, x1
100807ae0:     	blr	x8
100807ae4:     	mov	x1, x25
100807ae8:     	mov	x26, #0x0               ; =0
100807aec:     	mov	x25, #0x0               ; =0
100807af0:     	b	0x1008076e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x318>
100807af4:     	ldr	x8, [x23]
100807af8:     	add	x8, x8, #0x1
100807afc:     	str	x8, [x23]
100807b00:     	mov	x27, x23
100807b04:     	str	x27, [x25, #0x28]
100807b08:     	mov	x0, x25
100807b0c:     	bl	0x10249ee14 <_MAKE_ITERATOR>
100807b10:     	mov	x26, x0
100807b14:     	cbz	x0, 0x100807c94 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x8c4>
100807b18:     	str	x21, [sp, #0x48]
100807b1c:     	ldr	x8, [x21]
100807b20:     	add	x8, x8, #0x1
100807b24:     	str	x8, [x21]
100807b28:     	mov	x0, x26
100807b2c:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100807b30:     	str	x0, [sp, #0x50]
100807b34:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100807b38:     	ldr	x1, [x8, #0xad0]
100807b3c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100807b40:     	add	x8, x8, #0x490
100807b44:     	ldr	x2, [x8, #0x250]
100807b48:     	ldr	x3, [x8, #0x5f0]
100807b4c:     	ldr	x4, [x8]
100807b50:     	adrp	x0, 0x100807000 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__22__command_error+0x28c>
100807b54:     	add	x0, x0, #0xe38
100807b58:     	add	x5, sp, #0x48
100807b5c:     	mov	w6, #0x2                ; =2
100807b60:     	mov	w7, #0x478              ; =1144
100807b64:     	bl	0x102405f44 <_Nuitka_Generator_New>
100807b68:     	mov	x27, x0
100807b6c:     	ldr	x8, [x26]
100807b70:     	subs	x8, x8, #0x1
100807b74:     	str	x8, [x26]
100807b78:     	b.ne	0x100807b8c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x7bc>
100807b7c:     	ldr	x8, [x26, #0x8]
100807b80:     	ldr	x8, [x8, #0x30]
100807b84:     	mov	x0, x26
100807b88:     	blr	x8
100807b8c:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100807b90:     	ldr	x8, [x8, #0xa68]
100807b94:     	str	x8, [sp, #0x30]
100807b98:     	ldr	x8, [x27, #0x8]
100807b9c:     	ldr	x8, [x8, #0xe0]
100807ba0:     	mov	x0, x27
100807ba4:     	blr	x8
100807ba8:     	mov	x26, x0
100807bac:     	cbz	x0, 0x100807dc8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x9f8>
100807bb0:     	ldr	x8, [x27]
100807bb4:     	subs	x8, x8, #0x1
100807bb8:     	str	x8, [x27]
100807bbc:     	b.eq	0x100807df4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0xa24>
100807bc0:     	cbz	x26, 0x100807e08 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0xa38>
100807bc4:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
100807bc8:     	ldr	x27, [x8, #0xa70]
100807bcc:     	mov	x0, x20
100807bd0:     	mov	w1, #0x2                ; =2
100807bd4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100807bd8:     	ldr	x8, [x27]
100807bdc:     	add	x8, x8, #0x1
100807be0:     	str	x8, [x27]
100807be4:     	str	x27, [x0, #0x18]
100807be8:     	mov	x27, x0
100807bec:     	ldr	x2, [x28, #0x48]
100807bf0:     	mov	x0, x20
100807bf4:     	mov	x1, x26
100807bf8:     	bl	0x10241882c <_BUILTIN_FORMAT>
100807bfc:     	cbz	x0, 0x100807cac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x8dc>
100807c00:     	str	x0, [x27, #0x20]
100807c04:     	ldr	x0, [x28, #0x48]
100807c08:     	mov	x1, x27
100807c0c:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100807c10:     	mov	x24, x0
100807c14:     	ldr	x8, [x27]
100807c18:     	subs	x8, x8, #0x1
100807c1c:     	str	x8, [x27]
100807c20:     	b.eq	0x100807cdc <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x90c>
100807c24:     	ldr	x0, [x20, #0x38]
100807c28:     	bl	0x1007f76b4 <_popFrameStack>
100807c2c:     	ldr	x8, [x21]
100807c30:     	subs	x8, x8, #0x1
100807c34:     	str	x8, [x21]
100807c38:     	b.eq	0x100807d04 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x934>
100807c3c:     	ldr	x8, [x22]
100807c40:     	subs	x8, x8, #0x1
100807c44:     	str	x8, [x22]
100807c48:     	b.eq	0x100807d24 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x954>
100807c4c:     	ldr	x8, [x23]
100807c50:     	subs	x8, x8, #0x1
100807c54:     	str	x8, [x23]
100807c58:     	b.eq	0x100807d44 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x974>
100807c5c:     	ldr	x8, [x25]
100807c60:     	subs	x8, x8, #0x1
100807c64:     	str	x8, [x25]
100807c68:     	b.eq	0x100807d64 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x994>
100807c6c:     	ldr	x8, [x26]
100807c70:     	subs	x8, x8, #0x1
100807c74:     	str	x8, [x26]
100807c78:     	b.eq	0x100807d84 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x9b4>
100807c7c:     	ldr	x8, [x19]
100807c80:     	subs	x8, x8, #0x1
100807c84:     	str	x8, [x19]
100807c88:     	mov	x0, x24
100807c8c:     	b.ne	0x10080794c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x57c>
100807c90:     	b	0x100807934 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x564>
100807c94:     	ldr	q0, [x20, #0x60]
100807c98:     	str	q0, [sp, #0x30]
100807c9c:     	ldr	x27, [x20, #0x70]
100807ca0:     	str	xzr, [x20, #0x70]
100807ca4:     	mov	w1, #0x18a              ; =394
100807ca8:     	b	0x1008076e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x314>
100807cac:     	ldr	q0, [x20, #0x60]
100807cb0:     	str	q0, [sp, #0x30]
100807cb4:     	mov	x9, x27
100807cb8:     	ldr	x27, [x20, #0x70]
100807cbc:     	stp	xzr, xzr, [x20, #0x68]
100807cc0:     	str	xzr, [x20, #0x60]
100807cc4:     	ldr	x8, [x9]
100807cc8:     	subs	x8, x8, #0x1
100807ccc:     	str	x8, [x9]
100807cd0:     	b.eq	0x100807dac <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x9dc>
100807cd4:     	mov	w1, #0x18d              ; =397
100807cd8:     	b	0x1008076e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x318>
100807cdc:     	ldr	x8, [x27, #0x8]
100807ce0:     	ldr	x8, [x8, #0x30]
100807ce4:     	mov	x0, x27
100807ce8:     	blr	x8
100807cec:     	ldr	x0, [x20, #0x38]
100807cf0:     	bl	0x1007f76b4 <_popFrameStack>
100807cf4:     	ldr	x8, [x21]
100807cf8:     	subs	x8, x8, #0x1
100807cfc:     	str	x8, [x21]
100807d00:     	b.ne	0x100807c3c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x86c>
100807d04:     	ldr	x8, [x21, #0x8]
100807d08:     	ldr	x8, [x8, #0x30]
100807d0c:     	mov	x0, x21
100807d10:     	blr	x8
100807d14:     	ldr	x8, [x22]
100807d18:     	subs	x8, x8, #0x1
100807d1c:     	str	x8, [x22]
100807d20:     	b.ne	0x100807c4c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x87c>
100807d24:     	ldr	x8, [x22, #0x8]
100807d28:     	ldr	x8, [x8, #0x30]
100807d2c:     	mov	x0, x22
100807d30:     	blr	x8
100807d34:     	ldr	x8, [x23]
100807d38:     	subs	x8, x8, #0x1
100807d3c:     	str	x8, [x23]
100807d40:     	b.ne	0x100807c5c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x88c>
100807d44:     	ldr	x8, [x23, #0x8]
100807d48:     	ldr	x8, [x8, #0x30]
100807d4c:     	mov	x0, x23
100807d50:     	blr	x8
100807d54:     	ldr	x8, [x25]
100807d58:     	subs	x8, x8, #0x1
100807d5c:     	str	x8, [x25]
100807d60:     	b.ne	0x100807c6c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x89c>
100807d64:     	ldr	x8, [x25, #0x8]
100807d68:     	ldr	x8, [x8, #0x30]
100807d6c:     	mov	x0, x25
100807d70:     	blr	x8
100807d74:     	ldr	x8, [x26]
100807d78:     	subs	x8, x8, #0x1
100807d7c:     	str	x8, [x26]
100807d80:     	b.ne	0x100807c7c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x8ac>
100807d84:     	ldr	x8, [x26, #0x8]
100807d88:     	ldr	x8, [x8, #0x30]
100807d8c:     	mov	x0, x26
100807d90:     	blr	x8
100807d94:     	ldr	x8, [x19]
100807d98:     	subs	x8, x8, #0x1
100807d9c:     	str	x8, [x19]
100807da0:     	mov	x0, x24
100807da4:     	b.ne	0x10080794c <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x57c>
100807da8:     	b	0x100807934 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x564>
100807dac:     	mov	x0, x9
100807db0:     	ldr	x8, [x9, #0x8]
100807db4:     	ldr	x8, [x8, #0x30]
100807db8:     	blr	x8
100807dbc:     	mov	w1, #0x18d              ; =397
100807dc0:     	b	0x1008076e8 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x318>
100807dc4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100807dc8:     	ldr	x26, [sp, #0x30]
100807dcc:     	mov	x0, x20
100807dd0:     	bl	0x1007fa400 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100807dd4:     	cbz	w0, 0x100807e20 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0xa50>
100807dd8:     	ldr	x8, [x26]
100807ddc:     	add	x8, x8, #0x1
100807de0:     	str	x8, [x26]
100807de4:     	ldr	x8, [x27]
100807de8:     	subs	x8, x8, #0x1
100807dec:     	str	x8, [x27]
100807df0:     	b.ne	0x100807bc0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x7f0>
100807df4:     	ldr	x8, [x27, #0x8]
100807df8:     	ldr	x8, [x8, #0x30]
100807dfc:     	mov	x0, x27
100807e00:     	blr	x8
100807e04:     	cbnz	x26, 0x100807bc4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x7f4>
100807e08:     	ldr	q0, [x20, #0x60]
100807e0c:     	str	q0, [sp, #0x30]
100807e10:     	ldr	x27, [x20, #0x70]
100807e14:     	str	xzr, [x20, #0x70]
100807e18:     	mov	w1, #0x189              ; =393
100807e1c:     	b	0x1008076e4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x314>
100807e20:     	mov	x26, #0x0               ; =0
100807e24:     	ldr	x8, [x27]
100807e28:     	subs	x8, x8, #0x1
100807e2c:     	str	x8, [x27]
100807e30:     	b.ne	0x100807bc0 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0x7f0>
100807e34:     	b	0x100807df4 <_impl_backend$services$cli_providers$codex_cli_adapter$$$function__23__event_error+0xa24>

