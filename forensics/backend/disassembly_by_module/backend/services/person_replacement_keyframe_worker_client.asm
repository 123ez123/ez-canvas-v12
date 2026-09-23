; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.person_replacement_keyframe_worker_client
; NOT original source code.

0000000100d1d03c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select>:
100d1d03c:     	sub	sp, sp, #0x150
100d1d040:     	stp	x28, x27, [sp, #0xf0]
100d1d044:     	stp	x26, x25, [sp, #0x100]
100d1d048:     	stp	x24, x23, [sp, #0x110]
100d1d04c:     	stp	x22, x21, [sp, #0x120]
100d1d050:     	stp	x20, x19, [sp, #0x130]
100d1d054:     	stp	x29, x30, [sp, #0x140]
100d1d058:     	add	x29, sp, #0x140
100d1d05c:     	mov	x25, x0
100d1d060:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100d1d064:     	ldr	x8, [x8, #0x10]
100d1d068:     	ldr	x8, [x8]
100d1d06c:     	stur	x8, [x29, #-0x60]
100d1d070:     	ldp	x9, x28, [x2]
100d1d074:     	ldp	x27, x8, [x2, #0x10]
100d1d078:     	stp	x8, xzr, [sp, #0x78]
100d1d07c:     	ldp	x22, x26, [x2, #0x20]
100d1d080:     	ldp	x24, x23, [x2, #0x30]
100d1d084:     	ldp	x20, x19, [x2, #0x40]
100d1d088:     	stp	xzr, xzr, [sp, #0x88]
100d1d08c:     	adrp	x8, 0x10261d000 <__MergedGlobals.112+0x118>
100d1d090:     	ldr	x21, [x8, #0x650]
100d1d094:     	stp	x9, x22, [sp, #0x68]
100d1d098:     	cbz	x21, 0x100d1d0d8 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x9c>
100d1d09c:     	ldr	x8, [x21]
100d1d0a0:     	cmp	x8, #0x2
100d1d0a4:     	b.lt	0x100d1d0b4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x78>
100d1d0a8:     	sub	x8, x8, #0x1
100d1d0ac:     	str	x8, [x21]
100d1d0b0:     	b	0x100d1d0d8 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x9c>
100d1d0b4:     	ldr	x9, [x21, #0x10]
100d1d0b8:     	cbz	x9, 0x100d1d100 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xc4>
100d1d0bc:     	subs	x8, x8, #0x1
100d1d0c0:     	str	x8, [x21]
100d1d0c4:     	b.ne	0x100d1d0d8 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x9c>
100d1d0c8:     	ldr	x8, [x21, #0x8]
100d1d0cc:     	ldr	x8, [x8, #0x30]
100d1d0d0:     	mov	x0, x21
100d1d0d4:     	blr	x8
100d1d0d8:     	adrp	x22, 0x10261d000 <__MergedGlobals.112+0x118>
100d1d0dc:     	add	x22, x22, #0x648
100d1d0e0:     	ldr	x1, [x22]
100d1d0e4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100d1d0e8:     	ldr	x2, [x8, #0xd30]
100d1d0ec:     	mov	x0, x25
100d1d0f0:     	mov	w3, #0x50               ; =80
100d1d0f4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100d1d0f8:     	mov	x21, x0
100d1d0fc:     	str	x0, [x22, #0x8]
100d1d100:     	stp	x24, x23, [sp, #0x50]
100d1d104:     	ldr	x9, [x25, #0x38]
100d1d108:     	add	x10, x21, #0x58
100d1d10c:     	ldr	x8, [x9, #0x8]
100d1d110:     	str	x8, [x21, #0x88]
100d1d114:     	str	x10, [x9, #0x8]
100d1d118:     	cbz	x8, 0x100d1d164 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x128>
100d1d11c:     	ldrb	w9, [x8, #0x45]
100d1d120:     	cmp	w9, #0x1
100d1d124:     	b.eq	0x100d1d144 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x108>
100d1d128:     	ldr	x9, [x8, #0x38]
100d1d12c:     	ldr	x10, [x8, #0x20]
100d1d130:     	ldrsw	x11, [x10, #0xa8]
100d1d134:     	add	x10, x10, x11, lsl #1
100d1d138:     	add	x10, x10, #0xb8
100d1d13c:     	cmp	x9, x10
100d1d140:     	b.lo	0x100d1d164 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x128>
100d1d144:     	ldr	x9, [x21, #0x80]
100d1d148:     	cbz	x9, 0x100d1d164 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x128>
100d1d14c:     	ldr	x8, [x8, #0x28]
100d1d150:     	str	x8, [x9, #0x10]
100d1d154:     	cbz	x8, 0x100d1d164 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x128>
100d1d158:     	ldr	x9, [x8]
100d1d15c:     	add	x9, x9, #0x1
100d1d160:     	str	x9, [x8]
100d1d164:     	str	wzr, [x21, #0x40]
100d1d168:     	ldr	x8, [x21]
100d1d16c:     	add	x8, x8, #0x1
100d1d170:     	str	x8, [x21]
100d1d174:     	adrp	x24, 0x1025d1000 <_global_constants+0x88>
100d1d178:     	ldr	x0, [x24, #0xd38]
100d1d17c:     	ldr	x23, [x0, #0x20]
100d1d180:     	ldrb	w8, [x23, #0xa]
100d1d184:     	str	x26, [sp, #0x60]
100d1d188:     	cbz	w8, 0x100d1dae8 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xaac>
100d1d18c:     	ldr	w8, [x23, #0xc]
100d1d190:     	cbz	w8, 0x100d1d1b4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x178>
100d1d194:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100d1d198:     	ldr	w10, [x9, #0xfd8]
100d1d19c:     	cmp	w8, w10
100d1d1a0:     	b.ne	0x100d1d1d8 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x19c>
100d1d1a4:     	adrp	x8, 0x10261d000 <__MergedGlobals.112+0x118>
100d1d1a8:     	ldr	x0, [x8, #0x658]
100d1d1ac:     	tbz	x0, #0x3f, 0x100d1d1fc <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x1c0>
100d1d1b0:     	b	0x100d1db28 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xaec>
100d1d1b4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100d1d1b8:     	ldr	w8, [x9, #0xfdc]
100d1d1bc:     	add	w10, w8, #0x1
100d1d1c0:     	str	w10, [x9, #0xfdc]
100d1d1c4:     	str	w8, [x23, #0xc]
100d1d1c8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100d1d1cc:     	ldr	w10, [x9, #0xfd8]
100d1d1d0:     	cmp	w8, w10
100d1d1d4:     	b.eq	0x100d1d1a4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x168>
100d1d1d8:     	str	w8, [x9, #0xfd8]
100d1d1dc:     	adrp	x22, 0x10261d000 <__MergedGlobals.112+0x118>
100d1d1e0:     	add	x22, x22, #0x658
100d1d1e4:     	ldr	x1, [x22, #0x18]
100d1d1e8:     	ldr	x2, [x1, #0x18]
100d1d1ec:     	mov	x0, x23
100d1d1f0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100d1d1f4:     	str	x0, [x22]
100d1d1f8:     	tbnz	x0, #0x3f, 0x100d1db28 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xaec>
100d1d1fc:     	ldrb	w8, [x23, #0x9]
100d1d200:     	mov	w9, #0x1                ; =1
100d1d204:     	lsl	x8, x9, x8
100d1d208:     	add	x8, x23, x8
100d1d20c:     	add	x26, x8, #0x20
100d1d210:     	add	x8, x26, x0, lsl #4
100d1d214:     	ldr	x22, [x8, #0x8]
100d1d218:     	cbz	x22, 0x100d1dafc <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xac0>
100d1d21c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100d1d220:     	ldr	x8, [x8, #0x3a0]
100d1d224:     	cmp	x20, x8
100d1d228:     	ldr	x26, [sp, #0x60]
100d1d22c:     	b.eq	0x100d1d2c0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x284>
100d1d230:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100d1d234:     	ldr	x8, [x8, #0x380]
100d1d238:     	cmp	x20, x8
100d1d23c:     	b.eq	0x100d1d3ac <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x370>
100d1d240:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100d1d244:     	ldr	x8, [x8, #0x388]
100d1d248:     	cmp	x20, x8
100d1d24c:     	b.eq	0x100d1d3ac <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x370>
100d1d250:     	ldr	x8, [x20, #0x8]
100d1d254:     	ldr	x9, [x8, #0x60]
100d1d258:     	cbz	x9, 0x100d1d27c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x240>
100d1d25c:     	ldr	x9, [x9, #0x48]
100d1d260:     	cbz	x9, 0x100d1d27c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x240>
100d1d264:     	mov	x0, x20
100d1d268:     	blr	x9
100d1d26c:     	sxtw	x0, w0
100d1d270:     	cmp	x0, #0x0
100d1d274:     	b.gt	0x100d1d2c0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x284>
100d1d278:     	b	0x100d1d390 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x354>
100d1d27c:     	ldr	x9, [x8, #0x70]
100d1d280:     	cbz	x9, 0x100d1d2a0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x264>
100d1d284:     	ldr	x9, [x9]
100d1d288:     	cbz	x9, 0x100d1d2a0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x264>
100d1d28c:     	mov	x0, x20
100d1d290:     	blr	x9
100d1d294:     	cmp	x0, #0x0
100d1d298:     	b.gt	0x100d1d2c0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x284>
100d1d29c:     	b	0x100d1d390 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x354>
100d1d2a0:     	ldr	x8, [x8, #0x68]
100d1d2a4:     	cbz	x8, 0x100d1d2c0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x284>
100d1d2a8:     	ldr	x8, [x8]
100d1d2ac:     	cbz	x8, 0x100d1d2c0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x284>
100d1d2b0:     	mov	x0, x20
100d1d2b4:     	blr	x8
100d1d2b8:     	cmp	x0, #0x0
100d1d2bc:     	b.le	0x100d1d390 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x354>
100d1d2c0:     	ldr	x0, [x24, #0xd38]
100d1d2c4:     	ldr	x23, [x0, #0x20]
100d1d2c8:     	ldrb	w8, [x23, #0xa]
100d1d2cc:     	cbz	w8, 0x100d1db54 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xb18>
100d1d2d0:     	ldr	w8, [x23, #0xc]
100d1d2d4:     	cbz	w8, 0x100d1d2f8 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x2bc>
100d1d2d8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100d1d2dc:     	ldr	w10, [x9, #0xfe0]
100d1d2e0:     	cmp	w8, w10
100d1d2e4:     	b.ne	0x100d1d31c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x2e0>
100d1d2e8:     	adrp	x8, 0x10261d000 <__MergedGlobals.112+0x118>
100d1d2ec:     	ldr	x0, [x8, #0x660]
100d1d2f0:     	tbz	x0, #0x3f, 0x100d1d340 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x304>
100d1d2f4:     	b	0x100d1db64 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xb28>
100d1d2f8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100d1d2fc:     	ldr	w8, [x9, #0xfdc]
100d1d300:     	add	w10, w8, #0x1
100d1d304:     	str	w10, [x9, #0xfdc]
100d1d308:     	str	w8, [x23, #0xc]
100d1d30c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100d1d310:     	ldr	w10, [x9, #0xfe0]
100d1d314:     	cmp	w8, w10
100d1d318:     	b.eq	0x100d1d2e8 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x2ac>
100d1d31c:     	str	w8, [x9, #0xfe0]
100d1d320:     	adrp	x24, 0x10261d000 <__MergedGlobals.112+0x118>
100d1d324:     	add	x24, x24, #0x660
100d1d328:     	ldr	x1, [x24, #0x18]
100d1d32c:     	ldr	x2, [x1, #0x18]
100d1d330:     	mov	x0, x23
100d1d334:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100d1d338:     	str	x0, [x24]
100d1d33c:     	tbnz	x0, #0x3f, 0x100d1db64 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xb28>
100d1d340:     	ldrb	w8, [x23, #0x9]
100d1d344:     	mov	w9, #0x1                ; =1
100d1d348:     	lsl	x8, x9, x8
100d1d34c:     	add	x8, x23, x8
100d1d350:     	add	x24, x8, #0x20
100d1d354:     	add	x8, x24, x0, lsl #4
100d1d358:     	ldr	x0, [x8, #0x8]
100d1d35c:     	cbnz	x0, 0x100d1d448 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x40c>
100d1d360:     	adrp	x26, 0x10261d000 <__MergedGlobals.112+0x118>
100d1d364:     	add	x26, x26, #0x660
100d1d368:     	ldr	x1, [x26, #0x18]
100d1d36c:     	ldr	x2, [x1, #0x18]
100d1d370:     	mov	x0, x23
100d1d374:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100d1d378:     	str	x0, [x26]
100d1d37c:     	ldr	x26, [sp, #0x60]
100d1d380:     	tbnz	x0, #0x3f, 0x100d1db64 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xb28>
100d1d384:     	add	x8, x24, x0, lsl #4
100d1d388:     	ldr	x0, [x8, #0x8]
100d1d38c:     	b	0x100d1db60 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xb24>
100d1d390:     	cbz	x0, 0x100d1d3ac <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x370>
100d1d394:     	mov	x8, x25
100d1d398:     	ldr	q0, [x8, #0x60]!
100d1d39c:     	str	q0, [sp, #0x80]
100d1d3a0:     	mov	w1, #0x20               ; =32
100d1d3a4:     	ldp	x24, x23, [sp, #0x50]
100d1d3a8:     	b	0x100d1d584 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x548>
100d1d3ac:     	ldr	x0, [x24, #0xd38]
100d1d3b0:     	ldr	x23, [x0, #0x20]
100d1d3b4:     	ldrb	w8, [x23, #0xa]
100d1d3b8:     	cbz	w8, 0x100d1db80 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xb44>
100d1d3bc:     	ldr	w8, [x23, #0xc]
100d1d3c0:     	cbz	w8, 0x100d1d3e0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x3a4>
100d1d3c4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100d1d3c8:     	ldr	w10, [x9, #0xfe4]
100d1d3cc:     	cmp	w8, w10
100d1d3d0:     	b.ne	0x100d1d404 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x3c8>
100d1d3d4:     	adrp	x8, 0x10261d000 <__MergedGlobals.112+0x118>
100d1d3d8:     	ldr	x0, [x8, #0x668]
100d1d3dc:     	b	0x100d1d424 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x3e8>
100d1d3e0:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100d1d3e4:     	ldr	w8, [x9, #0xfdc]
100d1d3e8:     	add	w10, w8, #0x1
100d1d3ec:     	str	w10, [x9, #0xfdc]
100d1d3f0:     	str	w8, [x23, #0xc]
100d1d3f4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100d1d3f8:     	ldr	w10, [x9, #0xfe4]
100d1d3fc:     	cmp	w8, w10
100d1d400:     	b.eq	0x100d1d3d4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x398>
100d1d404:     	str	w8, [x9, #0xfe4]
100d1d408:     	adrp	x24, 0x10261d000 <__MergedGlobals.112+0x118>
100d1d40c:     	add	x24, x24, #0x668
100d1d410:     	ldr	x1, [x24, #0x18]
100d1d414:     	ldr	x2, [x1, #0x18]
100d1d418:     	mov	x0, x23
100d1d41c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100d1d420:     	str	x0, [x24]
100d1d424:     	tbnz	x0, #0x3f, 0x100d1dbc0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xb84>
100d1d428:     	ldrb	w8, [x23, #0x9]
100d1d42c:     	mov	w9, #0x1                ; =1
100d1d430:     	lsl	x8, x9, x8
100d1d434:     	add	x8, x23, x8
100d1d438:     	add	x24, x8, #0x20
100d1d43c:     	add	x8, x24, x0, lsl #4
100d1d440:     	ldr	x0, [x8, #0x8]
100d1d444:     	cbz	x0, 0x100d1db90 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xb54>
100d1d448:     	mov	w8, #0x16               ; =22
100d1d44c:     	str	w8, [x21, #0x28]
100d1d450:     	stp	x28, x27, [sp, #0x98]
100d1d454:     	ldp	x8, x9, [sp, #0x70]
100d1d458:     	stp	x9, x8, [sp, #0xa8]
100d1d45c:     	ldp	x24, x23, [sp, #0x50]
100d1d460:     	stp	x26, x24, [sp, #0xb8]
100d1d464:     	stp	x23, x0, [sp, #0xc8]
100d1d468:     	str	x19, [sp, #0xd8]
100d1d46c:     	adrp	x8, 0x10261d000 <__MergedGlobals.112+0x118>
100d1d470:     	ldr	x3, [x8, #0x688]
100d1d474:     	add	x2, sp, #0x98
100d1d478:     	mov	x0, x25
100d1d47c:     	mov	x1, x22
100d1d480:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100d1d484:     	cbz	x0, 0x100d1d574 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x538>
100d1d488:     	mov	x22, x0
100d1d48c:     	ldr	x8, [x25, #0x38]
100d1d490:     	ldr	x9, [x8, #0x8]
100d1d494:     	ldp	x21, x9, [x9, #0x28]
100d1d498:     	str	x9, [x8, #0x8]
100d1d49c:     	mov	w8, #-0x1               ; =-1
100d1d4a0:     	str	w8, [x21, #0x40]
100d1d4a4:     	ldr	x0, [x21, #0x10]
100d1d4a8:     	cbz	x0, 0x100d1d4c0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x484>
100d1d4ac:     	str	xzr, [x21, #0x10]
100d1d4b0:     	ldr	x8, [x0]
100d1d4b4:     	subs	x8, x8, #0x1
100d1d4b8:     	str	x8, [x0]
100d1d4bc:     	b.eq	0x100d1d7c0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x784>
100d1d4c0:     	ldr	x8, [x21]
100d1d4c4:     	subs	x8, x8, #0x1
100d1d4c8:     	str	x8, [x21]
100d1d4cc:     	b.eq	0x100d1d7dc <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x7a0>
100d1d4d0:     	str	xzr, [x21, #0x88]
100d1d4d4:     	ldr	x0, [sp, #0x68]
100d1d4d8:     	ldr	x8, [x0]
100d1d4dc:     	subs	x8, x8, #0x1
100d1d4e0:     	str	x8, [x0]
100d1d4e4:     	b.eq	0x100d1d804 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x7c8>
100d1d4e8:     	ldr	x8, [x28]
100d1d4ec:     	subs	x8, x8, #0x1
100d1d4f0:     	str	x8, [x28]
100d1d4f4:     	ldr	x21, [sp, #0x78]
100d1d4f8:     	b.eq	0x100d1d824 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x7e8>
100d1d4fc:     	ldr	x8, [x27]
100d1d500:     	subs	x8, x8, #0x1
100d1d504:     	str	x8, [x27]
100d1d508:     	b.eq	0x100d1d844 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x808>
100d1d50c:     	ldr	x8, [x21]
100d1d510:     	subs	x8, x8, #0x1
100d1d514:     	str	x8, [x21]
100d1d518:     	b.eq	0x100d1d864 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x828>
100d1d51c:     	ldr	x0, [sp, #0x70]
100d1d520:     	ldr	x8, [x0]
100d1d524:     	subs	x8, x8, #0x1
100d1d528:     	str	x8, [x0]
100d1d52c:     	b.eq	0x100d1d888 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x84c>
100d1d530:     	ldr	x8, [x26]
100d1d534:     	subs	x8, x8, #0x1
100d1d538:     	str	x8, [x26]
100d1d53c:     	b.eq	0x100d1d8a4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x868>
100d1d540:     	ldr	x8, [x24]
100d1d544:     	subs	x8, x8, #0x1
100d1d548:     	str	x8, [x24]
100d1d54c:     	b.eq	0x100d1d8c4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x888>
100d1d550:     	ldr	x8, [x23]
100d1d554:     	subs	x8, x8, #0x1
100d1d558:     	str	x8, [x23]
100d1d55c:     	b.eq	0x100d1d8e4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x8a8>
100d1d560:     	ldr	x8, [x20]
100d1d564:     	subs	x8, x8, #0x1
100d1d568:     	str	x8, [x20]
100d1d56c:     	b.ne	0x100d1d914 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x8d8>
100d1d570:     	b	0x100d1d904 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x8c8>
100d1d574:     	mov	x8, x25
100d1d578:     	ldr	q0, [x8, #0x60]!
100d1d57c:     	str	q0, [sp, #0x80]
100d1d580:     	mov	w1, #0x16               ; =22
100d1d584:     	ldr	x9, [x25, #0x70]
100d1d588:     	str	x9, [sp, #0x90]
100d1d58c:     	stp	xzr, xzr, [x8]
100d1d590:     	str	xzr, [x8, #0x10]
100d1d594:     	ldr	x22, [sp, #0x90]
100d1d598:     	cbz	x22, 0x100d1d5cc <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x590>
100d1d59c:     	ldr	x8, [x22, #0x18]
100d1d5a0:     	cmp	x8, x21
100d1d5a4:     	b.eq	0x100d1d608 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x5cc>
100d1d5a8:     	mov	x0, x21
100d1d5ac:     	bl	0x102443930 <_MAKE_TRACEBACK>
100d1d5b0:     	str	x22, [x0, #0x10]
100d1d5b4:     	ldr	x8, [x22]
100d1d5b8:     	add	x8, x8, #0x1
100d1d5bc:     	str	x8, [x22]
100d1d5c0:     	ldr	x8, [sp, #0x90]
100d1d5c4:     	cbnz	x8, 0x100d1d5dc <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x5a0>
100d1d5c8:     	b	0x100d1d604 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x5c8>
100d1d5cc:     	mov	x0, x21
100d1d5d0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100d1d5d4:     	ldr	x8, [sp, #0x90]
100d1d5d8:     	cbz	x8, 0x100d1d604 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x5c8>
100d1d5dc:     	ldr	x9, [x8]
100d1d5e0:     	subs	x9, x9, #0x1
100d1d5e4:     	str	x9, [x8]
100d1d5e8:     	b.ne	0x100d1d604 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x5c8>
100d1d5ec:     	ldr	x9, [x8, #0x8]
100d1d5f0:     	ldr	x9, [x9, #0x30]
100d1d5f4:     	mov	x22, x0
100d1d5f8:     	mov	x0, x8
100d1d5fc:     	blr	x9
100d1d600:     	mov	x0, x22
100d1d604:     	str	x0, [sp, #0x90]
100d1d608:     	stp	x20, x19, [sp, #0x40]
100d1d60c:     	stp	x24, x23, [sp, #0x30]
100d1d610:     	ldp	x22, x8, [sp, #0x70]
100d1d614:     	stp	x22, x26, [sp, #0x20]
100d1d618:     	stp	x27, x8, [sp, #0x10]
100d1d61c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100d1d620:     	add	x1, x1, #0xcc9
100d1d624:     	ldr	x8, [sp, #0x68]
100d1d628:     	stp	x8, x28, [sp]
100d1d62c:     	mov	x0, x21
100d1d630:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100d1d634:     	adrp	x9, 0x10261d000 <__MergedGlobals.112+0x118>
100d1d638:     	ldr	x0, [x9, #0x650]
100d1d63c:     	cmp	x21, x0
100d1d640:     	b.ne	0x100d1d668 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x62c>
100d1d644:     	ldr	x8, [x0]
100d1d648:     	subs	x8, x8, #0x1
100d1d64c:     	str	x8, [x0]
100d1d650:     	b.ne	0x100d1d664 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x628>
100d1d654:     	ldr	x8, [x0, #0x8]
100d1d658:     	ldr	x8, [x8, #0x30]
100d1d65c:     	blr	x8
100d1d660:     	adrp	x9, 0x10261d000 <__MergedGlobals.112+0x118>
100d1d664:     	str	xzr, [x9, #0x650]
100d1d668:     	ldr	x8, [x25, #0x38]
100d1d66c:     	ldr	x9, [x8, #0x8]
100d1d670:     	ldp	x21, x9, [x9, #0x28]
100d1d674:     	str	x9, [x8, #0x8]
100d1d678:     	mov	w8, #-0x1               ; =-1
100d1d67c:     	str	w8, [x21, #0x40]
100d1d680:     	ldr	x0, [x21, #0x10]
100d1d684:     	cbz	x0, 0x100d1d69c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x660>
100d1d688:     	str	xzr, [x21, #0x10]
100d1d68c:     	ldr	x8, [x0]
100d1d690:     	subs	x8, x8, #0x1
100d1d694:     	str	x8, [x0]
100d1d698:     	b.eq	0x100d1d970 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x934>
100d1d69c:     	ldr	x8, [x21]
100d1d6a0:     	subs	x8, x8, #0x1
100d1d6a4:     	str	x8, [x21]
100d1d6a8:     	b.eq	0x100d1d98c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x950>
100d1d6ac:     	str	xzr, [x21, #0x88]
100d1d6b0:     	ldr	x0, [sp, #0x68]
100d1d6b4:     	ldr	x8, [x0]
100d1d6b8:     	subs	x8, x8, #0x1
100d1d6bc:     	str	x8, [x0]
100d1d6c0:     	b.eq	0x100d1d9b4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x978>
100d1d6c4:     	ldr	x8, [x28]
100d1d6c8:     	subs	x8, x8, #0x1
100d1d6cc:     	str	x8, [x28]
100d1d6d0:     	ldr	x21, [sp, #0x78]
100d1d6d4:     	b.eq	0x100d1d9d4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x998>
100d1d6d8:     	ldr	x8, [x27]
100d1d6dc:     	subs	x8, x8, #0x1
100d1d6e0:     	str	x8, [x27]
100d1d6e4:     	b.eq	0x100d1d9f4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x9b8>
100d1d6e8:     	ldr	x8, [x21]
100d1d6ec:     	subs	x8, x8, #0x1
100d1d6f0:     	str	x8, [x21]
100d1d6f4:     	b.eq	0x100d1da14 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x9d8>
100d1d6f8:     	ldr	x8, [x22]
100d1d6fc:     	subs	x8, x8, #0x1
100d1d700:     	str	x8, [x22]
100d1d704:     	b.eq	0x100d1da34 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x9f8>
100d1d708:     	ldr	x8, [x26]
100d1d70c:     	subs	x8, x8, #0x1
100d1d710:     	str	x8, [x26]
100d1d714:     	b.eq	0x100d1da54 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xa18>
100d1d718:     	ldr	x8, [x24]
100d1d71c:     	subs	x8, x8, #0x1
100d1d720:     	str	x8, [x24]
100d1d724:     	b.eq	0x100d1da74 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xa38>
100d1d728:     	ldr	x8, [x23]
100d1d72c:     	subs	x8, x8, #0x1
100d1d730:     	str	x8, [x23]
100d1d734:     	b.eq	0x100d1da94 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xa58>
100d1d738:     	ldr	x8, [x20]
100d1d73c:     	subs	x8, x8, #0x1
100d1d740:     	str	x8, [x20]
100d1d744:     	b.eq	0x100d1dab4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xa78>
100d1d748:     	ldr	x8, [x19]
100d1d74c:     	subs	x8, x8, #0x1
100d1d750:     	str	x8, [x19]
100d1d754:     	b.eq	0x100d1dad4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xa98>
100d1d758:     	ldr	x8, [sp, #0x90]
100d1d75c:     	ldp	x0, x20, [x25, #0x60]
100d1d760:     	ldr	x19, [x25, #0x70]
100d1d764:     	ldr	q0, [sp, #0x80]
100d1d768:     	str	q0, [x25, #0x60]
100d1d76c:     	str	x8, [x25, #0x70]
100d1d770:     	cbz	x0, 0x100d1d790 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x754>
100d1d774:     	ldr	x8, [x0]
100d1d778:     	subs	x8, x8, #0x1
100d1d77c:     	str	x8, [x0]
100d1d780:     	b.ne	0x100d1d790 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x754>
100d1d784:     	ldr	x8, [x0, #0x8]
100d1d788:     	ldr	x8, [x8, #0x30]
100d1d78c:     	blr	x8
100d1d790:     	cbz	x20, 0x100d1d7b4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x778>
100d1d794:     	ldr	x8, [x20]
100d1d798:     	subs	x8, x8, #0x1
100d1d79c:     	str	x8, [x20]
100d1d7a0:     	b.ne	0x100d1d7b4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x778>
100d1d7a4:     	ldr	x8, [x20, #0x8]
100d1d7a8:     	ldr	x8, [x8, #0x30]
100d1d7ac:     	mov	x0, x20
100d1d7b0:     	blr	x8
100d1d7b4:     	mov	x22, #0x0               ; =0
100d1d7b8:     	cbnz	x19, 0x100d1d914 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x8d8>
100d1d7bc:     	b	0x100d1d934 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x8f8>
100d1d7c0:     	ldr	x8, [x0, #0x8]
100d1d7c4:     	ldr	x8, [x8, #0x30]
100d1d7c8:     	blr	x8
100d1d7cc:     	ldr	x8, [x21]
100d1d7d0:     	subs	x8, x8, #0x1
100d1d7d4:     	str	x8, [x21]
100d1d7d8:     	b.ne	0x100d1d4d0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x494>
100d1d7dc:     	ldr	x8, [x21, #0x8]
100d1d7e0:     	ldr	x8, [x8, #0x30]
100d1d7e4:     	mov	x0, x21
100d1d7e8:     	blr	x8
100d1d7ec:     	str	xzr, [x21, #0x88]
100d1d7f0:     	ldr	x0, [sp, #0x68]
100d1d7f4:     	ldr	x8, [x0]
100d1d7f8:     	subs	x8, x8, #0x1
100d1d7fc:     	str	x8, [x0]
100d1d800:     	b.ne	0x100d1d4e8 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x4ac>
100d1d804:     	ldr	x8, [x0, #0x8]
100d1d808:     	ldr	x8, [x8, #0x30]
100d1d80c:     	blr	x8
100d1d810:     	ldr	x8, [x28]
100d1d814:     	subs	x8, x8, #0x1
100d1d818:     	str	x8, [x28]
100d1d81c:     	ldr	x21, [sp, #0x78]
100d1d820:     	b.ne	0x100d1d4fc <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x4c0>
100d1d824:     	ldr	x8, [x28, #0x8]
100d1d828:     	ldr	x8, [x8, #0x30]
100d1d82c:     	mov	x0, x28
100d1d830:     	blr	x8
100d1d834:     	ldr	x8, [x27]
100d1d838:     	subs	x8, x8, #0x1
100d1d83c:     	str	x8, [x27]
100d1d840:     	b.ne	0x100d1d50c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x4d0>
100d1d844:     	ldr	x8, [x27, #0x8]
100d1d848:     	ldr	x8, [x8, #0x30]
100d1d84c:     	mov	x0, x27
100d1d850:     	blr	x8
100d1d854:     	ldr	x8, [x21]
100d1d858:     	subs	x8, x8, #0x1
100d1d85c:     	str	x8, [x21]
100d1d860:     	b.ne	0x100d1d51c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x4e0>
100d1d864:     	ldr	x8, [x21, #0x8]
100d1d868:     	ldr	x8, [x8, #0x30]
100d1d86c:     	mov	x0, x21
100d1d870:     	blr	x8
100d1d874:     	ldr	x0, [sp, #0x70]
100d1d878:     	ldr	x8, [x0]
100d1d87c:     	subs	x8, x8, #0x1
100d1d880:     	str	x8, [x0]
100d1d884:     	b.ne	0x100d1d530 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x4f4>
100d1d888:     	ldr	x8, [x0, #0x8]
100d1d88c:     	ldr	x8, [x8, #0x30]
100d1d890:     	blr	x8
100d1d894:     	ldr	x8, [x26]
100d1d898:     	subs	x8, x8, #0x1
100d1d89c:     	str	x8, [x26]
100d1d8a0:     	b.ne	0x100d1d540 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x504>
100d1d8a4:     	ldr	x8, [x26, #0x8]
100d1d8a8:     	ldr	x8, [x8, #0x30]
100d1d8ac:     	mov	x0, x26
100d1d8b0:     	blr	x8
100d1d8b4:     	ldr	x8, [x24]
100d1d8b8:     	subs	x8, x8, #0x1
100d1d8bc:     	str	x8, [x24]
100d1d8c0:     	b.ne	0x100d1d550 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x514>
100d1d8c4:     	ldr	x8, [x24, #0x8]
100d1d8c8:     	ldr	x8, [x8, #0x30]
100d1d8cc:     	mov	x0, x24
100d1d8d0:     	blr	x8
100d1d8d4:     	ldr	x8, [x23]
100d1d8d8:     	subs	x8, x8, #0x1
100d1d8dc:     	str	x8, [x23]
100d1d8e0:     	b.ne	0x100d1d560 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x524>
100d1d8e4:     	ldr	x8, [x23, #0x8]
100d1d8e8:     	ldr	x8, [x8, #0x30]
100d1d8ec:     	mov	x0, x23
100d1d8f0:     	blr	x8
100d1d8f4:     	ldr	x8, [x20]
100d1d8f8:     	subs	x8, x8, #0x1
100d1d8fc:     	str	x8, [x20]
100d1d900:     	b.ne	0x100d1d914 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x8d8>
100d1d904:     	ldr	x8, [x20, #0x8]
100d1d908:     	ldr	x8, [x8, #0x30]
100d1d90c:     	mov	x0, x20
100d1d910:     	blr	x8
100d1d914:     	ldr	x8, [x19]
100d1d918:     	subs	x8, x8, #0x1
100d1d91c:     	str	x8, [x19]
100d1d920:     	b.ne	0x100d1d934 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x8f8>
100d1d924:     	ldr	x8, [x19, #0x8]
100d1d928:     	ldr	x8, [x8, #0x30]
100d1d92c:     	mov	x0, x19
100d1d930:     	blr	x8
100d1d934:     	ldur	x8, [x29, #-0x60]
100d1d938:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100d1d93c:     	ldr	x9, [x9, #0x10]
100d1d940:     	ldr	x9, [x9]
100d1d944:     	cmp	x9, x8
100d1d948:     	b.ne	0x100d1dbe8 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xbac>
100d1d94c:     	mov	x0, x22
100d1d950:     	ldp	x29, x30, [sp, #0x140]
100d1d954:     	ldp	x20, x19, [sp, #0x130]
100d1d958:     	ldp	x22, x21, [sp, #0x120]
100d1d95c:     	ldp	x24, x23, [sp, #0x110]
100d1d960:     	ldp	x26, x25, [sp, #0x100]
100d1d964:     	ldp	x28, x27, [sp, #0xf0]
100d1d968:     	add	sp, sp, #0x150
100d1d96c:     	ret
100d1d970:     	ldr	x8, [x0, #0x8]
100d1d974:     	ldr	x8, [x8, #0x30]
100d1d978:     	blr	x8
100d1d97c:     	ldr	x8, [x21]
100d1d980:     	subs	x8, x8, #0x1
100d1d984:     	str	x8, [x21]
100d1d988:     	b.ne	0x100d1d6ac <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x670>
100d1d98c:     	ldr	x8, [x21, #0x8]
100d1d990:     	ldr	x8, [x8, #0x30]
100d1d994:     	mov	x0, x21
100d1d998:     	blr	x8
100d1d99c:     	str	xzr, [x21, #0x88]
100d1d9a0:     	ldr	x0, [sp, #0x68]
100d1d9a4:     	ldr	x8, [x0]
100d1d9a8:     	subs	x8, x8, #0x1
100d1d9ac:     	str	x8, [x0]
100d1d9b0:     	b.ne	0x100d1d6c4 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x688>
100d1d9b4:     	ldr	x8, [x0, #0x8]
100d1d9b8:     	ldr	x8, [x8, #0x30]
100d1d9bc:     	blr	x8
100d1d9c0:     	ldr	x8, [x28]
100d1d9c4:     	subs	x8, x8, #0x1
100d1d9c8:     	str	x8, [x28]
100d1d9cc:     	ldr	x21, [sp, #0x78]
100d1d9d0:     	b.ne	0x100d1d6d8 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x69c>
100d1d9d4:     	ldr	x8, [x28, #0x8]
100d1d9d8:     	ldr	x8, [x8, #0x30]
100d1d9dc:     	mov	x0, x28
100d1d9e0:     	blr	x8
100d1d9e4:     	ldr	x8, [x27]
100d1d9e8:     	subs	x8, x8, #0x1
100d1d9ec:     	str	x8, [x27]
100d1d9f0:     	b.ne	0x100d1d6e8 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x6ac>
100d1d9f4:     	ldr	x8, [x27, #0x8]
100d1d9f8:     	ldr	x8, [x8, #0x30]
100d1d9fc:     	mov	x0, x27
100d1da00:     	blr	x8
100d1da04:     	ldr	x8, [x21]
100d1da08:     	subs	x8, x8, #0x1
100d1da0c:     	str	x8, [x21]
100d1da10:     	b.ne	0x100d1d6f8 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x6bc>
100d1da14:     	ldr	x8, [x21, #0x8]
100d1da18:     	ldr	x8, [x8, #0x30]
100d1da1c:     	mov	x0, x21
100d1da20:     	blr	x8
100d1da24:     	ldr	x8, [x22]
100d1da28:     	subs	x8, x8, #0x1
100d1da2c:     	str	x8, [x22]
100d1da30:     	b.ne	0x100d1d708 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x6cc>
100d1da34:     	ldr	x8, [x22, #0x8]
100d1da38:     	ldr	x8, [x8, #0x30]
100d1da3c:     	mov	x0, x22
100d1da40:     	blr	x8
100d1da44:     	ldr	x8, [x26]
100d1da48:     	subs	x8, x8, #0x1
100d1da4c:     	str	x8, [x26]
100d1da50:     	b.ne	0x100d1d718 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x6dc>
100d1da54:     	ldr	x8, [x26, #0x8]
100d1da58:     	ldr	x8, [x8, #0x30]
100d1da5c:     	mov	x0, x26
100d1da60:     	blr	x8
100d1da64:     	ldr	x8, [x24]
100d1da68:     	subs	x8, x8, #0x1
100d1da6c:     	str	x8, [x24]
100d1da70:     	b.ne	0x100d1d728 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x6ec>
100d1da74:     	ldr	x8, [x24, #0x8]
100d1da78:     	ldr	x8, [x8, #0x30]
100d1da7c:     	mov	x0, x24
100d1da80:     	blr	x8
100d1da84:     	ldr	x8, [x23]
100d1da88:     	subs	x8, x8, #0x1
100d1da8c:     	str	x8, [x23]
100d1da90:     	b.ne	0x100d1d738 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x6fc>
100d1da94:     	ldr	x8, [x23, #0x8]
100d1da98:     	ldr	x8, [x8, #0x30]
100d1da9c:     	mov	x0, x23
100d1daa0:     	blr	x8
100d1daa4:     	ldr	x8, [x20]
100d1daa8:     	subs	x8, x8, #0x1
100d1daac:     	str	x8, [x20]
100d1dab0:     	b.ne	0x100d1d748 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x70c>
100d1dab4:     	ldr	x8, [x20, #0x8]
100d1dab8:     	ldr	x8, [x8, #0x30]
100d1dabc:     	mov	x0, x20
100d1dac0:     	blr	x8
100d1dac4:     	ldr	x8, [x19]
100d1dac8:     	subs	x8, x8, #0x1
100d1dacc:     	str	x8, [x19]
100d1dad0:     	b.ne	0x100d1d758 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x71c>
100d1dad4:     	ldr	x8, [x19, #0x8]
100d1dad8:     	ldr	x8, [x8, #0x30]
100d1dadc:     	mov	x0, x19
100d1dae0:     	blr	x8
100d1dae4:     	b	0x100d1d758 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x71c>
100d1dae8:     	adrp	x8, 0x10261d000 <__MergedGlobals.112+0x118>
100d1daec:     	ldr	x1, [x8, #0x670]
100d1daf0:     	bl	0x100d1cc88 <_GET_STRING_DICT_VALUE>
100d1daf4:     	mov	x22, x0
100d1daf8:     	b	0x100d1db24 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xae8>
100d1dafc:     	adrp	x22, 0x10261d000 <__MergedGlobals.112+0x118>
100d1db00:     	add	x22, x22, #0x658
100d1db04:     	ldr	x1, [x22, #0x18]
100d1db08:     	ldr	x2, [x1, #0x18]
100d1db0c:     	mov	x0, x23
100d1db10:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100d1db14:     	str	x0, [x22]
100d1db18:     	tbnz	x0, #0x3f, 0x100d1db28 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xaec>
100d1db1c:     	add	x8, x26, x0, lsl #4
100d1db20:     	ldr	x22, [x8, #0x8]
100d1db24:     	cbnz	x22, 0x100d1d21c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x1e0>
100d1db28:     	add	x1, sp, #0x80
100d1db2c:     	add	x2, sp, #0x98
100d1db30:     	mov	x0, x25
100d1db34:     	bl	0x1024bdb9c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.1>
100d1db38:     	tbz	w0, #0x0, 0x100d1db4c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xb10>
100d1db3c:     	mov	w1, #0x16               ; =22
100d1db40:     	ldp	x24, x23, [sp, #0x50]
100d1db44:     	ldr	x26, [sp, #0x60]
100d1db48:     	b	0x100d1d594 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x558>
100d1db4c:     	ldr	x22, [sp, #0x98]
100d1db50:     	b	0x100d1d21c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x1e0>
100d1db54:     	adrp	x8, 0x10261d000 <__MergedGlobals.112+0x118>
100d1db58:     	ldr	x1, [x8, #0x678]
100d1db5c:     	bl	0x100d1cc88 <_GET_STRING_DICT_VALUE>
100d1db60:     	cbnz	x0, 0x100d1d448 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x40c>
100d1db64:     	add	x1, sp, #0x80
100d1db68:     	add	x2, sp, #0x98
100d1db6c:     	mov	x0, x25
100d1db70:     	bl	0x1024bdcdc <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.3>
100d1db74:     	tbz	w0, #0x0, 0x100d1dbe0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xba4>
100d1db78:     	mov	w1, #0x1f               ; =31
100d1db7c:     	b	0x100d1dbd8 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xb9c>
100d1db80:     	adrp	x8, 0x10261d000 <__MergedGlobals.112+0x118>
100d1db84:     	ldr	x1, [x8, #0x680]
100d1db88:     	bl	0x100d1cc88 <_GET_STRING_DICT_VALUE>
100d1db8c:     	b	0x100d1dbbc <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xb80>
100d1db90:     	adrp	x26, 0x10261d000 <__MergedGlobals.112+0x118>
100d1db94:     	add	x26, x26, #0x668
100d1db98:     	ldr	x1, [x26, #0x18]
100d1db9c:     	ldr	x2, [x1, #0x18]
100d1dba0:     	mov	x0, x23
100d1dba4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100d1dba8:     	str	x0, [x26]
100d1dbac:     	ldr	x26, [sp, #0x60]
100d1dbb0:     	tbnz	x0, #0x3f, 0x100d1dbc0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xb84>
100d1dbb4:     	add	x8, x24, x0, lsl #4
100d1dbb8:     	ldr	x0, [x8, #0x8]
100d1dbbc:     	cbnz	x0, 0x100d1d448 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x40c>
100d1dbc0:     	add	x1, sp, #0x80
100d1dbc4:     	add	x2, sp, #0x98
100d1dbc8:     	mov	x0, x25
100d1dbcc:     	bl	0x1024bdc3c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.2>
100d1dbd0:     	tbz	w0, #0x0, 0x100d1dbe0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0xba4>
100d1dbd4:     	mov	w1, #0x21               ; =33
100d1dbd8:     	ldp	x24, x23, [sp, #0x50]
100d1dbdc:     	b	0x100d1d594 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x558>
100d1dbe0:     	ldr	x0, [sp, #0x98]
100d1dbe4:     	b	0x100d1d448 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select+0x40c>
100d1dbe8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001024bdb9c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.1>:
1024bdb9c:     	sub	sp, sp, #0x50
1024bdba0:     	stp	x24, x23, [sp, #0x10]
1024bdba4:     	stp	x22, x21, [sp, #0x20]
1024bdba8:     	stp	x20, x19, [sp, #0x30]
1024bdbac:     	stp	x29, x30, [sp, #0x40]
1024bdbb0:     	add	x29, sp, #0x40
1024bdbb4:     	bl	0x100d1dc3c <_OUTLINED_FUNCTION_5>
1024bdbb8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024bdbbc:     	add	x8, x8, #0x390
1024bdbc0:     	ldr	x22, [x8]
1024bdbc4:     	adrp	x24, 0x10261d000 <__MergedGlobals.112+0x118>
1024bdbc8:     	ldr	x23, [x24, #0x670]
1024bdbcc:     	ldr	x2, [x23, #0x18]
1024bdbd0:     	cmn	x2, #0x1
1024bdbd4:     	b.ne	0x1024bdbec <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.1+0x50>
1024bdbd8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024bdbdc:     	ldr	x8, [x8, #0x2c0]
1024bdbe0:     	ldr	x8, [x8, #0x78]
1024bdbe4:     	bl	0x100d1dc4c <_OUTLINED_FUNCTION_6>
1024bdbe8:     	mov	x2, x0
1024bdbec:     	ldr	x8, [x22, #0x20]
1024bdbf0:     	ldrb	w8, [x8, #0xa]
1024bdbf4:     	cbz	w8, 0x1024bdc30 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.1+0x94>
1024bdbf8:     	bl	0x100d1dc00 <_OUTLINED_FUNCTION_1>
1024bdbfc:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024bdc00:     	ldr	x8, [sp, #0x8]
1024bdc04:     	cbz	x8, 0x1024bdc1c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.1+0x80>
1024bdc08:     	ldr	x8, [x8]
1024bdc0c:     	str	x8, [x21]
1024bdc10:     	cbz	x8, 0x1024bdc1c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.1+0x80>
1024bdc14:     	mov	w0, #0x0                ; =0
1024bdc18:     	b	0x1024bdc28 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.1+0x8c>
1024bdc1c:     	ldr	x2, [x24, #0x670]
1024bdc20:     	bl	0x100d1dc10 <_OUTLINED_FUNCTION_2>
1024bdc24:     	mov	w0, #0x1                ; =1
1024bdc28:     	ldp	x29, x30, [sp, #0x40]
1024bdc2c:     	b	0x100d1dbec <_OUTLINED_FUNCTION_0>
1024bdc30:     	bl	0x100d1dc00 <_OUTLINED_FUNCTION_1>
1024bdc34:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024bdc38:     	b	0x1024bdc00 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.1+0x64>

00000001024bdc3c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.2>:
1024bdc3c:     	sub	sp, sp, #0x50
1024bdc40:     	stp	x24, x23, [sp, #0x10]
1024bdc44:     	stp	x22, x21, [sp, #0x20]
1024bdc48:     	stp	x20, x19, [sp, #0x30]
1024bdc4c:     	stp	x29, x30, [sp, #0x40]
1024bdc50:     	add	x29, sp, #0x40
1024bdc54:     	bl	0x100d1dc3c <_OUTLINED_FUNCTION_5>
1024bdc58:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024bdc5c:     	add	x8, x8, #0x390
1024bdc60:     	ldr	x22, [x8]
1024bdc64:     	adrp	x24, 0x10261d000 <__MergedGlobals.112+0x118>
1024bdc68:     	ldr	x23, [x24, #0x680]
1024bdc6c:     	ldr	x2, [x23, #0x18]
1024bdc70:     	cmn	x2, #0x1
1024bdc74:     	b.ne	0x1024bdc8c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.2+0x50>
1024bdc78:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024bdc7c:     	ldr	x8, [x8, #0x2c0]
1024bdc80:     	ldr	x8, [x8, #0x78]
1024bdc84:     	bl	0x100d1dc4c <_OUTLINED_FUNCTION_6>
1024bdc88:     	mov	x2, x0
1024bdc8c:     	ldr	x8, [x22, #0x20]
1024bdc90:     	ldrb	w8, [x8, #0xa]
1024bdc94:     	cbz	w8, 0x1024bdcd0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.2+0x94>
1024bdc98:     	bl	0x100d1dc00 <_OUTLINED_FUNCTION_1>
1024bdc9c:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024bdca0:     	ldr	x8, [sp, #0x8]
1024bdca4:     	cbz	x8, 0x1024bdcbc <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.2+0x80>
1024bdca8:     	ldr	x8, [x8]
1024bdcac:     	str	x8, [x21]
1024bdcb0:     	cbz	x8, 0x1024bdcbc <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.2+0x80>
1024bdcb4:     	mov	w0, #0x0                ; =0
1024bdcb8:     	b	0x1024bdcc8 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.2+0x8c>
1024bdcbc:     	ldr	x2, [x24, #0x680]
1024bdcc0:     	bl	0x100d1dc10 <_OUTLINED_FUNCTION_2>
1024bdcc4:     	mov	w0, #0x1                ; =1
1024bdcc8:     	ldp	x29, x30, [sp, #0x40]
1024bdccc:     	b	0x100d1dbec <_OUTLINED_FUNCTION_0>
1024bdcd0:     	bl	0x100d1dc00 <_OUTLINED_FUNCTION_1>
1024bdcd4:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024bdcd8:     	b	0x1024bdca0 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.2+0x64>

00000001024bdcdc <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.3>:
1024bdcdc:     	sub	sp, sp, #0x50
1024bdce0:     	stp	x24, x23, [sp, #0x10]
1024bdce4:     	stp	x22, x21, [sp, #0x20]
1024bdce8:     	stp	x20, x19, [sp, #0x30]
1024bdcec:     	stp	x29, x30, [sp, #0x40]
1024bdcf0:     	add	x29, sp, #0x40
1024bdcf4:     	bl	0x100d1dc3c <_OUTLINED_FUNCTION_5>
1024bdcf8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024bdcfc:     	add	x8, x8, #0x390
1024bdd00:     	ldr	x22, [x8]
1024bdd04:     	adrp	x24, 0x10261d000 <__MergedGlobals.112+0x118>
1024bdd08:     	ldr	x23, [x24, #0x678]
1024bdd0c:     	ldr	x2, [x23, #0x18]
1024bdd10:     	cmn	x2, #0x1
1024bdd14:     	b.ne	0x1024bdd2c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.3+0x50>
1024bdd18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024bdd1c:     	ldr	x8, [x8, #0x2c0]
1024bdd20:     	ldr	x8, [x8, #0x78]
1024bdd24:     	bl	0x100d1dc4c <_OUTLINED_FUNCTION_6>
1024bdd28:     	mov	x2, x0
1024bdd2c:     	ldr	x8, [x22, #0x20]
1024bdd30:     	ldrb	w8, [x8, #0xa]
1024bdd34:     	cbz	w8, 0x1024bdd70 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.3+0x94>
1024bdd38:     	bl	0x100d1dc00 <_OUTLINED_FUNCTION_1>
1024bdd3c:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024bdd40:     	ldr	x8, [sp, #0x8]
1024bdd44:     	cbz	x8, 0x1024bdd5c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.3+0x80>
1024bdd48:     	ldr	x8, [x8]
1024bdd4c:     	str	x8, [x21]
1024bdd50:     	cbz	x8, 0x1024bdd5c <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.3+0x80>
1024bdd54:     	mov	w0, #0x0                ; =0
1024bdd58:     	b	0x1024bdd68 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.3+0x8c>
1024bdd5c:     	ldr	x2, [x24, #0x678]
1024bdd60:     	bl	0x100d1dc10 <_OUTLINED_FUNCTION_2>
1024bdd64:     	mov	w0, #0x1                ; =1
1024bdd68:     	ldp	x29, x30, [sp, #0x40]
1024bdd6c:     	b	0x100d1dbec <_OUTLINED_FUNCTION_0>
1024bdd70:     	bl	0x100d1dc00 <_OUTLINED_FUNCTION_1>
1024bdd74:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024bdd78:     	b	0x1024bdd40 <_impl_backend$services$person_replacement_keyframe_worker_client$$$function__1_select.cold.3+0x64>

