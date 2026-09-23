; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.edit_leases
; NOT original source code.

00000001006aefc0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease>:
1006aefc0:     	stp	x28, x27, [sp, #-0x60]!
1006aefc4:     	stp	x26, x25, [sp, #0x10]
1006aefc8:     	stp	x24, x23, [sp, #0x20]
1006aefcc:     	stp	x22, x21, [sp, #0x30]
1006aefd0:     	stp	x20, x19, [sp, #0x40]
1006aefd4:     	stp	x29, x30, [sp, #0x50]
1006aefd8:     	add	x29, sp, #0x50
1006aefdc:     	sub	sp, sp, #0x1b0
1006aefe0:     	mov	x19, x2
1006aefe4:     	mov	x25, x0
1006aefe8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006aefec:     	ldr	x8, [x8, #0x10]
1006aeff0:     	ldr	x8, [x8]
1006aeff4:     	stur	x8, [x29, #-0x60]
1006aeff8:     	ldp	x27, x22, [x2]
1006aeffc:     	ldp	x26, x0, [x2, #0x10]
1006af000:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1006af004:     	stur	x0, [x29, #-0xf0]
1006af008:     	ldr	x0, [x19, #0x20]
1006af00c:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1006af010:     	mov	x28, x0
1006af014:     	ldp	x8, x24, [x19, #0x28]
1006af018:     	str	x8, [sp, #0xd8]
1006af01c:     	ldr	x19, [x19, #0x38]
1006af020:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
1006af024:     	stur	x0, [x29, #-0xe8]
1006af028:     	stp	xzr, xzr, [x29, #-0xa0]
1006af02c:     	stur	xzr, [x29, #-0x90]
1006af030:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006af034:     	ldr	x20, [x8, #0xf90]
1006af038:     	cbz	x20, 0x1006af078 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xb8>
1006af03c:     	ldr	x8, [x20]
1006af040:     	cmp	x8, #0x2
1006af044:     	b.lt	0x1006af054 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x94>
1006af048:     	sub	x8, x8, #0x1
1006af04c:     	str	x8, [x20]
1006af050:     	b	0x1006af078 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xb8>
1006af054:     	ldr	x9, [x20, #0x10]
1006af058:     	cbz	x9, 0x1006af0a0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xe0>
1006af05c:     	subs	x8, x8, #0x1
1006af060:     	str	x8, [x20]
1006af064:     	b.ne	0x1006af078 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xb8>
1006af068:     	ldr	x8, [x20, #0x8]
1006af06c:     	ldr	x8, [x8, #0x30]
1006af070:     	mov	x0, x20
1006af074:     	blr	x8
1006af078:     	adrp	x21, 0x1025fc000 <__MergedGlobals.124+0x580>
1006af07c:     	add	x21, x21, #0xf88
1006af080:     	ldr	x1, [x21]
1006af084:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006af088:     	ldr	x2, [x8, #0x950]
1006af08c:     	mov	x0, x25
1006af090:     	mov	w3, #0x90               ; =144
1006af094:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006af098:     	mov	x20, x0
1006af09c:     	str	x0, [x21, #0x8]
1006af0a0:     	str	x22, [sp, #0xe8]
1006af0a4:     	ldr	x9, [x25, #0x38]
1006af0a8:     	add	x10, x20, #0x58
1006af0ac:     	ldr	x8, [x9, #0x8]
1006af0b0:     	str	x8, [x20, #0x88]
1006af0b4:     	str	x10, [x9, #0x8]
1006af0b8:     	cbz	x8, 0x1006af104 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x144>
1006af0bc:     	ldrb	w9, [x8, #0x45]
1006af0c0:     	cmp	w9, #0x1
1006af0c4:     	b.eq	0x1006af0e4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x124>
1006af0c8:     	ldr	x9, [x8, #0x38]
1006af0cc:     	ldr	x10, [x8, #0x20]
1006af0d0:     	ldrsw	x11, [x10, #0xa8]
1006af0d4:     	add	x10, x10, x11, lsl #1
1006af0d8:     	add	x10, x10, #0xb8
1006af0dc:     	cmp	x9, x10
1006af0e0:     	b.lo	0x1006af104 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x144>
1006af0e4:     	ldr	x9, [x20, #0x80]
1006af0e8:     	cbz	x9, 0x1006af104 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x144>
1006af0ec:     	ldr	x8, [x8, #0x28]
1006af0f0:     	str	x8, [x9, #0x10]
1006af0f4:     	cbz	x8, 0x1006af104 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x144>
1006af0f8:     	ldr	x9, [x8]
1006af0fc:     	add	x9, x9, #0x1
1006af100:     	str	x9, [x8]
1006af104:     	str	wzr, [x20, #0x40]
1006af108:     	ldr	x8, [x20]
1006af10c:     	add	x8, x8, #0x1
1006af110:     	str	x8, [x20]
1006af114:     	adrp	x23, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006af118:     	add	x23, x23, #0xf78
1006af11c:     	ldr	x2, [x23, #0x160]
1006af120:     	mov	x0, x25
1006af124:     	mov	x1, x19
1006af128:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006af12c:     	stp	x26, x27, [sp, #0xf8]
1006af130:     	stur	x25, [x29, #-0xf8]
1006af134:     	str	x24, [sp, #0xd0]
1006af138:     	str	x28, [sp, #0xf0]
1006af13c:     	cbz	x0, 0x1006af530 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x570>
1006af140:     	mov	x22, x0
1006af144:     	mov	w8, #0x8                ; =8
1006af148:     	str	w8, [x20, #0x28]
1006af14c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006af150:     	ldr	x2, [x8, #0xfc8]
1006af154:     	mov	x0, x25
1006af158:     	mov	x1, x22
1006af15c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006af160:     	mov	x21, x0
1006af164:     	ldr	x8, [x22]
1006af168:     	subs	x8, x8, #0x1
1006af16c:     	str	x8, [x22]
1006af170:     	b.eq	0x1006af51c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x55c>
1006af174:     	cbz	x21, 0x1006af530 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x570>
1006af178:     	mov	x0, x25
1006af17c:     	mov	w1, #0x2                ; =2
1006af180:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006af184:     	mov	x22, x0
1006af188:     	str	x21, [x0, #0x18]
1006af18c:     	ldr	x2, [x23, #0x160]
1006af190:     	mov	x0, x25
1006af194:     	mov	x1, x19
1006af198:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006af19c:     	cbz	x0, 0x1006afb8c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xbcc>
1006af1a0:     	mov	x21, x0
1006af1a4:     	mov	w8, #0x8                ; =8
1006af1a8:     	str	w8, [x20, #0x28]
1006af1ac:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006af1b0:     	ldr	x2, [x8, #0xfd0]
1006af1b4:     	mov	x0, x25
1006af1b8:     	mov	x1, x21
1006af1bc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006af1c0:     	mov	x23, x0
1006af1c4:     	ldr	x8, [x21]
1006af1c8:     	subs	x8, x8, #0x1
1006af1cc:     	str	x8, [x21]
1006af1d0:     	b.eq	0x1006afb78 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xbb8>
1006af1d4:     	cbz	x23, 0x1006afb8c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xbcc>
1006af1d8:     	str	x23, [x22, #0x20]
1006af1dc:     	ldr	x8, [x22, #0x8]
1006af1e0:     	ldr	x8, [x8, #0xd8]
1006af1e4:     	cbz	x8, 0x1006afbc8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xc08>
1006af1e8:     	mov	x0, x22
1006af1ec:     	blr	x8
1006af1f0:     	mov	x21, x0
1006af1f4:     	ldr	x8, [x22]
1006af1f8:     	subs	x8, x8, #0x1
1006af1fc:     	str	x8, [x22]
1006af200:     	b.ne	0x1006af214 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x254>
1006af204:     	ldr	x8, [x22, #0x8]
1006af208:     	ldr	x8, [x8, #0x30]
1006af20c:     	mov	x0, x22
1006af210:     	blr	x8
1006af214:     	ldr	x8, [x21, #0x8]
1006af218:     	ldr	x8, [x8, #0xe0]
1006af21c:     	mov	x0, x21
1006af220:     	blr	x8
1006af224:     	str	x0, [sp, #0xb8]
1006af228:     	cbz	x0, 0x1006b0508 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1548>
1006af22c:     	ldr	x8, [x21, #0x8]
1006af230:     	ldr	x8, [x8, #0xe0]
1006af234:     	mov	x0, x21
1006af238:     	blr	x8
1006af23c:     	cbz	x0, 0x1006b051c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x155c>
1006af240:     	mov	x22, x0
1006af244:     	sub	x1, x29, #0xa0
1006af248:     	mov	x0, x25
1006af24c:     	mov	x2, x21
1006af250:     	bl	0x1006b2320 <_UNPACK_ITERATOR_CHECK>
1006af254:     	tbz	w0, #0x0, 0x1006b0530 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1570>
1006af258:     	ldr	x8, [x21]
1006af25c:     	subs	x8, x8, #0x1
1006af260:     	str	x8, [x21]
1006af264:     	b.ne	0x1006af278 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2b8>
1006af268:     	ldr	x8, [x21, #0x8]
1006af26c:     	ldr	x8, [x8, #0x30]
1006af270:     	mov	x0, x21
1006af274:     	blr	x8
1006af278:     	ldr	x8, [sp, #0xb8]
1006af27c:     	ldr	x8, [x8]
1006af280:     	cbnz	x8, 0x1006af294 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2d4>
1006af284:     	ldr	x0, [sp, #0xb8]
1006af288:     	ldr	x8, [x0, #0x8]
1006af28c:     	ldr	x8, [x8, #0x30]
1006af290:     	blr	x8
1006af294:     	ldur	x8, [x29, #-0xe8]
1006af298:     	ldr	x0, [x8, #0x10]
1006af29c:     	str	x22, [x8, #0x10]
1006af2a0:     	ldr	x8, [x22]
1006af2a4:     	add	x8, x8, #0x1
1006af2a8:     	str	x8, [x22]
1006af2ac:     	cbz	x0, 0x1006af2cc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x30c>
1006af2b0:     	ldr	x8, [x0]
1006af2b4:     	subs	x8, x8, #0x1
1006af2b8:     	str	x8, [x0]
1006af2bc:     	b.ne	0x1006af2cc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x30c>
1006af2c0:     	ldr	x8, [x0, #0x8]
1006af2c4:     	ldr	x8, [x8, #0x30]
1006af2c8:     	blr	x8
1006af2cc:     	ldr	x8, [x22]
1006af2d0:     	subs	x8, x8, #0x1
1006af2d4:     	str	x8, [x22]
1006af2d8:     	b.ne	0x1006af2ec <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x32c>
1006af2dc:     	ldr	x8, [x22, #0x8]
1006af2e0:     	ldr	x8, [x8, #0x30]
1006af2e4:     	mov	x0, x22
1006af2e8:     	blr	x8
1006af2ec:     	bl	0x1006b24ac <_module_var_accessor_backend$services$canvas_collaboration$edit_leases$require>
1006af2f0:     	mov	x21, x0
1006af2f4:     	cbz	x0, 0x1006b0620 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1660>
1006af2f8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006af2fc:     	ldr	x1, [x1, #0x230]
1006af300:     	ldr	x0, [sp, #0xb8]
1006af304:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006af308:     	cmn	w0, #0x1
1006af30c:     	b.eq	0x1006afc88 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xcc8>
1006af310:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006af314:     	ldr	x24, [x24, #0x3a0]
1006af318:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006af31c:     	ldr	x8, [x8, #0x380]
1006af320:     	cmp	w0, #0x0
1006af324:     	csel	x22, x8, x24, eq
1006af328:     	mov	x0, x22
1006af32c:     	bl	0x1006b25d0 <_CHECK_IF_TRUE>
1006af330:     	cmp	w0, #0x1
1006af334:     	b.eq	0x1006afccc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xd0c>
1006af338:     	cmn	w0, #0x1
1006af33c:     	b.eq	0x1006afc88 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xcc8>
1006af340:     	ldr	x8, [x22]
1006af344:     	add	x8, x8, #0x1
1006af348:     	str	x8, [x22]
1006af34c:     	mov	w8, #0x9                ; =9
1006af350:     	str	w8, [x20, #0x28]
1006af354:     	stur	x22, [x29, #-0x80]
1006af358:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006af35c:     	add	x8, x8, #0xfe8
1006af360:     	ldr	q0, [x8]
1006af364:     	stur	q0, [x29, #-0x78]
1006af368:     	sub	x2, x29, #0x80
1006af36c:     	mov	x0, x25
1006af370:     	mov	x1, x21
1006af374:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006af378:     	ldr	x8, [x22]
1006af37c:     	subs	x8, x8, #0x1
1006af380:     	str	x8, [x22]
1006af384:     	b.ne	0x1006af3a0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3e0>
1006af388:     	ldr	x8, [x22, #0x8]
1006af38c:     	ldr	x8, [x8, #0x30]
1006af390:     	mov	x21, x0
1006af394:     	mov	x0, x22
1006af398:     	blr	x8
1006af39c:     	mov	x0, x21
1006af3a0:     	cbz	x0, 0x1006afc88 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xcc8>
1006af3a4:     	ldr	x8, [x0]
1006af3a8:     	subs	x8, x8, #0x1
1006af3ac:     	str	x8, [x0]
1006af3b0:     	b.ne	0x1006af3c0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x400>
1006af3b4:     	ldr	x8, [x0, #0x8]
1006af3b8:     	ldr	x8, [x8, #0x30]
1006af3bc:     	blr	x8
1006af3c0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006af3c4:     	ldr	x2, [x8, #0xff8]
1006af3c8:     	mov	x0, x25
1006af3cc:     	mov	x1, x27
1006af3d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006af3d4:     	mov	x22, x0
1006af3d8:     	cbz	x0, 0x1006afeac <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xeec>
1006af3dc:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006af3e0:     	ldr	x2, [x8]
1006af3e4:     	mov	x0, x25
1006af3e8:     	mov	x1, x22
1006af3ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006af3f0:     	mov	x21, x0
1006af3f4:     	ldr	x8, [x22]
1006af3f8:     	subs	x8, x8, #0x1
1006af3fc:     	str	x8, [x22]
1006af400:     	b.ne	0x1006af414 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x454>
1006af404:     	ldr	x8, [x22, #0x8]
1006af408:     	ldr	x8, [x8, #0x30]
1006af40c:     	mov	x0, x22
1006af410:     	blr	x8
1006af414:     	cbz	x21, 0x1006affa4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xfe4>
1006af418:     	mov	x0, x25
1006af41c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006af420:     	mov	x22, x0
1006af424:     	mov	w8, #0xa                ; =10
1006af428:     	str	w8, [x20, #0x28]
1006af42c:     	stp	x26, x0, [x29, #-0x80]
1006af430:     	sub	x2, x29, #0x80
1006af434:     	mov	x0, x25
1006af438:     	mov	x1, x21
1006af43c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006af440:     	ldr	x8, [x21]
1006af444:     	subs	x8, x8, #0x1
1006af448:     	str	x8, [x21]
1006af44c:     	str	x0, [sp, #0xb0]
1006af450:     	b.eq	0x1006affe4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1024>
1006af454:     	ldr	x8, [x22]
1006af458:     	subs	x8, x8, #0x1
1006af45c:     	str	x8, [x22]
1006af460:     	ldr	x9, [sp, #0xb8]
1006af464:     	b.eq	0x1006b0008 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1048>
1006af468:     	cbz	x0, 0x1006b0020 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1060>
1006af46c:     	ldp	x10, x9, [x29, #-0xf0]
1006af470:     	stur	x10, [x29, #-0x80]
1006af474:     	ldr	x8, [x10]
1006af478:     	add	x8, x8, #0x1
1006af47c:     	str	x8, [x10]
1006af480:     	stur	x28, [x29, #-0x78]
1006af484:     	ldr	x8, [x28]
1006af488:     	add	x8, x8, #0x1
1006af48c:     	str	x8, [x28]
1006af490:     	stur	x9, [x29, #-0x70]
1006af494:     	ldr	x8, [x9]
1006af498:     	add	x8, x8, #0x1
1006af49c:     	str	x8, [x9]
1006af4a0:     	sub	x0, x29, #0x80
1006af4a4:     	bl	0x1006b27e4 <_MAKE_FUNCTION_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda>
1006af4a8:     	str	x0, [sp, #0xa8]
1006af4ac:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006af4b0:     	ldr	x2, [x8, #0x18]
1006af4b4:     	mov	x0, x25
1006af4b8:     	mov	x1, x19
1006af4bc:     	bl	0x1006b2838 <_LOOKUP_SUBSCRIPT>
1006af4c0:     	mov	x21, x0
1006af4c4:     	cbz	x0, 0x1006b0060 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x10a0>
1006af4c8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006af4cc:     	ldr	x1, [x8, #0x20]
1006af4d0:     	mov	x0, x21
1006af4d4:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
1006af4d8:     	mov	x22, x0
1006af4dc:     	ldr	x8, [x21]
1006af4e0:     	subs	x8, x8, #0x1
1006af4e4:     	str	x8, [x21]
1006af4e8:     	b.ne	0x1006af4fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x53c>
1006af4ec:     	ldr	x8, [x21, #0x8]
1006af4f0:     	ldr	x8, [x8, #0x30]
1006af4f4:     	mov	x0, x21
1006af4f8:     	blr	x8
1006af4fc:     	cmp	w22, #0x1
1006af500:     	ldr	x23, [sp, #0xd8]
1006af504:     	b.eq	0x1006b0094 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x10d4>
1006af508:     	cmn	w22, #0x1
1006af50c:     	b.ne	0x1006b0244 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1284>
1006af510:     	mov	x28, #0x0               ; =0
1006af514:     	mov	x21, #0x0               ; =0
1006af518:     	b	0x1006b0064 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x10a4>
1006af51c:     	ldr	x8, [x22, #0x8]
1006af520:     	ldr	x8, [x8, #0x30]
1006af524:     	mov	x0, x22
1006af528:     	blr	x8
1006af52c:     	cbnz	x21, 0x1006af178 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1b8>
1006af530:     	ldr	q0, [x25, #0x60]
1006af534:     	stur	q0, [x29, #-0xa0]
1006af538:     	ldr	x8, [x25, #0x70]
1006af53c:     	stur	x8, [x29, #-0x90]
1006af540:     	stp	xzr, xzr, [x25, #0x68]
1006af544:     	str	xzr, [x25, #0x60]
1006af548:     	ldur	q0, [x29, #-0xa0]
1006af54c:     	stur	q0, [x29, #-0xc0]
1006af550:     	ldur	x8, [x29, #-0x90]
1006af554:     	stur	x8, [x29, #-0xb0]
1006af558:     	mov	x28, #0x0               ; =0
1006af55c:     	mov	x21, #0x0               ; =0
1006af560:     	mov	x27, #0x0               ; =0
1006af564:     	mov	x26, #0x0               ; =0
1006af568:     	mov	x22, #0x0               ; =0
1006af56c:     	mov	x12, #0x0               ; =0
1006af570:     	mov	x11, #0x0               ; =0
1006af574:     	mov	x10, #0x0               ; =0
1006af578:     	mov	x9, #0x0                ; =0
1006af57c:     	ldur	q0, [x29, #-0xc0]
1006af580:     	stur	q0, [x29, #-0xa0]
1006af584:     	ldur	x8, [x29, #-0xb0]
1006af588:     	stur	x8, [x29, #-0x90]
1006af58c:     	mov	w1, #0x8                ; =8
1006af590:     	str	x19, [sp, #0xe0]
1006af594:     	ldur	x24, [x29, #-0x90]
1006af598:     	cbz	x24, 0x1006af5ec <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x62c>
1006af59c:     	ldr	x8, [x24, #0x18]
1006af5a0:     	cmp	x8, x20
1006af5a4:     	b.eq	0x1006af668 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x6a8>
1006af5a8:     	str	x12, [sp, #0xc0]
1006af5ac:     	mov	x0, x20
1006af5b0:     	mov	x23, x22
1006af5b4:     	mov	x22, x28
1006af5b8:     	mov	x25, x26
1006af5bc:     	mov	x19, x27
1006af5c0:     	mov	x26, x11
1006af5c4:     	mov	x28, x10
1006af5c8:     	mov	x27, x9
1006af5cc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006af5d0:     	str	x24, [x0, #0x10]
1006af5d4:     	ldr	x8, [x24]
1006af5d8:     	add	x8, x8, #0x1
1006af5dc:     	str	x8, [x24]
1006af5e0:     	ldur	x8, [x29, #-0x90]
1006af5e4:     	cbnz	x8, 0x1006af61c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x65c>
1006af5e8:     	b	0x1006af644 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x684>
1006af5ec:     	str	x12, [sp, #0xc0]
1006af5f0:     	mov	x0, x20
1006af5f4:     	mov	x23, x22
1006af5f8:     	mov	x22, x28
1006af5fc:     	mov	x25, x26
1006af600:     	mov	x19, x27
1006af604:     	mov	x26, x11
1006af608:     	mov	x28, x10
1006af60c:     	mov	x27, x9
1006af610:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006af614:     	ldur	x8, [x29, #-0x90]
1006af618:     	cbz	x8, 0x1006af644 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x684>
1006af61c:     	ldr	x9, [x8]
1006af620:     	subs	x9, x9, #0x1
1006af624:     	str	x9, [x8]
1006af628:     	b.ne	0x1006af644 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x684>
1006af62c:     	ldr	x9, [x8, #0x8]
1006af630:     	ldr	x9, [x9, #0x30]
1006af634:     	mov	x24, x0
1006af638:     	mov	x0, x8
1006af63c:     	blr	x9
1006af640:     	mov	x0, x24
1006af644:     	stur	x0, [x29, #-0x90]
1006af648:     	mov	x9, x27
1006af64c:     	mov	x10, x28
1006af650:     	mov	x11, x26
1006af654:     	mov	x27, x19
1006af658:     	mov	x26, x25
1006af65c:     	mov	x28, x22
1006af660:     	mov	x22, x23
1006af664:     	ldr	x12, [sp, #0xc0]
1006af668:     	stp	x28, x21, [sp, #0xc0]
1006af66c:     	stp	x21, x28, [sp, #0x80]
1006af670:     	mov	x19, x27
1006af674:     	stp	x26, x27, [sp, #0x70]
1006af678:     	mov	x25, x26
1006af67c:     	stp	x12, x22, [sp, #0x60]
1006af680:     	mov	x23, x12
1006af684:     	mov	x26, x11
1006af688:     	stp	x10, x11, [sp, #0x50]
1006af68c:     	mov	x28, x10
1006af690:     	ldur	x8, [x29, #-0xe8]
1006af694:     	stp	x9, x8, [sp, #0x40]
1006af698:     	mov	x27, x9
1006af69c:     	ldp	x24, x8, [sp, #0xd8]
1006af6a0:     	ldr	x21, [sp, #0xd0]
1006af6a4:     	stp	x21, x8, [sp, #0x30]
1006af6a8:     	ldr	x8, [sp, #0xf0]
1006af6ac:     	stp	x8, x24, [sp, #0x20]
1006af6b0:     	ldur	x11, [x29, #-0xf0]
1006af6b4:     	ldr	x8, [sp, #0xf8]
1006af6b8:     	stp	x8, x11, [sp, #0x10]
1006af6bc:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1006af6c0:     	add	x1, x1, #0x29f
1006af6c4:     	ldr	x11, [sp, #0xe8]
1006af6c8:     	ldr	x8, [sp, #0x100]
1006af6cc:     	stp	x8, x11, [sp]
1006af6d0:     	mov	x0, x20
1006af6d4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006af6d8:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
1006af6dc:     	ldr	x0, [x9, #0xf90]
1006af6e0:     	cmp	x20, x0
1006af6e4:     	b.ne	0x1006af70c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x74c>
1006af6e8:     	ldr	x8, [x0]
1006af6ec:     	subs	x8, x8, #0x1
1006af6f0:     	str	x8, [x0]
1006af6f4:     	b.ne	0x1006af708 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x748>
1006af6f8:     	ldr	x8, [x0, #0x8]
1006af6fc:     	ldr	x8, [x8, #0x30]
1006af700:     	blr	x8
1006af704:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
1006af708:     	str	xzr, [x9, #0xf90]
1006af70c:     	ldur	x8, [x29, #-0xf8]
1006af710:     	ldr	x8, [x8, #0x38]
1006af714:     	ldr	x9, [x8, #0x8]
1006af718:     	ldp	x20, x9, [x9, #0x28]
1006af71c:     	str	x9, [x8, #0x8]
1006af720:     	mov	w8, #-0x1               ; =-1
1006af724:     	str	w8, [x20, #0x40]
1006af728:     	ldr	x0, [x20, #0x10]
1006af72c:     	cbz	x0, 0x1006af744 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x784>
1006af730:     	str	xzr, [x20, #0x10]
1006af734:     	ldr	x8, [x0]
1006af738:     	subs	x8, x8, #0x1
1006af73c:     	str	x8, [x0]
1006af740:     	b.eq	0x1006afb34 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xb74>
1006af744:     	ldr	x8, [x20]
1006af748:     	subs	x8, x8, #0x1
1006af74c:     	str	x8, [x20]
1006af750:     	b.ne	0x1006af764 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x7a4>
1006af754:     	ldr	x8, [x20, #0x8]
1006af758:     	ldr	x8, [x8, #0x30]
1006af75c:     	mov	x0, x20
1006af760:     	blr	x8
1006af764:     	str	xzr, [x20, #0x88]
1006af768:     	ldur	q0, [x29, #-0xa0]
1006af76c:     	stur	q0, [x29, #-0xe0]
1006af770:     	ldur	x8, [x29, #-0x90]
1006af774:     	stur	x8, [x29, #-0xd0]
1006af778:     	stp	xzr, xzr, [x29, #-0xa0]
1006af77c:     	stur	xzr, [x29, #-0x90]
1006af780:     	ldur	x0, [x29, #-0xf0]
1006af784:     	ldr	x8, [x0]
1006af788:     	subs	x8, x8, #0x1
1006af78c:     	str	x8, [x0]
1006af790:     	b.eq	0x1006af7b4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x7f4>
1006af794:     	ldr	x0, [sp, #0xf0]
1006af798:     	ldr	x8, [x0]
1006af79c:     	subs	x8, x8, #0x1
1006af7a0:     	str	x8, [x0]
1006af7a4:     	ldur	x20, [x29, #-0xe8]
1006af7a8:     	b.eq	0x1006af7d8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x818>
1006af7ac:     	cbnz	x27, 0x1006af7e8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x828>
1006af7b0:     	b	0x1006af7f8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x838>
1006af7b4:     	ldr	x8, [x0, #0x8]
1006af7b8:     	ldr	x8, [x8, #0x30]
1006af7bc:     	blr	x8
1006af7c0:     	ldr	x0, [sp, #0xf0]
1006af7c4:     	ldr	x8, [x0]
1006af7c8:     	subs	x8, x8, #0x1
1006af7cc:     	str	x8, [x0]
1006af7d0:     	ldur	x20, [x29, #-0xe8]
1006af7d4:     	b.ne	0x1006af7ac <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x7ec>
1006af7d8:     	ldr	x8, [x0, #0x8]
1006af7dc:     	ldr	x8, [x8, #0x30]
1006af7e0:     	blr	x8
1006af7e4:     	cbz	x27, 0x1006af7f8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x838>
1006af7e8:     	ldr	x8, [x27]
1006af7ec:     	subs	x8, x8, #0x1
1006af7f0:     	str	x8, [x27]
1006af7f4:     	b.eq	0x1006afb54 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xb94>
1006af7f8:     	ldr	x8, [x20]
1006af7fc:     	subs	x8, x8, #0x1
1006af800:     	str	x8, [x20]
1006af804:     	b.ne	0x1006af818 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x858>
1006af808:     	ldr	x8, [x20, #0x8]
1006af80c:     	ldr	x8, [x8, #0x30]
1006af810:     	mov	x0, x20
1006af814:     	blr	x8
1006af818:     	cbz	x28, 0x1006af83c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x87c>
1006af81c:     	ldr	x8, [x28]
1006af820:     	subs	x8, x8, #0x1
1006af824:     	str	x8, [x28]
1006af828:     	b.ne	0x1006af83c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x87c>
1006af82c:     	ldr	x8, [x28, #0x8]
1006af830:     	ldr	x8, [x8, #0x30]
1006af834:     	mov	x0, x28
1006af838:     	blr	x8
1006af83c:     	cbz	x26, 0x1006af860 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x8a0>
1006af840:     	ldr	x8, [x26]
1006af844:     	subs	x8, x8, #0x1
1006af848:     	str	x8, [x26]
1006af84c:     	b.ne	0x1006af860 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x8a0>
1006af850:     	ldr	x8, [x26, #0x8]
1006af854:     	ldr	x8, [x8, #0x30]
1006af858:     	mov	x0, x26
1006af85c:     	blr	x8
1006af860:     	cbz	x23, 0x1006af884 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x8c4>
1006af864:     	ldr	x8, [x23]
1006af868:     	subs	x8, x8, #0x1
1006af86c:     	str	x8, [x23]
1006af870:     	b.ne	0x1006af884 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x8c4>
1006af874:     	ldr	x8, [x23, #0x8]
1006af878:     	ldr	x8, [x8, #0x30]
1006af87c:     	mov	x0, x23
1006af880:     	blr	x8
1006af884:     	cbz	x22, 0x1006af8a8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x8e8>
1006af888:     	ldr	x8, [x22]
1006af88c:     	subs	x8, x8, #0x1
1006af890:     	str	x8, [x22]
1006af894:     	b.ne	0x1006af8a8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x8e8>
1006af898:     	ldr	x8, [x22, #0x8]
1006af89c:     	ldr	x8, [x8, #0x30]
1006af8a0:     	mov	x0, x22
1006af8a4:     	blr	x8
1006af8a8:     	ldr	x22, [sp, #0xe8]
1006af8ac:     	cbz	x25, 0x1006af8d0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x910>
1006af8b0:     	ldr	x8, [x25]
1006af8b4:     	subs	x8, x8, #0x1
1006af8b8:     	str	x8, [x25]
1006af8bc:     	b.ne	0x1006af8d0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x910>
1006af8c0:     	ldr	x8, [x25, #0x8]
1006af8c4:     	ldr	x8, [x8, #0x30]
1006af8c8:     	mov	x0, x25
1006af8cc:     	blr	x8
1006af8d0:     	ldr	x20, [sp, #0xf8]
1006af8d4:     	ldur	x25, [x29, #-0xf8]
1006af8d8:     	cbz	x19, 0x1006af8fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x93c>
1006af8dc:     	ldr	x8, [x19]
1006af8e0:     	subs	x8, x8, #0x1
1006af8e4:     	str	x8, [x19]
1006af8e8:     	b.ne	0x1006af8fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x93c>
1006af8ec:     	ldr	x8, [x19, #0x8]
1006af8f0:     	ldr	x8, [x8, #0x30]
1006af8f4:     	mov	x0, x19
1006af8f8:     	blr	x8
1006af8fc:     	ldr	x26, [sp, #0x100]
1006af900:     	ldr	x19, [sp, #0xe0]
1006af904:     	ldr	x0, [sp, #0xc8]
1006af908:     	cbz	x0, 0x1006af928 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x968>
1006af90c:     	ldr	x8, [x0]
1006af910:     	subs	x8, x8, #0x1
1006af914:     	str	x8, [x0]
1006af918:     	b.ne	0x1006af928 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x968>
1006af91c:     	ldr	x8, [x0, #0x8]
1006af920:     	ldr	x8, [x8, #0x30]
1006af924:     	blr	x8
1006af928:     	ldr	x0, [sp, #0xc0]
1006af92c:     	cbz	x0, 0x1006af94c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x98c>
1006af930:     	ldr	x8, [x0]
1006af934:     	subs	x8, x8, #0x1
1006af938:     	str	x8, [x0]
1006af93c:     	b.ne	0x1006af94c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x98c>
1006af940:     	ldr	x8, [x0, #0x8]
1006af944:     	ldr	x8, [x8, #0x30]
1006af948:     	blr	x8
1006af94c:     	ldur	q0, [x29, #-0xe0]
1006af950:     	stur	q0, [x29, #-0xa0]
1006af954:     	ldur	x8, [x29, #-0xd0]
1006af958:     	stur	x8, [x29, #-0x90]
1006af95c:     	ldr	x8, [x26]
1006af960:     	subs	x8, x8, #0x1
1006af964:     	str	x8, [x26]
1006af968:     	b.eq	0x1006afa80 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xac0>
1006af96c:     	ldr	x8, [x22]
1006af970:     	subs	x8, x8, #0x1
1006af974:     	str	x8, [x22]
1006af978:     	b.eq	0x1006afaa0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xae0>
1006af97c:     	ldr	x8, [x20]
1006af980:     	subs	x8, x8, #0x1
1006af984:     	str	x8, [x20]
1006af988:     	b.eq	0x1006afac0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xb00>
1006af98c:     	ldr	x8, [x24]
1006af990:     	subs	x8, x8, #0x1
1006af994:     	str	x8, [x24]
1006af998:     	b.eq	0x1006afae0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xb20>
1006af99c:     	ldr	x8, [x21]
1006af9a0:     	subs	x8, x8, #0x1
1006af9a4:     	str	x8, [x21]
1006af9a8:     	b.eq	0x1006afb00 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xb40>
1006af9ac:     	ldr	x8, [x19]
1006af9b0:     	subs	x8, x8, #0x1
1006af9b4:     	str	x8, [x19]
1006af9b8:     	b.eq	0x1006afb20 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xb60>
1006af9bc:     	ldur	x8, [x29, #-0x90]
1006af9c0:     	ldp	x0, x20, [x25, #0x60]
1006af9c4:     	ldr	x19, [x25, #0x70]
1006af9c8:     	ldur	q0, [x29, #-0xa0]
1006af9cc:     	str	q0, [x25, #0x60]
1006af9d0:     	str	x8, [x25, #0x70]
1006af9d4:     	cbz	x0, 0x1006af9f4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xa34>
1006af9d8:     	ldr	x8, [x0]
1006af9dc:     	subs	x8, x8, #0x1
1006af9e0:     	str	x8, [x0]
1006af9e4:     	b.ne	0x1006af9f4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xa34>
1006af9e8:     	ldr	x8, [x0, #0x8]
1006af9ec:     	ldr	x8, [x8, #0x30]
1006af9f0:     	blr	x8
1006af9f4:     	cbz	x20, 0x1006afa18 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xa58>
1006af9f8:     	ldr	x8, [x20]
1006af9fc:     	subs	x8, x8, #0x1
1006afa00:     	str	x8, [x20]
1006afa04:     	b.ne	0x1006afa18 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xa58>
1006afa08:     	ldr	x8, [x20, #0x8]
1006afa0c:     	ldr	x8, [x8, #0x30]
1006afa10:     	mov	x0, x20
1006afa14:     	blr	x8
1006afa18:     	mov	x0, #0x0                ; =0
1006afa1c:     	cbz	x19, 0x1006afa48 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xa88>
1006afa20:     	ldr	x8, [x19]
1006afa24:     	subs	x8, x8, #0x1
1006afa28:     	str	x8, [x19]
1006afa2c:     	b.ne	0x1006afa48 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xa88>
1006afa30:     	ldr	x8, [x19, #0x8]
1006afa34:     	ldr	x8, [x8, #0x30]
1006afa38:     	mov	x20, x0
1006afa3c:     	mov	x0, x19
1006afa40:     	blr	x8
1006afa44:     	mov	x0, x20
1006afa48:     	ldur	x8, [x29, #-0x60]
1006afa4c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006afa50:     	ldr	x9, [x9, #0x10]
1006afa54:     	ldr	x9, [x9]
1006afa58:     	cmp	x9, x8
1006afa5c:     	b.ne	0x1006b11c8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2208>
1006afa60:     	add	sp, sp, #0x1b0
1006afa64:     	ldp	x29, x30, [sp, #0x50]
1006afa68:     	ldp	x20, x19, [sp, #0x40]
1006afa6c:     	ldp	x22, x21, [sp, #0x30]
1006afa70:     	ldp	x24, x23, [sp, #0x20]
1006afa74:     	ldp	x26, x25, [sp, #0x10]
1006afa78:     	ldp	x28, x27, [sp], #0x60
1006afa7c:     	ret
1006afa80:     	ldr	x8, [x26, #0x8]
1006afa84:     	ldr	x8, [x8, #0x30]
1006afa88:     	mov	x0, x26
1006afa8c:     	blr	x8
1006afa90:     	ldr	x8, [x22]
1006afa94:     	subs	x8, x8, #0x1
1006afa98:     	str	x8, [x22]
1006afa9c:     	b.ne	0x1006af97c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x9bc>
1006afaa0:     	ldr	x8, [x22, #0x8]
1006afaa4:     	ldr	x8, [x8, #0x30]
1006afaa8:     	mov	x0, x22
1006afaac:     	blr	x8
1006afab0:     	ldr	x8, [x20]
1006afab4:     	subs	x8, x8, #0x1
1006afab8:     	str	x8, [x20]
1006afabc:     	b.ne	0x1006af98c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x9cc>
1006afac0:     	ldr	x8, [x20, #0x8]
1006afac4:     	ldr	x8, [x8, #0x30]
1006afac8:     	mov	x0, x20
1006afacc:     	blr	x8
1006afad0:     	ldr	x8, [x24]
1006afad4:     	subs	x8, x8, #0x1
1006afad8:     	str	x8, [x24]
1006afadc:     	b.ne	0x1006af99c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x9dc>
1006afae0:     	ldr	x8, [x24, #0x8]
1006afae4:     	ldr	x8, [x8, #0x30]
1006afae8:     	mov	x0, x24
1006afaec:     	blr	x8
1006afaf0:     	ldr	x8, [x21]
1006afaf4:     	subs	x8, x8, #0x1
1006afaf8:     	str	x8, [x21]
1006afafc:     	b.ne	0x1006af9ac <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x9ec>
1006afb00:     	ldr	x8, [x21, #0x8]
1006afb04:     	ldr	x8, [x8, #0x30]
1006afb08:     	mov	x0, x21
1006afb0c:     	blr	x8
1006afb10:     	ldr	x8, [x19]
1006afb14:     	subs	x8, x8, #0x1
1006afb18:     	str	x8, [x19]
1006afb1c:     	b.ne	0x1006af9bc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x9fc>
1006afb20:     	ldr	x8, [x19, #0x8]
1006afb24:     	ldr	x8, [x8, #0x30]
1006afb28:     	mov	x0, x19
1006afb2c:     	blr	x8
1006afb30:     	b	0x1006af9bc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x9fc>
1006afb34:     	ldr	x8, [x0, #0x8]
1006afb38:     	ldr	x8, [x8, #0x30]
1006afb3c:     	blr	x8
1006afb40:     	ldr	x8, [x20]
1006afb44:     	subs	x8, x8, #0x1
1006afb48:     	str	x8, [x20]
1006afb4c:     	b.ne	0x1006af764 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x7a4>
1006afb50:     	b	0x1006af754 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x794>
1006afb54:     	ldr	x8, [x27, #0x8]
1006afb58:     	ldr	x8, [x8, #0x30]
1006afb5c:     	mov	x0, x27
1006afb60:     	blr	x8
1006afb64:     	ldr	x8, [x20]
1006afb68:     	subs	x8, x8, #0x1
1006afb6c:     	str	x8, [x20]
1006afb70:     	b.ne	0x1006af818 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x858>
1006afb74:     	b	0x1006af808 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x848>
1006afb78:     	ldr	x8, [x21, #0x8]
1006afb7c:     	ldr	x8, [x8, #0x30]
1006afb80:     	mov	x0, x21
1006afb84:     	blr	x8
1006afb88:     	cbnz	x23, 0x1006af1d8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x218>
1006afb8c:     	ldr	q0, [x25, #0x60]
1006afb90:     	stur	q0, [x29, #-0xa0]
1006afb94:     	ldr	x8, [x25, #0x70]
1006afb98:     	stur	x8, [x29, #-0x90]
1006afb9c:     	stp	xzr, xzr, [x25, #0x68]
1006afba0:     	str	xzr, [x25, #0x60]
1006afba4:     	ldr	x8, [x22]
1006afba8:     	subs	x8, x8, #0x1
1006afbac:     	str	x8, [x22]
1006afbb0:     	b.ne	0x1006af548 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x588>
1006afbb4:     	ldr	x8, [x22, #0x8]
1006afbb8:     	ldr	x8, [x8, #0x30]
1006afbbc:     	mov	x0, x22
1006afbc0:     	blr	x8
1006afbc4:     	b	0x1006af548 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x588>
1006afbc8:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006afbcc:     	ldr	x23, [x23, #0x288]
1006afbd0:     	ldr	x8, [x23, #0xa8]
1006afbd4:     	lsr	x9, x8, #10
1006afbd8:     	and	x9, x9, #0x10
1006afbdc:     	and	x8, x8, #0x10
1006afbe0:     	add	x21, x9, x8
1006afbe4:     	ldr	x8, [x23, #0x20]
1006afbe8:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1006afbec:     	add	x9, x9, #0x308
1006afbf0:     	ldr	x9, [x9]
1006afbf4:     	add	x1, x21, x8
1006afbf8:     	mov	x0, #0x0                ; =0
1006afbfc:     	blr	x9
1006afc00:     	add	x21, x0, x21
1006afc04:     	stp	xzr, xzr, [x0]
1006afc08:     	mov	x0, x21
1006afc0c:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1006afc10:     	str	x23, [x21, #0x8]
1006afc14:     	ldrb	w8, [x23, #0xa9]
1006afc18:     	tbz	w8, #0x1, 0x1006afc28 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xc68>
1006afc1c:     	ldr	x8, [x23]
1006afc20:     	add	x8, x8, #0x1
1006afc24:     	str	x8, [x23]
1006afc28:     	mov	w8, #0x1                ; =1
1006afc2c:     	str	x8, [x21]
1006afc30:     	str	xzr, [x21, #0x10]
1006afc34:     	ldr	x8, [x22]
1006afc38:     	add	x8, x8, #0x1
1006afc3c:     	str	x8, [x22]
1006afc40:     	str	x22, [x21, #0x18]
1006afc44:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006afc48:     	ldr	x9, [x9, #0x358]
1006afc4c:     	sub	x10, x21, #0x10
1006afc50:     	ldr	x9, [x9, #0x270]
1006afc54:     	ldr	x9, [x9, #0x10]
1006afc58:     	ldr	x9, [x9, #0x2e8]
1006afc5c:     	ldr	x11, [x9, #0x8]
1006afc60:     	str	x10, [x11]
1006afc64:     	ldur	x12, [x21, #-0x8]
1006afc68:     	and	x12, x12, #0x3
1006afc6c:     	orr	x11, x12, x11
1006afc70:     	stp	x9, x11, [x21, #-0x10]
1006afc74:     	str	x10, [x9, #0x8]
1006afc78:     	subs	x8, x8, #0x1
1006afc7c:     	str	x8, [x22]
1006afc80:     	b.ne	0x1006af214 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x254>
1006afc84:     	b	0x1006af204 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x244>
1006afc88:     	mov	x28, #0x0               ; =0
1006afc8c:     	mov	x21, #0x0               ; =0
1006afc90:     	mov	x27, #0x0               ; =0
1006afc94:     	mov	x26, #0x0               ; =0
1006afc98:     	mov	x22, #0x0               ; =0
1006afc9c:     	mov	x12, #0x0               ; =0
1006afca0:     	mov	x11, #0x0               ; =0
1006afca4:     	mov	x10, #0x0               ; =0
1006afca8:     	ldr	q0, [x25, #0x60]
1006afcac:     	stur	q0, [x29, #-0xa0]
1006afcb0:     	ldr	x8, [x25, #0x70]
1006afcb4:     	stur	x8, [x29, #-0x90]
1006afcb8:     	stp	xzr, xzr, [x25, #0x68]
1006afcbc:     	str	xzr, [x25, #0x60]
1006afcc0:     	mov	w1, #0x9                ; =9
1006afcc4:     	ldr	x9, [sp, #0xb8]
1006afcc8:     	b	0x1006af590 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x5d0>
1006afccc:     	mov	x0, x25
1006afcd0:     	ldr	x1, [sp, #0xb8]
1006afcd4:     	bl	0x10256fa2c <_BUILTIN_LEN>
1006afcd8:     	cbz	x0, 0x1006afe84 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xec4>
1006afcdc:     	mov	x23, x0
1006afce0:     	mov	x1, #0x0                ; =0
1006afce4:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
1006afce8:     	cmp	w0, #0x0
1006afcec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006afcf0:     	ldr	x8, [x8, #0x380]
1006afcf4:     	csel	x22, x24, x8, ne
1006afcf8:     	mov	x0, x22
1006afcfc:     	bl	0x1006b25d0 <_CHECK_IF_TRUE>
1006afd00:     	cmn	w0, #0x1
1006afd04:     	b.eq	0x1006afec0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xf00>
1006afd08:     	cbz	w0, 0x1006afd28 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xd68>
1006afd0c:     	mov	x0, x23
1006afd10:     	mov	w1, #0x3e8              ; =1000
1006afd14:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
1006afd18:     	cmp	w0, #0x0
1006afd1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006afd20:     	ldr	x8, [x8, #0x380]
1006afd24:     	csel	x22, x24, x8, ne
1006afd28:     	ldr	x8, [x22]
1006afd2c:     	add	x8, x8, #0x1
1006afd30:     	str	x8, [x22]
1006afd34:     	ldr	x8, [x23]
1006afd38:     	subs	x8, x8, #0x1
1006afd3c:     	str	x8, [x23]
1006afd40:     	b.ne	0x1006afd54 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xd94>
1006afd44:     	ldr	x8, [x23, #0x8]
1006afd48:     	ldr	x8, [x8, #0x30]
1006afd4c:     	mov	x0, x23
1006afd50:     	blr	x8
1006afd54:     	mov	x0, x22
1006afd58:     	bl	0x1006b25d0 <_CHECK_IF_TRUE>
1006afd5c:     	cmn	w0, #0x1
1006afd60:     	b.eq	0x1006aff3c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xf7c>
1006afd64:     	cmp	w0, #0x1
1006afd68:     	b.ne	0x1006af34c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x38c>
1006afd6c:     	ldr	x8, [x22]
1006afd70:     	subs	x8, x8, #0x1
1006afd74:     	str	x8, [x22]
1006afd78:     	b.ne	0x1006afd8c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xdcc>
1006afd7c:     	ldr	x8, [x22, #0x8]
1006afd80:     	ldr	x8, [x8, #0x30]
1006afd84:     	mov	x0, x22
1006afd88:     	blr	x8
1006afd8c:     	ldr	x0, [sp, #0xb8]
1006afd90:     	bl	0x1024953cc <_MAKE_ITERATOR>
1006afd94:     	mov	x22, x0
1006afd98:     	cbz	x0, 0x1006afe70 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xeb0>
1006afd9c:     	mov	x0, x22
1006afda0:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
1006afda4:     	stur	x0, [x29, #-0x80]
1006afda8:     	sub	x0, x29, #0x80
1006afdac:     	bl	0x1006b2690 <_MAKE_GENERATOR_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$genexpr__1_genexpr>
1006afdb0:     	mov	x23, x0
1006afdb4:     	ldr	x8, [x22]
1006afdb8:     	subs	x8, x8, #0x1
1006afdbc:     	str	x8, [x22]
1006afdc0:     	b.ne	0x1006afdd4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xe14>
1006afdc4:     	ldr	x8, [x22, #0x8]
1006afdc8:     	ldr	x8, [x8, #0x30]
1006afdcc:     	mov	x0, x22
1006afdd0:     	blr	x8
1006afdd4:     	mov	x0, x25
1006afdd8:     	mov	x1, x23
1006afddc:     	bl	0x10256f960 <_BUILTIN_ALL>
1006afde0:     	mov	x22, x0
1006afde4:     	ldr	x8, [x23]
1006afde8:     	subs	x8, x8, #0x1
1006afdec:     	str	x8, [x23]
1006afdf0:     	b.ne	0x1006afe04 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xe44>
1006afdf4:     	ldr	x8, [x23, #0x8]
1006afdf8:     	ldr	x8, [x8, #0x30]
1006afdfc:     	mov	x0, x23
1006afe00:     	blr	x8
1006afe04:     	cbz	x22, 0x1006afe70 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xeb0>
1006afe08:     	mov	x0, x22
1006afe0c:     	bl	0x1006b25d0 <_CHECK_IF_TRUE>
1006afe10:     	cmp	w0, #0x1
1006afe14:     	b.ne	0x1006b0610 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1650>
1006afe18:     	ldr	x8, [x22]
1006afe1c:     	subs	x8, x8, #0x1
1006afe20:     	str	x8, [x22]
1006afe24:     	b.ne	0x1006afe38 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xe78>
1006afe28:     	ldr	x8, [x22, #0x8]
1006afe2c:     	ldr	x8, [x8, #0x30]
1006afe30:     	mov	x0, x22
1006afe34:     	blr	x8
1006afe38:     	bl	0x1006b26c0 <_module_var_accessor_backend$services$canvas_collaboration$edit_leases$valid_id>
1006afe3c:     	cbz	x0, 0x1006b15e8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2628>
1006afe40:     	mov	x1, x0
1006afe44:     	ldur	x8, [x29, #-0xe8]
1006afe48:     	ldr	x2, [x8, #0x10]
1006afe4c:     	mov	w8, #0x9                ; =9
1006afe50:     	str	w8, [x20, #0x28]
1006afe54:     	ldur	x25, [x29, #-0xf8]
1006afe58:     	mov	x0, x25
1006afe5c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006afe60:     	mov	x22, x0
1006afe64:     	ldp	x26, x27, [sp, #0xf8]
1006afe68:     	ldr	x28, [sp, #0xf0]
1006afe6c:     	cbnz	x0, 0x1006af34c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x38c>
1006afe70:     	mov	x28, #0x0               ; =0
1006afe74:     	mov	x21, #0x0               ; =0
1006afe78:     	mov	x27, #0x0               ; =0
1006afe7c:     	mov	x26, #0x0               ; =0
1006afe80:     	b	0x1006afc9c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xcdc>
1006afe84:     	ldr	q0, [x25, #0x60]
1006afe88:     	stur	q0, [x29, #-0xa0]
1006afe8c:     	ldr	x8, [x25, #0x70]
1006afe90:     	stur	x8, [x29, #-0x90]
1006afe94:     	stp	xzr, xzr, [x25, #0x68]
1006afe98:     	str	xzr, [x25, #0x60]
1006afe9c:     	stur	x8, [x29, #-0x70]
1006afea0:     	ldur	q0, [x29, #-0xa0]
1006afea4:     	stur	q0, [x29, #-0x80]
1006afea8:     	b	0x1006aff08 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xf48>
1006afeac:     	mov	x28, #0x0               ; =0
1006afeb0:     	mov	x21, #0x0               ; =0
1006afeb4:     	mov	x27, #0x0               ; =0
1006afeb8:     	mov	x26, #0x0               ; =0
1006afebc:     	b	0x1006affb4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xff4>
1006afec0:     	ldr	q0, [x25, #0x60]
1006afec4:     	stur	q0, [x29, #-0xa0]
1006afec8:     	ldr	x8, [x25, #0x70]
1006afecc:     	stp	xzr, xzr, [x25, #0x68]
1006afed0:     	str	xzr, [x25, #0x60]
1006afed4:     	stur	x8, [x29, #-0x70]
1006afed8:     	ldur	q0, [x29, #-0xa0]
1006afedc:     	stur	q0, [x29, #-0x80]
1006afee0:     	stp	xzr, xzr, [x29, #-0x98]
1006afee4:     	stur	xzr, [x29, #-0xa0]
1006afee8:     	ldr	x8, [x23]
1006afeec:     	subs	x8, x8, #0x1
1006afef0:     	str	x8, [x23]
1006afef4:     	b.ne	0x1006aff08 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xf48>
1006afef8:     	ldr	x8, [x23, #0x8]
1006afefc:     	ldr	x8, [x8, #0x30]
1006aff00:     	mov	x0, x23
1006aff04:     	blr	x8
1006aff08:     	mov	x28, #0x0               ; =0
1006aff0c:     	mov	x21, #0x0               ; =0
1006aff10:     	mov	x27, #0x0               ; =0
1006aff14:     	mov	x26, #0x0               ; =0
1006aff18:     	mov	x22, #0x0               ; =0
1006aff1c:     	mov	x12, #0x0               ; =0
1006aff20:     	mov	x11, #0x0               ; =0
1006aff24:     	mov	x10, #0x0               ; =0
1006aff28:     	ldur	q0, [x29, #-0x80]
1006aff2c:     	stur	q0, [x29, #-0xa0]
1006aff30:     	ldur	x8, [x29, #-0x70]
1006aff34:     	stur	x8, [x29, #-0x90]
1006aff38:     	b	0x1006afcc0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xd00>
1006aff3c:     	ldr	q0, [x25, #0x60]
1006aff40:     	stur	q0, [x29, #-0xa0]
1006aff44:     	ldr	x8, [x25, #0x70]
1006aff48:     	stur	x8, [x29, #-0x90]
1006aff4c:     	stp	xzr, xzr, [x25, #0x68]
1006aff50:     	str	xzr, [x25, #0x60]
1006aff54:     	ldr	x8, [x22]
1006aff58:     	subs	x8, x8, #0x1
1006aff5c:     	str	x8, [x22]
1006aff60:     	ldr	x9, [sp, #0xb8]
1006aff64:     	b.ne	0x1006aff7c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xfbc>
1006aff68:     	ldr	x8, [x22, #0x8]
1006aff6c:     	ldr	x8, [x8, #0x30]
1006aff70:     	mov	x0, x22
1006aff74:     	blr	x8
1006aff78:     	ldr	x9, [sp, #0xb8]
1006aff7c:     	mov	x28, #0x0               ; =0
1006aff80:     	mov	x21, #0x0               ; =0
1006aff84:     	mov	x27, #0x0               ; =0
1006aff88:     	mov	x26, #0x0               ; =0
1006aff8c:     	mov	x22, #0x0               ; =0
1006aff90:     	mov	x12, #0x0               ; =0
1006aff94:     	mov	x11, #0x0               ; =0
1006aff98:     	mov	x10, #0x0               ; =0
1006aff9c:     	mov	w1, #0x9                ; =9
1006affa0:     	b	0x1006af590 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x5d0>
1006affa4:     	mov	x28, #0x0               ; =0
1006affa8:     	mov	x27, #0x0               ; =0
1006affac:     	mov	x26, #0x0               ; =0
1006affb0:     	mov	x22, #0x0               ; =0
1006affb4:     	mov	x12, #0x0               ; =0
1006affb8:     	mov	x11, #0x0               ; =0
1006affbc:     	mov	x10, #0x0               ; =0
1006affc0:     	ldr	q0, [x25, #0x60]
1006affc4:     	stur	q0, [x29, #-0xa0]
1006affc8:     	ldr	x8, [x25, #0x70]
1006affcc:     	stur	x8, [x29, #-0x90]
1006affd0:     	stp	xzr, xzr, [x25, #0x68]
1006affd4:     	str	xzr, [x25, #0x60]
1006affd8:     	mov	w1, #0xa                ; =10
1006affdc:     	ldr	x9, [sp, #0xb8]
1006affe0:     	b	0x1006af590 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x5d0>
1006affe4:     	ldr	x8, [x21, #0x8]
1006affe8:     	ldr	x8, [x8, #0x30]
1006affec:     	mov	x0, x21
1006afff0:     	blr	x8
1006afff4:     	ldp	x0, x9, [sp, #0xb0]
1006afff8:     	ldr	x8, [x22]
1006afffc:     	subs	x8, x8, #0x1
1006b0000:     	str	x8, [x22]
1006b0004:     	b.ne	0x1006af468 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x4a8>
1006b0008:     	ldr	x8, [x22, #0x8]
1006b000c:     	ldr	x8, [x8, #0x30]
1006b0010:     	mov	x0, x22
1006b0014:     	blr	x8
1006b0018:     	ldp	x0, x9, [sp, #0xb0]
1006b001c:     	cbnz	x0, 0x1006af46c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x4ac>
1006b0020:     	mov	x28, #0x0               ; =0
1006b0024:     	mov	x21, #0x0               ; =0
1006b0028:     	mov	x27, #0x0               ; =0
1006b002c:     	mov	x26, #0x0               ; =0
1006b0030:     	mov	x22, #0x0               ; =0
1006b0034:     	mov	x12, #0x0               ; =0
1006b0038:     	mov	x11, #0x0               ; =0
1006b003c:     	mov	x10, #0x0               ; =0
1006b0040:     	ldr	q0, [x25, #0x60]
1006b0044:     	stur	q0, [x29, #-0xa0]
1006b0048:     	ldr	x8, [x25, #0x70]
1006b004c:     	stur	x8, [x29, #-0x90]
1006b0050:     	stp	xzr, xzr, [x25, #0x68]
1006b0054:     	str	xzr, [x25, #0x60]
1006b0058:     	mov	w1, #0xa                ; =10
1006b005c:     	b	0x1006af590 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x5d0>
1006b0060:     	mov	x28, #0x0               ; =0
1006b0064:     	mov	x27, #0x0               ; =0
1006b0068:     	mov	x26, #0x0               ; =0
1006b006c:     	mov	x22, #0x0               ; =0
1006b0070:     	mov	x12, #0x0               ; =0
1006b0074:     	ldr	q0, [x25, #0x60]
1006b0078:     	stur	q0, [x29, #-0xa0]
1006b007c:     	ldr	x8, [x25, #0x70]
1006b0080:     	stur	x8, [x29, #-0x90]
1006b0084:     	stp	xzr, xzr, [x25, #0x68]
1006b0088:     	str	xzr, [x25, #0x60]
1006b008c:     	mov	w1, #0xc                ; =12
1006b0090:     	b	0x1006b04fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x153c>
1006b0094:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b0098:     	ldr	x2, [x8, #0x28]
1006b009c:     	mov	x0, x25
1006b00a0:     	mov	x1, x27
1006b00a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b00a8:     	mov	x21, x0
1006b00ac:     	cbz	x0, 0x1006b04cc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x150c>
1006b00b0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b00b4:     	add	x8, x8, #0xf78
1006b00b8:     	ldr	x2, [x8, #0x160]
1006b00bc:     	mov	x0, x25
1006b00c0:     	mov	x1, x21
1006b00c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b00c8:     	mov	x22, x0
1006b00cc:     	ldr	x8, [x21]
1006b00d0:     	subs	x8, x8, #0x1
1006b00d4:     	str	x8, [x21]
1006b00d8:     	b.ne	0x1006b00ec <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x112c>
1006b00dc:     	ldr	x8, [x21, #0x8]
1006b00e0:     	ldr	x8, [x8, #0x30]
1006b00e4:     	mov	x0, x21
1006b00e8:     	blr	x8
1006b00ec:     	cbz	x22, 0x1006b0450 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1490>
1006b00f0:     	mov	x0, x25
1006b00f4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006b00f8:     	mov	x23, x0
1006b00fc:     	mov	w8, #0xd                ; =13
1006b0100:     	str	w8, [x20, #0x28]
1006b0104:     	stp	x26, x0, [x29, #-0x80]
1006b0108:     	sub	x2, x29, #0x80
1006b010c:     	mov	x0, x25
1006b0110:     	mov	x1, x22
1006b0114:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006b0118:     	mov	x21, x0
1006b011c:     	ldr	x8, [x22]
1006b0120:     	subs	x8, x8, #0x1
1006b0124:     	str	x8, [x22]
1006b0128:     	b.eq	0x1006b0498 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x14d8>
1006b012c:     	ldr	x8, [x23]
1006b0130:     	subs	x8, x8, #0x1
1006b0134:     	str	x8, [x23]
1006b0138:     	b.eq	0x1006b04b8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x14f8>
1006b013c:     	cbz	x21, 0x1006b04cc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x150c>
1006b0140:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b0144:     	add	x8, x8, #0xf78
1006b0148:     	ldr	x2, [x8, #0x160]
1006b014c:     	mov	x0, x25
1006b0150:     	mov	x1, x21
1006b0154:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b0158:     	mov	x23, x0
1006b015c:     	ldr	x8, [x21]
1006b0160:     	subs	x8, x8, #0x1
1006b0164:     	str	x8, [x21]
1006b0168:     	b.ne	0x1006b017c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x11bc>
1006b016c:     	ldr	x8, [x21, #0x8]
1006b0170:     	ldr	x8, [x8, #0x30]
1006b0174:     	mov	x0, x21
1006b0178:     	blr	x8
1006b017c:     	cbz	x23, 0x1006b05d0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1610>
1006b0180:     	ldr	x2, [x28, #0x10]
1006b0184:     	mov	w8, #0xd                ; =13
1006b0188:     	str	x20, [sp, #0xa0]
1006b018c:     	str	w8, [x20, #0x28]
1006b0190:     	mov	x0, x25
1006b0194:     	mov	x1, x23
1006b0198:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006b019c:     	str	x0, [sp, #0xc0]
1006b01a0:     	ldr	x8, [x23]
1006b01a4:     	subs	x8, x8, #0x1
1006b01a8:     	str	x8, [x23]
1006b01ac:     	b.ne	0x1006b01c0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1200>
1006b01b0:     	ldr	x8, [x23, #0x8]
1006b01b4:     	ldr	x8, [x8, #0x30]
1006b01b8:     	mov	x0, x23
1006b01bc:     	blr	x8
1006b01c0:     	ldr	x0, [sp, #0xc0]
1006b01c4:     	cbz	x0, 0x1006b0654 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1694>
1006b01c8:     	bl	0x1006b25d0 <_CHECK_IF_TRUE>
1006b01cc:     	cmn	w0, #0x1
1006b01d0:     	b.eq	0x1006b0238 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1278>
1006b01d4:     	cbz	w0, 0x1006b0850 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1890>
1006b01d8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b01dc:     	ldr	x2, [x8, #0x30]
1006b01e0:     	ldur	x0, [x29, #-0xf8]
1006b01e4:     	ldr	x1, [sp, #0xc0]
1006b01e8:     	bl	0x1006b2838 <_LOOKUP_SUBSCRIPT>
1006b01ec:     	mov	x21, x0
1006b01f0:     	cbz	x0, 0x1006b0770 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x17b0>
1006b01f4:     	ldur	x8, [x29, #-0xf0]
1006b01f8:     	ldr	x1, [x8, #0x10]
1006b01fc:     	mov	x0, x21
1006b0200:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
1006b0204:     	mov	x23, x0
1006b0208:     	ldr	x8, [x21]
1006b020c:     	subs	x8, x8, #0x1
1006b0210:     	str	x8, [x21]
1006b0214:     	b.ne	0x1006b0228 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1268>
1006b0218:     	ldr	x8, [x21, #0x8]
1006b021c:     	ldr	x8, [x8, #0x30]
1006b0220:     	mov	x0, x21
1006b0224:     	blr	x8
1006b0228:     	cmp	w23, #0x1
1006b022c:     	b.eq	0x1006b07b4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x17f4>
1006b0230:     	cmn	w23, #0x1
1006b0234:     	b.ne	0x1006b0850 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1890>
1006b0238:     	mov	x28, #0x0               ; =0
1006b023c:     	mov	x21, #0x0               ; =0
1006b0240:     	b	0x1006b0774 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x17b4>
1006b0244:     	bl	0x1006b24ac <_module_var_accessor_backend$services$canvas_collaboration$edit_leases$require>
1006b0248:     	mov	x21, x0
1006b024c:     	cbz	x0, 0x1006b1334 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2374>
1006b0250:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b0254:     	ldr	x2, [x8, #0x68]
1006b0258:     	mov	x0, x25
1006b025c:     	mov	x1, x23
1006b0260:     	bl	0x1006b2838 <_LOOKUP_SUBSCRIPT>
1006b0264:     	cbz	x0, 0x1006b0438 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1478>
1006b0268:     	mov	x23, x0
1006b026c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b0270:     	ldr	x1, [x8, #0x70]
1006b0274:     	bl	0x10243c8a8 <_RICH_COMPARE_NE_OBJECT_OBJECT_UNICODE>
1006b0278:     	mov	x22, x0
1006b027c:     	ldr	x8, [x23]
1006b0280:     	subs	x8, x8, #0x1
1006b0284:     	str	x8, [x23]
1006b0288:     	b.ne	0x1006b029c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x12dc>
1006b028c:     	ldr	x8, [x23, #0x8]
1006b0290:     	ldr	x8, [x8, #0x30]
1006b0294:     	mov	x0, x23
1006b0298:     	blr	x8
1006b029c:     	cbz	x22, 0x1006b0464 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x14a4>
1006b02a0:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b02a4:     	add	x8, x8, #0x78
1006b02a8:     	ldr	x9, [x8, #0x10]
1006b02ac:     	mov	w10, #0x14              ; =20
1006b02b0:     	str	w10, [x20, #0x28]
1006b02b4:     	stur	x22, [x29, #-0x80]
1006b02b8:     	ldr	q0, [x8]
1006b02bc:     	stur	q0, [x29, #-0x78]
1006b02c0:     	stur	x9, [x29, #-0x68]
1006b02c4:     	sub	x2, x29, #0x80
1006b02c8:     	mov	x0, x25
1006b02cc:     	mov	x1, x21
1006b02d0:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1006b02d4:     	ldr	x8, [x22]
1006b02d8:     	subs	x8, x8, #0x1
1006b02dc:     	str	x8, [x22]
1006b02e0:     	b.ne	0x1006b02fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x133c>
1006b02e4:     	ldr	x8, [x22, #0x8]
1006b02e8:     	ldr	x8, [x8, #0x30]
1006b02ec:     	mov	x21, x0
1006b02f0:     	mov	x0, x22
1006b02f4:     	blr	x8
1006b02f8:     	mov	x0, x21
1006b02fc:     	cbz	x0, 0x1006b0438 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1478>
1006b0300:     	ldr	x8, [x0]
1006b0304:     	subs	x8, x8, #0x1
1006b0308:     	str	x8, [x0]
1006b030c:     	b.ne	0x1006b031c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x135c>
1006b0310:     	ldr	x8, [x0, #0x8]
1006b0314:     	ldr	x8, [x8, #0x30]
1006b0318:     	blr	x8
1006b031c:     	bl	0x1006b2e48 <_module_var_accessor_backend$services$canvas_collaboration$edit_leases$json>
1006b0320:     	cbz	x0, 0x1006b14b4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x24f4>
1006b0324:     	mov	x1, x0
1006b0328:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b032c:     	ldr	x2, [x8, #0x98]
1006b0330:     	mov	x0, x25
1006b0334:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b0338:     	mov	x21, x0
1006b033c:     	cbz	x0, 0x1006b05dc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x161c>
1006b0340:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b0344:     	ldr	x2, [x8, #0xa0]
1006b0348:     	mov	x0, x25
1006b034c:     	ldr	x1, [sp, #0xd0]
1006b0350:     	bl	0x1006b2838 <_LOOKUP_SUBSCRIPT>
1006b0354:     	cbz	x0, 0x1006b0690 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x16d0>
1006b0358:     	mov	x23, x0
1006b035c:     	mov	w8, #0x15               ; =21
1006b0360:     	str	x20, [sp, #0xa0]
1006b0364:     	str	w8, [x20, #0x28]
1006b0368:     	mov	x0, x25
1006b036c:     	mov	x1, x21
1006b0370:     	mov	x2, x23
1006b0374:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006b0378:     	mov	x22, x0
1006b037c:     	ldr	x8, [x21]
1006b0380:     	subs	x8, x8, #0x1
1006b0384:     	str	x8, [x21]
1006b0388:     	b.eq	0x1006b06e8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1728>
1006b038c:     	ldr	x8, [x23]
1006b0390:     	subs	x8, x8, #0x1
1006b0394:     	str	x8, [x23]
1006b0398:     	b.eq	0x1006b0708 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1748>
1006b039c:     	cbz	x22, 0x1006b071c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x175c>
1006b03a0:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b03a4:     	ldr	x2, [x8, #0xa8]
1006b03a8:     	ldur	x0, [x29, #-0xf8]
1006b03ac:     	mov	x1, x22
1006b03b0:     	bl	0x1006b2838 <_LOOKUP_SUBSCRIPT>
1006b03b4:     	mov	x26, x0
1006b03b8:     	ldr	x8, [x22]
1006b03bc:     	subs	x8, x8, #0x1
1006b03c0:     	str	x8, [x22]
1006b03c4:     	b.ne	0x1006b03d8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1418>
1006b03c8:     	ldr	x8, [x22, #0x8]
1006b03cc:     	ldr	x8, [x8, #0x30]
1006b03d0:     	mov	x0, x22
1006b03d4:     	blr	x8
1006b03d8:     	cbz	x26, 0x1006b0730 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1770>
1006b03dc:     	mov	w8, #0x16               ; =22
1006b03e0:     	ldr	x9, [sp, #0xa0]
1006b03e4:     	str	w8, [x9, #0x28]
1006b03e8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b03ec:     	ldr	x2, [x8, #0xb0]
1006b03f0:     	ldur	x0, [x29, #-0xf8]
1006b03f4:     	ldr	x1, [sp, #0x100]
1006b03f8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006b03fc:     	mov	x27, x0
1006b0400:     	cbnz	x0, 0x1006b0ab4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1af4>
1006b0404:     	mov	x28, #0x0               ; =0
1006b0408:     	mov	x21, #0x0               ; =0
1006b040c:     	mov	x22, #0x0               ; =0
1006b0410:     	mov	x12, #0x0               ; =0
1006b0414:     	ldur	x9, [x29, #-0xf8]
1006b0418:     	ldr	q0, [x9, #0x60]
1006b041c:     	stur	q0, [x29, #-0xa0]
1006b0420:     	ldr	x8, [x9, #0x70]
1006b0424:     	stur	x8, [x29, #-0x90]
1006b0428:     	stp	xzr, xzr, [x9, #0x68]
1006b042c:     	str	xzr, [x9, #0x60]
1006b0430:     	mov	w1, #0x16               ; =22
1006b0434:     	b	0x1006b0764 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x17a4>
1006b0438:     	mov	x28, #0x0               ; =0
1006b043c:     	mov	x21, #0x0               ; =0
1006b0440:     	mov	x27, #0x0               ; =0
1006b0444:     	mov	x26, #0x0               ; =0
1006b0448:     	mov	x22, #0x0               ; =0
1006b044c:     	b	0x1006b0474 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x14b4>
1006b0450:     	mov	x28, #0x0               ; =0
1006b0454:     	mov	x21, #0x0               ; =0
1006b0458:     	mov	x27, #0x0               ; =0
1006b045c:     	mov	x26, #0x0               ; =0
1006b0460:     	b	0x1006b04dc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x151c>
1006b0464:     	mov	x28, #0x0               ; =0
1006b0468:     	mov	x21, #0x0               ; =0
1006b046c:     	mov	x27, #0x0               ; =0
1006b0470:     	mov	x26, #0x0               ; =0
1006b0474:     	mov	x12, #0x0               ; =0
1006b0478:     	ldr	q0, [x25, #0x60]
1006b047c:     	stur	q0, [x29, #-0xa0]
1006b0480:     	ldr	x8, [x25, #0x70]
1006b0484:     	stur	x8, [x29, #-0x90]
1006b0488:     	stp	xzr, xzr, [x25, #0x68]
1006b048c:     	str	xzr, [x25, #0x60]
1006b0490:     	mov	w1, #0x14               ; =20
1006b0494:     	b	0x1006b04fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x153c>
1006b0498:     	ldr	x8, [x22, #0x8]
1006b049c:     	ldr	x8, [x8, #0x30]
1006b04a0:     	mov	x0, x22
1006b04a4:     	blr	x8
1006b04a8:     	ldr	x8, [x23]
1006b04ac:     	subs	x8, x8, #0x1
1006b04b0:     	str	x8, [x23]
1006b04b4:     	b.ne	0x1006b013c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x117c>
1006b04b8:     	ldr	x8, [x23, #0x8]
1006b04bc:     	ldr	x8, [x8, #0x30]
1006b04c0:     	mov	x0, x23
1006b04c4:     	blr	x8
1006b04c8:     	cbnz	x21, 0x1006b0140 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1180>
1006b04cc:     	mov	x28, #0x0               ; =0
1006b04d0:     	mov	x27, #0x0               ; =0
1006b04d4:     	mov	x26, #0x0               ; =0
1006b04d8:     	mov	x22, #0x0               ; =0
1006b04dc:     	mov	x12, #0x0               ; =0
1006b04e0:     	ldr	q0, [x25, #0x60]
1006b04e4:     	stur	q0, [x29, #-0xa0]
1006b04e8:     	ldr	x8, [x25, #0x70]
1006b04ec:     	stur	x8, [x29, #-0x90]
1006b04f0:     	stp	xzr, xzr, [x25, #0x68]
1006b04f4:     	str	xzr, [x25, #0x60]
1006b04f8:     	mov	w1, #0xd                ; =13
1006b04fc:     	ldp	x10, x9, [sp, #0xb0]
1006b0500:     	ldr	x11, [sp, #0xa8]
1006b0504:     	b	0x1006af590 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x5d0>
1006b0508:     	sub	x1, x29, #0xa0
1006b050c:     	sub	x2, x29, #0x80
1006b0510:     	mov	x0, x25
1006b0514:     	bl	0x1024956c8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease.cold.2>
1006b0518:     	b	0x1006b052c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x156c>
1006b051c:     	sub	x1, x29, #0xa0
1006b0520:     	sub	x2, x29, #0x80
1006b0524:     	mov	x0, x25
1006b0528:     	bl	0x102495654 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease.cold.1>
1006b052c:     	ldur	x22, [x29, #-0x80]
1006b0530:     	ldur	q0, [x29, #-0xa0]
1006b0534:     	stur	q0, [x29, #-0x80]
1006b0538:     	ldur	x8, [x29, #-0x90]
1006b053c:     	stur	x8, [x29, #-0x70]
1006b0540:     	stp	xzr, xzr, [x29, #-0x98]
1006b0544:     	stur	xzr, [x29, #-0xa0]
1006b0548:     	ldr	x8, [x21]
1006b054c:     	subs	x8, x8, #0x1
1006b0550:     	str	x8, [x21]
1006b0554:     	ldr	x0, [sp, #0xb8]
1006b0558:     	b.ne	0x1006b0570 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x15b0>
1006b055c:     	ldr	x8, [x21, #0x8]
1006b0560:     	ldr	x8, [x8, #0x30]
1006b0564:     	mov	x0, x21
1006b0568:     	blr	x8
1006b056c:     	ldr	x0, [sp, #0xb8]
1006b0570:     	ldur	q0, [x29, #-0x80]
1006b0574:     	stur	q0, [x29, #-0xc0]
1006b0578:     	ldur	x8, [x29, #-0x70]
1006b057c:     	stur	x8, [x29, #-0xb0]
1006b0580:     	stp	xzr, xzr, [x29, #-0x98]
1006b0584:     	stur	xzr, [x29, #-0xa0]
1006b0588:     	cbz	x0, 0x1006b05a8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x15e8>
1006b058c:     	ldr	x8, [x0]
1006b0590:     	subs	x8, x8, #0x1
1006b0594:     	str	x8, [x0]
1006b0598:     	b.ne	0x1006b05a8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x15e8>
1006b059c:     	ldr	x8, [x0, #0x8]
1006b05a0:     	ldr	x8, [x8, #0x30]
1006b05a4:     	blr	x8
1006b05a8:     	cbz	x22, 0x1006af558 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x598>
1006b05ac:     	ldr	x8, [x22]
1006b05b0:     	subs	x8, x8, #0x1
1006b05b4:     	str	x8, [x22]
1006b05b8:     	b.ne	0x1006af558 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x598>
1006b05bc:     	ldr	x8, [x22, #0x8]
1006b05c0:     	ldr	x8, [x8, #0x30]
1006b05c4:     	mov	x0, x22
1006b05c8:     	blr	x8
1006b05cc:     	b	0x1006af558 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x598>
1006b05d0:     	mov	x28, #0x0               ; =0
1006b05d4:     	mov	x21, #0x0               ; =0
1006b05d8:     	b	0x1006b04d0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1510>
1006b05dc:     	mov	x28, #0x0               ; =0
1006b05e0:     	mov	x27, #0x0               ; =0
1006b05e4:     	mov	x26, #0x0               ; =0
1006b05e8:     	mov	x22, #0x0               ; =0
1006b05ec:     	mov	x12, #0x0               ; =0
1006b05f0:     	ldr	q0, [x25, #0x60]
1006b05f4:     	stur	q0, [x29, #-0xa0]
1006b05f8:     	ldr	x8, [x25, #0x70]
1006b05fc:     	stur	x8, [x29, #-0x90]
1006b0600:     	stp	xzr, xzr, [x25, #0x68]
1006b0604:     	str	xzr, [x25, #0x60]
1006b0608:     	mov	w1, #0x15               ; =21
1006b060c:     	b	0x1006b04fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x153c>
1006b0610:     	ldp	x26, x27, [sp, #0xf8]
1006b0614:     	ldr	x28, [sp, #0xf0]
1006b0618:     	ldur	x25, [x29, #-0xf8]
1006b061c:     	b	0x1006af34c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x38c>
1006b0620:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006b0624:     	ldr	x2, [x8, #0xfd8]
1006b0628:     	sub	x1, x29, #0xa0
1006b062c:     	mov	x0, x25
1006b0630:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006b0634:     	mov	x28, #0x0               ; =0
1006b0638:     	mov	x27, #0x0               ; =0
1006b063c:     	mov	x26, #0x0               ; =0
1006b0640:     	mov	x22, #0x0               ; =0
1006b0644:     	mov	x12, #0x0               ; =0
1006b0648:     	mov	x11, #0x0               ; =0
1006b064c:     	mov	x10, #0x0               ; =0
1006b0650:     	b	0x1006afcc0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xd00>
1006b0654:     	mov	x28, #0x0               ; =0
1006b0658:     	mov	x21, #0x0               ; =0
1006b065c:     	mov	x27, #0x0               ; =0
1006b0660:     	mov	x26, #0x0               ; =0
1006b0664:     	mov	x22, #0x0               ; =0
1006b0668:     	mov	x12, #0x0               ; =0
1006b066c:     	ldur	x9, [x29, #-0xf8]
1006b0670:     	ldr	q0, [x9, #0x60]
1006b0674:     	stur	q0, [x29, #-0xa0]
1006b0678:     	ldr	x8, [x9, #0x70]
1006b067c:     	stur	x8, [x29, #-0x90]
1006b0680:     	stp	xzr, xzr, [x9, #0x68]
1006b0684:     	str	xzr, [x9, #0x60]
1006b0688:     	mov	w1, #0xd                ; =13
1006b068c:     	b	0x1006b0764 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x17a4>
1006b0690:     	ldr	q0, [x25, #0x60]
1006b0694:     	stur	q0, [x29, #-0xa0]
1006b0698:     	ldr	x8, [x25, #0x70]
1006b069c:     	stur	x8, [x29, #-0x90]
1006b06a0:     	stp	xzr, xzr, [x25, #0x68]
1006b06a4:     	str	xzr, [x25, #0x60]
1006b06a8:     	ldr	x8, [x21]
1006b06ac:     	subs	x8, x8, #0x1
1006b06b0:     	str	x8, [x21]
1006b06b4:     	b.ne	0x1006b06c8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1708>
1006b06b8:     	ldr	x8, [x21, #0x8]
1006b06bc:     	ldr	x8, [x8, #0x30]
1006b06c0:     	mov	x0, x21
1006b06c4:     	blr	x8
1006b06c8:     	mov	x28, #0x0               ; =0
1006b06cc:     	mov	x21, #0x0               ; =0
1006b06d0:     	mov	x27, #0x0               ; =0
1006b06d4:     	mov	x26, #0x0               ; =0
1006b06d8:     	mov	x22, #0x0               ; =0
1006b06dc:     	mov	x12, #0x0               ; =0
1006b06e0:     	mov	w1, #0x15               ; =21
1006b06e4:     	b	0x1006b04fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x153c>
1006b06e8:     	ldr	x8, [x21, #0x8]
1006b06ec:     	ldr	x8, [x8, #0x30]
1006b06f0:     	mov	x0, x21
1006b06f4:     	blr	x8
1006b06f8:     	ldr	x8, [x23]
1006b06fc:     	subs	x8, x8, #0x1
1006b0700:     	str	x8, [x23]
1006b0704:     	b.ne	0x1006b039c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x13dc>
1006b0708:     	ldr	x8, [x23, #0x8]
1006b070c:     	ldr	x8, [x8, #0x30]
1006b0710:     	mov	x0, x23
1006b0714:     	blr	x8
1006b0718:     	cbnz	x22, 0x1006b03a0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x13e0>
1006b071c:     	mov	x28, #0x0               ; =0
1006b0720:     	mov	x21, #0x0               ; =0
1006b0724:     	mov	x27, #0x0               ; =0
1006b0728:     	mov	x26, #0x0               ; =0
1006b072c:     	b	0x1006b0740 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1780>
1006b0730:     	mov	x28, #0x0               ; =0
1006b0734:     	mov	x21, #0x0               ; =0
1006b0738:     	mov	x27, #0x0               ; =0
1006b073c:     	mov	x22, #0x0               ; =0
1006b0740:     	mov	x12, #0x0               ; =0
1006b0744:     	ldur	x9, [x29, #-0xf8]
1006b0748:     	ldr	q0, [x9, #0x60]
1006b074c:     	stur	q0, [x29, #-0xa0]
1006b0750:     	ldr	x8, [x9, #0x70]
1006b0754:     	stur	x8, [x29, #-0x90]
1006b0758:     	stp	xzr, xzr, [x9, #0x68]
1006b075c:     	str	xzr, [x9, #0x60]
1006b0760:     	mov	w1, #0x15               ; =21
1006b0764:     	ldp	x10, x9, [sp, #0xb0]
1006b0768:     	ldp	x20, x11, [sp, #0xa0]
1006b076c:     	b	0x1006af590 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x5d0>
1006b0770:     	mov	x28, #0x0               ; =0
1006b0774:     	mov	x27, #0x0               ; =0
1006b0778:     	mov	x26, #0x0               ; =0
1006b077c:     	mov	x22, #0x0               ; =0
1006b0780:     	ldur	x9, [x29, #-0xf8]
1006b0784:     	ldr	q0, [x9, #0x60]
1006b0788:     	stur	q0, [x29, #-0xa0]
1006b078c:     	ldr	x8, [x9, #0x70]
1006b0790:     	stur	x8, [x29, #-0x90]
1006b0794:     	stp	xzr, xzr, [x9, #0x68]
1006b0798:     	str	xzr, [x9, #0x60]
1006b079c:     	mov	w1, #0xe                ; =14
1006b07a0:     	ldp	x10, x9, [sp, #0xb0]
1006b07a4:     	ldr	x11, [sp, #0xa8]
1006b07a8:     	ldr	x20, [sp, #0xa0]
1006b07ac:     	ldr	x12, [sp, #0xc0]
1006b07b0:     	b	0x1006af590 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x5d0>
1006b07b4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b07b8:     	ldr	x2, [x8, #0x38]
1006b07bc:     	ldur	x0, [x29, #-0xf8]
1006b07c0:     	ldr	x1, [sp, #0xd0]
1006b07c4:     	bl	0x1006b2838 <_LOOKUP_SUBSCRIPT>
1006b07c8:     	mov	x21, x0
1006b07cc:     	cbz	x0, 0x1006b081c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x185c>
1006b07d0:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b07d4:     	ldr	x2, [x8, #0x40]
1006b07d8:     	ldur	x0, [x29, #-0xf8]
1006b07dc:     	ldr	x1, [sp, #0xc0]
1006b07e0:     	mov	x3, x21
1006b07e4:     	bl	0x1006b2aa0 <_SET_SUBSCRIPT>
1006b07e8:     	mov	x23, x0
1006b07ec:     	ldr	x8, [x21]
1006b07f0:     	subs	x8, x8, #0x1
1006b07f4:     	str	x8, [x21]
1006b07f8:     	b.ne	0x1006b080c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x184c>
1006b07fc:     	ldr	x8, [x21, #0x8]
1006b0800:     	ldr	x8, [x8, #0x30]
1006b0804:     	mov	x0, x21
1006b0808:     	blr	x8
1006b080c:     	tbnz	w23, #0x0, 0x1006b0850 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1890>
1006b0810:     	mov	x28, #0x0               ; =0
1006b0814:     	mov	x21, #0x0               ; =0
1006b0818:     	b	0x1006b0820 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1860>
1006b081c:     	mov	x28, #0x0               ; =0
1006b0820:     	mov	x27, #0x0               ; =0
1006b0824:     	mov	x26, #0x0               ; =0
1006b0828:     	mov	x22, #0x0               ; =0
1006b082c:     	ldur	x9, [x29, #-0xf8]
1006b0830:     	ldr	q0, [x9, #0x60]
1006b0834:     	stur	q0, [x29, #-0xa0]
1006b0838:     	ldr	x8, [x9, #0x70]
1006b083c:     	stur	x8, [x29, #-0x90]
1006b0840:     	stp	xzr, xzr, [x9, #0x68]
1006b0844:     	str	xzr, [x9, #0x60]
1006b0848:     	mov	w1, #0xf                ; =15
1006b084c:     	b	0x1006b07a0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x17e0>
1006b0850:     	ldr	x0, [sp, #0xb8]
1006b0854:     	bl	0x1024953cc <_MAKE_ITERATOR>
1006b0858:     	cbz	x0, 0x1006b1190 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x21d0>
1006b085c:     	mov	x23, x0
1006b0860:     	ldr	x8, [sp, #0xa8]
1006b0864:     	cbz	x8, 0x1006b11cc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x220c>
1006b0868:     	mov	x28, #0x0               ; =0
1006b086c:     	mov	w20, #0x11              ; =17
1006b0870:     	adrp	x22, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b0874:     	mov	w24, #0x12              ; =18
1006b0878:     	b	0x1006b0888 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x18c8>
1006b087c:     	ldur	x0, [x29, #-0xf8]
1006b0880:     	bl	0x1006b2dac <_CONSIDER_THREADING>
1006b0884:     	tbz	w0, #0x0, 0x1006b13fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x243c>
1006b0888:     	mov	x25, x28
1006b088c:     	ldr	x8, [x23, #0x8]
1006b0890:     	ldr	x8, [x8, #0xe0]
1006b0894:     	cbz	x8, 0x1006b1ae0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2b20>
1006b0898:     	mov	x0, x23
1006b089c:     	blr	x8
1006b08a0:     	cbz	x0, 0x1006b1af0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2b30>
1006b08a4:     	mov	x28, x0
1006b08a8:     	cbz	x25, 0x1006b08fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x193c>
1006b08ac:     	ldr	x8, [x25]
1006b08b0:     	subs	x8, x8, #0x1
1006b08b4:     	str	x8, [x25]
1006b08b8:     	b.ne	0x1006b08cc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x190c>
1006b08bc:     	mov	x0, x25
1006b08c0:     	ldr	x8, [x25, #0x8]
1006b08c4:     	ldr	x8, [x8, #0x30]
1006b08c8:     	blr	x8
1006b08cc:     	ldr	x8, [x28]
1006b08d0:     	add	x8, x8, #0x1
1006b08d4:     	str	x8, [x28]
1006b08d8:     	ldr	x8, [x25]
1006b08dc:     	subs	x8, x8, #0x1
1006b08e0:     	str	x8, [x25]
1006b08e4:     	b.ne	0x1006b0908 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1948>
1006b08e8:     	mov	x0, x25
1006b08ec:     	ldr	x8, [x25, #0x8]
1006b08f0:     	ldr	x8, [x8, #0x30]
1006b08f4:     	blr	x8
1006b08f8:     	b	0x1006b0908 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1948>
1006b08fc:     	ldr	x8, [x28]
1006b0900:     	add	x8, x8, #0x1
1006b0904:     	str	x8, [x28]
1006b0908:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b090c:     	add	x8, x8, #0xf78
1006b0910:     	ldr	x2, [x8, #0x160]
1006b0914:     	ldur	x0, [x29, #-0xf8]
1006b0918:     	ldr	x1, [sp, #0xb0]
1006b091c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b0920:     	cbz	x0, 0x1006b1280 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x22c0>
1006b0924:     	mov	x27, x0
1006b0928:     	ldur	x25, [x29, #-0xf8]
1006b092c:     	mov	x0, x25
1006b0930:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006b0934:     	mov	x21, x0
1006b0938:     	ldr	x8, [sp, #0xa0]
1006b093c:     	str	w20, [x8, #0x28]
1006b0940:     	stp	x28, x0, [x29, #-0x80]
1006b0944:     	sub	x2, x29, #0x80
1006b0948:     	mov	x0, x25
1006b094c:     	mov	x1, x27
1006b0950:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006b0954:     	mov	x26, x0
1006b0958:     	ldr	x8, [x27]
1006b095c:     	subs	x8, x8, #0x1
1006b0960:     	str	x8, [x27]
1006b0964:     	b.eq	0x1006b0980 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x19c0>
1006b0968:     	ldr	x8, [x21]
1006b096c:     	subs	x8, x8, #0x1
1006b0970:     	str	x8, [x21]
1006b0974:     	b.eq	0x1006b09a0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x19e0>
1006b0978:     	cbnz	x26, 0x1006b09b4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x19f4>
1006b097c:     	b	0x1006b1280 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x22c0>
1006b0980:     	ldr	x8, [x27, #0x8]
1006b0984:     	ldr	x8, [x8, #0x30]
1006b0988:     	mov	x0, x27
1006b098c:     	blr	x8
1006b0990:     	ldr	x8, [x21]
1006b0994:     	subs	x8, x8, #0x1
1006b0998:     	str	x8, [x21]
1006b099c:     	b.ne	0x1006b0978 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x19b8>
1006b09a0:     	ldr	x8, [x21, #0x8]
1006b09a4:     	ldr	x8, [x8, #0x30]
1006b09a8:     	mov	x0, x21
1006b09ac:     	blr	x8
1006b09b0:     	cbz	x26, 0x1006b1280 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x22c0>
1006b09b4:     	ldp	x8, x1, [sp, #0xa0]
1006b09b8:     	str	w20, [x8, #0x28]
1006b09bc:     	ldur	x0, [x29, #-0xf8]
1006b09c0:     	mov	x2, x26
1006b09c4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006b09c8:     	mov	x21, x0
1006b09cc:     	ldr	x8, [x26]
1006b09d0:     	subs	x8, x8, #0x1
1006b09d4:     	str	x8, [x26]
1006b09d8:     	b.ne	0x1006b09ec <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1a2c>
1006b09dc:     	ldr	x8, [x26, #0x8]
1006b09e0:     	ldr	x8, [x8, #0x30]
1006b09e4:     	mov	x0, x26
1006b09e8:     	blr	x8
1006b09ec:     	cbz	x21, 0x1006b1280 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x22c0>
1006b09f0:     	mov	x0, x21
1006b09f4:     	bl	0x1006b25d0 <_CHECK_IF_TRUE>
1006b09f8:     	cmn	w0, #0x1
1006b09fc:     	b.eq	0x1006b13bc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x23fc>
1006b0a00:     	mov	x26, x0
1006b0a04:     	ldr	x8, [x21]
1006b0a08:     	subs	x8, x8, #0x1
1006b0a0c:     	str	x8, [x21]
1006b0a10:     	b.ne	0x1006b0a24 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1a64>
1006b0a14:     	ldr	x8, [x21, #0x8]
1006b0a18:     	ldr	x8, [x8, #0x30]
1006b0a1c:     	mov	x0, x21
1006b0a20:     	blr	x8
1006b0a24:     	cbz	w26, 0x1006b087c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x18bc>
1006b0a28:     	ldr	x2, [x22, #0x58]
1006b0a2c:     	ldur	x0, [x29, #-0xf8]
1006b0a30:     	ldr	x1, [sp, #0xb0]
1006b0a34:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b0a38:     	cbz	x0, 0x1006b1398 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x23d8>
1006b0a3c:     	mov	x26, x0
1006b0a40:     	ldr	x8, [sp, #0xa0]
1006b0a44:     	str	w24, [x8, #0x28]
1006b0a48:     	stur	x28, [x29, #-0x80]
1006b0a4c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b0a50:     	ldr	x8, [x8, #0x388]
1006b0a54:     	stur	x8, [x29, #-0x78]
1006b0a58:     	sub	x2, x29, #0x80
1006b0a5c:     	ldur	x0, [x29, #-0xf8]
1006b0a60:     	mov	x1, x26
1006b0a64:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006b0a68:     	mov	x21, x0
1006b0a6c:     	ldr	x8, [x26]
1006b0a70:     	subs	x8, x8, #0x1
1006b0a74:     	str	x8, [x26]
1006b0a78:     	b.ne	0x1006b0a8c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1acc>
1006b0a7c:     	ldr	x8, [x26, #0x8]
1006b0a80:     	ldr	x8, [x8, #0x30]
1006b0a84:     	mov	x0, x26
1006b0a88:     	blr	x8
1006b0a8c:     	cbz	x21, 0x1006b1398 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x23d8>
1006b0a90:     	ldr	x8, [x21]
1006b0a94:     	subs	x8, x8, #0x1
1006b0a98:     	str	x8, [x21]
1006b0a9c:     	b.ne	0x1006b087c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x18bc>
1006b0aa0:     	ldr	x8, [x21, #0x8]
1006b0aa4:     	ldr	x8, [x8, #0x30]
1006b0aa8:     	mov	x0, x21
1006b0aac:     	blr	x8
1006b0ab0:     	b	0x1006b087c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x18bc>
1006b0ab4:     	ldr	x0, [sp, #0xb8]
1006b0ab8:     	bl	0x1024953cc <_MAKE_ITERATOR>
1006b0abc:     	cbz	x0, 0x1006b124c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x228c>
1006b0ac0:     	mov	x20, x0
1006b0ac4:     	mov	x28, #0x0               ; =0
1006b0ac8:     	str	xzr, [sp, #0xc8]
1006b0acc:     	mov	x21, #0x0               ; =0
1006b0ad0:     	ldr	x8, [x20, #0x8]
1006b0ad4:     	ldr	x8, [x8, #0xe0]
1006b0ad8:     	cbz	x8, 0x1006b179c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x27dc>
1006b0adc:     	mov	x0, x20
1006b0ae0:     	blr	x8
1006b0ae4:     	str	x0, [sp, #0xc0]
1006b0ae8:     	cbz	x0, 0x1006b17ac <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x27ec>
1006b0aec:     	cbz	x21, 0x1006b0b44 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1b84>
1006b0af0:     	ldr	x8, [x21]
1006b0af4:     	subs	x8, x8, #0x1
1006b0af8:     	str	x8, [x21]
1006b0afc:     	b.ne	0x1006b0b10 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1b50>
1006b0b00:     	ldr	x8, [x21, #0x8]
1006b0b04:     	ldr	x8, [x8, #0x30]
1006b0b08:     	mov	x0, x21
1006b0b0c:     	blr	x8
1006b0b10:     	ldr	x9, [sp, #0xc0]
1006b0b14:     	ldr	x8, [x9]
1006b0b18:     	add	x8, x8, #0x1
1006b0b1c:     	str	x8, [x9]
1006b0b20:     	ldr	x8, [x21]
1006b0b24:     	subs	x8, x8, #0x1
1006b0b28:     	str	x8, [x21]
1006b0b2c:     	b.ne	0x1006b0b54 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1b94>
1006b0b30:     	ldr	x8, [x21, #0x8]
1006b0b34:     	ldr	x8, [x8, #0x30]
1006b0b38:     	mov	x0, x21
1006b0b3c:     	blr	x8
1006b0b40:     	b	0x1006b0b54 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1b94>
1006b0b44:     	ldr	x9, [sp, #0xc0]
1006b0b48:     	ldr	x8, [x9]
1006b0b4c:     	add	x8, x8, #0x1
1006b0b50:     	str	x8, [x9]
1006b0b54:     	bl	0x1006b24ac <_module_var_accessor_backend$services$canvas_collaboration$edit_leases$require>
1006b0b58:     	cbz	x0, 0x1006b1a38 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2a78>
1006b0b5c:     	mov	x21, x0
1006b0b60:     	mov	x0, x26
1006b0b64:     	ldr	x1, [sp, #0xc0]
1006b0b68:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1006b0b6c:     	cmn	w0, #0x1
1006b0b70:     	b.eq	0x1006b1444 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2484>
1006b0b74:     	cmp	w0, #0x1
1006b0b78:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b0b7c:     	ldr	x8, [x8, #0x380]
1006b0b80:     	csel	x8, x24, x8, eq
1006b0b84:     	ldr	x9, [sp, #0xa0]
1006b0b88:     	mov	w10, #0x18              ; =24
1006b0b8c:     	str	w10, [x9, #0x28]
1006b0b90:     	stur	x8, [x29, #-0x80]
1006b0b94:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b0b98:     	add	x8, x8, #0xb8
1006b0b9c:     	ldr	q0, [x8]
1006b0ba0:     	stur	q0, [x29, #-0x78]
1006b0ba4:     	sub	x2, x29, #0x80
1006b0ba8:     	ldur	x0, [x29, #-0xf8]
1006b0bac:     	mov	x1, x21
1006b0bb0:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006b0bb4:     	cbz	x0, 0x1006b1444 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2484>
1006b0bb8:     	ldr	x8, [x0]
1006b0bbc:     	subs	x8, x8, #0x1
1006b0bc0:     	str	x8, [x0]
1006b0bc4:     	b.ne	0x1006b0bd4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1c14>
1006b0bc8:     	ldr	x8, [x0, #0x8]
1006b0bcc:     	ldr	x8, [x8, #0x30]
1006b0bd0:     	blr	x8
1006b0bd4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b0bd8:     	add	x8, x8, #0xf78
1006b0bdc:     	ldr	x2, [x8, #0x160]
1006b0be0:     	ldur	x0, [x29, #-0xf8]
1006b0be4:     	ldr	x1, [sp, #0xb0]
1006b0be8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b0bec:     	cbz	x0, 0x1006b1468 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x24a8>
1006b0bf0:     	mov	x22, x0
1006b0bf4:     	ldur	x23, [x29, #-0xf8]
1006b0bf8:     	mov	x0, x23
1006b0bfc:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006b0c00:     	mov	x21, x0
1006b0c04:     	ldr	x8, [sp, #0xa0]
1006b0c08:     	mov	w9, #0x19               ; =25
1006b0c0c:     	str	w9, [x8, #0x28]
1006b0c10:     	ldr	x8, [sp, #0xc0]
1006b0c14:     	stp	x8, x0, [x29, #-0x80]
1006b0c18:     	sub	x2, x29, #0x80
1006b0c1c:     	mov	x0, x23
1006b0c20:     	mov	x1, x22
1006b0c24:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006b0c28:     	str	x0, [sp, #0x98]
1006b0c2c:     	ldr	x8, [x22]
1006b0c30:     	subs	x8, x8, #0x1
1006b0c34:     	str	x8, [x22]
1006b0c38:     	b.eq	0x1006b0c58 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1c98>
1006b0c3c:     	ldr	x8, [x21]
1006b0c40:     	subs	x8, x8, #0x1
1006b0c44:     	str	x8, [x21]
1006b0c48:     	b.eq	0x1006b0c78 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1cb8>
1006b0c4c:     	ldr	x8, [sp, #0x98]
1006b0c50:     	cbnz	x8, 0x1006b0c90 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1cd0>
1006b0c54:     	b	0x1006b1468 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x24a8>
1006b0c58:     	ldr	x8, [x22, #0x8]
1006b0c5c:     	ldr	x8, [x8, #0x30]
1006b0c60:     	mov	x0, x22
1006b0c64:     	blr	x8
1006b0c68:     	ldr	x8, [x21]
1006b0c6c:     	subs	x8, x8, #0x1
1006b0c70:     	str	x8, [x21]
1006b0c74:     	b.ne	0x1006b0c4c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1c8c>
1006b0c78:     	ldr	x8, [x21, #0x8]
1006b0c7c:     	ldr	x8, [x8, #0x30]
1006b0c80:     	mov	x0, x21
1006b0c84:     	blr	x8
1006b0c88:     	ldr	x8, [sp, #0x98]
1006b0c8c:     	cbz	x8, 0x1006b1468 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x24a8>
1006b0c90:     	ldr	x8, [sp, #0xc8]
1006b0c94:     	cbz	x8, 0x1006b0cbc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1cfc>
1006b0c98:     	ldr	x9, [sp, #0xc8]
1006b0c9c:     	ldr	x8, [x9]
1006b0ca0:     	subs	x8, x8, #0x1
1006b0ca4:     	str	x8, [x9]
1006b0ca8:     	b.ne	0x1006b0cbc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1cfc>
1006b0cac:     	ldr	x0, [sp, #0xc8]
1006b0cb0:     	ldr	x8, [x0, #0x8]
1006b0cb4:     	ldr	x8, [x8, #0x30]
1006b0cb8:     	blr	x8
1006b0cbc:     	bl	0x1006b24ac <_module_var_accessor_backend$services$canvas_collaboration$edit_leases$require>
1006b0cc0:     	cbz	x0, 0x1006b1a50 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2a90>
1006b0cc4:     	mov	x21, x0
1006b0cc8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b0ccc:     	add	x8, x8, #0xf78
1006b0cd0:     	ldr	x2, [x8, #0x160]
1006b0cd4:     	ldur	x0, [x29, #-0xf8]
1006b0cd8:     	ldr	x1, [sp, #0x98]
1006b0cdc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b0ce0:     	cbz	x0, 0x1006b1374 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x23b4>
1006b0ce4:     	mov	x22, x0
1006b0ce8:     	ldr	x8, [sp, #0xa0]
1006b0cec:     	mov	w9, #0x1a               ; =26
1006b0cf0:     	str	w9, [x8, #0x28]
1006b0cf4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b0cf8:     	ldr	x2, [x8, #0xc8]
1006b0cfc:     	ldur	x0, [x29, #-0xf8]
1006b0d00:     	mov	x1, x22
1006b0d04:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
1006b0d08:     	mov	x23, x0
1006b0d0c:     	ldr	x8, [x22]
1006b0d10:     	subs	x8, x8, #0x1
1006b0d14:     	str	x8, [x22]
1006b0d18:     	b.ne	0x1006b0d2c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1d6c>
1006b0d1c:     	ldr	x8, [x22, #0x8]
1006b0d20:     	ldr	x8, [x8, #0x30]
1006b0d24:     	mov	x0, x22
1006b0d28:     	blr	x8
1006b0d2c:     	cbz	x23, 0x1006b1374 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x23b4>
1006b0d30:     	mov	x0, x23
1006b0d34:     	mov	x1, x27
1006b0d38:     	bl	0x1024330e4 <_RICH_COMPARE_LE_OBJECT_OBJECT_OBJECT>
1006b0d3c:     	mov	x22, x0
1006b0d40:     	ldr	x8, [x23]
1006b0d44:     	subs	x8, x8, #0x1
1006b0d48:     	str	x8, [x23]
1006b0d4c:     	b.ne	0x1006b0d60 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1da0>
1006b0d50:     	ldr	x8, [x23, #0x8]
1006b0d54:     	ldr	x8, [x8, #0x30]
1006b0d58:     	mov	x0, x23
1006b0d5c:     	blr	x8
1006b0d60:     	cbz	x22, 0x1006b1374 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x23b4>
1006b0d64:     	mov	x0, x22
1006b0d68:     	bl	0x1006b25d0 <_CHECK_IF_TRUE>
1006b0d6c:     	cmp	w0, #0x1
1006b0d70:     	b.eq	0x1006b0dc4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1e04>
1006b0d74:     	cmn	w0, #0x1
1006b0d78:     	b.eq	0x1006b1558 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2598>
1006b0d7c:     	ldr	x8, [x22]
1006b0d80:     	subs	x8, x8, #0x1
1006b0d84:     	str	x8, [x22]
1006b0d88:     	b.ne	0x1006b0d9c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1ddc>
1006b0d8c:     	ldr	x8, [x22, #0x8]
1006b0d90:     	ldr	x8, [x8, #0x30]
1006b0d94:     	mov	x0, x22
1006b0d98:     	blr	x8
1006b0d9c:     	ldr	x8, [sp, #0xa8]
1006b0da0:     	cbz	x8, 0x1006b158c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x25cc>
1006b0da4:     	ldp	x8, x1, [sp, #0xa0]
1006b0da8:     	mov	w9, #0x1a               ; =26
1006b0dac:     	str	w9, [x8, #0x28]
1006b0db0:     	ldur	x0, [x29, #-0xf8]
1006b0db4:     	ldr	x2, [sp, #0x98]
1006b0db8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006b0dbc:     	mov	x22, x0
1006b0dc0:     	cbz	x0, 0x1006b1374 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x23b4>
1006b0dc4:     	adrp	x11, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b0dc8:     	add	x11, x11, #0xd0
1006b0dcc:     	ldr	x8, [x11, #0x10]
1006b0dd0:     	ldr	x9, [sp, #0xa0]
1006b0dd4:     	mov	w10, #0x1a              ; =26
1006b0dd8:     	str	w10, [x9, #0x28]
1006b0ddc:     	stur	x22, [x29, #-0x80]
1006b0de0:     	ldr	q0, [x11]
1006b0de4:     	stur	q0, [x29, #-0x78]
1006b0de8:     	stur	x8, [x29, #-0x68]
1006b0dec:     	sub	x2, x29, #0x80
1006b0df0:     	ldur	x0, [x29, #-0xf8]
1006b0df4:     	mov	x1, x21
1006b0df8:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1006b0dfc:     	mov	x21, x0
1006b0e00:     	ldr	x8, [x22]
1006b0e04:     	subs	x8, x8, #0x1
1006b0e08:     	str	x8, [x22]
1006b0e0c:     	b.ne	0x1006b0e20 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1e60>
1006b0e10:     	ldr	x8, [x22, #0x8]
1006b0e14:     	ldr	x8, [x8, #0x30]
1006b0e18:     	mov	x0, x22
1006b0e1c:     	blr	x8
1006b0e20:     	cbz	x21, 0x1006b1374 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x23b4>
1006b0e24:     	ldr	x8, [x21]
1006b0e28:     	subs	x8, x8, #0x1
1006b0e2c:     	str	x8, [x21]
1006b0e30:     	b.ne	0x1006b0e44 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1e84>
1006b0e34:     	ldr	x8, [x21, #0x8]
1006b0e38:     	ldr	x8, [x8, #0x30]
1006b0e3c:     	mov	x0, x21
1006b0e40:     	blr	x8
1006b0e44:     	ldr	x8, [sp, #0xe8]
1006b0e48:     	cbz	x8, 0x1006b14cc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x250c>
1006b0e4c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b0e50:     	ldr	x2, [x8, #0xf0]
1006b0e54:     	ldur	x0, [x29, #-0xf8]
1006b0e58:     	ldr	x1, [sp, #0xe8]
1006b0e5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b0e60:     	cbz	x0, 0x1006b1420 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2460>
1006b0e64:     	mov	x21, x0
1006b0e68:     	ldr	x8, [sp, #0xf8]
1006b0e6c:     	cbz	x8, 0x1006b14d8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2518>
1006b0e70:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b0e74:     	ldr	x23, [x8, #0xf8]
1006b0e78:     	ldur	x25, [x29, #-0xf8]
1006b0e7c:     	mov	x0, x25
1006b0e80:     	mov	w1, #0x2                ; =2
1006b0e84:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006b0e88:     	mov	x22, x0
1006b0e8c:     	ldr	x9, [sp, #0xf8]
1006b0e90:     	ldr	x8, [x9]
1006b0e94:     	add	x8, x8, #0x1
1006b0e98:     	str	x8, [x9]
1006b0e9c:     	str	x9, [x0, #0x18]
1006b0ea0:     	ldr	x9, [sp, #0xc0]
1006b0ea4:     	ldr	x8, [x9]
1006b0ea8:     	add	x8, x8, #0x1
1006b0eac:     	str	x8, [x9]
1006b0eb0:     	str	x9, [x0, #0x20]
1006b0eb4:     	ldr	x8, [sp, #0xa0]
1006b0eb8:     	mov	w9, #0x1b               ; =27
1006b0ebc:     	str	w9, [x8, #0x28]
1006b0ec0:     	stp	x23, x0, [x29, #-0x80]
1006b0ec4:     	sub	x2, x29, #0x80
1006b0ec8:     	mov	x0, x25
1006b0ecc:     	mov	x1, x21
1006b0ed0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006b0ed4:     	mov	x23, x0
1006b0ed8:     	ldr	x8, [x21]
1006b0edc:     	subs	x8, x8, #0x1
1006b0ee0:     	str	x8, [x21]
1006b0ee4:     	b.eq	0x1006b0f00 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1f40>
1006b0ee8:     	ldr	x8, [x22]
1006b0eec:     	subs	x8, x8, #0x1
1006b0ef0:     	str	x8, [x22]
1006b0ef4:     	b.eq	0x1006b0f20 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1f60>
1006b0ef8:     	cbnz	x23, 0x1006b0f34 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1f74>
1006b0efc:     	b	0x1006b1420 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2460>
1006b0f00:     	ldr	x8, [x21, #0x8]
1006b0f04:     	ldr	x8, [x8, #0x30]
1006b0f08:     	mov	x0, x21
1006b0f0c:     	blr	x8
1006b0f10:     	ldr	x8, [x22]
1006b0f14:     	subs	x8, x8, #0x1
1006b0f18:     	str	x8, [x22]
1006b0f1c:     	b.ne	0x1006b0ef8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1f38>
1006b0f20:     	ldr	x8, [x22, #0x8]
1006b0f24:     	ldr	x8, [x8, #0x30]
1006b0f28:     	mov	x0, x22
1006b0f2c:     	blr	x8
1006b0f30:     	cbz	x23, 0x1006b1420 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2460>
1006b0f34:     	ldr	x8, [sp, #0xa0]
1006b0f38:     	mov	w9, #0x1b               ; =27
1006b0f3c:     	str	w9, [x8, #0x28]
1006b0f40:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b0f44:     	ldr	x2, [x8, #0x108]
1006b0f48:     	ldur	x0, [x29, #-0xf8]
1006b0f4c:     	mov	x1, x23
1006b0f50:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006b0f54:     	mov	x22, x0
1006b0f58:     	ldr	x8, [x23]
1006b0f5c:     	subs	x8, x8, #0x1
1006b0f60:     	str	x8, [x23]
1006b0f64:     	b.ne	0x1006b0f78 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1fb8>
1006b0f68:     	ldr	x8, [x23, #0x8]
1006b0f6c:     	ldr	x8, [x8, #0x30]
1006b0f70:     	mov	x0, x23
1006b0f74:     	blr	x8
1006b0f78:     	cbz	x22, 0x1006b1420 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2460>
1006b0f7c:     	cbz	x28, 0x1006b0fa0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1fe0>
1006b0f80:     	ldr	x8, [x28]
1006b0f84:     	subs	x8, x8, #0x1
1006b0f88:     	str	x8, [x28]
1006b0f8c:     	b.ne	0x1006b0fa0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1fe0>
1006b0f90:     	mov	x0, x28
1006b0f94:     	ldr	x8, [x28, #0x8]
1006b0f98:     	ldr	x8, [x8, #0x30]
1006b0f9c:     	blr	x8
1006b0fa0:     	bl	0x1006b24ac <_module_var_accessor_backend$services$canvas_collaboration$edit_leases$require>
1006b0fa4:     	cbz	x0, 0x1006b1a6c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2aac>
1006b0fa8:     	mov	x21, x0
1006b0fac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b0fb0:     	ldr	x8, [x8, #0x388]
1006b0fb4:     	cmp	x22, x8
1006b0fb8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b0fbc:     	ldr	x8, [x8, #0x380]
1006b0fc0:     	csel	x23, x24, x8, eq
1006b0fc4:     	mov	x0, x23
1006b0fc8:     	bl	0x1006b25d0 <_CHECK_IF_TRUE>
1006b0fcc:     	cmp	w0, #0x1
1006b0fd0:     	b.ne	0x1006b0fe4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2024>
1006b0fd4:     	ldr	x8, [x23]
1006b0fd8:     	add	x8, x8, #0x1
1006b0fdc:     	str	x8, [x23]
1006b0fe0:     	b	0x1006b10d0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2110>
1006b0fe4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b0fe8:     	ldr	x2, [x8, #0x110]
1006b0fec:     	ldur	x0, [x29, #-0xf8]
1006b0ff0:     	mov	x1, x22
1006b0ff4:     	bl	0x1006b2838 <_LOOKUP_SUBSCRIPT>
1006b0ff8:     	cbz	x0, 0x1006b1494 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x24d4>
1006b0ffc:     	mov	x28, x0
1006b1000:     	ldur	x8, [x29, #-0xf0]
1006b1004:     	ldr	x1, [x8, #0x10]
1006b1008:     	cbz	x1, 0x1006b1608 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2648>
1006b100c:     	mov	x0, x28
1006b1010:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
1006b1014:     	mov	x23, x0
1006b1018:     	ldr	x8, [x28]
1006b101c:     	subs	x8, x8, #0x1
1006b1020:     	str	x8, [x28]
1006b1024:     	b.ne	0x1006b1038 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2078>
1006b1028:     	ldr	x8, [x28, #0x8]
1006b102c:     	ldr	x8, [x8, #0x30]
1006b1030:     	mov	x0, x28
1006b1034:     	blr	x8
1006b1038:     	cbz	x23, 0x1006b1494 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x24d4>
1006b103c:     	mov	x0, x23
1006b1040:     	bl	0x1006b25d0 <_CHECK_IF_TRUE>
1006b1044:     	cmp	w0, #0x1
1006b1048:     	b.eq	0x1006b1058 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2098>
1006b104c:     	cmn	w0, #0x1
1006b1050:     	b.ne	0x1006b10d0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2110>
1006b1054:     	b	0x1006b164c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x268c>
1006b1058:     	ldr	x8, [x23]
1006b105c:     	subs	x8, x8, #0x1
1006b1060:     	str	x8, [x23]
1006b1064:     	b.ne	0x1006b1078 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x20b8>
1006b1068:     	ldr	x8, [x23, #0x8]
1006b106c:     	ldr	x8, [x8, #0x30]
1006b1070:     	mov	x0, x23
1006b1074:     	blr	x8
1006b1078:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b107c:     	ldr	x2, [x8, #0x118]
1006b1080:     	ldur	x0, [x29, #-0xf8]
1006b1084:     	mov	x1, x22
1006b1088:     	bl	0x1006b2838 <_LOOKUP_SUBSCRIPT>
1006b108c:     	cbz	x0, 0x1006b1494 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x24d4>
1006b1090:     	mov	x28, x0
1006b1094:     	ldr	x8, [sp, #0xf0]
1006b1098:     	ldr	x1, [x8, #0x10]
1006b109c:     	cbz	x1, 0x1006b168c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x26cc>
1006b10a0:     	mov	x0, x28
1006b10a4:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
1006b10a8:     	mov	x23, x0
1006b10ac:     	ldr	x8, [x28]
1006b10b0:     	subs	x8, x8, #0x1
1006b10b4:     	str	x8, [x28]
1006b10b8:     	b.ne	0x1006b10cc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x210c>
1006b10bc:     	ldr	x8, [x28, #0x8]
1006b10c0:     	ldr	x8, [x8, #0x30]
1006b10c4:     	mov	x0, x28
1006b10c8:     	blr	x8
1006b10cc:     	cbz	x23, 0x1006b1494 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x24d4>
1006b10d0:     	adrp	x11, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b10d4:     	add	x11, x11, #0xe0
1006b10d8:     	ldr	x8, [x11]
1006b10dc:     	ldr	x9, [sp, #0xa0]
1006b10e0:     	mov	w10, #0x1c              ; =28
1006b10e4:     	str	w10, [x9, #0x28]
1006b10e8:     	stur	x23, [x29, #-0x80]
1006b10ec:     	ldr	q0, [x11, #0x40]
1006b10f0:     	stur	q0, [x29, #-0x78]
1006b10f4:     	stur	x8, [x29, #-0x68]
1006b10f8:     	sub	x2, x29, #0x80
1006b10fc:     	ldur	x0, [x29, #-0xf8]
1006b1100:     	mov	x1, x21
1006b1104:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1006b1108:     	mov	x21, x0
1006b110c:     	ldr	x8, [x23]
1006b1110:     	subs	x8, x8, #0x1
1006b1114:     	str	x8, [x23]
1006b1118:     	b.ne	0x1006b112c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x216c>
1006b111c:     	ldr	x8, [x23, #0x8]
1006b1120:     	ldr	x8, [x8, #0x30]
1006b1124:     	mov	x0, x23
1006b1128:     	blr	x8
1006b112c:     	cbz	x21, 0x1006b1494 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x24d4>
1006b1130:     	ldr	x8, [x21]
1006b1134:     	subs	x8, x8, #0x1
1006b1138:     	str	x8, [x21]
1006b113c:     	b.ne	0x1006b1150 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2190>
1006b1140:     	ldr	x8, [x21, #0x8]
1006b1144:     	ldr	x8, [x8, #0x30]
1006b1148:     	mov	x0, x21
1006b114c:     	blr	x8
1006b1150:     	ldur	x0, [x29, #-0xf8]
1006b1154:     	bl	0x1006b2dac <_CONSIDER_THREADING>
1006b1158:     	mov	x28, x22
1006b115c:     	ldr	x8, [sp, #0x98]
1006b1160:     	str	x8, [sp, #0xc8]
1006b1164:     	ldr	x21, [sp, #0xc0]
1006b1168:     	tbnz	w0, #0x0, 0x1006b0ad0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1b10>
1006b116c:     	ldur	x9, [x29, #-0xf8]
1006b1170:     	ldr	q0, [x9, #0x60]
1006b1174:     	stur	q0, [x29, #-0xa0]
1006b1178:     	ldr	x8, [x9, #0x70]
1006b117c:     	stur	x8, [x29, #-0x90]
1006b1180:     	stp	xzr, xzr, [x9, #0x68]
1006b1184:     	str	xzr, [x9, #0x60]
1006b1188:     	mov	w23, #0x17              ; =23
1006b118c:     	b	0x1006b1704 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2744>
1006b1190:     	mov	x28, #0x0               ; =0
1006b1194:     	mov	x21, #0x0               ; =0
1006b1198:     	mov	x27, #0x0               ; =0
1006b119c:     	mov	x26, #0x0               ; =0
1006b11a0:     	mov	x22, #0x0               ; =0
1006b11a4:     	ldur	x9, [x29, #-0xf8]
1006b11a8:     	ldr	q0, [x9, #0x60]
1006b11ac:     	stur	q0, [x29, #-0xa0]
1006b11b0:     	ldr	x8, [x9, #0x70]
1006b11b4:     	stur	x8, [x29, #-0x90]
1006b11b8:     	stp	xzr, xzr, [x9, #0x68]
1006b11bc:     	str	xzr, [x9, #0x60]
1006b11c0:     	mov	w1, #0x10               ; =16
1006b11c4:     	b	0x1006b07a0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x17e0>
1006b11c8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1006b11cc:     	ldr	x8, [x23, #0x8]
1006b11d0:     	ldr	x8, [x8, #0xe0]
1006b11d4:     	cbz	x8, 0x1006b1adc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2b1c>
1006b11d8:     	mov	x0, x23
1006b11dc:     	blr	x8
1006b11e0:     	cbz	x0, 0x1006b1360 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x23a0>
1006b11e4:     	mov	x28, x0
1006b11e8:     	ldr	x8, [x0]
1006b11ec:     	add	x8, x8, #0x1
1006b11f0:     	str	x8, [x0]
1006b11f4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b11f8:     	ldr	x2, [x8, #0x48]
1006b11fc:     	sub	x1, x29, #0xa0
1006b1200:     	ldur	x0, [x29, #-0xf8]
1006b1204:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006b1208:     	ldur	x8, [x29, #-0xa0]
1006b120c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b1210:     	ldr	x9, [x9, #0x388]
1006b1214:     	cmp	x8, x9
1006b1218:     	b.eq	0x1006b1238 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2278>
1006b121c:     	cbz	x8, 0x1006b1238 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2278>
1006b1220:     	sub	x8, x29, #0xa0
1006b1224:     	sub	x1, x29, #0xa0
1006b1228:     	orr	x2, x8, #0x8
1006b122c:     	add	x3, x8, #0x10
1006b1230:     	ldur	x0, [x29, #-0xf8]
1006b1234:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006b1238:     	ldur	x1, [x29, #-0x98]
1006b123c:     	ldur	x8, [x29, #-0xf8]
1006b1240:     	ldr	x0, [x8, #0x140]
1006b1244:     	bl	0x1006b2cdc <_CHAIN_EXCEPTION>
1006b1248:     	b	0x1006b129c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x22dc>
1006b124c:     	mov	x28, #0x0               ; =0
1006b1250:     	mov	x21, #0x0               ; =0
1006b1254:     	mov	x22, #0x0               ; =0
1006b1258:     	mov	x12, #0x0               ; =0
1006b125c:     	ldur	x9, [x29, #-0xf8]
1006b1260:     	ldr	q0, [x9, #0x60]
1006b1264:     	stur	q0, [x29, #-0xa0]
1006b1268:     	ldr	x8, [x9, #0x70]
1006b126c:     	stur	x8, [x29, #-0x90]
1006b1270:     	stp	xzr, xzr, [x9, #0x68]
1006b1274:     	str	xzr, [x9, #0x60]
1006b1278:     	mov	w1, #0x17               ; =23
1006b127c:     	b	0x1006b0764 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x17a4>
1006b1280:     	ldur	x9, [x29, #-0xf8]
1006b1284:     	ldr	q0, [x9, #0x60]
1006b1288:     	stur	q0, [x29, #-0xa0]
1006b128c:     	ldr	x8, [x9, #0x70]
1006b1290:     	stur	x8, [x29, #-0x90]
1006b1294:     	stp	xzr, xzr, [x9, #0x68]
1006b1298:     	str	xzr, [x9, #0x60]
1006b129c:     	mov	w24, #0x11              ; =17
1006b12a0:     	ldur	q0, [x29, #-0xa0]
1006b12a4:     	stur	q0, [x29, #-0x80]
1006b12a8:     	ldur	x8, [x29, #-0x90]
1006b12ac:     	stur	x8, [x29, #-0x70]
1006b12b0:     	stp	xzr, xzr, [x29, #-0x98]
1006b12b4:     	stur	xzr, [x29, #-0xa0]
1006b12b8:     	mov	x25, x28
1006b12bc:     	ldr	x8, [x25]
1006b12c0:     	subs	x8, x8, #0x1
1006b12c4:     	str	x8, [x25]
1006b12c8:     	b.ne	0x1006b12dc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x231c>
1006b12cc:     	mov	x0, x25
1006b12d0:     	ldr	x8, [x25, #0x8]
1006b12d4:     	ldr	x8, [x8, #0x30]
1006b12d8:     	blr	x8
1006b12dc:     	ldr	x8, [x23]
1006b12e0:     	subs	x8, x8, #0x1
1006b12e4:     	str	x8, [x23]
1006b12e8:     	b.ne	0x1006b12fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x233c>
1006b12ec:     	ldr	x8, [x23, #0x8]
1006b12f0:     	ldr	x8, [x8, #0x30]
1006b12f4:     	mov	x0, x23
1006b12f8:     	blr	x8
1006b12fc:     	mov	x28, #0x0               ; =0
1006b1300:     	mov	x21, #0x0               ; =0
1006b1304:     	mov	x27, #0x0               ; =0
1006b1308:     	mov	x26, #0x0               ; =0
1006b130c:     	ldur	q0, [x29, #-0x80]
1006b1310:     	stur	q0, [x29, #-0xa0]
1006b1314:     	ldur	x8, [x29, #-0x70]
1006b1318:     	stur	x8, [x29, #-0x90]
1006b131c:     	ldp	x10, x9, [sp, #0xb0]
1006b1320:     	ldp	x20, x11, [sp, #0xa0]
1006b1324:     	mov	x22, x25
1006b1328:     	ldr	x12, [sp, #0xc0]
1006b132c:     	mov	x1, x24
1006b1330:     	b	0x1006af590 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x5d0>
1006b1334:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006b1338:     	ldr	x2, [x8, #0xfd8]
1006b133c:     	sub	x1, x29, #0xa0
1006b1340:     	mov	x0, x25
1006b1344:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006b1348:     	mov	x28, #0x0               ; =0
1006b134c:     	mov	x27, #0x0               ; =0
1006b1350:     	mov	x26, #0x0               ; =0
1006b1354:     	mov	x22, #0x0               ; =0
1006b1358:     	mov	x12, #0x0               ; =0
1006b135c:     	b	0x1006b0490 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x14d0>
1006b1360:     	ldur	x0, [x29, #-0xf8]
1006b1364:     	bl	0x1006b2bc4 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006b1368:     	mov	x25, #0x0               ; =0
1006b136c:     	tbnz	w0, #0x0, 0x1006b1b20 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2b60>
1006b1370:     	b	0x1006b1bf4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2c34>
1006b1374:     	ldur	x9, [x29, #-0xf8]
1006b1378:     	ldr	q0, [x9, #0x60]
1006b137c:     	stur	q0, [x29, #-0xa0]
1006b1380:     	ldr	x8, [x9, #0x70]
1006b1384:     	stur	x8, [x29, #-0x90]
1006b1388:     	stp	xzr, xzr, [x9, #0x68]
1006b138c:     	str	xzr, [x9, #0x60]
1006b1390:     	mov	w23, #0x1a              ; =26
1006b1394:     	b	0x1006b1708 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2748>
1006b1398:     	ldur	x9, [x29, #-0xf8]
1006b139c:     	ldr	q0, [x9, #0x60]
1006b13a0:     	stur	q0, [x29, #-0xa0]
1006b13a4:     	ldr	x8, [x9, #0x70]
1006b13a8:     	stur	x8, [x29, #-0x90]
1006b13ac:     	stp	xzr, xzr, [x9, #0x68]
1006b13b0:     	str	xzr, [x9, #0x60]
1006b13b4:     	mov	w24, #0x12              ; =18
1006b13b8:     	b	0x1006b12a0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x22e0>
1006b13bc:     	ldur	x9, [x29, #-0xf8]
1006b13c0:     	ldr	q0, [x9, #0x60]
1006b13c4:     	stur	q0, [x29, #-0xa0]
1006b13c8:     	ldr	x8, [x9, #0x70]
1006b13cc:     	stur	x8, [x29, #-0x90]
1006b13d0:     	stp	xzr, xzr, [x9, #0x68]
1006b13d4:     	str	xzr, [x9, #0x60]
1006b13d8:     	ldr	x8, [x21]
1006b13dc:     	subs	x8, x8, #0x1
1006b13e0:     	str	x8, [x21]
1006b13e4:     	b.ne	0x1006b129c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x22dc>
1006b13e8:     	ldr	x8, [x21, #0x8]
1006b13ec:     	ldr	x8, [x8, #0x30]
1006b13f0:     	mov	x0, x21
1006b13f4:     	blr	x8
1006b13f8:     	b	0x1006b129c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x22dc>
1006b13fc:     	ldur	x9, [x29, #-0xf8]
1006b1400:     	ldr	q0, [x9, #0x60]
1006b1404:     	stur	q0, [x29, #-0xa0]
1006b1408:     	ldr	x8, [x9, #0x70]
1006b140c:     	stur	x8, [x29, #-0x90]
1006b1410:     	stp	xzr, xzr, [x9, #0x68]
1006b1414:     	str	xzr, [x9, #0x60]
1006b1418:     	mov	w24, #0x10              ; =16
1006b141c:     	b	0x1006b12a0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x22e0>
1006b1420:     	ldur	x9, [x29, #-0xf8]
1006b1424:     	ldr	q0, [x9, #0x60]
1006b1428:     	stur	q0, [x29, #-0xa0]
1006b142c:     	ldr	x8, [x9, #0x70]
1006b1430:     	stur	x8, [x29, #-0x90]
1006b1434:     	stp	xzr, xzr, [x9, #0x68]
1006b1438:     	str	xzr, [x9, #0x60]
1006b143c:     	mov	w23, #0x1b              ; =27
1006b1440:     	b	0x1006b1708 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2748>
1006b1444:     	ldur	x9, [x29, #-0xf8]
1006b1448:     	ldr	q0, [x9, #0x60]
1006b144c:     	stur	q0, [x29, #-0xa0]
1006b1450:     	ldr	x8, [x9, #0x70]
1006b1454:     	stur	x8, [x29, #-0x90]
1006b1458:     	stp	xzr, xzr, [x9, #0x68]
1006b145c:     	str	xzr, [x9, #0x60]
1006b1460:     	mov	w23, #0x18              ; =24
1006b1464:     	b	0x1006b1488 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x24c8>
1006b1468:     	ldur	x9, [x29, #-0xf8]
1006b146c:     	ldr	q0, [x9, #0x60]
1006b1470:     	stur	q0, [x29, #-0xa0]
1006b1474:     	ldr	x8, [x9, #0x70]
1006b1478:     	stur	x8, [x29, #-0x90]
1006b147c:     	stp	xzr, xzr, [x9, #0x68]
1006b1480:     	str	xzr, [x9, #0x60]
1006b1484:     	mov	w23, #0x19              ; =25
1006b1488:     	ldr	x8, [sp, #0xc8]
1006b148c:     	str	x8, [sp, #0x98]
1006b1490:     	b	0x1006b1708 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2748>
1006b1494:     	ldur	x9, [x29, #-0xf8]
1006b1498:     	ldr	q0, [x9, #0x60]
1006b149c:     	stur	q0, [x29, #-0xa0]
1006b14a0:     	ldr	x8, [x9, #0x70]
1006b14a4:     	stur	x8, [x29, #-0x90]
1006b14a8:     	stp	xzr, xzr, [x9, #0x68]
1006b14ac:     	str	xzr, [x9, #0x60]
1006b14b0:     	b	0x1006b1700 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2740>
1006b14b4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b14b8:     	ldr	x2, [x8, #0x90]
1006b14bc:     	sub	x1, x29, #0xa0
1006b14c0:     	mov	x0, x25
1006b14c4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006b14c8:     	b	0x1006b06c8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1708>
1006b14cc:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b14d0:     	ldr	x2, [x8, #0xe8]
1006b14d4:     	b	0x1006b1500 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2540>
1006b14d8:     	ldr	x8, [x21]
1006b14dc:     	subs	x8, x8, #0x1
1006b14e0:     	str	x8, [x21]
1006b14e4:     	b.ne	0x1006b14f8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2538>
1006b14e8:     	ldr	x8, [x21, #0x8]
1006b14ec:     	ldr	x8, [x8, #0x30]
1006b14f0:     	mov	x0, x21
1006b14f4:     	blr	x8
1006b14f8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b14fc:     	ldr	x2, [x8, #0x100]
1006b1500:     	sub	x1, x29, #0xa0
1006b1504:     	ldur	x0, [x29, #-0xf8]
1006b1508:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006b150c:     	ldur	x8, [x29, #-0xa0]
1006b1510:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b1514:     	ldr	x9, [x9, #0x388]
1006b1518:     	cmp	x8, x9
1006b151c:     	b.eq	0x1006b153c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x257c>
1006b1520:     	cbz	x8, 0x1006b153c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x257c>
1006b1524:     	sub	x8, x29, #0xa0
1006b1528:     	sub	x1, x29, #0xa0
1006b152c:     	orr	x2, x8, #0x8
1006b1530:     	add	x3, x8, #0x10
1006b1534:     	ldur	x0, [x29, #-0xf8]
1006b1538:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006b153c:     	ldur	x1, [x29, #-0x98]
1006b1540:     	ldur	x8, [x29, #-0xf8]
1006b1544:     	ldr	x0, [x8, #0x140]
1006b1548:     	bl	0x1006b2cdc <_CHAIN_EXCEPTION>
1006b154c:     	mov	x28, #0x0               ; =0
1006b1550:     	mov	w23, #0x1b              ; =27
1006b1554:     	b	0x1006b1708 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2748>
1006b1558:     	ldur	x9, [x29, #-0xf8]
1006b155c:     	ldr	q0, [x9, #0x60]
1006b1560:     	stur	q0, [x29, #-0xa0]
1006b1564:     	ldr	x8, [x9, #0x70]
1006b1568:     	stur	x8, [x29, #-0x90]
1006b156c:     	stp	xzr, xzr, [x9, #0x68]
1006b1570:     	str	xzr, [x9, #0x60]
1006b1574:     	ldr	x8, [x22]
1006b1578:     	subs	x8, x8, #0x1
1006b157c:     	str	x8, [x22]
1006b1580:     	b.eq	0x1006b1634 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2674>
1006b1584:     	mov	w23, #0x1a              ; =26
1006b1588:     	b	0x1006b1708 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2748>
1006b158c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b1590:     	ldr	x2, [x8, #0x48]
1006b1594:     	sub	x1, x29, #0xa0
1006b1598:     	ldur	x0, [x29, #-0xf8]
1006b159c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006b15a0:     	ldur	x8, [x29, #-0xa0]
1006b15a4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b15a8:     	ldr	x9, [x9, #0x388]
1006b15ac:     	cmp	x8, x9
1006b15b0:     	b.eq	0x1006b15d0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2610>
1006b15b4:     	cbz	x8, 0x1006b15d0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2610>
1006b15b8:     	sub	x8, x29, #0xa0
1006b15bc:     	sub	x1, x29, #0xa0
1006b15c0:     	orr	x2, x8, #0x8
1006b15c4:     	add	x3, x8, #0x10
1006b15c8:     	ldur	x0, [x29, #-0xf8]
1006b15cc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006b15d0:     	ldur	x1, [x29, #-0x98]
1006b15d4:     	ldur	x8, [x29, #-0xf8]
1006b15d8:     	ldr	x0, [x8, #0x140]
1006b15dc:     	bl	0x1006b2cdc <_CHAIN_EXCEPTION>
1006b15e0:     	mov	w23, #0x1a              ; =26
1006b15e4:     	b	0x1006b1708 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2748>
1006b15e8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006b15ec:     	ldr	x2, [x8, #0xfe0]
1006b15f0:     	sub	x1, x29, #0xa0
1006b15f4:     	ldur	x0, [x29, #-0xf8]
1006b15f8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006b15fc:     	mov	x28, #0x0               ; =0
1006b1600:     	mov	x21, #0x0               ; =0
1006b1604:     	b	0x1006b0638 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x1678>
1006b1608:     	ldr	x8, [x28]
1006b160c:     	subs	x8, x8, #0x1
1006b1610:     	str	x8, [x28]
1006b1614:     	b.ne	0x1006b1628 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2668>
1006b1618:     	ldr	x8, [x28, #0x8]
1006b161c:     	ldr	x8, [x8, #0x30]
1006b1620:     	mov	x0, x28
1006b1624:     	blr	x8
1006b1628:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b162c:     	ldr	x2, [x8, #0x110]
1006b1630:     	b	0x1006b16b4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x26f4>
1006b1634:     	ldr	x8, [x22, #0x8]
1006b1638:     	ldr	x8, [x8, #0x30]
1006b163c:     	mov	x0, x22
1006b1640:     	blr	x8
1006b1644:     	mov	w23, #0x1a              ; =26
1006b1648:     	b	0x1006b1708 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2748>
1006b164c:     	ldur	x9, [x29, #-0xf8]
1006b1650:     	ldr	q0, [x9, #0x60]
1006b1654:     	stur	q0, [x29, #-0xa0]
1006b1658:     	ldr	x8, [x9, #0x70]
1006b165c:     	stur	x8, [x29, #-0x90]
1006b1660:     	stp	xzr, xzr, [x9, #0x68]
1006b1664:     	str	xzr, [x9, #0x60]
1006b1668:     	ldr	x8, [x23]
1006b166c:     	subs	x8, x8, #0x1
1006b1670:     	str	x8, [x23]
1006b1674:     	b.ne	0x1006b1700 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2740>
1006b1678:     	ldr	x8, [x23, #0x8]
1006b167c:     	ldr	x8, [x8, #0x30]
1006b1680:     	mov	x0, x23
1006b1684:     	blr	x8
1006b1688:     	b	0x1006b1700 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2740>
1006b168c:     	ldr	x8, [x28]
1006b1690:     	subs	x8, x8, #0x1
1006b1694:     	str	x8, [x28]
1006b1698:     	b.ne	0x1006b16ac <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x26ec>
1006b169c:     	ldr	x8, [x28, #0x8]
1006b16a0:     	ldr	x8, [x8, #0x30]
1006b16a4:     	mov	x0, x28
1006b16a8:     	blr	x8
1006b16ac:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b16b0:     	ldr	x2, [x8, #0x118]
1006b16b4:     	sub	x1, x29, #0xa0
1006b16b8:     	ldur	x0, [x29, #-0xf8]
1006b16bc:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006b16c0:     	ldur	x8, [x29, #-0xa0]
1006b16c4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b16c8:     	ldr	x9, [x9, #0x388]
1006b16cc:     	cmp	x8, x9
1006b16d0:     	b.eq	0x1006b16f0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2730>
1006b16d4:     	cbz	x8, 0x1006b16f0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2730>
1006b16d8:     	sub	x8, x29, #0xa0
1006b16dc:     	sub	x1, x29, #0xa0
1006b16e0:     	orr	x2, x8, #0x8
1006b16e4:     	add	x3, x8, #0x10
1006b16e8:     	ldur	x0, [x29, #-0xf8]
1006b16ec:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006b16f0:     	ldur	x1, [x29, #-0x98]
1006b16f4:     	ldur	x8, [x29, #-0xf8]
1006b16f8:     	ldr	x0, [x8, #0x140]
1006b16fc:     	bl	0x1006b2cdc <_CHAIN_EXCEPTION>
1006b1700:     	mov	w23, #0x1c              ; =28
1006b1704:     	mov	x28, x22
1006b1708:     	ldur	q0, [x29, #-0xa0]
1006b170c:     	stur	q0, [x29, #-0x80]
1006b1710:     	ldur	x8, [x29, #-0x90]
1006b1714:     	stur	x8, [x29, #-0x70]
1006b1718:     	stp	xzr, xzr, [x29, #-0x98]
1006b171c:     	stur	xzr, [x29, #-0xa0]
1006b1720:     	ldr	x8, [sp, #0x98]
1006b1724:     	str	x8, [sp, #0xc8]
1006b1728:     	ldr	x9, [sp, #0xc0]
1006b172c:     	ldr	x8, [x9]
1006b1730:     	subs	x8, x8, #0x1
1006b1734:     	str	x8, [x9]
1006b1738:     	b.ne	0x1006b174c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x278c>
1006b173c:     	ldr	x0, [sp, #0xc0]
1006b1740:     	ldr	x8, [x0, #0x8]
1006b1744:     	ldr	x8, [x8, #0x30]
1006b1748:     	blr	x8
1006b174c:     	ldr	x8, [x20]
1006b1750:     	subs	x8, x8, #0x1
1006b1754:     	str	x8, [x20]
1006b1758:     	b.ne	0x1006b176c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x27ac>
1006b175c:     	ldr	x8, [x20, #0x8]
1006b1760:     	ldr	x8, [x8, #0x30]
1006b1764:     	mov	x0, x20
1006b1768:     	blr	x8
1006b176c:     	mov	x12, #0x0               ; =0
1006b1770:     	ldur	q0, [x29, #-0x80]
1006b1774:     	stur	q0, [x29, #-0xa0]
1006b1778:     	ldur	x8, [x29, #-0x70]
1006b177c:     	stur	x8, [x29, #-0x90]
1006b1780:     	ldp	x10, x9, [sp, #0xb0]
1006b1784:     	ldr	x11, [sp, #0xa8]
1006b1788:     	ldr	x22, [sp, #0xc0]
1006b178c:     	ldr	x20, [sp, #0xa0]
1006b1790:     	ldr	x21, [sp, #0xc8]
1006b1794:     	mov	x1, x23
1006b1798:     	b	0x1006af590 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x5d0>
1006b179c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006b17a0:     	add	x0, x0, #0x9c7
1006b17a4:     	mov	x1, x20
1006b17a8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1006b17ac:     	ldur	x0, [x29, #-0xf8]
1006b17b0:     	bl	0x1006b2bc4 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006b17b4:     	tbnz	w0, #0x0, 0x1006b180c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x284c>
1006b17b8:     	ldur	x9, [x29, #-0xf8]
1006b17bc:     	ldr	q0, [x9, #0x60]
1006b17c0:     	stur	q0, [x29, #-0xa0]
1006b17c4:     	ldr	x8, [x9, #0x70]
1006b17c8:     	stp	xzr, xzr, [x9, #0x68]
1006b17cc:     	str	xzr, [x9, #0x60]
1006b17d0:     	stur	x8, [x29, #-0x70]
1006b17d4:     	ldur	q0, [x29, #-0xa0]
1006b17d8:     	stur	q0, [x29, #-0x80]
1006b17dc:     	stp	xzr, xzr, [x29, #-0x98]
1006b17e0:     	stur	xzr, [x29, #-0xa0]
1006b17e4:     	mov	w23, #0x17              ; =23
1006b17e8:     	cbz	x21, 0x1006b1804 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2844>
1006b17ec:     	str	x21, [sp, #0xc0]
1006b17f0:     	ldr	x8, [x21]
1006b17f4:     	subs	x8, x8, #0x1
1006b17f8:     	str	x8, [x21]
1006b17fc:     	b.ne	0x1006b174c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x278c>
1006b1800:     	b	0x1006b173c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x277c>
1006b1804:     	str	xzr, [sp, #0xc0]
1006b1808:     	b	0x1006b174c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x278c>
1006b180c:     	cbz	x21, 0x1006b1830 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2870>
1006b1810:     	ldr	x8, [x21]
1006b1814:     	subs	x8, x8, #0x1
1006b1818:     	str	x8, [x21]
1006b181c:     	b.ne	0x1006b1830 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2870>
1006b1820:     	ldr	x8, [x21, #0x8]
1006b1824:     	ldr	x8, [x8, #0x30]
1006b1828:     	mov	x0, x21
1006b182c:     	blr	x8
1006b1830:     	ldr	x8, [x20]
1006b1834:     	subs	x8, x8, #0x1
1006b1838:     	str	x8, [x20]
1006b183c:     	b.ne	0x1006b1850 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2890>
1006b1840:     	ldr	x8, [x20, #0x8]
1006b1844:     	ldr	x8, [x8, #0x30]
1006b1848:     	mov	x0, x20
1006b184c:     	blr	x8
1006b1850:     	ldr	x0, [sp, #0xb8]
1006b1854:     	bl	0x1024953cc <_MAKE_ITERATOR>
1006b1858:     	cbz	x0, 0x1006b19fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2a3c>
1006b185c:     	mov	x20, x0
1006b1860:     	mov	x22, #0x0               ; =0
1006b1864:     	mov	x25, x21
1006b1868:     	ldr	x8, [x20, #0x8]
1006b186c:     	ldr	x8, [x8, #0xe0]
1006b1870:     	cbz	x8, 0x1006b2094 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x30d4>
1006b1874:     	mov	x0, x20
1006b1878:     	blr	x8
1006b187c:     	cbz	x0, 0x1006b20a4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x30e4>
1006b1880:     	mov	x24, x0
1006b1884:     	cbz	x22, 0x1006b18a8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x28e8>
1006b1888:     	ldr	x8, [x22]
1006b188c:     	subs	x8, x8, #0x1
1006b1890:     	str	x8, [x22]
1006b1894:     	b.ne	0x1006b18a8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x28e8>
1006b1898:     	ldr	x8, [x22, #0x8]
1006b189c:     	ldr	x8, [x8, #0x30]
1006b18a0:     	mov	x0, x22
1006b18a4:     	blr	x8
1006b18a8:     	ldr	x8, [x24]
1006b18ac:     	add	x8, x8, #0x1
1006b18b0:     	str	x8, [x24]
1006b18b4:     	cbz	x25, 0x1006b18d8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2918>
1006b18b8:     	ldr	x8, [x25]
1006b18bc:     	subs	x8, x8, #0x1
1006b18c0:     	str	x8, [x25]
1006b18c4:     	b.ne	0x1006b18d8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2918>
1006b18c8:     	mov	x0, x25
1006b18cc:     	ldr	x8, [x25, #0x8]
1006b18d0:     	ldr	x8, [x8, #0x30]
1006b18d4:     	blr	x8
1006b18d8:     	ldur	x8, [x29, #-0xf0]
1006b18dc:     	ldr	x22, [x8, #0x10]
1006b18e0:     	cbz	x22, 0x1006b1a84 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2ac4>
1006b18e4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b18e8:     	ldr	x23, [x8, #0x30]
1006b18ec:     	mov	w0, #0x4                ; =4
1006b18f0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006b18f4:     	mov	x21, x0
1006b18f8:     	mov	x1, x23
1006b18fc:     	mov	x2, x22
1006b1900:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006b1904:     	ldr	x8, [sp, #0xf0]
1006b1908:     	ldr	x2, [x8, #0x10]
1006b190c:     	cbz	x2, 0x1006b1f4c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2f8c>
1006b1910:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b1914:     	ldr	x1, [x8, #0x130]
1006b1918:     	mov	x0, x21
1006b191c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006b1920:     	ldur	x8, [x29, #-0xe8]
1006b1924:     	ldr	x2, [x8, #0x10]
1006b1928:     	cbz	x2, 0x1006b1f58 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2f98>
1006b192c:     	adrp	x22, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b1930:     	add	x22, x22, #0x138
1006b1934:     	ldr	x1, [x22]
1006b1938:     	mov	x0, x21
1006b193c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006b1940:     	ldr	x23, [x22, #0x10]
1006b1944:     	ldr	x1, [x22, #0x20]
1006b1948:     	mov	x0, x27
1006b194c:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
1006b1950:     	cbz	x0, 0x1006b1fb0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2ff0>
1006b1954:     	mov	x22, x0
1006b1958:     	mov	x0, x21
1006b195c:     	mov	x1, x23
1006b1960:     	mov	x2, x22
1006b1964:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006b1968:     	ldr	x8, [x22]
1006b196c:     	subs	x8, x8, #0x1
1006b1970:     	str	x8, [x22]
1006b1974:     	b.ne	0x1006b1988 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x29c8>
1006b1978:     	ldr	x8, [x22, #0x8]
1006b197c:     	ldr	x8, [x8, #0x30]
1006b1980:     	mov	x0, x22
1006b1984:     	blr	x8
1006b1988:     	ldur	x0, [x29, #-0xf8]
1006b198c:     	ldr	x1, [sp, #0xb0]
1006b1990:     	mov	x2, x24
1006b1994:     	mov	x3, x21
1006b1998:     	bl	0x1006b2aa0 <_SET_SUBSCRIPT>
1006b199c:     	mov	x22, x0
1006b19a0:     	ldr	x8, [x21]
1006b19a4:     	subs	x8, x8, #0x1
1006b19a8:     	str	x8, [x21]
1006b19ac:     	b.ne	0x1006b19c0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2a00>
1006b19b0:     	ldr	x8, [x21, #0x8]
1006b19b4:     	ldr	x8, [x8, #0x30]
1006b19b8:     	mov	x0, x21
1006b19bc:     	blr	x8
1006b19c0:     	tbz	w22, #0x0, 0x1006b1ff0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3030>
1006b19c4:     	ldur	x0, [x29, #-0xf8]
1006b19c8:     	bl	0x1006b2dac <_CONSIDER_THREADING>
1006b19cc:     	mov	x22, x24
1006b19d0:     	mov	x25, x24
1006b19d4:     	tbnz	w0, #0x0, 0x1006b1868 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x28a8>
1006b19d8:     	ldur	x9, [x29, #-0xf8]
1006b19dc:     	ldr	q0, [x9, #0x60]
1006b19e0:     	stur	q0, [x29, #-0xa0]
1006b19e4:     	ldr	x8, [x9, #0x70]
1006b19e8:     	stur	x8, [x29, #-0x90]
1006b19ec:     	stp	xzr, xzr, [x9, #0x68]
1006b19f0:     	str	xzr, [x9, #0x60]
1006b19f4:     	mov	w23, #0x1d              ; =29
1006b19f8:     	b	0x1006b2010 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3050>
1006b19fc:     	mov	x12, #0x0               ; =0
1006b1a00:     	ldur	x9, [x29, #-0xf8]
1006b1a04:     	ldr	q0, [x9, #0x60]
1006b1a08:     	stur	q0, [x29, #-0xa0]
1006b1a0c:     	ldr	x8, [x9, #0x70]
1006b1a10:     	stur	x8, [x29, #-0x90]
1006b1a14:     	stp	xzr, xzr, [x9, #0x68]
1006b1a18:     	str	xzr, [x9, #0x60]
1006b1a1c:     	mov	w1, #0x1d               ; =29
1006b1a20:     	mov	x22, x21
1006b1a24:     	ldp	x10, x9, [sp, #0xb0]
1006b1a28:     	ldr	x11, [sp, #0xa8]
1006b1a2c:     	ldr	x20, [sp, #0xa0]
1006b1a30:     	ldr	x21, [sp, #0xc8]
1006b1a34:     	b	0x1006af590 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x5d0>
1006b1a38:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006b1a3c:     	ldr	x2, [x8, #0xfd8]
1006b1a40:     	sub	x1, x29, #0xa0
1006b1a44:     	ldur	x0, [x29, #-0xf8]
1006b1a48:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006b1a4c:     	b	0x1006b1460 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x24a0>
1006b1a50:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006b1a54:     	ldr	x2, [x8, #0xfd8]
1006b1a58:     	sub	x1, x29, #0xa0
1006b1a5c:     	ldur	x0, [x29, #-0xf8]
1006b1a60:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006b1a64:     	mov	w23, #0x1a              ; =26
1006b1a68:     	b	0x1006b1708 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2748>
1006b1a6c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006b1a70:     	ldr	x2, [x8, #0xfd8]
1006b1a74:     	sub	x1, x29, #0xa0
1006b1a78:     	ldur	x0, [x29, #-0xf8]
1006b1a7c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006b1a80:     	b	0x1006b1700 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2740>
1006b1a84:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b1a88:     	ldr	x2, [x8, #0x110]
1006b1a8c:     	sub	x1, x29, #0xa0
1006b1a90:     	ldur	x0, [x29, #-0xf8]
1006b1a94:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006b1a98:     	ldur	x8, [x29, #-0xa0]
1006b1a9c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b1aa0:     	ldr	x9, [x9, #0x388]
1006b1aa4:     	cmp	x8, x9
1006b1aa8:     	b.eq	0x1006b1ac8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2b08>
1006b1aac:     	cbz	x8, 0x1006b1ac8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2b08>
1006b1ab0:     	sub	x8, x29, #0xa0
1006b1ab4:     	sub	x1, x29, #0xa0
1006b1ab8:     	orr	x2, x8, #0x8
1006b1abc:     	add	x3, x8, #0x10
1006b1ac0:     	ldur	x0, [x29, #-0xf8]
1006b1ac4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006b1ac8:     	ldur	x1, [x29, #-0x98]
1006b1acc:     	ldur	x8, [x29, #-0xf8]
1006b1ad0:     	ldr	x0, [x8, #0x140]
1006b1ad4:     	bl	0x1006b2cdc <_CHAIN_EXCEPTION>
1006b1ad8:     	b	0x1006b200c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x304c>
1006b1adc:     	mov	x25, #0x0               ; =0
1006b1ae0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006b1ae4:     	add	x0, x0, #0x9c7
1006b1ae8:     	mov	x1, x23
1006b1aec:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1006b1af0:     	ldur	x0, [x29, #-0xf8]
1006b1af4:     	bl	0x1006b2bc4 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006b1af8:     	tbz	w0, #0x0, 0x1006b1bf4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2c34>
1006b1afc:     	cbz	x25, 0x1006b1b20 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2b60>
1006b1b00:     	ldr	x8, [x25]
1006b1b04:     	subs	x8, x8, #0x1
1006b1b08:     	str	x8, [x25]
1006b1b0c:     	b.ne	0x1006b1b20 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2b60>
1006b1b10:     	mov	x0, x25
1006b1b14:     	ldr	x8, [x25, #0x8]
1006b1b18:     	ldr	x8, [x8, #0x30]
1006b1b1c:     	blr	x8
1006b1b20:     	ldr	x8, [x23]
1006b1b24:     	subs	x8, x8, #0x1
1006b1b28:     	str	x8, [x23]
1006b1b2c:     	b.ne	0x1006b1b40 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2b80>
1006b1b30:     	ldr	x8, [x23, #0x8]
1006b1b34:     	ldr	x8, [x8, #0x30]
1006b1b38:     	mov	x0, x23
1006b1b3c:     	blr	x8
1006b1b40:     	mov	w8, #0x13               ; =19
1006b1b44:     	ldr	x9, [sp, #0xa0]
1006b1b48:     	str	w8, [x9, #0x28]
1006b1b4c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b1b50:     	ldr	x2, [x8, #0x60]
1006b1b54:     	ldur	x0, [x29, #-0xf8]
1006b1b58:     	ldp	x3, x1, [sp, #0xf8]
1006b1b5c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006b1b60:     	mov	x21, x0
1006b1b64:     	mov	x28, #0x0               ; =0
1006b1b68:     	cbz	x0, 0x1006b1c2c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2c6c>
1006b1b6c:     	str	xzr, [sp, #0xc8]
1006b1b70:     	mov	x27, #0x0               ; =0
1006b1b74:     	mov	x26, #0x0               ; =0
1006b1b78:     	ldur	x8, [x29, #-0xf8]
1006b1b7c:     	ldr	x0, [x8, #0x38]
1006b1b80:     	bl	0x1006aee80 <_popFrameStack>
1006b1b84:     	ldur	x9, [x29, #-0xf0]
1006b1b88:     	ldr	x8, [x9]
1006b1b8c:     	subs	x8, x8, #0x1
1006b1b90:     	str	x8, [x9]
1006b1b94:     	b.eq	0x1006b1c64 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2ca4>
1006b1b98:     	ldr	x9, [sp, #0xf0]
1006b1b9c:     	ldr	x8, [x9]
1006b1ba0:     	subs	x8, x8, #0x1
1006b1ba4:     	str	x8, [x9]
1006b1ba8:     	b.eq	0x1006b1c88 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2cc8>
1006b1bac:     	ldr	x9, [sp, #0xb8]
1006b1bb0:     	ldr	x8, [x9]
1006b1bb4:     	subs	x8, x8, #0x1
1006b1bb8:     	str	x8, [x9]
1006b1bbc:     	b.eq	0x1006b1cac <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2cec>
1006b1bc0:     	ldur	x9, [x29, #-0xe8]
1006b1bc4:     	ldr	x8, [x9]
1006b1bc8:     	subs	x8, x8, #0x1
1006b1bcc:     	str	x8, [x9]
1006b1bd0:     	b.eq	0x1006b1cd0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2d10>
1006b1bd4:     	ldr	x9, [sp, #0xb0]
1006b1bd8:     	ldr	x8, [x9]
1006b1bdc:     	subs	x8, x8, #0x1
1006b1be0:     	str	x8, [x9]
1006b1be4:     	b.eq	0x1006b1cf4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2d34>
1006b1be8:     	ldr	x8, [sp, #0xa8]
1006b1bec:     	cbnz	x8, 0x1006b1d0c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2d4c>
1006b1bf0:     	b	0x1006b1d30 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2d70>
1006b1bf4:     	ldur	x9, [x29, #-0xf8]
1006b1bf8:     	ldr	q0, [x9, #0x60]
1006b1bfc:     	stur	q0, [x29, #-0xa0]
1006b1c00:     	ldr	x8, [x9, #0x70]
1006b1c04:     	stp	xzr, xzr, [x9, #0x68]
1006b1c08:     	str	xzr, [x9, #0x60]
1006b1c0c:     	stur	x8, [x29, #-0x70]
1006b1c10:     	ldur	q0, [x29, #-0xa0]
1006b1c14:     	stur	q0, [x29, #-0x80]
1006b1c18:     	stp	xzr, xzr, [x29, #-0x98]
1006b1c1c:     	stur	xzr, [x29, #-0xa0]
1006b1c20:     	mov	w24, #0x10              ; =16
1006b1c24:     	cbnz	x25, 0x1006b12bc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x22fc>
1006b1c28:     	b	0x1006b12dc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x231c>
1006b1c2c:     	mov	x27, #0x0               ; =0
1006b1c30:     	mov	x26, #0x0               ; =0
1006b1c34:     	ldur	x9, [x29, #-0xf8]
1006b1c38:     	ldr	q0, [x9, #0x60]
1006b1c3c:     	stur	q0, [x29, #-0xa0]
1006b1c40:     	ldr	x8, [x9, #0x70]
1006b1c44:     	stur	x8, [x29, #-0x90]
1006b1c48:     	stp	xzr, xzr, [x9, #0x68]
1006b1c4c:     	str	xzr, [x9, #0x60]
1006b1c50:     	mov	w1, #0x13               ; =19
1006b1c54:     	ldp	x10, x9, [sp, #0xb0]
1006b1c58:     	ldr	x11, [sp, #0xa8]
1006b1c5c:     	mov	x22, x25
1006b1c60:     	b	0x1006b07a8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x17e8>
1006b1c64:     	ldur	x0, [x29, #-0xf0]
1006b1c68:     	ldr	x8, [x0, #0x8]
1006b1c6c:     	ldr	x8, [x8, #0x30]
1006b1c70:     	blr	x8
1006b1c74:     	ldr	x9, [sp, #0xf0]
1006b1c78:     	ldr	x8, [x9]
1006b1c7c:     	subs	x8, x8, #0x1
1006b1c80:     	str	x8, [x9]
1006b1c84:     	b.ne	0x1006b1bac <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2bec>
1006b1c88:     	mov	x0, x9
1006b1c8c:     	ldr	x8, [x9, #0x8]
1006b1c90:     	ldr	x8, [x8, #0x30]
1006b1c94:     	blr	x8
1006b1c98:     	ldr	x9, [sp, #0xb8]
1006b1c9c:     	ldr	x8, [x9]
1006b1ca0:     	subs	x8, x8, #0x1
1006b1ca4:     	str	x8, [x9]
1006b1ca8:     	b.ne	0x1006b1bc0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2c00>
1006b1cac:     	ldr	x0, [sp, #0xb8]
1006b1cb0:     	ldr	x8, [x0, #0x8]
1006b1cb4:     	ldr	x8, [x8, #0x30]
1006b1cb8:     	blr	x8
1006b1cbc:     	ldur	x9, [x29, #-0xe8]
1006b1cc0:     	ldr	x8, [x9]
1006b1cc4:     	subs	x8, x8, #0x1
1006b1cc8:     	str	x8, [x9]
1006b1ccc:     	b.ne	0x1006b1bd4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2c14>
1006b1cd0:     	ldur	x0, [x29, #-0xe8]
1006b1cd4:     	ldr	x8, [x0, #0x8]
1006b1cd8:     	ldr	x8, [x8, #0x30]
1006b1cdc:     	blr	x8
1006b1ce0:     	ldr	x9, [sp, #0xb0]
1006b1ce4:     	ldr	x8, [x9]
1006b1ce8:     	subs	x8, x8, #0x1
1006b1cec:     	str	x8, [x9]
1006b1cf0:     	b.ne	0x1006b1be8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2c28>
1006b1cf4:     	ldr	x0, [sp, #0xb0]
1006b1cf8:     	ldr	x8, [x0, #0x8]
1006b1cfc:     	ldr	x8, [x8, #0x30]
1006b1d00:     	blr	x8
1006b1d04:     	ldr	x8, [sp, #0xa8]
1006b1d08:     	cbz	x8, 0x1006b1d30 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2d70>
1006b1d0c:     	ldr	x9, [sp, #0xa8]
1006b1d10:     	ldr	x8, [x9]
1006b1d14:     	subs	x8, x8, #0x1
1006b1d18:     	str	x8, [x9]
1006b1d1c:     	b.ne	0x1006b1d30 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2d70>
1006b1d20:     	ldr	x0, [sp, #0xa8]
1006b1d24:     	ldr	x8, [x0, #0x8]
1006b1d28:     	ldr	x8, [x8, #0x30]
1006b1d2c:     	blr	x8
1006b1d30:     	ldr	x8, [sp, #0xc0]
1006b1d34:     	cbz	x8, 0x1006b1d5c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2d9c>
1006b1d38:     	ldr	x9, [sp, #0xc0]
1006b1d3c:     	ldr	x8, [x9]
1006b1d40:     	subs	x8, x8, #0x1
1006b1d44:     	str	x8, [x9]
1006b1d48:     	b.ne	0x1006b1d5c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2d9c>
1006b1d4c:     	ldr	x0, [sp, #0xc0]
1006b1d50:     	ldr	x8, [x0, #0x8]
1006b1d54:     	ldr	x8, [x8, #0x30]
1006b1d58:     	blr	x8
1006b1d5c:     	cbz	x25, 0x1006b1d80 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2dc0>
1006b1d60:     	ldr	x8, [x25]
1006b1d64:     	subs	x8, x8, #0x1
1006b1d68:     	str	x8, [x25]
1006b1d6c:     	b.ne	0x1006b1d80 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2dc0>
1006b1d70:     	mov	x0, x25
1006b1d74:     	ldr	x8, [x25, #0x8]
1006b1d78:     	ldr	x8, [x8, #0x30]
1006b1d7c:     	blr	x8
1006b1d80:     	cbz	x26, 0x1006b1da4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2de4>
1006b1d84:     	ldr	x8, [x26]
1006b1d88:     	subs	x8, x8, #0x1
1006b1d8c:     	str	x8, [x26]
1006b1d90:     	b.ne	0x1006b1da4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2de4>
1006b1d94:     	ldr	x8, [x26, #0x8]
1006b1d98:     	ldr	x8, [x8, #0x30]
1006b1d9c:     	mov	x0, x26
1006b1da0:     	blr	x8
1006b1da4:     	cbz	x27, 0x1006b1dc8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2e08>
1006b1da8:     	ldr	x8, [x27]
1006b1dac:     	subs	x8, x8, #0x1
1006b1db0:     	str	x8, [x27]
1006b1db4:     	b.ne	0x1006b1dc8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2e08>
1006b1db8:     	ldr	x8, [x27, #0x8]
1006b1dbc:     	ldr	x8, [x8, #0x30]
1006b1dc0:     	mov	x0, x27
1006b1dc4:     	blr	x8
1006b1dc8:     	ldr	x8, [sp, #0xc8]
1006b1dcc:     	cbz	x8, 0x1006b1df4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2e34>
1006b1dd0:     	ldr	x9, [sp, #0xc8]
1006b1dd4:     	ldr	x8, [x9]
1006b1dd8:     	subs	x8, x8, #0x1
1006b1ddc:     	str	x8, [x9]
1006b1de0:     	b.ne	0x1006b1df4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2e34>
1006b1de4:     	ldr	x0, [sp, #0xc8]
1006b1de8:     	ldr	x8, [x0, #0x8]
1006b1dec:     	ldr	x8, [x8, #0x30]
1006b1df0:     	blr	x8
1006b1df4:     	cbz	x28, 0x1006b1e18 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2e58>
1006b1df8:     	ldr	x8, [x28]
1006b1dfc:     	subs	x8, x8, #0x1
1006b1e00:     	str	x8, [x28]
1006b1e04:     	b.ne	0x1006b1e18 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2e58>
1006b1e08:     	mov	x0, x28
1006b1e0c:     	ldr	x8, [x28, #0x8]
1006b1e10:     	ldr	x8, [x8, #0x30]
1006b1e14:     	blr	x8
1006b1e18:     	ldr	x9, [sp, #0x100]
1006b1e1c:     	ldr	x8, [x9]
1006b1e20:     	subs	x8, x8, #0x1
1006b1e24:     	str	x8, [x9]
1006b1e28:     	b.eq	0x1006b1e94 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2ed4>
1006b1e2c:     	ldr	x9, [sp, #0xe8]
1006b1e30:     	ldr	x8, [x9]
1006b1e34:     	subs	x8, x8, #0x1
1006b1e38:     	str	x8, [x9]
1006b1e3c:     	b.eq	0x1006b1eb8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2ef8>
1006b1e40:     	ldr	x9, [sp, #0xf8]
1006b1e44:     	ldr	x8, [x9]
1006b1e48:     	subs	x8, x8, #0x1
1006b1e4c:     	str	x8, [x9]
1006b1e50:     	b.eq	0x1006b1edc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2f1c>
1006b1e54:     	ldr	x9, [sp, #0xd8]
1006b1e58:     	ldr	x8, [x9]
1006b1e5c:     	subs	x8, x8, #0x1
1006b1e60:     	str	x8, [x9]
1006b1e64:     	b.eq	0x1006b1f00 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2f40>
1006b1e68:     	ldr	x9, [sp, #0xd0]
1006b1e6c:     	ldr	x8, [x9]
1006b1e70:     	subs	x8, x8, #0x1
1006b1e74:     	str	x8, [x9]
1006b1e78:     	b.eq	0x1006b1f24 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2f64>
1006b1e7c:     	ldr	x8, [x19]
1006b1e80:     	subs	x8, x8, #0x1
1006b1e84:     	str	x8, [x19]
1006b1e88:     	mov	x0, x21
1006b1e8c:     	b.ne	0x1006afa48 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xa88>
1006b1e90:     	b	0x1006afa30 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xa70>
1006b1e94:     	ldr	x0, [sp, #0x100]
1006b1e98:     	ldr	x8, [x0, #0x8]
1006b1e9c:     	ldr	x8, [x8, #0x30]
1006b1ea0:     	blr	x8
1006b1ea4:     	ldr	x9, [sp, #0xe8]
1006b1ea8:     	ldr	x8, [x9]
1006b1eac:     	subs	x8, x8, #0x1
1006b1eb0:     	str	x8, [x9]
1006b1eb4:     	b.ne	0x1006b1e40 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2e80>
1006b1eb8:     	ldr	x0, [sp, #0xe8]
1006b1ebc:     	ldr	x8, [x0, #0x8]
1006b1ec0:     	ldr	x8, [x8, #0x30]
1006b1ec4:     	blr	x8
1006b1ec8:     	ldr	x9, [sp, #0xf8]
1006b1ecc:     	ldr	x8, [x9]
1006b1ed0:     	subs	x8, x8, #0x1
1006b1ed4:     	str	x8, [x9]
1006b1ed8:     	b.ne	0x1006b1e54 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2e94>
1006b1edc:     	ldr	x0, [sp, #0xf8]
1006b1ee0:     	ldr	x8, [x0, #0x8]
1006b1ee4:     	ldr	x8, [x8, #0x30]
1006b1ee8:     	blr	x8
1006b1eec:     	ldr	x9, [sp, #0xd8]
1006b1ef0:     	ldr	x8, [x9]
1006b1ef4:     	subs	x8, x8, #0x1
1006b1ef8:     	str	x8, [x9]
1006b1efc:     	b.ne	0x1006b1e68 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2ea8>
1006b1f00:     	ldr	x0, [sp, #0xd8]
1006b1f04:     	ldr	x8, [x0, #0x8]
1006b1f08:     	ldr	x8, [x8, #0x30]
1006b1f0c:     	blr	x8
1006b1f10:     	ldr	x9, [sp, #0xd0]
1006b1f14:     	ldr	x8, [x9]
1006b1f18:     	subs	x8, x8, #0x1
1006b1f1c:     	str	x8, [x9]
1006b1f20:     	b.ne	0x1006b1e7c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2ebc>
1006b1f24:     	ldr	x0, [sp, #0xd0]
1006b1f28:     	ldr	x8, [x0, #0x8]
1006b1f2c:     	ldr	x8, [x8, #0x30]
1006b1f30:     	blr	x8
1006b1f34:     	ldr	x8, [x19]
1006b1f38:     	subs	x8, x8, #0x1
1006b1f3c:     	str	x8, [x19]
1006b1f40:     	mov	x0, x21
1006b1f44:     	b.ne	0x1006afa48 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xa88>
1006b1f48:     	b	0x1006afa30 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0xa70>
1006b1f4c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b1f50:     	ldr	x2, [x8, #0x118]
1006b1f54:     	b	0x1006b1f60 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2fa0>
1006b1f58:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b1f5c:     	ldr	x2, [x8, #0x140]
1006b1f60:     	sub	x1, x29, #0xa0
1006b1f64:     	ldur	x0, [x29, #-0xf8]
1006b1f68:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006b1f6c:     	ldur	x8, [x29, #-0xa0]
1006b1f70:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b1f74:     	ldr	x9, [x9, #0x388]
1006b1f78:     	cmp	x8, x9
1006b1f7c:     	b.eq	0x1006b1f9c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2fdc>
1006b1f80:     	cbz	x8, 0x1006b1f9c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2fdc>
1006b1f84:     	sub	x8, x29, #0xa0
1006b1f88:     	sub	x1, x29, #0xa0
1006b1f8c:     	orr	x2, x8, #0x8
1006b1f90:     	add	x3, x8, #0x10
1006b1f94:     	ldur	x0, [x29, #-0xf8]
1006b1f98:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006b1f9c:     	ldur	x1, [x29, #-0x98]
1006b1fa0:     	ldur	x8, [x29, #-0xf8]
1006b1fa4:     	ldr	x0, [x8, #0x140]
1006b1fa8:     	bl	0x1006b2cdc <_CHAIN_EXCEPTION>
1006b1fac:     	b	0x1006b1fcc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x300c>
1006b1fb0:     	ldur	x9, [x29, #-0xf8]
1006b1fb4:     	ldr	q0, [x9, #0x60]
1006b1fb8:     	stur	q0, [x29, #-0xa0]
1006b1fbc:     	ldr	x8, [x9, #0x70]
1006b1fc0:     	stur	x8, [x29, #-0x90]
1006b1fc4:     	stp	xzr, xzr, [x9, #0x68]
1006b1fc8:     	str	xzr, [x9, #0x60]
1006b1fcc:     	ldr	x8, [x21]
1006b1fd0:     	subs	x8, x8, #0x1
1006b1fd4:     	str	x8, [x21]
1006b1fd8:     	b.ne	0x1006b200c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x304c>
1006b1fdc:     	ldr	x8, [x21, #0x8]
1006b1fe0:     	ldr	x8, [x8, #0x30]
1006b1fe4:     	mov	x0, x21
1006b1fe8:     	blr	x8
1006b1fec:     	b	0x1006b200c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x304c>
1006b1ff0:     	ldur	x9, [x29, #-0xf8]
1006b1ff4:     	ldr	q0, [x9, #0x60]
1006b1ff8:     	stur	q0, [x29, #-0xa0]
1006b1ffc:     	ldr	x8, [x9, #0x70]
1006b2000:     	stur	x8, [x29, #-0x90]
1006b2004:     	stp	xzr, xzr, [x9, #0x68]
1006b2008:     	str	xzr, [x9, #0x60]
1006b200c:     	mov	w23, #0x1e              ; =30
1006b2010:     	ldur	q0, [x29, #-0xa0]
1006b2014:     	stur	q0, [x29, #-0x80]
1006b2018:     	ldur	x8, [x29, #-0x90]
1006b201c:     	stur	x8, [x29, #-0x70]
1006b2020:     	stp	xzr, xzr, [x29, #-0x98]
1006b2024:     	stur	xzr, [x29, #-0xa0]
1006b2028:     	mov	x22, x24
1006b202c:     	ldr	x8, [x22]
1006b2030:     	subs	x8, x8, #0x1
1006b2034:     	str	x8, [x22]
1006b2038:     	b.ne	0x1006b204c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x308c>
1006b203c:     	ldr	x8, [x22, #0x8]
1006b2040:     	ldr	x8, [x8, #0x30]
1006b2044:     	mov	x0, x22
1006b2048:     	blr	x8
1006b204c:     	mov	x25, x24
1006b2050:     	ldr	x8, [x20]
1006b2054:     	subs	x8, x8, #0x1
1006b2058:     	str	x8, [x20]
1006b205c:     	b.ne	0x1006b2070 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x30b0>
1006b2060:     	ldr	x8, [x20, #0x8]
1006b2064:     	ldr	x8, [x8, #0x30]
1006b2068:     	mov	x0, x20
1006b206c:     	blr	x8
1006b2070:     	mov	x12, #0x0               ; =0
1006b2074:     	ldur	q0, [x29, #-0x80]
1006b2078:     	stur	q0, [x29, #-0xa0]
1006b207c:     	ldur	x8, [x29, #-0x70]
1006b2080:     	stur	x8, [x29, #-0x90]
1006b2084:     	ldp	x10, x9, [sp, #0xb0]
1006b2088:     	ldr	x11, [sp, #0xa8]
1006b208c:     	mov	x22, x25
1006b2090:     	b	0x1006b178c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x27cc>
1006b2094:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1006b2098:     	add	x0, x0, #0x9c7
1006b209c:     	mov	x1, x20
1006b20a0:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1006b20a4:     	ldur	x0, [x29, #-0xf8]
1006b20a8:     	bl	0x1006b2bc4 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006b20ac:     	tbz	w0, #0x0, 0x1006b21f4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3234>
1006b20b0:     	cbz	x22, 0x1006b20d4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3114>
1006b20b4:     	ldr	x8, [x22]
1006b20b8:     	subs	x8, x8, #0x1
1006b20bc:     	str	x8, [x22]
1006b20c0:     	b.ne	0x1006b20d4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3114>
1006b20c4:     	ldr	x8, [x22, #0x8]
1006b20c8:     	ldr	x8, [x8, #0x30]
1006b20cc:     	mov	x0, x22
1006b20d0:     	blr	x8
1006b20d4:     	ldr	x8, [x20]
1006b20d8:     	subs	x8, x8, #0x1
1006b20dc:     	str	x8, [x20]
1006b20e0:     	b.ne	0x1006b20f4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3134>
1006b20e4:     	ldr	x8, [x20, #0x8]
1006b20e8:     	ldr	x8, [x8, #0x30]
1006b20ec:     	mov	x0, x20
1006b20f0:     	blr	x8
1006b20f4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b20f8:     	ldr	x2, [x8, #0x60]
1006b20fc:     	ldur	x0, [x29, #-0xf8]
1006b2100:     	ldr	x1, [sp, #0x100]
1006b2104:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b2108:     	cbz	x0, 0x1006b2230 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3270>
1006b210c:     	mov	x21, x0
1006b2110:     	ldr	x8, [sp, #0xf8]
1006b2114:     	cbz	x8, 0x1006b2254 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3294>
1006b2118:     	mov	w8, #0x1f               ; =31
1006b211c:     	ldr	x9, [sp, #0xa0]
1006b2120:     	str	w8, [x9, #0x28]
1006b2124:     	ldur	x0, [x29, #-0xf8]
1006b2128:     	mov	x1, x21
1006b212c:     	ldr	x2, [sp, #0xf8]
1006b2130:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006b2134:     	mov	x22, x0
1006b2138:     	ldr	x8, [x21]
1006b213c:     	subs	x8, x8, #0x1
1006b2140:     	str	x8, [x21]
1006b2144:     	b.ne	0x1006b2158 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3198>
1006b2148:     	ldr	x8, [x21, #0x8]
1006b214c:     	ldr	x8, [x8, #0x30]
1006b2150:     	mov	x0, x21
1006b2154:     	blr	x8
1006b2158:     	cbz	x22, 0x1006b2230 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3270>
1006b215c:     	ldur	x23, [x29, #-0xf8]
1006b2160:     	mov	x0, x23
1006b2164:     	mov	w1, #0x2                ; =2
1006b2168:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
1006b216c:     	mov	x21, x0
1006b2170:     	str	x22, [x0, #0x18]
1006b2174:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b2178:     	add	x8, x8, #0x38
1006b217c:     	ldr	x20, [x8, #0x128]
1006b2180:     	ldr	x2, [x8]
1006b2184:     	mov	x0, x23
1006b2188:     	ldr	x1, [sp, #0xd0]
1006b218c:     	bl	0x1006b2838 <_LOOKUP_SUBSCRIPT>
1006b2190:     	cbz	x0, 0x1006b22e0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3320>
1006b2194:     	mov	x22, x0
1006b2198:     	mov	w0, #0x1                ; =1
1006b219c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006b21a0:     	mov	x23, x0
1006b21a4:     	mov	x1, x20
1006b21a8:     	mov	x2, x22
1006b21ac:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006b21b0:     	ldr	x8, [x22]
1006b21b4:     	subs	x8, x8, #0x1
1006b21b8:     	str	x8, [x22]
1006b21bc:     	b.ne	0x1006b21d0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3210>
1006b21c0:     	ldr	x8, [x22, #0x8]
1006b21c4:     	ldr	x8, [x8, #0x30]
1006b21c8:     	mov	x0, x22
1006b21cc:     	blr	x8
1006b21d0:     	str	x23, [x21, #0x20]
1006b21d4:     	stur	x21, [x29, #-0x80]
1006b21d8:     	sub	x1, x29, #0x80
1006b21dc:     	ldur	x0, [x29, #-0xf8]
1006b21e0:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
1006b21e4:     	cbz	x0, 0x1006b2230 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3270>
1006b21e8:     	mov	x21, x0
1006b21ec:     	str	xzr, [sp, #0xc0]
1006b21f0:     	b	0x1006b1b78 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2bb8>
1006b21f4:     	ldur	x9, [x29, #-0xf8]
1006b21f8:     	ldr	q0, [x9, #0x60]
1006b21fc:     	stur	q0, [x29, #-0xa0]
1006b2200:     	ldr	x8, [x9, #0x70]
1006b2204:     	stp	xzr, xzr, [x9, #0x68]
1006b2208:     	str	xzr, [x9, #0x60]
1006b220c:     	stur	x8, [x29, #-0x70]
1006b2210:     	ldur	q0, [x29, #-0xa0]
1006b2214:     	stur	q0, [x29, #-0x80]
1006b2218:     	stp	xzr, xzr, [x29, #-0x98]
1006b221c:     	stur	xzr, [x29, #-0xa0]
1006b2220:     	mov	w23, #0x1d              ; =29
1006b2224:     	mov	x24, x25
1006b2228:     	cbnz	x22, 0x1006b202c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x306c>
1006b222c:     	b	0x1006b2050 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3090>
1006b2230:     	mov	x12, #0x0               ; =0
1006b2234:     	ldur	x9, [x29, #-0xf8]
1006b2238:     	ldr	q0, [x9, #0x60]
1006b223c:     	stur	q0, [x29, #-0xa0]
1006b2240:     	ldr	x8, [x9, #0x70]
1006b2244:     	stur	x8, [x29, #-0x90]
1006b2248:     	stp	xzr, xzr, [x9, #0x68]
1006b224c:     	str	xzr, [x9, #0x60]
1006b2250:     	b	0x1006b22cc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x330c>
1006b2254:     	ldr	x8, [x21]
1006b2258:     	subs	x8, x8, #0x1
1006b225c:     	str	x8, [x21]
1006b2260:     	b.ne	0x1006b2274 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x32b4>
1006b2264:     	ldr	x8, [x21, #0x8]
1006b2268:     	ldr	x8, [x8, #0x30]
1006b226c:     	mov	x0, x21
1006b2270:     	blr	x8
1006b2274:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b2278:     	ldr	x2, [x8, #0x100]
1006b227c:     	sub	x1, x29, #0xa0
1006b2280:     	ldur	x0, [x29, #-0xf8]
1006b2284:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006b2288:     	ldur	x8, [x29, #-0xa0]
1006b228c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b2290:     	ldr	x9, [x9, #0x388]
1006b2294:     	cmp	x8, x9
1006b2298:     	b.eq	0x1006b22b8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x32f8>
1006b229c:     	cbz	x8, 0x1006b22b8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x32f8>
1006b22a0:     	sub	x8, x29, #0xa0
1006b22a4:     	sub	x1, x29, #0xa0
1006b22a8:     	orr	x2, x8, #0x8
1006b22ac:     	add	x3, x8, #0x10
1006b22b0:     	ldur	x0, [x29, #-0xf8]
1006b22b4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006b22b8:     	ldur	x1, [x29, #-0x98]
1006b22bc:     	ldur	x8, [x29, #-0xf8]
1006b22c0:     	ldr	x0, [x8, #0x140]
1006b22c4:     	bl	0x1006b2cdc <_CHAIN_EXCEPTION>
1006b22c8:     	mov	x12, #0x0               ; =0
1006b22cc:     	mov	w1, #0x1f               ; =31
1006b22d0:     	ldp	x10, x9, [sp, #0xb0]
1006b22d4:     	ldr	x11, [sp, #0xa8]
1006b22d8:     	mov	x22, x25
1006b22dc:     	b	0x1006b1a2c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x2a6c>
1006b22e0:     	ldur	x9, [x29, #-0xf8]
1006b22e4:     	ldr	q0, [x9, #0x60]
1006b22e8:     	stur	q0, [x29, #-0xa0]
1006b22ec:     	ldr	x8, [x9, #0x70]
1006b22f0:     	stur	x8, [x29, #-0x90]
1006b22f4:     	stp	xzr, xzr, [x9, #0x68]
1006b22f8:     	str	xzr, [x9, #0x60]
1006b22fc:     	ldr	x8, [x21]
1006b2300:     	subs	x8, x8, #0x1
1006b2304:     	str	x8, [x21]
1006b2308:     	b.ne	0x1006b22c8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3308>
1006b230c:     	ldr	x8, [x21, #0x8]
1006b2310:     	ldr	x8, [x8, #0x30]
1006b2314:     	mov	x0, x21
1006b2318:     	blr	x8
1006b231c:     	b	0x1006b22c8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease+0x3308>

00000001006b37f0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda>:
1006b37f0:     	sub	sp, sp, #0x90
1006b37f4:     	stp	x26, x25, [sp, #0x40]
1006b37f8:     	stp	x24, x23, [sp, #0x50]
1006b37fc:     	stp	x22, x21, [sp, #0x60]
1006b3800:     	stp	x20, x19, [sp, #0x70]
1006b3804:     	stp	x29, x30, [sp, #0x80]
1006b3808:     	add	x29, sp, #0x80
1006b380c:     	mov	x21, x1
1006b3810:     	mov	x20, x0
1006b3814:     	ldr	x19, [x2]
1006b3818:     	stp	xzr, xzr, [sp, #0x20]
1006b381c:     	str	xzr, [sp, #0x30]
1006b3820:     	adrp	x25, 0x1025fc000 <__MergedGlobals.124+0x580>
1006b3824:     	ldr	x22, [x25, #0xfb0]
1006b3828:     	cbz	x22, 0x1006b3868 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x78>
1006b382c:     	ldr	x8, [x22]
1006b3830:     	cmp	x8, #0x2
1006b3834:     	b.lt	0x1006b3844 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x54>
1006b3838:     	sub	x8, x8, #0x1
1006b383c:     	str	x8, [x22]
1006b3840:     	b	0x1006b3868 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x78>
1006b3844:     	ldr	x9, [x22, #0x10]
1006b3848:     	cbz	x9, 0x1006b3890 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0xa0>
1006b384c:     	subs	x8, x8, #0x1
1006b3850:     	str	x8, [x22]
1006b3854:     	b.ne	0x1006b3868 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x78>
1006b3858:     	ldr	x8, [x22, #0x8]
1006b385c:     	ldr	x8, [x8, #0x30]
1006b3860:     	mov	x0, x22
1006b3864:     	blr	x8
1006b3868:     	adrp	x23, 0x1025fc000 <__MergedGlobals.124+0x580>
1006b386c:     	add	x23, x23, #0xf78
1006b3870:     	ldr	x1, [x23]
1006b3874:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006b3878:     	ldr	x2, [x8, #0x950]
1006b387c:     	mov	x0, x20
1006b3880:     	mov	w3, #0x20               ; =32
1006b3884:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006b3888:     	mov	x22, x0
1006b388c:     	str	x0, [x23, #0x38]
1006b3890:     	ldr	x9, [x20, #0x38]
1006b3894:     	add	x10, x22, #0x58
1006b3898:     	ldr	x8, [x9, #0x8]
1006b389c:     	str	x8, [x22, #0x88]
1006b38a0:     	str	x10, [x9, #0x8]
1006b38a4:     	cbz	x8, 0x1006b38f0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x100>
1006b38a8:     	ldrb	w9, [x8, #0x45]
1006b38ac:     	cmp	w9, #0x1
1006b38b0:     	b.eq	0x1006b38d0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0xe0>
1006b38b4:     	ldr	x9, [x8, #0x38]
1006b38b8:     	ldr	x10, [x8, #0x20]
1006b38bc:     	ldrsw	x11, [x10, #0xa8]
1006b38c0:     	add	x10, x10, x11, lsl #1
1006b38c4:     	add	x10, x10, #0xb8
1006b38c8:     	cmp	x9, x10
1006b38cc:     	b.lo	0x1006b38f0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x100>
1006b38d0:     	ldr	x9, [x22, #0x80]
1006b38d4:     	cbz	x9, 0x1006b38f0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x100>
1006b38d8:     	ldr	x8, [x8, #0x28]
1006b38dc:     	str	x8, [x9, #0x10]
1006b38e0:     	cbz	x8, 0x1006b38f0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x100>
1006b38e4:     	ldr	x9, [x8]
1006b38e8:     	add	x9, x9, #0x1
1006b38ec:     	str	x9, [x8]
1006b38f0:     	str	wzr, [x22, #0x40]
1006b38f4:     	ldr	x8, [x22]
1006b38f8:     	add	x8, x8, #0x1
1006b38fc:     	str	x8, [x22]
1006b3900:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b3904:     	add	x26, x26, #0xf78
1006b3908:     	ldr	x2, [x26, #0x160]
1006b390c:     	mov	x0, x20
1006b3910:     	mov	x1, x19
1006b3914:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b3918:     	cbz	x0, 0x1006b3d9c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5ac>
1006b391c:     	mov	x24, x0
1006b3920:     	mov	w8, #0xb                ; =11
1006b3924:     	str	w8, [x22, #0x28]
1006b3928:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b392c:     	ldr	x2, [x8, #0x178]
1006b3930:     	mov	x0, x20
1006b3934:     	mov	x1, x24
1006b3938:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006b393c:     	mov	x23, x0
1006b3940:     	ldr	x8, [x24]
1006b3944:     	subs	x8, x8, #0x1
1006b3948:     	str	x8, [x24]
1006b394c:     	b.eq	0x1006b3958 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x168>
1006b3950:     	cbnz	x23, 0x1006b396c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x17c>
1006b3954:     	b	0x1006b3d9c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5ac>
1006b3958:     	ldr	x8, [x24, #0x8]
1006b395c:     	ldr	x8, [x8, #0x30]
1006b3960:     	mov	x0, x24
1006b3964:     	blr	x8
1006b3968:     	cbz	x23, 0x1006b3d9c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5ac>
1006b396c:     	ldr	x8, [x21, #0xd8]
1006b3970:     	ldr	x1, [x8, #0x10]
1006b3974:     	cbz	x1, 0x1006b3998 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x1a8>
1006b3978:     	mov	x0, x23
1006b397c:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
1006b3980:     	ldr	x8, [x23]
1006b3984:     	subs	x8, x8, #0x1
1006b3988:     	str	x8, [x23]
1006b398c:     	b.eq	0x1006b3a88 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x298>
1006b3990:     	cbnz	x0, 0x1006b3aa4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x2b4>
1006b3994:     	b	0x1006b3d9c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5ac>
1006b3998:     	ldr	x8, [x23]
1006b399c:     	subs	x8, x8, #0x1
1006b39a0:     	str	x8, [x23]
1006b39a4:     	b.ne	0x1006b39b8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x1c8>
1006b39a8:     	ldr	x8, [x23, #0x8]
1006b39ac:     	ldr	x8, [x8, #0x30]
1006b39b0:     	mov	x0, x23
1006b39b4:     	blr	x8
1006b39b8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b39bc:     	ldr	x2, [x8, #0x110]
1006b39c0:     	add	x1, sp, #0x20
1006b39c4:     	mov	x0, x20
1006b39c8:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1006b39cc:     	ldr	x8, [sp, #0x20]
1006b39d0:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b39d4:     	ldr	x26, [x26, #0x388]
1006b39d8:     	cmp	x8, x26
1006b39dc:     	b.eq	0x1006b39fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x20c>
1006b39e0:     	cbz	x8, 0x1006b39fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x20c>
1006b39e4:     	add	x8, sp, #0x20
1006b39e8:     	add	x1, sp, #0x20
1006b39ec:     	orr	x2, x8, #0x8
1006b39f0:     	add	x3, x8, #0x10
1006b39f4:     	mov	x0, x20
1006b39f8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006b39fc:     	ldr	x23, [sp, #0x28]
1006b3a00:     	ldr	x24, [x20, #0x140]
1006b3a04:     	cmp	x24, x23
1006b3a08:     	b.eq	0x1006b3db4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5c4>
1006b3a0c:     	cbz	x24, 0x1006b3db4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5c4>
1006b3a10:     	cmp	x24, x26
1006b3a14:     	b.eq	0x1006b3db4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5c4>
1006b3a18:     	mov	x0, x24
1006b3a1c:     	mov	x8, x0
1006b3a20:     	ldr	x0, [x0, #0x30]
1006b3a24:     	cbz	x0, 0x1006b3a50 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x260>
1006b3a28:     	cmp	x0, x23
1006b3a2c:     	b.ne	0x1006b3a1c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x22c>
1006b3a30:     	str	xzr, [x8, #0x30]
1006b3a34:     	ldr	x8, [x0]
1006b3a38:     	subs	x8, x8, #0x1
1006b3a3c:     	str	x8, [x0]
1006b3a40:     	b.ne	0x1006b3a50 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x260>
1006b3a44:     	ldr	x8, [x0, #0x8]
1006b3a48:     	ldr	x8, [x8, #0x30]
1006b3a4c:     	blr	x8
1006b3a50:     	ldr	x8, [x24]
1006b3a54:     	add	x8, x8, #0x1
1006b3a58:     	str	x8, [x24]
1006b3a5c:     	ldr	x0, [x23, #0x30]
1006b3a60:     	str	x24, [x23, #0x30]
1006b3a64:     	cbz	x0, 0x1006b3db4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5c4>
1006b3a68:     	ldr	x8, [x0]
1006b3a6c:     	subs	x8, x8, #0x1
1006b3a70:     	str	x8, [x0]
1006b3a74:     	b.ne	0x1006b3db4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5c4>
1006b3a78:     	ldr	x8, [x0, #0x8]
1006b3a7c:     	ldr	x8, [x8, #0x30]
1006b3a80:     	blr	x8
1006b3a84:     	b	0x1006b3db4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5c4>
1006b3a88:     	ldr	x8, [x23, #0x8]
1006b3a8c:     	ldr	x8, [x8, #0x30]
1006b3a90:     	mov	x24, x0
1006b3a94:     	mov	x0, x23
1006b3a98:     	blr	x8
1006b3a9c:     	mov	x0, x24
1006b3aa0:     	cbz	x24, 0x1006b3d9c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5ac>
1006b3aa4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b3aa8:     	ldr	x8, [x8, #0x3a0]
1006b3aac:     	cmp	x0, x8
1006b3ab0:     	b.eq	0x1006b3b3c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x34c>
1006b3ab4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b3ab8:     	ldr	x8, [x8, #0x380]
1006b3abc:     	cmp	x0, x8
1006b3ac0:     	b.eq	0x1006b3fd0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x7e0>
1006b3ac4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b3ac8:     	ldr	x8, [x8, #0x388]
1006b3acc:     	cmp	x0, x8
1006b3ad0:     	b.eq	0x1006b3fd0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x7e0>
1006b3ad4:     	ldr	x8, [x0, #0x8]
1006b3ad8:     	ldr	x9, [x8, #0x60]
1006b3adc:     	cbz	x9, 0x1006b3af8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x308>
1006b3ae0:     	ldr	x9, [x9, #0x48]
1006b3ae4:     	cbz	x9, 0x1006b3af8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x308>
1006b3ae8:     	mov	x23, x0
1006b3aec:     	blr	x9
1006b3af0:     	sxtw	x8, w0
1006b3af4:     	b	0x1006b3b30 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x340>
1006b3af8:     	ldr	x9, [x8, #0x70]
1006b3afc:     	cbz	x9, 0x1006b3b14 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x324>
1006b3b00:     	ldr	x9, [x9]
1006b3b04:     	cbz	x9, 0x1006b3b14 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x324>
1006b3b08:     	mov	x23, x0
1006b3b0c:     	blr	x9
1006b3b10:     	b	0x1006b3b2c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x33c>
1006b3b14:     	ldr	x8, [x8, #0x68]
1006b3b18:     	cbz	x8, 0x1006b3b3c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x34c>
1006b3b1c:     	ldr	x8, [x8]
1006b3b20:     	cbz	x8, 0x1006b3b3c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x34c>
1006b3b24:     	mov	x23, x0
1006b3b28:     	blr	x8
1006b3b2c:     	mov	x8, x0
1006b3b30:     	cmp	x8, #0x0
1006b3b34:     	mov	x0, x23
1006b3b38:     	b.le	0x1006b3c3c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x44c>
1006b3b3c:     	ldr	x8, [x0]
1006b3b40:     	subs	x8, x8, #0x1
1006b3b44:     	str	x8, [x0]
1006b3b48:     	b.ne	0x1006b3b58 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x368>
1006b3b4c:     	ldr	x8, [x0, #0x8]
1006b3b50:     	ldr	x8, [x8, #0x30]
1006b3b54:     	blr	x8
1006b3b58:     	ldr	x2, [x26, #0x160]
1006b3b5c:     	mov	x0, x20
1006b3b60:     	mov	x1, x19
1006b3b64:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b3b68:     	cbz	x0, 0x1006b3d9c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5ac>
1006b3b6c:     	mov	x24, x0
1006b3b70:     	mov	w8, #0xb                ; =11
1006b3b74:     	str	w8, [x22, #0x28]
1006b3b78:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b3b7c:     	ldr	x2, [x8, #0x180]
1006b3b80:     	mov	x0, x20
1006b3b84:     	mov	x1, x24
1006b3b88:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006b3b8c:     	mov	x23, x0
1006b3b90:     	ldr	x8, [x24]
1006b3b94:     	subs	x8, x8, #0x1
1006b3b98:     	str	x8, [x24]
1006b3b9c:     	b.ne	0x1006b3bb0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x3c0>
1006b3ba0:     	ldr	x8, [x24, #0x8]
1006b3ba4:     	ldr	x8, [x8, #0x30]
1006b3ba8:     	mov	x0, x24
1006b3bac:     	blr	x8
1006b3bb0:     	cbz	x23, 0x1006b3d9c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5ac>
1006b3bb4:     	ldr	x8, [x21, #0xe0]
1006b3bb8:     	ldr	x1, [x8, #0x10]
1006b3bbc:     	cbz	x1, 0x1006b3c6c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x47c>
1006b3bc0:     	mov	x0, x23
1006b3bc4:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
1006b3bc8:     	ldr	x8, [x23]
1006b3bcc:     	subs	x8, x8, #0x1
1006b3bd0:     	str	x8, [x23]
1006b3bd4:     	b.ne	0x1006b3bf0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x400>
1006b3bd8:     	ldr	x8, [x23, #0x8]
1006b3bdc:     	ldr	x8, [x8, #0x30]
1006b3be0:     	mov	x24, x0
1006b3be4:     	mov	x0, x23
1006b3be8:     	blr	x8
1006b3bec:     	mov	x0, x24
1006b3bf0:     	cbz	x0, 0x1006b3d9c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5ac>
1006b3bf4:     	mov	x23, x0
1006b3bf8:     	bl	0x1006b25d0 <_CHECK_IF_TRUE>
1006b3bfc:     	cmp	w0, #0x1
1006b3c00:     	b.eq	0x1006b3ce0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x4f0>
1006b3c04:     	cmn	w0, #0x1
1006b3c08:     	b.ne	0x1006b3fcc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x7dc>
1006b3c0c:     	ldr	q0, [x20, #0x60]
1006b3c10:     	str	q0, [sp, #0x20]
1006b3c14:     	ldr	x8, [x20, #0x70]
1006b3c18:     	str	x8, [sp, #0x30]
1006b3c1c:     	stp	xzr, xzr, [x20, #0x68]
1006b3c20:     	str	xzr, [x20, #0x60]
1006b3c24:     	ldr	x8, [x23]
1006b3c28:     	subs	x8, x8, #0x1
1006b3c2c:     	str	x8, [x23]
1006b3c30:     	b.ne	0x1006b3db4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5c4>
1006b3c34:     	mov	x0, x23
1006b3c38:     	b	0x1006b3a78 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x288>
1006b3c3c:     	cbz	x8, 0x1006b3fd0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x7e0>
1006b3c40:     	ldr	q0, [x20, #0x60]
1006b3c44:     	str	q0, [sp, #0x20]
1006b3c48:     	ldr	x8, [x20, #0x70]
1006b3c4c:     	str	x8, [sp, #0x30]
1006b3c50:     	stp	xzr, xzr, [x20, #0x68]
1006b3c54:     	str	xzr, [x20, #0x60]
1006b3c58:     	ldr	x8, [x0]
1006b3c5c:     	subs	x8, x8, #0x1
1006b3c60:     	str	x8, [x0]
1006b3c64:     	b.ne	0x1006b3db4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5c4>
1006b3c68:     	b	0x1006b3a78 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x288>
1006b3c6c:     	ldr	x8, [x23]
1006b3c70:     	subs	x8, x8, #0x1
1006b3c74:     	str	x8, [x23]
1006b3c78:     	b.ne	0x1006b3c8c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x49c>
1006b3c7c:     	ldr	x8, [x23, #0x8]
1006b3c80:     	ldr	x8, [x8, #0x30]
1006b3c84:     	mov	x0, x23
1006b3c88:     	blr	x8
1006b3c8c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b3c90:     	ldr	x2, [x8, #0x118]
1006b3c94:     	add	x1, sp, #0x20
1006b3c98:     	mov	x0, x20
1006b3c9c:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1006b3ca0:     	ldr	x8, [sp, #0x20]
1006b3ca4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b3ca8:     	ldr	x9, [x9, #0x388]
1006b3cac:     	cmp	x8, x9
1006b3cb0:     	b.eq	0x1006b3cd0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x4e0>
1006b3cb4:     	cbz	x8, 0x1006b3cd0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x4e0>
1006b3cb8:     	add	x8, sp, #0x20
1006b3cbc:     	add	x1, sp, #0x20
1006b3cc0:     	orr	x2, x8, #0x8
1006b3cc4:     	add	x3, x8, #0x10
1006b3cc8:     	mov	x0, x20
1006b3ccc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006b3cd0:     	ldr	x1, [sp, #0x28]
1006b3cd4:     	ldr	x0, [x20, #0x140]
1006b3cd8:     	bl	0x1006b2cdc <_CHAIN_EXCEPTION>
1006b3cdc:     	b	0x1006b3db4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5c4>
1006b3ce0:     	ldr	x8, [x23]
1006b3ce4:     	subs	x8, x8, #0x1
1006b3ce8:     	str	x8, [x23]
1006b3cec:     	b.ne	0x1006b3d00 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x510>
1006b3cf0:     	mov	x0, x23
1006b3cf4:     	ldr	x8, [x23, #0x8]
1006b3cf8:     	ldr	x8, [x8, #0x30]
1006b3cfc:     	blr	x8
1006b3d00:     	ldr	x2, [x26, #0x160]
1006b3d04:     	mov	x0, x20
1006b3d08:     	mov	x1, x19
1006b3d0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b3d10:     	cbz	x0, 0x1006b3d9c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5ac>
1006b3d14:     	mov	x24, x0
1006b3d18:     	mov	w8, #0xb                ; =11
1006b3d1c:     	str	w8, [x22, #0x28]
1006b3d20:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006b3d24:     	ldr	x2, [x8, #0xfd0]
1006b3d28:     	mov	x0, x20
1006b3d2c:     	mov	x1, x24
1006b3d30:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006b3d34:     	mov	x23, x0
1006b3d38:     	ldr	x8, [x24]
1006b3d3c:     	subs	x8, x8, #0x1
1006b3d40:     	str	x8, [x24]
1006b3d44:     	b.ne	0x1006b3d58 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x568>
1006b3d48:     	ldr	x8, [x24, #0x8]
1006b3d4c:     	ldr	x8, [x8, #0x30]
1006b3d50:     	mov	x0, x24
1006b3d54:     	blr	x8
1006b3d58:     	cbz	x23, 0x1006b3d9c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5ac>
1006b3d5c:     	ldr	x8, [x21, #0xe8]
1006b3d60:     	ldr	x1, [x8, #0x10]
1006b3d64:     	cbz	x1, 0x1006b4074 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x884>
1006b3d68:     	mov	x0, x23
1006b3d6c:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
1006b3d70:     	ldr	x8, [x23]
1006b3d74:     	subs	x8, x8, #0x1
1006b3d78:     	str	x8, [x23]
1006b3d7c:     	b.ne	0x1006b3d98 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x5a8>
1006b3d80:     	ldr	x8, [x23, #0x8]
1006b3d84:     	ldr	x8, [x8, #0x30]
1006b3d88:     	mov	x24, x0
1006b3d8c:     	mov	x0, x23
1006b3d90:     	blr	x8
1006b3d94:     	mov	x0, x24
1006b3d98:     	cbnz	x0, 0x1006b3fd0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x7e0>
1006b3d9c:     	ldr	q0, [x20, #0x60]
1006b3da0:     	str	q0, [sp, #0x20]
1006b3da4:     	ldr	x8, [x20, #0x70]
1006b3da8:     	str	x8, [sp, #0x30]
1006b3dac:     	stp	xzr, xzr, [x20, #0x68]
1006b3db0:     	str	xzr, [x20, #0x60]
1006b3db4:     	ldr	x23, [sp, #0x30]
1006b3db8:     	cbz	x23, 0x1006b3df0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x600>
1006b3dbc:     	ldr	x8, [x23, #0x18]
1006b3dc0:     	cmp	x8, x22
1006b3dc4:     	b.eq	0x1006b3e30 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x640>
1006b3dc8:     	mov	x0, x22
1006b3dcc:     	mov	w1, #0xb                ; =11
1006b3dd0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b3dd4:     	str	x23, [x0, #0x10]
1006b3dd8:     	ldr	x8, [x23]
1006b3ddc:     	add	x8, x8, #0x1
1006b3de0:     	str	x8, [x23]
1006b3de4:     	ldr	x8, [sp, #0x30]
1006b3de8:     	cbnz	x8, 0x1006b3e04 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x614>
1006b3dec:     	b	0x1006b3e2c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x63c>
1006b3df0:     	mov	x0, x22
1006b3df4:     	mov	w1, #0xb                ; =11
1006b3df8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b3dfc:     	ldr	x8, [sp, #0x30]
1006b3e00:     	cbz	x8, 0x1006b3e2c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x63c>
1006b3e04:     	ldr	x9, [x8]
1006b3e08:     	subs	x9, x9, #0x1
1006b3e0c:     	str	x9, [x8]
1006b3e10:     	b.ne	0x1006b3e2c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x63c>
1006b3e14:     	ldr	x9, [x8, #0x8]
1006b3e18:     	ldr	x9, [x9, #0x30]
1006b3e1c:     	mov	x23, x0
1006b3e20:     	mov	x0, x8
1006b3e24:     	blr	x9
1006b3e28:     	mov	x0, x23
1006b3e2c:     	str	x0, [sp, #0x30]
1006b3e30:     	ldur	q0, [x21, #0xd8]
1006b3e34:     	ldr	x8, [x21, #0xe8]
1006b3e38:     	str	x8, [sp, #0x18]
1006b3e3c:     	stur	q0, [sp, #0x8]
1006b3e40:     	str	x19, [sp]
1006b3e44:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1006b3e48:     	add	x1, x1, #0x2b2
1006b3e4c:     	mov	x0, x22
1006b3e50:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006b3e54:     	ldr	x0, [x25, #0xfb0]
1006b3e58:     	cmp	x22, x0
1006b3e5c:     	b.ne	0x1006b3e80 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x690>
1006b3e60:     	ldr	x8, [x0]
1006b3e64:     	subs	x8, x8, #0x1
1006b3e68:     	str	x8, [x0]
1006b3e6c:     	b.ne	0x1006b3e7c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x68c>
1006b3e70:     	ldr	x8, [x0, #0x8]
1006b3e74:     	ldr	x8, [x8, #0x30]
1006b3e78:     	blr	x8
1006b3e7c:     	str	xzr, [x25, #0xfb0]
1006b3e80:     	ldr	x8, [x20, #0x38]
1006b3e84:     	ldr	x9, [x8, #0x8]
1006b3e88:     	ldp	x21, x9, [x9, #0x28]
1006b3e8c:     	str	x9, [x8, #0x8]
1006b3e90:     	mov	w8, #-0x1               ; =-1
1006b3e94:     	str	w8, [x21, #0x40]
1006b3e98:     	ldr	x0, [x21, #0x10]
1006b3e9c:     	cbz	x0, 0x1006b3eb4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x6c4>
1006b3ea0:     	str	xzr, [x21, #0x10]
1006b3ea4:     	ldr	x8, [x0]
1006b3ea8:     	subs	x8, x8, #0x1
1006b3eac:     	str	x8, [x0]
1006b3eb0:     	b.eq	0x1006b3f78 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x788>
1006b3eb4:     	ldr	x8, [x21]
1006b3eb8:     	subs	x8, x8, #0x1
1006b3ebc:     	str	x8, [x21]
1006b3ec0:     	b.eq	0x1006b3f94 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x7a4>
1006b3ec4:     	str	xzr, [x21, #0x88]
1006b3ec8:     	ldr	x8, [x19]
1006b3ecc:     	subs	x8, x8, #0x1
1006b3ed0:     	str	x8, [x19]
1006b3ed4:     	b.eq	0x1006b3fb8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x7c8>
1006b3ed8:     	ldr	x8, [sp, #0x30]
1006b3edc:     	ldp	x0, x21, [x20, #0x60]
1006b3ee0:     	ldr	x19, [x20, #0x70]
1006b3ee4:     	ldr	q0, [sp, #0x20]
1006b3ee8:     	str	q0, [x20, #0x60]
1006b3eec:     	str	x8, [x20, #0x70]
1006b3ef0:     	cbz	x0, 0x1006b3f10 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x720>
1006b3ef4:     	ldr	x8, [x0]
1006b3ef8:     	subs	x8, x8, #0x1
1006b3efc:     	str	x8, [x0]
1006b3f00:     	b.ne	0x1006b3f10 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x720>
1006b3f04:     	ldr	x8, [x0, #0x8]
1006b3f08:     	ldr	x8, [x8, #0x30]
1006b3f0c:     	blr	x8
1006b3f10:     	cbz	x21, 0x1006b3f34 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x744>
1006b3f14:     	ldr	x8, [x21]
1006b3f18:     	subs	x8, x8, #0x1
1006b3f1c:     	str	x8, [x21]
1006b3f20:     	b.ne	0x1006b3f34 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x744>
1006b3f24:     	ldr	x8, [x21, #0x8]
1006b3f28:     	ldr	x8, [x8, #0x30]
1006b3f2c:     	mov	x0, x21
1006b3f30:     	blr	x8
1006b3f34:     	cbz	x19, 0x1006b3f58 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x768>
1006b3f38:     	ldr	x8, [x19]
1006b3f3c:     	subs	x8, x8, #0x1
1006b3f40:     	str	x8, [x19]
1006b3f44:     	b.ne	0x1006b3f58 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x768>
1006b3f48:     	ldr	x8, [x19, #0x8]
1006b3f4c:     	ldr	x8, [x8, #0x30]
1006b3f50:     	mov	x0, x19
1006b3f54:     	blr	x8
1006b3f58:     	mov	x0, #0x0                ; =0
1006b3f5c:     	ldp	x29, x30, [sp, #0x80]
1006b3f60:     	ldp	x20, x19, [sp, #0x70]
1006b3f64:     	ldp	x22, x21, [sp, #0x60]
1006b3f68:     	ldp	x24, x23, [sp, #0x50]
1006b3f6c:     	ldp	x26, x25, [sp, #0x40]
1006b3f70:     	add	sp, sp, #0x90
1006b3f74:     	ret
1006b3f78:     	ldr	x8, [x0, #0x8]
1006b3f7c:     	ldr	x8, [x8, #0x30]
1006b3f80:     	blr	x8
1006b3f84:     	ldr	x8, [x21]
1006b3f88:     	subs	x8, x8, #0x1
1006b3f8c:     	str	x8, [x21]
1006b3f90:     	b.ne	0x1006b3ec4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x6d4>
1006b3f94:     	ldr	x8, [x21, #0x8]
1006b3f98:     	ldr	x8, [x8, #0x30]
1006b3f9c:     	mov	x0, x21
1006b3fa0:     	blr	x8
1006b3fa4:     	str	xzr, [x21, #0x88]
1006b3fa8:     	ldr	x8, [x19]
1006b3fac:     	subs	x8, x8, #0x1
1006b3fb0:     	str	x8, [x19]
1006b3fb4:     	b.ne	0x1006b3ed8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x6e8>
1006b3fb8:     	ldr	x8, [x19, #0x8]
1006b3fbc:     	ldr	x8, [x8, #0x30]
1006b3fc0:     	mov	x0, x19
1006b3fc4:     	blr	x8
1006b3fc8:     	b	0x1006b3ed8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x6e8>
1006b3fcc:     	mov	x0, x23
1006b3fd0:     	ldr	x8, [x20, #0x38]
1006b3fd4:     	ldr	x9, [x8, #0x8]
1006b3fd8:     	ldp	x20, x9, [x9, #0x28]
1006b3fdc:     	str	x9, [x8, #0x8]
1006b3fe0:     	mov	w8, #-0x1               ; =-1
1006b3fe4:     	str	w8, [x20, #0x40]
1006b3fe8:     	ldr	x8, [x20, #0x10]
1006b3fec:     	cbz	x8, 0x1006b401c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x82c>
1006b3ff0:     	str	xzr, [x20, #0x10]
1006b3ff4:     	ldr	x9, [x8]
1006b3ff8:     	subs	x9, x9, #0x1
1006b3ffc:     	str	x9, [x8]
1006b4000:     	b.ne	0x1006b401c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x82c>
1006b4004:     	ldr	x9, [x8, #0x8]
1006b4008:     	ldr	x9, [x9, #0x30]
1006b400c:     	mov	x21, x0
1006b4010:     	mov	x0, x8
1006b4014:     	blr	x9
1006b4018:     	mov	x0, x21
1006b401c:     	ldr	x8, [x20]
1006b4020:     	subs	x8, x8, #0x1
1006b4024:     	str	x8, [x20]
1006b4028:     	b.ne	0x1006b4044 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x854>
1006b402c:     	ldr	x8, [x20, #0x8]
1006b4030:     	ldr	x8, [x8, #0x30]
1006b4034:     	mov	x21, x0
1006b4038:     	mov	x0, x20
1006b403c:     	blr	x8
1006b4040:     	mov	x0, x21
1006b4044:     	str	xzr, [x20, #0x88]
1006b4048:     	ldr	x8, [x19]
1006b404c:     	subs	x8, x8, #0x1
1006b4050:     	str	x8, [x19]
1006b4054:     	b.ne	0x1006b3f5c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x76c>
1006b4058:     	ldr	x8, [x19, #0x8]
1006b405c:     	ldr	x8, [x8, #0x30]
1006b4060:     	mov	x20, x0
1006b4064:     	mov	x0, x19
1006b4068:     	blr	x8
1006b406c:     	mov	x0, x20
1006b4070:     	b	0x1006b3f5c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x76c>
1006b4074:     	ldr	x8, [x23]
1006b4078:     	subs	x8, x8, #0x1
1006b407c:     	str	x8, [x23]
1006b4080:     	b.ne	0x1006b4094 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x8a4>
1006b4084:     	ldr	x8, [x23, #0x8]
1006b4088:     	ldr	x8, [x8, #0x30]
1006b408c:     	mov	x0, x23
1006b4090:     	blr	x8
1006b4094:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b4098:     	ldr	x2, [x8, #0x140]
1006b409c:     	b	0x1006b3c94 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__1_update_edit_lease$$$function__1_lambda+0x4a4>

00000001006b4150 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases>:
1006b4150:     	sub	sp, sp, #0x1a0
1006b4154:     	stp	x28, x27, [sp, #0x140]
1006b4158:     	stp	x26, x25, [sp, #0x150]
1006b415c:     	stp	x24, x23, [sp, #0x160]
1006b4160:     	stp	x22, x21, [sp, #0x170]
1006b4164:     	stp	x20, x19, [sp, #0x180]
1006b4168:     	stp	x29, x30, [sp, #0x190]
1006b416c:     	add	x29, sp, #0x190
1006b4170:     	mov	x25, x0
1006b4174:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b4178:     	ldr	x8, [x8, #0x10]
1006b417c:     	ldr	x8, [x8]
1006b4180:     	stur	x8, [x29, #-0x60]
1006b4184:     	ldp	x24, x22, [x2]
1006b4188:     	ldp	x8, x20, [x2, #0x10]
1006b418c:     	stp	x20, x8, [sp, #0x80]
1006b4190:     	ldp	x21, x19, [x2, #0x20]
1006b4194:     	stp	xzr, xzr, [x29, #-0xa0]
1006b4198:     	stur	xzr, [x29, #-0x90]
1006b419c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006b41a0:     	ldr	x27, [x8, #0xfc0]
1006b41a4:     	cbz	x27, 0x1006b41e4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x94>
1006b41a8:     	ldr	x8, [x27]
1006b41ac:     	cmp	x8, #0x2
1006b41b0:     	b.lt	0x1006b41c0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x70>
1006b41b4:     	sub	x8, x8, #0x1
1006b41b8:     	str	x8, [x27]
1006b41bc:     	b	0x1006b41e4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x94>
1006b41c0:     	ldr	x9, [x27, #0x10]
1006b41c4:     	cbz	x9, 0x1006b420c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xbc>
1006b41c8:     	subs	x8, x8, #0x1
1006b41cc:     	str	x8, [x27]
1006b41d0:     	b.ne	0x1006b41e4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x94>
1006b41d4:     	ldr	x8, [x27, #0x8]
1006b41d8:     	ldr	x8, [x8, #0x30]
1006b41dc:     	mov	x0, x27
1006b41e0:     	blr	x8
1006b41e4:     	adrp	x20, 0x1025fc000 <__MergedGlobals.124+0x580>
1006b41e8:     	add	x20, x20, #0xf80
1006b41ec:     	ldr	x1, [x20]
1006b41f0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006b41f4:     	ldr	x2, [x8, #0x950]
1006b41f8:     	mov	x0, x25
1006b41fc:     	mov	w3, #0x50               ; =80
1006b4200:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006b4204:     	mov	x27, x0
1006b4208:     	str	x0, [x20, #0x40]
1006b420c:     	ldr	x9, [x25, #0x38]
1006b4210:     	add	x10, x27, #0x58
1006b4214:     	ldr	x8, [x9, #0x8]
1006b4218:     	str	x8, [x27, #0x88]
1006b421c:     	str	x10, [x9, #0x8]
1006b4220:     	cbz	x8, 0x1006b426c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x11c>
1006b4224:     	ldrb	w9, [x8, #0x45]
1006b4228:     	cmp	w9, #0x1
1006b422c:     	b.eq	0x1006b424c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xfc>
1006b4230:     	ldr	x9, [x8, #0x38]
1006b4234:     	ldr	x10, [x8, #0x20]
1006b4238:     	ldrsw	x11, [x10, #0xa8]
1006b423c:     	add	x10, x10, x11, lsl #1
1006b4240:     	add	x10, x10, #0xb8
1006b4244:     	cmp	x9, x10
1006b4248:     	b.lo	0x1006b426c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x11c>
1006b424c:     	ldr	x9, [x27, #0x80]
1006b4250:     	cbz	x9, 0x1006b426c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x11c>
1006b4254:     	ldr	x8, [x8, #0x28]
1006b4258:     	str	x8, [x9, #0x10]
1006b425c:     	cbz	x8, 0x1006b426c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x11c>
1006b4260:     	ldr	x9, [x8]
1006b4264:     	add	x9, x9, #0x1
1006b4268:     	str	x9, [x8]
1006b426c:     	str	wzr, [x27, #0x40]
1006b4270:     	ldr	x8, [x27]
1006b4274:     	add	x8, x8, #0x1
1006b4278:     	str	x8, [x27]
1006b427c:     	mov	w8, #0x24               ; =36
1006b4280:     	str	w8, [x27, #0x28]
1006b4284:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b4288:     	ldr	x2, [x8, #0xb0]
1006b428c:     	mov	x0, x25
1006b4290:     	mov	x1, x24
1006b4294:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006b4298:     	mov	x26, x0
1006b429c:     	stp	x21, x22, [sp, #0x70]
1006b42a0:     	cbz	x0, 0x1006b43f4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x2a4>
1006b42a4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006b42a8:     	ldr	x2, [x8, #0xff8]
1006b42ac:     	mov	x0, x25
1006b42b0:     	mov	x1, x24
1006b42b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b42b8:     	mov	x21, x0
1006b42bc:     	cbz	x0, 0x1006b4420 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x2d0>
1006b42c0:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b42c4:     	ldr	x2, [x8]
1006b42c8:     	mov	x0, x25
1006b42cc:     	mov	x1, x21
1006b42d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b42d4:     	mov	x20, x0
1006b42d8:     	ldr	x8, [x21]
1006b42dc:     	subs	x8, x8, #0x1
1006b42e0:     	str	x8, [x21]
1006b42e4:     	b.eq	0x1006b4428 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x2d8>
1006b42e8:     	cbz	x20, 0x1006b443c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x2ec>
1006b42ec:     	mov	x0, x25
1006b42f0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1006b42f4:     	mov	x21, x0
1006b42f8:     	mov	w8, #0x25               ; =37
1006b42fc:     	str	w8, [x27, #0x28]
1006b4300:     	stp	x22, x0, [x29, #-0x80]
1006b4304:     	sub	x2, x29, #0x80
1006b4308:     	mov	x0, x25
1006b430c:     	mov	x1, x20
1006b4310:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006b4314:     	mov	x28, x0
1006b4318:     	ldr	x8, [x20]
1006b431c:     	subs	x8, x8, #0x1
1006b4320:     	str	x8, [x20]
1006b4324:     	b.eq	0x1006b4850 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x700>
1006b4328:     	ldr	x8, [x21]
1006b432c:     	subs	x8, x8, #0x1
1006b4330:     	str	x8, [x21]
1006b4334:     	b.eq	0x1006b4870 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x720>
1006b4338:     	cbz	x28, 0x1006b4884 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x734>
1006b433c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b4340:     	ldr	x2, [x8, #0x188]
1006b4344:     	mov	x0, x25
1006b4348:     	mov	x1, x28
1006b434c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b4350:     	mov	x20, x0
1006b4354:     	cbz	x0, 0x1006b4890 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x740>
1006b4358:     	mov	w8, #0x26               ; =38
1006b435c:     	str	w8, [x27, #0x28]
1006b4360:     	mov	x0, x25
1006b4364:     	mov	x1, x20
1006b4368:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1006b436c:     	mov	x21, x0
1006b4370:     	ldr	x8, [x20]
1006b4374:     	subs	x8, x8, #0x1
1006b4378:     	str	x8, [x20]
1006b437c:     	b.ne	0x1006b4390 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x240>
1006b4380:     	ldr	x8, [x20, #0x8]
1006b4384:     	ldr	x8, [x8, #0x30]
1006b4388:     	mov	x0, x20
1006b438c:     	blr	x8
1006b4390:     	cbz	x21, 0x1006b4898 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x748>
1006b4394:     	mov	x0, x25
1006b4398:     	mov	x1, x21
1006b439c:     	bl	0x102412794 <_MAKE_LIST>
1006b43a0:     	mov	x20, x0
1006b43a4:     	ldr	x8, [x21]
1006b43a8:     	subs	x8, x8, #0x1
1006b43ac:     	str	x8, [x21]
1006b43b0:     	b.ne	0x1006b43c4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x274>
1006b43b4:     	ldr	x8, [x21, #0x8]
1006b43b8:     	ldr	x8, [x8, #0x30]
1006b43bc:     	mov	x0, x21
1006b43c0:     	blr	x8
1006b43c4:     	cbz	x20, 0x1006b4890 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x740>
1006b43c8:     	ldr	x8, [x20, #0x8]
1006b43cc:     	ldr	x8, [x8, #0xd8]
1006b43d0:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b43d4:     	ldr	x10, [x10, #0x288]
1006b43d8:     	adrp	x11, 0x1025d1000 <_global_constants+0x88>
1006b43dc:     	add	x11, x11, #0x308
1006b43e0:     	cbz	x8, 0x1006b48bc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x76c>
1006b43e4:     	mov	x0, x20
1006b43e8:     	blr	x8
1006b43ec:     	ldr	x8, [x20]
1006b43f0:     	b	0x1006b4968 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x818>
1006b43f4:     	mov	x20, #0x0               ; =0
1006b43f8:     	mov	x21, #0x0               ; =0
1006b43fc:     	mov	x28, #0x0               ; =0
1006b4400:     	ldr	q0, [x25, #0x60]
1006b4404:     	stur	q0, [x29, #-0xa0]
1006b4408:     	ldr	x23, [x25, #0x70]
1006b440c:     	stur	x23, [x29, #-0x90]
1006b4410:     	stp	xzr, xzr, [x25, #0x68]
1006b4414:     	str	xzr, [x25, #0x60]
1006b4418:     	mov	w22, #0x24              ; =36
1006b441c:     	b	0x1006b4460 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x310>
1006b4420:     	mov	x20, #0x0               ; =0
1006b4424:     	b	0x1006b4440 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x2f0>
1006b4428:     	ldr	x8, [x21, #0x8]
1006b442c:     	ldr	x8, [x8, #0x30]
1006b4430:     	mov	x0, x21
1006b4434:     	blr	x8
1006b4438:     	cbnz	x20, 0x1006b42ec <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x19c>
1006b443c:     	mov	x21, #0x0               ; =0
1006b4440:     	mov	x28, #0x0               ; =0
1006b4444:     	ldr	q0, [x25, #0x60]
1006b4448:     	stur	q0, [x29, #-0xa0]
1006b444c:     	ldr	x23, [x25, #0x70]
1006b4450:     	stur	x23, [x29, #-0x90]
1006b4454:     	stp	xzr, xzr, [x25, #0x68]
1006b4458:     	str	xzr, [x25, #0x60]
1006b445c:     	mov	w22, #0x25              ; =37
1006b4460:     	cbz	x23, 0x1006b4498 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x348>
1006b4464:     	ldr	x8, [x23, #0x18]
1006b4468:     	cmp	x8, x27
1006b446c:     	b.eq	0x1006b44d8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x388>
1006b4470:     	mov	x0, x27
1006b4474:     	mov	x1, x22
1006b4478:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b447c:     	str	x23, [x0, #0x10]
1006b4480:     	ldr	x8, [x23]
1006b4484:     	add	x8, x8, #0x1
1006b4488:     	str	x8, [x23]
1006b448c:     	ldur	x8, [x29, #-0x90]
1006b4490:     	cbnz	x8, 0x1006b44ac <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x35c>
1006b4494:     	b	0x1006b44d4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x384>
1006b4498:     	mov	x0, x27
1006b449c:     	mov	x1, x22
1006b44a0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006b44a4:     	ldur	x8, [x29, #-0x90]
1006b44a8:     	cbz	x8, 0x1006b44d4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x384>
1006b44ac:     	ldr	x9, [x8]
1006b44b0:     	subs	x9, x9, #0x1
1006b44b4:     	str	x9, [x8]
1006b44b8:     	b.ne	0x1006b44d4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x384>
1006b44bc:     	ldr	x9, [x8, #0x8]
1006b44c0:     	ldr	x9, [x9, #0x30]
1006b44c4:     	mov	x22, x0
1006b44c8:     	mov	x0, x8
1006b44cc:     	blr	x9
1006b44d0:     	mov	x0, x22
1006b44d4:     	stur	x0, [x29, #-0x90]
1006b44d8:     	stp	x21, x20, [sp, #0x40]
1006b44dc:     	stp	x26, x28, [sp, #0x30]
1006b44e0:     	ldr	x23, [sp, #0x70]
1006b44e4:     	stp	x23, x19, [sp, #0x20]
1006b44e8:     	ldp	x9, x8, [sp, #0x80]
1006b44ec:     	stp	x8, x9, [sp, #0x10]
1006b44f0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006b44f4:     	add	x1, x1, #0xcc9
1006b44f8:     	ldr	x8, [sp, #0x78]
1006b44fc:     	stp	x24, x8, [sp]
1006b4500:     	mov	x0, x27
1006b4504:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006b4508:     	adrp	x22, 0x1025fc000 <__MergedGlobals.124+0x580>
1006b450c:     	ldr	x0, [x22, #0xfc0]
1006b4510:     	cmp	x27, x0
1006b4514:     	b.ne	0x1006b4538 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x3e8>
1006b4518:     	ldr	x8, [x0]
1006b451c:     	subs	x8, x8, #0x1
1006b4520:     	str	x8, [x0]
1006b4524:     	b.ne	0x1006b4534 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x3e4>
1006b4528:     	ldr	x8, [x0, #0x8]
1006b452c:     	ldr	x8, [x8, #0x30]
1006b4530:     	blr	x8
1006b4534:     	str	xzr, [x22, #0xfc0]
1006b4538:     	ldr	x8, [x25, #0x38]
1006b453c:     	ldr	x9, [x8, #0x8]
1006b4540:     	ldp	x22, x9, [x9, #0x28]
1006b4544:     	str	x9, [x8, #0x8]
1006b4548:     	mov	w8, #-0x1               ; =-1
1006b454c:     	str	w8, [x22, #0x40]
1006b4550:     	ldr	x0, [x22, #0x10]
1006b4554:     	cbz	x0, 0x1006b456c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x41c>
1006b4558:     	str	xzr, [x22, #0x10]
1006b455c:     	ldr	x8, [x0]
1006b4560:     	subs	x8, x8, #0x1
1006b4564:     	str	x8, [x0]
1006b4568:     	b.eq	0x1006b4830 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x6e0>
1006b456c:     	ldr	x8, [x22]
1006b4570:     	subs	x8, x8, #0x1
1006b4574:     	str	x8, [x22]
1006b4578:     	b.ne	0x1006b458c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x43c>
1006b457c:     	ldr	x8, [x22, #0x8]
1006b4580:     	ldr	x8, [x8, #0x30]
1006b4584:     	mov	x0, x22
1006b4588:     	blr	x8
1006b458c:     	str	xzr, [x22, #0x88]
1006b4590:     	ldur	q0, [x29, #-0xa0]
1006b4594:     	str	q0, [sp, #0x90]
1006b4598:     	ldur	x8, [x29, #-0x90]
1006b459c:     	str	x8, [sp, #0xa0]
1006b45a0:     	stp	xzr, xzr, [x29, #-0xa0]
1006b45a4:     	stur	xzr, [x29, #-0x90]
1006b45a8:     	cbz	x26, 0x1006b45cc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x47c>
1006b45ac:     	ldr	x8, [x26]
1006b45b0:     	subs	x8, x8, #0x1
1006b45b4:     	str	x8, [x26]
1006b45b8:     	b.ne	0x1006b45cc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x47c>
1006b45bc:     	ldr	x8, [x26, #0x8]
1006b45c0:     	ldr	x8, [x8, #0x30]
1006b45c4:     	mov	x0, x26
1006b45c8:     	blr	x8
1006b45cc:     	cbz	x28, 0x1006b45f0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x4a0>
1006b45d0:     	ldr	x8, [x28]
1006b45d4:     	subs	x8, x8, #0x1
1006b45d8:     	str	x8, [x28]
1006b45dc:     	b.ne	0x1006b45f0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x4a0>
1006b45e0:     	ldr	x8, [x28, #0x8]
1006b45e4:     	ldr	x8, [x8, #0x30]
1006b45e8:     	mov	x0, x28
1006b45ec:     	blr	x8
1006b45f0:     	cbz	x21, 0x1006b4614 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x4c4>
1006b45f4:     	ldr	x8, [x21]
1006b45f8:     	subs	x8, x8, #0x1
1006b45fc:     	str	x8, [x21]
1006b4600:     	b.ne	0x1006b4614 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x4c4>
1006b4604:     	ldr	x8, [x21, #0x8]
1006b4608:     	ldr	x8, [x8, #0x30]
1006b460c:     	mov	x0, x21
1006b4610:     	blr	x8
1006b4614:     	ldr	x21, [sp, #0x78]
1006b4618:     	cbz	x20, 0x1006b463c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x4ec>
1006b461c:     	ldr	x8, [x20]
1006b4620:     	subs	x8, x8, #0x1
1006b4624:     	str	x8, [x20]
1006b4628:     	b.ne	0x1006b463c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x4ec>
1006b462c:     	ldr	x8, [x20, #0x8]
1006b4630:     	ldr	x8, [x8, #0x30]
1006b4634:     	mov	x0, x20
1006b4638:     	blr	x8
1006b463c:     	ldr	q0, [sp, #0x90]
1006b4640:     	stur	q0, [x29, #-0xa0]
1006b4644:     	ldr	x8, [sp, #0xa0]
1006b4648:     	stur	x8, [x29, #-0x90]
1006b464c:     	ldr	x8, [x24]
1006b4650:     	subs	x8, x8, #0x1
1006b4654:     	str	x8, [x24]
1006b4658:     	b.eq	0x1006b4778 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x628>
1006b465c:     	ldr	x8, [x21]
1006b4660:     	subs	x8, x8, #0x1
1006b4664:     	str	x8, [x21]
1006b4668:     	ldr	x20, [sp, #0x80]
1006b466c:     	b.eq	0x1006b479c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x64c>
1006b4670:     	ldr	x0, [sp, #0x88]
1006b4674:     	ldr	x8, [x0]
1006b4678:     	subs	x8, x8, #0x1
1006b467c:     	str	x8, [x0]
1006b4680:     	b.eq	0x1006b47c0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x670>
1006b4684:     	ldr	x8, [x20]
1006b4688:     	subs	x8, x8, #0x1
1006b468c:     	str	x8, [x20]
1006b4690:     	b.eq	0x1006b47dc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x68c>
1006b4694:     	ldr	x8, [x23]
1006b4698:     	subs	x8, x8, #0x1
1006b469c:     	str	x8, [x23]
1006b46a0:     	b.eq	0x1006b47fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x6ac>
1006b46a4:     	ldr	x8, [x19]
1006b46a8:     	subs	x8, x8, #0x1
1006b46ac:     	str	x8, [x19]
1006b46b0:     	b.eq	0x1006b481c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x6cc>
1006b46b4:     	ldur	x8, [x29, #-0x90]
1006b46b8:     	ldp	x0, x20, [x25, #0x60]
1006b46bc:     	ldr	x19, [x25, #0x70]
1006b46c0:     	ldur	q0, [x29, #-0xa0]
1006b46c4:     	str	q0, [x25, #0x60]
1006b46c8:     	str	x8, [x25, #0x70]
1006b46cc:     	cbz	x0, 0x1006b46ec <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x59c>
1006b46d0:     	ldr	x8, [x0]
1006b46d4:     	subs	x8, x8, #0x1
1006b46d8:     	str	x8, [x0]
1006b46dc:     	b.ne	0x1006b46ec <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x59c>
1006b46e0:     	ldr	x8, [x0, #0x8]
1006b46e4:     	ldr	x8, [x8, #0x30]
1006b46e8:     	blr	x8
1006b46ec:     	cbz	x20, 0x1006b4710 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x5c0>
1006b46f0:     	ldr	x8, [x20]
1006b46f4:     	subs	x8, x8, #0x1
1006b46f8:     	str	x8, [x20]
1006b46fc:     	b.ne	0x1006b4710 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x5c0>
1006b4700:     	ldr	x8, [x20, #0x8]
1006b4704:     	ldr	x8, [x8, #0x30]
1006b4708:     	mov	x0, x20
1006b470c:     	blr	x8
1006b4710:     	mov	x0, #0x0                ; =0
1006b4714:     	cbz	x19, 0x1006b4740 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x5f0>
1006b4718:     	ldr	x8, [x19]
1006b471c:     	subs	x8, x8, #0x1
1006b4720:     	str	x8, [x19]
1006b4724:     	b.ne	0x1006b4740 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x5f0>
1006b4728:     	ldr	x8, [x19, #0x8]
1006b472c:     	ldr	x8, [x8, #0x30]
1006b4730:     	mov	x20, x0
1006b4734:     	mov	x0, x19
1006b4738:     	blr	x8
1006b473c:     	mov	x0, x20
1006b4740:     	ldur	x8, [x29, #-0x60]
1006b4744:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b4748:     	ldr	x9, [x9, #0x10]
1006b474c:     	ldr	x9, [x9]
1006b4750:     	cmp	x9, x8
1006b4754:     	b.ne	0x1006b562c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x14dc>
1006b4758:     	ldp	x29, x30, [sp, #0x190]
1006b475c:     	ldp	x20, x19, [sp, #0x180]
1006b4760:     	ldp	x22, x21, [sp, #0x170]
1006b4764:     	ldp	x24, x23, [sp, #0x160]
1006b4768:     	ldp	x26, x25, [sp, #0x150]
1006b476c:     	ldp	x28, x27, [sp, #0x140]
1006b4770:     	add	sp, sp, #0x1a0
1006b4774:     	ret
1006b4778:     	ldr	x8, [x24, #0x8]
1006b477c:     	ldr	x8, [x8, #0x30]
1006b4780:     	mov	x0, x24
1006b4784:     	blr	x8
1006b4788:     	ldr	x8, [x21]
1006b478c:     	subs	x8, x8, #0x1
1006b4790:     	str	x8, [x21]
1006b4794:     	ldr	x20, [sp, #0x80]
1006b4798:     	b.ne	0x1006b4670 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x520>
1006b479c:     	ldr	x8, [x21, #0x8]
1006b47a0:     	ldr	x8, [x8, #0x30]
1006b47a4:     	mov	x0, x21
1006b47a8:     	blr	x8
1006b47ac:     	ldr	x0, [sp, #0x88]
1006b47b0:     	ldr	x8, [x0]
1006b47b4:     	subs	x8, x8, #0x1
1006b47b8:     	str	x8, [x0]
1006b47bc:     	b.ne	0x1006b4684 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x534>
1006b47c0:     	ldr	x8, [x0, #0x8]
1006b47c4:     	ldr	x8, [x8, #0x30]
1006b47c8:     	blr	x8
1006b47cc:     	ldr	x8, [x20]
1006b47d0:     	subs	x8, x8, #0x1
1006b47d4:     	str	x8, [x20]
1006b47d8:     	b.ne	0x1006b4694 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x544>
1006b47dc:     	ldr	x8, [x20, #0x8]
1006b47e0:     	ldr	x8, [x8, #0x30]
1006b47e4:     	mov	x0, x20
1006b47e8:     	blr	x8
1006b47ec:     	ldr	x8, [x23]
1006b47f0:     	subs	x8, x8, #0x1
1006b47f4:     	str	x8, [x23]
1006b47f8:     	b.ne	0x1006b46a4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x554>
1006b47fc:     	ldr	x8, [x23, #0x8]
1006b4800:     	ldr	x8, [x8, #0x30]
1006b4804:     	mov	x0, x23
1006b4808:     	blr	x8
1006b480c:     	ldr	x8, [x19]
1006b4810:     	subs	x8, x8, #0x1
1006b4814:     	str	x8, [x19]
1006b4818:     	b.ne	0x1006b46b4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x564>
1006b481c:     	ldr	x8, [x19, #0x8]
1006b4820:     	ldr	x8, [x8, #0x30]
1006b4824:     	mov	x0, x19
1006b4828:     	blr	x8
1006b482c:     	b	0x1006b46b4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x564>
1006b4830:     	ldr	x8, [x0, #0x8]
1006b4834:     	ldr	x8, [x8, #0x30]
1006b4838:     	blr	x8
1006b483c:     	ldr	x8, [x22]
1006b4840:     	subs	x8, x8, #0x1
1006b4844:     	str	x8, [x22]
1006b4848:     	b.ne	0x1006b458c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x43c>
1006b484c:     	b	0x1006b457c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x42c>
1006b4850:     	ldr	x8, [x20, #0x8]
1006b4854:     	ldr	x8, [x8, #0x30]
1006b4858:     	mov	x0, x20
1006b485c:     	blr	x8
1006b4860:     	ldr	x8, [x21]
1006b4864:     	subs	x8, x8, #0x1
1006b4868:     	str	x8, [x21]
1006b486c:     	b.ne	0x1006b4338 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1e8>
1006b4870:     	ldr	x8, [x21, #0x8]
1006b4874:     	ldr	x8, [x8, #0x30]
1006b4878:     	mov	x0, x21
1006b487c:     	blr	x8
1006b4880:     	cbnz	x28, 0x1006b433c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1ec>
1006b4884:     	mov	x20, #0x0               ; =0
1006b4888:     	mov	x21, #0x0               ; =0
1006b488c:     	b	0x1006b4444 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x2f4>
1006b4890:     	mov	x21, #0x0               ; =0
1006b4894:     	b	0x1006b489c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x74c>
1006b4898:     	mov	x20, #0x0               ; =0
1006b489c:     	ldr	q0, [x25, #0x60]
1006b48a0:     	stur	q0, [x29, #-0xa0]
1006b48a4:     	ldr	x23, [x25, #0x70]
1006b48a8:     	stur	x23, [x29, #-0x90]
1006b48ac:     	stp	xzr, xzr, [x25, #0x68]
1006b48b0:     	str	xzr, [x25, #0x60]
1006b48b4:     	mov	w22, #0x26              ; =38
1006b48b8:     	b	0x1006b4460 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x310>
1006b48bc:     	ldr	x8, [x10, #0xa8]
1006b48c0:     	lsr	x9, x8, #10
1006b48c4:     	and	x9, x9, #0x10
1006b48c8:     	and	x8, x8, #0x10
1006b48cc:     	add	x21, x9, x8
1006b48d0:     	ldr	x8, [x10, #0x20]
1006b48d4:     	ldr	x9, [x11]
1006b48d8:     	add	x1, x21, x8
1006b48dc:     	mov	x0, #0x0                ; =0
1006b48e0:     	blr	x9
1006b48e4:     	add	x21, x0, x21
1006b48e8:     	stp	xzr, xzr, [x0]
1006b48ec:     	mov	x0, x21
1006b48f0:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1006b48f4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b48f8:     	ldr	x9, [x9, #0x288]
1006b48fc:     	mov	x0, x21
1006b4900:     	str	x9, [x21, #0x8]
1006b4904:     	ldrb	w8, [x9, #0xa9]
1006b4908:     	tbz	w8, #0x1, 0x1006b4918 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x7c8>
1006b490c:     	ldr	x8, [x9]
1006b4910:     	add	x8, x8, #0x1
1006b4914:     	str	x8, [x9]
1006b4918:     	mov	w8, #0x1                ; =1
1006b491c:     	str	x8, [x0]
1006b4920:     	str	xzr, [x0, #0x10]
1006b4924:     	ldr	x8, [x20]
1006b4928:     	add	x8, x8, #0x1
1006b492c:     	str	x8, [x20]
1006b4930:     	str	x20, [x0, #0x18]
1006b4934:     	sub	x9, x0, #0x10
1006b4938:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b493c:     	ldr	x10, [x10, #0x358]
1006b4940:     	ldr	x10, [x10, #0x270]
1006b4944:     	ldr	x10, [x10, #0x10]
1006b4948:     	ldr	x10, [x10, #0x2e8]
1006b494c:     	ldr	x11, [x10, #0x8]
1006b4950:     	str	x9, [x11]
1006b4954:     	ldur	x12, [x0, #-0x8]
1006b4958:     	and	x12, x12, #0x3
1006b495c:     	orr	x11, x12, x11
1006b4960:     	stp	x10, x11, [x0, #-0x10]
1006b4964:     	str	x9, [x10, #0x8]
1006b4968:     	str	x0, [sp, #0x50]
1006b496c:     	subs	x8, x8, #0x1
1006b4970:     	str	x8, [x20]
1006b4974:     	b.ne	0x1006b4988 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x838>
1006b4978:     	ldr	x8, [x20, #0x8]
1006b497c:     	ldr	x8, [x8, #0x30]
1006b4980:     	mov	x0, x20
1006b4984:     	blr	x8
1006b4988:     	mov	x23, #0x0               ; =0
1006b498c:     	mov	x20, #0x0               ; =0
1006b4990:     	mov	x21, #0x0               ; =0
1006b4994:     	b	0x1006b49a8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x858>
1006b4998:     	ldr	x1, [x25, #0x90]
1006b499c:     	ldp	x23, x20, [sp, #0x58]
1006b49a0:     	ldr	x21, [sp, #0x68]
1006b49a4:     	cbnz	x1, 0x1006b5564 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1414>
1006b49a8:     	ldr	x0, [sp, #0x50]
1006b49ac:     	ldr	x8, [x0, #0x8]
1006b49b0:     	ldr	x8, [x8, #0xe0]
1006b49b4:     	blr	x8
1006b49b8:     	cbz	x0, 0x1006b50a8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xf58>
1006b49bc:     	str	x0, [sp, #0x58]
1006b49c0:     	cbz	x23, 0x1006b49e8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x898>
1006b49c4:     	ldr	x8, [x23]
1006b49c8:     	subs	x8, x8, #0x1
1006b49cc:     	str	x8, [x23]
1006b49d0:     	b.ne	0x1006b49e8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x898>
1006b49d4:     	ldr	x8, [x23, #0x8]
1006b49d8:     	ldr	x8, [x8, #0x30]
1006b49dc:     	mov	x0, x23
1006b49e0:     	blr	x8
1006b49e4:     	ldr	x0, [sp, #0x58]
1006b49e8:     	ldr	x8, [x0, #0x8]
1006b49ec:     	ldr	x8, [x8, #0xd8]
1006b49f0:     	cbz	x8, 0x1006b4a38 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x8e8>
1006b49f4:     	blr	x8
1006b49f8:     	ldr	x23, [sp, #0x70]
1006b49fc:     	cbz	x0, 0x1006b5604 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x14b4>
1006b4a00:     	mov	x22, x0
1006b4a04:     	ldr	x1, [x0, #0x8]
1006b4a08:     	ldr	x8, [x1, #0xe0]
1006b4a0c:     	adrp	x9, 0x1025d3000 <_module_requests$packages>
1006b4a10:     	add	x9, x9, #0x498
1006b4a14:     	ldr	x9, [x9]
1006b4a18:     	cmp	x8, #0x0
1006b4a1c:     	ccmp	x9, x8, #0x4, ne
1006b4a20:     	b.eq	0x1006b55fc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x14ac>
1006b4a24:     	mov	x0, x22
1006b4a28:     	blr	x8
1006b4a2c:     	str	x0, [sp, #0x68]
1006b4a30:     	cbnz	x0, 0x1006b4b0c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x9bc>
1006b4a34:     	b	0x1006b5468 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1318>
1006b4a38:     	bl	0x102592d54 <dyld_stub_binder+0x102592d54>
1006b4a3c:     	cbz	w0, 0x1006b545c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x130c>
1006b4a40:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b4a44:     	ldr	x23, [x23, #0x288]
1006b4a48:     	ldr	x8, [x23, #0xa8]
1006b4a4c:     	lsr	x9, x8, #10
1006b4a50:     	and	x9, x9, #0x10
1006b4a54:     	and	x8, x8, #0x10
1006b4a58:     	add	x22, x9, x8
1006b4a5c:     	ldr	x8, [x23, #0x20]
1006b4a60:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1006b4a64:     	add	x9, x9, #0x308
1006b4a68:     	ldr	x9, [x9]
1006b4a6c:     	add	x1, x22, x8
1006b4a70:     	mov	x0, #0x0                ; =0
1006b4a74:     	blr	x9
1006b4a78:     	add	x22, x0, x22
1006b4a7c:     	stp	xzr, xzr, [x0]
1006b4a80:     	mov	x0, x22
1006b4a84:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1006b4a88:     	str	x23, [x22, #0x8]
1006b4a8c:     	ldrb	w8, [x23, #0xa9]
1006b4a90:     	tbz	w8, #0x1, 0x1006b4aa0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x950>
1006b4a94:     	ldr	x8, [x23]
1006b4a98:     	add	x8, x8, #0x1
1006b4a9c:     	str	x8, [x23]
1006b4aa0:     	mov	w8, #0x1                ; =1
1006b4aa4:     	str	x8, [x22]
1006b4aa8:     	str	xzr, [x22, #0x10]
1006b4aac:     	ldr	x9, [sp, #0x58]
1006b4ab0:     	ldr	x8, [x9]
1006b4ab4:     	add	x8, x8, #0x1
1006b4ab8:     	str	x8, [x9]
1006b4abc:     	str	x9, [x22, #0x18]
1006b4ac0:     	sub	x8, x22, #0x10
1006b4ac4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b4ac8:     	ldr	x9, [x9, #0x358]
1006b4acc:     	ldr	x9, [x9, #0x270]
1006b4ad0:     	ldr	x9, [x9, #0x10]
1006b4ad4:     	ldr	x9, [x9, #0x2e8]
1006b4ad8:     	ldr	x10, [x9, #0x8]
1006b4adc:     	str	x8, [x10]
1006b4ae0:     	ldur	x11, [x22, #-0x8]
1006b4ae4:     	and	x11, x11, #0x3
1006b4ae8:     	orr	x10, x11, x10
1006b4aec:     	stp	x9, x10, [x22, #-0x10]
1006b4af0:     	str	x8, [x9, #0x8]
1006b4af4:     	ldr	x8, [x23, #0xe0]
1006b4af8:     	ldr	x23, [sp, #0x70]
1006b4afc:     	mov	x0, x22
1006b4b00:     	blr	x8
1006b4b04:     	str	x0, [sp, #0x68]
1006b4b08:     	cbz	x0, 0x1006b5468 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1318>
1006b4b0c:     	ldr	x8, [x22, #0x8]
1006b4b10:     	ldr	x8, [x8, #0xe0]
1006b4b14:     	mov	x0, x22
1006b4b18:     	blr	x8
1006b4b1c:     	str	x0, [sp, #0x60]
1006b4b20:     	cbz	x0, 0x1006b5480 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1330>
1006b4b24:     	sub	x1, x29, #0xa0
1006b4b28:     	mov	x0, x25
1006b4b2c:     	mov	x2, x22
1006b4b30:     	bl	0x1006b2320 <_UNPACK_ITERATOR_CHECK>
1006b4b34:     	tbz	w0, #0x0, 0x1006b549c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x134c>
1006b4b38:     	ldr	x8, [x22]
1006b4b3c:     	subs	x8, x8, #0x1
1006b4b40:     	str	x8, [x22]
1006b4b44:     	b.ne	0x1006b4b58 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xa08>
1006b4b48:     	ldr	x8, [x22, #0x8]
1006b4b4c:     	ldr	x8, [x8, #0x30]
1006b4b50:     	mov	x0, x22
1006b4b54:     	blr	x8
1006b4b58:     	ldr	x22, [sp, #0x68]
1006b4b5c:     	ldr	x8, [x22]
1006b4b60:     	add	x8, x8, #0x1
1006b4b64:     	str	x8, [x22]
1006b4b68:     	cbz	x21, 0x1006b4b8c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xa3c>
1006b4b6c:     	ldr	x8, [x21]
1006b4b70:     	subs	x8, x8, #0x1
1006b4b74:     	str	x8, [x21]
1006b4b78:     	b.ne	0x1006b4b8c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xa3c>
1006b4b7c:     	ldr	x8, [x21, #0x8]
1006b4b80:     	ldr	x8, [x8, #0x30]
1006b4b84:     	mov	x0, x21
1006b4b88:     	blr	x8
1006b4b8c:     	ldr	x8, [x22]
1006b4b90:     	subs	x8, x8, #0x1
1006b4b94:     	str	x8, [x22]
1006b4b98:     	ldr	x22, [sp, #0x60]
1006b4b9c:     	b.ne	0x1006b4bb0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xa60>
1006b4ba0:     	ldr	x0, [sp, #0x68]
1006b4ba4:     	ldr	x8, [x0, #0x8]
1006b4ba8:     	ldr	x8, [x8, #0x30]
1006b4bac:     	blr	x8
1006b4bb0:     	ldr	x8, [x22]
1006b4bb4:     	add	x8, x8, #0x1
1006b4bb8:     	str	x8, [x22]
1006b4bbc:     	cbz	x20, 0x1006b4be0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xa90>
1006b4bc0:     	ldr	x8, [x20]
1006b4bc4:     	subs	x8, x8, #0x1
1006b4bc8:     	str	x8, [x20]
1006b4bcc:     	b.ne	0x1006b4be0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xa90>
1006b4bd0:     	ldr	x8, [x20, #0x8]
1006b4bd4:     	ldr	x8, [x8, #0x30]
1006b4bd8:     	mov	x0, x20
1006b4bdc:     	blr	x8
1006b4be0:     	ldr	x8, [x22]
1006b4be4:     	subs	x8, x8, #0x1
1006b4be8:     	str	x8, [x22]
1006b4bec:     	b.ne	0x1006b4c00 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xab0>
1006b4bf0:     	ldr	x8, [x22, #0x8]
1006b4bf4:     	ldr	x8, [x8, #0x30]
1006b4bf8:     	mov	x0, x22
1006b4bfc:     	blr	x8
1006b4c00:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b4c04:     	ldr	x2, [x8, #0x148]
1006b4c08:     	mov	x0, x25
1006b4c0c:     	mov	x1, x22
1006b4c10:     	bl	0x1006b2838 <_LOOKUP_SUBSCRIPT>
1006b4c14:     	cbz	x0, 0x1006b5060 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xf10>
1006b4c18:     	mov	x20, x0
1006b4c1c:     	mov	x1, x26
1006b4c20:     	bl	0x1025809d4 <_RICH_COMPARE_LE_NBOOL_OBJECT_OBJECT>
1006b4c24:     	ldr	x8, [x20]
1006b4c28:     	subs	x8, x8, #0x1
1006b4c2c:     	str	x8, [x20]
1006b4c30:     	b.eq	0x1006b4e3c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xcec>
1006b4c34:     	cmp	w0, #0x1
1006b4c38:     	b.eq	0x1006b4e5c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xd0c>
1006b4c3c:     	cmn	w0, #0x1
1006b4c40:     	b.eq	0x1006b5060 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xf10>
1006b4c44:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b4c48:     	ldr	x2, [x8, #0x30]
1006b4c4c:     	mov	x0, x25
1006b4c50:     	mov	x1, x22
1006b4c54:     	bl	0x1006b2838 <_LOOKUP_SUBSCRIPT>
1006b4c58:     	cbz	x0, 0x1006b5084 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xf34>
1006b4c5c:     	mov	x20, x0
1006b4c60:     	ldr	x1, [sp, #0x88]
1006b4c64:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
1006b4c68:     	ldr	x8, [x20]
1006b4c6c:     	subs	x8, x8, #0x1
1006b4c70:     	str	x8, [x20]
1006b4c74:     	b.ne	0x1006b4c90 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xb40>
1006b4c78:     	ldr	x8, [x20, #0x8]
1006b4c7c:     	ldr	x8, [x8, #0x30]
1006b4c80:     	mov	x21, x0
1006b4c84:     	mov	x0, x20
1006b4c88:     	blr	x8
1006b4c8c:     	mov	x0, x21
1006b4c90:     	cmp	w0, #0x1
1006b4c94:     	b.ne	0x1006b4ce4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xb94>
1006b4c98:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b4c9c:     	ldr	x2, [x8, #0x130]
1006b4ca0:     	mov	x0, x25
1006b4ca4:     	mov	x1, x22
1006b4ca8:     	bl	0x1006b2838 <_LOOKUP_SUBSCRIPT>
1006b4cac:     	cbz	x0, 0x1006b5084 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xf34>
1006b4cb0:     	mov	x20, x0
1006b4cb4:     	ldr	x1, [sp, #0x80]
1006b4cb8:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
1006b4cbc:     	ldr	x8, [x20]
1006b4cc0:     	subs	x8, x8, #0x1
1006b4cc4:     	str	x8, [x20]
1006b4cc8:     	b.ne	0x1006b4ce4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xb94>
1006b4ccc:     	ldr	x8, [x20, #0x8]
1006b4cd0:     	ldr	x8, [x8, #0x30]
1006b4cd4:     	mov	x21, x0
1006b4cd8:     	mov	x0, x20
1006b4cdc:     	blr	x8
1006b4ce0:     	mov	x0, x21
1006b4ce4:     	cmn	w0, #0x1
1006b4ce8:     	b.eq	0x1006b5084 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xf34>
1006b4cec:     	cmp	w0, #0x1
1006b4cf0:     	b.ne	0x1006b4eec <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xd9c>
1006b4cf4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b4cf8:     	ldr	x1, [x8, #0x70]
1006b4cfc:     	mov	x0, x19
1006b4d00:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
1006b4d04:     	cmp	w0, #0x1
1006b4d08:     	b.eq	0x1006b4f38 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xde8>
1006b4d0c:     	cmn	w0, #0x1
1006b4d10:     	b.eq	0x1006b5384 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1234>
1006b4d14:     	cbz	x23, 0x1006b53a4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1254>
1006b4d18:     	mov	x0, x23
1006b4d1c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b4d20:     	ldr	x1, [x1, #0x98]
1006b4d24:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1006b4d28:     	cbz	w0, 0x1006b4eec <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xd9c>
1006b4d2c:     	cmn	w0, #0x1
1006b4d30:     	b.eq	0x1006b5368 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1218>
1006b4d34:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b4d38:     	add	x8, x8, #0xf78
1006b4d3c:     	ldr	x2, [x8, #0x160]
1006b4d40:     	mov	x0, x25
1006b4d44:     	mov	x1, x23
1006b4d48:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b4d4c:     	cbz	x0, 0x1006b5368 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1218>
1006b4d50:     	mov	x21, x0
1006b4d54:     	mov	w8, #0x2c               ; =44
1006b4d58:     	str	w8, [x27, #0x28]
1006b4d5c:     	mov	x0, x25
1006b4d60:     	mov	x1, x21
1006b4d64:     	ldr	x2, [sp, #0x68]
1006b4d68:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006b4d6c:     	mov	x20, x0
1006b4d70:     	ldr	x8, [x21]
1006b4d74:     	subs	x8, x8, #0x1
1006b4d78:     	str	x8, [x21]
1006b4d7c:     	b.ne	0x1006b4d90 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xc40>
1006b4d80:     	ldr	x8, [x21, #0x8]
1006b4d84:     	ldr	x8, [x8, #0x30]
1006b4d88:     	mov	x0, x21
1006b4d8c:     	blr	x8
1006b4d90:     	ldr	x1, [sp, #0x60]
1006b4d94:     	cbz	x20, 0x1006b5438 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x12e8>
1006b4d98:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006b4d9c:     	add	x8, x8, #0xf78
1006b4da0:     	ldr	x2, [x8, #0x160]
1006b4da4:     	mov	x0, x25
1006b4da8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b4dac:     	cbz	x0, 0x1006b53f8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x12a8>
1006b4db0:     	mov	x22, x0
1006b4db4:     	mov	w8, #0x2c               ; =44
1006b4db8:     	str	w8, [x27, #0x28]
1006b4dbc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006b4dc0:     	ldr	x2, [x8, #0xfd0]
1006b4dc4:     	mov	x0, x25
1006b4dc8:     	mov	x1, x22
1006b4dcc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006b4dd0:     	mov	x21, x0
1006b4dd4:     	ldr	x8, [x22]
1006b4dd8:     	subs	x8, x8, #0x1
1006b4ddc:     	str	x8, [x22]
1006b4de0:     	b.ne	0x1006b4df4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xca4>
1006b4de4:     	ldr	x8, [x22, #0x8]
1006b4de8:     	ldr	x8, [x8, #0x30]
1006b4dec:     	mov	x0, x22
1006b4df0:     	blr	x8
1006b4df4:     	cbz	x21, 0x1006b53f8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x12a8>
1006b4df8:     	mov	x0, x20
1006b4dfc:     	mov	x1, x21
1006b4e00:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
1006b4e04:     	mov	x22, x0
1006b4e08:     	ldr	x8, [x20]
1006b4e0c:     	subs	x8, x8, #0x1
1006b4e10:     	str	x8, [x20]
1006b4e14:     	b.eq	0x1006b4fb0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xe60>
1006b4e18:     	ldr	x8, [x21]
1006b4e1c:     	subs	x8, x8, #0x1
1006b4e20:     	str	x8, [x21]
1006b4e24:     	b.eq	0x1006b4fd0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xe80>
1006b4e28:     	cmp	w22, #0x1
1006b4e2c:     	b.eq	0x1006b4fe8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xe98>
1006b4e30:     	cmn	w22, #0x1
1006b4e34:     	b.ne	0x1006b4eec <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xd9c>
1006b4e38:     	b	0x1006b5368 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1218>
1006b4e3c:     	ldr	x8, [x20, #0x8]
1006b4e40:     	ldr	x8, [x8, #0x30]
1006b4e44:     	mov	x21, x0
1006b4e48:     	mov	x0, x20
1006b4e4c:     	blr	x8
1006b4e50:     	mov	x0, x21
1006b4e54:     	cmp	w0, #0x1
1006b4e58:     	b.ne	0x1006b4c3c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xaec>
1006b4e5c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b4e60:     	ldr	x2, [x8, #0x58]
1006b4e64:     	mov	x0, x25
1006b4e68:     	mov	x1, x28
1006b4e6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b4e70:     	cbz	x0, 0x1006b5178 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1028>
1006b4e74:     	mov	x20, x0
1006b4e78:     	mov	w8, #0x28               ; =40
1006b4e7c:     	str	w8, [x27, #0x28]
1006b4e80:     	ldr	x8, [sp, #0x68]
1006b4e84:     	stur	x8, [x29, #-0x80]
1006b4e88:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b4e8c:     	ldr	x8, [x8, #0x388]
1006b4e90:     	stur	x8, [x29, #-0x78]
1006b4e94:     	sub	x2, x29, #0x80
1006b4e98:     	mov	x0, x25
1006b4e9c:     	mov	x1, x20
1006b4ea0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006b4ea4:     	ldr	x8, [x20]
1006b4ea8:     	subs	x8, x8, #0x1
1006b4eac:     	str	x8, [x20]
1006b4eb0:     	b.ne	0x1006b4ecc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xd7c>
1006b4eb4:     	ldr	x8, [x20, #0x8]
1006b4eb8:     	ldr	x8, [x8, #0x30]
1006b4ebc:     	mov	x21, x0
1006b4ec0:     	mov	x0, x20
1006b4ec4:     	blr	x8
1006b4ec8:     	mov	x0, x21
1006b4ecc:     	cbz	x0, 0x1006b51a0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1050>
1006b4ed0:     	ldr	x8, [x0]
1006b4ed4:     	subs	x8, x8, #0x1
1006b4ed8:     	str	x8, [x0]
1006b4edc:     	b.ne	0x1006b4eec <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xd9c>
1006b4ee0:     	ldr	x8, [x0, #0x8]
1006b4ee4:     	ldr	x8, [x8, #0x30]
1006b4ee8:     	blr	x8
1006b4eec:     	ldr	x20, [x25, #0x10]
1006b4ef0:     	ldr	x8, [x20, #0x28]
1006b4ef4:     	add	x8, x8, #0x160
1006b4ef8:     	ldar	w8, [x8]
1006b4efc:     	cbnz	w8, 0x1006b4f0c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xdbc>
1006b4f00:     	add	x8, x20, #0x78
1006b4f04:     	ldar	w8, [x8]
1006b4f08:     	cbz	w8, 0x1006b4f1c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xdcc>
1006b4f0c:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1006b4f10:     	tbz	w0, #0x1f, 0x1006b4f1c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xdcc>
1006b4f14:     	ldur	x8, [x25, #0x60]
1006b4f18:     	cbnz	x8, 0x1006b5574 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1424>
1006b4f1c:     	add	x8, x20, #0x68
1006b4f20:     	ldar	w8, [x8]
1006b4f24:     	cbz	w8, 0x1006b4998 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x848>
1006b4f28:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1006b4f2c:     	mov	x0, x25
1006b4f30:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1006b4f34:     	b	0x1006b4998 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x848>
1006b4f38:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b4f3c:     	ldr	x2, [x8, #0x58]
1006b4f40:     	mov	x0, x25
1006b4f44:     	mov	x1, x28
1006b4f48:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006b4f4c:     	cbz	x0, 0x1006b51c0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1070>
1006b4f50:     	mov	x20, x0
1006b4f54:     	mov	w8, #0x2b               ; =43
1006b4f58:     	str	w8, [x27, #0x28]
1006b4f5c:     	ldr	x8, [sp, #0x68]
1006b4f60:     	stur	x8, [x29, #-0x80]
1006b4f64:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b4f68:     	ldr	x8, [x8, #0x388]
1006b4f6c:     	stur	x8, [x29, #-0x78]
1006b4f70:     	sub	x2, x29, #0x80
1006b4f74:     	mov	x0, x25
1006b4f78:     	mov	x1, x20
1006b4f7c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006b4f80:     	ldr	x8, [x20]
1006b4f84:     	subs	x8, x8, #0x1
1006b4f88:     	str	x8, [x20]
1006b4f8c:     	b.ne	0x1006b4fa8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xe58>
1006b4f90:     	ldr	x8, [x20, #0x8]
1006b4f94:     	ldr	x8, [x8, #0x30]
1006b4f98:     	mov	x21, x0
1006b4f9c:     	mov	x0, x20
1006b4fa0:     	blr	x8
1006b4fa4:     	mov	x0, x21
1006b4fa8:     	cbnz	x0, 0x1006b4ed0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xd80>
1006b4fac:     	b	0x1006b51c0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1070>
1006b4fb0:     	ldr	x8, [x20, #0x8]
1006b4fb4:     	ldr	x8, [x8, #0x30]
1006b4fb8:     	mov	x0, x20
1006b4fbc:     	blr	x8
1006b4fc0:     	ldr	x8, [x21]
1006b4fc4:     	subs	x8, x8, #0x1
1006b4fc8:     	str	x8, [x21]
1006b4fcc:     	b.ne	0x1006b4e28 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xcd8>
1006b4fd0:     	ldr	x8, [x21, #0x8]
1006b4fd4:     	ldr	x8, [x8, #0x30]
1006b4fd8:     	mov	x0, x21
1006b4fdc:     	blr	x8
1006b4fe0:     	cmp	w22, #0x1
1006b4fe4:     	b.ne	0x1006b4e30 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xce0>
1006b4fe8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b4fec:     	ldr	x1, [x8, #0x158]
1006b4ff0:     	mov	x0, x26
1006b4ff4:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
1006b4ff8:     	cbz	x0, 0x1006b5040 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xef0>
1006b4ffc:     	mov	x20, x0
1006b5000:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b5004:     	ldr	x2, [x8, #0x148]
1006b5008:     	mov	x0, x25
1006b500c:     	ldr	x1, [sp, #0x60]
1006b5010:     	mov	x3, x20
1006b5014:     	bl	0x1006b2aa0 <_SET_SUBSCRIPT>
1006b5018:     	mov	x21, x0
1006b501c:     	ldr	x8, [x20]
1006b5020:     	subs	x8, x8, #0x1
1006b5024:     	str	x8, [x20]
1006b5028:     	b.ne	0x1006b503c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xeec>
1006b502c:     	ldr	x8, [x20, #0x8]
1006b5030:     	ldr	x8, [x8, #0x30]
1006b5034:     	mov	x0, x20
1006b5038:     	blr	x8
1006b503c:     	tbnz	w21, #0x0, 0x1006b4eec <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xd9c>
1006b5040:     	ldr	q0, [x25, #0x60]
1006b5044:     	stur	q0, [x29, #-0xa0]
1006b5048:     	ldr	x8, [x25, #0x70]
1006b504c:     	stur	x8, [x29, #-0x90]
1006b5050:     	stp	xzr, xzr, [x25, #0x68]
1006b5054:     	stur	xzr, [x25, #0x60]
1006b5058:     	mov	w22, #0x2d              ; =45
1006b505c:     	b	0x1006b558c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x143c>
1006b5060:     	ldr	q0, [x25, #0x60]
1006b5064:     	stur	q0, [x29, #-0xa0]
1006b5068:     	ldr	x8, [x25, #0x70]
1006b506c:     	stur	x8, [x29, #-0x90]
1006b5070:     	stp	xzr, xzr, [x25, #0x68]
1006b5074:     	stur	xzr, [x25, #0x60]
1006b5078:     	mov	x20, x22
1006b507c:     	mov	w22, #0x27              ; =39
1006b5080:     	b	0x1006b5198 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1048>
1006b5084:     	ldr	q0, [x25, #0x60]
1006b5088:     	stur	q0, [x29, #-0xa0]
1006b508c:     	ldr	x8, [x25, #0x70]
1006b5090:     	stur	x8, [x29, #-0x90]
1006b5094:     	stp	xzr, xzr, [x25, #0x68]
1006b5098:     	stur	xzr, [x25, #0x60]
1006b509c:     	mov	x20, x22
1006b50a0:     	mov	w22, #0x29              ; =41
1006b50a4:     	b	0x1006b5198 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1048>
1006b50a8:     	mov	x0, x25
1006b50ac:     	bl	0x1006b2bc4 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1006b50b0:     	tbz	w0, #0x0, 0x1006b5140 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xff0>
1006b50b4:     	ldr	x0, [x25, #0x38]
1006b50b8:     	bl	0x1006aee80 <_popFrameStack>
1006b50bc:     	cbz	x23, 0x1006b50e0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xf90>
1006b50c0:     	ldr	x8, [x23]
1006b50c4:     	subs	x8, x8, #0x1
1006b50c8:     	str	x8, [x23]
1006b50cc:     	b.ne	0x1006b50e0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xf90>
1006b50d0:     	ldr	x8, [x23, #0x8]
1006b50d4:     	ldr	x8, [x8, #0x30]
1006b50d8:     	mov	x0, x23
1006b50dc:     	blr	x8
1006b50e0:     	ldr	x0, [sp, #0x50]
1006b50e4:     	ldr	x8, [x0]
1006b50e8:     	subs	x8, x8, #0x1
1006b50ec:     	str	x8, [x0]
1006b50f0:     	b.ne	0x1006b5100 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xfb0>
1006b50f4:     	ldr	x8, [x0, #0x8]
1006b50f8:     	ldr	x8, [x8, #0x30]
1006b50fc:     	blr	x8
1006b5100:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b5104:     	ldr	x9, [x9, #0x388]
1006b5108:     	ldr	x8, [x9]
1006b510c:     	add	x8, x8, #0x1
1006b5110:     	str	x8, [x9]
1006b5114:     	ldr	x8, [x26]
1006b5118:     	subs	x8, x8, #0x1
1006b511c:     	str	x8, [x26]
1006b5120:     	ldr	x22, [sp, #0x70]
1006b5124:     	b.eq	0x1006b51e0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1090>
1006b5128:     	ldr	x8, [x28]
1006b512c:     	subs	x8, x8, #0x1
1006b5130:     	str	x8, [x28]
1006b5134:     	b.eq	0x1006b5200 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x10b0>
1006b5138:     	cbnz	x21, 0x1006b5214 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x10c4>
1006b513c:     	b	0x1006b5234 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x10e4>
1006b5140:     	ldr	q0, [x25, #0x60]
1006b5144:     	stur	q0, [x29, #-0xa0]
1006b5148:     	ldr	x8, [x25, #0x70]
1006b514c:     	stp	xzr, xzr, [x25, #0x68]
1006b5150:     	stur	xzr, [x25, #0x60]
1006b5154:     	str	x8, [sp, #0xc0]
1006b5158:     	ldur	q0, [x29, #-0xa0]
1006b515c:     	str	q0, [sp, #0xb0]
1006b5160:     	stp	xzr, xzr, [x29, #-0x98]
1006b5164:     	stur	xzr, [x29, #-0xa0]
1006b5168:     	mov	w22, #0x26              ; =38
1006b516c:     	mov	x0, x23
1006b5170:     	cbnz	x23, 0x1006b55ac <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x145c>
1006b5174:     	b	0x1006b55c8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1478>
1006b5178:     	ldr	q0, [x25, #0x60]
1006b517c:     	stur	q0, [x29, #-0xa0]
1006b5180:     	ldr	x8, [x25, #0x70]
1006b5184:     	stur	x8, [x29, #-0x90]
1006b5188:     	stp	xzr, xzr, [x25, #0x68]
1006b518c:     	stur	xzr, [x25, #0x60]
1006b5190:     	mov	x20, x22
1006b5194:     	mov	w22, #0x28              ; =40
1006b5198:     	ldr	x21, [sp, #0x68]
1006b519c:     	b	0x1006b5590 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1440>
1006b51a0:     	ldr	q0, [x25, #0x60]
1006b51a4:     	stur	q0, [x29, #-0xa0]
1006b51a8:     	ldr	x8, [x25, #0x70]
1006b51ac:     	stur	x8, [x29, #-0x90]
1006b51b0:     	stp	xzr, xzr, [x25, #0x68]
1006b51b4:     	stur	xzr, [x25, #0x60]
1006b51b8:     	mov	w22, #0x28              ; =40
1006b51bc:     	b	0x1006b558c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x143c>
1006b51c0:     	ldr	q0, [x25, #0x60]
1006b51c4:     	stur	q0, [x29, #-0xa0]
1006b51c8:     	ldr	x8, [x25, #0x70]
1006b51cc:     	stur	x8, [x29, #-0x90]
1006b51d0:     	stp	xzr, xzr, [x25, #0x68]
1006b51d4:     	stur	xzr, [x25, #0x60]
1006b51d8:     	mov	w22, #0x2b              ; =43
1006b51dc:     	b	0x1006b558c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x143c>
1006b51e0:     	ldr	x8, [x26, #0x8]
1006b51e4:     	ldr	x8, [x8, #0x30]
1006b51e8:     	mov	x0, x26
1006b51ec:     	blr	x8
1006b51f0:     	ldr	x8, [x28]
1006b51f4:     	subs	x8, x8, #0x1
1006b51f8:     	str	x8, [x28]
1006b51fc:     	b.ne	0x1006b5138 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0xfe8>
1006b5200:     	ldr	x8, [x28, #0x8]
1006b5204:     	ldr	x8, [x8, #0x30]
1006b5208:     	mov	x0, x28
1006b520c:     	blr	x8
1006b5210:     	cbz	x21, 0x1006b5234 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x10e4>
1006b5214:     	ldr	x8, [x21]
1006b5218:     	subs	x8, x8, #0x1
1006b521c:     	str	x8, [x21]
1006b5220:     	b.ne	0x1006b5234 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x10e4>
1006b5224:     	ldr	x8, [x21, #0x8]
1006b5228:     	ldr	x8, [x8, #0x30]
1006b522c:     	mov	x0, x21
1006b5230:     	blr	x8
1006b5234:     	ldr	x21, [sp, #0x78]
1006b5238:     	cbz	x20, 0x1006b525c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x110c>
1006b523c:     	ldr	x8, [x20]
1006b5240:     	subs	x8, x8, #0x1
1006b5244:     	str	x8, [x20]
1006b5248:     	b.ne	0x1006b525c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x110c>
1006b524c:     	ldr	x8, [x20, #0x8]
1006b5250:     	ldr	x8, [x8, #0x30]
1006b5254:     	mov	x0, x20
1006b5258:     	blr	x8
1006b525c:     	ldr	x8, [x24]
1006b5260:     	subs	x8, x8, #0x1
1006b5264:     	str	x8, [x24]
1006b5268:     	b.eq	0x1006b52d0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1180>
1006b526c:     	ldr	x8, [x21]
1006b5270:     	subs	x8, x8, #0x1
1006b5274:     	str	x8, [x21]
1006b5278:     	ldr	x20, [sp, #0x80]
1006b527c:     	b.eq	0x1006b52f4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x11a4>
1006b5280:     	ldr	x0, [sp, #0x88]
1006b5284:     	ldr	x8, [x0]
1006b5288:     	subs	x8, x8, #0x1
1006b528c:     	str	x8, [x0]
1006b5290:     	b.eq	0x1006b5318 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x11c8>
1006b5294:     	ldr	x8, [x20]
1006b5298:     	subs	x8, x8, #0x1
1006b529c:     	str	x8, [x20]
1006b52a0:     	b.eq	0x1006b5334 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x11e4>
1006b52a4:     	ldr	x8, [x22]
1006b52a8:     	subs	x8, x8, #0x1
1006b52ac:     	str	x8, [x22]
1006b52b0:     	b.eq	0x1006b5354 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1204>
1006b52b4:     	ldr	x8, [x19]
1006b52b8:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b52bc:     	ldr	x0, [x0, #0x388]
1006b52c0:     	subs	x8, x8, #0x1
1006b52c4:     	str	x8, [x19]
1006b52c8:     	b.ne	0x1006b4740 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x5f0>
1006b52cc:     	b	0x1006b4728 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x5d8>
1006b52d0:     	ldr	x8, [x24, #0x8]
1006b52d4:     	ldr	x8, [x8, #0x30]
1006b52d8:     	mov	x0, x24
1006b52dc:     	blr	x8
1006b52e0:     	ldr	x8, [x21]
1006b52e4:     	subs	x8, x8, #0x1
1006b52e8:     	str	x8, [x21]
1006b52ec:     	ldr	x20, [sp, #0x80]
1006b52f0:     	b.ne	0x1006b5280 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1130>
1006b52f4:     	ldr	x8, [x21, #0x8]
1006b52f8:     	ldr	x8, [x8, #0x30]
1006b52fc:     	mov	x0, x21
1006b5300:     	blr	x8
1006b5304:     	ldr	x0, [sp, #0x88]
1006b5308:     	ldr	x8, [x0]
1006b530c:     	subs	x8, x8, #0x1
1006b5310:     	str	x8, [x0]
1006b5314:     	b.ne	0x1006b5294 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1144>
1006b5318:     	ldr	x8, [x0, #0x8]
1006b531c:     	ldr	x8, [x8, #0x30]
1006b5320:     	blr	x8
1006b5324:     	ldr	x8, [x20]
1006b5328:     	subs	x8, x8, #0x1
1006b532c:     	str	x8, [x20]
1006b5330:     	b.ne	0x1006b52a4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1154>
1006b5334:     	ldr	x8, [x20, #0x8]
1006b5338:     	ldr	x8, [x8, #0x30]
1006b533c:     	mov	x0, x20
1006b5340:     	blr	x8
1006b5344:     	ldr	x8, [x22]
1006b5348:     	subs	x8, x8, #0x1
1006b534c:     	str	x8, [x22]
1006b5350:     	b.ne	0x1006b52b4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1164>
1006b5354:     	ldr	x8, [x22, #0x8]
1006b5358:     	ldr	x8, [x8, #0x30]
1006b535c:     	mov	x0, x22
1006b5360:     	blr	x8
1006b5364:     	b	0x1006b52b4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1164>
1006b5368:     	ldr	q0, [x25, #0x60]
1006b536c:     	stur	q0, [x29, #-0xa0]
1006b5370:     	ldr	x8, [x25, #0x70]
1006b5374:     	stur	x8, [x29, #-0x90]
1006b5378:     	stp	xzr, xzr, [x25, #0x68]
1006b537c:     	stur	xzr, [x25, #0x60]
1006b5380:     	b	0x1006b5430 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x12e0>
1006b5384:     	ldr	q0, [x25, #0x60]
1006b5388:     	stur	q0, [x29, #-0xa0]
1006b538c:     	ldr	x8, [x25, #0x70]
1006b5390:     	stur	x8, [x29, #-0x90]
1006b5394:     	stp	xzr, xzr, [x25, #0x68]
1006b5398:     	stur	xzr, [x25, #0x60]
1006b539c:     	mov	w22, #0x2a              ; =42
1006b53a0:     	b	0x1006b558c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x143c>
1006b53a4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006b53a8:     	ldr	x2, [x8, #0x190]
1006b53ac:     	sub	x1, x29, #0xa0
1006b53b0:     	mov	x0, x25
1006b53b4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006b53b8:     	ldur	x8, [x29, #-0xa0]
1006b53bc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006b53c0:     	ldr	x9, [x9, #0x388]
1006b53c4:     	cmp	x8, x9
1006b53c8:     	b.eq	0x1006b53e8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1298>
1006b53cc:     	cbz	x8, 0x1006b53e8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1298>
1006b53d0:     	sub	x8, x29, #0xa0
1006b53d4:     	sub	x1, x29, #0xa0
1006b53d8:     	orr	x2, x8, #0x8
1006b53dc:     	add	x3, x8, #0x10
1006b53e0:     	mov	x0, x25
1006b53e4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006b53e8:     	ldur	x1, [x29, #-0x98]
1006b53ec:     	ldr	x0, [x25, #0x140]
1006b53f0:     	bl	0x1006b2cdc <_CHAIN_EXCEPTION>
1006b53f4:     	b	0x1006b5430 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x12e0>
1006b53f8:     	ldr	q0, [x25, #0x60]
1006b53fc:     	stur	q0, [x29, #-0xa0]
1006b5400:     	ldr	x8, [x25, #0x70]
1006b5404:     	stur	x8, [x29, #-0x90]
1006b5408:     	stp	xzr, xzr, [x25, #0x68]
1006b540c:     	stur	xzr, [x25, #0x60]
1006b5410:     	ldr	x8, [x20]
1006b5414:     	subs	x8, x8, #0x1
1006b5418:     	str	x8, [x20]
1006b541c:     	b.ne	0x1006b5430 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x12e0>
1006b5420:     	ldr	x8, [x20, #0x8]
1006b5424:     	ldr	x8, [x8, #0x30]
1006b5428:     	mov	x0, x20
1006b542c:     	blr	x8
1006b5430:     	mov	w22, #0x2c              ; =44
1006b5434:     	b	0x1006b558c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x143c>
1006b5438:     	ldr	q0, [x25, #0x60]
1006b543c:     	stur	q0, [x29, #-0xa0]
1006b5440:     	ldr	x8, [x25, #0x70]
1006b5444:     	stur	x8, [x29, #-0x90]
1006b5448:     	stp	xzr, xzr, [x25, #0x68]
1006b544c:     	stur	xzr, [x25, #0x60]
1006b5450:     	mov	x20, x1
1006b5454:     	mov	w22, #0x2c              ; =44
1006b5458:     	b	0x1006b5198 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1048>
1006b545c:     	ldr	x0, [sp, #0x58]
1006b5460:     	bl	0x1024958e0 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases.cold.4>
1006b5464:     	b	0x1006b5604 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x14b4>
1006b5468:     	add	x0, x25, #0x60
1006b546c:     	sub	x1, x29, #0xa0
1006b5470:     	sub	x3, x29, #0x80
1006b5474:     	mov	x2, x25
1006b5478:     	bl	0x10249586c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases.cold.3>
1006b547c:     	b	0x1006b5494 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1344>
1006b5480:     	add	x0, x25, #0x60
1006b5484:     	sub	x1, x29, #0xa0
1006b5488:     	sub	x3, x29, #0x80
1006b548c:     	mov	x2, x25
1006b5490:     	bl	0x1024957f4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases.cold.2>
1006b5494:     	ldur	x8, [x29, #-0x80]
1006b5498:     	str	x8, [sp, #0x60]
1006b549c:     	ldur	q0, [x29, #-0xa0]
1006b54a0:     	stur	q0, [x29, #-0x80]
1006b54a4:     	ldur	x8, [x29, #-0x90]
1006b54a8:     	stur	x8, [x29, #-0x70]
1006b54ac:     	stp	xzr, xzr, [x29, #-0x98]
1006b54b0:     	stur	xzr, [x29, #-0xa0]
1006b54b4:     	ldr	x8, [x22]
1006b54b8:     	subs	x8, x8, #0x1
1006b54bc:     	str	x8, [x22]
1006b54c0:     	ldr	x0, [sp, #0x58]
1006b54c4:     	b.ne	0x1006b54dc <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x138c>
1006b54c8:     	ldr	x8, [x22, #0x8]
1006b54cc:     	ldr	x8, [x8, #0x30]
1006b54d0:     	mov	x0, x22
1006b54d4:     	blr	x8
1006b54d8:     	ldr	x0, [sp, #0x58]
1006b54dc:     	ldur	q0, [x29, #-0x80]
1006b54e0:     	stur	q0, [x29, #-0xc0]
1006b54e4:     	ldur	x8, [x29, #-0x70]
1006b54e8:     	stur	x8, [x29, #-0xb0]
1006b54ec:     	stp	xzr, xzr, [x29, #-0x98]
1006b54f0:     	stur	xzr, [x29, #-0xa0]
1006b54f4:     	ldr	x9, [sp, #0x68]
1006b54f8:     	cbz	x9, 0x1006b5520 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x13d0>
1006b54fc:     	ldr	x8, [x9]
1006b5500:     	subs	x8, x8, #0x1
1006b5504:     	str	x8, [x9]
1006b5508:     	b.ne	0x1006b5520 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x13d0>
1006b550c:     	ldr	x8, [x9, #0x8]
1006b5510:     	ldr	x8, [x8, #0x30]
1006b5514:     	mov	x0, x9
1006b5518:     	blr	x8
1006b551c:     	ldr	x0, [sp, #0x58]
1006b5520:     	ldr	x9, [sp, #0x60]
1006b5524:     	cbz	x9, 0x1006b554c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x13fc>
1006b5528:     	ldr	x8, [x9]
1006b552c:     	subs	x8, x8, #0x1
1006b5530:     	str	x8, [x9]
1006b5534:     	b.ne	0x1006b554c <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x13fc>
1006b5538:     	ldr	x8, [x9, #0x8]
1006b553c:     	ldr	x8, [x8, #0x30]
1006b5540:     	mov	x0, x9
1006b5544:     	blr	x8
1006b5548:     	ldr	x0, [sp, #0x58]
1006b554c:     	ldur	q0, [x29, #-0xc0]
1006b5550:     	stur	q0, [x29, #-0xa0]
1006b5554:     	ldur	x8, [x29, #-0xb0]
1006b5558:     	stur	x8, [x29, #-0x90]
1006b555c:     	mov	w22, #0x26              ; =38
1006b5560:     	b	0x1006b5594 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1444>
1006b5564:     	str	xzr, [x25, #0x90]
1006b5568:     	mov	x0, x25
1006b556c:     	bl	0x1006b40a0 <_SET_CURRENT_EXCEPTION_TYPE0>
1006b5570:     	ldr	x8, [x25, #0x60]
1006b5574:     	stur	x8, [x29, #-0xa0]
1006b5578:     	ldur	q0, [x25, #0x68]
1006b557c:     	stur	q0, [x29, #-0x98]
1006b5580:     	stp	xzr, xzr, [x25, #0x60]
1006b5584:     	stur	xzr, [x25, #0x70]
1006b5588:     	mov	w22, #0x26              ; =38
1006b558c:     	ldp	x20, x21, [sp, #0x60]
1006b5590:     	ldr	x0, [sp, #0x58]
1006b5594:     	ldur	q0, [x29, #-0xa0]
1006b5598:     	str	q0, [sp, #0xb0]
1006b559c:     	ldur	x8, [x29, #-0x90]
1006b55a0:     	str	x8, [sp, #0xc0]
1006b55a4:     	stp	xzr, xzr, [x29, #-0x98]
1006b55a8:     	stur	xzr, [x29, #-0xa0]
1006b55ac:     	ldr	x8, [x0]
1006b55b0:     	subs	x8, x8, #0x1
1006b55b4:     	str	x8, [x0]
1006b55b8:     	b.ne	0x1006b55c8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1478>
1006b55bc:     	ldr	x8, [x0, #0x8]
1006b55c0:     	ldr	x8, [x8, #0x30]
1006b55c4:     	blr	x8
1006b55c8:     	ldr	x0, [sp, #0x50]
1006b55cc:     	ldr	x8, [x0]
1006b55d0:     	subs	x8, x8, #0x1
1006b55d4:     	str	x8, [x0]
1006b55d8:     	b.ne	0x1006b55e8 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x1498>
1006b55dc:     	ldr	x8, [x0, #0x8]
1006b55e0:     	ldr	x8, [x8, #0x30]
1006b55e4:     	blr	x8
1006b55e8:     	ldr	q0, [sp, #0xb0]
1006b55ec:     	stur	q0, [x29, #-0xa0]
1006b55f0:     	ldr	x23, [sp, #0xc0]
1006b55f4:     	stur	x23, [x29, #-0x90]
1006b55f8:     	b	0x1006b4460 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x310>
1006b55fc:     	mov	x0, x22
1006b5600:     	bl	0x1024957a4 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases.cold.1>
1006b5604:     	ldr	q0, [x25, #0x60]
1006b5608:     	stur	q0, [x29, #-0xa0]
1006b560c:     	ldr	x8, [x25, #0x70]
1006b5610:     	stur	x8, [x29, #-0x90]
1006b5614:     	stp	xzr, xzr, [x25, #0x68]
1006b5618:     	stur	xzr, [x25, #0x60]
1006b561c:     	stur	x8, [x29, #-0xb0]
1006b5620:     	ldur	q0, [x29, #-0xa0]
1006b5624:     	stur	q0, [x29, #-0xc0]
1006b5628:     	b	0x1006b5548 <_impl_backend$services$canvas_collaboration$edit_leases$$$function__2_renew_edit_leases+0x13f8>
1006b562c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

