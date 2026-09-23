; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.custom_provider_media_contract
; NOT original source code.

00000001009b500c <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds>:
1009b500c:     	sub	sp, sp, #0x80
1009b5010:     	stp	x26, x25, [sp, #0x30]
1009b5014:     	stp	x24, x23, [sp, #0x40]
1009b5018:     	stp	x22, x21, [sp, #0x50]
1009b501c:     	stp	x20, x19, [sp, #0x60]
1009b5020:     	stp	x29, x30, [sp, #0x70]
1009b5024:     	add	x29, sp, #0x70
1009b5028:     	mov	x20, x0
1009b502c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b5030:     	ldr	x8, [x8, #0x10]
1009b5034:     	ldr	x8, [x8]
1009b5038:     	str	x8, [sp, #0x28]
1009b503c:     	ldr	x19, [x2]
1009b5040:     	adrp	x25, 0x10260d000 <_mod_consts+0xd38>
1009b5044:     	ldr	x21, [x25, #0x368]
1009b5048:     	cbz	x21, 0x1009b5088 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x7c>
1009b504c:     	ldr	x8, [x21]
1009b5050:     	cmp	x8, #0x2
1009b5054:     	b.lt	0x1009b5064 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x58>
1009b5058:     	sub	x8, x8, #0x1
1009b505c:     	str	x8, [x21]
1009b5060:     	b	0x1009b5088 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x7c>
1009b5064:     	ldr	x9, [x21, #0x10]
1009b5068:     	cbz	x9, 0x1009b50b0 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0xa4>
1009b506c:     	subs	x8, x8, #0x1
1009b5070:     	str	x8, [x21]
1009b5074:     	b.ne	0x1009b5088 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x7c>
1009b5078:     	ldr	x8, [x21, #0x8]
1009b507c:     	ldr	x8, [x8, #0x30]
1009b5080:     	mov	x0, x21
1009b5084:     	blr	x8
1009b5088:     	adrp	x22, 0x10260d000 <_mod_consts+0xd38>
1009b508c:     	add	x22, x22, #0x360
1009b5090:     	ldr	x1, [x22]
1009b5094:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1009b5098:     	ldr	x2, [x8, #0xbc0]
1009b509c:     	mov	x0, x20
1009b50a0:     	mov	w3, #0x8                ; =8
1009b50a4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1009b50a8:     	mov	x21, x0
1009b50ac:     	str	x0, [x22, #0x8]
1009b50b0:     	ldr	x9, [x20, #0x38]
1009b50b4:     	add	x10, x21, #0x58
1009b50b8:     	ldr	x8, [x9, #0x8]
1009b50bc:     	str	x8, [x21, #0x88]
1009b50c0:     	str	x10, [x9, #0x8]
1009b50c4:     	cbz	x8, 0x1009b5110 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x104>
1009b50c8:     	ldrb	w9, [x8, #0x45]
1009b50cc:     	cmp	w9, #0x1
1009b50d0:     	b.eq	0x1009b50f0 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0xe4>
1009b50d4:     	ldr	x9, [x8, #0x38]
1009b50d8:     	ldr	x10, [x8, #0x20]
1009b50dc:     	ldrsw	x11, [x10, #0xa8]
1009b50e0:     	add	x10, x10, x11, lsl #1
1009b50e4:     	add	x10, x10, #0xb8
1009b50e8:     	cmp	x9, x10
1009b50ec:     	b.lo	0x1009b5110 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x104>
1009b50f0:     	ldr	x9, [x21, #0x80]
1009b50f4:     	cbz	x9, 0x1009b5110 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x104>
1009b50f8:     	ldr	x8, [x8, #0x28]
1009b50fc:     	str	x8, [x9, #0x10]
1009b5100:     	cbz	x8, 0x1009b5110 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x104>
1009b5104:     	ldr	x9, [x8]
1009b5108:     	add	x9, x9, #0x1
1009b510c:     	str	x9, [x8]
1009b5110:     	str	wzr, [x21, #0x40]
1009b5114:     	ldr	x8, [x21]
1009b5118:     	add	x8, x8, #0x1
1009b511c:     	str	x8, [x21]
1009b5120:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b5124:     	ldr	x1, [x1, #0x230]
1009b5128:     	mov	x0, x19
1009b512c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1009b5130:     	cbz	w0, 0x1009b5190 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x184>
1009b5134:     	cmn	w0, #0x1
1009b5138:     	b.ne	0x1009b5228 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x21c>
1009b513c:     	ldr	q0, [x20, #0x60]
1009b5140:     	str	q0, [sp, #0x10]
1009b5144:     	ldr	x23, [x20, #0x70]
1009b5148:     	str	xzr, [x20, #0x70]
1009b514c:     	mov	w1, #0x14               ; =20
1009b5150:     	stp	xzr, xzr, [x20, #0x60]
1009b5154:     	cbz	x23, 0x1009b5328 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x31c>
1009b5158:     	ldr	x8, [x23, #0x18]
1009b515c:     	cmp	x8, x21
1009b5160:     	b.eq	0x1009b5200 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x1f4>
1009b5164:     	mov	x0, x21
1009b5168:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009b516c:     	mov	x22, x0
1009b5170:     	str	x23, [x0, #0x10]
1009b5174:     	ldr	x8, [x23]
1009b5178:     	cbnz	x8, 0x1009b5334 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x328>
1009b517c:     	ldr	x8, [x23, #0x8]
1009b5180:     	ldr	x8, [x8, #0x30]
1009b5184:     	mov	x0, x23
1009b5188:     	blr	x8
1009b518c:     	b	0x1009b5334 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x328>
1009b5190:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b5194:     	ldr	x1, [x8, #0x380]
1009b5198:     	mov	x0, x20
1009b519c:     	bl	0x1024129d4 <_MAKE_LIST1>
1009b51a0:     	mov	x22, x0
1009b51a4:     	ldr	x8, [x20, #0x38]
1009b51a8:     	ldr	x9, [x8, #0x8]
1009b51ac:     	ldp	x20, x9, [x9, #0x28]
1009b51b0:     	str	x9, [x8, #0x8]
1009b51b4:     	mov	w8, #-0x1               ; =-1
1009b51b8:     	str	w8, [x20, #0x40]
1009b51bc:     	ldr	x0, [x20, #0x10]
1009b51c0:     	cbz	x0, 0x1009b51d8 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x1cc>
1009b51c4:     	str	xzr, [x20, #0x10]
1009b51c8:     	ldr	x8, [x0]
1009b51cc:     	subs	x8, x8, #0x1
1009b51d0:     	str	x8, [x0]
1009b51d4:     	b.eq	0x1009b5208 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x1fc>
1009b51d8:     	ldr	x8, [x20]
1009b51dc:     	subs	x8, x8, #0x1
1009b51e0:     	str	x8, [x20]
1009b51e4:     	b.ne	0x1009b51f8 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x1ec>
1009b51e8:     	ldr	x8, [x20, #0x8]
1009b51ec:     	ldr	x8, [x8, #0x30]
1009b51f0:     	mov	x0, x20
1009b51f4:     	blr	x8
1009b51f8:     	str	xzr, [x20, #0x88]
1009b51fc:     	b	0x1009b5498 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x48c>
1009b5200:     	mov	x22, x23
1009b5204:     	b	0x1009b5334 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x328>
1009b5208:     	ldr	x8, [x0, #0x8]
1009b520c:     	ldr	x8, [x8, #0x30]
1009b5210:     	blr	x8
1009b5214:     	ldr	x8, [x20]
1009b5218:     	subs	x8, x8, #0x1
1009b521c:     	str	x8, [x20]
1009b5220:     	b.ne	0x1009b51f8 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x1ec>
1009b5224:     	b	0x1009b51e8 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x1dc>
1009b5228:     	mov	x0, x19
1009b522c:     	bl	0x1024acd34 <_MAKE_ITERATOR>
1009b5230:     	cbz	x0, 0x1009b530c <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x300>
1009b5234:     	mov	x22, x0
1009b5238:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
1009b523c:     	str	x0, [sp, #0x20]
1009b5240:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1009b5244:     	ldr	x1, [x8, #0xbc0]
1009b5248:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b524c:     	add	x8, x8, #0x350
1009b5250:     	ldp	x2, x3, [x8, #0x48]
1009b5254:     	ldr	x4, [x8]
1009b5258:     	adrp	x0, 0x1009b5000 <_SET_CURRENT_EXCEPTION_TYPE0+0xa4>
1009b525c:     	add	x0, x0, #0x5b4
1009b5260:     	add	x5, sp, #0x20
1009b5264:     	mov	w6, #0x1                ; =1
1009b5268:     	mov	w7, #0x478              ; =1144
1009b526c:     	bl	0x102405f44 <_Nuitka_Generator_New>
1009b5270:     	mov	x23, x0
1009b5274:     	ldr	x8, [x22]
1009b5278:     	subs	x8, x8, #0x1
1009b527c:     	str	x8, [x22]
1009b5280:     	b.ne	0x1009b5294 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x288>
1009b5284:     	ldr	x8, [x22, #0x8]
1009b5288:     	ldr	x8, [x8, #0x30]
1009b528c:     	mov	x0, x22
1009b5290:     	blr	x8
1009b5294:     	mov	w8, #0x16               ; =22
1009b5298:     	str	w8, [x21, #0x28]
1009b529c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1009b52a0:     	add	x8, x8, #0x300
1009b52a4:     	ldr	x1, [x8]
1009b52a8:     	mov	x0, x20
1009b52ac:     	mov	x2, x23
1009b52b0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1009b52b4:     	mov	x24, x0
1009b52b8:     	ldr	x8, [x23]
1009b52bc:     	subs	x8, x8, #0x1
1009b52c0:     	str	x8, [x23]
1009b52c4:     	b.ne	0x1009b52d8 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x2cc>
1009b52c8:     	ldr	x8, [x23, #0x8]
1009b52cc:     	ldr	x8, [x8, #0x30]
1009b52d0:     	mov	x0, x23
1009b52d4:     	blr	x8
1009b52d8:     	mov	x0, x20
1009b52dc:     	mov	x1, x24
1009b52e0:     	bl	0x102412794 <_MAKE_LIST>
1009b52e4:     	mov	x22, x0
1009b52e8:     	ldr	x8, [x24]
1009b52ec:     	subs	x8, x8, #0x1
1009b52f0:     	str	x8, [x24]
1009b52f4:     	b.ne	0x1009b5308 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x2fc>
1009b52f8:     	ldr	x8, [x24, #0x8]
1009b52fc:     	ldr	x8, [x8, #0x30]
1009b5300:     	mov	x0, x24
1009b5304:     	blr	x8
1009b5308:     	cbnz	x22, 0x1009b51a4 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x198>
1009b530c:     	ldr	q0, [x20, #0x60]
1009b5310:     	str	q0, [sp, #0x10]
1009b5314:     	ldr	x23, [x20, #0x70]
1009b5318:     	str	xzr, [x20, #0x70]
1009b531c:     	mov	w1, #0x16               ; =22
1009b5320:     	stp	xzr, xzr, [x20, #0x60]
1009b5324:     	cbnz	x23, 0x1009b5158 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x14c>
1009b5328:     	mov	x0, x21
1009b532c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009b5330:     	mov	x22, x0
1009b5334:     	str	x19, [sp]
1009b5338:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1009b533c:     	add	x1, x1, #0xb26
1009b5340:     	mov	x0, x21
1009b5344:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1009b5348:     	ldr	x0, [x25, #0x368]
1009b534c:     	cmp	x21, x0
1009b5350:     	b.ne	0x1009b5374 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x368>
1009b5354:     	ldr	x8, [x0]
1009b5358:     	subs	x8, x8, #0x1
1009b535c:     	str	x8, [x0]
1009b5360:     	b.ne	0x1009b5370 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x364>
1009b5364:     	ldr	x8, [x0, #0x8]
1009b5368:     	ldr	x8, [x8, #0x30]
1009b536c:     	blr	x8
1009b5370:     	str	xzr, [x25, #0x368]
1009b5374:     	ldr	x8, [x20, #0x38]
1009b5378:     	ldr	x9, [x8, #0x8]
1009b537c:     	ldp	x21, x9, [x9, #0x28]
1009b5380:     	str	x9, [x8, #0x8]
1009b5384:     	mov	w8, #-0x1               ; =-1
1009b5388:     	str	w8, [x21, #0x40]
1009b538c:     	ldr	x0, [x21, #0x10]
1009b5390:     	cbz	x0, 0x1009b53a8 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x39c>
1009b5394:     	str	xzr, [x21, #0x10]
1009b5398:     	ldr	x8, [x0]
1009b539c:     	subs	x8, x8, #0x1
1009b53a0:     	str	x8, [x0]
1009b53a4:     	b.eq	0x1009b53e8 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x3dc>
1009b53a8:     	ldr	x8, [x21]
1009b53ac:     	subs	x8, x8, #0x1
1009b53b0:     	str	x8, [x21]
1009b53b4:     	b.eq	0x1009b5404 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x3f8>
1009b53b8:     	str	xzr, [x21, #0x88]
1009b53bc:     	ldr	x8, [x19]
1009b53c0:     	subs	x8, x8, #0x1
1009b53c4:     	str	x8, [x19]
1009b53c8:     	b.eq	0x1009b5428 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x41c>
1009b53cc:     	ldp	x0, x21, [x20, #0x60]
1009b53d0:     	ldr	x19, [x20, #0x70]
1009b53d4:     	ldr	q0, [sp, #0x10]
1009b53d8:     	str	q0, [x20, #0x60]
1009b53dc:     	str	x22, [x20, #0x70]
1009b53e0:     	cbnz	x0, 0x1009b5450 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x444>
1009b53e4:     	b	0x1009b546c <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x460>
1009b53e8:     	ldr	x8, [x0, #0x8]
1009b53ec:     	ldr	x8, [x8, #0x30]
1009b53f0:     	blr	x8
1009b53f4:     	ldr	x8, [x21]
1009b53f8:     	subs	x8, x8, #0x1
1009b53fc:     	str	x8, [x21]
1009b5400:     	b.ne	0x1009b53b8 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x3ac>
1009b5404:     	ldr	x8, [x21, #0x8]
1009b5408:     	ldr	x8, [x8, #0x30]
1009b540c:     	mov	x0, x21
1009b5410:     	blr	x8
1009b5414:     	str	xzr, [x21, #0x88]
1009b5418:     	ldr	x8, [x19]
1009b541c:     	subs	x8, x8, #0x1
1009b5420:     	str	x8, [x19]
1009b5424:     	b.ne	0x1009b53cc <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x3c0>
1009b5428:     	ldr	x8, [x19, #0x8]
1009b542c:     	ldr	x8, [x8, #0x30]
1009b5430:     	mov	x0, x19
1009b5434:     	blr	x8
1009b5438:     	ldp	x0, x21, [x20, #0x60]
1009b543c:     	ldr	x19, [x20, #0x70]
1009b5440:     	ldr	q0, [sp, #0x10]
1009b5444:     	str	q0, [x20, #0x60]
1009b5448:     	str	x22, [x20, #0x70]
1009b544c:     	cbz	x0, 0x1009b546c <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x460>
1009b5450:     	ldr	x8, [x0]
1009b5454:     	subs	x8, x8, #0x1
1009b5458:     	str	x8, [x0]
1009b545c:     	b.ne	0x1009b546c <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x460>
1009b5460:     	ldr	x8, [x0, #0x8]
1009b5464:     	ldr	x8, [x8, #0x30]
1009b5468:     	blr	x8
1009b546c:     	cbz	x21, 0x1009b5490 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x484>
1009b5470:     	ldr	x8, [x21]
1009b5474:     	subs	x8, x8, #0x1
1009b5478:     	str	x8, [x21]
1009b547c:     	b.ne	0x1009b5490 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x484>
1009b5480:     	ldr	x8, [x21, #0x8]
1009b5484:     	ldr	x8, [x8, #0x30]
1009b5488:     	mov	x0, x21
1009b548c:     	blr	x8
1009b5490:     	mov	x22, #0x0               ; =0
1009b5494:     	cbz	x19, 0x1009b54b8 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x4ac>
1009b5498:     	ldr	x8, [x19]
1009b549c:     	subs	x8, x8, #0x1
1009b54a0:     	str	x8, [x19]
1009b54a4:     	b.ne	0x1009b54b8 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x4ac>
1009b54a8:     	ldr	x8, [x19, #0x8]
1009b54ac:     	ldr	x8, [x8, #0x30]
1009b54b0:     	mov	x0, x19
1009b54b4:     	blr	x8
1009b54b8:     	ldr	x8, [sp, #0x28]
1009b54bc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b54c0:     	ldr	x9, [x9, #0x10]
1009b54c4:     	ldr	x9, [x9]
1009b54c8:     	cmp	x9, x8
1009b54cc:     	b.ne	0x1009b54f0 <_impl_backend$services$custom_provider_media_contract$$$function__1_safe_asset_input_kinds+0x4e4>
1009b54d0:     	mov	x0, x22
1009b54d4:     	ldp	x29, x30, [sp, #0x70]
1009b54d8:     	ldp	x20, x19, [sp, #0x60]
1009b54dc:     	ldp	x22, x21, [sp, #0x50]
1009b54e0:     	ldp	x24, x23, [sp, #0x40]
1009b54e4:     	ldp	x26, x25, [sp, #0x30]
1009b54e8:     	add	sp, sp, #0x80
1009b54ec:     	ret
1009b54f0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001009b61cc <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields>:
1009b61cc:     	sub	sp, sp, #0xb0
1009b61d0:     	stp	x28, x27, [sp, #0x50]
1009b61d4:     	stp	x26, x25, [sp, #0x60]
1009b61d8:     	stp	x24, x23, [sp, #0x70]
1009b61dc:     	stp	x22, x21, [sp, #0x80]
1009b61e0:     	stp	x20, x19, [sp, #0x90]
1009b61e4:     	stp	x29, x30, [sp, #0xa0]
1009b61e8:     	add	x29, sp, #0xa0
1009b61ec:     	mov	x20, x0
1009b61f0:     	ldr	x19, [x2]
1009b61f4:     	adrp	x27, 0x10260d000 <_mod_consts+0xd38>
1009b61f8:     	ldr	x22, [x27, #0x378]
1009b61fc:     	cbz	x22, 0x1009b623c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x70>
1009b6200:     	ldr	x8, [x22]
1009b6204:     	cmp	x8, #0x2
1009b6208:     	b.lt	0x1009b6218 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x4c>
1009b620c:     	sub	x8, x8, #0x1
1009b6210:     	str	x8, [x22]
1009b6214:     	b	0x1009b623c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x70>
1009b6218:     	ldr	x9, [x22, #0x10]
1009b621c:     	cbz	x9, 0x1009b6264 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x98>
1009b6220:     	subs	x8, x8, #0x1
1009b6224:     	str	x8, [x22]
1009b6228:     	b.ne	0x1009b623c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x70>
1009b622c:     	ldr	x8, [x22, #0x8]
1009b6230:     	ldr	x8, [x8, #0x30]
1009b6234:     	mov	x0, x22
1009b6238:     	blr	x8
1009b623c:     	adrp	x21, 0x10260d000 <_mod_consts+0xd38>
1009b6240:     	add	x21, x21, #0x358
1009b6244:     	ldr	x1, [x21]
1009b6248:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1009b624c:     	ldr	x2, [x8, #0xbc0]
1009b6250:     	mov	x0, x20
1009b6254:     	mov	w3, #0x10               ; =16
1009b6258:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1009b625c:     	mov	x22, x0
1009b6260:     	str	x0, [x21, #0x20]
1009b6264:     	ldr	x9, [x20, #0x38]
1009b6268:     	add	x10, x22, #0x58
1009b626c:     	ldr	x8, [x9, #0x8]
1009b6270:     	str	x8, [x22, #0x88]
1009b6274:     	str	x10, [x9, #0x8]
1009b6278:     	cbz	x8, 0x1009b62c4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xf8>
1009b627c:     	ldrb	w9, [x8, #0x45]
1009b6280:     	cmp	w9, #0x1
1009b6284:     	b.eq	0x1009b62a4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xd8>
1009b6288:     	ldr	x9, [x8, #0x38]
1009b628c:     	ldr	x10, [x8, #0x20]
1009b6290:     	ldrsw	x11, [x10, #0xa8]
1009b6294:     	add	x10, x10, x11, lsl #1
1009b6298:     	add	x10, x10, #0xb8
1009b629c:     	cmp	x9, x10
1009b62a0:     	b.lo	0x1009b62c4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xf8>
1009b62a4:     	ldr	x9, [x22, #0x80]
1009b62a8:     	cbz	x9, 0x1009b62c4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xf8>
1009b62ac:     	ldr	x8, [x8, #0x28]
1009b62b0:     	str	x8, [x9, #0x10]
1009b62b4:     	cbz	x8, 0x1009b62c4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xf8>
1009b62b8:     	ldr	x9, [x8]
1009b62bc:     	add	x9, x9, #0x1
1009b62c0:     	str	x9, [x8]
1009b62c4:     	str	wzr, [x22, #0x40]
1009b62c8:     	ldr	x8, [x22]
1009b62cc:     	add	x8, x8, #0x1
1009b62d0:     	str	x8, [x22]
1009b62d4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1009b62d8:     	add	x8, x8, #0xf78
1009b62dc:     	ldr	x2, [x8, #0x160]
1009b62e0:     	mov	x0, x20
1009b62e4:     	mov	x1, x19
1009b62e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009b62ec:     	cbz	x0, 0x1009b6378 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x1ac>
1009b62f0:     	mov	x23, x0
1009b62f4:     	mov	w8, #0x1b               ; =27
1009b62f8:     	str	w8, [x22, #0x28]
1009b62fc:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b6300:     	ldr	x2, [x8, #0x3a8]
1009b6304:     	mov	x0, x20
1009b6308:     	mov	x1, x23
1009b630c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1009b6310:     	mov	x21, x0
1009b6314:     	ldr	x8, [x23]
1009b6318:     	subs	x8, x8, #0x1
1009b631c:     	str	x8, [x23]
1009b6320:     	b.eq	0x1009b63a4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x1d8>
1009b6324:     	cbnz	x21, 0x1009b63b8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x1ec>
1009b6328:     	ldp	x28, x25, [x20, #0x60]
1009b632c:     	ldr	x23, [x20, #0x70]
1009b6330:     	str	xzr, [x20, #0x70]
1009b6334:     	mov	w1, #0x1b               ; =27
1009b6338:     	stp	xzr, xzr, [x20, #0x60]
1009b633c:     	cbz	x23, 0x1009b6394 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x1c8>
1009b6340:     	ldr	x8, [x23, #0x18]
1009b6344:     	cmp	x8, x22
1009b6348:     	b.eq	0x1009b63f0 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x224>
1009b634c:     	mov	x0, x22
1009b6350:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009b6354:     	mov	x24, x0
1009b6358:     	str	x23, [x0, #0x10]
1009b635c:     	ldr	x8, [x23]
1009b6360:     	cbnz	x8, 0x1009b63f4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x228>
1009b6364:     	ldr	x8, [x23, #0x8]
1009b6368:     	ldr	x8, [x8, #0x30]
1009b636c:     	mov	x0, x23
1009b6370:     	blr	x8
1009b6374:     	b	0x1009b63f4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x228>
1009b6378:     	mov	x21, #0x0               ; =0
1009b637c:     	ldp	x28, x25, [x20, #0x60]
1009b6380:     	ldr	x23, [x20, #0x70]
1009b6384:     	str	xzr, [x20, #0x70]
1009b6388:     	mov	w1, #0x1b               ; =27
1009b638c:     	stp	xzr, xzr, [x20, #0x60]
1009b6390:     	cbnz	x23, 0x1009b6340 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x174>
1009b6394:     	mov	x0, x22
1009b6398:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009b639c:     	mov	x24, x0
1009b63a0:     	b	0x1009b63f4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x228>
1009b63a4:     	ldr	x8, [x23, #0x8]
1009b63a8:     	ldr	x8, [x8, #0x30]
1009b63ac:     	mov	x0, x23
1009b63b0:     	blr	x8
1009b63b4:     	cbz	x21, 0x1009b6328 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x15c>
1009b63b8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b63bc:     	ldr	x1, [x1, #0x98]
1009b63c0:     	mov	x0, x21
1009b63c4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1009b63c8:     	cbz	w0, 0x1009b65b0 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x3e4>
1009b63cc:     	cmn	w0, #0x1
1009b63d0:     	b.ne	0x1009b665c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x490>
1009b63d4:     	ldp	x28, x25, [x20, #0x60]
1009b63d8:     	ldr	x23, [x20, #0x70]
1009b63dc:     	str	xzr, [x20, #0x70]
1009b63e0:     	mov	w1, #0x1c               ; =28
1009b63e4:     	stp	xzr, xzr, [x20, #0x60]
1009b63e8:     	cbnz	x23, 0x1009b6340 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x174>
1009b63ec:     	b	0x1009b6394 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x1c8>
1009b63f0:     	mov	x24, x23
1009b63f4:     	stp	x19, x21, [sp]
1009b63f8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1009b63fc:     	add	x1, x1, #0x9e6
1009b6400:     	mov	x0, x22
1009b6404:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1009b6408:     	ldr	x0, [x27, #0x378]
1009b640c:     	cmp	x22, x0
1009b6410:     	b.ne	0x1009b6434 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x268>
1009b6414:     	ldr	x8, [x0]
1009b6418:     	subs	x8, x8, #0x1
1009b641c:     	str	x8, [x0]
1009b6420:     	b.ne	0x1009b6430 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x264>
1009b6424:     	ldr	x8, [x0, #0x8]
1009b6428:     	ldr	x8, [x8, #0x30]
1009b642c:     	blr	x8
1009b6430:     	str	xzr, [x27, #0x378]
1009b6434:     	ldr	x8, [x20, #0x38]
1009b6438:     	ldr	x9, [x8, #0x8]
1009b643c:     	ldp	x22, x9, [x9, #0x28]
1009b6440:     	str	x9, [x8, #0x8]
1009b6444:     	mov	w8, #-0x1               ; =-1
1009b6448:     	str	w8, [x22, #0x40]
1009b644c:     	ldr	x0, [x22, #0x10]
1009b6450:     	cbz	x0, 0x1009b6468 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x29c>
1009b6454:     	str	xzr, [x22, #0x10]
1009b6458:     	ldr	x8, [x0]
1009b645c:     	subs	x8, x8, #0x1
1009b6460:     	str	x8, [x0]
1009b6464:     	b.eq	0x1009b6484 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x2b8>
1009b6468:     	ldr	x8, [x22]
1009b646c:     	subs	x8, x8, #0x1
1009b6470:     	str	x8, [x22]
1009b6474:     	b.eq	0x1009b64a0 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x2d4>
1009b6478:     	str	xzr, [x22, #0x88]
1009b647c:     	cbnz	x21, 0x1009b64b8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x2ec>
1009b6480:     	b	0x1009b64c8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x2fc>
1009b6484:     	ldr	x8, [x0, #0x8]
1009b6488:     	ldr	x8, [x8, #0x30]
1009b648c:     	blr	x8
1009b6490:     	ldr	x8, [x22]
1009b6494:     	subs	x8, x8, #0x1
1009b6498:     	str	x8, [x22]
1009b649c:     	b.ne	0x1009b6478 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x2ac>
1009b64a0:     	ldr	x8, [x22, #0x8]
1009b64a4:     	ldr	x8, [x8, #0x30]
1009b64a8:     	mov	x0, x22
1009b64ac:     	blr	x8
1009b64b0:     	str	xzr, [x22, #0x88]
1009b64b4:     	cbz	x21, 0x1009b64c8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x2fc>
1009b64b8:     	ldr	x8, [x21]
1009b64bc:     	subs	x8, x8, #0x1
1009b64c0:     	str	x8, [x21]
1009b64c4:     	b.eq	0x1009b658c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x3c0>
1009b64c8:     	ldr	x8, [x19]
1009b64cc:     	subs	x8, x8, #0x1
1009b64d0:     	str	x8, [x19]
1009b64d4:     	b.ne	0x1009b64e8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x31c>
1009b64d8:     	ldr	x8, [x19, #0x8]
1009b64dc:     	ldr	x8, [x8, #0x30]
1009b64e0:     	mov	x0, x19
1009b64e4:     	blr	x8
1009b64e8:     	ldp	x0, x21, [x20, #0x60]
1009b64ec:     	ldr	x19, [x20, #0x70]
1009b64f0:     	stp	x28, x25, [x20, #0x60]
1009b64f4:     	str	x24, [x20, #0x70]
1009b64f8:     	cbz	x0, 0x1009b6518 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x34c>
1009b64fc:     	ldr	x8, [x0]
1009b6500:     	subs	x8, x8, #0x1
1009b6504:     	str	x8, [x0]
1009b6508:     	b.ne	0x1009b6518 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x34c>
1009b650c:     	ldr	x8, [x0, #0x8]
1009b6510:     	ldr	x8, [x8, #0x30]
1009b6514:     	blr	x8
1009b6518:     	cbz	x21, 0x1009b653c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x370>
1009b651c:     	ldr	x8, [x21]
1009b6520:     	subs	x8, x8, #0x1
1009b6524:     	str	x8, [x21]
1009b6528:     	b.ne	0x1009b653c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x370>
1009b652c:     	ldr	x8, [x21, #0x8]
1009b6530:     	ldr	x8, [x8, #0x30]
1009b6534:     	mov	x0, x21
1009b6538:     	blr	x8
1009b653c:     	mov	x0, #0x0                ; =0
1009b6540:     	cbz	x19, 0x1009b656c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x3a0>
1009b6544:     	ldr	x8, [x19]
1009b6548:     	subs	x8, x8, #0x1
1009b654c:     	str	x8, [x19]
1009b6550:     	b.ne	0x1009b656c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x3a0>
1009b6554:     	ldr	x8, [x19, #0x8]
1009b6558:     	ldr	x8, [x8, #0x30]
1009b655c:     	mov	x20, x0
1009b6560:     	mov	x0, x19
1009b6564:     	blr	x8
1009b6568:     	mov	x0, x20
1009b656c:     	ldp	x29, x30, [sp, #0xa0]
1009b6570:     	ldp	x20, x19, [sp, #0x90]
1009b6574:     	ldp	x22, x21, [sp, #0x80]
1009b6578:     	ldp	x24, x23, [sp, #0x70]
1009b657c:     	ldp	x26, x25, [sp, #0x60]
1009b6580:     	ldp	x28, x27, [sp, #0x50]
1009b6584:     	add	sp, sp, #0xb0
1009b6588:     	ret
1009b658c:     	ldr	x8, [x21, #0x8]
1009b6590:     	ldr	x8, [x8, #0x30]
1009b6594:     	mov	x0, x21
1009b6598:     	blr	x8
1009b659c:     	ldr	x8, [x19]
1009b65a0:     	subs	x8, x8, #0x1
1009b65a4:     	str	x8, [x19]
1009b65a8:     	b.ne	0x1009b64e8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x31c>
1009b65ac:     	b	0x1009b64d8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x30c>
1009b65b0:     	mov	x0, x20
1009b65b4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1009b65b8:     	ldr	x8, [x20, #0x38]
1009b65bc:     	ldr	x9, [x8, #0x8]
1009b65c0:     	ldp	x20, x9, [x9, #0x28]
1009b65c4:     	str	x9, [x8, #0x8]
1009b65c8:     	mov	w8, #-0x1               ; =-1
1009b65cc:     	str	w8, [x20, #0x40]
1009b65d0:     	ldr	x8, [x20, #0x10]
1009b65d4:     	cbz	x8, 0x1009b6604 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x438>
1009b65d8:     	str	xzr, [x20, #0x10]
1009b65dc:     	ldr	x9, [x8]
1009b65e0:     	subs	x9, x9, #0x1
1009b65e4:     	str	x9, [x8]
1009b65e8:     	b.ne	0x1009b6604 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x438>
1009b65ec:     	ldr	x9, [x8, #0x8]
1009b65f0:     	ldr	x9, [x9, #0x30]
1009b65f4:     	mov	x22, x0
1009b65f8:     	mov	x0, x8
1009b65fc:     	blr	x9
1009b6600:     	mov	x0, x22
1009b6604:     	ldr	x8, [x20]
1009b6608:     	subs	x8, x8, #0x1
1009b660c:     	str	x8, [x20]
1009b6610:     	b.ne	0x1009b662c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x460>
1009b6614:     	ldr	x8, [x20, #0x8]
1009b6618:     	ldr	x8, [x8, #0x30]
1009b661c:     	mov	x22, x0
1009b6620:     	mov	x0, x20
1009b6624:     	blr	x8
1009b6628:     	mov	x0, x22
1009b662c:     	str	xzr, [x20, #0x88]
1009b6630:     	ldr	x8, [x21]
1009b6634:     	subs	x8, x8, #0x1
1009b6638:     	str	x8, [x21]
1009b663c:     	b.ne	0x1009b6544 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x378>
1009b6640:     	ldr	x8, [x21, #0x8]
1009b6644:     	ldr	x8, [x8, #0x30]
1009b6648:     	mov	x20, x0
1009b664c:     	mov	x0, x21
1009b6650:     	blr	x8
1009b6654:     	mov	x0, x20
1009b6658:     	b	0x1009b6544 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x378>
1009b665c:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b6660:     	add	x8, x8, #0x3b0
1009b6664:     	ldp	x26, x2, [x8]
1009b6668:     	mov	x0, x20
1009b666c:     	mov	x1, x21
1009b6670:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009b6674:     	cbz	x0, 0x1009b66b8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x4ec>
1009b6678:     	mov	x24, x0
1009b667c:     	mov	w8, #0x1e               ; =30
1009b6680:     	str	w8, [x22, #0x28]
1009b6684:     	mov	x0, x20
1009b6688:     	mov	x1, x24
1009b668c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1009b6690:     	mov	x23, x0
1009b6694:     	ldr	x8, [x24]
1009b6698:     	subs	x8, x8, #0x1
1009b669c:     	str	x8, [x24]
1009b66a0:     	b.ne	0x1009b66b4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x4e8>
1009b66a4:     	ldr	x8, [x24, #0x8]
1009b66a8:     	ldr	x8, [x8, #0x30]
1009b66ac:     	mov	x0, x24
1009b66b0:     	blr	x8
1009b66b4:     	cbnz	x23, 0x1009b66d4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x508>
1009b66b8:     	ldp	x28, x25, [x20, #0x60]
1009b66bc:     	ldr	x23, [x20, #0x70]
1009b66c0:     	str	xzr, [x20, #0x70]
1009b66c4:     	mov	w1, #0x1e               ; =30
1009b66c8:     	stp	xzr, xzr, [x20, #0x60]
1009b66cc:     	cbnz	x23, 0x1009b6340 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x174>
1009b66d0:     	b	0x1009b6394 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x1c8>
1009b66d4:     	mov	x0, x23
1009b66d8:     	bl	0x1024acd34 <_MAKE_ITERATOR>
1009b66dc:     	mov	x25, x0
1009b66e0:     	ldr	x8, [x23]
1009b66e4:     	subs	x8, x8, #0x1
1009b66e8:     	str	x8, [x23]
1009b66ec:     	b.ne	0x1009b6700 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x534>
1009b66f0:     	ldr	x8, [x23, #0x8]
1009b66f4:     	ldr	x8, [x8, #0x30]
1009b66f8:     	mov	x0, x23
1009b66fc:     	blr	x8
1009b6700:     	cbz	x25, 0x1009b66b8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x4ec>
1009b6704:     	str	x26, [sp, #0x10]
1009b6708:     	mov	x0, x20
1009b670c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
1009b6710:     	stp	x0, x25, [sp, #0x20]
1009b6714:     	mov	x23, #0x0               ; =0
1009b6718:     	mov	x8, #0x0                ; =0
1009b671c:     	mov	x28, #0x0               ; =0
1009b6720:     	b	0x1009b6738 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x56c>
1009b6724:     	ldr	x1, [x20, #0x90]
1009b6728:     	ldr	x23, [sp, #0x30]
1009b672c:     	mov	x8, x26
1009b6730:     	mov	x28, x24
1009b6734:     	cbnz	x1, 0x1009b6fd8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe0c>
1009b6738:     	stp	x28, x8, [sp, #0x38]
1009b673c:     	ldr	x8, [x25, #0x8]
1009b6740:     	ldr	x8, [x8, #0xe0]
1009b6744:     	cbz	x8, 0x1009b6db8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xbec>
1009b6748:     	mov	x0, x25
1009b674c:     	blr	x8
1009b6750:     	cbz	x0, 0x1009b6dc8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xbfc>
1009b6754:     	mov	x24, x0
1009b6758:     	cbz	x23, 0x1009b677c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x5b0>
1009b675c:     	ldr	x8, [x23]
1009b6760:     	subs	x8, x8, #0x1
1009b6764:     	str	x8, [x23]
1009b6768:     	b.ne	0x1009b677c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x5b0>
1009b676c:     	ldr	x8, [x23, #0x8]
1009b6770:     	ldr	x8, [x8, #0x30]
1009b6774:     	mov	x0, x23
1009b6778:     	blr	x8
1009b677c:     	ldr	x8, [x24, #0x8]
1009b6780:     	ldr	x8, [x8, #0xd8]
1009b6784:     	str	x24, [sp, #0x30]
1009b6788:     	cbz	x8, 0x1009b67c0 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x5f4>
1009b678c:     	mov	x0, x24
1009b6790:     	blr	x8
1009b6794:     	cbz	x0, 0x1009b70e8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xf1c>
1009b6798:     	mov	x23, x0
1009b679c:     	ldr	x1, [x0, #0x8]
1009b67a0:     	ldr	x8, [x1, #0xe0]
1009b67a4:     	adrp	x9, 0x1025d3000 <_module_requests$packages>
1009b67a8:     	add	x9, x9, #0x498
1009b67ac:     	ldr	x9, [x9]
1009b67b0:     	cmp	x8, #0x0
1009b67b4:     	ccmp	x9, x8, #0x4, ne
1009b67b8:     	b.ne	0x1009b6880 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x6b4>
1009b67bc:     	b	0x1009b70e0 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xf14>
1009b67c0:     	mov	x0, x24
1009b67c4:     	bl	0x102592d54 <dyld_stub_binder+0x102592d54>
1009b67c8:     	cbz	w0, 0x1009b6dac <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xbe0>
1009b67cc:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b67d0:     	ldr	x26, [x26, #0x288]
1009b67d4:     	ldr	x8, [x26, #0xa8]
1009b67d8:     	lsr	x9, x8, #10
1009b67dc:     	and	x9, x9, #0x10
1009b67e0:     	and	x8, x8, #0x10
1009b67e4:     	add	x23, x9, x8
1009b67e8:     	ldr	x8, [x26, #0x20]
1009b67ec:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
1009b67f0:     	add	x9, x9, #0x308
1009b67f4:     	ldr	x9, [x9]
1009b67f8:     	add	x1, x23, x8
1009b67fc:     	mov	x0, #0x0                ; =0
1009b6800:     	blr	x9
1009b6804:     	add	x23, x0, x23
1009b6808:     	stp	xzr, xzr, [x0]
1009b680c:     	mov	x0, x23
1009b6810:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1009b6814:     	mov	x12, x26
1009b6818:     	str	x26, [x23, #0x8]
1009b681c:     	ldrb	w8, [x26, #0xa9]
1009b6820:     	tbz	w8, #0x1, 0x1009b6830 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x664>
1009b6824:     	ldr	x8, [x12]
1009b6828:     	add	x8, x8, #0x1
1009b682c:     	str	x8, [x12]
1009b6830:     	mov	w8, #0x1                ; =1
1009b6834:     	str	x8, [x23]
1009b6838:     	ldr	x8, [x24]
1009b683c:     	add	x8, x8, #0x1
1009b6840:     	str	x8, [x24]
1009b6844:     	stp	xzr, x24, [x23, #0x10]
1009b6848:     	sub	x8, x23, #0x10
1009b684c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b6850:     	ldr	x9, [x9, #0x358]
1009b6854:     	ldr	x9, [x9, #0x270]
1009b6858:     	ldr	x9, [x9, #0x10]
1009b685c:     	ldr	x9, [x9, #0x2e8]
1009b6860:     	ldr	x10, [x9, #0x8]
1009b6864:     	str	x8, [x10]
1009b6868:     	ldur	x11, [x23, #-0x8]
1009b686c:     	and	x11, x11, #0x3
1009b6870:     	orr	x10, x11, x10
1009b6874:     	stp	x9, x10, [x23, #-0x10]
1009b6878:     	str	x8, [x9, #0x8]
1009b687c:     	ldr	x8, [x12, #0xe0]
1009b6880:     	mov	x0, x23
1009b6884:     	blr	x8
1009b6888:     	str	x0, [sp, #0x48]
1009b688c:     	cbz	x0, 0x1009b6f0c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xd40>
1009b6890:     	ldr	x8, [x23, #0x8]
1009b6894:     	ldr	x8, [x8, #0xe0]
1009b6898:     	mov	x0, x23
1009b689c:     	blr	x8
1009b68a0:     	cbz	x0, 0x1009b6f3c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xd70>
1009b68a4:     	mov	x26, x0
1009b68a8:     	ldr	x8, [x23, #0x8]
1009b68ac:     	ldr	x8, [x8, #0xe0]
1009b68b0:     	mov	x0, x23
1009b68b4:     	blr	x8
1009b68b8:     	cbnz	x0, 0x1009b6f80 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xdb4>
1009b68bc:     	ldur	x28, [x20, #0x60]
1009b68c0:     	cbz	x28, 0x1009b6998 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x7cc>
1009b68c4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b68c8:     	ldr	x8, [x8, #0x198]
1009b68cc:     	ldr	x1, [x8]
1009b68d0:     	ldr	x8, [x28, #0x8]
1009b68d4:     	ldrb	w9, [x8, #0xab]
1009b68d8:     	tst	w9, #0x40
1009b68dc:     	csel	x0, x28, x8, eq
1009b68e0:     	cmp	x0, x1
1009b68e4:     	b.eq	0x1009b6920 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x754>
1009b68e8:     	ldr	x8, [x0, #0x8]
1009b68ec:     	ldrb	w8, [x8, #0xab]
1009b68f0:     	tbz	w8, #0x7, 0x1009b6c50 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xa84>
1009b68f4:     	ldrb	w8, [x0, #0xab]
1009b68f8:     	ldr	x24, [sp, #0x48]
1009b68fc:     	tbz	w8, #0x6, 0x1009b6c54 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xa88>
1009b6900:     	bl	0x10240d00c <_Nuitka_Type_IsSubtype>
1009b6904:     	ldur	x28, [x20, #0x60]
1009b6908:     	cbz	w0, 0x1009b6c54 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xa88>
1009b690c:     	ldp	x25, x24, [x20, #0x68]
1009b6910:     	stp	xzr, xzr, [x20, #0x60]
1009b6914:     	stur	xzr, [x20, #0x70]
1009b6918:     	cbnz	x28, 0x1009b692c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x760>
1009b691c:     	b	0x1009b694c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x780>
1009b6920:     	ldp	x25, x24, [x20, #0x68]
1009b6924:     	stp	xzr, xzr, [x20, #0x60]
1009b6928:     	stur	xzr, [x20, #0x70]
1009b692c:     	ldr	x8, [x28]
1009b6930:     	subs	x8, x8, #0x1
1009b6934:     	str	x8, [x28]
1009b6938:     	b.ne	0x1009b694c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x780>
1009b693c:     	ldr	x8, [x28, #0x8]
1009b6940:     	ldr	x8, [x8, #0x30]
1009b6944:     	mov	x0, x28
1009b6948:     	blr	x8
1009b694c:     	cbz	x25, 0x1009b6970 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x7a4>
1009b6950:     	ldr	x8, [x25]
1009b6954:     	subs	x8, x8, #0x1
1009b6958:     	str	x8, [x25]
1009b695c:     	b.ne	0x1009b6970 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x7a4>
1009b6960:     	ldr	x8, [x25, #0x8]
1009b6964:     	ldr	x8, [x8, #0x30]
1009b6968:     	mov	x0, x25
1009b696c:     	blr	x8
1009b6970:     	ldr	x25, [sp, #0x28]
1009b6974:     	cbz	x24, 0x1009b6998 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x7cc>
1009b6978:     	ldr	x8, [x24]
1009b697c:     	subs	x8, x8, #0x1
1009b6980:     	str	x8, [x24]
1009b6984:     	b.ne	0x1009b6998 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x7cc>
1009b6988:     	ldr	x8, [x24, #0x8]
1009b698c:     	ldr	x8, [x8, #0x30]
1009b6990:     	mov	x0, x24
1009b6994:     	blr	x8
1009b6998:     	ldr	x8, [x23]
1009b699c:     	subs	x8, x8, #0x1
1009b69a0:     	str	x8, [x23]
1009b69a4:     	b.ne	0x1009b69b8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x7ec>
1009b69a8:     	ldr	x8, [x23, #0x8]
1009b69ac:     	ldr	x8, [x8, #0x30]
1009b69b0:     	mov	x0, x23
1009b69b4:     	blr	x8
1009b69b8:     	ldp	x23, x24, [sp, #0x40]
1009b69bc:     	ldr	x8, [x24]
1009b69c0:     	add	x8, x8, #0x1
1009b69c4:     	str	x8, [x24]
1009b69c8:     	ldr	x0, [sp, #0x38]
1009b69cc:     	cbz	x0, 0x1009b69ec <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x820>
1009b69d0:     	ldr	x8, [x0]
1009b69d4:     	subs	x8, x8, #0x1
1009b69d8:     	str	x8, [x0]
1009b69dc:     	b.ne	0x1009b69ec <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x820>
1009b69e0:     	ldr	x8, [x0, #0x8]
1009b69e4:     	ldr	x8, [x8, #0x30]
1009b69e8:     	blr	x8
1009b69ec:     	ldr	x8, [x24]
1009b69f0:     	subs	x8, x8, #0x1
1009b69f4:     	str	x8, [x24]
1009b69f8:     	b.ne	0x1009b6a0c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x840>
1009b69fc:     	ldr	x8, [x24, #0x8]
1009b6a00:     	ldr	x8, [x8, #0x30]
1009b6a04:     	mov	x0, x24
1009b6a08:     	blr	x8
1009b6a0c:     	ldr	x8, [x26]
1009b6a10:     	add	x8, x8, #0x1
1009b6a14:     	str	x8, [x26]
1009b6a18:     	cbz	x23, 0x1009b6a3c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x870>
1009b6a1c:     	ldr	x8, [x23]
1009b6a20:     	subs	x8, x8, #0x1
1009b6a24:     	str	x8, [x23]
1009b6a28:     	b.ne	0x1009b6a3c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x870>
1009b6a2c:     	ldr	x8, [x23, #0x8]
1009b6a30:     	ldr	x8, [x8, #0x30]
1009b6a34:     	mov	x0, x23
1009b6a38:     	blr	x8
1009b6a3c:     	ldr	x8, [x26]
1009b6a40:     	subs	x8, x8, #0x1
1009b6a44:     	str	x8, [x26]
1009b6a48:     	b.ne	0x1009b6a5c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x890>
1009b6a4c:     	ldr	x8, [x26, #0x8]
1009b6a50:     	ldr	x8, [x8, #0x30]
1009b6a54:     	mov	x0, x26
1009b6a58:     	blr	x8
1009b6a5c:     	adrp	x8, 0x10260d000 <_mod_consts+0xd38>
1009b6a60:     	ldr	x0, [x8, #0x3c0]
1009b6a64:     	mov	x1, x24
1009b6a68:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1009b6a6c:     	cmp	w0, #0x1
1009b6a70:     	b.eq	0x1009b6a80 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x8b4>
1009b6a74:     	cmn	w0, #0x1
1009b6a78:     	b.ne	0x1009b6c04 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xa38>
1009b6a7c:     	b	0x1009b6fe4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe18>
1009b6a80:     	mov	x0, x26
1009b6a84:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b6a88:     	ldr	x1, [x1, #0x2c0]
1009b6a8c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1009b6a90:     	cbz	w0, 0x1009b6c04 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xa38>
1009b6a94:     	cmn	w0, #0x1
1009b6a98:     	b.eq	0x1009b6fe4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe18>
1009b6a9c:     	mov	x0, x20
1009b6aa0:     	mov	x1, x26
1009b6aa4:     	bl	0x10256fa2c <_BUILTIN_LEN>
1009b6aa8:     	cbz	x0, 0x1009b6cd0 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xb04>
1009b6aac:     	mov	x25, x0
1009b6ab0:     	mov	x1, #0x0                ; =0
1009b6ab4:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
1009b6ab8:     	mov	x28, x0
1009b6abc:     	cmp	w0, #0x0
1009b6ac0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b6ac4:     	ldr	x8, [x8, #0x380]
1009b6ac8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b6acc:     	ldr	x9, [x9, #0x3a0]
1009b6ad0:     	csel	x24, x9, x8, ne
1009b6ad4:     	ldr	x8, [x24]
1009b6ad8:     	add	x8, x8, #0x1
1009b6adc:     	str	x8, [x24]
1009b6ae0:     	mov	x0, x24
1009b6ae4:     	bl	0x1009b54f4 <_CHECK_IF_TRUE>
1009b6ae8:     	mov	x23, x24
1009b6aec:     	cbz	w0, 0x1009b6b1c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x950>
1009b6af0:     	cmn	w0, #0x1
1009b6af4:     	b.eq	0x1009b6d2c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xb60>
1009b6af8:     	mov	x0, x25
1009b6afc:     	mov	w1, #0xc0               ; =192
1009b6b00:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
1009b6b04:     	cmp	w0, #0x0
1009b6b08:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b6b0c:     	ldr	x8, [x8, #0x380]
1009b6b10:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b6b14:     	ldr	x9, [x9, #0x3a0]
1009b6b18:     	csel	x23, x9, x8, ne
1009b6b1c:     	ldr	x8, [x23]
1009b6b20:     	add	x8, x8, #0x1
1009b6b24:     	str	x8, [x23]
1009b6b28:     	ldr	x8, [x25]
1009b6b2c:     	subs	x8, x8, #0x1
1009b6b30:     	str	x8, [x25]
1009b6b34:     	b.eq	0x1009b6b60 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x994>
1009b6b38:     	ldr	x8, [x24]
1009b6b3c:     	subs	x8, x8, #0x1
1009b6b40:     	str	x8, [x24]
1009b6b44:     	b.eq	0x1009b6b80 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x9b4>
1009b6b48:     	mov	x0, x23
1009b6b4c:     	bl	0x1009b54f4 <_CHECK_IF_TRUE>
1009b6b50:     	cmn	w0, #0x1
1009b6b54:     	ldr	x25, [sp, #0x28]
1009b6b58:     	b.ne	0x1009b6bbc <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x9f0>
1009b6b5c:     	b	0x1009b6cec <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xb20>
1009b6b60:     	ldr	x8, [x25, #0x8]
1009b6b64:     	ldr	x8, [x8, #0x30]
1009b6b68:     	mov	x0, x25
1009b6b6c:     	blr	x8
1009b6b70:     	ldr	x8, [x24]
1009b6b74:     	subs	x8, x8, #0x1
1009b6b78:     	str	x8, [x24]
1009b6b7c:     	b.ne	0x1009b6b48 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x97c>
1009b6b80:     	cmp	w28, #0x0
1009b6b84:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b6b88:     	ldr	x8, [x8, #0x380]
1009b6b8c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b6b90:     	ldr	x9, [x9, #0x3a0]
1009b6b94:     	csel	x8, x9, x8, ne
1009b6b98:     	ldr	x8, [x8, #0x8]
1009b6b9c:     	ldr	x8, [x8, #0x30]
1009b6ba0:     	mov	x0, x24
1009b6ba4:     	blr	x8
1009b6ba8:     	mov	x0, x23
1009b6bac:     	bl	0x1009b54f4 <_CHECK_IF_TRUE>
1009b6bb0:     	cmn	w0, #0x1
1009b6bb4:     	ldr	x25, [sp, #0x28]
1009b6bb8:     	b.eq	0x1009b6cec <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xb20>
1009b6bbc:     	ldr	x8, [x23]
1009b6bc0:     	subs	x8, x8, #0x1
1009b6bc4:     	str	x8, [x23]
1009b6bc8:     	ldr	x24, [sp, #0x48]
1009b6bcc:     	b.ne	0x1009b6bec <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xa20>
1009b6bd0:     	ldr	x8, [x23, #0x8]
1009b6bd4:     	ldr	x8, [x8, #0x30]
1009b6bd8:     	mov	x24, x0
1009b6bdc:     	mov	x0, x23
1009b6be0:     	blr	x8
1009b6be4:     	mov	x0, x24
1009b6be8:     	ldr	x24, [sp, #0x48]
1009b6bec:     	cbz	w0, 0x1009b6c04 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xa38>
1009b6bf0:     	ldr	x0, [sp, #0x20]
1009b6bf4:     	mov	x1, x24
1009b6bf8:     	mov	x2, x26
1009b6bfc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009b6c00:     	cbnz	w0, 0x1009b6fe4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe18>
1009b6c04:     	ldr	x23, [x20, #0x10]
1009b6c08:     	ldr	x8, [x23, #0x28]
1009b6c0c:     	add	x8, x8, #0x160
1009b6c10:     	ldar	w8, [x8]
1009b6c14:     	cbnz	w8, 0x1009b6c24 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xa58>
1009b6c18:     	add	x8, x23, #0x78
1009b6c1c:     	ldar	w8, [x8]
1009b6c20:     	cbz	w8, 0x1009b6c34 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xa68>
1009b6c24:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1009b6c28:     	tbz	w0, #0x1f, 0x1009b6c34 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xa68>
1009b6c2c:     	ldur	x28, [x20, #0x60]
1009b6c30:     	cbnz	x28, 0x1009b6fe8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe1c>
1009b6c34:     	add	x8, x23, #0x68
1009b6c38:     	ldar	w8, [x8]
1009b6c3c:     	cbz	w8, 0x1009b6724 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x558>
1009b6c40:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1009b6c44:     	mov	x0, x20
1009b6c48:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1009b6c4c:     	b	0x1009b6724 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x558>
1009b6c50:     	ldr	x24, [sp, #0x48]
1009b6c54:     	ldur	q0, [x20, #0x68]
1009b6c58:     	str	q0, [sp, #0x10]
1009b6c5c:     	stp	xzr, xzr, [x20, #0x60]
1009b6c60:     	stur	xzr, [x20, #0x70]
1009b6c64:     	ldr	x8, [x23]
1009b6c68:     	subs	x8, x8, #0x1
1009b6c6c:     	str	x8, [x23]
1009b6c70:     	b.ne	0x1009b6c84 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xab8>
1009b6c74:     	ldr	x8, [x23, #0x8]
1009b6c78:     	ldr	x8, [x8, #0x30]
1009b6c7c:     	mov	x0, x23
1009b6c80:     	blr	x8
1009b6c84:     	cbz	x24, 0x1009b6ca8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xadc>
1009b6c88:     	ldr	x8, [x24]
1009b6c8c:     	subs	x8, x8, #0x1
1009b6c90:     	str	x8, [x24]
1009b6c94:     	b.ne	0x1009b6ca8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xadc>
1009b6c98:     	ldr	x8, [x24, #0x8]
1009b6c9c:     	ldr	x8, [x8, #0x30]
1009b6ca0:     	mov	x0, x24
1009b6ca4:     	blr	x8
1009b6ca8:     	cbz	x26, 0x1009b6ffc <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe30>
1009b6cac:     	ldr	x8, [x26]
1009b6cb0:     	subs	x8, x8, #0x1
1009b6cb4:     	str	x8, [x26]
1009b6cb8:     	b.ne	0x1009b6ffc <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe30>
1009b6cbc:     	ldr	x8, [x26, #0x8]
1009b6cc0:     	ldr	x8, [x8, #0x30]
1009b6cc4:     	mov	x0, x26
1009b6cc8:     	blr	x8
1009b6ccc:     	b	0x1009b6ffc <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe30>
1009b6cd0:     	ldr	x28, [x20, #0x60]
1009b6cd4:     	ldur	q0, [x20, #0x68]
1009b6cd8:     	str	q0, [sp, #0x10]
1009b6cdc:     	stp	xzr, xzr, [x20, #0x60]
1009b6ce0:     	stp	x24, x26, [sp, #0x38]
1009b6ce4:     	stur	xzr, [x20, #0x70]
1009b6ce8:     	b	0x1009b6da4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xbd8>
1009b6cec:     	ldr	x28, [x20, #0x60]
1009b6cf0:     	ldur	q0, [x20, #0x68]
1009b6cf4:     	str	q0, [sp, #0x10]
1009b6cf8:     	stp	xzr, xzr, [x20, #0x60]
1009b6cfc:     	stur	xzr, [x20, #0x70]
1009b6d00:     	ldr	x8, [x23]
1009b6d04:     	subs	x8, x8, #0x1
1009b6d08:     	str	x8, [x23]
1009b6d0c:     	ldr	x24, [sp, #0x48]
1009b6d10:     	b.ne	0x1009b6d24 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xb58>
1009b6d14:     	ldr	x8, [x23, #0x8]
1009b6d18:     	ldr	x8, [x8, #0x30]
1009b6d1c:     	mov	x0, x23
1009b6d20:     	blr	x8
1009b6d24:     	stp	x24, x26, [sp, #0x38]
1009b6d28:     	b	0x1009b6ffc <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe30>
1009b6d2c:     	mov	x23, x28
1009b6d30:     	ldr	x28, [x20, #0x60]
1009b6d34:     	ldur	q0, [x20, #0x68]
1009b6d38:     	str	q0, [sp, #0x10]
1009b6d3c:     	stp	xzr, xzr, [x20, #0x60]
1009b6d40:     	stur	xzr, [x20, #0x70]
1009b6d44:     	ldr	x8, [x25]
1009b6d48:     	subs	x8, x8, #0x1
1009b6d4c:     	str	x8, [x25]
1009b6d50:     	b.ne	0x1009b6d64 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xb98>
1009b6d54:     	ldr	x8, [x25, #0x8]
1009b6d58:     	ldr	x8, [x8, #0x30]
1009b6d5c:     	mov	x0, x25
1009b6d60:     	blr	x8
1009b6d64:     	ldr	x8, [x24]
1009b6d68:     	subs	x8, x8, #0x1
1009b6d6c:     	str	x8, [x24]
1009b6d70:     	b.ne	0x1009b6d9c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xbd0>
1009b6d74:     	cmp	w23, #0x0
1009b6d78:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b6d7c:     	ldr	x8, [x8, #0x380]
1009b6d80:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b6d84:     	ldr	x9, [x9, #0x3a0]
1009b6d88:     	csel	x8, x9, x8, ne
1009b6d8c:     	ldr	x8, [x8, #0x8]
1009b6d90:     	ldr	x8, [x8, #0x30]
1009b6d94:     	mov	x0, x24
1009b6d98:     	blr	x8
1009b6d9c:     	ldr	x8, [sp, #0x48]
1009b6da0:     	stp	x8, x26, [sp, #0x38]
1009b6da4:     	ldp	x24, x25, [sp, #0x20]
1009b6da8:     	b	0x1009b7000 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe34>
1009b6dac:     	mov	x0, x24
1009b6db0:     	bl	0x1024ad038 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields.cold.2>
1009b6db4:     	b	0x1009b70e8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xf1c>
1009b6db8:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1009b6dbc:     	add	x0, x0, #0x9c7
1009b6dc0:     	mov	x1, x25
1009b6dc4:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
1009b6dc8:     	mov	x0, x20
1009b6dcc:     	bl	0x1009b4e04 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
1009b6dd0:     	ldr	x24, [sp, #0x20]
1009b6dd4:     	tbz	w0, #0x0, 0x1009b6e0c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xc40>
1009b6dd8:     	ldr	x8, [x24]
1009b6ddc:     	add	x8, x8, #0x1
1009b6de0:     	str	x8, [x24]
1009b6de4:     	ldr	x8, [x25]
1009b6de8:     	subs	x8, x8, #0x1
1009b6dec:     	str	x8, [x25]
1009b6df0:     	b.eq	0x1009b6e28 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xc5c>
1009b6df4:     	ldr	x8, [x24]
1009b6df8:     	subs	x8, x8, #0x1
1009b6dfc:     	str	x8, [x24]
1009b6e00:     	b.eq	0x1009b6e48 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xc7c>
1009b6e04:     	cbnz	x23, 0x1009b6e5c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xc90>
1009b6e08:     	b	0x1009b6e7c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xcb0>
1009b6e0c:     	ldr	x28, [x20, #0x60]
1009b6e10:     	ldur	q0, [x20, #0x68]
1009b6e14:     	str	q0, [sp, #0x10]
1009b6e18:     	stp	xzr, xzr, [x20, #0x60]
1009b6e1c:     	str	x23, [sp, #0x30]
1009b6e20:     	stur	xzr, [x20, #0x70]
1009b6e24:     	b	0x1009b7000 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe34>
1009b6e28:     	ldr	x8, [x25, #0x8]
1009b6e2c:     	ldr	x8, [x8, #0x30]
1009b6e30:     	mov	x0, x25
1009b6e34:     	blr	x8
1009b6e38:     	ldr	x8, [x24]
1009b6e3c:     	subs	x8, x8, #0x1
1009b6e40:     	str	x8, [x24]
1009b6e44:     	b.ne	0x1009b6e04 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xc38>
1009b6e48:     	ldr	x8, [x24, #0x8]
1009b6e4c:     	ldr	x8, [x8, #0x30]
1009b6e50:     	mov	x0, x24
1009b6e54:     	blr	x8
1009b6e58:     	cbz	x23, 0x1009b6e7c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xcb0>
1009b6e5c:     	ldr	x8, [x23]
1009b6e60:     	subs	x8, x8, #0x1
1009b6e64:     	str	x8, [x23]
1009b6e68:     	b.ne	0x1009b6e7c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xcb0>
1009b6e6c:     	ldr	x8, [x23, #0x8]
1009b6e70:     	ldr	x8, [x8, #0x30]
1009b6e74:     	mov	x0, x23
1009b6e78:     	blr	x8
1009b6e7c:     	cbz	x28, 0x1009b6ea0 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xcd4>
1009b6e80:     	ldr	x8, [x28]
1009b6e84:     	subs	x8, x8, #0x1
1009b6e88:     	str	x8, [x28]
1009b6e8c:     	b.ne	0x1009b6ea0 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xcd4>
1009b6e90:     	ldr	x8, [x28, #0x8]
1009b6e94:     	ldr	x8, [x8, #0x30]
1009b6e98:     	mov	x0, x28
1009b6e9c:     	blr	x8
1009b6ea0:     	ldr	x0, [sp, #0x40]
1009b6ea4:     	cbz	x0, 0x1009b6ec4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xcf8>
1009b6ea8:     	ldr	x8, [x0]
1009b6eac:     	subs	x8, x8, #0x1
1009b6eb0:     	str	x8, [x0]
1009b6eb4:     	b.ne	0x1009b6ec4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xcf8>
1009b6eb8:     	ldr	x8, [x0, #0x8]
1009b6ebc:     	ldr	x8, [x8, #0x30]
1009b6ec0:     	blr	x8
1009b6ec4:     	mov	w0, #0x1                ; =1
1009b6ec8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1009b6ecc:     	mov	x22, x0
1009b6ed0:     	ldr	x1, [sp, #0x10]
1009b6ed4:     	mov	x2, x24
1009b6ed8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009b6edc:     	ldr	x8, [x24]
1009b6ee0:     	subs	x8, x8, #0x1
1009b6ee4:     	str	x8, [x24]
1009b6ee8:     	b.eq	0x1009b6ef4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xd28>
1009b6eec:     	mov	x0, x22
1009b6ef0:     	b	0x1009b65b8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x3ec>
1009b6ef4:     	ldr	x8, [x24, #0x8]
1009b6ef8:     	ldr	x8, [x8, #0x30]
1009b6efc:     	mov	x0, x24
1009b6f00:     	blr	x8
1009b6f04:     	mov	x0, x22
1009b6f08:     	b	0x1009b65b8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x3ec>
1009b6f0c:     	ldur	x0, [x20, #0x60]
1009b6f10:     	cbz	x0, 0x1009b6f30 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xd64>
1009b6f14:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b6f18:     	ldr	x8, [x8, #0x198]
1009b6f1c:     	ldr	x1, [x8]
1009b6f20:     	bl	0x1009b4f1c <_EXCEPTION_MATCH_BOOL_SINGLE>
1009b6f24:     	cbz	w0, 0x1009b70fc <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xf30>
1009b6f28:     	mov	x0, x20
1009b6f2c:     	bl	0x1009b7130 <_CLEAR_ERROR_OCCURRED>
1009b6f30:     	mov	w8, #0x2                ; =2
1009b6f34:     	stp	x8, xzr, [sp]
1009b6f38:     	b	0x1009b6f6c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xda0>
1009b6f3c:     	ldur	x0, [x20, #0x60]
1009b6f40:     	cbz	x0, 0x1009b6f60 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xd94>
1009b6f44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b6f48:     	ldr	x8, [x8, #0x198]
1009b6f4c:     	ldr	x1, [x8]
1009b6f50:     	bl	0x1009b4f1c <_EXCEPTION_MATCH_BOOL_SINGLE>
1009b6f54:     	cbz	w0, 0x1009b70fc <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xf30>
1009b6f58:     	mov	x0, x20
1009b6f5c:     	bl	0x1009b7130 <_CLEAR_ERROR_OCCURRED>
1009b6f60:     	mov	w8, #0x1                ; =1
1009b6f64:     	mov	w9, #0x2                ; =2
1009b6f68:     	stp	x9, x8, [sp]
1009b6f6c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1009b6f70:     	add	x0, x0, #0xa98
1009b6f74:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1009b6f78:     	mov	x26, #0x0               ; =0
1009b6f7c:     	b	0x1009b6fb0 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xde4>
1009b6f80:     	ldr	x8, [x0]
1009b6f84:     	subs	x8, x8, #0x1
1009b6f88:     	str	x8, [x0]
1009b6f8c:     	b.ne	0x1009b6f9c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xdd0>
1009b6f90:     	ldr	x8, [x0, #0x8]
1009b6f94:     	ldr	x8, [x8, #0x30]
1009b6f98:     	blr	x8
1009b6f9c:     	mov	w8, #0x2                ; =2
1009b6fa0:     	str	x8, [sp]
1009b6fa4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1009b6fa8:     	add	x0, x0, #0xaca
1009b6fac:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1009b6fb0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009b6fb4:     	ldr	x8, [x8, #0x1e8]
1009b6fb8:     	ldr	x28, [x8]
1009b6fbc:     	ldr	x8, [x28]
1009b6fc0:     	add	x8, x8, #0x1
1009b6fc4:     	str	x8, [x28]
1009b6fc8:     	movi.2d	v0, #0000000000000000
1009b6fcc:     	mov.d	v0[0], x0
1009b6fd0:     	str	q0, [sp, #0x10]
1009b6fd4:     	b	0x1009b7114 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xf48>
1009b6fd8:     	str	xzr, [x20, #0x90]
1009b6fdc:     	mov	x0, x20
1009b6fe0:     	bl	0x1009b4f5c <_SET_CURRENT_EXCEPTION_TYPE0>
1009b6fe4:     	ldr	x28, [x20, #0x60]
1009b6fe8:     	ldur	q0, [x20, #0x68]
1009b6fec:     	str	q0, [sp, #0x10]
1009b6ff0:     	stp	xzr, xzr, [x20, #0x60]
1009b6ff4:     	stp	x24, x26, [sp, #0x38]
1009b6ff8:     	stur	xzr, [x20, #0x70]
1009b6ffc:     	ldr	x24, [sp, #0x20]
1009b7000:     	ldr	x8, [x25]
1009b7004:     	subs	x8, x8, #0x1
1009b7008:     	str	x8, [x25]
1009b700c:     	b.eq	0x1009b702c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe60>
1009b7010:     	ldr	x8, [x24]
1009b7014:     	subs	x8, x8, #0x1
1009b7018:     	str	x8, [x24]
1009b701c:     	b.eq	0x1009b704c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe80>
1009b7020:     	ldr	x0, [sp, #0x30]
1009b7024:     	cbnz	x0, 0x1009b7064 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe98>
1009b7028:     	b	0x1009b7080 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xeb4>
1009b702c:     	ldr	x8, [x25, #0x8]
1009b7030:     	ldr	x8, [x8, #0x30]
1009b7034:     	mov	x0, x25
1009b7038:     	blr	x8
1009b703c:     	ldr	x8, [x24]
1009b7040:     	subs	x8, x8, #0x1
1009b7044:     	str	x8, [x24]
1009b7048:     	b.ne	0x1009b7020 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe54>
1009b704c:     	ldr	x8, [x24, #0x8]
1009b7050:     	ldr	x8, [x8, #0x30]
1009b7054:     	mov	x0, x24
1009b7058:     	blr	x8
1009b705c:     	ldr	x0, [sp, #0x30]
1009b7060:     	cbz	x0, 0x1009b7080 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xeb4>
1009b7064:     	ldr	x8, [x0]
1009b7068:     	subs	x8, x8, #0x1
1009b706c:     	str	x8, [x0]
1009b7070:     	b.ne	0x1009b7080 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xeb4>
1009b7074:     	ldr	x8, [x0, #0x8]
1009b7078:     	ldr	x8, [x8, #0x30]
1009b707c:     	blr	x8
1009b7080:     	ldp	x0, x24, [sp, #0x38]
1009b7084:     	cbz	x0, 0x1009b70a4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xed8>
1009b7088:     	ldr	x8, [x0]
1009b708c:     	subs	x8, x8, #0x1
1009b7090:     	str	x8, [x0]
1009b7094:     	b.ne	0x1009b70a4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xed8>
1009b7098:     	ldr	x8, [x0, #0x8]
1009b709c:     	ldr	x8, [x8, #0x30]
1009b70a0:     	blr	x8
1009b70a4:     	ldr	q0, [sp, #0x10]
1009b70a8:     	fmov	x25, d0
1009b70ac:     	mov.d	x23, v0[1]
1009b70b0:     	cbz	x24, 0x1009b70d4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xf08>
1009b70b4:     	ldr	x8, [x24]
1009b70b8:     	subs	x8, x8, #0x1
1009b70bc:     	str	x8, [x24]
1009b70c0:     	b.ne	0x1009b70d4 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xf08>
1009b70c4:     	ldr	x8, [x24, #0x8]
1009b70c8:     	ldr	x8, [x8, #0x30]
1009b70cc:     	mov	x0, x24
1009b70d0:     	blr	x8
1009b70d4:     	mov	w1, #0x1e               ; =30
1009b70d8:     	cbnz	x23, 0x1009b6340 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x174>
1009b70dc:     	b	0x1009b6394 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0x1c8>
1009b70e0:     	mov	x0, x23
1009b70e4:     	bl	0x1024acfc8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields.cold.1>
1009b70e8:     	ldr	x28, [x20, #0x60]
1009b70ec:     	ldur	q0, [x20, #0x68]
1009b70f0:     	str	q0, [sp, #0x10]
1009b70f4:     	stp	xzr, xzr, [x20, #0x60]
1009b70f8:     	b	0x1009b6ff8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xe2c>
1009b70fc:     	mov	x26, #0x0               ; =0
1009b7100:     	ldr	x28, [x20, #0x60]
1009b7104:     	ldur	q0, [x20, #0x68]
1009b7108:     	str	q0, [sp, #0x10]
1009b710c:     	stp	xzr, xzr, [x20, #0x60]
1009b7110:     	stur	xzr, [x20, #0x70]
1009b7114:     	ldr	x25, [sp, #0x28]
1009b7118:     	ldr	x24, [sp, #0x48]
1009b711c:     	ldr	x8, [x23]
1009b7120:     	subs	x8, x8, #0x1
1009b7124:     	str	x8, [x23]
1009b7128:     	b.ne	0x1009b6c84 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xab8>
1009b712c:     	b	0x1009b6c74 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields+0xaa8>

00000001024acfc8 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields.cold.1>:
1024acfc8:     	sub	sp, sp, #0x30
1024acfcc:     	stp	x20, x19, [sp, #0x10]
1024acfd0:     	stp	x29, x30, [sp, #0x20]
1024acfd4:     	add	x29, sp, #0x20
1024acfd8:     	mov	x19, x0
1024acfdc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024acfe0:     	ldr	x8, [x8, #0x1c0]
1024acfe4:     	ldr	x0, [x8]
1024acfe8:     	ldr	x8, [x1, #0x18]
1024acfec:     	str	x8, [sp]
1024acff0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1024acff4:     	add	x1, x1, #0x981
1024acff8:     	bl	0x102592940 <dyld_stub_binder+0x102592940>
1024acffc:     	ldr	x8, [x19]
1024ad000:     	subs	x8, x8, #0x1
1024ad004:     	str	x8, [x19]
1024ad008:     	b.eq	0x1024ad01c <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields.cold.1+0x54>
1024ad00c:     	ldp	x29, x30, [sp, #0x20]
1024ad010:     	ldp	x20, x19, [sp, #0x10]
1024ad014:     	add	sp, sp, #0x30
1024ad018:     	ret
1024ad01c:     	ldr	x8, [x19, #0x8]
1024ad020:     	ldr	x1, [x8, #0x30]
1024ad024:     	mov	x0, x19
1024ad028:     	ldp	x29, x30, [sp, #0x20]
1024ad02c:     	ldp	x20, x19, [sp, #0x10]
1024ad030:     	add	sp, sp, #0x30
1024ad034:     	br	x1

00000001024ad038 <_impl_backend$services$custom_provider_media_contract$$$function__2_asset_form_fields.cold.2>:
1024ad038:     	sub	sp, sp, #0x20
1024ad03c:     	stp	x29, x30, [sp, #0x10]
1024ad040:     	add	x29, sp, #0x10
1024ad044:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024ad048:     	ldr	x8, [x8, #0x1c0]
1024ad04c:     	ldr	x8, [x8]
1024ad050:     	ldr	x9, [x0, #0x8]
1024ad054:     	ldr	x9, [x9, #0x18]
1024ad058:     	str	x9, [sp]
1024ad05c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1024ad060:     	add	x1, x1, #0xa73
1024ad064:     	mov	x0, x8
1024ad068:     	bl	0x102592940 <dyld_stub_binder+0x102592940>
1024ad06c:     	ldp	x29, x30, [sp, #0x10]
1024ad070:     	add	sp, sp, #0x20
1024ad074:     	ret

