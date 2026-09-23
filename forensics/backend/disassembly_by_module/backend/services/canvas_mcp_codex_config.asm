; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_mcp_codex_config
; NOT original source code.

0000000100777fb4 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path>:
100777fb4:     	sub	sp, sp, #0xc0
100777fb8:     	stp	x28, x27, [sp, #0x60]
100777fbc:     	stp	x26, x25, [sp, #0x70]
100777fc0:     	stp	x24, x23, [sp, #0x80]
100777fc4:     	stp	x22, x21, [sp, #0x90]
100777fc8:     	stp	x20, x19, [sp, #0xa0]
100777fcc:     	stp	x29, x30, [sp, #0xb0]
100777fd0:     	add	x29, sp, #0xb0
100777fd4:     	mov	x19, x0
100777fd8:     	stp	xzr, xzr, [sp, #0x40]
100777fdc:     	str	xzr, [sp, #0x50]
100777fe0:     	adrp	x25, 0x102601000 <__MergedGlobals.99+0x290>
100777fe4:     	ldr	x20, [x25, #0x458]
100777fe8:     	cbz	x20, 0x100778028 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x74>
100777fec:     	ldr	x8, [x20]
100777ff0:     	cmp	x8, #0x2
100777ff4:     	b.lt	0x100778004 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x50>
100777ff8:     	sub	x8, x8, #0x1
100777ffc:     	str	x8, [x20]
100778000:     	b	0x100778028 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x74>
100778004:     	ldr	x9, [x20, #0x10]
100778008:     	cbz	x9, 0x100778050 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x9c>
10077800c:     	subs	x8, x8, #0x1
100778010:     	str	x8, [x20]
100778014:     	b.ne	0x100778028 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x74>
100778018:     	ldr	x8, [x20, #0x8]
10077801c:     	ldr	x8, [x8, #0x30]
100778020:     	mov	x0, x20
100778024:     	blr	x8
100778028:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
10077802c:     	add	x21, x21, #0x430
100778030:     	ldr	x1, [x21]
100778034:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100778038:     	ldr	x2, [x8, #0xa40]
10077803c:     	mov	x0, x19
100778040:     	mov	w3, #0x10               ; =16
100778044:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100778048:     	mov	x20, x0
10077804c:     	str	x0, [x21, #0x28]
100778050:     	ldr	x9, [x19, #0x38]
100778054:     	add	x10, x20, #0x58
100778058:     	ldr	x8, [x9, #0x8]
10077805c:     	str	x8, [x20, #0x88]
100778060:     	str	x10, [x9, #0x8]
100778064:     	cbz	x8, 0x1007780b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0xfc>
100778068:     	ldrb	w9, [x8, #0x45]
10077806c:     	cmp	w9, #0x1
100778070:     	b.eq	0x100778090 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0xdc>
100778074:     	ldr	x9, [x8, #0x38]
100778078:     	ldr	x10, [x8, #0x20]
10077807c:     	ldrsw	x11, [x10, #0xa8]
100778080:     	add	x10, x10, x11, lsl #1
100778084:     	add	x10, x10, #0xb8
100778088:     	cmp	x9, x10
10077808c:     	b.lo	0x1007780b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0xfc>
100778090:     	ldr	x9, [x20, #0x80]
100778094:     	cbz	x9, 0x1007780b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0xfc>
100778098:     	ldr	x8, [x8, #0x28]
10077809c:     	str	x8, [x9, #0x10]
1007780a0:     	cbz	x8, 0x1007780b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0xfc>
1007780a4:     	ldr	x9, [x8]
1007780a8:     	add	x9, x9, #0x1
1007780ac:     	str	x9, [x8]
1007780b0:     	str	wzr, [x20, #0x40]
1007780b4:     	ldr	x8, [x20]
1007780b8:     	add	x8, x8, #0x1
1007780bc:     	str	x8, [x20]
1007780c0:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1007780c4:     	mov	x1, x0
1007780c8:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
1007780cc:     	ldr	x2, [x26, #0x540]
1007780d0:     	mov	x0, x19
1007780d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007780d8:     	mov	x22, x0
1007780dc:     	cbz	x0, 0x1007781cc <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x218>
1007780e0:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007780e4:     	add	x27, x27, #0xf78
1007780e8:     	ldr	x2, [x27, #0x160]
1007780ec:     	mov	x0, x19
1007780f0:     	mov	x1, x22
1007780f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007780f8:     	mov	x21, x0
1007780fc:     	ldr	x8, [x22]
100778100:     	subs	x8, x8, #0x1
100778104:     	str	x8, [x22]
100778108:     	b.eq	0x100778114 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x160>
10077810c:     	cbnz	x21, 0x100778128 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x174>
100778110:     	b	0x1007781ec <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x238>
100778114:     	ldr	x8, [x22, #0x8]
100778118:     	ldr	x8, [x8, #0x30]
10077811c:     	mov	x0, x22
100778120:     	blr	x8
100778124:     	cbz	x21, 0x1007781ec <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x238>
100778128:     	mov	w8, #0x16               ; =22
10077812c:     	str	w8, [x20, #0x28]
100778130:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100778134:     	ldr	x2, [x8, #0x548]
100778138:     	mov	x0, x19
10077813c:     	mov	x1, x21
100778140:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100778144:     	mov	x22, x0
100778148:     	ldr	x8, [x21]
10077814c:     	subs	x8, x8, #0x1
100778150:     	str	x8, [x21]
100778154:     	b.eq	0x1007781b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x204>
100778158:     	cbz	x22, 0x1007781cc <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x218>
10077815c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100778160:     	ldr	x2, [x8, #0x550]
100778164:     	mov	x0, x19
100778168:     	mov	x1, x22
10077816c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100778170:     	mov	x23, x0
100778174:     	ldr	x8, [x22]
100778178:     	subs	x8, x8, #0x1
10077817c:     	str	x8, [x22]
100778180:     	b.eq	0x1007781d4 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x220>
100778184:     	cbz	x23, 0x1007781e8 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x234>
100778188:     	mov	w8, #0x16               ; =22
10077818c:     	str	w8, [x20, #0x28]
100778190:     	mov	x0, x19
100778194:     	mov	x1, x23
100778198:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10077819c:     	mov	x21, x0
1007781a0:     	ldr	x8, [x23]
1007781a4:     	subs	x8, x8, #0x1
1007781a8:     	str	x8, [x23]
1007781ac:     	b.eq	0x100778448 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x494>
1007781b0:     	cbnz	x21, 0x10077845c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x4a8>
1007781b4:     	b	0x1007781ec <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x238>
1007781b8:     	ldr	x8, [x21, #0x8]
1007781bc:     	ldr	x8, [x8, #0x30]
1007781c0:     	mov	x0, x21
1007781c4:     	blr	x8
1007781c8:     	cbnz	x22, 0x10077815c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x1a8>
1007781cc:     	mov	x21, #0x0               ; =0
1007781d0:     	b	0x1007781f0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x23c>
1007781d4:     	ldr	x8, [x22, #0x8]
1007781d8:     	ldr	x8, [x8, #0x30]
1007781dc:     	mov	x0, x22
1007781e0:     	blr	x8
1007781e4:     	cbnz	x23, 0x100778188 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x1d4>
1007781e8:     	mov	x21, #0x0               ; =0
1007781ec:     	mov	x22, #0x0               ; =0
1007781f0:     	ldr	q0, [x19, #0x60]
1007781f4:     	str	q0, [sp, #0x40]
1007781f8:     	ldr	x8, [x19, #0x70]
1007781fc:     	str	x8, [sp, #0x50]
100778200:     	stp	xzr, xzr, [x19, #0x68]
100778204:     	str	xzr, [x19, #0x60]
100778208:     	mov	w1, #0x16               ; =22
10077820c:     	ldr	x23, [sp, #0x50]
100778210:     	cbz	x23, 0x100778244 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x290>
100778214:     	ldr	x8, [x23, #0x18]
100778218:     	cmp	x8, x20
10077821c:     	b.eq	0x100778280 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x2cc>
100778220:     	mov	x0, x20
100778224:     	bl	0x102443930 <_MAKE_TRACEBACK>
100778228:     	str	x23, [x0, #0x10]
10077822c:     	ldr	x8, [x23]
100778230:     	add	x8, x8, #0x1
100778234:     	str	x8, [x23]
100778238:     	ldr	x8, [sp, #0x50]
10077823c:     	cbnz	x8, 0x100778254 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x2a0>
100778240:     	b	0x10077827c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x2c8>
100778244:     	mov	x0, x20
100778248:     	bl	0x102443930 <_MAKE_TRACEBACK>
10077824c:     	ldr	x8, [sp, #0x50]
100778250:     	cbz	x8, 0x10077827c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x2c8>
100778254:     	ldr	x9, [x8]
100778258:     	subs	x9, x9, #0x1
10077825c:     	str	x9, [x8]
100778260:     	b.ne	0x10077827c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x2c8>
100778264:     	ldr	x9, [x8, #0x8]
100778268:     	ldr	x9, [x9, #0x30]
10077826c:     	mov	x23, x0
100778270:     	mov	x0, x8
100778274:     	blr	x9
100778278:     	mov	x0, x23
10077827c:     	str	x0, [sp, #0x50]
100778280:     	stp	x21, x22, [sp]
100778284:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100778288:     	add	x1, x1, #0x9e6
10077828c:     	mov	x0, x20
100778290:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100778294:     	ldr	x0, [x25, #0x458]
100778298:     	cmp	x20, x0
10077829c:     	b.ne	0x1007782c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x30c>
1007782a0:     	ldr	x8, [x0]
1007782a4:     	subs	x8, x8, #0x1
1007782a8:     	str	x8, [x0]
1007782ac:     	b.ne	0x1007782bc <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x308>
1007782b0:     	ldr	x8, [x0, #0x8]
1007782b4:     	ldr	x8, [x8, #0x30]
1007782b8:     	blr	x8
1007782bc:     	str	xzr, [x25, #0x458]
1007782c0:     	ldr	x8, [x19, #0x38]
1007782c4:     	ldr	x9, [x8, #0x8]
1007782c8:     	ldp	x20, x9, [x9, #0x28]
1007782cc:     	str	x9, [x8, #0x8]
1007782d0:     	mov	w8, #-0x1               ; =-1
1007782d4:     	str	w8, [x20, #0x40]
1007782d8:     	ldr	x0, [x20, #0x10]
1007782dc:     	cbz	x0, 0x1007782f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x340>
1007782e0:     	str	xzr, [x20, #0x10]
1007782e4:     	ldr	x8, [x0]
1007782e8:     	subs	x8, x8, #0x1
1007782ec:     	str	x8, [x0]
1007782f0:     	b.eq	0x100778428 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x474>
1007782f4:     	ldr	x8, [x20]
1007782f8:     	subs	x8, x8, #0x1
1007782fc:     	str	x8, [x20]
100778300:     	b.ne	0x100778314 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x360>
100778304:     	ldr	x8, [x20, #0x8]
100778308:     	ldr	x8, [x8, #0x30]
10077830c:     	mov	x0, x20
100778310:     	blr	x8
100778314:     	str	xzr, [x20, #0x88]
100778318:     	ldr	q0, [sp, #0x40]
10077831c:     	str	q0, [sp, #0x20]
100778320:     	ldr	x8, [sp, #0x50]
100778324:     	str	x8, [sp, #0x30]
100778328:     	stp	xzr, xzr, [sp, #0x40]
10077832c:     	str	xzr, [sp, #0x50]
100778330:     	cbz	x21, 0x100778354 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x3a0>
100778334:     	ldr	x8, [x21]
100778338:     	subs	x8, x8, #0x1
10077833c:     	str	x8, [x21]
100778340:     	b.ne	0x100778354 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x3a0>
100778344:     	ldr	x8, [x21, #0x8]
100778348:     	ldr	x8, [x8, #0x30]
10077834c:     	mov	x0, x21
100778350:     	blr	x8
100778354:     	cbz	x22, 0x100778378 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x3c4>
100778358:     	ldr	x8, [x22]
10077835c:     	subs	x8, x8, #0x1
100778360:     	str	x8, [x22]
100778364:     	b.ne	0x100778378 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x3c4>
100778368:     	ldr	x8, [x22, #0x8]
10077836c:     	ldr	x8, [x8, #0x30]
100778370:     	mov	x0, x22
100778374:     	blr	x8
100778378:     	ldr	q0, [sp, #0x20]
10077837c:     	str	q0, [sp, #0x40]
100778380:     	ldr	x8, [sp, #0x30]
100778384:     	str	x8, [sp, #0x50]
100778388:     	ldp	x0, x21, [x19, #0x60]
10077838c:     	ldr	x20, [x19, #0x70]
100778390:     	ldr	q0, [sp, #0x40]
100778394:     	str	q0, [x19, #0x60]
100778398:     	str	x8, [x19, #0x70]
10077839c:     	cbz	x0, 0x1007783bc <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x408>
1007783a0:     	ldr	x8, [x0]
1007783a4:     	subs	x8, x8, #0x1
1007783a8:     	str	x8, [x0]
1007783ac:     	b.ne	0x1007783bc <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x408>
1007783b0:     	ldr	x8, [x0, #0x8]
1007783b4:     	ldr	x8, [x8, #0x30]
1007783b8:     	blr	x8
1007783bc:     	cbz	x21, 0x1007783e0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x42c>
1007783c0:     	ldr	x8, [x21]
1007783c4:     	subs	x8, x8, #0x1
1007783c8:     	str	x8, [x21]
1007783cc:     	b.ne	0x1007783e0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x42c>
1007783d0:     	ldr	x8, [x21, #0x8]
1007783d4:     	ldr	x8, [x8, #0x30]
1007783d8:     	mov	x0, x21
1007783dc:     	blr	x8
1007783e0:     	cbz	x20, 0x100778404 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x450>
1007783e4:     	ldr	x8, [x20]
1007783e8:     	subs	x8, x8, #0x1
1007783ec:     	str	x8, [x20]
1007783f0:     	b.ne	0x100778404 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x450>
1007783f4:     	ldr	x8, [x20, #0x8]
1007783f8:     	ldr	x8, [x8, #0x30]
1007783fc:     	mov	x0, x20
100778400:     	blr	x8
100778404:     	mov	x0, #0x0                ; =0
100778408:     	ldp	x29, x30, [sp, #0xb0]
10077840c:     	ldp	x20, x19, [sp, #0xa0]
100778410:     	ldp	x22, x21, [sp, #0x90]
100778414:     	ldp	x24, x23, [sp, #0x80]
100778418:     	ldp	x26, x25, [sp, #0x70]
10077841c:     	ldp	x28, x27, [sp, #0x60]
100778420:     	add	sp, sp, #0xc0
100778424:     	ret
100778428:     	ldr	x8, [x0, #0x8]
10077842c:     	ldr	x8, [x8, #0x30]
100778430:     	blr	x8
100778434:     	ldr	x8, [x20]
100778438:     	subs	x8, x8, #0x1
10077843c:     	str	x8, [x20]
100778440:     	b.ne	0x100778314 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x360>
100778444:     	b	0x100778304 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x350>
100778448:     	ldr	x8, [x23, #0x8]
10077844c:     	ldr	x8, [x8, #0x30]
100778450:     	mov	x0, x23
100778454:     	blr	x8
100778458:     	cbz	x21, 0x1007781ec <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x238>
10077845c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100778460:     	ldr	x28, [x28, #0x3a0]
100778464:     	cmp	x21, x28
100778468:     	b.eq	0x1007784ec <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x538>
10077846c:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100778470:     	ldr	x22, [x22, #0x380]
100778474:     	cmp	x21, x22
100778478:     	b.eq	0x100778610 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x65c>
10077847c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100778480:     	ldr	x8, [x8, #0x388]
100778484:     	cmp	x21, x8
100778488:     	b.eq	0x100778610 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x65c>
10077848c:     	ldr	x8, [x21, #0x8]
100778490:     	ldr	x9, [x8, #0x60]
100778494:     	cbz	x9, 0x1007784b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x4fc>
100778498:     	ldr	x9, [x9, #0x48]
10077849c:     	cbz	x9, 0x1007784b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x4fc>
1007784a0:     	mov	x0, x21
1007784a4:     	blr	x9
1007784a8:     	sxtw	x0, w0
1007784ac:     	b	0x1007784e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x530>
1007784b0:     	ldr	x9, [x8, #0x70]
1007784b4:     	cbz	x9, 0x1007784cc <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x518>
1007784b8:     	ldr	x9, [x9]
1007784bc:     	cbz	x9, 0x1007784cc <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x518>
1007784c0:     	mov	x0, x21
1007784c4:     	blr	x9
1007784c8:     	b	0x1007784e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x530>
1007784cc:     	ldr	x8, [x8, #0x68]
1007784d0:     	cbz	x8, 0x1007784ec <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x538>
1007784d4:     	ldr	x8, [x8]
1007784d8:     	cbz	x8, 0x1007784ec <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x538>
1007784dc:     	mov	x0, x21
1007784e0:     	blr	x8
1007784e4:     	cmp	x0, #0x0
1007784e8:     	b.le	0x10077860c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x658>
1007784ec:     	bl	0x100778a98 <_module_var_accessor_backend$services$canvas_mcp_codex_config$Path>
1007784f0:     	cbz	x0, 0x1007789c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0xa0c>
1007784f4:     	mov	x1, x0
1007784f8:     	mov	w22, #0x17              ; =23
1007784fc:     	str	w22, [x20, #0x28]
100778500:     	mov	x0, x19
100778504:     	mov	x2, x21
100778508:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10077850c:     	cbz	x0, 0x10077899c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x9e8>
100778510:     	mov	x23, x0
100778514:     	str	w22, [x20, #0x28]
100778518:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077851c:     	ldr	x2, [x8, #0x560]
100778520:     	mov	x0, x19
100778524:     	mov	x1, x23
100778528:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10077852c:     	mov	x22, x0
100778530:     	ldr	x8, [x23]
100778534:     	subs	x8, x8, #0x1
100778538:     	str	x8, [x23]
10077853c:     	b.ne	0x100778550 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x59c>
100778540:     	ldr	x8, [x23, #0x8]
100778544:     	ldr	x8, [x8, #0x30]
100778548:     	mov	x0, x23
10077854c:     	blr	x8
100778550:     	cbz	x22, 0x1007789a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x9ec>
100778554:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100778558:     	ldr	x1, [x8, #0x588]
10077855c:     	mov	x0, x22
100778560:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
100778564:     	cbz	x0, 0x1007785ec <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x638>
100778568:     	ldr	x8, [x19, #0x38]
10077856c:     	ldr	x9, [x8, #0x8]
100778570:     	ldp	x19, x9, [x9, #0x28]
100778574:     	str	x9, [x8, #0x8]
100778578:     	mov	w8, #-0x1               ; =-1
10077857c:     	str	w8, [x19, #0x40]
100778580:     	ldr	x8, [x19, #0x10]
100778584:     	cbz	x8, 0x1007785b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x600>
100778588:     	str	xzr, [x19, #0x10]
10077858c:     	ldr	x9, [x8]
100778590:     	subs	x9, x9, #0x1
100778594:     	str	x9, [x8]
100778598:     	b.ne	0x1007785b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x600>
10077859c:     	ldr	x9, [x8, #0x8]
1007785a0:     	ldr	x9, [x9, #0x30]
1007785a4:     	mov	x20, x0
1007785a8:     	mov	x0, x8
1007785ac:     	blr	x9
1007785b0:     	mov	x0, x20
1007785b4:     	ldr	x8, [x19]
1007785b8:     	subs	x8, x8, #0x1
1007785bc:     	str	x8, [x19]
1007785c0:     	b.eq	0x100778700 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x74c>
1007785c4:     	str	xzr, [x19, #0x88]
1007785c8:     	ldr	x8, [x21]
1007785cc:     	subs	x8, x8, #0x1
1007785d0:     	str	x8, [x21]
1007785d4:     	b.eq	0x10077872c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x778>
1007785d8:     	ldr	x8, [x22]
1007785dc:     	subs	x8, x8, #0x1
1007785e0:     	str	x8, [x22]
1007785e4:     	b.ne	0x100778408 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x454>
1007785e8:     	b	0x100778754 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x7a0>
1007785ec:     	ldr	q0, [x19, #0x60]
1007785f0:     	str	q0, [sp, #0x40]
1007785f4:     	ldr	x8, [x19, #0x70]
1007785f8:     	str	x8, [sp, #0x50]
1007785fc:     	stp	xzr, xzr, [x19, #0x68]
100778600:     	str	xzr, [x19, #0x60]
100778604:     	mov	w1, #0x18               ; =24
100778608:     	b	0x10077820c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x258>
10077860c:     	cbnz	x0, 0x10077899c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x9e8>
100778610:     	bl	0x100778a98 <_module_var_accessor_backend$services$canvas_mcp_codex_config$Path>
100778614:     	cbz	x0, 0x1007789c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0xa0c>
100778618:     	mov	x24, x0
10077861c:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100778620:     	mov	x1, x0
100778624:     	ldr	x2, [x26, #0x540]
100778628:     	mov	x0, x19
10077862c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100778630:     	cbz	x0, 0x10077899c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x9e8>
100778634:     	mov	x23, x0
100778638:     	str	x24, [sp, #0x18]
10077863c:     	ldr	x2, [x27, #0x160]
100778640:     	mov	x0, x19
100778644:     	mov	x1, x23
100778648:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077864c:     	mov	x24, x0
100778650:     	ldr	x8, [x23]
100778654:     	subs	x8, x8, #0x1
100778658:     	str	x8, [x23]
10077865c:     	b.ne	0x100778670 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x6bc>
100778660:     	ldr	x8, [x23, #0x8]
100778664:     	ldr	x8, [x8, #0x30]
100778668:     	mov	x0, x23
10077866c:     	blr	x8
100778670:     	cbz	x24, 0x10077899c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x9e8>
100778674:     	mov	w8, #0x17               ; =23
100778678:     	str	w8, [x20, #0x28]
10077867c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100778680:     	ldr	x2, [x8, #0x568]
100778684:     	mov	x0, x19
100778688:     	mov	x1, x24
10077868c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100778690:     	mov	x23, x0
100778694:     	ldr	x8, [x24]
100778698:     	subs	x8, x8, #0x1
10077869c:     	str	x8, [x24]
1007786a0:     	b.ne	0x1007786b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x700>
1007786a4:     	ldr	x8, [x24, #0x8]
1007786a8:     	ldr	x8, [x8, #0x30]
1007786ac:     	mov	x0, x24
1007786b0:     	blr	x8
1007786b4:     	cbz	x23, 0x10077899c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x9e8>
1007786b8:     	cmp	x23, x28
1007786bc:     	b.eq	0x100778770 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x7bc>
1007786c0:     	cmp	x23, x22
1007786c4:     	ldr	x22, [sp, #0x18]
1007786c8:     	b.eq	0x100778830 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x87c>
1007786cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007786d0:     	ldr	x8, [x8, #0x388]
1007786d4:     	cmp	x23, x8
1007786d8:     	b.eq	0x100778830 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x87c>
1007786dc:     	ldr	x8, [x23, #0x8]
1007786e0:     	ldr	x9, [x8, #0x60]
1007786e4:     	cbz	x9, 0x10077877c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x7c8>
1007786e8:     	ldr	x9, [x9, #0x48]
1007786ec:     	cbz	x9, 0x10077877c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x7c8>
1007786f0:     	mov	x0, x23
1007786f4:     	blr	x9
1007786f8:     	sxtw	x0, w0
1007786fc:     	b	0x1007787b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x7fc>
100778700:     	ldr	x8, [x19, #0x8]
100778704:     	ldr	x8, [x8, #0x30]
100778708:     	mov	x20, x0
10077870c:     	mov	x0, x19
100778710:     	blr	x8
100778714:     	mov	x0, x20
100778718:     	str	xzr, [x19, #0x88]
10077871c:     	ldr	x8, [x21]
100778720:     	subs	x8, x8, #0x1
100778724:     	str	x8, [x21]
100778728:     	b.ne	0x1007785d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x624>
10077872c:     	ldr	x8, [x21, #0x8]
100778730:     	ldr	x8, [x8, #0x30]
100778734:     	mov	x19, x0
100778738:     	mov	x0, x21
10077873c:     	blr	x8
100778740:     	mov	x0, x19
100778744:     	ldr	x8, [x22]
100778748:     	subs	x8, x8, #0x1
10077874c:     	str	x8, [x22]
100778750:     	b.ne	0x100778408 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x454>
100778754:     	ldr	x8, [x22, #0x8]
100778758:     	ldr	x8, [x8, #0x30]
10077875c:     	mov	x19, x0
100778760:     	mov	x0, x22
100778764:     	blr	x8
100778768:     	mov	x0, x19
10077876c:     	b	0x100778408 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x454>
100778770:     	mov	x23, x28
100778774:     	ldr	x22, [sp, #0x18]
100778778:     	b	0x1007787b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x804>
10077877c:     	ldr	x9, [x8, #0x70]
100778780:     	cbz	x9, 0x100778798 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x7e4>
100778784:     	ldr	x9, [x9]
100778788:     	cbz	x9, 0x100778798 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x7e4>
10077878c:     	mov	x0, x23
100778790:     	blr	x9
100778794:     	b	0x1007787b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x7fc>
100778798:     	ldr	x8, [x8, #0x68]
10077879c:     	cbz	x8, 0x1007787b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x804>
1007787a0:     	ldr	x8, [x8]
1007787a4:     	cbz	x8, 0x1007787b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x804>
1007787a8:     	mov	x0, x23
1007787ac:     	blr	x8
1007787b0:     	cmp	x0, #0x0
1007787b4:     	b.le	0x10077882c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x878>
1007787b8:     	mov	w8, #0x17               ; =23
1007787bc:     	str	w8, [x20, #0x28]
1007787c0:     	mov	x0, x19
1007787c4:     	mov	x1, x22
1007787c8:     	mov	x2, x23
1007787cc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007787d0:     	mov	x24, x0
1007787d4:     	ldr	x8, [x23]
1007787d8:     	subs	x8, x8, #0x1
1007787dc:     	str	x8, [x23]
1007787e0:     	b.ne	0x1007787f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x840>
1007787e4:     	ldr	x8, [x23, #0x8]
1007787e8:     	ldr	x8, [x8, #0x30]
1007787ec:     	mov	x0, x23
1007787f0:     	blr	x8
1007787f4:     	cbz	x24, 0x10077899c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x9e8>
1007787f8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007787fc:     	ldr	x1, [x8, #0x580]
100778800:     	mov	x0, x24
100778804:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
100778808:     	mov	x22, x0
10077880c:     	ldr	x8, [x24]
100778810:     	subs	x8, x8, #0x1
100778814:     	str	x8, [x24]
100778818:     	b.ne	0x100778550 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x59c>
10077881c:     	ldr	x8, [x24, #0x8]
100778820:     	ldr	x8, [x8, #0x30]
100778824:     	mov	x0, x24
100778828:     	b	0x10077854c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x598>
10077882c:     	cbnz	x0, 0x100778904 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x950>
100778830:     	ldr	x8, [x23]
100778834:     	subs	x8, x8, #0x1
100778838:     	str	x8, [x23]
10077883c:     	b.ne	0x100778850 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x89c>
100778840:     	ldr	x8, [x23, #0x8]
100778844:     	ldr	x8, [x8, #0x30]
100778848:     	mov	x0, x23
10077884c:     	blr	x8
100778850:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100778854:     	mov	x1, x0
100778858:     	ldr	x2, [x26, #0x540]
10077885c:     	mov	x0, x19
100778860:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100778864:     	cbz	x0, 0x10077899c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x9e8>
100778868:     	mov	x23, x0
10077886c:     	ldr	x2, [x27, #0x160]
100778870:     	mov	x0, x19
100778874:     	mov	x1, x23
100778878:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077887c:     	mov	x24, x0
100778880:     	ldr	x8, [x23]
100778884:     	subs	x8, x8, #0x1
100778888:     	str	x8, [x23]
10077888c:     	b.ne	0x1007788a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x8ec>
100778890:     	ldr	x8, [x23, #0x8]
100778894:     	ldr	x8, [x8, #0x30]
100778898:     	mov	x0, x23
10077889c:     	blr	x8
1007788a0:     	cbz	x24, 0x10077899c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x9e8>
1007788a4:     	mov	w8, #0x17               ; =23
1007788a8:     	str	w8, [x20, #0x28]
1007788ac:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007788b0:     	ldr	x2, [x8, #0x570]
1007788b4:     	mov	x0, x19
1007788b8:     	mov	x1, x24
1007788bc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007788c0:     	mov	x23, x0
1007788c4:     	ldr	x8, [x24]
1007788c8:     	subs	x8, x8, #0x1
1007788cc:     	str	x8, [x24]
1007788d0:     	b.ne	0x1007788e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x930>
1007788d4:     	ldr	x8, [x24, #0x8]
1007788d8:     	ldr	x8, [x8, #0x30]
1007788dc:     	mov	x0, x24
1007788e0:     	blr	x8
1007788e4:     	cbz	x23, 0x10077899c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x9e8>
1007788e8:     	mov	x0, x23
1007788ec:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
1007788f0:     	cmp	w0, #0x1
1007788f4:     	b.eq	0x100778948 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x994>
1007788f8:     	cmn	w0, #0x1
1007788fc:     	ldr	x22, [sp, #0x18]
100778900:     	b.ne	0x100778950 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x99c>
100778904:     	ldr	q0, [x19, #0x60]
100778908:     	str	q0, [sp, #0x40]
10077890c:     	ldr	x8, [x19, #0x70]
100778910:     	str	x8, [sp, #0x50]
100778914:     	stp	xzr, xzr, [x19, #0x68]
100778918:     	str	xzr, [x19, #0x60]
10077891c:     	ldr	x8, [x23]
100778920:     	subs	x8, x8, #0x1
100778924:     	str	x8, [x23]
100778928:     	b.ne	0x10077893c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x988>
10077892c:     	ldr	x8, [x23, #0x8]
100778930:     	ldr	x8, [x8, #0x30]
100778934:     	mov	x0, x23
100778938:     	blr	x8
10077893c:     	mov	x22, #0x0               ; =0
100778940:     	mov	w1, #0x17               ; =23
100778944:     	b	0x10077820c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x258>
100778948:     	ldr	x22, [sp, #0x18]
10077894c:     	b	0x1007787b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x804>
100778950:     	ldr	x8, [x23]
100778954:     	subs	x8, x8, #0x1
100778958:     	str	x8, [x23]
10077895c:     	b.ne	0x100778970 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x9bc>
100778960:     	ldr	x8, [x23, #0x8]
100778964:     	ldr	x8, [x8, #0x30]
100778968:     	mov	x0, x23
10077896c:     	blr	x8
100778970:     	bl	0x100778a98 <_module_var_accessor_backend$services$canvas_mcp_codex_config$Path>
100778974:     	cbz	x0, 0x1007789c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0xa0c>
100778978:     	mov	x1, x0
10077897c:     	mov	w8, #0x17               ; =23
100778980:     	str	w8, [x20, #0x28]
100778984:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100778988:     	ldr	x2, [x8, #0x578]
10077898c:     	mov	x0, x19
100778990:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100778994:     	mov	x23, x0
100778998:     	cbnz	x0, 0x1007787b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x804>
10077899c:     	mov	x22, #0x0               ; =0
1007789a0:     	ldr	q0, [x19, #0x60]
1007789a4:     	str	q0, [sp, #0x40]
1007789a8:     	ldr	x8, [x19, #0x70]
1007789ac:     	str	x8, [sp, #0x50]
1007789b0:     	stp	xzr, xzr, [x19, #0x68]
1007789b4:     	str	xzr, [x19, #0x60]
1007789b8:     	mov	w1, #0x17               ; =23
1007789bc:     	b	0x10077820c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x258>
1007789c0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007789c4:     	ldr	x2, [x8, #0x558]
1007789c8:     	add	x1, sp, #0x40
1007789cc:     	mov	x0, x19
1007789d0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007789d4:     	b	0x10077893c <_impl_backend$services$canvas_mcp_codex_config$$$function__1_codex_config_path+0x988>

0000000100778bbc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value>:
100778bbc:     	sub	sp, sp, #0x90
100778bc0:     	stp	x26, x25, [sp, #0x40]
100778bc4:     	stp	x24, x23, [sp, #0x50]
100778bc8:     	stp	x22, x21, [sp, #0x60]
100778bcc:     	stp	x20, x19, [sp, #0x70]
100778bd0:     	stp	x29, x30, [sp, #0x80]
100778bd4:     	add	x29, sp, #0x80
100778bd8:     	mov	x20, x0
100778bdc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100778be0:     	ldr	x8, [x8, #0x10]
100778be4:     	ldr	x8, [x8]
100778be8:     	str	x8, [sp, #0x38]
100778bec:     	ldr	x19, [x2]
100778bf0:     	stp	xzr, xzr, [sp, #0x10]
100778bf4:     	str	xzr, [sp, #0x20]
100778bf8:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
100778bfc:     	ldr	x21, [x26, #0x468]
100778c00:     	cbz	x21, 0x100778c40 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x84>
100778c04:     	ldr	x8, [x21]
100778c08:     	cmp	x8, #0x2
100778c0c:     	b.lt	0x100778c1c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x60>
100778c10:     	sub	x8, x8, #0x1
100778c14:     	str	x8, [x21]
100778c18:     	b	0x100778c40 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x84>
100778c1c:     	ldr	x9, [x21, #0x10]
100778c20:     	cbz	x9, 0x100778c68 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0xac>
100778c24:     	subs	x8, x8, #0x1
100778c28:     	str	x8, [x21]
100778c2c:     	b.ne	0x100778c40 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x84>
100778c30:     	ldr	x8, [x21, #0x8]
100778c34:     	ldr	x8, [x8, #0x30]
100778c38:     	mov	x0, x21
100778c3c:     	blr	x8
100778c40:     	adrp	x22, 0x102601000 <__MergedGlobals.99+0x290>
100778c44:     	add	x22, x22, #0x428
100778c48:     	ldr	x1, [x22]
100778c4c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100778c50:     	ldr	x2, [x8, #0xa40]
100778c54:     	mov	x0, x20
100778c58:     	mov	w3, #0x8                ; =8
100778c5c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100778c60:     	mov	x21, x0
100778c64:     	str	x0, [x22, #0x40]
100778c68:     	ldr	x9, [x20, #0x38]
100778c6c:     	add	x10, x21, #0x58
100778c70:     	ldr	x8, [x9, #0x8]
100778c74:     	str	x8, [x21, #0x88]
100778c78:     	str	x10, [x9, #0x8]
100778c7c:     	cbz	x8, 0x100778cc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x10c>
100778c80:     	ldrb	w9, [x8, #0x45]
100778c84:     	cmp	w9, #0x1
100778c88:     	b.eq	0x100778ca8 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0xec>
100778c8c:     	ldr	x9, [x8, #0x38]
100778c90:     	ldr	x10, [x8, #0x20]
100778c94:     	ldrsw	x11, [x10, #0xa8]
100778c98:     	add	x10, x10, x11, lsl #1
100778c9c:     	add	x10, x10, #0xb8
100778ca0:     	cmp	x9, x10
100778ca4:     	b.lo	0x100778cc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x10c>
100778ca8:     	ldr	x9, [x21, #0x80]
100778cac:     	cbz	x9, 0x100778cc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x10c>
100778cb0:     	ldr	x8, [x8, #0x28]
100778cb4:     	str	x8, [x9, #0x10]
100778cb8:     	cbz	x8, 0x100778cc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x10c>
100778cbc:     	ldr	x9, [x8]
100778cc0:     	add	x9, x9, #0x1
100778cc4:     	str	x9, [x8]
100778cc8:     	str	wzr, [x21, #0x40]
100778ccc:     	ldr	x8, [x21]
100778cd0:     	add	x8, x8, #0x1
100778cd4:     	str	x8, [x21]
100778cd8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100778cdc:     	ldr	x1, [x1, #0x2c0]
100778ce0:     	mov	x0, x19
100778ce4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100778ce8:     	cbz	w0, 0x100778d14 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x158>
100778cec:     	cmn	w0, #0x1
100778cf0:     	b.ne	0x100778d50 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x194>
100778cf4:     	ldr	q0, [x20, #0x60]
100778cf8:     	str	q0, [sp, #0x10]
100778cfc:     	ldr	x8, [x20, #0x70]
100778d00:     	str	x8, [sp, #0x20]
100778d04:     	stp	xzr, xzr, [x20, #0x68]
100778d08:     	str	xzr, [x20, #0x60]
100778d0c:     	mov	w1, #0x1c               ; =28
100778d10:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
100778d14:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100778d18:     	ldr	x1, [x1, #0x38]
100778d1c:     	mov	x0, x19
100778d20:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100778d24:     	cbz	w0, 0x100778dbc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x200>
100778d28:     	cmn	w0, #0x1
100778d2c:     	b.ne	0x100778df8 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x23c>
100778d30:     	ldr	q0, [x20, #0x60]
100778d34:     	str	q0, [sp, #0x10]
100778d38:     	ldr	x8, [x20, #0x70]
100778d3c:     	str	x8, [sp, #0x20]
100778d40:     	stp	xzr, xzr, [x20, #0x68]
100778d44:     	str	xzr, [x20, #0x60]
100778d48:     	mov	w1, #0x1e               ; =30
100778d4c:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
100778d50:     	bl	0x1007796ec <_module_var_accessor_backend$services$canvas_mcp_codex_config$json>
100778d54:     	cbz	x0, 0x10077949c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x8e0>
100778d58:     	mov	x1, x0
100778d5c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100778d60:     	ldr	x2, [x8, #0x598]
100778d64:     	mov	x0, x20
100778d68:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100778d6c:     	cbz	x0, 0x100778e68 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2ac>
100778d70:     	mov	x23, x0
100778d74:     	mov	w8, #0x1d               ; =29
100778d78:     	str	w8, [x21, #0x28]
100778d7c:     	str	x19, [sp, #0x30]
100778d80:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100778d84:     	add	x8, x8, #0x5a0
100778d88:     	ldp	x9, x4, [x8]
100778d8c:     	add	x2, sp, #0x30
100778d90:     	add	x3, x9, #0x18
100778d94:     	mov	x0, x20
100778d98:     	mov	x1, x23
100778d9c:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100778da0:     	mov	x22, x0
100778da4:     	ldr	x8, [x23]
100778da8:     	subs	x8, x8, #0x1
100778dac:     	str	x8, [x23]
100778db0:     	b.eq	0x100778e54 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x298>
100778db4:     	cbnz	x22, 0x1007791fc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x640>
100778db8:     	b	0x100778e68 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2ac>
100778dbc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100778dc0:     	ldr	x1, [x8, #0x5c0]
100778dc4:     	mov	x0, x19
100778dc8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100778dcc:     	cbz	w0, 0x100779068 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x4ac>
100778dd0:     	cmn	w0, #0x1
100778dd4:     	b.ne	0x100779144 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x588>
100778dd8:     	ldr	q0, [x20, #0x60]
100778ddc:     	str	q0, [sp, #0x10]
100778de0:     	ldr	x8, [x20, #0x70]
100778de4:     	str	x8, [sp, #0x20]
100778de8:     	stp	xzr, xzr, [x20, #0x68]
100778dec:     	str	xzr, [x20, #0x60]
100778df0:     	mov	w1, #0x20               ; =32
100778df4:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
100778df8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100778dfc:     	ldr	x8, [x8, #0x3a0]
100778e00:     	cmp	x19, x8
100778e04:     	b.eq	0x1007791e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x628>
100778e08:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100778e0c:     	ldr	x9, [x9, #0x380]
100778e10:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100778e14:     	add	x8, x8, #0x5b8
100778e18:     	cmp	x19, x9
100778e1c:     	b.eq	0x1007791ec <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x630>
100778e20:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100778e24:     	ldr	x9, [x9, #0x388]
100778e28:     	cmp	x19, x9
100778e2c:     	b.eq	0x1007791ec <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x630>
100778e30:     	ldr	x8, [x19, #0x8]
100778e34:     	ldr	x9, [x8, #0x60]
100778e38:     	cbz	x9, 0x100779158 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x59c>
100778e3c:     	ldr	x9, [x9, #0x48]
100778e40:     	cbz	x9, 0x100779158 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x59c>
100778e44:     	mov	x0, x19
100778e48:     	blr	x9
100778e4c:     	sxtw	x0, w0
100778e50:     	b	0x1007791dc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x620>
100778e54:     	ldr	x8, [x23, #0x8]
100778e58:     	ldr	x8, [x8, #0x30]
100778e5c:     	mov	x0, x23
100778e60:     	blr	x8
100778e64:     	cbnz	x22, 0x1007791fc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x640>
100778e68:     	ldr	q0, [x20, #0x60]
100778e6c:     	str	q0, [sp, #0x10]
100778e70:     	ldr	x8, [x20, #0x70]
100778e74:     	str	x8, [sp, #0x20]
100778e78:     	stp	xzr, xzr, [x20, #0x68]
100778e7c:     	str	xzr, [x20, #0x60]
100778e80:     	mov	w1, #0x1d               ; =29
100778e84:     	ldr	x22, [sp, #0x20]
100778e88:     	cbz	x22, 0x100778ebc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x300>
100778e8c:     	ldr	x8, [x22, #0x18]
100778e90:     	cmp	x8, x21
100778e94:     	b.eq	0x100778ef8 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x33c>
100778e98:     	mov	x0, x21
100778e9c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100778ea0:     	str	x22, [x0, #0x10]
100778ea4:     	ldr	x8, [x22]
100778ea8:     	add	x8, x8, #0x1
100778eac:     	str	x8, [x22]
100778eb0:     	ldr	x8, [sp, #0x20]
100778eb4:     	cbnz	x8, 0x100778ecc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x310>
100778eb8:     	b	0x100778ef4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x338>
100778ebc:     	mov	x0, x21
100778ec0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100778ec4:     	ldr	x8, [sp, #0x20]
100778ec8:     	cbz	x8, 0x100778ef4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x338>
100778ecc:     	ldr	x9, [x8]
100778ed0:     	subs	x9, x9, #0x1
100778ed4:     	str	x9, [x8]
100778ed8:     	b.ne	0x100778ef4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x338>
100778edc:     	ldr	x9, [x8, #0x8]
100778ee0:     	ldr	x9, [x9, #0x30]
100778ee4:     	mov	x22, x0
100778ee8:     	mov	x0, x8
100778eec:     	blr	x9
100778ef0:     	mov	x0, x22
100778ef4:     	str	x0, [sp, #0x20]
100778ef8:     	str	x19, [sp]
100778efc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100778f00:     	add	x1, x1, #0xb26
100778f04:     	mov	x0, x21
100778f08:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100778f0c:     	ldr	x0, [x26, #0x468]
100778f10:     	cmp	x21, x0
100778f14:     	b.ne	0x100778f38 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x37c>
100778f18:     	ldr	x8, [x0]
100778f1c:     	subs	x8, x8, #0x1
100778f20:     	str	x8, [x0]
100778f24:     	b.ne	0x100778f34 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x378>
100778f28:     	ldr	x8, [x0, #0x8]
100778f2c:     	ldr	x8, [x8, #0x30]
100778f30:     	blr	x8
100778f34:     	str	xzr, [x26, #0x468]
100778f38:     	ldr	x8, [x20, #0x38]
100778f3c:     	ldr	x9, [x8, #0x8]
100778f40:     	ldp	x21, x9, [x9, #0x28]
100778f44:     	str	x9, [x8, #0x8]
100778f48:     	mov	w8, #-0x1               ; =-1
100778f4c:     	str	w8, [x21, #0x40]
100778f50:     	ldr	x0, [x21, #0x10]
100778f54:     	cbz	x0, 0x100778f6c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x3b0>
100778f58:     	str	xzr, [x21, #0x10]
100778f5c:     	ldr	x8, [x0]
100778f60:     	subs	x8, x8, #0x1
100778f64:     	str	x8, [x0]
100778f68:     	b.eq	0x100778ff8 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x43c>
100778f6c:     	ldr	x8, [x21]
100778f70:     	subs	x8, x8, #0x1
100778f74:     	str	x8, [x21]
100778f78:     	b.eq	0x100779014 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x458>
100778f7c:     	str	xzr, [x21, #0x88]
100778f80:     	ldr	x8, [x19]
100778f84:     	subs	x8, x8, #0x1
100778f88:     	str	x8, [x19]
100778f8c:     	b.eq	0x100779038 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x47c>
100778f90:     	ldr	x8, [sp, #0x20]
100778f94:     	ldp	x0, x21, [x20, #0x60]
100778f98:     	ldr	x19, [x20, #0x70]
100778f9c:     	ldr	q0, [sp, #0x10]
100778fa0:     	str	q0, [x20, #0x60]
100778fa4:     	str	x8, [x20, #0x70]
100778fa8:     	cbz	x0, 0x100778fc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x40c>
100778fac:     	ldr	x8, [x0]
100778fb0:     	subs	x8, x8, #0x1
100778fb4:     	str	x8, [x0]
100778fb8:     	b.ne	0x100778fc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x40c>
100778fbc:     	ldr	x8, [x0, #0x8]
100778fc0:     	ldr	x8, [x8, #0x30]
100778fc4:     	blr	x8
100778fc8:     	cbz	x21, 0x100778fdc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x420>
100778fcc:     	ldr	x8, [x21]
100778fd0:     	subs	x8, x8, #0x1
100778fd4:     	str	x8, [x21]
100778fd8:     	b.eq	0x10077904c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x490>
100778fdc:     	mov	x22, #0x0               ; =0
100778fe0:     	cbz	x19, 0x100779254 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x698>
100778fe4:     	ldr	x8, [x19]
100778fe8:     	subs	x8, x8, #0x1
100778fec:     	str	x8, [x19]
100778ff0:     	b.ne	0x100779254 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x698>
100778ff4:     	b	0x1007792cc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x710>
100778ff8:     	ldr	x8, [x0, #0x8]
100778ffc:     	ldr	x8, [x8, #0x30]
100779000:     	blr	x8
100779004:     	ldr	x8, [x21]
100779008:     	subs	x8, x8, #0x1
10077900c:     	str	x8, [x21]
100779010:     	b.ne	0x100778f7c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x3c0>
100779014:     	ldr	x8, [x21, #0x8]
100779018:     	ldr	x8, [x8, #0x30]
10077901c:     	mov	x0, x21
100779020:     	blr	x8
100779024:     	str	xzr, [x21, #0x88]
100779028:     	ldr	x8, [x19]
10077902c:     	subs	x8, x8, #0x1
100779030:     	str	x8, [x19]
100779034:     	b.ne	0x100778f90 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x3d4>
100779038:     	ldr	x8, [x19, #0x8]
10077903c:     	ldr	x8, [x8, #0x30]
100779040:     	mov	x0, x19
100779044:     	blr	x8
100779048:     	b	0x100778f90 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x3d4>
10077904c:     	ldr	x8, [x21, #0x8]
100779050:     	ldr	x8, [x8, #0x30]
100779054:     	mov	x0, x21
100779058:     	blr	x8
10077905c:     	mov	x22, #0x0               ; =0
100779060:     	cbnz	x19, 0x100778fe4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x428>
100779064:     	b	0x100779254 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x698>
100779068:     	bl	0x100779810 <_module_var_accessor_backend$services$canvas_mcp_codex_config$datetime>
10077906c:     	adrp	x24, 0x102601000 <__MergedGlobals.99+0x290>
100779070:     	ldr	x2, [x24, #0x5c8]
100779074:     	cbz	x0, 0x1007795fc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0xa40>
100779078:     	mov	x1, x0
10077907c:     	mov	x0, x20
100779080:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100779084:     	cbz	x0, 0x100779124 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x568>
100779088:     	mov	x23, x0
10077908c:     	mov	x0, x20
100779090:     	mov	w1, #0x3                ; =3
100779094:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100779098:     	mov	x22, x0
10077909c:     	str	x23, [x0, #0x18]
1007790a0:     	bl	0x100779810 <_module_var_accessor_backend$services$canvas_mcp_codex_config$datetime>
1007790a4:     	cbz	x0, 0x1007795c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0xa08>
1007790a8:     	mov	x1, x0
1007790ac:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007790b0:     	ldr	x2, [x8, #0x5d0]
1007790b4:     	mov	x0, x20
1007790b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007790bc:     	cbz	x0, 0x100779174 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x5b8>
1007790c0:     	str	x0, [x22, #0x20]
1007790c4:     	bl	0x100779810 <_module_var_accessor_backend$services$canvas_mcp_codex_config$datetime>
1007790c8:     	cbz	x0, 0x1007795c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0xa08>
1007790cc:     	mov	x1, x0
1007790d0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007790d4:     	ldr	x2, [x8, #0x5d8]
1007790d8:     	mov	x0, x20
1007790dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007790e0:     	cbz	x0, 0x100779174 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x5b8>
1007790e4:     	str	x0, [x22, #0x28]
1007790e8:     	mov	x0, x19
1007790ec:     	mov	x1, x22
1007790f0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007790f4:     	mov	x23, x0
1007790f8:     	ldr	x8, [x22]
1007790fc:     	subs	x8, x8, #0x1
100779100:     	str	x8, [x22]
100779104:     	b.ne	0x100779118 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x55c>
100779108:     	ldr	x8, [x22, #0x8]
10077910c:     	ldr	x8, [x8, #0x30]
100779110:     	mov	x0, x22
100779114:     	blr	x8
100779118:     	cbz	w23, 0x100779328 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x76c>
10077911c:     	cmn	w23, #0x1
100779120:     	b.ne	0x100779364 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x7a8>
100779124:     	ldr	q0, [x20, #0x60]
100779128:     	str	q0, [sp, #0x10]
10077912c:     	ldr	x8, [x20, #0x70]
100779130:     	str	x8, [sp, #0x20]
100779134:     	stp	xzr, xzr, [x20, #0x68]
100779138:     	str	xzr, [x20, #0x60]
10077913c:     	mov	w1, #0x22               ; =34
100779140:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
100779144:     	mov	x0, x19
100779148:     	bl	0x102592d00 <dyld_stub_binder+0x102592d00>
10077914c:     	cbz	x0, 0x1007791a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x5e8>
100779150:     	mov	x22, x0
100779154:     	b	0x1007791fc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x640>
100779158:     	ldr	x9, [x8, #0x70]
10077915c:     	cbz	x9, 0x1007791c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x608>
100779160:     	ldr	x9, [x9]
100779164:     	cbz	x9, 0x1007791c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x608>
100779168:     	mov	x0, x19
10077916c:     	blr	x9
100779170:     	b	0x1007791dc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x620>
100779174:     	ldr	q0, [x20, #0x60]
100779178:     	str	q0, [sp, #0x10]
10077917c:     	ldr	x8, [x20, #0x70]
100779180:     	str	x8, [sp, #0x20]
100779184:     	stp	xzr, xzr, [x20, #0x68]
100779188:     	str	xzr, [x20, #0x60]
10077918c:     	ldr	x8, [x22]
100779190:     	subs	x8, x8, #0x1
100779194:     	str	x8, [x22]
100779198:     	b.eq	0x1007795e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0xa28>
10077919c:     	mov	w1, #0x22               ; =34
1007791a0:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
1007791a4:     	ldr	q0, [x20, #0x60]
1007791a8:     	str	q0, [sp, #0x10]
1007791ac:     	ldr	x8, [x20, #0x70]
1007791b0:     	str	x8, [sp, #0x20]
1007791b4:     	stp	xzr, xzr, [x20, #0x68]
1007791b8:     	str	xzr, [x20, #0x60]
1007791bc:     	mov	w1, #0x21               ; =33
1007791c0:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
1007791c4:     	ldr	x8, [x8, #0x68]
1007791c8:     	cbz	x8, 0x1007791e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x628>
1007791cc:     	ldr	x8, [x8]
1007791d0:     	cbz	x8, 0x1007791e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x628>
1007791d4:     	mov	x0, x19
1007791d8:     	blr	x8
1007791dc:     	cmp	x0, #0x0
1007791e0:     	b.le	0x1007792f8 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x73c>
1007791e4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007791e8:     	add	x8, x8, #0x5b0
1007791ec:     	ldr	x22, [x8]
1007791f0:     	ldr	x8, [x22]
1007791f4:     	add	x8, x8, #0x1
1007791f8:     	str	x8, [x22]
1007791fc:     	ldr	x8, [x20, #0x38]
100779200:     	ldr	x9, [x8, #0x8]
100779204:     	ldp	x20, x9, [x9, #0x28]
100779208:     	str	x9, [x8, #0x8]
10077920c:     	mov	w8, #-0x1               ; =-1
100779210:     	str	w8, [x20, #0x40]
100779214:     	ldr	x0, [x20, #0x10]
100779218:     	cbz	x0, 0x100779230 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x674>
10077921c:     	str	xzr, [x20, #0x10]
100779220:     	ldr	x8, [x0]
100779224:     	subs	x8, x8, #0x1
100779228:     	str	x8, [x0]
10077922c:     	b.eq	0x10077928c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x6d0>
100779230:     	ldr	x8, [x20]
100779234:     	subs	x8, x8, #0x1
100779238:     	str	x8, [x20]
10077923c:     	b.eq	0x1007792a8 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x6ec>
100779240:     	str	xzr, [x20, #0x88]
100779244:     	ldr	x8, [x19]
100779248:     	subs	x8, x8, #0x1
10077924c:     	str	x8, [x19]
100779250:     	b.eq	0x1007792cc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x710>
100779254:     	ldr	x8, [sp, #0x38]
100779258:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077925c:     	ldr	x9, [x9, #0x10]
100779260:     	ldr	x9, [x9]
100779264:     	cmp	x9, x8
100779268:     	b.ne	0x1007792f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x738>
10077926c:     	mov	x0, x22
100779270:     	ldp	x29, x30, [sp, #0x80]
100779274:     	ldp	x20, x19, [sp, #0x70]
100779278:     	ldp	x22, x21, [sp, #0x60]
10077927c:     	ldp	x24, x23, [sp, #0x50]
100779280:     	ldp	x26, x25, [sp, #0x40]
100779284:     	add	sp, sp, #0x90
100779288:     	ret
10077928c:     	ldr	x8, [x0, #0x8]
100779290:     	ldr	x8, [x8, #0x30]
100779294:     	blr	x8
100779298:     	ldr	x8, [x20]
10077929c:     	subs	x8, x8, #0x1
1007792a0:     	str	x8, [x20]
1007792a4:     	b.ne	0x100779240 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x684>
1007792a8:     	ldr	x8, [x20, #0x8]
1007792ac:     	ldr	x8, [x8, #0x30]
1007792b0:     	mov	x0, x20
1007792b4:     	blr	x8
1007792b8:     	str	xzr, [x20, #0x88]
1007792bc:     	ldr	x8, [x19]
1007792c0:     	subs	x8, x8, #0x1
1007792c4:     	str	x8, [x19]
1007792c8:     	b.ne	0x100779254 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x698>
1007792cc:     	ldr	x8, [x19, #0x8]
1007792d0:     	ldr	x8, [x8, #0x30]
1007792d4:     	mov	x0, x19
1007792d8:     	blr	x8
1007792dc:     	ldr	x8, [sp, #0x38]
1007792e0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007792e4:     	ldr	x9, [x9, #0x10]
1007792e8:     	ldr	x9, [x9]
1007792ec:     	cmp	x9, x8
1007792f0:     	b.eq	0x10077926c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x6b0>
1007792f4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1007792f8:     	cbz	x0, 0x10077931c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x760>
1007792fc:     	ldr	q0, [x20, #0x60]
100779300:     	str	q0, [sp, #0x10]
100779304:     	ldr	x8, [x20, #0x70]
100779308:     	str	x8, [sp, #0x20]
10077930c:     	stp	xzr, xzr, [x20, #0x68]
100779310:     	str	xzr, [x20, #0x60]
100779314:     	mov	w1, #0x1f               ; =31
100779318:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
10077931c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100779320:     	add	x8, x8, #0x5b8
100779324:     	b	0x1007791ec <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x630>
100779328:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077932c:     	ldr	x1, [x1, #0x230]
100779330:     	mov	x0, x19
100779334:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100779338:     	cbz	w0, 0x1007793a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x7e8>
10077933c:     	cmn	w0, #0x1
100779340:     	b.ne	0x1007794b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x8f8>
100779344:     	ldr	q0, [x20, #0x60]
100779348:     	str	q0, [sp, #0x10]
10077934c:     	ldr	x8, [x20, #0x70]
100779350:     	str	x8, [sp, #0x20]
100779354:     	stp	xzr, xzr, [x20, #0x68]
100779358:     	str	xzr, [x20, #0x60]
10077935c:     	mov	w1, #0x24               ; =36
100779360:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
100779364:     	mov	w8, #0x23               ; =35
100779368:     	str	w8, [x21, #0x28]
10077936c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100779370:     	ldr	x2, [x8, #0x5e0]
100779374:     	mov	x0, x20
100779378:     	mov	x1, x19
10077937c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100779380:     	cbnz	x0, 0x100779150 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x594>
100779384:     	ldr	q0, [x20, #0x60]
100779388:     	str	q0, [sp, #0x10]
10077938c:     	ldr	x8, [x20, #0x70]
100779390:     	str	x8, [sp, #0x20]
100779394:     	stp	xzr, xzr, [x20, #0x68]
100779398:     	str	xzr, [x20, #0x60]
10077939c:     	mov	w1, #0x23               ; =35
1007793a0:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
1007793a4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007793a8:     	ldr	x1, [x1, #0x98]
1007793ac:     	mov	x0, x19
1007793b0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007793b4:     	cbz	w0, 0x1007793e0 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x824>
1007793b8:     	cmn	w0, #0x1
1007793bc:     	b.ne	0x10077941c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x860>
1007793c0:     	ldr	q0, [x20, #0x60]
1007793c4:     	str	q0, [sp, #0x10]
1007793c8:     	ldr	x8, [x20, #0x70]
1007793cc:     	str	x8, [sp, #0x20]
1007793d0:     	stp	xzr, xzr, [x20, #0x68]
1007793d4:     	str	xzr, [x20, #0x60]
1007793d8:     	mov	w1, #0x26               ; =38
1007793dc:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
1007793e0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007793e4:     	ldr	x2, [x8, #0x618]
1007793e8:     	mov	w8, #0x28               ; =40
1007793ec:     	str	w8, [x21, #0x28]
1007793f0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007793f4:     	ldr	x8, [x8, #0x1e8]
1007793f8:     	ldr	x1, [x8]
1007793fc:     	mov	x0, x20
100779400:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100779404:     	str	x0, [sp, #0x10]
100779408:     	add	x1, sp, #0x10
10077940c:     	mov	x0, x20
100779410:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100779414:     	mov	w1, #0x28               ; =40
100779418:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
10077941c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100779420:     	add	x8, x8, #0x5f0
100779424:     	ldr	x23, [x8]
100779428:     	ldp	x22, x2, [x8, #0x10]
10077942c:     	mov	x0, x20
100779430:     	mov	x1, x19
100779434:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100779438:     	cbz	x0, 0x10077947c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x8c0>
10077943c:     	mov	x24, x0
100779440:     	mov	w8, #0x27               ; =39
100779444:     	str	w8, [x21, #0x28]
100779448:     	mov	x0, x20
10077944c:     	mov	x1, x24
100779450:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100779454:     	mov	x25, x0
100779458:     	ldr	x8, [x24]
10077945c:     	subs	x8, x8, #0x1
100779460:     	str	x8, [x24]
100779464:     	b.ne	0x100779478 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x8bc>
100779468:     	ldr	x8, [x24, #0x8]
10077946c:     	ldr	x8, [x8, #0x30]
100779470:     	mov	x0, x24
100779474:     	blr	x8
100779478:     	cbnz	x25, 0x100779610 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0xa54>
10077947c:     	ldr	q0, [x20, #0x60]
100779480:     	str	q0, [sp, #0x10]
100779484:     	ldr	x8, [x20, #0x70]
100779488:     	str	x8, [sp, #0x20]
10077948c:     	stp	xzr, xzr, [x20, #0x68]
100779490:     	str	xzr, [x20, #0x60]
100779494:     	mov	w1, #0x27               ; =39
100779498:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
10077949c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007794a0:     	ldr	x2, [x8, #0x590]
1007794a4:     	add	x1, sp, #0x10
1007794a8:     	mov	x0, x20
1007794ac:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007794b0:     	b	0x100778e80 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c4>
1007794b4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007794b8:     	add	x8, x8, #0x5e8
1007794bc:     	ldp	x22, x23, [x8]
1007794c0:     	mov	x0, x19
1007794c4:     	bl	0x10249b590 <_MAKE_ITERATOR>
1007794c8:     	cbz	x0, 0x1007795a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x9e8>
1007794cc:     	mov	x25, x0
1007794d0:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
1007794d4:     	str	x0, [sp, #0x30]
1007794d8:     	add	x0, sp, #0x30
1007794dc:     	bl	0x100779934 <_MAKE_GENERATOR_backend$services$canvas_mcp_codex_config$$$function__2__toml_value$$$genexpr__1_genexpr>
1007794e0:     	mov	x24, x0
1007794e4:     	ldr	x8, [x25]
1007794e8:     	subs	x8, x8, #0x1
1007794ec:     	str	x8, [x25]
1007794f0:     	b.ne	0x100779504 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x948>
1007794f4:     	ldr	x8, [x25, #0x8]
1007794f8:     	ldr	x8, [x8, #0x30]
1007794fc:     	mov	x0, x25
100779500:     	blr	x8
100779504:     	mov	x0, x20
100779508:     	mov	x1, x23
10077950c:     	mov	x2, x24
100779510:     	bl	0x10241624c <_UNICODE_JOIN>
100779514:     	mov	x23, x0
100779518:     	ldr	x8, [x24]
10077951c:     	subs	x8, x8, #0x1
100779520:     	str	x8, [x24]
100779524:     	b.ne	0x100779538 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x97c>
100779528:     	ldr	x8, [x24, #0x8]
10077952c:     	ldr	x8, [x8, #0x30]
100779530:     	mov	x0, x24
100779534:     	blr	x8
100779538:     	cbz	x23, 0x1007795a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x9e8>
10077953c:     	mov	x0, x22
100779540:     	mov	x1, x23
100779544:     	bl	0x102576b5c <_BINARY_OPERATION_ADD_OBJECT_UNICODE_UNICODE>
100779548:     	mov	x21, x0
10077954c:     	ldr	x8, [x23]
100779550:     	subs	x8, x8, #0x1
100779554:     	str	x8, [x23]
100779558:     	b.ne	0x10077956c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x9b0>
10077955c:     	ldr	x8, [x23, #0x8]
100779560:     	ldr	x8, [x8, #0x30]
100779564:     	mov	x0, x23
100779568:     	blr	x8
10077956c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100779570:     	ldr	x1, [x8, #0x5f8]
100779574:     	mov	x0, x21
100779578:     	bl	0x102576b5c <_BINARY_OPERATION_ADD_OBJECT_UNICODE_UNICODE>
10077957c:     	mov	x22, x0
100779580:     	ldr	x8, [x21]
100779584:     	subs	x8, x8, #0x1
100779588:     	str	x8, [x21]
10077958c:     	b.ne	0x1007791fc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x640>
100779590:     	ldr	x8, [x21, #0x8]
100779594:     	ldr	x8, [x8, #0x30]
100779598:     	mov	x0, x21
10077959c:     	blr	x8
1007795a0:     	b	0x1007791fc <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x640>
1007795a4:     	ldr	q0, [x20, #0x60]
1007795a8:     	str	q0, [sp, #0x10]
1007795ac:     	ldr	x8, [x20, #0x70]
1007795b0:     	str	x8, [sp, #0x20]
1007795b4:     	stp	xzr, xzr, [x20, #0x68]
1007795b8:     	str	xzr, [x20, #0x60]
1007795bc:     	mov	w1, #0x25               ; =37
1007795c0:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
1007795c4:     	ldr	x2, [x24, #0x5c8]
1007795c8:     	add	x1, sp, #0x10
1007795cc:     	mov	x0, x20
1007795d0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007795d4:     	ldr	x8, [x22]
1007795d8:     	subs	x8, x8, #0x1
1007795dc:     	str	x8, [x22]
1007795e0:     	b.ne	0x10077919c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x5e0>
1007795e4:     	ldr	x8, [x22, #0x8]
1007795e8:     	ldr	x8, [x8, #0x30]
1007795ec:     	mov	x0, x22
1007795f0:     	blr	x8
1007795f4:     	mov	w1, #0x22               ; =34
1007795f8:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
1007795fc:     	add	x1, sp, #0x10
100779600:     	mov	x0, x20
100779604:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100779608:     	mov	w1, #0x22               ; =34
10077960c:     	b	0x100778e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x2c8>
100779610:     	mov	x0, x25
100779614:     	bl	0x10249b590 <_MAKE_ITERATOR>
100779618:     	mov	x24, x0
10077961c:     	ldr	x8, [x25]
100779620:     	subs	x8, x8, #0x1
100779624:     	str	x8, [x25]
100779628:     	b.ne	0x10077963c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0xa80>
10077962c:     	mov	x0, x25
100779630:     	ldr	x8, [x25, #0x8]
100779634:     	ldr	x8, [x8, #0x30]
100779638:     	blr	x8
10077963c:     	cbz	x24, 0x10077947c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x8c0>
100779640:     	mov	x0, x24
100779644:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100779648:     	str	x0, [sp, #0x30]
10077964c:     	add	x0, sp, #0x30
100779650:     	bl	0x100779968 <_MAKE_GENERATOR_backend$services$canvas_mcp_codex_config$$$function__2__toml_value$$$genexpr__2_genexpr>
100779654:     	mov	x25, x0
100779658:     	ldr	x8, [x24]
10077965c:     	subs	x8, x8, #0x1
100779660:     	str	x8, [x24]
100779664:     	b.ne	0x100779678 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0xabc>
100779668:     	ldr	x8, [x24, #0x8]
10077966c:     	ldr	x8, [x8, #0x30]
100779670:     	mov	x0, x24
100779674:     	blr	x8
100779678:     	mov	x0, x20
10077967c:     	mov	x1, x23
100779680:     	mov	x2, x25
100779684:     	bl	0x10241624c <_UNICODE_JOIN>
100779688:     	mov	x23, x0
10077968c:     	ldr	x8, [x25]
100779690:     	subs	x8, x8, #0x1
100779694:     	str	x8, [x25]
100779698:     	b.ne	0x1007796ac <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0xaf0>
10077969c:     	ldr	x8, [x25, #0x8]
1007796a0:     	ldr	x8, [x8, #0x30]
1007796a4:     	mov	x0, x25
1007796a8:     	blr	x8
1007796ac:     	cbz	x23, 0x10077947c <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x8c0>
1007796b0:     	mov	x0, x22
1007796b4:     	mov	x1, x23
1007796b8:     	bl	0x102576b5c <_BINARY_OPERATION_ADD_OBJECT_UNICODE_UNICODE>
1007796bc:     	mov	x21, x0
1007796c0:     	ldr	x8, [x23]
1007796c4:     	subs	x8, x8, #0x1
1007796c8:     	str	x8, [x23]
1007796cc:     	b.ne	0x1007796e0 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0xb24>
1007796d0:     	ldr	x8, [x23, #0x8]
1007796d4:     	ldr	x8, [x8, #0x30]
1007796d8:     	mov	x0, x23
1007796dc:     	blr	x8
1007796e0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007796e4:     	ldr	x1, [x8, #0x610]
1007796e8:     	b	0x100779574 <_impl_backend$services$canvas_mcp_codex_config$$$function__2__toml_value+0x9b8>

000000010077b390 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path>:
10077b390:     	sub	sp, sp, #0x140
10077b394:     	stp	x28, x27, [sp, #0xe0]
10077b398:     	stp	x26, x25, [sp, #0xf0]
10077b39c:     	stp	x24, x23, [sp, #0x100]
10077b3a0:     	stp	x22, x21, [sp, #0x110]
10077b3a4:     	stp	x20, x19, [sp, #0x120]
10077b3a8:     	stp	x29, x30, [sp, #0x130]
10077b3ac:     	add	x29, sp, #0x130
10077b3b0:     	mov	x20, x0
10077b3b4:     	ldr	x19, [x2]
10077b3b8:     	stp	xzr, xzr, [x29, #-0x70]
10077b3bc:     	stur	xzr, [x29, #-0x60]
10077b3c0:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
10077b3c4:     	ldr	x21, [x27, #0x498]
10077b3c8:     	cbz	x21, 0x10077b408 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x78>
10077b3cc:     	ldr	x8, [x21]
10077b3d0:     	cmp	x8, #0x2
10077b3d4:     	b.lt	0x10077b3e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x54>
10077b3d8:     	sub	x8, x8, #0x1
10077b3dc:     	str	x8, [x21]
10077b3e0:     	b	0x10077b408 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x78>
10077b3e4:     	ldr	x9, [x21, #0x10]
10077b3e8:     	cbz	x9, 0x10077b430 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xa0>
10077b3ec:     	subs	x8, x8, #0x1
10077b3f0:     	str	x8, [x21]
10077b3f4:     	b.ne	0x10077b408 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x78>
10077b3f8:     	ldr	x8, [x21, #0x8]
10077b3fc:     	ldr	x8, [x8, #0x30]
10077b400:     	mov	x0, x21
10077b404:     	blr	x8
10077b408:     	adrp	x22, 0x102601000 <__MergedGlobals.99+0x290>
10077b40c:     	add	x22, x22, #0x418
10077b410:     	ldr	x1, [x22]
10077b414:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10077b418:     	ldr	x2, [x8, #0xa40]
10077b41c:     	mov	x0, x20
10077b420:     	mov	w3, #0x20               ; =32
10077b424:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10077b428:     	mov	x21, x0
10077b42c:     	str	x0, [x22, #0x80]
10077b430:     	ldr	x9, [x20, #0x38]
10077b434:     	add	x10, x21, #0x58
10077b438:     	ldr	x8, [x9, #0x8]
10077b43c:     	str	x8, [x21, #0x88]
10077b440:     	str	x10, [x9, #0x8]
10077b444:     	cbz	x8, 0x10077b490 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x100>
10077b448:     	ldrb	w9, [x8, #0x45]
10077b44c:     	cmp	w9, #0x1
10077b450:     	b.eq	0x10077b470 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xe0>
10077b454:     	ldr	x9, [x8, #0x38]
10077b458:     	ldr	x10, [x8, #0x20]
10077b45c:     	ldrsw	x11, [x10, #0xa8]
10077b460:     	add	x10, x10, x11, lsl #1
10077b464:     	add	x10, x10, #0xb8
10077b468:     	cmp	x9, x10
10077b46c:     	b.lo	0x10077b490 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x100>
10077b470:     	ldr	x9, [x21, #0x80]
10077b474:     	cbz	x9, 0x10077b490 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x100>
10077b478:     	ldr	x8, [x8, #0x28]
10077b47c:     	str	x8, [x9, #0x10]
10077b480:     	cbz	x8, 0x10077b490 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x100>
10077b484:     	ldr	x9, [x8]
10077b488:     	add	x9, x9, #0x1
10077b48c:     	str	x9, [x8]
10077b490:     	str	wzr, [x21, #0x40]
10077b494:     	ldr	x8, [x21]
10077b498:     	add	x8, x8, #0x1
10077b49c:     	str	x8, [x21]
10077b4a0:     	bl	0x10077c240 <_module_var_accessor_backend$services$canvas_mcp_codex_config$tomllib>
10077b4a4:     	cbz	x0, 0x10077bb48 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x7b8>
10077b4a8:     	mov	x1, x0
10077b4ac:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077b4b0:     	ldr	x2, [x8, #0x648]
10077b4b4:     	mov	x0, x20
10077b4b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077b4bc:     	mov	x22, x0
10077b4c0:     	cbz	x0, 0x10077b854 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x4c4>
10077b4c4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077b4c8:     	ldr	x1, [x8, #0x650]
10077b4cc:     	mov	x0, x19
10077b4d0:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
10077b4d4:     	cbz	x0, 0x10077b860 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x4d0>
10077b4d8:     	mov	x23, x0
10077b4dc:     	mov	w8, #0x2d               ; =45
10077b4e0:     	str	w8, [x21, #0x28]
10077b4e4:     	mov	x0, x20
10077b4e8:     	mov	x1, x22
10077b4ec:     	mov	x2, x23
10077b4f0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10077b4f4:     	mov	x24, x0
10077b4f8:     	ldr	x8, [x22]
10077b4fc:     	subs	x8, x8, #0x1
10077b500:     	str	x8, [x22]
10077b504:     	b.eq	0x10077b8ac <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x51c>
10077b508:     	ldr	x8, [x23]
10077b50c:     	subs	x8, x8, #0x1
10077b510:     	str	x8, [x23]
10077b514:     	b.eq	0x10077b8cc <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x53c>
10077b518:     	cbz	x24, 0x10077b8e0 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x550>
10077b51c:     	mov	x0, x20
10077b520:     	mov	x1, #0x0                ; =0
10077b524:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10077b528:     	mov	x22, x0
10077b52c:     	mov	x23, #0x0               ; =0
10077b530:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077b534:     	ldr	x28, [x28, #0x98]
10077b538:     	mov	x0, x24
10077b53c:     	mov	x1, x28
10077b540:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10077b544:     	cbz	w0, 0x10077b94c <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x5bc>
10077b548:     	cmn	w0, #0x1
10077b54c:     	b.eq	0x10077b92c <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x59c>
10077b550:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077b554:     	ldr	x1, [x8, #0x660]
10077b558:     	mov	x0, x24
10077b55c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10077b560:     	cbnz	w0, 0x10077b924 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x594>
10077b564:     	mov	x0, x20
10077b568:     	mov	x1, x24
10077b56c:     	bl	0x10256fa2c <_BUILTIN_LEN>
10077b570:     	cbz	x0, 0x10077b9a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x614>
10077b574:     	mov	x25, x0
10077b578:     	mov	w1, #0x1                ; =1
10077b57c:     	bl	0x10243e9b4 <_RICH_COMPARE_NE_CBOOL_LONG_DIGIT>
10077b580:     	mov	x26, x0
10077b584:     	ldr	x8, [x25]
10077b588:     	subs	x8, x8, #0x1
10077b58c:     	str	x8, [x25]
10077b590:     	b.ne	0x10077b5a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x214>
10077b594:     	ldr	x8, [x25, #0x8]
10077b598:     	ldr	x8, [x8, #0x30]
10077b59c:     	mov	x0, x25
10077b5a0:     	blr	x8
10077b5a4:     	tbnz	w26, #0x0, 0x10077b988 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x5f8>
10077b5a8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077b5ac:     	ldr	x2, [x8, #0x608]
10077b5b0:     	mov	x0, x20
10077b5b4:     	mov	x1, x24
10077b5b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077b5bc:     	cbz	x0, 0x10077b908 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x578>
10077b5c0:     	mov	x25, x0
10077b5c4:     	mov	w8, #0x32               ; =50
10077b5c8:     	str	w8, [x21, #0x28]
10077b5cc:     	mov	x0, x20
10077b5d0:     	mov	x1, x25
10077b5d4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10077b5d8:     	mov	x26, x0
10077b5dc:     	ldr	x8, [x25]
10077b5e0:     	subs	x8, x8, #0x1
10077b5e4:     	str	x8, [x25]
10077b5e8:     	b.ne	0x10077b5fc <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x26c>
10077b5ec:     	ldr	x8, [x25, #0x8]
10077b5f0:     	ldr	x8, [x8, #0x30]
10077b5f4:     	mov	x0, x25
10077b5f8:     	blr	x8
10077b5fc:     	cbz	x26, 0x10077b908 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x578>
10077b600:     	mov	x0, x26
10077b604:     	bl	0x10249b590 <_MAKE_ITERATOR>
10077b608:     	mov	x25, x0
10077b60c:     	ldr	x8, [x26]
10077b610:     	subs	x8, x8, #0x1
10077b614:     	str	x8, [x26]
10077b618:     	b.ne	0x10077b62c <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x29c>
10077b61c:     	ldr	x8, [x26, #0x8]
10077b620:     	ldr	x8, [x8, #0x30]
10077b624:     	mov	x0, x26
10077b628:     	blr	x8
10077b62c:     	cbz	x25, 0x10077b908 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x578>
10077b630:     	ldr	x8, [x25, #0x8]
10077b634:     	ldr	x8, [x8, #0xe0]
10077b638:     	cbz	x8, 0x10077bb60 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x7d0>
10077b63c:     	mov	x0, x25
10077b640:     	blr	x8
10077b644:     	cbz	x0, 0x10077bb70 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x7e0>
10077b648:     	mov	x26, x0
10077b64c:     	mov	x27, x28
10077b650:     	ldr	x8, [x25]
10077b654:     	subs	x8, x8, #0x1
10077b658:     	str	x8, [x25]
10077b65c:     	b.ne	0x10077b670 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x2e0>
10077b660:     	ldr	x8, [x25, #0x8]
10077b664:     	ldr	x8, [x8, #0x30]
10077b668:     	mov	x0, x25
10077b66c:     	blr	x8
10077b670:     	mov	x0, x26
10077b674:     	bl	0x10249b690 <_MAKE_UNPACK_ITERATOR>
10077b678:     	mov	x28, x0
10077b67c:     	ldr	x8, [x26]
10077b680:     	subs	x8, x8, #0x1
10077b684:     	str	x8, [x26]
10077b688:     	b.ne	0x10077b69c <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x30c>
10077b68c:     	ldr	x8, [x26, #0x8]
10077b690:     	ldr	x8, [x8, #0x30]
10077b694:     	mov	x0, x26
10077b698:     	blr	x8
10077b69c:     	cbz	x28, 0x10077b9dc <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x64c>
10077b6a0:     	ldr	x8, [x28, #0x8]
10077b6a4:     	ldr	x8, [x8, #0xe0]
10077b6a8:     	mov	x0, x28
10077b6ac:     	blr	x8
10077b6b0:     	mov	x25, x0
10077b6b4:     	cbz	x0, 0x10077c170 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xde0>
10077b6b8:     	ldr	x8, [x28, #0x8]
10077b6bc:     	ldr	x8, [x8, #0xe0]
10077b6c0:     	mov	x0, x28
10077b6c4:     	blr	x8
10077b6c8:     	cbz	x0, 0x10077c188 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xdf8>
10077b6cc:     	mov	x26, x0
10077b6d0:     	sub	x1, x29, #0x70
10077b6d4:     	mov	x0, x20
10077b6d8:     	mov	x2, x28
10077b6dc:     	bl	0x10077b160 <_UNPACK_ITERATOR_CHECK>
10077b6e0:     	tbz	w0, #0x0, 0x10077c1a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xe10>
10077b6e4:     	ldr	x8, [x28]
10077b6e8:     	subs	x8, x8, #0x1
10077b6ec:     	str	x8, [x28]
10077b6f0:     	b.ne	0x10077b704 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x374>
10077b6f4:     	ldr	x8, [x28, #0x8]
10077b6f8:     	ldr	x8, [x8, #0x30]
10077b6fc:     	mov	x0, x28
10077b700:     	blr	x8
10077b704:     	ldr	x8, [x25]
10077b708:     	add	x8, x8, #0x1
10077b70c:     	str	x8, [x25]
10077b710:     	cbz	x23, 0x10077b734 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x3a4>
10077b714:     	ldr	x8, [x23]
10077b718:     	subs	x8, x8, #0x1
10077b71c:     	str	x8, [x23]
10077b720:     	b.ne	0x10077b734 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x3a4>
10077b724:     	ldr	x8, [x23, #0x8]
10077b728:     	ldr	x8, [x8, #0x30]
10077b72c:     	mov	x0, x23
10077b730:     	blr	x8
10077b734:     	ldr	x8, [x25]
10077b738:     	subs	x8, x8, #0x1
10077b73c:     	str	x8, [x25]
10077b740:     	mov	x28, x27
10077b744:     	b.ne	0x10077b758 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x3c8>
10077b748:     	ldr	x8, [x25, #0x8]
10077b74c:     	ldr	x8, [x8, #0x30]
10077b750:     	mov	x0, x25
10077b754:     	blr	x8
10077b758:     	ldr	x8, [x26]
10077b75c:     	add	x8, x8, #0x1
10077b760:     	str	x8, [x26]
10077b764:     	ldr	x8, [x24]
10077b768:     	subs	x8, x8, #0x1
10077b76c:     	str	x8, [x24]
10077b770:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
10077b774:     	b.eq	0x10077b790 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x400>
10077b778:     	ldr	x8, [x26]
10077b77c:     	subs	x8, x8, #0x1
10077b780:     	str	x8, [x26]
10077b784:     	b.eq	0x10077b7b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x420>
10077b788:     	cbnz	x22, 0x10077b7c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x434>
10077b78c:     	b	0x10077b9fc <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x66c>
10077b790:     	ldr	x8, [x24, #0x8]
10077b794:     	ldr	x8, [x8, #0x30]
10077b798:     	mov	x0, x24
10077b79c:     	blr	x8
10077b7a0:     	ldr	x8, [x26]
10077b7a4:     	subs	x8, x8, #0x1
10077b7a8:     	str	x8, [x26]
10077b7ac:     	b.ne	0x10077b788 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x3f8>
10077b7b0:     	ldr	x8, [x26, #0x8]
10077b7b4:     	ldr	x8, [x8, #0x30]
10077b7b8:     	mov	x0, x26
10077b7bc:     	blr	x8
10077b7c0:     	cbz	x22, 0x10077b9fc <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x66c>
10077b7c4:     	mov	x0, x22
10077b7c8:     	mov	x1, x25
10077b7cc:     	bl	0x102411a30 <_LIST_APPEND0>
10077b7d0:     	ldr	x23, [x20, #0x10]
10077b7d4:     	ldr	x8, [x23, #0x28]
10077b7d8:     	add	x8, x8, #0x160
10077b7dc:     	ldar	w8, [x8]
10077b7e0:     	cbnz	w8, 0x10077b7f0 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x460>
10077b7e4:     	add	x8, x23, #0x78
10077b7e8:     	ldar	w8, [x8]
10077b7ec:     	cbz	w8, 0x10077b800 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x470>
10077b7f0:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10077b7f4:     	tbz	w0, #0x1f, 0x10077b800 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x470>
10077b7f8:     	ldur	x8, [x20, #0x60]
10077b7fc:     	cbnz	x8, 0x10077b838 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x4a8>
10077b800:     	add	x8, x23, #0x68
10077b804:     	ldar	w8, [x8]
10077b808:     	cbz	w8, 0x10077b818 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x488>
10077b80c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10077b810:     	mov	x0, x20
10077b814:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10077b818:     	ldr	x1, [x20, #0x90]
10077b81c:     	mov	x23, x25
10077b820:     	mov	x24, x26
10077b824:     	cbz	x1, 0x10077b538 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x1a8>
10077b828:     	str	xzr, [x20, #0x90]
10077b82c:     	mov	x0, x20
10077b830:     	bl	0x10077a4e4 <_SET_CURRENT_EXCEPTION_TYPE0>
10077b834:     	ldr	x8, [x20, #0x60]
10077b838:     	stur	x8, [x29, #-0x70]
10077b83c:     	ldur	q0, [x20, #0x68]
10077b840:     	stur	q0, [x29, #-0x68]
10077b844:     	stp	xzr, xzr, [x20, #0x60]
10077b848:     	stur	xzr, [x20, #0x70]
10077b84c:     	mov	w1, #0x2f               ; =47
10077b850:     	b	0x10077badc <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x74c>
10077b854:     	mov	x23, #0x0               ; =0
10077b858:     	mov	x24, #0x0               ; =0
10077b85c:     	b	0x10077b8e8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x558>
10077b860:     	ldr	q0, [x20, #0x60]
10077b864:     	stur	q0, [x29, #-0x70]
10077b868:     	ldr	x8, [x20, #0x70]
10077b86c:     	stur	x8, [x29, #-0x60]
10077b870:     	stp	xzr, xzr, [x20, #0x68]
10077b874:     	str	xzr, [x20, #0x60]
10077b878:     	ldr	x8, [x22]
10077b87c:     	subs	x8, x8, #0x1
10077b880:     	str	x8, [x22]
10077b884:     	b.ne	0x10077b898 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x508>
10077b888:     	ldr	x8, [x22, #0x8]
10077b88c:     	ldr	x8, [x8, #0x30]
10077b890:     	mov	x0, x22
10077b894:     	blr	x8
10077b898:     	mov	x23, #0x0               ; =0
10077b89c:     	mov	x22, #0x0               ; =0
10077b8a0:     	mov	x24, #0x0               ; =0
10077b8a4:     	mov	w1, #0x2d               ; =45
10077b8a8:     	b	0x10077bbf4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x864>
10077b8ac:     	ldr	x8, [x22, #0x8]
10077b8b0:     	ldr	x8, [x8, #0x30]
10077b8b4:     	mov	x0, x22
10077b8b8:     	blr	x8
10077b8bc:     	ldr	x8, [x23]
10077b8c0:     	subs	x8, x8, #0x1
10077b8c4:     	str	x8, [x23]
10077b8c8:     	b.ne	0x10077b518 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x188>
10077b8cc:     	ldr	x8, [x23, #0x8]
10077b8d0:     	ldr	x8, [x8, #0x30]
10077b8d4:     	mov	x0, x23
10077b8d8:     	blr	x8
10077b8dc:     	cbnz	x24, 0x10077b51c <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x18c>
10077b8e0:     	mov	x23, #0x0               ; =0
10077b8e4:     	mov	x22, #0x0               ; =0
10077b8e8:     	ldr	q0, [x20, #0x60]
10077b8ec:     	stur	q0, [x29, #-0x70]
10077b8f0:     	ldr	x8, [x20, #0x70]
10077b8f4:     	stur	x8, [x29, #-0x60]
10077b8f8:     	stp	xzr, xzr, [x20, #0x68]
10077b8fc:     	str	xzr, [x20, #0x60]
10077b900:     	mov	w1, #0x2d               ; =45
10077b904:     	b	0x10077bbf4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x864>
10077b908:     	ldr	q0, [x20, #0x60]
10077b90c:     	stur	q0, [x29, #-0x70]
10077b910:     	ldr	x8, [x20, #0x70]
10077b914:     	stur	x8, [x29, #-0x60]
10077b918:     	stp	xzr, xzr, [x20, #0x68]
10077b91c:     	stur	xzr, [x20, #0x60]
10077b920:     	b	0x10077bbd0 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x840>
10077b924:     	cmn	w0, #0x1
10077b928:     	b.ne	0x10077b94c <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x5bc>
10077b92c:     	ldr	q0, [x20, #0x60]
10077b930:     	stur	q0, [x29, #-0x70]
10077b934:     	ldr	x8, [x20, #0x70]
10077b938:     	stur	x8, [x29, #-0x60]
10077b93c:     	stp	xzr, xzr, [x20, #0x68]
10077b940:     	stur	xzr, [x20, #0x60]
10077b944:     	mov	w1, #0x2f               ; =47
10077b948:     	b	0x10077bbf4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x864>
10077b94c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077b950:     	ldr	x1, [x1, #0x98]
10077b954:     	mov	x0, x24
10077b958:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10077b95c:     	cbz	w0, 0x10077b988 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x5f8>
10077b960:     	cmn	w0, #0x1
10077b964:     	b.ne	0x10077b9c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x634>
10077b968:     	ldr	q0, [x20, #0x60]
10077b96c:     	stur	q0, [x29, #-0x70]
10077b970:     	ldr	x8, [x20, #0x70]
10077b974:     	stur	x8, [x29, #-0x60]
10077b978:     	stp	xzr, xzr, [x20, #0x68]
10077b97c:     	stur	xzr, [x20, #0x60]
10077b980:     	mov	w1, #0x34               ; =52
10077b984:     	b	0x10077bbf4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x864>
10077b988:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10077b98c:     	add	x8, x8, #0xf78
10077b990:     	ldr	x25, [x8]
10077b994:     	ldr	x8, [x25]
10077b998:     	add	x8, x8, #0x1
10077b99c:     	str	x8, [x25]
10077b9a0:     	b	0x10077bdf8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xa68>
10077b9a4:     	ldr	q0, [x20, #0x60]
10077b9a8:     	stur	q0, [x29, #-0x70]
10077b9ac:     	ldr	x8, [x20, #0x70]
10077b9b0:     	stur	x8, [x29, #-0x60]
10077b9b4:     	stp	xzr, xzr, [x20, #0x68]
10077b9b8:     	stur	xzr, [x20, #0x60]
10077b9bc:     	mov	w1, #0x30               ; =48
10077b9c0:     	b	0x10077bbf4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x864>
10077b9c4:     	cbz	x22, 0x10077bae8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x758>
10077b9c8:     	mov	x0, x22
10077b9cc:     	bl	0x102592d84 <dyld_stub_binder+0x102592d84>
10077b9d0:     	cbz	x0, 0x10077b968 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x5d8>
10077b9d4:     	mov	x25, x0
10077b9d8:     	b	0x10077bdf8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xa68>
10077b9dc:     	ldr	q0, [x20, #0x60]
10077b9e0:     	stur	q0, [x29, #-0x70]
10077b9e4:     	ldr	x8, [x20, #0x70]
10077b9e8:     	stur	x8, [x29, #-0x60]
10077b9ec:     	stp	xzr, xzr, [x20, #0x68]
10077b9f0:     	stur	xzr, [x20, #0x60]
10077b9f4:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
10077b9f8:     	b	0x10077bbd0 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x840>
10077b9fc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10077ba00:     	add	x8, x8, #0xf78
10077ba04:     	ldr	x2, [x8, #0x1d0]
10077ba08:     	sub	x1, x29, #0x70
10077ba0c:     	mov	x0, x20
10077ba10:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10077ba14:     	ldur	x8, [x29, #-0x70]
10077ba18:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077ba1c:     	ldr	x28, [x28, #0x388]
10077ba20:     	cmp	x8, x28
10077ba24:     	b.eq	0x10077ba44 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x6b4>
10077ba28:     	cbz	x8, 0x10077ba44 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x6b4>
10077ba2c:     	sub	x8, x29, #0x70
10077ba30:     	sub	x1, x29, #0x70
10077ba34:     	orr	x2, x8, #0x8
10077ba38:     	add	x3, x8, #0x10
10077ba3c:     	mov	x0, x20
10077ba40:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10077ba44:     	mov	x22, #0x0               ; =0
10077ba48:     	ldur	x23, [x29, #-0x68]
10077ba4c:     	ldr	x24, [x20, #0x140]
10077ba50:     	mov	w1, #0x33               ; =51
10077ba54:     	cmp	x24, x23
10077ba58:     	b.eq	0x10077badc <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x74c>
10077ba5c:     	cbz	x24, 0x10077badc <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x74c>
10077ba60:     	cmp	x24, x28
10077ba64:     	b.eq	0x10077badc <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x74c>
10077ba68:     	mov	x0, x24
10077ba6c:     	mov	x8, x0
10077ba70:     	ldr	x0, [x0, #0x30]
10077ba74:     	cbz	x0, 0x10077baa0 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x710>
10077ba78:     	cmp	x0, x23
10077ba7c:     	b.ne	0x10077ba6c <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x6dc>
10077ba80:     	str	xzr, [x8, #0x30]
10077ba84:     	ldr	x8, [x0]
10077ba88:     	subs	x8, x8, #0x1
10077ba8c:     	str	x8, [x0]
10077ba90:     	b.ne	0x10077baa0 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x710>
10077ba94:     	ldr	x8, [x0, #0x8]
10077ba98:     	ldr	x8, [x8, #0x30]
10077ba9c:     	blr	x8
10077baa0:     	ldr	x8, [x24]
10077baa4:     	add	x8, x8, #0x1
10077baa8:     	str	x8, [x24]
10077baac:     	ldr	x0, [x23, #0x30]
10077bab0:     	str	x24, [x23, #0x30]
10077bab4:     	cbz	x0, 0x10077bad4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x744>
10077bab8:     	ldr	x8, [x0]
10077babc:     	subs	x8, x8, #0x1
10077bac0:     	str	x8, [x0]
10077bac4:     	b.ne	0x10077bad4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x744>
10077bac8:     	ldr	x8, [x0, #0x8]
10077bacc:     	ldr	x8, [x8, #0x30]
10077bad0:     	blr	x8
10077bad4:     	mov	x22, #0x0               ; =0
10077bad8:     	mov	w1, #0x33               ; =51
10077badc:     	mov	x23, x25
10077bae0:     	mov	x24, x26
10077bae4:     	b	0x10077bbf4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x864>
10077bae8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10077baec:     	add	x8, x8, #0xf78
10077baf0:     	ldr	x2, [x8, #0x1d0]
10077baf4:     	sub	x1, x29, #0x70
10077baf8:     	mov	x0, x20
10077bafc:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10077bb00:     	ldur	x8, [x29, #-0x70]
10077bb04:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077bb08:     	ldr	x9, [x9, #0x388]
10077bb0c:     	cmp	x8, x9
10077bb10:     	b.eq	0x10077bb30 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x7a0>
10077bb14:     	cbz	x8, 0x10077bb30 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x7a0>
10077bb18:     	sub	x8, x29, #0x70
10077bb1c:     	sub	x1, x29, #0x70
10077bb20:     	orr	x2, x8, #0x8
10077bb24:     	add	x3, x8, #0x10
10077bb28:     	mov	x0, x20
10077bb2c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10077bb30:     	ldur	x1, [x29, #-0x68]
10077bb34:     	ldr	x0, [x20, #0x140]
10077bb38:     	bl	0x10077c364 <_CHAIN_EXCEPTION>
10077bb3c:     	mov	x22, #0x0               ; =0
10077bb40:     	mov	w1, #0x34               ; =52
10077bb44:     	b	0x10077bbf4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x864>
10077bb48:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077bb4c:     	ldr	x2, [x8, #0x640]
10077bb50:     	sub	x1, x29, #0x70
10077bb54:     	mov	x0, x20
10077bb58:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10077bb5c:     	b	0x10077b898 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x508>
10077bb60:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10077bb64:     	add	x0, x0, #0x9c7
10077bb68:     	mov	x1, x25
10077bb6c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10077bb70:     	ldr	q0, [x20, #0x60]
10077bb74:     	stur	q0, [x29, #-0x70]
10077bb78:     	ldr	x8, [x20, #0x70]
10077bb7c:     	stur	x8, [x29, #-0x60]
10077bb80:     	stp	xzr, xzr, [x20, #0x68]
10077bb84:     	stur	xzr, [x20, #0x60]
10077bb88:     	fmov	x8, d0
10077bb8c:     	cbnz	x8, 0x10077bbb0 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x820>
10077bb90:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077bb94:     	ldr	x8, [x8, #0x198]
10077bb98:     	ldr	x8, [x8]
10077bb9c:     	ldr	x9, [x8]
10077bba0:     	add	x9, x9, #0x1
10077bba4:     	str	x9, [x8]
10077bba8:     	stp	xzr, xzr, [x29, #-0x68]
10077bbac:     	stur	x8, [x29, #-0x70]
10077bbb0:     	ldr	x8, [x25]
10077bbb4:     	subs	x8, x8, #0x1
10077bbb8:     	str	x8, [x25]
10077bbbc:     	b.ne	0x10077bbd0 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x840>
10077bbc0:     	ldr	x8, [x25, #0x8]
10077bbc4:     	ldr	x8, [x8, #0x30]
10077bbc8:     	mov	x0, x25
10077bbcc:     	blr	x8
10077bbd0:     	ldur	q0, [x29, #-0x70]
10077bbd4:     	str	q0, [sp, #0x80]
10077bbd8:     	ldur	x8, [x29, #-0x60]
10077bbdc:     	str	x8, [sp, #0x90]
10077bbe0:     	ldr	q0, [sp, #0x80]
10077bbe4:     	stur	q0, [x29, #-0x70]
10077bbe8:     	ldr	x8, [sp, #0x90]
10077bbec:     	stur	x8, [x29, #-0x60]
10077bbf0:     	mov	w1, #0x32               ; =50
10077bbf4:     	ldur	q0, [x29, #-0x70]
10077bbf8:     	str	q0, [sp, #0x60]
10077bbfc:     	ldur	x8, [x29, #-0x60]
10077bc00:     	str	x8, [sp, #0x70]
10077bc04:     	stp	xzr, xzr, [x29, #-0x68]
10077bc08:     	stur	xzr, [x29, #-0x70]
10077bc0c:     	ldr	x28, [x20, #0x140]
10077bc10:     	cbz	x28, 0x10077bc20 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x890>
10077bc14:     	ldr	x8, [x28]
10077bc18:     	add	x8, x8, #0x1
10077bc1c:     	str	x8, [x28]
10077bc20:     	ldr	x25, [sp, #0x70]
10077bc24:     	mov	x0, x21
10077bc28:     	bl	0x102443930 <_MAKE_TRACEBACK>
10077bc2c:     	cbz	x25, 0x10077bc40 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x8b0>
10077bc30:     	str	x25, [x0, #0x10]
10077bc34:     	ldr	x8, [x25]
10077bc38:     	add	x8, x8, #0x1
10077bc3c:     	str	x8, [x25]
10077bc40:     	ldr	x8, [sp, #0x70]
10077bc44:     	cbz	x8, 0x10077bc70 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x8e0>
10077bc48:     	ldr	x9, [x8]
10077bc4c:     	subs	x9, x9, #0x1
10077bc50:     	str	x9, [x8]
10077bc54:     	b.ne	0x10077bc70 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x8e0>
10077bc58:     	ldr	x9, [x8, #0x8]
10077bc5c:     	ldr	x9, [x9, #0x30]
10077bc60:     	mov	x25, x0
10077bc64:     	mov	x0, x8
10077bc68:     	blr	x9
10077bc6c:     	mov	x0, x25
10077bc70:     	str	x0, [sp, #0x70]
10077bc74:     	add	x1, sp, #0x60
10077bc78:     	mov	x0, x20
10077bc7c:     	bl	0x10077c434 <_PUBLISH_CURRENT_EXCEPTION>
10077bc80:     	ldr	x8, [x20, #0x140]
10077bc84:     	ldr	x25, [x8, #0x8]
10077bc88:     	bl	0x10077c240 <_module_var_accessor_backend$services$canvas_mcp_codex_config$tomllib>
10077bc8c:     	cbz	x0, 0x10077c148 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xdb8>
10077bc90:     	mov	x1, x0
10077bc94:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077bc98:     	ldr	x2, [x8, #0x668]
10077bc9c:     	mov	x0, x20
10077bca0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077bca4:     	cbz	x0, 0x10077bcdc <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x94c>
10077bca8:     	mov	x26, x0
10077bcac:     	mov	x0, x20
10077bcb0:     	mov	x1, x25
10077bcb4:     	mov	x2, x26
10077bcb8:     	bl	0x10077c574 <_EXCEPTION_MATCH_BOOL>
10077bcbc:     	mov	x25, x0
10077bcc0:     	ldr	x8, [x26]
10077bcc4:     	subs	x8, x8, #0x1
10077bcc8:     	str	x8, [x26]
10077bccc:     	b.eq	0x10077bd70 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x9e0>
10077bcd0:     	cbz	w25, 0x10077bd84 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x9f4>
10077bcd4:     	cmn	w25, #0x1
10077bcd8:     	b.ne	0x10077bdb8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xa28>
10077bcdc:     	ldr	q0, [x20, #0x60]
10077bce0:     	stur	q0, [x29, #-0x70]
10077bce4:     	ldr	x8, [x20, #0x70]
10077bce8:     	stur	x8, [x29, #-0x60]
10077bcec:     	stp	xzr, xzr, [x20, #0x68]
10077bcf0:     	str	xzr, [x20, #0x60]
10077bcf4:     	mov	w1, #0x35               ; =53
10077bcf8:     	ldur	q0, [x29, #-0x70]
10077bcfc:     	str	q0, [sp, #0x40]
10077bd00:     	ldur	x8, [x29, #-0x60]
10077bd04:     	str	x8, [sp, #0x50]
10077bd08:     	stp	xzr, xzr, [x29, #-0x68]
10077bd0c:     	stur	xzr, [x29, #-0x70]
10077bd10:     	ldr	x0, [x20, #0x140]
10077bd14:     	str	x28, [x20, #0x140]
10077bd18:     	cbz	x0, 0x10077bd2c <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x99c>
10077bd1c:     	ldr	x8, [x0]
10077bd20:     	subs	x8, x8, #0x1
10077bd24:     	str	x8, [x0]
10077bd28:     	b.eq	0x10077becc <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xb3c>
10077bd2c:     	ldr	q0, [sp, #0x40]
10077bd30:     	stur	q0, [x29, #-0x70]
10077bd34:     	ldr	x25, [sp, #0x50]
10077bd38:     	stur	x25, [x29, #-0x60]
10077bd3c:     	cbz	x25, 0x10077bef4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xb64>
10077bd40:     	ldr	x8, [x25, #0x18]
10077bd44:     	cmp	x8, x21
10077bd48:     	b.eq	0x10077bf30 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xba0>
10077bd4c:     	mov	x0, x21
10077bd50:     	bl	0x102443930 <_MAKE_TRACEBACK>
10077bd54:     	str	x25, [x0, #0x10]
10077bd58:     	ldr	x8, [x25]
10077bd5c:     	add	x8, x8, #0x1
10077bd60:     	str	x8, [x25]
10077bd64:     	ldur	x8, [x29, #-0x60]
10077bd68:     	cbnz	x8, 0x10077bf04 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xb74>
10077bd6c:     	b	0x10077bf2c <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xb9c>
10077bd70:     	ldr	x8, [x26, #0x8]
10077bd74:     	ldr	x8, [x8, #0x30]
10077bd78:     	mov	x0, x26
10077bd7c:     	blr	x8
10077bd80:     	cbnz	w25, 0x10077bcd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x944>
10077bd84:     	sub	x1, x29, #0x70
10077bd88:     	mov	x0, x20
10077bd8c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10077bd90:     	tbz	w0, #0x0, 0x10077c160 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xdd0>
10077bd94:     	mov	w1, #0x0                ; =0
10077bd98:     	ldur	x8, [x29, #-0x60]
10077bd9c:     	cbz	x8, 0x10077bcf8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x968>
10077bda0:     	ldr	x9, [x8, #0x18]
10077bda4:     	cmp	x9, x21
10077bda8:     	b.ne	0x10077bcf8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x968>
10077bdac:     	ldr	w8, [x8, #0x24]
10077bdb0:     	str	w8, [x21, #0x28]
10077bdb4:     	b	0x10077bcf8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x968>
10077bdb8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10077bdbc:     	add	x8, x8, #0xf78
10077bdc0:     	ldr	x25, [x8]
10077bdc4:     	ldr	x8, [x25]
10077bdc8:     	add	x8, x8, #0x1
10077bdcc:     	str	x8, [x25]
10077bdd0:     	ldr	x0, [x20, #0x140]
10077bdd4:     	str	x28, [x20, #0x140]
10077bdd8:     	cbz	x0, 0x10077bdf8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xa68>
10077bddc:     	ldr	x8, [x0]
10077bde0:     	subs	x8, x8, #0x1
10077bde4:     	str	x8, [x0]
10077bde8:     	b.ne	0x10077bdf8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xa68>
10077bdec:     	ldr	x8, [x0, #0x8]
10077bdf0:     	ldr	x8, [x8, #0x30]
10077bdf4:     	blr	x8
10077bdf8:     	ldr	x8, [x20, #0x38]
10077bdfc:     	ldr	x9, [x8, #0x8]
10077be00:     	ldp	x20, x9, [x9, #0x28]
10077be04:     	str	x9, [x8, #0x8]
10077be08:     	mov	w8, #-0x1               ; =-1
10077be0c:     	str	w8, [x20, #0x40]
10077be10:     	ldr	x0, [x20, #0x10]
10077be14:     	cbz	x0, 0x10077be38 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xaa8>
10077be18:     	str	xzr, [x20, #0x10]
10077be1c:     	ldr	x8, [x0]
10077be20:     	subs	x8, x8, #0x1
10077be24:     	str	x8, [x0]
10077be28:     	b.ne	0x10077be38 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xaa8>
10077be2c:     	ldr	x8, [x0, #0x8]
10077be30:     	ldr	x8, [x8, #0x30]
10077be34:     	blr	x8
10077be38:     	ldr	x8, [x20]
10077be3c:     	subs	x8, x8, #0x1
10077be40:     	str	x8, [x20]
10077be44:     	b.ne	0x10077be58 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xac8>
10077be48:     	ldr	x8, [x20, #0x8]
10077be4c:     	ldr	x8, [x8, #0x30]
10077be50:     	mov	x0, x20
10077be54:     	blr	x8
10077be58:     	str	xzr, [x20, #0x88]
10077be5c:     	cbz	x24, 0x10077be80 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xaf0>
10077be60:     	ldr	x8, [x24]
10077be64:     	subs	x8, x8, #0x1
10077be68:     	str	x8, [x24]
10077be6c:     	b.ne	0x10077be80 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xaf0>
10077be70:     	ldr	x8, [x24, #0x8]
10077be74:     	ldr	x8, [x8, #0x30]
10077be78:     	mov	x0, x24
10077be7c:     	blr	x8
10077be80:     	cbz	x22, 0x10077bea4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xb14>
10077be84:     	ldr	x8, [x22]
10077be88:     	subs	x8, x8, #0x1
10077be8c:     	str	x8, [x22]
10077be90:     	b.ne	0x10077bea4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xb14>
10077be94:     	ldr	x8, [x22, #0x8]
10077be98:     	ldr	x8, [x8, #0x30]
10077be9c:     	mov	x0, x22
10077bea0:     	blr	x8
10077bea4:     	cbz	x23, 0x10077c0e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xd54>
10077bea8:     	ldr	x8, [x23]
10077beac:     	subs	x8, x8, #0x1
10077beb0:     	str	x8, [x23]
10077beb4:     	b.ne	0x10077c0e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xd54>
10077beb8:     	ldr	x8, [x23, #0x8]
10077bebc:     	ldr	x8, [x8, #0x30]
10077bec0:     	mov	x0, x23
10077bec4:     	blr	x8
10077bec8:     	b	0x10077c0e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xd54>
10077becc:     	ldr	x8, [x0, #0x8]
10077bed0:     	ldr	x8, [x8, #0x30]
10077bed4:     	mov	x25, x1
10077bed8:     	blr	x8
10077bedc:     	mov	x1, x25
10077bee0:     	ldr	q0, [sp, #0x40]
10077bee4:     	stur	q0, [x29, #-0x70]
10077bee8:     	ldr	x25, [sp, #0x50]
10077beec:     	stur	x25, [x29, #-0x60]
10077bef0:     	cbnz	x25, 0x10077bd40 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x9b0>
10077bef4:     	mov	x0, x21
10077bef8:     	bl	0x102443930 <_MAKE_TRACEBACK>
10077befc:     	ldur	x8, [x29, #-0x60]
10077bf00:     	cbz	x8, 0x10077bf2c <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xb9c>
10077bf04:     	ldr	x9, [x8]
10077bf08:     	subs	x9, x9, #0x1
10077bf0c:     	str	x9, [x8]
10077bf10:     	b.ne	0x10077bf2c <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xb9c>
10077bf14:     	ldr	x9, [x8, #0x8]
10077bf18:     	ldr	x9, [x9, #0x30]
10077bf1c:     	mov	x25, x0
10077bf20:     	mov	x0, x8
10077bf24:     	blr	x9
10077bf28:     	mov	x0, x25
10077bf2c:     	stur	x0, [x29, #-0x60]
10077bf30:     	stp	x22, x23, [sp, #0x10]
10077bf34:     	stp	x19, x24, [sp]
10077bf38:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10077bf3c:     	add	x1, x1, #0xc2b
10077bf40:     	mov	x0, x21
10077bf44:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10077bf48:     	ldr	x0, [x27, #0x498]
10077bf4c:     	cmp	x21, x0
10077bf50:     	b.ne	0x10077bf74 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xbe4>
10077bf54:     	ldr	x8, [x0]
10077bf58:     	subs	x8, x8, #0x1
10077bf5c:     	str	x8, [x0]
10077bf60:     	b.ne	0x10077bf70 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xbe0>
10077bf64:     	ldr	x8, [x0, #0x8]
10077bf68:     	ldr	x8, [x8, #0x30]
10077bf6c:     	blr	x8
10077bf70:     	str	xzr, [x27, #0x498]
10077bf74:     	ldr	x8, [x20, #0x38]
10077bf78:     	ldr	x9, [x8, #0x8]
10077bf7c:     	ldp	x21, x9, [x9, #0x28]
10077bf80:     	str	x9, [x8, #0x8]
10077bf84:     	mov	w8, #-0x1               ; =-1
10077bf88:     	str	w8, [x21, #0x40]
10077bf8c:     	ldr	x0, [x21, #0x10]
10077bf90:     	cbz	x0, 0x10077bfa8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xc18>
10077bf94:     	str	xzr, [x21, #0x10]
10077bf98:     	ldr	x8, [x0]
10077bf9c:     	subs	x8, x8, #0x1
10077bfa0:     	str	x8, [x0]
10077bfa4:     	b.eq	0x10077c128 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xd98>
10077bfa8:     	ldr	x8, [x21]
10077bfac:     	subs	x8, x8, #0x1
10077bfb0:     	str	x8, [x21]
10077bfb4:     	b.ne	0x10077bfc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xc38>
10077bfb8:     	ldr	x8, [x21, #0x8]
10077bfbc:     	ldr	x8, [x8, #0x30]
10077bfc0:     	mov	x0, x21
10077bfc4:     	blr	x8
10077bfc8:     	str	xzr, [x21, #0x88]
10077bfcc:     	ldur	q0, [x29, #-0x70]
10077bfd0:     	str	q0, [sp, #0x20]
10077bfd4:     	ldur	x8, [x29, #-0x60]
10077bfd8:     	str	x8, [sp, #0x30]
10077bfdc:     	stp	xzr, xzr, [x29, #-0x70]
10077bfe0:     	stur	xzr, [x29, #-0x60]
10077bfe4:     	cbz	x24, 0x10077c008 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xc78>
10077bfe8:     	ldr	x8, [x24]
10077bfec:     	subs	x8, x8, #0x1
10077bff0:     	str	x8, [x24]
10077bff4:     	b.ne	0x10077c008 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xc78>
10077bff8:     	ldr	x8, [x24, #0x8]
10077bffc:     	ldr	x8, [x8, #0x30]
10077c000:     	mov	x0, x24
10077c004:     	blr	x8
10077c008:     	cbz	x22, 0x10077c02c <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xc9c>
10077c00c:     	ldr	x8, [x22]
10077c010:     	subs	x8, x8, #0x1
10077c014:     	str	x8, [x22]
10077c018:     	b.ne	0x10077c02c <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xc9c>
10077c01c:     	ldr	x8, [x22, #0x8]
10077c020:     	ldr	x8, [x8, #0x30]
10077c024:     	mov	x0, x22
10077c028:     	blr	x8
10077c02c:     	cbz	x23, 0x10077c050 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xcc0>
10077c030:     	ldr	x8, [x23]
10077c034:     	subs	x8, x8, #0x1
10077c038:     	str	x8, [x23]
10077c03c:     	b.ne	0x10077c050 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xcc0>
10077c040:     	ldr	x8, [x23, #0x8]
10077c044:     	ldr	x8, [x8, #0x30]
10077c048:     	mov	x0, x23
10077c04c:     	blr	x8
10077c050:     	ldr	q0, [sp, #0x20]
10077c054:     	stur	q0, [x29, #-0x70]
10077c058:     	ldr	x8, [sp, #0x30]
10077c05c:     	stur	x8, [x29, #-0x60]
10077c060:     	ldr	x8, [x19]
10077c064:     	subs	x8, x8, #0x1
10077c068:     	str	x8, [x19]
10077c06c:     	b.ne	0x10077c080 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xcf0>
10077c070:     	ldr	x8, [x19, #0x8]
10077c074:     	ldr	x8, [x8, #0x30]
10077c078:     	mov	x0, x19
10077c07c:     	blr	x8
10077c080:     	ldur	x8, [x29, #-0x60]
10077c084:     	ldp	x0, x21, [x20, #0x60]
10077c088:     	ldr	x19, [x20, #0x70]
10077c08c:     	ldur	q0, [x29, #-0x70]
10077c090:     	str	q0, [x20, #0x60]
10077c094:     	str	x8, [x20, #0x70]
10077c098:     	cbz	x0, 0x10077c0b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xd28>
10077c09c:     	ldr	x8, [x0]
10077c0a0:     	subs	x8, x8, #0x1
10077c0a4:     	str	x8, [x0]
10077c0a8:     	b.ne	0x10077c0b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xd28>
10077c0ac:     	ldr	x8, [x0, #0x8]
10077c0b0:     	ldr	x8, [x8, #0x30]
10077c0b4:     	blr	x8
10077c0b8:     	cbz	x21, 0x10077c0dc <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xd4c>
10077c0bc:     	ldr	x8, [x21]
10077c0c0:     	subs	x8, x8, #0x1
10077c0c4:     	str	x8, [x21]
10077c0c8:     	b.ne	0x10077c0dc <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xd4c>
10077c0cc:     	ldr	x8, [x21, #0x8]
10077c0d0:     	ldr	x8, [x8, #0x30]
10077c0d4:     	mov	x0, x21
10077c0d8:     	blr	x8
10077c0dc:     	mov	x25, #0x0               ; =0
10077c0e0:     	cbz	x19, 0x10077c104 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xd74>
10077c0e4:     	ldr	x8, [x19]
10077c0e8:     	subs	x8, x8, #0x1
10077c0ec:     	str	x8, [x19]
10077c0f0:     	b.ne	0x10077c104 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xd74>
10077c0f4:     	ldr	x8, [x19, #0x8]
10077c0f8:     	ldr	x8, [x8, #0x30]
10077c0fc:     	mov	x0, x19
10077c100:     	blr	x8
10077c104:     	mov	x0, x25
10077c108:     	ldp	x29, x30, [sp, #0x130]
10077c10c:     	ldp	x20, x19, [sp, #0x120]
10077c110:     	ldp	x22, x21, [sp, #0x110]
10077c114:     	ldp	x24, x23, [sp, #0x100]
10077c118:     	ldp	x26, x25, [sp, #0xf0]
10077c11c:     	ldp	x28, x27, [sp, #0xe0]
10077c120:     	add	sp, sp, #0x140
10077c124:     	ret
10077c128:     	ldr	x8, [x0, #0x8]
10077c12c:     	ldr	x8, [x8, #0x30]
10077c130:     	blr	x8
10077c134:     	ldr	x8, [x21]
10077c138:     	subs	x8, x8, #0x1
10077c13c:     	str	x8, [x21]
10077c140:     	b.ne	0x10077bfc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xc38>
10077c144:     	b	0x10077bfb8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xc28>
10077c148:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077c14c:     	ldr	x2, [x8, #0x640]
10077c150:     	sub	x1, x29, #0x70
10077c154:     	mov	x0, x20
10077c158:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10077c15c:     	b	0x10077bcf4 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x964>
10077c160:     	mov	w1, #0x2c               ; =44
10077c164:     	ldur	x8, [x29, #-0x60]
10077c168:     	cbnz	x8, 0x10077bda0 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xa10>
10077c16c:     	b	0x10077bcf8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x968>
10077c170:     	add	x0, x20, #0x60
10077c174:     	sub	x1, x29, #0x70
10077c178:     	sub	x3, x29, #0x90
10077c17c:     	mov	x2, x20
10077c180:     	bl	0x10249bc60 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path.cold.2>
10077c184:     	b	0x10077c19c <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xe0c>
10077c188:     	add	x0, x20, #0x60
10077c18c:     	sub	x1, x29, #0x70
10077c190:     	sub	x3, x29, #0x90
10077c194:     	mov	x2, x20
10077c198:     	bl	0x10249bbe8 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path.cold.1>
10077c19c:     	ldur	x26, [x29, #-0x90]
10077c1a0:     	ldur	q0, [x29, #-0x70]
10077c1a4:     	stur	q0, [x29, #-0x90]
10077c1a8:     	ldur	x8, [x29, #-0x60]
10077c1ac:     	stur	x8, [x29, #-0x80]
10077c1b0:     	stp	xzr, xzr, [x29, #-0x68]
10077c1b4:     	stur	xzr, [x29, #-0x70]
10077c1b8:     	ldr	x8, [x28]
10077c1bc:     	subs	x8, x8, #0x1
10077c1c0:     	str	x8, [x28]
10077c1c4:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
10077c1c8:     	b.ne	0x10077c1dc <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xe4c>
10077c1cc:     	ldr	x8, [x28, #0x8]
10077c1d0:     	ldr	x8, [x8, #0x30]
10077c1d4:     	mov	x0, x28
10077c1d8:     	blr	x8
10077c1dc:     	ldur	q0, [x29, #-0x90]
10077c1e0:     	str	q0, [sp, #0x80]
10077c1e4:     	ldur	x8, [x29, #-0x80]
10077c1e8:     	str	x8, [sp, #0x90]
10077c1ec:     	stp	xzr, xzr, [x29, #-0x68]
10077c1f0:     	stur	xzr, [x29, #-0x70]
10077c1f4:     	cbz	x25, 0x10077c218 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xe88>
10077c1f8:     	ldr	x8, [x25]
10077c1fc:     	subs	x8, x8, #0x1
10077c200:     	str	x8, [x25]
10077c204:     	b.ne	0x10077c218 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0xe88>
10077c208:     	ldr	x8, [x25, #0x8]
10077c20c:     	ldr	x8, [x8, #0x30]
10077c210:     	mov	x0, x25
10077c214:     	blr	x8
10077c218:     	cbz	x26, 0x10077bbe0 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x850>
10077c21c:     	ldr	x8, [x26]
10077c220:     	subs	x8, x8, #0x1
10077c224:     	str	x8, [x26]
10077c228:     	b.ne	0x10077bbe0 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x850>
10077c22c:     	ldr	x8, [x26, #0x8]
10077c230:     	ldr	x8, [x8, #0x30]
10077c234:     	mov	x0, x26
10077c238:     	blr	x8
10077c23c:     	b	0x10077bbe0 <_impl_backend$services$canvas_mcp_codex_config$$$function__3__header_path+0x850>

000000010077c768 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config>:
10077c768:     	stp	x28, x27, [sp, #-0x60]!
10077c76c:     	stp	x26, x25, [sp, #0x10]
10077c770:     	stp	x24, x23, [sp, #0x20]
10077c774:     	stp	x22, x21, [sp, #0x30]
10077c778:     	stp	x20, x19, [sp, #0x40]
10077c77c:     	stp	x29, x30, [sp, #0x50]
10077c780:     	add	x29, sp, #0x50
10077c784:     	sub	sp, sp, #0x1d0
10077c788:     	mov	x22, x0
10077c78c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077c790:     	ldr	x8, [x8, #0x10]
10077c794:     	ldr	x8, [x8]
10077c798:     	stur	x8, [x29, #-0x60]
10077c79c:     	ldp	x25, x26, [x2]
10077c7a0:     	ldr	x19, [x2, #0x10]
10077c7a4:     	stp	xzr, xzr, [x29, #-0xa0]
10077c7a8:     	stur	xzr, [x29, #-0x90]
10077c7ac:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077c7b0:     	ldr	x24, [x8, #0x4a8]
10077c7b4:     	cbz	x24, 0x10077c7f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x8c>
10077c7b8:     	ldr	x8, [x24]
10077c7bc:     	cmp	x8, #0x2
10077c7c0:     	b.lt	0x10077c7d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x68>
10077c7c4:     	sub	x8, x8, #0x1
10077c7c8:     	str	x8, [x24]
10077c7cc:     	b	0x10077c7f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x8c>
10077c7d0:     	ldr	x9, [x24, #0x10]
10077c7d4:     	cbz	x9, 0x10077c81c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xb4>
10077c7d8:     	subs	x8, x8, #0x1
10077c7dc:     	str	x8, [x24]
10077c7e0:     	b.ne	0x10077c7f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x8c>
10077c7e4:     	ldr	x8, [x24, #0x8]
10077c7e8:     	ldr	x8, [x8, #0x30]
10077c7ec:     	mov	x0, x24
10077c7f0:     	blr	x8
10077c7f4:     	adrp	x20, 0x102601000 <__MergedGlobals.99+0x290>
10077c7f8:     	add	x20, x20, #0x440
10077c7fc:     	ldr	x1, [x20]
10077c800:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10077c804:     	ldr	x2, [x8, #0xa40]
10077c808:     	mov	x0, x22
10077c80c:     	mov	w3, #0x90               ; =144
10077c810:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10077c814:     	mov	x24, x0
10077c818:     	str	x0, [x20, #0x68]
10077c81c:     	ldr	x9, [x22, #0x38]
10077c820:     	add	x10, x24, #0x58
10077c824:     	ldr	x8, [x9, #0x8]
10077c828:     	str	x8, [x24, #0x88]
10077c82c:     	str	x10, [x9, #0x8]
10077c830:     	cbz	x8, 0x10077c87c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x114>
10077c834:     	ldrb	w9, [x8, #0x45]
10077c838:     	cmp	w9, #0x1
10077c83c:     	b.eq	0x10077c85c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xf4>
10077c840:     	ldr	x9, [x8, #0x38]
10077c844:     	ldr	x10, [x8, #0x20]
10077c848:     	ldrsw	x11, [x10, #0xa8]
10077c84c:     	add	x10, x10, x11, lsl #1
10077c850:     	add	x10, x10, #0xb8
10077c854:     	cmp	x9, x10
10077c858:     	b.lo	0x10077c87c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x114>
10077c85c:     	ldr	x9, [x24, #0x80]
10077c860:     	cbz	x9, 0x10077c87c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x114>
10077c864:     	ldr	x8, [x8, #0x28]
10077c868:     	str	x8, [x9, #0x10]
10077c86c:     	cbz	x8, 0x10077c87c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x114>
10077c870:     	ldr	x9, [x8]
10077c874:     	add	x9, x9, #0x1
10077c878:     	str	x9, [x8]
10077c87c:     	str	wzr, [x24, #0x40]
10077c880:     	ldr	x8, [x24]
10077c884:     	add	x8, x8, #0x1
10077c888:     	str	x8, [x24]
10077c88c:     	bl	0x10077c240 <_module_var_accessor_backend$services$canvas_mcp_codex_config$tomllib>
10077c890:     	str	x25, [sp, #0xd0]
10077c894:     	str	x22, [sp, #0x118]
10077c898:     	cbz	x0, 0x10077d9a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1238>
10077c89c:     	mov	x1, x0
10077c8a0:     	mov	w8, #0x3a               ; =58
10077c8a4:     	str	w8, [x24, #0x28]
10077c8a8:     	adrp	x28, 0x102601000 <__MergedGlobals.99+0x290>
10077c8ac:     	ldr	x2, [x28, #0x648]
10077c8b0:     	mov	x0, x22
10077c8b4:     	mov	x3, x25
10077c8b8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10077c8bc:     	cbz	x0, 0x10077c900 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x198>
10077c8c0:     	str	x0, [sp, #0xd8]
10077c8c4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10077c8c8:     	ldr	x0, [x8, #0xa48]
10077c8cc:     	ldr	x20, [x0, #0x20]
10077c8d0:     	ldrb	w8, [x20, #0xa]
10077c8d4:     	cbz	w8, 0x10077da44 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x12dc>
10077c8d8:     	ldr	w8, [x20, #0xc]
10077c8dc:     	cbz	w8, 0x10077c960 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1f8>
10077c8e0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10077c8e4:     	ldr	w10, [x9, #0x9a8]
10077c8e8:     	cmp	w8, w10
10077c8ec:     	b.ne	0x10077c984 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x21c>
10077c8f0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077c8f4:     	ldr	x0, [x8, #0x4b0]
10077c8f8:     	tbz	x0, #0x3f, 0x10077c9a8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x240>
10077c8fc:     	b	0x10077da84 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x131c>
10077c900:     	mov	x28, x25
10077c904:     	str	xzr, [sp, #0xd8]
10077c908:     	mov	x17, #0x0               ; =0
10077c90c:     	mov	x16, #0x0               ; =0
10077c910:     	mov	x25, #0x0               ; =0
10077c914:     	mov	x27, #0x0               ; =0
10077c918:     	mov	x15, #0x0               ; =0
10077c91c:     	mov	x13, #0x0               ; =0
10077c920:     	mov	x14, #0x0               ; =0
10077c924:     	mov	x12, #0x0               ; =0
10077c928:     	mov	x23, #0x0               ; =0
10077c92c:     	mov	x9, #0x0                ; =0
10077c930:     	mov	x21, #0x0               ; =0
10077c934:     	mov	x11, #0x0               ; =0
10077c938:     	mov	x10, #0x0               ; =0
10077c93c:     	str	xzr, [sp, #0x110]
10077c940:     	ldr	q0, [x22, #0x60]
10077c944:     	stur	q0, [x29, #-0xa0]
10077c948:     	ldr	x8, [x22, #0x70]
10077c94c:     	stur	x8, [x29, #-0x90]
10077c950:     	stp	xzr, xzr, [x22, #0x68]
10077c954:     	str	xzr, [x22, #0x60]
10077c958:     	mov	w1, #0x3a               ; =58
10077c95c:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077c960:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10077c964:     	ldr	w8, [x9, #0x994]
10077c968:     	add	w10, w8, #0x1
10077c96c:     	str	w10, [x9, #0x994]
10077c970:     	str	w8, [x20, #0xc]
10077c974:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10077c978:     	ldr	w10, [x9, #0x9a8]
10077c97c:     	cmp	w8, w10
10077c980:     	b.eq	0x10077c8f0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x188>
10077c984:     	str	w8, [x9, #0x9a8]
10077c988:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
10077c98c:     	add	x21, x21, #0x4b0
10077c990:     	ldr	x1, [x21, #0x1c0]
10077c994:     	ldr	x2, [x1, #0x18]
10077c998:     	mov	x0, x20
10077c99c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10077c9a0:     	str	x0, [x21]
10077c9a4:     	tbnz	x0, #0x3f, 0x10077da84 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x131c>
10077c9a8:     	ldrb	w8, [x20, #0x9]
10077c9ac:     	mov	w9, #0x1                ; =1
10077c9b0:     	lsl	x8, x9, x8
10077c9b4:     	add	x8, x20, x8
10077c9b8:     	add	x21, x8, #0x20
10077c9bc:     	add	x8, x21, x0, lsl #4
10077c9c0:     	ldr	x1, [x8, #0x8]
10077c9c4:     	cbz	x1, 0x10077da58 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x12f0>
10077c9c8:     	mov	w8, #0x3b               ; =59
10077c9cc:     	str	w8, [x24, #0x28]
10077c9d0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077c9d4:     	ldr	x2, [x8, #0x678]
10077c9d8:     	mov	x0, x22
10077c9dc:     	ldr	x3, [sp, #0xd8]
10077c9e0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10077c9e4:     	cbz	x0, 0x10077cac8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x360>
10077c9e8:     	mov	x1, x0
10077c9ec:     	adrp	x25, 0x102601000 <__MergedGlobals.99+0x290>
10077c9f0:     	ldr	x2, [x25, #0x680]
10077c9f4:     	mov	x0, x22
10077c9f8:     	str	x1, [sp, #0x110]
10077c9fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077ca00:     	mov	x21, x0
10077ca04:     	cbz	x0, 0x10077cb24 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3bc>
10077ca08:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
10077ca0c:     	ldr	x23, [x27, #0x688]
10077ca10:     	mov	x0, x22
10077ca14:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10077ca18:     	mov	x20, x0
10077ca1c:     	mov	w8, #0x3c               ; =60
10077ca20:     	str	w8, [x24, #0x28]
10077ca24:     	stp	x23, x0, [x29, #-0x80]
10077ca28:     	sub	x2, x29, #0x80
10077ca2c:     	mov	x0, x22
10077ca30:     	mov	x1, x21
10077ca34:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10077ca38:     	ldr	x8, [x21]
10077ca3c:     	subs	x8, x8, #0x1
10077ca40:     	str	x8, [x21]
10077ca44:     	b.eq	0x10077cb50 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3e8>
10077ca48:     	ldr	x8, [x20]
10077ca4c:     	subs	x8, x8, #0x1
10077ca50:     	str	x8, [x20]
10077ca54:     	b.eq	0x10077cb78 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x410>
10077ca58:     	cbz	x0, 0x10077cb94 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x42c>
10077ca5c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077ca60:     	ldr	x1, [x1, #0x98]
10077ca64:     	str	x0, [sp, #0xf0]
10077ca68:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10077ca6c:     	cbz	w0, 0x10077cbec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x484>
10077ca70:     	cmn	w0, #0x1
10077ca74:     	b.ne	0x10077cc58 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x4f0>
10077ca78:     	mov	x17, #0x0               ; =0
10077ca7c:     	mov	x16, #0x0               ; =0
10077ca80:     	mov	x25, #0x0               ; =0
10077ca84:     	mov	x27, #0x0               ; =0
10077ca88:     	mov	x15, #0x0               ; =0
10077ca8c:     	mov	x13, #0x0               ; =0
10077ca90:     	mov	x14, #0x0               ; =0
10077ca94:     	mov	x12, #0x0               ; =0
10077ca98:     	mov	x23, #0x0               ; =0
10077ca9c:     	mov	x9, #0x0                ; =0
10077caa0:     	mov	x21, #0x0               ; =0
10077caa4:     	mov	x11, #0x0               ; =0
10077caa8:     	ldr	q0, [x22, #0x60]
10077caac:     	stur	q0, [x29, #-0xa0]
10077cab0:     	ldr	x8, [x22, #0x70]
10077cab4:     	stur	x8, [x29, #-0x90]
10077cab8:     	stp	xzr, xzr, [x22, #0x68]
10077cabc:     	str	xzr, [x22, #0x60]
10077cac0:     	mov	w1, #0x3d               ; =61
10077cac4:     	b	0x10077cde4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x67c>
10077cac8:     	mov	x28, x25
10077cacc:     	mov	x17, #0x0               ; =0
10077cad0:     	mov	x16, #0x0               ; =0
10077cad4:     	mov	x25, #0x0               ; =0
10077cad8:     	mov	x27, #0x0               ; =0
10077cadc:     	mov	x15, #0x0               ; =0
10077cae0:     	mov	x13, #0x0               ; =0
10077cae4:     	mov	x14, #0x0               ; =0
10077cae8:     	mov	x12, #0x0               ; =0
10077caec:     	mov	x23, #0x0               ; =0
10077caf0:     	mov	x9, #0x0                ; =0
10077caf4:     	mov	x21, #0x0               ; =0
10077caf8:     	mov	x11, #0x0               ; =0
10077cafc:     	mov	x10, #0x0               ; =0
10077cb00:     	str	xzr, [sp, #0x110]
10077cb04:     	ldr	q0, [x22, #0x60]
10077cb08:     	stur	q0, [x29, #-0xa0]
10077cb0c:     	ldr	x8, [x22, #0x70]
10077cb10:     	stur	x8, [x29, #-0x90]
10077cb14:     	stp	xzr, xzr, [x22, #0x68]
10077cb18:     	str	xzr, [x22, #0x60]
10077cb1c:     	mov	w1, #0x3b               ; =59
10077cb20:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077cb24:     	mov	x17, #0x0               ; =0
10077cb28:     	mov	x16, #0x0               ; =0
10077cb2c:     	mov	x25, #0x0               ; =0
10077cb30:     	mov	x27, #0x0               ; =0
10077cb34:     	mov	x15, #0x0               ; =0
10077cb38:     	mov	x13, #0x0               ; =0
10077cb3c:     	mov	x14, #0x0               ; =0
10077cb40:     	mov	x12, #0x0               ; =0
10077cb44:     	mov	x23, #0x0               ; =0
10077cb48:     	mov	x9, #0x0                ; =0
10077cb4c:     	b	0x10077cbc0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x458>
10077cb50:     	ldr	x8, [x21, #0x8]
10077cb54:     	ldr	x8, [x8, #0x30]
10077cb58:     	mov	x23, x0
10077cb5c:     	mov	x0, x21
10077cb60:     	blr	x8
10077cb64:     	mov	x0, x23
10077cb68:     	ldr	x8, [x20]
10077cb6c:     	subs	x8, x8, #0x1
10077cb70:     	str	x8, [x20]
10077cb74:     	b.ne	0x10077ca58 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2f0>
10077cb78:     	ldr	x8, [x20, #0x8]
10077cb7c:     	ldr	x8, [x8, #0x30]
10077cb80:     	mov	x21, x0
10077cb84:     	mov	x0, x20
10077cb88:     	blr	x8
10077cb8c:     	mov	x0, x21
10077cb90:     	cbnz	x21, 0x10077ca5c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2f4>
10077cb94:     	mov	x17, #0x0               ; =0
10077cb98:     	mov	x16, #0x0               ; =0
10077cb9c:     	mov	x25, #0x0               ; =0
10077cba0:     	mov	x27, #0x0               ; =0
10077cba4:     	mov	x15, #0x0               ; =0
10077cba8:     	mov	x13, #0x0               ; =0
10077cbac:     	mov	x14, #0x0               ; =0
10077cbb0:     	mov	x12, #0x0               ; =0
10077cbb4:     	mov	x23, #0x0               ; =0
10077cbb8:     	mov	x9, #0x0                ; =0
10077cbbc:     	mov	x21, #0x0               ; =0
10077cbc0:     	mov	x11, #0x0               ; =0
10077cbc4:     	mov	x10, #0x0               ; =0
10077cbc8:     	ldr	q0, [x22, #0x60]
10077cbcc:     	stur	q0, [x29, #-0xa0]
10077cbd0:     	ldr	x8, [x22, #0x70]
10077cbd4:     	stur	x8, [x29, #-0x90]
10077cbd8:     	stp	xzr, xzr, [x22, #0x68]
10077cbdc:     	str	xzr, [x22, #0x60]
10077cbe0:     	mov	w1, #0x3c               ; =60
10077cbe4:     	ldr	x28, [sp, #0xd0]
10077cbe8:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077cbec:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077cbf0:     	ldr	x2, [x8, #0x690]
10077cbf4:     	mov	w8, #0x3e               ; =62
10077cbf8:     	str	w8, [x24, #0x28]
10077cbfc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077cc00:     	ldr	x8, [x8, #0x1e8]
10077cc04:     	ldr	x1, [x8]
10077cc08:     	mov	x0, x22
10077cc0c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10077cc10:     	stur	x0, [x29, #-0xa0]
10077cc14:     	sub	x1, x29, #0xa0
10077cc18:     	mov	x0, x22
10077cc1c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10077cc20:     	mov	w1, #0x3e               ; =62
10077cc24:     	mov	x17, #0x0               ; =0
10077cc28:     	mov	x16, #0x0               ; =0
10077cc2c:     	mov	x25, #0x0               ; =0
10077cc30:     	mov	x27, #0x0               ; =0
10077cc34:     	mov	x15, #0x0               ; =0
10077cc38:     	mov	x13, #0x0               ; =0
10077cc3c:     	mov	x14, #0x0               ; =0
10077cc40:     	mov	x12, #0x0               ; =0
10077cc44:     	mov	x23, #0x0               ; =0
10077cc48:     	mov	x9, #0x0                ; =0
10077cc4c:     	mov	x21, #0x0               ; =0
10077cc50:     	mov	x11, #0x0               ; =0
10077cc54:     	b	0x10077cde4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x67c>
10077cc58:     	ldr	x2, [x25, #0x680]
10077cc5c:     	mov	x0, x22
10077cc60:     	ldr	x1, [sp, #0xf0]
10077cc64:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077cc68:     	cbz	x0, 0x10077cd98 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x630>
10077cc6c:     	mov	x20, x0
10077cc70:     	bl	0x10077fce0 <_module_var_accessor_backend$services$canvas_mcp_codex_config$NAME>
10077cc74:     	cbz	x0, 0x10077dbdc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1474>
10077cc78:     	mov	x23, x0
10077cc7c:     	mov	x0, x22
10077cc80:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10077cc84:     	mov	x21, x0
10077cc88:     	mov	w8, #0x3f               ; =63
10077cc8c:     	str	w8, [x24, #0x28]
10077cc90:     	stp	x23, x0, [x29, #-0x80]
10077cc94:     	sub	x2, x29, #0x80
10077cc98:     	mov	x0, x22
10077cc9c:     	mov	x1, x20
10077cca0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10077cca4:     	ldr	x8, [x20]
10077cca8:     	subs	x8, x8, #0x1
10077ccac:     	str	x8, [x20]
10077ccb0:     	b.eq	0x10077cd54 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x5ec>
10077ccb4:     	ldr	x8, [x21]
10077ccb8:     	subs	x8, x8, #0x1
10077ccbc:     	str	x8, [x21]
10077ccc0:     	b.eq	0x10077cd7c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x614>
10077ccc4:     	cbz	x0, 0x10077cd98 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x630>
10077ccc8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077cccc:     	ldr	x1, [x1, #0x98]
10077ccd0:     	str	x0, [sp, #0xc8]
10077ccd4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10077ccd8:     	cmn	w0, #0x1
10077ccdc:     	b.eq	0x10077cd08 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x5a0>
10077cce0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077cce4:     	ldr	x8, [x8, #0x3a0]
10077cce8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077ccec:     	ldr	x9, [x9, #0x380]
10077ccf0:     	cmp	w0, #0x0
10077ccf4:     	csel	x0, x9, x8, eq
10077ccf8:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
10077ccfc:     	cbz	w0, 0x10077d384 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xc1c>
10077cd00:     	cmn	w0, #0x1
10077cd04:     	b.ne	0x10077d3f0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xc88>
10077cd08:     	mov	x17, #0x0               ; =0
10077cd0c:     	mov	x16, #0x0               ; =0
10077cd10:     	mov	x25, #0x0               ; =0
10077cd14:     	mov	x27, #0x0               ; =0
10077cd18:     	mov	x15, #0x0               ; =0
10077cd1c:     	mov	x13, #0x0               ; =0
10077cd20:     	mov	x14, #0x0               ; =0
10077cd24:     	mov	x12, #0x0               ; =0
10077cd28:     	mov	x23, #0x0               ; =0
10077cd2c:     	mov	x9, #0x0                ; =0
10077cd30:     	mov	x21, #0x0               ; =0
10077cd34:     	ldr	q0, [x22, #0x60]
10077cd38:     	stur	q0, [x29, #-0xa0]
10077cd3c:     	ldr	x8, [x22, #0x70]
10077cd40:     	stur	x8, [x29, #-0x90]
10077cd44:     	stp	xzr, xzr, [x22, #0x68]
10077cd48:     	str	xzr, [x22, #0x60]
10077cd4c:     	mov	w1, #0x40               ; =64
10077cd50:     	b	0x10077d3e8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xc80>
10077cd54:     	ldr	x8, [x20, #0x8]
10077cd58:     	ldr	x8, [x8, #0x30]
10077cd5c:     	mov	x23, x0
10077cd60:     	mov	x0, x20
10077cd64:     	blr	x8
10077cd68:     	mov	x0, x23
10077cd6c:     	ldr	x8, [x21]
10077cd70:     	subs	x8, x8, #0x1
10077cd74:     	str	x8, [x21]
10077cd78:     	b.ne	0x10077ccc4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x55c>
10077cd7c:     	ldr	x8, [x21, #0x8]
10077cd80:     	ldr	x8, [x8, #0x30]
10077cd84:     	mov	x20, x0
10077cd88:     	mov	x0, x21
10077cd8c:     	blr	x8
10077cd90:     	mov	x0, x20
10077cd94:     	cbnz	x20, 0x10077ccc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x560>
10077cd98:     	mov	x17, #0x0               ; =0
10077cd9c:     	mov	x16, #0x0               ; =0
10077cda0:     	mov	x25, #0x0               ; =0
10077cda4:     	mov	x27, #0x0               ; =0
10077cda8:     	mov	x15, #0x0               ; =0
10077cdac:     	mov	x13, #0x0               ; =0
10077cdb0:     	mov	x14, #0x0               ; =0
10077cdb4:     	mov	x12, #0x0               ; =0
10077cdb8:     	mov	x23, #0x0               ; =0
10077cdbc:     	mov	x9, #0x0                ; =0
10077cdc0:     	mov	x21, #0x0               ; =0
10077cdc4:     	mov	x11, #0x0               ; =0
10077cdc8:     	ldr	q0, [x22, #0x60]
10077cdcc:     	stur	q0, [x29, #-0xa0]
10077cdd0:     	ldr	x8, [x22, #0x70]
10077cdd4:     	stur	x8, [x29, #-0x90]
10077cdd8:     	stp	xzr, xzr, [x22, #0x68]
10077cddc:     	str	xzr, [x22, #0x60]
10077cde0:     	mov	w1, #0x3f               ; =63
10077cde4:     	ldr	x28, [sp, #0xd0]
10077cde8:     	ldr	x10, [sp, #0xf0]
10077cdec:     	ldur	x20, [x29, #-0x90]
10077cdf0:     	stp	x14, x13, [sp, #0x100]
10077cdf4:     	stp	x27, x25, [sp, #0xf0]
10077cdf8:     	stp	x17, x16, [sp, #0xe0]
10077cdfc:     	cbz	x20, 0x10077ce58 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x6f0>
10077ce00:     	ldr	x8, [x20, #0x18]
10077ce04:     	cmp	x8, x24
10077ce08:     	mov	x0, x28
10077ce0c:     	b.eq	0x10077cedc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x774>
10077ce10:     	stp	x15, x23, [sp, #0xc0]
10077ce14:     	mov	x0, x24
10077ce18:     	mov	x22, x12
10077ce1c:     	mov	x28, x9
10077ce20:     	mov	x23, x21
10077ce24:     	mov	x21, x11
10077ce28:     	mov	x27, x10
10077ce2c:     	mov	x25, x19
10077ce30:     	mov	x19, x26
10077ce34:     	bl	0x102443930 <_MAKE_TRACEBACK>
10077ce38:     	mov	x26, x0
10077ce3c:     	str	x20, [x0, #0x10]
10077ce40:     	ldr	x8, [x20]
10077ce44:     	add	x8, x8, #0x1
10077ce48:     	str	x8, [x20]
10077ce4c:     	ldur	x0, [x29, #-0x90]
10077ce50:     	cbnz	x0, 0x10077ce8c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x724>
10077ce54:     	b	0x10077cea8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x740>
10077ce58:     	stp	x15, x23, [sp, #0xc0]
10077ce5c:     	mov	x0, x24
10077ce60:     	mov	x22, x12
10077ce64:     	mov	x28, x9
10077ce68:     	mov	x23, x21
10077ce6c:     	mov	x21, x11
10077ce70:     	mov	x27, x10
10077ce74:     	mov	x25, x19
10077ce78:     	mov	x19, x26
10077ce7c:     	bl	0x102443930 <_MAKE_TRACEBACK>
10077ce80:     	mov	x26, x0
10077ce84:     	ldur	x0, [x29, #-0x90]
10077ce88:     	cbz	x0, 0x10077cea8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x740>
10077ce8c:     	ldr	x8, [x0]
10077ce90:     	subs	x8, x8, #0x1
10077ce94:     	str	x8, [x0]
10077ce98:     	b.ne	0x10077cea8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x740>
10077ce9c:     	ldr	x8, [x0, #0x8]
10077cea0:     	ldr	x8, [x8, #0x30]
10077cea4:     	blr	x8
10077cea8:     	stur	x26, [x29, #-0x90]
10077ceac:     	mov	x26, x19
10077ceb0:     	mov	x19, x25
10077ceb4:     	mov	x10, x27
10077ceb8:     	mov	x11, x21
10077cebc:     	mov	x21, x23
10077cec0:     	mov	x9, x28
10077cec4:     	mov	x12, x22
10077cec8:     	ldp	x23, x0, [sp, #0xc8]
10077cecc:     	ldp	x14, x13, [sp, #0x100]
10077ced0:     	ldr	x15, [sp, #0xc0]
10077ced4:     	ldp	x27, x25, [sp, #0xf0]
10077ced8:     	ldp	x17, x16, [sp, #0xe0]
10077cedc:     	stp	x16, x17, [sp, #0x80]
10077cee0:     	stp	x27, x25, [sp, #0x70]
10077cee4:     	mov	x28, x15
10077cee8:     	stp	x13, x15, [sp, #0x60]
10077ceec:     	stp	x12, x14, [sp, #0x50]
10077cef0:     	mov	x22, x12
10077cef4:     	mov	x12, x19
10077cef8:     	mov	x19, x23
10077cefc:     	stp	x9, x23, [sp, #0x40]
10077cf00:     	mov	x25, x9
10077cf04:     	mov	x23, x21
10077cf08:     	stp	x11, x21, [sp, #0x30]
10077cf0c:     	mov	x21, x11
10077cf10:     	mov	x27, x10
10077cf14:     	ldr	x8, [sp, #0x110]
10077cf18:     	stp	x8, x10, [sp, #0x20]
10077cf1c:     	ldr	x20, [sp, #0xd8]
10077cf20:     	stp	x12, x20, [sp, #0x10]
10077cf24:     	stp	x12, x26, [sp, #0xc8]
10077cf28:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10077cf2c:     	add	x1, x1, #0xbff
10077cf30:     	stp	x0, x26, [sp]
10077cf34:     	mov	x26, x0
10077cf38:     	mov	x0, x24
10077cf3c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10077cf40:     	adrp	x9, 0x102601000 <__MergedGlobals.99+0x290>
10077cf44:     	ldr	x0, [x9, #0x4a8]
10077cf48:     	cmp	x24, x0
10077cf4c:     	b.ne	0x10077cf74 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x80c>
10077cf50:     	ldr	x8, [x0]
10077cf54:     	subs	x8, x8, #0x1
10077cf58:     	str	x8, [x0]
10077cf5c:     	b.ne	0x10077cf70 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x808>
10077cf60:     	ldr	x8, [x0, #0x8]
10077cf64:     	ldr	x8, [x8, #0x30]
10077cf68:     	blr	x8
10077cf6c:     	adrp	x9, 0x102601000 <__MergedGlobals.99+0x290>
10077cf70:     	str	xzr, [x9, #0x4a8]
10077cf74:     	ldr	x8, [sp, #0x118]
10077cf78:     	ldr	x8, [x8, #0x38]
10077cf7c:     	ldr	x9, [x8, #0x8]
10077cf80:     	ldp	x24, x9, [x9, #0x28]
10077cf84:     	str	x9, [x8, #0x8]
10077cf88:     	mov	w8, #-0x1               ; =-1
10077cf8c:     	str	w8, [x24, #0x40]
10077cf90:     	ldr	x0, [x24, #0x10]
10077cf94:     	cbz	x0, 0x10077cfac <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x844>
10077cf98:     	str	xzr, [x24, #0x10]
10077cf9c:     	ldr	x8, [x0]
10077cfa0:     	subs	x8, x8, #0x1
10077cfa4:     	str	x8, [x0]
10077cfa8:     	b.eq	0x10077d364 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xbfc>
10077cfac:     	ldr	x8, [x24]
10077cfb0:     	subs	x8, x8, #0x1
10077cfb4:     	str	x8, [x24]
10077cfb8:     	b.ne	0x10077cfcc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x864>
10077cfbc:     	ldr	x8, [x24, #0x8]
10077cfc0:     	ldr	x8, [x8, #0x30]
10077cfc4:     	mov	x0, x24
10077cfc8:     	blr	x8
10077cfcc:     	str	xzr, [x24, #0x88]
10077cfd0:     	ldur	q0, [x29, #-0xa0]
10077cfd4:     	stur	q0, [x29, #-0x100]
10077cfd8:     	ldur	x8, [x29, #-0x90]
10077cfdc:     	stur	x8, [x29, #-0xf0]
10077cfe0:     	stp	xzr, xzr, [x29, #-0xa0]
10077cfe4:     	stur	xzr, [x29, #-0x90]
10077cfe8:     	cbz	x20, 0x10077d00c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x8a4>
10077cfec:     	ldr	x8, [x20]
10077cff0:     	subs	x8, x8, #0x1
10077cff4:     	str	x8, [x20]
10077cff8:     	b.ne	0x10077d00c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x8a4>
10077cffc:     	ldr	x8, [x20, #0x8]
10077d000:     	ldr	x8, [x8, #0x30]
10077d004:     	mov	x0, x20
10077d008:     	blr	x8
10077d00c:     	ldr	x0, [sp, #0x110]
10077d010:     	cbz	x0, 0x10077d030 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x8c8>
10077d014:     	ldr	x8, [x0]
10077d018:     	subs	x8, x8, #0x1
10077d01c:     	str	x8, [x0]
10077d020:     	b.ne	0x10077d030 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x8c8>
10077d024:     	ldr	x8, [x0, #0x8]
10077d028:     	ldr	x8, [x8, #0x30]
10077d02c:     	blr	x8
10077d030:     	cbz	x27, 0x10077d054 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x8ec>
10077d034:     	ldr	x8, [x27]
10077d038:     	subs	x8, x8, #0x1
10077d03c:     	str	x8, [x27]
10077d040:     	b.ne	0x10077d054 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x8ec>
10077d044:     	ldr	x8, [x27, #0x8]
10077d048:     	ldr	x8, [x8, #0x30]
10077d04c:     	mov	x0, x27
10077d050:     	blr	x8
10077d054:     	cbz	x21, 0x10077d078 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x910>
10077d058:     	ldr	x8, [x21]
10077d05c:     	subs	x8, x8, #0x1
10077d060:     	str	x8, [x21]
10077d064:     	b.ne	0x10077d078 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x910>
10077d068:     	ldr	x8, [x21, #0x8]
10077d06c:     	ldr	x8, [x8, #0x30]
10077d070:     	mov	x0, x21
10077d074:     	blr	x8
10077d078:     	cbz	x23, 0x10077d09c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x934>
10077d07c:     	ldr	x8, [x23]
10077d080:     	subs	x8, x8, #0x1
10077d084:     	str	x8, [x23]
10077d088:     	b.ne	0x10077d09c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x934>
10077d08c:     	ldr	x8, [x23, #0x8]
10077d090:     	ldr	x8, [x8, #0x30]
10077d094:     	mov	x0, x23
10077d098:     	blr	x8
10077d09c:     	cbz	x25, 0x10077d0c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x958>
10077d0a0:     	ldr	x8, [x25]
10077d0a4:     	subs	x8, x8, #0x1
10077d0a8:     	str	x8, [x25]
10077d0ac:     	b.ne	0x10077d0c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x958>
10077d0b0:     	ldr	x8, [x25, #0x8]
10077d0b4:     	ldr	x8, [x8, #0x30]
10077d0b8:     	mov	x0, x25
10077d0bc:     	blr	x8
10077d0c0:     	cbz	x19, 0x10077d0e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x97c>
10077d0c4:     	ldr	x8, [x19]
10077d0c8:     	subs	x8, x8, #0x1
10077d0cc:     	str	x8, [x19]
10077d0d0:     	b.ne	0x10077d0e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x97c>
10077d0d4:     	ldr	x8, [x19, #0x8]
10077d0d8:     	ldr	x8, [x8, #0x30]
10077d0dc:     	mov	x0, x19
10077d0e0:     	blr	x8
10077d0e4:     	cbz	x22, 0x10077d108 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x9a0>
10077d0e8:     	ldr	x8, [x22]
10077d0ec:     	subs	x8, x8, #0x1
10077d0f0:     	str	x8, [x22]
10077d0f4:     	b.ne	0x10077d108 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x9a0>
10077d0f8:     	ldr	x8, [x22, #0x8]
10077d0fc:     	ldr	x8, [x8, #0x30]
10077d100:     	mov	x0, x22
10077d104:     	blr	x8
10077d108:     	ldr	x21, [sp, #0x118]
10077d10c:     	ldr	x0, [sp, #0x100]
10077d110:     	cbz	x0, 0x10077d130 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x9c8>
10077d114:     	ldr	x8, [x0]
10077d118:     	subs	x8, x8, #0x1
10077d11c:     	str	x8, [x0]
10077d120:     	b.ne	0x10077d130 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x9c8>
10077d124:     	ldr	x8, [x0, #0x8]
10077d128:     	ldr	x8, [x8, #0x30]
10077d12c:     	blr	x8
10077d130:     	ldr	x0, [sp, #0x108]
10077d134:     	ldr	x19, [sp, #0xd0]
10077d138:     	cbz	x0, 0x10077d158 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x9f0>
10077d13c:     	ldr	x8, [x0]
10077d140:     	subs	x8, x8, #0x1
10077d144:     	str	x8, [x0]
10077d148:     	b.ne	0x10077d158 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x9f0>
10077d14c:     	ldr	x8, [x0, #0x8]
10077d150:     	ldr	x8, [x8, #0x30]
10077d154:     	blr	x8
10077d158:     	cbz	x28, 0x10077d17c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xa14>
10077d15c:     	ldr	x8, [x28]
10077d160:     	subs	x8, x8, #0x1
10077d164:     	str	x8, [x28]
10077d168:     	b.ne	0x10077d17c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xa14>
10077d16c:     	ldr	x8, [x28, #0x8]
10077d170:     	ldr	x8, [x8, #0x30]
10077d174:     	mov	x0, x28
10077d178:     	blr	x8
10077d17c:     	ldr	x0, [sp, #0xf0]
10077d180:     	cbz	x0, 0x10077d1a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xa38>
10077d184:     	ldr	x8, [x0]
10077d188:     	subs	x8, x8, #0x1
10077d18c:     	str	x8, [x0]
10077d190:     	b.ne	0x10077d1a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xa38>
10077d194:     	ldr	x8, [x0, #0x8]
10077d198:     	ldr	x8, [x8, #0x30]
10077d19c:     	blr	x8
10077d1a0:     	ldr	x0, [sp, #0xf8]
10077d1a4:     	cbz	x0, 0x10077d1c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xa5c>
10077d1a8:     	ldr	x8, [x0]
10077d1ac:     	subs	x8, x8, #0x1
10077d1b0:     	str	x8, [x0]
10077d1b4:     	b.ne	0x10077d1c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xa5c>
10077d1b8:     	ldr	x8, [x0, #0x8]
10077d1bc:     	ldr	x8, [x8, #0x30]
10077d1c0:     	blr	x8
10077d1c4:     	ldr	x0, [sp, #0xe8]
10077d1c8:     	cbz	x0, 0x10077d1e8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xa80>
10077d1cc:     	ldr	x8, [x0]
10077d1d0:     	subs	x8, x8, #0x1
10077d1d4:     	str	x8, [x0]
10077d1d8:     	b.ne	0x10077d1e8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xa80>
10077d1dc:     	ldr	x8, [x0, #0x8]
10077d1e0:     	ldr	x8, [x8, #0x30]
10077d1e4:     	blr	x8
10077d1e8:     	ldr	x0, [sp, #0xe0]
10077d1ec:     	cbz	x0, 0x10077d20c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xaa4>
10077d1f0:     	ldr	x8, [x0]
10077d1f4:     	subs	x8, x8, #0x1
10077d1f8:     	str	x8, [x0]
10077d1fc:     	b.ne	0x10077d20c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xaa4>
10077d200:     	ldr	x8, [x0, #0x8]
10077d204:     	ldr	x8, [x8, #0x30]
10077d208:     	blr	x8
10077d20c:     	ldur	q0, [x29, #-0x100]
10077d210:     	stur	q0, [x29, #-0xa0]
10077d214:     	ldur	x8, [x29, #-0xf0]
10077d218:     	stur	x8, [x29, #-0x90]
10077d21c:     	ldr	x8, [x26]
10077d220:     	subs	x8, x8, #0x1
10077d224:     	str	x8, [x26]
10077d228:     	b.eq	0x10077d310 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xba8>
10077d22c:     	ldr	x8, [x19]
10077d230:     	subs	x8, x8, #0x1
10077d234:     	str	x8, [x19]
10077d238:     	b.eq	0x10077d330 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xbc8>
10077d23c:     	ldr	x0, [sp, #0xc8]
10077d240:     	ldr	x8, [x0]
10077d244:     	subs	x8, x8, #0x1
10077d248:     	str	x8, [x0]
10077d24c:     	b.eq	0x10077d354 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xbec>
10077d250:     	ldur	x8, [x29, #-0x90]
10077d254:     	ldp	x0, x20, [x21, #0x60]
10077d258:     	ldr	x19, [x21, #0x70]
10077d25c:     	ldur	q0, [x29, #-0xa0]
10077d260:     	str	q0, [x21, #0x60]
10077d264:     	str	x8, [x21, #0x70]
10077d268:     	cbz	x0, 0x10077d288 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xb20>
10077d26c:     	ldr	x8, [x0]
10077d270:     	subs	x8, x8, #0x1
10077d274:     	str	x8, [x0]
10077d278:     	b.ne	0x10077d288 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xb20>
10077d27c:     	ldr	x8, [x0, #0x8]
10077d280:     	ldr	x8, [x8, #0x30]
10077d284:     	blr	x8
10077d288:     	cbz	x20, 0x10077d2ac <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xb44>
10077d28c:     	ldr	x8, [x20]
10077d290:     	subs	x8, x8, #0x1
10077d294:     	str	x8, [x20]
10077d298:     	b.ne	0x10077d2ac <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xb44>
10077d29c:     	ldr	x8, [x20, #0x8]
10077d2a0:     	ldr	x8, [x8, #0x30]
10077d2a4:     	mov	x0, x20
10077d2a8:     	blr	x8
10077d2ac:     	mov	x25, #0x0               ; =0
10077d2b0:     	cbz	x19, 0x10077d2d4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xb6c>
10077d2b4:     	ldr	x8, [x19]
10077d2b8:     	subs	x8, x8, #0x1
10077d2bc:     	str	x8, [x19]
10077d2c0:     	b.ne	0x10077d2d4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xb6c>
10077d2c4:     	ldr	x8, [x19, #0x8]
10077d2c8:     	ldr	x8, [x8, #0x30]
10077d2cc:     	mov	x0, x19
10077d2d0:     	blr	x8
10077d2d4:     	ldur	x8, [x29, #-0x60]
10077d2d8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077d2dc:     	ldr	x9, [x9, #0x10]
10077d2e0:     	ldr	x9, [x9]
10077d2e4:     	cmp	x9, x8
10077d2e8:     	b.ne	0x10077df24 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x17bc>
10077d2ec:     	mov	x0, x25
10077d2f0:     	add	sp, sp, #0x1d0
10077d2f4:     	ldp	x29, x30, [sp, #0x50]
10077d2f8:     	ldp	x20, x19, [sp, #0x40]
10077d2fc:     	ldp	x22, x21, [sp, #0x30]
10077d300:     	ldp	x24, x23, [sp, #0x20]
10077d304:     	ldp	x26, x25, [sp, #0x10]
10077d308:     	ldp	x28, x27, [sp], #0x60
10077d30c:     	ret
10077d310:     	ldr	x8, [x26, #0x8]
10077d314:     	ldr	x8, [x8, #0x30]
10077d318:     	mov	x0, x26
10077d31c:     	blr	x8
10077d320:     	ldr	x8, [x19]
10077d324:     	subs	x8, x8, #0x1
10077d328:     	str	x8, [x19]
10077d32c:     	b.ne	0x10077d23c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xad4>
10077d330:     	ldr	x8, [x19, #0x8]
10077d334:     	ldr	x8, [x8, #0x30]
10077d338:     	mov	x0, x19
10077d33c:     	blr	x8
10077d340:     	ldr	x0, [sp, #0xc8]
10077d344:     	ldr	x8, [x0]
10077d348:     	subs	x8, x8, #0x1
10077d34c:     	str	x8, [x0]
10077d350:     	b.ne	0x10077d250 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xae8>
10077d354:     	ldr	x8, [x0, #0x8]
10077d358:     	ldr	x8, [x8, #0x30]
10077d35c:     	blr	x8
10077d360:     	b	0x10077d250 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xae8>
10077d364:     	ldr	x8, [x0, #0x8]
10077d368:     	ldr	x8, [x8, #0x30]
10077d36c:     	blr	x8
10077d370:     	ldr	x8, [x24]
10077d374:     	subs	x8, x8, #0x1
10077d378:     	str	x8, [x24]
10077d37c:     	b.ne	0x10077cfcc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x864>
10077d380:     	b	0x10077cfbc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x854>
10077d384:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077d388:     	ldr	x2, [x8, #0x6a0]
10077d38c:     	mov	w8, #0x41               ; =65
10077d390:     	str	w8, [x24, #0x28]
10077d394:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077d398:     	ldr	x8, [x8, #0x1e8]
10077d39c:     	ldr	x1, [x8]
10077d3a0:     	mov	x0, x22
10077d3a4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10077d3a8:     	stur	x0, [x29, #-0xa0]
10077d3ac:     	sub	x1, x29, #0xa0
10077d3b0:     	mov	x0, x22
10077d3b4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10077d3b8:     	mov	w1, #0x41               ; =65
10077d3bc:     	mov	x17, #0x0               ; =0
10077d3c0:     	mov	x16, #0x0               ; =0
10077d3c4:     	mov	x25, #0x0               ; =0
10077d3c8:     	mov	x27, #0x0               ; =0
10077d3cc:     	mov	x15, #0x0               ; =0
10077d3d0:     	mov	x13, #0x0               ; =0
10077d3d4:     	mov	x14, #0x0               ; =0
10077d3d8:     	mov	x12, #0x0               ; =0
10077d3dc:     	mov	x23, #0x0               ; =0
10077d3e0:     	mov	x9, #0x0                ; =0
10077d3e4:     	mov	x21, #0x0               ; =0
10077d3e8:     	ldp	x11, x28, [sp, #0xc8]
10077d3ec:     	b	0x10077cde8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x680>
10077d3f0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077d3f4:     	ldr	x0, [x8, #0x6a8]
10077d3f8:     	bl	0x10077fe04 <_MAKE_ITERATOR_INFALLIBLE>
10077d3fc:     	mov	x23, x0
10077d400:     	str	xzr, [sp, #0xe0]
10077d404:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077d408:     	ldr	x20, [x20, #0x388]
10077d40c:     	str	x0, [sp, #0x108]
10077d410:     	b	0x10077d424 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xcbc>
10077d414:     	ldr	x1, [x22, #0x90]
10077d418:     	str	x21, [sp, #0xe0]
10077d41c:     	ldr	x23, [sp, #0x108]
10077d420:     	cbnz	x1, 0x10077dbc0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1458>
10077d424:     	ldr	x8, [x23, #0x8]
10077d428:     	ldr	x8, [x8, #0xe0]
10077d42c:     	mov	x0, x23
10077d430:     	blr	x8
10077d434:     	cbz	x0, 0x10077d66c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xf04>
10077d438:     	mov	x21, x0
10077d43c:     	ldr	x0, [sp, #0xe0]
10077d440:     	cbz	x0, 0x10077d494 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xd2c>
10077d444:     	ldr	x8, [x0]
10077d448:     	subs	x8, x8, #0x1
10077d44c:     	str	x8, [x0]
10077d450:     	b.ne	0x10077d468 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xd00>
10077d454:     	ldr	x8, [x0, #0x8]
10077d458:     	ldr	x8, [x8, #0x30]
10077d45c:     	ldr	x0, [sp, #0xe0]
10077d460:     	blr	x8
10077d464:     	ldr	x0, [sp, #0xe0]
10077d468:     	ldr	x8, [x21]
10077d46c:     	add	x8, x8, #0x1
10077d470:     	str	x8, [x21]
10077d474:     	ldr	x8, [x0]
10077d478:     	subs	x8, x8, #0x1
10077d47c:     	str	x8, [x0]
10077d480:     	b.ne	0x10077d4a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xd38>
10077d484:     	ldr	x8, [x0, #0x8]
10077d488:     	ldr	x8, [x8, #0x30]
10077d48c:     	blr	x8
10077d490:     	b	0x10077d4a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xd38>
10077d494:     	ldr	x8, [x21]
10077d498:     	add	x8, x8, #0x1
10077d49c:     	str	x8, [x21]
10077d4a0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077d4a4:     	ldr	x2, [x8, #0x6b8]
10077d4a8:     	mov	x0, x22
10077d4ac:     	ldr	x1, [sp, #0xc8]
10077d4b0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077d4b4:     	cbz	x0, 0x10077d598 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xe30>
10077d4b8:     	mov	x23, x0
10077d4bc:     	mov	w8, #0x43               ; =67
10077d4c0:     	str	w8, [x24, #0x28]
10077d4c4:     	stp	x21, x20, [x29, #-0x80]
10077d4c8:     	sub	x2, x29, #0x80
10077d4cc:     	mov	x0, x22
10077d4d0:     	mov	x1, x23
10077d4d4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10077d4d8:     	ldr	x8, [x23]
10077d4dc:     	subs	x8, x8, #0x1
10077d4e0:     	str	x8, [x23]
10077d4e4:     	b.ne	0x10077d52c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xdc4>
10077d4e8:     	ldr	x8, [x23, #0x8]
10077d4ec:     	ldr	x8, [x8, #0x30]
10077d4f0:     	mov	x25, x20
10077d4f4:     	mov	x20, x27
10077d4f8:     	mov	x27, x28
10077d4fc:     	mov	x28, x19
10077d500:     	mov	x19, x26
10077d504:     	mov	x26, x0
10077d508:     	mov	x0, x23
10077d50c:     	blr	x8
10077d510:     	mov	x0, x26
10077d514:     	mov	x26, x19
10077d518:     	mov	x19, x28
10077d51c:     	mov	x28, x27
10077d520:     	mov	x27, x20
10077d524:     	mov	x20, x25
10077d528:     	adrp	x25, 0x102601000 <__MergedGlobals.99+0x290>
10077d52c:     	cbz	x0, 0x10077d598 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xe30>
10077d530:     	ldr	x8, [x0]
10077d534:     	subs	x8, x8, #0x1
10077d538:     	str	x8, [x0]
10077d53c:     	b.ne	0x10077d54c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xde4>
10077d540:     	ldr	x8, [x0, #0x8]
10077d544:     	ldr	x8, [x8, #0x30]
10077d548:     	blr	x8
10077d54c:     	ldr	x23, [x22, #0x10]
10077d550:     	ldr	x8, [x23, #0x28]
10077d554:     	add	x8, x8, #0x160
10077d558:     	ldar	w8, [x8]
10077d55c:     	cbnz	w8, 0x10077d56c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xe04>
10077d560:     	add	x8, x23, #0x78
10077d564:     	ldar	w8, [x8]
10077d568:     	cbz	w8, 0x10077d57c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xe14>
10077d56c:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10077d570:     	tbz	w0, #0x1f, 0x10077d57c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xe14>
10077d574:     	ldur	x8, [x22, #0x60]
10077d578:     	cbnz	x8, 0x10077dbd0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1468>
10077d57c:     	add	x8, x23, #0x68
10077d580:     	ldar	w8, [x8]
10077d584:     	cbz	w8, 0x10077d414 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xcac>
10077d588:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10077d58c:     	mov	x0, x22
10077d590:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10077d594:     	b	0x10077d414 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xcac>
10077d598:     	ldur	x8, [x22, #0x60]
10077d59c:     	stur	x8, [x29, #-0xa0]
10077d5a0:     	mov	w1, #0x43               ; =67
10077d5a4:     	ldp	x11, x28, [sp, #0xc8]
10077d5a8:     	ldr	x10, [sp, #0xf0]
10077d5ac:     	ldr	x23, [sp, #0x108]
10077d5b0:     	ldp	x8, x9, [x22, #0x68]
10077d5b4:     	stp	xzr, xzr, [x22, #0x68]
10077d5b8:     	stur	xzr, [x22, #0x60]
10077d5bc:     	stur	x9, [x29, #-0x70]
10077d5c0:     	stp	x8, xzr, [x29, #-0x98]
10077d5c4:     	ldur	q0, [x29, #-0xa0]
10077d5c8:     	stur	q0, [x29, #-0x80]
10077d5cc:     	stp	xzr, xzr, [x29, #-0xa0]
10077d5d0:     	ldr	x8, [x21]
10077d5d4:     	subs	x8, x8, #0x1
10077d5d8:     	str	x8, [x21]
10077d5dc:     	b.ne	0x10077d600 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xe98>
10077d5e0:     	ldr	x8, [x21, #0x8]
10077d5e4:     	ldr	x8, [x8, #0x30]
10077d5e8:     	mov	x0, x21
10077d5ec:     	mov	x22, x1
10077d5f0:     	blr	x8
10077d5f4:     	mov	x1, x22
10077d5f8:     	ldr	x11, [sp, #0xc8]
10077d5fc:     	ldr	x10, [sp, #0xf0]
10077d600:     	ldr	x8, [x23]
10077d604:     	subs	x8, x8, #0x1
10077d608:     	str	x8, [x23]
10077d60c:     	b.ne	0x10077d630 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xec8>
10077d610:     	ldr	x8, [x23, #0x8]
10077d614:     	ldr	x8, [x8, #0x30]
10077d618:     	mov	x0, x23
10077d61c:     	mov	x20, x1
10077d620:     	blr	x8
10077d624:     	mov	x1, x20
10077d628:     	ldr	x11, [sp, #0xc8]
10077d62c:     	ldr	x10, [sp, #0xf0]
10077d630:     	mov	x17, #0x0               ; =0
10077d634:     	mov	x16, #0x0               ; =0
10077d638:     	mov	x25, #0x0               ; =0
10077d63c:     	mov	x27, #0x0               ; =0
10077d640:     	mov	x15, #0x0               ; =0
10077d644:     	mov	x13, #0x0               ; =0
10077d648:     	mov	x14, #0x0               ; =0
10077d64c:     	mov	x12, #0x0               ; =0
10077d650:     	mov	x23, #0x0               ; =0
10077d654:     	mov	x9, #0x0                ; =0
10077d658:     	ldur	q0, [x29, #-0x80]
10077d65c:     	stur	q0, [x29, #-0xa0]
10077d660:     	ldur	x8, [x29, #-0x70]
10077d664:     	stur	x8, [x29, #-0x90]
10077d668:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077d66c:     	mov	x0, x22
10077d670:     	bl	0x10077a018 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10077d674:     	tbz	w0, #0x0, 0x10077d950 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x11e8>
10077d678:     	ldr	x9, [sp, #0xe0]
10077d67c:     	cbz	x9, 0x10077d6a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xf38>
10077d680:     	ldr	x8, [x9]
10077d684:     	subs	x8, x8, #0x1
10077d688:     	str	x8, [x9]
10077d68c:     	b.ne	0x10077d6a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xf38>
10077d690:     	ldr	x8, [x9, #0x8]
10077d694:     	ldr	x8, [x8, #0x30]
10077d698:     	ldr	x0, [sp, #0xe0]
10077d69c:     	blr	x8
10077d6a0:     	ldr	x8, [x23]
10077d6a4:     	subs	x8, x8, #0x1
10077d6a8:     	str	x8, [x23]
10077d6ac:     	b.ne	0x10077d6c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xf58>
10077d6b0:     	ldr	x8, [x23, #0x8]
10077d6b4:     	ldr	x8, [x8, #0x30]
10077d6b8:     	mov	x0, x23
10077d6bc:     	blr	x8
10077d6c0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077d6c4:     	ldr	x2, [x8, #0x6c0]
10077d6c8:     	mov	x0, x22
10077d6cc:     	ldr	x1, [sp, #0xc8]
10077d6d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077d6d4:     	cbz	x0, 0x10077d9fc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1294>
10077d6d8:     	mov	x20, x0
10077d6dc:     	mov	w8, #0x44               ; =68
10077d6e0:     	str	w8, [x24, #0x28]
10077d6e4:     	stur	x26, [x29, #-0x80]
10077d6e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077d6ec:     	ldr	x8, [x8, #0x3a0]
10077d6f0:     	stur	x8, [x29, #-0x78]
10077d6f4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077d6f8:     	ldr	x3, [x8, #0x6c8]
10077d6fc:     	sub	x2, x29, #0x80
10077d700:     	mov	x0, x22
10077d704:     	mov	x1, x20
10077d708:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
10077d70c:     	ldr	x8, [x20]
10077d710:     	subs	x8, x8, #0x1
10077d714:     	str	x8, [x20]
10077d718:     	b.ne	0x10077d734 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xfcc>
10077d71c:     	ldr	x8, [x20, #0x8]
10077d720:     	ldr	x8, [x8, #0x30]
10077d724:     	mov	x21, x0
10077d728:     	mov	x0, x20
10077d72c:     	blr	x8
10077d730:     	mov	x0, x21
10077d734:     	cbz	x0, 0x10077d9fc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1294>
10077d738:     	ldr	x8, [x0]
10077d73c:     	subs	x8, x8, #0x1
10077d740:     	str	x8, [x0]
10077d744:     	b.ne	0x10077d754 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xfec>
10077d748:     	ldr	x8, [x0, #0x8]
10077d74c:     	ldr	x8, [x8, #0x30]
10077d750:     	blr	x8
10077d754:     	ldr	x2, [x25, #0x680]
10077d758:     	mov	x0, x22
10077d75c:     	ldr	x1, [sp, #0xc8]
10077d760:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077d764:     	cbz	x0, 0x10077dae8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1380>
10077d768:     	mov	x20, x0
10077d76c:     	mov	w8, #0x45               ; =69
10077d770:     	str	w8, [x24, #0x28]
10077d774:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077d778:     	ldr	x2, [x8, #0x6d0]
10077d77c:     	mov	x0, x22
10077d780:     	mov	x1, x20
10077d784:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10077d788:     	ldr	x8, [x20]
10077d78c:     	subs	x8, x8, #0x1
10077d790:     	str	x8, [x20]
10077d794:     	b.ne	0x10077d7b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1048>
10077d798:     	ldr	x8, [x20, #0x8]
10077d79c:     	ldr	x8, [x8, #0x30]
10077d7a0:     	mov	x21, x0
10077d7a4:     	mov	x0, x20
10077d7a8:     	blr	x8
10077d7ac:     	mov	x0, x21
10077d7b0:     	cbz	x0, 0x10077dae8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1380>
10077d7b4:     	ldr	x8, [x0]
10077d7b8:     	subs	x8, x8, #0x1
10077d7bc:     	str	x8, [x0]
10077d7c0:     	b.ne	0x10077d7d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1068>
10077d7c4:     	ldr	x8, [x0, #0x8]
10077d7c8:     	ldr	x8, [x8, #0x30]
10077d7cc:     	blr	x8
10077d7d0:     	ldr	x2, [x25, #0x680]
10077d7d4:     	mov	x0, x22
10077d7d8:     	ldr	x1, [sp, #0xc8]
10077d7dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077d7e0:     	cbz	x0, 0x10077db30 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x13c8>
10077d7e4:     	mov	x21, x0
10077d7e8:     	mov	w8, #0x46               ; =70
10077d7ec:     	str	w8, [x24, #0x28]
10077d7f0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077d7f4:     	ldr	x2, [x8, #0x6d8]
10077d7f8:     	mov	x0, x22
10077d7fc:     	mov	x1, x21
10077d800:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10077d804:     	mov	x20, x0
10077d808:     	ldr	x8, [x21]
10077d80c:     	subs	x8, x8, #0x1
10077d810:     	str	x8, [x21]
10077d814:     	b.ne	0x10077d828 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x10c0>
10077d818:     	ldr	x8, [x21, #0x8]
10077d81c:     	ldr	x8, [x8, #0x30]
10077d820:     	mov	x0, x21
10077d824:     	blr	x8
10077d828:     	cbz	x20, 0x10077db74 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x140c>
10077d82c:     	ldr	x8, [x20]
10077d830:     	subs	x8, x8, #0x1
10077d834:     	str	x8, [x20]
10077d838:     	b.ne	0x10077d84c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x10e4>
10077d83c:     	ldr	x8, [x20, #0x8]
10077d840:     	ldr	x8, [x8, #0x30]
10077d844:     	mov	x0, x20
10077d848:     	blr	x8
10077d84c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077d850:     	ldr	x2, [x8, #0x680]
10077d854:     	ldr	x0, [sp, #0x118]
10077d858:     	ldr	x1, [sp, #0xc8]
10077d85c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077d860:     	cbz	x0, 0x10077dc7c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1514>
10077d864:     	mov	x21, x0
10077d868:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077d86c:     	ldr	x23, [x8, #0x6e0]
10077d870:     	ldr	x22, [sp, #0x118]
10077d874:     	mov	x0, x22
10077d878:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10077d87c:     	mov	x20, x0
10077d880:     	mov	w8, #0x47               ; =71
10077d884:     	str	w8, [x24, #0x28]
10077d888:     	stp	x23, x0, [x29, #-0x80]
10077d88c:     	sub	x2, x29, #0x80
10077d890:     	mov	x0, x22
10077d894:     	mov	x1, x21
10077d898:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10077d89c:     	str	x0, [sp, #0xb8]
10077d8a0:     	ldr	x8, [x21]
10077d8a4:     	subs	x8, x8, #0x1
10077d8a8:     	str	x8, [x21]
10077d8ac:     	b.eq	0x10077dc44 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x14dc>
10077d8b0:     	ldr	x8, [x20]
10077d8b4:     	subs	x8, x8, #0x1
10077d8b8:     	str	x8, [x20]
10077d8bc:     	b.eq	0x10077dc64 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x14fc>
10077d8c0:     	ldr	x8, [sp, #0xb8]
10077d8c4:     	cbz	x8, 0x10077dc7c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1514>
10077d8c8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077d8cc:     	ldr	x1, [x1, #0x98]
10077d8d0:     	ldr	x0, [sp, #0xb8]
10077d8d4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10077d8d8:     	cmn	w0, #0x1
10077d8dc:     	b.eq	0x10077d908 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x11a0>
10077d8e0:     	cmp	w0, #0x0
10077d8e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077d8e8:     	ldr	x8, [x8, #0x3a0]
10077d8ec:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077d8f0:     	ldr	x9, [x9, #0x380]
10077d8f4:     	csel	x0, x9, x8, eq
10077d8f8:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
10077d8fc:     	cbz	w0, 0x10077dcd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x156c>
10077d900:     	cmn	w0, #0x1
10077d904:     	b.ne	0x10077dd38 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x15d0>
10077d908:     	mov	x17, #0x0               ; =0
10077d90c:     	mov	x16, #0x0               ; =0
10077d910:     	mov	x25, #0x0               ; =0
10077d914:     	mov	x27, #0x0               ; =0
10077d918:     	mov	x15, #0x0               ; =0
10077d91c:     	mov	x13, #0x0               ; =0
10077d920:     	mov	x14, #0x0               ; =0
10077d924:     	mov	x12, #0x0               ; =0
10077d928:     	mov	x23, #0x0               ; =0
10077d92c:     	ldr	x9, [sp, #0x118]
10077d930:     	ldr	q0, [x9, #0x60]
10077d934:     	stur	q0, [x29, #-0xa0]
10077d938:     	ldr	x8, [x9, #0x70]
10077d93c:     	stur	x8, [x29, #-0x90]
10077d940:     	stp	xzr, xzr, [x9, #0x68]
10077d944:     	stur	xzr, [x9, #0x60]
10077d948:     	mov	w1, #0x48               ; =72
10077d94c:     	b	0x10077df10 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x17a8>
10077d950:     	ldr	q0, [x22, #0x60]
10077d954:     	stur	q0, [x29, #-0xa0]
10077d958:     	ldr	x8, [x22, #0x70]
10077d95c:     	stp	xzr, xzr, [x22, #0x68]
10077d960:     	stur	xzr, [x22, #0x60]
10077d964:     	stur	x8, [x29, #-0x70]
10077d968:     	ldur	q0, [x29, #-0xa0]
10077d96c:     	stur	q0, [x29, #-0x80]
10077d970:     	stp	xzr, xzr, [x29, #-0x98]
10077d974:     	stur	xzr, [x29, #-0xa0]
10077d978:     	mov	w1, #0x42               ; =66
10077d97c:     	ldr	x21, [sp, #0xe0]
10077d980:     	cbz	x21, 0x10077dae0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1378>
10077d984:     	ldp	x11, x28, [sp, #0xc8]
10077d988:     	ldr	x10, [sp, #0xf0]
10077d98c:     	ldr	x8, [x21]
10077d990:     	subs	x8, x8, #0x1
10077d994:     	str	x8, [x21]
10077d998:     	b.ne	0x10077d600 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xe98>
10077d99c:     	b	0x10077d5e0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xe78>
10077d9a0:     	mov	x28, x25
10077d9a4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077d9a8:     	ldr	x2, [x8, #0x640]
10077d9ac:     	sub	x1, x29, #0xa0
10077d9b0:     	mov	x0, x22
10077d9b4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10077d9b8:     	str	xzr, [sp, #0xd8]
10077d9bc:     	mov	x17, #0x0               ; =0
10077d9c0:     	mov	x16, #0x0               ; =0
10077d9c4:     	mov	x25, #0x0               ; =0
10077d9c8:     	mov	x27, #0x0               ; =0
10077d9cc:     	mov	x15, #0x0               ; =0
10077d9d0:     	mov	x13, #0x0               ; =0
10077d9d4:     	mov	x14, #0x0               ; =0
10077d9d8:     	mov	x12, #0x0               ; =0
10077d9dc:     	mov	x23, #0x0               ; =0
10077d9e0:     	mov	x9, #0x0                ; =0
10077d9e4:     	mov	x21, #0x0               ; =0
10077d9e8:     	mov	x11, #0x0               ; =0
10077d9ec:     	mov	x10, #0x0               ; =0
10077d9f0:     	str	xzr, [sp, #0x110]
10077d9f4:     	mov	w1, #0x3a               ; =58
10077d9f8:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077d9fc:     	mov	x17, #0x0               ; =0
10077da00:     	mov	x16, #0x0               ; =0
10077da04:     	mov	x25, #0x0               ; =0
10077da08:     	mov	x27, #0x0               ; =0
10077da0c:     	mov	x15, #0x0               ; =0
10077da10:     	mov	x13, #0x0               ; =0
10077da14:     	mov	x14, #0x0               ; =0
10077da18:     	mov	x12, #0x0               ; =0
10077da1c:     	mov	x23, #0x0               ; =0
10077da20:     	mov	x9, #0x0                ; =0
10077da24:     	ldr	q0, [x22, #0x60]
10077da28:     	stur	q0, [x29, #-0xa0]
10077da2c:     	ldr	x8, [x22, #0x70]
10077da30:     	stur	x8, [x29, #-0x90]
10077da34:     	stp	xzr, xzr, [x22, #0x68]
10077da38:     	stur	xzr, [x22, #0x60]
10077da3c:     	mov	w1, #0x44               ; =68
10077da40:     	b	0x10077dcc4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x155c>
10077da44:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077da48:     	ldr	x1, [x8, #0x670]
10077da4c:     	bl	0x100777884 <_GET_STRING_DICT_VALUE>
10077da50:     	mov	x1, x0
10077da54:     	b	0x10077da80 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1318>
10077da58:     	adrp	x23, 0x102601000 <__MergedGlobals.99+0x290>
10077da5c:     	add	x23, x23, #0x4b0
10077da60:     	ldr	x1, [x23, #0x1c0]
10077da64:     	ldr	x2, [x1, #0x18]
10077da68:     	mov	x0, x20
10077da6c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10077da70:     	str	x0, [x23]
10077da74:     	tbnz	x0, #0x3f, 0x10077da84 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x131c>
10077da78:     	add	x8, x21, x0, lsl #4
10077da7c:     	ldr	x1, [x8, #0x8]
10077da80:     	cbnz	x1, 0x10077c9c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x260>
10077da84:     	sub	x1, x29, #0xa0
10077da88:     	sub	x2, x29, #0x80
10077da8c:     	mov	x0, x22
10077da90:     	bl	0x10249bcdc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config.cold.1>
10077da94:     	tbz	w0, #0x0, 0x10077dad8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1370>
10077da98:     	mov	x28, x25
10077da9c:     	mov	x17, #0x0               ; =0
10077daa0:     	mov	x16, #0x0               ; =0
10077daa4:     	mov	x25, #0x0               ; =0
10077daa8:     	mov	x27, #0x0               ; =0
10077daac:     	mov	x15, #0x0               ; =0
10077dab0:     	mov	x13, #0x0               ; =0
10077dab4:     	mov	x14, #0x0               ; =0
10077dab8:     	mov	x12, #0x0               ; =0
10077dabc:     	mov	x23, #0x0               ; =0
10077dac0:     	mov	x9, #0x0                ; =0
10077dac4:     	mov	x21, #0x0               ; =0
10077dac8:     	mov	x11, #0x0               ; =0
10077dacc:     	mov	x10, #0x0               ; =0
10077dad0:     	str	xzr, [sp, #0x110]
10077dad4:     	b	0x10077cb1c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3b4>
10077dad8:     	ldur	x1, [x29, #-0x80]
10077dadc:     	b	0x10077c9c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x260>
10077dae0:     	ldp	x11, x28, [sp, #0xc8]
10077dae4:     	b	0x10077d5fc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xe94>
10077dae8:     	mov	x17, #0x0               ; =0
10077daec:     	mov	x16, #0x0               ; =0
10077daf0:     	mov	x25, #0x0               ; =0
10077daf4:     	mov	x27, #0x0               ; =0
10077daf8:     	mov	x15, #0x0               ; =0
10077dafc:     	mov	x13, #0x0               ; =0
10077db00:     	mov	x14, #0x0               ; =0
10077db04:     	mov	x12, #0x0               ; =0
10077db08:     	mov	x23, #0x0               ; =0
10077db0c:     	mov	x9, #0x0                ; =0
10077db10:     	ldr	q0, [x22, #0x60]
10077db14:     	stur	q0, [x29, #-0xa0]
10077db18:     	ldr	x8, [x22, #0x70]
10077db1c:     	stur	x8, [x29, #-0x90]
10077db20:     	stp	xzr, xzr, [x22, #0x68]
10077db24:     	stur	xzr, [x22, #0x60]
10077db28:     	mov	w1, #0x45               ; =69
10077db2c:     	b	0x10077dcc4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x155c>
10077db30:     	mov	x17, #0x0               ; =0
10077db34:     	mov	x16, #0x0               ; =0
10077db38:     	mov	x25, #0x0               ; =0
10077db3c:     	mov	x27, #0x0               ; =0
10077db40:     	mov	x15, #0x0               ; =0
10077db44:     	mov	x13, #0x0               ; =0
10077db48:     	mov	x14, #0x0               ; =0
10077db4c:     	mov	x12, #0x0               ; =0
10077db50:     	mov	x23, #0x0               ; =0
10077db54:     	mov	x9, #0x0                ; =0
10077db58:     	ldr	q0, [x22, #0x60]
10077db5c:     	stur	q0, [x29, #-0xa0]
10077db60:     	ldr	x8, [x22, #0x70]
10077db64:     	stur	x8, [x29, #-0x90]
10077db68:     	stp	xzr, xzr, [x22, #0x68]
10077db6c:     	stur	xzr, [x22, #0x60]
10077db70:     	b	0x10077dbb8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1450>
10077db74:     	mov	x17, #0x0               ; =0
10077db78:     	mov	x16, #0x0               ; =0
10077db7c:     	mov	x25, #0x0               ; =0
10077db80:     	mov	x27, #0x0               ; =0
10077db84:     	mov	x15, #0x0               ; =0
10077db88:     	mov	x13, #0x0               ; =0
10077db8c:     	mov	x14, #0x0               ; =0
10077db90:     	mov	x12, #0x0               ; =0
10077db94:     	mov	x23, #0x0               ; =0
10077db98:     	mov	x9, #0x0                ; =0
10077db9c:     	ldr	x10, [sp, #0x118]
10077dba0:     	ldr	q0, [x10, #0x60]
10077dba4:     	stur	q0, [x29, #-0xa0]
10077dba8:     	ldr	x8, [x10, #0x70]
10077dbac:     	stur	x8, [x29, #-0x90]
10077dbb0:     	stp	xzr, xzr, [x10, #0x68]
10077dbb4:     	stur	xzr, [x10, #0x60]
10077dbb8:     	mov	w1, #0x46               ; =70
10077dbbc:     	b	0x10077dcc4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x155c>
10077dbc0:     	str	xzr, [x22, #0x90]
10077dbc4:     	mov	x0, x22
10077dbc8:     	bl	0x10077a4e4 <_SET_CURRENT_EXCEPTION_TYPE0>
10077dbcc:     	ldr	x8, [x22, #0x60]
10077dbd0:     	stur	x8, [x29, #-0xa0]
10077dbd4:     	mov	w1, #0x42               ; =66
10077dbd8:     	b	0x10077d5a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xe3c>
10077dbdc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077dbe0:     	ldr	x2, [x8, #0x698]
10077dbe4:     	sub	x1, x29, #0xa0
10077dbe8:     	mov	x0, x22
10077dbec:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10077dbf0:     	ldr	x8, [x20]
10077dbf4:     	subs	x8, x8, #0x1
10077dbf8:     	str	x8, [x20]
10077dbfc:     	b.ne	0x10077dc10 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x14a8>
10077dc00:     	ldr	x8, [x20, #0x8]
10077dc04:     	ldr	x8, [x8, #0x30]
10077dc08:     	mov	x0, x20
10077dc0c:     	blr	x8
10077dc10:     	mov	x17, #0x0               ; =0
10077dc14:     	mov	x16, #0x0               ; =0
10077dc18:     	mov	x25, #0x0               ; =0
10077dc1c:     	mov	x27, #0x0               ; =0
10077dc20:     	mov	x15, #0x0               ; =0
10077dc24:     	mov	x13, #0x0               ; =0
10077dc28:     	mov	x14, #0x0               ; =0
10077dc2c:     	mov	x12, #0x0               ; =0
10077dc30:     	mov	x23, #0x0               ; =0
10077dc34:     	mov	x9, #0x0                ; =0
10077dc38:     	mov	x21, #0x0               ; =0
10077dc3c:     	mov	x11, #0x0               ; =0
10077dc40:     	b	0x10077cde0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x678>
10077dc44:     	ldr	x8, [x21, #0x8]
10077dc48:     	ldr	x8, [x8, #0x30]
10077dc4c:     	mov	x0, x21
10077dc50:     	blr	x8
10077dc54:     	ldr	x8, [x20]
10077dc58:     	subs	x8, x8, #0x1
10077dc5c:     	str	x8, [x20]
10077dc60:     	b.ne	0x10077d8c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1158>
10077dc64:     	ldr	x8, [x20, #0x8]
10077dc68:     	ldr	x8, [x8, #0x30]
10077dc6c:     	mov	x0, x20
10077dc70:     	blr	x8
10077dc74:     	ldr	x8, [sp, #0xb8]
10077dc78:     	cbnz	x8, 0x10077d8c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1160>
10077dc7c:     	mov	x17, #0x0               ; =0
10077dc80:     	mov	x16, #0x0               ; =0
10077dc84:     	mov	x25, #0x0               ; =0
10077dc88:     	mov	x27, #0x0               ; =0
10077dc8c:     	mov	x15, #0x0               ; =0
10077dc90:     	mov	x13, #0x0               ; =0
10077dc94:     	mov	x14, #0x0               ; =0
10077dc98:     	mov	x12, #0x0               ; =0
10077dc9c:     	mov	x23, #0x0               ; =0
10077dca0:     	mov	x9, #0x0                ; =0
10077dca4:     	ldr	x10, [sp, #0x118]
10077dca8:     	ldr	q0, [x10, #0x60]
10077dcac:     	stur	q0, [x29, #-0xa0]
10077dcb0:     	ldr	x8, [x10, #0x70]
10077dcb4:     	stur	x8, [x29, #-0x90]
10077dcb8:     	stp	xzr, xzr, [x10, #0x68]
10077dcbc:     	stur	xzr, [x10, #0x60]
10077dcc0:     	mov	w1, #0x47               ; =71
10077dcc4:     	ldp	x11, x28, [sp, #0xc8]
10077dcc8:     	ldr	x10, [sp, #0xf0]
10077dccc:     	ldr	x21, [sp, #0xe0]
10077dcd0:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077dcd4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077dcd8:     	ldr	x2, [x8, #0x6e8]
10077dcdc:     	mov	w8, #0x49               ; =73
10077dce0:     	str	w8, [x24, #0x28]
10077dce4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077dce8:     	ldr	x8, [x8, #0x1e8]
10077dcec:     	ldr	x1, [x8]
10077dcf0:     	ldr	x20, [sp, #0x118]
10077dcf4:     	mov	x0, x20
10077dcf8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10077dcfc:     	stur	x0, [x29, #-0xa0]
10077dd00:     	sub	x1, x29, #0xa0
10077dd04:     	mov	x0, x20
10077dd08:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10077dd0c:     	mov	w1, #0x49               ; =73
10077dd10:     	mov	x17, #0x0               ; =0
10077dd14:     	mov	x16, #0x0               ; =0
10077dd18:     	mov	x25, #0x0               ; =0
10077dd1c:     	mov	x27, #0x0               ; =0
10077dd20:     	mov	x15, #0x0               ; =0
10077dd24:     	mov	x13, #0x0               ; =0
10077dd28:     	mov	x14, #0x0               ; =0
10077dd2c:     	mov	x12, #0x0               ; =0
10077dd30:     	mov	x23, #0x0               ; =0
10077dd34:     	b	0x10077df10 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x17a8>
10077dd38:     	ldr	x0, [sp, #0x118]
10077dd3c:     	ldr	x1, [sp, #0xb8]
10077dd40:     	bl	0x102412794 <_MAKE_LIST>
10077dd44:     	cbz	x0, 0x10077decc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1764>
10077dd48:     	mov	x21, x0
10077dd4c:     	bl	0x10077fe04 <_MAKE_ITERATOR_INFALLIBLE>
10077dd50:     	mov	x20, x0
10077dd54:     	ldr	x8, [x21]
10077dd58:     	subs	x8, x8, #0x1
10077dd5c:     	str	x8, [x21]
10077dd60:     	b.ne	0x10077dd74 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x160c>
10077dd64:     	ldr	x8, [x21, #0x8]
10077dd68:     	ldr	x8, [x8, #0x30]
10077dd6c:     	mov	x0, x21
10077dd70:     	blr	x8
10077dd74:     	mov	x23, #0x0               ; =0
10077dd78:     	mov	w22, #0x4b              ; =75
10077dd7c:     	b	0x10077dda8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1640>
10077dd80:     	ldr	x0, [sp, #0xb8]
10077dd84:     	mov	x1, x21
10077dd88:     	bl	0x102592c40 <dyld_stub_binder+0x102592c40>
10077dd8c:     	cmn	w0, #0x1
10077dd90:     	b.eq	0x10077e0f0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1988>
10077dd94:     	ldr	x0, [sp, #0x118]
10077dd98:     	bl	0x10077a254 <_CONSIDER_THREADING>
10077dd9c:     	mov	x23, x21
10077dda0:     	str	x21, [sp, #0xe0]
10077dda4:     	tbz	w0, #0x0, 0x10077e0a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1938>
10077dda8:     	ldr	x8, [x20, #0x8]
10077ddac:     	ldr	x8, [x8, #0xe0]
10077ddb0:     	mov	x0, x20
10077ddb4:     	blr	x8
10077ddb8:     	cbz	x0, 0x10077df28 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x17c0>
10077ddbc:     	mov	x21, x0
10077ddc0:     	cbz	x23, 0x10077dde4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x167c>
10077ddc4:     	ldr	x8, [x23]
10077ddc8:     	subs	x8, x8, #0x1
10077ddcc:     	str	x8, [x23]
10077ddd0:     	b.ne	0x10077dde4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x167c>
10077ddd4:     	ldr	x8, [x23, #0x8]
10077ddd8:     	ldr	x8, [x8, #0x30]
10077dddc:     	mov	x0, x23
10077dde0:     	blr	x8
10077dde4:     	ldr	x8, [x21]
10077dde8:     	add	x8, x8, #0x1
10077ddec:     	str	x8, [x21]
10077ddf0:     	ldr	x8, [sp, #0xe0]
10077ddf4:     	cbz	x8, 0x10077de1c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x16b4>
10077ddf8:     	ldr	x9, [sp, #0xe0]
10077ddfc:     	ldr	x8, [x9]
10077de00:     	subs	x8, x8, #0x1
10077de04:     	str	x8, [x9]
10077de08:     	b.ne	0x10077de1c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x16b4>
10077de0c:     	ldr	x0, [sp, #0xe0]
10077de10:     	ldr	x8, [x0, #0x8]
10077de14:     	ldr	x8, [x8, #0x30]
10077de18:     	blr	x8
10077de1c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10077de20:     	add	x8, x8, #0xf78
10077de24:     	ldr	x2, [x8, #0x1b8]
10077de28:     	ldr	x0, [sp, #0x118]
10077de2c:     	mov	x1, x21
10077de30:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077de34:     	cbz	x0, 0x10077deb8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1750>
10077de38:     	mov	x25, x0
10077de3c:     	str	w22, [x24, #0x28]
10077de40:     	ldr	x0, [sp, #0x118]
10077de44:     	mov	x1, x25
10077de48:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10077de4c:     	mov	x23, x0
10077de50:     	ldr	x8, [x25]
10077de54:     	subs	x8, x8, #0x1
10077de58:     	str	x8, [x25]
10077de5c:     	b.ne	0x10077de70 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1708>
10077de60:     	ldr	x8, [x25, #0x8]
10077de64:     	ldr	x8, [x8, #0x30]
10077de68:     	mov	x0, x25
10077de6c:     	blr	x8
10077de70:     	cbz	x23, 0x10077deb8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1750>
10077de74:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077de78:     	ldr	x1, [x8, #0x6f0]
10077de7c:     	mov	x0, x23
10077de80:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10077de84:     	mov	x25, x0
10077de88:     	ldr	x8, [x23]
10077de8c:     	subs	x8, x8, #0x1
10077de90:     	str	x8, [x23]
10077de94:     	b.ne	0x10077dea8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1740>
10077de98:     	ldr	x8, [x23, #0x8]
10077de9c:     	ldr	x8, [x8, #0x30]
10077dea0:     	mov	x0, x23
10077dea4:     	blr	x8
10077dea8:     	cmp	w25, #0x1
10077deac:     	b.eq	0x10077dd80 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1618>
10077deb0:     	cmn	w25, #0x1
10077deb4:     	b.ne	0x10077dd94 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x162c>
10077deb8:     	ldr	x8, [sp, #0x118]
10077debc:     	ldur	x8, [x8, #0x60]
10077dec0:     	stur	x8, [x29, #-0xa0]
10077dec4:     	mov	w22, #0x4b              ; =75
10077dec8:     	b	0x10077e100 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1998>
10077decc:     	mov	x17, #0x0               ; =0
10077ded0:     	mov	x16, #0x0               ; =0
10077ded4:     	mov	x25, #0x0               ; =0
10077ded8:     	mov	x27, #0x0               ; =0
10077dedc:     	mov	x15, #0x0               ; =0
10077dee0:     	mov	x13, #0x0               ; =0
10077dee4:     	mov	x14, #0x0               ; =0
10077dee8:     	mov	x12, #0x0               ; =0
10077deec:     	mov	x23, #0x0               ; =0
10077def0:     	ldr	x9, [sp, #0x118]
10077def4:     	ldr	q0, [x9, #0x60]
10077def8:     	stur	q0, [x29, #-0xa0]
10077defc:     	ldr	x8, [x9, #0x70]
10077df00:     	stur	x8, [x29, #-0x90]
10077df04:     	stp	xzr, xzr, [x9, #0x68]
10077df08:     	stur	xzr, [x9, #0x60]
10077df0c:     	mov	w1, #0x4a               ; =74
10077df10:     	ldp	x11, x28, [sp, #0xc8]
10077df14:     	ldr	x10, [sp, #0xf0]
10077df18:     	ldr	x21, [sp, #0xe0]
10077df1c:     	ldr	x9, [sp, #0xb8]
10077df20:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077df24:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10077df28:     	ldr	x0, [sp, #0x118]
10077df2c:     	bl	0x10077a018 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10077df30:     	tbz	w0, #0x0, 0x10077e0b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x194c>
10077df34:     	cbz	x23, 0x10077df58 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x17f0>
10077df38:     	ldr	x8, [x23]
10077df3c:     	subs	x8, x8, #0x1
10077df40:     	str	x8, [x23]
10077df44:     	b.ne	0x10077df58 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x17f0>
10077df48:     	ldr	x8, [x23, #0x8]
10077df4c:     	ldr	x8, [x8, #0x30]
10077df50:     	mov	x0, x23
10077df54:     	blr	x8
10077df58:     	ldr	x8, [x20]
10077df5c:     	subs	x8, x8, #0x1
10077df60:     	str	x8, [x20]
10077df64:     	b.ne	0x10077df78 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1810>
10077df68:     	ldr	x8, [x20, #0x8]
10077df6c:     	ldr	x8, [x8, #0x30]
10077df70:     	mov	x0, x20
10077df74:     	blr	x8
10077df78:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077df7c:     	ldr	x21, [x8, #0x700]
10077df80:     	ldr	x22, [sp, #0x118]
10077df84:     	mov	x0, x22
10077df88:     	mov	w1, #0x2                ; =2
10077df8c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10077df90:     	mov	x20, x0
10077df94:     	ldr	x8, [x21]
10077df98:     	add	x8, x8, #0x1
10077df9c:     	str	x8, [x21]
10077dfa0:     	str	x21, [x0, #0x18]
10077dfa4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10077dfa8:     	add	x8, x8, #0xf78
10077dfac:     	ldr	x2, [x8, #0x48]
10077dfb0:     	mov	x0, x22
10077dfb4:     	mov	x1, x19
10077dfb8:     	bl	0x10241882c <_BUILTIN_FORMAT>
10077dfbc:     	cbz	x0, 0x10077e1b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1a50>
10077dfc0:     	str	x0, [x20, #0x20]
10077dfc4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10077dfc8:     	add	x8, x8, #0xf78
10077dfcc:     	ldr	x0, [x8, #0x48]
10077dfd0:     	mov	x1, x20
10077dfd4:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
10077dfd8:     	mov	x21, x0
10077dfdc:     	ldr	x8, [x20]
10077dfe0:     	subs	x8, x8, #0x1
10077dfe4:     	str	x8, [x20]
10077dfe8:     	b.ne	0x10077dffc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1894>
10077dfec:     	ldr	x8, [x20, #0x8]
10077dff0:     	ldr	x8, [x8, #0x30]
10077dff4:     	mov	x0, x20
10077dff8:     	blr	x8
10077dffc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077e000:     	ldr	x2, [x8, #0x708]
10077e004:     	ldr	x0, [sp, #0x118]
10077e008:     	ldr	x1, [sp, #0xb8]
10077e00c:     	mov	x3, x21
10077e010:     	bl	0x10077fee8 <_SET_SUBSCRIPT>
10077e014:     	mov	x20, x0
10077e018:     	ldr	x8, [x21]
10077e01c:     	subs	x8, x8, #0x1
10077e020:     	str	x8, [x21]
10077e024:     	b.ne	0x10077e038 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x18d0>
10077e028:     	ldr	x8, [x21, #0x8]
10077e02c:     	ldr	x8, [x8, #0x30]
10077e030:     	mov	x0, x21
10077e034:     	blr	x8
10077e038:     	tbz	w20, #0x0, 0x10077e21c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1ab4>
10077e03c:     	ldr	x0, [sp, #0xd8]
10077e040:     	ldr	x1, [sp, #0x110]
10077e044:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
10077e048:     	cmp	w0, #0x1
10077e04c:     	b.eq	0x10077e264 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1afc>
10077e050:     	cmn	w0, #0x1
10077e054:     	b.ne	0x10077e30c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1ba4>
10077e058:     	mov	x17, #0x0               ; =0
10077e05c:     	mov	x16, #0x0               ; =0
10077e060:     	mov	x25, #0x0               ; =0
10077e064:     	mov	x27, #0x0               ; =0
10077e068:     	mov	x15, #0x0               ; =0
10077e06c:     	mov	x13, #0x0               ; =0
10077e070:     	mov	x14, #0x0               ; =0
10077e074:     	mov	x12, #0x0               ; =0
10077e078:     	mov	x23, #0x0               ; =0
10077e07c:     	ldr	x9, [sp, #0x118]
10077e080:     	ldr	q0, [x9, #0x60]
10077e084:     	stur	q0, [x29, #-0xa0]
10077e088:     	ldr	x8, [x9, #0x70]
10077e08c:     	stur	x8, [x29, #-0x90]
10077e090:     	stp	xzr, xzr, [x9, #0x68]
10077e094:     	stur	xzr, [x9, #0x60]
10077e098:     	mov	w1, #0x4e               ; =78
10077e09c:     	b	0x10077df10 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x17a8>
10077e0a0:     	ldr	x8, [sp, #0x118]
10077e0a4:     	ldur	x8, [x8, #0x60]
10077e0a8:     	stur	x8, [x29, #-0xa0]
10077e0ac:     	mov	w22, #0x4a              ; =74
10077e0b0:     	b	0x10077e100 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1998>
10077e0b4:     	ldr	x9, [sp, #0x118]
10077e0b8:     	ldr	q0, [x9, #0x60]
10077e0bc:     	stur	q0, [x29, #-0xa0]
10077e0c0:     	ldr	x8, [x9, #0x70]
10077e0c4:     	stp	xzr, xzr, [x9, #0x68]
10077e0c8:     	stur	xzr, [x9, #0x60]
10077e0cc:     	stur	x8, [x29, #-0x70]
10077e0d0:     	ldur	q0, [x29, #-0xa0]
10077e0d4:     	stur	q0, [x29, #-0x80]
10077e0d8:     	stp	xzr, xzr, [x29, #-0x98]
10077e0dc:     	stur	xzr, [x29, #-0xa0]
10077e0e0:     	mov	w22, #0x4a              ; =74
10077e0e4:     	ldr	x21, [sp, #0xe0]
10077e0e8:     	cbnz	x23, 0x10077e128 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x19c0>
10077e0ec:     	b	0x10077e14c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x19e4>
10077e0f0:     	ldr	x8, [sp, #0x118]
10077e0f4:     	ldur	x8, [x8, #0x60]
10077e0f8:     	stur	x8, [x29, #-0xa0]
10077e0fc:     	mov	w22, #0x4c              ; =76
10077e100:     	ldr	x10, [sp, #0x118]
10077e104:     	ldp	x8, x9, [x10, #0x68]
10077e108:     	stp	xzr, xzr, [x10, #0x68]
10077e10c:     	stur	xzr, [x10, #0x60]
10077e110:     	stur	x9, [x29, #-0x70]
10077e114:     	stp	x8, xzr, [x29, #-0x98]
10077e118:     	ldur	q0, [x29, #-0xa0]
10077e11c:     	stur	q0, [x29, #-0x80]
10077e120:     	stp	xzr, xzr, [x29, #-0xa0]
10077e124:     	mov	x23, x21
10077e128:     	ldr	x8, [x23]
10077e12c:     	subs	x8, x8, #0x1
10077e130:     	str	x8, [x23]
10077e134:     	b.ne	0x10077e148 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x19e0>
10077e138:     	ldr	x8, [x23, #0x8]
10077e13c:     	ldr	x8, [x8, #0x30]
10077e140:     	mov	x0, x23
10077e144:     	blr	x8
10077e148:     	str	x21, [sp, #0xe0]
10077e14c:     	ldr	x8, [x20]
10077e150:     	subs	x8, x8, #0x1
10077e154:     	str	x8, [x20]
10077e158:     	b.ne	0x10077e16c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1a04>
10077e15c:     	ldr	x8, [x20, #0x8]
10077e160:     	ldr	x8, [x8, #0x30]
10077e164:     	mov	x0, x20
10077e168:     	blr	x8
10077e16c:     	mov	x17, #0x0               ; =0
10077e170:     	mov	x16, #0x0               ; =0
10077e174:     	mov	x25, #0x0               ; =0
10077e178:     	mov	x27, #0x0               ; =0
10077e17c:     	mov	x15, #0x0               ; =0
10077e180:     	mov	x13, #0x0               ; =0
10077e184:     	mov	x14, #0x0               ; =0
10077e188:     	mov	x12, #0x0               ; =0
10077e18c:     	mov	x23, #0x0               ; =0
10077e190:     	ldur	q0, [x29, #-0x80]
10077e194:     	stur	q0, [x29, #-0xa0]
10077e198:     	ldur	x8, [x29, #-0x70]
10077e19c:     	stur	x8, [x29, #-0x90]
10077e1a0:     	ldp	x11, x28, [sp, #0xc8]
10077e1a4:     	ldr	x10, [sp, #0xf0]
10077e1a8:     	ldr	x21, [sp, #0xe0]
10077e1ac:     	ldr	x9, [sp, #0xb8]
10077e1b0:     	mov	x1, x22
10077e1b4:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077e1b8:     	ldr	x9, [sp, #0x118]
10077e1bc:     	ldr	q0, [x9, #0x60]
10077e1c0:     	stur	q0, [x29, #-0xa0]
10077e1c4:     	ldr	x8, [x9, #0x70]
10077e1c8:     	stur	x8, [x29, #-0x90]
10077e1cc:     	stp	xzr, xzr, [x9, #0x68]
10077e1d0:     	stur	xzr, [x9, #0x60]
10077e1d4:     	ldr	x8, [x20]
10077e1d8:     	subs	x8, x8, #0x1
10077e1dc:     	str	x8, [x20]
10077e1e0:     	b.ne	0x10077e1f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1a8c>
10077e1e4:     	ldr	x8, [x20, #0x8]
10077e1e8:     	ldr	x8, [x8, #0x30]
10077e1ec:     	mov	x0, x20
10077e1f0:     	blr	x8
10077e1f4:     	mov	x17, #0x0               ; =0
10077e1f8:     	mov	x16, #0x0               ; =0
10077e1fc:     	mov	x25, #0x0               ; =0
10077e200:     	mov	x27, #0x0               ; =0
10077e204:     	mov	x15, #0x0               ; =0
10077e208:     	mov	x13, #0x0               ; =0
10077e20c:     	mov	x14, #0x0               ; =0
10077e210:     	mov	x12, #0x0               ; =0
10077e214:     	mov	x23, #0x0               ; =0
10077e218:     	b	0x10077e25c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1af4>
10077e21c:     	mov	x17, #0x0               ; =0
10077e220:     	mov	x16, #0x0               ; =0
10077e224:     	mov	x25, #0x0               ; =0
10077e228:     	mov	x27, #0x0               ; =0
10077e22c:     	mov	x15, #0x0               ; =0
10077e230:     	mov	x13, #0x0               ; =0
10077e234:     	mov	x14, #0x0               ; =0
10077e238:     	mov	x12, #0x0               ; =0
10077e23c:     	mov	x23, #0x0               ; =0
10077e240:     	ldr	x9, [sp, #0x118]
10077e244:     	ldr	q0, [x9, #0x60]
10077e248:     	stur	q0, [x29, #-0xa0]
10077e24c:     	ldr	x8, [x9, #0x70]
10077e250:     	stur	x8, [x29, #-0x90]
10077e254:     	stp	xzr, xzr, [x9, #0x68]
10077e258:     	stur	xzr, [x9, #0x60]
10077e25c:     	mov	w1, #0x4d               ; =77
10077e260:     	b	0x10077df10 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x17a8>
10077e264:     	ldr	x25, [sp, #0xd0]
10077e268:     	ldr	x8, [x25]
10077e26c:     	add	x8, x8, #0x1
10077e270:     	str	x8, [x25]
10077e274:     	ldr	x8, [sp, #0x118]
10077e278:     	ldr	x0, [x8, #0x38]
10077e27c:     	bl	0x100777f1c <_popFrameStack>
10077e280:     	mov	x20, #0x0               ; =0
10077e284:     	str	xzr, [sp, #0xe8]
10077e288:     	stp	xzr, xzr, [sp, #0xf8]
10077e28c:     	mov	x27, #0x0               ; =0
10077e290:     	mov	x22, #0x0               ; =0
10077e294:     	str	xzr, [sp, #0x108]
10077e298:     	str	xzr, [sp, #0xb0]
10077e29c:     	mov	x23, #0x0               ; =0
10077e2a0:     	ldr	x9, [sp, #0xd8]
10077e2a4:     	ldr	x8, [x9]
10077e2a8:     	subs	x8, x8, #0x1
10077e2ac:     	str	x8, [x9]
10077e2b0:     	b.ne	0x10077e2c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1b5c>
10077e2b4:     	ldr	x0, [sp, #0xd8]
10077e2b8:     	ldr	x8, [x0, #0x8]
10077e2bc:     	ldr	x8, [x8, #0x30]
10077e2c0:     	blr	x8
10077e2c4:     	ldr	x9, [sp, #0x110]
10077e2c8:     	ldr	x8, [x9]
10077e2cc:     	subs	x8, x8, #0x1
10077e2d0:     	str	x8, [x9]
10077e2d4:     	b.eq	0x10077e3f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1c8c>
10077e2d8:     	ldr	x9, [sp, #0xf0]
10077e2dc:     	ldr	x8, [x9]
10077e2e0:     	subs	x8, x8, #0x1
10077e2e4:     	str	x8, [x9]
10077e2e8:     	b.eq	0x10077e418 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1cb0>
10077e2ec:     	ldr	x9, [sp, #0xc8]
10077e2f0:     	ldr	x8, [x9]
10077e2f4:     	subs	x8, x8, #0x1
10077e2f8:     	str	x8, [x9]
10077e2fc:     	b.eq	0x10077e43c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1cd4>
10077e300:     	ldr	x8, [sp, #0xe0]
10077e304:     	cbnz	x8, 0x10077e454 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1cec>
10077e308:     	b	0x10077e478 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1d10>
10077e30c:     	bl	0x10078000c <_module_var_accessor_backend$services$canvas_mcp_codex_config$HEADER>
10077e310:     	cbz	x0, 0x10077ed10 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x25a8>
10077e314:     	mov	x1, x0
10077e318:     	mov	w8, #0x50               ; =80
10077e31c:     	str	w8, [x24, #0x28]
10077e320:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077e324:     	ldr	x2, [x8, #0x718]
10077e328:     	ldr	x0, [sp, #0x118]
10077e32c:     	ldr	x3, [sp, #0xd0]
10077e330:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10077e334:     	cbz	x0, 0x10077e650 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1ee8>
10077e338:     	mov	x20, x0
10077e33c:     	ldr	x0, [sp, #0x118]
10077e340:     	mov	x1, x20
10077e344:     	bl	0x102412794 <_MAKE_LIST>
10077e348:     	mov	x23, x0
10077e34c:     	ldr	x8, [x20]
10077e350:     	subs	x8, x8, #0x1
10077e354:     	str	x8, [x20]
10077e358:     	b.ne	0x10077e36c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1c04>
10077e35c:     	ldr	x8, [x20, #0x8]
10077e360:     	ldr	x8, [x8, #0x30]
10077e364:     	mov	x0, x20
10077e368:     	blr	x8
10077e36c:     	cbz	x23, 0x10077e678 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1f10>
10077e370:     	ldr	x20, [sp, #0x118]
10077e374:     	mov	x0, x20
10077e378:     	mov	x1, #0x0                ; =0
10077e37c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10077e380:     	str	x0, [sp, #0xb0]
10077e384:     	mov	w8, #0x52               ; =82
10077e388:     	str	w8, [x24, #0x28]
10077e38c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077e390:     	ldr	x1, [x1, #0xa8]
10077e394:     	mov	x0, x20
10077e398:     	mov	x2, x23
10077e39c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10077e3a0:     	cbnz	x0, 0x10077e6bc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1f54>
10077e3a4:     	mov	x17, #0x0               ; =0
10077e3a8:     	mov	x16, #0x0               ; =0
10077e3ac:     	mov	x25, #0x0               ; =0
10077e3b0:     	mov	x27, #0x0               ; =0
10077e3b4:     	mov	x15, #0x0               ; =0
10077e3b8:     	mov	x13, #0x0               ; =0
10077e3bc:     	mov	x14, #0x0               ; =0
10077e3c0:     	ldr	x9, [sp, #0x118]
10077e3c4:     	ldr	q0, [x9, #0x60]
10077e3c8:     	stur	q0, [x29, #-0xa0]
10077e3cc:     	ldr	x8, [x9, #0x70]
10077e3d0:     	stur	x8, [x29, #-0x90]
10077e3d4:     	stp	xzr, xzr, [x9, #0x68]
10077e3d8:     	stur	xzr, [x9, #0x60]
10077e3dc:     	mov	w1, #0x52               ; =82
10077e3e0:     	ldp	x11, x28, [sp, #0xc8]
10077e3e4:     	ldr	x10, [sp, #0xf0]
10077e3e8:     	ldr	x21, [sp, #0xe0]
10077e3ec:     	ldp	x12, x9, [sp, #0xb0]
10077e3f0:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077e3f4:     	ldr	x0, [sp, #0x110]
10077e3f8:     	ldr	x8, [x0, #0x8]
10077e3fc:     	ldr	x8, [x8, #0x30]
10077e400:     	blr	x8
10077e404:     	ldr	x9, [sp, #0xf0]
10077e408:     	ldr	x8, [x9]
10077e40c:     	subs	x8, x8, #0x1
10077e410:     	str	x8, [x9]
10077e414:     	b.ne	0x10077e2ec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1b84>
10077e418:     	ldr	x0, [sp, #0xf0]
10077e41c:     	ldr	x8, [x0, #0x8]
10077e420:     	ldr	x8, [x8, #0x30]
10077e424:     	blr	x8
10077e428:     	ldr	x9, [sp, #0xc8]
10077e42c:     	ldr	x8, [x9]
10077e430:     	subs	x8, x8, #0x1
10077e434:     	str	x8, [x9]
10077e438:     	b.ne	0x10077e300 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1b98>
10077e43c:     	ldr	x0, [sp, #0xc8]
10077e440:     	ldr	x8, [x0, #0x8]
10077e444:     	ldr	x8, [x8, #0x30]
10077e448:     	blr	x8
10077e44c:     	ldr	x8, [sp, #0xe0]
10077e450:     	cbz	x8, 0x10077e478 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1d10>
10077e454:     	ldr	x9, [sp, #0xe0]
10077e458:     	ldr	x8, [x9]
10077e45c:     	subs	x8, x8, #0x1
10077e460:     	str	x8, [x9]
10077e464:     	b.ne	0x10077e478 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1d10>
10077e468:     	ldr	x0, [sp, #0xe0]
10077e46c:     	ldr	x8, [x0, #0x8]
10077e470:     	ldr	x8, [x8, #0x30]
10077e474:     	blr	x8
10077e478:     	ldr	x9, [sp, #0xb8]
10077e47c:     	ldr	x8, [x9]
10077e480:     	subs	x8, x8, #0x1
10077e484:     	str	x8, [x9]
10077e488:     	b.ne	0x10077e49c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1d34>
10077e48c:     	ldr	x0, [sp, #0xb8]
10077e490:     	ldr	x8, [x0, #0x8]
10077e494:     	ldr	x8, [x8, #0x30]
10077e498:     	blr	x8
10077e49c:     	cbz	x23, 0x10077e4c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1d58>
10077e4a0:     	ldr	x8, [x23]
10077e4a4:     	subs	x8, x8, #0x1
10077e4a8:     	str	x8, [x23]
10077e4ac:     	b.ne	0x10077e4c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1d58>
10077e4b0:     	ldr	x8, [x23, #0x8]
10077e4b4:     	ldr	x8, [x8, #0x30]
10077e4b8:     	mov	x0, x23
10077e4bc:     	blr	x8
10077e4c0:     	ldr	x8, [sp, #0xb0]
10077e4c4:     	cbz	x8, 0x10077e4ec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1d84>
10077e4c8:     	ldr	x9, [sp, #0xb0]
10077e4cc:     	ldr	x8, [x9]
10077e4d0:     	subs	x8, x8, #0x1
10077e4d4:     	str	x8, [x9]
10077e4d8:     	b.ne	0x10077e4ec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1d84>
10077e4dc:     	ldr	x0, [sp, #0xb0]
10077e4e0:     	ldr	x8, [x0, #0x8]
10077e4e4:     	ldr	x8, [x8, #0x30]
10077e4e8:     	blr	x8
10077e4ec:     	ldr	x8, [sp, #0x100]
10077e4f0:     	cbz	x8, 0x10077e518 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1db0>
10077e4f4:     	ldr	x9, [sp, #0x100]
10077e4f8:     	ldr	x8, [x9]
10077e4fc:     	subs	x8, x8, #0x1
10077e500:     	str	x8, [x9]
10077e504:     	b.ne	0x10077e518 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1db0>
10077e508:     	ldr	x0, [sp, #0x100]
10077e50c:     	ldr	x8, [x0, #0x8]
10077e510:     	ldr	x8, [x8, #0x30]
10077e514:     	blr	x8
10077e518:     	ldr	x8, [sp, #0x108]
10077e51c:     	cbz	x8, 0x10077e544 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1ddc>
10077e520:     	ldr	x9, [sp, #0x108]
10077e524:     	ldr	x8, [x9]
10077e528:     	subs	x8, x8, #0x1
10077e52c:     	str	x8, [x9]
10077e530:     	b.ne	0x10077e544 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1ddc>
10077e534:     	ldr	x0, [sp, #0x108]
10077e538:     	ldr	x8, [x0, #0x8]
10077e53c:     	ldr	x8, [x8, #0x30]
10077e540:     	blr	x8
10077e544:     	cbz	x22, 0x10077e568 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1e00>
10077e548:     	ldr	x8, [x22]
10077e54c:     	subs	x8, x8, #0x1
10077e550:     	str	x8, [x22]
10077e554:     	b.ne	0x10077e568 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1e00>
10077e558:     	ldr	x8, [x22, #0x8]
10077e55c:     	ldr	x8, [x8, #0x30]
10077e560:     	mov	x0, x22
10077e564:     	blr	x8
10077e568:     	cbz	x27, 0x10077e58c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1e24>
10077e56c:     	ldr	x8, [x27]
10077e570:     	subs	x8, x8, #0x1
10077e574:     	str	x8, [x27]
10077e578:     	b.ne	0x10077e58c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1e24>
10077e57c:     	mov	x0, x27
10077e580:     	ldr	x8, [x27, #0x8]
10077e584:     	ldr	x8, [x8, #0x30]
10077e588:     	blr	x8
10077e58c:     	ldr	x8, [sp, #0xf8]
10077e590:     	cbz	x8, 0x10077e5b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1e50>
10077e594:     	ldr	x9, [sp, #0xf8]
10077e598:     	ldr	x8, [x9]
10077e59c:     	subs	x8, x8, #0x1
10077e5a0:     	str	x8, [x9]
10077e5a4:     	b.ne	0x10077e5b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1e50>
10077e5a8:     	ldr	x0, [sp, #0xf8]
10077e5ac:     	ldr	x8, [x0, #0x8]
10077e5b0:     	ldr	x8, [x8, #0x30]
10077e5b4:     	blr	x8
10077e5b8:     	ldr	x8, [sp, #0xe8]
10077e5bc:     	cbz	x8, 0x10077e5e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1e7c>
10077e5c0:     	ldr	x9, [sp, #0xe8]
10077e5c4:     	ldr	x8, [x9]
10077e5c8:     	subs	x8, x8, #0x1
10077e5cc:     	str	x8, [x9]
10077e5d0:     	b.ne	0x10077e5e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1e7c>
10077e5d4:     	ldr	x0, [sp, #0xe8]
10077e5d8:     	ldr	x8, [x0, #0x8]
10077e5dc:     	ldr	x8, [x8, #0x30]
10077e5e0:     	blr	x8
10077e5e4:     	cbz	x20, 0x10077e608 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1ea0>
10077e5e8:     	ldr	x8, [x20]
10077e5ec:     	subs	x8, x8, #0x1
10077e5f0:     	str	x8, [x20]
10077e5f4:     	b.ne	0x10077e608 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1ea0>
10077e5f8:     	ldr	x8, [x20, #0x8]
10077e5fc:     	ldr	x8, [x8, #0x30]
10077e600:     	mov	x0, x20
10077e604:     	blr	x8
10077e608:     	ldr	x9, [sp, #0xd0]
10077e60c:     	ldr	x8, [x9]
10077e610:     	subs	x8, x8, #0x1
10077e614:     	str	x8, [x9]
10077e618:     	b.ne	0x10077e62c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1ec4>
10077e61c:     	ldr	x0, [sp, #0xd0]
10077e620:     	ldr	x8, [x0, #0x8]
10077e624:     	ldr	x8, [x8, #0x30]
10077e628:     	blr	x8
10077e62c:     	ldr	x8, [x26]
10077e630:     	subs	x8, x8, #0x1
10077e634:     	str	x8, [x26]
10077e638:     	b.ne	0x10077d2b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xb4c>
10077e63c:     	ldr	x8, [x26, #0x8]
10077e640:     	ldr	x8, [x8, #0x30]
10077e644:     	mov	x0, x26
10077e648:     	blr	x8
10077e64c:     	b	0x10077d2b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0xb4c>
10077e650:     	mov	x17, #0x0               ; =0
10077e654:     	mov	x16, #0x0               ; =0
10077e658:     	mov	x25, #0x0               ; =0
10077e65c:     	mov	x27, #0x0               ; =0
10077e660:     	mov	x15, #0x0               ; =0
10077e664:     	mov	x13, #0x0               ; =0
10077e668:     	mov	x14, #0x0               ; =0
10077e66c:     	mov	x12, #0x0               ; =0
10077e670:     	mov	x23, #0x0               ; =0
10077e674:     	b	0x10077e698 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1f30>
10077e678:     	mov	x17, #0x0               ; =0
10077e67c:     	mov	x16, #0x0               ; =0
10077e680:     	mov	x25, #0x0               ; =0
10077e684:     	mov	x27, #0x0               ; =0
10077e688:     	mov	x15, #0x0               ; =0
10077e68c:     	mov	x13, #0x0               ; =0
10077e690:     	mov	x14, #0x0               ; =0
10077e694:     	mov	x12, #0x0               ; =0
10077e698:     	ldr	x9, [sp, #0x118]
10077e69c:     	ldr	q0, [x9, #0x60]
10077e6a0:     	stur	q0, [x29, #-0xa0]
10077e6a4:     	ldr	x8, [x9, #0x70]
10077e6a8:     	stur	x8, [x29, #-0x90]
10077e6ac:     	stp	xzr, xzr, [x9, #0x68]
10077e6b0:     	stur	xzr, [x9, #0x60]
10077e6b4:     	mov	w1, #0x50               ; =80
10077e6b8:     	b	0x10077df10 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x17a8>
10077e6bc:     	mov	x20, x0
10077e6c0:     	bl	0x10249b590 <_MAKE_ITERATOR>
10077e6c4:     	str	x0, [sp, #0xf8]
10077e6c8:     	ldr	x8, [x20]
10077e6cc:     	subs	x8, x8, #0x1
10077e6d0:     	str	x8, [x20]
10077e6d4:     	b.ne	0x10077e6e8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1f80>
10077e6d8:     	ldr	x8, [x20, #0x8]
10077e6dc:     	ldr	x8, [x8, #0x30]
10077e6e0:     	mov	x0, x20
10077e6e4:     	blr	x8
10077e6e8:     	ldr	x8, [sp, #0xf8]
10077e6ec:     	cbz	x8, 0x10077e3a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1c3c>
10077e6f0:     	mov	x21, #0x0               ; =0
10077e6f4:     	stp	xzr, xzr, [sp, #0x100]
10077e6f8:     	ldr	x8, [sp, #0xf8]
10077e6fc:     	ldr	x8, [x8, #0x8]
10077e700:     	ldr	x8, [x8, #0xe0]
10077e704:     	cbz	x8, 0x10077edec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2684>
10077e708:     	ldr	x0, [sp, #0xf8]
10077e70c:     	blr	x8
10077e710:     	str	x0, [sp, #0xc0]
10077e714:     	cbz	x0, 0x10077edfc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2694>
10077e718:     	cbz	x21, 0x10077e73c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1fd4>
10077e71c:     	ldr	x8, [x21]
10077e720:     	subs	x8, x8, #0x1
10077e724:     	str	x8, [x21]
10077e728:     	b.ne	0x10077e73c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1fd4>
10077e72c:     	ldr	x8, [x21, #0x8]
10077e730:     	ldr	x8, [x8, #0x30]
10077e734:     	mov	x0, x21
10077e738:     	blr	x8
10077e73c:     	ldr	x0, [sp, #0xc0]
10077e740:     	bl	0x10249b690 <_MAKE_UNPACK_ITERATOR>
10077e744:     	cbz	x0, 0x10077ec28 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x24c0>
10077e748:     	mov	x21, x0
10077e74c:     	sub	x1, x29, #0xa0
10077e750:     	ldr	x0, [sp, #0x118]
10077e754:     	mov	x2, x21
10077e758:     	mov	w3, #0x0                ; =0
10077e75c:     	bl	0x10077b0f8 <_UNPACK_NEXT>
10077e760:     	str	x0, [sp, #0xe8]
10077e764:     	cbz	x0, 0x10077ec54 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x24ec>
10077e768:     	sub	x1, x29, #0xa0
10077e76c:     	ldr	x0, [sp, #0x118]
10077e770:     	mov	x2, x21
10077e774:     	mov	w3, #0x1                ; =1
10077e778:     	bl	0x10077b0f8 <_UNPACK_NEXT>
10077e77c:     	mov	x25, x0
10077e780:     	cbz	x0, 0x10077ec58 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x24f0>
10077e784:     	sub	x1, x29, #0xa0
10077e788:     	ldr	x0, [sp, #0x118]
10077e78c:     	mov	x2, x21
10077e790:     	bl	0x10077b160 <_UNPACK_ITERATOR_CHECK>
10077e794:     	tbz	w0, #0x0, 0x10077ec58 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x24f0>
10077e798:     	ldr	x8, [x21]
10077e79c:     	subs	x8, x8, #0x1
10077e7a0:     	str	x8, [x21]
10077e7a4:     	b.ne	0x10077e7b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2050>
10077e7a8:     	ldr	x8, [x21, #0x8]
10077e7ac:     	ldr	x8, [x8, #0x30]
10077e7b0:     	mov	x0, x21
10077e7b4:     	blr	x8
10077e7b8:     	ldr	x9, [sp, #0xe8]
10077e7bc:     	ldr	x8, [x9]
10077e7c0:     	add	x8, x8, #0x1
10077e7c4:     	str	x8, [x9]
10077e7c8:     	ldr	x8, [sp, #0x100]
10077e7cc:     	cbz	x8, 0x10077e7f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x208c>
10077e7d0:     	ldr	x9, [sp, #0x100]
10077e7d4:     	ldr	x8, [x9]
10077e7d8:     	subs	x8, x8, #0x1
10077e7dc:     	str	x8, [x9]
10077e7e0:     	b.ne	0x10077e7f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x208c>
10077e7e4:     	ldr	x0, [sp, #0x100]
10077e7e8:     	ldr	x8, [x0, #0x8]
10077e7ec:     	ldr	x8, [x8, #0x30]
10077e7f0:     	blr	x8
10077e7f4:     	ldr	x9, [sp, #0xe8]
10077e7f8:     	ldr	x8, [x9]
10077e7fc:     	subs	x8, x8, #0x1
10077e800:     	str	x8, [x9]
10077e804:     	b.ne	0x10077e818 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x20b0>
10077e808:     	ldr	x0, [sp, #0xe8]
10077e80c:     	ldr	x8, [x0, #0x8]
10077e810:     	ldr	x8, [x8, #0x30]
10077e814:     	blr	x8
10077e818:     	ldr	x8, [x25]
10077e81c:     	add	x8, x8, #0x1
10077e820:     	str	x8, [x25]
10077e824:     	ldr	x8, [sp, #0x108]
10077e828:     	cbz	x8, 0x10077e850 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x20e8>
10077e82c:     	ldr	x9, [sp, #0x108]
10077e830:     	ldr	x8, [x9]
10077e834:     	subs	x8, x8, #0x1
10077e838:     	str	x8, [x9]
10077e83c:     	b.ne	0x10077e850 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x20e8>
10077e840:     	ldr	x0, [sp, #0x108]
10077e844:     	ldr	x8, [x0, #0x8]
10077e848:     	ldr	x8, [x8, #0x30]
10077e84c:     	blr	x8
10077e850:     	ldr	x8, [x25]
10077e854:     	subs	x8, x8, #0x1
10077e858:     	str	x8, [x25]
10077e85c:     	b.ne	0x10077e870 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2108>
10077e860:     	ldr	x8, [x25, #0x8]
10077e864:     	ldr	x8, [x8, #0x30]
10077e868:     	mov	x0, x25
10077e86c:     	blr	x8
10077e870:     	bl	0x100780130 <_module_var_accessor_backend$services$canvas_mcp_codex_config$_header_path>
10077e874:     	cbz	x0, 0x10077f368 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2c00>
10077e878:     	mov	x20, x0
10077e87c:     	mov	w8, #0x53               ; =83
10077e880:     	str	w8, [x24, #0x28]
10077e884:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077e888:     	add	x8, x8, #0x728
10077e88c:     	ldp	x2, x8, [x8]
10077e890:     	ldr	x3, [x8, #0x18]
10077e894:     	ldr	x0, [sp, #0x118]
10077e898:     	mov	x1, x25
10077e89c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10077e8a0:     	cbz	x0, 0x10077ebbc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2454>
10077e8a4:     	mov	x21, x0
10077e8a8:     	mov	w8, #0x53               ; =83
10077e8ac:     	str	w8, [x24, #0x28]
10077e8b0:     	ldr	x0, [sp, #0x118]
10077e8b4:     	mov	x1, x20
10077e8b8:     	mov	x2, x21
10077e8bc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10077e8c0:     	mov	x20, x0
10077e8c4:     	ldr	x8, [x21]
10077e8c8:     	subs	x8, x8, #0x1
10077e8cc:     	str	x8, [x21]
10077e8d0:     	b.ne	0x10077e8e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x217c>
10077e8d4:     	ldr	x8, [x21, #0x8]
10077e8d8:     	ldr	x8, [x8, #0x30]
10077e8dc:     	mov	x0, x21
10077e8e0:     	blr	x8
10077e8e4:     	cbz	x20, 0x10077ebbc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2454>
10077e8e8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077e8ec:     	ldr	x2, [x8, #0x738]
10077e8f0:     	ldr	x0, [sp, #0x118]
10077e8f4:     	mov	x1, x20
10077e8f8:     	bl	0x100780254 <_LOOKUP_SUBSCRIPT>
10077e8fc:     	mov	x21, x0
10077e900:     	ldr	x8, [x20]
10077e904:     	subs	x8, x8, #0x1
10077e908:     	str	x8, [x20]
10077e90c:     	b.ne	0x10077e920 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x21b8>
10077e910:     	ldr	x8, [x20, #0x8]
10077e914:     	ldr	x8, [x8, #0x30]
10077e918:     	mov	x0, x20
10077e91c:     	blr	x8
10077e920:     	cbz	x21, 0x10077ebbc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2454>
10077e924:     	ldr	x22, [x27, #0x688]
10077e928:     	ldr	x0, [sp, #0x118]
10077e92c:     	mov	w1, #0x2                ; =2
10077e930:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10077e934:     	mov	x20, x0
10077e938:     	ldr	x8, [x22]
10077e93c:     	add	x8, x8, #0x1
10077e940:     	str	x8, [x22]
10077e944:     	str	x22, [x0, #0x18]
10077e948:     	bl	0x10077fce0 <_module_var_accessor_backend$services$canvas_mcp_codex_config$NAME>
10077e94c:     	cbz	x0, 0x10077f3a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2c3c>
10077e950:     	ldr	x8, [x0]
10077e954:     	add	x8, x8, #0x1
10077e958:     	str	x8, [x0]
10077e95c:     	str	x0, [x20, #0x20]
10077e960:     	mov	x0, x21
10077e964:     	mov	x1, x20
10077e968:     	bl	0x1025801dc <_RICH_COMPARE_EQ_NBOOL_OBJECT_TUPLE>
10077e96c:     	mov	x22, x0
10077e970:     	ldr	x8, [x21]
10077e974:     	subs	x8, x8, #0x1
10077e978:     	str	x8, [x21]
10077e97c:     	b.eq	0x10077e9a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x223c>
10077e980:     	ldr	x8, [x20]
10077e984:     	subs	x8, x8, #0x1
10077e988:     	str	x8, [x20]
10077e98c:     	b.eq	0x10077e9c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x225c>
10077e990:     	cmp	w22, #0x1
10077e994:     	b.eq	0x10077e9dc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2274>
10077e998:     	cmn	w22, #0x1
10077e99c:     	b.ne	0x10077eb80 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2418>
10077e9a0:     	b	0x10077ebbc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2454>
10077e9a4:     	ldr	x8, [x21, #0x8]
10077e9a8:     	ldr	x8, [x8, #0x30]
10077e9ac:     	mov	x0, x21
10077e9b0:     	blr	x8
10077e9b4:     	ldr	x8, [x20]
10077e9b8:     	subs	x8, x8, #0x1
10077e9bc:     	str	x8, [x20]
10077e9c0:     	b.ne	0x10077e990 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2228>
10077e9c4:     	ldr	x8, [x20, #0x8]
10077e9c8:     	ldr	x8, [x8, #0x30]
10077e9cc:     	mov	x0, x20
10077e9d0:     	blr	x8
10077e9d4:     	cmp	w22, #0x1
10077e9d8:     	b.ne	0x10077e998 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2230>
10077e9dc:     	ldr	x8, [sp, #0xb0]
10077e9e0:     	cbz	x8, 0x10077ed50 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x25e8>
10077e9e4:     	mov	w8, #0x54               ; =84
10077e9e8:     	str	w8, [x24, #0x28]
10077e9ec:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077e9f0:     	ldr	x2, [x8, #0x748]
10077e9f4:     	ldr	x0, [sp, #0x118]
10077e9f8:     	mov	x1, x25
10077e9fc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10077ea00:     	cbz	x0, 0x10077eda8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2640>
10077ea04:     	mov	x21, x0
10077ea08:     	ldr	x0, [sp, #0x118]
10077ea0c:     	mov	w1, #0x2                ; =2
10077ea10:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10077ea14:     	str	x0, [sp, #0x108]
10077ea18:     	str	x21, [x0, #0x18]
10077ea1c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10077ea20:     	add	x8, x8, #0xf78
10077ea24:     	ldr	x1, [x8, #0x18]
10077ea28:     	ldr	x0, [sp, #0xe8]
10077ea2c:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
10077ea30:     	cbz	x0, 0x10077ebe0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2478>
10077ea34:     	mov	x21, x0
10077ea38:     	ldr	x0, [sp, #0x118]
10077ea3c:     	mov	x1, x23
10077ea40:     	bl	0x10256fa2c <_BUILTIN_LEN>
10077ea44:     	mov	x20, x0
10077ea48:     	mov	x0, x21
10077ea4c:     	mov	x1, x20
10077ea50:     	bl	0x102583b38 <_RICH_COMPARE_LT_NBOOL_OBJECT_LONG>
10077ea54:     	mov	x22, x0
10077ea58:     	ldr	x8, [x21]
10077ea5c:     	subs	x8, x8, #0x1
10077ea60:     	str	x8, [x21]
10077ea64:     	b.eq	0x10077eaa0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2338>
10077ea68:     	ldr	x8, [x20]
10077ea6c:     	subs	x8, x8, #0x1
10077ea70:     	str	x8, [x20]
10077ea74:     	b.eq	0x10077eac0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2358>
10077ea78:     	cmp	w22, #0x1
10077ea7c:     	b.eq	0x10077ead8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2370>
10077ea80:     	cmn	w22, #0x1
10077ea84:     	b.eq	0x10077ebe0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2478>
10077ea88:     	ldr	x0, [sp, #0x118]
10077ea8c:     	ldr	x1, [sp, #0xd0]
10077ea90:     	bl	0x10256fa2c <_BUILTIN_LEN>
10077ea94:     	mov	x21, x0
10077ea98:     	cbnz	x0, 0x10077eb70 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2408>
10077ea9c:     	b	0x10077ebe0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2478>
10077eaa0:     	ldr	x8, [x21, #0x8]
10077eaa4:     	ldr	x8, [x8, #0x30]
10077eaa8:     	mov	x0, x21
10077eaac:     	blr	x8
10077eab0:     	ldr	x8, [x20]
10077eab4:     	subs	x8, x8, #0x1
10077eab8:     	str	x8, [x20]
10077eabc:     	b.ne	0x10077ea78 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2310>
10077eac0:     	ldr	x8, [x20, #0x8]
10077eac4:     	ldr	x8, [x8, #0x30]
10077eac8:     	mov	x0, x20
10077eacc:     	blr	x8
10077ead0:     	cmp	w22, #0x1
10077ead4:     	b.ne	0x10077ea80 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2318>
10077ead8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10077eadc:     	add	x8, x8, #0xf78
10077eae0:     	ldr	x1, [x8, #0x18]
10077eae4:     	ldr	x0, [sp, #0xe8]
10077eae8:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
10077eaec:     	cbz	x0, 0x10077ebe0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2478>
10077eaf0:     	mov	x21, x0
10077eaf4:     	ldr	x0, [sp, #0x118]
10077eaf8:     	mov	x1, x23
10077eafc:     	mov	x2, x21
10077eb00:     	bl	0x100780254 <_LOOKUP_SUBSCRIPT>
10077eb04:     	mov	x20, x0
10077eb08:     	ldr	x8, [x21]
10077eb0c:     	subs	x8, x8, #0x1
10077eb10:     	str	x8, [x21]
10077eb14:     	b.ne	0x10077eb28 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x23c0>
10077eb18:     	ldr	x8, [x21, #0x8]
10077eb1c:     	ldr	x8, [x8, #0x30]
10077eb20:     	mov	x0, x21
10077eb24:     	blr	x8
10077eb28:     	cbz	x20, 0x10077ebe0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2478>
10077eb2c:     	mov	w8, #0x54               ; =84
10077eb30:     	str	w8, [x24, #0x28]
10077eb34:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077eb38:     	ldr	x2, [x8, #0x748]
10077eb3c:     	ldr	x0, [sp, #0x118]
10077eb40:     	mov	x1, x20
10077eb44:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10077eb48:     	mov	x21, x0
10077eb4c:     	ldr	x8, [x20]
10077eb50:     	subs	x8, x8, #0x1
10077eb54:     	str	x8, [x20]
10077eb58:     	b.ne	0x10077eb6c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2404>
10077eb5c:     	ldr	x8, [x20, #0x8]
10077eb60:     	ldr	x8, [x8, #0x30]
10077eb64:     	mov	x0, x20
10077eb68:     	blr	x8
10077eb6c:     	cbz	x21, 0x10077ebe0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2478>
10077eb70:     	ldr	x1, [sp, #0x108]
10077eb74:     	str	x21, [x1, #0x20]
10077eb78:     	ldr	x0, [sp, #0xb0]
10077eb7c:     	bl	0x10241197c <_LIST_APPEND1>
10077eb80:     	ldr	x0, [sp, #0x118]
10077eb84:     	bl	0x10077a254 <_CONSIDER_THREADING>
10077eb88:     	ldr	x21, [sp, #0xc0]
10077eb8c:     	ldr	x8, [sp, #0xe8]
10077eb90:     	stp	x8, x25, [sp, #0x100]
10077eb94:     	tbnz	w0, #0x0, 0x10077e6f8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1f90>
10077eb98:     	ldr	x9, [sp, #0x118]
10077eb9c:     	ldr	q0, [x9, #0x60]
10077eba0:     	stur	q0, [x29, #-0xa0]
10077eba4:     	ldr	x8, [x9, #0x70]
10077eba8:     	stur	x8, [x29, #-0x90]
10077ebac:     	stp	xzr, xzr, [x9, #0x68]
10077ebb0:     	stur	xzr, [x9, #0x60]
10077ebb4:     	mov	w20, #0x52              ; =82
10077ebb8:     	b	0x10077edc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2660>
10077ebbc:     	ldr	x9, [sp, #0x118]
10077ebc0:     	ldr	q0, [x9, #0x60]
10077ebc4:     	stur	q0, [x29, #-0xa0]
10077ebc8:     	ldr	x8, [x9, #0x70]
10077ebcc:     	stur	x8, [x29, #-0x90]
10077ebd0:     	stp	xzr, xzr, [x9, #0x68]
10077ebd4:     	stur	xzr, [x9, #0x60]
10077ebd8:     	mov	w20, #0x53              ; =83
10077ebdc:     	b	0x10077edc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2660>
10077ebe0:     	ldr	x8, [sp, #0x118]
10077ebe4:     	ldur	x11, [x8, #0x60]
10077ebe8:     	ldr	x10, [sp, #0x118]
10077ebec:     	ldp	x8, x9, [x10, #0x68]
10077ebf0:     	stp	x11, x8, [x29, #-0xa0]
10077ebf4:     	stur	x9, [x29, #-0x90]
10077ebf8:     	stp	xzr, xzr, [x10, #0x68]
10077ebfc:     	stur	xzr, [x10, #0x60]
10077ec00:     	ldr	x9, [sp, #0x108]
10077ec04:     	ldr	x8, [x9]
10077ec08:     	subs	x8, x8, #0x1
10077ec0c:     	str	x8, [x9]
10077ec10:     	b.ne	0x10077edc4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x265c>
10077ec14:     	ldr	x0, [sp, #0x108]
10077ec18:     	ldr	x8, [x0, #0x8]
10077ec1c:     	ldr	x8, [x8, #0x30]
10077ec20:     	blr	x8
10077ec24:     	b	0x10077edc4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x265c>
10077ec28:     	ldr	x9, [sp, #0x118]
10077ec2c:     	ldr	q0, [x9, #0x60]
10077ec30:     	stur	q0, [x29, #-0xa0]
10077ec34:     	ldr	x8, [x9, #0x70]
10077ec38:     	stur	x8, [x29, #-0x90]
10077ec3c:     	stp	xzr, xzr, [x9, #0x68]
10077ec40:     	stur	xzr, [x9, #0x60]
10077ec44:     	stur	x8, [x29, #-0xb0]
10077ec48:     	ldur	q0, [x29, #-0xa0]
10077ec4c:     	stur	q0, [x29, #-0xc0]
10077ec50:     	b	0x10077ecf8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2590>
10077ec54:     	mov	x25, #0x0               ; =0
10077ec58:     	ldur	q0, [x29, #-0xa0]
10077ec5c:     	stur	q0, [x29, #-0x80]
10077ec60:     	ldur	x8, [x29, #-0x90]
10077ec64:     	stur	x8, [x29, #-0x70]
10077ec68:     	stp	xzr, xzr, [x29, #-0x98]
10077ec6c:     	stur	xzr, [x29, #-0xa0]
10077ec70:     	ldr	x8, [x21]
10077ec74:     	subs	x8, x8, #0x1
10077ec78:     	str	x8, [x21]
10077ec7c:     	b.ne	0x10077ec90 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2528>
10077ec80:     	ldr	x8, [x21, #0x8]
10077ec84:     	ldr	x8, [x8, #0x30]
10077ec88:     	mov	x0, x21
10077ec8c:     	blr	x8
10077ec90:     	ldur	q0, [x29, #-0x80]
10077ec94:     	stur	q0, [x29, #-0xc0]
10077ec98:     	ldur	x8, [x29, #-0x70]
10077ec9c:     	stur	x8, [x29, #-0xb0]
10077eca0:     	stp	xzr, xzr, [x29, #-0x98]
10077eca4:     	stur	xzr, [x29, #-0xa0]
10077eca8:     	ldr	x8, [sp, #0xe8]
10077ecac:     	cbz	x8, 0x10077ecd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x256c>
10077ecb0:     	ldr	x9, [sp, #0xe8]
10077ecb4:     	ldr	x8, [x9]
10077ecb8:     	subs	x8, x8, #0x1
10077ecbc:     	str	x8, [x9]
10077ecc0:     	b.ne	0x10077ecd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x256c>
10077ecc4:     	ldr	x0, [sp, #0xe8]
10077ecc8:     	ldr	x8, [x0, #0x8]
10077eccc:     	ldr	x8, [x8, #0x30]
10077ecd0:     	blr	x8
10077ecd4:     	cbz	x25, 0x10077ecf8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2590>
10077ecd8:     	ldr	x8, [x25]
10077ecdc:     	subs	x8, x8, #0x1
10077ece0:     	str	x8, [x25]
10077ece4:     	b.ne	0x10077ecf8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2590>
10077ece8:     	ldr	x8, [x25, #0x8]
10077ecec:     	ldr	x8, [x8, #0x30]
10077ecf0:     	mov	x0, x25
10077ecf4:     	blr	x8
10077ecf8:     	ldur	q0, [x29, #-0xc0]
10077ecfc:     	stur	q0, [x29, #-0xa0]
10077ed00:     	ldur	x8, [x29, #-0xb0]
10077ed04:     	stur	x8, [x29, #-0x90]
10077ed08:     	mov	w20, #0x52              ; =82
10077ed0c:     	b	0x10077edd0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2668>
10077ed10:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077ed14:     	ldr	x2, [x8, #0x710]
10077ed18:     	sub	x1, x29, #0xa0
10077ed1c:     	ldr	x0, [sp, #0x118]
10077ed20:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10077ed24:     	mov	x17, #0x0               ; =0
10077ed28:     	mov	x16, #0x0               ; =0
10077ed2c:     	mov	x25, #0x0               ; =0
10077ed30:     	mov	x27, #0x0               ; =0
10077ed34:     	mov	x15, #0x0               ; =0
10077ed38:     	mov	x13, #0x0               ; =0
10077ed3c:     	mov	x14, #0x0               ; =0
10077ed40:     	mov	x12, #0x0               ; =0
10077ed44:     	mov	x23, #0x0               ; =0
10077ed48:     	mov	w1, #0x50               ; =80
10077ed4c:     	b	0x10077df10 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x17a8>
10077ed50:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077ed54:     	ldr	x2, [x8, #0x740]
10077ed58:     	sub	x1, x29, #0xa0
10077ed5c:     	ldr	x0, [sp, #0x118]
10077ed60:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10077ed64:     	ldur	x8, [x29, #-0xa0]
10077ed68:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077ed6c:     	ldr	x9, [x9, #0x388]
10077ed70:     	cmp	x8, x9
10077ed74:     	b.eq	0x10077ed94 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x262c>
10077ed78:     	cbz	x8, 0x10077ed94 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x262c>
10077ed7c:     	sub	x8, x29, #0xa0
10077ed80:     	sub	x1, x29, #0xa0
10077ed84:     	orr	x2, x8, #0x8
10077ed88:     	add	x3, x8, #0x10
10077ed8c:     	ldr	x0, [sp, #0x118]
10077ed90:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10077ed94:     	ldur	x1, [x29, #-0x98]
10077ed98:     	ldr	x8, [sp, #0x118]
10077ed9c:     	ldr	x0, [x8, #0x140]
10077eda0:     	bl	0x10077c364 <_CHAIN_EXCEPTION>
10077eda4:     	b	0x10077edc4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x265c>
10077eda8:     	ldr	x9, [sp, #0x118]
10077edac:     	ldr	q0, [x9, #0x60]
10077edb0:     	stur	q0, [x29, #-0xa0]
10077edb4:     	ldr	x8, [x9, #0x70]
10077edb8:     	stur	x8, [x29, #-0x90]
10077edbc:     	stp	xzr, xzr, [x9, #0x68]
10077edc0:     	stur	xzr, [x9, #0x60]
10077edc4:     	mov	w20, #0x54              ; =84
10077edc8:     	ldr	x8, [sp, #0xe8]
10077edcc:     	stp	x8, x25, [sp, #0x100]
10077edd0:     	ldur	q0, [x29, #-0xa0]
10077edd4:     	stur	q0, [x29, #-0xe0]
10077edd8:     	ldur	x8, [x29, #-0x90]
10077eddc:     	stur	x8, [x29, #-0xd0]
10077ede0:     	stp	xzr, xzr, [x29, #-0x98]
10077ede4:     	stur	xzr, [x29, #-0xa0]
10077ede8:     	b	0x10077ef08 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x27a0>
10077edec:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10077edf0:     	add	x0, x0, #0x9c7
10077edf4:     	ldr	x1, [sp, #0xf8]
10077edf8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10077edfc:     	ldr	x0, [sp, #0x118]
10077ee00:     	bl	0x10077a018 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10077ee04:     	tbz	w0, #0x0, 0x10077eed0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2768>
10077ee08:     	cbz	x21, 0x10077ee2c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x26c4>
10077ee0c:     	ldr	x8, [x21]
10077ee10:     	subs	x8, x8, #0x1
10077ee14:     	str	x8, [x21]
10077ee18:     	b.ne	0x10077ee2c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x26c4>
10077ee1c:     	ldr	x8, [x21, #0x8]
10077ee20:     	ldr	x8, [x8, #0x30]
10077ee24:     	mov	x0, x21
10077ee28:     	blr	x8
10077ee2c:     	ldr	x9, [sp, #0xf8]
10077ee30:     	ldr	x8, [x9]
10077ee34:     	subs	x8, x8, #0x1
10077ee38:     	str	x8, [x9]
10077ee3c:     	b.ne	0x10077ee50 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x26e8>
10077ee40:     	ldr	x0, [sp, #0xf8]
10077ee44:     	ldr	x8, [x0, #0x8]
10077ee48:     	ldr	x8, [x8, #0x30]
10077ee4c:     	blr	x8
10077ee50:     	ldr	x9, [sp, #0xd0]
10077ee54:     	ldr	x8, [x9]
10077ee58:     	add	x8, x8, #0x1
10077ee5c:     	str	x8, [x9]
10077ee60:     	ldr	x8, [sp, #0xb0]
10077ee64:     	cbz	x8, 0x10077ef90 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2828>
10077ee68:     	mov	w8, #0x56               ; =86
10077ee6c:     	str	w8, [x24, #0x28]
10077ee70:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077ee74:     	ldr	x1, [x1, #0x280]
10077ee78:     	ldr	x0, [sp, #0x118]
10077ee7c:     	ldr	x2, [sp, #0xb0]
10077ee80:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10077ee84:     	cbnz	x0, 0x10077f018 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x28b0>
10077ee88:     	mov	x17, #0x0               ; =0
10077ee8c:     	mov	x16, #0x0               ; =0
10077ee90:     	mov	x25, #0x0               ; =0
10077ee94:     	mov	x27, #0x0               ; =0
10077ee98:     	ldr	x9, [sp, #0x118]
10077ee9c:     	ldr	q0, [x9, #0x60]
10077eea0:     	stur	q0, [x29, #-0xa0]
10077eea4:     	ldr	x8, [x9, #0x70]
10077eea8:     	stur	x8, [x29, #-0x90]
10077eeac:     	stp	xzr, xzr, [x9, #0x68]
10077eeb0:     	stur	xzr, [x9, #0x60]
10077eeb4:     	mov	w1, #0x56               ; =86
10077eeb8:     	ldp	x11, x15, [sp, #0xc8]
10077eebc:     	mov	x28, x15
10077eec0:     	ldr	x10, [sp, #0xf0]
10077eec4:     	ldr	x21, [sp, #0xe0]
10077eec8:     	ldp	x12, x9, [sp, #0xb0]
10077eecc:     	b	0x10077f010 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x28a8>
10077eed0:     	ldr	x9, [sp, #0x118]
10077eed4:     	ldr	q0, [x9, #0x60]
10077eed8:     	stur	q0, [x29, #-0xa0]
10077eedc:     	ldr	x8, [x9, #0x70]
10077eee0:     	stp	xzr, xzr, [x9, #0x68]
10077eee4:     	stur	xzr, [x9, #0x60]
10077eee8:     	stur	x8, [x29, #-0xd0]
10077eeec:     	ldur	q0, [x29, #-0xa0]
10077eef0:     	stur	q0, [x29, #-0xe0]
10077eef4:     	stp	xzr, xzr, [x29, #-0x98]
10077eef8:     	stur	xzr, [x29, #-0xa0]
10077eefc:     	mov	w20, #0x52              ; =82
10077ef00:     	str	x21, [sp, #0xc0]
10077ef04:     	cbz	x21, 0x10077ef2c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x27c4>
10077ef08:     	ldr	x9, [sp, #0xc0]
10077ef0c:     	ldr	x8, [x9]
10077ef10:     	subs	x8, x8, #0x1
10077ef14:     	str	x8, [x9]
10077ef18:     	b.ne	0x10077ef2c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x27c4>
10077ef1c:     	ldr	x0, [sp, #0xc0]
10077ef20:     	ldr	x8, [x0, #0x8]
10077ef24:     	ldr	x8, [x8, #0x30]
10077ef28:     	blr	x8
10077ef2c:     	ldr	x9, [sp, #0xf8]
10077ef30:     	ldr	x8, [x9]
10077ef34:     	subs	x8, x8, #0x1
10077ef38:     	str	x8, [x9]
10077ef3c:     	b.ne	0x10077ef50 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x27e8>
10077ef40:     	ldr	x0, [sp, #0xf8]
10077ef44:     	ldr	x8, [x0, #0x8]
10077ef48:     	ldr	x8, [x8, #0x30]
10077ef4c:     	blr	x8
10077ef50:     	mov	x17, #0x0               ; =0
10077ef54:     	mov	x16, #0x0               ; =0
10077ef58:     	mov	x25, #0x0               ; =0
10077ef5c:     	mov	x27, #0x0               ; =0
10077ef60:     	mov	x15, #0x0               ; =0
10077ef64:     	ldur	q0, [x29, #-0xe0]
10077ef68:     	stur	q0, [x29, #-0xa0]
10077ef6c:     	ldur	x8, [x29, #-0xd0]
10077ef70:     	stur	x8, [x29, #-0x90]
10077ef74:     	ldp	x11, x28, [sp, #0xc8]
10077ef78:     	ldr	x10, [sp, #0xf0]
10077ef7c:     	ldr	x21, [sp, #0xe0]
10077ef80:     	ldp	x12, x9, [sp, #0xb0]
10077ef84:     	ldp	x14, x13, [sp, #0x100]
10077ef88:     	mov	x1, x20
10077ef8c:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077ef90:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077ef94:     	ldr	x2, [x8, #0x740]
10077ef98:     	sub	x1, x29, #0xa0
10077ef9c:     	ldr	x0, [sp, #0x118]
10077efa0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10077efa4:     	ldur	x8, [x29, #-0xa0]
10077efa8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077efac:     	ldr	x9, [x9, #0x388]
10077efb0:     	cmp	x8, x9
10077efb4:     	b.eq	0x10077efd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x286c>
10077efb8:     	cbz	x8, 0x10077efd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x286c>
10077efbc:     	sub	x8, x29, #0xa0
10077efc0:     	sub	x1, x29, #0xa0
10077efc4:     	orr	x2, x8, #0x8
10077efc8:     	add	x3, x8, #0x10
10077efcc:     	ldr	x0, [sp, #0x118]
10077efd0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10077efd4:     	ldur	x1, [x29, #-0x98]
10077efd8:     	ldr	x8, [sp, #0x118]
10077efdc:     	ldr	x0, [x8, #0x140]
10077efe0:     	bl	0x10077c364 <_CHAIN_EXCEPTION>
10077efe4:     	mov	x17, #0x0               ; =0
10077efe8:     	mov	x16, #0x0               ; =0
10077efec:     	mov	x25, #0x0               ; =0
10077eff0:     	mov	x27, #0x0               ; =0
10077eff4:     	mov	x12, #0x0               ; =0
10077eff8:     	mov	w1, #0x56               ; =86
10077effc:     	ldp	x11, x15, [sp, #0xc8]
10077f000:     	mov	x28, x15
10077f004:     	ldr	x10, [sp, #0xf0]
10077f008:     	ldr	x21, [sp, #0xe0]
10077f00c:     	ldr	x9, [sp, #0xb8]
10077f010:     	ldp	x14, x13, [sp, #0x100]
10077f014:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077f018:     	mov	x21, x0
10077f01c:     	bl	0x10249b590 <_MAKE_ITERATOR>
10077f020:     	str	x0, [sp, #0xe8]
10077f024:     	ldr	x8, [x21]
10077f028:     	subs	x8, x8, #0x1
10077f02c:     	str	x8, [x21]
10077f030:     	b.ne	0x10077f044 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x28dc>
10077f034:     	ldr	x8, [x21, #0x8]
10077f038:     	ldr	x8, [x8, #0x30]
10077f03c:     	mov	x0, x21
10077f040:     	blr	x8
10077f044:     	ldr	x8, [sp, #0xe8]
10077f048:     	cbz	x8, 0x10077ee88 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2720>
10077f04c:     	mov	x21, #0x0               ; =0
10077f050:     	str	xzr, [sp, #0xf8]
10077f054:     	mov	x27, #0x0               ; =0
10077f058:     	ldr	x8, [sp, #0xd0]
10077f05c:     	str	x8, [sp, #0xc0]
10077f060:     	ldr	x8, [sp, #0xe8]
10077f064:     	ldr	x8, [x8, #0x8]
10077f068:     	ldr	x8, [x8, #0xe0]
10077f06c:     	cbz	x8, 0x10077f554 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2dec>
10077f070:     	ldr	x0, [sp, #0xe8]
10077f074:     	blr	x8
10077f078:     	str	x0, [sp, #0xa0]
10077f07c:     	cbz	x0, 0x10077f564 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2dfc>
10077f080:     	cbz	x21, 0x10077f0a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x293c>
10077f084:     	ldr	x8, [x21]
10077f088:     	subs	x8, x8, #0x1
10077f08c:     	str	x8, [x21]
10077f090:     	b.ne	0x10077f0a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x293c>
10077f094:     	ldr	x8, [x21, #0x8]
10077f098:     	ldr	x8, [x8, #0x30]
10077f09c:     	mov	x0, x21
10077f0a0:     	blr	x8
10077f0a4:     	ldr	x0, [sp, #0xa0]
10077f0a8:     	bl	0x10249b690 <_MAKE_UNPACK_ITERATOR>
10077f0ac:     	cbz	x0, 0x10077f3f0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2c88>
10077f0b0:     	mov	x21, x0
10077f0b4:     	sub	x1, x29, #0xa0
10077f0b8:     	ldr	x0, [sp, #0x118]
10077f0bc:     	mov	x2, x21
10077f0c0:     	mov	w3, #0x0                ; =0
10077f0c4:     	bl	0x10077b0f8 <_UNPACK_NEXT>
10077f0c8:     	str	x0, [sp, #0xa8]
10077f0cc:     	cbz	x0, 0x10077f41c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2cb4>
10077f0d0:     	sub	x1, x29, #0xa0
10077f0d4:     	ldr	x0, [sp, #0x118]
10077f0d8:     	mov	x2, x21
10077f0dc:     	mov	w3, #0x1                ; =1
10077f0e0:     	bl	0x10077b0f8 <_UNPACK_NEXT>
10077f0e4:     	mov	x22, x0
10077f0e8:     	cbz	x0, 0x10077f420 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2cb8>
10077f0ec:     	sub	x1, x29, #0xa0
10077f0f0:     	ldr	x0, [sp, #0x118]
10077f0f4:     	mov	x2, x21
10077f0f8:     	bl	0x10077b160 <_UNPACK_ITERATOR_CHECK>
10077f0fc:     	tbz	w0, #0x0, 0x10077f420 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2cb8>
10077f100:     	ldr	x8, [x21]
10077f104:     	subs	x8, x8, #0x1
10077f108:     	str	x8, [x21]
10077f10c:     	b.ne	0x10077f120 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x29b8>
10077f110:     	ldr	x8, [x21, #0x8]
10077f114:     	ldr	x8, [x8, #0x30]
10077f118:     	mov	x0, x21
10077f11c:     	blr	x8
10077f120:     	ldr	x9, [sp, #0xa8]
10077f124:     	ldr	x8, [x9]
10077f128:     	add	x8, x8, #0x1
10077f12c:     	str	x8, [x9]
10077f130:     	cbz	x27, 0x10077f154 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x29ec>
10077f134:     	ldr	x8, [x27]
10077f138:     	subs	x8, x8, #0x1
10077f13c:     	str	x8, [x27]
10077f140:     	b.ne	0x10077f154 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x29ec>
10077f144:     	mov	x0, x27
10077f148:     	ldr	x8, [x27, #0x8]
10077f14c:     	ldr	x8, [x8, #0x30]
10077f150:     	blr	x8
10077f154:     	ldr	x9, [sp, #0xa8]
10077f158:     	ldr	x8, [x9]
10077f15c:     	subs	x8, x8, #0x1
10077f160:     	str	x8, [x9]
10077f164:     	b.ne	0x10077f178 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2a10>
10077f168:     	ldr	x0, [sp, #0xa8]
10077f16c:     	ldr	x8, [x0, #0x8]
10077f170:     	ldr	x8, [x8, #0x30]
10077f174:     	blr	x8
10077f178:     	ldr	x8, [x22]
10077f17c:     	add	x8, x8, #0x1
10077f180:     	str	x8, [x22]
10077f184:     	ldr	x8, [sp, #0xf8]
10077f188:     	cbz	x8, 0x10077f1b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2a48>
10077f18c:     	ldr	x9, [sp, #0xf8]
10077f190:     	ldr	x8, [x9]
10077f194:     	subs	x8, x8, #0x1
10077f198:     	str	x8, [x9]
10077f19c:     	b.ne	0x10077f1b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2a48>
10077f1a0:     	ldr	x0, [sp, #0xf8]
10077f1a4:     	ldr	x8, [x0, #0x8]
10077f1a8:     	ldr	x8, [x8, #0x30]
10077f1ac:     	blr	x8
10077f1b0:     	ldr	x8, [x22]
10077f1b4:     	subs	x8, x8, #0x1
10077f1b8:     	str	x8, [x22]
10077f1bc:     	b.ne	0x10077f1d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2a68>
10077f1c0:     	ldr	x8, [x22, #0x8]
10077f1c4:     	ldr	x8, [x8, #0x30]
10077f1c8:     	mov	x0, x22
10077f1cc:     	blr	x8
10077f1d0:     	ldr	x20, [sp, #0x118]
10077f1d4:     	mov	x0, x20
10077f1d8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077f1dc:     	ldr	x1, [x1, #0x388]
10077f1e0:     	ldr	x2, [sp, #0xa8]
10077f1e4:     	mov	x3, x1
10077f1e8:     	bl	0x102414da4 <_Nuitka_Slice_New>
10077f1ec:     	mov	x25, x0
10077f1f0:     	mov	x0, x20
10077f1f4:     	ldr	x1, [sp, #0xc0]
10077f1f8:     	mov	x2, x25
10077f1fc:     	bl	0x100780254 <_LOOKUP_SUBSCRIPT>
10077f200:     	mov	x21, x0
10077f204:     	ldr	x8, [x25]
10077f208:     	subs	x8, x8, #0x1
10077f20c:     	str	x8, [x25]
10077f210:     	b.ne	0x10077f224 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2abc>
10077f214:     	ldr	x8, [x25, #0x8]
10077f218:     	ldr	x8, [x8, #0x30]
10077f21c:     	mov	x0, x25
10077f220:     	blr	x8
10077f224:     	cbz	x21, 0x10077f384 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2c1c>
10077f228:     	ldr	x20, [sp, #0x118]
10077f22c:     	mov	x0, x20
10077f230:     	mov	x1, x22
10077f234:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077f238:     	ldr	x2, [x2, #0x388]
10077f23c:     	mov	x3, x2
10077f240:     	bl	0x102414da4 <_Nuitka_Slice_New>
10077f244:     	mov	x27, x0
10077f248:     	mov	x0, x20
10077f24c:     	ldr	x1, [sp, #0xc0]
10077f250:     	mov	x2, x27
10077f254:     	bl	0x100780254 <_LOOKUP_SUBSCRIPT>
10077f258:     	mov	x25, x0
10077f25c:     	ldr	x8, [x27]
10077f260:     	subs	x8, x8, #0x1
10077f264:     	str	x8, [x27]
10077f268:     	b.ne	0x10077f27c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2b14>
10077f26c:     	ldr	x8, [x27, #0x8]
10077f270:     	ldr	x8, [x8, #0x30]
10077f274:     	mov	x0, x27
10077f278:     	blr	x8
10077f27c:     	cbz	x25, 0x10077f4d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2d70>
10077f280:     	mov	x0, x21
10077f284:     	mov	x1, x25
10077f288:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
10077f28c:     	str	x0, [sp, #0x98]
10077f290:     	ldr	x8, [x21]
10077f294:     	subs	x8, x8, #0x1
10077f298:     	str	x8, [x21]
10077f29c:     	b.eq	0x10077f2bc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2b54>
10077f2a0:     	ldr	x8, [x25]
10077f2a4:     	subs	x8, x8, #0x1
10077f2a8:     	str	x8, [x25]
10077f2ac:     	b.eq	0x10077f2dc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2b74>
10077f2b0:     	ldr	x8, [sp, #0x98]
10077f2b4:     	cbnz	x8, 0x10077f2f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2b8c>
10077f2b8:     	b	0x10077f384 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2c1c>
10077f2bc:     	ldr	x8, [x21, #0x8]
10077f2c0:     	ldr	x8, [x8, #0x30]
10077f2c4:     	mov	x0, x21
10077f2c8:     	blr	x8
10077f2cc:     	ldr	x8, [x25]
10077f2d0:     	subs	x8, x8, #0x1
10077f2d4:     	str	x8, [x25]
10077f2d8:     	b.ne	0x10077f2b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2b48>
10077f2dc:     	ldr	x8, [x25, #0x8]
10077f2e0:     	ldr	x8, [x8, #0x30]
10077f2e4:     	mov	x0, x25
10077f2e8:     	blr	x8
10077f2ec:     	ldr	x8, [sp, #0x98]
10077f2f0:     	cbz	x8, 0x10077f384 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2c1c>
10077f2f4:     	ldr	x9, [sp, #0xc0]
10077f2f8:     	ldr	x8, [x9]
10077f2fc:     	subs	x8, x8, #0x1
10077f300:     	str	x8, [x9]
10077f304:     	b.ne	0x10077f318 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2bb0>
10077f308:     	ldr	x0, [sp, #0xc0]
10077f30c:     	ldr	x8, [x0, #0x8]
10077f310:     	ldr	x8, [x8, #0x30]
10077f314:     	blr	x8
10077f318:     	ldr	x0, [sp, #0x118]
10077f31c:     	bl	0x10077a254 <_CONSIDER_THREADING>
10077f320:     	ldp	x21, x27, [sp, #0xa0]
10077f324:     	str	x22, [sp, #0xf8]
10077f328:     	ldr	x8, [sp, #0x98]
10077f32c:     	str	x8, [sp, #0xc0]
10077f330:     	tbnz	w0, #0x0, 0x10077f060 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x28f8>
10077f334:     	ldr	x9, [sp, #0x118]
10077f338:     	ldr	q0, [x9, #0x60]
10077f33c:     	stur	q0, [x29, #-0xa0]
10077f340:     	ldr	x8, [x9, #0x70]
10077f344:     	stur	x8, [x29, #-0x90]
10077f348:     	stp	xzr, xzr, [x9, #0x68]
10077f34c:     	stur	xzr, [x9, #0x60]
10077f350:     	mov	w20, #0x56              ; =86
10077f354:     	str	x22, [sp, #0xf8]
10077f358:     	ldr	x27, [sp, #0xa8]
10077f35c:     	ldr	x8, [sp, #0x98]
10077f360:     	str	x8, [sp, #0xc0]
10077f364:     	b	0x10077f520 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2db8>
10077f368:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077f36c:     	ldr	x2, [x8, #0x720]
10077f370:     	sub	x1, x29, #0xa0
10077f374:     	ldr	x0, [sp, #0x118]
10077f378:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10077f37c:     	mov	w20, #0x53              ; =83
10077f380:     	b	0x10077edc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2660>
10077f384:     	ldr	x9, [sp, #0x118]
10077f388:     	ldr	q0, [x9, #0x60]
10077f38c:     	stur	q0, [x29, #-0xa0]
10077f390:     	ldr	x8, [x9, #0x70]
10077f394:     	stur	x8, [x29, #-0x90]
10077f398:     	stp	xzr, xzr, [x9, #0x68]
10077f39c:     	stur	xzr, [x9, #0x60]
10077f3a0:     	b	0x10077f514 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2dac>
10077f3a4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077f3a8:     	ldr	x2, [x8, #0x698]
10077f3ac:     	sub	x1, x29, #0xa0
10077f3b0:     	ldr	x0, [sp, #0x118]
10077f3b4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10077f3b8:     	ldr	x8, [x21]
10077f3bc:     	subs	x8, x8, #0x1
10077f3c0:     	str	x8, [x21]
10077f3c4:     	b.ne	0x10077f3d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2c70>
10077f3c8:     	ldr	x8, [x21, #0x8]
10077f3cc:     	ldr	x8, [x8, #0x30]
10077f3d0:     	mov	x0, x21
10077f3d4:     	blr	x8
10077f3d8:     	ldr	x8, [x20]
10077f3dc:     	subs	x8, x8, #0x1
10077f3e0:     	str	x8, [x20]
10077f3e4:     	b.eq	0x10077f53c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2dd4>
10077f3e8:     	mov	w20, #0x53              ; =83
10077f3ec:     	b	0x10077edc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2660>
10077f3f0:     	ldr	x9, [sp, #0x118]
10077f3f4:     	ldr	q0, [x9, #0x60]
10077f3f8:     	stur	q0, [x29, #-0xa0]
10077f3fc:     	ldr	x8, [x9, #0x70]
10077f400:     	stur	x8, [x29, #-0x90]
10077f404:     	stp	xzr, xzr, [x9, #0x68]
10077f408:     	stur	xzr, [x9, #0x60]
10077f40c:     	stur	x8, [x29, #-0xb0]
10077f410:     	ldur	q0, [x29, #-0xa0]
10077f414:     	stur	q0, [x29, #-0xc0]
10077f418:     	b	0x10077f4c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2d58>
10077f41c:     	mov	x22, #0x0               ; =0
10077f420:     	ldur	q0, [x29, #-0xa0]
10077f424:     	stur	q0, [x29, #-0x80]
10077f428:     	ldur	x8, [x29, #-0x90]
10077f42c:     	stur	x8, [x29, #-0x70]
10077f430:     	stp	xzr, xzr, [x29, #-0x98]
10077f434:     	stur	xzr, [x29, #-0xa0]
10077f438:     	ldr	x8, [x21]
10077f43c:     	subs	x8, x8, #0x1
10077f440:     	str	x8, [x21]
10077f444:     	b.ne	0x10077f458 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2cf0>
10077f448:     	ldr	x8, [x21, #0x8]
10077f44c:     	ldr	x8, [x8, #0x30]
10077f450:     	mov	x0, x21
10077f454:     	blr	x8
10077f458:     	ldur	q0, [x29, #-0x80]
10077f45c:     	stur	q0, [x29, #-0xc0]
10077f460:     	ldur	x8, [x29, #-0x70]
10077f464:     	stur	x8, [x29, #-0xb0]
10077f468:     	stp	xzr, xzr, [x29, #-0x98]
10077f46c:     	stur	xzr, [x29, #-0xa0]
10077f470:     	ldr	x8, [sp, #0xa8]
10077f474:     	cbz	x8, 0x10077f49c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2d34>
10077f478:     	ldr	x9, [sp, #0xa8]
10077f47c:     	ldr	x8, [x9]
10077f480:     	subs	x8, x8, #0x1
10077f484:     	str	x8, [x9]
10077f488:     	b.ne	0x10077f49c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2d34>
10077f48c:     	ldr	x0, [sp, #0xa8]
10077f490:     	ldr	x8, [x0, #0x8]
10077f494:     	ldr	x8, [x8, #0x30]
10077f498:     	blr	x8
10077f49c:     	cbz	x22, 0x10077f4c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2d58>
10077f4a0:     	ldr	x8, [x22]
10077f4a4:     	subs	x8, x8, #0x1
10077f4a8:     	str	x8, [x22]
10077f4ac:     	b.ne	0x10077f4c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2d58>
10077f4b0:     	ldr	x8, [x22, #0x8]
10077f4b4:     	ldr	x8, [x8, #0x30]
10077f4b8:     	mov	x0, x22
10077f4bc:     	blr	x8
10077f4c0:     	ldur	q0, [x29, #-0xc0]
10077f4c4:     	stur	q0, [x29, #-0xa0]
10077f4c8:     	ldur	x8, [x29, #-0xb0]
10077f4cc:     	stur	x8, [x29, #-0x90]
10077f4d0:     	mov	w20, #0x56              ; =86
10077f4d4:     	b	0x10077f520 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2db8>
10077f4d8:     	ldr	x9, [sp, #0x118]
10077f4dc:     	ldr	q0, [x9, #0x60]
10077f4e0:     	stur	q0, [x29, #-0xa0]
10077f4e4:     	ldr	x8, [x9, #0x70]
10077f4e8:     	stur	x8, [x29, #-0x90]
10077f4ec:     	stp	xzr, xzr, [x9, #0x68]
10077f4f0:     	stur	xzr, [x9, #0x60]
10077f4f4:     	ldr	x8, [x21]
10077f4f8:     	subs	x8, x8, #0x1
10077f4fc:     	str	x8, [x21]
10077f500:     	b.ne	0x10077f514 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2dac>
10077f504:     	ldr	x8, [x21, #0x8]
10077f508:     	ldr	x8, [x8, #0x30]
10077f50c:     	mov	x0, x21
10077f510:     	blr	x8
10077f514:     	mov	w20, #0x57              ; =87
10077f518:     	str	x22, [sp, #0xf8]
10077f51c:     	ldr	x27, [sp, #0xa8]
10077f520:     	ldur	q0, [x29, #-0xa0]
10077f524:     	stur	q0, [x29, #-0xe0]
10077f528:     	ldur	x8, [x29, #-0x90]
10077f52c:     	stur	x8, [x29, #-0xd0]
10077f530:     	stp	xzr, xzr, [x29, #-0x98]
10077f534:     	stur	xzr, [x29, #-0xa0]
10077f538:     	b	0x10077f794 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x302c>
10077f53c:     	ldr	x8, [x20, #0x8]
10077f540:     	ldr	x8, [x8, #0x30]
10077f544:     	mov	x0, x20
10077f548:     	blr	x8
10077f54c:     	mov	w20, #0x53              ; =83
10077f550:     	b	0x10077edc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2660>
10077f554:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10077f558:     	add	x0, x0, #0x9c7
10077f55c:     	ldr	x1, [sp, #0xe8]
10077f560:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10077f564:     	ldr	x0, [sp, #0x118]
10077f568:     	bl	0x10077a018 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10077f56c:     	tbz	w0, #0x0, 0x10077f75c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2ff4>
10077f570:     	cbz	x21, 0x10077f594 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2e2c>
10077f574:     	ldr	x8, [x21]
10077f578:     	subs	x8, x8, #0x1
10077f57c:     	str	x8, [x21]
10077f580:     	b.ne	0x10077f594 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2e2c>
10077f584:     	ldr	x8, [x21, #0x8]
10077f588:     	ldr	x8, [x8, #0x30]
10077f58c:     	mov	x0, x21
10077f590:     	blr	x8
10077f594:     	ldr	x9, [sp, #0xe8]
10077f598:     	ldr	x8, [x9]
10077f59c:     	subs	x8, x8, #0x1
10077f5a0:     	str	x8, [x9]
10077f5a4:     	b.ne	0x10077f5b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2e50>
10077f5a8:     	ldr	x0, [sp, #0xe8]
10077f5ac:     	ldr	x8, [x0, #0x8]
10077f5b0:     	ldr	x8, [x8, #0x30]
10077f5b4:     	blr	x8
10077f5b8:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
10077f5bc:     	add	x21, x21, #0x758
10077f5c0:     	ldr	x1, [x21]
10077f5c4:     	ldr	x0, [sp, #0xd0]
10077f5c8:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10077f5cc:     	cmn	w0, #0x1
10077f5d0:     	b.eq	0x10077f814 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x30ac>
10077f5d4:     	cmp	w0, #0x1
10077f5d8:     	b.eq	0x10077f5e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2e7c>
10077f5dc:     	adrp	x21, 0x102601000 <__MergedGlobals.99+0x290>
10077f5e0:     	add	x21, x21, #0x760
10077f5e4:     	ldr	x9, [x21]
10077f5e8:     	ldr	x8, [x9]
10077f5ec:     	add	x8, x8, #0x1
10077f5f0:     	str	x9, [sp, #0xe8]
10077f5f4:     	str	x8, [x9]
10077f5f8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077f5fc:     	ldr	x22, [x8, #0x768]
10077f600:     	ldr	x0, [sp, #0x118]
10077f604:     	mov	w1, #0x3                ; =3
10077f608:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10077f60c:     	mov	x21, x0
10077f610:     	ldr	x8, [x22]
10077f614:     	add	x8, x8, #0x1
10077f618:     	str	x8, [x22]
10077f61c:     	str	x22, [x0, #0x18]
10077f620:     	bl	0x10077fce0 <_module_var_accessor_backend$services$canvas_mcp_codex_config$NAME>
10077f624:     	cbz	x0, 0x10077fc14 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x34ac>
10077f628:     	mov	x1, x0
10077f62c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10077f630:     	add	x8, x8, #0xf78
10077f634:     	ldr	x2, [x8, #0x48]
10077f638:     	ldr	x0, [sp, #0x118]
10077f63c:     	bl	0x10241882c <_BUILTIN_FORMAT>
10077f640:     	cbz	x0, 0x10077f858 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x30f0>
10077f644:     	str	x0, [x21, #0x20]
10077f648:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077f64c:     	ldr	x8, [x8, #0x5f8]
10077f650:     	ldr	x9, [x8]
10077f654:     	add	x9, x9, #0x1
10077f658:     	str	x9, [x8]
10077f65c:     	str	x8, [x21, #0x28]
10077f660:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10077f664:     	add	x8, x8, #0xf78
10077f668:     	ldr	x0, [x8, #0x48]
10077f66c:     	mov	x1, x21
10077f670:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
10077f674:     	mov	x20, x0
10077f678:     	ldr	x8, [x21]
10077f67c:     	subs	x8, x8, #0x1
10077f680:     	str	x8, [x21]
10077f684:     	b.ne	0x10077f698 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2f30>
10077f688:     	ldr	x8, [x21, #0x8]
10077f68c:     	ldr	x8, [x8, #0x30]
10077f690:     	mov	x0, x21
10077f694:     	blr	x8
10077f698:     	ldr	x22, [sp, #0x118]
10077f69c:     	mov	x0, x22
10077f6a0:     	mov	w1, #0x1                ; =1
10077f6a4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10077f6a8:     	mov	x21, x0
10077f6ac:     	str	x20, [x0, #0x18]
10077f6b0:     	mov	x0, x22
10077f6b4:     	mov	w1, #0x2                ; =2
10077f6b8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10077f6bc:     	mov	x20, x0
10077f6c0:     	str	x21, [x0, #0x18]
10077f6c4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077f6c8:     	ldr	x2, [x8, #0x608]
10077f6cc:     	mov	x0, x22
10077f6d0:     	ldr	x1, [sp, #0xc8]
10077f6d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077f6d8:     	cbz	x0, 0x10077f71c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2fb4>
10077f6dc:     	mov	x21, x0
10077f6e0:     	mov	w8, #0x59               ; =89
10077f6e4:     	str	w8, [x24, #0x28]
10077f6e8:     	ldr	x0, [sp, #0x118]
10077f6ec:     	mov	x1, x21
10077f6f0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10077f6f4:     	mov	x25, x0
10077f6f8:     	ldr	x8, [x21]
10077f6fc:     	subs	x8, x8, #0x1
10077f700:     	str	x8, [x21]
10077f704:     	b.ne	0x10077f718 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2fb0>
10077f708:     	ldr	x8, [x21, #0x8]
10077f70c:     	ldr	x8, [x8, #0x30]
10077f710:     	mov	x0, x21
10077f714:     	blr	x8
10077f718:     	cbnz	x25, 0x10077f8b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3150>
10077f71c:     	ldr	x8, [sp, #0x118]
10077f720:     	ldur	x11, [x8, #0x60]
10077f724:     	ldr	x10, [sp, #0x118]
10077f728:     	ldp	x8, x9, [x10, #0x68]
10077f72c:     	stp	x11, x8, [x29, #-0xa0]
10077f730:     	stur	x9, [x29, #-0x90]
10077f734:     	stp	xzr, xzr, [x10, #0x68]
10077f738:     	stur	xzr, [x10, #0x60]
10077f73c:     	ldr	x8, [x20]
10077f740:     	subs	x8, x8, #0x1
10077f744:     	str	x8, [x20]
10077f748:     	b.ne	0x10077f894 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x312c>
10077f74c:     	ldr	x8, [x20, #0x8]
10077f750:     	ldr	x8, [x8, #0x30]
10077f754:     	mov	x0, x20
10077f758:     	b	0x10077f890 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3128>
10077f75c:     	ldr	x9, [sp, #0x118]
10077f760:     	ldr	q0, [x9, #0x60]
10077f764:     	stur	q0, [x29, #-0xa0]
10077f768:     	ldr	x8, [x9, #0x70]
10077f76c:     	stp	xzr, xzr, [x9, #0x68]
10077f770:     	stur	xzr, [x9, #0x60]
10077f774:     	stur	x8, [x29, #-0xd0]
10077f778:     	ldur	q0, [x29, #-0xa0]
10077f77c:     	stur	q0, [x29, #-0xe0]
10077f780:     	stp	xzr, xzr, [x29, #-0x98]
10077f784:     	stur	xzr, [x29, #-0xa0]
10077f788:     	mov	w20, #0x56              ; =86
10077f78c:     	str	x21, [sp, #0xa0]
10077f790:     	cbz	x21, 0x10077f7b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3050>
10077f794:     	ldr	x9, [sp, #0xa0]
10077f798:     	ldr	x8, [x9]
10077f79c:     	subs	x8, x8, #0x1
10077f7a0:     	str	x8, [x9]
10077f7a4:     	b.ne	0x10077f7b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3050>
10077f7a8:     	ldr	x0, [sp, #0xa0]
10077f7ac:     	ldr	x8, [x0, #0x8]
10077f7b0:     	ldr	x8, [x8, #0x30]
10077f7b4:     	blr	x8
10077f7b8:     	ldr	x9, [sp, #0xe8]
10077f7bc:     	ldr	x8, [x9]
10077f7c0:     	subs	x8, x8, #0x1
10077f7c4:     	str	x8, [x9]
10077f7c8:     	b.ne	0x10077f7dc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3074>
10077f7cc:     	ldr	x0, [sp, #0xe8]
10077f7d0:     	ldr	x8, [x0, #0x8]
10077f7d4:     	ldr	x8, [x8, #0x30]
10077f7d8:     	blr	x8
10077f7dc:     	mov	x17, #0x0               ; =0
10077f7e0:     	mov	x16, #0x0               ; =0
10077f7e4:     	ldur	q0, [x29, #-0xe0]
10077f7e8:     	stur	q0, [x29, #-0xa0]
10077f7ec:     	ldur	x8, [x29, #-0xd0]
10077f7f0:     	stur	x8, [x29, #-0x90]
10077f7f4:     	ldp	x11, x28, [sp, #0xc8]
10077f7f8:     	ldp	x10, x25, [sp, #0xf0]
10077f7fc:     	ldr	x21, [sp, #0xe0]
10077f800:     	ldp	x12, x9, [sp, #0xb0]
10077f804:     	ldp	x14, x13, [sp, #0x100]
10077f808:     	ldr	x15, [sp, #0xc0]
10077f80c:     	mov	x1, x20
10077f810:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077f814:     	mov	x17, #0x0               ; =0
10077f818:     	mov	x16, #0x0               ; =0
10077f81c:     	ldr	x9, [sp, #0x118]
10077f820:     	ldr	q0, [x9, #0x60]
10077f824:     	stur	q0, [x29, #-0xa0]
10077f828:     	ldr	x8, [x9, #0x70]
10077f82c:     	stur	x8, [x29, #-0x90]
10077f830:     	stp	xzr, xzr, [x9, #0x68]
10077f834:     	stur	xzr, [x9, #0x60]
10077f838:     	mov	w1, #0x58               ; =88
10077f83c:     	ldp	x11, x28, [sp, #0xc8]
10077f840:     	ldp	x10, x25, [sp, #0xf0]
10077f844:     	ldr	x21, [sp, #0xe0]
10077f848:     	ldp	x12, x9, [sp, #0xb0]
10077f84c:     	ldp	x14, x13, [sp, #0x100]
10077f850:     	ldr	x15, [sp, #0xc0]
10077f854:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077f858:     	ldr	x9, [sp, #0x118]
10077f85c:     	ldr	q0, [x9, #0x60]
10077f860:     	stur	q0, [x29, #-0xa0]
10077f864:     	ldr	x8, [x9, #0x70]
10077f868:     	stur	x8, [x29, #-0x90]
10077f86c:     	stp	xzr, xzr, [x9, #0x68]
10077f870:     	stur	xzr, [x9, #0x60]
10077f874:     	ldr	x8, [x21]
10077f878:     	subs	x8, x8, #0x1
10077f87c:     	str	x8, [x21]
10077f880:     	b.ne	0x10077f894 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x312c>
10077f884:     	ldr	x8, [x21, #0x8]
10077f888:     	ldr	x8, [x8, #0x30]
10077f88c:     	mov	x0, x21
10077f890:     	blr	x8
10077f894:     	mov	x17, #0x0               ; =0
10077f898:     	mov	w1, #0x59               ; =89
10077f89c:     	ldp	x11, x28, [sp, #0xc8]
10077f8a0:     	ldp	x10, x25, [sp, #0xf0]
10077f8a4:     	ldp	x21, x16, [sp, #0xe0]
10077f8a8:     	ldp	x12, x9, [sp, #0xb0]
10077f8ac:     	ldp	x14, x13, [sp, #0x100]
10077f8b0:     	ldr	x15, [sp, #0xc0]
10077f8b4:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077f8b8:     	mov	x0, x25
10077f8bc:     	bl	0x10249b590 <_MAKE_ITERATOR>
10077f8c0:     	mov	x22, x0
10077f8c4:     	ldr	x8, [x25]
10077f8c8:     	subs	x8, x8, #0x1
10077f8cc:     	str	x8, [x25]
10077f8d0:     	b.ne	0x10077f8e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x317c>
10077f8d4:     	ldr	x8, [x25, #0x8]
10077f8d8:     	ldr	x8, [x8, #0x30]
10077f8dc:     	mov	x0, x25
10077f8e0:     	blr	x8
10077f8e4:     	cbz	x22, 0x10077f71c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x2fb4>
10077f8e8:     	mov	x0, x22
10077f8ec:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
10077f8f0:     	stur	x0, [x29, #-0x80]
10077f8f4:     	sub	x0, x29, #0x80
10077f8f8:     	bl	0x1007804bc <_MAKE_GENERATOR_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config$$$genexpr__1_genexpr>
10077f8fc:     	mov	x21, x0
10077f900:     	ldr	x8, [x22]
10077f904:     	subs	x8, x8, #0x1
10077f908:     	str	x8, [x22]
10077f90c:     	b.ne	0x10077f920 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x31b8>
10077f910:     	ldr	x8, [x22, #0x8]
10077f914:     	ldr	x8, [x8, #0x30]
10077f918:     	mov	x0, x22
10077f91c:     	blr	x8
10077f920:     	str	x21, [x20, #0x20]
10077f924:     	stur	x20, [x29, #-0x80]
10077f928:     	sub	x1, x29, #0x80
10077f92c:     	ldr	x0, [sp, #0x118]
10077f930:     	bl	0x102489774 <_impl___main__$$$helper_function__unpack_list>
10077f934:     	cbz	x0, 0x10077fbb0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3448>
10077f938:     	mov	x20, x0
10077f93c:     	ldr	x0, [sp, #0xc0]
10077f940:     	stur	x0, [x29, #-0x80]
10077f944:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
10077f948:     	cbz	w0, 0x10077f9f0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3288>
10077f94c:     	cmn	w0, #0x1
10077f950:     	b.eq	0x10077fb68 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3400>
10077f954:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077f958:     	ldr	x2, [x8, #0x770]
10077f95c:     	ldr	x0, [sp, #0x118]
10077f960:     	ldr	x1, [sp, #0xc0]
10077f964:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10077f968:     	cbz	x0, 0x10077fb68 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3400>
10077f96c:     	mov	x22, x0
10077f970:     	mov	w8, #0x5a               ; =90
10077f974:     	str	w8, [x24, #0x28]
10077f978:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077f97c:     	ldr	x2, [x8, #0x778]
10077f980:     	ldr	x0, [sp, #0x118]
10077f984:     	mov	x1, x22
10077f988:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10077f98c:     	mov	x21, x0
10077f990:     	ldr	x8, [x22]
10077f994:     	subs	x8, x8, #0x1
10077f998:     	str	x8, [x22]
10077f99c:     	b.ne	0x10077f9b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3248>
10077f9a0:     	ldr	x8, [x22, #0x8]
10077f9a4:     	ldr	x8, [x8, #0x30]
10077f9a8:     	mov	x0, x22
10077f9ac:     	blr	x8
10077f9b0:     	cbz	x21, 0x10077fb68 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3400>
10077f9b4:     	mov	x0, x21
10077f9b8:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
10077f9bc:     	mov	x22, x0
10077f9c0:     	ldr	x8, [x21]
10077f9c4:     	subs	x8, x8, #0x1
10077f9c8:     	str	x8, [x21]
10077f9cc:     	b.ne	0x10077f9e0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3278>
10077f9d0:     	ldr	x8, [x21, #0x8]
10077f9d4:     	ldr	x8, [x8, #0x30]
10077f9d8:     	mov	x0, x21
10077f9dc:     	blr	x8
10077f9e0:     	ldr	x0, [sp, #0xe8]
10077f9e4:     	cbz	w22, 0x10077f9fc <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3294>
10077f9e8:     	cmn	w22, #0x1
10077f9ec:     	b.eq	0x10077fb68 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3400>
10077f9f0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10077f9f4:     	add	x8, x8, #0xf78
10077f9f8:     	ldr	x0, [x8, #0x48]
10077f9fc:     	ldr	x21, [sp, #0xe8]
10077fa00:     	mov	x1, x21
10077fa04:     	bl	0x102576b5c <_BINARY_OPERATION_ADD_OBJECT_UNICODE_UNICODE>
10077fa08:     	mov	x22, x0
10077fa0c:     	ldr	x0, [sp, #0x118]
10077fa10:     	mov	x1, x21
10077fa14:     	mov	x2, x20
10077fa18:     	bl	0x10241624c <_UNICODE_JOIN>
10077fa1c:     	cbz	x0, 0x10077fbd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x346c>
10077fa20:     	mov	x21, x0
10077fa24:     	mov	x0, x22
10077fa28:     	mov	x1, x21
10077fa2c:     	bl	0x102576b5c <_BINARY_OPERATION_ADD_OBJECT_UNICODE_UNICODE>
10077fa30:     	mov	x25, x0
10077fa34:     	ldr	x8, [x22]
10077fa38:     	subs	x8, x8, #0x1
10077fa3c:     	str	x8, [x22]
10077fa40:     	b.ne	0x10077fa54 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x32ec>
10077fa44:     	ldr	x8, [x22, #0x8]
10077fa48:     	ldr	x8, [x8, #0x30]
10077fa4c:     	mov	x0, x22
10077fa50:     	blr	x8
10077fa54:     	ldr	x8, [x21]
10077fa58:     	subs	x8, x8, #0x1
10077fa5c:     	str	x8, [x21]
10077fa60:     	b.ne	0x10077fa74 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x330c>
10077fa64:     	ldr	x8, [x21, #0x8]
10077fa68:     	ldr	x8, [x8, #0x30]
10077fa6c:     	mov	x0, x21
10077fa70:     	blr	x8
10077fa74:     	mov	x0, x25
10077fa78:     	ldr	x1, [sp, #0xe8]
10077fa7c:     	bl	0x102576b5c <_BINARY_OPERATION_ADD_OBJECT_UNICODE_UNICODE>
10077fa80:     	mov	x21, x0
10077fa84:     	ldr	x8, [x25]
10077fa88:     	subs	x8, x8, #0x1
10077fa8c:     	str	x8, [x25]
10077fa90:     	b.ne	0x10077faa4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x333c>
10077fa94:     	ldr	x8, [x25, #0x8]
10077fa98:     	ldr	x8, [x8, #0x30]
10077fa9c:     	mov	x0, x25
10077faa0:     	blr	x8
10077faa4:     	sub	x0, x29, #0x80
10077faa8:     	mov	x1, x21
10077faac:     	bl	0x10257a640 <_INPLACE_OPERATION_ADD_OBJECT_UNICODE>
10077fab0:     	mov	x22, x0
10077fab4:     	ldr	x8, [x21]
10077fab8:     	subs	x8, x8, #0x1
10077fabc:     	str	x8, [x21]
10077fac0:     	b.ne	0x10077fad4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x336c>
10077fac4:     	ldr	x8, [x21, #0x8]
10077fac8:     	ldr	x8, [x8, #0x30]
10077facc:     	mov	x0, x21
10077fad0:     	blr	x8
10077fad4:     	tbz	w22, #0x0, 0x10077fb68 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3400>
10077fad8:     	ldur	x25, [x29, #-0x80]
10077fadc:     	bl	0x10077c240 <_module_var_accessor_backend$services$canvas_mcp_codex_config$tomllib>
10077fae0:     	cbz	x0, 0x10077fcc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3560>
10077fae4:     	mov	x1, x0
10077fae8:     	mov	w8, #0x5c               ; =92
10077faec:     	str	w8, [x24, #0x28]
10077faf0:     	ldr	x2, [x28, #0x648]
10077faf4:     	ldr	x0, [sp, #0x118]
10077faf8:     	mov	x3, x25
10077fafc:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10077fb00:     	cbz	x0, 0x10077fb44 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x33dc>
10077fb04:     	mov	x21, x0
10077fb08:     	ldr	x1, [sp, #0x110]
10077fb0c:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
10077fb10:     	mov	x22, x0
10077fb14:     	ldr	x8, [x21]
10077fb18:     	subs	x8, x8, #0x1
10077fb1c:     	str	x8, [x21]
10077fb20:     	b.ne	0x10077fb34 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x33cc>
10077fb24:     	ldr	x8, [x21, #0x8]
10077fb28:     	ldr	x8, [x8, #0x30]
10077fb2c:     	mov	x0, x21
10077fb30:     	blr	x8
10077fb34:     	cmp	w22, #0x1
10077fb38:     	b.eq	0x10077fc3c <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x34d4>
10077fb3c:     	cmn	w22, #0x1
10077fb40:     	b.ne	0x10077fc94 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x352c>
10077fb44:     	ldr	x9, [sp, #0x118]
10077fb48:     	ldr	q0, [x9, #0x60]
10077fb4c:     	stur	q0, [x29, #-0xa0]
10077fb50:     	ldr	x8, [x9, #0x70]
10077fb54:     	stur	x8, [x29, #-0x90]
10077fb58:     	stp	xzr, xzr, [x9, #0x68]
10077fb5c:     	stur	xzr, [x9, #0x60]
10077fb60:     	mov	w1, #0x5c               ; =92
10077fb64:     	b	0x10077fc78 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3510>
10077fb68:     	ldr	x9, [sp, #0x118]
10077fb6c:     	ldr	q0, [x9, #0x60]
10077fb70:     	stur	q0, [x29, #-0xa0]
10077fb74:     	ldr	x8, [x9, #0x70]
10077fb78:     	stur	x8, [x29, #-0x90]
10077fb7c:     	stp	xzr, xzr, [x9, #0x68]
10077fb80:     	stur	xzr, [x9, #0x60]
10077fb84:     	mov	w1, #0x5a               ; =90
10077fb88:     	ldp	x11, x28, [sp, #0xc8]
10077fb8c:     	ldr	x10, [sp, #0xf0]
10077fb90:     	ldr	x21, [sp, #0xe0]
10077fb94:     	ldp	x12, x9, [sp, #0xb0]
10077fb98:     	ldp	x14, x13, [sp, #0x100]
10077fb9c:     	ldr	x15, [sp, #0xc0]
10077fba0:     	ldr	x25, [sp, #0xf8]
10077fba4:     	ldr	x16, [sp, #0xe8]
10077fba8:     	mov	x17, x20
10077fbac:     	b	0x10077cdec <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x684>
10077fbb0:     	mov	x17, #0x0               ; =0
10077fbb4:     	ldr	x9, [sp, #0x118]
10077fbb8:     	ldr	q0, [x9, #0x60]
10077fbbc:     	stur	q0, [x29, #-0xa0]
10077fbc0:     	ldr	x8, [x9, #0x70]
10077fbc4:     	stur	x8, [x29, #-0x90]
10077fbc8:     	stp	xzr, xzr, [x9, #0x68]
10077fbcc:     	stur	xzr, [x9, #0x60]
10077fbd0:     	b	0x10077f898 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3130>
10077fbd4:     	ldr	x9, [sp, #0x118]
10077fbd8:     	ldr	q0, [x9, #0x60]
10077fbdc:     	stur	q0, [x29, #-0xa0]
10077fbe0:     	ldr	x8, [x9, #0x70]
10077fbe4:     	stur	x8, [x29, #-0x90]
10077fbe8:     	stp	xzr, xzr, [x9, #0x68]
10077fbec:     	stur	xzr, [x9, #0x60]
10077fbf0:     	ldr	x8, [x22]
10077fbf4:     	subs	x8, x8, #0x1
10077fbf8:     	str	x8, [x22]
10077fbfc:     	b.ne	0x10077fb84 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x341c>
10077fc00:     	ldr	x8, [x22, #0x8]
10077fc04:     	ldr	x8, [x8, #0x30]
10077fc08:     	mov	x0, x22
10077fc0c:     	blr	x8
10077fc10:     	b	0x10077fb84 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x341c>
10077fc14:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077fc18:     	ldr	x2, [x8, #0x698]
10077fc1c:     	sub	x1, x29, #0xa0
10077fc20:     	ldr	x0, [sp, #0x118]
10077fc24:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10077fc28:     	ldr	x8, [x21]
10077fc2c:     	subs	x8, x8, #0x1
10077fc30:     	str	x8, [x21]
10077fc34:     	b.ne	0x10077f894 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x312c>
10077fc38:     	b	0x10077f884 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x311c>
10077fc3c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077fc40:     	ldr	x2, [x8, #0x780]
10077fc44:     	mov	w8, #0x5d               ; =93
10077fc48:     	str	w8, [x24, #0x28]
10077fc4c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10077fc50:     	ldr	x8, [x8, #0x1e8]
10077fc54:     	ldr	x1, [x8]
10077fc58:     	ldr	x21, [sp, #0x118]
10077fc5c:     	mov	x0, x21
10077fc60:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10077fc64:     	stur	x0, [x29, #-0xa0]
10077fc68:     	sub	x1, x29, #0xa0
10077fc6c:     	mov	x0, x21
10077fc70:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10077fc74:     	mov	w1, #0x5d               ; =93
10077fc78:     	ldp	x11, x28, [sp, #0xc8]
10077fc7c:     	ldr	x10, [sp, #0xf0]
10077fc80:     	ldr	x21, [sp, #0xe0]
10077fc84:     	ldp	x12, x9, [sp, #0xb0]
10077fc88:     	ldp	x14, x13, [sp, #0x100]
10077fc8c:     	mov	x15, x25
10077fc90:     	b	0x10077fba0 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x3438>
10077fc94:     	ldr	x8, [sp, #0x118]
10077fc98:     	ldr	x0, [x8, #0x38]
10077fc9c:     	bl	0x100777f1c <_popFrameStack>
10077fca0:     	mov	x22, x25
10077fca4:     	ldr	x8, [x25]
10077fca8:     	add	x8, x8, #0x1
10077fcac:     	str	x8, [x25]
10077fcb0:     	ldr	x9, [sp, #0xd8]
10077fcb4:     	ldr	x8, [x9]
10077fcb8:     	subs	x8, x8, #0x1
10077fcbc:     	str	x8, [x9]
10077fcc0:     	b.ne	0x10077e2c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1b5c>
10077fcc4:     	b	0x10077e2b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x1b4c>
10077fcc8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10077fccc:     	ldr	x2, [x8, #0x640]
10077fcd0:     	sub	x1, x29, #0xa0
10077fcd4:     	ldr	x0, [sp, #0x118]
10077fcd8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10077fcdc:     	b	0x10077fb60 <_impl_backend$services$canvas_mcp_codex_config$$$function__4_merge_codex_config+0x33f8>

0000000100781054 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__>:
100781054:     	sub	sp, sp, #0x90
100781058:     	stp	x28, x27, [sp, #0x30]
10078105c:     	stp	x26, x25, [sp, #0x40]
100781060:     	stp	x24, x23, [sp, #0x50]
100781064:     	stp	x22, x21, [sp, #0x60]
100781068:     	stp	x20, x19, [sp, #0x70]
10078106c:     	stp	x29, x30, [sp, #0x80]
100781070:     	add	x29, sp, #0x80
100781074:     	mov	x21, x0
100781078:     	ldp	x20, x19, [x2]
10078107c:     	stp	xzr, xzr, [sp, #0x10]
100781080:     	str	xzr, [sp, #0x20]
100781084:     	adrp	x25, 0x102601000 <__MergedGlobals.99+0x290>
100781088:     	ldr	x22, [x25, #0x4d8]
10078108c:     	cbz	x22, 0x1007810cc <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x78>
100781090:     	ldr	x8, [x22]
100781094:     	cmp	x8, #0x2
100781098:     	b.lt	0x1007810a8 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x54>
10078109c:     	sub	x8, x8, #0x1
1007810a0:     	str	x8, [x22]
1007810a4:     	b	0x1007810cc <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x78>
1007810a8:     	ldr	x9, [x22, #0x10]
1007810ac:     	cbz	x9, 0x1007810f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0xa0>
1007810b0:     	subs	x8, x8, #0x1
1007810b4:     	str	x8, [x22]
1007810b8:     	b.ne	0x1007810cc <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x78>
1007810bc:     	ldr	x8, [x22, #0x8]
1007810c0:     	ldr	x8, [x8, #0x30]
1007810c4:     	mov	x0, x22
1007810c8:     	blr	x8
1007810cc:     	adrp	x23, 0x102601000 <__MergedGlobals.99+0x290>
1007810d0:     	add	x23, x23, #0x410
1007810d4:     	ldr	x1, [x23]
1007810d8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007810dc:     	ldr	x2, [x8, #0xa40]
1007810e0:     	mov	x0, x21
1007810e4:     	mov	w3, #0x10               ; =16
1007810e8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007810ec:     	mov	x22, x0
1007810f0:     	str	x0, [x23, #0xc8]
1007810f4:     	ldr	x9, [x21, #0x38]
1007810f8:     	add	x10, x22, #0x58
1007810fc:     	ldr	x8, [x9, #0x8]
100781100:     	str	x8, [x22, #0x88]
100781104:     	str	x10, [x9, #0x8]
100781108:     	cbz	x8, 0x100781154 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x100>
10078110c:     	ldrb	w9, [x8, #0x45]
100781110:     	cmp	w9, #0x1
100781114:     	b.eq	0x100781134 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0xe0>
100781118:     	ldr	x9, [x8, #0x38]
10078111c:     	ldr	x10, [x8, #0x20]
100781120:     	ldrsw	x11, [x10, #0xa8]
100781124:     	add	x10, x10, x11, lsl #1
100781128:     	add	x10, x10, #0xb8
10078112c:     	cmp	x9, x10
100781130:     	b.lo	0x100781154 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x100>
100781134:     	ldr	x9, [x22, #0x80]
100781138:     	cbz	x9, 0x100781154 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x100>
10078113c:     	ldr	x8, [x8, #0x28]
100781140:     	str	x8, [x9, #0x10]
100781144:     	cbz	x8, 0x100781154 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x100>
100781148:     	ldr	x9, [x8]
10078114c:     	add	x9, x9, #0x1
100781150:     	str	x9, [x8]
100781154:     	str	wzr, [x22, #0x40]
100781158:     	ldr	x8, [x22]
10078115c:     	add	x8, x8, #0x1
100781160:     	str	x8, [x22]
100781164:     	bl	0x100778a98 <_module_var_accessor_backend$services$canvas_mcp_codex_config$Path>
100781168:     	cbz	x0, 0x1007816d4 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x680>
10078116c:     	mov	x23, x0
100781170:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100781174:     	ldr	x8, [x8, #0x3a0]
100781178:     	cmp	x19, x8
10078117c:     	b.eq	0x100781210 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x1bc>
100781180:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100781184:     	ldr	x8, [x8, #0x380]
100781188:     	cmp	x19, x8
10078118c:     	b.eq	0x100781228 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x1d4>
100781190:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100781194:     	ldr	x8, [x8, #0x388]
100781198:     	cmp	x19, x8
10078119c:     	b.eq	0x100781228 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x1d4>
1007811a0:     	ldr	x8, [x19, #0x8]
1007811a4:     	ldr	x9, [x8, #0x60]
1007811a8:     	cbz	x9, 0x1007811cc <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x178>
1007811ac:     	ldr	x9, [x9, #0x48]
1007811b0:     	cbz	x9, 0x1007811cc <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x178>
1007811b4:     	mov	x0, x19
1007811b8:     	blr	x9
1007811bc:     	sxtw	x0, w0
1007811c0:     	cmp	x0, #0x0
1007811c4:     	b.gt	0x100781210 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x1bc>
1007811c8:     	b	0x100781224 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x1d0>
1007811cc:     	ldr	x9, [x8, #0x70]
1007811d0:     	cbz	x9, 0x1007811f0 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x19c>
1007811d4:     	ldr	x9, [x9]
1007811d8:     	cbz	x9, 0x1007811f0 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x19c>
1007811dc:     	mov	x0, x19
1007811e0:     	blr	x9
1007811e4:     	cmp	x0, #0x0
1007811e8:     	b.gt	0x100781210 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x1bc>
1007811ec:     	b	0x100781224 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x1d0>
1007811f0:     	ldr	x8, [x8, #0x68]
1007811f4:     	cbz	x8, 0x100781210 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x1bc>
1007811f8:     	ldr	x8, [x8]
1007811fc:     	cbz	x8, 0x100781210 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x1bc>
100781200:     	mov	x0, x19
100781204:     	blr	x8
100781208:     	cmp	x0, #0x0
10078120c:     	b.le	0x100781224 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x1d0>
100781210:     	ldr	x8, [x19]
100781214:     	add	x8, x8, #0x1
100781218:     	str	x8, [x19]
10078121c:     	mov	x24, x19
100781220:     	b	0x1007812e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x290>
100781224:     	cbnz	x0, 0x100781478 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x424>
100781228:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10078122c:     	ldr	x0, [x8, #0xa48]
100781230:     	ldr	x24, [x0, #0x20]
100781234:     	ldrb	w8, [x24, #0xa]
100781238:     	cbz	w8, 0x1007816ec <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x698>
10078123c:     	ldr	w8, [x24, #0xc]
100781240:     	cbz	w8, 0x100781264 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x210>
100781244:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100781248:     	ldr	w10, [x9, #0x9b8]
10078124c:     	cmp	w8, w10
100781250:     	b.ne	0x100781288 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x234>
100781254:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100781258:     	ldr	x0, [x8, #0x4e0]
10078125c:     	tbz	x0, #0x3f, 0x1007812ac <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x258>
100781260:     	b	0x10078172c <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x6d8>
100781264:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100781268:     	ldr	w8, [x9, #0x994]
10078126c:     	add	w10, w8, #0x1
100781270:     	str	w10, [x9, #0x994]
100781274:     	str	w8, [x24, #0xc]
100781278:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10078127c:     	ldr	w10, [x9, #0x9b8]
100781280:     	cmp	w8, w10
100781284:     	b.eq	0x100781254 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x200>
100781288:     	str	w8, [x9, #0x9b8]
10078128c:     	adrp	x26, 0x102601000 <__MergedGlobals.99+0x290>
100781290:     	add	x26, x26, #0x4e0
100781294:     	ldr	x1, [x26, #0x2b0]
100781298:     	ldr	x2, [x1, #0x18]
10078129c:     	mov	x0, x24
1007812a0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007812a4:     	str	x0, [x26]
1007812a8:     	tbnz	x0, #0x3f, 0x10078172c <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x6d8>
1007812ac:     	ldrb	w8, [x24, #0x9]
1007812b0:     	mov	w9, #0x1                ; =1
1007812b4:     	lsl	x8, x9, x8
1007812b8:     	add	x8, x24, x8
1007812bc:     	add	x26, x8, #0x20
1007812c0:     	add	x8, x26, x0, lsl #4
1007812c4:     	ldr	x1, [x8, #0x8]
1007812c8:     	cbz	x1, 0x100781700 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x6ac>
1007812cc:     	mov	w8, #0x63               ; =99
1007812d0:     	str	w8, [x22, #0x28]
1007812d4:     	mov	x0, x21
1007812d8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007812dc:     	mov	x24, x0
1007812e0:     	cbz	x0, 0x100781478 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x424>
1007812e4:     	mov	w8, #0x63               ; =99
1007812e8:     	str	w8, [x22, #0x28]
1007812ec:     	mov	x0, x21
1007812f0:     	mov	x1, x23
1007812f4:     	mov	x2, x24
1007812f8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007812fc:     	mov	x23, x0
100781300:     	ldr	x8, [x24]
100781304:     	subs	x8, x8, #0x1
100781308:     	str	x8, [x24]
10078130c:     	b.eq	0x100781318 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x2c4>
100781310:     	cbnz	x23, 0x10078132c <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x2d8>
100781314:     	b	0x100781478 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x424>
100781318:     	ldr	x8, [x24, #0x8]
10078131c:     	ldr	x8, [x8, #0x30]
100781320:     	mov	x0, x24
100781324:     	blr	x8
100781328:     	cbz	x23, 0x100781478 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x424>
10078132c:     	mov	w8, #0x63               ; =99
100781330:     	str	w8, [x22, #0x28]
100781334:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100781338:     	ldr	x2, [x8, #0x798]
10078133c:     	mov	x0, x21
100781340:     	mov	x1, x23
100781344:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100781348:     	mov	x24, x0
10078134c:     	ldr	x8, [x23]
100781350:     	subs	x8, x8, #0x1
100781354:     	str	x8, [x23]
100781358:     	b.eq	0x100781364 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x310>
10078135c:     	cbnz	x24, 0x100781378 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x324>
100781360:     	b	0x100781478 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x424>
100781364:     	ldr	x8, [x23, #0x8]
100781368:     	ldr	x8, [x8, #0x30]
10078136c:     	mov	x0, x23
100781370:     	blr	x8
100781374:     	cbz	x24, 0x100781478 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x424>
100781378:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10078137c:     	add	x8, x8, #0xf78
100781380:     	ldr	x2, [x8, #0x1d0]
100781384:     	mov	x0, x21
100781388:     	mov	x1, x20
10078138c:     	mov	x3, x24
100781390:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100781394:     	ldr	x8, [x24]
100781398:     	subs	x8, x8, #0x1
10078139c:     	str	x8, [x24]
1007813a0:     	b.eq	0x10078145c <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x408>
1007813a4:     	tbz	w0, #0x0, 0x100781478 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x424>
1007813a8:     	ldr	x8, [x21, #0x38]
1007813ac:     	ldr	x9, [x8, #0x8]
1007813b0:     	ldp	x21, x9, [x9, #0x28]
1007813b4:     	str	x9, [x8, #0x8]
1007813b8:     	mov	w8, #-0x1               ; =-1
1007813bc:     	str	w8, [x21, #0x40]
1007813c0:     	ldr	x0, [x21, #0x10]
1007813c4:     	cbz	x0, 0x1007813e8 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x394>
1007813c8:     	str	xzr, [x21, #0x10]
1007813cc:     	ldr	x8, [x0]
1007813d0:     	subs	x8, x8, #0x1
1007813d4:     	str	x8, [x0]
1007813d8:     	b.ne	0x1007813e8 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x394>
1007813dc:     	ldr	x8, [x0, #0x8]
1007813e0:     	ldr	x8, [x8, #0x30]
1007813e4:     	blr	x8
1007813e8:     	ldr	x8, [x21]
1007813ec:     	subs	x8, x8, #0x1
1007813f0:     	str	x8, [x21]
1007813f4:     	b.ne	0x100781408 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x3b4>
1007813f8:     	ldr	x8, [x21, #0x8]
1007813fc:     	ldr	x8, [x8, #0x30]
100781400:     	mov	x0, x21
100781404:     	blr	x8
100781408:     	str	xzr, [x21, #0x88]
10078140c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100781410:     	ldr	x8, [x8, #0x388]
100781414:     	ldr	x9, [x8]
100781418:     	add	x9, x9, #0x1
10078141c:     	str	x9, [x8]
100781420:     	ldr	x8, [x20]
100781424:     	subs	x8, x8, #0x1
100781428:     	str	x8, [x20]
10078142c:     	b.ne	0x100781440 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x3ec>
100781430:     	ldr	x8, [x20, #0x8]
100781434:     	ldr	x8, [x8, #0x30]
100781438:     	mov	x0, x20
10078143c:     	blr	x8
100781440:     	ldr	x8, [x19]
100781444:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100781448:     	ldr	x0, [x0, #0x388]
10078144c:     	subs	x8, x8, #0x1
100781450:     	str	x8, [x19]
100781454:     	b.ne	0x100781640 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x5ec>
100781458:     	b	0x100781628 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x5d4>
10078145c:     	ldr	x8, [x24, #0x8]
100781460:     	ldr	x8, [x8, #0x30]
100781464:     	mov	x23, x0
100781468:     	mov	x0, x24
10078146c:     	blr	x8
100781470:     	mov	x0, x23
100781474:     	tbnz	w0, #0x0, 0x1007813a8 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x354>
100781478:     	ldr	q0, [x21, #0x60]
10078147c:     	str	q0, [sp, #0x10]
100781480:     	ldr	x8, [x21, #0x70]
100781484:     	str	x8, [sp, #0x20]
100781488:     	stp	xzr, xzr, [x21, #0x68]
10078148c:     	str	xzr, [x21, #0x60]
100781490:     	ldr	x23, [sp, #0x20]
100781494:     	cbz	x23, 0x1007814cc <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x478>
100781498:     	ldr	x8, [x23, #0x18]
10078149c:     	cmp	x8, x22
1007814a0:     	b.eq	0x10078150c <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x4b8>
1007814a4:     	mov	x0, x22
1007814a8:     	mov	w1, #0x63               ; =99
1007814ac:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007814b0:     	str	x23, [x0, #0x10]
1007814b4:     	ldr	x8, [x23]
1007814b8:     	add	x8, x8, #0x1
1007814bc:     	str	x8, [x23]
1007814c0:     	ldr	x8, [sp, #0x20]
1007814c4:     	cbnz	x8, 0x1007814e0 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x48c>
1007814c8:     	b	0x100781508 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x4b4>
1007814cc:     	mov	x0, x22
1007814d0:     	mov	w1, #0x63               ; =99
1007814d4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007814d8:     	ldr	x8, [sp, #0x20]
1007814dc:     	cbz	x8, 0x100781508 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x4b4>
1007814e0:     	ldr	x9, [x8]
1007814e4:     	subs	x9, x9, #0x1
1007814e8:     	str	x9, [x8]
1007814ec:     	b.ne	0x100781508 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x4b4>
1007814f0:     	ldr	x9, [x8, #0x8]
1007814f4:     	ldr	x9, [x9, #0x30]
1007814f8:     	mov	x23, x0
1007814fc:     	mov	x0, x8
100781500:     	blr	x9
100781504:     	mov	x0, x23
100781508:     	str	x0, [sp, #0x20]
10078150c:     	stp	x20, x19, [sp]
100781510:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100781514:     	add	x1, x1, #0x9e6
100781518:     	mov	x0, x22
10078151c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100781520:     	ldr	x0, [x25, #0x4d8]
100781524:     	cmp	x22, x0
100781528:     	b.ne	0x10078154c <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x4f8>
10078152c:     	ldr	x8, [x0]
100781530:     	subs	x8, x8, #0x1
100781534:     	str	x8, [x0]
100781538:     	b.ne	0x100781548 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x4f4>
10078153c:     	ldr	x8, [x0, #0x8]
100781540:     	ldr	x8, [x8, #0x30]
100781544:     	blr	x8
100781548:     	str	xzr, [x25, #0x4d8]
10078154c:     	ldr	x8, [x21, #0x38]
100781550:     	ldr	x9, [x8, #0x8]
100781554:     	ldp	x22, x9, [x9, #0x28]
100781558:     	str	x9, [x8, #0x8]
10078155c:     	mov	w8, #-0x1               ; =-1
100781560:     	str	w8, [x22, #0x40]
100781564:     	ldr	x0, [x22, #0x10]
100781568:     	cbz	x0, 0x100781580 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x52c>
10078156c:     	str	xzr, [x22, #0x10]
100781570:     	ldr	x8, [x0]
100781574:     	subs	x8, x8, #0x1
100781578:     	str	x8, [x0]
10078157c:     	b.eq	0x100781660 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x60c>
100781580:     	ldr	x8, [x22]
100781584:     	subs	x8, x8, #0x1
100781588:     	str	x8, [x22]
10078158c:     	b.eq	0x10078167c <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x628>
100781590:     	str	xzr, [x22, #0x88]
100781594:     	ldr	x8, [x20]
100781598:     	subs	x8, x8, #0x1
10078159c:     	str	x8, [x20]
1007815a0:     	b.eq	0x1007816a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x64c>
1007815a4:     	ldr	x8, [x19]
1007815a8:     	subs	x8, x8, #0x1
1007815ac:     	str	x8, [x19]
1007815b0:     	b.eq	0x1007816c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x66c>
1007815b4:     	ldr	x8, [sp, #0x20]
1007815b8:     	ldp	x0, x20, [x21, #0x60]
1007815bc:     	ldr	x19, [x21, #0x70]
1007815c0:     	ldr	q0, [sp, #0x10]
1007815c4:     	str	q0, [x21, #0x60]
1007815c8:     	str	x8, [x21, #0x70]
1007815cc:     	cbz	x0, 0x1007815ec <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x598>
1007815d0:     	ldr	x8, [x0]
1007815d4:     	subs	x8, x8, #0x1
1007815d8:     	str	x8, [x0]
1007815dc:     	b.ne	0x1007815ec <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x598>
1007815e0:     	ldr	x8, [x0, #0x8]
1007815e4:     	ldr	x8, [x8, #0x30]
1007815e8:     	blr	x8
1007815ec:     	cbz	x20, 0x100781610 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x5bc>
1007815f0:     	ldr	x8, [x20]
1007815f4:     	subs	x8, x8, #0x1
1007815f8:     	str	x8, [x20]
1007815fc:     	b.ne	0x100781610 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x5bc>
100781600:     	ldr	x8, [x20, #0x8]
100781604:     	ldr	x8, [x8, #0x30]
100781608:     	mov	x0, x20
10078160c:     	blr	x8
100781610:     	mov	x0, #0x0                ; =0
100781614:     	cbz	x19, 0x100781640 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x5ec>
100781618:     	ldr	x8, [x19]
10078161c:     	subs	x8, x8, #0x1
100781620:     	str	x8, [x19]
100781624:     	b.ne	0x100781640 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x5ec>
100781628:     	ldr	x8, [x19, #0x8]
10078162c:     	ldr	x8, [x8, #0x30]
100781630:     	mov	x20, x0
100781634:     	mov	x0, x19
100781638:     	blr	x8
10078163c:     	mov	x0, x20
100781640:     	ldp	x29, x30, [sp, #0x80]
100781644:     	ldp	x20, x19, [sp, #0x70]
100781648:     	ldp	x22, x21, [sp, #0x60]
10078164c:     	ldp	x24, x23, [sp, #0x50]
100781650:     	ldp	x26, x25, [sp, #0x40]
100781654:     	ldp	x28, x27, [sp, #0x30]
100781658:     	add	sp, sp, #0x90
10078165c:     	ret
100781660:     	ldr	x8, [x0, #0x8]
100781664:     	ldr	x8, [x8, #0x30]
100781668:     	blr	x8
10078166c:     	ldr	x8, [x22]
100781670:     	subs	x8, x8, #0x1
100781674:     	str	x8, [x22]
100781678:     	b.ne	0x100781590 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x53c>
10078167c:     	ldr	x8, [x22, #0x8]
100781680:     	ldr	x8, [x8, #0x30]
100781684:     	mov	x0, x22
100781688:     	blr	x8
10078168c:     	str	xzr, [x22, #0x88]
100781690:     	ldr	x8, [x20]
100781694:     	subs	x8, x8, #0x1
100781698:     	str	x8, [x20]
10078169c:     	b.ne	0x1007815a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x550>
1007816a0:     	ldr	x8, [x20, #0x8]
1007816a4:     	ldr	x8, [x8, #0x30]
1007816a8:     	mov	x0, x20
1007816ac:     	blr	x8
1007816b0:     	ldr	x8, [x19]
1007816b4:     	subs	x8, x8, #0x1
1007816b8:     	str	x8, [x19]
1007816bc:     	b.ne	0x1007815b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x560>
1007816c0:     	ldr	x8, [x19, #0x8]
1007816c4:     	ldr	x8, [x8, #0x30]
1007816c8:     	mov	x0, x19
1007816cc:     	blr	x8
1007816d0:     	b	0x1007815b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x560>
1007816d4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007816d8:     	ldr	x2, [x8, #0x558]
1007816dc:     	add	x1, sp, #0x10
1007816e0:     	mov	x0, x21
1007816e4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007816e8:     	b	0x100781490 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x43c>
1007816ec:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007816f0:     	ldr	x1, [x8, #0x790]
1007816f4:     	bl	0x100777884 <_GET_STRING_DICT_VALUE>
1007816f8:     	mov	x1, x0
1007816fc:     	b	0x100781728 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x6d4>
100781700:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
100781704:     	add	x27, x27, #0x4e0
100781708:     	ldr	x1, [x27, #0x2b0]
10078170c:     	ldr	x2, [x1, #0x18]
100781710:     	mov	x0, x24
100781714:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100781718:     	str	x0, [x27]
10078171c:     	tbnz	x0, #0x3f, 0x10078172c <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x6d8>
100781720:     	add	x8, x26, x0, lsl #4
100781724:     	ldr	x1, [x8, #0x8]
100781728:     	cbnz	x1, 0x1007812cc <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x278>
10078172c:     	add	x1, sp, #0x10
100781730:     	add	x2, sp, #0x28
100781734:     	mov	x0, x21
100781738:     	bl	0x10249be44 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__.cold.1>
10078173c:     	tbnz	w0, #0x0, 0x100781490 <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x43c>
100781740:     	ldr	x1, [sp, #0x28]
100781744:     	b	0x1007812cc <_impl_backend$services$canvas_mcp_codex_config$$$function__5___init__+0x278>

0000000100781748 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read>:
100781748:     	sub	sp, sp, #0x70
10078174c:     	stp	x26, x25, [sp, #0x20]
100781750:     	stp	x24, x23, [sp, #0x30]
100781754:     	stp	x22, x21, [sp, #0x40]
100781758:     	stp	x20, x19, [sp, #0x50]
10078175c:     	stp	x29, x30, [sp, #0x60]
100781760:     	add	x29, sp, #0x60
100781764:     	mov	x20, x0
100781768:     	ldr	x19, [x2]
10078176c:     	adrp	x24, 0x102601000 <__MergedGlobals.99+0x290>
100781770:     	ldr	x21, [x24, #0x4e8]
100781774:     	cbz	x21, 0x1007817b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x6c>
100781778:     	ldr	x8, [x21]
10078177c:     	cmp	x8, #0x2
100781780:     	b.lt	0x100781790 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x48>
100781784:     	sub	x8, x8, #0x1
100781788:     	str	x8, [x21]
10078178c:     	b	0x1007817b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x6c>
100781790:     	ldr	x9, [x21, #0x10]
100781794:     	cbz	x9, 0x1007817dc <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x94>
100781798:     	subs	x8, x8, #0x1
10078179c:     	str	x8, [x21]
1007817a0:     	b.ne	0x1007817b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x6c>
1007817a4:     	ldr	x8, [x21, #0x8]
1007817a8:     	ldr	x8, [x8, #0x30]
1007817ac:     	mov	x0, x21
1007817b0:     	blr	x8
1007817b4:     	adrp	x22, 0x102601000 <__MergedGlobals.99+0x290>
1007817b8:     	add	x22, x22, #0x420
1007817bc:     	ldr	x1, [x22]
1007817c0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007817c4:     	ldr	x2, [x8, #0xa40]
1007817c8:     	mov	x0, x20
1007817cc:     	mov	w3, #0x8                ; =8
1007817d0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007817d4:     	mov	x21, x0
1007817d8:     	str	x0, [x22, #0xc8]
1007817dc:     	ldr	x9, [x20, #0x38]
1007817e0:     	add	x10, x21, #0x58
1007817e4:     	ldr	x8, [x9, #0x8]
1007817e8:     	str	x8, [x21, #0x88]
1007817ec:     	str	x10, [x9, #0x8]
1007817f0:     	cbz	x8, 0x10078183c <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0xf4>
1007817f4:     	ldrb	w9, [x8, #0x45]
1007817f8:     	cmp	w9, #0x1
1007817fc:     	b.eq	0x10078181c <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0xd4>
100781800:     	ldr	x9, [x8, #0x38]
100781804:     	ldr	x10, [x8, #0x20]
100781808:     	ldrsw	x11, [x10, #0xa8]
10078180c:     	add	x10, x10, x11, lsl #1
100781810:     	add	x10, x10, #0xb8
100781814:     	cmp	x9, x10
100781818:     	b.lo	0x10078183c <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0xf4>
10078181c:     	ldr	x9, [x21, #0x80]
100781820:     	cbz	x9, 0x10078183c <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0xf4>
100781824:     	ldr	x8, [x8, #0x28]
100781828:     	str	x8, [x9, #0x10]
10078182c:     	cbz	x8, 0x10078183c <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0xf4>
100781830:     	ldr	x9, [x8]
100781834:     	add	x9, x9, #0x1
100781838:     	str	x9, [x8]
10078183c:     	str	wzr, [x21, #0x40]
100781840:     	ldr	x8, [x21]
100781844:     	add	x8, x8, #0x1
100781848:     	str	x8, [x21]
10078184c:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100781850:     	add	x25, x25, #0xf78
100781854:     	ldr	x2, [x25, #0x1d0]
100781858:     	mov	x0, x20
10078185c:     	mov	x1, x19
100781860:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100781864:     	cbz	x0, 0x100781964 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x21c>
100781868:     	mov	x23, x0
10078186c:     	mov	w8, #0x66               ; =102
100781870:     	str	w8, [x21, #0x28]
100781874:     	ldr	x2, [x25, #0x200]
100781878:     	mov	x0, x20
10078187c:     	mov	x1, x23
100781880:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100781884:     	mov	x22, x0
100781888:     	ldr	x8, [x23]
10078188c:     	subs	x8, x8, #0x1
100781890:     	str	x8, [x23]
100781894:     	b.eq	0x1007818a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x158>
100781898:     	cbnz	x22, 0x1007818b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x16c>
10078189c:     	b	0x100781964 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x21c>
1007818a0:     	ldr	x8, [x23, #0x8]
1007818a4:     	ldr	x8, [x8, #0x30]
1007818a8:     	mov	x0, x23
1007818ac:     	blr	x8
1007818b0:     	cbz	x22, 0x100781964 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x21c>
1007818b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007818b8:     	ldr	x8, [x8, #0x3a0]
1007818bc:     	cmp	x22, x8
1007818c0:     	b.eq	0x100781bd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x48c>
1007818c4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007818c8:     	ldr	x8, [x8, #0x380]
1007818cc:     	cmp	x22, x8
1007818d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007818d4:     	ldr	x8, [x8, #0x388]
1007818d8:     	ccmp	x22, x8, #0x4, ne
1007818dc:     	b.ne	0x100781b64 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x41c>
1007818e0:     	mov	w23, #0x1               ; =1
1007818e4:     	ldr	x8, [x22]
1007818e8:     	subs	x8, x8, #0x1
1007818ec:     	str	x8, [x22]
1007818f0:     	b.ne	0x100781be8 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x4a0>
1007818f4:     	ldr	x8, [x22, #0x8]
1007818f8:     	ldr	x8, [x8, #0x30]
1007818fc:     	mov	x0, x22
100781900:     	blr	x8
100781904:     	tbnz	w23, #0x0, 0x100781bec <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x4a4>
100781908:     	ldr	x2, [x25, #0x1d0]
10078190c:     	mov	x0, x20
100781910:     	mov	x1, x19
100781914:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100781918:     	cbz	x0, 0x100781964 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x21c>
10078191c:     	mov	x23, x0
100781920:     	mov	w8, #0x66               ; =102
100781924:     	str	w8, [x21, #0x28]
100781928:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078192c:     	ldr	x2, [x8, #0x7a0]
100781930:     	mov	x0, x20
100781934:     	mov	x1, x23
100781938:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10078193c:     	mov	x22, x0
100781940:     	ldr	x8, [x23]
100781944:     	subs	x8, x8, #0x1
100781948:     	str	x8, [x23]
10078194c:     	b.ne	0x100781960 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x218>
100781950:     	ldr	x8, [x23, #0x8]
100781954:     	ldr	x8, [x8, #0x30]
100781958:     	mov	x0, x23
10078195c:     	blr	x8
100781960:     	cbnz	x22, 0x100781bfc <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x4b4>
100781964:     	ldr	q0, [x20, #0x60]
100781968:     	str	q0, [sp, #0x10]
10078196c:     	ldr	x23, [x20, #0x70]
100781970:     	stp	xzr, xzr, [x20, #0x68]
100781974:     	str	xzr, [x20, #0x60]
100781978:     	cbz	x23, 0x1007819b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x270>
10078197c:     	ldr	x8, [x23, #0x18]
100781980:     	cmp	x8, x21
100781984:     	b.eq	0x1007819cc <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x284>
100781988:     	mov	x0, x21
10078198c:     	mov	w1, #0x66               ; =102
100781990:     	bl	0x102443930 <_MAKE_TRACEBACK>
100781994:     	mov	x22, x0
100781998:     	str	x23, [x0, #0x10]
10078199c:     	ldr	x8, [x23]
1007819a0:     	cbnz	x8, 0x1007819d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x288>
1007819a4:     	ldr	x8, [x23, #0x8]
1007819a8:     	ldr	x8, [x8, #0x30]
1007819ac:     	mov	x0, x23
1007819b0:     	blr	x8
1007819b4:     	b	0x1007819d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x288>
1007819b8:     	mov	x0, x21
1007819bc:     	mov	w1, #0x66               ; =102
1007819c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007819c4:     	mov	x22, x0
1007819c8:     	b	0x1007819d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x288>
1007819cc:     	mov	x22, x23
1007819d0:     	str	x19, [sp]
1007819d4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007819d8:     	add	x1, x1, #0xb26
1007819dc:     	mov	x0, x21
1007819e0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007819e4:     	ldr	x0, [x24, #0x4e8]
1007819e8:     	cmp	x21, x0
1007819ec:     	b.ne	0x100781a10 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x2c8>
1007819f0:     	ldr	x8, [x0]
1007819f4:     	subs	x8, x8, #0x1
1007819f8:     	str	x8, [x0]
1007819fc:     	b.ne	0x100781a0c <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x2c4>
100781a00:     	ldr	x8, [x0, #0x8]
100781a04:     	ldr	x8, [x8, #0x30]
100781a08:     	blr	x8
100781a0c:     	str	xzr, [x24, #0x4e8]
100781a10:     	ldr	x8, [x20, #0x38]
100781a14:     	ldr	x9, [x8, #0x8]
100781a18:     	ldp	x21, x9, [x9, #0x28]
100781a1c:     	str	x9, [x8, #0x8]
100781a20:     	mov	w8, #-0x1               ; =-1
100781a24:     	str	w8, [x21, #0x40]
100781a28:     	ldr	x0, [x21, #0x10]
100781a2c:     	cbz	x0, 0x100781a44 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x2fc>
100781a30:     	str	xzr, [x21, #0x10]
100781a34:     	ldr	x8, [x0]
100781a38:     	subs	x8, x8, #0x1
100781a3c:     	str	x8, [x0]
100781a40:     	b.eq	0x100781a84 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x33c>
100781a44:     	ldr	x8, [x21]
100781a48:     	subs	x8, x8, #0x1
100781a4c:     	str	x8, [x21]
100781a50:     	b.eq	0x100781aa0 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x358>
100781a54:     	str	xzr, [x21, #0x88]
100781a58:     	ldr	x8, [x19]
100781a5c:     	subs	x8, x8, #0x1
100781a60:     	str	x8, [x19]
100781a64:     	b.eq	0x100781ac4 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x37c>
100781a68:     	ldp	x0, x21, [x20, #0x60]
100781a6c:     	ldr	x19, [x20, #0x70]
100781a70:     	ldr	q0, [sp, #0x10]
100781a74:     	str	q0, [x20, #0x60]
100781a78:     	str	x22, [x20, #0x70]
100781a7c:     	cbnz	x0, 0x100781aec <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x3a4>
100781a80:     	b	0x100781b08 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x3c0>
100781a84:     	ldr	x8, [x0, #0x8]
100781a88:     	ldr	x8, [x8, #0x30]
100781a8c:     	blr	x8
100781a90:     	ldr	x8, [x21]
100781a94:     	subs	x8, x8, #0x1
100781a98:     	str	x8, [x21]
100781a9c:     	b.ne	0x100781a54 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x30c>
100781aa0:     	ldr	x8, [x21, #0x8]
100781aa4:     	ldr	x8, [x8, #0x30]
100781aa8:     	mov	x0, x21
100781aac:     	blr	x8
100781ab0:     	str	xzr, [x21, #0x88]
100781ab4:     	ldr	x8, [x19]
100781ab8:     	subs	x8, x8, #0x1
100781abc:     	str	x8, [x19]
100781ac0:     	b.ne	0x100781a68 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x320>
100781ac4:     	ldr	x8, [x19, #0x8]
100781ac8:     	ldr	x8, [x8, #0x30]
100781acc:     	mov	x0, x19
100781ad0:     	blr	x8
100781ad4:     	ldp	x0, x21, [x20, #0x60]
100781ad8:     	ldr	x19, [x20, #0x70]
100781adc:     	ldr	q0, [sp, #0x10]
100781ae0:     	str	q0, [x20, #0x60]
100781ae4:     	str	x22, [x20, #0x70]
100781ae8:     	cbz	x0, 0x100781b08 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x3c0>
100781aec:     	ldr	x8, [x0]
100781af0:     	subs	x8, x8, #0x1
100781af4:     	str	x8, [x0]
100781af8:     	b.ne	0x100781b08 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x3c0>
100781afc:     	ldr	x8, [x0, #0x8]
100781b00:     	ldr	x8, [x8, #0x30]
100781b04:     	blr	x8
100781b08:     	cbz	x21, 0x100781b2c <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x3e4>
100781b0c:     	ldr	x8, [x21]
100781b10:     	subs	x8, x8, #0x1
100781b14:     	str	x8, [x21]
100781b18:     	b.ne	0x100781b2c <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x3e4>
100781b1c:     	ldr	x8, [x21, #0x8]
100781b20:     	ldr	x8, [x8, #0x30]
100781b24:     	mov	x0, x21
100781b28:     	blr	x8
100781b2c:     	mov	x22, #0x0               ; =0
100781b30:     	cbz	x19, 0x100781b44 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x3fc>
100781b34:     	ldr	x8, [x19]
100781b38:     	subs	x8, x8, #0x1
100781b3c:     	str	x8, [x19]
100781b40:     	b.eq	0x100781c60 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x518>
100781b44:     	mov	x0, x22
100781b48:     	ldp	x29, x30, [sp, #0x60]
100781b4c:     	ldp	x20, x19, [sp, #0x50]
100781b50:     	ldp	x22, x21, [sp, #0x40]
100781b54:     	ldp	x24, x23, [sp, #0x30]
100781b58:     	ldp	x26, x25, [sp, #0x20]
100781b5c:     	add	sp, sp, #0x70
100781b60:     	ret
100781b64:     	ldr	x8, [x22, #0x8]
100781b68:     	ldr	x9, [x8, #0x60]
100781b6c:     	cbz	x9, 0x100781b90 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x448>
100781b70:     	ldr	x9, [x9, #0x48]
100781b74:     	cbz	x9, 0x100781b90 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x448>
100781b78:     	mov	x0, x22
100781b7c:     	blr	x9
100781b80:     	sxtw	x0, w0
100781b84:     	cmp	x0, #0x0
100781b88:     	b.gt	0x100781bd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x48c>
100781b8c:     	b	0x100781c9c <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x554>
100781b90:     	ldr	x9, [x8, #0x70]
100781b94:     	cbz	x9, 0x100781bb4 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x46c>
100781b98:     	ldr	x9, [x9]
100781b9c:     	cbz	x9, 0x100781bb4 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x46c>
100781ba0:     	mov	x0, x22
100781ba4:     	blr	x9
100781ba8:     	cmp	x0, #0x0
100781bac:     	b.gt	0x100781bd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x48c>
100781bb0:     	b	0x100781c9c <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x554>
100781bb4:     	ldr	x8, [x8, #0x68]
100781bb8:     	cbz	x8, 0x100781bd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x48c>
100781bbc:     	ldr	x8, [x8]
100781bc0:     	cbz	x8, 0x100781bd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x48c>
100781bc4:     	mov	x0, x22
100781bc8:     	blr	x8
100781bcc:     	cmp	x0, #0x0
100781bd0:     	b.le	0x100781c9c <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x554>
100781bd4:     	mov	w23, #0x0               ; =0
100781bd8:     	ldr	x8, [x22]
100781bdc:     	subs	x8, x8, #0x1
100781be0:     	str	x8, [x22]
100781be4:     	b.eq	0x1007818f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x1ac>
100781be8:     	tbz	w23, #0x0, 0x100781908 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x1c0>
100781bec:     	ldr	x22, [x25, #0x50]
100781bf0:     	ldr	x8, [x22]
100781bf4:     	add	x8, x8, #0x1
100781bf8:     	str	x8, [x22]
100781bfc:     	ldr	x8, [x20, #0x38]
100781c00:     	ldr	x9, [x8, #0x8]
100781c04:     	ldp	x20, x9, [x9, #0x28]
100781c08:     	str	x9, [x8, #0x8]
100781c0c:     	mov	w8, #-0x1               ; =-1
100781c10:     	str	w8, [x20, #0x40]
100781c14:     	ldr	x0, [x20, #0x10]
100781c18:     	cbz	x0, 0x100781c3c <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x4f4>
100781c1c:     	str	xzr, [x20, #0x10]
100781c20:     	ldr	x8, [x0]
100781c24:     	subs	x8, x8, #0x1
100781c28:     	str	x8, [x0]
100781c2c:     	b.ne	0x100781c3c <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x4f4>
100781c30:     	ldr	x8, [x0, #0x8]
100781c34:     	ldr	x8, [x8, #0x30]
100781c38:     	blr	x8
100781c3c:     	ldr	x8, [x20]
100781c40:     	subs	x8, x8, #0x1
100781c44:     	str	x8, [x20]
100781c48:     	b.eq	0x100781c74 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x52c>
100781c4c:     	str	xzr, [x20, #0x88]
100781c50:     	ldr	x8, [x19]
100781c54:     	subs	x8, x8, #0x1
100781c58:     	str	x8, [x19]
100781c5c:     	b.ne	0x100781b44 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x3fc>
100781c60:     	ldr	x8, [x19, #0x8]
100781c64:     	ldr	x8, [x8, #0x30]
100781c68:     	mov	x0, x19
100781c6c:     	blr	x8
100781c70:     	b	0x100781b44 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x3fc>
100781c74:     	ldr	x8, [x20, #0x8]
100781c78:     	ldr	x8, [x8, #0x30]
100781c7c:     	mov	x0, x20
100781c80:     	blr	x8
100781c84:     	str	xzr, [x20, #0x88]
100781c88:     	ldr	x8, [x19]
100781c8c:     	subs	x8, x8, #0x1
100781c90:     	str	x8, [x19]
100781c94:     	b.ne	0x100781b44 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x3fc>
100781c98:     	b	0x100781c60 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x518>
100781c9c:     	cbz	x0, 0x1007818e0 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x198>
100781ca0:     	ldr	q0, [x20, #0x60]
100781ca4:     	str	q0, [sp, #0x10]
100781ca8:     	ldr	x23, [x20, #0x70]
100781cac:     	stp	xzr, xzr, [x20, #0x68]
100781cb0:     	str	xzr, [x20, #0x60]
100781cb4:     	ldr	x8, [x22]
100781cb8:     	subs	x8, x8, #0x1
100781cbc:     	str	x8, [x22]
100781cc0:     	b.ne	0x100781978 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x230>
100781cc4:     	ldr	x8, [x22, #0x8]
100781cc8:     	ldr	x8, [x8, #0x30]
100781ccc:     	mov	x0, x22
100781cd0:     	blr	x8
100781cd4:     	b	0x100781978 <_impl_backend$services$canvas_mcp_codex_config$$$function__6__read+0x230>

0000000100781cd8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection>:
100781cd8:     	sub	sp, sp, #0xd0
100781cdc:     	stp	x28, x27, [sp, #0x70]
100781ce0:     	stp	x26, x25, [sp, #0x80]
100781ce4:     	stp	x24, x23, [sp, #0x90]
100781ce8:     	stp	x22, x21, [sp, #0xa0]
100781cec:     	stp	x20, x19, [sp, #0xb0]
100781cf0:     	stp	x29, x30, [sp, #0xc0]
100781cf4:     	add	x29, sp, #0xc0
100781cf8:     	mov	x20, x0
100781cfc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100781d00:     	ldr	x8, [x8, #0x10]
100781d04:     	ldr	x8, [x8]
100781d08:     	stur	x8, [x29, #-0x58]
100781d0c:     	ldr	x19, [x2]
100781d10:     	stp	xzr, xzr, [sp, #0x30]
100781d14:     	str	xzr, [sp, #0x40]
100781d18:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
100781d1c:     	ldr	x21, [x27, #0x4f0]
100781d20:     	cbz	x21, 0x100781d60 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x88>
100781d24:     	ldr	x8, [x21]
100781d28:     	cmp	x8, #0x2
100781d2c:     	b.lt	0x100781d3c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x64>
100781d30:     	sub	x8, x8, #0x1
100781d34:     	str	x8, [x21]
100781d38:     	b	0x100781d60 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x88>
100781d3c:     	ldr	x9, [x21, #0x10]
100781d40:     	cbz	x9, 0x100781d88 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xb0>
100781d44:     	subs	x8, x8, #0x1
100781d48:     	str	x8, [x21]
100781d4c:     	b.ne	0x100781d60 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x88>
100781d50:     	ldr	x8, [x21, #0x8]
100781d54:     	ldr	x8, [x8, #0x30]
100781d58:     	mov	x0, x21
100781d5c:     	blr	x8
100781d60:     	adrp	x22, 0x102601000 <__MergedGlobals.99+0x290>
100781d64:     	add	x22, x22, #0x438
100781d68:     	ldr	x1, [x22]
100781d6c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100781d70:     	ldr	x2, [x8, #0xa40]
100781d74:     	mov	x0, x20
100781d78:     	mov	w3, #0x28               ; =40
100781d7c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100781d80:     	mov	x21, x0
100781d84:     	str	x0, [x22, #0xb8]
100781d88:     	ldr	x9, [x20, #0x38]
100781d8c:     	add	x10, x21, #0x58
100781d90:     	ldr	x8, [x9, #0x8]
100781d94:     	str	x8, [x21, #0x88]
100781d98:     	str	x10, [x9, #0x8]
100781d9c:     	cbz	x8, 0x100781de8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x110>
100781da0:     	ldrb	w9, [x8, #0x45]
100781da4:     	cmp	w9, #0x1
100781da8:     	b.eq	0x100781dc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xf0>
100781dac:     	ldr	x9, [x8, #0x38]
100781db0:     	ldr	x10, [x8, #0x20]
100781db4:     	ldrsw	x11, [x10, #0xa8]
100781db8:     	add	x10, x10, x11, lsl #1
100781dbc:     	add	x10, x10, #0xb8
100781dc0:     	cmp	x9, x10
100781dc4:     	b.lo	0x100781de8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x110>
100781dc8:     	ldr	x9, [x21, #0x80]
100781dcc:     	cbz	x9, 0x100781de8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x110>
100781dd0:     	ldr	x8, [x8, #0x28]
100781dd4:     	str	x8, [x9, #0x10]
100781dd8:     	cbz	x8, 0x100781de8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x110>
100781ddc:     	ldr	x9, [x8]
100781de0:     	add	x9, x9, #0x1
100781de4:     	str	x9, [x8]
100781de8:     	str	wzr, [x21, #0x40]
100781dec:     	ldr	x8, [x21]
100781df0:     	add	x8, x8, #0x1
100781df4:     	str	x8, [x21]
100781df8:     	bl	0x10077c240 <_module_var_accessor_backend$services$canvas_mcp_codex_config$tomllib>
100781dfc:     	cbz	x0, 0x100782658 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x980>
100781e00:     	mov	x1, x0
100781e04:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100781e08:     	ldr	x2, [x8, #0x648]
100781e0c:     	mov	x0, x20
100781e10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100781e14:     	mov	x22, x0
100781e18:     	cbz	x0, 0x1007820a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3c8>
100781e1c:     	mov	w8, #0x69               ; =105
100781e20:     	str	w8, [x21, #0x28]
100781e24:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100781e28:     	ldr	x2, [x8, #0x7a8]
100781e2c:     	mov	x0, x20
100781e30:     	mov	x1, x19
100781e34:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100781e38:     	cbz	x0, 0x100781fd0 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x2f8>
100781e3c:     	mov	x23, x0
100781e40:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100781e44:     	ldr	x2, [x8, #0x7b0]
100781e48:     	mov	x0, x20
100781e4c:     	mov	x1, x23
100781e50:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100781e54:     	mov	x24, x0
100781e58:     	ldr	x8, [x23]
100781e5c:     	subs	x8, x8, #0x1
100781e60:     	str	x8, [x23]
100781e64:     	b.eq	0x100781e70 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x198>
100781e68:     	cbnz	x24, 0x100781e84 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1ac>
100781e6c:     	b	0x100781fd0 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x2f8>
100781e70:     	ldr	x8, [x23, #0x8]
100781e74:     	ldr	x8, [x8, #0x30]
100781e78:     	mov	x0, x23
100781e7c:     	blr	x8
100781e80:     	cbz	x24, 0x100781fd0 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x2f8>
100781e84:     	mov	w8, #0x69               ; =105
100781e88:     	str	w8, [x21, #0x28]
100781e8c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100781e90:     	ldr	x2, [x8, #0x7b8]
100781e94:     	mov	x0, x20
100781e98:     	mov	x1, x24
100781e9c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100781ea0:     	mov	x23, x0
100781ea4:     	ldr	x8, [x24]
100781ea8:     	subs	x8, x8, #0x1
100781eac:     	str	x8, [x24]
100781eb0:     	b.eq	0x100781fbc <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x2e4>
100781eb4:     	cbz	x23, 0x100781fd0 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x2f8>
100781eb8:     	mov	w8, #0x69               ; =105
100781ebc:     	str	w8, [x21, #0x28]
100781ec0:     	mov	x0, x20
100781ec4:     	mov	x1, x22
100781ec8:     	mov	x2, x23
100781ecc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100781ed0:     	mov	x24, x0
100781ed4:     	ldr	x8, [x22]
100781ed8:     	subs	x8, x8, #0x1
100781edc:     	str	x8, [x22]
100781ee0:     	b.eq	0x10078201c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x344>
100781ee4:     	ldr	x8, [x23]
100781ee8:     	subs	x8, x8, #0x1
100781eec:     	str	x8, [x23]
100781ef0:     	b.eq	0x10078203c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x364>
100781ef4:     	cbz	x24, 0x100782050 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x378>
100781ef8:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100781efc:     	add	x28, x28, #0xf78
100781f00:     	ldr	x2, [x28, #0x160]
100781f04:     	mov	x0, x20
100781f08:     	mov	x1, x24
100781f0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100781f10:     	mov	x23, x0
100781f14:     	ldr	x8, [x24]
100781f18:     	subs	x8, x8, #0x1
100781f1c:     	str	x8, [x24]
100781f20:     	b.ne	0x100781f34 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x25c>
100781f24:     	ldr	x8, [x24, #0x8]
100781f28:     	ldr	x8, [x8, #0x30]
100781f2c:     	mov	x0, x24
100781f30:     	blr	x8
100781f34:     	cbz	x23, 0x10078205c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x384>
100781f38:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100781f3c:     	ldr	x22, [x8, #0x688]
100781f40:     	mov	x0, x20
100781f44:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100781f48:     	mov	x24, x0
100781f4c:     	mov	w8, #0x69               ; =105
100781f50:     	str	w8, [x21, #0x28]
100781f54:     	stp	x22, x0, [sp, #0x50]
100781f58:     	add	x2, sp, #0x50
100781f5c:     	mov	x0, x20
100781f60:     	mov	x1, x23
100781f64:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100781f68:     	mov	x22, x0
100781f6c:     	ldr	x8, [x23]
100781f70:     	subs	x8, x8, #0x1
100781f74:     	str	x8, [x23]
100781f78:     	b.eq	0x10078206c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x394>
100781f7c:     	ldr	x8, [x24]
100781f80:     	subs	x8, x8, #0x1
100781f84:     	str	x8, [x24]
100781f88:     	b.eq	0x10078208c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3b4>
100781f8c:     	cbz	x22, 0x1007820a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3c8>
100781f90:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100781f94:     	ldr	x1, [x1, #0x98]
100781f98:     	mov	x0, x22
100781f9c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100781fa0:     	cbz	w0, 0x1007825a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x8c8>
100781fa4:     	cmn	w0, #0x1
100781fa8:     	b.ne	0x100782398 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x6c0>
100781fac:     	mov	x25, #0x0               ; =0
100781fb0:     	mov	x24, #0x0               ; =0
100781fb4:     	mov	x23, #0x0               ; =0
100781fb8:     	b	0x1007825f0 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x918>
100781fbc:     	ldr	x8, [x24, #0x8]
100781fc0:     	ldr	x8, [x8, #0x30]
100781fc4:     	mov	x0, x24
100781fc8:     	blr	x8
100781fcc:     	cbnz	x23, 0x100781eb8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1e0>
100781fd0:     	ldr	q0, [x20, #0x60]
100781fd4:     	str	q0, [sp, #0x30]
100781fd8:     	ldr	x8, [x20, #0x70]
100781fdc:     	str	x8, [sp, #0x40]
100781fe0:     	stp	xzr, xzr, [x20, #0x68]
100781fe4:     	str	xzr, [x20, #0x60]
100781fe8:     	ldr	x8, [x22]
100781fec:     	subs	x8, x8, #0x1
100781ff0:     	str	x8, [x22]
100781ff4:     	b.ne	0x100782008 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x330>
100781ff8:     	ldr	x8, [x22, #0x8]
100781ffc:     	ldr	x8, [x8, #0x30]
100782000:     	mov	x0, x22
100782004:     	blr	x8
100782008:     	mov	x22, #0x0               ; =0
10078200c:     	mov	x25, #0x0               ; =0
100782010:     	mov	x24, #0x0               ; =0
100782014:     	mov	x23, #0x0               ; =0
100782018:     	b	0x1007820c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3ec>
10078201c:     	ldr	x8, [x22, #0x8]
100782020:     	ldr	x8, [x8, #0x30]
100782024:     	mov	x0, x22
100782028:     	blr	x8
10078202c:     	ldr	x8, [x23]
100782030:     	subs	x8, x8, #0x1
100782034:     	str	x8, [x23]
100782038:     	b.ne	0x100781ef4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x21c>
10078203c:     	ldr	x8, [x23, #0x8]
100782040:     	ldr	x8, [x8, #0x30]
100782044:     	mov	x0, x23
100782048:     	blr	x8
10078204c:     	cbnz	x24, 0x100781ef8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x220>
100782050:     	mov	x22, #0x0               ; =0
100782054:     	mov	x25, #0x0               ; =0
100782058:     	b	0x1007820a8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3d0>
10078205c:     	mov	x22, #0x0               ; =0
100782060:     	mov	x25, #0x0               ; =0
100782064:     	mov	x24, #0x0               ; =0
100782068:     	b	0x1007820ac <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3d4>
10078206c:     	ldr	x8, [x23, #0x8]
100782070:     	ldr	x8, [x8, #0x30]
100782074:     	mov	x0, x23
100782078:     	blr	x8
10078207c:     	ldr	x8, [x24]
100782080:     	subs	x8, x8, #0x1
100782084:     	str	x8, [x24]
100782088:     	b.ne	0x100781f8c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x2b4>
10078208c:     	ldr	x8, [x24, #0x8]
100782090:     	ldr	x8, [x8, #0x30]
100782094:     	mov	x0, x24
100782098:     	blr	x8
10078209c:     	cbnz	x22, 0x100781f90 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x2b8>
1007820a0:     	mov	x25, #0x0               ; =0
1007820a4:     	mov	x24, #0x0               ; =0
1007820a8:     	mov	x23, #0x0               ; =0
1007820ac:     	ldr	q0, [x20, #0x60]
1007820b0:     	str	q0, [sp, #0x30]
1007820b4:     	ldr	x8, [x20, #0x70]
1007820b8:     	str	x8, [sp, #0x40]
1007820bc:     	stp	xzr, xzr, [x20, #0x68]
1007820c0:     	str	xzr, [x20, #0x60]
1007820c4:     	mov	w1, #0x69               ; =105
1007820c8:     	ldr	x26, [sp, #0x40]
1007820cc:     	cbz	x26, 0x100782100 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x428>
1007820d0:     	ldr	x8, [x26, #0x18]
1007820d4:     	cmp	x8, x21
1007820d8:     	b.eq	0x10078213c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x464>
1007820dc:     	mov	x0, x21
1007820e0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007820e4:     	str	x26, [x0, #0x10]
1007820e8:     	ldr	x8, [x26]
1007820ec:     	add	x8, x8, #0x1
1007820f0:     	str	x8, [x26]
1007820f4:     	ldr	x8, [sp, #0x40]
1007820f8:     	cbnz	x8, 0x100782110 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x438>
1007820fc:     	b	0x100782138 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x460>
100782100:     	mov	x0, x21
100782104:     	bl	0x102443930 <_MAKE_TRACEBACK>
100782108:     	ldr	x8, [sp, #0x40]
10078210c:     	cbz	x8, 0x100782138 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x460>
100782110:     	ldr	x9, [x8]
100782114:     	subs	x9, x9, #0x1
100782118:     	str	x9, [x8]
10078211c:     	b.ne	0x100782138 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x460>
100782120:     	ldr	x9, [x8, #0x8]
100782124:     	ldr	x9, [x9, #0x30]
100782128:     	mov	x26, x0
10078212c:     	mov	x0, x8
100782130:     	blr	x9
100782134:     	mov	x0, x26
100782138:     	str	x0, [sp, #0x40]
10078213c:     	stp	x24, x25, [sp, #0x18]
100782140:     	stp	x22, x23, [sp, #0x8]
100782144:     	str	x19, [sp]
100782148:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
10078214c:     	add	x1, x1, #0xbcc
100782150:     	mov	x0, x21
100782154:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100782158:     	ldr	x0, [x27, #0x4f0]
10078215c:     	cmp	x21, x0
100782160:     	b.ne	0x100782184 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x4ac>
100782164:     	ldr	x8, [x0]
100782168:     	subs	x8, x8, #0x1
10078216c:     	str	x8, [x0]
100782170:     	b.ne	0x100782180 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x4a8>
100782174:     	ldr	x8, [x0, #0x8]
100782178:     	ldr	x8, [x8, #0x30]
10078217c:     	blr	x8
100782180:     	str	xzr, [x27, #0x4f0]
100782184:     	ldr	x8, [x20, #0x38]
100782188:     	ldr	x9, [x8, #0x8]
10078218c:     	ldp	x21, x9, [x9, #0x28]
100782190:     	str	x9, [x8, #0x8]
100782194:     	mov	w8, #-0x1               ; =-1
100782198:     	str	w8, [x21, #0x40]
10078219c:     	ldr	x0, [x21, #0x10]
1007821a0:     	cbz	x0, 0x1007821b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x4e0>
1007821a4:     	str	xzr, [x21, #0x10]
1007821a8:     	ldr	x8, [x0]
1007821ac:     	subs	x8, x8, #0x1
1007821b0:     	str	x8, [x0]
1007821b4:     	b.eq	0x100782378 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x6a0>
1007821b8:     	ldr	x8, [x21]
1007821bc:     	subs	x8, x8, #0x1
1007821c0:     	str	x8, [x21]
1007821c4:     	b.ne	0x1007821d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x500>
1007821c8:     	ldr	x8, [x21, #0x8]
1007821cc:     	ldr	x8, [x8, #0x30]
1007821d0:     	mov	x0, x21
1007821d4:     	blr	x8
1007821d8:     	str	xzr, [x21, #0x88]
1007821dc:     	ldr	q0, [sp, #0x30]
1007821e0:     	str	q0, [sp, #0x50]
1007821e4:     	ldr	x8, [sp, #0x40]
1007821e8:     	str	x8, [sp, #0x60]
1007821ec:     	stp	xzr, xzr, [sp, #0x30]
1007821f0:     	str	xzr, [sp, #0x40]
1007821f4:     	cbz	x22, 0x100782218 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x540>
1007821f8:     	ldr	x8, [x22]
1007821fc:     	subs	x8, x8, #0x1
100782200:     	str	x8, [x22]
100782204:     	b.ne	0x100782218 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x540>
100782208:     	ldr	x8, [x22, #0x8]
10078220c:     	ldr	x8, [x8, #0x30]
100782210:     	mov	x0, x22
100782214:     	blr	x8
100782218:     	cbz	x23, 0x10078223c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x564>
10078221c:     	ldr	x8, [x23]
100782220:     	subs	x8, x8, #0x1
100782224:     	str	x8, [x23]
100782228:     	b.ne	0x10078223c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x564>
10078222c:     	ldr	x8, [x23, #0x8]
100782230:     	ldr	x8, [x8, #0x30]
100782234:     	mov	x0, x23
100782238:     	blr	x8
10078223c:     	cbz	x24, 0x100782260 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x588>
100782240:     	ldr	x8, [x24]
100782244:     	subs	x8, x8, #0x1
100782248:     	str	x8, [x24]
10078224c:     	b.ne	0x100782260 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x588>
100782250:     	ldr	x8, [x24, #0x8]
100782254:     	ldr	x8, [x8, #0x30]
100782258:     	mov	x0, x24
10078225c:     	blr	x8
100782260:     	cbz	x25, 0x100782284 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x5ac>
100782264:     	ldr	x8, [x25]
100782268:     	subs	x8, x8, #0x1
10078226c:     	str	x8, [x25]
100782270:     	b.ne	0x100782284 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x5ac>
100782274:     	ldr	x8, [x25, #0x8]
100782278:     	ldr	x8, [x8, #0x30]
10078227c:     	mov	x0, x25
100782280:     	blr	x8
100782284:     	ldr	q0, [sp, #0x50]
100782288:     	str	q0, [sp, #0x30]
10078228c:     	ldr	x8, [sp, #0x60]
100782290:     	str	x8, [sp, #0x40]
100782294:     	ldr	x8, [x19]
100782298:     	subs	x8, x8, #0x1
10078229c:     	str	x8, [x19]
1007822a0:     	b.ne	0x1007822b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x5dc>
1007822a4:     	ldr	x8, [x19, #0x8]
1007822a8:     	ldr	x8, [x8, #0x30]
1007822ac:     	mov	x0, x19
1007822b0:     	blr	x8
1007822b4:     	ldr	x8, [sp, #0x40]
1007822b8:     	ldp	x0, x21, [x20, #0x60]
1007822bc:     	ldr	x19, [x20, #0x70]
1007822c0:     	ldr	q0, [sp, #0x30]
1007822c4:     	str	q0, [x20, #0x60]
1007822c8:     	str	x8, [x20, #0x70]
1007822cc:     	cbz	x0, 0x1007822ec <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x614>
1007822d0:     	ldr	x8, [x0]
1007822d4:     	subs	x8, x8, #0x1
1007822d8:     	str	x8, [x0]
1007822dc:     	b.ne	0x1007822ec <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x614>
1007822e0:     	ldr	x8, [x0, #0x8]
1007822e4:     	ldr	x8, [x8, #0x30]
1007822e8:     	blr	x8
1007822ec:     	cbz	x21, 0x100782310 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x638>
1007822f0:     	ldr	x8, [x21]
1007822f4:     	subs	x8, x8, #0x1
1007822f8:     	str	x8, [x21]
1007822fc:     	b.ne	0x100782310 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x638>
100782300:     	ldr	x8, [x21, #0x8]
100782304:     	ldr	x8, [x8, #0x30]
100782308:     	mov	x0, x21
10078230c:     	blr	x8
100782310:     	mov	x0, #0x0                ; =0
100782314:     	cbz	x19, 0x100782340 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x668>
100782318:     	ldr	x8, [x19]
10078231c:     	subs	x8, x8, #0x1
100782320:     	str	x8, [x19]
100782324:     	b.ne	0x100782340 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x668>
100782328:     	ldr	x8, [x19, #0x8]
10078232c:     	ldr	x8, [x8, #0x30]
100782330:     	mov	x20, x0
100782334:     	mov	x0, x19
100782338:     	blr	x8
10078233c:     	mov	x0, x20
100782340:     	ldur	x8, [x29, #-0x58]
100782344:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100782348:     	ldr	x9, [x9, #0x10]
10078234c:     	ldr	x9, [x9]
100782350:     	cmp	x9, x8
100782354:     	b.ne	0x100782a94 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xdbc>
100782358:     	ldp	x29, x30, [sp, #0xc0]
10078235c:     	ldp	x20, x19, [sp, #0xb0]
100782360:     	ldp	x22, x21, [sp, #0xa0]
100782364:     	ldp	x24, x23, [sp, #0x90]
100782368:     	ldp	x26, x25, [sp, #0x80]
10078236c:     	ldp	x28, x27, [sp, #0x70]
100782370:     	add	sp, sp, #0xd0
100782374:     	ret
100782378:     	ldr	x8, [x0, #0x8]
10078237c:     	ldr	x8, [x8, #0x30]
100782380:     	blr	x8
100782384:     	ldr	x8, [x21]
100782388:     	subs	x8, x8, #0x1
10078238c:     	str	x8, [x21]
100782390:     	b.ne	0x1007821d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x500>
100782394:     	b	0x1007821c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x4f0>
100782398:     	ldr	x2, [x28, #0x160]
10078239c:     	mov	x0, x20
1007823a0:     	mov	x1, x22
1007823a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007823a8:     	mov	x23, x0
1007823ac:     	cbz	x0, 0x1007825e8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x910>
1007823b0:     	bl	0x10077fce0 <_module_var_accessor_backend$services$canvas_mcp_codex_config$NAME>
1007823b4:     	cbz	x0, 0x1007828c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xbec>
1007823b8:     	mov	x24, x0
1007823bc:     	mov	x0, x20
1007823c0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1007823c4:     	mov	x25, x0
1007823c8:     	mov	w8, #0x6a               ; =106
1007823cc:     	str	w8, [x21, #0x28]
1007823d0:     	stp	x24, x0, [sp, #0x50]
1007823d4:     	add	x2, sp, #0x50
1007823d8:     	mov	x0, x20
1007823dc:     	mov	x1, x23
1007823e0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007823e4:     	mov	x24, x0
1007823e8:     	ldr	x8, [x23]
1007823ec:     	subs	x8, x8, #0x1
1007823f0:     	str	x8, [x23]
1007823f4:     	b.eq	0x100782610 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x938>
1007823f8:     	ldr	x8, [x25]
1007823fc:     	subs	x8, x8, #0x1
100782400:     	str	x8, [x25]
100782404:     	b.eq	0x100782630 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x958>
100782408:     	cbz	x24, 0x100782644 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x96c>
10078240c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100782410:     	ldr	x1, [x1, #0x98]
100782414:     	mov	x0, x24
100782418:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10078241c:     	mov	x23, x0
100782420:     	ldr	x8, [x24]
100782424:     	subs	x8, x8, #0x1
100782428:     	str	x8, [x24]
10078242c:     	b.ne	0x100782440 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x768>
100782430:     	ldr	x8, [x24, #0x8]
100782434:     	ldr	x8, [x8, #0x30]
100782438:     	mov	x0, x24
10078243c:     	blr	x8
100782440:     	cbz	w23, 0x1007825a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x8c8>
100782444:     	cmn	w23, #0x1
100782448:     	b.eq	0x100781fac <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x2d4>
10078244c:     	ldr	x2, [x28, #0x160]
100782450:     	mov	x0, x20
100782454:     	mov	x1, x22
100782458:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078245c:     	mov	x24, x0
100782460:     	cbz	x0, 0x10078264c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x974>
100782464:     	bl	0x10077fce0 <_module_var_accessor_backend$services$canvas_mcp_codex_config$NAME>
100782468:     	cbz	x0, 0x100782a98 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xdc0>
10078246c:     	mov	x23, x0
100782470:     	mov	x0, x20
100782474:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100782478:     	mov	x25, x0
10078247c:     	mov	w8, #0x6c               ; =108
100782480:     	str	w8, [x21, #0x28]
100782484:     	stp	x23, x0, [sp, #0x50]
100782488:     	add	x2, sp, #0x50
10078248c:     	mov	x0, x20
100782490:     	mov	x1, x24
100782494:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100782498:     	mov	x23, x0
10078249c:     	ldr	x8, [x24]
1007824a0:     	subs	x8, x8, #0x1
1007824a4:     	str	x8, [x24]
1007824a8:     	b.eq	0x100782670 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x998>
1007824ac:     	ldr	x8, [x25]
1007824b0:     	subs	x8, x8, #0x1
1007824b4:     	str	x8, [x25]
1007824b8:     	b.eq	0x100782690 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x9b8>
1007824bc:     	cbz	x23, 0x1007826a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x9cc>
1007824c0:     	ldr	x2, [x28, #0x160]
1007824c4:     	mov	x0, x20
1007824c8:     	mov	x1, x23
1007824cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007824d0:     	cbz	x0, 0x100782594 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x8bc>
1007824d4:     	mov	x26, x0
1007824d8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007824dc:     	ldr	x24, [x8, #0x6e0]
1007824e0:     	mov	x0, x20
1007824e4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1007824e8:     	mov	x25, x0
1007824ec:     	mov	w8, #0x6d               ; =109
1007824f0:     	str	w8, [x21, #0x28]
1007824f4:     	stp	x24, x0, [sp, #0x50]
1007824f8:     	add	x2, sp, #0x50
1007824fc:     	mov	x0, x20
100782500:     	mov	x1, x26
100782504:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100782508:     	mov	x24, x0
10078250c:     	ldr	x8, [x26]
100782510:     	subs	x8, x8, #0x1
100782514:     	str	x8, [x26]
100782518:     	b.eq	0x1007826cc <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x9f4>
10078251c:     	ldr	x8, [x25]
100782520:     	subs	x8, x8, #0x1
100782524:     	str	x8, [x25]
100782528:     	b.eq	0x1007826ec <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xa14>
10078252c:     	cbz	x24, 0x100782700 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xa28>
100782530:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100782534:     	ldr	x1, [x1, #0x98]
100782538:     	mov	x0, x24
10078253c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100782540:     	mov	x25, x0
100782544:     	ldr	x8, [x24]
100782548:     	subs	x8, x8, #0x1
10078254c:     	str	x8, [x24]
100782550:     	b.ne	0x100782564 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x88c>
100782554:     	ldr	x8, [x24, #0x8]
100782558:     	ldr	x8, [x8, #0x30]
10078255c:     	mov	x0, x24
100782560:     	blr	x8
100782564:     	cmn	w25, #0x1
100782568:     	b.eq	0x100782594 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x8bc>
10078256c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100782570:     	ldr	x8, [x8, #0x3a0]
100782574:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100782578:     	ldr	x26, [x26, #0x380]
10078257c:     	cmp	w25, #0x0
100782580:     	csel	x0, x26, x8, eq
100782584:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
100782588:     	cbz	w0, 0x100782724 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xa4c>
10078258c:     	cmn	w0, #0x1
100782590:     	b.ne	0x100782768 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xa90>
100782594:     	mov	x25, #0x0               ; =0
100782598:     	mov	x24, #0x0               ; =0
10078259c:     	b	0x100782704 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xa2c>
1007825a0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007825a4:     	ldr	x2, [x8, #0x7c0]
1007825a8:     	mov	w8, #0x6b               ; =107
1007825ac:     	str	w8, [x21, #0x28]
1007825b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007825b4:     	ldr	x8, [x8, #0x1e8]
1007825b8:     	ldr	x1, [x8]
1007825bc:     	mov	x0, x20
1007825c0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007825c4:     	str	x0, [sp, #0x30]
1007825c8:     	add	x1, sp, #0x30
1007825cc:     	mov	x0, x20
1007825d0:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007825d4:     	mov	w1, #0x6b               ; =107
1007825d8:     	mov	x25, #0x0               ; =0
1007825dc:     	mov	x24, #0x0               ; =0
1007825e0:     	mov	x23, #0x0               ; =0
1007825e4:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
1007825e8:     	mov	x25, #0x0               ; =0
1007825ec:     	mov	x24, #0x0               ; =0
1007825f0:     	ldr	q0, [x20, #0x60]
1007825f4:     	str	q0, [sp, #0x30]
1007825f8:     	ldr	x8, [x20, #0x70]
1007825fc:     	str	x8, [sp, #0x40]
100782600:     	stp	xzr, xzr, [x20, #0x68]
100782604:     	str	xzr, [x20, #0x60]
100782608:     	mov	w1, #0x6a               ; =106
10078260c:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
100782610:     	ldr	x8, [x23, #0x8]
100782614:     	ldr	x8, [x8, #0x30]
100782618:     	mov	x0, x23
10078261c:     	blr	x8
100782620:     	ldr	x8, [x25]
100782624:     	subs	x8, x8, #0x1
100782628:     	str	x8, [x25]
10078262c:     	b.ne	0x100782408 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x730>
100782630:     	ldr	x8, [x25, #0x8]
100782634:     	ldr	x8, [x8, #0x30]
100782638:     	mov	x0, x25
10078263c:     	blr	x8
100782640:     	cbnz	x24, 0x10078240c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x734>
100782644:     	mov	x25, #0x0               ; =0
100782648:     	b	0x100781fb4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x2dc>
10078264c:     	mov	x25, #0x0               ; =0
100782650:     	mov	x23, #0x0               ; =0
100782654:     	b	0x1007826ac <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x9d4>
100782658:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078265c:     	ldr	x2, [x8, #0x640]
100782660:     	add	x1, sp, #0x30
100782664:     	mov	x0, x20
100782668:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10078266c:     	b	0x100782008 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x330>
100782670:     	ldr	x8, [x24, #0x8]
100782674:     	ldr	x8, [x8, #0x30]
100782678:     	mov	x0, x24
10078267c:     	blr	x8
100782680:     	ldr	x8, [x25]
100782684:     	subs	x8, x8, #0x1
100782688:     	str	x8, [x25]
10078268c:     	b.ne	0x1007824bc <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x7e4>
100782690:     	ldr	x8, [x25, #0x8]
100782694:     	ldr	x8, [x8, #0x30]
100782698:     	mov	x0, x25
10078269c:     	blr	x8
1007826a0:     	cbnz	x23, 0x1007824c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x7e8>
1007826a4:     	mov	x25, #0x0               ; =0
1007826a8:     	mov	x24, #0x0               ; =0
1007826ac:     	ldr	q0, [x20, #0x60]
1007826b0:     	str	q0, [sp, #0x30]
1007826b4:     	ldr	x8, [x20, #0x70]
1007826b8:     	str	x8, [sp, #0x40]
1007826bc:     	stp	xzr, xzr, [x20, #0x68]
1007826c0:     	str	xzr, [x20, #0x60]
1007826c4:     	mov	w1, #0x6c               ; =108
1007826c8:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
1007826cc:     	ldr	x8, [x26, #0x8]
1007826d0:     	ldr	x8, [x8, #0x30]
1007826d4:     	mov	x0, x26
1007826d8:     	blr	x8
1007826dc:     	ldr	x8, [x25]
1007826e0:     	subs	x8, x8, #0x1
1007826e4:     	str	x8, [x25]
1007826e8:     	b.ne	0x10078252c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x854>
1007826ec:     	ldr	x8, [x25, #0x8]
1007826f0:     	ldr	x8, [x8, #0x30]
1007826f4:     	mov	x0, x25
1007826f8:     	blr	x8
1007826fc:     	cbnz	x24, 0x100782530 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x858>
100782700:     	mov	x25, #0x0               ; =0
100782704:     	ldr	q0, [x20, #0x60]
100782708:     	str	q0, [sp, #0x30]
10078270c:     	ldr	x8, [x20, #0x70]
100782710:     	str	x8, [sp, #0x40]
100782714:     	stp	xzr, xzr, [x20, #0x68]
100782718:     	str	xzr, [x20, #0x60]
10078271c:     	mov	w1, #0x6d               ; =109
100782720:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
100782724:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100782728:     	ldr	x2, [x8, #0x6e8]
10078272c:     	mov	w8, #0x6e               ; =110
100782730:     	str	w8, [x21, #0x28]
100782734:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100782738:     	ldr	x8, [x8, #0x1e8]
10078273c:     	ldr	x1, [x8]
100782740:     	mov	x0, x20
100782744:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100782748:     	str	x0, [sp, #0x30]
10078274c:     	add	x1, sp, #0x30
100782750:     	mov	x0, x20
100782754:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100782758:     	mov	w1, #0x6e               ; =110
10078275c:     	mov	x25, #0x0               ; =0
100782760:     	mov	x24, #0x0               ; =0
100782764:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
100782768:     	ldr	x2, [x28, #0x160]
10078276c:     	mov	x0, x20
100782770:     	mov	x1, x23
100782774:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100782778:     	mov	x25, x0
10078277c:     	cbz	x0, 0x100782898 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xbc0>
100782780:     	mov	w8, #0x6f               ; =111
100782784:     	str	w8, [x21, #0x28]
100782788:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078278c:     	ldr	x2, [x8, #0x7c8]
100782790:     	mov	x0, x20
100782794:     	mov	x1, x25
100782798:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10078279c:     	mov	x24, x0
1007827a0:     	ldr	x8, [x25]
1007827a4:     	subs	x8, x8, #0x1
1007827a8:     	str	x8, [x25]
1007827ac:     	b.ne	0x1007827c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xae8>
1007827b0:     	ldr	x8, [x25, #0x8]
1007827b4:     	ldr	x8, [x8, #0x30]
1007827b8:     	mov	x0, x25
1007827bc:     	blr	x8
1007827c0:     	cbz	x24, 0x1007828a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xbc8>
1007827c4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007827c8:     	ldr	x1, [x1, #0x2c0]
1007827cc:     	mov	x0, x24
1007827d0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007827d4:     	mov	x25, x0
1007827d8:     	ldr	x8, [x24]
1007827dc:     	subs	x8, x8, #0x1
1007827e0:     	str	x8, [x24]
1007827e4:     	b.ne	0x1007827f8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xb20>
1007827e8:     	ldr	x8, [x24, #0x8]
1007827ec:     	ldr	x8, [x8, #0x30]
1007827f0:     	mov	x0, x24
1007827f4:     	blr	x8
1007827f8:     	cmn	w25, #0x1
1007827fc:     	b.eq	0x100782894 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xbbc>
100782800:     	cmp	w25, #0x0
100782804:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100782808:     	ldr	x8, [x8, #0x3a0]
10078280c:     	csel	x0, x26, x8, eq
100782810:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
100782814:     	cbz	w0, 0x100782a24 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xd4c>
100782818:     	cmn	w0, #0x1
10078281c:     	b.eq	0x100782894 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xbbc>
100782820:     	ldr	x2, [x28, #0x160]
100782824:     	mov	x0, x20
100782828:     	mov	x1, x23
10078282c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100782830:     	cbz	x0, 0x100782894 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xbbc>
100782834:     	mov	x27, x0
100782838:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078283c:     	ldr	x24, [x8, #0x6e0]
100782840:     	mov	x0, x20
100782844:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100782848:     	mov	x25, x0
10078284c:     	mov	w8, #0x6f               ; =111
100782850:     	str	w8, [x21, #0x28]
100782854:     	stp	x24, x0, [sp, #0x50]
100782858:     	add	x2, sp, #0x50
10078285c:     	mov	x0, x20
100782860:     	mov	x1, x27
100782864:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100782868:     	mov	x24, x0
10078286c:     	ldr	x8, [x27]
100782870:     	subs	x8, x8, #0x1
100782874:     	str	x8, [x27]
100782878:     	b.eq	0x10078290c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xc34>
10078287c:     	ldr	x8, [x25]
100782880:     	subs	x8, x8, #0x1
100782884:     	str	x8, [x25]
100782888:     	b.eq	0x10078292c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xc54>
10078288c:     	cbnz	x24, 0x100782940 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xc68>
100782890:     	b	0x100782a6c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xd94>
100782894:     	mov	x25, #0x0               ; =0
100782898:     	mov	x24, #0x0               ; =0
10078289c:     	b	0x1007828a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xbcc>
1007828a0:     	mov	x25, #0x0               ; =0
1007828a4:     	ldr	q0, [x20, #0x60]
1007828a8:     	str	q0, [sp, #0x30]
1007828ac:     	ldr	x8, [x20, #0x70]
1007828b0:     	str	x8, [sp, #0x40]
1007828b4:     	stp	xzr, xzr, [x20, #0x68]
1007828b8:     	str	xzr, [x20, #0x60]
1007828bc:     	mov	w1, #0x6f               ; =111
1007828c0:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
1007828c4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007828c8:     	ldr	x2, [x8, #0x698]
1007828cc:     	add	x1, sp, #0x30
1007828d0:     	mov	x0, x20
1007828d4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007828d8:     	ldr	x8, [x23]
1007828dc:     	subs	x8, x8, #0x1
1007828e0:     	str	x8, [x23]
1007828e4:     	b.ne	0x1007828f8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xc20>
1007828e8:     	ldr	x8, [x23, #0x8]
1007828ec:     	ldr	x8, [x8, #0x30]
1007828f0:     	mov	x0, x23
1007828f4:     	blr	x8
1007828f8:     	mov	x25, #0x0               ; =0
1007828fc:     	mov	x24, #0x0               ; =0
100782900:     	mov	x23, #0x0               ; =0
100782904:     	mov	w1, #0x6a               ; =106
100782908:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
10078290c:     	ldr	x8, [x27, #0x8]
100782910:     	ldr	x8, [x8, #0x30]
100782914:     	mov	x0, x27
100782918:     	blr	x8
10078291c:     	ldr	x8, [x25]
100782920:     	subs	x8, x8, #0x1
100782924:     	str	x8, [x25]
100782928:     	b.ne	0x10078288c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xbb4>
10078292c:     	ldr	x8, [x25, #0x8]
100782930:     	ldr	x8, [x8, #0x30]
100782934:     	mov	x0, x25
100782938:     	blr	x8
10078293c:     	cbz	x24, 0x100782a6c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xd94>
100782940:     	ldr	x2, [x28, #0x160]
100782944:     	mov	x0, x20
100782948:     	mov	x1, x24
10078294c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100782950:     	mov	x25, x0
100782954:     	ldr	x8, [x24]
100782958:     	subs	x8, x8, #0x1
10078295c:     	str	x8, [x24]
100782960:     	b.ne	0x100782974 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xc9c>
100782964:     	ldr	x8, [x24, #0x8]
100782968:     	ldr	x8, [x8, #0x30]
10078296c:     	mov	x0, x24
100782970:     	blr	x8
100782974:     	cbz	x25, 0x100782a1c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xd44>
100782978:     	mov	w8, #0x6f               ; =111
10078297c:     	str	w8, [x21, #0x28]
100782980:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
100782984:     	ldr	x2, [x27, #0x7d0]
100782988:     	mov	x0, x20
10078298c:     	mov	x1, x25
100782990:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100782994:     	mov	x24, x0
100782998:     	ldr	x8, [x25]
10078299c:     	subs	x8, x8, #0x1
1007829a0:     	str	x8, [x25]
1007829a4:     	b.ne	0x1007829b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xce0>
1007829a8:     	ldr	x8, [x25, #0x8]
1007829ac:     	ldr	x8, [x8, #0x30]
1007829b0:     	mov	x0, x25
1007829b4:     	blr	x8
1007829b8:     	cbz	x24, 0x100782a6c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xd94>
1007829bc:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007829c0:     	ldr	x1, [x1, #0x2c0]
1007829c4:     	mov	x0, x24
1007829c8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007829cc:     	mov	x25, x0
1007829d0:     	ldr	x8, [x24]
1007829d4:     	subs	x8, x8, #0x1
1007829d8:     	str	x8, [x24]
1007829dc:     	b.ne	0x1007829f0 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xd18>
1007829e0:     	ldr	x8, [x24, #0x8]
1007829e4:     	ldr	x8, [x8, #0x30]
1007829e8:     	mov	x0, x24
1007829ec:     	blr	x8
1007829f0:     	cmn	w25, #0x1
1007829f4:     	b.eq	0x100782a18 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xd40>
1007829f8:     	cmp	w25, #0x0
1007829fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100782a00:     	ldr	x8, [x8, #0x3a0]
100782a04:     	csel	x0, x26, x8, eq
100782a08:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
100782a0c:     	cbz	w0, 0x100782a24 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xd4c>
100782a10:     	cmn	w0, #0x1
100782a14:     	b.ne	0x100782ae0 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xe08>
100782a18:     	mov	x25, #0x0               ; =0
100782a1c:     	mov	x24, #0x0               ; =0
100782a20:     	b	0x100782a70 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xd98>
100782a24:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100782a28:     	ldr	x2, [x8, #0x7d8]
100782a2c:     	mov	w8, #0x70               ; =112
100782a30:     	str	w8, [x21, #0x28]
100782a34:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100782a38:     	ldr	x8, [x8, #0x1e8]
100782a3c:     	ldr	x1, [x8]
100782a40:     	mov	x0, x20
100782a44:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100782a48:     	str	x0, [sp, #0x30]
100782a4c:     	add	x1, sp, #0x30
100782a50:     	mov	x0, x20
100782a54:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100782a58:     	mov	w1, #0x70               ; =112
100782a5c:     	mov	x25, #0x0               ; =0
100782a60:     	mov	x24, #0x0               ; =0
100782a64:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
100782a68:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
100782a6c:     	mov	x25, #0x0               ; =0
100782a70:     	ldr	q0, [x20, #0x60]
100782a74:     	str	q0, [sp, #0x30]
100782a78:     	ldr	x8, [x20, #0x70]
100782a7c:     	str	x8, [sp, #0x40]
100782a80:     	stp	xzr, xzr, [x20, #0x68]
100782a84:     	str	xzr, [x20, #0x60]
100782a88:     	mov	w1, #0x6f               ; =111
100782a8c:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
100782a90:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
100782a94:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100782a98:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100782a9c:     	ldr	x2, [x8, #0x698]
100782aa0:     	add	x1, sp, #0x30
100782aa4:     	mov	x0, x20
100782aa8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100782aac:     	ldr	x8, [x24]
100782ab0:     	subs	x8, x8, #0x1
100782ab4:     	str	x8, [x24]
100782ab8:     	b.ne	0x100782acc <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xdf4>
100782abc:     	ldr	x8, [x24, #0x8]
100782ac0:     	ldr	x8, [x8, #0x30]
100782ac4:     	mov	x0, x24
100782ac8:     	blr	x8
100782acc:     	mov	x25, #0x0               ; =0
100782ad0:     	mov	x24, #0x0               ; =0
100782ad4:     	mov	x23, #0x0               ; =0
100782ad8:     	mov	w1, #0x6c               ; =108
100782adc:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
100782ae0:     	bl	0x100783188 <_module_var_accessor_backend$services$canvas_mcp_codex_config$urlparse>
100782ae4:     	mov	x24, x0
100782ae8:     	cbz	x0, 0x1007830e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x140c>
100782aec:     	ldr	x2, [x28, #0x160]
100782af0:     	mov	x0, x20
100782af4:     	mov	x1, x23
100782af8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100782afc:     	cbz	x0, 0x100782c08 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xf30>
100782b00:     	mov	x26, x0
100782b04:     	mov	w8, #0x71               ; =113
100782b08:     	str	w8, [x21, #0x28]
100782b0c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100782b10:     	ldr	x2, [x8, #0x7c8]
100782b14:     	mov	x0, x20
100782b18:     	mov	x1, x26
100782b1c:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100782b20:     	mov	x25, x0
100782b24:     	ldr	x8, [x26]
100782b28:     	subs	x8, x8, #0x1
100782b2c:     	str	x8, [x26]
100782b30:     	b.ne	0x100782b44 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xe6c>
100782b34:     	ldr	x8, [x26, #0x8]
100782b38:     	ldr	x8, [x8, #0x30]
100782b3c:     	mov	x0, x26
100782b40:     	blr	x8
100782b44:     	cbz	x25, 0x100782c0c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xf34>
100782b48:     	mov	w8, #0x71               ; =113
100782b4c:     	str	w8, [x21, #0x28]
100782b50:     	mov	x0, x20
100782b54:     	mov	x1, x24
100782b58:     	mov	x2, x25
100782b5c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100782b60:     	mov	x24, x0
100782b64:     	ldr	x8, [x25]
100782b68:     	subs	x8, x8, #0x1
100782b6c:     	str	x8, [x25]
100782b70:     	b.ne	0x100782b84 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xeac>
100782b74:     	ldr	x8, [x25, #0x8]
100782b78:     	ldr	x8, [x8, #0x30]
100782b7c:     	mov	x0, x25
100782b80:     	blr	x8
100782b84:     	cbz	x24, 0x100782c34 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xf5c>
100782b88:     	ldr	x2, [x28, #0x160]
100782b8c:     	mov	x0, x20
100782b90:     	mov	x1, x23
100782b94:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100782b98:     	mov	x25, x0
100782b9c:     	cbz	x0, 0x100782e54 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x117c>
100782ba0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100782ba4:     	ldr	x8, [x8, #0x6e0]
100782ba8:     	str	x8, [sp, #0x28]
100782bac:     	mov	x0, x20
100782bb0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100782bb4:     	mov	x26, x0
100782bb8:     	mov	w8, #0x72               ; =114
100782bbc:     	str	w8, [x21, #0x28]
100782bc0:     	ldr	x8, [sp, #0x28]
100782bc4:     	stp	x8, x0, [sp, #0x50]
100782bc8:     	add	x2, sp, #0x50
100782bcc:     	mov	x0, x20
100782bd0:     	mov	x1, x25
100782bd4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100782bd8:     	str	x0, [sp, #0x28]
100782bdc:     	ldr	x8, [x25]
100782be0:     	subs	x8, x8, #0x1
100782be4:     	str	x8, [x25]
100782be8:     	b.eq	0x100782c3c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xf64>
100782bec:     	ldr	x8, [x26]
100782bf0:     	subs	x8, x8, #0x1
100782bf4:     	str	x8, [x26]
100782bf8:     	b.eq	0x100782c5c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xf84>
100782bfc:     	ldr	x8, [sp, #0x28]
100782c00:     	cbnz	x8, 0x100782c74 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xf9c>
100782c04:     	b	0x100782e50 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1178>
100782c08:     	mov	x25, #0x0               ; =0
100782c0c:     	mov	x24, #0x0               ; =0
100782c10:     	ldr	q0, [x20, #0x60]
100782c14:     	str	q0, [sp, #0x30]
100782c18:     	ldr	x8, [x20, #0x70]
100782c1c:     	str	x8, [sp, #0x40]
100782c20:     	stp	xzr, xzr, [x20, #0x68]
100782c24:     	str	xzr, [x20, #0x60]
100782c28:     	mov	w1, #0x71               ; =113
100782c2c:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
100782c30:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
100782c34:     	mov	x25, #0x0               ; =0
100782c38:     	b	0x100782c10 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xf38>
100782c3c:     	ldr	x8, [x25, #0x8]
100782c40:     	ldr	x8, [x8, #0x30]
100782c44:     	mov	x0, x25
100782c48:     	blr	x8
100782c4c:     	ldr	x8, [x26]
100782c50:     	subs	x8, x8, #0x1
100782c54:     	str	x8, [x26]
100782c58:     	b.ne	0x100782bfc <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xf24>
100782c5c:     	ldr	x8, [x26, #0x8]
100782c60:     	ldr	x8, [x8, #0x30]
100782c64:     	mov	x0, x26
100782c68:     	blr	x8
100782c6c:     	ldr	x8, [sp, #0x28]
100782c70:     	cbz	x8, 0x100782e50 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1178>
100782c74:     	ldr	x2, [x28, #0x160]
100782c78:     	mov	x0, x20
100782c7c:     	ldr	x25, [sp, #0x28]
100782c80:     	mov	x1, x25
100782c84:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100782c88:     	mov	x26, x0
100782c8c:     	ldr	x8, [x25]
100782c90:     	subs	x8, x8, #0x1
100782c94:     	str	x8, [x25]
100782c98:     	b.ne	0x100782cac <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xfd4>
100782c9c:     	ldr	x0, [sp, #0x28]
100782ca0:     	ldr	x8, [x0, #0x8]
100782ca4:     	ldr	x8, [x8, #0x30]
100782ca8:     	blr	x8
100782cac:     	cbz	x26, 0x100782e50 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1178>
100782cb0:     	mov	w8, #0x72               ; =114
100782cb4:     	str	w8, [x21, #0x28]
100782cb8:     	ldr	x2, [x27, #0x7d0]
100782cbc:     	mov	x0, x20
100782cc0:     	mov	x1, x26
100782cc4:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100782cc8:     	mov	x27, x0
100782ccc:     	ldr	x8, [x26]
100782cd0:     	subs	x8, x8, #0x1
100782cd4:     	str	x8, [x26]
100782cd8:     	b.ne	0x100782cec <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1014>
100782cdc:     	ldr	x8, [x26, #0x8]
100782ce0:     	ldr	x8, [x8, #0x30]
100782ce4:     	mov	x0, x26
100782ce8:     	blr	x8
100782cec:     	cbz	x27, 0x100782e50 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1178>
100782cf0:     	mov	w8, #0x72               ; =114
100782cf4:     	str	w8, [x21, #0x28]
100782cf8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100782cfc:     	add	x8, x8, #0x7e8
100782d00:     	ldp	x2, x8, [x8]
100782d04:     	ldr	x3, [x8, #0x18]
100782d08:     	mov	x0, x20
100782d0c:     	mov	x1, x27
100782d10:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100782d14:     	mov	x25, x0
100782d18:     	ldr	x8, [x27]
100782d1c:     	subs	x8, x8, #0x1
100782d20:     	str	x8, [x27]
100782d24:     	b.ne	0x100782d38 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1060>
100782d28:     	ldr	x8, [x27, #0x8]
100782d2c:     	ldr	x8, [x8, #0x30]
100782d30:     	mov	x0, x27
100782d34:     	blr	x8
100782d38:     	cbz	x25, 0x100782e54 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x117c>
100782d3c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100782d40:     	ldr	x2, [x8, #0x7f8]
100782d44:     	mov	x0, x20
100782d48:     	mov	x1, x24
100782d4c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100782d50:     	cbz	x0, 0x100782ff4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x131c>
100782d54:     	mov	x26, x0
100782d58:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100782d5c:     	ldr	x1, [x8, #0x800]
100782d60:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100782d64:     	mov	x27, x0
100782d68:     	ldr	x8, [x26]
100782d6c:     	subs	x8, x8, #0x1
100782d70:     	str	x8, [x26]
100782d74:     	b.ne	0x100782d88 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x10b0>
100782d78:     	ldr	x8, [x26, #0x8]
100782d7c:     	ldr	x8, [x8, #0x30]
100782d80:     	mov	x0, x26
100782d84:     	blr	x8
100782d88:     	cmp	w27, #0x1
100782d8c:     	b.eq	0x100782e78 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x11a0>
100782d90:     	cmn	w27, #0x1
100782d94:     	b.eq	0x100782ff4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x131c>
100782d98:     	ldr	x26, [x28, #0x10]
100782d9c:     	mov	x0, x20
100782da0:     	mov	w1, #0x2                ; =2
100782da4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100782da8:     	ldr	x8, [x26]
100782dac:     	add	x8, x8, #0x1
100782db0:     	str	x8, [x26]
100782db4:     	mov	x27, x0
100782db8:     	str	x26, [x0, #0x18]
100782dbc:     	bl	0x1007832ac <_module_var_accessor_backend$services$canvas_mcp_codex_config$secrets>
100782dc0:     	cbz	x0, 0x100783160 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1488>
100782dc4:     	mov	x1, x0
100782dc8:     	mov	w8, #0x75               ; =117
100782dcc:     	str	w8, [x21, #0x28]
100782dd0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100782dd4:     	add	x8, x8, #0x830
100782dd8:     	ldp	x2, x8, [x8]
100782ddc:     	ldr	x3, [x8, #0x18]
100782de0:     	mov	x0, x20
100782de4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100782de8:     	cbz	x0, 0x100783018 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1340>
100782dec:     	str	x0, [x27, #0x20]
100782df0:     	ldr	x0, [x20, #0x38]
100782df4:     	bl	0x100777f1c <_popFrameStack>
100782df8:     	ldr	x8, [x22]
100782dfc:     	subs	x8, x8, #0x1
100782e00:     	str	x8, [x22]
100782e04:     	b.eq	0x10078305c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1384>
100782e08:     	ldr	x8, [x23]
100782e0c:     	subs	x8, x8, #0x1
100782e10:     	str	x8, [x23]
100782e14:     	b.eq	0x10078307c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x13a4>
100782e18:     	ldr	x8, [x24]
100782e1c:     	subs	x8, x8, #0x1
100782e20:     	str	x8, [x24]
100782e24:     	b.eq	0x10078309c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x13c4>
100782e28:     	ldr	x8, [x25]
100782e2c:     	subs	x8, x8, #0x1
100782e30:     	str	x8, [x25]
100782e34:     	b.eq	0x1007830bc <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x13e4>
100782e38:     	ldr	x8, [x19]
100782e3c:     	subs	x8, x8, #0x1
100782e40:     	str	x8, [x19]
100782e44:     	mov	x0, x27
100782e48:     	b.ne	0x100782340 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x668>
100782e4c:     	b	0x100782328 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x650>
100782e50:     	mov	x25, #0x0               ; =0
100782e54:     	ldr	q0, [x20, #0x60]
100782e58:     	str	q0, [sp, #0x30]
100782e5c:     	ldr	x8, [x20, #0x70]
100782e60:     	str	x8, [sp, #0x40]
100782e64:     	stp	xzr, xzr, [x20, #0x68]
100782e68:     	str	xzr, [x20, #0x60]
100782e6c:     	mov	w1, #0x72               ; =114
100782e70:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
100782e74:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
100782e78:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100782e7c:     	ldr	x2, [x8, #0x808]
100782e80:     	mov	x0, x20
100782e84:     	mov	x1, x24
100782e88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100782e8c:     	cbz	x0, 0x100782ff4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x131c>
100782e90:     	mov	x26, x0
100782e94:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100782e98:     	ldr	x1, [x8, #0x810]
100782e9c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100782ea0:     	mov	x27, x0
100782ea4:     	ldr	x8, [x26]
100782ea8:     	subs	x8, x8, #0x1
100782eac:     	str	x8, [x26]
100782eb0:     	b.ne	0x100782ec4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x11ec>
100782eb4:     	ldr	x8, [x26, #0x8]
100782eb8:     	ldr	x8, [x8, #0x30]
100782ebc:     	mov	x0, x26
100782ec0:     	blr	x8
100782ec4:     	cmp	w27, #0x1
100782ec8:     	b.ne	0x100782d90 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x10b8>
100782ecc:     	ldr	x2, [x28, #0x1d0]
100782ed0:     	mov	x0, x20
100782ed4:     	mov	x1, x24
100782ed8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100782edc:     	cbz	x0, 0x100782ff4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x131c>
100782ee0:     	mov	x26, x0
100782ee4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100782ee8:     	ldr	x1, [x8, #0x818]
100782eec:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100782ef0:     	mov	x27, x0
100782ef4:     	ldr	x8, [x26]
100782ef8:     	subs	x8, x8, #0x1
100782efc:     	str	x8, [x26]
100782f00:     	b.ne	0x100782f14 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x123c>
100782f04:     	ldr	x8, [x26, #0x8]
100782f08:     	ldr	x8, [x8, #0x30]
100782f0c:     	mov	x0, x26
100782f10:     	blr	x8
100782f14:     	cmp	w27, #0x1
100782f18:     	b.ne	0x100782d90 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x10b8>
100782f1c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100782f20:     	ldr	x2, [x8, #0x820]
100782f24:     	mov	x0, x20
100782f28:     	mov	x1, x24
100782f2c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100782f30:     	cbz	x0, 0x100782ff4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x131c>
100782f34:     	mov	x26, x0
100782f38:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
100782f3c:     	cmn	w0, #0x1
100782f40:     	b.eq	0x100783100 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1428>
100782f44:     	mov	x27, x0
100782f48:     	ldr	x8, [x26]
100782f4c:     	subs	x8, x8, #0x1
100782f50:     	str	x8, [x26]
100782f54:     	b.ne	0x100782f68 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1290>
100782f58:     	ldr	x8, [x26, #0x8]
100782f5c:     	ldr	x8, [x8, #0x30]
100782f60:     	mov	x0, x26
100782f64:     	blr	x8
100782f68:     	cbz	w27, 0x100782d98 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x10c0>
100782f6c:     	mov	x0, x20
100782f70:     	mov	x1, x25
100782f74:     	bl	0x10256fa2c <_BUILTIN_LEN>
100782f78:     	cbz	x0, 0x100782ff4 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x131c>
100782f7c:     	mov	x26, x0
100782f80:     	mov	w1, #0x20               ; =32
100782f84:     	bl	0x10243a238 <_RICH_COMPARE_GE_CBOOL_LONG_DIGIT>
100782f88:     	mov	x27, x0
100782f8c:     	ldr	x8, [x26]
100782f90:     	subs	x8, x8, #0x1
100782f94:     	str	x8, [x26]
100782f98:     	b.ne	0x100782fac <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x12d4>
100782f9c:     	ldr	x8, [x26, #0x8]
100782fa0:     	ldr	x8, [x8, #0x30]
100782fa4:     	mov	x0, x26
100782fa8:     	blr	x8
100782fac:     	tbz	w27, #0x0, 0x100782d98 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x10c0>
100782fb0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100782fb4:     	ldr	x2, [x8, #0x820]
100782fb8:     	mov	x0, x20
100782fbc:     	mov	x1, x24
100782fc0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100782fc4:     	cbz	x0, 0x10078313c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1464>
100782fc8:     	mov	x26, x0
100782fcc:     	mov	x0, x20
100782fd0:     	mov	w1, #0x2                ; =2
100782fd4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100782fd8:     	mov	x27, x0
100782fdc:     	str	x26, [x0, #0x18]
100782fe0:     	ldr	x8, [x25]
100782fe4:     	add	x8, x8, #0x1
100782fe8:     	str	x8, [x25]
100782fec:     	mov	x0, x25
100782ff0:     	b	0x100782dec <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1114>
100782ff4:     	ldr	q0, [x20, #0x60]
100782ff8:     	str	q0, [sp, #0x30]
100782ffc:     	ldr	x8, [x20, #0x70]
100783000:     	str	x8, [sp, #0x40]
100783004:     	stp	xzr, xzr, [x20, #0x68]
100783008:     	str	xzr, [x20, #0x60]
10078300c:     	mov	w1, #0x73               ; =115
100783010:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
100783014:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
100783018:     	ldr	q0, [x20, #0x60]
10078301c:     	str	q0, [sp, #0x30]
100783020:     	ldr	x8, [x20, #0x70]
100783024:     	str	x8, [sp, #0x40]
100783028:     	stp	xzr, xzr, [x20, #0x68]
10078302c:     	str	xzr, [x20, #0x60]
100783030:     	ldr	x9, [x27]
100783034:     	subs	x9, x9, #0x1
100783038:     	str	x9, [x27]
10078303c:     	b.ne	0x100783050 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1378>
100783040:     	mov	x0, x27
100783044:     	ldr	x8, [x27, #0x8]
100783048:     	ldr	x8, [x8, #0x30]
10078304c:     	blr	x8
100783050:     	mov	w1, #0x75               ; =117
100783054:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
100783058:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
10078305c:     	ldr	x8, [x22, #0x8]
100783060:     	ldr	x8, [x8, #0x30]
100783064:     	mov	x0, x22
100783068:     	blr	x8
10078306c:     	ldr	x8, [x23]
100783070:     	subs	x8, x8, #0x1
100783074:     	str	x8, [x23]
100783078:     	b.ne	0x100782e18 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1140>
10078307c:     	ldr	x8, [x23, #0x8]
100783080:     	ldr	x8, [x8, #0x30]
100783084:     	mov	x0, x23
100783088:     	blr	x8
10078308c:     	ldr	x8, [x24]
100783090:     	subs	x8, x8, #0x1
100783094:     	str	x8, [x24]
100783098:     	b.ne	0x100782e28 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1150>
10078309c:     	ldr	x8, [x24, #0x8]
1007830a0:     	ldr	x8, [x8, #0x30]
1007830a4:     	mov	x0, x24
1007830a8:     	blr	x8
1007830ac:     	ldr	x8, [x25]
1007830b0:     	subs	x8, x8, #0x1
1007830b4:     	str	x8, [x25]
1007830b8:     	b.ne	0x100782e38 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1160>
1007830bc:     	ldr	x8, [x25, #0x8]
1007830c0:     	ldr	x8, [x8, #0x30]
1007830c4:     	mov	x0, x25
1007830c8:     	blr	x8
1007830cc:     	ldr	x8, [x19]
1007830d0:     	subs	x8, x8, #0x1
1007830d4:     	str	x8, [x19]
1007830d8:     	mov	x0, x27
1007830dc:     	b.ne	0x100782340 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x668>
1007830e0:     	b	0x100782328 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x650>
1007830e4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007830e8:     	ldr	x2, [x8, #0x7e0]
1007830ec:     	add	x1, sp, #0x30
1007830f0:     	mov	x0, x20
1007830f4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007830f8:     	mov	x25, #0x0               ; =0
1007830fc:     	b	0x100782c28 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0xf50>
100783100:     	ldr	q0, [x20, #0x60]
100783104:     	str	q0, [sp, #0x30]
100783108:     	ldr	x8, [x20, #0x70]
10078310c:     	str	x8, [sp, #0x40]
100783110:     	stp	xzr, xzr, [x20, #0x68]
100783114:     	str	xzr, [x20, #0x60]
100783118:     	ldr	x8, [x26]
10078311c:     	subs	x8, x8, #0x1
100783120:     	str	x8, [x26]
100783124:     	b.ne	0x10078300c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1334>
100783128:     	ldr	x8, [x26, #0x8]
10078312c:     	ldr	x8, [x8, #0x30]
100783130:     	mov	x0, x26
100783134:     	blr	x8
100783138:     	b	0x10078300c <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1334>
10078313c:     	ldr	q0, [x20, #0x60]
100783140:     	str	q0, [sp, #0x30]
100783144:     	ldr	x8, [x20, #0x70]
100783148:     	str	x8, [sp, #0x40]
10078314c:     	stp	xzr, xzr, [x20, #0x68]
100783150:     	str	xzr, [x20, #0x60]
100783154:     	mov	w1, #0x74               ; =116
100783158:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
10078315c:     	b	0x1007820c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x3f0>
100783160:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100783164:     	ldr	x2, [x8, #0x828]
100783168:     	add	x1, sp, #0x30
10078316c:     	mov	x0, x20
100783170:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100783174:     	ldr	x9, [x27]
100783178:     	subs	x9, x9, #0x1
10078317c:     	str	x9, [x27]
100783180:     	b.ne	0x100783050 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1378>
100783184:     	b	0x100783040 <_impl_backend$services$canvas_mcp_codex_config$$$function__7_connection+0x1368>

00000001007833d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register>:
1007833d0:     	stp	x28, x27, [sp, #-0x60]!
1007833d4:     	stp	x26, x25, [sp, #0x10]
1007833d8:     	stp	x24, x23, [sp, #0x20]
1007833dc:     	stp	x22, x21, [sp, #0x30]
1007833e0:     	stp	x20, x19, [sp, #0x40]
1007833e4:     	stp	x29, x30, [sp, #0x50]
1007833e8:     	add	x29, sp, #0x50
1007833ec:     	sub	sp, sp, #0x240
1007833f0:     	mov	x22, x0
1007833f4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007833f8:     	ldr	x8, [x8, #0x10]
1007833fc:     	ldr	x8, [x8]
100783400:     	stur	x8, [x29, #-0x60]
100783404:     	ldp	x23, x21, [x2]
100783408:     	ldr	x19, [x2, #0x10]
10078340c:     	stp	xzr, xzr, [x29, #-0x100]
100783410:     	stur	xzr, [x29, #-0xf0]
100783414:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100783418:     	ldr	x24, [x8, #0x508]
10078341c:     	cbz	x24, 0x10078345c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x8c>
100783420:     	ldr	x8, [x24]
100783424:     	cmp	x8, #0x2
100783428:     	b.lt	0x100783438 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x68>
10078342c:     	sub	x8, x8, #0x1
100783430:     	str	x8, [x24]
100783434:     	b	0x10078345c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x8c>
100783438:     	ldr	x9, [x24, #0x10]
10078343c:     	cbz	x9, 0x100783484 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xb4>
100783440:     	subs	x8, x8, #0x1
100783444:     	str	x8, [x24]
100783448:     	b.ne	0x10078345c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x8c>
10078344c:     	ldr	x8, [x24, #0x8]
100783450:     	ldr	x8, [x8, #0x30]
100783454:     	mov	x0, x24
100783458:     	blr	x8
10078345c:     	adrp	x20, 0x102601000 <__MergedGlobals.99+0x290>
100783460:     	add	x20, x20, #0x448
100783464:     	ldr	x1, [x20]
100783468:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10078346c:     	ldr	x2, [x8, #0xa40]
100783470:     	mov	x0, x22
100783474:     	mov	w3, #0x48               ; =72
100783478:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10078347c:     	mov	x24, x0
100783480:     	str	x0, [x20, #0xc0]
100783484:     	ldr	x9, [x22, #0x38]
100783488:     	add	x10, x24, #0x58
10078348c:     	ldr	x8, [x9, #0x8]
100783490:     	str	x8, [x24, #0x88]
100783494:     	str	x10, [x9, #0x8]
100783498:     	cbz	x8, 0x1007834e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x114>
10078349c:     	ldrb	w9, [x8, #0x45]
1007834a0:     	cmp	w9, #0x1
1007834a4:     	b.eq	0x1007834c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xf4>
1007834a8:     	ldr	x9, [x8, #0x38]
1007834ac:     	ldr	x10, [x8, #0x20]
1007834b0:     	ldrsw	x11, [x10, #0xa8]
1007834b4:     	add	x10, x10, x11, lsl #1
1007834b8:     	add	x10, x10, #0xb8
1007834bc:     	cmp	x9, x10
1007834c0:     	b.lo	0x1007834e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x114>
1007834c4:     	ldr	x9, [x24, #0x80]
1007834c8:     	cbz	x9, 0x1007834e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x114>
1007834cc:     	ldr	x8, [x8, #0x28]
1007834d0:     	str	x8, [x9, #0x10]
1007834d4:     	cbz	x8, 0x1007834e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x114>
1007834d8:     	ldr	x9, [x8]
1007834dc:     	add	x9, x9, #0x1
1007834e0:     	str	x9, [x8]
1007834e4:     	str	wzr, [x24, #0x40]
1007834e8:     	ldr	x8, [x24]
1007834ec:     	add	x8, x8, #0x1
1007834f0:     	str	x8, [x24]
1007834f4:     	mov	w8, #0x78               ; =120
1007834f8:     	str	w8, [x24, #0x28]
1007834fc:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
100783500:     	ldr	x2, [x27, #0x7a8]
100783504:     	mov	x0, x22
100783508:     	str	x23, [sp, #0x80]
10078350c:     	mov	x1, x23
100783510:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100783514:     	str	x0, [sp, #0x88]
100783518:     	str	x21, [sp, #0x78]
10078351c:     	cbz	x0, 0x10078355c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x18c>
100783520:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100783524:     	ldr	x0, [x8, #0xa48]
100783528:     	ldr	x25, [x0, #0x20]
10078352c:     	ldrb	w8, [x25, #0xa]
100783530:     	cbz	w8, 0x100784128 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xd58>
100783534:     	ldr	w8, [x25, #0xc]
100783538:     	cbz	w8, 0x100783590 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1c0>
10078353c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100783540:     	ldr	w10, [x9, #0x9c4]
100783544:     	cmp	w8, w10
100783548:     	b.ne	0x1007835b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1e4>
10078354c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100783550:     	ldr	x0, [x8, #0x510]
100783554:     	tbz	x0, #0x3f, 0x1007835d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x208>
100783558:     	b	0x100784168 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xd98>
10078355c:     	mov	x27, #0x0               ; =0
100783560:     	mov	x28, #0x0               ; =0
100783564:     	mov	x20, #0x0               ; =0
100783568:     	mov	x26, #0x0               ; =0
10078356c:     	mov	x1, #0x0                ; =0
100783570:     	ldr	q0, [x22, #0x60]
100783574:     	stur	q0, [x29, #-0x100]
100783578:     	ldr	x8, [x22, #0x70]
10078357c:     	stur	x8, [x29, #-0xf0]
100783580:     	stp	xzr, xzr, [x22, #0x68]
100783584:     	str	xzr, [x22, #0x60]
100783588:     	mov	w25, #0x78              ; =120
10078358c:     	b	0x10078383c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x46c>
100783590:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100783594:     	ldr	w8, [x9, #0x994]
100783598:     	add	w10, w8, #0x1
10078359c:     	str	w10, [x9, #0x994]
1007835a0:     	str	w8, [x25, #0xc]
1007835a4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1007835a8:     	ldr	w10, [x9, #0x9c4]
1007835ac:     	cmp	w8, w10
1007835b0:     	b.eq	0x10078354c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x17c>
1007835b4:     	str	w8, [x9, #0x9c4]
1007835b8:     	adrp	x20, 0x102601000 <__MergedGlobals.99+0x290>
1007835bc:     	add	x20, x20, #0x510
1007835c0:     	ldr	x1, [x20, #0x330]
1007835c4:     	ldr	x2, [x1, #0x18]
1007835c8:     	mov	x0, x25
1007835cc:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
1007835d0:     	str	x0, [x20]
1007835d4:     	tbnz	x0, #0x3f, 0x100784168 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xd98>
1007835d8:     	ldrb	w8, [x25, #0x9]
1007835dc:     	mov	w9, #0x1                ; =1
1007835e0:     	lsl	x8, x9, x8
1007835e4:     	add	x8, x25, x8
1007835e8:     	add	x26, x8, #0x20
1007835ec:     	add	x8, x26, x0, lsl #4
1007835f0:     	ldr	x20, [x8, #0x8]
1007835f4:     	cbz	x20, 0x10078413c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xd6c>
1007835f8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007835fc:     	ldr	x2, [x8, #0x7b0]
100783600:     	mov	x0, x22
100783604:     	ldr	x1, [sp, #0x88]
100783608:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10078360c:     	mov	x26, x0
100783610:     	cbz	x0, 0x1007837ec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x41c>
100783614:     	mov	w8, #0x79               ; =121
100783618:     	str	w8, [x24, #0x28]
10078361c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100783620:     	ldr	x2, [x8, #0x7b8]
100783624:     	mov	x0, x22
100783628:     	mov	x1, x26
10078362c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100783630:     	mov	x25, x0
100783634:     	ldr	x8, [x26]
100783638:     	subs	x8, x8, #0x1
10078363c:     	str	x8, [x26]
100783640:     	b.eq	0x10078364c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x27c>
100783644:     	cbnz	x25, 0x100783660 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x290>
100783648:     	b	0x1007837c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x3f8>
10078364c:     	ldr	x8, [x26, #0x8]
100783650:     	ldr	x8, [x8, #0x30]
100783654:     	mov	x0, x26
100783658:     	blr	x8
10078365c:     	cbz	x25, 0x1007837c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x3f8>
100783660:     	mov	w8, #0x79               ; =121
100783664:     	str	w8, [x24, #0x28]
100783668:     	stp	x25, x21, [x29, #-0x80]
10078366c:     	stur	x19, [x29, #-0x70]
100783670:     	sub	x2, x29, #0x80
100783674:     	mov	x0, x22
100783678:     	mov	x1, x20
10078367c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100783680:     	mov	x26, x0
100783684:     	ldr	x8, [x25]
100783688:     	subs	x8, x8, #0x1
10078368c:     	str	x8, [x25]
100783690:     	b.eq	0x1007837d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x408>
100783694:     	cbz	x26, 0x1007837ec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x41c>
100783698:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078369c:     	ldr	x2, [x8, #0x848]
1007836a0:     	mov	x0, x22
1007836a4:     	mov	x1, x26
1007836a8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007836ac:     	mov	x20, x0
1007836b0:     	ldr	x8, [x26]
1007836b4:     	subs	x8, x8, #0x1
1007836b8:     	str	x8, [x26]
1007836bc:     	b.eq	0x1007837fc <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x42c>
1007836c0:     	cbz	x20, 0x100783810 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x440>
1007836c4:     	mov	w8, #0x79               ; =121
1007836c8:     	str	w8, [x24, #0x28]
1007836cc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007836d0:     	ldr	x2, [x8, #0x850]
1007836d4:     	mov	x0, x22
1007836d8:     	mov	x1, x20
1007836dc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007836e0:     	ldr	x8, [x20]
1007836e4:     	subs	x8, x8, #0x1
1007836e8:     	str	x8, [x20]
1007836ec:     	mov	x21, x0
1007836f0:     	b.ne	0x100783708 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x338>
1007836f4:     	ldr	x8, [x20, #0x8]
1007836f8:     	ldr	x8, [x8, #0x30]
1007836fc:     	mov	x0, x20
100783700:     	blr	x8
100783704:     	mov	x0, x21
100783708:     	cbz	x0, 0x1007837c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x3f8>
10078370c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100783710:     	ldr	x2, [x8, #0x858]
100783714:     	mov	x0, x22
100783718:     	ldr	x1, [sp, #0x88]
10078371c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100783720:     	cbz	x0, 0x100783bf8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x828>
100783724:     	mov	x25, x0
100783728:     	mov	w8, #0x7a               ; =122
10078372c:     	str	w8, [x24, #0x28]
100783730:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100783734:     	ldr	x2, [x8, #0x860]
100783738:     	mov	x0, x22
10078373c:     	mov	x1, x25
100783740:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100783744:     	mov	x20, x0
100783748:     	ldr	x8, [x25]
10078374c:     	subs	x8, x8, #0x1
100783750:     	str	x8, [x25]
100783754:     	b.ne	0x100783768 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x398>
100783758:     	ldr	x8, [x25, #0x8]
10078375c:     	ldr	x8, [x8, #0x30]
100783760:     	mov	x0, x25
100783764:     	blr	x8
100783768:     	cbz	x20, 0x100783c08 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x838>
10078376c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100783770:     	ldr	x8, [x8, #0x3a0]
100783774:     	cmp	x20, x8
100783778:     	mov	x1, x21
10078377c:     	b.eq	0x100783c78 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x8a8>
100783780:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100783784:     	ldr	x8, [x8, #0x380]
100783788:     	mov	w25, #0x1               ; =1
10078378c:     	cmp	x20, x8
100783790:     	b.eq	0x100783c7c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x8ac>
100783794:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100783798:     	ldr	x8, [x8, #0x388]
10078379c:     	cmp	x20, x8
1007837a0:     	b.eq	0x100783c7c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x8ac>
1007837a4:     	ldr	x8, [x20, #0x8]
1007837a8:     	ldr	x9, [x8, #0x60]
1007837ac:     	cbz	x9, 0x100783c38 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x868>
1007837b0:     	ldr	x9, [x9, #0x48]
1007837b4:     	cbz	x9, 0x100783c38 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x868>
1007837b8:     	mov	x0, x20
1007837bc:     	blr	x9
1007837c0:     	sxtw	x0, w0
1007837c4:     	b	0x100783c6c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x89c>
1007837c8:     	mov	x27, #0x0               ; =0
1007837cc:     	mov	x28, #0x0               ; =0
1007837d0:     	mov	x20, #0x0               ; =0
1007837d4:     	b	0x100783818 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x448>
1007837d8:     	ldr	x8, [x25, #0x8]
1007837dc:     	ldr	x8, [x8, #0x30]
1007837e0:     	mov	x0, x25
1007837e4:     	blr	x8
1007837e8:     	cbnz	x26, 0x100783698 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2c8>
1007837ec:     	mov	x27, #0x0               ; =0
1007837f0:     	mov	x28, #0x0               ; =0
1007837f4:     	mov	x20, #0x0               ; =0
1007837f8:     	b	0x10078381c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x44c>
1007837fc:     	ldr	x8, [x26, #0x8]
100783800:     	ldr	x8, [x8, #0x30]
100783804:     	mov	x0, x26
100783808:     	blr	x8
10078380c:     	cbnz	x20, 0x1007836c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2f4>
100783810:     	mov	x27, #0x0               ; =0
100783814:     	mov	x28, #0x0               ; =0
100783818:     	mov	x26, #0x0               ; =0
10078381c:     	mov	x1, #0x0                ; =0
100783820:     	ldr	q0, [x22, #0x60]
100783824:     	stur	q0, [x29, #-0x100]
100783828:     	ldr	x8, [x22, #0x70]
10078382c:     	stur	x8, [x29, #-0xf0]
100783830:     	stp	xzr, xzr, [x22, #0x68]
100783834:     	str	xzr, [x22, #0x60]
100783838:     	mov	w25, #0x79              ; =121
10078383c:     	ldur	x21, [x29, #-0xf0]
100783840:     	cbz	x21, 0x100783880 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x4b0>
100783844:     	ldr	x8, [x21, #0x18]
100783848:     	cmp	x8, x24
10078384c:     	b.eq	0x1007838d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x500>
100783850:     	mov	x23, x26
100783854:     	mov	x26, x1
100783858:     	mov	x0, x24
10078385c:     	mov	x1, x25
100783860:     	bl	0x102443930 <_MAKE_TRACEBACK>
100783864:     	str	x21, [x0, #0x10]
100783868:     	ldr	x8, [x21]
10078386c:     	add	x8, x8, #0x1
100783870:     	str	x8, [x21]
100783874:     	ldur	x8, [x29, #-0xf0]
100783878:     	cbnz	x8, 0x10078389c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x4cc>
10078387c:     	b	0x1007838c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x4f4>
100783880:     	mov	x23, x26
100783884:     	mov	x26, x1
100783888:     	mov	x0, x24
10078388c:     	mov	x1, x25
100783890:     	bl	0x102443930 <_MAKE_TRACEBACK>
100783894:     	ldur	x8, [x29, #-0xf0]
100783898:     	cbz	x8, 0x1007838c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x4f4>
10078389c:     	ldr	x9, [x8]
1007838a0:     	subs	x9, x9, #0x1
1007838a4:     	str	x9, [x8]
1007838a8:     	b.ne	0x1007838c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x4f4>
1007838ac:     	ldr	x9, [x8, #0x8]
1007838b0:     	ldr	x9, [x9, #0x30]
1007838b4:     	mov	x21, x0
1007838b8:     	mov	x0, x8
1007838bc:     	blr	x9
1007838c0:     	mov	x0, x21
1007838c4:     	stur	x0, [x29, #-0xf0]
1007838c8:     	mov	x1, x26
1007838cc:     	mov	x26, x23
1007838d0:     	stp	x28, x27, [sp, #0x38]
1007838d4:     	stp	x26, x20, [sp, #0x28]
1007838d8:     	mov	x23, x26
1007838dc:     	mov	x26, x1
1007838e0:     	ldp	x25, x8, [sp, #0x80]
1007838e4:     	stp	x8, x1, [sp, #0x18]
1007838e8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007838ec:     	add	x1, x1, #0xba9
1007838f0:     	ldr	x21, [sp, #0x78]
1007838f4:     	stp	x21, x19, [sp, #0x8]
1007838f8:     	str	x25, [sp]
1007838fc:     	mov	x0, x24
100783900:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100783904:     	adrp	x9, 0x102601000 <__MergedGlobals.99+0x290>
100783908:     	ldr	x0, [x9, #0x508]
10078390c:     	cmp	x24, x0
100783910:     	b.ne	0x100783938 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x568>
100783914:     	ldr	x8, [x0]
100783918:     	subs	x8, x8, #0x1
10078391c:     	str	x8, [x0]
100783920:     	b.ne	0x100783934 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x564>
100783924:     	ldr	x8, [x0, #0x8]
100783928:     	ldr	x8, [x8, #0x30]
10078392c:     	blr	x8
100783930:     	adrp	x9, 0x102601000 <__MergedGlobals.99+0x290>
100783934:     	str	xzr, [x9, #0x508]
100783938:     	ldr	x8, [x22, #0x38]
10078393c:     	ldr	x9, [x8, #0x8]
100783940:     	ldp	x24, x9, [x9, #0x28]
100783944:     	str	x9, [x8, #0x8]
100783948:     	mov	w8, #-0x1               ; =-1
10078394c:     	str	w8, [x24, #0x40]
100783950:     	ldr	x0, [x24, #0x10]
100783954:     	cbz	x0, 0x10078396c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x59c>
100783958:     	str	xzr, [x24, #0x10]
10078395c:     	ldr	x8, [x0]
100783960:     	subs	x8, x8, #0x1
100783964:     	str	x8, [x0]
100783968:     	b.eq	0x100783bd8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x808>
10078396c:     	ldr	x8, [x24]
100783970:     	subs	x8, x8, #0x1
100783974:     	str	x8, [x24]
100783978:     	b.ne	0x10078398c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x5bc>
10078397c:     	ldr	x8, [x24, #0x8]
100783980:     	ldr	x8, [x8, #0x30]
100783984:     	mov	x0, x24
100783988:     	blr	x8
10078398c:     	str	xzr, [x24, #0x88]
100783990:     	ldur	q0, [x29, #-0x100]
100783994:     	str	q0, [sp, #0x90]
100783998:     	ldur	x8, [x29, #-0xf0]
10078399c:     	str	x8, [sp, #0xa0]
1007839a0:     	stp	xzr, xzr, [x29, #-0x100]
1007839a4:     	stur	xzr, [x29, #-0xf0]
1007839a8:     	ldr	x0, [sp, #0x88]
1007839ac:     	cbz	x0, 0x1007839cc <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x5fc>
1007839b0:     	ldr	x8, [x0]
1007839b4:     	subs	x8, x8, #0x1
1007839b8:     	str	x8, [x0]
1007839bc:     	b.ne	0x1007839cc <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x5fc>
1007839c0:     	ldr	x8, [x0, #0x8]
1007839c4:     	ldr	x8, [x8, #0x30]
1007839c8:     	blr	x8
1007839cc:     	cbz	x26, 0x1007839f0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x620>
1007839d0:     	ldr	x8, [x26]
1007839d4:     	subs	x8, x8, #0x1
1007839d8:     	str	x8, [x26]
1007839dc:     	b.ne	0x1007839f0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x620>
1007839e0:     	ldr	x8, [x26, #0x8]
1007839e4:     	ldr	x8, [x8, #0x30]
1007839e8:     	mov	x0, x26
1007839ec:     	blr	x8
1007839f0:     	cbz	x23, 0x100783a14 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x644>
1007839f4:     	ldr	x8, [x23]
1007839f8:     	subs	x8, x8, #0x1
1007839fc:     	str	x8, [x23]
100783a00:     	b.ne	0x100783a14 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x644>
100783a04:     	ldr	x8, [x23, #0x8]
100783a08:     	ldr	x8, [x8, #0x30]
100783a0c:     	mov	x0, x23
100783a10:     	blr	x8
100783a14:     	cbz	x20, 0x100783a38 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x668>
100783a18:     	ldr	x8, [x20]
100783a1c:     	subs	x8, x8, #0x1
100783a20:     	str	x8, [x20]
100783a24:     	b.ne	0x100783a38 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x668>
100783a28:     	ldr	x8, [x20, #0x8]
100783a2c:     	ldr	x8, [x8, #0x30]
100783a30:     	mov	x0, x20
100783a34:     	blr	x8
100783a38:     	cbz	x28, 0x100783a5c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x68c>
100783a3c:     	ldr	x8, [x28]
100783a40:     	subs	x8, x8, #0x1
100783a44:     	str	x8, [x28]
100783a48:     	b.ne	0x100783a5c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x68c>
100783a4c:     	ldr	x8, [x28, #0x8]
100783a50:     	ldr	x8, [x8, #0x30]
100783a54:     	mov	x0, x28
100783a58:     	blr	x8
100783a5c:     	cbz	x27, 0x100783a80 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x6b0>
100783a60:     	ldr	x8, [x27]
100783a64:     	subs	x8, x8, #0x1
100783a68:     	str	x8, [x27]
100783a6c:     	b.ne	0x100783a80 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x6b0>
100783a70:     	ldr	x8, [x27, #0x8]
100783a74:     	ldr	x8, [x8, #0x30]
100783a78:     	mov	x0, x27
100783a7c:     	blr	x8
100783a80:     	ldr	q0, [sp, #0x90]
100783a84:     	stur	q0, [x29, #-0x100]
100783a88:     	ldr	x8, [sp, #0xa0]
100783a8c:     	stur	x8, [x29, #-0xf0]
100783a90:     	ldr	x8, [x25]
100783a94:     	subs	x8, x8, #0x1
100783a98:     	str	x8, [x25]
100783a9c:     	b.eq	0x100783b84 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x7b4>
100783aa0:     	ldr	x8, [x21]
100783aa4:     	subs	x8, x8, #0x1
100783aa8:     	str	x8, [x21]
100783aac:     	b.eq	0x100783ba4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x7d4>
100783ab0:     	ldr	x8, [x19]
100783ab4:     	subs	x8, x8, #0x1
100783ab8:     	str	x8, [x19]
100783abc:     	b.eq	0x100783bc4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x7f4>
100783ac0:     	ldur	x8, [x29, #-0xf0]
100783ac4:     	ldp	x0, x20, [x22, #0x60]
100783ac8:     	ldr	x19, [x22, #0x70]
100783acc:     	ldur	q0, [x29, #-0x100]
100783ad0:     	str	q0, [x22, #0x60]
100783ad4:     	str	x8, [x22, #0x70]
100783ad8:     	cbz	x0, 0x100783af8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x728>
100783adc:     	ldr	x8, [x0]
100783ae0:     	subs	x8, x8, #0x1
100783ae4:     	str	x8, [x0]
100783ae8:     	b.ne	0x100783af8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x728>
100783aec:     	ldr	x8, [x0, #0x8]
100783af0:     	ldr	x8, [x8, #0x30]
100783af4:     	blr	x8
100783af8:     	cbz	x20, 0x100783b1c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x74c>
100783afc:     	ldr	x8, [x20]
100783b00:     	subs	x8, x8, #0x1
100783b04:     	str	x8, [x20]
100783b08:     	b.ne	0x100783b1c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x74c>
100783b0c:     	ldr	x8, [x20, #0x8]
100783b10:     	ldr	x8, [x8, #0x30]
100783b14:     	mov	x0, x20
100783b18:     	blr	x8
100783b1c:     	mov	x0, #0x0                ; =0
100783b20:     	cbz	x19, 0x100783b4c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x77c>
100783b24:     	ldr	x8, [x19]
100783b28:     	subs	x8, x8, #0x1
100783b2c:     	str	x8, [x19]
100783b30:     	b.ne	0x100783b4c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x77c>
100783b34:     	ldr	x8, [x19, #0x8]
100783b38:     	ldr	x8, [x8, #0x30]
100783b3c:     	mov	x20, x0
100783b40:     	mov	x0, x19
100783b44:     	blr	x8
100783b48:     	mov	x0, x20
100783b4c:     	ldur	x8, [x29, #-0x60]
100783b50:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100783b54:     	ldr	x9, [x9, #0x10]
100783b58:     	ldr	x9, [x9]
100783b5c:     	cmp	x9, x8
100783b60:     	b.ne	0x100784e50 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1a80>
100783b64:     	add	sp, sp, #0x240
100783b68:     	ldp	x29, x30, [sp, #0x50]
100783b6c:     	ldp	x20, x19, [sp, #0x40]
100783b70:     	ldp	x22, x21, [sp, #0x30]
100783b74:     	ldp	x24, x23, [sp, #0x20]
100783b78:     	ldp	x26, x25, [sp, #0x10]
100783b7c:     	ldp	x28, x27, [sp], #0x60
100783b80:     	ret
100783b84:     	ldr	x8, [x25, #0x8]
100783b88:     	ldr	x8, [x8, #0x30]
100783b8c:     	mov	x0, x25
100783b90:     	blr	x8
100783b94:     	ldr	x8, [x21]
100783b98:     	subs	x8, x8, #0x1
100783b9c:     	str	x8, [x21]
100783ba0:     	b.ne	0x100783ab0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x6e0>
100783ba4:     	ldr	x8, [x21, #0x8]
100783ba8:     	ldr	x8, [x8, #0x30]
100783bac:     	mov	x0, x21
100783bb0:     	blr	x8
100783bb4:     	ldr	x8, [x19]
100783bb8:     	subs	x8, x8, #0x1
100783bbc:     	str	x8, [x19]
100783bc0:     	b.ne	0x100783ac0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x6f0>
100783bc4:     	ldr	x8, [x19, #0x8]
100783bc8:     	ldr	x8, [x8, #0x30]
100783bcc:     	mov	x0, x19
100783bd0:     	blr	x8
100783bd4:     	b	0x100783ac0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x6f0>
100783bd8:     	ldr	x8, [x0, #0x8]
100783bdc:     	ldr	x8, [x8, #0x30]
100783be0:     	blr	x8
100783be4:     	ldr	x8, [x24]
100783be8:     	subs	x8, x8, #0x1
100783bec:     	str	x8, [x24]
100783bf0:     	b.ne	0x10078398c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x5bc>
100783bf4:     	b	0x10078397c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x5ac>
100783bf8:     	mov	x27, #0x0               ; =0
100783bfc:     	mov	x28, #0x0               ; =0
100783c00:     	mov	x20, #0x0               ; =0
100783c04:     	b	0x100783c10 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x840>
100783c08:     	mov	x27, #0x0               ; =0
100783c0c:     	mov	x28, #0x0               ; =0
100783c10:     	mov	x26, #0x0               ; =0
100783c14:     	ldr	q0, [x22, #0x60]
100783c18:     	stur	q0, [x29, #-0x100]
100783c1c:     	ldr	x8, [x22, #0x70]
100783c20:     	stur	x8, [x29, #-0xf0]
100783c24:     	stp	xzr, xzr, [x22, #0x68]
100783c28:     	str	xzr, [x22, #0x60]
100783c2c:     	mov	w25, #0x7a              ; =122
100783c30:     	mov	x1, x21
100783c34:     	b	0x10078383c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x46c>
100783c38:     	ldr	x9, [x8, #0x70]
100783c3c:     	cbz	x9, 0x100783c54 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x884>
100783c40:     	ldr	x9, [x9]
100783c44:     	cbz	x9, 0x100783c54 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x884>
100783c48:     	mov	x0, x20
100783c4c:     	blr	x9
100783c50:     	b	0x100783c6c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x89c>
100783c54:     	ldr	x8, [x8, #0x68]
100783c58:     	cbz	x8, 0x10078411c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xd4c>
100783c5c:     	ldr	x8, [x8]
100783c60:     	cbz	x8, 0x10078411c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xd4c>
100783c64:     	mov	x0, x20
100783c68:     	blr	x8
100783c6c:     	cmp	x0, #0x0
100783c70:     	mov	x1, x21
100783c74:     	b.le	0x100784090 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xcc0>
100783c78:     	mov	w25, #0x0               ; =0
100783c7c:     	ldr	x8, [x20]
100783c80:     	subs	x8, x8, #0x1
100783c84:     	str	x8, [x20]
100783c88:     	b.ne	0x100783ca0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x8d0>
100783c8c:     	ldr	x8, [x20, #0x8]
100783c90:     	ldr	x8, [x8, #0x30]
100783c94:     	mov	x0, x20
100783c98:     	blr	x8
100783c9c:     	mov	x1, x21
100783ca0:     	tbnz	w25, #0x0, 0x100783d1c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x94c>
100783ca4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100783ca8:     	ldr	x0, [x8, #0x868]
100783cac:     	mov	x21, x1
100783cb0:     	bl	0x102423778 <_BINARY_OPERATION_ADD_OBJECT_BYTES_OBJECT>
100783cb4:     	cbz	x0, 0x100783cd0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x900>
100783cb8:     	ldr	x8, [x21]
100783cbc:     	subs	x8, x8, #0x1
100783cc0:     	str	x8, [x21]
100783cc4:     	b.eq	0x100783d04 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x934>
100783cc8:     	mov	x1, x0
100783ccc:     	b	0x100783d1c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x94c>
100783cd0:     	mov	x27, #0x0               ; =0
100783cd4:     	mov	x28, #0x0               ; =0
100783cd8:     	mov	x20, #0x0               ; =0
100783cdc:     	mov	x26, #0x0               ; =0
100783ce0:     	ldr	q0, [x22, #0x60]
100783ce4:     	stur	q0, [x29, #-0x100]
100783ce8:     	ldr	x8, [x22, #0x70]
100783cec:     	stur	x8, [x29, #-0xf0]
100783cf0:     	stp	xzr, xzr, [x22, #0x68]
100783cf4:     	str	xzr, [x22, #0x60]
100783cf8:     	mov	w25, #0x7b              ; =123
100783cfc:     	mov	x1, x21
100783d00:     	b	0x10078383c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x46c>
100783d04:     	ldr	x8, [x21, #0x8]
100783d08:     	ldr	x8, [x8, #0x30]
100783d0c:     	mov	x20, x0
100783d10:     	mov	x0, x21
100783d14:     	blr	x8
100783d18:     	mov	x1, x20
100783d1c:     	str	x1, [sp, #0x70]
100783d20:     	mov	x0, x1
100783d24:     	ldp	x25, x1, [sp, #0x80]
100783d28:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
100783d2c:     	cmp	w0, #0x1
100783d30:     	b.eq	0x100783d70 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x9a0>
100783d34:     	cmn	w0, #0x1
100783d38:     	b.ne	0x100783e40 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xa70>
100783d3c:     	mov	x27, #0x0               ; =0
100783d40:     	mov	x28, #0x0               ; =0
100783d44:     	mov	x20, #0x0               ; =0
100783d48:     	mov	x26, #0x0               ; =0
100783d4c:     	ldr	q0, [x22, #0x60]
100783d50:     	stur	q0, [x29, #-0x100]
100783d54:     	ldr	x8, [x22, #0x70]
100783d58:     	stur	x8, [x29, #-0xf0]
100783d5c:     	stp	xzr, xzr, [x22, #0x68]
100783d60:     	str	xzr, [x22, #0x60]
100783d64:     	mov	w25, #0x7c              ; =124
100783d68:     	ldr	x1, [sp, #0x70]
100783d6c:     	b	0x10078383c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x46c>
100783d70:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100783d74:     	ldr	x8, [x8, #0x388]
100783d78:     	ldr	x9, [x8]
100783d7c:     	add	x9, x9, #0x1
100783d80:     	str	x9, [x8]
100783d84:     	ldr	x8, [x22, #0x38]
100783d88:     	ldr	x9, [x8, #0x8]
100783d8c:     	ldp	x20, x9, [x9, #0x28]
100783d90:     	str	x9, [x8, #0x8]
100783d94:     	mov	w8, #-0x1               ; =-1
100783d98:     	str	w8, [x20, #0x40]
100783d9c:     	ldr	x0, [x20, #0x10]
100783da0:     	cbz	x0, 0x100783dc4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x9f4>
100783da4:     	str	xzr, [x20, #0x10]
100783da8:     	ldr	x8, [x0]
100783dac:     	subs	x8, x8, #0x1
100783db0:     	str	x8, [x0]
100783db4:     	b.ne	0x100783dc4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x9f4>
100783db8:     	ldr	x8, [x0, #0x8]
100783dbc:     	ldr	x8, [x8, #0x30]
100783dc0:     	blr	x8
100783dc4:     	ldr	x8, [x20]
100783dc8:     	subs	x8, x8, #0x1
100783dcc:     	str	x8, [x20]
100783dd0:     	ldr	x21, [sp, #0x78]
100783dd4:     	ldr	x23, [sp, #0x88]
100783dd8:     	b.ne	0x100783dec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xa1c>
100783ddc:     	ldr	x8, [x20, #0x8]
100783de0:     	ldr	x8, [x8, #0x30]
100783de4:     	mov	x0, x20
100783de8:     	blr	x8
100783dec:     	mov	x27, #0x0               ; =0
100783df0:     	mov	x28, #0x0               ; =0
100783df4:     	mov	x24, #0x0               ; =0
100783df8:     	mov	x26, #0x0               ; =0
100783dfc:     	str	xzr, [x20, #0x88]
100783e00:     	ldr	x8, [x23]
100783e04:     	subs	x8, x8, #0x1
100783e08:     	str	x8, [x23]
100783e0c:     	ldr	x0, [sp, #0x70]
100783e10:     	b.ne	0x100783e28 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xa58>
100783e14:     	ldr	x8, [x23, #0x8]
100783e18:     	ldr	x8, [x8, #0x30]
100783e1c:     	mov	x0, x23
100783e20:     	blr	x8
100783e24:     	ldr	x0, [sp, #0x70]
100783e28:     	ldr	x8, [x0]
100783e2c:     	subs	x8, x8, #0x1
100783e30:     	str	x8, [x0]
100783e34:     	b.eq	0x100783f98 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xbc8>
100783e38:     	cbnz	x26, 0x100783fa8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xbd8>
100783e3c:     	b	0x100783fc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xbf8>
100783e40:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100783e44:     	add	x28, x28, #0xf78
100783e48:     	ldr	x2, [x28, #0x1d0]
100783e4c:     	mov	x0, x22
100783e50:     	mov	x1, x25
100783e54:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100783e58:     	mov	x20, x0
100783e5c:     	cbz	x0, 0x100783f8c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xbbc>
100783e60:     	ldr	x2, [x28, #0x2d0]
100783e64:     	mov	x0, x22
100783e68:     	mov	x1, x20
100783e6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100783e70:     	mov	x25, x0
100783e74:     	ldr	x8, [x20]
100783e78:     	subs	x8, x8, #0x1
100783e7c:     	str	x8, [x20]
100783e80:     	b.ne	0x100783e94 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xac4>
100783e84:     	ldr	x8, [x20, #0x8]
100783e88:     	ldr	x8, [x8, #0x30]
100783e8c:     	mov	x0, x20
100783e90:     	blr	x8
100783e94:     	cbz	x25, 0x1007840e8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xd18>
100783e98:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100783e9c:     	ldr	x2, [x8, #0x870]
100783ea0:     	mov	x0, x22
100783ea4:     	mov	x1, x25
100783ea8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100783eac:     	mov	x20, x0
100783eb0:     	ldr	x8, [x25]
100783eb4:     	subs	x8, x8, #0x1
100783eb8:     	str	x8, [x25]
100783ebc:     	b.ne	0x100783ed0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xb00>
100783ec0:     	ldr	x8, [x25, #0x8]
100783ec4:     	ldr	x8, [x8, #0x30]
100783ec8:     	mov	x0, x25
100783ecc:     	blr	x8
100783ed0:     	cbz	x20, 0x100783f8c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xbbc>
100783ed4:     	mov	w8, #0x7e               ; =126
100783ed8:     	str	w8, [x24, #0x28]
100783edc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100783ee0:     	add	x8, x8, #0x878
100783ee4:     	ldp	x9, x3, [x8]
100783ee8:     	add	x2, x9, #0x18
100783eec:     	mov	x0, x22
100783ef0:     	mov	x1, x20
100783ef4:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100783ef8:     	ldr	x8, [x20]
100783efc:     	subs	x8, x8, #0x1
100783f00:     	str	x8, [x20]
100783f04:     	b.ne	0x100783f20 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xb50>
100783f08:     	ldr	x8, [x20, #0x8]
100783f0c:     	ldr	x8, [x8, #0x30]
100783f10:     	mov	x21, x0
100783f14:     	mov	x0, x20
100783f18:     	blr	x8
100783f1c:     	mov	x0, x21
100783f20:     	ldr	x20, [sp, #0x80]
100783f24:     	cbz	x0, 0x1007840e8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xd18>
100783f28:     	ldr	x8, [x0]
100783f2c:     	subs	x8, x8, #0x1
100783f30:     	str	x8, [x0]
100783f34:     	b.ne	0x100783f44 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xb74>
100783f38:     	ldr	x8, [x0, #0x8]
100783f3c:     	ldr	x8, [x8, #0x30]
100783f40:     	blr	x8
100783f44:     	ldr	x0, [sp, #0x88]
100783f48:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
100783f4c:     	cbz	w0, 0x10078419c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xdcc>
100783f50:     	cmn	w0, #0x1
100783f54:     	b.ne	0x1007841a8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xdd8>
100783f58:     	mov	x27, #0x0               ; =0
100783f5c:     	mov	x28, #0x0               ; =0
100783f60:     	mov	x20, #0x0               ; =0
100783f64:     	mov	x26, #0x0               ; =0
100783f68:     	ldr	q0, [x22, #0x60]
100783f6c:     	stur	q0, [x29, #-0x100]
100783f70:     	ldr	x8, [x22, #0x70]
100783f74:     	stur	x8, [x29, #-0xf0]
100783f78:     	stp	xzr, xzr, [x22, #0x68]
100783f7c:     	str	xzr, [x22, #0x60]
100783f80:     	mov	w25, #0x80              ; =128
100783f84:     	ldr	x1, [sp, #0x70]
100783f88:     	b	0x10078383c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x46c>
100783f8c:     	mov	x27, #0x0               ; =0
100783f90:     	mov	x28, #0x0               ; =0
100783f94:     	b	0x1007840f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xd24>
100783f98:     	ldr	x8, [x0, #0x8]
100783f9c:     	ldr	x8, [x8, #0x30]
100783fa0:     	blr	x8
100783fa4:     	cbz	x26, 0x100783fc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xbf8>
100783fa8:     	ldr	x8, [x26]
100783fac:     	subs	x8, x8, #0x1
100783fb0:     	str	x8, [x26]
100783fb4:     	b.ne	0x100783fc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xbf8>
100783fb8:     	ldr	x8, [x26, #0x8]
100783fbc:     	ldr	x8, [x8, #0x30]
100783fc0:     	mov	x0, x26
100783fc4:     	blr	x8
100783fc8:     	cbz	x24, 0x100783fec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xc1c>
100783fcc:     	ldr	x8, [x24]
100783fd0:     	subs	x8, x8, #0x1
100783fd4:     	str	x8, [x24]
100783fd8:     	b.ne	0x100783fec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xc1c>
100783fdc:     	ldr	x8, [x24, #0x8]
100783fe0:     	ldr	x8, [x8, #0x30]
100783fe4:     	mov	x0, x24
100783fe8:     	blr	x8
100783fec:     	cbz	x28, 0x100784010 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xc40>
100783ff0:     	ldr	x8, [x28]
100783ff4:     	subs	x8, x8, #0x1
100783ff8:     	str	x8, [x28]
100783ffc:     	b.ne	0x100784010 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xc40>
100784000:     	ldr	x8, [x28, #0x8]
100784004:     	ldr	x8, [x8, #0x30]
100784008:     	mov	x0, x28
10078400c:     	blr	x8
100784010:     	cbz	x27, 0x100784034 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xc64>
100784014:     	ldr	x8, [x27]
100784018:     	subs	x8, x8, #0x1
10078401c:     	str	x8, [x27]
100784020:     	b.ne	0x100784034 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xc64>
100784024:     	ldr	x8, [x27, #0x8]
100784028:     	ldr	x8, [x8, #0x30]
10078402c:     	mov	x0, x27
100784030:     	blr	x8
100784034:     	ldr	x8, [x25]
100784038:     	subs	x8, x8, #0x1
10078403c:     	str	x8, [x25]
100784040:     	b.ne	0x100784054 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xc84>
100784044:     	ldr	x8, [x25, #0x8]
100784048:     	ldr	x8, [x8, #0x30]
10078404c:     	mov	x0, x25
100784050:     	blr	x8
100784054:     	ldr	x8, [x21]
100784058:     	subs	x8, x8, #0x1
10078405c:     	str	x8, [x21]
100784060:     	b.ne	0x100784074 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xca4>
100784064:     	ldr	x8, [x21, #0x8]
100784068:     	ldr	x8, [x8, #0x30]
10078406c:     	mov	x0, x21
100784070:     	blr	x8
100784074:     	ldr	x8, [x19]
100784078:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078407c:     	ldr	x0, [x0, #0x388]
100784080:     	subs	x8, x8, #0x1
100784084:     	str	x8, [x19]
100784088:     	b.ne	0x100783b4c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x77c>
10078408c:     	b	0x100783b34 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x764>
100784090:     	cbz	x0, 0x100783c7c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x8ac>
100784094:     	ldr	q0, [x22, #0x60]
100784098:     	stur	q0, [x29, #-0x100]
10078409c:     	ldr	x8, [x22, #0x70]
1007840a0:     	stur	x8, [x29, #-0xf0]
1007840a4:     	stp	xzr, xzr, [x22, #0x68]
1007840a8:     	str	xzr, [x22, #0x60]
1007840ac:     	ldr	x8, [x20]
1007840b0:     	subs	x8, x8, #0x1
1007840b4:     	str	x8, [x20]
1007840b8:     	b.ne	0x1007840d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xd00>
1007840bc:     	ldr	x8, [x20, #0x8]
1007840c0:     	ldr	x8, [x8, #0x30]
1007840c4:     	mov	x0, x20
1007840c8:     	blr	x8
1007840cc:     	mov	x1, x21
1007840d0:     	mov	x27, #0x0               ; =0
1007840d4:     	mov	x28, #0x0               ; =0
1007840d8:     	mov	x20, #0x0               ; =0
1007840dc:     	mov	x26, #0x0               ; =0
1007840e0:     	mov	w25, #0x7a              ; =122
1007840e4:     	b	0x10078383c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x46c>
1007840e8:     	mov	x27, #0x0               ; =0
1007840ec:     	mov	x28, #0x0               ; =0
1007840f0:     	mov	x20, #0x0               ; =0
1007840f4:     	mov	x26, #0x0               ; =0
1007840f8:     	ldr	q0, [x22, #0x60]
1007840fc:     	stur	q0, [x29, #-0x100]
100784100:     	ldr	x8, [x22, #0x70]
100784104:     	stur	x8, [x29, #-0xf0]
100784108:     	stp	xzr, xzr, [x22, #0x68]
10078410c:     	str	xzr, [x22, #0x60]
100784110:     	mov	w25, #0x7e              ; =126
100784114:     	ldr	x1, [sp, #0x70]
100784118:     	b	0x10078383c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x46c>
10078411c:     	mov	w25, #0x0               ; =0
100784120:     	mov	x1, x21
100784124:     	b	0x100783c7c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x8ac>
100784128:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078412c:     	ldr	x1, [x8, #0x840]
100784130:     	bl	0x100777884 <_GET_STRING_DICT_VALUE>
100784134:     	mov	x20, x0
100784138:     	b	0x100784164 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xd94>
10078413c:     	adrp	x20, 0x102601000 <__MergedGlobals.99+0x290>
100784140:     	add	x20, x20, #0x510
100784144:     	ldr	x1, [x20, #0x330]
100784148:     	ldr	x2, [x1, #0x18]
10078414c:     	mov	x0, x25
100784150:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100784154:     	str	x0, [x20]
100784158:     	tbnz	x0, #0x3f, 0x100784168 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xd98>
10078415c:     	add	x8, x26, x0, lsl #4
100784160:     	ldr	x20, [x8, #0x8]
100784164:     	cbnz	x20, 0x1007835f8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x228>
100784168:     	sub	x1, x29, #0x100
10078416c:     	sub	x2, x29, #0x80
100784170:     	mov	x0, x22
100784174:     	bl	0x10249bed8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register.cold.1>
100784178:     	tbz	w0, #0x0, 0x100784194 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xdc4>
10078417c:     	mov	x27, #0x0               ; =0
100784180:     	mov	x28, #0x0               ; =0
100784184:     	mov	x20, #0x0               ; =0
100784188:     	mov	x26, #0x0               ; =0
10078418c:     	mov	x1, #0x0                ; =0
100784190:     	b	0x100783838 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x468>
100784194:     	ldur	x20, [x29, #-0x80]
100784198:     	b	0x1007835f8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x228>
10078419c:     	mov	x20, #0x0               ; =0
1007841a0:     	mov	x26, #0x0               ; =0
1007841a4:     	b	0x1007845e0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1210>
1007841a8:     	ldr	x2, [x28, #0x1d0]
1007841ac:     	mov	x0, x22
1007841b0:     	mov	x1, x20
1007841b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007841b8:     	mov	x20, x0
1007841bc:     	cbz	x0, 0x1007843b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xfe8>
1007841c0:     	mov	w8, #0x81               ; =129
1007841c4:     	str	w8, [x24, #0x28]
1007841c8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007841cc:     	add	x8, x8, #0x888
1007841d0:     	ldp	x2, x8, [x8]
1007841d4:     	ldr	x3, [x8, #0x18]
1007841d8:     	mov	x0, x22
1007841dc:     	mov	x1, x20
1007841e0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007841e4:     	mov	x21, x0
1007841e8:     	ldr	x8, [x20]
1007841ec:     	subs	x8, x8, #0x1
1007841f0:     	str	x8, [x20]
1007841f4:     	b.ne	0x100784208 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xe38>
1007841f8:     	ldr	x8, [x20, #0x8]
1007841fc:     	ldr	x8, [x8, #0x30]
100784200:     	mov	x0, x20
100784204:     	blr	x8
100784208:     	cbz	x21, 0x1007843c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xff4>
10078420c:     	mov	w8, #0x83               ; =131
100784210:     	str	w8, [x24, #0x28]
100784214:     	ldr	x2, [x28, #0x118]
100784218:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078421c:     	ldr	x8, [x8, #0x898]
100784220:     	ldr	x3, [x8, #0x18]
100784224:     	mov	x0, x22
100784228:     	mov	x26, x21
10078422c:     	mov	x1, x21
100784230:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100784234:     	cbz	x0, 0x1007843f8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1028>
100784238:     	mov	x28, x0
10078423c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100784240:     	add	x8, x8, #0xf78
100784244:     	ldr	x2, [x8, #0xb0]
100784248:     	mov	x0, x22
10078424c:     	mov	x1, x28
100784250:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100784254:     	cbz	x0, 0x100784428 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1058>
100784258:     	mov	x25, x0
10078425c:     	mov	w8, #0x83               ; =131
100784260:     	str	w8, [x24, #0x28]
100784264:     	mov	x0, x22
100784268:     	mov	x1, x25
10078426c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100784270:     	mov	x20, x0
100784274:     	ldr	x8, [x25]
100784278:     	subs	x8, x8, #0x1
10078427c:     	str	x8, [x25]
100784280:     	b.ne	0x100784294 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xec4>
100784284:     	ldr	x8, [x25, #0x8]
100784288:     	ldr	x8, [x8, #0x30]
10078428c:     	mov	x0, x25
100784290:     	blr	x8
100784294:     	cbz	x20, 0x100784434 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1064>
100784298:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10078429c:     	add	x8, x8, #0xf78
1007842a0:     	ldr	x2, [x8, #0xb8]
1007842a4:     	mov	x0, x22
1007842a8:     	mov	x1, x28
1007842ac:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1007842b0:     	mov	x23, x0
1007842b4:     	cbz	x0, 0x100784438 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1068>
1007842b8:     	ldr	x8, [x20]
1007842bc:     	add	x8, x8, #0x1
1007842c0:     	str	x8, [x20]
1007842c4:     	mov	w8, #0x84               ; =132
1007842c8:     	str	w8, [x24, #0x28]
1007842cc:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007842d0:     	ldr	x2, [x8, #0x8a0]
1007842d4:     	mov	x0, x22
1007842d8:     	mov	x1, x20
1007842dc:     	ldr	x3, [sp, #0x88]
1007842e0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007842e4:     	cbz	x0, 0x10078480c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x143c>
1007842e8:     	ldr	x8, [x0]
1007842ec:     	subs	x8, x8, #0x1
1007842f0:     	str	x8, [x0]
1007842f4:     	b.ne	0x100784304 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xf34>
1007842f8:     	ldr	x8, [x0, #0x8]
1007842fc:     	ldr	x8, [x8, #0x30]
100784300:     	blr	x8
100784304:     	mov	w8, #0x83               ; =131
100784308:     	str	w8, [x24, #0x28]
10078430c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100784310:     	ldr	x2, [x8, #0x8a8]
100784314:     	mov	x0, x22
100784318:     	mov	x1, x23
10078431c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100784320:     	cbz	x0, 0x100784c50 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1880>
100784324:     	ldr	x8, [x0]
100784328:     	subs	x8, x8, #0x1
10078432c:     	str	x8, [x0]
100784330:     	b.ne	0x100784340 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xf70>
100784334:     	ldr	x8, [x0, #0x8]
100784338:     	ldr	x8, [x8, #0x30]
10078433c:     	blr	x8
100784340:     	ldr	x8, [x28]
100784344:     	subs	x8, x8, #0x1
100784348:     	str	x8, [x28]
10078434c:     	b.eq	0x100784d18 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1948>
100784350:     	ldr	x8, [x20]
100784354:     	subs	x8, x8, #0x1
100784358:     	str	x8, [x20]
10078435c:     	b.eq	0x100784d38 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1968>
100784360:     	ldr	x8, [x23]
100784364:     	subs	x8, x8, #0x1
100784368:     	str	x8, [x23]
10078436c:     	b.eq	0x100784d58 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1988>
100784370:     	mov	w8, #0x86               ; =134
100784374:     	str	w8, [x24, #0x28]
100784378:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078437c:     	add	x8, x8, #0x8b0
100784380:     	ldp	x2, x8, [x8]
100784384:     	ldr	x3, [x8, #0x18]
100784388:     	mov	x0, x22
10078438c:     	mov	x1, x26
100784390:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100784394:     	cbnz	x0, 0x1007845b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x11e8>
100784398:     	ldr	q0, [x22, #0x60]
10078439c:     	stur	q0, [x29, #-0x100]
1007843a0:     	ldr	x8, [x22, #0x70]
1007843a4:     	stur	x8, [x29, #-0xf0]
1007843a8:     	stp	xzr, xzr, [x22, #0x68]
1007843ac:     	str	xzr, [x22, #0x60]
1007843b0:     	mov	w25, #0x86              ; =134
1007843b4:     	b	0x1007844ec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x111c>
1007843b8:     	mov	x27, #0x0               ; =0
1007843bc:     	mov	x28, #0x0               ; =0
1007843c0:     	b	0x1007843d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1000>
1007843c4:     	mov	x27, #0x0               ; =0
1007843c8:     	mov	x28, #0x0               ; =0
1007843cc:     	mov	x20, #0x0               ; =0
1007843d0:     	mov	x26, #0x0               ; =0
1007843d4:     	ldr	q0, [x22, #0x60]
1007843d8:     	stur	q0, [x29, #-0x100]
1007843dc:     	ldr	x8, [x22, #0x70]
1007843e0:     	stur	x8, [x29, #-0xf0]
1007843e4:     	stp	xzr, xzr, [x22, #0x68]
1007843e8:     	str	xzr, [x22, #0x60]
1007843ec:     	mov	w25, #0x81              ; =129
1007843f0:     	ldr	x1, [sp, #0x70]
1007843f4:     	b	0x10078383c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x46c>
1007843f8:     	mov	x27, #0x0               ; =0
1007843fc:     	ldr	q0, [x22, #0x60]
100784400:     	stur	q0, [x29, #-0x100]
100784404:     	ldr	x8, [x22, #0x70]
100784408:     	stur	x8, [x29, #-0xf0]
10078440c:     	stp	xzr, xzr, [x22, #0x68]
100784410:     	str	xzr, [x22, #0x60]
100784414:     	str	x8, [sp, #0x160]
100784418:     	ldur	q0, [x29, #-0x100]
10078441c:     	str	q0, [sp, #0x150]
100784420:     	mov	w25, #0x83              ; =131
100784424:     	b	0x1007844d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1108>
100784428:     	mov	x23, #0x0               ; =0
10078442c:     	mov	x20, #0x0               ; =0
100784430:     	b	0x100784438 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1068>
100784434:     	mov	x23, #0x0               ; =0
100784438:     	mov	x27, #0x0               ; =0
10078443c:     	ldr	q0, [x22, #0x60]
100784440:     	stur	q0, [x29, #-0x100]
100784444:     	ldr	x8, [x22, #0x70]
100784448:     	stur	x8, [x29, #-0xf0]
10078444c:     	stp	xzr, xzr, [x22, #0x68]
100784450:     	str	xzr, [x22, #0x60]
100784454:     	mov	w25, #0x83              ; =131
100784458:     	ldur	q0, [x29, #-0x100]
10078445c:     	str	q0, [sp, #0x150]
100784460:     	ldur	x8, [x29, #-0xf0]
100784464:     	str	x8, [sp, #0x160]
100784468:     	stp	xzr, xzr, [x29, #-0xf8]
10078446c:     	stur	xzr, [x29, #-0x100]
100784470:     	ldr	x8, [x28]
100784474:     	subs	x8, x8, #0x1
100784478:     	str	x8, [x28]
10078447c:     	b.ne	0x100784490 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x10c0>
100784480:     	ldr	x8, [x28, #0x8]
100784484:     	ldr	x8, [x8, #0x30]
100784488:     	mov	x0, x28
10078448c:     	blr	x8
100784490:     	cbz	x20, 0x1007844b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x10e4>
100784494:     	ldr	x8, [x20]
100784498:     	subs	x8, x8, #0x1
10078449c:     	str	x8, [x20]
1007844a0:     	b.ne	0x1007844b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x10e4>
1007844a4:     	ldr	x8, [x20, #0x8]
1007844a8:     	ldr	x8, [x8, #0x30]
1007844ac:     	mov	x0, x20
1007844b0:     	blr	x8
1007844b4:     	cbz	x23, 0x1007844d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1108>
1007844b8:     	ldr	x8, [x23]
1007844bc:     	subs	x8, x8, #0x1
1007844c0:     	str	x8, [x23]
1007844c4:     	b.ne	0x1007844d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1108>
1007844c8:     	ldr	x8, [x23, #0x8]
1007844cc:     	ldr	x8, [x8, #0x30]
1007844d0:     	mov	x0, x23
1007844d4:     	blr	x8
1007844d8:     	ldr	q0, [sp, #0x150]
1007844dc:     	stur	q0, [x29, #-0x100]
1007844e0:     	ldr	x8, [sp, #0x160]
1007844e4:     	stur	x8, [x29, #-0xf0]
1007844e8:     	mov	x20, x27
1007844ec:     	ldur	q0, [x29, #-0x100]
1007844f0:     	str	q0, [sp, #0x130]
1007844f4:     	ldur	x8, [x29, #-0xf0]
1007844f8:     	str	x8, [sp, #0x140]
1007844fc:     	stp	xzr, xzr, [x29, #-0xf8]
100784500:     	stur	xzr, [x29, #-0x100]
100784504:     	ldr	x27, [x22, #0x140]
100784508:     	cbz	x27, 0x100784518 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1148>
10078450c:     	ldr	x8, [x27]
100784510:     	add	x8, x8, #0x1
100784514:     	str	x8, [x27]
100784518:     	ldr	x21, [sp, #0x140]
10078451c:     	cbz	x21, 0x100784548 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1178>
100784520:     	cbz	w25, 0x100784580 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x11b0>
100784524:     	mov	x0, x24
100784528:     	mov	x1, x25
10078452c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100784530:     	mov	x25, x0
100784534:     	str	x21, [x0, #0x10]
100784538:     	ldr	x8, [x21]
10078453c:     	add	x8, x8, #0x1
100784540:     	str	x8, [x21]
100784544:     	b	0x100784558 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1188>
100784548:     	mov	x0, x24
10078454c:     	mov	x1, x25
100784550:     	bl	0x102443930 <_MAKE_TRACEBACK>
100784554:     	mov	x25, x0
100784558:     	ldr	x0, [sp, #0x140]
10078455c:     	cbz	x0, 0x10078457c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x11ac>
100784560:     	ldr	x8, [x0]
100784564:     	subs	x8, x8, #0x1
100784568:     	str	x8, [x0]
10078456c:     	b.ne	0x10078457c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x11ac>
100784570:     	ldr	x8, [x0, #0x8]
100784574:     	ldr	x8, [x8, #0x30]
100784578:     	blr	x8
10078457c:     	str	x25, [sp, #0x140]
100784580:     	add	x1, sp, #0x130
100784584:     	mov	x0, x22
100784588:     	bl	0x10077c434 <_PUBLISH_CURRENT_EXCEPTION>
10078458c:     	ldr	x8, [x22, #0x140]
100784590:     	ldr	x1, [x8, #0x8]
100784594:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100784598:     	ldr	x8, [x8, #0xe8]
10078459c:     	ldr	x2, [x8]
1007845a0:     	mov	x0, x22
1007845a4:     	bl	0x10077c574 <_EXCEPTION_MATCH_BOOL>
1007845a8:     	cbz	w0, 0x1007846fc <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x132c>
1007845ac:     	ldr	x0, [x22, #0x140]
1007845b0:     	str	x27, [x22, #0x140]
1007845b4:     	cbz	x0, 0x1007845d4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1204>
1007845b8:     	ldr	x8, [x0]
1007845bc:     	subs	x8, x8, #0x1
1007845c0:     	str	x8, [x0]
1007845c4:     	b.ne	0x1007845d4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1204>
1007845c8:     	ldr	x8, [x0, #0x8]
1007845cc:     	ldr	x8, [x8, #0x30]
1007845d0:     	blr	x8
1007845d4:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
1007845d8:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007845dc:     	add	x28, x28, #0xf78
1007845e0:     	bl	0x100785cec <_module_var_accessor_backend$services$canvas_mcp_codex_config$tempfile>
1007845e4:     	cbz	x0, 0x100784f28 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1b58>
1007845e8:     	mov	x1, x0
1007845ec:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007845f0:     	ldr	x2, [x8, #0x8c8]
1007845f4:     	mov	x0, x22
1007845f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007845fc:     	cbz	x0, 0x1007847c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x13f0>
100784600:     	mov	x25, x0
100784604:     	mov	x23, x27
100784608:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
10078460c:     	ldr	x8, [x8, #0x8d0]
100784610:     	str	x8, [sp, #0x68]
100784614:     	ldr	x2, [x28, #0x1d0]
100784618:     	mov	x0, x22
10078461c:     	ldr	x1, [sp, #0x80]
100784620:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100784624:     	cbz	x0, 0x1007846c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x12f0>
100784628:     	mov	x8, x28
10078462c:     	mov	x28, x0
100784630:     	mov	x21, x8
100784634:     	ldr	x2, [x8, #0x2d0]
100784638:     	mov	x0, x22
10078463c:     	mov	x1, x28
100784640:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100784644:     	mov	x27, x0
100784648:     	ldr	x8, [x28]
10078464c:     	subs	x8, x8, #0x1
100784650:     	str	x8, [x28]
100784654:     	b.ne	0x100784668 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1298>
100784658:     	ldr	x8, [x28, #0x8]
10078465c:     	ldr	x8, [x8, #0x30]
100784660:     	mov	x0, x28
100784664:     	blr	x8
100784668:     	cbz	x27, 0x1007846c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x12f0>
10078466c:     	mov	w8, #0x89               ; =137
100784670:     	str	w8, [x24, #0x28]
100784674:     	ldr	x8, [sp, #0x68]
100784678:     	stp	x8, x27, [x29, #-0xc0]
10078467c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100784680:     	ldr	x3, [x8, #0x8d8]
100784684:     	sub	x2, x29, #0xc0
100784688:     	mov	x0, x22
10078468c:     	mov	x1, x25
100784690:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100784694:     	mov	x28, x0
100784698:     	ldr	x8, [x25]
10078469c:     	subs	x8, x8, #0x1
1007846a0:     	str	x8, [x25]
1007846a4:     	b.eq	0x10078478c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x13bc>
1007846a8:     	ldr	x8, [x27]
1007846ac:     	subs	x8, x8, #0x1
1007846b0:     	str	x8, [x27]
1007846b4:     	b.eq	0x1007847ac <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x13dc>
1007846b8:     	cbz	x28, 0x1007847c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x13f0>
1007846bc:     	b	0x100784974 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x15a4>
1007846c0:     	ldr	q0, [x22, #0x60]
1007846c4:     	stur	q0, [x29, #-0x100]
1007846c8:     	ldr	x8, [x22, #0x70]
1007846cc:     	stur	x8, [x29, #-0xf0]
1007846d0:     	stp	xzr, xzr, [x22, #0x68]
1007846d4:     	str	xzr, [x22, #0x60]
1007846d8:     	ldr	x8, [x25]
1007846dc:     	subs	x8, x8, #0x1
1007846e0:     	str	x8, [x25]
1007846e4:     	b.ne	0x1007847d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1408>
1007846e8:     	ldr	x8, [x25, #0x8]
1007846ec:     	ldr	x8, [x8, #0x30]
1007846f0:     	mov	x0, x25
1007846f4:     	blr	x8
1007846f8:     	b	0x1007847d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1408>
1007846fc:     	sub	x1, x29, #0x100
100784700:     	mov	x0, x22
100784704:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100784708:     	tbz	w0, #0x0, 0x100784f88 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1bb8>
10078470c:     	mov	w25, #0x0               ; =0
100784710:     	ldur	x8, [x29, #-0xf0]
100784714:     	cbz	x8, 0x10078472c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x135c>
100784718:     	ldr	x9, [x8, #0x18]
10078471c:     	cmp	x9, x24
100784720:     	b.ne	0x10078472c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x135c>
100784724:     	ldr	w8, [x8, #0x24]
100784728:     	str	w8, [x24, #0x28]
10078472c:     	ldur	q0, [x29, #-0x100]
100784730:     	stur	q0, [x29, #-0xc0]
100784734:     	ldur	x8, [x29, #-0xf0]
100784738:     	stur	x8, [x29, #-0xb0]
10078473c:     	stp	xzr, xzr, [x29, #-0xf8]
100784740:     	stur	xzr, [x29, #-0x100]
100784744:     	ldr	x0, [x22, #0x140]
100784748:     	str	x27, [x22, #0x140]
10078474c:     	cbz	x0, 0x10078476c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x139c>
100784750:     	ldr	x8, [x0]
100784754:     	subs	x8, x8, #0x1
100784758:     	str	x8, [x0]
10078475c:     	b.ne	0x10078476c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x139c>
100784760:     	ldr	x8, [x0, #0x8]
100784764:     	ldr	x8, [x8, #0x30]
100784768:     	blr	x8
10078476c:     	mov	x27, #0x0               ; =0
100784770:     	mov	x28, #0x0               ; =0
100784774:     	ldur	q0, [x29, #-0xc0]
100784778:     	stur	q0, [x29, #-0x100]
10078477c:     	ldur	x8, [x29, #-0xb0]
100784780:     	stur	x8, [x29, #-0xf0]
100784784:     	ldr	x1, [sp, #0x70]
100784788:     	b	0x10078383c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x46c>
10078478c:     	ldr	x8, [x25, #0x8]
100784790:     	ldr	x8, [x8, #0x30]
100784794:     	mov	x0, x25
100784798:     	blr	x8
10078479c:     	ldr	x8, [x27]
1007847a0:     	subs	x8, x8, #0x1
1007847a4:     	str	x8, [x27]
1007847a8:     	b.ne	0x1007846b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x12e8>
1007847ac:     	ldr	x8, [x27, #0x8]
1007847b0:     	ldr	x8, [x8, #0x30]
1007847b4:     	mov	x0, x27
1007847b8:     	blr	x8
1007847bc:     	cbnz	x28, 0x100784974 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x15a4>
1007847c0:     	ldr	q0, [x22, #0x60]
1007847c4:     	stur	q0, [x29, #-0x100]
1007847c8:     	ldr	x8, [x22, #0x70]
1007847cc:     	stur	x8, [x29, #-0xf0]
1007847d0:     	stp	xzr, xzr, [x22, #0x68]
1007847d4:     	str	xzr, [x22, #0x60]
1007847d8:     	ldur	q0, [x29, #-0x100]
1007847dc:     	stur	q0, [x29, #-0xe0]
1007847e0:     	ldur	x8, [x29, #-0xf0]
1007847e4:     	stur	x8, [x29, #-0xd0]
1007847e8:     	ldr	x1, [sp, #0x70]
1007847ec:     	mov	x27, #0x0               ; =0
1007847f0:     	mov	x28, #0x0               ; =0
1007847f4:     	ldur	q0, [x29, #-0xe0]
1007847f8:     	stur	q0, [x29, #-0x100]
1007847fc:     	ldur	x8, [x29, #-0xd0]
100784800:     	stur	x8, [x29, #-0xf0]
100784804:     	mov	w25, #0x89              ; =137
100784808:     	b	0x10078383c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x46c>
10078480c:     	mov	x27, x22
100784810:     	ldr	q0, [x27, #0x60]!
100784814:     	stur	q0, [x29, #-0x100]
100784818:     	ldr	x8, [x27, #0x10]
10078481c:     	stp	xzr, xzr, [x27]
100784820:     	str	xzr, [x27, #0x10]
100784824:     	stur	x8, [x29, #-0x70]
100784828:     	ldur	q0, [x29, #-0x100]
10078482c:     	stur	q0, [x29, #-0x80]
100784830:     	stp	xzr, xzr, [x29, #-0xf8]
100784834:     	stur	xzr, [x29, #-0x100]
100784838:     	ldr	x8, [x27, #0xe0]
10078483c:     	str	x8, [sp, #0x68]
100784840:     	cbz	x8, 0x100784854 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1484>
100784844:     	ldr	x9, [sp, #0x68]
100784848:     	ldr	x8, [x9]
10078484c:     	add	x8, x8, #0x1
100784850:     	str	x8, [x9]
100784854:     	ldur	x21, [x29, #-0x70]
100784858:     	mov	x0, x24
10078485c:     	mov	w1, #0x84               ; =132
100784860:     	bl	0x102443930 <_MAKE_TRACEBACK>
100784864:     	mov	x25, x0
100784868:     	cbz	x21, 0x10078487c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x14ac>
10078486c:     	str	x21, [x25, #0x10]
100784870:     	ldr	x8, [x21]
100784874:     	add	x8, x8, #0x1
100784878:     	str	x8, [x21]
10078487c:     	ldur	x0, [x29, #-0x70]
100784880:     	cbz	x0, 0x1007848a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x14d0>
100784884:     	ldr	x8, [x0]
100784888:     	subs	x8, x8, #0x1
10078488c:     	str	x8, [x0]
100784890:     	b.ne	0x1007848a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x14d0>
100784894:     	ldr	x8, [x0, #0x8]
100784898:     	ldr	x8, [x8, #0x30]
10078489c:     	blr	x8
1007848a0:     	stur	x25, [x29, #-0x70]
1007848a4:     	sub	x1, x29, #0x80
1007848a8:     	mov	x0, x22
1007848ac:     	bl	0x10077c434 <_PUBLISH_CURRENT_EXCEPTION>
1007848b0:     	ldr	x8, [x22, #0x140]
1007848b4:     	ldr	x1, [x8, #0x8]
1007848b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007848bc:     	ldr	x8, [x8, #0xc0]
1007848c0:     	ldr	x2, [x8]
1007848c4:     	mov	x0, x22
1007848c8:     	bl	0x10077c574 <_EXCEPTION_MATCH_BOOL>
1007848cc:     	mov	x21, x0
1007848d0:     	cbz	w0, 0x100784c70 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x18a0>
1007848d4:     	ldr	x8, [x22, #0x140]
1007848d8:     	ldr	x9, [x8, #0x8]
1007848dc:     	ldr	x10, [x8, #0x28]
1007848e0:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007848e4:     	ldr	x11, [x11, #0x388]
1007848e8:     	cmp	x10, #0x0
1007848ec:     	csel	x10, x11, x10, eq
1007848f0:     	mov	w11, #0x83              ; =131
1007848f4:     	str	w11, [x24, #0x28]
1007848f8:     	stp	x9, x8, [x29, #-0xa0]
1007848fc:     	stur	x10, [x29, #-0x90]
100784900:     	sub	x2, x29, #0xa0
100784904:     	mov	x0, x22
100784908:     	mov	x1, x23
10078490c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100784910:     	cbz	x0, 0x100784954 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1584>
100784914:     	mov	x25, x0
100784918:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
10078491c:     	str	w0, [sp, #0x60]
100784920:     	ldr	x8, [x25]
100784924:     	subs	x8, x8, #0x1
100784928:     	str	x8, [x25]
10078492c:     	b.ne	0x100784940 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1570>
100784930:     	ldr	x8, [x25, #0x8]
100784934:     	ldr	x8, [x8, #0x30]
100784938:     	mov	x0, x25
10078493c:     	blr	x8
100784940:     	ldr	w8, [sp, #0x60]
100784944:     	cbz	w8, 0x100784c70 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x18a0>
100784948:     	ldr	w8, [sp, #0x60]
10078494c:     	cmn	w8, #0x1
100784950:     	b.ne	0x100784e54 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1a84>
100784954:     	ldr	q0, [x22, #0x60]
100784958:     	stur	q0, [x29, #-0x100]
10078495c:     	ldr	x8, [x22, #0x70]
100784960:     	stur	x8, [x29, #-0xf0]
100784964:     	stp	xzr, xzr, [x27, #0x8]
100784968:     	str	xzr, [x27]
10078496c:     	mov	w25, #0x83              ; =131
100784970:     	b	0x100784ca0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x18d0>
100784974:     	mov	x0, x28
100784978:     	bl	0x10249b690 <_MAKE_UNPACK_ITERATOR>
10078497c:     	mov	x25, x0
100784980:     	ldr	x8, [x28]
100784984:     	subs	x8, x8, #0x1
100784988:     	str	x8, [x28]
10078498c:     	b.ne	0x1007849a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x15d0>
100784990:     	ldr	x8, [x28, #0x8]
100784994:     	ldr	x8, [x8, #0x30]
100784998:     	mov	x0, x28
10078499c:     	blr	x8
1007849a0:     	cbz	x25, 0x1007847c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x13f0>
1007849a4:     	sub	x1, x29, #0x100
1007849a8:     	mov	x0, x22
1007849ac:     	mov	x2, x25
1007849b0:     	mov	w3, #0x0                ; =0
1007849b4:     	bl	0x10077b0f8 <_UNPACK_NEXT>
1007849b8:     	mov	x28, x0
1007849bc:     	cbz	x0, 0x100784dac <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x19dc>
1007849c0:     	sub	x1, x29, #0x100
1007849c4:     	mov	x0, x22
1007849c8:     	mov	x2, x25
1007849cc:     	mov	w3, #0x1                ; =1
1007849d0:     	bl	0x10077b0f8 <_UNPACK_NEXT>
1007849d4:     	mov	x27, x0
1007849d8:     	cbz	x0, 0x100784db0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x19e0>
1007849dc:     	sub	x1, x29, #0x100
1007849e0:     	mov	x0, x22
1007849e4:     	mov	x2, x25
1007849e8:     	bl	0x10077b160 <_UNPACK_ITERATOR_CHECK>
1007849ec:     	tbz	w0, #0x0, 0x100784db0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x19e0>
1007849f0:     	ldr	x8, [x25]
1007849f4:     	subs	x8, x8, #0x1
1007849f8:     	str	x8, [x25]
1007849fc:     	b.eq	0x100784eb8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1ae8>
100784a00:     	ldr	x8, [x28]
100784a04:     	cbz	x8, 0x100784ed0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1b00>
100784a08:     	ldr	x8, [x27]
100784a0c:     	cbz	x8, 0x100784ee8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1b18>
100784a10:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100784a14:     	mov	x1, x0
100784a18:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100784a1c:     	add	x8, x8, #0x8e0
100784a20:     	ldr	x9, [x8, #0x8]
100784a24:     	mov	w10, #0x8b              ; =139
100784a28:     	str	w10, [x24, #0x28]
100784a2c:     	stp	x28, x9, [x29, #-0xc0]
100784a30:     	ldr	x2, [x8]
100784a34:     	sub	x3, x29, #0xc0
100784a38:     	mov	x0, x22
100784a3c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100784a40:     	str	x0, [sp, #0x60]
100784a44:     	cbz	x0, 0x100784efc <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1b2c>
100784a48:     	ldr	x2, [x21, #0xb0]
100784a4c:     	mov	x0, x22
100784a50:     	ldr	x1, [sp, #0x60]
100784a54:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100784a58:     	cbz	x0, 0x100784e90 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1ac0>
100784a5c:     	mov	x25, x0
100784a60:     	mov	w8, #0x8b               ; =139
100784a64:     	str	w8, [x24, #0x28]
100784a68:     	mov	x0, x22
100784a6c:     	mov	x1, x25
100784a70:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100784a74:     	str	x0, [sp, #0x68]
100784a78:     	ldr	x8, [x25]
100784a7c:     	subs	x8, x8, #0x1
100784a80:     	str	x8, [x25]
100784a84:     	b.ne	0x100784a98 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x16c8>
100784a88:     	ldr	x8, [x25, #0x8]
100784a8c:     	ldr	x8, [x8, #0x30]
100784a90:     	mov	x0, x25
100784a94:     	blr	x8
100784a98:     	ldr	x8, [sp, #0x68]
100784a9c:     	cbz	x8, 0x100784e90 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1ac0>
100784aa0:     	ldr	x2, [x21, #0xb8]
100784aa4:     	mov	x0, x22
100784aa8:     	ldr	x1, [sp, #0x60]
100784aac:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100784ab0:     	str	x0, [sp, #0x58]
100784ab4:     	cbz	x0, 0x100784f40 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1b70>
100784ab8:     	ldr	x9, [sp, #0x68]
100784abc:     	ldr	x8, [x9]
100784ac0:     	add	x8, x8, #0x1
100784ac4:     	str	x8, [x9]
100784ac8:     	cbz	x20, 0x100784aec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x171c>
100784acc:     	ldr	x8, [x20]
100784ad0:     	subs	x8, x8, #0x1
100784ad4:     	str	x8, [x20]
100784ad8:     	b.ne	0x100784aec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x171c>
100784adc:     	ldr	x8, [x20, #0x8]
100784ae0:     	ldr	x8, [x8, #0x30]
100784ae4:     	mov	x0, x20
100784ae8:     	blr	x8
100784aec:     	mov	w8, #0x8c               ; =140
100784af0:     	str	w8, [x24, #0x28]
100784af4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100784af8:     	ldr	x2, [x8, #0x8a0]
100784afc:     	mov	x0, x22
100784b00:     	ldp	x1, x3, [sp, #0x68]
100784b04:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100784b08:     	cbz	x0, 0x100784f48 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1b78>
100784b0c:     	ldr	x8, [x0]
100784b10:     	subs	x8, x8, #0x1
100784b14:     	str	x8, [x0]
100784b18:     	b.ne	0x100784b28 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1758>
100784b1c:     	ldr	x8, [x0, #0x8]
100784b20:     	ldr	x8, [x8, #0x30]
100784b24:     	blr	x8
100784b28:     	mov	w8, #0x8d               ; =141
100784b2c:     	str	w8, [x24, #0x28]
100784b30:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100784b34:     	ldr	x2, [x8, #0x8f0]
100784b38:     	mov	x0, x22
100784b3c:     	ldr	x1, [sp, #0x68]
100784b40:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100784b44:     	cbz	x0, 0x100784f68 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1b98>
100784b48:     	ldr	x8, [x0]
100784b4c:     	subs	x8, x8, #0x1
100784b50:     	str	x8, [x0]
100784b54:     	b.ne	0x100784b64 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1794>
100784b58:     	ldr	x8, [x0, #0x8]
100784b5c:     	ldr	x8, [x8, #0x30]
100784b60:     	blr	x8
100784b64:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100784b68:     	mov	x1, x0
100784b6c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100784b70:     	ldr	x2, [x8, #0x8f8]
100784b74:     	mov	x0, x22
100784b78:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100784b7c:     	cbz	x0, 0x10078500c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1c3c>
100784b80:     	mov	x20, x0
100784b84:     	mov	w8, #0x8e               ; =142
100784b88:     	str	w8, [x24, #0x28]
100784b8c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100784b90:     	ldr	x2, [x8, #0x900]
100784b94:     	mov	x0, x22
100784b98:     	ldr	x1, [sp, #0x68]
100784b9c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100784ba0:     	cbz	x0, 0x100784f98 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1bc8>
100784ba4:     	mov	x25, x0
100784ba8:     	mov	w8, #0x8e               ; =142
100784bac:     	str	w8, [x24, #0x28]
100784bb0:     	mov	x0, x22
100784bb4:     	mov	x1, x20
100784bb8:     	mov	x2, x25
100784bbc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100784bc0:     	str	x0, [sp, #0x50]
100784bc4:     	ldr	x8, [x20]
100784bc8:     	subs	x8, x8, #0x1
100784bcc:     	str	x8, [x20]
100784bd0:     	b.eq	0x100784fd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1c04>
100784bd4:     	ldr	x8, [x25]
100784bd8:     	subs	x8, x8, #0x1
100784bdc:     	str	x8, [x25]
100784be0:     	b.eq	0x100784ff4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1c24>
100784be4:     	ldr	x8, [sp, #0x50]
100784be8:     	cbz	x8, 0x10078500c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1c3c>
100784bec:     	ldr	x9, [sp, #0x50]
100784bf0:     	ldr	x8, [x9]
100784bf4:     	subs	x8, x8, #0x1
100784bf8:     	str	x8, [x9]
100784bfc:     	b.ne	0x100784c10 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1840>
100784c00:     	ldr	x0, [sp, #0x50]
100784c04:     	ldr	x8, [x0, #0x8]
100784c08:     	ldr	x8, [x8, #0x30]
100784c0c:     	blr	x8
100784c10:     	mov	w8, #0x8b               ; =139
100784c14:     	str	w8, [x24, #0x28]
100784c18:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100784c1c:     	ldr	x2, [x8, #0x8a8]
100784c20:     	mov	x0, x22
100784c24:     	ldr	x1, [sp, #0x58]
100784c28:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100784c2c:     	cbnz	x0, 0x100785538 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2168>
100784c30:     	ldr	q0, [x22, #0x60]
100784c34:     	stur	q0, [x29, #-0x100]
100784c38:     	ldr	x8, [x22, #0x70]
100784c3c:     	stur	x8, [x29, #-0xf0]
100784c40:     	stp	xzr, xzr, [x22, #0x68]
100784c44:     	str	xzr, [x22, #0x60]
100784c48:     	mov	w25, #0x8b              ; =139
100784c4c:     	b	0x100785214 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1e44>
100784c50:     	ldr	q0, [x22, #0x60]
100784c54:     	stur	q0, [x29, #-0x100]
100784c58:     	ldr	x8, [x22, #0x70]
100784c5c:     	stur	x8, [x29, #-0xf0]
100784c60:     	stp	xzr, xzr, [x22, #0x68]
100784c64:     	str	xzr, [x22, #0x60]
100784c68:     	mov	w25, #0x83              ; =131
100784c6c:     	b	0x100784d10 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1940>
100784c70:     	sub	x1, x29, #0x100
100784c74:     	mov	x0, x22
100784c78:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100784c7c:     	tbz	w0, #0x0, 0x100785a30 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2660>
100784c80:     	mov	w25, #0x0               ; =0
100784c84:     	ldur	x8, [x29, #-0xf0]
100784c88:     	cbz	x8, 0x100784ca0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x18d0>
100784c8c:     	ldr	x9, [x8, #0x18]
100784c90:     	cmp	x9, x24
100784c94:     	b.ne	0x100784ca0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x18d0>
100784c98:     	ldr	w8, [x8, #0x24]
100784c9c:     	str	w8, [x24, #0x28]
100784ca0:     	ldur	q0, [x29, #-0x100]
100784ca4:     	stur	q0, [x29, #-0xa0]
100784ca8:     	ldur	x8, [x29, #-0xf0]
100784cac:     	stur	x8, [x29, #-0x90]
100784cb0:     	stp	xzr, xzr, [x29, #-0xf8]
100784cb4:     	stur	xzr, [x29, #-0x100]
100784cb8:     	ldr	x0, [x22, #0x140]
100784cbc:     	ldr	x8, [sp, #0x68]
100784cc0:     	str	x8, [x22, #0x140]
100784cc4:     	cbz	x0, 0x100784ce4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1914>
100784cc8:     	ldr	x8, [x0]
100784ccc:     	subs	x8, x8, #0x1
100784cd0:     	str	x8, [x0]
100784cd4:     	b.ne	0x100784ce4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1914>
100784cd8:     	ldr	x8, [x0, #0x8]
100784cdc:     	ldr	x8, [x8, #0x30]
100784ce0:     	blr	x8
100784ce4:     	ldur	q0, [x29, #-0xa0]
100784ce8:     	str	q0, [sp, #0x170]
100784cec:     	ldur	x8, [x29, #-0x90]
100784cf0:     	str	x8, [sp, #0x180]
100784cf4:     	stp	xzr, xzr, [x29, #-0xf8]
100784cf8:     	stur	xzr, [x29, #-0x100]
100784cfc:     	cbz	w21, 0x100784d6c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x199c>
100784d00:     	ldur	q0, [x29, #-0xa0]
100784d04:     	stur	q0, [x29, #-0x100]
100784d08:     	ldur	x8, [x29, #-0x90]
100784d0c:     	stur	x8, [x29, #-0xf0]
100784d10:     	mov	x27, x20
100784d14:     	b	0x100784458 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1088>
100784d18:     	ldr	x8, [x28, #0x8]
100784d1c:     	ldr	x8, [x8, #0x30]
100784d20:     	mov	x0, x28
100784d24:     	blr	x8
100784d28:     	ldr	x8, [x20]
100784d2c:     	subs	x8, x8, #0x1
100784d30:     	str	x8, [x20]
100784d34:     	b.ne	0x100784360 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xf90>
100784d38:     	ldr	x8, [x20, #0x8]
100784d3c:     	ldr	x8, [x8, #0x30]
100784d40:     	mov	x0, x20
100784d44:     	blr	x8
100784d48:     	ldr	x8, [x23]
100784d4c:     	subs	x8, x8, #0x1
100784d50:     	str	x8, [x23]
100784d54:     	b.ne	0x100784370 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xfa0>
100784d58:     	ldr	x8, [x23, #0x8]
100784d5c:     	ldr	x8, [x8, #0x30]
100784d60:     	mov	x0, x23
100784d64:     	blr	x8
100784d68:     	b	0x100784370 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xfa0>
100784d6c:     	mov	w8, #0x83               ; =131
100784d70:     	str	w8, [x24, #0x28]
100784d74:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100784d78:     	ldr	x2, [x8, #0x8a8]
100784d7c:     	mov	x0, x22
100784d80:     	mov	x1, x23
100784d84:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100784d88:     	cbz	x0, 0x100784e68 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1a98>
100784d8c:     	ldr	x8, [x0]
100784d90:     	subs	x8, x8, #0x1
100784d94:     	str	x8, [x0]
100784d98:     	b.ne	0x100784d00 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1930>
100784d9c:     	ldr	x8, [x0, #0x8]
100784da0:     	ldr	x8, [x8, #0x30]
100784da4:     	blr	x8
100784da8:     	b	0x100784d00 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1930>
100784dac:     	mov	x27, #0x0               ; =0
100784db0:     	ldur	q0, [x29, #-0x100]
100784db4:     	stur	q0, [x29, #-0xc0]
100784db8:     	ldur	x8, [x29, #-0xf0]
100784dbc:     	stur	x8, [x29, #-0xb0]
100784dc0:     	stp	xzr, xzr, [x29, #-0xf8]
100784dc4:     	stur	xzr, [x29, #-0x100]
100784dc8:     	ldr	x8, [x25]
100784dcc:     	subs	x8, x8, #0x1
100784dd0:     	str	x8, [x25]
100784dd4:     	b.ne	0x100784de8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1a18>
100784dd8:     	ldr	x8, [x25, #0x8]
100784ddc:     	ldr	x8, [x8, #0x30]
100784de0:     	mov	x0, x25
100784de4:     	blr	x8
100784de8:     	ldur	q0, [x29, #-0xc0]
100784dec:     	stur	q0, [x29, #-0xe0]
100784df0:     	ldur	x8, [x29, #-0xb0]
100784df4:     	stur	x8, [x29, #-0xd0]
100784df8:     	stp	xzr, xzr, [x29, #-0xf8]
100784dfc:     	stur	xzr, [x29, #-0x100]
100784e00:     	cbz	x28, 0x100784e24 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1a54>
100784e04:     	ldr	x8, [x28]
100784e08:     	subs	x8, x8, #0x1
100784e0c:     	str	x8, [x28]
100784e10:     	b.ne	0x100784e24 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1a54>
100784e14:     	ldr	x8, [x28, #0x8]
100784e18:     	ldr	x8, [x8, #0x30]
100784e1c:     	mov	x0, x28
100784e20:     	blr	x8
100784e24:     	ldr	x1, [sp, #0x70]
100784e28:     	cbz	x27, 0x1007847ec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x141c>
100784e2c:     	ldr	x8, [x27]
100784e30:     	subs	x8, x8, #0x1
100784e34:     	str	x8, [x27]
100784e38:     	b.ne	0x1007847ec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x141c>
100784e3c:     	ldr	x8, [x27, #0x8]
100784e40:     	ldr	x8, [x8, #0x30]
100784e44:     	mov	x0, x27
100784e48:     	blr	x8
100784e4c:     	b	0x1007847e8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1418>
100784e50:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100784e54:     	ldr	x0, [x22, #0x140]
100784e58:     	ldr	x8, [sp, #0x68]
100784e5c:     	str	x8, [x22, #0x140]
100784e60:     	cbnz	x0, 0x100784324 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xf54>
100784e64:     	b	0x100784340 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xf70>
100784e68:     	ldr	q0, [x22, #0x60]
100784e6c:     	stur	q0, [x29, #-0x100]
100784e70:     	ldr	x8, [x22, #0x70]
100784e74:     	stur	x8, [x29, #-0xf0]
100784e78:     	stp	xzr, xzr, [x27, #0x8]
100784e7c:     	str	xzr, [x27]
100784e80:     	add	x0, sp, #0x170
100784e84:     	bl	0x100785c54 <_RELEASE_ERROR_OCCURRED_STATE>
100784e88:     	mov	w25, #0x83              ; =131
100784e8c:     	b	0x100784d10 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1940>
100784e90:     	str	xzr, [sp, #0x58]
100784e94:     	str	xzr, [sp, #0x68]
100784e98:     	ldr	q0, [x22, #0x60]
100784e9c:     	stur	q0, [x29, #-0x100]
100784ea0:     	ldr	x8, [x22, #0x70]
100784ea4:     	stur	x8, [x29, #-0xf0]
100784ea8:     	stp	xzr, xzr, [x22, #0x68]
100784eac:     	str	xzr, [x22, #0x60]
100784eb0:     	mov	w25, #0x8b              ; =139
100784eb4:     	b	0x100785218 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1e48>
100784eb8:     	ldr	x8, [x25, #0x8]
100784ebc:     	ldr	x8, [x8, #0x30]
100784ec0:     	mov	x0, x25
100784ec4:     	blr	x8
100784ec8:     	ldr	x8, [x28]
100784ecc:     	cbnz	x8, 0x100784a08 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1638>
100784ed0:     	ldr	x8, [x28, #0x8]
100784ed4:     	ldr	x8, [x8, #0x30]
100784ed8:     	mov	x0, x28
100784edc:     	blr	x8
100784ee0:     	ldr	x8, [x27]
100784ee4:     	cbnz	x8, 0x100784a10 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1640>
100784ee8:     	ldr	x8, [x27, #0x8]
100784eec:     	ldr	x8, [x8, #0x30]
100784ef0:     	mov	x0, x27
100784ef4:     	blr	x8
100784ef8:     	b	0x100784a10 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1640>
100784efc:     	ldr	q0, [x22, #0x60]
100784f00:     	stur	q0, [x29, #-0x100]
100784f04:     	ldr	x8, [x22, #0x70]
100784f08:     	stur	x8, [x29, #-0xf0]
100784f0c:     	stp	xzr, xzr, [x22, #0x68]
100784f10:     	str	xzr, [x22, #0x60]
100784f14:     	str	x8, [sp, #0x100]
100784f18:     	ldur	q0, [x29, #-0x100]
100784f1c:     	str	q0, [sp, #0xf0]
100784f20:     	mov	w25, #0x8b              ; =139
100784f24:     	b	0x1007852ac <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1edc>
100784f28:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100784f2c:     	ldr	x2, [x8, #0x8c0]
100784f30:     	sub	x1, x29, #0x100
100784f34:     	mov	x0, x22
100784f38:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100784f3c:     	b	0x1007847d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1408>
100784f40:     	str	xzr, [sp, #0x58]
100784f44:     	b	0x100784e98 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1ac8>
100784f48:     	ldr	q0, [x22, #0x60]
100784f4c:     	stur	q0, [x29, #-0x100]
100784f50:     	ldr	x8, [x22, #0x70]
100784f54:     	stur	x8, [x29, #-0xf0]
100784f58:     	stp	xzr, xzr, [x22, #0x68]
100784f5c:     	str	xzr, [x22, #0x60]
100784f60:     	mov	w1, #0x8c               ; =140
100784f64:     	b	0x100785028 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1c58>
100784f68:     	ldr	q0, [x22, #0x60]
100784f6c:     	stur	q0, [x29, #-0x100]
100784f70:     	ldr	x8, [x22, #0x70]
100784f74:     	stur	x8, [x29, #-0xf0]
100784f78:     	stp	xzr, xzr, [x22, #0x68]
100784f7c:     	str	xzr, [x22, #0x60]
100784f80:     	mov	w1, #0x8d               ; =141
100784f84:     	b	0x100785028 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1c58>
100784f88:     	mov	w25, #0x82              ; =130
100784f8c:     	ldur	x8, [x29, #-0xf0]
100784f90:     	cbnz	x8, 0x100784718 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1348>
100784f94:     	b	0x10078472c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x135c>
100784f98:     	ldr	q0, [x22, #0x60]
100784f9c:     	stur	q0, [x29, #-0x100]
100784fa0:     	ldr	x8, [x22, #0x70]
100784fa4:     	stur	x8, [x29, #-0xf0]
100784fa8:     	stp	xzr, xzr, [x22, #0x68]
100784fac:     	str	xzr, [x22, #0x60]
100784fb0:     	ldr	x8, [x20]
100784fb4:     	subs	x8, x8, #0x1
100784fb8:     	str	x8, [x20]
100784fbc:     	b.ne	0x100785024 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1c54>
100784fc0:     	ldr	x8, [x20, #0x8]
100784fc4:     	ldr	x8, [x8, #0x30]
100784fc8:     	mov	x0, x20
100784fcc:     	blr	x8
100784fd0:     	b	0x100785024 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1c54>
100784fd4:     	ldr	x8, [x20, #0x8]
100784fd8:     	ldr	x8, [x8, #0x30]
100784fdc:     	mov	x0, x20
100784fe0:     	blr	x8
100784fe4:     	ldr	x8, [x25]
100784fe8:     	subs	x8, x8, #0x1
100784fec:     	str	x8, [x25]
100784ff0:     	b.ne	0x100784be4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1814>
100784ff4:     	ldr	x8, [x25, #0x8]
100784ff8:     	ldr	x8, [x8, #0x30]
100784ffc:     	mov	x0, x25
100785000:     	blr	x8
100785004:     	ldr	x8, [sp, #0x50]
100785008:     	cbnz	x8, 0x100784bec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x181c>
10078500c:     	ldr	q0, [x22, #0x60]
100785010:     	stur	q0, [x29, #-0x100]
100785014:     	ldr	x8, [x22, #0x70]
100785018:     	stur	x8, [x29, #-0xf0]
10078501c:     	stp	xzr, xzr, [x22, #0x68]
100785020:     	str	xzr, [x22, #0x60]
100785024:     	mov	w1, #0x8e               ; =142
100785028:     	ldur	q0, [x29, #-0x100]
10078502c:     	stur	q0, [x29, #-0xc0]
100785030:     	ldur	x8, [x29, #-0xf0]
100785034:     	stur	x8, [x29, #-0xb0]
100785038:     	stp	xzr, xzr, [x29, #-0xf8]
10078503c:     	stur	xzr, [x29, #-0x100]
100785040:     	ldr	x8, [x22, #0x140]
100785044:     	str	x8, [sp, #0x50]
100785048:     	cbz	x8, 0x10078505c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1c8c>
10078504c:     	ldr	x9, [sp, #0x50]
100785050:     	ldr	x8, [x9]
100785054:     	add	x8, x8, #0x1
100785058:     	str	x8, [x9]
10078505c:     	ldur	x25, [x29, #-0xb0]
100785060:     	mov	x0, x24
100785064:     	bl	0x102443930 <_MAKE_TRACEBACK>
100785068:     	mov	x20, x0
10078506c:     	cbz	x25, 0x100785080 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1cb0>
100785070:     	str	x25, [x20, #0x10]
100785074:     	ldr	x8, [x25]
100785078:     	add	x8, x8, #0x1
10078507c:     	str	x8, [x25]
100785080:     	ldur	x0, [x29, #-0xb0]
100785084:     	cbz	x0, 0x1007850a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1cd4>
100785088:     	ldr	x8, [x0]
10078508c:     	subs	x8, x8, #0x1
100785090:     	str	x8, [x0]
100785094:     	b.ne	0x1007850a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1cd4>
100785098:     	ldr	x8, [x0, #0x8]
10078509c:     	ldr	x8, [x8, #0x30]
1007850a0:     	blr	x8
1007850a4:     	stur	x20, [x29, #-0xb0]
1007850a8:     	sub	x1, x29, #0xc0
1007850ac:     	mov	x0, x22
1007850b0:     	bl	0x10077c434 <_PUBLISH_CURRENT_EXCEPTION>
1007850b4:     	ldr	x8, [x22, #0x140]
1007850b8:     	ldr	x1, [x8, #0x8]
1007850bc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007850c0:     	ldr	x8, [x8, #0xc0]
1007850c4:     	ldr	x2, [x8]
1007850c8:     	mov	x0, x22
1007850cc:     	bl	0x10077c574 <_EXCEPTION_MATCH_BOOL>
1007850d0:     	str	w0, [sp, #0x4c]
1007850d4:     	cbz	w0, 0x100785170 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1da0>
1007850d8:     	ldr	x8, [x22, #0x140]
1007850dc:     	ldr	x9, [x8, #0x8]
1007850e0:     	ldr	x10, [x8, #0x28]
1007850e4:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007850e8:     	ldr	x11, [x11, #0x388]
1007850ec:     	cmp	x10, #0x0
1007850f0:     	csel	x10, x11, x10, eq
1007850f4:     	mov	w11, #0x8b              ; =139
1007850f8:     	str	w11, [x24, #0x28]
1007850fc:     	stp	x9, x8, [x29, #-0xe0]
100785100:     	stur	x10, [x29, #-0xd0]
100785104:     	sub	x2, x29, #0xe0
100785108:     	mov	x0, x22
10078510c:     	ldr	x1, [sp, #0x58]
100785110:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100785114:     	cbz	x0, 0x100785150 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1d80>
100785118:     	mov	x25, x0
10078511c:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
100785120:     	mov	x20, x0
100785124:     	ldr	x8, [x25]
100785128:     	subs	x8, x8, #0x1
10078512c:     	str	x8, [x25]
100785130:     	b.ne	0x100785144 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1d74>
100785134:     	ldr	x8, [x25, #0x8]
100785138:     	ldr	x8, [x8, #0x30]
10078513c:     	mov	x0, x25
100785140:     	blr	x8
100785144:     	cbz	w20, 0x100785170 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1da0>
100785148:     	cmn	w20, #0x1
10078514c:     	b.ne	0x100785528 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2158>
100785150:     	ldr	q0, [x22, #0x60]
100785154:     	stur	q0, [x29, #-0x100]
100785158:     	ldr	x8, [x22, #0x70]
10078515c:     	stur	x8, [x29, #-0xf0]
100785160:     	stp	xzr, xzr, [x22, #0x68]
100785164:     	str	xzr, [x22, #0x60]
100785168:     	mov	w25, #0x8b              ; =139
10078516c:     	b	0x1007851a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1dd0>
100785170:     	sub	x1, x29, #0x100
100785174:     	mov	x0, x22
100785178:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10078517c:     	tbz	w0, #0x0, 0x100785b8c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x27bc>
100785180:     	mov	w25, #0x0               ; =0
100785184:     	ldur	x8, [x29, #-0xf0]
100785188:     	cbz	x8, 0x1007851a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1dd0>
10078518c:     	ldr	x9, [x8, #0x18]
100785190:     	cmp	x9, x24
100785194:     	b.ne	0x1007851a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1dd0>
100785198:     	ldr	w8, [x8, #0x24]
10078519c:     	str	w8, [x24, #0x28]
1007851a0:     	ldur	q0, [x29, #-0x100]
1007851a4:     	stur	q0, [x29, #-0xe0]
1007851a8:     	ldur	x8, [x29, #-0xf0]
1007851ac:     	stur	x8, [x29, #-0xd0]
1007851b0:     	stp	xzr, xzr, [x29, #-0xf8]
1007851b4:     	stur	xzr, [x29, #-0x100]
1007851b8:     	ldr	x0, [x22, #0x140]
1007851bc:     	ldr	x8, [sp, #0x50]
1007851c0:     	str	x8, [x22, #0x140]
1007851c4:     	cbz	x0, 0x1007851e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1e14>
1007851c8:     	ldr	x8, [x0]
1007851cc:     	subs	x8, x8, #0x1
1007851d0:     	str	x8, [x0]
1007851d4:     	b.ne	0x1007851e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1e14>
1007851d8:     	ldr	x8, [x0, #0x8]
1007851dc:     	ldr	x8, [x8, #0x30]
1007851e0:     	blr	x8
1007851e4:     	ldur	q0, [x29, #-0xe0]
1007851e8:     	str	q0, [sp, #0x110]
1007851ec:     	ldur	x8, [x29, #-0xd0]
1007851f0:     	str	x8, [sp, #0x120]
1007851f4:     	stp	xzr, xzr, [x29, #-0xf8]
1007851f8:     	stur	xzr, [x29, #-0x100]
1007851fc:     	ldr	w8, [sp, #0x4c]
100785200:     	cbz	w8, 0x1007854e8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2118>
100785204:     	ldur	q0, [x29, #-0xe0]
100785208:     	stur	q0, [x29, #-0x100]
10078520c:     	ldur	x8, [x29, #-0xd0]
100785210:     	stur	x8, [x29, #-0xf0]
100785214:     	ldr	x20, [sp, #0x68]
100785218:     	ldur	q0, [x29, #-0x100]
10078521c:     	str	q0, [sp, #0xf0]
100785220:     	ldur	x8, [x29, #-0xf0]
100785224:     	str	x8, [sp, #0x100]
100785228:     	stp	xzr, xzr, [x29, #-0xf8]
10078522c:     	stur	xzr, [x29, #-0x100]
100785230:     	ldr	x9, [sp, #0x60]
100785234:     	ldr	x8, [x9]
100785238:     	subs	x8, x8, #0x1
10078523c:     	str	x8, [x9]
100785240:     	b.ne	0x100785254 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1e84>
100785244:     	ldr	x0, [sp, #0x60]
100785248:     	ldr	x8, [x0, #0x8]
10078524c:     	ldr	x8, [x8, #0x30]
100785250:     	blr	x8
100785254:     	ldr	x8, [sp, #0x68]
100785258:     	cbz	x8, 0x100785280 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1eb0>
10078525c:     	ldr	x9, [sp, #0x68]
100785260:     	ldr	x8, [x9]
100785264:     	subs	x8, x8, #0x1
100785268:     	str	x8, [x9]
10078526c:     	b.ne	0x100785280 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1eb0>
100785270:     	ldr	x0, [sp, #0x68]
100785274:     	ldr	x8, [x0, #0x8]
100785278:     	ldr	x8, [x8, #0x30]
10078527c:     	blr	x8
100785280:     	ldr	x8, [sp, #0x58]
100785284:     	cbz	x8, 0x1007852ac <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1edc>
100785288:     	ldr	x9, [sp, #0x58]
10078528c:     	ldr	x8, [x9]
100785290:     	subs	x8, x8, #0x1
100785294:     	str	x8, [x9]
100785298:     	b.ne	0x1007852ac <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1edc>
10078529c:     	ldr	x0, [sp, #0x58]
1007852a0:     	ldr	x8, [x0, #0x8]
1007852a4:     	ldr	x8, [x8, #0x30]
1007852a8:     	blr	x8
1007852ac:     	ldr	q0, [sp, #0xf0]
1007852b0:     	stur	q0, [x29, #-0x100]
1007852b4:     	ldr	x8, [sp, #0x100]
1007852b8:     	stur	x8, [x29, #-0xf0]
1007852bc:     	ldur	q0, [x29, #-0x100]
1007852c0:     	str	q0, [sp, #0xd0]
1007852c4:     	ldur	x8, [x29, #-0xf0]
1007852c8:     	str	x8, [sp, #0xe0]
1007852cc:     	stp	xzr, xzr, [x29, #-0xf8]
1007852d0:     	stur	xzr, [x29, #-0x100]
1007852d4:     	ldr	x8, [x22, #0x140]
1007852d8:     	mov	x23, x8
1007852dc:     	cbz	x8, 0x1007852ec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1f1c>
1007852e0:     	ldr	x8, [x23]
1007852e4:     	add	x8, x8, #0x1
1007852e8:     	str	x8, [x23]
1007852ec:     	ldr	x21, [sp, #0xe0]
1007852f0:     	cbz	x21, 0x10078531c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1f4c>
1007852f4:     	cbz	w25, 0x100785354 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1f84>
1007852f8:     	mov	x0, x24
1007852fc:     	mov	x1, x25
100785300:     	bl	0x102443930 <_MAKE_TRACEBACK>
100785304:     	mov	x25, x0
100785308:     	str	x21, [x0, #0x10]
10078530c:     	ldr	x8, [x21]
100785310:     	add	x8, x8, #0x1
100785314:     	str	x8, [x21]
100785318:     	b	0x10078532c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1f5c>
10078531c:     	mov	x0, x24
100785320:     	mov	x1, x25
100785324:     	bl	0x102443930 <_MAKE_TRACEBACK>
100785328:     	mov	x25, x0
10078532c:     	ldr	x0, [sp, #0xe0]
100785330:     	cbz	x0, 0x100785350 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1f80>
100785334:     	ldr	x8, [x0]
100785338:     	subs	x8, x8, #0x1
10078533c:     	str	x8, [x0]
100785340:     	b.ne	0x100785350 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1f80>
100785344:     	ldr	x8, [x0, #0x8]
100785348:     	ldr	x8, [x8, #0x30]
10078534c:     	blr	x8
100785350:     	str	x25, [sp, #0xe0]
100785354:     	add	x1, sp, #0xd0
100785358:     	mov	x0, x22
10078535c:     	bl	0x10077c434 <_PUBLISH_CURRENT_EXCEPTION>
100785360:     	mov	x0, x22
100785364:     	mov	x1, x27
100785368:     	bl	0x10256c80c <_OS_PATH_FILE_EXISTS>
10078536c:     	cbz	x0, 0x100785420 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2050>
100785370:     	mov	x25, x0
100785374:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
100785378:     	cmn	w0, #0x1
10078537c:     	b.eq	0x10078543c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x206c>
100785380:     	mov	x21, x0
100785384:     	ldr	x8, [x25]
100785388:     	subs	x8, x8, #0x1
10078538c:     	str	x8, [x25]
100785390:     	b.ne	0x1007853a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1fd4>
100785394:     	ldr	x8, [x25, #0x8]
100785398:     	ldr	x8, [x8, #0x30]
10078539c:     	mov	x0, x25
1007853a0:     	blr	x8
1007853a4:     	cbz	w21, 0x1007853ec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x201c>
1007853a8:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1007853ac:     	mov	x1, x0
1007853b0:     	mov	w8, #0x96               ; =150
1007853b4:     	str	w8, [x24, #0x28]
1007853b8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007853bc:     	ldr	x2, [x8, #0x928]
1007853c0:     	mov	x0, x22
1007853c4:     	mov	x3, x27
1007853c8:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007853cc:     	cbz	x0, 0x1007854c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x20f8>
1007853d0:     	ldr	x8, [x0]
1007853d4:     	subs	x8, x8, #0x1
1007853d8:     	str	x8, [x0]
1007853dc:     	b.ne	0x1007853ec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x201c>
1007853e0:     	ldr	x8, [x0, #0x8]
1007853e4:     	ldr	x8, [x8, #0x30]
1007853e8:     	blr	x8
1007853ec:     	sub	x1, x29, #0x100
1007853f0:     	mov	x0, x22
1007853f4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007853f8:     	tbz	w0, #0x0, 0x100785ac4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x26f4>
1007853fc:     	mov	w25, #0x0               ; =0
100785400:     	ldur	x8, [x29, #-0xf0]
100785404:     	cbz	x8, 0x100785478 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x20a8>
100785408:     	ldr	x9, [x8, #0x18]
10078540c:     	cmp	x9, x24
100785410:     	b.ne	0x100785478 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x20a8>
100785414:     	ldr	w8, [x8, #0x24]
100785418:     	str	w8, [x24, #0x28]
10078541c:     	b	0x100785478 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x20a8>
100785420:     	ldr	q0, [x22, #0x60]
100785424:     	stur	q0, [x29, #-0x100]
100785428:     	ldr	x8, [x22, #0x70]
10078542c:     	stur	x8, [x29, #-0xf0]
100785430:     	stp	xzr, xzr, [x22, #0x68]
100785434:     	str	xzr, [x22, #0x60]
100785438:     	b	0x100785474 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x20a4>
10078543c:     	ldr	q0, [x22, #0x60]
100785440:     	stur	q0, [x29, #-0x100]
100785444:     	ldr	x8, [x22, #0x70]
100785448:     	stur	x8, [x29, #-0xf0]
10078544c:     	stp	xzr, xzr, [x22, #0x68]
100785450:     	str	xzr, [x22, #0x60]
100785454:     	ldr	x8, [x25]
100785458:     	subs	x8, x8, #0x1
10078545c:     	str	x8, [x25]
100785460:     	b.ne	0x100785474 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x20a4>
100785464:     	ldr	x8, [x25, #0x8]
100785468:     	ldr	x8, [x8, #0x30]
10078546c:     	mov	x0, x25
100785470:     	blr	x8
100785474:     	mov	w25, #0x95              ; =149
100785478:     	ldur	q0, [x29, #-0x100]
10078547c:     	str	q0, [sp, #0xb0]
100785480:     	ldur	x8, [x29, #-0xf0]
100785484:     	str	x8, [sp, #0xc0]
100785488:     	stp	xzr, xzr, [x29, #-0xf8]
10078548c:     	stur	xzr, [x29, #-0x100]
100785490:     	ldr	x0, [x22, #0x140]
100785494:     	str	x23, [x22, #0x140]
100785498:     	cbz	x0, 0x1007854b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x20e8>
10078549c:     	ldr	x8, [x0]
1007854a0:     	subs	x8, x8, #0x1
1007854a4:     	str	x8, [x0]
1007854a8:     	b.ne	0x1007854b8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x20e8>
1007854ac:     	ldr	x8, [x0, #0x8]
1007854b0:     	ldr	x8, [x8, #0x30]
1007854b4:     	blr	x8
1007854b8:     	ldr	q0, [sp, #0xb0]
1007854bc:     	stur	q0, [x29, #-0x100]
1007854c0:     	ldr	x8, [sp, #0xc0]
1007854c4:     	b	0x100784780 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x13b0>
1007854c8:     	ldr	q0, [x22, #0x60]
1007854cc:     	stur	q0, [x29, #-0x100]
1007854d0:     	ldr	x8, [x22, #0x70]
1007854d4:     	stur	x8, [x29, #-0xf0]
1007854d8:     	stp	xzr, xzr, [x22, #0x68]
1007854dc:     	str	xzr, [x22, #0x60]
1007854e0:     	mov	w25, #0x96              ; =150
1007854e4:     	b	0x100785478 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x20a8>
1007854e8:     	mov	w8, #0x8b               ; =139
1007854ec:     	str	w8, [x24, #0x28]
1007854f0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007854f4:     	ldr	x2, [x8, #0x8a8]
1007854f8:     	mov	x0, x22
1007854fc:     	ldr	x1, [sp, #0x58]
100785500:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100785504:     	cbz	x0, 0x10078560c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x223c>
100785508:     	ldr	x8, [x0]
10078550c:     	subs	x8, x8, #0x1
100785510:     	str	x8, [x0]
100785514:     	b.ne	0x100785204 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1e34>
100785518:     	ldr	x8, [x0, #0x8]
10078551c:     	ldr	x8, [x8, #0x30]
100785520:     	blr	x8
100785524:     	b	0x100785204 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1e34>
100785528:     	ldr	x0, [x22, #0x140]
10078552c:     	ldr	x8, [sp, #0x50]
100785530:     	str	x8, [x22, #0x140]
100785534:     	cbz	x0, 0x100785554 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2184>
100785538:     	ldr	x8, [x0]
10078553c:     	subs	x8, x8, #0x1
100785540:     	str	x8, [x0]
100785544:     	b.ne	0x100785554 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2184>
100785548:     	ldr	x8, [x0, #0x8]
10078554c:     	ldr	x8, [x8, #0x30]
100785550:     	blr	x8
100785554:     	ldr	x9, [sp, #0x60]
100785558:     	ldr	x8, [x9]
10078555c:     	subs	x8, x8, #0x1
100785560:     	str	x8, [x9]
100785564:     	b.eq	0x100785634 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2264>
100785568:     	ldr	x9, [sp, #0x68]
10078556c:     	ldr	x8, [x9]
100785570:     	subs	x8, x8, #0x1
100785574:     	str	x8, [x9]
100785578:     	b.eq	0x100785658 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2288>
10078557c:     	ldr	x9, [sp, #0x58]
100785580:     	ldr	x8, [x9]
100785584:     	subs	x8, x8, #0x1
100785588:     	str	x8, [x9]
10078558c:     	b.eq	0x10078567c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x22ac>
100785590:     	mov	w8, #0x8f               ; =143
100785594:     	str	w8, [x24, #0x28]
100785598:     	ldr	x2, [x23, #0x7a8]
10078559c:     	mov	x0, x22
1007855a0:     	ldr	x1, [sp, #0x80]
1007855a4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007855a8:     	cbz	x0, 0x1007855ec <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x221c>
1007855ac:     	mov	x20, x0
1007855b0:     	ldr	x1, [sp, #0x88]
1007855b4:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
1007855b8:     	mov	x25, x0
1007855bc:     	ldr	x8, [x20]
1007855c0:     	subs	x8, x8, #0x1
1007855c4:     	str	x8, [x20]
1007855c8:     	b.ne	0x1007855dc <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x220c>
1007855cc:     	ldr	x8, [x20, #0x8]
1007855d0:     	ldr	x8, [x8, #0x30]
1007855d4:     	mov	x0, x20
1007855d8:     	blr	x8
1007855dc:     	cmp	w25, #0x1
1007855e0:     	b.eq	0x100785690 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x22c0>
1007855e4:     	cmn	w25, #0x1
1007855e8:     	b.ne	0x1007856c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x22f8>
1007855ec:     	ldr	q0, [x22, #0x60]
1007855f0:     	stur	q0, [x29, #-0x100]
1007855f4:     	ldr	x8, [x22, #0x70]
1007855f8:     	stur	x8, [x29, #-0xf0]
1007855fc:     	stp	xzr, xzr, [x22, #0x68]
100785600:     	str	xzr, [x22, #0x60]
100785604:     	mov	w25, #0x8f              ; =143
100785608:     	b	0x100785a28 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2658>
10078560c:     	ldr	q0, [x22, #0x60]
100785610:     	stur	q0, [x29, #-0x100]
100785614:     	ldr	x8, [x22, #0x70]
100785618:     	stur	x8, [x29, #-0xf0]
10078561c:     	stp	xzr, xzr, [x22, #0x68]
100785620:     	str	xzr, [x22, #0x60]
100785624:     	add	x0, sp, #0x110
100785628:     	bl	0x100785c54 <_RELEASE_ERROR_OCCURRED_STATE>
10078562c:     	mov	w25, #0x8b              ; =139
100785630:     	b	0x100785214 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1e44>
100785634:     	ldr	x0, [sp, #0x60]
100785638:     	ldr	x8, [x0, #0x8]
10078563c:     	ldr	x8, [x8, #0x30]
100785640:     	blr	x8
100785644:     	ldr	x9, [sp, #0x68]
100785648:     	ldr	x8, [x9]
10078564c:     	subs	x8, x8, #0x1
100785650:     	str	x8, [x9]
100785654:     	b.ne	0x10078557c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x21ac>
100785658:     	ldr	x0, [sp, #0x68]
10078565c:     	ldr	x8, [x0, #0x8]
100785660:     	ldr	x8, [x8, #0x30]
100785664:     	blr	x8
100785668:     	ldr	x9, [sp, #0x58]
10078566c:     	ldr	x8, [x9]
100785670:     	subs	x8, x8, #0x1
100785674:     	str	x8, [x9]
100785678:     	b.ne	0x100785590 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x21c0>
10078567c:     	ldr	x0, [sp, #0x58]
100785680:     	ldr	x8, [x0, #0x8]
100785684:     	ldr	x8, [x8, #0x30]
100785688:     	blr	x8
10078568c:     	b	0x100785590 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x21c0>
100785690:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100785694:     	ldr	x2, [x8, #0x908]
100785698:     	mov	w25, #0x90              ; =144
10078569c:     	str	w25, [x24, #0x28]
1007856a0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007856a4:     	ldr	x8, [x8, #0x1e8]
1007856a8:     	ldr	x1, [x8]
1007856ac:     	mov	x0, x22
1007856b0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007856b4:     	stur	x0, [x29, #-0x100]
1007856b8:     	sub	x1, x29, #0x100
1007856bc:     	mov	x0, x22
1007856c0:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007856c4:     	b	0x100785a28 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2658>
1007856c8:     	ldr	x2, [x21, #0x1d0]
1007856cc:     	mov	x0, x22
1007856d0:     	ldr	x1, [sp, #0x80]
1007856d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007856d8:     	cbz	x0, 0x100785a0c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x263c>
1007856dc:     	mov	x25, x0
1007856e0:     	mov	w8, #0x91               ; =145
1007856e4:     	str	w8, [x24, #0x28]
1007856e8:     	ldr	x2, [x21, #0x200]
1007856ec:     	mov	x0, x22
1007856f0:     	mov	x1, x25
1007856f4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007856f8:     	mov	x20, x0
1007856fc:     	ldr	x8, [x25]
100785700:     	subs	x8, x8, #0x1
100785704:     	str	x8, [x25]
100785708:     	b.ne	0x10078571c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x234c>
10078570c:     	ldr	x8, [x25, #0x8]
100785710:     	ldr	x8, [x8, #0x30]
100785714:     	mov	x0, x25
100785718:     	blr	x8
10078571c:     	cbz	x20, 0x100785a0c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x263c>
100785720:     	mov	x0, x20
100785724:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
100785728:     	cmn	w0, #0x1
10078572c:     	b.eq	0x100785a40 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2670>
100785730:     	mov	x25, x0
100785734:     	ldr	x8, [x20]
100785738:     	subs	x8, x8, #0x1
10078573c:     	str	x8, [x20]
100785740:     	b.ne	0x100785754 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2384>
100785744:     	ldr	x8, [x20, #0x8]
100785748:     	ldr	x8, [x8, #0x30]
10078574c:     	mov	x0, x20
100785750:     	blr	x8
100785754:     	cbz	w25, 0x1007858a8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x24d8>
100785758:     	bl	0x1024101dc <_IMPORT_HARD_OS>
10078575c:     	mov	x1, x0
100785760:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100785764:     	ldr	x2, [x8, #0x8b0]
100785768:     	mov	x0, x22
10078576c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100785770:     	cbz	x0, 0x100785c14 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2844>
100785774:     	mov	x23, x0
100785778:     	ldr	x2, [x21, #0x1d0]
10078577c:     	mov	x0, x22
100785780:     	ldr	x1, [sp, #0x80]
100785784:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100785788:     	cbz	x0, 0x100785a7c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x26ac>
10078578c:     	mov	x20, x0
100785790:     	mov	w8, #0x92               ; =146
100785794:     	str	w8, [x24, #0x28]
100785798:     	ldr	x2, [x21, #0x220]
10078579c:     	mov	x0, x22
1007857a0:     	mov	x1, x20
1007857a4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007857a8:     	mov	x25, x0
1007857ac:     	ldr	x8, [x20]
1007857b0:     	subs	x8, x8, #0x1
1007857b4:     	str	x8, [x20]
1007857b8:     	b.ne	0x1007857cc <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x23fc>
1007857bc:     	ldr	x8, [x20, #0x8]
1007857c0:     	ldr	x8, [x8, #0x30]
1007857c4:     	mov	x0, x20
1007857c8:     	blr	x8
1007857cc:     	cbz	x25, 0x100785a7c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x26ac>
1007857d0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007857d4:     	ldr	x2, [x8, #0x910]
1007857d8:     	mov	x0, x22
1007857dc:     	mov	x1, x25
1007857e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007857e4:     	mov	x20, x0
1007857e8:     	ldr	x8, [x25]
1007857ec:     	subs	x8, x8, #0x1
1007857f0:     	str	x8, [x25]
1007857f4:     	b.ne	0x100785808 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2438>
1007857f8:     	ldr	x8, [x25, #0x8]
1007857fc:     	ldr	x8, [x8, #0x30]
100785800:     	mov	x0, x25
100785804:     	blr	x8
100785808:     	cbz	x20, 0x100785a7c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x26ac>
10078580c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100785810:     	ldr	x1, [x8, #0x918]
100785814:     	mov	x0, x20
100785818:     	bl	0x102423aec <_BINARY_OPERATION_BITAND_OBJECT_OBJECT_LONG>
10078581c:     	mov	x25, x0
100785820:     	ldr	x8, [x20]
100785824:     	subs	x8, x8, #0x1
100785828:     	str	x8, [x20]
10078582c:     	b.ne	0x100785840 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2470>
100785830:     	ldr	x8, [x20, #0x8]
100785834:     	ldr	x8, [x8, #0x30]
100785838:     	mov	x0, x20
10078583c:     	blr	x8
100785840:     	cbz	x25, 0x100785a7c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x26ac>
100785844:     	mov	w8, #0x92               ; =146
100785848:     	str	w8, [x24, #0x28]
10078584c:     	stp	x27, x25, [x29, #-0xe0]
100785850:     	sub	x2, x29, #0xe0
100785854:     	mov	x0, x22
100785858:     	mov	x1, x23
10078585c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100785860:     	mov	x20, x0
100785864:     	ldr	x8, [x23]
100785868:     	subs	x8, x8, #0x1
10078586c:     	str	x8, [x23]
100785870:     	b.eq	0x100785be0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2810>
100785874:     	ldr	x8, [x25]
100785878:     	subs	x8, x8, #0x1
10078587c:     	str	x8, [x25]
100785880:     	b.eq	0x100785c00 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2830>
100785884:     	cbz	x20, 0x100785c14 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2844>
100785888:     	ldr	x8, [x20]
10078588c:     	subs	x8, x8, #0x1
100785890:     	str	x8, [x20]
100785894:     	b.ne	0x1007858a8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x24d8>
100785898:     	ldr	x8, [x20, #0x8]
10078589c:     	ldr	x8, [x8, #0x30]
1007858a0:     	mov	x0, x20
1007858a4:     	blr	x8
1007858a8:     	bl	0x1024101dc <_IMPORT_HARD_OS>
1007858ac:     	mov	x1, x0
1007858b0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007858b4:     	ldr	x2, [x8, #0x920]
1007858b8:     	mov	x0, x22
1007858bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007858c0:     	cbz	x0, 0x100785b38 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2768>
1007858c4:     	mov	x20, x0
1007858c8:     	ldr	x2, [x21, #0x1d0]
1007858cc:     	mov	x0, x22
1007858d0:     	ldr	x1, [sp, #0x80]
1007858d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007858d8:     	cbz	x0, 0x100785ad4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2704>
1007858dc:     	mov	x25, x0
1007858e0:     	mov	w8, #0x93               ; =147
1007858e4:     	str	w8, [x24, #0x28]
1007858e8:     	stp	x27, x0, [x29, #-0xe0]
1007858ec:     	sub	x2, x29, #0xe0
1007858f0:     	mov	x0, x22
1007858f4:     	mov	x1, x20
1007858f8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007858fc:     	mov	x21, x0
100785900:     	ldr	x8, [x20]
100785904:     	subs	x8, x8, #0x1
100785908:     	str	x8, [x20]
10078590c:     	b.eq	0x100785b04 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2734>
100785910:     	ldr	x8, [x25]
100785914:     	subs	x8, x8, #0x1
100785918:     	str	x8, [x25]
10078591c:     	b.eq	0x100785b24 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2754>
100785920:     	cbz	x21, 0x100785b38 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2768>
100785924:     	ldr	x8, [x21]
100785928:     	subs	x8, x8, #0x1
10078592c:     	str	x8, [x21]
100785930:     	b.ne	0x100785944 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2574>
100785934:     	ldr	x8, [x21, #0x8]
100785938:     	ldr	x8, [x8, #0x30]
10078593c:     	mov	x0, x21
100785940:     	blr	x8
100785944:     	mov	x0, x22
100785948:     	mov	x1, x27
10078594c:     	bl	0x10256c80c <_OS_PATH_FILE_EXISTS>
100785950:     	cbz	x0, 0x100785b58 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2788>
100785954:     	mov	x20, x0
100785958:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
10078595c:     	cmn	w0, #0x1
100785960:     	b.eq	0x100785b9c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x27cc>
100785964:     	mov	x25, x0
100785968:     	ldr	x8, [x20]
10078596c:     	subs	x8, x8, #0x1
100785970:     	str	x8, [x20]
100785974:     	b.ne	0x100785988 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x25b8>
100785978:     	ldr	x8, [x20, #0x8]
10078597c:     	ldr	x8, [x8, #0x30]
100785980:     	mov	x0, x20
100785984:     	blr	x8
100785988:     	cbz	w25, 0x1007859d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2600>
10078598c:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100785990:     	mov	x1, x0
100785994:     	mov	w8, #0x96               ; =150
100785998:     	str	w8, [x24, #0x28]
10078599c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007859a0:     	ldr	x2, [x8, #0x928]
1007859a4:     	mov	x0, x22
1007859a8:     	mov	x3, x27
1007859ac:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007859b0:     	cbz	x0, 0x100785c34 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2864>
1007859b4:     	ldr	x8, [x0]
1007859b8:     	subs	x8, x8, #0x1
1007859bc:     	str	x8, [x0]
1007859c0:     	b.ne	0x1007859d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2600>
1007859c4:     	ldr	x8, [x0, #0x8]
1007859c8:     	ldr	x8, [x8, #0x30]
1007859cc:     	blr	x8
1007859d0:     	ldr	x0, [x22, #0x38]
1007859d4:     	bl	0x100777f1c <_popFrameStack>
1007859d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007859dc:     	ldr	x8, [x8, #0x388]
1007859e0:     	ldr	x9, [x8]
1007859e4:     	add	x9, x9, #0x1
1007859e8:     	str	x9, [x8]
1007859ec:     	ldp	x21, x25, [sp, #0x78]
1007859f0:     	ldr	x23, [sp, #0x88]
1007859f4:     	ldp	x24, x0, [sp, #0x68]
1007859f8:     	ldr	x8, [x23]
1007859fc:     	subs	x8, x8, #0x1
100785a00:     	str	x8, [x23]
100785a04:     	b.ne	0x100783e28 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xa58>
100785a08:     	b	0x100783e14 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0xa44>
100785a0c:     	ldr	q0, [x22, #0x60]
100785a10:     	stur	q0, [x29, #-0x100]
100785a14:     	ldr	x8, [x22, #0x70]
100785a18:     	stur	x8, [x29, #-0xf0]
100785a1c:     	stp	xzr, xzr, [x22, #0x68]
100785a20:     	str	xzr, [x22, #0x60]
100785a24:     	mov	w25, #0x91              ; =145
100785a28:     	ldr	x20, [sp, #0x68]
100785a2c:     	b	0x1007852bc <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1eec>
100785a30:     	mov	w25, #0x83              ; =131
100785a34:     	ldur	x8, [x29, #-0xf0]
100785a38:     	cbnz	x8, 0x100784c8c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x18bc>
100785a3c:     	b	0x100784ca0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x18d0>
100785a40:     	ldr	q0, [x22, #0x60]
100785a44:     	stur	q0, [x29, #-0x100]
100785a48:     	ldr	x8, [x22, #0x70]
100785a4c:     	stur	x8, [x29, #-0xf0]
100785a50:     	stp	xzr, xzr, [x22, #0x68]
100785a54:     	str	xzr, [x22, #0x60]
100785a58:     	ldr	x8, [x20]
100785a5c:     	subs	x8, x8, #0x1
100785a60:     	str	x8, [x20]
100785a64:     	b.ne	0x100785a24 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2654>
100785a68:     	ldr	x8, [x20, #0x8]
100785a6c:     	ldr	x8, [x8, #0x30]
100785a70:     	mov	x0, x20
100785a74:     	blr	x8
100785a78:     	b	0x100785a24 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2654>
100785a7c:     	ldr	q0, [x22, #0x60]
100785a80:     	stur	q0, [x29, #-0x100]
100785a84:     	ldr	x8, [x22, #0x70]
100785a88:     	stur	x8, [x29, #-0xf0]
100785a8c:     	stp	xzr, xzr, [x22, #0x68]
100785a90:     	str	xzr, [x22, #0x60]
100785a94:     	ldr	x8, [x23]
100785a98:     	subs	x8, x8, #0x1
100785a9c:     	str	x8, [x23]
100785aa0:     	b.eq	0x100785aac <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x26dc>
100785aa4:     	mov	w25, #0x92              ; =146
100785aa8:     	b	0x100785a28 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2658>
100785aac:     	ldr	x8, [x23, #0x8]
100785ab0:     	ldr	x8, [x8, #0x30]
100785ab4:     	mov	x0, x23
100785ab8:     	blr	x8
100785abc:     	mov	w25, #0x92              ; =146
100785ac0:     	b	0x100785a28 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2658>
100785ac4:     	mov	w25, #0x8a              ; =138
100785ac8:     	ldur	x8, [x29, #-0xf0]
100785acc:     	cbnz	x8, 0x100785408 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2038>
100785ad0:     	b	0x100785478 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x20a8>
100785ad4:     	ldr	q0, [x22, #0x60]
100785ad8:     	stur	q0, [x29, #-0x100]
100785adc:     	ldr	x8, [x22, #0x70]
100785ae0:     	stur	x8, [x29, #-0xf0]
100785ae4:     	stp	xzr, xzr, [x22, #0x68]
100785ae8:     	str	xzr, [x22, #0x60]
100785aec:     	ldr	x8, [x20]
100785af0:     	subs	x8, x8, #0x1
100785af4:     	str	x8, [x20]
100785af8:     	b.eq	0x100785b74 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x27a4>
100785afc:     	mov	w25, #0x93              ; =147
100785b00:     	b	0x100785a28 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2658>
100785b04:     	ldr	x8, [x20, #0x8]
100785b08:     	ldr	x8, [x8, #0x30]
100785b0c:     	mov	x0, x20
100785b10:     	blr	x8
100785b14:     	ldr	x8, [x25]
100785b18:     	subs	x8, x8, #0x1
100785b1c:     	str	x8, [x25]
100785b20:     	b.ne	0x100785920 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2550>
100785b24:     	ldr	x8, [x25, #0x8]
100785b28:     	ldr	x8, [x8, #0x30]
100785b2c:     	mov	x0, x25
100785b30:     	blr	x8
100785b34:     	cbnz	x21, 0x100785924 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2554>
100785b38:     	ldr	q0, [x22, #0x60]
100785b3c:     	stur	q0, [x29, #-0x100]
100785b40:     	ldr	x8, [x22, #0x70]
100785b44:     	stur	x8, [x29, #-0xf0]
100785b48:     	stp	xzr, xzr, [x22, #0x68]
100785b4c:     	str	xzr, [x22, #0x60]
100785b50:     	mov	w25, #0x93              ; =147
100785b54:     	b	0x100785a28 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2658>
100785b58:     	ldr	q0, [x22, #0x60]
100785b5c:     	stur	q0, [x29, #-0x100]
100785b60:     	ldr	x8, [x22, #0x70]
100785b64:     	stur	x8, [x29, #-0xf0]
100785b68:     	stp	xzr, xzr, [x22, #0x68]
100785b6c:     	str	xzr, [x22, #0x60]
100785b70:     	b	0x100785bd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2804>
100785b74:     	ldr	x8, [x20, #0x8]
100785b78:     	ldr	x8, [x8, #0x30]
100785b7c:     	mov	x0, x20
100785b80:     	blr	x8
100785b84:     	mov	w25, #0x93              ; =147
100785b88:     	b	0x100785a28 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2658>
100785b8c:     	mov	w25, #0x8b              ; =139
100785b90:     	ldur	x8, [x29, #-0xf0]
100785b94:     	cbnz	x8, 0x10078518c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1dbc>
100785b98:     	b	0x1007851a0 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x1dd0>
100785b9c:     	ldr	q0, [x22, #0x60]
100785ba0:     	stur	q0, [x29, #-0x100]
100785ba4:     	ldr	x8, [x22, #0x70]
100785ba8:     	stur	x8, [x29, #-0xf0]
100785bac:     	stp	xzr, xzr, [x22, #0x68]
100785bb0:     	str	xzr, [x22, #0x60]
100785bb4:     	ldr	x8, [x20]
100785bb8:     	subs	x8, x8, #0x1
100785bbc:     	str	x8, [x20]
100785bc0:     	b.ne	0x100785bd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2804>
100785bc4:     	ldr	x8, [x20, #0x8]
100785bc8:     	ldr	x8, [x8, #0x30]
100785bcc:     	mov	x0, x20
100785bd0:     	blr	x8
100785bd4:     	mov	w25, #0x95              ; =149
100785bd8:     	ldp	x20, x1, [sp, #0x68]
100785bdc:     	b	0x10078383c <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x46c>
100785be0:     	ldr	x8, [x23, #0x8]
100785be4:     	ldr	x8, [x8, #0x30]
100785be8:     	mov	x0, x23
100785bec:     	blr	x8
100785bf0:     	ldr	x8, [x25]
100785bf4:     	subs	x8, x8, #0x1
100785bf8:     	str	x8, [x25]
100785bfc:     	b.ne	0x100785884 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x24b4>
100785c00:     	ldr	x8, [x25, #0x8]
100785c04:     	ldr	x8, [x8, #0x30]
100785c08:     	mov	x0, x25
100785c0c:     	blr	x8
100785c10:     	cbnz	x20, 0x100785888 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x24b8>
100785c14:     	ldr	q0, [x22, #0x60]
100785c18:     	stur	q0, [x29, #-0x100]
100785c1c:     	ldr	x8, [x22, #0x70]
100785c20:     	stur	x8, [x29, #-0xf0]
100785c24:     	stp	xzr, xzr, [x22, #0x68]
100785c28:     	str	xzr, [x22, #0x60]
100785c2c:     	mov	w25, #0x92              ; =146
100785c30:     	b	0x100785a28 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2658>
100785c34:     	ldr	q0, [x22, #0x60]
100785c38:     	stur	q0, [x29, #-0x100]
100785c3c:     	ldr	x8, [x22, #0x70]
100785c40:     	stur	x8, [x29, #-0xf0]
100785c44:     	stp	xzr, xzr, [x22, #0x68]
100785c48:     	str	xzr, [x22, #0x60]
100785c4c:     	mov	w25, #0x96              ; =150
100785c50:     	b	0x100785bd8 <_impl_backend$services$canvas_mcp_codex_config$$$function__8_register+0x2808>

0000000100785e10 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request>:
100785e10:     	stp	x28, x27, [sp, #-0x60]!
100785e14:     	stp	x26, x25, [sp, #0x10]
100785e18:     	stp	x24, x23, [sp, #0x20]
100785e1c:     	stp	x22, x21, [sp, #0x30]
100785e20:     	stp	x20, x19, [sp, #0x40]
100785e24:     	stp	x29, x30, [sp, #0x50]
100785e28:     	add	x29, sp, #0x50
100785e2c:     	sub	sp, sp, #0x200
100785e30:     	mov	x21, x0
100785e34:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100785e38:     	ldr	x8, [x8, #0x10]
100785e3c:     	ldr	x8, [x8]
100785e40:     	stur	x8, [x29, #-0x60]
100785e44:     	ldp	x20, x19, [x2]
100785e48:     	stp	xzr, xzr, [x29, #-0xe0]
100785e4c:     	stur	xzr, [x29, #-0xd0]
100785e50:     	adrp	x28, 0x102601000 <__MergedGlobals.99+0x290>
100785e54:     	ldr	x22, [x28, #0x520]
100785e58:     	cbz	x22, 0x100785e98 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x88>
100785e5c:     	ldr	x8, [x22]
100785e60:     	cmp	x8, #0x2
100785e64:     	b.lt	0x100785e74 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x64>
100785e68:     	sub	x8, x8, #0x1
100785e6c:     	str	x8, [x22]
100785e70:     	b	0x100785e98 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x88>
100785e74:     	ldr	x9, [x22, #0x10]
100785e78:     	cbz	x9, 0x100785ec0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xb0>
100785e7c:     	subs	x8, x8, #0x1
100785e80:     	str	x8, [x22]
100785e84:     	b.ne	0x100785e98 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x88>
100785e88:     	ldr	x8, [x22, #0x8]
100785e8c:     	ldr	x8, [x8, #0x30]
100785e90:     	mov	x0, x22
100785e94:     	blr	x8
100785e98:     	adrp	x23, 0x102601000 <__MergedGlobals.99+0x290>
100785e9c:     	add	x23, x23, #0x450
100785ea0:     	ldr	x1, [x23]
100785ea4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100785ea8:     	ldr	x2, [x8, #0xa40]
100785eac:     	mov	x0, x21
100785eb0:     	mov	w3, #0x28               ; =40
100785eb4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100785eb8:     	mov	x22, x0
100785ebc:     	str	x0, [x23, #0xd0]
100785ec0:     	ldr	x9, [x21, #0x38]
100785ec4:     	add	x10, x22, #0x58
100785ec8:     	ldr	x8, [x9, #0x8]
100785ecc:     	str	x8, [x22, #0x88]
100785ed0:     	str	x10, [x9, #0x8]
100785ed4:     	cbz	x8, 0x100785f20 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x110>
100785ed8:     	ldrb	w9, [x8, #0x45]
100785edc:     	cmp	w9, #0x1
100785ee0:     	b.eq	0x100785f00 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf0>
100785ee4:     	ldr	x9, [x8, #0x38]
100785ee8:     	ldr	x10, [x8, #0x20]
100785eec:     	ldrsw	x11, [x10, #0xa8]
100785ef0:     	add	x10, x10, x11, lsl #1
100785ef4:     	add	x10, x10, #0xb8
100785ef8:     	cmp	x9, x10
100785efc:     	b.lo	0x100785f20 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x110>
100785f00:     	ldr	x9, [x22, #0x80]
100785f04:     	cbz	x9, 0x100785f20 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x110>
100785f08:     	ldr	x8, [x8, #0x28]
100785f0c:     	str	x8, [x9, #0x10]
100785f10:     	cbz	x8, 0x100785f20 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x110>
100785f14:     	ldr	x9, [x8]
100785f18:     	add	x9, x9, #0x1
100785f1c:     	str	x9, [x8]
100785f20:     	str	wzr, [x22, #0x40]
100785f24:     	ldr	x8, [x22]
100785f28:     	add	x8, x8, #0x1
100785f2c:     	str	x8, [x22]
100785f30:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100785f34:     	ldr	x0, [x8, #0xa48]
100785f38:     	ldr	x24, [x0, #0x20]
100785f3c:     	ldrb	w8, [x24, #0xa]
100785f40:     	cbz	w8, 0x100786a74 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xc64>
100785f44:     	ldr	w8, [x24, #0xc]
100785f48:     	cbz	w8, 0x100785f6c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x15c>
100785f4c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100785f50:     	ldr	w10, [x9, #0x9cc]
100785f54:     	cmp	w8, w10
100785f58:     	b.ne	0x100785f90 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x180>
100785f5c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100785f60:     	ldr	x0, [x8, #0x528]
100785f64:     	tbz	x0, #0x3f, 0x100785fb4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1a4>
100785f68:     	b	0x100786ae8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xcd8>
100785f6c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100785f70:     	ldr	w8, [x9, #0x994]
100785f74:     	add	w10, w8, #0x1
100785f78:     	str	w10, [x9, #0x994]
100785f7c:     	str	w8, [x24, #0xc]
100785f80:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100785f84:     	ldr	w10, [x9, #0x9cc]
100785f88:     	cmp	w8, w10
100785f8c:     	b.eq	0x100785f5c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x14c>
100785f90:     	str	w8, [x9, #0x9cc]
100785f94:     	adrp	x23, 0x102601000 <__MergedGlobals.99+0x290>
100785f98:     	add	x23, x23, #0x528
100785f9c:     	ldr	x1, [x23, #0x408]
100785fa0:     	ldr	x2, [x1, #0x18]
100785fa4:     	mov	x0, x24
100785fa8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100785fac:     	str	x0, [x23]
100785fb0:     	tbnz	x0, #0x3f, 0x100786ae8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xcd8>
100785fb4:     	ldrb	w8, [x24, #0x9]
100785fb8:     	mov	w9, #0x1                ; =1
100785fbc:     	lsl	x8, x9, x8
100785fc0:     	add	x8, x24, x8
100785fc4:     	add	x25, x8, #0x20
100785fc8:     	add	x8, x25, x0, lsl #4
100785fcc:     	ldr	x23, [x8, #0x8]
100785fd0:     	cbz	x23, 0x100786abc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xcac>
100785fd4:     	bl	0x10078792c <_module_var_accessor_backend$services$canvas_mcp_codex_config$sqlite3>
100785fd8:     	cbz	x0, 0x100786aa4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xc94>
100785fdc:     	mov	x1, x0
100785fe0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100785fe4:     	ldr	x2, [x8, #0x940]
100785fe8:     	mov	x0, x21
100785fec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100785ff0:     	cbz	x0, 0x1007860b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x2a0>
100785ff4:     	mov	x24, x0
100785ff8:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100785ffc:     	add	x28, x28, #0xf78
100786000:     	ldr	x2, [x28, #0x1d0]
100786004:     	mov	x0, x21
100786008:     	mov	x1, x20
10078600c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100786010:     	cbz	x0, 0x1007860e0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x2d0>
100786014:     	mov	x26, x0
100786018:     	mov	w8, #0x9c               ; =156
10078601c:     	str	w8, [x22, #0x28]
100786020:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100786024:     	add	x8, x8, #0x888
100786028:     	ldr	x2, [x8]
10078602c:     	ldr	x8, [x8, #0xc0]
100786030:     	ldr	x3, [x8, #0x18]
100786034:     	mov	x0, x21
100786038:     	mov	x1, x26
10078603c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100786040:     	mov	x25, x0
100786044:     	ldr	x8, [x26]
100786048:     	subs	x8, x8, #0x1
10078604c:     	str	x8, [x26]
100786050:     	b.eq	0x1007860cc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x2bc>
100786054:     	cbz	x25, 0x1007860e0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x2d0>
100786058:     	mov	w8, #0x9c               ; =156
10078605c:     	str	w8, [x22, #0x28]
100786060:     	stur	x25, [x29, #-0x80]
100786064:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100786068:     	add	x8, x8, #0x950
10078606c:     	ldp	x9, x4, [x8]
100786070:     	sub	x2, x29, #0x80
100786074:     	add	x3, x9, #0x18
100786078:     	mov	x0, x21
10078607c:     	mov	x1, x24
100786080:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100786084:     	mov	x27, x0
100786088:     	ldr	x8, [x24]
10078608c:     	subs	x8, x8, #0x1
100786090:     	str	x8, [x24]
100786094:     	b.eq	0x100786120 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x310>
100786098:     	ldr	x8, [x25]
10078609c:     	subs	x8, x8, #0x1
1007860a0:     	str	x8, [x25]
1007860a4:     	b.eq	0x100786140 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x330>
1007860a8:     	cbnz	x27, 0x100786154 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x344>
1007860ac:     	b	0x1007863e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x5d4>
1007860b0:     	ldr	q0, [x21, #0x60]
1007860b4:     	stur	q0, [x29, #-0xe0]
1007860b8:     	ldr	x8, [x21, #0x70]
1007860bc:     	stur	x8, [x29, #-0xd0]
1007860c0:     	stp	xzr, xzr, [x21, #0x68]
1007860c4:     	str	xzr, [x21, #0x60]
1007860c8:     	b	0x100786400 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x5f0>
1007860cc:     	ldr	x8, [x26, #0x8]
1007860d0:     	ldr	x8, [x8, #0x30]
1007860d4:     	mov	x0, x26
1007860d8:     	blr	x8
1007860dc:     	cbnz	x25, 0x100786058 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x248>
1007860e0:     	ldr	q0, [x21, #0x60]
1007860e4:     	stur	q0, [x29, #-0xe0]
1007860e8:     	ldr	x8, [x21, #0x70]
1007860ec:     	stur	x8, [x29, #-0xd0]
1007860f0:     	stp	xzr, xzr, [x21, #0x68]
1007860f4:     	str	xzr, [x21, #0x60]
1007860f8:     	ldr	x8, [x24]
1007860fc:     	subs	x8, x8, #0x1
100786100:     	str	x8, [x24]
100786104:     	adrp	x28, 0x102601000 <__MergedGlobals.99+0x290>
100786108:     	b.ne	0x100786400 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x5f0>
10078610c:     	ldr	x8, [x24, #0x8]
100786110:     	ldr	x8, [x8, #0x30]
100786114:     	mov	x0, x24
100786118:     	blr	x8
10078611c:     	b	0x100786400 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x5f0>
100786120:     	ldr	x8, [x24, #0x8]
100786124:     	ldr	x8, [x8, #0x30]
100786128:     	mov	x0, x24
10078612c:     	blr	x8
100786130:     	ldr	x8, [x25]
100786134:     	subs	x8, x8, #0x1
100786138:     	str	x8, [x25]
10078613c:     	b.ne	0x1007860a8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x298>
100786140:     	ldr	x8, [x25, #0x8]
100786144:     	ldr	x8, [x8, #0x30]
100786148:     	mov	x0, x25
10078614c:     	blr	x8
100786150:     	cbz	x27, 0x1007863e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x5d4>
100786154:     	mov	w8, #0x9c               ; =156
100786158:     	str	w8, [x22, #0x28]
10078615c:     	mov	x0, x21
100786160:     	mov	x1, x23
100786164:     	mov	x2, x27
100786168:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10078616c:     	mov	x26, x0
100786170:     	ldr	x8, [x27]
100786174:     	subs	x8, x8, #0x1
100786178:     	str	x8, [x27]
10078617c:     	b.eq	0x1007863d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x5c0>
100786180:     	cbz	x26, 0x1007863e4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x5d4>
100786184:     	ldr	x2, [x28, #0xb0]
100786188:     	mov	x0, x21
10078618c:     	mov	x1, x26
100786190:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100786194:     	mov	x23, x0
100786198:     	cbz	x0, 0x100786948 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xb38>
10078619c:     	mov	w8, #0x9c               ; =156
1007861a0:     	str	w8, [x22, #0x28]
1007861a4:     	mov	x0, x21
1007861a8:     	mov	x1, x23
1007861ac:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007861b0:     	mov	x24, x0
1007861b4:     	ldr	x8, [x23]
1007861b8:     	subs	x8, x8, #0x1
1007861bc:     	str	x8, [x23]
1007861c0:     	b.ne	0x1007861d4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x3c4>
1007861c4:     	ldr	x8, [x23, #0x8]
1007861c8:     	ldr	x8, [x8, #0x30]
1007861cc:     	mov	x0, x23
1007861d0:     	blr	x8
1007861d4:     	cbz	x24, 0x100786954 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xb44>
1007861d8:     	ldr	x2, [x28, #0xb8]
1007861dc:     	mov	x0, x21
1007861e0:     	mov	x1, x26
1007861e4:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1007861e8:     	mov	x25, x0
1007861ec:     	cbz	x0, 0x100786958 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xb48>
1007861f0:     	ldr	x8, [x24]
1007861f4:     	add	x8, x8, #0x2
1007861f8:     	str	x8, [x24]
1007861fc:     	ldr	x2, [x28, #0xb0]
100786200:     	mov	x0, x21
100786204:     	mov	x1, x24
100786208:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10078620c:     	mov	x23, x0
100786210:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100786214:     	ldr	x27, [x27, #0xc0]
100786218:     	str	x25, [sp, #0x48]
10078621c:     	cbz	x0, 0x100786984 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xb74>
100786220:     	mov	w8, #0x9d               ; =157
100786224:     	str	w8, [x22, #0x28]
100786228:     	mov	x0, x21
10078622c:     	mov	x1, x23
100786230:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100786234:     	ldr	x8, [x23]
100786238:     	subs	x8, x8, #0x1
10078623c:     	str	x8, [x23]
100786240:     	b.ne	0x10078625c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x44c>
100786244:     	ldr	x8, [x23, #0x8]
100786248:     	ldr	x8, [x8, #0x30]
10078624c:     	mov	x25, x0
100786250:     	mov	x0, x23
100786254:     	blr	x8
100786258:     	mov	x0, x25
10078625c:     	cbz	x0, 0x10078698c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xb7c>
100786260:     	str	x0, [sp, #0x40]
100786264:     	ldr	x2, [x28, #0xb8]
100786268:     	mov	x0, x21
10078626c:     	mov	x1, x24
100786270:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100786274:     	mov	x23, x0
100786278:     	cbz	x0, 0x1007869b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xba4>
10078627c:     	mov	w8, #0x9e               ; =158
100786280:     	str	w8, [x22, #0x28]
100786284:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100786288:     	add	x8, x8, #0x960
10078628c:     	ldp	x2, x8, [x8]
100786290:     	ldr	x3, [x8, #0x18]
100786294:     	mov	x0, x21
100786298:     	mov	x1, x24
10078629c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007862a0:     	str	x23, [sp, #0x38]
1007862a4:     	cbz	x0, 0x1007869d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xbc8>
1007862a8:     	ldr	x8, [x0]
1007862ac:     	subs	x8, x8, #0x1
1007862b0:     	str	x8, [x0]
1007862b4:     	b.ne	0x1007862c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x4b4>
1007862b8:     	ldr	x8, [x0, #0x8]
1007862bc:     	ldr	x8, [x8, #0x30]
1007862c0:     	blr	x8
1007862c4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007862c8:     	ldr	x2, [x8, #0x960]
1007862cc:     	mov	x0, x21
1007862d0:     	mov	x1, x24
1007862d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007862d8:     	cbz	x0, 0x1007869fc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xbec>
1007862dc:     	mov	x25, x0
1007862e0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007862e4:     	ldr	x8, [x8, #0x970]
1007862e8:     	str	x8, [sp, #0x30]
1007862ec:     	bl	0x100787a50 <_module_var_accessor_backend$services$canvas_mcp_codex_config$hashlib>
1007862f0:     	cbz	x0, 0x1007878d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1ac0>
1007862f4:     	mov	x1, x0
1007862f8:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007862fc:     	ldr	x2, [x8, #0x980]
100786300:     	mov	x0, x21
100786304:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100786308:     	cbz	x0, 0x100786d50 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf40>
10078630c:     	mov	x23, x0
100786310:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100786314:     	ldr	x2, [x8, #0x848]
100786318:     	mov	x0, x21
10078631c:     	mov	x1, x19
100786320:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100786324:     	cbz	x0, 0x100786a1c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xc0c>
100786328:     	mov	x27, x0
10078632c:     	mov	w8, #0x9f               ; =159
100786330:     	str	w8, [x22, #0x28]
100786334:     	mov	x0, x21
100786338:     	mov	x1, x27
10078633c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100786340:     	mov	x9, x0
100786344:     	ldr	x8, [x27]
100786348:     	subs	x8, x8, #0x1
10078634c:     	str	x8, [x27]
100786350:     	b.ne	0x100786374 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x564>
100786354:     	ldr	x8, [x27, #0x8]
100786358:     	ldr	x8, [x8, #0x30]
10078635c:     	mov	x0, x27
100786360:     	mov	x27, x25
100786364:     	mov	x25, x9
100786368:     	blr	x8
10078636c:     	mov	x9, x25
100786370:     	mov	x25, x27
100786374:     	cbz	x9, 0x100786b04 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xcf4>
100786378:     	str	x25, [sp, #0x28]
10078637c:     	mov	w8, #0x9f               ; =159
100786380:     	str	w8, [x22, #0x28]
100786384:     	mov	x0, x21
100786388:     	mov	x1, x23
10078638c:     	mov	x25, x9
100786390:     	mov	x2, x9
100786394:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100786398:     	mov	x9, x0
10078639c:     	ldr	x8, [x23]
1007863a0:     	subs	x8, x8, #0x1
1007863a4:     	str	x8, [x23]
1007863a8:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007863ac:     	ldr	x27, [x27, #0xc0]
1007863b0:     	b.eq	0x100786b38 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xd28>
1007863b4:     	ldr	x8, [x25]
1007863b8:     	subs	x8, x8, #0x1
1007863bc:     	str	x8, [x25]
1007863c0:     	b.eq	0x100786b60 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xd50>
1007863c4:     	ldr	x25, [sp, #0x28]
1007863c8:     	cbnz	x9, 0x100786b80 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xd70>
1007863cc:     	b	0x100786d50 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf40>
1007863d0:     	ldr	x8, [x27, #0x8]
1007863d4:     	ldr	x8, [x8, #0x30]
1007863d8:     	mov	x0, x27
1007863dc:     	blr	x8
1007863e0:     	cbnz	x26, 0x100786184 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x374>
1007863e4:     	ldr	q0, [x21, #0x60]
1007863e8:     	stur	q0, [x29, #-0xe0]
1007863ec:     	ldr	x8, [x21, #0x70]
1007863f0:     	stur	x8, [x29, #-0xd0]
1007863f4:     	stp	xzr, xzr, [x21, #0x68]
1007863f8:     	str	xzr, [x21, #0x60]
1007863fc:     	adrp	x28, 0x102601000 <__MergedGlobals.99+0x290>
100786400:     	mov	x27, #0x0               ; =0
100786404:     	mov	x23, #0x0               ; =0
100786408:     	ldur	q0, [x29, #-0xe0]
10078640c:     	str	q0, [sp, #0xd0]
100786410:     	ldur	x8, [x29, #-0xd0]
100786414:     	str	x8, [sp, #0xe0]
100786418:     	mov	w1, #0x9c               ; =156
10078641c:     	ldr	q0, [sp, #0xd0]
100786420:     	str	q0, [sp, #0xb0]
100786424:     	ldr	x8, [sp, #0xe0]
100786428:     	str	x8, [sp, #0xc0]
10078642c:     	stp	xzr, xzr, [x29, #-0xd8]
100786430:     	stur	xzr, [x29, #-0xe0]
100786434:     	ldr	x26, [x21, #0x140]
100786438:     	cbz	x26, 0x100786448 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x638>
10078643c:     	ldr	x8, [x26]
100786440:     	add	x8, x8, #0x1
100786444:     	str	x8, [x26]
100786448:     	ldr	x24, [sp, #0xc0]
10078644c:     	cbz	x24, 0x100786478 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x668>
100786450:     	cbz	w1, 0x1007864b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x6a4>
100786454:     	mov	x0, x22
100786458:     	bl	0x102443930 <_MAKE_TRACEBACK>
10078645c:     	str	x24, [x0, #0x10]
100786460:     	ldr	x8, [x24]
100786464:     	add	x8, x8, #0x1
100786468:     	str	x8, [x24]
10078646c:     	ldr	x8, [sp, #0xc0]
100786470:     	cbnz	x8, 0x100786488 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x678>
100786474:     	b	0x1007864b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x6a0>
100786478:     	mov	x0, x22
10078647c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100786480:     	ldr	x8, [sp, #0xc0]
100786484:     	cbz	x8, 0x1007864b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x6a0>
100786488:     	ldr	x9, [x8]
10078648c:     	subs	x9, x9, #0x1
100786490:     	str	x9, [x8]
100786494:     	b.ne	0x1007864b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x6a0>
100786498:     	ldr	x9, [x8, #0x8]
10078649c:     	ldr	x9, [x9, #0x30]
1007864a0:     	mov	x24, x0
1007864a4:     	mov	x0, x8
1007864a8:     	blr	x9
1007864ac:     	mov	x0, x24
1007864b0:     	str	x0, [sp, #0xc0]
1007864b4:     	add	x1, sp, #0xb0
1007864b8:     	mov	x0, x21
1007864bc:     	bl	0x10077c434 <_PUBLISH_CURRENT_EXCEPTION>
1007864c0:     	ldr	x8, [x21, #0x140]
1007864c4:     	ldr	x24, [x8, #0x8]
1007864c8:     	bl	0x10078792c <_module_var_accessor_backend$services$canvas_mcp_codex_config$sqlite3>
1007864cc:     	cbz	x0, 0x100786a88 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xc78>
1007864d0:     	mov	x1, x0
1007864d4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007864d8:     	ldr	x2, [x8, #0x998]
1007864dc:     	mov	x0, x21
1007864e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007864e4:     	cbz	x0, 0x10078651c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x70c>
1007864e8:     	mov	x25, x0
1007864ec:     	mov	x0, x21
1007864f0:     	mov	x1, x24
1007864f4:     	mov	x2, x25
1007864f8:     	bl	0x10077c574 <_EXCEPTION_MATCH_BOOL>
1007864fc:     	mov	x24, x0
100786500:     	ldr	x8, [x25]
100786504:     	subs	x8, x8, #0x1
100786508:     	str	x8, [x25]
10078650c:     	b.eq	0x10078653c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x72c>
100786510:     	cbz	w24, 0x100786550 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x740>
100786514:     	cmn	w24, #0x1
100786518:     	b.ne	0x100786584 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x774>
10078651c:     	ldr	q0, [x21, #0x60]
100786520:     	stur	q0, [x29, #-0xe0]
100786524:     	ldr	x8, [x21, #0x70]
100786528:     	stur	x8, [x29, #-0xd0]
10078652c:     	stp	xzr, xzr, [x21, #0x68]
100786530:     	str	xzr, [x21, #0x60]
100786534:     	mov	w1, #0xa1               ; =161
100786538:     	b	0x100786624 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x814>
10078653c:     	ldr	x8, [x25, #0x8]
100786540:     	ldr	x8, [x8, #0x30]
100786544:     	mov	x0, x25
100786548:     	blr	x8
10078654c:     	cbnz	w24, 0x100786514 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x704>
100786550:     	sub	x1, x29, #0xe0
100786554:     	mov	x0, x21
100786558:     	bl	0x10241475c <_RERAISE_EXCEPTION>
10078655c:     	tbz	w0, #0x0, 0x1007876e8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x18d8>
100786560:     	mov	w1, #0x0                ; =0
100786564:     	ldur	x8, [x29, #-0xd0]
100786568:     	cbz	x8, 0x100786624 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x814>
10078656c:     	ldr	x9, [x8, #0x18]
100786570:     	cmp	x9, x22
100786574:     	b.ne	0x100786624 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x814>
100786578:     	ldr	w8, [x8, #0x24]
10078657c:     	str	w8, [x22, #0x28]
100786580:     	b	0x100786624 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x814>
100786584:     	ldr	x24, [x21, #0x140]
100786588:     	ldr	x8, [x24]
10078658c:     	add	x8, x8, #0x1
100786590:     	str	x8, [x24]
100786594:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100786598:     	ldr	x2, [x8, #0x9a0]
10078659c:     	mov	w8, #0xa2               ; =162
1007865a0:     	str	w8, [x22, #0x28]
1007865a4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007865a8:     	ldr	x8, [x8, #0x1e8]
1007865ac:     	ldr	x1, [x8]
1007865b0:     	mov	x0, x21
1007865b4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007865b8:     	stur	x0, [x29, #-0xe0]
1007865bc:     	ldr	x8, [x24]
1007865c0:     	add	x8, x8, #0x1
1007865c4:     	str	x8, [x24]
1007865c8:     	sub	x1, x29, #0xe0
1007865cc:     	mov	x0, x21
1007865d0:     	mov	x2, x24
1007865d4:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
1007865d8:     	ldur	q0, [x29, #-0xe0]
1007865dc:     	str	q0, [sp, #0x90]
1007865e0:     	ldur	x8, [x29, #-0xd0]
1007865e4:     	str	x8, [sp, #0xa0]
1007865e8:     	stp	xzr, xzr, [x29, #-0xd8]
1007865ec:     	stur	xzr, [x29, #-0xe0]
1007865f0:     	ldr	x8, [x24]
1007865f4:     	subs	x8, x8, #0x1
1007865f8:     	str	x8, [x24]
1007865fc:     	b.ne	0x100786610 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x800>
100786600:     	ldr	x8, [x24, #0x8]
100786604:     	ldr	x8, [x8, #0x30]
100786608:     	mov	x0, x24
10078660c:     	blr	x8
100786610:     	ldr	q0, [sp, #0x90]
100786614:     	stur	q0, [x29, #-0xe0]
100786618:     	ldr	x8, [sp, #0xa0]
10078661c:     	stur	x8, [x29, #-0xd0]
100786620:     	mov	w1, #0xa2               ; =162
100786624:     	ldur	q0, [x29, #-0xe0]
100786628:     	str	q0, [sp, #0x70]
10078662c:     	ldur	x8, [x29, #-0xd0]
100786630:     	str	x8, [sp, #0x80]
100786634:     	stp	xzr, xzr, [x29, #-0xd8]
100786638:     	stur	xzr, [x29, #-0xe0]
10078663c:     	ldr	x0, [x21, #0x140]
100786640:     	str	x26, [x21, #0x140]
100786644:     	cbz	x0, 0x100786658 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x848>
100786648:     	ldr	x8, [x0]
10078664c:     	subs	x8, x8, #0x1
100786650:     	str	x8, [x0]
100786654:     	b.eq	0x10078669c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x88c>
100786658:     	ldr	q0, [sp, #0x70]
10078665c:     	stur	q0, [x29, #-0xe0]
100786660:     	ldr	x24, [sp, #0x80]
100786664:     	stur	x24, [x29, #-0xd0]
100786668:     	cbz	x24, 0x1007866c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x8b4>
10078666c:     	ldr	x8, [x24, #0x18]
100786670:     	cmp	x8, x22
100786674:     	b.eq	0x100786700 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x8f0>
100786678:     	mov	x0, x22
10078667c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100786680:     	str	x24, [x0, #0x10]
100786684:     	ldr	x8, [x24]
100786688:     	add	x8, x8, #0x1
10078668c:     	str	x8, [x24]
100786690:     	ldur	x8, [x29, #-0xd0]
100786694:     	cbnz	x8, 0x1007866d4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x8c4>
100786698:     	b	0x1007866fc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x8ec>
10078669c:     	ldr	x8, [x0, #0x8]
1007866a0:     	ldr	x8, [x8, #0x30]
1007866a4:     	mov	x24, x1
1007866a8:     	blr	x8
1007866ac:     	mov	x1, x24
1007866b0:     	ldr	q0, [sp, #0x70]
1007866b4:     	stur	q0, [x29, #-0xe0]
1007866b8:     	ldr	x24, [sp, #0x80]
1007866bc:     	stur	x24, [x29, #-0xd0]
1007866c0:     	cbnz	x24, 0x10078666c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x85c>
1007866c4:     	mov	x0, x22
1007866c8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007866cc:     	ldur	x8, [x29, #-0xd0]
1007866d0:     	cbz	x8, 0x1007866fc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x8ec>
1007866d4:     	ldr	x9, [x8]
1007866d8:     	subs	x9, x9, #0x1
1007866dc:     	str	x9, [x8]
1007866e0:     	b.ne	0x1007866fc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x8ec>
1007866e4:     	ldr	x9, [x8, #0x8]
1007866e8:     	ldr	x9, [x9, #0x30]
1007866ec:     	mov	x24, x0
1007866f0:     	mov	x0, x8
1007866f4:     	blr	x9
1007866f8:     	mov	x0, x24
1007866fc:     	stur	x0, [x29, #-0xd0]
100786700:     	stp	x23, xzr, [sp, #0x18]
100786704:     	stp	x19, x27, [sp, #0x8]
100786708:     	str	x20, [sp]
10078670c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100786710:     	add	x1, x1, #0xbcc
100786714:     	mov	x0, x22
100786718:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10078671c:     	ldr	x0, [x28, #0x520]
100786720:     	cmp	x22, x0
100786724:     	b.ne	0x100786748 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x938>
100786728:     	ldr	x8, [x0]
10078672c:     	subs	x8, x8, #0x1
100786730:     	str	x8, [x0]
100786734:     	b.ne	0x100786744 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x934>
100786738:     	ldr	x8, [x0, #0x8]
10078673c:     	ldr	x8, [x8, #0x30]
100786740:     	blr	x8
100786744:     	str	xzr, [x28, #0x520]
100786748:     	ldr	x8, [x21, #0x38]
10078674c:     	ldr	x9, [x8, #0x8]
100786750:     	ldp	x22, x9, [x9, #0x28]
100786754:     	str	x9, [x8, #0x8]
100786758:     	mov	w8, #-0x1               ; =-1
10078675c:     	str	w8, [x22, #0x40]
100786760:     	ldr	x0, [x22, #0x10]
100786764:     	cbz	x0, 0x10078677c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x96c>
100786768:     	str	xzr, [x22, #0x10]
10078676c:     	ldr	x8, [x0]
100786770:     	subs	x8, x8, #0x1
100786774:     	str	x8, [x0]
100786778:     	b.eq	0x100786928 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xb18>
10078677c:     	ldr	x8, [x22]
100786780:     	subs	x8, x8, #0x1
100786784:     	str	x8, [x22]
100786788:     	b.ne	0x10078679c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x98c>
10078678c:     	ldr	x8, [x22, #0x8]
100786790:     	ldr	x8, [x8, #0x30]
100786794:     	mov	x0, x22
100786798:     	blr	x8
10078679c:     	str	xzr, [x22, #0x88]
1007867a0:     	ldur	q0, [x29, #-0xe0]
1007867a4:     	str	q0, [sp, #0x50]
1007867a8:     	ldur	x8, [x29, #-0xd0]
1007867ac:     	str	x8, [sp, #0x60]
1007867b0:     	stp	xzr, xzr, [x29, #-0xe0]
1007867b4:     	stur	xzr, [x29, #-0xd0]
1007867b8:     	cbz	x27, 0x1007867dc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x9cc>
1007867bc:     	ldr	x8, [x27]
1007867c0:     	subs	x8, x8, #0x1
1007867c4:     	str	x8, [x27]
1007867c8:     	b.ne	0x1007867dc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x9cc>
1007867cc:     	ldr	x8, [x27, #0x8]
1007867d0:     	ldr	x8, [x8, #0x30]
1007867d4:     	mov	x0, x27
1007867d8:     	blr	x8
1007867dc:     	cbz	x23, 0x100786800 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x9f0>
1007867e0:     	ldr	x8, [x23]
1007867e4:     	subs	x8, x8, #0x1
1007867e8:     	str	x8, [x23]
1007867ec:     	b.ne	0x100786800 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x9f0>
1007867f0:     	ldr	x8, [x23, #0x8]
1007867f4:     	ldr	x8, [x8, #0x30]
1007867f8:     	mov	x0, x23
1007867fc:     	blr	x8
100786800:     	ldr	q0, [sp, #0x50]
100786804:     	stur	q0, [x29, #-0xe0]
100786808:     	ldr	x8, [sp, #0x60]
10078680c:     	stur	x8, [x29, #-0xd0]
100786810:     	ldr	x8, [x20]
100786814:     	subs	x8, x8, #0x1
100786818:     	str	x8, [x20]
10078681c:     	b.eq	0x1007868f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xae4>
100786820:     	ldr	x8, [x19]
100786824:     	subs	x8, x8, #0x1
100786828:     	str	x8, [x19]
10078682c:     	b.eq	0x100786914 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xb04>
100786830:     	ldur	x8, [x29, #-0xd0]
100786834:     	ldp	x0, x20, [x21, #0x60]
100786838:     	ldr	x19, [x21, #0x70]
10078683c:     	ldur	q0, [x29, #-0xe0]
100786840:     	str	q0, [x21, #0x60]
100786844:     	str	x8, [x21, #0x70]
100786848:     	cbz	x0, 0x100786868 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xa58>
10078684c:     	ldr	x8, [x0]
100786850:     	subs	x8, x8, #0x1
100786854:     	str	x8, [x0]
100786858:     	b.ne	0x100786868 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xa58>
10078685c:     	ldr	x8, [x0, #0x8]
100786860:     	ldr	x8, [x8, #0x30]
100786864:     	blr	x8
100786868:     	cbz	x20, 0x10078688c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xa7c>
10078686c:     	ldr	x8, [x20]
100786870:     	subs	x8, x8, #0x1
100786874:     	str	x8, [x20]
100786878:     	b.ne	0x10078688c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xa7c>
10078687c:     	ldr	x8, [x20, #0x8]
100786880:     	ldr	x8, [x8, #0x30]
100786884:     	mov	x0, x20
100786888:     	blr	x8
10078688c:     	mov	x0, #0x0                ; =0
100786890:     	cbz	x19, 0x1007868bc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xaac>
100786894:     	ldr	x8, [x19]
100786898:     	subs	x8, x8, #0x1
10078689c:     	str	x8, [x19]
1007868a0:     	b.ne	0x1007868bc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xaac>
1007868a4:     	ldr	x8, [x19, #0x8]
1007868a8:     	ldr	x8, [x8, #0x30]
1007868ac:     	mov	x20, x0
1007868b0:     	mov	x0, x19
1007868b4:     	blr	x8
1007868b8:     	mov	x0, x20
1007868bc:     	ldur	x8, [x29, #-0x60]
1007868c0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007868c4:     	ldr	x9, [x9, #0x10]
1007868c8:     	ldr	x9, [x9]
1007868cc:     	cmp	x9, x8
1007868d0:     	b.ne	0x100787914 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1b04>
1007868d4:     	add	sp, sp, #0x200
1007868d8:     	ldp	x29, x30, [sp, #0x50]
1007868dc:     	ldp	x20, x19, [sp, #0x40]
1007868e0:     	ldp	x22, x21, [sp, #0x30]
1007868e4:     	ldp	x24, x23, [sp, #0x20]
1007868e8:     	ldp	x26, x25, [sp, #0x10]
1007868ec:     	ldp	x28, x27, [sp], #0x60
1007868f0:     	ret
1007868f4:     	ldr	x8, [x20, #0x8]
1007868f8:     	ldr	x8, [x8, #0x30]
1007868fc:     	mov	x0, x20
100786900:     	blr	x8
100786904:     	ldr	x8, [x19]
100786908:     	subs	x8, x8, #0x1
10078690c:     	str	x8, [x19]
100786910:     	b.ne	0x100786830 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xa20>
100786914:     	ldr	x8, [x19, #0x8]
100786918:     	ldr	x8, [x8, #0x30]
10078691c:     	mov	x0, x19
100786920:     	blr	x8
100786924:     	b	0x100786830 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xa20>
100786928:     	ldr	x8, [x0, #0x8]
10078692c:     	ldr	x8, [x8, #0x30]
100786930:     	blr	x8
100786934:     	ldr	x8, [x22]
100786938:     	subs	x8, x8, #0x1
10078693c:     	str	x8, [x22]
100786940:     	b.ne	0x10078679c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x98c>
100786944:     	b	0x10078678c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x97c>
100786948:     	mov	x25, #0x0               ; =0
10078694c:     	mov	x24, #0x0               ; =0
100786950:     	b	0x10078695c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xb4c>
100786954:     	mov	x25, #0x0               ; =0
100786958:     	mov	x23, #0x0               ; =0
10078695c:     	mov	x27, #0x0               ; =0
100786960:     	ldr	q0, [x21, #0x60]
100786964:     	stur	q0, [x29, #-0xe0]
100786968:     	ldr	x8, [x21, #0x70]
10078696c:     	stur	x8, [x29, #-0xd0]
100786970:     	stp	xzr, xzr, [x21, #0x68]
100786974:     	str	xzr, [x21, #0x60]
100786978:     	mov	w1, #0x9c               ; =156
10078697c:     	adrp	x28, 0x102601000 <__MergedGlobals.99+0x290>
100786980:     	b	0x10078735c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x154c>
100786984:     	mov	x25, #0x0               ; =0
100786988:     	b	0x100786994 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xb84>
10078698c:     	mov	x25, #0x0               ; =0
100786990:     	mov	x23, #0x0               ; =0
100786994:     	ldr	q0, [x21, #0x60]
100786998:     	stur	q0, [x29, #-0xe0]
10078699c:     	ldr	x8, [x21, #0x70]
1007869a0:     	stur	x8, [x29, #-0xd0]
1007869a4:     	stp	xzr, xzr, [x21, #0x68]
1007869a8:     	str	xzr, [x21, #0x60]
1007869ac:     	mov	w27, #0x9d              ; =157
1007869b0:     	b	0x100786fa8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1198>
1007869b4:     	mov	x25, #0x0               ; =0
1007869b8:     	ldr	q0, [x21, #0x60]
1007869bc:     	stur	q0, [x29, #-0xe0]
1007869c0:     	ldr	x8, [x21, #0x70]
1007869c4:     	stur	x8, [x29, #-0xd0]
1007869c8:     	stp	xzr, xzr, [x21, #0x68]
1007869cc:     	str	xzr, [x21, #0x60]
1007869d0:     	mov	w27, #0x9d              ; =157
1007869d4:     	b	0x100786fa4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1194>
1007869d8:     	mov	x23, #0x0               ; =0
1007869dc:     	ldr	q0, [x21, #0x60]
1007869e0:     	stur	q0, [x29, #-0xe0]
1007869e4:     	ldr	x8, [x21, #0x70]
1007869e8:     	stur	x8, [x29, #-0xd0]
1007869ec:     	stp	xzr, xzr, [x21, #0x68]
1007869f0:     	str	xzr, [x21, #0x60]
1007869f4:     	mov	w1, #0x9e               ; =158
1007869f8:     	b	0x100786d90 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf80>
1007869fc:     	mov	x23, #0x0               ; =0
100786a00:     	ldr	q0, [x21, #0x60]
100786a04:     	stur	q0, [x29, #-0xe0]
100786a08:     	ldr	x8, [x21, #0x70]
100786a0c:     	stur	x8, [x29, #-0xd0]
100786a10:     	stp	xzr, xzr, [x21, #0x68]
100786a14:     	str	xzr, [x21, #0x60]
100786a18:     	b	0x100786d8c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf7c>
100786a1c:     	ldr	q0, [x21, #0x60]
100786a20:     	stur	q0, [x29, #-0xe0]
100786a24:     	ldr	x8, [x21, #0x70]
100786a28:     	stur	x8, [x29, #-0xd0]
100786a2c:     	stp	xzr, xzr, [x21, #0x68]
100786a30:     	str	xzr, [x21, #0x60]
100786a34:     	ldr	x8, [x25]
100786a38:     	subs	x8, x8, #0x1
100786a3c:     	str	x8, [x25]
100786a40:     	b.ne	0x100786a54 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xc44>
100786a44:     	ldr	x8, [x25, #0x8]
100786a48:     	ldr	x8, [x8, #0x30]
100786a4c:     	mov	x0, x25
100786a50:     	blr	x8
100786a54:     	ldr	x8, [x23]
100786a58:     	subs	x8, x8, #0x1
100786a5c:     	str	x8, [x23]
100786a60:     	b.ne	0x100786d88 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf78>
100786a64:     	ldr	x8, [x23, #0x8]
100786a68:     	ldr	x8, [x8, #0x30]
100786a6c:     	mov	x0, x23
100786a70:     	b	0x100786d84 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf74>
100786a74:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100786a78:     	ldr	x1, [x8, #0x930]
100786a7c:     	bl	0x100777884 <_GET_STRING_DICT_VALUE>
100786a80:     	mov	x23, x0
100786a84:     	b	0x100786ae4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xcd4>
100786a88:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100786a8c:     	ldr	x2, [x8, #0x938]
100786a90:     	sub	x1, x29, #0xe0
100786a94:     	mov	x0, x21
100786a98:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100786a9c:     	mov	w1, #0xa1               ; =161
100786aa0:     	b	0x100786624 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x814>
100786aa4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100786aa8:     	ldr	x2, [x8, #0x938]
100786aac:     	sub	x1, x29, #0xe0
100786ab0:     	mov	x0, x21
100786ab4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100786ab8:     	b	0x100786400 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x5f0>
100786abc:     	adrp	x23, 0x102601000 <__MergedGlobals.99+0x290>
100786ac0:     	add	x23, x23, #0x528
100786ac4:     	ldr	x1, [x23, #0x408]
100786ac8:     	ldr	x2, [x1, #0x18]
100786acc:     	mov	x0, x24
100786ad0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100786ad4:     	str	x0, [x23]
100786ad8:     	tbnz	x0, #0x3f, 0x100786ae8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xcd8>
100786adc:     	add	x8, x25, x0, lsl #4
100786ae0:     	ldr	x23, [x8, #0x8]
100786ae4:     	cbnz	x23, 0x100785fd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1c4>
100786ae8:     	sub	x1, x29, #0xe0
100786aec:     	sub	x2, x29, #0x80
100786af0:     	mov	x0, x21
100786af4:     	bl	0x10249bf6c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request.cold.1>
100786af8:     	tbnz	w0, #0x0, 0x100786400 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x5f0>
100786afc:     	ldur	x23, [x29, #-0x80]
100786b00:     	b	0x100785fd4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1c4>
100786b04:     	ldr	q0, [x21, #0x60]
100786b08:     	stur	q0, [x29, #-0xe0]
100786b0c:     	ldr	x8, [x21, #0x70]
100786b10:     	stur	x8, [x29, #-0xd0]
100786b14:     	stp	xzr, xzr, [x21, #0x68]
100786b18:     	str	xzr, [x21, #0x60]
100786b1c:     	ldr	x8, [x25]
100786b20:     	subs	x8, x8, #0x1
100786b24:     	str	x8, [x25]
100786b28:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100786b2c:     	ldr	x27, [x27, #0xc0]
100786b30:     	b.ne	0x100786a54 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xc44>
100786b34:     	b	0x100786a44 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xc34>
100786b38:     	ldr	x8, [x23, #0x8]
100786b3c:     	ldr	x8, [x8, #0x30]
100786b40:     	mov	x0, x23
100786b44:     	mov	x23, x9
100786b48:     	blr	x8
100786b4c:     	mov	x9, x23
100786b50:     	ldr	x8, [x25]
100786b54:     	subs	x8, x8, #0x1
100786b58:     	str	x8, [x25]
100786b5c:     	b.ne	0x1007863c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x5b4>
100786b60:     	ldr	x8, [x25, #0x8]
100786b64:     	ldr	x8, [x8, #0x30]
100786b68:     	mov	x0, x25
100786b6c:     	mov	x23, x9
100786b70:     	blr	x8
100786b74:     	mov	x9, x23
100786b78:     	ldr	x25, [sp, #0x28]
100786b7c:     	cbz	x23, 0x100786d50 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf40>
100786b80:     	mov	w8, #0x9f               ; =159
100786b84:     	str	w8, [x22, #0x28]
100786b88:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100786b8c:     	ldr	x2, [x8, #0x988]
100786b90:     	mov	x0, x21
100786b94:     	mov	x23, x9
100786b98:     	mov	x1, x9
100786b9c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100786ba0:     	mov	x9, x23
100786ba4:     	mov	x23, x0
100786ba8:     	ldr	x8, [x9]
100786bac:     	subs	x8, x8, #0x1
100786bb0:     	str	x8, [x9]
100786bb4:     	b.ne	0x100786bc8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xdb8>
100786bb8:     	ldr	x8, [x9, #0x8]
100786bbc:     	ldr	x8, [x8, #0x30]
100786bc0:     	mov	x0, x9
100786bc4:     	blr	x8
100786bc8:     	cbz	x23, 0x100786d50 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf40>
100786bcc:     	mov	x0, x21
100786bd0:     	mov	w1, #0x1                ; =1
100786bd4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100786bd8:     	mov	x27, x0
100786bdc:     	str	x23, [x0, #0x18]
100786be0:     	mov	w8, #0x9f               ; =159
100786be4:     	str	w8, [x22, #0x28]
100786be8:     	ldr	x8, [sp, #0x30]
100786bec:     	stp	x8, x0, [x29, #-0x80]
100786bf0:     	sub	x2, x29, #0x80
100786bf4:     	mov	x0, x21
100786bf8:     	mov	x1, x25
100786bfc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100786c00:     	mov	x23, x0
100786c04:     	ldr	x8, [x25]
100786c08:     	subs	x8, x8, #0x1
100786c0c:     	str	x8, [x25]
100786c10:     	b.eq	0x100787718 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1908>
100786c14:     	ldr	x8, [x27]
100786c18:     	subs	x8, x8, #0x1
100786c1c:     	str	x8, [x27]
100786c20:     	b.eq	0x100787738 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1928>
100786c24:     	cbz	x23, 0x10078774c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x193c>
100786c28:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100786c2c:     	ldr	x2, [x8, #0x990]
100786c30:     	mov	x0, x21
100786c34:     	mov	x1, x23
100786c38:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100786c3c:     	cbz	x0, 0x1007876f8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x18e8>
100786c40:     	mov	x27, x0
100786c44:     	ldr	x1, [x28, #0x18]
100786c48:     	bl	0x1024318a0 <_RICH_COMPARE_EQ_OBJECT_OBJECT_LONG>
100786c4c:     	str	x0, [sp, #0x30]
100786c50:     	ldr	x8, [x27]
100786c54:     	subs	x8, x8, #0x1
100786c58:     	str	x8, [x27]
100786c5c:     	b.ne	0x100786c70 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xe60>
100786c60:     	ldr	x8, [x27, #0x8]
100786c64:     	ldr	x8, [x8, #0x30]
100786c68:     	mov	x0, x27
100786c6c:     	blr	x8
100786c70:     	ldr	x8, [sp, #0x30]
100786c74:     	cbz	x8, 0x1007876f8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x18e8>
100786c78:     	mov	w8, #0x9d               ; =157
100786c7c:     	str	w8, [x22, #0x28]
100786c80:     	adrp	x27, 0x102601000 <__MergedGlobals.99+0x290>
100786c84:     	ldr	x2, [x27, #0x8a8]
100786c88:     	mov	x0, x21
100786c8c:     	ldr	x1, [sp, #0x38]
100786c90:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100786c94:     	cbz	x0, 0x100787774 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1964>
100786c98:     	ldr	x8, [x0]
100786c9c:     	subs	x8, x8, #0x1
100786ca0:     	str	x8, [x0]
100786ca4:     	b.eq	0x100787798 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1988>
100786ca8:     	ldr	x8, [x24]
100786cac:     	subs	x8, x8, #0x1
100786cb0:     	str	x8, [x24]
100786cb4:     	b.eq	0x1007877b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x19a4>
100786cb8:     	ldr	x9, [sp, #0x40]
100786cbc:     	ldr	x8, [x9]
100786cc0:     	subs	x8, x8, #0x1
100786cc4:     	str	x8, [x9]
100786cc8:     	b.eq	0x1007877d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x19c8>
100786ccc:     	ldr	x9, [sp, #0x38]
100786cd0:     	ldr	x8, [x9]
100786cd4:     	subs	x8, x8, #0x1
100786cd8:     	str	x8, [x9]
100786cdc:     	b.eq	0x1007877fc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x19ec>
100786ce0:     	mov	w8, #0x9c               ; =156
100786ce4:     	str	w8, [x22, #0x28]
100786ce8:     	ldr	x2, [x27, #0x8a8]
100786cec:     	mov	x0, x21
100786cf0:     	ldr	x1, [sp, #0x48]
100786cf4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100786cf8:     	cbz	x0, 0x100787810 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1a00>
100786cfc:     	ldr	x8, [x0]
100786d00:     	subs	x8, x8, #0x1
100786d04:     	str	x8, [x0]
100786d08:     	b.eq	0x100787838 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1a28>
100786d0c:     	ldr	x8, [x26]
100786d10:     	subs	x8, x8, #0x1
100786d14:     	str	x8, [x26]
100786d18:     	b.eq	0x100787854 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1a44>
100786d1c:     	ldr	x8, [x24]
100786d20:     	subs	x8, x8, #0x1
100786d24:     	str	x8, [x24]
100786d28:     	b.eq	0x100787874 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1a64>
100786d2c:     	ldr	x9, [sp, #0x48]
100786d30:     	ldr	x8, [x9]
100786d34:     	subs	x8, x8, #0x1
100786d38:     	str	x8, [x9]
100786d3c:     	b.eq	0x100787898 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1a88>
100786d40:     	ldr	x0, [x21, #0x38]
100786d44:     	bl	0x100777f1c <_popFrameStack>
100786d48:     	ldr	x0, [sp, #0x30]
100786d4c:     	b	0x100787574 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1764>
100786d50:     	ldr	q0, [x21, #0x60]
100786d54:     	stur	q0, [x29, #-0xe0]
100786d58:     	ldr	x8, [x21, #0x70]
100786d5c:     	stur	x8, [x29, #-0xd0]
100786d60:     	stp	xzr, xzr, [x21, #0x68]
100786d64:     	str	xzr, [x21, #0x60]
100786d68:     	ldr	x8, [x25]
100786d6c:     	subs	x8, x8, #0x1
100786d70:     	str	x8, [x25]
100786d74:     	b.ne	0x100786d88 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf78>
100786d78:     	ldr	x8, [x25, #0x8]
100786d7c:     	ldr	x8, [x8, #0x30]
100786d80:     	mov	x0, x25
100786d84:     	blr	x8
100786d88:     	mov	x23, #0x0               ; =0
100786d8c:     	mov	w1, #0x9f               ; =159
100786d90:     	ldur	q0, [x29, #-0xe0]
100786d94:     	stur	q0, [x29, #-0x80]
100786d98:     	ldur	x8, [x29, #-0xd0]
100786d9c:     	stur	x8, [x29, #-0x70]
100786da0:     	stp	xzr, xzr, [x29, #-0xd8]
100786da4:     	stur	xzr, [x29, #-0xe0]
100786da8:     	ldr	x28, [x21, #0x140]
100786dac:     	cbz	x28, 0x100786dbc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xfac>
100786db0:     	ldr	x8, [x28]
100786db4:     	add	x8, x8, #0x1
100786db8:     	str	x8, [x28]
100786dbc:     	ldur	x25, [x29, #-0x70]
100786dc0:     	mov	x0, x22
100786dc4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100786dc8:     	cbz	x25, 0x100786ddc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xfcc>
100786dcc:     	str	x25, [x0, #0x10]
100786dd0:     	ldr	x8, [x25]
100786dd4:     	add	x8, x8, #0x1
100786dd8:     	str	x8, [x25]
100786ddc:     	ldur	x8, [x29, #-0x70]
100786de0:     	cbz	x8, 0x100786e0c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xffc>
100786de4:     	ldr	x9, [x8]
100786de8:     	subs	x9, x9, #0x1
100786dec:     	str	x9, [x8]
100786df0:     	b.ne	0x100786e0c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xffc>
100786df4:     	ldr	x9, [x8, #0x8]
100786df8:     	ldr	x9, [x9, #0x30]
100786dfc:     	mov	x25, x0
100786e00:     	mov	x0, x8
100786e04:     	blr	x9
100786e08:     	mov	x0, x25
100786e0c:     	stur	x0, [x29, #-0x70]
100786e10:     	sub	x1, x29, #0x80
100786e14:     	mov	x0, x21
100786e18:     	bl	0x10077c434 <_PUBLISH_CURRENT_EXCEPTION>
100786e1c:     	ldr	x8, [x21, #0x140]
100786e20:     	ldr	x1, [x8, #0x8]
100786e24:     	ldr	x2, [x27]
100786e28:     	mov	x0, x21
100786e2c:     	bl	0x10077c574 <_EXCEPTION_MATCH_BOOL>
100786e30:     	str	w0, [sp, #0x30]
100786e34:     	cbz	w0, 0x100786edc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x10cc>
100786e38:     	ldr	x8, [x21, #0x140]
100786e3c:     	ldr	x9, [x8, #0x8]
100786e40:     	ldr	x10, [x8, #0x28]
100786e44:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100786e48:     	ldr	x11, [x11, #0x388]
100786e4c:     	cmp	x10, #0x0
100786e50:     	csel	x10, x11, x10, eq
100786e54:     	mov	w11, #0x9d              ; =157
100786e58:     	str	w11, [x22, #0x28]
100786e5c:     	stp	x9, x8, [x29, #-0xa0]
100786e60:     	stur	x10, [x29, #-0x90]
100786e64:     	sub	x2, x29, #0xa0
100786e68:     	mov	x0, x21
100786e6c:     	ldr	x1, [sp, #0x38]
100786e70:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100786e74:     	ldr	x25, [sp, #0x48]
100786e78:     	cbz	x0, 0x100786eb8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x10a8>
100786e7c:     	mov	x27, x0
100786e80:     	bl	0x1007789d8 <_CHECK_IF_TRUE>
100786e84:     	ldr	x8, [x27]
100786e88:     	subs	x8, x8, #0x1
100786e8c:     	str	x8, [x27]
100786e90:     	b.ne	0x100786eac <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x109c>
100786e94:     	ldr	x8, [x27, #0x8]
100786e98:     	ldr	x8, [x8, #0x30]
100786e9c:     	str	w0, [sp, #0x28]
100786ea0:     	mov	x0, x27
100786ea4:     	blr	x8
100786ea8:     	ldr	w0, [sp, #0x28]
100786eac:     	cbz	w0, 0x100786f00 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x10f0>
100786eb0:     	cmn	w0, #0x1
100786eb4:     	b.ne	0x100787488 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1678>
100786eb8:     	ldr	q0, [x21, #0x60]
100786ebc:     	stur	q0, [x29, #-0xe0]
100786ec0:     	ldr	x8, [x21, #0x70]
100786ec4:     	stur	x8, [x29, #-0xd0]
100786ec8:     	stp	xzr, xzr, [x21, #0x68]
100786ecc:     	str	xzr, [x21, #0x60]
100786ed0:     	mov	w27, #0x9d              ; =157
100786ed4:     	ldr	x25, [sp, #0x38]
100786ed8:     	b	0x100786f34 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1124>
100786edc:     	sub	x1, x29, #0xe0
100786ee0:     	mov	x0, x21
100786ee4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100786ee8:     	ldr	x25, [sp, #0x38]
100786eec:     	tbz	w0, #0x0, 0x100787904 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1af4>
100786ef0:     	mov	w27, #0x0               ; =0
100786ef4:     	ldur	x8, [x29, #-0xd0]
100786ef8:     	cbnz	x8, 0x100786f20 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1110>
100786efc:     	b	0x100786f34 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1124>
100786f00:     	sub	x1, x29, #0xe0
100786f04:     	mov	x0, x21
100786f08:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100786f0c:     	tbz	w0, #0x0, 0x100787918 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1b08>
100786f10:     	mov	w27, #0x0               ; =0
100786f14:     	ldr	x25, [sp, #0x38]
100786f18:     	ldur	x8, [x29, #-0xd0]
100786f1c:     	cbz	x8, 0x100786f34 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1124>
100786f20:     	ldr	x9, [x8, #0x18]
100786f24:     	cmp	x9, x22
100786f28:     	b.ne	0x100786f34 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1124>
100786f2c:     	ldr	w8, [x8, #0x24]
100786f30:     	str	w8, [x22, #0x28]
100786f34:     	ldur	q0, [x29, #-0xe0]
100786f38:     	stur	q0, [x29, #-0xa0]
100786f3c:     	ldur	x8, [x29, #-0xd0]
100786f40:     	stur	x8, [x29, #-0x90]
100786f44:     	stp	xzr, xzr, [x29, #-0xd8]
100786f48:     	stur	xzr, [x29, #-0xe0]
100786f4c:     	ldr	x0, [x21, #0x140]
100786f50:     	str	x28, [x21, #0x140]
100786f54:     	cbz	x0, 0x100786f74 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1164>
100786f58:     	ldr	x8, [x0]
100786f5c:     	subs	x8, x8, #0x1
100786f60:     	str	x8, [x0]
100786f64:     	b.ne	0x100786f74 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1164>
100786f68:     	ldr	x8, [x0, #0x8]
100786f6c:     	ldr	x8, [x8, #0x30]
100786f70:     	blr	x8
100786f74:     	ldur	q0, [x29, #-0xa0]
100786f78:     	stur	q0, [x29, #-0x100]
100786f7c:     	ldur	x8, [x29, #-0x90]
100786f80:     	stur	x8, [x29, #-0xf0]
100786f84:     	stp	xzr, xzr, [x29, #-0xd8]
100786f88:     	stur	xzr, [x29, #-0xe0]
100786f8c:     	ldr	w8, [sp, #0x30]
100786f90:     	cbz	w8, 0x1007871c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x13b8>
100786f94:     	ldur	q0, [x29, #-0xa0]
100786f98:     	stur	q0, [x29, #-0xe0]
100786f9c:     	ldur	x8, [x29, #-0x90]
100786fa0:     	stur	x8, [x29, #-0xd0]
100786fa4:     	ldr	x0, [sp, #0x40]
100786fa8:     	ldur	q0, [x29, #-0xe0]
100786fac:     	str	q0, [sp, #0x130]
100786fb0:     	ldur	x8, [x29, #-0xd0]
100786fb4:     	str	x8, [sp, #0x140]
100786fb8:     	stp	xzr, xzr, [x29, #-0xd8]
100786fbc:     	stur	xzr, [x29, #-0xe0]
100786fc0:     	ldr	x8, [x24]
100786fc4:     	subs	x8, x8, #0x1
100786fc8:     	str	x8, [x24]
100786fcc:     	b.ne	0x100786fe8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x11d8>
100786fd0:     	ldr	x8, [x24, #0x8]
100786fd4:     	ldr	x8, [x8, #0x30]
100786fd8:     	mov	x28, x0
100786fdc:     	mov	x0, x24
100786fe0:     	blr	x8
100786fe4:     	mov	x0, x28
100786fe8:     	cbz	x0, 0x100787008 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x11f8>
100786fec:     	ldr	x8, [x0]
100786ff0:     	subs	x8, x8, #0x1
100786ff4:     	str	x8, [x0]
100786ff8:     	b.ne	0x100787008 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x11f8>
100786ffc:     	ldr	x8, [x0, #0x8]
100787000:     	ldr	x8, [x8, #0x30]
100787004:     	blr	x8
100787008:     	cbz	x25, 0x10078702c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x121c>
10078700c:     	ldr	x8, [x25]
100787010:     	subs	x8, x8, #0x1
100787014:     	str	x8, [x25]
100787018:     	b.ne	0x10078702c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x121c>
10078701c:     	ldr	x8, [x25, #0x8]
100787020:     	ldr	x8, [x8, #0x30]
100787024:     	mov	x0, x25
100787028:     	blr	x8
10078702c:     	ldr	q0, [sp, #0x130]
100787030:     	str	q0, [sp, #0x110]
100787034:     	ldr	x8, [sp, #0x140]
100787038:     	str	x8, [sp, #0x120]
10078703c:     	stp	xzr, xzr, [x29, #-0xd8]
100787040:     	stur	xzr, [x29, #-0xe0]
100787044:     	ldr	x28, [x21, #0x140]
100787048:     	cbz	x28, 0x100787058 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1248>
10078704c:     	ldr	x8, [x28]
100787050:     	add	x8, x8, #0x1
100787054:     	str	x8, [x28]
100787058:     	ldr	x25, [sp, #0x120]
10078705c:     	cbz	x25, 0x100787084 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1274>
100787060:     	cbz	w27, 0x1007870c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x12b4>
100787064:     	mov	x0, x22
100787068:     	mov	x1, x27
10078706c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100787070:     	str	x25, [x0, #0x10]
100787074:     	ldr	x8, [x25]
100787078:     	add	x8, x8, #0x1
10078707c:     	str	x8, [x25]
100787080:     	b	0x100787090 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1280>
100787084:     	mov	x0, x22
100787088:     	mov	x1, x27
10078708c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100787090:     	ldr	x8, [sp, #0x120]
100787094:     	cbz	x8, 0x1007870c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x12b0>
100787098:     	ldr	x9, [x8]
10078709c:     	subs	x9, x9, #0x1
1007870a0:     	str	x9, [x8]
1007870a4:     	b.ne	0x1007870c0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x12b0>
1007870a8:     	ldr	x9, [x8, #0x8]
1007870ac:     	ldr	x9, [x9, #0x30]
1007870b0:     	mov	x25, x0
1007870b4:     	mov	x0, x8
1007870b8:     	blr	x9
1007870bc:     	mov	x0, x25
1007870c0:     	str	x0, [sp, #0x120]
1007870c4:     	add	x1, sp, #0x110
1007870c8:     	mov	x0, x21
1007870cc:     	bl	0x10077c434 <_PUBLISH_CURRENT_EXCEPTION>
1007870d0:     	ldr	x8, [x21, #0x140]
1007870d4:     	ldr	x1, [x8, #0x8]
1007870d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007870dc:     	ldr	x8, [x8, #0xc0]
1007870e0:     	ldr	x2, [x8]
1007870e4:     	mov	x0, x21
1007870e8:     	bl	0x10077c574 <_EXCEPTION_MATCH_BOOL>
1007870ec:     	mov	x27, x0
1007870f0:     	cbz	w0, 0x100787188 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1378>
1007870f4:     	ldr	x8, [x21, #0x140]
1007870f8:     	ldr	x9, [x8, #0x8]
1007870fc:     	ldr	x10, [x8, #0x28]
100787100:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100787104:     	ldr	x25, [x25, #0x388]
100787108:     	cmp	x10, #0x0
10078710c:     	csel	x10, x25, x10, eq
100787110:     	mov	w11, #0x9c              ; =156
100787114:     	str	w11, [x22, #0x28]
100787118:     	stp	x9, x8, [x29, #-0xc0]
10078711c:     	stur	x10, [x29, #-0xb0]
100787120:     	sub	x2, x29, #0xc0
100787124:     	mov	x0, x21
100787128:     	ldr	x1, [sp, #0x48]
10078712c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100787130:     	cbz	x0, 0x1007871a8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1398>
100787134:     	str	w27, [sp, #0x40]
100787138:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078713c:     	ldr	x8, [x8, #0x3a0]
100787140:     	cmp	x0, x8
100787144:     	b.eq	0x10078724c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x143c>
100787148:     	mov	w27, #0x0               ; =0
10078714c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100787150:     	ldr	x8, [x8, #0x380]
100787154:     	cmp	x0, x8
100787158:     	b.eq	0x10078725c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x144c>
10078715c:     	cmp	x0, x25
100787160:     	b.eq	0x10078725c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x144c>
100787164:     	ldr	x8, [x0, #0x8]
100787168:     	ldr	x9, [x8, #0x60]
10078716c:     	cbz	x9, 0x100787208 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x13f8>
100787170:     	ldr	x9, [x9, #0x48]
100787174:     	cbz	x9, 0x100787208 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x13f8>
100787178:     	str	x0, [sp, #0x38]
10078717c:     	blr	x9
100787180:     	sxtw	x0, w0
100787184:     	b	0x10078723c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x142c>
100787188:     	sub	x1, x29, #0xe0
10078718c:     	mov	x0, x21
100787190:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100787194:     	tbz	w0, #0x0, 0x1007878ac <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1a9c>
100787198:     	mov	w1, #0x0                ; =0
10078719c:     	ldur	x8, [x29, #-0xd0]
1007871a0:     	cbnz	x8, 0x1007872c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x14b8>
1007871a4:     	b	0x1007872dc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x14cc>
1007871a8:     	ldr	q0, [x21, #0x60]
1007871ac:     	stur	q0, [x29, #-0xe0]
1007871b0:     	ldr	x8, [x21, #0x70]
1007871b4:     	stur	x8, [x29, #-0xd0]
1007871b8:     	stp	xzr, xzr, [x21, #0x68]
1007871bc:     	str	xzr, [x21, #0x60]
1007871c0:     	mov	w1, #0x9c               ; =156
1007871c4:     	b	0x1007872dc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x14cc>
1007871c8:     	mov	w8, #0x9d               ; =157
1007871cc:     	str	w8, [x22, #0x28]
1007871d0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007871d4:     	ldr	x2, [x8, #0x8a8]
1007871d8:     	mov	x0, x21
1007871dc:     	mov	x1, x25
1007871e0:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1007871e4:     	cbz	x0, 0x100787648 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1838>
1007871e8:     	ldr	x8, [x0]
1007871ec:     	subs	x8, x8, #0x1
1007871f0:     	str	x8, [x0]
1007871f4:     	b.ne	0x100786f94 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1184>
1007871f8:     	ldr	x8, [x0, #0x8]
1007871fc:     	ldr	x8, [x8, #0x30]
100787200:     	blr	x8
100787204:     	b	0x100786f94 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1184>
100787208:     	ldr	x9, [x8, #0x70]
10078720c:     	cbz	x9, 0x100787224 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1414>
100787210:     	ldr	x9, [x9]
100787214:     	cbz	x9, 0x100787224 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1414>
100787218:     	str	x0, [sp, #0x38]
10078721c:     	blr	x9
100787220:     	b	0x10078723c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x142c>
100787224:     	ldr	x8, [x8, #0x68]
100787228:     	cbz	x8, 0x10078724c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x143c>
10078722c:     	ldr	x8, [x8]
100787230:     	cbz	x8, 0x10078724c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x143c>
100787234:     	str	x0, [sp, #0x38]
100787238:     	blr	x8
10078723c:     	cmp	x0, #0x0
100787240:     	b.le	0x100787254 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1444>
100787244:     	mov	w27, #0x1               ; =1
100787248:     	b	0x100787258 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1448>
10078724c:     	mov	w27, #0x1               ; =1
100787250:     	b	0x10078725c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x144c>
100787254:     	csetm	w27, ne
100787258:     	ldr	x0, [sp, #0x38]
10078725c:     	ldr	x8, [x0]
100787260:     	subs	x8, x8, #0x1
100787264:     	str	x8, [x0]
100787268:     	b.ne	0x100787278 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1468>
10078726c:     	ldr	x8, [x0, #0x8]
100787270:     	ldr	x8, [x8, #0x30]
100787274:     	blr	x8
100787278:     	cbz	w27, 0x1007872a8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1498>
10078727c:     	cmn	w27, #0x1
100787280:     	b.ne	0x10078744c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x163c>
100787284:     	ldr	q0, [x21, #0x60]
100787288:     	stur	q0, [x29, #-0xe0]
10078728c:     	ldr	x8, [x21, #0x70]
100787290:     	stur	x8, [x29, #-0xd0]
100787294:     	stp	xzr, xzr, [x21, #0x68]
100787298:     	str	xzr, [x21, #0x60]
10078729c:     	mov	w1, #0x9c               ; =156
1007872a0:     	ldr	w27, [sp, #0x40]
1007872a4:     	b	0x1007872dc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x14cc>
1007872a8:     	sub	x1, x29, #0xe0
1007872ac:     	mov	x0, x21
1007872b0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007872b4:     	tbz	w0, #0x0, 0x1007878bc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1aac>
1007872b8:     	mov	w1, #0x0                ; =0
1007872bc:     	ldr	w27, [sp, #0x40]
1007872c0:     	ldur	x8, [x29, #-0xd0]
1007872c4:     	cbz	x8, 0x1007872dc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x14cc>
1007872c8:     	ldr	x9, [x8, #0x18]
1007872cc:     	cmp	x9, x22
1007872d0:     	b.ne	0x1007872dc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x14cc>
1007872d4:     	ldr	w8, [x8, #0x24]
1007872d8:     	str	w8, [x22, #0x28]
1007872dc:     	ldur	q0, [x29, #-0xe0]
1007872e0:     	stur	q0, [x29, #-0xc0]
1007872e4:     	ldur	x8, [x29, #-0xd0]
1007872e8:     	stur	x8, [x29, #-0xb0]
1007872ec:     	stp	xzr, xzr, [x29, #-0xd8]
1007872f0:     	stur	xzr, [x29, #-0xe0]
1007872f4:     	ldr	x0, [x21, #0x140]
1007872f8:     	str	x28, [x21, #0x140]
1007872fc:     	cbz	x0, 0x100787324 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1514>
100787300:     	ldr	x8, [x0]
100787304:     	subs	x8, x8, #0x1
100787308:     	str	x8, [x0]
10078730c:     	b.ne	0x100787324 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1514>
100787310:     	ldr	x8, [x0, #0x8]
100787314:     	ldr	x8, [x8, #0x30]
100787318:     	mov	x25, x1
10078731c:     	blr	x8
100787320:     	mov	x1, x25
100787324:     	ldur	q0, [x29, #-0xc0]
100787328:     	str	q0, [sp, #0xf0]
10078732c:     	ldur	x8, [x29, #-0xb0]
100787330:     	str	x8, [sp, #0x100]
100787334:     	stp	xzr, xzr, [x29, #-0xd8]
100787338:     	stur	xzr, [x29, #-0xe0]
10078733c:     	adrp	x28, 0x102601000 <__MergedGlobals.99+0x290>
100787340:     	cbz	w27, 0x100787400 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x15f0>
100787344:     	ldur	q0, [x29, #-0xc0]
100787348:     	stur	q0, [x29, #-0xe0]
10078734c:     	ldur	x8, [x29, #-0xb0]
100787350:     	stur	x8, [x29, #-0xd0]
100787354:     	mov	x27, x24
100787358:     	ldr	x25, [sp, #0x48]
10078735c:     	ldur	q0, [x29, #-0xe0]
100787360:     	str	q0, [sp, #0xd0]
100787364:     	ldur	x8, [x29, #-0xd0]
100787368:     	str	x8, [sp, #0xe0]
10078736c:     	stp	xzr, xzr, [x29, #-0xd8]
100787370:     	stur	xzr, [x29, #-0xe0]
100787374:     	ldr	x8, [x26]
100787378:     	subs	x8, x8, #0x1
10078737c:     	str	x8, [x26]
100787380:     	b.ne	0x1007873a4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1594>
100787384:     	ldr	x8, [x26, #0x8]
100787388:     	ldr	x8, [x8, #0x30]
10078738c:     	mov	x0, x26
100787390:     	mov	x26, x25
100787394:     	mov	x25, x1
100787398:     	blr	x8
10078739c:     	mov	x1, x25
1007873a0:     	mov	x25, x26
1007873a4:     	cbz	x24, 0x1007873d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x15c0>
1007873a8:     	ldr	x8, [x24]
1007873ac:     	subs	x8, x8, #0x1
1007873b0:     	str	x8, [x24]
1007873b4:     	b.ne	0x1007873d0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x15c0>
1007873b8:     	ldr	x8, [x24, #0x8]
1007873bc:     	ldr	x8, [x8, #0x30]
1007873c0:     	mov	x0, x24
1007873c4:     	mov	x24, x1
1007873c8:     	blr	x8
1007873cc:     	mov	x1, x24
1007873d0:     	cbz	x25, 0x10078641c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x60c>
1007873d4:     	ldr	x8, [x25]
1007873d8:     	subs	x8, x8, #0x1
1007873dc:     	str	x8, [x25]
1007873e0:     	b.ne	0x10078641c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x60c>
1007873e4:     	ldr	x8, [x25, #0x8]
1007873e8:     	ldr	x8, [x8, #0x30]
1007873ec:     	mov	x0, x25
1007873f0:     	mov	x24, x1
1007873f4:     	blr	x8
1007873f8:     	mov	x1, x24
1007873fc:     	b	0x10078641c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x60c>
100787400:     	mov	x25, x1
100787404:     	mov	w8, #0x9c               ; =156
100787408:     	str	w8, [x22, #0x28]
10078740c:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
100787410:     	ldr	x2, [x8, #0x8a8]
100787414:     	mov	x0, x21
100787418:     	ldr	x1, [sp, #0x48]
10078741c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100787420:     	cbz	x0, 0x100787460 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1650>
100787424:     	ldr	x8, [x0]
100787428:     	subs	x8, x8, #0x1
10078742c:     	str	x8, [x0]
100787430:     	mov	x1, x25
100787434:     	b.ne	0x100787344 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1534>
100787438:     	ldr	x8, [x0, #0x8]
10078743c:     	ldr	x8, [x8, #0x30]
100787440:     	blr	x8
100787444:     	mov	x1, x25
100787448:     	b	0x100787344 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1534>
10078744c:     	ldr	x0, [x21, #0x140]
100787450:     	str	x28, [x21, #0x140]
100787454:     	ldr	x25, [sp, #0x48]
100787458:     	cbnz	x0, 0x10078750c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x16fc>
10078745c:     	b	0x100787528 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1718>
100787460:     	ldr	q0, [x21, #0x60]
100787464:     	stur	q0, [x29, #-0xe0]
100787468:     	ldr	x8, [x21, #0x70]
10078746c:     	stur	x8, [x29, #-0xd0]
100787470:     	stp	xzr, xzr, [x21, #0x68]
100787474:     	str	xzr, [x21, #0x60]
100787478:     	add	x0, sp, #0xf0
10078747c:     	bl	0x100785c54 <_RELEASE_ERROR_OCCURRED_STATE>
100787480:     	mov	w1, #0x9c               ; =156
100787484:     	b	0x100787354 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1544>
100787488:     	ldr	x0, [x21, #0x140]
10078748c:     	str	x28, [x21, #0x140]
100787490:     	cbz	x0, 0x1007874b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x16a0>
100787494:     	ldr	x8, [x0]
100787498:     	subs	x8, x8, #0x1
10078749c:     	str	x8, [x0]
1007874a0:     	b.ne	0x1007874b0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x16a0>
1007874a4:     	ldr	x8, [x0, #0x8]
1007874a8:     	ldr	x8, [x8, #0x30]
1007874ac:     	blr	x8
1007874b0:     	ldr	x8, [x24]
1007874b4:     	subs	x8, x8, #0x1
1007874b8:     	str	x8, [x24]
1007874bc:     	adrp	x28, 0x102601000 <__MergedGlobals.99+0x290>
1007874c0:     	b.eq	0x100787670 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1860>
1007874c4:     	ldr	x0, [sp, #0x40]
1007874c8:     	ldr	x8, [x0]
1007874cc:     	subs	x8, x8, #0x1
1007874d0:     	str	x8, [x0]
1007874d4:     	b.eq	0x100787694 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1884>
1007874d8:     	ldr	x0, [sp, #0x38]
1007874dc:     	ldr	x8, [x0]
1007874e0:     	subs	x8, x8, #0x1
1007874e4:     	str	x8, [x0]
1007874e8:     	b.eq	0x1007876b4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x18a4>
1007874ec:     	mov	w8, #0x9c               ; =156
1007874f0:     	str	w8, [x22, #0x28]
1007874f4:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007874f8:     	ldr	x2, [x8, #0x8a8]
1007874fc:     	mov	x0, x21
100787500:     	mov	x1, x25
100787504:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100787508:     	cbz	x0, 0x1007876c4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x18b4>
10078750c:     	ldr	x8, [x0]
100787510:     	subs	x8, x8, #0x1
100787514:     	str	x8, [x0]
100787518:     	b.ne	0x100787528 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1718>
10078751c:     	ldr	x8, [x0, #0x8]
100787520:     	ldr	x8, [x8, #0x30]
100787524:     	blr	x8
100787528:     	ldr	x0, [x21, #0x38]
10078752c:     	bl	0x100777f1c <_popFrameStack>
100787530:     	ldr	x8, [x26]
100787534:     	subs	x8, x8, #0x1
100787538:     	str	x8, [x26]
10078753c:     	b.eq	0x1007875f4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x17e4>
100787540:     	ldr	x8, [x24]
100787544:     	subs	x8, x8, #0x1
100787548:     	str	x8, [x24]
10078754c:     	b.eq	0x100787614 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1804>
100787550:     	ldr	x8, [x25]
100787554:     	subs	x8, x8, #0x1
100787558:     	str	x8, [x25]
10078755c:     	b.eq	0x100787634 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1824>
100787560:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100787564:     	ldr	x0, [x0, #0x388]
100787568:     	ldr	x8, [x0]
10078756c:     	add	x8, x8, #0x1
100787570:     	str	x8, [x0]
100787574:     	ldr	x8, [x24]
100787578:     	subs	x8, x8, #0x1
10078757c:     	str	x8, [x24]
100787580:     	b.ne	0x10078759c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x178c>
100787584:     	ldr	x8, [x24, #0x8]
100787588:     	ldr	x8, [x8, #0x30]
10078758c:     	mov	x21, x0
100787590:     	mov	x0, x24
100787594:     	blr	x8
100787598:     	mov	x0, x21
10078759c:     	cbz	x23, 0x1007875c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x17b8>
1007875a0:     	ldr	x8, [x23]
1007875a4:     	subs	x8, x8, #0x1
1007875a8:     	str	x8, [x23]
1007875ac:     	b.ne	0x1007875c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x17b8>
1007875b0:     	ldr	x8, [x23, #0x8]
1007875b4:     	ldr	x8, [x8, #0x30]
1007875b8:     	mov	x21, x0
1007875bc:     	mov	x0, x23
1007875c0:     	blr	x8
1007875c4:     	mov	x0, x21
1007875c8:     	ldr	x8, [x20]
1007875cc:     	subs	x8, x8, #0x1
1007875d0:     	str	x8, [x20]
1007875d4:     	b.ne	0x100786894 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xa84>
1007875d8:     	ldr	x8, [x20, #0x8]
1007875dc:     	ldr	x8, [x8, #0x30]
1007875e0:     	mov	x21, x0
1007875e4:     	mov	x0, x20
1007875e8:     	blr	x8
1007875ec:     	mov	x0, x21
1007875f0:     	b	0x100786894 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xa84>
1007875f4:     	ldr	x8, [x26, #0x8]
1007875f8:     	ldr	x8, [x8, #0x30]
1007875fc:     	mov	x0, x26
100787600:     	blr	x8
100787604:     	ldr	x8, [x24]
100787608:     	subs	x8, x8, #0x1
10078760c:     	str	x8, [x24]
100787610:     	b.ne	0x100787550 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1740>
100787614:     	ldr	x8, [x24, #0x8]
100787618:     	ldr	x8, [x8, #0x30]
10078761c:     	mov	x0, x24
100787620:     	blr	x8
100787624:     	ldr	x8, [x25]
100787628:     	subs	x8, x8, #0x1
10078762c:     	str	x8, [x25]
100787630:     	b.ne	0x100787560 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1750>
100787634:     	ldr	x8, [x25, #0x8]
100787638:     	ldr	x8, [x8, #0x30]
10078763c:     	mov	x0, x25
100787640:     	blr	x8
100787644:     	b	0x100787560 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1750>
100787648:     	ldr	q0, [x21, #0x60]
10078764c:     	stur	q0, [x29, #-0xe0]
100787650:     	ldr	x8, [x21, #0x70]
100787654:     	stur	x8, [x29, #-0xd0]
100787658:     	stp	xzr, xzr, [x21, #0x68]
10078765c:     	str	xzr, [x21, #0x60]
100787660:     	sub	x0, x29, #0x100
100787664:     	bl	0x100785c54 <_RELEASE_ERROR_OCCURRED_STATE>
100787668:     	mov	w27, #0x9d              ; =157
10078766c:     	b	0x100786fa4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1194>
100787670:     	ldr	x8, [x24, #0x8]
100787674:     	ldr	x8, [x8, #0x30]
100787678:     	mov	x0, x24
10078767c:     	blr	x8
100787680:     	ldr	x0, [sp, #0x40]
100787684:     	ldr	x8, [x0]
100787688:     	subs	x8, x8, #0x1
10078768c:     	str	x8, [x0]
100787690:     	b.ne	0x1007874d8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x16c8>
100787694:     	ldr	x8, [x0, #0x8]
100787698:     	ldr	x8, [x8, #0x30]
10078769c:     	blr	x8
1007876a0:     	ldr	x0, [sp, #0x38]
1007876a4:     	ldr	x8, [x0]
1007876a8:     	subs	x8, x8, #0x1
1007876ac:     	str	x8, [x0]
1007876b0:     	b.ne	0x1007874ec <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x16dc>
1007876b4:     	ldr	x8, [x0, #0x8]
1007876b8:     	ldr	x8, [x8, #0x30]
1007876bc:     	blr	x8
1007876c0:     	b	0x1007874ec <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x16dc>
1007876c4:     	ldr	q0, [x21, #0x60]
1007876c8:     	stur	q0, [x29, #-0xe0]
1007876cc:     	ldr	x8, [x21, #0x70]
1007876d0:     	stur	x8, [x29, #-0xd0]
1007876d4:     	stp	xzr, xzr, [x21, #0x68]
1007876d8:     	str	xzr, [x21, #0x60]
1007876dc:     	mov	w1, #0x9c               ; =156
1007876e0:     	mov	x27, x24
1007876e4:     	b	0x10078735c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x154c>
1007876e8:     	mov	w1, #0x9b               ; =155
1007876ec:     	ldur	x8, [x29, #-0xd0]
1007876f0:     	cbnz	x8, 0x10078656c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x75c>
1007876f4:     	b	0x100786624 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x814>
1007876f8:     	ldr	q0, [x21, #0x60]
1007876fc:     	stur	q0, [x29, #-0xe0]
100787700:     	ldr	x8, [x21, #0x70]
100787704:     	stur	x8, [x29, #-0xd0]
100787708:     	stp	xzr, xzr, [x21, #0x68]
10078770c:     	str	xzr, [x21, #0x60]
100787710:     	mov	w1, #0xa0               ; =160
100787714:     	b	0x100787768 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1958>
100787718:     	ldr	x8, [x25, #0x8]
10078771c:     	ldr	x8, [x8, #0x30]
100787720:     	mov	x0, x25
100787724:     	blr	x8
100787728:     	ldr	x8, [x27]
10078772c:     	subs	x8, x8, #0x1
100787730:     	str	x8, [x27]
100787734:     	b.ne	0x100786c24 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xe14>
100787738:     	ldr	x8, [x27, #0x8]
10078773c:     	ldr	x8, [x8, #0x30]
100787740:     	mov	x0, x27
100787744:     	blr	x8
100787748:     	cbnz	x23, 0x100786c28 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xe18>
10078774c:     	ldr	q0, [x21, #0x60]
100787750:     	stur	q0, [x29, #-0xe0]
100787754:     	ldr	x8, [x21, #0x70]
100787758:     	stur	x8, [x29, #-0xd0]
10078775c:     	stp	xzr, xzr, [x21, #0x68]
100787760:     	str	xzr, [x21, #0x60]
100787764:     	mov	w1, #0x9f               ; =159
100787768:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10078776c:     	ldr	x27, [x27, #0xc0]
100787770:     	b	0x100786d90 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf80>
100787774:     	ldr	q0, [x21, #0x60]
100787778:     	stur	q0, [x29, #-0xe0]
10078777c:     	ldr	x8, [x21, #0x70]
100787780:     	stur	x8, [x29, #-0xd0]
100787784:     	stp	xzr, xzr, [x21, #0x68]
100787788:     	str	xzr, [x21, #0x60]
10078778c:     	mov	w27, #0x9d              ; =157
100787790:     	ldr	x25, [sp, #0x38]
100787794:     	b	0x100786fa4 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1194>
100787798:     	ldr	x8, [x0, #0x8]
10078779c:     	ldr	x8, [x8, #0x30]
1007877a0:     	blr	x8
1007877a4:     	ldr	x8, [x24]
1007877a8:     	subs	x8, x8, #0x1
1007877ac:     	str	x8, [x24]
1007877b0:     	b.ne	0x100786cb8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xea8>
1007877b4:     	ldr	x8, [x24, #0x8]
1007877b8:     	ldr	x8, [x8, #0x30]
1007877bc:     	mov	x0, x24
1007877c0:     	blr	x8
1007877c4:     	ldr	x9, [sp, #0x40]
1007877c8:     	ldr	x8, [x9]
1007877cc:     	subs	x8, x8, #0x1
1007877d0:     	str	x8, [x9]
1007877d4:     	b.ne	0x100786ccc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xebc>
1007877d8:     	ldr	x0, [sp, #0x40]
1007877dc:     	ldr	x8, [x0, #0x8]
1007877e0:     	ldr	x8, [x8, #0x30]
1007877e4:     	blr	x8
1007877e8:     	ldr	x9, [sp, #0x38]
1007877ec:     	ldr	x8, [x9]
1007877f0:     	subs	x8, x8, #0x1
1007877f4:     	str	x8, [x9]
1007877f8:     	b.ne	0x100786ce0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xed0>
1007877fc:     	ldr	x0, [sp, #0x38]
100787800:     	ldr	x8, [x0, #0x8]
100787804:     	ldr	x8, [x8, #0x30]
100787808:     	blr	x8
10078780c:     	b	0x100786ce0 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xed0>
100787810:     	ldr	q0, [x21, #0x60]
100787814:     	stur	q0, [x29, #-0xe0]
100787818:     	ldr	x8, [x21, #0x70]
10078781c:     	stur	x8, [x29, #-0xd0]
100787820:     	stp	xzr, xzr, [x21, #0x68]
100787824:     	str	xzr, [x21, #0x60]
100787828:     	mov	w1, #0x9c               ; =156
10078782c:     	mov	x27, x24
100787830:     	adrp	x28, 0x102601000 <__MergedGlobals.99+0x290>
100787834:     	b	0x100787358 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1548>
100787838:     	ldr	x8, [x0, #0x8]
10078783c:     	ldr	x8, [x8, #0x30]
100787840:     	blr	x8
100787844:     	ldr	x8, [x26]
100787848:     	subs	x8, x8, #0x1
10078784c:     	str	x8, [x26]
100787850:     	b.ne	0x100786d1c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf0c>
100787854:     	ldr	x8, [x26, #0x8]
100787858:     	ldr	x8, [x8, #0x30]
10078785c:     	mov	x0, x26
100787860:     	blr	x8
100787864:     	ldr	x8, [x24]
100787868:     	subs	x8, x8, #0x1
10078786c:     	str	x8, [x24]
100787870:     	b.ne	0x100786d2c <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf1c>
100787874:     	ldr	x8, [x24, #0x8]
100787878:     	ldr	x8, [x8, #0x30]
10078787c:     	mov	x0, x24
100787880:     	blr	x8
100787884:     	ldr	x9, [sp, #0x48]
100787888:     	ldr	x8, [x9]
10078788c:     	subs	x8, x8, #0x1
100787890:     	str	x8, [x9]
100787894:     	b.ne	0x100786d40 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf30>
100787898:     	ldr	x0, [sp, #0x48]
10078789c:     	ldr	x8, [x0, #0x8]
1007878a0:     	ldr	x8, [x8, #0x30]
1007878a4:     	blr	x8
1007878a8:     	b	0x100786d40 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf30>
1007878ac:     	mov	w1, #0x9c               ; =156
1007878b0:     	ldur	x8, [x29, #-0xd0]
1007878b4:     	cbnz	x8, 0x1007872c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x14b8>
1007878b8:     	b	0x1007872dc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x14cc>
1007878bc:     	mov	w1, #0x9c               ; =156
1007878c0:     	ldr	w27, [sp, #0x40]
1007878c4:     	ldur	x8, [x29, #-0xd0]
1007878c8:     	cbnz	x8, 0x1007872c8 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x14b8>
1007878cc:     	b	0x1007872dc <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x14cc>
1007878d0:     	adrp	x8, 0x102601000 <__MergedGlobals.99+0x290>
1007878d4:     	ldr	x2, [x8, #0x978]
1007878d8:     	sub	x1, x29, #0xe0
1007878dc:     	mov	x0, x21
1007878e0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007878e4:     	ldr	x8, [x25]
1007878e8:     	subs	x8, x8, #0x1
1007878ec:     	str	x8, [x25]
1007878f0:     	b.ne	0x100786d88 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf78>
1007878f4:     	mov	x0, x25
1007878f8:     	ldr	x8, [x25, #0x8]
1007878fc:     	ldr	x8, [x8, #0x30]
100787900:     	b	0x100786d84 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0xf74>
100787904:     	mov	w27, #0x9d              ; =157
100787908:     	ldur	x8, [x29, #-0xd0]
10078790c:     	cbnz	x8, 0x100786f20 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1110>
100787910:     	b	0x100786f34 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1124>
100787914:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100787918:     	mov	w27, #0x9d              ; =157
10078791c:     	ldr	x25, [sp, #0x38]
100787920:     	ldur	x8, [x29, #-0xd0]
100787924:     	cbnz	x8, 0x100786f20 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1110>
100787928:     	b	0x100786f34 <_impl_backend$services$canvas_mcp_codex_config$$$function__9_reserve_request+0x1124>

