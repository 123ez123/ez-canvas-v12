; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.upload_finalization
; NOT original source code.

0000000100753fcc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload>:
100753fcc:     	sub	sp, sp, #0x140
100753fd0:     	stp	x28, x27, [sp, #0xe0]
100753fd4:     	stp	x26, x25, [sp, #0xf0]
100753fd8:     	stp	x24, x23, [sp, #0x100]
100753fdc:     	stp	x22, x21, [sp, #0x110]
100753fe0:     	stp	x20, x19, [sp, #0x120]
100753fe4:     	stp	x29, x30, [sp, #0x130]
100753fe8:     	add	x29, sp, #0x130
100753fec:     	mov	x21, x0
100753ff0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100753ff4:     	ldr	x8, [x8, #0x10]
100753ff8:     	ldr	x8, [x8]
100753ffc:     	stur	x8, [x29, #-0x60]
100754000:     	ldp	x20, x19, [x2]
100754004:     	stp	xzr, xzr, [sp, #0x90]
100754008:     	str	xzr, [sp, #0xa0]
10075400c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100754010:     	ldr	x22, [x8, #0x780]
100754014:     	cbz	x22, 0x100754054 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x88>
100754018:     	ldr	x8, [x22]
10075401c:     	cmp	x8, #0x2
100754020:     	b.lt	0x100754030 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x64>
100754024:     	sub	x8, x8, #0x1
100754028:     	str	x8, [x22]
10075402c:     	b	0x100754054 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x88>
100754030:     	ldr	x9, [x22, #0x10]
100754034:     	cbz	x9, 0x10075407c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xb0>
100754038:     	subs	x8, x8, #0x1
10075403c:     	str	x8, [x22]
100754040:     	b.ne	0x100754054 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x88>
100754044:     	ldr	x8, [x22, #0x8]
100754048:     	ldr	x8, [x8, #0x30]
10075404c:     	mov	x0, x22
100754050:     	blr	x8
100754054:     	adrp	x23, 0x102600000 <__MergedGlobals.136+0xa38>
100754058:     	add	x23, x23, #0x778
10075405c:     	ldr	x1, [x23]
100754060:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100754064:     	ldr	x2, [x8, #0xa10]
100754068:     	mov	x0, x21
10075406c:     	mov	w3, #0x38               ; =56
100754070:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100754074:     	mov	x22, x0
100754078:     	str	x0, [x23, #0x8]
10075407c:     	ldr	x9, [x21, #0x38]
100754080:     	add	x10, x22, #0x58
100754084:     	ldr	x8, [x9, #0x8]
100754088:     	str	x8, [x22, #0x88]
10075408c:     	str	x10, [x9, #0x8]
100754090:     	cbz	x8, 0x1007540dc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x110>
100754094:     	ldrb	w9, [x8, #0x45]
100754098:     	cmp	w9, #0x1
10075409c:     	b.eq	0x1007540bc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xf0>
1007540a0:     	ldr	x9, [x8, #0x38]
1007540a4:     	ldr	x10, [x8, #0x20]
1007540a8:     	ldrsw	x11, [x10, #0xa8]
1007540ac:     	add	x10, x10, x11, lsl #1
1007540b0:     	add	x10, x10, #0xb8
1007540b4:     	cmp	x9, x10
1007540b8:     	b.lo	0x1007540dc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x110>
1007540bc:     	ldr	x9, [x22, #0x80]
1007540c0:     	cbz	x9, 0x1007540dc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x110>
1007540c4:     	ldr	x8, [x8, #0x28]
1007540c8:     	str	x8, [x9, #0x10]
1007540cc:     	cbz	x8, 0x1007540dc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x110>
1007540d0:     	ldr	x9, [x8]
1007540d4:     	add	x9, x9, #0x1
1007540d8:     	str	x9, [x8]
1007540dc:     	str	wzr, [x22, #0x40]
1007540e0:     	ldr	x8, [x22]
1007540e4:     	add	x8, x8, #0x1
1007540e8:     	str	x8, [x22]
1007540ec:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007540f0:     	add	x27, x27, #0xf78
1007540f4:     	ldr	x2, [x27, #0x160]
1007540f8:     	mov	x0, x21
1007540fc:     	mov	x1, x19
100754100:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100754104:     	cbz	x0, 0x1007541b8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1ec>
100754108:     	mov	x23, x0
10075410c:     	mov	w8, #0x9                ; =9
100754110:     	str	w8, [x22, #0x28]
100754114:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100754118:     	ldr	x2, [x8, #0x7b8]
10075411c:     	mov	x0, x21
100754120:     	mov	x1, x23
100754124:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100754128:     	mov	x24, x0
10075412c:     	ldr	x8, [x23]
100754130:     	subs	x8, x8, #0x1
100754134:     	str	x8, [x23]
100754138:     	b.eq	0x1007541a4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1d8>
10075413c:     	cbz	x24, 0x1007541b8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1ec>
100754140:     	mov	x0, x21
100754144:     	mov	w1, #0x3                ; =3
100754148:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10075414c:     	mov	x23, x0
100754150:     	str	x24, [x0, #0x18]
100754154:     	ldr	x2, [x27, #0x160]
100754158:     	mov	x0, x21
10075415c:     	mov	x1, x19
100754160:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100754164:     	cbz	x0, 0x1007544d4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x508>
100754168:     	mov	x24, x0
10075416c:     	mov	w8, #0x9                ; =9
100754170:     	str	w8, [x22, #0x28]
100754174:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100754178:     	ldr	x2, [x8, #0x7c0]
10075417c:     	mov	x0, x21
100754180:     	mov	x1, x24
100754184:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100754188:     	mov	x25, x0
10075418c:     	ldr	x8, [x24]
100754190:     	subs	x8, x8, #0x1
100754194:     	str	x8, [x24]
100754198:     	b.eq	0x1007541d4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x208>
10075419c:     	cbnz	x25, 0x1007541e8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x21c>
1007541a0:     	b	0x1007544d4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x508>
1007541a4:     	ldr	x8, [x23, #0x8]
1007541a8:     	ldr	x8, [x8, #0x30]
1007541ac:     	mov	x0, x23
1007541b0:     	blr	x8
1007541b4:     	cbnz	x24, 0x100754140 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x174>
1007541b8:     	ldr	q0, [x21, #0x60]
1007541bc:     	str	q0, [sp, #0x90]
1007541c0:     	ldr	x8, [x21, #0x70]
1007541c4:     	str	x8, [sp, #0xa0]
1007541c8:     	stp	xzr, xzr, [x21, #0x68]
1007541cc:     	str	xzr, [x21, #0x60]
1007541d0:     	b	0x100754510 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x544>
1007541d4:     	ldr	x8, [x24, #0x8]
1007541d8:     	ldr	x8, [x8, #0x30]
1007541dc:     	mov	x0, x24
1007541e0:     	blr	x8
1007541e4:     	cbz	x25, 0x1007544d4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x508>
1007541e8:     	str	x25, [x23, #0x20]
1007541ec:     	ldr	x2, [x27, #0x160]
1007541f0:     	mov	x0, x21
1007541f4:     	mov	x1, x19
1007541f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007541fc:     	cbz	x0, 0x1007544d4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x508>
100754200:     	mov	x24, x0
100754204:     	mov	w8, #0x9                ; =9
100754208:     	str	w8, [x22, #0x28]
10075420c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100754210:     	ldr	x2, [x8, #0x7c8]
100754214:     	mov	x0, x21
100754218:     	mov	x1, x24
10075421c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100754220:     	mov	x25, x0
100754224:     	ldr	x8, [x24]
100754228:     	subs	x8, x8, #0x1
10075422c:     	str	x8, [x24]
100754230:     	b.ne	0x100754244 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x278>
100754234:     	ldr	x8, [x24, #0x8]
100754238:     	ldr	x8, [x8, #0x30]
10075423c:     	mov	x0, x24
100754240:     	blr	x8
100754244:     	cbz	x25, 0x1007544d4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x508>
100754248:     	str	x25, [x23, #0x28]
10075424c:     	ldr	x8, [x23, #0x8]
100754250:     	ldr	x8, [x8, #0xd8]
100754254:     	cbz	x8, 0x100754878 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x8ac>
100754258:     	mov	x0, x23
10075425c:     	blr	x8
100754260:     	mov	x26, x0
100754264:     	ldr	x8, [x23]
100754268:     	subs	x8, x8, #0x1
10075426c:     	str	x8, [x23]
100754270:     	b.ne	0x100754284 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x2b8>
100754274:     	ldr	x8, [x23, #0x8]
100754278:     	ldr	x8, [x8, #0x30]
10075427c:     	mov	x0, x23
100754280:     	blr	x8
100754284:     	ldr	x8, [x26, #0x8]
100754288:     	ldr	x8, [x8, #0xe0]
10075428c:     	mov	x0, x26
100754290:     	blr	x8
100754294:     	mov	x25, x0
100754298:     	cbz	x0, 0x100754f1c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xf50>
10075429c:     	ldr	x8, [x26, #0x8]
1007542a0:     	ldr	x8, [x8, #0xe0]
1007542a4:     	mov	x0, x26
1007542a8:     	blr	x8
1007542ac:     	cbz	x0, 0x100754f34 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xf68>
1007542b0:     	mov	x24, x0
1007542b4:     	ldr	x8, [x26, #0x8]
1007542b8:     	ldr	x8, [x8, #0xe0]
1007542bc:     	mov	x0, x26
1007542c0:     	blr	x8
1007542c4:     	cbz	x0, 0x100754f4c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xf80>
1007542c8:     	mov	x23, x0
1007542cc:     	add	x1, sp, #0x90
1007542d0:     	mov	x0, x21
1007542d4:     	mov	x2, x26
1007542d8:     	bl	0x1007553ac <_UNPACK_ITERATOR_CHECK>
1007542dc:     	tbz	w0, #0x0, 0x100754f6c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xfa0>
1007542e0:     	ldr	x8, [x26]
1007542e4:     	subs	x8, x8, #0x1
1007542e8:     	str	x8, [x26]
1007542ec:     	b.eq	0x100754938 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x96c>
1007542f0:     	ldr	x8, [x25]
1007542f4:     	cbz	x8, 0x100754950 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x984>
1007542f8:     	ldr	x8, [x24]
1007542fc:     	cbz	x8, 0x100754968 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x99c>
100754300:     	ldr	x8, [x23]
100754304:     	cbz	x8, 0x100754980 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x9b4>
100754308:     	bl	0x100755538 <_module_var_accessor_backend$services$canvas_collaboration$upload_finalization$require>
10075430c:     	cbz	x0, 0x100754998 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x9cc>
100754310:     	mov	x28, x0
100754314:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100754318:     	ldr	x1, [x1, #0x2c0]
10075431c:     	mov	x0, x25
100754320:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100754324:     	cmn	w0, #0x1
100754328:     	b.eq	0x100754ef4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xf28>
10075432c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100754330:     	ldr	x8, [x8, #0x3a0]
100754334:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100754338:     	ldr	x9, [x9, #0x380]
10075433c:     	cmp	w0, #0x0
100754340:     	csel	x26, x9, x8, eq
100754344:     	mov	x0, x26
100754348:     	bl	0x10075565c <_CHECK_IF_TRUE>
10075434c:     	cmp	w0, #0x1
100754350:     	b.eq	0x1007549b0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x9e4>
100754354:     	cmn	w0, #0x1
100754358:     	b.eq	0x100754ef4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xf28>
10075435c:     	ldr	x8, [x26]
100754360:     	add	x8, x8, #0x1
100754364:     	str	x8, [x26]
100754368:     	mov	w8, #0xa                ; =10
10075436c:     	str	w8, [x22, #0x28]
100754370:     	stur	x26, [x29, #-0x80]
100754374:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100754378:     	add	x8, x8, #0x800
10075437c:     	ldr	q0, [x8]
100754380:     	stur	q0, [x29, #-0x78]
100754384:     	sub	x2, x29, #0x80
100754388:     	mov	x0, x21
10075438c:     	mov	x1, x28
100754390:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100754394:     	ldr	x8, [x26]
100754398:     	subs	x8, x8, #0x1
10075439c:     	str	x8, [x26]
1007543a0:     	b.ne	0x1007543bc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x3f0>
1007543a4:     	ldr	x8, [x26, #0x8]
1007543a8:     	ldr	x8, [x8, #0x30]
1007543ac:     	mov	x27, x0
1007543b0:     	mov	x0, x26
1007543b4:     	blr	x8
1007543b8:     	mov	x0, x27
1007543bc:     	cbz	x0, 0x100754ef4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xf28>
1007543c0:     	ldr	x8, [x0]
1007543c4:     	subs	x8, x8, #0x1
1007543c8:     	str	x8, [x0]
1007543cc:     	b.ne	0x1007543dc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x410>
1007543d0:     	ldr	x8, [x0, #0x8]
1007543d4:     	ldr	x8, [x8, #0x30]
1007543d8:     	blr	x8
1007543dc:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
1007543e0:     	mov	x1, x0
1007543e4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007543e8:     	ldr	x2, [x8, #0x810]
1007543ec:     	mov	x0, x21
1007543f0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007543f4:     	mov	x27, x0
1007543f8:     	cbz	x0, 0x100754a50 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xa84>
1007543fc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100754400:     	ldr	x1, [x8, #0x818]
100754404:     	mov	x0, x25
100754408:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
10075440c:     	cbz	x0, 0x100754b98 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xbcc>
100754410:     	mov	x28, x0
100754414:     	mov	w8, #0xb                ; =11
100754418:     	str	w8, [x22, #0x28]
10075441c:     	stp	x20, x0, [x29, #-0x80]
100754420:     	sub	x2, x29, #0x80
100754424:     	mov	x0, x21
100754428:     	mov	x1, x27
10075442c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100754430:     	mov	x26, x0
100754434:     	ldr	x8, [x27]
100754438:     	subs	x8, x8, #0x1
10075443c:     	str	x8, [x27]
100754440:     	b.eq	0x100754be0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xc14>
100754444:     	ldr	x8, [x28]
100754448:     	subs	x8, x8, #0x1
10075444c:     	str	x8, [x28]
100754450:     	b.eq	0x100754c00 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xc34>
100754454:     	cbz	x26, 0x100754c14 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xc48>
100754458:     	bl	0x100755538 <_module_var_accessor_backend$services$canvas_collaboration$upload_finalization$require>
10075445c:     	cbz	x0, 0x100755338 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x136c>
100754460:     	mov	x28, x0
100754464:     	mov	x0, x21
100754468:     	mov	x1, x26
10075446c:     	bl	0x10256c8b4 <_OS_PATH_FILE_ISFILE>
100754470:     	mov	x27, x0
100754474:     	cbz	x0, 0x100754dd4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xe08>
100754478:     	mov	x0, x27
10075447c:     	bl	0x10075565c <_CHECK_IF_TRUE>
100754480:     	cmp	w0, #0x1
100754484:     	b.eq	0x100754c38 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xc6c>
100754488:     	cmn	w0, #0x1
10075448c:     	b.ne	0x100754cb4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xce8>
100754490:     	ldr	q0, [x21, #0x60]
100754494:     	str	q0, [sp, #0x90]
100754498:     	ldr	x8, [x21, #0x70]
10075449c:     	str	x8, [sp, #0xa0]
1007544a0:     	stp	xzr, xzr, [x21, #0x68]
1007544a4:     	str	xzr, [x21, #0x60]
1007544a8:     	ldr	x8, [x27]
1007544ac:     	subs	x8, x8, #0x1
1007544b0:     	str	x8, [x27]
1007544b4:     	b.ne	0x1007544c8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x4fc>
1007544b8:     	ldr	x8, [x27, #0x8]
1007544bc:     	ldr	x8, [x8, #0x30]
1007544c0:     	mov	x0, x27
1007544c4:     	blr	x8
1007544c8:     	mov	x27, #0x0               ; =0
1007544cc:     	mov	w1, #0xc                ; =12
1007544d0:     	b	0x100754548 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x57c>
1007544d4:     	mov	x8, x21
1007544d8:     	ldr	x11, [x8, #0x60]!
1007544dc:     	ldp	x9, x10, [x21, #0x68]
1007544e0:     	stp	x11, x9, [sp, #0x90]
1007544e4:     	str	x10, [sp, #0xa0]
1007544e8:     	stp	xzr, xzr, [x8, #0x8]
1007544ec:     	str	xzr, [x8]
1007544f0:     	ldr	x8, [x23]
1007544f4:     	subs	x8, x8, #0x1
1007544f8:     	str	x8, [x23]
1007544fc:     	b.ne	0x100754510 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x544>
100754500:     	ldr	x8, [x23, #0x8]
100754504:     	ldr	x8, [x8, #0x30]
100754508:     	mov	x0, x23
10075450c:     	blr	x8
100754510:     	ldr	q0, [sp, #0x90]
100754514:     	str	q0, [sp, #0x70]
100754518:     	ldr	x8, [sp, #0xa0]
10075451c:     	str	x8, [sp, #0x80]
100754520:     	mov	x27, #0x0               ; =0
100754524:     	mov	x26, #0x0               ; =0
100754528:     	mov	x23, #0x0               ; =0
10075452c:     	mov	x24, #0x0               ; =0
100754530:     	mov	x25, #0x0               ; =0
100754534:     	ldr	q0, [sp, #0x70]
100754538:     	str	q0, [sp, #0x90]
10075453c:     	ldr	x8, [sp, #0x80]
100754540:     	str	x8, [sp, #0xa0]
100754544:     	mov	w1, #0x9                ; =9
100754548:     	ldr	x28, [sp, #0xa0]
10075454c:     	cbz	x28, 0x100754580 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x5b4>
100754550:     	ldr	x8, [x28, #0x18]
100754554:     	cmp	x8, x22
100754558:     	b.eq	0x1007545bc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x5f0>
10075455c:     	mov	x0, x22
100754560:     	bl	0x102443930 <_MAKE_TRACEBACK>
100754564:     	str	x28, [x0, #0x10]
100754568:     	ldr	x8, [x28]
10075456c:     	add	x8, x8, #0x1
100754570:     	str	x8, [x28]
100754574:     	ldr	x8, [sp, #0xa0]
100754578:     	cbnz	x8, 0x100754590 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x5c4>
10075457c:     	b	0x1007545b8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x5ec>
100754580:     	mov	x0, x22
100754584:     	bl	0x102443930 <_MAKE_TRACEBACK>
100754588:     	ldr	x8, [sp, #0xa0]
10075458c:     	cbz	x8, 0x1007545b8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x5ec>
100754590:     	ldr	x9, [x8]
100754594:     	subs	x9, x9, #0x1
100754598:     	str	x9, [x8]
10075459c:     	b.ne	0x1007545b8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x5ec>
1007545a0:     	ldr	x9, [x8, #0x8]
1007545a4:     	ldr	x9, [x9, #0x30]
1007545a8:     	mov	x28, x0
1007545ac:     	mov	x0, x8
1007545b0:     	blr	x9
1007545b4:     	mov	x0, x28
1007545b8:     	str	x0, [sp, #0xa0]
1007545bc:     	stp	x26, x27, [sp, #0x28]
1007545c0:     	stp	x24, x23, [sp, #0x18]
1007545c4:     	stp	x19, x25, [sp, #0x8]
1007545c8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007545cc:     	add	x1, x1, #0xbb8
1007545d0:     	str	x20, [sp]
1007545d4:     	mov	x0, x22
1007545d8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007545dc:     	adrp	x28, 0x102600000 <__MergedGlobals.136+0xa38>
1007545e0:     	ldr	x0, [x28, #0x780]
1007545e4:     	cmp	x22, x0
1007545e8:     	b.ne	0x10075460c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x640>
1007545ec:     	ldr	x8, [x0]
1007545f0:     	subs	x8, x8, #0x1
1007545f4:     	str	x8, [x0]
1007545f8:     	b.ne	0x100754608 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x63c>
1007545fc:     	ldr	x8, [x0, #0x8]
100754600:     	ldr	x8, [x8, #0x30]
100754604:     	blr	x8
100754608:     	str	xzr, [x28, #0x780]
10075460c:     	ldr	x8, [x21, #0x38]
100754610:     	ldr	x9, [x8, #0x8]
100754614:     	ldp	x22, x9, [x9, #0x28]
100754618:     	str	x9, [x8, #0x8]
10075461c:     	mov	w8, #-0x1               ; =-1
100754620:     	str	w8, [x22, #0x40]
100754624:     	ldr	x0, [x22, #0x10]
100754628:     	cbz	x0, 0x100754640 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x674>
10075462c:     	str	xzr, [x22, #0x10]
100754630:     	ldr	x8, [x0]
100754634:     	subs	x8, x8, #0x1
100754638:     	str	x8, [x0]
10075463c:     	b.eq	0x100754858 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x88c>
100754640:     	ldr	x8, [x22]
100754644:     	subs	x8, x8, #0x1
100754648:     	str	x8, [x22]
10075464c:     	b.ne	0x100754660 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x694>
100754650:     	ldr	x8, [x22, #0x8]
100754654:     	ldr	x8, [x8, #0x30]
100754658:     	mov	x0, x22
10075465c:     	blr	x8
100754660:     	str	xzr, [x22, #0x88]
100754664:     	ldr	q0, [sp, #0x90]
100754668:     	str	q0, [sp, #0x50]
10075466c:     	ldr	x8, [sp, #0xa0]
100754670:     	str	x8, [sp, #0x60]
100754674:     	stp	xzr, xzr, [sp, #0x90]
100754678:     	str	xzr, [sp, #0xa0]
10075467c:     	cbz	x25, 0x1007546a0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x6d4>
100754680:     	ldr	x8, [x25]
100754684:     	subs	x8, x8, #0x1
100754688:     	str	x8, [x25]
10075468c:     	b.ne	0x1007546a0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x6d4>
100754690:     	ldr	x8, [x25, #0x8]
100754694:     	ldr	x8, [x8, #0x30]
100754698:     	mov	x0, x25
10075469c:     	blr	x8
1007546a0:     	cbz	x24, 0x1007546c4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x6f8>
1007546a4:     	ldr	x8, [x24]
1007546a8:     	subs	x8, x8, #0x1
1007546ac:     	str	x8, [x24]
1007546b0:     	b.ne	0x1007546c4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x6f8>
1007546b4:     	ldr	x8, [x24, #0x8]
1007546b8:     	ldr	x8, [x8, #0x30]
1007546bc:     	mov	x0, x24
1007546c0:     	blr	x8
1007546c4:     	cbz	x23, 0x1007546e8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x71c>
1007546c8:     	ldr	x8, [x23]
1007546cc:     	subs	x8, x8, #0x1
1007546d0:     	str	x8, [x23]
1007546d4:     	b.ne	0x1007546e8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x71c>
1007546d8:     	ldr	x8, [x23, #0x8]
1007546dc:     	ldr	x8, [x8, #0x30]
1007546e0:     	mov	x0, x23
1007546e4:     	blr	x8
1007546e8:     	cbz	x26, 0x10075470c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x740>
1007546ec:     	ldr	x8, [x26]
1007546f0:     	subs	x8, x8, #0x1
1007546f4:     	str	x8, [x26]
1007546f8:     	b.ne	0x10075470c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x740>
1007546fc:     	ldr	x8, [x26, #0x8]
100754700:     	ldr	x8, [x8, #0x30]
100754704:     	mov	x0, x26
100754708:     	blr	x8
10075470c:     	cbz	x27, 0x100754730 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x764>
100754710:     	ldr	x8, [x27]
100754714:     	subs	x8, x8, #0x1
100754718:     	str	x8, [x27]
10075471c:     	b.ne	0x100754730 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x764>
100754720:     	ldr	x8, [x27, #0x8]
100754724:     	ldr	x8, [x8, #0x30]
100754728:     	mov	x0, x27
10075472c:     	blr	x8
100754730:     	ldr	q0, [sp, #0x50]
100754734:     	str	q0, [sp, #0x90]
100754738:     	ldr	x8, [sp, #0x60]
10075473c:     	str	x8, [sp, #0xa0]
100754740:     	ldr	x8, [x20]
100754744:     	subs	x8, x8, #0x1
100754748:     	str	x8, [x20]
10075474c:     	b.eq	0x100754824 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x858>
100754750:     	ldr	x8, [x19]
100754754:     	subs	x8, x8, #0x1
100754758:     	str	x8, [x19]
10075475c:     	b.eq	0x100754844 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x878>
100754760:     	ldr	x8, [sp, #0xa0]
100754764:     	ldp	x0, x20, [x21, #0x60]
100754768:     	ldr	x19, [x21, #0x70]
10075476c:     	ldr	q0, [sp, #0x90]
100754770:     	str	q0, [x21, #0x60]
100754774:     	str	x8, [x21, #0x70]
100754778:     	cbz	x0, 0x100754798 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x7cc>
10075477c:     	ldr	x8, [x0]
100754780:     	subs	x8, x8, #0x1
100754784:     	str	x8, [x0]
100754788:     	b.ne	0x100754798 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x7cc>
10075478c:     	ldr	x8, [x0, #0x8]
100754790:     	ldr	x8, [x8, #0x30]
100754794:     	blr	x8
100754798:     	cbz	x20, 0x1007547bc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x7f0>
10075479c:     	ldr	x8, [x20]
1007547a0:     	subs	x8, x8, #0x1
1007547a4:     	str	x8, [x20]
1007547a8:     	b.ne	0x1007547bc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x7f0>
1007547ac:     	ldr	x8, [x20, #0x8]
1007547b0:     	ldr	x8, [x8, #0x30]
1007547b4:     	mov	x0, x20
1007547b8:     	blr	x8
1007547bc:     	mov	x0, #0x0                ; =0
1007547c0:     	cbz	x19, 0x1007547ec <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x820>
1007547c4:     	ldr	x8, [x19]
1007547c8:     	subs	x8, x8, #0x1
1007547cc:     	str	x8, [x19]
1007547d0:     	b.ne	0x1007547ec <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x820>
1007547d4:     	ldr	x8, [x19, #0x8]
1007547d8:     	ldr	x8, [x8, #0x30]
1007547dc:     	mov	x20, x0
1007547e0:     	mov	x0, x19
1007547e4:     	blr	x8
1007547e8:     	mov	x0, x20
1007547ec:     	ldur	x8, [x29, #-0x60]
1007547f0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007547f4:     	ldr	x9, [x9, #0x10]
1007547f8:     	ldr	x9, [x9]
1007547fc:     	cmp	x9, x8
100754800:     	b.ne	0x100755334 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1368>
100754804:     	ldp	x29, x30, [sp, #0x130]
100754808:     	ldp	x20, x19, [sp, #0x120]
10075480c:     	ldp	x22, x21, [sp, #0x110]
100754810:     	ldp	x24, x23, [sp, #0x100]
100754814:     	ldp	x26, x25, [sp, #0xf0]
100754818:     	ldp	x28, x27, [sp, #0xe0]
10075481c:     	add	sp, sp, #0x140
100754820:     	ret
100754824:     	ldr	x8, [x20, #0x8]
100754828:     	ldr	x8, [x8, #0x30]
10075482c:     	mov	x0, x20
100754830:     	blr	x8
100754834:     	ldr	x8, [x19]
100754838:     	subs	x8, x8, #0x1
10075483c:     	str	x8, [x19]
100754840:     	b.ne	0x100754760 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x794>
100754844:     	ldr	x8, [x19, #0x8]
100754848:     	ldr	x8, [x8, #0x30]
10075484c:     	mov	x0, x19
100754850:     	blr	x8
100754854:     	b	0x100754760 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x794>
100754858:     	ldr	x8, [x0, #0x8]
10075485c:     	ldr	x8, [x8, #0x30]
100754860:     	blr	x8
100754864:     	ldr	x8, [x22]
100754868:     	subs	x8, x8, #0x1
10075486c:     	str	x8, [x22]
100754870:     	b.ne	0x100754660 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x694>
100754874:     	b	0x100754650 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x684>
100754878:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075487c:     	ldr	x24, [x24, #0x288]
100754880:     	ldr	x8, [x24, #0xa8]
100754884:     	lsr	x9, x8, #10
100754888:     	and	x9, x9, #0x10
10075488c:     	and	x8, x8, #0x10
100754890:     	add	x25, x9, x8
100754894:     	ldr	x8, [x24, #0x20]
100754898:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
10075489c:     	add	x9, x9, #0x308
1007548a0:     	ldr	x9, [x9]
1007548a4:     	add	x1, x25, x8
1007548a8:     	mov	x0, #0x0                ; =0
1007548ac:     	blr	x9
1007548b0:     	add	x26, x0, x25
1007548b4:     	stp	xzr, xzr, [x0]
1007548b8:     	mov	x0, x26
1007548bc:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1007548c0:     	str	x24, [x26, #0x8]
1007548c4:     	ldrb	w8, [x24, #0xa9]
1007548c8:     	tbz	w8, #0x1, 0x1007548d8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x90c>
1007548cc:     	ldr	x8, [x24]
1007548d0:     	add	x8, x8, #0x1
1007548d4:     	str	x8, [x24]
1007548d8:     	mov	w8, #0x1                ; =1
1007548dc:     	str	x8, [x26]
1007548e0:     	str	xzr, [x26, #0x10]
1007548e4:     	ldr	x8, [x23]
1007548e8:     	add	x8, x8, #0x1
1007548ec:     	str	x8, [x23]
1007548f0:     	str	x23, [x26, #0x18]
1007548f4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007548f8:     	ldr	x9, [x9, #0x358]
1007548fc:     	sub	x10, x26, #0x10
100754900:     	ldr	x9, [x9, #0x270]
100754904:     	ldr	x9, [x9, #0x10]
100754908:     	ldr	x9, [x9, #0x2e8]
10075490c:     	ldr	x11, [x9, #0x8]
100754910:     	str	x10, [x11]
100754914:     	ldur	x12, [x26, #-0x8]
100754918:     	and	x12, x12, #0x3
10075491c:     	orr	x11, x12, x11
100754920:     	stp	x9, x11, [x26, #-0x10]
100754924:     	str	x10, [x9, #0x8]
100754928:     	subs	x8, x8, #0x1
10075492c:     	str	x8, [x23]
100754930:     	b.ne	0x100754284 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x2b8>
100754934:     	b	0x100754274 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x2a8>
100754938:     	ldr	x8, [x26, #0x8]
10075493c:     	ldr	x8, [x8, #0x30]
100754940:     	mov	x0, x26
100754944:     	blr	x8
100754948:     	ldr	x8, [x25]
10075494c:     	cbnz	x8, 0x1007542f8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x32c>
100754950:     	ldr	x8, [x25, #0x8]
100754954:     	ldr	x8, [x8, #0x30]
100754958:     	mov	x0, x25
10075495c:     	blr	x8
100754960:     	ldr	x8, [x24]
100754964:     	cbnz	x8, 0x100754300 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x334>
100754968:     	ldr	x8, [x24, #0x8]
10075496c:     	ldr	x8, [x8, #0x30]
100754970:     	mov	x0, x24
100754974:     	blr	x8
100754978:     	ldr	x8, [x23]
10075497c:     	cbnz	x8, 0x100754308 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x33c>
100754980:     	ldr	x8, [x23, #0x8]
100754984:     	ldr	x8, [x8, #0x30]
100754988:     	mov	x0, x23
10075498c:     	blr	x8
100754990:     	bl	0x100755538 <_module_var_accessor_backend$services$canvas_collaboration$upload_finalization$require>
100754994:     	cbnz	x0, 0x100754310 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x344>
100754998:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075499c:     	ldr	x2, [x8, #0x7d0]
1007549a0:     	add	x1, sp, #0x90
1007549a4:     	mov	x0, x21
1007549a8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007549ac:     	b	0x100754a3c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xa70>
1007549b0:     	bl	0x10075571c <_module_var_accessor_backend$services$canvas_collaboration$upload_finalization$re>
1007549b4:     	cbz	x0, 0x100755328 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x135c>
1007549b8:     	mov	x1, x0
1007549bc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007549c0:     	add	x8, x8, #0x7e0
1007549c4:     	ldr	x9, [x8, #0x8]
1007549c8:     	mov	w10, #0xa               ; =10
1007549cc:     	str	w10, [x22, #0x28]
1007549d0:     	stp	x9, x25, [x29, #-0x80]
1007549d4:     	ldr	x2, [x8]
1007549d8:     	sub	x3, x29, #0x80
1007549dc:     	mov	x0, x21
1007549e0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1007549e4:     	mov	x26, x0
1007549e8:     	cbz	x0, 0x100754a48 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xa7c>
1007549ec:     	mov	x0, x26
1007549f0:     	bl	0x10075565c <_CHECK_IF_TRUE>
1007549f4:     	cmp	w0, #0x1
1007549f8:     	b.eq	0x100754a58 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xa8c>
1007549fc:     	cmn	w0, #0x1
100754a00:     	b.ne	0x100754368 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x39c>
100754a04:     	ldr	q0, [x21, #0x60]
100754a08:     	str	q0, [sp, #0x90]
100754a0c:     	ldr	x8, [x21, #0x70]
100754a10:     	str	x8, [sp, #0xa0]
100754a14:     	stp	xzr, xzr, [x21, #0x68]
100754a18:     	str	xzr, [x21, #0x60]
100754a1c:     	ldr	x8, [x26]
100754a20:     	subs	x8, x8, #0x1
100754a24:     	str	x8, [x26]
100754a28:     	b.ne	0x100754a3c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xa70>
100754a2c:     	ldr	x8, [x26, #0x8]
100754a30:     	ldr	x8, [x8, #0x30]
100754a34:     	mov	x0, x26
100754a38:     	blr	x8
100754a3c:     	mov	x27, #0x0               ; =0
100754a40:     	mov	x26, #0x0               ; =0
100754a44:     	b	0x100754f14 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xf48>
100754a48:     	mov	x27, #0x0               ; =0
100754a4c:     	b	0x100754efc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xf30>
100754a50:     	mov	x26, #0x0               ; =0
100754a54:     	b	0x100754c18 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xc4c>
100754a58:     	ldr	x8, [x26]
100754a5c:     	subs	x8, x8, #0x1
100754a60:     	str	x8, [x26]
100754a64:     	b.ne	0x100754a78 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xaac>
100754a68:     	ldr	x8, [x26, #0x8]
100754a6c:     	ldr	x8, [x8, #0x30]
100754a70:     	mov	x0, x26
100754a74:     	blr	x8
100754a78:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100754a7c:     	ldr	x1, [x1, #0x238]
100754a80:     	mov	x0, x24
100754a84:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100754a88:     	cmn	w0, #0x1
100754a8c:     	b.eq	0x100754ef4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xf28>
100754a90:     	cmp	w0, #0x0
100754a94:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100754a98:     	ldr	x8, [x8, #0x3a0]
100754a9c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100754aa0:     	ldr	x9, [x9, #0x380]
100754aa4:     	csel	x26, x9, x8, eq
100754aa8:     	mov	x0, x26
100754aac:     	bl	0x10075565c <_CHECK_IF_TRUE>
100754ab0:     	cmp	w0, #0x1
100754ab4:     	b.ne	0x100754354 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x388>
100754ab8:     	ldr	x8, [x24]
100754abc:     	add	x8, x8, #0x1
100754ac0:     	str	x8, [x24]
100754ac4:     	ldr	x0, [x27, #0x10]
100754ac8:     	mov	x1, x24
100754acc:     	bl	0x102436814 <_RICH_COMPARE_LT_OBJECT_LONG_OBJECT>
100754ad0:     	mov	x27, x0
100754ad4:     	cbz	x0, 0x100754b08 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xb3c>
100754ad8:     	mov	x0, x27
100754adc:     	bl	0x10075565c <_CHECK_IF_TRUE>
100754ae0:     	cbz	w0, 0x100754e14 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xe48>
100754ae4:     	cmn	w0, #0x1
100754ae8:     	b.eq	0x100754b08 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xb3c>
100754aec:     	bl	0x100755840 <_module_var_accessor_backend$services$canvas_collaboration$upload_finalization$MAX_ASSET_BYTES>
100754af0:     	cbz	x0, 0x10075536c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x13a0>
100754af4:     	mov	x1, x0
100754af8:     	mov	x0, x24
100754afc:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
100754b00:     	mov	x26, x0
100754b04:     	cbnz	x0, 0x100754e24 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xe58>
100754b08:     	ldr	q0, [x21, #0x60]
100754b0c:     	str	q0, [sp, #0x90]
100754b10:     	ldr	x8, [x21, #0x70]
100754b14:     	str	x8, [sp, #0xa0]
100754b18:     	stp	xzr, xzr, [x21, #0x68]
100754b1c:     	str	xzr, [x21, #0x60]
100754b20:     	ldr	q0, [sp, #0x90]
100754b24:     	stur	q0, [x29, #-0x80]
100754b28:     	ldr	x8, [sp, #0xa0]
100754b2c:     	stur	x8, [x29, #-0x70]
100754b30:     	stp	xzr, xzr, [sp, #0x98]
100754b34:     	str	xzr, [sp, #0x90]
100754b38:     	ldr	x8, [x24]
100754b3c:     	subs	x8, x8, #0x1
100754b40:     	str	x8, [x24]
100754b44:     	b.ne	0x100754b58 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xb8c>
100754b48:     	ldr	x8, [x24, #0x8]
100754b4c:     	ldr	x8, [x8, #0x30]
100754b50:     	mov	x0, x24
100754b54:     	blr	x8
100754b58:     	cbz	x27, 0x100754b7c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xbb0>
100754b5c:     	ldr	x8, [x27]
100754b60:     	subs	x8, x8, #0x1
100754b64:     	str	x8, [x27]
100754b68:     	b.ne	0x100754b7c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xbb0>
100754b6c:     	ldr	x8, [x27, #0x8]
100754b70:     	ldr	x8, [x8, #0x30]
100754b74:     	mov	x0, x27
100754b78:     	blr	x8
100754b7c:     	mov	x27, #0x0               ; =0
100754b80:     	mov	x26, #0x0               ; =0
100754b84:     	ldur	q0, [x29, #-0x80]
100754b88:     	str	q0, [sp, #0x90]
100754b8c:     	ldur	x8, [x29, #-0x70]
100754b90:     	str	x8, [sp, #0xa0]
100754b94:     	b	0x100754f14 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xf48>
100754b98:     	ldr	q0, [x21, #0x60]
100754b9c:     	str	q0, [sp, #0x90]
100754ba0:     	ldr	x8, [x21, #0x70]
100754ba4:     	str	x8, [sp, #0xa0]
100754ba8:     	stp	xzr, xzr, [x21, #0x68]
100754bac:     	str	xzr, [x21, #0x60]
100754bb0:     	ldr	x8, [x27]
100754bb4:     	subs	x8, x8, #0x1
100754bb8:     	str	x8, [x27]
100754bbc:     	b.ne	0x100754bd0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xc04>
100754bc0:     	ldr	x8, [x27, #0x8]
100754bc4:     	ldr	x8, [x8, #0x30]
100754bc8:     	mov	x0, x27
100754bcc:     	blr	x8
100754bd0:     	mov	x27, #0x0               ; =0
100754bd4:     	mov	x26, #0x0               ; =0
100754bd8:     	mov	w1, #0xb                ; =11
100754bdc:     	b	0x100754548 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x57c>
100754be0:     	ldr	x8, [x27, #0x8]
100754be4:     	ldr	x8, [x8, #0x30]
100754be8:     	mov	x0, x27
100754bec:     	blr	x8
100754bf0:     	ldr	x8, [x28]
100754bf4:     	subs	x8, x8, #0x1
100754bf8:     	str	x8, [x28]
100754bfc:     	b.ne	0x100754454 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x488>
100754c00:     	ldr	x8, [x28, #0x8]
100754c04:     	ldr	x8, [x8, #0x30]
100754c08:     	mov	x0, x28
100754c0c:     	blr	x8
100754c10:     	cbnz	x26, 0x100754458 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x48c>
100754c14:     	mov	x27, #0x0               ; =0
100754c18:     	ldr	q0, [x21, #0x60]
100754c1c:     	str	q0, [sp, #0x90]
100754c20:     	ldr	x8, [x21, #0x70]
100754c24:     	str	x8, [sp, #0xa0]
100754c28:     	stp	xzr, xzr, [x21, #0x68]
100754c2c:     	str	xzr, [x21, #0x60]
100754c30:     	mov	w1, #0xb                ; =11
100754c34:     	b	0x100754548 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x57c>
100754c38:     	ldr	x8, [x27]
100754c3c:     	subs	x8, x8, #0x1
100754c40:     	str	x8, [x27]
100754c44:     	b.ne	0x100754c58 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xc8c>
100754c48:     	ldr	x8, [x27, #0x8]
100754c4c:     	ldr	x8, [x8, #0x30]
100754c50:     	mov	x0, x27
100754c54:     	blr	x8
100754c58:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100754c5c:     	mov	x1, x0
100754c60:     	mov	w8, #0xc                ; =12
100754c64:     	str	w8, [x22, #0x28]
100754c68:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100754c6c:     	ldr	x2, [x8, #0x820]
100754c70:     	mov	x0, x21
100754c74:     	mov	x3, x26
100754c78:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100754c7c:     	cbz	x0, 0x100754dd0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xe04>
100754c80:     	str	x0, [sp, #0x48]
100754c84:     	mov	x1, x24
100754c88:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
100754c8c:     	mov	x27, x0
100754c90:     	ldr	x0, [sp, #0x48]
100754c94:     	ldr	x8, [x0]
100754c98:     	subs	x8, x8, #0x1
100754c9c:     	str	x8, [x0]
100754ca0:     	b.ne	0x100754cb0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xce4>
100754ca4:     	ldr	x8, [x0, #0x8]
100754ca8:     	ldr	x8, [x8, #0x30]
100754cac:     	blr	x8
100754cb0:     	cbz	x27, 0x100754dd4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xe08>
100754cb4:     	adrp	x9, 0x102600000 <__MergedGlobals.136+0xa38>
100754cb8:     	add	x9, x9, #0x800
100754cbc:     	ldr	x8, [x9]
100754cc0:     	ldr	x9, [x9, #0x28]
100754cc4:     	mov	w10, #0xc               ; =12
100754cc8:     	str	w10, [x22, #0x28]
100754ccc:     	stp	x27, x8, [x29, #-0x80]
100754cd0:     	stur	x9, [x29, #-0x70]
100754cd4:     	sub	x2, x29, #0x80
100754cd8:     	mov	x0, x21
100754cdc:     	mov	x1, x28
100754ce0:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100754ce4:     	ldr	x8, [x27]
100754ce8:     	subs	x8, x8, #0x1
100754cec:     	str	x8, [x27]
100754cf0:     	b.ne	0x100754d0c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xd40>
100754cf4:     	ldr	x8, [x27, #0x8]
100754cf8:     	ldr	x8, [x8, #0x30]
100754cfc:     	mov	x28, x0
100754d00:     	mov	x0, x27
100754d04:     	blr	x8
100754d08:     	mov	x0, x28
100754d0c:     	cbz	x0, 0x100754dd0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xe04>
100754d10:     	ldr	x8, [x0]
100754d14:     	subs	x8, x8, #0x1
100754d18:     	str	x8, [x0]
100754d1c:     	b.ne	0x100754d2c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xd60>
100754d20:     	ldr	x8, [x0, #0x8]
100754d24:     	ldr	x8, [x8, #0x30]
100754d28:     	blr	x8
100754d2c:     	mov	x0, x21
100754d30:     	mov	x1, x26
100754d34:     	mov	x2, #0x0                ; =0
100754d38:     	mov	x3, #0x0                ; =0
100754d3c:     	bl	0x102410218 <_OS_STAT>
100754d40:     	mov	x27, x0
100754d44:     	cbz	x0, 0x100754df4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xe28>
100754d48:     	bl	0x100755a88 <_module_var_accessor_backend$services$canvas_collaboration$upload_finalization$file_hash>
100754d4c:     	cbz	x0, 0x100755350 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1384>
100754d50:     	mov	x1, x0
100754d54:     	mov	w8, #0xe                ; =14
100754d58:     	str	w8, [x22, #0x28]
100754d5c:     	mov	x0, x21
100754d60:     	mov	x2, x26
100754d64:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100754d68:     	cbz	x0, 0x100754db0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xde4>
100754d6c:     	mov	x28, x0
100754d70:     	mov	x1, x25
100754d74:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
100754d78:     	str	w0, [sp, #0x48]
100754d7c:     	ldr	x8, [x28]
100754d80:     	subs	x8, x8, #0x1
100754d84:     	str	x8, [x28]
100754d88:     	b.ne	0x100754d9c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xdd0>
100754d8c:     	ldr	x8, [x28, #0x8]
100754d90:     	ldr	x8, [x8, #0x30]
100754d94:     	mov	x0, x28
100754d98:     	blr	x8
100754d9c:     	ldr	w8, [sp, #0x48]
100754da0:     	cmp	w8, #0x1
100754da4:     	b.eq	0x10075502c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1060>
100754da8:     	cmn	w8, #0x1
100754dac:     	b.ne	0x1007550fc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1130>
100754db0:     	ldr	q0, [x21, #0x60]
100754db4:     	str	q0, [sp, #0x90]
100754db8:     	ldr	x8, [x21, #0x70]
100754dbc:     	str	x8, [sp, #0xa0]
100754dc0:     	stp	xzr, xzr, [x21, #0x68]
100754dc4:     	str	xzr, [x21, #0x60]
100754dc8:     	mov	w1, #0xe                ; =14
100754dcc:     	b	0x100754548 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x57c>
100754dd0:     	mov	x27, #0x0               ; =0
100754dd4:     	ldr	q0, [x21, #0x60]
100754dd8:     	str	q0, [sp, #0x90]
100754ddc:     	ldr	x8, [x21, #0x70]
100754de0:     	str	x8, [sp, #0xa0]
100754de4:     	stp	xzr, xzr, [x21, #0x68]
100754de8:     	str	xzr, [x21, #0x60]
100754dec:     	mov	w1, #0xc                ; =12
100754df0:     	b	0x100754548 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x57c>
100754df4:     	ldr	q0, [x21, #0x60]
100754df8:     	str	q0, [sp, #0x90]
100754dfc:     	ldr	x8, [x21, #0x70]
100754e00:     	str	x8, [sp, #0xa0]
100754e04:     	stp	xzr, xzr, [x21, #0x68]
100754e08:     	str	xzr, [x21, #0x60]
100754e0c:     	mov	w1, #0xd                ; =13
100754e10:     	b	0x100754548 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x57c>
100754e14:     	ldr	x8, [x27]
100754e18:     	add	x8, x8, #0x1
100754e1c:     	str	x8, [x27]
100754e20:     	mov	x26, x27
100754e24:     	ldr	x8, [x24]
100754e28:     	subs	x8, x8, #0x1
100754e2c:     	str	x8, [x24]
100754e30:     	b.eq	0x100754e58 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xe8c>
100754e34:     	ldr	x8, [x27]
100754e38:     	subs	x8, x8, #0x1
100754e3c:     	str	x8, [x27]
100754e40:     	b.eq	0x100754e78 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xeac>
100754e44:     	mov	x0, x26
100754e48:     	bl	0x10075565c <_CHECK_IF_TRUE>
100754e4c:     	cmn	w0, #0x1
100754e50:     	b.ne	0x100754e98 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xecc>
100754e54:     	b	0x100754a04 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xa38>
100754e58:     	ldr	x8, [x24, #0x8]
100754e5c:     	ldr	x8, [x8, #0x30]
100754e60:     	mov	x0, x24
100754e64:     	blr	x8
100754e68:     	ldr	x8, [x27]
100754e6c:     	subs	x8, x8, #0x1
100754e70:     	str	x8, [x27]
100754e74:     	b.ne	0x100754e44 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xe78>
100754e78:     	ldr	x8, [x27, #0x8]
100754e7c:     	ldr	x8, [x8, #0x30]
100754e80:     	mov	x0, x27
100754e84:     	blr	x8
100754e88:     	mov	x0, x26
100754e8c:     	bl	0x10075565c <_CHECK_IF_TRUE>
100754e90:     	cmn	w0, #0x1
100754e94:     	b.eq	0x100754a04 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xa38>
100754e98:     	cmp	w0, #0x1
100754e9c:     	b.ne	0x100754368 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x39c>
100754ea0:     	ldr	x8, [x26]
100754ea4:     	subs	x8, x8, #0x1
100754ea8:     	str	x8, [x26]
100754eac:     	b.ne	0x100754ec0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xef4>
100754eb0:     	ldr	x8, [x26, #0x8]
100754eb4:     	ldr	x8, [x8, #0x30]
100754eb8:     	mov	x0, x26
100754ebc:     	blr	x8
100754ec0:     	bl	0x100755964 <_module_var_accessor_backend$services$canvas_collaboration$upload_finalization$MIMES>
100754ec4:     	cbz	x0, 0x100755384 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x13b8>
100754ec8:     	mov	x1, x23
100754ecc:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100754ed0:     	cmn	w0, #0x1
100754ed4:     	b.eq	0x100754ef4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xf28>
100754ed8:     	cmp	w0, #0x1
100754edc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100754ee0:     	ldr	x8, [x8, #0x3a0]
100754ee4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100754ee8:     	ldr	x9, [x9, #0x380]
100754eec:     	csel	x26, x8, x9, eq
100754ef0:     	b	0x10075435c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x390>
100754ef4:     	mov	x27, #0x0               ; =0
100754ef8:     	mov	x26, #0x0               ; =0
100754efc:     	ldr	q0, [x21, #0x60]
100754f00:     	str	q0, [sp, #0x90]
100754f04:     	ldr	x8, [x21, #0x70]
100754f08:     	str	x8, [sp, #0xa0]
100754f0c:     	stp	xzr, xzr, [x21, #0x68]
100754f10:     	str	xzr, [x21, #0x60]
100754f14:     	mov	w1, #0xa                ; =10
100754f18:     	b	0x100754548 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x57c>
100754f1c:     	add	x1, sp, #0x90
100754f20:     	add	x2, sp, #0x70
100754f24:     	sub	x3, x29, #0x80
100754f28:     	mov	x0, x21
100754f2c:     	bl	0x10249a458 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload.cold.3>
100754f30:     	b	0x100754f64 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xf98>
100754f34:     	add	x1, sp, #0x90
100754f38:     	add	x2, sp, #0x70
100754f3c:     	sub	x3, x29, #0x80
100754f40:     	mov	x0, x21
100754f44:     	bl	0x10249a3ec <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload.cold.2>
100754f48:     	b	0x100754f64 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xf98>
100754f4c:     	add	x1, sp, #0x90
100754f50:     	add	x3, sp, #0x70
100754f54:     	sub	x4, x29, #0x80
100754f58:     	mov	x0, x21
100754f5c:     	mov	x2, x24
100754f60:     	bl	0x10249a370 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload.cold.1>
100754f64:     	ldr	x23, [sp, #0x70]
100754f68:     	ldur	x24, [x29, #-0x80]
100754f6c:     	ldr	q0, [sp, #0x90]
100754f70:     	stur	q0, [x29, #-0x80]
100754f74:     	ldr	x8, [sp, #0xa0]
100754f78:     	stur	x8, [x29, #-0x70]
100754f7c:     	stp	xzr, xzr, [sp, #0x98]
100754f80:     	str	xzr, [sp, #0x90]
100754f84:     	ldr	x8, [x26]
100754f88:     	subs	x8, x8, #0x1
100754f8c:     	str	x8, [x26]
100754f90:     	b.ne	0x100754fa4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xfd8>
100754f94:     	ldr	x8, [x26, #0x8]
100754f98:     	ldr	x8, [x8, #0x30]
100754f9c:     	mov	x0, x26
100754fa0:     	blr	x8
100754fa4:     	ldur	q0, [x29, #-0x80]
100754fa8:     	str	q0, [sp, #0x70]
100754fac:     	ldur	x8, [x29, #-0x70]
100754fb0:     	str	x8, [sp, #0x80]
100754fb4:     	stp	xzr, xzr, [sp, #0x98]
100754fb8:     	str	xzr, [sp, #0x90]
100754fbc:     	cbz	x25, 0x100754fe0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1014>
100754fc0:     	ldr	x8, [x25]
100754fc4:     	subs	x8, x8, #0x1
100754fc8:     	str	x8, [x25]
100754fcc:     	b.ne	0x100754fe0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1014>
100754fd0:     	ldr	x8, [x25, #0x8]
100754fd4:     	ldr	x8, [x8, #0x30]
100754fd8:     	mov	x0, x25
100754fdc:     	blr	x8
100754fe0:     	cbz	x24, 0x100755004 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1038>
100754fe4:     	ldr	x8, [x24]
100754fe8:     	subs	x8, x8, #0x1
100754fec:     	str	x8, [x24]
100754ff0:     	b.ne	0x100755004 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1038>
100754ff4:     	ldr	x8, [x24, #0x8]
100754ff8:     	ldr	x8, [x8, #0x30]
100754ffc:     	mov	x0, x24
100755000:     	blr	x8
100755004:     	cbz	x23, 0x100754520 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x554>
100755008:     	ldr	x8, [x23]
10075500c:     	subs	x8, x8, #0x1
100755010:     	str	x8, [x23]
100755014:     	b.ne	0x100754520 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x554>
100755018:     	ldr	x8, [x23, #0x8]
10075501c:     	ldr	x8, [x8, #0x30]
100755020:     	mov	x0, x23
100755024:     	blr	x8
100755028:     	b	0x100754520 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x554>
10075502c:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100755030:     	mov	x1, x0
100755034:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100755038:     	ldr	x2, [x8, #0x838]
10075503c:     	mov	x0, x21
100755040:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100755044:     	str	x0, [sp, #0x48]
100755048:     	cbz	x0, 0x100755220 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1254>
10075504c:     	mov	w8, #0xf                ; =15
100755050:     	str	w8, [x22, #0x28]
100755054:     	mov	x0, x21
100755058:     	ldr	x28, [sp, #0x48]
10075505c:     	mov	x1, x28
100755060:     	mov	x2, x26
100755064:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100755068:     	str	x0, [sp, #0x40]
10075506c:     	ldr	x8, [x28]
100755070:     	subs	x8, x8, #0x1
100755074:     	str	x8, [x28]
100755078:     	b.ne	0x10075508c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x10c0>
10075507c:     	ldr	x0, [sp, #0x48]
100755080:     	ldr	x8, [x0, #0x8]
100755084:     	ldr	x8, [x8, #0x30]
100755088:     	blr	x8
10075508c:     	ldr	x8, [sp, #0x40]
100755090:     	cbz	x8, 0x100755220 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1254>
100755094:     	ldr	x9, [sp, #0x40]
100755098:     	ldr	x8, [x9]
10075509c:     	subs	x8, x8, #0x1
1007550a0:     	str	x8, [x9]
1007550a4:     	b.ne	0x1007550b8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x10ec>
1007550a8:     	ldr	x0, [sp, #0x40]
1007550ac:     	ldr	x8, [x0, #0x8]
1007550b0:     	ldr	x8, [x8, #0x30]
1007550b4:     	blr	x8
1007550b8:     	bl	0x100755538 <_module_var_accessor_backend$services$canvas_collaboration$upload_finalization$require>
1007550bc:     	cbz	x0, 0x100755390 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x13c4>
1007550c0:     	mov	x1, x0
1007550c4:     	mov	w8, #0x10               ; =16
1007550c8:     	str	w8, [x22, #0x28]
1007550cc:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007550d0:     	ldr	x2, [x8, #0x840]
1007550d4:     	mov	x0, x21
1007550d8:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
1007550dc:     	cbz	x0, 0x100755308 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x133c>
1007550e0:     	ldr	x8, [x0]
1007550e4:     	subs	x8, x8, #0x1
1007550e8:     	str	x8, [x0]
1007550ec:     	b.ne	0x1007550fc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1130>
1007550f0:     	ldr	x8, [x0, #0x8]
1007550f4:     	ldr	x8, [x8, #0x30]
1007550f8:     	blr	x8
1007550fc:     	mov	x0, x21
100755100:     	mov	w1, #0x3                ; =3
100755104:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100755108:     	ldr	x8, [x26]
10075510c:     	add	x8, x8, #0x1
100755110:     	str	x8, [x26]
100755114:     	str	x0, [sp, #0x48]
100755118:     	str	x26, [x0, #0x18]
10075511c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100755120:     	ldr	x2, [x8, #0x848]
100755124:     	mov	x0, x21
100755128:     	mov	x1, x27
10075512c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100755130:     	cbz	x0, 0x1007551dc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1210>
100755134:     	ldr	x8, [sp, #0x48]
100755138:     	str	x0, [x8, #0x20]
10075513c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100755140:     	ldr	x2, [x8, #0x850]
100755144:     	mov	x0, x21
100755148:     	mov	x1, x27
10075514c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100755150:     	cbz	x0, 0x1007551dc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1210>
100755154:     	ldr	x8, [sp, #0x48]
100755158:     	str	x0, [x8, #0x28]
10075515c:     	ldr	x0, [x21, #0x38]
100755160:     	bl	0x100753e8c <_popFrameStack>
100755164:     	ldr	x8, [x25]
100755168:     	subs	x8, x8, #0x1
10075516c:     	str	x8, [x25]
100755170:     	b.eq	0x100755240 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1274>
100755174:     	ldr	x8, [x24]
100755178:     	subs	x8, x8, #0x1
10075517c:     	str	x8, [x24]
100755180:     	b.eq	0x100755260 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1294>
100755184:     	ldr	x8, [x23]
100755188:     	subs	x8, x8, #0x1
10075518c:     	str	x8, [x23]
100755190:     	b.eq	0x100755280 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x12b4>
100755194:     	ldr	x8, [x26]
100755198:     	subs	x8, x8, #0x1
10075519c:     	str	x8, [x26]
1007551a0:     	b.eq	0x1007552a0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x12d4>
1007551a4:     	ldr	x8, [x27]
1007551a8:     	subs	x8, x8, #0x1
1007551ac:     	str	x8, [x27]
1007551b0:     	b.eq	0x1007552c0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x12f4>
1007551b4:     	ldr	x8, [x20]
1007551b8:     	subs	x8, x8, #0x1
1007551bc:     	str	x8, [x20]
1007551c0:     	b.eq	0x1007552e0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x1314>
1007551c4:     	ldr	x8, [x19]
1007551c8:     	subs	x8, x8, #0x1
1007551cc:     	str	x8, [x19]
1007551d0:     	ldr	x0, [sp, #0x48]
1007551d4:     	b.ne	0x1007547ec <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x820>
1007551d8:     	b	0x1007547d4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x808>
1007551dc:     	ldr	q0, [x21, #0x60]
1007551e0:     	str	q0, [sp, #0x90]
1007551e4:     	ldr	x8, [x21, #0x70]
1007551e8:     	str	x8, [sp, #0xa0]
1007551ec:     	stp	xzr, xzr, [x21, #0x68]
1007551f0:     	str	xzr, [x21, #0x60]
1007551f4:     	ldr	x8, [sp, #0x48]
1007551f8:     	ldr	x9, [x8]
1007551fc:     	subs	x9, x9, #0x1
100755200:     	str	x9, [x8]
100755204:     	b.ne	0x100755218 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x124c>
100755208:     	ldr	x0, [sp, #0x48]
10075520c:     	ldr	x8, [x0, #0x8]
100755210:     	ldr	x8, [x8, #0x30]
100755214:     	blr	x8
100755218:     	mov	w1, #0x11               ; =17
10075521c:     	b	0x100754548 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x57c>
100755220:     	ldr	q0, [x21, #0x60]
100755224:     	str	q0, [sp, #0x90]
100755228:     	ldr	x8, [x21, #0x70]
10075522c:     	str	x8, [sp, #0xa0]
100755230:     	stp	xzr, xzr, [x21, #0x68]
100755234:     	str	xzr, [x21, #0x60]
100755238:     	mov	w1, #0xf                ; =15
10075523c:     	b	0x100754548 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x57c>
100755240:     	ldr	x8, [x25, #0x8]
100755244:     	ldr	x8, [x8, #0x30]
100755248:     	mov	x0, x25
10075524c:     	blr	x8
100755250:     	ldr	x8, [x24]
100755254:     	subs	x8, x8, #0x1
100755258:     	str	x8, [x24]
10075525c:     	b.ne	0x100755184 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x11b8>
100755260:     	ldr	x8, [x24, #0x8]
100755264:     	ldr	x8, [x8, #0x30]
100755268:     	mov	x0, x24
10075526c:     	blr	x8
100755270:     	ldr	x8, [x23]
100755274:     	subs	x8, x8, #0x1
100755278:     	str	x8, [x23]
10075527c:     	b.ne	0x100755194 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x11c8>
100755280:     	ldr	x8, [x23, #0x8]
100755284:     	ldr	x8, [x8, #0x30]
100755288:     	mov	x0, x23
10075528c:     	blr	x8
100755290:     	ldr	x8, [x26]
100755294:     	subs	x8, x8, #0x1
100755298:     	str	x8, [x26]
10075529c:     	b.ne	0x1007551a4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x11d8>
1007552a0:     	ldr	x8, [x26, #0x8]
1007552a4:     	ldr	x8, [x8, #0x30]
1007552a8:     	mov	x0, x26
1007552ac:     	blr	x8
1007552b0:     	ldr	x8, [x27]
1007552b4:     	subs	x8, x8, #0x1
1007552b8:     	str	x8, [x27]
1007552bc:     	b.ne	0x1007551b4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x11e8>
1007552c0:     	ldr	x8, [x27, #0x8]
1007552c4:     	ldr	x8, [x8, #0x30]
1007552c8:     	mov	x0, x27
1007552cc:     	blr	x8
1007552d0:     	ldr	x8, [x20]
1007552d4:     	subs	x8, x8, #0x1
1007552d8:     	str	x8, [x20]
1007552dc:     	b.ne	0x1007551c4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x11f8>
1007552e0:     	ldr	x8, [x20, #0x8]
1007552e4:     	ldr	x8, [x8, #0x30]
1007552e8:     	mov	x0, x20
1007552ec:     	blr	x8
1007552f0:     	ldr	x8, [x19]
1007552f4:     	subs	x8, x8, #0x1
1007552f8:     	str	x8, [x19]
1007552fc:     	ldr	x0, [sp, #0x48]
100755300:     	b.ne	0x1007547ec <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x820>
100755304:     	b	0x1007547d4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x808>
100755308:     	ldr	q0, [x21, #0x60]
10075530c:     	str	q0, [sp, #0x90]
100755310:     	ldr	x8, [x21, #0x70]
100755314:     	str	x8, [sp, #0xa0]
100755318:     	stp	xzr, xzr, [x21, #0x68]
10075531c:     	str	xzr, [x21, #0x60]
100755320:     	mov	w1, #0x10               ; =16
100755324:     	b	0x100754548 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x57c>
100755328:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075532c:     	ldr	x2, [x8, #0x7d8]
100755330:     	b	0x1007549a0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x9d4>
100755334:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100755338:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075533c:     	ldr	x2, [x8, #0x7d0]
100755340:     	add	x1, sp, #0x90
100755344:     	mov	x0, x21
100755348:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10075534c:     	b	0x1007544c8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x4fc>
100755350:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100755354:     	ldr	x2, [x8, #0x830]
100755358:     	add	x1, sp, #0x90
10075535c:     	mov	x0, x21
100755360:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100755364:     	mov	w1, #0xe                ; =14
100755368:     	b	0x100754548 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x57c>
10075536c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100755370:     	ldr	x2, [x8, #0x7f0]
100755374:     	add	x1, sp, #0x90
100755378:     	mov	x0, x21
10075537c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100755380:     	b	0x100754b20 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0xb54>
100755384:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100755388:     	ldr	x2, [x8, #0x7f8]
10075538c:     	b	0x1007549a0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x9d4>
100755390:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100755394:     	ldr	x2, [x8, #0x7d0]
100755398:     	add	x1, sp, #0x90
10075539c:     	mov	x0, x21
1007553a0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007553a4:     	mov	w1, #0x10               ; =16
1007553a8:     	b	0x100754548 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__1_prepare_upload+0x57c>

0000000100755c90 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload>:
100755c90:     	sub	sp, sp, #0x160
100755c94:     	stp	x28, x27, [sp, #0x100]
100755c98:     	stp	x26, x25, [sp, #0x110]
100755c9c:     	stp	x24, x23, [sp, #0x120]
100755ca0:     	stp	x22, x21, [sp, #0x130]
100755ca4:     	stp	x20, x19, [sp, #0x140]
100755ca8:     	stp	x29, x30, [sp, #0x150]
100755cac:     	add	x29, sp, #0x150
100755cb0:     	mov	x23, x0
100755cb4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100755cb8:     	ldr	x8, [x8, #0x10]
100755cbc:     	ldr	x8, [x8]
100755cc0:     	stur	x8, [x29, #-0x60]
100755cc4:     	ldp	x22, x21, [x2]
100755cc8:     	ldp	x8, x19, [x2, #0x10]
100755ccc:     	str	x8, [sp, #0x68]
100755cd0:     	stp	xzr, xzr, [x29, #-0xa0]
100755cd4:     	stur	xzr, [x29, #-0x90]
100755cd8:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100755cdc:     	ldr	x24, [x8, #0x7b0]
100755ce0:     	cbz	x24, 0x100755d20 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x90>
100755ce4:     	ldr	x8, [x24]
100755ce8:     	cmp	x8, #0x2
100755cec:     	b.lt	0x100755cfc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x6c>
100755cf0:     	sub	x8, x8, #0x1
100755cf4:     	str	x8, [x24]
100755cf8:     	b	0x100755d20 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x90>
100755cfc:     	ldr	x9, [x24, #0x10]
100755d00:     	cbz	x9, 0x100755d48 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xb8>
100755d04:     	subs	x8, x8, #0x1
100755d08:     	str	x8, [x24]
100755d0c:     	b.ne	0x100755d20 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x90>
100755d10:     	ldr	x8, [x24, #0x8]
100755d14:     	ldr	x8, [x8, #0x30]
100755d18:     	mov	x0, x24
100755d1c:     	blr	x8
100755d20:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
100755d24:     	add	x20, x20, #0x770
100755d28:     	ldr	x1, [x20]
100755d2c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100755d30:     	ldr	x2, [x8, #0xa10]
100755d34:     	mov	x0, x23
100755d38:     	mov	w3, #0x40               ; =64
100755d3c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100755d40:     	mov	x24, x0
100755d44:     	str	x0, [x20, #0x40]
100755d48:     	ldr	x9, [x23, #0x38]
100755d4c:     	add	x10, x24, #0x58
100755d50:     	ldr	x8, [x9, #0x8]
100755d54:     	str	x8, [x24, #0x88]
100755d58:     	str	x10, [x9, #0x8]
100755d5c:     	cbz	x8, 0x100755da8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x118>
100755d60:     	ldrb	w9, [x8, #0x45]
100755d64:     	cmp	w9, #0x1
100755d68:     	b.eq	0x100755d88 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xf8>
100755d6c:     	ldr	x9, [x8, #0x38]
100755d70:     	ldr	x10, [x8, #0x20]
100755d74:     	ldrsw	x11, [x10, #0xa8]
100755d78:     	add	x10, x10, x11, lsl #1
100755d7c:     	add	x10, x10, #0xb8
100755d80:     	cmp	x9, x10
100755d84:     	b.lo	0x100755da8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x118>
100755d88:     	ldr	x9, [x24, #0x80]
100755d8c:     	cbz	x9, 0x100755da8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x118>
100755d90:     	ldr	x8, [x8, #0x28]
100755d94:     	str	x8, [x9, #0x10]
100755d98:     	cbz	x8, 0x100755da8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x118>
100755d9c:     	ldr	x9, [x8]
100755da0:     	add	x9, x9, #0x1
100755da4:     	str	x9, [x8]
100755da8:     	str	wzr, [x24, #0x40]
100755dac:     	ldr	x8, [x24]
100755db0:     	add	x8, x8, #0x1
100755db4:     	str	x8, [x24]
100755db8:     	ldr	x8, [x19, #0x8]
100755dbc:     	ldr	x8, [x8, #0xd8]
100755dc0:     	cbz	x8, 0x1007562d8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x648>
100755dc4:     	mov	x0, x19
100755dc8:     	blr	x8
100755dcc:     	cbz	x0, 0x10075656c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x8dc>
100755dd0:     	mov	x28, x0
100755dd4:     	ldr	x0, [x0, #0x8]
100755dd8:     	ldr	x8, [x0, #0xe0]
100755ddc:     	adrp	x9, 0x1025d3000 <_module_requests$packages>
100755de0:     	add	x9, x9, #0x498
100755de4:     	ldr	x9, [x9]
100755de8:     	cmp	x8, #0x0
100755dec:     	ccmp	x9, x8, #0x4, ne
100755df0:     	b.eq	0x100756cb4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x1024>
100755df4:     	mov	x0, x28
100755df8:     	blr	x8
100755dfc:     	mov	x27, x0
100755e00:     	cbz	x0, 0x1007563b0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x720>
100755e04:     	ldr	x8, [x28, #0x8]
100755e08:     	ldr	x8, [x8, #0xe0]
100755e0c:     	mov	x0, x28
100755e10:     	blr	x8
100755e14:     	cbz	x0, 0x100756820 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xb90>
100755e18:     	mov	x26, x0
100755e1c:     	ldr	x8, [x28, #0x8]
100755e20:     	ldr	x8, [x8, #0xe0]
100755e24:     	mov	x0, x28
100755e28:     	blr	x8
100755e2c:     	cbz	x0, 0x100756838 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xba8>
100755e30:     	mov	x25, x0
100755e34:     	sub	x1, x29, #0xa0
100755e38:     	mov	x0, x23
100755e3c:     	mov	x2, x28
100755e40:     	bl	0x1007553ac <_UNPACK_ITERATOR_CHECK>
100755e44:     	tbz	w0, #0x0, 0x100756858 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xbc8>
100755e48:     	ldr	x8, [x28]
100755e4c:     	subs	x8, x8, #0x1
100755e50:     	str	x8, [x28]
100755e54:     	b.eq	0x1007563c8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x738>
100755e58:     	ldr	x8, [x27]
100755e5c:     	cbz	x8, 0x1007563e0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x750>
100755e60:     	ldr	x8, [x26]
100755e64:     	mov	x28, x22
100755e68:     	cbz	x8, 0x1007563fc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x76c>
100755e6c:     	ldr	x8, [x25]
100755e70:     	cbz	x8, 0x100756414 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x784>
100755e74:     	mov	x0, x23
100755e78:     	mov	x1, x27
100755e7c:     	mov	x2, #0x0                ; =0
100755e80:     	mov	x3, #0x0                ; =0
100755e84:     	bl	0x102410218 <_OS_STAT>
100755e88:     	mov	x22, x0
100755e8c:     	cbz	x0, 0x100756428 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x798>
100755e90:     	bl	0x100755538 <_module_var_accessor_backend$services$canvas_collaboration$upload_finalization$require>
100755e94:     	cbz	x0, 0x100756e18 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x1188>
100755e98:     	str	x0, [sp, #0x58]
100755e9c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100755ea0:     	ldr	x2, [x8, #0x848]
100755ea4:     	mov	x0, x23
100755ea8:     	mov	x1, x22
100755eac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100755eb0:     	mov	x20, x22
100755eb4:     	cbz	x0, 0x100756460 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7d0>
100755eb8:     	mov	x22, x0
100755ebc:     	str	x21, [sp, #0x60]
100755ec0:     	mov	x0, x23
100755ec4:     	mov	w1, #0x2                ; =2
100755ec8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100755ecc:     	mov	x21, x0
100755ed0:     	str	x22, [x0, #0x18]
100755ed4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100755ed8:     	ldr	x2, [x8, #0x850]
100755edc:     	mov	x0, x23
100755ee0:     	mov	x1, x20
100755ee4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100755ee8:     	mov	x22, x20
100755eec:     	cbz	x0, 0x10075648c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7fc>
100755ef0:     	stp	x22, x28, [sp, #0x48]
100755ef4:     	str	x0, [x21, #0x20]
100755ef8:     	mov	x0, x23
100755efc:     	mov	w1, #0x2                ; =2
100755f00:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100755f04:     	mov	x28, x0
100755f08:     	ldr	x8, [x26]
100755f0c:     	add	x8, x8, #0x1
100755f10:     	str	x8, [x26]
100755f14:     	str	x26, [x0, #0x18]
100755f18:     	ldr	x8, [x25]
100755f1c:     	add	x8, x8, #0x1
100755f20:     	str	x8, [x25]
100755f24:     	str	x25, [x0, #0x20]
100755f28:     	mov	x0, x21
100755f2c:     	mov	x1, x28
100755f30:     	bl	0x102432724 <_RICH_COMPARE_EQ_OBJECT_TUPLE_TUPLE>
100755f34:     	mov	x22, x0
100755f38:     	ldr	x8, [x21]
100755f3c:     	subs	x8, x8, #0x1
100755f40:     	str	x8, [x21]
100755f44:     	b.eq	0x1007564d8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x848>
100755f48:     	ldr	x8, [x28]
100755f4c:     	subs	x8, x8, #0x1
100755f50:     	str	x8, [x28]
100755f54:     	b.eq	0x1007564f8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x868>
100755f58:     	ldr	x21, [sp, #0x60]
100755f5c:     	cbz	x22, 0x100756510 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x880>
100755f60:     	mov	w8, #0x17               ; =23
100755f64:     	str	w8, [x24, #0x28]
100755f68:     	stur	x22, [x29, #-0x80]
100755f6c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100755f70:     	add	x8, x8, #0x858
100755f74:     	ldr	q0, [x8]
100755f78:     	stur	q0, [x29, #-0x78]
100755f7c:     	sub	x2, x29, #0x80
100755f80:     	mov	x0, x23
100755f84:     	ldr	x1, [sp, #0x58]
100755f88:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100755f8c:     	ldr	x8, [x22]
100755f90:     	subs	x8, x8, #0x1
100755f94:     	str	x8, [x22]
100755f98:     	ldr	x28, [sp, #0x50]
100755f9c:     	b.ne	0x100755fb8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x328>
100755fa0:     	ldr	x8, [x22, #0x8]
100755fa4:     	ldr	x8, [x8, #0x30]
100755fa8:     	mov	x20, x0
100755fac:     	mov	x0, x22
100755fb0:     	blr	x8
100755fb4:     	mov	x0, x20
100755fb8:     	ldr	x22, [sp, #0x48]
100755fbc:     	cbz	x0, 0x10075653c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x8ac>
100755fc0:     	ldr	x8, [x0]
100755fc4:     	subs	x8, x8, #0x1
100755fc8:     	str	x8, [x0]
100755fcc:     	b.ne	0x100755fdc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x34c>
100755fd0:     	ldr	x8, [x0, #0x8]
100755fd4:     	ldr	x8, [x8, #0x30]
100755fd8:     	blr	x8
100755fdc:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100755fe0:     	mov	x1, x0
100755fe4:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100755fe8:     	ldr	x2, [x8, #0x868]
100755fec:     	mov	x0, x23
100755ff0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100755ff4:     	cbz	x0, 0x100756584 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x8f4>
100755ff8:     	str	x0, [sp, #0x58]
100755ffc:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100756000:     	mov	x1, x0
100756004:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100756008:     	ldr	x2, [x8, #0x810]
10075600c:     	mov	x0, x23
100756010:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100756014:     	cbz	x0, 0x1007565ac <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x91c>
100756018:     	mov	x20, x0
10075601c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100756020:     	ldr	x2, [x8, #0x870]
100756024:     	mov	x0, x23
100756028:     	ldr	x1, [sp, #0x68]
10075602c:     	bl	0x100756e40 <_LOOKUP_SUBSCRIPT>
100756030:     	cbz	x0, 0x1007565e4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x954>
100756034:     	mov	x21, x0
100756038:     	mov	w8, #0x18               ; =24
10075603c:     	str	w8, [x24, #0x28]
100756040:     	ldr	x8, [sp, #0x60]
100756044:     	stp	x8, x0, [x29, #-0x80]
100756048:     	sub	x2, x29, #0x80
10075604c:     	mov	x0, x23
100756050:     	mov	x1, x20
100756054:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100756058:     	mov	x28, x0
10075605c:     	ldr	x8, [x20]
100756060:     	subs	x8, x8, #0x1
100756064:     	str	x8, [x20]
100756068:     	b.eq	0x100756640 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x9b0>
10075606c:     	ldr	x8, [x21]
100756070:     	subs	x8, x8, #0x1
100756074:     	str	x8, [x21]
100756078:     	b.eq	0x100756660 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x9d0>
10075607c:     	cbz	x28, 0x100756674 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x9e4>
100756080:     	mov	w8, #0x18               ; =24
100756084:     	str	w8, [x24, #0x28]
100756088:     	stp	x27, x28, [x29, #-0x80]
10075608c:     	sub	x2, x29, #0x80
100756090:     	mov	x0, x23
100756094:     	ldr	x21, [sp, #0x58]
100756098:     	mov	x1, x21
10075609c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007560a0:     	mov	x20, x0
1007560a4:     	mov	x0, x21
1007560a8:     	ldr	x8, [x21]
1007560ac:     	subs	x8, x8, #0x1
1007560b0:     	str	x8, [x21]
1007560b4:     	ldr	x21, [sp, #0x60]
1007560b8:     	b.eq	0x1007566b0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xa20>
1007560bc:     	ldr	x8, [x28]
1007560c0:     	subs	x8, x8, #0x1
1007560c4:     	str	x8, [x28]
1007560c8:     	b.eq	0x1007566cc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xa3c>
1007560cc:     	cbz	x20, 0x1007566e0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xa50>
1007560d0:     	ldr	x8, [x20]
1007560d4:     	subs	x8, x8, #0x1
1007560d8:     	str	x8, [x20]
1007560dc:     	b.ne	0x1007560f0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x460>
1007560e0:     	ldr	x8, [x20, #0x8]
1007560e4:     	ldr	x8, [x8, #0x30]
1007560e8:     	mov	x0, x20
1007560ec:     	blr	x8
1007560f0:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
1007560f4:     	ldr	x2, [x8, #0x878]
1007560f8:     	mov	x0, x23
1007560fc:     	ldr	x1, [sp, #0x50]
100756100:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100756104:     	cbz	x0, 0x10075672c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xa9c>
100756108:     	mov	x20, x0
10075610c:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100756110:     	add	x8, x8, #0x880
100756114:     	ldp	x28, x2, [x8]
100756118:     	mov	x0, x23
10075611c:     	ldr	x22, [sp, #0x68]
100756120:     	mov	x1, x22
100756124:     	bl	0x100756e40 <_LOOKUP_SUBSCRIPT>
100756128:     	cbz	x0, 0x1007567cc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xb3c>
10075612c:     	mov	x21, x0
100756130:     	str	x20, [sp, #0x58]
100756134:     	mov	x0, x23
100756138:     	mov	w1, #0x4                ; =4
10075613c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100756140:     	mov	x20, x0
100756144:     	str	x21, [x0, #0x18]
100756148:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
10075614c:     	ldr	x2, [x8, #0x870]
100756150:     	mov	x0, x23
100756154:     	mov	x1, x22
100756158:     	bl	0x100756e40 <_LOOKUP_SUBSCRIPT>
10075615c:     	cbz	x0, 0x10075675c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xacc>
100756160:     	str	x0, [x20, #0x20]
100756164:     	ldr	x8, [x26]
100756168:     	add	x8, x8, #0x1
10075616c:     	str	x8, [x26]
100756170:     	str	x26, [x20, #0x28]
100756174:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100756178:     	ldr	x2, [x8, #0x890]
10075617c:     	mov	x0, x23
100756180:     	mov	x1, x22
100756184:     	bl	0x100756e40 <_LOOKUP_SUBSCRIPT>
100756188:     	cbz	x0, 0x10075675c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xacc>
10075618c:     	str	x0, [x20, #0x30]
100756190:     	mov	w8, #0x19               ; =25
100756194:     	str	w8, [x24, #0x28]
100756198:     	stp	x28, x20, [x29, #-0x80]
10075619c:     	sub	x2, x29, #0x80
1007561a0:     	mov	x0, x23
1007561a4:     	ldr	x28, [sp, #0x58]
1007561a8:     	mov	x1, x28
1007561ac:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1007561b0:     	mov	x21, x0
1007561b4:     	ldr	x8, [x28]
1007561b8:     	subs	x8, x8, #0x1
1007561bc:     	str	x8, [x28]
1007561c0:     	ldr	x22, [sp, #0x48]
1007561c4:     	b.eq	0x100756cc4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x1034>
1007561c8:     	ldr	x8, [x20]
1007561cc:     	subs	x8, x8, #0x1
1007561d0:     	str	x8, [x20]
1007561d4:     	ldr	x28, [sp, #0x50]
1007561d8:     	b.eq	0x100756ce8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x1058>
1007561dc:     	cbz	x21, 0x100756cfc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x106c>
1007561e0:     	ldr	x8, [x21]
1007561e4:     	subs	x8, x8, #0x1
1007561e8:     	str	x8, [x21]
1007561ec:     	b.ne	0x100756200 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x570>
1007561f0:     	ldr	x8, [x21, #0x8]
1007561f4:     	ldr	x8, [x8, #0x30]
1007561f8:     	mov	x0, x21
1007561fc:     	blr	x8
100756200:     	ldr	x0, [x23, #0x38]
100756204:     	bl	0x100753e8c <_popFrameStack>
100756208:     	adrp	x22, 0x102600000 <__MergedGlobals.136+0xa38>
10075620c:     	add	x22, x22, #0x898
100756210:     	ldr	x20, [x22]
100756214:     	mov	w0, #0x2                ; =2
100756218:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10075621c:     	mov	x21, x0
100756220:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100756224:     	ldr	x2, [x2, #0x3a0]
100756228:     	mov	x1, x20
10075622c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100756230:     	ldr	x1, [x22, #0x8]
100756234:     	mov	x20, x21
100756238:     	mov	x0, x21
10075623c:     	mov	x2, x26
100756240:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100756244:     	ldr	x8, [x27]
100756248:     	subs	x8, x8, #0x1
10075624c:     	str	x8, [x27]
100756250:     	b.eq	0x100756d28 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x1098>
100756254:     	ldr	x8, [x26]
100756258:     	subs	x8, x8, #0x1
10075625c:     	str	x8, [x26]
100756260:     	ldr	x21, [sp, #0x68]
100756264:     	ldr	x22, [sp, #0x48]
100756268:     	b.eq	0x100756d50 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x10c0>
10075626c:     	ldr	x8, [x25]
100756270:     	subs	x8, x8, #0x1
100756274:     	str	x8, [x25]
100756278:     	b.eq	0x100756d70 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x10e0>
10075627c:     	ldr	x8, [x22]
100756280:     	subs	x8, x8, #0x1
100756284:     	str	x8, [x22]
100756288:     	b.eq	0x100756d90 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x1100>
10075628c:     	ldr	x8, [x28]
100756290:     	subs	x8, x8, #0x1
100756294:     	str	x8, [x28]
100756298:     	b.eq	0x100756db0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x1120>
10075629c:     	ldr	x0, [sp, #0x60]
1007562a0:     	ldr	x8, [x0]
1007562a4:     	subs	x8, x8, #0x1
1007562a8:     	str	x8, [x0]
1007562ac:     	b.eq	0x100756dd4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x1144>
1007562b0:     	ldr	x8, [x21]
1007562b4:     	subs	x8, x8, #0x1
1007562b8:     	str	x8, [x21]
1007562bc:     	b.eq	0x100756df0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x1160>
1007562c0:     	ldr	x8, [x19]
1007562c4:     	subs	x8, x8, #0x1
1007562c8:     	str	x8, [x19]
1007562cc:     	mov	x0, x20
1007562d0:     	b.ne	0x100756c7c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xfec>
1007562d4:     	b	0x100756b9c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xf0c>
1007562d8:     	mov	x0, x19
1007562dc:     	bl	0x102592d54 <dyld_stub_binder+0x102592d54>
1007562e0:     	cbz	w0, 0x100756564 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x8d4>
1007562e4:     	mov	x25, x21
1007562e8:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007562ec:     	ldr	x20, [x20, #0x288]
1007562f0:     	ldr	x8, [x20, #0xa8]
1007562f4:     	lsr	x9, x8, #10
1007562f8:     	and	x9, x9, #0x10
1007562fc:     	and	x8, x8, #0x10
100756300:     	add	x21, x9, x8
100756304:     	ldr	x8, [x20, #0x20]
100756308:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
10075630c:     	add	x9, x9, #0x308
100756310:     	ldr	x9, [x9]
100756314:     	add	x1, x21, x8
100756318:     	mov	x0, #0x0                ; =0
10075631c:     	blr	x9
100756320:     	add	x28, x0, x21
100756324:     	stp	xzr, xzr, [x0]
100756328:     	mov	x0, x28
10075632c:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
100756330:     	str	x20, [x28, #0x8]
100756334:     	ldrb	w8, [x20, #0xa9]
100756338:     	tbz	w8, #0x1, 0x100756348 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x6b8>
10075633c:     	ldr	x8, [x20]
100756340:     	add	x8, x8, #0x1
100756344:     	str	x8, [x20]
100756348:     	mov	w8, #0x1                ; =1
10075634c:     	str	x8, [x28]
100756350:     	str	xzr, [x28, #0x10]
100756354:     	ldr	x8, [x19]
100756358:     	add	x8, x8, #0x1
10075635c:     	str	x8, [x19]
100756360:     	str	x19, [x28, #0x18]
100756364:     	sub	x8, x28, #0x10
100756368:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10075636c:     	ldr	x9, [x9, #0x358]
100756370:     	ldr	x9, [x9, #0x270]
100756374:     	ldr	x9, [x9, #0x10]
100756378:     	ldr	x9, [x9, #0x2e8]
10075637c:     	ldr	x10, [x9, #0x8]
100756380:     	str	x8, [x10]
100756384:     	ldur	x11, [x28, #-0x8]
100756388:     	and	x11, x11, #0x3
10075638c:     	orr	x10, x11, x10
100756390:     	stp	x9, x10, [x28, #-0x10]
100756394:     	str	x8, [x9, #0x8]
100756398:     	ldr	x8, [x20, #0xe0]
10075639c:     	mov	x21, x25
1007563a0:     	mov	x0, x28
1007563a4:     	blr	x8
1007563a8:     	mov	x27, x0
1007563ac:     	cbnz	x0, 0x100755e04 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x174>
1007563b0:     	sub	x1, x29, #0xa0
1007563b4:     	add	x2, sp, #0x90
1007563b8:     	sub	x3, x29, #0x80
1007563bc:     	mov	x0, x23
1007563c0:     	bl	0x10249a680 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload.cold.4>
1007563c4:     	b	0x100756850 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xbc0>
1007563c8:     	ldr	x8, [x28, #0x8]
1007563cc:     	ldr	x8, [x8, #0x30]
1007563d0:     	mov	x0, x28
1007563d4:     	blr	x8
1007563d8:     	ldr	x8, [x27]
1007563dc:     	cbnz	x8, 0x100755e60 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x1d0>
1007563e0:     	ldr	x8, [x27, #0x8]
1007563e4:     	ldr	x8, [x8, #0x30]
1007563e8:     	mov	x0, x27
1007563ec:     	blr	x8
1007563f0:     	ldr	x8, [x26]
1007563f4:     	mov	x28, x22
1007563f8:     	cbnz	x8, 0x100755e6c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x1dc>
1007563fc:     	ldr	x8, [x26, #0x8]
100756400:     	ldr	x8, [x8, #0x30]
100756404:     	mov	x0, x26
100756408:     	blr	x8
10075640c:     	ldr	x8, [x25]
100756410:     	cbnz	x8, 0x100755e74 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x1e4>
100756414:     	ldr	x8, [x25, #0x8]
100756418:     	ldr	x8, [x8, #0x30]
10075641c:     	mov	x0, x25
100756420:     	blr	x8
100756424:     	b	0x100755e74 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x1e4>
100756428:     	ldr	q0, [x23, #0x60]
10075642c:     	stur	q0, [x29, #-0xa0]
100756430:     	ldr	x8, [x23, #0x70]
100756434:     	stur	x8, [x29, #-0x90]
100756438:     	stp	xzr, xzr, [x23, #0x68]
10075643c:     	str	xzr, [x23, #0x60]
100756440:     	mov	w1, #0x16               ; =22
100756444:     	mov	x20, x8
100756448:     	cbnz	x8, 0x100756944 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xcb4>
10075644c:     	mov	x0, x24
100756450:     	bl	0x102443930 <_MAKE_TRACEBACK>
100756454:     	ldur	x8, [x29, #-0x90]
100756458:     	cbnz	x8, 0x100756970 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xce0>
10075645c:     	b	0x100756998 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xd08>
100756460:     	ldr	q0, [x23, #0x60]
100756464:     	stur	q0, [x29, #-0xa0]
100756468:     	ldr	x8, [x23, #0x70]
10075646c:     	stur	x8, [x29, #-0x90]
100756470:     	stp	xzr, xzr, [x23, #0x68]
100756474:     	str	xzr, [x23, #0x60]
100756478:     	mov	w1, #0x17               ; =23
10075647c:     	mov	x22, x20
100756480:     	mov	x20, x8
100756484:     	cbnz	x8, 0x100756944 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xcb4>
100756488:     	b	0x10075644c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7bc>
10075648c:     	ldr	q0, [x23, #0x60]
100756490:     	stur	q0, [x29, #-0xa0]
100756494:     	ldr	x8, [x23, #0x70]
100756498:     	stur	x8, [x29, #-0x90]
10075649c:     	stp	xzr, xzr, [x23, #0x68]
1007564a0:     	str	xzr, [x23, #0x60]
1007564a4:     	ldr	x8, [x21]
1007564a8:     	subs	x8, x8, #0x1
1007564ac:     	str	x8, [x21]
1007564b0:     	b.ne	0x1007564c4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x834>
1007564b4:     	ldr	x8, [x21, #0x8]
1007564b8:     	ldr	x8, [x8, #0x30]
1007564bc:     	mov	x0, x21
1007564c0:     	blr	x8
1007564c4:     	mov	w1, #0x17               ; =23
1007564c8:     	ldr	x21, [sp, #0x60]
1007564cc:     	ldur	x20, [x29, #-0x90]
1007564d0:     	cbnz	x20, 0x100756944 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xcb4>
1007564d4:     	b	0x10075644c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7bc>
1007564d8:     	ldr	x8, [x21, #0x8]
1007564dc:     	ldr	x8, [x8, #0x30]
1007564e0:     	mov	x0, x21
1007564e4:     	blr	x8
1007564e8:     	ldr	x8, [x28]
1007564ec:     	subs	x8, x8, #0x1
1007564f0:     	str	x8, [x28]
1007564f4:     	b.ne	0x100755f58 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x2c8>
1007564f8:     	ldr	x8, [x28, #0x8]
1007564fc:     	ldr	x8, [x8, #0x30]
100756500:     	mov	x0, x28
100756504:     	blr	x8
100756508:     	ldr	x21, [sp, #0x60]
10075650c:     	cbnz	x22, 0x100755f60 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x2d0>
100756510:     	ldr	q0, [x23, #0x60]
100756514:     	stur	q0, [x29, #-0xa0]
100756518:     	ldr	x8, [x23, #0x70]
10075651c:     	stur	x8, [x29, #-0x90]
100756520:     	stp	xzr, xzr, [x23, #0x68]
100756524:     	str	xzr, [x23, #0x60]
100756528:     	mov	w1, #0x17               ; =23
10075652c:     	ldp	x22, x28, [sp, #0x48]
100756530:     	mov	x20, x8
100756534:     	cbnz	x8, 0x100756944 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xcb4>
100756538:     	b	0x10075644c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7bc>
10075653c:     	ldr	q0, [x23, #0x60]
100756540:     	stur	q0, [x29, #-0xa0]
100756544:     	ldr	x8, [x23, #0x70]
100756548:     	stur	x8, [x29, #-0x90]
10075654c:     	stp	xzr, xzr, [x23, #0x68]
100756550:     	str	xzr, [x23, #0x60]
100756554:     	mov	w1, #0x17               ; =23
100756558:     	mov	x20, x8
10075655c:     	cbnz	x8, 0x100756944 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xcb4>
100756560:     	b	0x10075644c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7bc>
100756564:     	add	x0, x19, #0x8
100756568:     	bl	0x10249a6ec <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload.cold.5>
10075656c:     	sub	x0, x29, #0xa0
100756570:     	add	x2, sp, #0x90
100756574:     	mov	x1, x23
100756578:     	bl	0x10249a72c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload.cold.6>
10075657c:     	mov	x28, x22
100756580:     	b	0x100756918 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xc88>
100756584:     	ldr	q0, [x23, #0x60]
100756588:     	stur	q0, [x29, #-0xa0]
10075658c:     	ldr	x8, [x23, #0x70]
100756590:     	stur	x8, [x29, #-0x90]
100756594:     	stp	xzr, xzr, [x23, #0x68]
100756598:     	str	xzr, [x23, #0x60]
10075659c:     	mov	w1, #0x18               ; =24
1007565a0:     	mov	x20, x8
1007565a4:     	cbnz	x8, 0x100756944 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xcb4>
1007565a8:     	b	0x10075644c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7bc>
1007565ac:     	ldr	q0, [x23, #0x60]
1007565b0:     	stur	q0, [x29, #-0xa0]
1007565b4:     	ldr	x8, [x23, #0x70]
1007565b8:     	stur	x8, [x29, #-0x90]
1007565bc:     	stp	xzr, xzr, [x23, #0x68]
1007565c0:     	str	xzr, [x23, #0x60]
1007565c4:     	ldr	x0, [sp, #0x58]
1007565c8:     	ldr	x8, [x0]
1007565cc:     	subs	x8, x8, #0x1
1007565d0:     	str	x8, [x0]
1007565d4:     	b.ne	0x100756630 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x9a0>
1007565d8:     	ldr	x8, [x0, #0x8]
1007565dc:     	ldr	x8, [x8, #0x30]
1007565e0:     	b	0x100756718 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xa88>
1007565e4:     	ldr	q0, [x23, #0x60]
1007565e8:     	stur	q0, [x29, #-0xa0]
1007565ec:     	ldr	x8, [x23, #0x70]
1007565f0:     	stur	x8, [x29, #-0x90]
1007565f4:     	stp	xzr, xzr, [x23, #0x68]
1007565f8:     	str	xzr, [x23, #0x60]
1007565fc:     	ldp	x28, x0, [sp, #0x50]
100756600:     	ldr	x8, [x0]
100756604:     	subs	x8, x8, #0x1
100756608:     	str	x8, [x0]
10075660c:     	b.ne	0x10075661c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x98c>
100756610:     	ldr	x8, [x0, #0x8]
100756614:     	ldr	x8, [x8, #0x30]
100756618:     	blr	x8
10075661c:     	ldr	x8, [x20]
100756620:     	subs	x8, x8, #0x1
100756624:     	str	x8, [x20]
100756628:     	ldr	x21, [sp, #0x60]
10075662c:     	b.eq	0x10075670c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xa7c>
100756630:     	mov	w1, #0x18               ; =24
100756634:     	ldur	x20, [x29, #-0x90]
100756638:     	cbnz	x20, 0x100756944 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xcb4>
10075663c:     	b	0x10075644c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7bc>
100756640:     	ldr	x8, [x20, #0x8]
100756644:     	ldr	x8, [x8, #0x30]
100756648:     	mov	x0, x20
10075664c:     	blr	x8
100756650:     	ldr	x8, [x21]
100756654:     	subs	x8, x8, #0x1
100756658:     	str	x8, [x21]
10075665c:     	b.ne	0x10075607c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x3ec>
100756660:     	ldr	x8, [x21, #0x8]
100756664:     	ldr	x8, [x8, #0x30]
100756668:     	mov	x0, x21
10075666c:     	blr	x8
100756670:     	cbnz	x28, 0x100756080 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x3f0>
100756674:     	ldr	q0, [x23, #0x60]
100756678:     	stur	q0, [x29, #-0xa0]
10075667c:     	ldr	x8, [x23, #0x70]
100756680:     	stur	x8, [x29, #-0x90]
100756684:     	stp	xzr, xzr, [x23, #0x68]
100756688:     	str	xzr, [x23, #0x60]
10075668c:     	ldp	x0, x21, [sp, #0x58]
100756690:     	ldr	x8, [x0]
100756694:     	subs	x8, x8, #0x1
100756698:     	str	x8, [x0]
10075669c:     	b.ne	0x1007566f8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xa68>
1007566a0:     	ldr	x8, [x0, #0x8]
1007566a4:     	ldr	x8, [x8, #0x30]
1007566a8:     	blr	x8
1007566ac:     	b	0x1007566f8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xa68>
1007566b0:     	ldr	x8, [x0, #0x8]
1007566b4:     	ldr	x8, [x8, #0x30]
1007566b8:     	blr	x8
1007566bc:     	ldr	x8, [x28]
1007566c0:     	subs	x8, x8, #0x1
1007566c4:     	str	x8, [x28]
1007566c8:     	b.ne	0x1007560cc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x43c>
1007566cc:     	ldr	x8, [x28, #0x8]
1007566d0:     	ldr	x8, [x8, #0x30]
1007566d4:     	mov	x0, x28
1007566d8:     	blr	x8
1007566dc:     	cbnz	x20, 0x1007560d0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x440>
1007566e0:     	ldr	q0, [x23, #0x60]
1007566e4:     	stur	q0, [x29, #-0xa0]
1007566e8:     	ldr	x8, [x23, #0x70]
1007566ec:     	stur	x8, [x29, #-0x90]
1007566f0:     	stp	xzr, xzr, [x23, #0x68]
1007566f4:     	str	xzr, [x23, #0x60]
1007566f8:     	mov	w1, #0x18               ; =24
1007566fc:     	ldr	x28, [sp, #0x50]
100756700:     	ldur	x20, [x29, #-0x90]
100756704:     	cbnz	x20, 0x100756944 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xcb4>
100756708:     	b	0x10075644c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7bc>
10075670c:     	ldr	x8, [x20, #0x8]
100756710:     	ldr	x8, [x8, #0x30]
100756714:     	mov	x0, x20
100756718:     	blr	x8
10075671c:     	mov	w1, #0x18               ; =24
100756720:     	ldur	x20, [x29, #-0x90]
100756724:     	cbnz	x20, 0x100756944 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xcb4>
100756728:     	b	0x10075644c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7bc>
10075672c:     	ldr	q0, [x23, #0x60]
100756730:     	stur	q0, [x29, #-0xa0]
100756734:     	ldr	x8, [x23, #0x70]
100756738:     	stur	x8, [x29, #-0x90]
10075673c:     	stp	xzr, xzr, [x23, #0x68]
100756740:     	str	xzr, [x23, #0x60]
100756744:     	mov	w1, #0x19               ; =25
100756748:     	ldr	x21, [sp, #0x60]
10075674c:     	ldp	x22, x28, [sp, #0x48]
100756750:     	mov	x20, x8
100756754:     	cbnz	x8, 0x100756944 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xcb4>
100756758:     	b	0x10075644c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7bc>
10075675c:     	ldr	q0, [x23, #0x60]
100756760:     	stur	q0, [x29, #-0xa0]
100756764:     	ldr	x8, [x23, #0x70]
100756768:     	stur	x8, [x29, #-0x90]
10075676c:     	stp	xzr, xzr, [x23, #0x68]
100756770:     	str	xzr, [x23, #0x60]
100756774:     	ldp	x28, x0, [sp, #0x50]
100756778:     	ldr	x8, [x0]
10075677c:     	subs	x8, x8, #0x1
100756780:     	str	x8, [x0]
100756784:     	ldr	x22, [sp, #0x48]
100756788:     	b.ne	0x100756798 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xb08>
10075678c:     	ldr	x8, [x0, #0x8]
100756790:     	ldr	x8, [x8, #0x30]
100756794:     	blr	x8
100756798:     	ldr	x8, [x20]
10075679c:     	subs	x8, x8, #0x1
1007567a0:     	str	x8, [x20]
1007567a4:     	ldr	x21, [sp, #0x60]
1007567a8:     	b.ne	0x1007567bc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xb2c>
1007567ac:     	ldr	x8, [x20, #0x8]
1007567b0:     	ldr	x8, [x8, #0x30]
1007567b4:     	mov	x0, x20
1007567b8:     	blr	x8
1007567bc:     	mov	w1, #0x19               ; =25
1007567c0:     	ldur	x20, [x29, #-0x90]
1007567c4:     	cbnz	x20, 0x100756944 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xcb4>
1007567c8:     	b	0x10075644c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7bc>
1007567cc:     	ldr	q0, [x23, #0x60]
1007567d0:     	stur	q0, [x29, #-0xa0]
1007567d4:     	ldr	x8, [x23, #0x70]
1007567d8:     	stur	x8, [x29, #-0x90]
1007567dc:     	stp	xzr, xzr, [x23, #0x68]
1007567e0:     	str	xzr, [x23, #0x60]
1007567e4:     	ldr	x8, [x20]
1007567e8:     	subs	x8, x8, #0x1
1007567ec:     	str	x8, [x20]
1007567f0:     	ldr	x21, [sp, #0x60]
1007567f4:     	ldr	x22, [sp, #0x48]
1007567f8:     	b.ne	0x10075680c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xb7c>
1007567fc:     	ldr	x8, [x20, #0x8]
100756800:     	ldr	x8, [x8, #0x30]
100756804:     	mov	x0, x20
100756808:     	blr	x8
10075680c:     	mov	w1, #0x19               ; =25
100756810:     	ldr	x28, [sp, #0x50]
100756814:     	ldur	x20, [x29, #-0x90]
100756818:     	cbnz	x20, 0x100756944 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xcb4>
10075681c:     	b	0x10075644c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7bc>
100756820:     	sub	x1, x29, #0xa0
100756824:     	add	x2, sp, #0x90
100756828:     	sub	x3, x29, #0x80
10075682c:     	mov	x0, x23
100756830:     	bl	0x10249a614 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload.cold.3>
100756834:     	b	0x100756850 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xbc0>
100756838:     	sub	x1, x29, #0xa0
10075683c:     	add	x3, sp, #0x90
100756840:     	sub	x4, x29, #0x80
100756844:     	mov	x0, x23
100756848:     	mov	x2, x26
10075684c:     	bl	0x10249a598 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload.cold.2>
100756850:     	ldr	x25, [sp, #0x90]
100756854:     	ldur	x26, [x29, #-0x80]
100756858:     	ldur	q0, [x29, #-0xa0]
10075685c:     	stur	q0, [x29, #-0x80]
100756860:     	ldur	x8, [x29, #-0x90]
100756864:     	stur	x8, [x29, #-0x70]
100756868:     	stp	xzr, xzr, [x29, #-0x98]
10075686c:     	stur	xzr, [x29, #-0xa0]
100756870:     	ldr	x8, [x28]
100756874:     	subs	x8, x8, #0x1
100756878:     	str	x8, [x28]
10075687c:     	b.ne	0x100756890 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xc00>
100756880:     	ldr	x8, [x28, #0x8]
100756884:     	ldr	x8, [x8, #0x30]
100756888:     	mov	x0, x28
10075688c:     	blr	x8
100756890:     	ldur	q0, [x29, #-0x80]
100756894:     	str	q0, [sp, #0x90]
100756898:     	ldur	x8, [x29, #-0x70]
10075689c:     	str	x8, [sp, #0xa0]
1007568a0:     	stp	xzr, xzr, [x29, #-0x98]
1007568a4:     	stur	xzr, [x29, #-0xa0]
1007568a8:     	cbz	x27, 0x1007568cc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xc3c>
1007568ac:     	ldr	x8, [x27]
1007568b0:     	subs	x8, x8, #0x1
1007568b4:     	str	x8, [x27]
1007568b8:     	b.ne	0x1007568cc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xc3c>
1007568bc:     	ldr	x8, [x27, #0x8]
1007568c0:     	ldr	x8, [x8, #0x30]
1007568c4:     	mov	x0, x27
1007568c8:     	blr	x8
1007568cc:     	mov	x28, x22
1007568d0:     	cbz	x26, 0x1007568f4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xc64>
1007568d4:     	ldr	x8, [x26]
1007568d8:     	subs	x8, x8, #0x1
1007568dc:     	str	x8, [x26]
1007568e0:     	b.ne	0x1007568f4 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xc64>
1007568e4:     	ldr	x8, [x26, #0x8]
1007568e8:     	ldr	x8, [x8, #0x30]
1007568ec:     	mov	x0, x26
1007568f0:     	blr	x8
1007568f4:     	cbz	x25, 0x100756918 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xc88>
1007568f8:     	ldr	x8, [x25]
1007568fc:     	subs	x8, x8, #0x1
100756900:     	str	x8, [x25]
100756904:     	b.ne	0x100756918 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xc88>
100756908:     	ldr	x8, [x25, #0x8]
10075690c:     	ldr	x8, [x8, #0x30]
100756910:     	mov	x0, x25
100756914:     	blr	x8
100756918:     	mov	x22, #0x0               ; =0
10075691c:     	mov	x25, #0x0               ; =0
100756920:     	mov	x26, #0x0               ; =0
100756924:     	mov	x27, #0x0               ; =0
100756928:     	ldr	q0, [sp, #0x90]
10075692c:     	stur	q0, [x29, #-0xa0]
100756930:     	ldr	x8, [sp, #0xa0]
100756934:     	stur	x8, [x29, #-0x90]
100756938:     	mov	w1, #0x15               ; =21
10075693c:     	mov	x20, x8
100756940:     	cbz	x8, 0x10075644c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7bc>
100756944:     	ldr	x8, [x20, #0x18]
100756948:     	cmp	x8, x24
10075694c:     	b.eq	0x10075699c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xd0c>
100756950:     	mov	x0, x24
100756954:     	bl	0x102443930 <_MAKE_TRACEBACK>
100756958:     	str	x20, [x0, #0x10]
10075695c:     	ldr	x8, [x20]
100756960:     	add	x8, x8, #0x1
100756964:     	str	x8, [x20]
100756968:     	ldur	x8, [x29, #-0x90]
10075696c:     	cbz	x8, 0x100756998 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xd08>
100756970:     	ldr	x9, [x8]
100756974:     	subs	x9, x9, #0x1
100756978:     	str	x9, [x8]
10075697c:     	b.ne	0x100756998 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xd08>
100756980:     	ldr	x9, [x8, #0x8]
100756984:     	ldr	x9, [x9, #0x30]
100756988:     	mov	x20, x0
10075698c:     	mov	x0, x8
100756990:     	blr	x9
100756994:     	mov	x0, x20
100756998:     	stur	x0, [x29, #-0x90]
10075699c:     	stp	x25, x22, [sp, #0x30]
1007569a0:     	stp	x27, x26, [sp, #0x20]
1007569a4:     	ldr	x8, [sp, #0x68]
1007569a8:     	stp	x8, x19, [sp, #0x10]
1007569ac:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007569b0:     	add	x1, x1, #0xbd2
1007569b4:     	stp	x28, x21, [sp]
1007569b8:     	mov	x0, x24
1007569bc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007569c0:     	adrp	x20, 0x102600000 <__MergedGlobals.136+0xa38>
1007569c4:     	ldr	x0, [x20, #0x7b0]
1007569c8:     	cmp	x24, x0
1007569cc:     	b.ne	0x1007569f0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xd60>
1007569d0:     	ldr	x8, [x0]
1007569d4:     	subs	x8, x8, #0x1
1007569d8:     	str	x8, [x0]
1007569dc:     	b.ne	0x1007569ec <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xd5c>
1007569e0:     	ldr	x8, [x0, #0x8]
1007569e4:     	ldr	x8, [x8, #0x30]
1007569e8:     	blr	x8
1007569ec:     	str	xzr, [x20, #0x7b0]
1007569f0:     	ldr	x8, [x23, #0x38]
1007569f4:     	ldr	x9, [x8, #0x8]
1007569f8:     	ldp	x20, x9, [x9, #0x28]
1007569fc:     	str	x9, [x8, #0x8]
100756a00:     	mov	w8, #-0x1               ; =-1
100756a04:     	str	w8, [x20, #0x40]
100756a08:     	ldr	x0, [x20, #0x10]
100756a0c:     	cbz	x0, 0x100756a24 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xd94>
100756a10:     	str	xzr, [x20, #0x10]
100756a14:     	ldr	x8, [x0]
100756a18:     	subs	x8, x8, #0x1
100756a1c:     	str	x8, [x0]
100756a20:     	b.eq	0x100756c30 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xfa0>
100756a24:     	ldr	x8, [x20]
100756a28:     	subs	x8, x8, #0x1
100756a2c:     	str	x8, [x20]
100756a30:     	b.ne	0x100756a44 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xdb4>
100756a34:     	ldr	x8, [x20, #0x8]
100756a38:     	ldr	x8, [x8, #0x30]
100756a3c:     	mov	x0, x20
100756a40:     	blr	x8
100756a44:     	str	xzr, [x20, #0x88]
100756a48:     	ldur	q0, [x29, #-0xa0]
100756a4c:     	str	q0, [sp, #0x70]
100756a50:     	ldur	x8, [x29, #-0x90]
100756a54:     	str	x8, [sp, #0x80]
100756a58:     	stp	xzr, xzr, [x29, #-0xa0]
100756a5c:     	stur	xzr, [x29, #-0x90]
100756a60:     	cbz	x27, 0x100756a84 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xdf4>
100756a64:     	ldr	x8, [x27]
100756a68:     	subs	x8, x8, #0x1
100756a6c:     	str	x8, [x27]
100756a70:     	b.ne	0x100756a84 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xdf4>
100756a74:     	ldr	x8, [x27, #0x8]
100756a78:     	ldr	x8, [x8, #0x30]
100756a7c:     	mov	x0, x27
100756a80:     	blr	x8
100756a84:     	cbz	x26, 0x100756aa8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xe18>
100756a88:     	ldr	x8, [x26]
100756a8c:     	subs	x8, x8, #0x1
100756a90:     	str	x8, [x26]
100756a94:     	b.ne	0x100756aa8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xe18>
100756a98:     	ldr	x8, [x26, #0x8]
100756a9c:     	ldr	x8, [x8, #0x30]
100756aa0:     	mov	x0, x26
100756aa4:     	blr	x8
100756aa8:     	cbz	x25, 0x100756acc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xe3c>
100756aac:     	ldr	x8, [x25]
100756ab0:     	subs	x8, x8, #0x1
100756ab4:     	str	x8, [x25]
100756ab8:     	b.ne	0x100756acc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xe3c>
100756abc:     	ldr	x8, [x25, #0x8]
100756ac0:     	ldr	x8, [x8, #0x30]
100756ac4:     	mov	x0, x25
100756ac8:     	blr	x8
100756acc:     	cbz	x22, 0x100756af0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xe60>
100756ad0:     	ldr	x8, [x22]
100756ad4:     	subs	x8, x8, #0x1
100756ad8:     	str	x8, [x22]
100756adc:     	b.ne	0x100756af0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xe60>
100756ae0:     	ldr	x8, [x22, #0x8]
100756ae4:     	ldr	x8, [x8, #0x30]
100756ae8:     	mov	x0, x22
100756aec:     	blr	x8
100756af0:     	ldr	q0, [sp, #0x70]
100756af4:     	stur	q0, [x29, #-0xa0]
100756af8:     	ldr	x8, [sp, #0x80]
100756afc:     	stur	x8, [x29, #-0x90]
100756b00:     	ldr	x8, [x28]
100756b04:     	subs	x8, x8, #0x1
100756b08:     	str	x8, [x28]
100756b0c:     	b.eq	0x100756bb8 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xf28>
100756b10:     	ldr	x8, [x21]
100756b14:     	subs	x8, x8, #0x1
100756b18:     	str	x8, [x21]
100756b1c:     	ldr	x20, [sp, #0x68]
100756b20:     	b.eq	0x100756bdc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xf4c>
100756b24:     	ldr	x8, [x20]
100756b28:     	subs	x8, x8, #0x1
100756b2c:     	str	x8, [x20]
100756b30:     	b.eq	0x100756bfc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xf6c>
100756b34:     	ldr	x8, [x19]
100756b38:     	subs	x8, x8, #0x1
100756b3c:     	str	x8, [x19]
100756b40:     	b.eq	0x100756c1c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xf8c>
100756b44:     	ldur	x8, [x29, #-0x90]
100756b48:     	ldp	x0, x20, [x23, #0x60]
100756b4c:     	ldr	x19, [x23, #0x70]
100756b50:     	ldur	q0, [x29, #-0xa0]
100756b54:     	str	q0, [x23, #0x60]
100756b58:     	str	x8, [x23, #0x70]
100756b5c:     	cbz	x0, 0x100756b70 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xee0>
100756b60:     	ldr	x8, [x0]
100756b64:     	subs	x8, x8, #0x1
100756b68:     	str	x8, [x0]
100756b6c:     	b.eq	0x100756c50 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xfc0>
100756b70:     	cbz	x20, 0x100756b84 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xef4>
100756b74:     	ldr	x8, [x20]
100756b78:     	subs	x8, x8, #0x1
100756b7c:     	str	x8, [x20]
100756b80:     	b.eq	0x100756c64 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xfd4>
100756b84:     	cbz	x19, 0x100756c78 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xfe8>
100756b88:     	ldr	x8, [x19]
100756b8c:     	subs	x8, x8, #0x1
100756b90:     	str	x8, [x19]
100756b94:     	mov	x0, #0x0                ; =0
100756b98:     	b.ne	0x100756c7c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xfec>
100756b9c:     	ldr	x8, [x19, #0x8]
100756ba0:     	ldr	x8, [x8, #0x30]
100756ba4:     	mov	x20, x0
100756ba8:     	mov	x0, x19
100756bac:     	blr	x8
100756bb0:     	mov	x0, x20
100756bb4:     	b	0x100756c7c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xfec>
100756bb8:     	ldr	x8, [x28, #0x8]
100756bbc:     	ldr	x8, [x8, #0x30]
100756bc0:     	mov	x0, x28
100756bc4:     	blr	x8
100756bc8:     	ldr	x8, [x21]
100756bcc:     	subs	x8, x8, #0x1
100756bd0:     	str	x8, [x21]
100756bd4:     	ldr	x20, [sp, #0x68]
100756bd8:     	b.ne	0x100756b24 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xe94>
100756bdc:     	ldr	x8, [x21, #0x8]
100756be0:     	ldr	x8, [x8, #0x30]
100756be4:     	mov	x0, x21
100756be8:     	blr	x8
100756bec:     	ldr	x8, [x20]
100756bf0:     	subs	x8, x8, #0x1
100756bf4:     	str	x8, [x20]
100756bf8:     	b.ne	0x100756b34 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xea4>
100756bfc:     	ldr	x8, [x20, #0x8]
100756c00:     	ldr	x8, [x8, #0x30]
100756c04:     	mov	x0, x20
100756c08:     	blr	x8
100756c0c:     	ldr	x8, [x19]
100756c10:     	subs	x8, x8, #0x1
100756c14:     	str	x8, [x19]
100756c18:     	b.ne	0x100756b44 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xeb4>
100756c1c:     	ldr	x8, [x19, #0x8]
100756c20:     	ldr	x8, [x8, #0x30]
100756c24:     	mov	x0, x19
100756c28:     	blr	x8
100756c2c:     	b	0x100756b44 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xeb4>
100756c30:     	ldr	x8, [x0, #0x8]
100756c34:     	ldr	x8, [x8, #0x30]
100756c38:     	blr	x8
100756c3c:     	ldr	x8, [x20]
100756c40:     	subs	x8, x8, #0x1
100756c44:     	str	x8, [x20]
100756c48:     	b.ne	0x100756a44 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xdb4>
100756c4c:     	b	0x100756a34 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xda4>
100756c50:     	ldr	x8, [x0, #0x8]
100756c54:     	ldr	x8, [x8, #0x30]
100756c58:     	blr	x8
100756c5c:     	cbnz	x20, 0x100756b74 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xee4>
100756c60:     	b	0x100756b84 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xef4>
100756c64:     	ldr	x8, [x20, #0x8]
100756c68:     	ldr	x8, [x8, #0x30]
100756c6c:     	mov	x0, x20
100756c70:     	blr	x8
100756c74:     	cbnz	x19, 0x100756b88 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xef8>
100756c78:     	mov	x0, #0x0                ; =0
100756c7c:     	ldur	x8, [x29, #-0x60]
100756c80:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100756c84:     	ldr	x9, [x9, #0x10]
100756c88:     	ldr	x9, [x9]
100756c8c:     	cmp	x9, x8
100756c90:     	b.ne	0x100756e3c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x11ac>
100756c94:     	ldp	x29, x30, [sp, #0x150]
100756c98:     	ldp	x20, x19, [sp, #0x140]
100756c9c:     	ldp	x22, x21, [sp, #0x130]
100756ca0:     	ldp	x24, x23, [sp, #0x120]
100756ca4:     	ldp	x26, x25, [sp, #0x110]
100756ca8:     	ldp	x28, x27, [sp, #0x100]
100756cac:     	add	sp, sp, #0x160
100756cb0:     	ret
100756cb4:     	add	x2, x28, #0x8
100756cb8:     	mov	x1, x28
100756cbc:     	bl	0x10249a528 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload.cold.1>
100756cc0:     	b	0x10075656c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x8dc>
100756cc4:     	ldr	x8, [x28, #0x8]
100756cc8:     	ldr	x8, [x8, #0x30]
100756ccc:     	mov	x0, x28
100756cd0:     	blr	x8
100756cd4:     	ldr	x8, [x20]
100756cd8:     	subs	x8, x8, #0x1
100756cdc:     	str	x8, [x20]
100756ce0:     	ldr	x28, [sp, #0x50]
100756ce4:     	b.ne	0x1007561dc <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x54c>
100756ce8:     	ldr	x8, [x20, #0x8]
100756cec:     	ldr	x8, [x8, #0x30]
100756cf0:     	mov	x0, x20
100756cf4:     	blr	x8
100756cf8:     	cbnz	x21, 0x1007561e0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x550>
100756cfc:     	ldr	q0, [x23, #0x60]
100756d00:     	stur	q0, [x29, #-0xa0]
100756d04:     	ldr	x8, [x23, #0x70]
100756d08:     	stur	x8, [x29, #-0x90]
100756d0c:     	stp	xzr, xzr, [x23, #0x68]
100756d10:     	str	xzr, [x23, #0x60]
100756d14:     	mov	w1, #0x19               ; =25
100756d18:     	ldr	x21, [sp, #0x60]
100756d1c:     	mov	x20, x8
100756d20:     	cbnz	x8, 0x100756944 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xcb4>
100756d24:     	b	0x10075644c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7bc>
100756d28:     	ldr	x8, [x27, #0x8]
100756d2c:     	ldr	x8, [x8, #0x30]
100756d30:     	mov	x0, x27
100756d34:     	blr	x8
100756d38:     	ldr	x8, [x26]
100756d3c:     	subs	x8, x8, #0x1
100756d40:     	str	x8, [x26]
100756d44:     	ldr	x21, [sp, #0x68]
100756d48:     	ldr	x22, [sp, #0x48]
100756d4c:     	b.ne	0x10075626c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x5dc>
100756d50:     	ldr	x8, [x26, #0x8]
100756d54:     	ldr	x8, [x8, #0x30]
100756d58:     	mov	x0, x26
100756d5c:     	blr	x8
100756d60:     	ldr	x8, [x25]
100756d64:     	subs	x8, x8, #0x1
100756d68:     	str	x8, [x25]
100756d6c:     	b.ne	0x10075627c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x5ec>
100756d70:     	ldr	x8, [x25, #0x8]
100756d74:     	ldr	x8, [x8, #0x30]
100756d78:     	mov	x0, x25
100756d7c:     	blr	x8
100756d80:     	ldr	x8, [x22]
100756d84:     	subs	x8, x8, #0x1
100756d88:     	str	x8, [x22]
100756d8c:     	b.ne	0x10075628c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x5fc>
100756d90:     	ldr	x8, [x22, #0x8]
100756d94:     	ldr	x8, [x8, #0x30]
100756d98:     	mov	x0, x22
100756d9c:     	blr	x8
100756da0:     	ldr	x8, [x28]
100756da4:     	subs	x8, x8, #0x1
100756da8:     	str	x8, [x28]
100756dac:     	b.ne	0x10075629c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x60c>
100756db0:     	ldr	x8, [x28, #0x8]
100756db4:     	ldr	x8, [x8, #0x30]
100756db8:     	mov	x0, x28
100756dbc:     	blr	x8
100756dc0:     	ldr	x0, [sp, #0x60]
100756dc4:     	ldr	x8, [x0]
100756dc8:     	subs	x8, x8, #0x1
100756dcc:     	str	x8, [x0]
100756dd0:     	b.ne	0x1007562b0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x620>
100756dd4:     	ldr	x8, [x0, #0x8]
100756dd8:     	ldr	x8, [x8, #0x30]
100756ddc:     	blr	x8
100756de0:     	ldr	x8, [x21]
100756de4:     	subs	x8, x8, #0x1
100756de8:     	str	x8, [x21]
100756dec:     	b.ne	0x1007562c0 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x630>
100756df0:     	ldr	x8, [x21, #0x8]
100756df4:     	ldr	x8, [x8, #0x30]
100756df8:     	mov	x0, x21
100756dfc:     	blr	x8
100756e00:     	ldr	x8, [x19]
100756e04:     	subs	x8, x8, #0x1
100756e08:     	str	x8, [x19]
100756e0c:     	mov	x0, x20
100756e10:     	b.ne	0x100756c7c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xfec>
100756e14:     	b	0x100756b9c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xf0c>
100756e18:     	adrp	x8, 0x102600000 <__MergedGlobals.136+0xa38>
100756e1c:     	ldr	x2, [x8, #0x7d0]
100756e20:     	sub	x1, x29, #0xa0
100756e24:     	mov	x0, x23
100756e28:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100756e2c:     	mov	w1, #0x17               ; =23
100756e30:     	ldur	x20, [x29, #-0x90]
100756e34:     	cbnz	x20, 0x100756944 <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0xcb4>
100756e38:     	b	0x10075644c <_impl_backend$services$canvas_collaboration$upload_finalization$$$function__2_commit_upload+0x7bc>
100756e3c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

