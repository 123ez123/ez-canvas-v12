; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.cli_provider_text_stream
; NOT original source code.

00000001007dce38 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame>:
1007dce38:     	sub	sp, sp, #0x90
1007dce3c:     	stp	x26, x25, [sp, #0x40]
1007dce40:     	stp	x24, x23, [sp, #0x50]
1007dce44:     	stp	x22, x21, [sp, #0x60]
1007dce48:     	stp	x20, x19, [sp, #0x70]
1007dce4c:     	stp	x29, x30, [sp, #0x80]
1007dce50:     	add	x29, sp, #0x80
1007dce54:     	mov	x20, x0
1007dce58:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007dce5c:     	ldr	x8, [x8, #0x10]
1007dce60:     	ldr	x8, [x8]
1007dce64:     	str	x8, [sp, #0x38]
1007dce68:     	ldr	x19, [x2]
1007dce6c:     	stp	xzr, xzr, [sp, #0x10]
1007dce70:     	str	xzr, [sp, #0x20]
1007dce74:     	adrp	x25, 0x102603000 <_mod_consts+0x598>
1007dce78:     	ldr	x21, [x25, #0xbd8]
1007dce7c:     	cbz	x21, 0x1007dcebc <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x84>
1007dce80:     	ldr	x8, [x21]
1007dce84:     	cmp	x8, #0x2
1007dce88:     	b.lt	0x1007dce98 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x60>
1007dce8c:     	sub	x8, x8, #0x1
1007dce90:     	str	x8, [x21]
1007dce94:     	b	0x1007dcebc <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x84>
1007dce98:     	ldr	x9, [x21, #0x10]
1007dce9c:     	cbz	x9, 0x1007dcee4 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0xac>
1007dcea0:     	subs	x8, x8, #0x1
1007dcea4:     	str	x8, [x21]
1007dcea8:     	b.ne	0x1007dcebc <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x84>
1007dceac:     	ldr	x8, [x21, #0x8]
1007dceb0:     	ldr	x8, [x8, #0x30]
1007dceb4:     	mov	x0, x21
1007dceb8:     	blr	x8
1007dcebc:     	adrp	x22, 0x102603000 <_mod_consts+0x598>
1007dcec0:     	add	x22, x22, #0xb98
1007dcec4:     	ldr	x1, [x22]
1007dcec8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007dcecc:     	ldr	x2, [x8, #0xaa0]
1007dced0:     	mov	x0, x20
1007dced4:     	mov	w3, #0x8                ; =8
1007dced8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007dcedc:     	mov	x21, x0
1007dcee0:     	str	x0, [x22, #0x40]
1007dcee4:     	ldr	x9, [x20, #0x38]
1007dcee8:     	add	x10, x21, #0x58
1007dceec:     	ldr	x8, [x9, #0x8]
1007dcef0:     	str	x8, [x21, #0x88]
1007dcef4:     	str	x10, [x9, #0x8]
1007dcef8:     	cbz	x8, 0x1007dcf44 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x10c>
1007dcefc:     	ldrb	w9, [x8, #0x45]
1007dcf00:     	cmp	w9, #0x1
1007dcf04:     	b.eq	0x1007dcf24 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0xec>
1007dcf08:     	ldr	x9, [x8, #0x38]
1007dcf0c:     	ldr	x10, [x8, #0x20]
1007dcf10:     	ldrsw	x11, [x10, #0xa8]
1007dcf14:     	add	x10, x10, x11, lsl #1
1007dcf18:     	add	x10, x10, #0xb8
1007dcf1c:     	cmp	x9, x10
1007dcf20:     	b.lo	0x1007dcf44 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x10c>
1007dcf24:     	ldr	x9, [x21, #0x80]
1007dcf28:     	cbz	x9, 0x1007dcf44 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x10c>
1007dcf2c:     	ldr	x8, [x8, #0x28]
1007dcf30:     	str	x8, [x9, #0x10]
1007dcf34:     	cbz	x8, 0x1007dcf44 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x10c>
1007dcf38:     	ldr	x9, [x8]
1007dcf3c:     	add	x9, x9, #0x1
1007dcf40:     	str	x9, [x8]
1007dcf44:     	str	wzr, [x21, #0x40]
1007dcf48:     	ldr	x8, [x21]
1007dcf4c:     	add	x8, x8, #0x1
1007dcf50:     	str	x8, [x21]
1007dcf54:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007dcf58:     	ldr	x22, [x8, #0xc48]
1007dcf5c:     	bl	0x1007dd3bc <_module_var_accessor_backend$services$cli_provider_text_stream$json>
1007dcf60:     	cbz	x0, 0x1007dd1b0 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x378>
1007dcf64:     	mov	x1, x0
1007dcf68:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007dcf6c:     	ldr	x2, [x8, #0xc58]
1007dcf70:     	mov	x0, x20
1007dcf74:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007dcf78:     	cbz	x0, 0x1007dd160 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x328>
1007dcf7c:     	mov	x24, x0
1007dcf80:     	mov	w8, #0xb                ; =11
1007dcf84:     	str	w8, [x21, #0x28]
1007dcf88:     	str	x19, [sp, #0x30]
1007dcf8c:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007dcf90:     	add	x8, x8, #0xc60
1007dcf94:     	ldp	x9, x4, [x8]
1007dcf98:     	add	x2, sp, #0x30
1007dcf9c:     	add	x3, x9, #0x18
1007dcfa0:     	mov	x0, x20
1007dcfa4:     	mov	x1, x24
1007dcfa8:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
1007dcfac:     	mov	x23, x0
1007dcfb0:     	ldr	x8, [x24]
1007dcfb4:     	subs	x8, x8, #0x1
1007dcfb8:     	str	x8, [x24]
1007dcfbc:     	b.eq	0x1007dcfc8 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x190>
1007dcfc0:     	cbnz	x23, 0x1007dcfdc <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x1a4>
1007dcfc4:     	b	0x1007dd160 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x328>
1007dcfc8:     	ldr	x8, [x24, #0x8]
1007dcfcc:     	ldr	x8, [x8, #0x30]
1007dcfd0:     	mov	x0, x24
1007dcfd4:     	blr	x8
1007dcfd8:     	cbz	x23, 0x1007dd160 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x328>
1007dcfdc:     	mov	x0, x22
1007dcfe0:     	mov	x1, x23
1007dcfe4:     	bl	0x102423708 <_BINARY_OPERATION_ADD_OBJECT_UNICODE_OBJECT>
1007dcfe8:     	mov	x22, x0
1007dcfec:     	ldr	x8, [x23]
1007dcff0:     	subs	x8, x8, #0x1
1007dcff4:     	str	x8, [x23]
1007dcff8:     	b.eq	0x1007dd004 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x1cc>
1007dcffc:     	cbnz	x22, 0x1007dd018 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x1e0>
1007dd000:     	b	0x1007dd160 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x328>
1007dd004:     	ldr	x8, [x23, #0x8]
1007dd008:     	ldr	x8, [x8, #0x30]
1007dd00c:     	mov	x0, x23
1007dd010:     	blr	x8
1007dd014:     	cbz	x22, 0x1007dd160 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x328>
1007dd018:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007dd01c:     	ldr	x1, [x8, #0xc70]
1007dd020:     	mov	x0, x22
1007dd024:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
1007dd028:     	mov	x23, x0
1007dd02c:     	ldr	x8, [x22]
1007dd030:     	subs	x8, x8, #0x1
1007dd034:     	str	x8, [x22]
1007dd038:     	b.eq	0x1007dd044 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x20c>
1007dd03c:     	cbnz	x23, 0x1007dd058 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x220>
1007dd040:     	b	0x1007dd160 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x328>
1007dd044:     	ldr	x8, [x22, #0x8]
1007dd048:     	ldr	x8, [x8, #0x30]
1007dd04c:     	mov	x0, x22
1007dd050:     	blr	x8
1007dd054:     	cbz	x23, 0x1007dd160 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x328>
1007dd058:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007dd05c:     	ldr	x2, [x8, #0xc78]
1007dd060:     	mov	x0, x20
1007dd064:     	mov	x1, x23
1007dd068:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007dd06c:     	mov	x22, x0
1007dd070:     	ldr	x8, [x23]
1007dd074:     	subs	x8, x8, #0x1
1007dd078:     	str	x8, [x23]
1007dd07c:     	b.eq	0x1007dd088 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x250>
1007dd080:     	cbnz	x22, 0x1007dd09c <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x264>
1007dd084:     	b	0x1007dd160 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x328>
1007dd088:     	ldr	x8, [x23, #0x8]
1007dd08c:     	ldr	x8, [x8, #0x30]
1007dd090:     	mov	x0, x23
1007dd094:     	blr	x8
1007dd098:     	cbz	x22, 0x1007dd160 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x328>
1007dd09c:     	mov	w8, #0xb                ; =11
1007dd0a0:     	str	w8, [x21, #0x28]
1007dd0a4:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007dd0a8:     	ldr	x2, [x8, #0xc80]
1007dd0ac:     	mov	x0, x20
1007dd0b0:     	mov	x1, x22
1007dd0b4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007dd0b8:     	ldr	x8, [x22]
1007dd0bc:     	subs	x8, x8, #0x1
1007dd0c0:     	str	x8, [x22]
1007dd0c4:     	b.ne	0x1007dd0e0 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x2a8>
1007dd0c8:     	ldr	x8, [x22, #0x8]
1007dd0cc:     	ldr	x8, [x8, #0x30]
1007dd0d0:     	mov	x23, x0
1007dd0d4:     	mov	x0, x22
1007dd0d8:     	blr	x8
1007dd0dc:     	mov	x0, x23
1007dd0e0:     	cbz	x0, 0x1007dd160 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x328>
1007dd0e4:     	ldr	x8, [x20, #0x38]
1007dd0e8:     	ldr	x9, [x8, #0x8]
1007dd0ec:     	ldp	x20, x9, [x9, #0x28]
1007dd0f0:     	str	x9, [x8, #0x8]
1007dd0f4:     	mov	w8, #-0x1               ; =-1
1007dd0f8:     	str	w8, [x20, #0x40]
1007dd0fc:     	ldr	x8, [x20, #0x10]
1007dd100:     	cbz	x8, 0x1007dd130 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x2f8>
1007dd104:     	str	xzr, [x20, #0x10]
1007dd108:     	ldr	x9, [x8]
1007dd10c:     	subs	x9, x9, #0x1
1007dd110:     	str	x9, [x8]
1007dd114:     	b.ne	0x1007dd130 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x2f8>
1007dd118:     	ldr	x9, [x8, #0x8]
1007dd11c:     	ldr	x9, [x9, #0x30]
1007dd120:     	mov	x21, x0
1007dd124:     	mov	x0, x8
1007dd128:     	blr	x9
1007dd12c:     	mov	x0, x21
1007dd130:     	ldr	x8, [x20]
1007dd134:     	subs	x8, x8, #0x1
1007dd138:     	str	x8, [x20]
1007dd13c:     	b.ne	0x1007dd158 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x320>
1007dd140:     	ldr	x8, [x20, #0x8]
1007dd144:     	ldr	x8, [x8, #0x30]
1007dd148:     	mov	x21, x0
1007dd14c:     	mov	x0, x20
1007dd150:     	blr	x8
1007dd154:     	mov	x0, x21
1007dd158:     	str	xzr, [x20, #0x88]
1007dd15c:     	b	0x1007dd308 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x4d0>
1007dd160:     	ldr	q0, [x20, #0x60]
1007dd164:     	str	q0, [sp, #0x10]
1007dd168:     	ldr	x22, [x20, #0x70]
1007dd16c:     	str	x22, [sp, #0x20]
1007dd170:     	stp	xzr, xzr, [x20, #0x68]
1007dd174:     	str	xzr, [x20, #0x60]
1007dd178:     	cbz	x22, 0x1007dd1cc <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x394>
1007dd17c:     	ldr	x8, [x22, #0x18]
1007dd180:     	cmp	x8, x21
1007dd184:     	b.eq	0x1007dd20c <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x3d4>
1007dd188:     	mov	x0, x21
1007dd18c:     	mov	w1, #0xb                ; =11
1007dd190:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007dd194:     	str	x22, [x0, #0x10]
1007dd198:     	ldr	x8, [x22]
1007dd19c:     	add	x8, x8, #0x1
1007dd1a0:     	str	x8, [x22]
1007dd1a4:     	ldr	x8, [sp, #0x20]
1007dd1a8:     	cbnz	x8, 0x1007dd1e0 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x3a8>
1007dd1ac:     	b	0x1007dd208 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x3d0>
1007dd1b0:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007dd1b4:     	ldr	x2, [x8, #0xc50]
1007dd1b8:     	add	x1, sp, #0x10
1007dd1bc:     	mov	x0, x20
1007dd1c0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007dd1c4:     	ldr	x22, [sp, #0x20]
1007dd1c8:     	cbnz	x22, 0x1007dd17c <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x344>
1007dd1cc:     	mov	x0, x21
1007dd1d0:     	mov	w1, #0xb                ; =11
1007dd1d4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007dd1d8:     	ldr	x8, [sp, #0x20]
1007dd1dc:     	cbz	x8, 0x1007dd208 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x3d0>
1007dd1e0:     	ldr	x9, [x8]
1007dd1e4:     	subs	x9, x9, #0x1
1007dd1e8:     	str	x9, [x8]
1007dd1ec:     	b.ne	0x1007dd208 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x3d0>
1007dd1f0:     	ldr	x9, [x8, #0x8]
1007dd1f4:     	ldr	x9, [x9, #0x30]
1007dd1f8:     	mov	x22, x0
1007dd1fc:     	mov	x0, x8
1007dd200:     	blr	x9
1007dd204:     	mov	x0, x22
1007dd208:     	str	x0, [sp, #0x20]
1007dd20c:     	str	x19, [sp]
1007dd210:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007dd214:     	add	x1, x1, #0xb26
1007dd218:     	mov	x0, x21
1007dd21c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007dd220:     	ldr	x0, [x25, #0xbd8]
1007dd224:     	cmp	x21, x0
1007dd228:     	b.ne	0x1007dd24c <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x414>
1007dd22c:     	ldr	x8, [x0]
1007dd230:     	subs	x8, x8, #0x1
1007dd234:     	str	x8, [x0]
1007dd238:     	b.ne	0x1007dd248 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x410>
1007dd23c:     	ldr	x8, [x0, #0x8]
1007dd240:     	ldr	x8, [x8, #0x30]
1007dd244:     	blr	x8
1007dd248:     	str	xzr, [x25, #0xbd8]
1007dd24c:     	ldr	x8, [x20, #0x38]
1007dd250:     	ldr	x9, [x8, #0x8]
1007dd254:     	ldp	x21, x9, [x9, #0x28]
1007dd258:     	str	x9, [x8, #0x8]
1007dd25c:     	mov	w8, #-0x1               ; =-1
1007dd260:     	str	w8, [x21, #0x40]
1007dd264:     	ldr	x0, [x21, #0x10]
1007dd268:     	cbz	x0, 0x1007dd280 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x448>
1007dd26c:     	str	xzr, [x21, #0x10]
1007dd270:     	ldr	x8, [x0]
1007dd274:     	subs	x8, x8, #0x1
1007dd278:     	str	x8, [x0]
1007dd27c:     	b.eq	0x1007dd364 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x52c>
1007dd280:     	ldr	x8, [x21]
1007dd284:     	subs	x8, x8, #0x1
1007dd288:     	str	x8, [x21]
1007dd28c:     	b.eq	0x1007dd380 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x548>
1007dd290:     	str	xzr, [x21, #0x88]
1007dd294:     	ldr	x8, [x19]
1007dd298:     	subs	x8, x8, #0x1
1007dd29c:     	str	x8, [x19]
1007dd2a0:     	b.eq	0x1007dd3a4 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x56c>
1007dd2a4:     	ldr	x8, [sp, #0x20]
1007dd2a8:     	ldp	x0, x21, [x20, #0x60]
1007dd2ac:     	ldr	x19, [x20, #0x70]
1007dd2b0:     	ldr	q0, [sp, #0x10]
1007dd2b4:     	str	q0, [x20, #0x60]
1007dd2b8:     	str	x8, [x20, #0x70]
1007dd2bc:     	cbz	x0, 0x1007dd2dc <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x4a4>
1007dd2c0:     	ldr	x8, [x0]
1007dd2c4:     	subs	x8, x8, #0x1
1007dd2c8:     	str	x8, [x0]
1007dd2cc:     	b.ne	0x1007dd2dc <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x4a4>
1007dd2d0:     	ldr	x8, [x0, #0x8]
1007dd2d4:     	ldr	x8, [x8, #0x30]
1007dd2d8:     	blr	x8
1007dd2dc:     	cbz	x21, 0x1007dd300 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x4c8>
1007dd2e0:     	ldr	x8, [x21]
1007dd2e4:     	subs	x8, x8, #0x1
1007dd2e8:     	str	x8, [x21]
1007dd2ec:     	b.ne	0x1007dd300 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x4c8>
1007dd2f0:     	ldr	x8, [x21, #0x8]
1007dd2f4:     	ldr	x8, [x8, #0x30]
1007dd2f8:     	mov	x0, x21
1007dd2fc:     	blr	x8
1007dd300:     	mov	x0, #0x0                ; =0
1007dd304:     	cbz	x19, 0x1007dd330 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x4f8>
1007dd308:     	ldr	x8, [x19]
1007dd30c:     	subs	x8, x8, #0x1
1007dd310:     	str	x8, [x19]
1007dd314:     	b.ne	0x1007dd330 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x4f8>
1007dd318:     	ldr	x8, [x19, #0x8]
1007dd31c:     	ldr	x8, [x8, #0x30]
1007dd320:     	mov	x20, x0
1007dd324:     	mov	x0, x19
1007dd328:     	blr	x8
1007dd32c:     	mov	x0, x20
1007dd330:     	ldr	x8, [sp, #0x38]
1007dd334:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007dd338:     	ldr	x9, [x9, #0x10]
1007dd33c:     	ldr	x9, [x9]
1007dd340:     	cmp	x9, x8
1007dd344:     	b.ne	0x1007dd3b8 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x580>
1007dd348:     	ldp	x29, x30, [sp, #0x80]
1007dd34c:     	ldp	x20, x19, [sp, #0x70]
1007dd350:     	ldp	x22, x21, [sp, #0x60]
1007dd354:     	ldp	x24, x23, [sp, #0x50]
1007dd358:     	ldp	x26, x25, [sp, #0x40]
1007dd35c:     	add	sp, sp, #0x90
1007dd360:     	ret
1007dd364:     	ldr	x8, [x0, #0x8]
1007dd368:     	ldr	x8, [x8, #0x30]
1007dd36c:     	blr	x8
1007dd370:     	ldr	x8, [x21]
1007dd374:     	subs	x8, x8, #0x1
1007dd378:     	str	x8, [x21]
1007dd37c:     	b.ne	0x1007dd290 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x458>
1007dd380:     	ldr	x8, [x21, #0x8]
1007dd384:     	ldr	x8, [x8, #0x30]
1007dd388:     	mov	x0, x21
1007dd38c:     	blr	x8
1007dd390:     	str	xzr, [x21, #0x88]
1007dd394:     	ldr	x8, [x19]
1007dd398:     	subs	x8, x8, #0x1
1007dd39c:     	str	x8, [x19]
1007dd3a0:     	b.ne	0x1007dd2a4 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x46c>
1007dd3a4:     	ldr	x8, [x19, #0x8]
1007dd3a8:     	ldr	x8, [x8, #0x30]
1007dd3ac:     	mov	x0, x19
1007dd3b0:     	blr	x8
1007dd3b4:     	b	0x1007dd2a4 <_impl_backend$services$cli_provider_text_stream$$$function__1__frame+0x46c>
1007dd3b8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001007dd4e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream>:
1007dd4e0:     	sub	sp, sp, #0x1a0
1007dd4e4:     	stp	x28, x27, [sp, #0x140]
1007dd4e8:     	stp	x26, x25, [sp, #0x150]
1007dd4ec:     	stp	x24, x23, [sp, #0x160]
1007dd4f0:     	stp	x22, x21, [sp, #0x170]
1007dd4f4:     	stp	x20, x19, [sp, #0x180]
1007dd4f8:     	stp	x29, x30, [sp, #0x190]
1007dd4fc:     	add	x29, sp, #0x190
1007dd500:     	mov	x23, x2
1007dd504:     	stur	x0, [x29, #-0xc0]
1007dd508:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007dd50c:     	ldr	x8, [x8, #0x10]
1007dd510:     	ldr	x8, [x8]
1007dd514:     	stur	x8, [x29, #-0x60]
1007dd518:     	ldr	x0, [x2]
1007dd51c:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1007dd520:     	str	x0, [sp, #0x90]
1007dd524:     	ldr	x0, [x23, #0x8]
1007dd528:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1007dd52c:     	mov	x28, x0
1007dd530:     	ldr	x0, [x23, #0x10]
1007dd534:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1007dd538:     	mov	x22, x0
1007dd53c:     	ldr	x0, [x23, #0x18]
1007dd540:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1007dd544:     	mov	x21, x0
1007dd548:     	str	x0, [sp, #0xc8]
1007dd54c:     	ldr	x0, [x23, #0x20]
1007dd550:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1007dd554:     	mov	x20, x0
1007dd558:     	ldr	x0, [x23, #0x28]
1007dd55c:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1007dd560:     	mov	x19, x0
1007dd564:     	ldr	x0, [x23, #0x30]
1007dd568:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1007dd56c:     	mov	x27, x0
1007dd570:     	ldr	x0, [x23, #0x38]
1007dd574:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1007dd578:     	mov	x26, x0
1007dd57c:     	ldr	x0, [x23, #0x40]
1007dd580:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1007dd584:     	mov	x25, x0
1007dd588:     	ldr	x0, [x23, #0x48]
1007dd58c:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1007dd590:     	mov	x24, x0
1007dd594:     	ldr	x0, [x23, #0x50]
1007dd598:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1007dd59c:     	ldr	x8, [x25]
1007dd5a0:     	add	x8, x8, #0x1
1007dd5a4:     	str	x8, [x25]
1007dd5a8:     	stp	x26, x25, [sp, #0xb0]
1007dd5ac:     	stp	x25, x26, [x29, #-0xb8]
1007dd5b0:     	ldr	x8, [x26]
1007dd5b4:     	add	x8, x8, #0x1
1007dd5b8:     	str	x8, [x26]
1007dd5bc:     	ldr	x8, [x20]
1007dd5c0:     	add	x8, x8, #0x1
1007dd5c4:     	str	x8, [x20]
1007dd5c8:     	str	x20, [sp, #0x98]
1007dd5cc:     	stp	x20, x21, [x29, #-0xa8]
1007dd5d0:     	mov	x20, x22
1007dd5d4:     	ldr	x22, [sp, #0x90]
1007dd5d8:     	ldr	x8, [x21]
1007dd5dc:     	add	x8, x8, #0x1
1007dd5e0:     	str	x8, [x21]
1007dd5e4:     	ldr	x8, [x28]
1007dd5e8:     	add	x8, x8, #0x1
1007dd5ec:     	str	x8, [x28]
1007dd5f0:     	stp	x28, x24, [x29, #-0x98]
1007dd5f4:     	ldr	x8, [x24]
1007dd5f8:     	add	x8, x8, #0x1
1007dd5fc:     	str	x24, [sp, #0xc0]
1007dd600:     	str	x8, [x24]
1007dd604:     	ldr	x8, [x27]
1007dd608:     	add	x8, x8, #0x1
1007dd60c:     	str	x8, [x27]
1007dd610:     	stp	x19, x27, [sp, #0xa0]
1007dd614:     	stp	x27, x20, [x29, #-0x88]
1007dd618:     	ldr	x8, [x20]
1007dd61c:     	add	x8, x8, #0x1
1007dd620:     	str	x8, [x20]
1007dd624:     	ldr	x8, [x0]
1007dd628:     	add	x8, x8, #0x1
1007dd62c:     	str	x8, [x0]
1007dd630:     	stp	x0, x22, [x29, #-0x78]
1007dd634:     	ldr	x8, [x22]
1007dd638:     	add	x8, x8, #0x1
1007dd63c:     	str	x8, [x22]
1007dd640:     	stur	x19, [x29, #-0x68]
1007dd644:     	ldr	x8, [x19]
1007dd648:     	add	x8, x8, #0x1
1007dd64c:     	adrp	x25, 0x102603000 <_mod_consts+0x598>
1007dd650:     	add	x25, x25, #0xba0
1007dd654:     	str	x8, [x19]
1007dd658:     	mov	x21, x28
1007dd65c:     	mov	x28, x0
1007dd660:     	ldp	x1, x2, [x25, #0xe8]
1007dd664:     	ldr	x3, [x25]
1007dd668:     	adrp	x23, 0x1025d1000 <_global_constants+0x88>
1007dd66c:     	ldr	x7, [x23, #0xaa0]
1007dd670:     	mov	w8, #0xb                ; =11
1007dd674:     	stp	x8, xzr, [sp, #0x10]
1007dd678:     	sub	x8, x29, #0xb8
1007dd67c:     	stp	xzr, x8, [sp]
1007dd680:     	adrp	x0, 0x1007de000 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xb20>
1007dd684:     	add	x0, x0, #0x40
1007dd688:     	mov	x4, #0x0                ; =0
1007dd68c:     	mov	x5, #0x0                ; =0
1007dd690:     	mov	x6, #0x0                ; =0
1007dd694:     	bl	0x102401f44 <_Nuitka_Function_New>
1007dd698:     	mov	x27, x0
1007dd69c:     	ldr	x25, [x25, #0x48]
1007dd6a0:     	cbz	x25, 0x1007dd6e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x200>
1007dd6a4:     	ldr	x8, [x25]
1007dd6a8:     	cmp	x8, #0x2
1007dd6ac:     	b.lt	0x1007dd6bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x1dc>
1007dd6b0:     	sub	x8, x8, #0x1
1007dd6b4:     	str	x8, [x25]
1007dd6b8:     	b	0x1007dd6e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x200>
1007dd6bc:     	ldr	x9, [x25, #0x10]
1007dd6c0:     	cbz	x9, 0x1007dd704 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x224>
1007dd6c4:     	subs	x8, x8, #0x1
1007dd6c8:     	str	x8, [x25]
1007dd6cc:     	b.ne	0x1007dd6e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x200>
1007dd6d0:     	ldr	x8, [x25, #0x8]
1007dd6d4:     	ldr	x8, [x8, #0x30]
1007dd6d8:     	mov	x0, x25
1007dd6dc:     	blr	x8
1007dd6e0:     	adrp	x26, 0x102603000 <_mod_consts+0x598>
1007dd6e4:     	add	x26, x26, #0xba8
1007dd6e8:     	ldr	x1, [x26]
1007dd6ec:     	ldr	x2, [x23, #0xaa0]
1007dd6f0:     	ldur	x0, [x29, #-0xc0]
1007dd6f4:     	mov	w3, #0x68               ; =104
1007dd6f8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007dd6fc:     	mov	x25, x0
1007dd700:     	str	x0, [x26, #0x40]
1007dd704:     	ldur	x8, [x29, #-0xc0]
1007dd708:     	ldr	x9, [x8, #0x38]
1007dd70c:     	add	x10, x25, #0x58
1007dd710:     	ldr	x8, [x9, #0x8]
1007dd714:     	str	x8, [x25, #0x88]
1007dd718:     	str	x10, [x9, #0x8]
1007dd71c:     	cbz	x8, 0x1007dd768 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x288>
1007dd720:     	ldrb	w9, [x8, #0x45]
1007dd724:     	cmp	w9, #0x1
1007dd728:     	b.eq	0x1007dd748 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x268>
1007dd72c:     	ldr	x9, [x8, #0x38]
1007dd730:     	ldr	x10, [x8, #0x20]
1007dd734:     	ldrsw	x11, [x10, #0xa8]
1007dd738:     	add	x10, x10, x11, lsl #1
1007dd73c:     	add	x10, x10, #0xb8
1007dd740:     	cmp	x9, x10
1007dd744:     	b.lo	0x1007dd768 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x288>
1007dd748:     	ldr	x9, [x25, #0x80]
1007dd74c:     	cbz	x9, 0x1007dd768 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x288>
1007dd750:     	ldr	x8, [x8, #0x28]
1007dd754:     	str	x8, [x9, #0x10]
1007dd758:     	cbz	x8, 0x1007dd768 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x288>
1007dd75c:     	ldr	x9, [x8]
1007dd760:     	add	x9, x9, #0x1
1007dd764:     	str	x9, [x8]
1007dd768:     	str	wzr, [x25, #0x40]
1007dd76c:     	ldr	x8, [x25]
1007dd770:     	add	x8, x8, #0x1
1007dd774:     	str	x8, [x25]
1007dd778:     	mov	w8, #0xa1               ; =161
1007dd77c:     	str	w8, [x25, #0x28]
1007dd780:     	ldur	x0, [x29, #-0xc0]
1007dd784:     	mov	x1, x27
1007dd788:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1007dd78c:     	mov	x26, x0
1007dd790:     	cbz	x0, 0x1007dd964 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x484>
1007dd794:     	mov	x19, x22
1007dd798:     	stp	x27, x28, [sp, #0x80]
1007dd79c:     	adrp	x22, 0x102603000 <_mod_consts+0x598>
1007dd7a0:     	add	x22, x22, #0xc88
1007dd7a4:     	ldp	x23, x28, [x22, #0x10]
1007dd7a8:     	mov	w0, #0x4                ; =4
1007dd7ac:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007dd7b0:     	mov	x27, x0
1007dd7b4:     	mov	x1, x23
1007dd7b8:     	mov	x2, x28
1007dd7bc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007dd7c0:     	ldp	x1, x2, [x22, #0x20]
1007dd7c4:     	mov	x0, x27
1007dd7c8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007dd7cc:     	ldr	x1, [x22]
1007dd7d0:     	mov	x0, x27
1007dd7d4:     	mov	x2, x26
1007dd7d8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007dd7dc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007dd7e0:     	add	x8, x8, #0xf78
1007dd7e4:     	ldr	x28, [x8, #0x230]
1007dd7e8:     	ldur	x0, [x29, #-0xc0]
1007dd7ec:     	mov	x1, x26
1007dd7f0:     	mov	x2, x28
1007dd7f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007dd7f8:     	cbz	x0, 0x1007dd9bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x4dc>
1007dd7fc:     	mov	x23, x0
1007dd800:     	mov	x0, x27
1007dd804:     	mov	x1, x28
1007dd808:     	mov	x2, x23
1007dd80c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007dd810:     	ldr	x8, [x23]
1007dd814:     	subs	x8, x8, #0x1
1007dd818:     	str	x8, [x23]
1007dd81c:     	b.ne	0x1007dd830 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x350>
1007dd820:     	ldr	x8, [x23, #0x8]
1007dd824:     	ldr	x8, [x8, #0x30]
1007dd828:     	mov	x0, x23
1007dd82c:     	blr	x8
1007dd830:     	ldur	x8, [x29, #-0xc0]
1007dd834:     	ldr	x8, [x8, #0x38]
1007dd838:     	ldr	x9, [x8, #0x8]
1007dd83c:     	ldp	x23, x9, [x9, #0x28]
1007dd840:     	str	x9, [x8, #0x8]
1007dd844:     	mov	w8, #-0x1               ; =-1
1007dd848:     	str	w8, [x23, #0x40]
1007dd84c:     	ldr	x0, [x23, #0x10]
1007dd850:     	ldr	x22, [sp, #0x88]
1007dd854:     	ldr	x24, [sp, #0xc0]
1007dd858:     	ldr	x25, [sp, #0x98]
1007dd85c:     	cbz	x0, 0x1007dd874 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x394>
1007dd860:     	str	xzr, [x23, #0x10]
1007dd864:     	ldr	x8, [x0]
1007dd868:     	subs	x8, x8, #0x1
1007dd86c:     	str	x8, [x0]
1007dd870:     	b.eq	0x1007dddfc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x91c>
1007dd874:     	ldr	x8, [x23]
1007dd878:     	subs	x8, x8, #0x1
1007dd87c:     	str	x8, [x23]
1007dd880:     	b.eq	0x1007dde18 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x938>
1007dd884:     	str	xzr, [x23, #0x88]
1007dd888:     	ldr	x8, [x19]
1007dd88c:     	subs	x8, x8, #0x1
1007dd890:     	str	x8, [x19]
1007dd894:     	b.eq	0x1007dde3c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x95c>
1007dd898:     	ldr	x8, [x21]
1007dd89c:     	subs	x8, x8, #0x1
1007dd8a0:     	str	x8, [x21]
1007dd8a4:     	ldr	x23, [sp, #0xa0]
1007dd8a8:     	b.eq	0x1007dde60 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x980>
1007dd8ac:     	ldr	x8, [x20]
1007dd8b0:     	subs	x8, x8, #0x1
1007dd8b4:     	str	x8, [x20]
1007dd8b8:     	ldr	x21, [sp, #0xa8]
1007dd8bc:     	b.eq	0x1007dde84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x9a4>
1007dd8c0:     	ldr	x9, [sp, #0xc8]
1007dd8c4:     	ldr	x8, [x9]
1007dd8c8:     	subs	x8, x8, #0x1
1007dd8cc:     	str	x8, [x9]
1007dd8d0:     	ldr	x20, [sp, #0xb0]
1007dd8d4:     	b.eq	0x1007ddeac <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x9cc>
1007dd8d8:     	ldr	x8, [x25]
1007dd8dc:     	subs	x8, x8, #0x1
1007dd8e0:     	str	x8, [x25]
1007dd8e4:     	ldr	x19, [sp, #0xb8]
1007dd8e8:     	b.eq	0x1007dded0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x9f0>
1007dd8ec:     	ldr	x8, [x23]
1007dd8f0:     	subs	x8, x8, #0x1
1007dd8f4:     	str	x8, [x23]
1007dd8f8:     	b.eq	0x1007ddef0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xa10>
1007dd8fc:     	ldr	x8, [x21]
1007dd900:     	subs	x8, x8, #0x1
1007dd904:     	str	x8, [x21]
1007dd908:     	b.eq	0x1007ddf10 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xa30>
1007dd90c:     	ldr	x8, [x20]
1007dd910:     	subs	x8, x8, #0x1
1007dd914:     	str	x8, [x20]
1007dd918:     	b.eq	0x1007ddf30 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xa50>
1007dd91c:     	ldr	x8, [x19]
1007dd920:     	subs	x8, x8, #0x1
1007dd924:     	str	x8, [x19]
1007dd928:     	b.eq	0x1007ddf50 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xa70>
1007dd92c:     	ldr	x8, [x24]
1007dd930:     	subs	x8, x8, #0x1
1007dd934:     	str	x8, [x24]
1007dd938:     	b.eq	0x1007ddf70 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xa90>
1007dd93c:     	ldr	x8, [x22]
1007dd940:     	subs	x8, x8, #0x1
1007dd944:     	str	x8, [x22]
1007dd948:     	b.eq	0x1007ddf90 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xab0>
1007dd94c:     	ldr	x0, [sp, #0x80]
1007dd950:     	ldr	x8, [x0]
1007dd954:     	subs	x8, x8, #0x1
1007dd958:     	str	x8, [x0]
1007dd95c:     	b.ne	0x1007ddfc0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xae0>
1007dd960:     	b	0x1007ddfb4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xad4>
1007dd964:     	ldur	x8, [x29, #-0xc0]
1007dd968:     	ldr	q0, [x8, #0x60]
1007dd96c:     	str	q0, [sp, #0x70]
1007dd970:     	ldr	x23, [x8, #0x70]
1007dd974:     	stp	xzr, xzr, [x8, #0x68]
1007dd978:     	mov	w1, #0xa1               ; =161
1007dd97c:     	str	xzr, [x8, #0x60]
1007dd980:     	cbz	x23, 0x1007dd9f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x518>
1007dd984:     	ldr	x8, [x23, #0x18]
1007dd988:     	cmp	x8, x25
1007dd98c:     	b.eq	0x1007dda08 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x528>
1007dd990:     	mov	x0, x25
1007dd994:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007dd998:     	mov	x24, x0
1007dd99c:     	str	x23, [x0, #0x10]
1007dd9a0:     	ldr	x8, [x23]
1007dd9a4:     	cbnz	x8, 0x1007dda0c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x52c>
1007dd9a8:     	ldr	x8, [x23, #0x8]
1007dd9ac:     	ldr	x8, [x8, #0x30]
1007dd9b0:     	mov	x0, x23
1007dd9b4:     	blr	x8
1007dd9b8:     	b	0x1007dda0c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x52c>
1007dd9bc:     	ldur	x8, [x29, #-0xc0]
1007dd9c0:     	ldr	q0, [x8, #0x60]
1007dd9c4:     	str	q0, [sp, #0x70]
1007dd9c8:     	ldr	x23, [x8, #0x70]
1007dd9cc:     	stp	xzr, xzr, [x8, #0x68]
1007dd9d0:     	str	xzr, [x8, #0x60]
1007dd9d4:     	ldr	x8, [x27]
1007dd9d8:     	subs	x8, x8, #0x1
1007dd9dc:     	str	x8, [x27]
1007dd9e0:     	ldr	x28, [sp, #0x88]
1007dd9e4:     	mov	x22, x19
1007dd9e8:     	b.eq	0x1007de01c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xb3c>
1007dd9ec:     	mov	w1, #0xa2               ; =162
1007dd9f0:     	ldr	x27, [sp, #0x80]
1007dd9f4:     	cbnz	x23, 0x1007dd984 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x4a4>
1007dd9f8:     	mov	x0, x25
1007dd9fc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007dda00:     	mov	x24, x0
1007dda04:     	b	0x1007dda0c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x52c>
1007dda08:     	mov	x24, x23
1007dda0c:     	stp	x27, x26, [sp, #0x58]
1007dda10:     	ldp	x10, x9, [sp, #0xb8]
1007dda14:     	stp	x9, x28, [sp, #0x48]
1007dda18:     	ldp	x11, x9, [sp, #0xa8]
1007dda1c:     	stp	x9, x10, [sp, #0x38]
1007dda20:     	ldp	x10, x9, [sp, #0x98]
1007dda24:     	stp	x9, x11, [sp, #0x28]
1007dda28:     	ldr	x8, [sp, #0xc8]
1007dda2c:     	stp	x8, x10, [sp, #0x18]
1007dda30:     	stp	x21, x20, [sp, #0x8]
1007dda34:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1007dda38:     	add	x1, x1, #0x3d4
1007dda3c:     	str	x22, [sp]
1007dda40:     	mov	x0, x25
1007dda44:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007dda48:     	adrp	x23, 0x102603000 <_mod_consts+0x598>
1007dda4c:     	ldr	x0, [x23, #0xbe8]
1007dda50:     	cmp	x25, x0
1007dda54:     	b.ne	0x1007dda78 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x598>
1007dda58:     	ldr	x8, [x0]
1007dda5c:     	subs	x8, x8, #0x1
1007dda60:     	str	x8, [x0]
1007dda64:     	b.ne	0x1007dda74 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x594>
1007dda68:     	ldr	x8, [x0, #0x8]
1007dda6c:     	ldr	x8, [x8, #0x30]
1007dda70:     	blr	x8
1007dda74:     	str	xzr, [x23, #0xbe8]
1007dda78:     	ldur	x8, [x29, #-0xc0]
1007dda7c:     	ldr	x8, [x8, #0x38]
1007dda80:     	ldr	x9, [x8, #0x8]
1007dda84:     	ldp	x23, x9, [x9, #0x28]
1007dda88:     	str	x9, [x8, #0x8]
1007dda8c:     	mov	w8, #-0x1               ; =-1
1007dda90:     	str	w8, [x23, #0x40]
1007dda94:     	ldr	x0, [x23, #0x10]
1007dda98:     	cbz	x0, 0x1007ddab0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x5d0>
1007dda9c:     	str	xzr, [x23, #0x10]
1007ddaa0:     	ldr	x8, [x0]
1007ddaa4:     	subs	x8, x8, #0x1
1007ddaa8:     	str	x8, [x0]
1007ddaac:     	b.eq	0x1007ddba8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x6c8>
1007ddab0:     	ldr	x8, [x23]
1007ddab4:     	subs	x8, x8, #0x1
1007ddab8:     	str	x8, [x23]
1007ddabc:     	ldr	x25, [sp, #0x98]
1007ddac0:     	b.eq	0x1007ddbc8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x6e8>
1007ddac4:     	str	xzr, [x23, #0x88]
1007ddac8:     	ldr	x8, [x22]
1007ddacc:     	subs	x8, x8, #0x1
1007ddad0:     	str	x8, [x22]
1007ddad4:     	b.eq	0x1007ddbec <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x70c>
1007ddad8:     	ldr	x8, [x21]
1007ddadc:     	subs	x8, x8, #0x1
1007ddae0:     	str	x8, [x21]
1007ddae4:     	ldr	x23, [sp, #0xa0]
1007ddae8:     	b.eq	0x1007ddc10 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x730>
1007ddaec:     	ldr	x8, [x20]
1007ddaf0:     	subs	x8, x8, #0x1
1007ddaf4:     	str	x8, [x20]
1007ddaf8:     	ldr	x21, [sp, #0xa8]
1007ddafc:     	b.eq	0x1007ddc34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x754>
1007ddb00:     	ldr	x9, [sp, #0xc8]
1007ddb04:     	ldr	x8, [x9]
1007ddb08:     	subs	x8, x8, #0x1
1007ddb0c:     	str	x8, [x9]
1007ddb10:     	ldr	x20, [sp, #0xb0]
1007ddb14:     	b.eq	0x1007ddc5c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x77c>
1007ddb18:     	ldr	x8, [x25]
1007ddb1c:     	subs	x8, x8, #0x1
1007ddb20:     	str	x8, [x25]
1007ddb24:     	ldr	x19, [sp, #0xb8]
1007ddb28:     	b.eq	0x1007ddc80 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x7a0>
1007ddb2c:     	ldr	x8, [x23]
1007ddb30:     	subs	x8, x8, #0x1
1007ddb34:     	str	x8, [x23]
1007ddb38:     	b.eq	0x1007ddca0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x7c0>
1007ddb3c:     	ldr	x8, [x21]
1007ddb40:     	subs	x8, x8, #0x1
1007ddb44:     	str	x8, [x21]
1007ddb48:     	b.eq	0x1007ddcc0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x7e0>
1007ddb4c:     	ldr	x8, [x20]
1007ddb50:     	subs	x8, x8, #0x1
1007ddb54:     	str	x8, [x20]
1007ddb58:     	b.eq	0x1007ddce0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x800>
1007ddb5c:     	ldr	x8, [x19]
1007ddb60:     	subs	x8, x8, #0x1
1007ddb64:     	str	x8, [x19]
1007ddb68:     	b.eq	0x1007ddd00 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x820>
1007ddb6c:     	ldr	x0, [sp, #0xc0]
1007ddb70:     	ldr	x8, [x0]
1007ddb74:     	subs	x8, x8, #0x1
1007ddb78:     	str	x8, [x0]
1007ddb7c:     	b.eq	0x1007ddd24 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x844>
1007ddb80:     	ldr	x8, [x28]
1007ddb84:     	subs	x8, x8, #0x1
1007ddb88:     	str	x8, [x28]
1007ddb8c:     	b.eq	0x1007ddd40 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x860>
1007ddb90:     	ldr	x8, [x27]
1007ddb94:     	subs	x8, x8, #0x1
1007ddb98:     	str	x8, [x27]
1007ddb9c:     	b.eq	0x1007ddd60 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x880>
1007ddba0:     	cbnz	x26, 0x1007ddd74 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x894>
1007ddba4:     	b	0x1007ddd94 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x8b4>
1007ddba8:     	ldr	x8, [x0, #0x8]
1007ddbac:     	ldr	x8, [x8, #0x30]
1007ddbb0:     	blr	x8
1007ddbb4:     	ldr	x8, [x23]
1007ddbb8:     	subs	x8, x8, #0x1
1007ddbbc:     	str	x8, [x23]
1007ddbc0:     	ldr	x25, [sp, #0x98]
1007ddbc4:     	b.ne	0x1007ddac4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x5e4>
1007ddbc8:     	ldr	x8, [x23, #0x8]
1007ddbcc:     	ldr	x8, [x8, #0x30]
1007ddbd0:     	mov	x0, x23
1007ddbd4:     	blr	x8
1007ddbd8:     	str	xzr, [x23, #0x88]
1007ddbdc:     	ldr	x8, [x22]
1007ddbe0:     	subs	x8, x8, #0x1
1007ddbe4:     	str	x8, [x22]
1007ddbe8:     	b.ne	0x1007ddad8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x5f8>
1007ddbec:     	ldr	x8, [x22, #0x8]
1007ddbf0:     	ldr	x8, [x8, #0x30]
1007ddbf4:     	mov	x0, x22
1007ddbf8:     	blr	x8
1007ddbfc:     	ldr	x8, [x21]
1007ddc00:     	subs	x8, x8, #0x1
1007ddc04:     	str	x8, [x21]
1007ddc08:     	ldr	x23, [sp, #0xa0]
1007ddc0c:     	b.ne	0x1007ddaec <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x60c>
1007ddc10:     	ldr	x8, [x21, #0x8]
1007ddc14:     	ldr	x8, [x8, #0x30]
1007ddc18:     	mov	x0, x21
1007ddc1c:     	blr	x8
1007ddc20:     	ldr	x8, [x20]
1007ddc24:     	subs	x8, x8, #0x1
1007ddc28:     	str	x8, [x20]
1007ddc2c:     	ldr	x21, [sp, #0xa8]
1007ddc30:     	b.ne	0x1007ddb00 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x620>
1007ddc34:     	ldr	x8, [x20, #0x8]
1007ddc38:     	ldr	x8, [x8, #0x30]
1007ddc3c:     	mov	x0, x20
1007ddc40:     	blr	x8
1007ddc44:     	ldr	x9, [sp, #0xc8]
1007ddc48:     	ldr	x8, [x9]
1007ddc4c:     	subs	x8, x8, #0x1
1007ddc50:     	str	x8, [x9]
1007ddc54:     	ldr	x20, [sp, #0xb0]
1007ddc58:     	b.ne	0x1007ddb18 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x638>
1007ddc5c:     	ldr	x0, [sp, #0xc8]
1007ddc60:     	ldr	x8, [x0, #0x8]
1007ddc64:     	ldr	x8, [x8, #0x30]
1007ddc68:     	blr	x8
1007ddc6c:     	ldr	x8, [x25]
1007ddc70:     	subs	x8, x8, #0x1
1007ddc74:     	str	x8, [x25]
1007ddc78:     	ldr	x19, [sp, #0xb8]
1007ddc7c:     	b.ne	0x1007ddb2c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x64c>
1007ddc80:     	ldr	x8, [x25, #0x8]
1007ddc84:     	ldr	x8, [x8, #0x30]
1007ddc88:     	mov	x0, x25
1007ddc8c:     	blr	x8
1007ddc90:     	ldr	x8, [x23]
1007ddc94:     	subs	x8, x8, #0x1
1007ddc98:     	str	x8, [x23]
1007ddc9c:     	b.ne	0x1007ddb3c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x65c>
1007ddca0:     	ldr	x8, [x23, #0x8]
1007ddca4:     	ldr	x8, [x8, #0x30]
1007ddca8:     	mov	x0, x23
1007ddcac:     	blr	x8
1007ddcb0:     	ldr	x8, [x21]
1007ddcb4:     	subs	x8, x8, #0x1
1007ddcb8:     	str	x8, [x21]
1007ddcbc:     	b.ne	0x1007ddb4c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x66c>
1007ddcc0:     	ldr	x8, [x21, #0x8]
1007ddcc4:     	ldr	x8, [x8, #0x30]
1007ddcc8:     	mov	x0, x21
1007ddccc:     	blr	x8
1007ddcd0:     	ldr	x8, [x20]
1007ddcd4:     	subs	x8, x8, #0x1
1007ddcd8:     	str	x8, [x20]
1007ddcdc:     	b.ne	0x1007ddb5c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x67c>
1007ddce0:     	ldr	x8, [x20, #0x8]
1007ddce4:     	ldr	x8, [x8, #0x30]
1007ddce8:     	mov	x0, x20
1007ddcec:     	blr	x8
1007ddcf0:     	ldr	x8, [x19]
1007ddcf4:     	subs	x8, x8, #0x1
1007ddcf8:     	str	x8, [x19]
1007ddcfc:     	b.ne	0x1007ddb6c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x68c>
1007ddd00:     	ldr	x8, [x19, #0x8]
1007ddd04:     	ldr	x8, [x8, #0x30]
1007ddd08:     	mov	x0, x19
1007ddd0c:     	blr	x8
1007ddd10:     	ldr	x0, [sp, #0xc0]
1007ddd14:     	ldr	x8, [x0]
1007ddd18:     	subs	x8, x8, #0x1
1007ddd1c:     	str	x8, [x0]
1007ddd20:     	b.ne	0x1007ddb80 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x6a0>
1007ddd24:     	ldr	x8, [x0, #0x8]
1007ddd28:     	ldr	x8, [x8, #0x30]
1007ddd2c:     	blr	x8
1007ddd30:     	ldr	x8, [x28]
1007ddd34:     	subs	x8, x8, #0x1
1007ddd38:     	str	x8, [x28]
1007ddd3c:     	b.ne	0x1007ddb90 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x6b0>
1007ddd40:     	ldr	x8, [x28, #0x8]
1007ddd44:     	ldr	x8, [x8, #0x30]
1007ddd48:     	mov	x0, x28
1007ddd4c:     	blr	x8
1007ddd50:     	ldr	x8, [x27]
1007ddd54:     	subs	x8, x8, #0x1
1007ddd58:     	str	x8, [x27]
1007ddd5c:     	b.ne	0x1007ddba0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x6c0>
1007ddd60:     	ldr	x8, [x27, #0x8]
1007ddd64:     	ldr	x8, [x8, #0x30]
1007ddd68:     	mov	x0, x27
1007ddd6c:     	blr	x8
1007ddd70:     	cbz	x26, 0x1007ddd94 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x8b4>
1007ddd74:     	ldr	x8, [x26]
1007ddd78:     	subs	x8, x8, #0x1
1007ddd7c:     	str	x8, [x26]
1007ddd80:     	b.ne	0x1007ddd94 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x8b4>
1007ddd84:     	ldr	x8, [x26, #0x8]
1007ddd88:     	ldr	x8, [x8, #0x30]
1007ddd8c:     	mov	x0, x26
1007ddd90:     	blr	x8
1007ddd94:     	ldur	x8, [x29, #-0xc0]
1007ddd98:     	ldp	x0, x19, [x8, #0x60]
1007ddd9c:     	ldr	x26, [x8, #0x70]
1007ddda0:     	ldr	q0, [sp, #0x70]
1007ddda4:     	str	q0, [x8, #0x60]
1007ddda8:     	str	x24, [x8, #0x70]
1007dddac:     	cbz	x0, 0x1007dddcc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x8ec>
1007dddb0:     	ldr	x8, [x0]
1007dddb4:     	subs	x8, x8, #0x1
1007dddb8:     	str	x8, [x0]
1007dddbc:     	b.ne	0x1007dddcc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x8ec>
1007dddc0:     	ldr	x8, [x0, #0x8]
1007dddc4:     	ldr	x8, [x8, #0x30]
1007dddc8:     	blr	x8
1007dddcc:     	cbz	x19, 0x1007dddf0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x910>
1007dddd0:     	ldr	x8, [x19]
1007dddd4:     	subs	x8, x8, #0x1
1007dddd8:     	str	x8, [x19]
1007ddddc:     	b.ne	0x1007dddf0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x910>
1007ddde0:     	ldr	x8, [x19, #0x8]
1007ddde4:     	ldr	x8, [x8, #0x30]
1007ddde8:     	mov	x0, x19
1007dddec:     	blr	x8
1007dddf0:     	mov	x27, #0x0               ; =0
1007dddf4:     	cbnz	x26, 0x1007ddfc0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xae0>
1007dddf8:     	b	0x1007ddfe0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xb00>
1007dddfc:     	ldr	x8, [x0, #0x8]
1007dde00:     	ldr	x8, [x8, #0x30]
1007dde04:     	blr	x8
1007dde08:     	ldr	x8, [x23]
1007dde0c:     	subs	x8, x8, #0x1
1007dde10:     	str	x8, [x23]
1007dde14:     	b.ne	0x1007dd884 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x3a4>
1007dde18:     	ldr	x8, [x23, #0x8]
1007dde1c:     	ldr	x8, [x8, #0x30]
1007dde20:     	mov	x0, x23
1007dde24:     	blr	x8
1007dde28:     	str	xzr, [x23, #0x88]
1007dde2c:     	ldr	x8, [x19]
1007dde30:     	subs	x8, x8, #0x1
1007dde34:     	str	x8, [x19]
1007dde38:     	b.ne	0x1007dd898 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x3b8>
1007dde3c:     	ldr	x8, [x19, #0x8]
1007dde40:     	ldr	x8, [x8, #0x30]
1007dde44:     	mov	x0, x19
1007dde48:     	blr	x8
1007dde4c:     	ldr	x8, [x21]
1007dde50:     	subs	x8, x8, #0x1
1007dde54:     	str	x8, [x21]
1007dde58:     	ldr	x23, [sp, #0xa0]
1007dde5c:     	b.ne	0x1007dd8ac <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x3cc>
1007dde60:     	ldr	x8, [x21, #0x8]
1007dde64:     	ldr	x8, [x8, #0x30]
1007dde68:     	mov	x0, x21
1007dde6c:     	blr	x8
1007dde70:     	ldr	x8, [x20]
1007dde74:     	subs	x8, x8, #0x1
1007dde78:     	str	x8, [x20]
1007dde7c:     	ldr	x21, [sp, #0xa8]
1007dde80:     	b.ne	0x1007dd8c0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x3e0>
1007dde84:     	ldr	x8, [x20, #0x8]
1007dde88:     	ldr	x8, [x8, #0x30]
1007dde8c:     	mov	x0, x20
1007dde90:     	blr	x8
1007dde94:     	ldr	x9, [sp, #0xc8]
1007dde98:     	ldr	x8, [x9]
1007dde9c:     	subs	x8, x8, #0x1
1007ddea0:     	str	x8, [x9]
1007ddea4:     	ldr	x20, [sp, #0xb0]
1007ddea8:     	b.ne	0x1007dd8d8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x3f8>
1007ddeac:     	ldr	x0, [sp, #0xc8]
1007ddeb0:     	ldr	x8, [x0, #0x8]
1007ddeb4:     	ldr	x8, [x8, #0x30]
1007ddeb8:     	blr	x8
1007ddebc:     	ldr	x8, [x25]
1007ddec0:     	subs	x8, x8, #0x1
1007ddec4:     	str	x8, [x25]
1007ddec8:     	ldr	x19, [sp, #0xb8]
1007ddecc:     	b.ne	0x1007dd8ec <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x40c>
1007dded0:     	ldr	x8, [x25, #0x8]
1007dded4:     	ldr	x8, [x8, #0x30]
1007dded8:     	mov	x0, x25
1007ddedc:     	blr	x8
1007ddee0:     	ldr	x8, [x23]
1007ddee4:     	subs	x8, x8, #0x1
1007ddee8:     	str	x8, [x23]
1007ddeec:     	b.ne	0x1007dd8fc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x41c>
1007ddef0:     	ldr	x8, [x23, #0x8]
1007ddef4:     	ldr	x8, [x8, #0x30]
1007ddef8:     	mov	x0, x23
1007ddefc:     	blr	x8
1007ddf00:     	ldr	x8, [x21]
1007ddf04:     	subs	x8, x8, #0x1
1007ddf08:     	str	x8, [x21]
1007ddf0c:     	b.ne	0x1007dd90c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x42c>
1007ddf10:     	ldr	x8, [x21, #0x8]
1007ddf14:     	ldr	x8, [x8, #0x30]
1007ddf18:     	mov	x0, x21
1007ddf1c:     	blr	x8
1007ddf20:     	ldr	x8, [x20]
1007ddf24:     	subs	x8, x8, #0x1
1007ddf28:     	str	x8, [x20]
1007ddf2c:     	b.ne	0x1007dd91c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x43c>
1007ddf30:     	ldr	x8, [x20, #0x8]
1007ddf34:     	ldr	x8, [x8, #0x30]
1007ddf38:     	mov	x0, x20
1007ddf3c:     	blr	x8
1007ddf40:     	ldr	x8, [x19]
1007ddf44:     	subs	x8, x8, #0x1
1007ddf48:     	str	x8, [x19]
1007ddf4c:     	b.ne	0x1007dd92c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x44c>
1007ddf50:     	ldr	x8, [x19, #0x8]
1007ddf54:     	ldr	x8, [x8, #0x30]
1007ddf58:     	mov	x0, x19
1007ddf5c:     	blr	x8
1007ddf60:     	ldr	x8, [x24]
1007ddf64:     	subs	x8, x8, #0x1
1007ddf68:     	str	x8, [x24]
1007ddf6c:     	b.ne	0x1007dd93c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x45c>
1007ddf70:     	ldr	x8, [x24, #0x8]
1007ddf74:     	ldr	x8, [x8, #0x30]
1007ddf78:     	mov	x0, x24
1007ddf7c:     	blr	x8
1007ddf80:     	ldr	x8, [x22]
1007ddf84:     	subs	x8, x8, #0x1
1007ddf88:     	str	x8, [x22]
1007ddf8c:     	b.ne	0x1007dd94c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x46c>
1007ddf90:     	ldr	x8, [x22, #0x8]
1007ddf94:     	ldr	x8, [x8, #0x30]
1007ddf98:     	mov	x0, x22
1007ddf9c:     	blr	x8
1007ddfa0:     	ldr	x0, [sp, #0x80]
1007ddfa4:     	ldr	x8, [x0]
1007ddfa8:     	subs	x8, x8, #0x1
1007ddfac:     	str	x8, [x0]
1007ddfb0:     	b.ne	0x1007ddfc0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xae0>
1007ddfb4:     	ldr	x8, [x0, #0x8]
1007ddfb8:     	ldr	x8, [x8, #0x30]
1007ddfbc:     	blr	x8
1007ddfc0:     	ldr	x8, [x26]
1007ddfc4:     	subs	x8, x8, #0x1
1007ddfc8:     	str	x8, [x26]
1007ddfcc:     	b.ne	0x1007ddfe0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xb00>
1007ddfd0:     	ldr	x8, [x26, #0x8]
1007ddfd4:     	ldr	x8, [x8, #0x30]
1007ddfd8:     	mov	x0, x26
1007ddfdc:     	blr	x8
1007ddfe0:     	ldur	x8, [x29, #-0x60]
1007ddfe4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ddfe8:     	ldr	x9, [x9, #0x10]
1007ddfec:     	ldr	x9, [x9]
1007ddff0:     	cmp	x9, x8
1007ddff4:     	b.ne	0x1007de03c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xb5c>
1007ddff8:     	mov	x0, x27
1007ddffc:     	ldp	x29, x30, [sp, #0x190]
1007de000:     	ldp	x20, x19, [sp, #0x180]
1007de004:     	ldp	x22, x21, [sp, #0x170]
1007de008:     	ldp	x24, x23, [sp, #0x160]
1007de00c:     	ldp	x26, x25, [sp, #0x150]
1007de010:     	ldp	x28, x27, [sp, #0x140]
1007de014:     	add	sp, sp, #0x1a0
1007de018:     	ret
1007de01c:     	ldr	x8, [x27, #0x8]
1007de020:     	ldr	x8, [x8, #0x30]
1007de024:     	mov	x0, x27
1007de028:     	blr	x8
1007de02c:     	mov	w1, #0xa2               ; =162
1007de030:     	ldr	x27, [sp, #0x80]
1007de034:     	cbnz	x23, 0x1007dd984 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x4a4>
1007de038:     	b	0x1007dd9f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0x518>
1007de03c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001007de040 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks>:
1007de040:     	sub	sp, sp, #0x70
1007de044:     	stp	x29, x30, [sp, #0x60]
1007de048:     	add	x29, sp, #0x60
1007de04c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007de050:     	ldr	x8, [x8, #0x10]
1007de054:     	ldr	x8, [x8]
1007de058:     	stur	x8, [x29, #-0x8]
1007de05c:     	ldp	x8, x9, [x1, #0xd8]
1007de060:     	ldr	x10, [x8]
1007de064:     	add	x10, x10, #0x1
1007de068:     	str	x10, [x8]
1007de06c:     	stp	x8, x9, [sp]
1007de070:     	ldr	x8, [x9]
1007de074:     	add	x8, x8, #0x1
1007de078:     	str	x8, [x9]
1007de07c:     	ldp	x8, x9, [x1, #0xe8]
1007de080:     	ldr	x10, [x8]
1007de084:     	add	x10, x10, #0x1
1007de088:     	str	x10, [x8]
1007de08c:     	stp	x8, x9, [sp, #0x10]
1007de090:     	ldr	x8, [x9]
1007de094:     	add	x8, x8, #0x1
1007de098:     	str	x8, [x9]
1007de09c:     	ldp	x8, x9, [x1, #0xf8]
1007de0a0:     	ldr	x10, [x8]
1007de0a4:     	add	x10, x10, #0x1
1007de0a8:     	str	x10, [x8]
1007de0ac:     	stp	x8, x9, [sp, #0x20]
1007de0b0:     	ldr	x8, [x9]
1007de0b4:     	add	x8, x8, #0x1
1007de0b8:     	str	x8, [x9]
1007de0bc:     	ldp	x8, x9, [x1, #0x108]
1007de0c0:     	ldr	x10, [x8]
1007de0c4:     	add	x10, x10, #0x1
1007de0c8:     	str	x10, [x8]
1007de0cc:     	stp	x8, x9, [sp, #0x30]
1007de0d0:     	ldr	x8, [x9]
1007de0d4:     	add	x8, x8, #0x1
1007de0d8:     	str	x8, [x9]
1007de0dc:     	ldp	x8, x9, [x1, #0x118]
1007de0e0:     	ldr	x10, [x8]
1007de0e4:     	add	x10, x10, #0x1
1007de0e8:     	str	x10, [x8]
1007de0ec:     	stp	x8, x9, [sp, #0x40]
1007de0f0:     	ldr	x8, [x9]
1007de0f4:     	add	x8, x8, #0x1
1007de0f8:     	str	x8, [x9]
1007de0fc:     	ldr	x8, [x1, #0x128]
1007de100:     	str	x8, [sp, #0x50]
1007de104:     	ldr	x9, [x8]
1007de108:     	add	x9, x9, #0x1
1007de10c:     	str	x9, [x8]
1007de110:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007de114:     	ldr	x1, [x8, #0xaa0]
1007de118:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007de11c:     	add	x8, x8, #0xba0
1007de120:     	ldp	x2, x3, [x8, #0xe8]
1007de124:     	ldr	x4, [x8]
1007de128:     	adrp	x0, 0x1007de000 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream+0xb20>
1007de12c:     	add	x0, x0, #0x168
1007de130:     	mov	x5, sp
1007de134:     	mov	w6, #0xb                ; =11
1007de138:     	mov	w7, #0x918              ; =2328
1007de13c:     	bl	0x102405f44 <_Nuitka_Generator_New>
1007de140:     	ldur	x8, [x29, #-0x8]
1007de144:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007de148:     	ldr	x9, [x9, #0x10]
1007de14c:     	ldr	x9, [x9]
1007de150:     	cmp	x9, x8
1007de154:     	b.ne	0x1007de164 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks+0x124>
1007de158:     	ldp	x29, x30, [sp, #0x60]
1007de15c:     	add	sp, sp, #0x70
1007de160:     	ret
1007de164:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001007e70b8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue>:
1007e70b8:     	sub	sp, sp, #0xe0
1007e70bc:     	stp	x28, x27, [sp, #0x80]
1007e70c0:     	stp	x26, x25, [sp, #0x90]
1007e70c4:     	stp	x24, x23, [sp, #0xa0]
1007e70c8:     	stp	x22, x21, [sp, #0xb0]
1007e70cc:     	stp	x20, x19, [sp, #0xc0]
1007e70d0:     	stp	x29, x30, [sp, #0xd0]
1007e70d4:     	add	x29, sp, #0xd0
1007e70d8:     	mov	x21, x1
1007e70dc:     	mov	x20, x0
1007e70e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e70e4:     	ldr	x8, [x8, #0x10]
1007e70e8:     	ldr	x8, [x8]
1007e70ec:     	stur	x8, [x29, #-0x58]
1007e70f0:     	ldr	x19, [x2]
1007e70f4:     	stp	xzr, xzr, [sp, #0x40]
1007e70f8:     	str	xzr, [sp, #0x50]
1007e70fc:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e7100:     	ldr	x22, [x8, #0xc10]
1007e7104:     	cbz	x22, 0x1007e7144 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x8c>
1007e7108:     	ldr	x8, [x22]
1007e710c:     	cmp	x8, #0x2
1007e7110:     	b.lt	0x1007e7120 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x68>
1007e7114:     	sub	x8, x8, #0x1
1007e7118:     	str	x8, [x22]
1007e711c:     	b	0x1007e7144 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x8c>
1007e7120:     	ldr	x9, [x22, #0x10]
1007e7124:     	cbz	x9, 0x1007e716c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0xb4>
1007e7128:     	subs	x8, x8, #0x1
1007e712c:     	str	x8, [x22]
1007e7130:     	b.ne	0x1007e7144 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x8c>
1007e7134:     	ldr	x8, [x22, #0x8]
1007e7138:     	ldr	x8, [x8, #0x30]
1007e713c:     	mov	x0, x22
1007e7140:     	blr	x8
1007e7144:     	adrp	x23, 0x102603000 <_mod_consts+0x598>
1007e7148:     	add	x23, x23, #0xbb0
1007e714c:     	ldr	x1, [x23]
1007e7150:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007e7154:     	ldr	x2, [x8, #0xaa0]
1007e7158:     	mov	x0, x20
1007e715c:     	mov	w3, #0x18               ; =24
1007e7160:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007e7164:     	mov	x22, x0
1007e7168:     	str	x0, [x23, #0x60]
1007e716c:     	ldr	x9, [x20, #0x38]
1007e7170:     	add	x10, x22, #0x58
1007e7174:     	ldr	x8, [x9, #0x8]
1007e7178:     	str	x8, [x22, #0x88]
1007e717c:     	str	x10, [x9, #0x8]
1007e7180:     	cbz	x8, 0x1007e71cc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x114>
1007e7184:     	ldrb	w9, [x8, #0x45]
1007e7188:     	cmp	w9, #0x1
1007e718c:     	b.eq	0x1007e71ac <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0xf4>
1007e7190:     	ldr	x9, [x8, #0x38]
1007e7194:     	ldr	x10, [x8, #0x20]
1007e7198:     	ldrsw	x11, [x10, #0xa8]
1007e719c:     	add	x10, x10, x11, lsl #1
1007e71a0:     	add	x10, x10, #0xb8
1007e71a4:     	cmp	x9, x10
1007e71a8:     	b.lo	0x1007e71cc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x114>
1007e71ac:     	ldr	x9, [x22, #0x80]
1007e71b0:     	cbz	x9, 0x1007e71cc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x114>
1007e71b4:     	ldr	x8, [x8, #0x28]
1007e71b8:     	str	x8, [x9, #0x10]
1007e71bc:     	cbz	x8, 0x1007e71cc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x114>
1007e71c0:     	ldr	x9, [x8]
1007e71c4:     	add	x9, x9, #0x1
1007e71c8:     	str	x9, [x8]
1007e71cc:     	str	wzr, [x22, #0x40]
1007e71d0:     	ldr	x8, [x22]
1007e71d4:     	add	x8, x8, #0x1
1007e71d8:     	str	x8, [x22]
1007e71dc:     	ldr	x8, [x21, #0xe0]
1007e71e0:     	ldr	x1, [x8, #0x10]
1007e71e4:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e71e8:     	ldr	x26, [x26, #0x388]
1007e71ec:     	cbz	x1, 0x1007e7640 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x588>
1007e71f0:     	mov	w28, #0x1d              ; =29
1007e71f4:     	adrp	x25, 0x102603000 <_mod_consts+0x598>
1007e71f8:     	b	0x1007e7208 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x150>
1007e71fc:     	ldr	x8, [x21, #0xe0]
1007e7200:     	ldr	x1, [x8, #0x10]
1007e7204:     	cbz	x1, 0x1007e7640 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x588>
1007e7208:     	str	w28, [x22, #0x28]
1007e720c:     	ldr	x2, [x25, #0xf18]
1007e7210:     	mov	x0, x20
1007e7214:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007e7218:     	cbz	x0, 0x1007e7718 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x660>
1007e721c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e7220:     	ldr	x8, [x8, #0x3a0]
1007e7224:     	cmp	x0, x8
1007e7228:     	b.eq	0x1007e72fc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x244>
1007e722c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e7230:     	ldr	x8, [x8, #0x380]
1007e7234:     	cmp	x0, x8
1007e7238:     	ccmp	x0, x26, #0x4, ne
1007e723c:     	b.ne	0x1007e7258 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x1a0>
1007e7240:     	mov	w23, #0x0               ; =0
1007e7244:     	ldr	x8, [x0]
1007e7248:     	subs	x8, x8, #0x1
1007e724c:     	str	x8, [x0]
1007e7250:     	b.ne	0x1007e731c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x264>
1007e7254:     	b	0x1007e7310 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x258>
1007e7258:     	ldr	x8, [x0, #0x8]
1007e725c:     	ldr	x9, [x8, #0x60]
1007e7260:     	cbz	x9, 0x1007e729c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x1e4>
1007e7264:     	ldr	x9, [x9, #0x48]
1007e7268:     	cbz	x9, 0x1007e729c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x1e4>
1007e726c:     	mov	x24, x0
1007e7270:     	blr	x9
1007e7274:     	sxtw	x0, w0
1007e7278:     	cmp	x0, #0x0
1007e727c:     	b.le	0x1007e72bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x204>
1007e7280:     	mov	w23, #0x1               ; =1
1007e7284:     	mov	x0, x24
1007e7288:     	ldr	x8, [x24]
1007e728c:     	subs	x8, x8, #0x1
1007e7290:     	str	x8, [x24]
1007e7294:     	b.ne	0x1007e731c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x264>
1007e7298:     	b	0x1007e7310 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x258>
1007e729c:     	ldr	x9, [x8, #0x70]
1007e72a0:     	cbz	x9, 0x1007e72d8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x220>
1007e72a4:     	ldr	x9, [x9]
1007e72a8:     	cbz	x9, 0x1007e72d8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x220>
1007e72ac:     	mov	x24, x0
1007e72b0:     	blr	x9
1007e72b4:     	cmp	x0, #0x0
1007e72b8:     	b.gt	0x1007e7280 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x1c8>
1007e72bc:     	csetm	w23, ne
1007e72c0:     	mov	x0, x24
1007e72c4:     	ldr	x8, [x24]
1007e72c8:     	subs	x8, x8, #0x1
1007e72cc:     	str	x8, [x24]
1007e72d0:     	b.ne	0x1007e731c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x264>
1007e72d4:     	b	0x1007e7310 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x258>
1007e72d8:     	ldr	x8, [x8, #0x68]
1007e72dc:     	cbz	x8, 0x1007e72fc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x244>
1007e72e0:     	ldr	x8, [x8]
1007e72e4:     	cbz	x8, 0x1007e72fc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x244>
1007e72e8:     	mov	x24, x0
1007e72ec:     	blr	x8
1007e72f0:     	cmp	x0, #0x0
1007e72f4:     	b.gt	0x1007e7280 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x1c8>
1007e72f8:     	b	0x1007e72bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x204>
1007e72fc:     	mov	w23, #0x1               ; =1
1007e7300:     	ldr	x8, [x0]
1007e7304:     	subs	x8, x8, #0x1
1007e7308:     	str	x8, [x0]
1007e730c:     	b.ne	0x1007e731c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x264>
1007e7310:     	ldr	x8, [x0, #0x8]
1007e7314:     	ldr	x8, [x8, #0x30]
1007e7318:     	blr	x8
1007e731c:     	cbnz	w23, 0x1007e7710 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x658>
1007e7320:     	ldr	x8, [x21, #0xd8]
1007e7324:     	ldr	x1, [x8, #0x10]
1007e7328:     	cbz	x1, 0x1007e74e4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x42c>
1007e732c:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e7330:     	ldr	x2, [x8, #0xf28]
1007e7334:     	mov	x0, x20
1007e7338:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007e733c:     	cbz	x0, 0x1007e73a4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x2ec>
1007e7340:     	mov	x23, x0
1007e7344:     	cbz	x19, 0x1007e7558 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x4a0>
1007e7348:     	mov	w8, #0x1f               ; =31
1007e734c:     	str	w8, [x22, #0x28]
1007e7350:     	str	x19, [sp, #0x60]
1007e7354:     	adrp	x9, 0x102603000 <_mod_consts+0x598>
1007e7358:     	add	x9, x9, #0xee8
1007e735c:     	ldr	x8, [x9, #0x50]
1007e7360:     	ldr	x4, [x9]
1007e7364:     	add	x2, sp, #0x60
1007e7368:     	add	x3, x8, #0x18
1007e736c:     	mov	x0, x20
1007e7370:     	mov	x1, x23
1007e7374:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
1007e7378:     	ldr	x8, [x23]
1007e737c:     	subs	x8, x8, #0x1
1007e7380:     	str	x8, [x23]
1007e7384:     	b.ne	0x1007e73a0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x2e8>
1007e7388:     	ldr	x8, [x23, #0x8]
1007e738c:     	ldr	x8, [x8, #0x30]
1007e7390:     	mov	x24, x0
1007e7394:     	mov	x0, x23
1007e7398:     	blr	x8
1007e739c:     	mov	x0, x24
1007e73a0:     	cbnz	x0, 0x1007e7ae4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0xa2c>
1007e73a4:     	ldr	q0, [x20, #0x60]
1007e73a8:     	str	q0, [sp, #0x40]
1007e73ac:     	ldr	x8, [x20, #0x70]
1007e73b0:     	str	x8, [sp, #0x50]
1007e73b4:     	stp	xzr, xzr, [x20, #0x68]
1007e73b8:     	stur	xzr, [x20, #0x60]
1007e73bc:     	ldr	q0, [sp, #0x40]
1007e73c0:     	str	q0, [sp, #0x20]
1007e73c4:     	ldr	x8, [sp, #0x50]
1007e73c8:     	str	x8, [sp, #0x30]
1007e73cc:     	stp	xzr, xzr, [sp, #0x48]
1007e73d0:     	str	xzr, [sp, #0x40]
1007e73d4:     	ldr	x27, [x20, #0x140]
1007e73d8:     	cbz	x27, 0x1007e73e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x330>
1007e73dc:     	ldr	x8, [x27]
1007e73e0:     	add	x8, x8, #0x1
1007e73e4:     	str	x8, [x27]
1007e73e8:     	ldr	x23, [sp, #0x30]
1007e73ec:     	mov	x0, x22
1007e73f0:     	mov	w1, #0x1f               ; =31
1007e73f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007e73f8:     	cbz	x23, 0x1007e740c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x354>
1007e73fc:     	str	x23, [x0, #0x10]
1007e7400:     	ldr	x8, [x23]
1007e7404:     	add	x8, x8, #0x1
1007e7408:     	str	x8, [x23]
1007e740c:     	ldr	x8, [sp, #0x30]
1007e7410:     	cbz	x8, 0x1007e743c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x384>
1007e7414:     	ldr	x9, [x8]
1007e7418:     	subs	x9, x9, #0x1
1007e741c:     	str	x9, [x8]
1007e7420:     	b.ne	0x1007e743c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x384>
1007e7424:     	ldr	x9, [x8, #0x8]
1007e7428:     	ldr	x9, [x9, #0x30]
1007e742c:     	mov	x23, x0
1007e7430:     	mov	x0, x8
1007e7434:     	blr	x9
1007e7438:     	mov	x0, x23
1007e743c:     	str	x0, [sp, #0x30]
1007e7440:     	add	x1, sp, #0x20
1007e7444:     	mov	x0, x20
1007e7448:     	bl	0x1007e6e54 <_PUBLISH_CURRENT_EXCEPTION>
1007e744c:     	ldr	x8, [x20, #0x140]
1007e7450:     	ldr	x23, [x8, #0x8]
1007e7454:     	bl	0x1007e5f90 <_module_var_accessor_backend$services$cli_provider_text_stream$queue>
1007e7458:     	cbz	x0, 0x1007e7b74 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0xabc>
1007e745c:     	mov	x1, x0
1007e7460:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e7464:     	ldr	x2, [x8, #0xf40]
1007e7468:     	mov	x0, x20
1007e746c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007e7470:     	cbz	x0, 0x1007e7744 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x68c>
1007e7474:     	mov	x24, x0
1007e7478:     	mov	x0, x20
1007e747c:     	mov	x1, x23
1007e7480:     	mov	x2, x24
1007e7484:     	bl	0x1007e6f94 <_EXCEPTION_MATCH_BOOL>
1007e7488:     	mov	x23, x0
1007e748c:     	ldr	x8, [x24]
1007e7490:     	subs	x8, x8, #0x1
1007e7494:     	str	x8, [x24]
1007e7498:     	b.ne	0x1007e74ac <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x3f4>
1007e749c:     	ldr	x8, [x24, #0x8]
1007e74a0:     	ldr	x8, [x8, #0x30]
1007e74a4:     	mov	x0, x24
1007e74a8:     	blr	x8
1007e74ac:     	cbz	w23, 0x1007e7a80 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x9c8>
1007e74b0:     	cmn	w23, #0x1
1007e74b4:     	b.eq	0x1007e7744 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x68c>
1007e74b8:     	ldr	x0, [x20, #0x140]
1007e74bc:     	str	x27, [x20, #0x140]
1007e74c0:     	cbz	x0, 0x1007e71fc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x144>
1007e74c4:     	ldr	x8, [x0]
1007e74c8:     	subs	x8, x8, #0x1
1007e74cc:     	str	x8, [x0]
1007e74d0:     	b.ne	0x1007e71fc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x144>
1007e74d4:     	ldr	x8, [x0, #0x8]
1007e74d8:     	ldr	x8, [x8, #0x30]
1007e74dc:     	blr	x8
1007e74e0:     	b	0x1007e71fc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x144>
1007e74e4:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e74e8:     	ldr	x2, [x8, #0xf20]
1007e74ec:     	add	x1, sp, #0x40
1007e74f0:     	mov	x0, x20
1007e74f4:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007e74f8:     	ldr	x8, [sp, #0x40]
1007e74fc:     	cmp	x8, x26
1007e7500:     	b.eq	0x1007e7520 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x468>
1007e7504:     	cbz	x8, 0x1007e7520 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x468>
1007e7508:     	add	x1, sp, #0x40
1007e750c:     	add	x8, sp, #0x40
1007e7510:     	orr	x2, x8, #0x8
1007e7514:     	add	x3, x8, #0x10
1007e7518:     	mov	x0, x20
1007e751c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007e7520:     	ldr	x23, [sp, #0x48]
1007e7524:     	ldr	x24, [x20, #0x140]
1007e7528:     	cmp	x24, x23
1007e752c:     	b.eq	0x1007e73bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x304>
1007e7530:     	cbz	x24, 0x1007e73bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x304>
1007e7534:     	cmp	x24, x26
1007e7538:     	b.eq	0x1007e73bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x304>
1007e753c:     	mov	x0, x24
1007e7540:     	mov	x8, x0
1007e7544:     	ldr	x0, [x0, #0x30]
1007e7548:     	cbz	x0, 0x1007e7608 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x550>
1007e754c:     	cmp	x0, x23
1007e7550:     	b.ne	0x1007e7540 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x488>
1007e7554:     	b	0x1007e75e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x530>
1007e7558:     	ldr	x8, [x23]
1007e755c:     	subs	x8, x8, #0x1
1007e7560:     	str	x8, [x23]
1007e7564:     	b.ne	0x1007e7578 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x4c0>
1007e7568:     	ldr	x8, [x23, #0x8]
1007e756c:     	ldr	x8, [x8, #0x30]
1007e7570:     	mov	x0, x23
1007e7574:     	blr	x8
1007e7578:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e757c:     	ldr	x2, [x8, #0xf30]
1007e7580:     	add	x1, sp, #0x40
1007e7584:     	mov	x0, x20
1007e7588:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007e758c:     	ldr	x8, [sp, #0x40]
1007e7590:     	cmp	x8, x26
1007e7594:     	b.eq	0x1007e75b4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x4fc>
1007e7598:     	cbz	x8, 0x1007e75b4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x4fc>
1007e759c:     	add	x1, sp, #0x40
1007e75a0:     	add	x8, sp, #0x40
1007e75a4:     	orr	x2, x8, #0x8
1007e75a8:     	add	x3, x8, #0x10
1007e75ac:     	mov	x0, x20
1007e75b0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007e75b4:     	ldr	x23, [sp, #0x48]
1007e75b8:     	ldr	x24, [x20, #0x140]
1007e75bc:     	cmp	x24, x23
1007e75c0:     	b.eq	0x1007e73bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x304>
1007e75c4:     	cbz	x24, 0x1007e73bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x304>
1007e75c8:     	cmp	x24, x26
1007e75cc:     	b.eq	0x1007e73bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x304>
1007e75d0:     	mov	x0, x24
1007e75d4:     	mov	x8, x0
1007e75d8:     	ldr	x0, [x0, #0x30]
1007e75dc:     	cbz	x0, 0x1007e7608 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x550>
1007e75e0:     	cmp	x0, x23
1007e75e4:     	b.ne	0x1007e75d4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x51c>
1007e75e8:     	str	xzr, [x8, #0x30]
1007e75ec:     	ldr	x8, [x0]
1007e75f0:     	subs	x8, x8, #0x1
1007e75f4:     	str	x8, [x0]
1007e75f8:     	b.ne	0x1007e7608 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x550>
1007e75fc:     	ldr	x8, [x0, #0x8]
1007e7600:     	ldr	x8, [x8, #0x30]
1007e7604:     	blr	x8
1007e7608:     	ldr	x8, [x24]
1007e760c:     	add	x8, x8, #0x1
1007e7610:     	str	x8, [x24]
1007e7614:     	ldr	x0, [x23, #0x30]
1007e7618:     	str	x24, [x23, #0x30]
1007e761c:     	cbz	x0, 0x1007e73bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x304>
1007e7620:     	ldr	x8, [x0]
1007e7624:     	subs	x8, x8, #0x1
1007e7628:     	str	x8, [x0]
1007e762c:     	b.ne	0x1007e73bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x304>
1007e7630:     	ldr	x8, [x0, #0x8]
1007e7634:     	ldr	x8, [x8, #0x30]
1007e7638:     	blr	x8
1007e763c:     	b	0x1007e73bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x304>
1007e7640:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e7644:     	ldr	x2, [x8, #0xf10]
1007e7648:     	add	x1, sp, #0x40
1007e764c:     	mov	x0, x20
1007e7650:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007e7654:     	ldr	x8, [sp, #0x40]
1007e7658:     	cmp	x8, x26
1007e765c:     	b.eq	0x1007e767c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x5c4>
1007e7660:     	cbz	x8, 0x1007e767c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x5c4>
1007e7664:     	add	x8, sp, #0x40
1007e7668:     	add	x1, sp, #0x40
1007e766c:     	orr	x2, x8, #0x8
1007e7670:     	add	x3, x8, #0x10
1007e7674:     	mov	x0, x20
1007e7678:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007e767c:     	ldr	x23, [sp, #0x48]
1007e7680:     	ldr	x24, [x20, #0x140]
1007e7684:     	mov	w1, #0x1d               ; =29
1007e7688:     	cmp	x24, x23
1007e768c:     	b.eq	0x1007e77d8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x720>
1007e7690:     	cbz	x24, 0x1007e7ab8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0xa00>
1007e7694:     	cmp	x24, x26
1007e7698:     	adrp	x25, 0x102603000 <_mod_consts+0x598>
1007e769c:     	b.eq	0x1007e77dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x724>
1007e76a0:     	mov	x0, x24
1007e76a4:     	mov	x8, x0
1007e76a8:     	ldr	x0, [x0, #0x30]
1007e76ac:     	cbz	x0, 0x1007e76d8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x620>
1007e76b0:     	cmp	x0, x23
1007e76b4:     	b.ne	0x1007e76a4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x5ec>
1007e76b8:     	str	xzr, [x8, #0x30]
1007e76bc:     	ldr	x8, [x0]
1007e76c0:     	subs	x8, x8, #0x1
1007e76c4:     	str	x8, [x0]
1007e76c8:     	b.ne	0x1007e76d8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x620>
1007e76cc:     	ldr	x8, [x0, #0x8]
1007e76d0:     	ldr	x8, [x8, #0x30]
1007e76d4:     	blr	x8
1007e76d8:     	ldr	x8, [x24]
1007e76dc:     	add	x8, x8, #0x1
1007e76e0:     	str	x8, [x24]
1007e76e4:     	ldr	x0, [x23, #0x30]
1007e76e8:     	str	x24, [x23, #0x30]
1007e76ec:     	cbz	x0, 0x1007e7700 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x648>
1007e76f0:     	ldr	x8, [x0]
1007e76f4:     	subs	x8, x8, #0x1
1007e76f8:     	str	x8, [x0]
1007e76fc:     	b.eq	0x1007e7ac8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0xa10>
1007e7700:     	mov	w1, #0x1d               ; =29
1007e7704:     	ldr	x23, [sp, #0x50]
1007e7708:     	cbnz	x23, 0x1007e77e4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x72c>
1007e770c:     	b	0x1007e77c4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x70c>
1007e7710:     	cmn	w23, #0x1
1007e7714:     	b.ne	0x1007e79f4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x93c>
1007e7718:     	ldr	q0, [x20, #0x60]
1007e771c:     	str	q0, [sp, #0x40]
1007e7720:     	ldr	x8, [x20, #0x70]
1007e7724:     	str	x8, [sp, #0x50]
1007e7728:     	stp	xzr, xzr, [x20, #0x68]
1007e772c:     	stur	xzr, [x20, #0x60]
1007e7730:     	mov	w1, #0x1d               ; =29
1007e7734:     	adrp	x25, 0x102603000 <_mod_consts+0x598>
1007e7738:     	mov	x23, x8
1007e773c:     	cbnz	x8, 0x1007e77e4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x72c>
1007e7740:     	b	0x1007e77c4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x70c>
1007e7744:     	ldr	q0, [x20, #0x60]
1007e7748:     	str	q0, [sp, #0x40]
1007e774c:     	ldr	x8, [x20, #0x70]
1007e7750:     	str	x8, [sp, #0x50]
1007e7754:     	stp	xzr, xzr, [x20, #0x68]
1007e7758:     	stur	xzr, [x20, #0x60]
1007e775c:     	mov	w1, #0x21               ; =33
1007e7760:     	adrp	x25, 0x102603000 <_mod_consts+0x598>
1007e7764:     	ldr	q0, [sp, #0x40]
1007e7768:     	str	q0, [sp, #0x60]
1007e776c:     	ldr	x8, [sp, #0x50]
1007e7770:     	str	x8, [sp, #0x70]
1007e7774:     	stp	xzr, xzr, [sp, #0x48]
1007e7778:     	str	xzr, [sp, #0x40]
1007e777c:     	ldr	x0, [x20, #0x140]
1007e7780:     	str	x27, [x20, #0x140]
1007e7784:     	cbz	x0, 0x1007e77ac <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x6f4>
1007e7788:     	ldr	x8, [x0]
1007e778c:     	subs	x8, x8, #0x1
1007e7790:     	str	x8, [x0]
1007e7794:     	b.ne	0x1007e77ac <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x6f4>
1007e7798:     	ldr	x8, [x0, #0x8]
1007e779c:     	ldr	x8, [x8, #0x30]
1007e77a0:     	mov	x23, x1
1007e77a4:     	blr	x8
1007e77a8:     	mov	x1, x23
1007e77ac:     	ldr	q0, [sp, #0x60]
1007e77b0:     	str	q0, [sp, #0x40]
1007e77b4:     	ldr	x8, [sp, #0x70]
1007e77b8:     	str	x8, [sp, #0x50]
1007e77bc:     	mov	x23, x8
1007e77c0:     	cbnz	x8, 0x1007e77e4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x72c>
1007e77c4:     	mov	x0, x22
1007e77c8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007e77cc:     	ldr	x8, [sp, #0x50]
1007e77d0:     	cbnz	x8, 0x1007e7810 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x758>
1007e77d4:     	b	0x1007e7838 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x780>
1007e77d8:     	adrp	x25, 0x102603000 <_mod_consts+0x598>
1007e77dc:     	ldr	x23, [sp, #0x50]
1007e77e0:     	cbz	x23, 0x1007e77c4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x70c>
1007e77e4:     	ldr	x8, [x23, #0x18]
1007e77e8:     	cmp	x8, x22
1007e77ec:     	b.eq	0x1007e783c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x784>
1007e77f0:     	mov	x0, x22
1007e77f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007e77f8:     	str	x23, [x0, #0x10]
1007e77fc:     	ldr	x8, [x23]
1007e7800:     	add	x8, x8, #0x1
1007e7804:     	str	x8, [x23]
1007e7808:     	ldr	x8, [sp, #0x50]
1007e780c:     	cbz	x8, 0x1007e7838 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x780>
1007e7810:     	ldr	x9, [x8]
1007e7814:     	subs	x9, x9, #0x1
1007e7818:     	str	x9, [x8]
1007e781c:     	b.ne	0x1007e7838 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x780>
1007e7820:     	ldr	x9, [x8, #0x8]
1007e7824:     	ldr	x9, [x9, #0x30]
1007e7828:     	mov	x23, x0
1007e782c:     	mov	x0, x8
1007e7830:     	blr	x9
1007e7834:     	mov	x0, x23
1007e7838:     	str	x0, [sp, #0x50]
1007e783c:     	ldp	x9, x8, [x21, #0xd8]
1007e7840:     	stp	x8, x9, [sp, #0x8]
1007e7844:     	str	x19, [sp]
1007e7848:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007e784c:     	add	x1, x1, #0xe82
1007e7850:     	mov	x0, x22
1007e7854:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007e7858:     	ldr	x0, [x25, #0xc10]
1007e785c:     	cmp	x22, x0
1007e7860:     	b.ne	0x1007e7884 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x7cc>
1007e7864:     	ldr	x8, [x0]
1007e7868:     	subs	x8, x8, #0x1
1007e786c:     	str	x8, [x0]
1007e7870:     	b.ne	0x1007e7880 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x7c8>
1007e7874:     	ldr	x8, [x0, #0x8]
1007e7878:     	ldr	x8, [x8, #0x30]
1007e787c:     	blr	x8
1007e7880:     	str	xzr, [x25, #0xc10]
1007e7884:     	ldr	x8, [x20, #0x38]
1007e7888:     	ldr	x9, [x8, #0x8]
1007e788c:     	ldp	x21, x9, [x9, #0x28]
1007e7890:     	str	x9, [x8, #0x8]
1007e7894:     	mov	w8, #-0x1               ; =-1
1007e7898:     	str	w8, [x21, #0x40]
1007e789c:     	ldr	x0, [x21, #0x10]
1007e78a0:     	cbz	x0, 0x1007e78b8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x800>
1007e78a4:     	str	xzr, [x21, #0x10]
1007e78a8:     	ldr	x8, [x0]
1007e78ac:     	subs	x8, x8, #0x1
1007e78b0:     	str	x8, [x0]
1007e78b4:     	b.eq	0x1007e79a0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x8e8>
1007e78b8:     	ldr	x8, [x21]
1007e78bc:     	subs	x8, x8, #0x1
1007e78c0:     	str	x8, [x21]
1007e78c4:     	b.eq	0x1007e79bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x904>
1007e78c8:     	str	xzr, [x21, #0x88]
1007e78cc:     	ldr	x8, [x19]
1007e78d0:     	subs	x8, x8, #0x1
1007e78d4:     	str	x8, [x19]
1007e78d8:     	b.eq	0x1007e79e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x928>
1007e78dc:     	ldr	x8, [sp, #0x50]
1007e78e0:     	ldp	x0, x21, [x20, #0x60]
1007e78e4:     	ldr	x19, [x20, #0x70]
1007e78e8:     	ldr	q0, [sp, #0x40]
1007e78ec:     	str	q0, [x20, #0x60]
1007e78f0:     	str	x8, [x20, #0x70]
1007e78f4:     	cbz	x0, 0x1007e7914 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x85c>
1007e78f8:     	ldr	x8, [x0]
1007e78fc:     	subs	x8, x8, #0x1
1007e7900:     	str	x8, [x0]
1007e7904:     	b.ne	0x1007e7914 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x85c>
1007e7908:     	ldr	x8, [x0, #0x8]
1007e790c:     	ldr	x8, [x8, #0x30]
1007e7910:     	blr	x8
1007e7914:     	cbz	x21, 0x1007e7938 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x880>
1007e7918:     	ldr	x8, [x21]
1007e791c:     	subs	x8, x8, #0x1
1007e7920:     	str	x8, [x21]
1007e7924:     	b.ne	0x1007e7938 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x880>
1007e7928:     	ldr	x8, [x21, #0x8]
1007e792c:     	ldr	x8, [x8, #0x30]
1007e7930:     	mov	x0, x21
1007e7934:     	blr	x8
1007e7938:     	mov	x0, #0x0                ; =0
1007e793c:     	cbz	x19, 0x1007e7968 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x8b0>
1007e7940:     	ldr	x8, [x19]
1007e7944:     	subs	x8, x8, #0x1
1007e7948:     	str	x8, [x19]
1007e794c:     	b.ne	0x1007e7968 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x8b0>
1007e7950:     	ldr	x8, [x19, #0x8]
1007e7954:     	ldr	x8, [x8, #0x30]
1007e7958:     	mov	x20, x0
1007e795c:     	mov	x0, x19
1007e7960:     	blr	x8
1007e7964:     	mov	x0, x20
1007e7968:     	ldur	x8, [x29, #-0x58]
1007e796c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e7970:     	ldr	x9, [x9, #0x10]
1007e7974:     	ldr	x9, [x9]
1007e7978:     	cmp	x9, x8
1007e797c:     	b.ne	0x1007e7ba0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0xae8>
1007e7980:     	ldp	x29, x30, [sp, #0xd0]
1007e7984:     	ldp	x20, x19, [sp, #0xc0]
1007e7988:     	ldp	x22, x21, [sp, #0xb0]
1007e798c:     	ldp	x24, x23, [sp, #0xa0]
1007e7990:     	ldp	x26, x25, [sp, #0x90]
1007e7994:     	ldp	x28, x27, [sp, #0x80]
1007e7998:     	add	sp, sp, #0xe0
1007e799c:     	ret
1007e79a0:     	ldr	x8, [x0, #0x8]
1007e79a4:     	ldr	x8, [x8, #0x30]
1007e79a8:     	blr	x8
1007e79ac:     	ldr	x8, [x21]
1007e79b0:     	subs	x8, x8, #0x1
1007e79b4:     	str	x8, [x21]
1007e79b8:     	b.ne	0x1007e78c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x810>
1007e79bc:     	ldr	x8, [x21, #0x8]
1007e79c0:     	ldr	x8, [x8, #0x30]
1007e79c4:     	mov	x0, x21
1007e79c8:     	blr	x8
1007e79cc:     	str	xzr, [x21, #0x88]
1007e79d0:     	ldr	x8, [x19]
1007e79d4:     	subs	x8, x8, #0x1
1007e79d8:     	str	x8, [x19]
1007e79dc:     	b.ne	0x1007e78dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x824>
1007e79e0:     	ldr	x8, [x19, #0x8]
1007e79e4:     	ldr	x8, [x8, #0x30]
1007e79e8:     	mov	x0, x19
1007e79ec:     	blr	x8
1007e79f0:     	b	0x1007e78dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x824>
1007e79f4:     	ldr	x8, [x20, #0x38]
1007e79f8:     	ldr	x9, [x8, #0x8]
1007e79fc:     	ldp	x20, x9, [x9, #0x28]
1007e7a00:     	str	x9, [x8, #0x8]
1007e7a04:     	mov	w8, #-0x1               ; =-1
1007e7a08:     	str	w8, [x20, #0x40]
1007e7a0c:     	ldr	x0, [x20, #0x10]
1007e7a10:     	cbz	x0, 0x1007e7a34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x97c>
1007e7a14:     	str	xzr, [x20, #0x10]
1007e7a18:     	ldr	x8, [x0]
1007e7a1c:     	subs	x8, x8, #0x1
1007e7a20:     	str	x8, [x0]
1007e7a24:     	b.ne	0x1007e7a34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x97c>
1007e7a28:     	ldr	x8, [x0, #0x8]
1007e7a2c:     	ldr	x8, [x8, #0x30]
1007e7a30:     	blr	x8
1007e7a34:     	ldr	x8, [x20]
1007e7a38:     	subs	x8, x8, #0x1
1007e7a3c:     	str	x8, [x20]
1007e7a40:     	b.ne	0x1007e7a54 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x99c>
1007e7a44:     	ldr	x8, [x20, #0x8]
1007e7a48:     	ldr	x8, [x8, #0x30]
1007e7a4c:     	mov	x0, x20
1007e7a50:     	blr	x8
1007e7a54:     	str	xzr, [x20, #0x88]
1007e7a58:     	ldr	x8, [x26]
1007e7a5c:     	add	x8, x8, #0x1
1007e7a60:     	str	x8, [x26]
1007e7a64:     	ldr	x8, [x19]
1007e7a68:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e7a6c:     	ldr	x0, [x0, #0x388]
1007e7a70:     	subs	x8, x8, #0x1
1007e7a74:     	str	x8, [x19]
1007e7a78:     	b.ne	0x1007e7968 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x8b0>
1007e7a7c:     	b	0x1007e7950 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x898>
1007e7a80:     	add	x1, sp, #0x40
1007e7a84:     	mov	x0, x20
1007e7a88:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007e7a8c:     	tbz	w0, #0x0, 0x1007e7b8c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0xad4>
1007e7a90:     	mov	w1, #0x0                ; =0
1007e7a94:     	adrp	x25, 0x102603000 <_mod_consts+0x598>
1007e7a98:     	ldr	x8, [sp, #0x50]
1007e7a9c:     	cbz	x8, 0x1007e7764 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x6ac>
1007e7aa0:     	ldr	x9, [x8, #0x18]
1007e7aa4:     	cmp	x9, x22
1007e7aa8:     	b.ne	0x1007e7764 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x6ac>
1007e7aac:     	ldr	w8, [x8, #0x24]
1007e7ab0:     	str	w8, [x22, #0x28]
1007e7ab4:     	b	0x1007e7764 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x6ac>
1007e7ab8:     	adrp	x25, 0x102603000 <_mod_consts+0x598>
1007e7abc:     	ldr	x23, [sp, #0x50]
1007e7ac0:     	cbnz	x23, 0x1007e77e4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x72c>
1007e7ac4:     	b	0x1007e77c4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x70c>
1007e7ac8:     	ldr	x8, [x0, #0x8]
1007e7acc:     	ldr	x8, [x8, #0x30]
1007e7ad0:     	blr	x8
1007e7ad4:     	mov	w1, #0x1d               ; =29
1007e7ad8:     	ldr	x23, [sp, #0x50]
1007e7adc:     	cbnz	x23, 0x1007e77e4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x72c>
1007e7ae0:     	b	0x1007e77c4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x70c>
1007e7ae4:     	ldr	x8, [x0]
1007e7ae8:     	subs	x8, x8, #0x1
1007e7aec:     	str	x8, [x0]
1007e7af0:     	b.ne	0x1007e7b00 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0xa48>
1007e7af4:     	ldr	x8, [x0, #0x8]
1007e7af8:     	ldr	x8, [x8, #0x30]
1007e7afc:     	blr	x8
1007e7b00:     	ldr	x8, [x26]
1007e7b04:     	add	x8, x8, #0x1
1007e7b08:     	str	x8, [x26]
1007e7b0c:     	ldr	x8, [x20, #0x38]
1007e7b10:     	ldr	x9, [x8, #0x8]
1007e7b14:     	ldp	x20, x9, [x9, #0x28]
1007e7b18:     	str	x9, [x8, #0x8]
1007e7b1c:     	mov	w8, #-0x1               ; =-1
1007e7b20:     	str	w8, [x20, #0x40]
1007e7b24:     	ldr	x0, [x20, #0x10]
1007e7b28:     	cbz	x0, 0x1007e7b4c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0xa94>
1007e7b2c:     	str	xzr, [x20, #0x10]
1007e7b30:     	ldr	x8, [x0]
1007e7b34:     	subs	x8, x8, #0x1
1007e7b38:     	str	x8, [x0]
1007e7b3c:     	b.ne	0x1007e7b4c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0xa94>
1007e7b40:     	ldr	x8, [x0, #0x8]
1007e7b44:     	ldr	x8, [x8, #0x30]
1007e7b48:     	blr	x8
1007e7b4c:     	ldr	x8, [x20]
1007e7b50:     	subs	x8, x8, #0x1
1007e7b54:     	str	x8, [x20]
1007e7b58:     	b.ne	0x1007e7b6c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0xab4>
1007e7b5c:     	ldr	x8, [x20, #0x8]
1007e7b60:     	ldr	x8, [x8, #0x30]
1007e7b64:     	mov	x0, x20
1007e7b68:     	blr	x8
1007e7b6c:     	str	xzr, [x20, #0x88]
1007e7b70:     	b	0x1007e7a64 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x9ac>
1007e7b74:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e7b78:     	ldr	x2, [x8, #0xcc8]
1007e7b7c:     	add	x1, sp, #0x40
1007e7b80:     	mov	x0, x20
1007e7b84:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007e7b88:     	b	0x1007e775c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x6a4>
1007e7b8c:     	mov	w1, #0x1e               ; =30
1007e7b90:     	adrp	x25, 0x102603000 <_mod_consts+0x598>
1007e7b94:     	ldr	x8, [sp, #0x50]
1007e7b98:     	cbnz	x8, 0x1007e7aa0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x9e8>
1007e7b9c:     	b	0x1007e7764 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__1_enqueue+0x6ac>
1007e7ba0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001007e7ba4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe>:
1007e7ba4:     	sub	sp, sp, #0x130
1007e7ba8:     	stp	x28, x27, [sp, #0xd0]
1007e7bac:     	stp	x26, x25, [sp, #0xe0]
1007e7bb0:     	stp	x24, x23, [sp, #0xf0]
1007e7bb4:     	stp	x22, x21, [sp, #0x100]
1007e7bb8:     	stp	x20, x19, [sp, #0x110]
1007e7bbc:     	stp	x29, x30, [sp, #0x120]
1007e7bc0:     	add	x29, sp, #0x120
1007e7bc4:     	mov	x22, x1
1007e7bc8:     	mov	x21, x0
1007e7bcc:     	ldp	x28, x19, [x2]
1007e7bd0:     	stp	xzr, xzr, [x29, #-0x70]
1007e7bd4:     	stur	xzr, [x29, #-0x60]
1007e7bd8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007e7bdc:     	add	x8, x8, #0xf78
1007e7be0:     	ldr	x20, [x8, #0x10]
1007e7be4:     	ldr	x8, [x20]
1007e7be8:     	add	x8, x8, #0x1
1007e7bec:     	str	x8, [x20]
1007e7bf0:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e7bf4:     	ldr	x23, [x8, #0xc18]
1007e7bf8:     	cbz	x23, 0x1007e7c38 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x94>
1007e7bfc:     	ldr	x8, [x23]
1007e7c00:     	cmp	x8, #0x2
1007e7c04:     	b.lt	0x1007e7c14 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x70>
1007e7c08:     	sub	x8, x8, #0x1
1007e7c0c:     	str	x8, [x23]
1007e7c10:     	b	0x1007e7c38 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x94>
1007e7c14:     	ldr	x9, [x23, #0x10]
1007e7c18:     	cbz	x9, 0x1007e7c60 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xbc>
1007e7c1c:     	subs	x8, x8, #0x1
1007e7c20:     	str	x8, [x23]
1007e7c24:     	b.ne	0x1007e7c38 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x94>
1007e7c28:     	ldr	x8, [x23, #0x8]
1007e7c2c:     	ldr	x8, [x8, #0x30]
1007e7c30:     	mov	x0, x23
1007e7c34:     	blr	x8
1007e7c38:     	adrp	x24, 0x102603000 <_mod_consts+0x598>
1007e7c3c:     	add	x24, x24, #0xbb8
1007e7c40:     	ldr	x1, [x24]
1007e7c44:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007e7c48:     	ldr	x2, [x8, #0xaa0]
1007e7c4c:     	mov	x0, x21
1007e7c50:     	mov	w3, #0x40               ; =64
1007e7c54:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007e7c58:     	mov	x23, x0
1007e7c5c:     	str	x0, [x24, #0x60]
1007e7c60:     	ldr	x9, [x21, #0x38]
1007e7c64:     	add	x10, x23, #0x58
1007e7c68:     	ldr	x8, [x9, #0x8]
1007e7c6c:     	str	x8, [x23, #0x88]
1007e7c70:     	str	x10, [x9, #0x8]
1007e7c74:     	cbz	x8, 0x1007e7cc0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x11c>
1007e7c78:     	ldrb	w9, [x8, #0x45]
1007e7c7c:     	cmp	w9, #0x1
1007e7c80:     	b.eq	0x1007e7ca0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xfc>
1007e7c84:     	ldr	x9, [x8, #0x38]
1007e7c88:     	ldr	x10, [x8, #0x20]
1007e7c8c:     	ldrsw	x11, [x10, #0xa8]
1007e7c90:     	add	x10, x10, x11, lsl #1
1007e7c94:     	add	x10, x10, #0xb8
1007e7c98:     	cmp	x9, x10
1007e7c9c:     	b.lo	0x1007e7cc0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x11c>
1007e7ca0:     	ldr	x9, [x23, #0x80]
1007e7ca4:     	cbz	x9, 0x1007e7cc0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x11c>
1007e7ca8:     	ldr	x8, [x8, #0x28]
1007e7cac:     	str	x8, [x9, #0x10]
1007e7cb0:     	cbz	x8, 0x1007e7cc0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x11c>
1007e7cb4:     	ldr	x9, [x8]
1007e7cb8:     	add	x9, x9, #0x1
1007e7cbc:     	str	x9, [x8]
1007e7cc0:     	mov	x26, #0x0               ; =0
1007e7cc4:     	ldr	x8, [x23]
1007e7cc8:     	add	x8, x8, #0x1
1007e7ccc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e7cd0:     	ldr	x9, [x9, #0x380]
1007e7cd4:     	cmp	x19, x9
1007e7cd8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e7cdc:     	ldr	x9, [x9, #0x388]
1007e7ce0:     	ccmp	x19, x9, #0x4, ne
1007e7ce4:     	cset	w9, eq
1007e7ce8:     	str	w9, [sp, #0x4c]
1007e7cec:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e7cf0:     	ldr	x27, [x27, #0x3a0]
1007e7cf4:     	str	wzr, [x23, #0x40]
1007e7cf8:     	str	x8, [x23]
1007e7cfc:     	str	x20, [sp, #0x40]
1007e7d00:     	mov	x24, x20
1007e7d04:     	ldr	x8, [x22, #0xf0]
1007e7d08:     	ldr	x1, [x8, #0x10]
1007e7d0c:     	cbz	x1, 0x1007e81e4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x640>
1007e7d10:     	mov	w8, #0x27               ; =39
1007e7d14:     	str	w8, [x23, #0x28]
1007e7d18:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e7d1c:     	ldr	x2, [x8, #0xf18]
1007e7d20:     	mov	x0, x21
1007e7d24:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007e7d28:     	cbz	x0, 0x1007e81ac <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x608>
1007e7d2c:     	cmp	x0, x27
1007e7d30:     	b.eq	0x1007e7e00 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x25c>
1007e7d34:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e7d38:     	ldr	x8, [x8, #0x380]
1007e7d3c:     	cmp	x0, x8
1007e7d40:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e7d44:     	ldr	x8, [x8, #0x388]
1007e7d48:     	ccmp	x0, x8, #0x4, ne
1007e7d4c:     	b.ne	0x1007e7d68 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1c4>
1007e7d50:     	mov	w25, #0x0               ; =0
1007e7d54:     	ldr	x8, [x0]
1007e7d58:     	subs	x8, x8, #0x1
1007e7d5c:     	str	x8, [x0]
1007e7d60:     	b.ne	0x1007e7e20 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x27c>
1007e7d64:     	b	0x1007e7e14 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x270>
1007e7d68:     	ldr	x8, [x0, #0x8]
1007e7d6c:     	ldr	x9, [x8, #0x60]
1007e7d70:     	cbz	x9, 0x1007e7d98 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1f4>
1007e7d74:     	ldr	x9, [x9, #0x48]
1007e7d78:     	cbz	x9, 0x1007e7d98 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1f4>
1007e7d7c:     	mov	x27, x0
1007e7d80:     	blr	x9
1007e7d84:     	sxtw	x0, w0
1007e7d88:     	cmp	x0, #0x0
1007e7d8c:     	b.le	0x1007e7db8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x214>
1007e7d90:     	mov	w25, #0x1               ; =1
1007e7d94:     	b	0x1007e7dbc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x218>
1007e7d98:     	ldr	x9, [x8, #0x70]
1007e7d9c:     	cbz	x9, 0x1007e7ddc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x238>
1007e7da0:     	ldr	x9, [x9]
1007e7da4:     	cbz	x9, 0x1007e7ddc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x238>
1007e7da8:     	mov	x27, x0
1007e7dac:     	blr	x9
1007e7db0:     	cmp	x0, #0x0
1007e7db4:     	b.gt	0x1007e7d90 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1ec>
1007e7db8:     	csetm	w25, ne
1007e7dbc:     	mov	x0, x27
1007e7dc0:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e7dc4:     	ldr	x27, [x27, #0x3a0]
1007e7dc8:     	ldr	x8, [x0]
1007e7dcc:     	subs	x8, x8, #0x1
1007e7dd0:     	str	x8, [x0]
1007e7dd4:     	b.ne	0x1007e7e20 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x27c>
1007e7dd8:     	b	0x1007e7e14 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x270>
1007e7ddc:     	ldr	x8, [x8, #0x68]
1007e7de0:     	cbz	x8, 0x1007e7e00 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x25c>
1007e7de4:     	ldr	x8, [x8]
1007e7de8:     	cbz	x8, 0x1007e7e00 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x25c>
1007e7dec:     	mov	x27, x0
1007e7df0:     	blr	x8
1007e7df4:     	cmp	x0, #0x0
1007e7df8:     	b.gt	0x1007e7d90 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1ec>
1007e7dfc:     	b	0x1007e7db8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x214>
1007e7e00:     	mov	w25, #0x1               ; =1
1007e7e04:     	ldr	x8, [x0]
1007e7e08:     	subs	x8, x8, #0x1
1007e7e0c:     	str	x8, [x0]
1007e7e10:     	b.ne	0x1007e7e20 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x27c>
1007e7e14:     	ldr	x8, [x0, #0x8]
1007e7e18:     	ldr	x8, [x8, #0x30]
1007e7e1c:     	blr	x8
1007e7e20:     	cbnz	w25, 0x1007e81a4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x600>
1007e7e24:     	cbz	x28, 0x1007e82f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x754>
1007e7e28:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e7e2c:     	ldr	x2, [x8, #0xf50]
1007e7e30:     	mov	x0, x21
1007e7e34:     	mov	x1, x28
1007e7e38:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007e7e3c:     	cbz	x0, 0x1007e83e4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x840>
1007e7e40:     	mov	x27, x0
1007e7e44:     	ldr	x8, [x22, #0xe0]
1007e7e48:     	ldr	x0, [x8, #0x10]
1007e7e4c:     	cbz	x0, 0x1007e8410 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x86c>
1007e7e50:     	mov	x20, x19
1007e7e54:     	mov	x19, x22
1007e7e58:     	mov	x22, x28
1007e7e5c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007e7e60:     	add	x8, x8, #0xf78
1007e7e64:     	ldr	x1, [x8, #0x18]
1007e7e68:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
1007e7e6c:     	cbz	x0, 0x1007e8518 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x974>
1007e7e70:     	mov	x28, x0
1007e7e74:     	mov	w8, #0x28               ; =40
1007e7e78:     	str	w8, [x23, #0x28]
1007e7e7c:     	mov	x0, x21
1007e7e80:     	mov	x1, x27
1007e7e84:     	mov	x2, x28
1007e7e88:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007e7e8c:     	mov	x25, x0
1007e7e90:     	ldr	x8, [x27]
1007e7e94:     	subs	x8, x8, #0x1
1007e7e98:     	str	x8, [x27]
1007e7e9c:     	b.eq	0x1007e7ec0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x31c>
1007e7ea0:     	ldr	x8, [x28]
1007e7ea4:     	subs	x8, x8, #0x1
1007e7ea8:     	str	x8, [x28]
1007e7eac:     	b.eq	0x1007e7ee0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x33c>
1007e7eb0:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e7eb4:     	ldr	x27, [x27, #0x3a0]
1007e7eb8:     	cbnz	x25, 0x1007e7efc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x358>
1007e7ebc:     	b	0x1007e8570 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x9cc>
1007e7ec0:     	ldr	x8, [x27, #0x8]
1007e7ec4:     	ldr	x8, [x8, #0x30]
1007e7ec8:     	mov	x0, x27
1007e7ecc:     	blr	x8
1007e7ed0:     	ldr	x8, [x28]
1007e7ed4:     	subs	x8, x8, #0x1
1007e7ed8:     	str	x8, [x28]
1007e7edc:     	b.ne	0x1007e7eb0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x30c>
1007e7ee0:     	ldr	x8, [x28, #0x8]
1007e7ee4:     	ldr	x8, [x8, #0x30]
1007e7ee8:     	mov	x0, x28
1007e7eec:     	blr	x8
1007e7ef0:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e7ef4:     	ldr	x27, [x27, #0x3a0]
1007e7ef8:     	cbz	x25, 0x1007e8570 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x9cc>
1007e7efc:     	mov	x28, x22
1007e7f00:     	cbz	x26, 0x1007e7f14 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x370>
1007e7f04:     	ldr	x8, [x26]
1007e7f08:     	subs	x8, x8, #0x1
1007e7f0c:     	str	x8, [x26]
1007e7f10:     	b.eq	0x1007e7f94 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x3f0>
1007e7f14:     	cmp	x25, x27
1007e7f18:     	mov	x22, x19
1007e7f1c:     	mov	x19, x20
1007e7f20:     	b.eq	0x1007e7fd8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x434>
1007e7f24:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e7f28:     	ldr	x8, [x8, #0x380]
1007e7f2c:     	cmp	x25, x8
1007e7f30:     	b.eq	0x1007e82c4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x720>
1007e7f34:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e7f38:     	ldr	x8, [x8, #0x388]
1007e7f3c:     	cmp	x25, x8
1007e7f40:     	b.eq	0x1007e82c4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x720>
1007e7f44:     	ldr	x8, [x25, #0x8]
1007e7f48:     	ldr	x9, [x8, #0x60]
1007e7f4c:     	cbz	x9, 0x1007e7f70 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x3cc>
1007e7f50:     	ldr	x9, [x9, #0x48]
1007e7f54:     	cbz	x9, 0x1007e7f70 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x3cc>
1007e7f58:     	mov	x0, x25
1007e7f5c:     	blr	x9
1007e7f60:     	sxtw	x0, w0
1007e7f64:     	cmp	x0, #0x0
1007e7f68:     	b.gt	0x1007e7fd8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x434>
1007e7f6c:     	b	0x1007e88a4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xd00>
1007e7f70:     	ldr	x9, [x8, #0x70]
1007e7f74:     	cbz	x9, 0x1007e7fb8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x414>
1007e7f78:     	ldr	x9, [x9]
1007e7f7c:     	cbz	x9, 0x1007e7fb8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x414>
1007e7f80:     	mov	x0, x25
1007e7f84:     	blr	x9
1007e7f88:     	cmp	x0, #0x0
1007e7f8c:     	b.gt	0x1007e7fd8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x434>
1007e7f90:     	b	0x1007e88a4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xd00>
1007e7f94:     	ldr	x8, [x26, #0x8]
1007e7f98:     	ldr	x8, [x8, #0x30]
1007e7f9c:     	mov	x0, x26
1007e7fa0:     	blr	x8
1007e7fa4:     	cmp	x25, x27
1007e7fa8:     	mov	x22, x19
1007e7fac:     	mov	x19, x20
1007e7fb0:     	b.ne	0x1007e7f24 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x380>
1007e7fb4:     	b	0x1007e7fd8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x434>
1007e7fb8:     	ldr	x8, [x8, #0x68]
1007e7fbc:     	cbz	x8, 0x1007e7fd8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x434>
1007e7fc0:     	ldr	x8, [x8]
1007e7fc4:     	cbz	x8, 0x1007e7fd8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x434>
1007e7fc8:     	mov	x0, x25
1007e7fcc:     	blr	x8
1007e7fd0:     	cmp	x0, #0x0
1007e7fd4:     	b.le	0x1007e88a4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xd00>
1007e7fd8:     	cbz	x24, 0x1007e85a0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x9fc>
1007e7fdc:     	str	x24, [sp, #0x90]
1007e7fe0:     	mov	x0, x21
1007e7fe4:     	mov	x1, x25
1007e7fe8:     	bl	0x10256fa2c <_BUILTIN_LEN>
1007e7fec:     	cbz	x0, 0x1007e81c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x624>
1007e7ff0:     	mov	x26, x0
1007e7ff4:     	add	x0, sp, #0x90
1007e7ff8:     	mov	x1, x26
1007e7ffc:     	bl	0x102579a8c <_INPLACE_OPERATION_ADD_OBJECT_LONG>
1007e8000:     	ldr	x8, [x26]
1007e8004:     	subs	x8, x8, #0x1
1007e8008:     	str	x8, [x26]
1007e800c:     	b.ne	0x1007e8030 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x48c>
1007e8010:     	ldr	x8, [x26, #0x8]
1007e8014:     	ldr	x8, [x8, #0x30]
1007e8018:     	mov	x27, x0
1007e801c:     	mov	x0, x26
1007e8020:     	blr	x8
1007e8024:     	mov	x0, x27
1007e8028:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e802c:     	ldr	x27, [x27, #0x3a0]
1007e8030:     	tbz	w0, #0x0, 0x1007e81c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x624>
1007e8034:     	ldr	x24, [sp, #0x90]
1007e8038:     	ldr	x8, [x22, #0xe0]
1007e803c:     	ldr	x1, [x8, #0x10]
1007e8040:     	cbz	x1, 0x1007e8684 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xae0>
1007e8044:     	mov	x0, x24
1007e8048:     	bl	0x102587508 <_RICH_COMPARE_GT_NBOOL_OBJECT_OBJECT>
1007e804c:     	cmp	w0, #0x1
1007e8050:     	b.eq	0x1007e8760 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xbbc>
1007e8054:     	cmn	w0, #0x1
1007e8058:     	b.eq	0x1007e87a8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xc04>
1007e805c:     	cmp	x19, x27
1007e8060:     	b.eq	0x1007e80dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x538>
1007e8064:     	ldr	w8, [sp, #0x4c]
1007e8068:     	tbnz	w8, #0x0, 0x1007e8124 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x580>
1007e806c:     	ldr	x8, [x19, #0x8]
1007e8070:     	ldr	x9, [x8, #0x60]
1007e8074:     	cbz	x9, 0x1007e8098 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x4f4>
1007e8078:     	ldr	x9, [x9, #0x48]
1007e807c:     	cbz	x9, 0x1007e8098 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x4f4>
1007e8080:     	mov	x0, x19
1007e8084:     	blr	x9
1007e8088:     	sxtw	x0, w0
1007e808c:     	cmp	x0, #0x0
1007e8090:     	b.gt	0x1007e80dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x538>
1007e8094:     	b	0x1007e8120 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x57c>
1007e8098:     	ldr	x9, [x8, #0x70]
1007e809c:     	cbz	x9, 0x1007e80bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x518>
1007e80a0:     	ldr	x9, [x9]
1007e80a4:     	cbz	x9, 0x1007e80bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x518>
1007e80a8:     	mov	x0, x19
1007e80ac:     	blr	x9
1007e80b0:     	cmp	x0, #0x0
1007e80b4:     	b.gt	0x1007e80dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x538>
1007e80b8:     	b	0x1007e8120 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x57c>
1007e80bc:     	ldr	x8, [x8, #0x68]
1007e80c0:     	cbz	x8, 0x1007e80dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x538>
1007e80c4:     	ldr	x8, [x8]
1007e80c8:     	cbz	x8, 0x1007e80dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x538>
1007e80cc:     	mov	x0, x19
1007e80d0:     	blr	x8
1007e80d4:     	cmp	x0, #0x0
1007e80d8:     	b.le	0x1007e8120 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x57c>
1007e80dc:     	ldr	x8, [x22, #0xd8]
1007e80e0:     	ldr	x1, [x8, #0x10]
1007e80e4:     	cbz	x1, 0x1007e87c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xc24>
1007e80e8:     	mov	w8, #0x30               ; =48
1007e80ec:     	str	w8, [x23, #0x28]
1007e80f0:     	mov	x0, x21
1007e80f4:     	mov	x2, x25
1007e80f8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007e80fc:     	cbz	x0, 0x1007e88c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xd24>
1007e8100:     	ldr	x8, [x0]
1007e8104:     	subs	x8, x8, #0x1
1007e8108:     	str	x8, [x0]
1007e810c:     	b.ne	0x1007e8124 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x580>
1007e8110:     	ldr	x8, [x0, #0x8]
1007e8114:     	ldr	x8, [x8, #0x30]
1007e8118:     	blr	x8
1007e811c:     	b	0x1007e8124 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x580>
1007e8120:     	cbnz	x0, 0x1007e9260 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x16bc>
1007e8124:     	ldr	x26, [x21, #0x10]
1007e8128:     	ldr	x8, [x26, #0x28]
1007e812c:     	add	x8, x8, #0x160
1007e8130:     	ldar	w8, [x8]
1007e8134:     	cbnz	w8, 0x1007e8144 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x5a0>
1007e8138:     	add	x8, x26, #0x78
1007e813c:     	ldar	w8, [x8]
1007e8140:     	cbz	w8, 0x1007e8154 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x5b0>
1007e8144:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1007e8148:     	tbz	w0, #0x1f, 0x1007e8154 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x5b0>
1007e814c:     	ldur	x8, [x21, #0x60]
1007e8150:     	cbnz	x8, 0x1007e8188 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x5e4>
1007e8154:     	add	x8, x26, #0x68
1007e8158:     	ldar	w8, [x8]
1007e815c:     	cbz	w8, 0x1007e816c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x5c8>
1007e8160:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1007e8164:     	mov	x0, x21
1007e8168:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1007e816c:     	ldr	x1, [x21, #0x90]
1007e8170:     	mov	x26, x25
1007e8174:     	cbz	x1, 0x1007e7d04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x160>
1007e8178:     	str	xzr, [x21, #0x90]
1007e817c:     	mov	x0, x21
1007e8180:     	bl	0x1007ebe04 <_SET_CURRENT_EXCEPTION_TYPE0>
1007e8184:     	ldr	x8, [x21, #0x60]
1007e8188:     	stur	x8, [x29, #-0x70]
1007e818c:     	ldur	q0, [x21, #0x68]
1007e8190:     	stur	q0, [x29, #-0x68]
1007e8194:     	stp	xzr, xzr, [x21, #0x60]
1007e8198:     	stur	xzr, [x21, #0x70]
1007e819c:     	mov	w1, #0x27               ; =39
1007e81a0:     	b	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e81a4:     	cmn	w25, #0x1
1007e81a8:     	b.ne	0x1007e82c0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x71c>
1007e81ac:     	ldr	q0, [x21, #0x60]
1007e81b0:     	stur	q0, [x29, #-0x70]
1007e81b4:     	ldr	x8, [x21, #0x70]
1007e81b8:     	stur	x8, [x29, #-0x60]
1007e81bc:     	stp	xzr, xzr, [x21, #0x68]
1007e81c0:     	stur	xzr, [x21, #0x60]
1007e81c4:     	b	0x1007e82b4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x710>
1007e81c8:     	ldr	q0, [x21, #0x60]
1007e81cc:     	stur	q0, [x29, #-0x70]
1007e81d0:     	ldr	x8, [x21, #0x70]
1007e81d4:     	stur	x8, [x29, #-0x60]
1007e81d8:     	stp	xzr, xzr, [x21, #0x68]
1007e81dc:     	stur	xzr, [x21, #0x60]
1007e81e0:     	b	0x1007e867c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xad8>
1007e81e4:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e81e8:     	ldr	x2, [x8, #0xf10]
1007e81ec:     	sub	x20, x29, #0x70
1007e81f0:     	sub	x1, x29, #0x70
1007e81f4:     	mov	x0, x21
1007e81f8:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007e81fc:     	ldur	x8, [x29, #-0x70]
1007e8200:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8204:     	ldr	x9, [x9, #0x388]
1007e8208:     	cmp	x8, x9
1007e820c:     	ccmp	x8, #0x0, #0x4, ne
1007e8210:     	b.eq	0x1007e8228 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x684>
1007e8214:     	sub	x1, x29, #0x70
1007e8218:     	orr	x2, x20, #0x8
1007e821c:     	add	x3, x20, #0x10
1007e8220:     	mov	x0, x21
1007e8224:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007e8228:     	ldur	x20, [x29, #-0x68]
1007e822c:     	ldr	x25, [x21, #0x140]
1007e8230:     	cmp	x25, x20
1007e8234:     	ccmp	x25, #0x0, #0x4, ne
1007e8238:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e823c:     	ldr	x8, [x8, #0x388]
1007e8240:     	ccmp	x25, x8, #0x4, ne
1007e8244:     	b.eq	0x1007e82b4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x710>
1007e8248:     	mov	x0, x25
1007e824c:     	mov	x8, x0
1007e8250:     	ldr	x0, [x0, #0x30]
1007e8254:     	cbz	x0, 0x1007e8280 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x6dc>
1007e8258:     	cmp	x0, x20
1007e825c:     	b.ne	0x1007e824c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x6a8>
1007e8260:     	str	xzr, [x8, #0x30]
1007e8264:     	ldr	x8, [x0]
1007e8268:     	subs	x8, x8, #0x1
1007e826c:     	str	x8, [x0]
1007e8270:     	b.ne	0x1007e8280 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x6dc>
1007e8274:     	ldr	x8, [x0, #0x8]
1007e8278:     	ldr	x8, [x8, #0x30]
1007e827c:     	blr	x8
1007e8280:     	ldr	x8, [x25]
1007e8284:     	add	x8, x8, #0x1
1007e8288:     	str	x8, [x25]
1007e828c:     	ldr	x0, [x20, #0x30]
1007e8290:     	str	x25, [x20, #0x30]
1007e8294:     	cbz	x0, 0x1007e82b4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x710>
1007e8298:     	ldr	x8, [x0]
1007e829c:     	subs	x8, x8, #0x1
1007e82a0:     	str	x8, [x0]
1007e82a4:     	b.ne	0x1007e82b4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x710>
1007e82a8:     	ldr	x8, [x0, #0x8]
1007e82ac:     	ldr	x8, [x8, #0x30]
1007e82b0:     	blr	x8
1007e82b4:     	mov	w1, #0x27               ; =39
1007e82b8:     	mov	x25, x26
1007e82bc:     	b	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e82c0:     	mov	x25, x26
1007e82c4:     	cmp	x19, x27
1007e82c8:     	b.eq	0x1007e8a00 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xe5c>
1007e82cc:     	ldr	w8, [sp, #0x4c]
1007e82d0:     	tbnz	w8, #0x0, 0x1007e8b6c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xfc8>
1007e82d4:     	ldr	x8, [x19, #0x8]
1007e82d8:     	ldr	x9, [x8, #0x60]
1007e82dc:     	cbz	x9, 0x1007e88e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xd44>
1007e82e0:     	ldr	x9, [x9, #0x48]
1007e82e4:     	cbz	x9, 0x1007e88e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xd44>
1007e82e8:     	mov	x0, x19
1007e82ec:     	blr	x9
1007e82f0:     	sxtw	x0, w0
1007e82f4:     	b	0x1007e89f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xe54>
1007e82f8:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e82fc:     	ldr	x2, [x8, #0xf48]
1007e8300:     	sub	x1, x29, #0x70
1007e8304:     	mov	x0, x21
1007e8308:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007e830c:     	ldur	x8, [x29, #-0x70]
1007e8310:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8314:     	ldr	x9, [x9, #0x388]
1007e8318:     	cmp	x8, x9
1007e831c:     	b.eq	0x1007e833c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x798>
1007e8320:     	cbz	x8, 0x1007e833c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x798>
1007e8324:     	sub	x8, x29, #0x70
1007e8328:     	sub	x1, x29, #0x70
1007e832c:     	orr	x2, x8, #0x8
1007e8330:     	add	x3, x8, #0x10
1007e8334:     	mov	x0, x21
1007e8338:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007e833c:     	mov	x25, #0x0               ; =0
1007e8340:     	ldur	x24, [x29, #-0x68]
1007e8344:     	ldr	x26, [x21, #0x140]
1007e8348:     	mov	w1, #0x28               ; =40
1007e834c:     	cmp	x26, x24
1007e8350:     	b.eq	0x1007e83dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x838>
1007e8354:     	cbz	x26, 0x1007e83dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x838>
1007e8358:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e835c:     	ldr	x8, [x8, #0x388]
1007e8360:     	cmp	x26, x8
1007e8364:     	b.eq	0x1007e83dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x838>
1007e8368:     	mov	x0, x26
1007e836c:     	mov	x8, x0
1007e8370:     	ldr	x0, [x0, #0x30]
1007e8374:     	cbz	x0, 0x1007e83a0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x7fc>
1007e8378:     	cmp	x0, x24
1007e837c:     	b.ne	0x1007e836c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x7c8>
1007e8380:     	str	xzr, [x8, #0x30]
1007e8384:     	ldr	x8, [x0]
1007e8388:     	subs	x8, x8, #0x1
1007e838c:     	str	x8, [x0]
1007e8390:     	b.ne	0x1007e83a0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x7fc>
1007e8394:     	ldr	x8, [x0, #0x8]
1007e8398:     	ldr	x8, [x8, #0x30]
1007e839c:     	blr	x8
1007e83a0:     	ldr	x8, [x26]
1007e83a4:     	add	x8, x8, #0x1
1007e83a8:     	str	x8, [x26]
1007e83ac:     	ldr	x0, [x24, #0x30]
1007e83b0:     	str	x26, [x24, #0x30]
1007e83b4:     	cbz	x0, 0x1007e83d4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x830>
1007e83b8:     	ldr	x8, [x0]
1007e83bc:     	subs	x8, x8, #0x1
1007e83c0:     	str	x8, [x0]
1007e83c4:     	b.ne	0x1007e83d4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x830>
1007e83c8:     	ldr	x8, [x0, #0x8]
1007e83cc:     	ldr	x8, [x8, #0x30]
1007e83d0:     	blr	x8
1007e83d4:     	mov	x25, #0x0               ; =0
1007e83d8:     	mov	w1, #0x28               ; =40
1007e83dc:     	ldr	x24, [sp, #0x40]
1007e83e0:     	b	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e83e4:     	ldr	q0, [x21, #0x60]
1007e83e8:     	stur	q0, [x29, #-0x70]
1007e83ec:     	ldr	x8, [x21, #0x70]
1007e83f0:     	stur	x8, [x29, #-0x60]
1007e83f4:     	stp	xzr, xzr, [x21, #0x68]
1007e83f8:     	stur	xzr, [x21, #0x60]
1007e83fc:     	mov	w1, #0x28               ; =40
1007e8400:     	mov	x25, x26
1007e8404:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8408:     	ldr	x27, [x27, #0x3a0]
1007e840c:     	b	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e8410:     	ldr	x8, [x27]
1007e8414:     	subs	x8, x8, #0x1
1007e8418:     	str	x8, [x27]
1007e841c:     	b.ne	0x1007e8430 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x88c>
1007e8420:     	ldr	x8, [x27, #0x8]
1007e8424:     	ldr	x8, [x8, #0x30]
1007e8428:     	mov	x0, x27
1007e842c:     	blr	x8
1007e8430:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e8434:     	ldr	x2, [x8, #0xf58]
1007e8438:     	sub	x1, x29, #0x70
1007e843c:     	mov	x0, x21
1007e8440:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007e8444:     	ldur	x8, [x29, #-0x70]
1007e8448:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e844c:     	ldr	x9, [x9, #0x388]
1007e8450:     	cmp	x8, x9
1007e8454:     	b.eq	0x1007e8474 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x8d0>
1007e8458:     	cbz	x8, 0x1007e8474 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x8d0>
1007e845c:     	sub	x8, x29, #0x70
1007e8460:     	sub	x1, x29, #0x70
1007e8464:     	orr	x2, x8, #0x8
1007e8468:     	add	x3, x8, #0x10
1007e846c:     	mov	x0, x21
1007e8470:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007e8474:     	ldur	x20, [x29, #-0x68]
1007e8478:     	ldr	x25, [x21, #0x140]
1007e847c:     	mov	w1, #0x28               ; =40
1007e8480:     	cmp	x25, x20
1007e8484:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8488:     	ldr	x27, [x27, #0x3a0]
1007e848c:     	b.eq	0x1007e82b8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x714>
1007e8490:     	cbz	x25, 0x1007e82b8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x714>
1007e8494:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8498:     	ldr	x8, [x8, #0x388]
1007e849c:     	cmp	x25, x8
1007e84a0:     	b.eq	0x1007e82b8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x714>
1007e84a4:     	mov	x0, x25
1007e84a8:     	mov	x8, x0
1007e84ac:     	ldr	x0, [x0, #0x30]
1007e84b0:     	cbz	x0, 0x1007e84dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x938>
1007e84b4:     	cmp	x0, x20
1007e84b8:     	b.ne	0x1007e84a8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x904>
1007e84bc:     	str	xzr, [x8, #0x30]
1007e84c0:     	ldr	x8, [x0]
1007e84c4:     	subs	x8, x8, #0x1
1007e84c8:     	str	x8, [x0]
1007e84cc:     	b.ne	0x1007e84dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x938>
1007e84d0:     	ldr	x8, [x0, #0x8]
1007e84d4:     	ldr	x8, [x8, #0x30]
1007e84d8:     	blr	x8
1007e84dc:     	ldr	x8, [x25]
1007e84e0:     	add	x8, x8, #0x1
1007e84e4:     	str	x8, [x25]
1007e84e8:     	ldr	x0, [x20, #0x30]
1007e84ec:     	str	x25, [x20, #0x30]
1007e84f0:     	cbz	x0, 0x1007e8510 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x96c>
1007e84f4:     	ldr	x8, [x0]
1007e84f8:     	subs	x8, x8, #0x1
1007e84fc:     	str	x8, [x0]
1007e8500:     	b.ne	0x1007e8510 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x96c>
1007e8504:     	ldr	x8, [x0, #0x8]
1007e8508:     	ldr	x8, [x8, #0x30]
1007e850c:     	blr	x8
1007e8510:     	mov	w1, #0x28               ; =40
1007e8514:     	b	0x1007e82b8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x714>
1007e8518:     	ldr	q0, [x21, #0x60]
1007e851c:     	stur	q0, [x29, #-0x70]
1007e8520:     	ldr	x8, [x21, #0x70]
1007e8524:     	stur	x8, [x29, #-0x60]
1007e8528:     	stp	xzr, xzr, [x21, #0x68]
1007e852c:     	stur	xzr, [x21, #0x60]
1007e8530:     	ldr	x8, [x27]
1007e8534:     	subs	x8, x8, #0x1
1007e8538:     	str	x8, [x27]
1007e853c:     	b.ne	0x1007e8550 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x9ac>
1007e8540:     	ldr	x8, [x27, #0x8]
1007e8544:     	ldr	x8, [x8, #0x30]
1007e8548:     	mov	x0, x27
1007e854c:     	blr	x8
1007e8550:     	mov	w1, #0x28               ; =40
1007e8554:     	mov	x25, x26
1007e8558:     	mov	x28, x22
1007e855c:     	mov	x22, x19
1007e8560:     	mov	x19, x20
1007e8564:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8568:     	ldr	x27, [x27, #0x3a0]
1007e856c:     	b	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e8570:     	ldr	q0, [x21, #0x60]
1007e8574:     	stur	q0, [x29, #-0x70]
1007e8578:     	ldr	x8, [x21, #0x70]
1007e857c:     	stur	x8, [x29, #-0x60]
1007e8580:     	stp	xzr, xzr, [x21, #0x68]
1007e8584:     	stur	xzr, [x21, #0x60]
1007e8588:     	mov	w1, #0x28               ; =40
1007e858c:     	mov	x25, x26
1007e8590:     	mov	x28, x22
1007e8594:     	mov	x22, x19
1007e8598:     	mov	x19, x20
1007e859c:     	b	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e85a0:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e85a4:     	ldr	x2, [x8, #0xf60]
1007e85a8:     	sub	x1, x29, #0x70
1007e85ac:     	mov	x0, x21
1007e85b0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1007e85b4:     	ldur	x8, [x29, #-0x70]
1007e85b8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e85bc:     	ldr	x9, [x9, #0x388]
1007e85c0:     	cmp	x8, x9
1007e85c4:     	b.eq	0x1007e85e4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xa40>
1007e85c8:     	cbz	x8, 0x1007e85e4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xa40>
1007e85cc:     	sub	x8, x29, #0x70
1007e85d0:     	sub	x1, x29, #0x70
1007e85d4:     	orr	x2, x8, #0x8
1007e85d8:     	add	x3, x8, #0x10
1007e85dc:     	mov	x0, x21
1007e85e0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007e85e4:     	mov	x24, #0x0               ; =0
1007e85e8:     	ldur	x20, [x29, #-0x68]
1007e85ec:     	ldr	x26, [x21, #0x140]
1007e85f0:     	cmp	x26, x20
1007e85f4:     	b.eq	0x1007e867c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xad8>
1007e85f8:     	cbz	x26, 0x1007e867c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xad8>
1007e85fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8600:     	ldr	x8, [x8, #0x388]
1007e8604:     	cmp	x26, x8
1007e8608:     	b.eq	0x1007e867c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xad8>
1007e860c:     	mov	x0, x26
1007e8610:     	mov	x8, x0
1007e8614:     	ldr	x0, [x0, #0x30]
1007e8618:     	cbz	x0, 0x1007e8644 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xaa0>
1007e861c:     	cmp	x0, x20
1007e8620:     	b.ne	0x1007e8610 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xa6c>
1007e8624:     	str	xzr, [x8, #0x30]
1007e8628:     	ldr	x8, [x0]
1007e862c:     	subs	x8, x8, #0x1
1007e8630:     	str	x8, [x0]
1007e8634:     	b.ne	0x1007e8644 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xaa0>
1007e8638:     	ldr	x8, [x0, #0x8]
1007e863c:     	ldr	x8, [x8, #0x30]
1007e8640:     	blr	x8
1007e8644:     	ldr	x8, [x26]
1007e8648:     	add	x8, x8, #0x1
1007e864c:     	str	x8, [x26]
1007e8650:     	ldr	x0, [x20, #0x30]
1007e8654:     	str	x26, [x20, #0x30]
1007e8658:     	cbz	x0, 0x1007e8678 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xad4>
1007e865c:     	ldr	x8, [x0]
1007e8660:     	subs	x8, x8, #0x1
1007e8664:     	str	x8, [x0]
1007e8668:     	b.ne	0x1007e8678 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xad4>
1007e866c:     	ldr	x8, [x0, #0x8]
1007e8670:     	ldr	x8, [x8, #0x30]
1007e8674:     	blr	x8
1007e8678:     	mov	x24, #0x0               ; =0
1007e867c:     	mov	w1, #0x2b               ; =43
1007e8680:     	b	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e8684:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e8688:     	ldr	x2, [x8, #0xf58]
1007e868c:     	sub	x1, x29, #0x70
1007e8690:     	mov	x0, x21
1007e8694:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007e8698:     	ldur	x8, [x29, #-0x70]
1007e869c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e86a0:     	ldr	x9, [x9, #0x388]
1007e86a4:     	cmp	x8, x9
1007e86a8:     	b.eq	0x1007e86c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xb24>
1007e86ac:     	cbz	x8, 0x1007e86c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xb24>
1007e86b0:     	sub	x8, x29, #0x70
1007e86b4:     	sub	x1, x29, #0x70
1007e86b8:     	orr	x2, x8, #0x8
1007e86bc:     	add	x3, x8, #0x10
1007e86c0:     	mov	x0, x21
1007e86c4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007e86c8:     	ldur	x20, [x29, #-0x68]
1007e86cc:     	ldr	x26, [x21, #0x140]
1007e86d0:     	mov	w1, #0x2c               ; =44
1007e86d4:     	cmp	x26, x20
1007e86d8:     	b.eq	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e86dc:     	cbz	x26, 0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e86e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e86e4:     	ldr	x8, [x8, #0x388]
1007e86e8:     	cmp	x26, x8
1007e86ec:     	b.eq	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e86f0:     	mov	x0, x26
1007e86f4:     	mov	x8, x0
1007e86f8:     	ldr	x0, [x0, #0x30]
1007e86fc:     	cbz	x0, 0x1007e8728 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xb84>
1007e8700:     	cmp	x0, x20
1007e8704:     	b.ne	0x1007e86f4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xb50>
1007e8708:     	str	xzr, [x8, #0x30]
1007e870c:     	ldr	x8, [x0]
1007e8710:     	subs	x8, x8, #0x1
1007e8714:     	str	x8, [x0]
1007e8718:     	b.ne	0x1007e8728 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xb84>
1007e871c:     	ldr	x8, [x0, #0x8]
1007e8720:     	ldr	x8, [x8, #0x30]
1007e8724:     	blr	x8
1007e8728:     	ldr	x8, [x26]
1007e872c:     	add	x8, x8, #0x1
1007e8730:     	str	x8, [x26]
1007e8734:     	ldr	x0, [x20, #0x30]
1007e8738:     	str	x26, [x20, #0x30]
1007e873c:     	cbz	x0, 0x1007e87c0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xc1c>
1007e8740:     	ldr	x8, [x0]
1007e8744:     	subs	x8, x8, #0x1
1007e8748:     	str	x8, [x0]
1007e874c:     	b.ne	0x1007e87c0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xc1c>
1007e8750:     	ldr	x8, [x0, #0x8]
1007e8754:     	ldr	x8, [x8, #0x30]
1007e8758:     	blr	x8
1007e875c:     	b	0x1007e87c0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xc1c>
1007e8760:     	ldr	x8, [x22, #0xe8]
1007e8764:     	ldr	x1, [x8, #0x10]
1007e8768:     	cbz	x1, 0x1007e8904 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xd60>
1007e876c:     	mov	w8, #0x2d               ; =45
1007e8770:     	str	w8, [x23, #0x28]
1007e8774:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e8778:     	ldr	x2, [x8, #0xec8]
1007e877c:     	mov	x0, x21
1007e8780:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007e8784:     	cbz	x0, 0x1007e8c68 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10c4>
1007e8788:     	ldr	x8, [x0]
1007e878c:     	subs	x8, x8, #0x1
1007e8790:     	str	x8, [x0]
1007e8794:     	b.ne	0x1007e82c4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x720>
1007e8798:     	ldr	x8, [x0, #0x8]
1007e879c:     	ldr	x8, [x8, #0x30]
1007e87a0:     	blr	x8
1007e87a4:     	b	0x1007e82c4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x720>
1007e87a8:     	ldr	q0, [x21, #0x60]
1007e87ac:     	stur	q0, [x29, #-0x70]
1007e87b0:     	ldr	x8, [x21, #0x70]
1007e87b4:     	stur	x8, [x29, #-0x60]
1007e87b8:     	stp	xzr, xzr, [x21, #0x68]
1007e87bc:     	stur	xzr, [x21, #0x60]
1007e87c0:     	mov	w1, #0x2c               ; =44
1007e87c4:     	b	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e87c8:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e87cc:     	ldr	x2, [x8, #0xd08]
1007e87d0:     	sub	x1, x29, #0x70
1007e87d4:     	mov	x0, x21
1007e87d8:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007e87dc:     	ldur	x8, [x29, #-0x70]
1007e87e0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e87e4:     	ldr	x9, [x9, #0x388]
1007e87e8:     	cmp	x8, x9
1007e87ec:     	b.eq	0x1007e880c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xc68>
1007e87f0:     	cbz	x8, 0x1007e880c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xc68>
1007e87f4:     	sub	x8, x29, #0x70
1007e87f8:     	sub	x1, x29, #0x70
1007e87fc:     	orr	x2, x8, #0x8
1007e8800:     	add	x3, x8, #0x10
1007e8804:     	mov	x0, x21
1007e8808:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007e880c:     	ldur	x20, [x29, #-0x68]
1007e8810:     	ldr	x26, [x21, #0x140]
1007e8814:     	mov	w1, #0x30               ; =48
1007e8818:     	cmp	x26, x20
1007e881c:     	b.eq	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e8820:     	cbz	x26, 0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e8824:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8828:     	ldr	x8, [x8, #0x388]
1007e882c:     	cmp	x26, x8
1007e8830:     	b.eq	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e8834:     	mov	x0, x26
1007e8838:     	mov	x8, x0
1007e883c:     	ldr	x0, [x0, #0x30]
1007e8840:     	cbz	x0, 0x1007e886c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xcc8>
1007e8844:     	cmp	x0, x20
1007e8848:     	b.ne	0x1007e8838 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xc94>
1007e884c:     	str	xzr, [x8, #0x30]
1007e8850:     	ldr	x8, [x0]
1007e8854:     	subs	x8, x8, #0x1
1007e8858:     	str	x8, [x0]
1007e885c:     	b.ne	0x1007e886c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xcc8>
1007e8860:     	ldr	x8, [x0, #0x8]
1007e8864:     	ldr	x8, [x8, #0x30]
1007e8868:     	blr	x8
1007e886c:     	ldr	x8, [x26]
1007e8870:     	add	x8, x8, #0x1
1007e8874:     	str	x8, [x26]
1007e8878:     	ldr	x0, [x20, #0x30]
1007e887c:     	str	x26, [x20, #0x30]
1007e8880:     	cbz	x0, 0x1007e88e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xd3c>
1007e8884:     	ldr	x8, [x0]
1007e8888:     	subs	x8, x8, #0x1
1007e888c:     	str	x8, [x0]
1007e8890:     	b.ne	0x1007e88e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xd3c>
1007e8894:     	ldr	x8, [x0, #0x8]
1007e8898:     	ldr	x8, [x8, #0x30]
1007e889c:     	blr	x8
1007e88a0:     	b	0x1007e88e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xd3c>
1007e88a4:     	cbz	x0, 0x1007e82c4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x720>
1007e88a8:     	ldr	q0, [x21, #0x60]
1007e88ac:     	stur	q0, [x29, #-0x70]
1007e88b0:     	ldr	x8, [x21, #0x70]
1007e88b4:     	stur	x8, [x29, #-0x60]
1007e88b8:     	stp	xzr, xzr, [x21, #0x68]
1007e88bc:     	stur	xzr, [x21, #0x60]
1007e88c0:     	mov	w1, #0x29               ; =41
1007e88c4:     	b	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e88c8:     	ldr	q0, [x21, #0x60]
1007e88cc:     	stur	q0, [x29, #-0x70]
1007e88d0:     	ldr	x8, [x21, #0x70]
1007e88d4:     	stur	x8, [x29, #-0x60]
1007e88d8:     	stp	xzr, xzr, [x21, #0x68]
1007e88dc:     	stur	xzr, [x21, #0x60]
1007e88e0:     	mov	w1, #0x30               ; =48
1007e88e4:     	b	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e88e8:     	ldr	x9, [x8, #0x70]
1007e88ec:     	cbz	x9, 0x1007e89e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xe3c>
1007e88f0:     	ldr	x9, [x9]
1007e88f4:     	cbz	x9, 0x1007e89e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xe3c>
1007e88f8:     	mov	x0, x19
1007e88fc:     	blr	x9
1007e8900:     	b	0x1007e89f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xe54>
1007e8904:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e8908:     	ldr	x2, [x8, #0xf68]
1007e890c:     	sub	x1, x29, #0x70
1007e8910:     	mov	x0, x21
1007e8914:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007e8918:     	ldur	x8, [x29, #-0x70]
1007e891c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8920:     	ldr	x9, [x9, #0x388]
1007e8924:     	cmp	x8, x9
1007e8928:     	b.eq	0x1007e8948 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xda4>
1007e892c:     	cbz	x8, 0x1007e8948 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xda4>
1007e8930:     	sub	x8, x29, #0x70
1007e8934:     	sub	x1, x29, #0x70
1007e8938:     	orr	x2, x8, #0x8
1007e893c:     	add	x3, x8, #0x10
1007e8940:     	mov	x0, x21
1007e8944:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007e8948:     	ldur	x20, [x29, #-0x68]
1007e894c:     	ldr	x26, [x21, #0x140]
1007e8950:     	mov	w1, #0x2d               ; =45
1007e8954:     	cmp	x26, x20
1007e8958:     	b.eq	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e895c:     	cbz	x26, 0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e8960:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8964:     	ldr	x8, [x8, #0x388]
1007e8968:     	cmp	x26, x8
1007e896c:     	b.eq	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e8970:     	mov	x0, x26
1007e8974:     	mov	x8, x0
1007e8978:     	ldr	x0, [x0, #0x30]
1007e897c:     	cbz	x0, 0x1007e89a8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xe04>
1007e8980:     	cmp	x0, x20
1007e8984:     	b.ne	0x1007e8974 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xdd0>
1007e8988:     	str	xzr, [x8, #0x30]
1007e898c:     	ldr	x8, [x0]
1007e8990:     	subs	x8, x8, #0x1
1007e8994:     	str	x8, [x0]
1007e8998:     	b.ne	0x1007e89a8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xe04>
1007e899c:     	ldr	x8, [x0, #0x8]
1007e89a0:     	ldr	x8, [x8, #0x30]
1007e89a4:     	blr	x8
1007e89a8:     	ldr	x8, [x26]
1007e89ac:     	add	x8, x8, #0x1
1007e89b0:     	str	x8, [x26]
1007e89b4:     	ldr	x0, [x20, #0x30]
1007e89b8:     	str	x26, [x20, #0x30]
1007e89bc:     	cbz	x0, 0x1007e8c80 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10dc>
1007e89c0:     	ldr	x8, [x0]
1007e89c4:     	subs	x8, x8, #0x1
1007e89c8:     	str	x8, [x0]
1007e89cc:     	b.ne	0x1007e8c80 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10dc>
1007e89d0:     	ldr	x8, [x0, #0x8]
1007e89d4:     	ldr	x8, [x8, #0x30]
1007e89d8:     	blr	x8
1007e89dc:     	b	0x1007e8c80 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10dc>
1007e89e0:     	ldr	x8, [x8, #0x68]
1007e89e4:     	cbz	x8, 0x1007e8a00 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xe5c>
1007e89e8:     	ldr	x8, [x8]
1007e89ec:     	cbz	x8, 0x1007e8a00 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xe5c>
1007e89f0:     	mov	x0, x19
1007e89f4:     	blr	x8
1007e89f8:     	cmp	x0, #0x0
1007e89fc:     	b.le	0x1007e8b48 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xfa4>
1007e8a00:     	ldr	x8, [x22, #0xd8]
1007e8a04:     	ldr	x1, [x8, #0x10]
1007e8a08:     	cbz	x1, 0x1007e8a48 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xea4>
1007e8a0c:     	mov	w8, #0x33               ; =51
1007e8a10:     	str	w8, [x23, #0x28]
1007e8a14:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e8a18:     	ldr	x2, [x8, #0xf70]
1007e8a1c:     	mov	x0, x21
1007e8a20:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007e8a24:     	cbz	x0, 0x1007e8b28 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xf84>
1007e8a28:     	ldr	x8, [x0]
1007e8a2c:     	subs	x8, x8, #0x1
1007e8a30:     	str	x8, [x0]
1007e8a34:     	b.ne	0x1007e8b6c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xfc8>
1007e8a38:     	ldr	x8, [x0, #0x8]
1007e8a3c:     	ldr	x8, [x8, #0x30]
1007e8a40:     	blr	x8
1007e8a44:     	b	0x1007e8b6c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xfc8>
1007e8a48:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e8a4c:     	ldr	x2, [x8, #0xd08]
1007e8a50:     	sub	x1, x29, #0x70
1007e8a54:     	mov	x0, x21
1007e8a58:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007e8a5c:     	ldur	x8, [x29, #-0x70]
1007e8a60:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8a64:     	ldr	x9, [x9, #0x388]
1007e8a68:     	cmp	x8, x9
1007e8a6c:     	b.eq	0x1007e8a8c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xee8>
1007e8a70:     	cbz	x8, 0x1007e8a8c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xee8>
1007e8a74:     	sub	x8, x29, #0x70
1007e8a78:     	sub	x1, x29, #0x70
1007e8a7c:     	orr	x2, x8, #0x8
1007e8a80:     	add	x3, x8, #0x10
1007e8a84:     	mov	x0, x21
1007e8a88:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007e8a8c:     	ldur	x20, [x29, #-0x68]
1007e8a90:     	ldr	x26, [x21, #0x140]
1007e8a94:     	mov	w1, #0x33               ; =51
1007e8a98:     	cmp	x26, x20
1007e8a9c:     	b.eq	0x1007e8f98 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x13f4>
1007e8aa0:     	cbz	x26, 0x1007e8f98 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x13f4>
1007e8aa4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8aa8:     	ldr	x8, [x8, #0x388]
1007e8aac:     	cmp	x26, x8
1007e8ab0:     	b.eq	0x1007e8f98 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x13f4>
1007e8ab4:     	mov	x0, x26
1007e8ab8:     	mov	x8, x0
1007e8abc:     	ldr	x0, [x0, #0x30]
1007e8ac0:     	cbz	x0, 0x1007e8aec <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xf48>
1007e8ac4:     	cmp	x0, x20
1007e8ac8:     	b.ne	0x1007e8ab8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xf14>
1007e8acc:     	str	xzr, [x8, #0x30]
1007e8ad0:     	ldr	x8, [x0]
1007e8ad4:     	subs	x8, x8, #0x1
1007e8ad8:     	str	x8, [x0]
1007e8adc:     	b.ne	0x1007e8aec <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xf48>
1007e8ae0:     	ldr	x8, [x0, #0x8]
1007e8ae4:     	ldr	x8, [x8, #0x30]
1007e8ae8:     	blr	x8
1007e8aec:     	ldr	x8, [x26]
1007e8af0:     	add	x8, x8, #0x1
1007e8af4:     	str	x8, [x26]
1007e8af8:     	ldr	x0, [x20, #0x30]
1007e8afc:     	str	x26, [x20, #0x30]
1007e8b00:     	cbz	x0, 0x1007e8b20 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xf7c>
1007e8b04:     	ldr	x8, [x0]
1007e8b08:     	subs	x8, x8, #0x1
1007e8b0c:     	str	x8, [x0]
1007e8b10:     	b.ne	0x1007e8b20 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xf7c>
1007e8b14:     	ldr	x8, [x0, #0x8]
1007e8b18:     	ldr	x8, [x8, #0x30]
1007e8b1c:     	blr	x8
1007e8b20:     	mov	w1, #0x33               ; =51
1007e8b24:     	b	0x1007e8f98 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x13f4>
1007e8b28:     	ldr	q0, [x21, #0x60]
1007e8b2c:     	stur	q0, [x29, #-0x70]
1007e8b30:     	ldr	x8, [x21, #0x70]
1007e8b34:     	stur	x8, [x29, #-0x60]
1007e8b38:     	stp	xzr, xzr, [x21, #0x68]
1007e8b3c:     	stur	xzr, [x21, #0x60]
1007e8b40:     	mov	w1, #0x33               ; =51
1007e8b44:     	b	0x1007e8f98 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x13f4>
1007e8b48:     	cbz	x0, 0x1007e8b6c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0xfc8>
1007e8b4c:     	ldr	q0, [x21, #0x60]
1007e8b50:     	stur	q0, [x29, #-0x70]
1007e8b54:     	ldr	x8, [x21, #0x70]
1007e8b58:     	stur	x8, [x29, #-0x60]
1007e8b5c:     	stp	xzr, xzr, [x21, #0x68]
1007e8b60:     	stur	xzr, [x21, #0x60]
1007e8b64:     	mov	w1, #0x32               ; =50
1007e8b68:     	b	0x1007e8f98 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x13f4>
1007e8b6c:     	ldr	x8, [x21, #0x38]
1007e8b70:     	ldr	x9, [x8, #0x8]
1007e8b74:     	ldp	x21, x9, [x9, #0x28]
1007e8b78:     	str	x9, [x8, #0x8]
1007e8b7c:     	mov	w8, #-0x1               ; =-1
1007e8b80:     	str	w8, [x21, #0x40]
1007e8b84:     	ldr	x0, [x21, #0x10]
1007e8b88:     	cbz	x0, 0x1007e8bac <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1008>
1007e8b8c:     	str	xzr, [x21, #0x10]
1007e8b90:     	ldr	x8, [x0]
1007e8b94:     	subs	x8, x8, #0x1
1007e8b98:     	str	x8, [x0]
1007e8b9c:     	b.ne	0x1007e8bac <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1008>
1007e8ba0:     	ldr	x8, [x0, #0x8]
1007e8ba4:     	ldr	x8, [x8, #0x30]
1007e8ba8:     	blr	x8
1007e8bac:     	ldr	x8, [x21]
1007e8bb0:     	subs	x8, x8, #0x1
1007e8bb4:     	str	x8, [x21]
1007e8bb8:     	b.ne	0x1007e8bcc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1028>
1007e8bbc:     	ldr	x8, [x21, #0x8]
1007e8bc0:     	ldr	x8, [x8, #0x30]
1007e8bc4:     	mov	x0, x21
1007e8bc8:     	blr	x8
1007e8bcc:     	str	xzr, [x21, #0x88]
1007e8bd0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8bd4:     	ldr	x9, [x9, #0x388]
1007e8bd8:     	ldr	x8, [x9]
1007e8bdc:     	add	x8, x8, #0x1
1007e8be0:     	str	x8, [x9]
1007e8be4:     	cbz	x24, 0x1007e8c08 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1064>
1007e8be8:     	ldr	x8, [x24]
1007e8bec:     	subs	x8, x8, #0x1
1007e8bf0:     	str	x8, [x24]
1007e8bf4:     	b.ne	0x1007e8c08 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1064>
1007e8bf8:     	ldr	x8, [x24, #0x8]
1007e8bfc:     	ldr	x8, [x8, #0x30]
1007e8c00:     	mov	x0, x24
1007e8c04:     	blr	x8
1007e8c08:     	cbz	x25, 0x1007e8c2c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1088>
1007e8c0c:     	ldr	x8, [x25]
1007e8c10:     	subs	x8, x8, #0x1
1007e8c14:     	str	x8, [x25]
1007e8c18:     	b.ne	0x1007e8c2c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1088>
1007e8c1c:     	ldr	x8, [x25, #0x8]
1007e8c20:     	ldr	x8, [x8, #0x30]
1007e8c24:     	mov	x0, x25
1007e8c28:     	blr	x8
1007e8c2c:     	ldr	x8, [x28]
1007e8c30:     	subs	x8, x8, #0x1
1007e8c34:     	str	x8, [x28]
1007e8c38:     	b.ne	0x1007e8c4c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10a8>
1007e8c3c:     	ldr	x8, [x28, #0x8]
1007e8c40:     	ldr	x8, [x8, #0x30]
1007e8c44:     	mov	x0, x28
1007e8c48:     	blr	x8
1007e8c4c:     	ldr	x8, [x19]
1007e8c50:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8c54:     	ldr	x0, [x0, #0x388]
1007e8c58:     	subs	x8, x8, #0x1
1007e8c5c:     	str	x8, [x19]
1007e8c60:     	b.ne	0x1007e9240 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x169c>
1007e8c64:     	b	0x1007e91a4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1600>
1007e8c68:     	ldr	q0, [x21, #0x60]
1007e8c6c:     	stur	q0, [x29, #-0x70]
1007e8c70:     	ldr	x8, [x21, #0x70]
1007e8c74:     	stur	x8, [x29, #-0x60]
1007e8c78:     	stp	xzr, xzr, [x21, #0x68]
1007e8c7c:     	stur	xzr, [x21, #0x60]
1007e8c80:     	mov	w1, #0x2d               ; =45
1007e8c84:     	ldur	q0, [x29, #-0x70]
1007e8c88:     	str	q0, [sp, #0x90]
1007e8c8c:     	ldur	x8, [x29, #-0x60]
1007e8c90:     	str	x8, [sp, #0xa0]
1007e8c94:     	stp	xzr, xzr, [x29, #-0x68]
1007e8c98:     	stur	xzr, [x29, #-0x70]
1007e8c9c:     	ldr	x20, [x21, #0x140]
1007e8ca0:     	cbz	x20, 0x1007e8cb0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x110c>
1007e8ca4:     	ldr	x8, [x20]
1007e8ca8:     	add	x8, x8, #0x1
1007e8cac:     	str	x8, [x20]
1007e8cb0:     	ldr	x26, [sp, #0xa0]
1007e8cb4:     	mov	x0, x23
1007e8cb8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007e8cbc:     	cbz	x26, 0x1007e8cd0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x112c>
1007e8cc0:     	str	x26, [x0, #0x10]
1007e8cc4:     	ldr	x8, [x26]
1007e8cc8:     	add	x8, x8, #0x1
1007e8ccc:     	str	x8, [x26]
1007e8cd0:     	ldr	x8, [sp, #0xa0]
1007e8cd4:     	cbz	x8, 0x1007e8ce8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1144>
1007e8cd8:     	ldr	x9, [x8]
1007e8cdc:     	subs	x9, x9, #0x1
1007e8ce0:     	str	x9, [x8]
1007e8ce4:     	b.eq	0x1007e8d34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1190>
1007e8ce8:     	str	x0, [sp, #0xa0]
1007e8cec:     	add	x1, sp, #0x90
1007e8cf0:     	mov	x0, x21
1007e8cf4:     	bl	0x1007e6e54 <_PUBLISH_CURRENT_EXCEPTION>
1007e8cf8:     	cmp	x19, x27
1007e8cfc:     	b.eq	0x1007e8da8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1204>
1007e8d00:     	ldr	w8, [sp, #0x4c]
1007e8d04:     	tbnz	w8, #0x0, 0x1007e8f10 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x136c>
1007e8d08:     	ldr	x8, [x19, #0x8]
1007e8d0c:     	ldr	x9, [x8, #0x60]
1007e8d10:     	cbz	x9, 0x1007e8d64 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x11c0>
1007e8d14:     	ldr	x9, [x9, #0x48]
1007e8d18:     	cbz	x9, 0x1007e8d64 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x11c0>
1007e8d1c:     	mov	x0, x19
1007e8d20:     	blr	x9
1007e8d24:     	sxtw	x0, w0
1007e8d28:     	cmp	x0, #0x0
1007e8d2c:     	b.gt	0x1007e8da8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1204>
1007e8d30:     	b	0x1007e8eec <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1348>
1007e8d34:     	ldr	x9, [x8, #0x8]
1007e8d38:     	ldr	x9, [x9, #0x30]
1007e8d3c:     	mov	x26, x0
1007e8d40:     	mov	x0, x8
1007e8d44:     	blr	x9
1007e8d48:     	str	x26, [sp, #0xa0]
1007e8d4c:     	add	x1, sp, #0x90
1007e8d50:     	mov	x0, x21
1007e8d54:     	bl	0x1007e6e54 <_PUBLISH_CURRENT_EXCEPTION>
1007e8d58:     	cmp	x19, x27
1007e8d5c:     	b.ne	0x1007e8d00 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x115c>
1007e8d60:     	b	0x1007e8da8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1204>
1007e8d64:     	ldr	x9, [x8, #0x70]
1007e8d68:     	cbz	x9, 0x1007e8d88 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x11e4>
1007e8d6c:     	ldr	x9, [x9]
1007e8d70:     	cbz	x9, 0x1007e8d88 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x11e4>
1007e8d74:     	mov	x0, x19
1007e8d78:     	blr	x9
1007e8d7c:     	cmp	x0, #0x0
1007e8d80:     	b.gt	0x1007e8da8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1204>
1007e8d84:     	b	0x1007e8eec <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1348>
1007e8d88:     	ldr	x8, [x8, #0x68]
1007e8d8c:     	cbz	x8, 0x1007e8da8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1204>
1007e8d90:     	ldr	x8, [x8]
1007e8d94:     	cbz	x8, 0x1007e8da8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1204>
1007e8d98:     	mov	x0, x19
1007e8d9c:     	blr	x8
1007e8da0:     	cmp	x0, #0x0
1007e8da4:     	b.le	0x1007e8eec <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1348>
1007e8da8:     	ldr	x8, [x22, #0xd8]
1007e8dac:     	ldr	x1, [x8, #0x10]
1007e8db0:     	cbz	x1, 0x1007e8df0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x124c>
1007e8db4:     	mov	w8, #0x33               ; =51
1007e8db8:     	str	w8, [x23, #0x28]
1007e8dbc:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e8dc0:     	ldr	x2, [x8, #0xf70]
1007e8dc4:     	mov	x0, x21
1007e8dc8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007e8dcc:     	cbz	x0, 0x1007e8ecc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1328>
1007e8dd0:     	ldr	x8, [x0]
1007e8dd4:     	subs	x8, x8, #0x1
1007e8dd8:     	str	x8, [x0]
1007e8ddc:     	b.ne	0x1007e8f10 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x136c>
1007e8de0:     	ldr	x8, [x0, #0x8]
1007e8de4:     	ldr	x8, [x8, #0x30]
1007e8de8:     	blr	x8
1007e8dec:     	b	0x1007e8f10 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x136c>
1007e8df0:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e8df4:     	ldr	x2, [x8, #0xd08]
1007e8df8:     	sub	x1, x29, #0x70
1007e8dfc:     	mov	x0, x21
1007e8e00:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007e8e04:     	ldur	x8, [x29, #-0x70]
1007e8e08:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8e0c:     	ldr	x9, [x9, #0x388]
1007e8e10:     	cmp	x8, x9
1007e8e14:     	b.eq	0x1007e8e34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1290>
1007e8e18:     	cbz	x8, 0x1007e8e34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1290>
1007e8e1c:     	sub	x8, x29, #0x70
1007e8e20:     	sub	x1, x29, #0x70
1007e8e24:     	orr	x2, x8, #0x8
1007e8e28:     	add	x3, x8, #0x10
1007e8e2c:     	mov	x0, x21
1007e8e30:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007e8e34:     	ldur	x26, [x29, #-0x68]
1007e8e38:     	ldr	x27, [x21, #0x140]
1007e8e3c:     	mov	w1, #0x33               ; =51
1007e8e40:     	cmp	x27, x26
1007e8e44:     	b.eq	0x1007e8f40 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x139c>
1007e8e48:     	cbz	x27, 0x1007e8f40 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x139c>
1007e8e4c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e8e50:     	ldr	x8, [x8, #0x388]
1007e8e54:     	cmp	x27, x8
1007e8e58:     	b.eq	0x1007e8f40 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x139c>
1007e8e5c:     	mov	x0, x27
1007e8e60:     	mov	x8, x0
1007e8e64:     	ldr	x0, [x0, #0x30]
1007e8e68:     	cbz	x0, 0x1007e8e94 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x12f0>
1007e8e6c:     	cmp	x0, x26
1007e8e70:     	b.ne	0x1007e8e60 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x12bc>
1007e8e74:     	str	xzr, [x8, #0x30]
1007e8e78:     	ldr	x8, [x0]
1007e8e7c:     	subs	x8, x8, #0x1
1007e8e80:     	str	x8, [x0]
1007e8e84:     	b.ne	0x1007e8e94 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x12f0>
1007e8e88:     	ldr	x8, [x0, #0x8]
1007e8e8c:     	ldr	x8, [x8, #0x30]
1007e8e90:     	blr	x8
1007e8e94:     	ldr	x8, [x27]
1007e8e98:     	add	x8, x8, #0x1
1007e8e9c:     	str	x8, [x27]
1007e8ea0:     	ldr	x0, [x26, #0x30]
1007e8ea4:     	str	x27, [x26, #0x30]
1007e8ea8:     	cbz	x0, 0x1007e8ee4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1340>
1007e8eac:     	ldr	x8, [x0]
1007e8eb0:     	subs	x8, x8, #0x1
1007e8eb4:     	str	x8, [x0]
1007e8eb8:     	b.ne	0x1007e8ee4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1340>
1007e8ebc:     	ldr	x8, [x0, #0x8]
1007e8ec0:     	ldr	x8, [x8, #0x30]
1007e8ec4:     	blr	x8
1007e8ec8:     	b	0x1007e8ee4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1340>
1007e8ecc:     	ldr	q0, [x21, #0x60]
1007e8ed0:     	stur	q0, [x29, #-0x70]
1007e8ed4:     	ldr	x8, [x21, #0x70]
1007e8ed8:     	stur	x8, [x29, #-0x60]
1007e8edc:     	stp	xzr, xzr, [x21, #0x68]
1007e8ee0:     	stur	xzr, [x21, #0x60]
1007e8ee4:     	mov	w1, #0x33               ; =51
1007e8ee8:     	b	0x1007e8f40 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x139c>
1007e8eec:     	cbz	x0, 0x1007e8f10 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x136c>
1007e8ef0:     	ldr	q0, [x21, #0x60]
1007e8ef4:     	stur	q0, [x29, #-0x70]
1007e8ef8:     	ldr	x8, [x21, #0x70]
1007e8efc:     	stur	x8, [x29, #-0x60]
1007e8f00:     	stp	xzr, xzr, [x21, #0x68]
1007e8f04:     	stur	xzr, [x21, #0x60]
1007e8f08:     	mov	w1, #0x32               ; =50
1007e8f0c:     	b	0x1007e8f40 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x139c>
1007e8f10:     	sub	x1, x29, #0x70
1007e8f14:     	mov	x0, x21
1007e8f18:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007e8f1c:     	tbz	w0, #0x0, 0x1007e9280 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x16dc>
1007e8f20:     	mov	w1, #0x0                ; =0
1007e8f24:     	ldur	x8, [x29, #-0x60]
1007e8f28:     	cbz	x8, 0x1007e8f40 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x139c>
1007e8f2c:     	ldr	x9, [x8, #0x18]
1007e8f30:     	cmp	x9, x23
1007e8f34:     	b.ne	0x1007e8f40 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x139c>
1007e8f38:     	ldr	w8, [x8, #0x24]
1007e8f3c:     	str	w8, [x23, #0x28]
1007e8f40:     	ldur	q0, [x29, #-0x70]
1007e8f44:     	str	q0, [sp, #0x70]
1007e8f48:     	ldur	x8, [x29, #-0x60]
1007e8f4c:     	str	x8, [sp, #0x80]
1007e8f50:     	stp	xzr, xzr, [x29, #-0x68]
1007e8f54:     	stur	xzr, [x29, #-0x70]
1007e8f58:     	ldr	x0, [x21, #0x140]
1007e8f5c:     	str	x20, [x21, #0x140]
1007e8f60:     	cbz	x0, 0x1007e8f88 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x13e4>
1007e8f64:     	ldr	x8, [x0]
1007e8f68:     	subs	x8, x8, #0x1
1007e8f6c:     	str	x8, [x0]
1007e8f70:     	b.ne	0x1007e8f88 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x13e4>
1007e8f74:     	ldr	x8, [x0, #0x8]
1007e8f78:     	ldr	x8, [x8, #0x30]
1007e8f7c:     	mov	x20, x1
1007e8f80:     	blr	x8
1007e8f84:     	mov	x1, x20
1007e8f88:     	ldr	q0, [sp, #0x70]
1007e8f8c:     	stur	q0, [x29, #-0x70]
1007e8f90:     	ldr	x8, [sp, #0x80]
1007e8f94:     	stur	x8, [x29, #-0x60]
1007e8f98:     	ldur	x20, [x29, #-0x60]
1007e8f9c:     	cbz	x20, 0x1007e8fd0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x142c>
1007e8fa0:     	ldr	x8, [x20, #0x18]
1007e8fa4:     	cmp	x8, x23
1007e8fa8:     	b.eq	0x1007e900c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1468>
1007e8fac:     	mov	x0, x23
1007e8fb0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007e8fb4:     	str	x20, [x0, #0x10]
1007e8fb8:     	ldr	x8, [x20]
1007e8fbc:     	add	x8, x8, #0x1
1007e8fc0:     	str	x8, [x20]
1007e8fc4:     	ldur	x8, [x29, #-0x60]
1007e8fc8:     	cbnz	x8, 0x1007e8fe0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x143c>
1007e8fcc:     	b	0x1007e9008 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1464>
1007e8fd0:     	mov	x0, x23
1007e8fd4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007e8fd8:     	ldur	x8, [x29, #-0x60]
1007e8fdc:     	cbz	x8, 0x1007e9008 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1464>
1007e8fe0:     	ldr	x9, [x8]
1007e8fe4:     	subs	x9, x9, #0x1
1007e8fe8:     	str	x9, [x8]
1007e8fec:     	b.ne	0x1007e9008 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1464>
1007e8ff0:     	ldr	x9, [x8, #0x8]
1007e8ff4:     	ldr	x9, [x9, #0x30]
1007e8ff8:     	mov	x20, x0
1007e8ffc:     	mov	x0, x8
1007e9000:     	blr	x9
1007e9004:     	mov	x0, x20
1007e9008:     	stur	x0, [x29, #-0x60]
1007e900c:     	ldp	x9, x8, [x22, #0xe8]
1007e9010:     	ldp	x11, x10, [x22, #0xd8]
1007e9014:     	stp	x9, x11, [sp, #0x30]
1007e9018:     	stp	x8, x10, [sp, #0x20]
1007e901c:     	stp	x24, x25, [sp, #0x10]
1007e9020:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1007e9024:     	add	x1, x1, #0x406
1007e9028:     	stp	x28, x19, [sp]
1007e902c:     	mov	x0, x23
1007e9030:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007e9034:     	adrp	x20, 0x102603000 <_mod_consts+0x598>
1007e9038:     	ldr	x0, [x20, #0xc18]
1007e903c:     	cmp	x23, x0
1007e9040:     	b.ne	0x1007e9064 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x14c0>
1007e9044:     	ldr	x8, [x0]
1007e9048:     	subs	x8, x8, #0x1
1007e904c:     	str	x8, [x0]
1007e9050:     	b.ne	0x1007e9060 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x14bc>
1007e9054:     	ldr	x8, [x0, #0x8]
1007e9058:     	ldr	x8, [x8, #0x30]
1007e905c:     	blr	x8
1007e9060:     	str	xzr, [x20, #0xc18]
1007e9064:     	ldr	x8, [x21, #0x38]
1007e9068:     	ldr	x9, [x8, #0x8]
1007e906c:     	ldp	x22, x9, [x9, #0x28]
1007e9070:     	str	x9, [x8, #0x8]
1007e9074:     	mov	w8, #-0x1               ; =-1
1007e9078:     	str	w8, [x22, #0x40]
1007e907c:     	ldr	x0, [x22, #0x10]
1007e9080:     	cbz	x0, 0x1007e9098 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x14f4>
1007e9084:     	str	xzr, [x22, #0x10]
1007e9088:     	ldr	x8, [x0]
1007e908c:     	subs	x8, x8, #0x1
1007e9090:     	str	x8, [x0]
1007e9094:     	b.eq	0x1007e91f4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1650>
1007e9098:     	ldr	x8, [x22]
1007e909c:     	subs	x8, x8, #0x1
1007e90a0:     	str	x8, [x22]
1007e90a4:     	b.ne	0x1007e90b8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1514>
1007e90a8:     	ldr	x8, [x22, #0x8]
1007e90ac:     	ldr	x8, [x8, #0x30]
1007e90b0:     	mov	x0, x22
1007e90b4:     	blr	x8
1007e90b8:     	str	xzr, [x22, #0x88]
1007e90bc:     	ldur	q0, [x29, #-0x70]
1007e90c0:     	str	q0, [sp, #0x50]
1007e90c4:     	ldur	x8, [x29, #-0x60]
1007e90c8:     	str	x8, [sp, #0x60]
1007e90cc:     	stp	xzr, xzr, [x29, #-0x70]
1007e90d0:     	stur	xzr, [x29, #-0x60]
1007e90d4:     	cbz	x24, 0x1007e90f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1554>
1007e90d8:     	ldr	x8, [x24]
1007e90dc:     	subs	x8, x8, #0x1
1007e90e0:     	str	x8, [x24]
1007e90e4:     	b.ne	0x1007e90f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1554>
1007e90e8:     	ldr	x8, [x24, #0x8]
1007e90ec:     	ldr	x8, [x8, #0x30]
1007e90f0:     	mov	x0, x24
1007e90f4:     	blr	x8
1007e90f8:     	cbz	x25, 0x1007e911c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1578>
1007e90fc:     	ldr	x8, [x25]
1007e9100:     	subs	x8, x8, #0x1
1007e9104:     	str	x8, [x25]
1007e9108:     	b.ne	0x1007e911c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1578>
1007e910c:     	ldr	x8, [x25, #0x8]
1007e9110:     	ldr	x8, [x8, #0x30]
1007e9114:     	mov	x0, x25
1007e9118:     	blr	x8
1007e911c:     	ldr	q0, [sp, #0x50]
1007e9120:     	stur	q0, [x29, #-0x70]
1007e9124:     	ldr	x8, [sp, #0x60]
1007e9128:     	stur	x8, [x29, #-0x60]
1007e912c:     	ldr	x8, [x28]
1007e9130:     	subs	x8, x8, #0x1
1007e9134:     	str	x8, [x28]
1007e9138:     	b.eq	0x1007e91c0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x161c>
1007e913c:     	ldr	x8, [x19]
1007e9140:     	subs	x8, x8, #0x1
1007e9144:     	str	x8, [x19]
1007e9148:     	b.eq	0x1007e91e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x163c>
1007e914c:     	ldur	x8, [x29, #-0x60]
1007e9150:     	ldp	x0, x20, [x21, #0x60]
1007e9154:     	ldr	x19, [x21, #0x70]
1007e9158:     	ldur	q0, [x29, #-0x70]
1007e915c:     	str	q0, [x21, #0x60]
1007e9160:     	str	x8, [x21, #0x70]
1007e9164:     	cbz	x0, 0x1007e9178 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x15d4>
1007e9168:     	ldr	x8, [x0]
1007e916c:     	subs	x8, x8, #0x1
1007e9170:     	str	x8, [x0]
1007e9174:     	b.eq	0x1007e9214 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1670>
1007e9178:     	cbz	x20, 0x1007e918c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x15e8>
1007e917c:     	ldr	x8, [x20]
1007e9180:     	subs	x8, x8, #0x1
1007e9184:     	str	x8, [x20]
1007e9188:     	b.eq	0x1007e9228 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1684>
1007e918c:     	cbz	x19, 0x1007e923c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1698>
1007e9190:     	ldr	x8, [x19]
1007e9194:     	subs	x8, x8, #0x1
1007e9198:     	str	x8, [x19]
1007e919c:     	mov	x0, #0x0                ; =0
1007e91a0:     	b.ne	0x1007e9240 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x169c>
1007e91a4:     	ldr	x8, [x19, #0x8]
1007e91a8:     	ldr	x8, [x8, #0x30]
1007e91ac:     	mov	x20, x0
1007e91b0:     	mov	x0, x19
1007e91b4:     	blr	x8
1007e91b8:     	mov	x0, x20
1007e91bc:     	b	0x1007e9240 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x169c>
1007e91c0:     	ldr	x8, [x28, #0x8]
1007e91c4:     	ldr	x8, [x8, #0x30]
1007e91c8:     	mov	x0, x28
1007e91cc:     	blr	x8
1007e91d0:     	ldr	x8, [x19]
1007e91d4:     	subs	x8, x8, #0x1
1007e91d8:     	str	x8, [x19]
1007e91dc:     	b.ne	0x1007e914c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x15a8>
1007e91e0:     	ldr	x8, [x19, #0x8]
1007e91e4:     	ldr	x8, [x8, #0x30]
1007e91e8:     	mov	x0, x19
1007e91ec:     	blr	x8
1007e91f0:     	b	0x1007e914c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x15a8>
1007e91f4:     	ldr	x8, [x0, #0x8]
1007e91f8:     	ldr	x8, [x8, #0x30]
1007e91fc:     	blr	x8
1007e9200:     	ldr	x8, [x22]
1007e9204:     	subs	x8, x8, #0x1
1007e9208:     	str	x8, [x22]
1007e920c:     	b.ne	0x1007e90b8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1514>
1007e9210:     	b	0x1007e90a8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1504>
1007e9214:     	ldr	x8, [x0, #0x8]
1007e9218:     	ldr	x8, [x8, #0x30]
1007e921c:     	blr	x8
1007e9220:     	cbnz	x20, 0x1007e917c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x15d8>
1007e9224:     	b	0x1007e918c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x15e8>
1007e9228:     	ldr	x8, [x20, #0x8]
1007e922c:     	ldr	x8, [x8, #0x30]
1007e9230:     	mov	x0, x20
1007e9234:     	blr	x8
1007e9238:     	cbnz	x19, 0x1007e9190 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x15ec>
1007e923c:     	mov	x0, #0x0                ; =0
1007e9240:     	ldp	x29, x30, [sp, #0x120]
1007e9244:     	ldp	x20, x19, [sp, #0x110]
1007e9248:     	ldp	x22, x21, [sp, #0x100]
1007e924c:     	ldp	x24, x23, [sp, #0xf0]
1007e9250:     	ldp	x26, x25, [sp, #0xe0]
1007e9254:     	ldp	x28, x27, [sp, #0xd0]
1007e9258:     	add	sp, sp, #0x130
1007e925c:     	ret
1007e9260:     	ldr	q0, [x21, #0x60]
1007e9264:     	stur	q0, [x29, #-0x70]
1007e9268:     	ldr	x8, [x21, #0x70]
1007e926c:     	stur	x8, [x29, #-0x60]
1007e9270:     	stp	xzr, xzr, [x21, #0x68]
1007e9274:     	stur	xzr, [x21, #0x60]
1007e9278:     	mov	w1, #0x2f               ; =47
1007e927c:     	b	0x1007e8c84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x10e0>
1007e9280:     	mov	w1, #0x26               ; =38
1007e9284:     	ldur	x8, [x29, #-0x60]
1007e9288:     	cbnz	x8, 0x1007e8f2c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x1388>
1007e928c:     	b	0x1007e8f40 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__2_read_pipe+0x139c>

00000001007e9290 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send>:
1007e9290:     	sub	sp, sp, #0x90
1007e9294:     	stp	x26, x25, [sp, #0x40]
1007e9298:     	stp	x24, x23, [sp, #0x50]
1007e929c:     	stp	x22, x21, [sp, #0x60]
1007e92a0:     	stp	x20, x19, [sp, #0x70]
1007e92a4:     	stp	x29, x30, [sp, #0x80]
1007e92a8:     	add	x29, sp, #0x80
1007e92ac:     	mov	x21, x1
1007e92b0:     	mov	x20, x0
1007e92b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e92b8:     	ldr	x8, [x8, #0x10]
1007e92bc:     	ldr	x8, [x8]
1007e92c0:     	str	x8, [sp, #0x38]
1007e92c4:     	ldr	x19, [x2]
1007e92c8:     	stp	xzr, xzr, [sp, #0x10]
1007e92cc:     	str	xzr, [sp, #0x20]
1007e92d0:     	adrp	x26, 0x102603000 <_mod_consts+0x598>
1007e92d4:     	ldr	x22, [x26, #0xc20]
1007e92d8:     	cbz	x22, 0x1007e9318 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x88>
1007e92dc:     	ldr	x8, [x22]
1007e92e0:     	cmp	x8, #0x2
1007e92e4:     	b.lt	0x1007e92f4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x64>
1007e92e8:     	sub	x8, x8, #0x1
1007e92ec:     	str	x8, [x22]
1007e92f0:     	b	0x1007e9318 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x88>
1007e92f4:     	ldr	x9, [x22, #0x10]
1007e92f8:     	cbz	x9, 0x1007e9340 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0xb0>
1007e92fc:     	subs	x8, x8, #0x1
1007e9300:     	str	x8, [x22]
1007e9304:     	b.ne	0x1007e9318 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x88>
1007e9308:     	ldr	x8, [x22, #0x8]
1007e930c:     	ldr	x8, [x8, #0x30]
1007e9310:     	mov	x0, x22
1007e9314:     	blr	x8
1007e9318:     	adrp	x23, 0x102603000 <_mod_consts+0x598>
1007e931c:     	add	x23, x23, #0xbc8
1007e9320:     	ldr	x1, [x23]
1007e9324:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007e9328:     	ldr	x2, [x8, #0xaa0]
1007e932c:     	mov	x0, x20
1007e9330:     	mov	w3, #0x10               ; =16
1007e9334:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007e9338:     	mov	x22, x0
1007e933c:     	str	x0, [x23, #0x58]
1007e9340:     	ldr	x9, [x20, #0x38]
1007e9344:     	add	x10, x22, #0x58
1007e9348:     	ldr	x8, [x9, #0x8]
1007e934c:     	str	x8, [x22, #0x88]
1007e9350:     	str	x10, [x9, #0x8]
1007e9354:     	cbz	x8, 0x1007e93a0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x110>
1007e9358:     	ldrb	w9, [x8, #0x45]
1007e935c:     	cmp	w9, #0x1
1007e9360:     	b.eq	0x1007e9380 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0xf0>
1007e9364:     	ldr	x9, [x8, #0x38]
1007e9368:     	ldr	x10, [x8, #0x20]
1007e936c:     	ldrsw	x11, [x10, #0xa8]
1007e9370:     	add	x10, x10, x11, lsl #1
1007e9374:     	add	x10, x10, #0xb8
1007e9378:     	cmp	x9, x10
1007e937c:     	b.lo	0x1007e93a0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x110>
1007e9380:     	ldr	x9, [x22, #0x80]
1007e9384:     	cbz	x9, 0x1007e93a0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x110>
1007e9388:     	ldr	x8, [x8, #0x28]
1007e938c:     	str	x8, [x9, #0x10]
1007e9390:     	cbz	x8, 0x1007e93a0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x110>
1007e9394:     	ldr	x9, [x8]
1007e9398:     	add	x9, x9, #0x1
1007e939c:     	str	x9, [x8]
1007e93a0:     	str	wzr, [x22, #0x40]
1007e93a4:     	ldr	x8, [x22]
1007e93a8:     	add	x8, x8, #0x1
1007e93ac:     	str	x8, [x22]
1007e93b0:     	ldr	x8, [x21, #0xd8]
1007e93b4:     	ldr	x1, [x8, #0x10]
1007e93b8:     	cbz	x1, 0x1007e9440 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x1b0>
1007e93bc:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e93c0:     	ldr	x2, [x8, #0xf80]
1007e93c4:     	mov	x0, x20
1007e93c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007e93cc:     	cbz	x0, 0x1007e96b0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x420>
1007e93d0:     	mov	x23, x0
1007e93d4:     	bl	0x1007dd3bc <_module_var_accessor_backend$services$cli_provider_text_stream$json>
1007e93d8:     	cbz	x0, 0x1007e9704 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x474>
1007e93dc:     	mov	x1, x0
1007e93e0:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e93e4:     	ldr	x2, [x8, #0xc58]
1007e93e8:     	mov	x0, x20
1007e93ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007e93f0:     	cbz	x0, 0x1007e9638 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x3a8>
1007e93f4:     	mov	x24, x0
1007e93f8:     	mov	w8, #0x36               ; =54
1007e93fc:     	str	w8, [x22, #0x28]
1007e9400:     	str	x19, [sp, #0x30]
1007e9404:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e9408:     	add	x8, x8, #0xc60
1007e940c:     	ldp	x9, x4, [x8]
1007e9410:     	add	x2, sp, #0x30
1007e9414:     	add	x3, x9, #0x18
1007e9418:     	mov	x0, x20
1007e941c:     	mov	x1, x24
1007e9420:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
1007e9424:     	mov	x25, x0
1007e9428:     	ldr	x8, [x24]
1007e942c:     	subs	x8, x8, #0x1
1007e9430:     	str	x8, [x24]
1007e9434:     	b.eq	0x1007e950c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x27c>
1007e9438:     	cbnz	x25, 0x1007e9520 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x290>
1007e943c:     	b	0x1007e9638 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x3a8>
1007e9440:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e9444:     	ldr	x2, [x8, #0xf78]
1007e9448:     	add	x1, sp, #0x10
1007e944c:     	mov	x0, x20
1007e9450:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007e9454:     	ldr	x8, [sp, #0x10]
1007e9458:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e945c:     	ldr	x25, [x25, #0x388]
1007e9460:     	cmp	x8, x25
1007e9464:     	b.eq	0x1007e9484 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x1f4>
1007e9468:     	cbz	x8, 0x1007e9484 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x1f4>
1007e946c:     	add	x8, sp, #0x10
1007e9470:     	add	x1, sp, #0x10
1007e9474:     	orr	x2, x8, #0x8
1007e9478:     	add	x3, x8, #0x10
1007e947c:     	mov	x0, x20
1007e9480:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007e9484:     	ldr	x23, [sp, #0x18]
1007e9488:     	ldr	x24, [x20, #0x140]
1007e948c:     	cmp	x24, x23
1007e9490:     	b.eq	0x1007e96c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x438>
1007e9494:     	cbz	x24, 0x1007e96c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x438>
1007e9498:     	cmp	x24, x25
1007e949c:     	b.eq	0x1007e96c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x438>
1007e94a0:     	mov	x0, x24
1007e94a4:     	mov	x8, x0
1007e94a8:     	ldr	x0, [x0, #0x30]
1007e94ac:     	cbz	x0, 0x1007e94d8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x248>
1007e94b0:     	cmp	x0, x23
1007e94b4:     	b.ne	0x1007e94a4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x214>
1007e94b8:     	str	xzr, [x8, #0x30]
1007e94bc:     	ldr	x8, [x0]
1007e94c0:     	subs	x8, x8, #0x1
1007e94c4:     	str	x8, [x0]
1007e94c8:     	b.ne	0x1007e94d8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x248>
1007e94cc:     	ldr	x8, [x0, #0x8]
1007e94d0:     	ldr	x8, [x8, #0x30]
1007e94d4:     	blr	x8
1007e94d8:     	ldr	x8, [x24]
1007e94dc:     	add	x8, x8, #0x1
1007e94e0:     	str	x8, [x24]
1007e94e4:     	ldr	x0, [x23, #0x30]
1007e94e8:     	str	x24, [x23, #0x30]
1007e94ec:     	cbz	x0, 0x1007e96c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x438>
1007e94f0:     	ldr	x8, [x0]
1007e94f4:     	subs	x8, x8, #0x1
1007e94f8:     	str	x8, [x0]
1007e94fc:     	b.ne	0x1007e96c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x438>
1007e9500:     	ldr	x8, [x0, #0x8]
1007e9504:     	ldr	x8, [x8, #0x30]
1007e9508:     	b	0x1007e966c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x3dc>
1007e950c:     	ldr	x8, [x24, #0x8]
1007e9510:     	ldr	x8, [x8, #0x30]
1007e9514:     	mov	x0, x24
1007e9518:     	blr	x8
1007e951c:     	cbz	x25, 0x1007e9638 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x3a8>
1007e9520:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e9524:     	ldr	x1, [x8, #0xf88]
1007e9528:     	mov	x0, x25
1007e952c:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
1007e9530:     	mov	x24, x0
1007e9534:     	ldr	x8, [x25]
1007e9538:     	subs	x8, x8, #0x1
1007e953c:     	str	x8, [x25]
1007e9540:     	b.eq	0x1007e9624 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x394>
1007e9544:     	cbz	x24, 0x1007e9638 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x3a8>
1007e9548:     	mov	w8, #0x36               ; =54
1007e954c:     	str	w8, [x22, #0x28]
1007e9550:     	mov	x0, x20
1007e9554:     	mov	x1, x23
1007e9558:     	mov	x2, x24
1007e955c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007e9560:     	mov	x25, x0
1007e9564:     	ldr	x8, [x23]
1007e9568:     	subs	x8, x8, #0x1
1007e956c:     	str	x8, [x23]
1007e9570:     	b.eq	0x1007e967c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x3ec>
1007e9574:     	ldr	x8, [x24]
1007e9578:     	subs	x8, x8, #0x1
1007e957c:     	str	x8, [x24]
1007e9580:     	b.eq	0x1007e969c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x40c>
1007e9584:     	cbz	x25, 0x1007e96b0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x420>
1007e9588:     	ldr	x8, [x25]
1007e958c:     	subs	x8, x8, #0x1
1007e9590:     	str	x8, [x25]
1007e9594:     	b.ne	0x1007e95a8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x318>
1007e9598:     	ldr	x8, [x25, #0x8]
1007e959c:     	ldr	x8, [x8, #0x30]
1007e95a0:     	mov	x0, x25
1007e95a4:     	blr	x8
1007e95a8:     	ldr	x8, [x20, #0x38]
1007e95ac:     	ldr	x9, [x8, #0x8]
1007e95b0:     	ldp	x20, x9, [x9, #0x28]
1007e95b4:     	str	x9, [x8, #0x8]
1007e95b8:     	mov	w8, #-0x1               ; =-1
1007e95bc:     	str	w8, [x20, #0x40]
1007e95c0:     	ldr	x0, [x20, #0x10]
1007e95c4:     	cbz	x0, 0x1007e95e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x358>
1007e95c8:     	str	xzr, [x20, #0x10]
1007e95cc:     	ldr	x8, [x0]
1007e95d0:     	subs	x8, x8, #0x1
1007e95d4:     	str	x8, [x0]
1007e95d8:     	b.ne	0x1007e95e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x358>
1007e95dc:     	ldr	x8, [x0, #0x8]
1007e95e0:     	ldr	x8, [x8, #0x30]
1007e95e4:     	blr	x8
1007e95e8:     	ldr	x8, [x20]
1007e95ec:     	subs	x8, x8, #0x1
1007e95f0:     	str	x8, [x20]
1007e95f4:     	b.ne	0x1007e9608 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x378>
1007e95f8:     	ldr	x8, [x20, #0x8]
1007e95fc:     	ldr	x8, [x8, #0x30]
1007e9600:     	mov	x0, x20
1007e9604:     	blr	x8
1007e9608:     	str	xzr, [x20, #0x88]
1007e960c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e9610:     	ldr	x0, [x0, #0x388]
1007e9614:     	ldr	x8, [x0]
1007e9618:     	add	x8, x8, #0x1
1007e961c:     	str	x8, [x0]
1007e9620:     	b	0x1007e985c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x5cc>
1007e9624:     	ldr	x8, [x25, #0x8]
1007e9628:     	ldr	x8, [x8, #0x30]
1007e962c:     	mov	x0, x25
1007e9630:     	blr	x8
1007e9634:     	cbnz	x24, 0x1007e9548 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x2b8>
1007e9638:     	ldr	q0, [x20, #0x60]
1007e963c:     	str	q0, [sp, #0x10]
1007e9640:     	ldr	x8, [x20, #0x70]
1007e9644:     	str	x8, [sp, #0x20]
1007e9648:     	stp	xzr, xzr, [x20, #0x68]
1007e964c:     	str	xzr, [x20, #0x60]
1007e9650:     	ldr	x8, [x23]
1007e9654:     	subs	x8, x8, #0x1
1007e9658:     	str	x8, [x23]
1007e965c:     	b.ne	0x1007e96c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x438>
1007e9660:     	ldr	x8, [x23, #0x8]
1007e9664:     	ldr	x8, [x8, #0x30]
1007e9668:     	mov	x0, x23
1007e966c:     	blr	x8
1007e9670:     	ldr	x23, [sp, #0x20]
1007e9674:     	cbnz	x23, 0x1007e96d0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x440>
1007e9678:     	b	0x1007e971c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x48c>
1007e967c:     	ldr	x8, [x23, #0x8]
1007e9680:     	ldr	x8, [x8, #0x30]
1007e9684:     	mov	x0, x23
1007e9688:     	blr	x8
1007e968c:     	ldr	x8, [x24]
1007e9690:     	subs	x8, x8, #0x1
1007e9694:     	str	x8, [x24]
1007e9698:     	b.ne	0x1007e9584 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x2f4>
1007e969c:     	ldr	x8, [x24, #0x8]
1007e96a0:     	ldr	x8, [x8, #0x30]
1007e96a4:     	mov	x0, x24
1007e96a8:     	blr	x8
1007e96ac:     	cbnz	x25, 0x1007e9588 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x2f8>
1007e96b0:     	ldr	q0, [x20, #0x60]
1007e96b4:     	str	q0, [sp, #0x10]
1007e96b8:     	ldr	x8, [x20, #0x70]
1007e96bc:     	str	x8, [sp, #0x20]
1007e96c0:     	stp	xzr, xzr, [x20, #0x68]
1007e96c4:     	str	xzr, [x20, #0x60]
1007e96c8:     	ldr	x23, [sp, #0x20]
1007e96cc:     	cbz	x23, 0x1007e971c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x48c>
1007e96d0:     	ldr	x8, [x23, #0x18]
1007e96d4:     	cmp	x8, x22
1007e96d8:     	b.eq	0x1007e975c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x4cc>
1007e96dc:     	mov	x0, x22
1007e96e0:     	mov	w1, #0x36               ; =54
1007e96e4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007e96e8:     	str	x23, [x0, #0x10]
1007e96ec:     	ldr	x8, [x23]
1007e96f0:     	add	x8, x8, #0x1
1007e96f4:     	str	x8, [x23]
1007e96f8:     	ldr	x8, [sp, #0x20]
1007e96fc:     	cbnz	x8, 0x1007e9730 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x4a0>
1007e9700:     	b	0x1007e9758 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x4c8>
1007e9704:     	add	x1, sp, #0x10
1007e9708:     	mov	x0, x20
1007e970c:     	mov	x2, x23
1007e9710:     	bl	0x10249e6b8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send.cold.1>
1007e9714:     	ldr	x23, [sp, #0x20]
1007e9718:     	cbnz	x23, 0x1007e96d0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x440>
1007e971c:     	mov	x0, x22
1007e9720:     	mov	w1, #0x36               ; =54
1007e9724:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007e9728:     	ldr	x8, [sp, #0x20]
1007e972c:     	cbz	x8, 0x1007e9758 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x4c8>
1007e9730:     	ldr	x9, [x8]
1007e9734:     	subs	x9, x9, #0x1
1007e9738:     	str	x9, [x8]
1007e973c:     	b.ne	0x1007e9758 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x4c8>
1007e9740:     	ldr	x9, [x8, #0x8]
1007e9744:     	ldr	x9, [x9, #0x30]
1007e9748:     	mov	x23, x0
1007e974c:     	mov	x0, x8
1007e9750:     	blr	x9
1007e9754:     	mov	x0, x23
1007e9758:     	str	x0, [sp, #0x20]
1007e975c:     	ldr	x8, [x21, #0xd8]
1007e9760:     	stp	x19, x8, [sp]
1007e9764:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1007e9768:     	add	x1, x1, #0xc28
1007e976c:     	mov	x0, x22
1007e9770:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007e9774:     	ldr	x0, [x26, #0xc20]
1007e9778:     	cmp	x22, x0
1007e977c:     	b.ne	0x1007e97a0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x510>
1007e9780:     	ldr	x8, [x0]
1007e9784:     	subs	x8, x8, #0x1
1007e9788:     	str	x8, [x0]
1007e978c:     	b.ne	0x1007e979c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x50c>
1007e9790:     	ldr	x8, [x0, #0x8]
1007e9794:     	ldr	x8, [x8, #0x30]
1007e9798:     	blr	x8
1007e979c:     	str	xzr, [x26, #0xc20]
1007e97a0:     	ldr	x8, [x20, #0x38]
1007e97a4:     	ldr	x9, [x8, #0x8]
1007e97a8:     	ldp	x21, x9, [x9, #0x28]
1007e97ac:     	str	x9, [x8, #0x8]
1007e97b0:     	mov	w8, #-0x1               ; =-1
1007e97b4:     	str	w8, [x21, #0x40]
1007e97b8:     	ldr	x0, [x21, #0x10]
1007e97bc:     	cbz	x0, 0x1007e97d4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x544>
1007e97c0:     	str	xzr, [x21, #0x10]
1007e97c4:     	ldr	x8, [x0]
1007e97c8:     	subs	x8, x8, #0x1
1007e97cc:     	str	x8, [x0]
1007e97d0:     	b.eq	0x1007e98b8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x628>
1007e97d4:     	ldr	x8, [x21]
1007e97d8:     	subs	x8, x8, #0x1
1007e97dc:     	str	x8, [x21]
1007e97e0:     	b.eq	0x1007e98d4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x644>
1007e97e4:     	str	xzr, [x21, #0x88]
1007e97e8:     	ldr	x8, [x19]
1007e97ec:     	subs	x8, x8, #0x1
1007e97f0:     	str	x8, [x19]
1007e97f4:     	b.eq	0x1007e98f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x668>
1007e97f8:     	ldr	x8, [sp, #0x20]
1007e97fc:     	ldp	x0, x21, [x20, #0x60]
1007e9800:     	ldr	x19, [x20, #0x70]
1007e9804:     	ldr	q0, [sp, #0x10]
1007e9808:     	str	q0, [x20, #0x60]
1007e980c:     	str	x8, [x20, #0x70]
1007e9810:     	cbz	x0, 0x1007e9830 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x5a0>
1007e9814:     	ldr	x8, [x0]
1007e9818:     	subs	x8, x8, #0x1
1007e981c:     	str	x8, [x0]
1007e9820:     	b.ne	0x1007e9830 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x5a0>
1007e9824:     	ldr	x8, [x0, #0x8]
1007e9828:     	ldr	x8, [x8, #0x30]
1007e982c:     	blr	x8
1007e9830:     	cbz	x21, 0x1007e9854 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x5c4>
1007e9834:     	ldr	x8, [x21]
1007e9838:     	subs	x8, x8, #0x1
1007e983c:     	str	x8, [x21]
1007e9840:     	b.ne	0x1007e9854 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x5c4>
1007e9844:     	ldr	x8, [x21, #0x8]
1007e9848:     	ldr	x8, [x8, #0x30]
1007e984c:     	mov	x0, x21
1007e9850:     	blr	x8
1007e9854:     	mov	x0, #0x0                ; =0
1007e9858:     	cbz	x19, 0x1007e9884 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x5f4>
1007e985c:     	ldr	x8, [x19]
1007e9860:     	subs	x8, x8, #0x1
1007e9864:     	str	x8, [x19]
1007e9868:     	b.ne	0x1007e9884 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x5f4>
1007e986c:     	ldr	x8, [x19, #0x8]
1007e9870:     	ldr	x8, [x8, #0x30]
1007e9874:     	mov	x20, x0
1007e9878:     	mov	x0, x19
1007e987c:     	blr	x8
1007e9880:     	mov	x0, x20
1007e9884:     	ldr	x8, [sp, #0x38]
1007e9888:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e988c:     	ldr	x9, [x9, #0x10]
1007e9890:     	ldr	x9, [x9]
1007e9894:     	cmp	x9, x8
1007e9898:     	b.ne	0x1007e990c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x67c>
1007e989c:     	ldp	x29, x30, [sp, #0x80]
1007e98a0:     	ldp	x20, x19, [sp, #0x70]
1007e98a4:     	ldp	x22, x21, [sp, #0x60]
1007e98a8:     	ldp	x24, x23, [sp, #0x50]
1007e98ac:     	ldp	x26, x25, [sp, #0x40]
1007e98b0:     	add	sp, sp, #0x90
1007e98b4:     	ret
1007e98b8:     	ldr	x8, [x0, #0x8]
1007e98bc:     	ldr	x8, [x8, #0x30]
1007e98c0:     	blr	x8
1007e98c4:     	ldr	x8, [x21]
1007e98c8:     	subs	x8, x8, #0x1
1007e98cc:     	str	x8, [x21]
1007e98d0:     	b.ne	0x1007e97e4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x554>
1007e98d4:     	ldr	x8, [x21, #0x8]
1007e98d8:     	ldr	x8, [x8, #0x30]
1007e98dc:     	mov	x0, x21
1007e98e0:     	blr	x8
1007e98e4:     	str	xzr, [x21, #0x88]
1007e98e8:     	ldr	x8, [x19]
1007e98ec:     	subs	x8, x8, #0x1
1007e98f0:     	str	x8, [x19]
1007e98f4:     	b.ne	0x1007e97f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x568>
1007e98f8:     	ldr	x8, [x19, #0x8]
1007e98fc:     	ldr	x8, [x8, #0x30]
1007e9900:     	mov	x0, x19
1007e9904:     	blr	x8
1007e9908:     	b	0x1007e97f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__3_send+0x568>
1007e990c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

00000001007e9910 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe>:
1007e9910:     	sub	sp, sp, #0x150
1007e9914:     	stp	x28, x27, [sp, #0xf0]
1007e9918:     	stp	x26, x25, [sp, #0x100]
1007e991c:     	stp	x24, x23, [sp, #0x110]
1007e9920:     	stp	x22, x21, [sp, #0x120]
1007e9924:     	stp	x20, x19, [sp, #0x130]
1007e9928:     	stp	x29, x30, [sp, #0x140]
1007e992c:     	add	x29, sp, #0x140
1007e9930:     	mov	x20, x1
1007e9934:     	mov	x19, x0
1007e9938:     	stp	xzr, xzr, [x29, #-0x70]
1007e993c:     	stur	xzr, [x29, #-0x60]
1007e9940:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e9944:     	ldr	x21, [x8, #0xc28]
1007e9948:     	cbz	x21, 0x1007e9988 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x78>
1007e994c:     	ldr	x8, [x21]
1007e9950:     	cmp	x8, #0x2
1007e9954:     	b.lt	0x1007e9964 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x54>
1007e9958:     	sub	x8, x8, #0x1
1007e995c:     	str	x8, [x21]
1007e9960:     	b	0x1007e9988 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x78>
1007e9964:     	ldr	x9, [x21, #0x10]
1007e9968:     	cbz	x9, 0x1007e99b0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xa0>
1007e996c:     	subs	x8, x8, #0x1
1007e9970:     	str	x8, [x21]
1007e9974:     	b.ne	0x1007e9988 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x78>
1007e9978:     	ldr	x8, [x21, #0x8]
1007e997c:     	ldr	x8, [x8, #0x30]
1007e9980:     	mov	x0, x21
1007e9984:     	blr	x8
1007e9988:     	adrp	x22, 0x102603000 <_mod_consts+0x598>
1007e998c:     	add	x22, x22, #0xbd0
1007e9990:     	ldr	x1, [x22]
1007e9994:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007e9998:     	ldr	x2, [x8, #0xaa0]
1007e999c:     	mov	x0, x19
1007e99a0:     	mov	w3, #0x28               ; =40
1007e99a4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007e99a8:     	mov	x21, x0
1007e99ac:     	str	x0, [x22, #0x58]
1007e99b0:     	ldr	x9, [x19, #0x38]
1007e99b4:     	add	x10, x21, #0x58
1007e99b8:     	ldr	x8, [x9, #0x8]
1007e99bc:     	str	x8, [x21, #0x88]
1007e99c0:     	str	x10, [x9, #0x8]
1007e99c4:     	cbz	x8, 0x1007e9a10 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x100>
1007e99c8:     	ldrb	w9, [x8, #0x45]
1007e99cc:     	cmp	w9, #0x1
1007e99d0:     	b.eq	0x1007e99f0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xe0>
1007e99d4:     	ldr	x9, [x8, #0x38]
1007e99d8:     	ldr	x10, [x8, #0x20]
1007e99dc:     	ldrsw	x11, [x10, #0xa8]
1007e99e0:     	add	x10, x10, x11, lsl #1
1007e99e4:     	add	x10, x10, #0xb8
1007e99e8:     	cmp	x9, x10
1007e99ec:     	b.lo	0x1007e9a10 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x100>
1007e99f0:     	ldr	x9, [x21, #0x80]
1007e99f4:     	cbz	x9, 0x1007e9a10 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x100>
1007e99f8:     	ldr	x8, [x8, #0x28]
1007e99fc:     	str	x8, [x9, #0x10]
1007e9a00:     	cbz	x8, 0x1007e9a10 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x100>
1007e9a04:     	ldr	x9, [x8]
1007e9a08:     	add	x9, x9, #0x1
1007e9a0c:     	str	x9, [x8]
1007e9a10:     	mov	x23, #0x0               ; =0
1007e9a14:     	str	wzr, [x21, #0x40]
1007e9a18:     	ldr	x8, [x21]
1007e9a1c:     	add	x8, x8, #0x1
1007e9a20:     	str	x8, [x21]
1007e9a24:     	mov	w28, #0x3a              ; =58
1007e9a28:     	adrp	x26, 0x102603000 <_mod_consts+0x598>
1007e9a2c:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e9a30:     	ldr	x22, [x22, #0x388]
1007e9a34:     	ldr	x8, [x20, #0xe8]
1007e9a38:     	ldr	x1, [x8, #0x10]
1007e9a3c:     	cbz	x1, 0x1007ea030 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x720>
1007e9a40:     	str	w28, [x21, #0x28]
1007e9a44:     	ldr	x2, [x26, #0xf18]
1007e9a48:     	mov	x0, x19
1007e9a4c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007e9a50:     	cbz	x0, 0x1007e9f98 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x688>
1007e9a54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e9a58:     	ldr	x8, [x8, #0x3a0]
1007e9a5c:     	cmp	x0, x8
1007e9a60:     	b.eq	0x1007e9b34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x224>
1007e9a64:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007e9a68:     	ldr	x8, [x8, #0x380]
1007e9a6c:     	cmp	x0, x8
1007e9a70:     	ccmp	x0, x22, #0x4, ne
1007e9a74:     	b.ne	0x1007e9a90 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x180>
1007e9a78:     	mov	w24, #0x0               ; =0
1007e9a7c:     	ldr	x8, [x0]
1007e9a80:     	subs	x8, x8, #0x1
1007e9a84:     	str	x8, [x0]
1007e9a88:     	b.ne	0x1007e9b54 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x244>
1007e9a8c:     	b	0x1007e9b48 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x238>
1007e9a90:     	ldr	x8, [x0, #0x8]
1007e9a94:     	ldr	x9, [x8, #0x60]
1007e9a98:     	cbz	x9, 0x1007e9ad4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x1c4>
1007e9a9c:     	ldr	x9, [x9, #0x48]
1007e9aa0:     	cbz	x9, 0x1007e9ad4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x1c4>
1007e9aa4:     	mov	x25, x0
1007e9aa8:     	blr	x9
1007e9aac:     	sxtw	x0, w0
1007e9ab0:     	cmp	x0, #0x0
1007e9ab4:     	b.le	0x1007e9af4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x1e4>
1007e9ab8:     	mov	w24, #0x1               ; =1
1007e9abc:     	mov	x0, x25
1007e9ac0:     	ldr	x8, [x25]
1007e9ac4:     	subs	x8, x8, #0x1
1007e9ac8:     	str	x8, [x25]
1007e9acc:     	b.ne	0x1007e9b54 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x244>
1007e9ad0:     	b	0x1007e9b48 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x238>
1007e9ad4:     	ldr	x9, [x8, #0x70]
1007e9ad8:     	cbz	x9, 0x1007e9b10 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x200>
1007e9adc:     	ldr	x9, [x9]
1007e9ae0:     	cbz	x9, 0x1007e9b10 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x200>
1007e9ae4:     	mov	x25, x0
1007e9ae8:     	blr	x9
1007e9aec:     	cmp	x0, #0x0
1007e9af0:     	b.gt	0x1007e9ab8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x1a8>
1007e9af4:     	csetm	w24, ne
1007e9af8:     	mov	x0, x25
1007e9afc:     	ldr	x8, [x25]
1007e9b00:     	subs	x8, x8, #0x1
1007e9b04:     	str	x8, [x25]
1007e9b08:     	b.ne	0x1007e9b54 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x244>
1007e9b0c:     	b	0x1007e9b48 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x238>
1007e9b10:     	ldr	x8, [x8, #0x68]
1007e9b14:     	cbz	x8, 0x1007e9b34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x224>
1007e9b18:     	ldr	x8, [x8]
1007e9b1c:     	cbz	x8, 0x1007e9b34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x224>
1007e9b20:     	mov	x25, x0
1007e9b24:     	blr	x8
1007e9b28:     	cmp	x0, #0x0
1007e9b2c:     	b.gt	0x1007e9ab8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x1a8>
1007e9b30:     	b	0x1007e9af4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x1e4>
1007e9b34:     	mov	w24, #0x1               ; =1
1007e9b38:     	ldr	x8, [x0]
1007e9b3c:     	subs	x8, x8, #0x1
1007e9b40:     	str	x8, [x0]
1007e9b44:     	b.ne	0x1007e9b54 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x244>
1007e9b48:     	ldr	x8, [x0, #0x8]
1007e9b4c:     	ldr	x8, [x8, #0x30]
1007e9b50:     	blr	x8
1007e9b54:     	cbnz	w24, 0x1007e9f90 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x680>
1007e9b58:     	ldr	x8, [x20, #0xd8]
1007e9b5c:     	ldr	x1, [x8, #0x10]
1007e9b60:     	cbz	x1, 0x1007e9d10 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x400>
1007e9b64:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007e9b68:     	add	x8, x8, #0xf78
1007e9b6c:     	ldr	x2, [x8, #0x160]
1007e9b70:     	mov	x0, x19
1007e9b74:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007e9b78:     	cbz	x0, 0x1007e9bd0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x2c0>
1007e9b7c:     	mov	x25, x0
1007e9b80:     	mov	w8, #0x3c               ; =60
1007e9b84:     	str	w8, [x21, #0x28]
1007e9b88:     	adrp	x9, 0x102603000 <_mod_consts+0x598>
1007e9b8c:     	add	x9, x9, #0xee8
1007e9b90:     	ldr	x8, [x9, #0x50]
1007e9b94:     	ldr	x3, [x9]
1007e9b98:     	add	x2, x8, #0x18
1007e9b9c:     	mov	x0, x19
1007e9ba0:     	mov	x1, x25
1007e9ba4:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
1007e9ba8:     	mov	x24, x0
1007e9bac:     	ldr	x8, [x25]
1007e9bb0:     	subs	x8, x8, #0x1
1007e9bb4:     	str	x8, [x25]
1007e9bb8:     	b.ne	0x1007e9bcc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x2bc>
1007e9bbc:     	ldr	x8, [x25, #0x8]
1007e9bc0:     	ldr	x8, [x8, #0x30]
1007e9bc4:     	mov	x0, x25
1007e9bc8:     	blr	x8
1007e9bcc:     	cbnz	x24, 0x1007e9dd8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x4c8>
1007e9bd0:     	ldr	q0, [x19, #0x60]
1007e9bd4:     	stur	q0, [x29, #-0x70]
1007e9bd8:     	ldr	x8, [x19, #0x70]
1007e9bdc:     	stur	x8, [x29, #-0x60]
1007e9be0:     	stp	xzr, xzr, [x19, #0x68]
1007e9be4:     	stur	xzr, [x19, #0x60]
1007e9be8:     	ldur	q0, [x29, #-0x70]
1007e9bec:     	stur	q0, [x29, #-0x90]
1007e9bf0:     	ldur	x8, [x29, #-0x60]
1007e9bf4:     	stur	x8, [x29, #-0x80]
1007e9bf8:     	stp	xzr, xzr, [x29, #-0x68]
1007e9bfc:     	stur	xzr, [x29, #-0x70]
1007e9c00:     	ldr	x27, [x19, #0x140]
1007e9c04:     	cbz	x27, 0x1007e9c14 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x304>
1007e9c08:     	ldr	x8, [x27]
1007e9c0c:     	add	x8, x8, #0x1
1007e9c10:     	str	x8, [x27]
1007e9c14:     	ldur	x24, [x29, #-0x80]
1007e9c18:     	mov	x0, x21
1007e9c1c:     	mov	w1, #0x3c               ; =60
1007e9c20:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007e9c24:     	cbz	x24, 0x1007e9c38 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x328>
1007e9c28:     	str	x24, [x0, #0x10]
1007e9c2c:     	ldr	x8, [x24]
1007e9c30:     	add	x8, x8, #0x1
1007e9c34:     	str	x8, [x24]
1007e9c38:     	ldur	x8, [x29, #-0x80]
1007e9c3c:     	cbz	x8, 0x1007e9c68 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x358>
1007e9c40:     	ldr	x9, [x8]
1007e9c44:     	subs	x9, x9, #0x1
1007e9c48:     	str	x9, [x8]
1007e9c4c:     	b.ne	0x1007e9c68 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x358>
1007e9c50:     	ldr	x9, [x8, #0x8]
1007e9c54:     	ldr	x9, [x9, #0x30]
1007e9c58:     	mov	x24, x0
1007e9c5c:     	mov	x0, x8
1007e9c60:     	blr	x9
1007e9c64:     	mov	x0, x24
1007e9c68:     	stur	x0, [x29, #-0x80]
1007e9c6c:     	sub	x1, x29, #0x90
1007e9c70:     	mov	x0, x19
1007e9c74:     	bl	0x1007e6e54 <_PUBLISH_CURRENT_EXCEPTION>
1007e9c78:     	ldr	x8, [x19, #0x140]
1007e9c7c:     	ldr	x24, [x8, #0x8]
1007e9c80:     	bl	0x1007e5f90 <_module_var_accessor_backend$services$cli_provider_text_stream$queue>
1007e9c84:     	cbz	x0, 0x1007ea70c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdfc>
1007e9c88:     	mov	x1, x0
1007e9c8c:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e9c90:     	ldr	x2, [x8, #0xf90]
1007e9c94:     	mov	x0, x19
1007e9c98:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007e9c9c:     	cbz	x0, 0x1007e9fb8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x6a8>
1007e9ca0:     	mov	x25, x0
1007e9ca4:     	mov	x0, x19
1007e9ca8:     	mov	x1, x24
1007e9cac:     	mov	x2, x25
1007e9cb0:     	bl	0x1007e6f94 <_EXCEPTION_MATCH_BOOL>
1007e9cb4:     	mov	x24, x0
1007e9cb8:     	ldr	x8, [x25]
1007e9cbc:     	subs	x8, x8, #0x1
1007e9cc0:     	str	x8, [x25]
1007e9cc4:     	b.ne	0x1007e9cd8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x3c8>
1007e9cc8:     	ldr	x8, [x25, #0x8]
1007e9ccc:     	ldr	x8, [x8, #0x30]
1007e9cd0:     	mov	x0, x25
1007e9cd4:     	blr	x8
1007e9cd8:     	cbz	w24, 0x1007ea300 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x9f0>
1007e9cdc:     	cmn	w24, #0x1
1007e9ce0:     	b.eq	0x1007e9fb8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x6a8>
1007e9ce4:     	ldr	x0, [x19, #0x140]
1007e9ce8:     	str	x27, [x19, #0x140]
1007e9cec:     	cbz	x0, 0x1007e9a34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x124>
1007e9cf0:     	ldr	x8, [x0]
1007e9cf4:     	subs	x8, x8, #0x1
1007e9cf8:     	str	x8, [x0]
1007e9cfc:     	b.ne	0x1007e9a34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x124>
1007e9d00:     	ldr	x8, [x0, #0x8]
1007e9d04:     	ldr	x8, [x8, #0x30]
1007e9d08:     	blr	x8
1007e9d0c:     	b	0x1007e9a34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x124>
1007e9d10:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e9d14:     	ldr	x2, [x8, #0xf78]
1007e9d18:     	sub	x1, x29, #0x70
1007e9d1c:     	mov	x0, x19
1007e9d20:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007e9d24:     	ldur	x8, [x29, #-0x70]
1007e9d28:     	cmp	x8, x22
1007e9d2c:     	b.eq	0x1007e9d4c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x43c>
1007e9d30:     	cbz	x8, 0x1007e9d4c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x43c>
1007e9d34:     	sub	x1, x29, #0x70
1007e9d38:     	sub	x8, x29, #0x70
1007e9d3c:     	orr	x2, x8, #0x8
1007e9d40:     	add	x3, x8, #0x10
1007e9d44:     	mov	x0, x19
1007e9d48:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007e9d4c:     	ldur	x24, [x29, #-0x68]
1007e9d50:     	ldr	x25, [x19, #0x140]
1007e9d54:     	cmp	x25, x24
1007e9d58:     	b.eq	0x1007e9be8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x2d8>
1007e9d5c:     	cbz	x25, 0x1007e9be8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x2d8>
1007e9d60:     	cmp	x25, x22
1007e9d64:     	b.eq	0x1007e9be8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x2d8>
1007e9d68:     	mov	x0, x25
1007e9d6c:     	mov	x8, x0
1007e9d70:     	ldr	x0, [x0, #0x30]
1007e9d74:     	cbz	x0, 0x1007e9da0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x490>
1007e9d78:     	cmp	x0, x24
1007e9d7c:     	b.ne	0x1007e9d6c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x45c>
1007e9d80:     	str	xzr, [x8, #0x30]
1007e9d84:     	ldr	x8, [x0]
1007e9d88:     	subs	x8, x8, #0x1
1007e9d8c:     	str	x8, [x0]
1007e9d90:     	b.ne	0x1007e9da0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x490>
1007e9d94:     	ldr	x8, [x0, #0x8]
1007e9d98:     	ldr	x8, [x8, #0x30]
1007e9d9c:     	blr	x8
1007e9da0:     	ldr	x8, [x25]
1007e9da4:     	add	x8, x8, #0x1
1007e9da8:     	str	x8, [x25]
1007e9dac:     	ldr	x0, [x24, #0x30]
1007e9db0:     	str	x25, [x24, #0x30]
1007e9db4:     	cbz	x0, 0x1007e9be8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x2d8>
1007e9db8:     	ldr	x8, [x0]
1007e9dbc:     	subs	x8, x8, #0x1
1007e9dc0:     	str	x8, [x0]
1007e9dc4:     	b.ne	0x1007e9be8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x2d8>
1007e9dc8:     	ldr	x8, [x0, #0x8]
1007e9dcc:     	ldr	x8, [x8, #0x30]
1007e9dd0:     	blr	x8
1007e9dd4:     	b	0x1007e9be8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x2d8>
1007e9dd8:     	cbz	x23, 0x1007e9dfc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x4ec>
1007e9ddc:     	ldr	x8, [x23]
1007e9de0:     	subs	x8, x8, #0x1
1007e9de4:     	str	x8, [x23]
1007e9de8:     	b.ne	0x1007e9dfc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x4ec>
1007e9dec:     	ldr	x8, [x23, #0x8]
1007e9df0:     	ldr	x8, [x8, #0x30]
1007e9df4:     	mov	x0, x23
1007e9df8:     	blr	x8
1007e9dfc:     	ldr	x8, [x20, #0xe0]
1007e9e00:     	ldr	x1, [x8, #0x10]
1007e9e04:     	cbz	x1, 0x1007ea724 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xe14>
1007e9e08:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e9e0c:     	ldr	x2, [x8, #0xef0]
1007e9e10:     	mov	x0, x19
1007e9e14:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007e9e18:     	cbz	x0, 0x1007ea6c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdb8>
1007e9e1c:     	mov	x23, x0
1007e9e20:     	mov	w8, #0x3f               ; =63
1007e9e24:     	str	w8, [x21, #0x28]
1007e9e28:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e9e2c:     	ldr	x2, [x8, #0xf98]
1007e9e30:     	mov	x0, x19
1007e9e34:     	mov	x1, x23
1007e9e38:     	mov	x3, x24
1007e9e3c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007e9e40:     	ldr	x8, [x23]
1007e9e44:     	subs	x8, x8, #0x1
1007e9e48:     	str	x8, [x23]
1007e9e4c:     	b.ne	0x1007e9e68 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x558>
1007e9e50:     	ldr	x8, [x23, #0x8]
1007e9e54:     	ldr	x8, [x8, #0x30]
1007e9e58:     	mov	x25, x0
1007e9e5c:     	mov	x0, x23
1007e9e60:     	blr	x8
1007e9e64:     	mov	x0, x25
1007e9e68:     	cbz	x0, 0x1007ea6c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdb8>
1007e9e6c:     	ldr	x8, [x0]
1007e9e70:     	subs	x8, x8, #0x1
1007e9e74:     	str	x8, [x0]
1007e9e78:     	b.ne	0x1007e9e88 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x578>
1007e9e7c:     	ldr	x8, [x0, #0x8]
1007e9e80:     	ldr	x8, [x8, #0x30]
1007e9e84:     	blr	x8
1007e9e88:     	ldr	x8, [x20, #0xe0]
1007e9e8c:     	ldr	x1, [x8, #0x10]
1007e9e90:     	cbz	x1, 0x1007ea7e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xed8>
1007e9e94:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e9e98:     	ldr	x2, [x8, #0xef0]
1007e9e9c:     	mov	x0, x19
1007e9ea0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007e9ea4:     	cbz	x0, 0x1007ea6e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdd8>
1007e9ea8:     	mov	x23, x0
1007e9eac:     	mov	w8, #0x40               ; =64
1007e9eb0:     	str	w8, [x21, #0x28]
1007e9eb4:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007e9eb8:     	ldr	x2, [x8, #0xfa0]
1007e9ebc:     	mov	x0, x19
1007e9ec0:     	mov	x1, x23
1007e9ec4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007e9ec8:     	ldr	x8, [x23]
1007e9ecc:     	subs	x8, x8, #0x1
1007e9ed0:     	str	x8, [x23]
1007e9ed4:     	b.ne	0x1007e9ef0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x5e0>
1007e9ed8:     	ldr	x8, [x23, #0x8]
1007e9edc:     	ldr	x8, [x8, #0x30]
1007e9ee0:     	mov	x25, x0
1007e9ee4:     	mov	x0, x23
1007e9ee8:     	blr	x8
1007e9eec:     	mov	x0, x25
1007e9ef0:     	cbz	x0, 0x1007ea6e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdd8>
1007e9ef4:     	ldr	x8, [x0]
1007e9ef8:     	subs	x8, x8, #0x1
1007e9efc:     	str	x8, [x0]
1007e9f00:     	b.ne	0x1007e9f10 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x600>
1007e9f04:     	ldr	x8, [x0, #0x8]
1007e9f08:     	ldr	x8, [x8, #0x30]
1007e9f0c:     	blr	x8
1007e9f10:     	ldr	x23, [x19, #0x10]
1007e9f14:     	ldr	x8, [x23, #0x28]
1007e9f18:     	add	x8, x8, #0x160
1007e9f1c:     	ldar	w8, [x8]
1007e9f20:     	cbnz	w8, 0x1007e9f30 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x620>
1007e9f24:     	add	x8, x23, #0x78
1007e9f28:     	ldar	w8, [x8]
1007e9f2c:     	cbz	w8, 0x1007e9f40 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x630>
1007e9f30:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
1007e9f34:     	tbz	w0, #0x1f, 0x1007e9f40 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x630>
1007e9f38:     	ldur	x8, [x19, #0x60]
1007e9f3c:     	cbnz	x8, 0x1007e9f74 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x664>
1007e9f40:     	add	x8, x23, #0x68
1007e9f44:     	ldar	w8, [x8]
1007e9f48:     	cbz	w8, 0x1007e9f58 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x648>
1007e9f4c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
1007e9f50:     	mov	x0, x19
1007e9f54:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
1007e9f58:     	ldr	x1, [x19, #0x90]
1007e9f5c:     	mov	x23, x24
1007e9f60:     	cbz	x1, 0x1007e9a34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x124>
1007e9f64:     	str	xzr, [x19, #0x90]
1007e9f68:     	mov	x0, x19
1007e9f6c:     	bl	0x1007ebe04 <_SET_CURRENT_EXCEPTION_TYPE0>
1007e9f70:     	ldr	x8, [x19, #0x60]
1007e9f74:     	stur	x8, [x29, #-0x70]
1007e9f78:     	ldur	q0, [x19, #0x68]
1007e9f7c:     	stur	q0, [x29, #-0x68]
1007e9f80:     	stp	xzr, xzr, [x19, #0x60]
1007e9f84:     	stur	xzr, [x19, #0x70]
1007e9f88:     	mov	w1, #0x3a               ; =58
1007e9f8c:     	b	0x1007ea704 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdf4>
1007e9f90:     	cmn	w24, #0x1
1007e9f94:     	b.ne	0x1007ea270 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x960>
1007e9f98:     	ldr	q0, [x19, #0x60]
1007e9f9c:     	stur	q0, [x29, #-0x70]
1007e9fa0:     	ldr	x8, [x19, #0x70]
1007e9fa4:     	stur	x8, [x29, #-0x60]
1007e9fa8:     	stp	xzr, xzr, [x19, #0x68]
1007e9fac:     	stur	xzr, [x19, #0x60]
1007e9fb0:     	mov	w1, #0x3a               ; =58
1007e9fb4:     	b	0x1007ea0e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x7d8>
1007e9fb8:     	ldr	q0, [x19, #0x60]
1007e9fbc:     	stur	q0, [x29, #-0x70]
1007e9fc0:     	ldr	x8, [x19, #0x70]
1007e9fc4:     	stur	x8, [x29, #-0x60]
1007e9fc8:     	stp	xzr, xzr, [x19, #0x68]
1007e9fcc:     	stur	xzr, [x19, #0x60]
1007e9fd0:     	mov	w1, #0x3d               ; =61
1007e9fd4:     	ldur	q0, [x29, #-0x70]
1007e9fd8:     	str	q0, [sp, #0x90]
1007e9fdc:     	ldur	x8, [x29, #-0x60]
1007e9fe0:     	str	x8, [sp, #0xa0]
1007e9fe4:     	stp	xzr, xzr, [x29, #-0x68]
1007e9fe8:     	stur	xzr, [x29, #-0x70]
1007e9fec:     	ldr	x0, [x19, #0x140]
1007e9ff0:     	str	x27, [x19, #0x140]
1007e9ff4:     	cbz	x0, 0x1007ea01c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x70c>
1007e9ff8:     	ldr	x8, [x0]
1007e9ffc:     	subs	x8, x8, #0x1
1007ea000:     	str	x8, [x0]
1007ea004:     	b.ne	0x1007ea01c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x70c>
1007ea008:     	ldr	x8, [x0, #0x8]
1007ea00c:     	ldr	x8, [x8, #0x30]
1007ea010:     	mov	x24, x1
1007ea014:     	blr	x8
1007ea018:     	mov	x1, x24
1007ea01c:     	ldr	q0, [sp, #0x90]
1007ea020:     	stur	q0, [x29, #-0x70]
1007ea024:     	ldr	x8, [sp, #0xa0]
1007ea028:     	stur	x8, [x29, #-0x60]
1007ea02c:     	b	0x1007ea0e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x7d8>
1007ea030:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007ea034:     	ldr	x2, [x8, #0xf10]
1007ea038:     	sub	x1, x29, #0x70
1007ea03c:     	mov	x0, x19
1007ea040:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007ea044:     	ldur	x8, [x29, #-0x70]
1007ea048:     	cmp	x8, x22
1007ea04c:     	ccmp	x8, #0x0, #0x4, ne
1007ea050:     	b.eq	0x1007ea06c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x75c>
1007ea054:     	sub	x1, x29, #0x70
1007ea058:     	sub	x8, x29, #0x70
1007ea05c:     	orr	x2, x8, #0x8
1007ea060:     	add	x3, x8, #0x10
1007ea064:     	mov	x0, x19
1007ea068:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007ea06c:     	ldur	x24, [x29, #-0x68]
1007ea070:     	ldr	x25, [x19, #0x140]
1007ea074:     	cmp	x25, x24
1007ea078:     	ccmp	x25, #0x0, #0x4, ne
1007ea07c:     	ccmp	x25, x22, #0x4, ne
1007ea080:     	b.eq	0x1007ea0e4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x7d4>
1007ea084:     	mov	x0, x25
1007ea088:     	mov	x8, x0
1007ea08c:     	ldr	x0, [x0, #0x30]
1007ea090:     	cbz	x0, 0x1007ea0bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x7ac>
1007ea094:     	cmp	x0, x24
1007ea098:     	b.ne	0x1007ea088 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x778>
1007ea09c:     	str	xzr, [x8, #0x30]
1007ea0a0:     	ldr	x8, [x0]
1007ea0a4:     	subs	x8, x8, #0x1
1007ea0a8:     	str	x8, [x0]
1007ea0ac:     	b.ne	0x1007ea0bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x7ac>
1007ea0b0:     	ldr	x8, [x0, #0x8]
1007ea0b4:     	ldr	x8, [x8, #0x30]
1007ea0b8:     	blr	x8
1007ea0bc:     	ldr	x8, [x25]
1007ea0c0:     	add	x8, x8, #0x1
1007ea0c4:     	str	x8, [x25]
1007ea0c8:     	ldr	x0, [x24, #0x30]
1007ea0cc:     	str	x25, [x24, #0x30]
1007ea0d0:     	cbz	x0, 0x1007ea0e4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x7d4>
1007ea0d4:     	ldr	x8, [x0]
1007ea0d8:     	subs	x8, x8, #0x1
1007ea0dc:     	str	x8, [x0]
1007ea0e0:     	b.eq	0x1007ea6b4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xda4>
1007ea0e4:     	mov	w1, #0x3a               ; =58
1007ea0e8:     	ldur	q0, [x29, #-0x70]
1007ea0ec:     	str	q0, [sp, #0x70]
1007ea0f0:     	ldur	x8, [x29, #-0x60]
1007ea0f4:     	str	x8, [sp, #0x80]
1007ea0f8:     	stp	xzr, xzr, [x29, #-0x68]
1007ea0fc:     	stur	xzr, [x29, #-0x70]
1007ea100:     	ldr	x24, [x19, #0x140]
1007ea104:     	cbz	x24, 0x1007ea114 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x804>
1007ea108:     	ldr	x8, [x24]
1007ea10c:     	add	x8, x8, #0x1
1007ea110:     	str	x8, [x24]
1007ea114:     	ldr	x25, [sp, #0x80]
1007ea118:     	cbz	x25, 0x1007ea144 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x834>
1007ea11c:     	cbz	w1, 0x1007ea180 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x870>
1007ea120:     	mov	x0, x21
1007ea124:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007ea128:     	str	x25, [x0, #0x10]
1007ea12c:     	ldr	x8, [x25]
1007ea130:     	add	x8, x8, #0x1
1007ea134:     	str	x8, [x25]
1007ea138:     	ldr	x8, [sp, #0x80]
1007ea13c:     	cbnz	x8, 0x1007ea154 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x844>
1007ea140:     	b	0x1007ea17c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x86c>
1007ea144:     	mov	x0, x21
1007ea148:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007ea14c:     	ldr	x8, [sp, #0x80]
1007ea150:     	cbz	x8, 0x1007ea17c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x86c>
1007ea154:     	ldr	x9, [x8]
1007ea158:     	subs	x9, x9, #0x1
1007ea15c:     	str	x9, [x8]
1007ea160:     	b.ne	0x1007ea17c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x86c>
1007ea164:     	ldr	x9, [x8, #0x8]
1007ea168:     	ldr	x9, [x9, #0x30]
1007ea16c:     	mov	x25, x0
1007ea170:     	mov	x0, x8
1007ea174:     	blr	x9
1007ea178:     	mov	x0, x25
1007ea17c:     	str	x0, [sp, #0x80]
1007ea180:     	add	x1, sp, #0x70
1007ea184:     	mov	x0, x19
1007ea188:     	bl	0x1007e6e54 <_PUBLISH_CURRENT_EXCEPTION>
1007ea18c:     	ldr	x8, [x19, #0x140]
1007ea190:     	ldr	x1, [x8, #0x8]
1007ea194:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007ea198:     	ldr	x2, [x8, #0xef8]
1007ea19c:     	mov	x0, x19
1007ea1a0:     	bl	0x1007e6f94 <_EXCEPTION_MATCH_BOOL>
1007ea1a4:     	cbz	w0, 0x1007ea1d0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x8c0>
1007ea1a8:     	cmn	w0, #0x1
1007ea1ac:     	b.ne	0x1007ea204 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x8f4>
1007ea1b0:     	ldr	q0, [x19, #0x60]
1007ea1b4:     	stur	q0, [x29, #-0x70]
1007ea1b8:     	ldr	x8, [x19, #0x70]
1007ea1bc:     	stur	x8, [x29, #-0x60]
1007ea1c0:     	stp	xzr, xzr, [x19, #0x68]
1007ea1c4:     	stur	xzr, [x19, #0x60]
1007ea1c8:     	mov	w1, #0x41               ; =65
1007ea1cc:     	b	0x1007ea41c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xb0c>
1007ea1d0:     	sub	x1, x29, #0x70
1007ea1d4:     	mov	x0, x19
1007ea1d8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007ea1dc:     	tbz	w0, #0x0, 0x1007ea8c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xfb8>
1007ea1e0:     	mov	w1, #0x0                ; =0
1007ea1e4:     	ldur	x8, [x29, #-0x60]
1007ea1e8:     	cbz	x8, 0x1007ea41c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xb0c>
1007ea1ec:     	ldr	x9, [x8, #0x18]
1007ea1f0:     	cmp	x9, x21
1007ea1f4:     	b.ne	0x1007ea41c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xb0c>
1007ea1f8:     	ldr	w8, [x8, #0x24]
1007ea1fc:     	str	w8, [x21, #0x28]
1007ea200:     	b	0x1007ea41c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xb0c>
1007ea204:     	ldr	x8, [x20, #0xf0]
1007ea208:     	ldr	x1, [x8, #0x10]
1007ea20c:     	cbz	x1, 0x1007ea334 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xa24>
1007ea210:     	mov	w8, #0x42               ; =66
1007ea214:     	str	w8, [x21, #0x28]
1007ea218:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007ea21c:     	ldr	x2, [x8, #0xec8]
1007ea220:     	mov	x0, x19
1007ea224:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007ea228:     	cbz	x0, 0x1007ea400 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xaf0>
1007ea22c:     	ldr	x8, [x0]
1007ea230:     	subs	x8, x8, #0x1
1007ea234:     	str	x8, [x0]
1007ea238:     	b.ne	0x1007ea248 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x938>
1007ea23c:     	ldr	x8, [x0, #0x8]
1007ea240:     	ldr	x8, [x8, #0x30]
1007ea244:     	blr	x8
1007ea248:     	ldr	x0, [x19, #0x140]
1007ea24c:     	str	x24, [x19, #0x140]
1007ea250:     	cbz	x0, 0x1007ea270 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x960>
1007ea254:     	ldr	x8, [x0]
1007ea258:     	subs	x8, x8, #0x1
1007ea25c:     	str	x8, [x0]
1007ea260:     	b.ne	0x1007ea270 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x960>
1007ea264:     	ldr	x8, [x0, #0x8]
1007ea268:     	ldr	x8, [x8, #0x30]
1007ea26c:     	blr	x8
1007ea270:     	ldr	x8, [x19, #0x38]
1007ea274:     	ldr	x9, [x8, #0x8]
1007ea278:     	ldp	x19, x9, [x9, #0x28]
1007ea27c:     	str	x9, [x8, #0x8]
1007ea280:     	mov	w8, #-0x1               ; =-1
1007ea284:     	str	w8, [x19, #0x40]
1007ea288:     	ldr	x0, [x19, #0x10]
1007ea28c:     	cbz	x0, 0x1007ea2b0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x9a0>
1007ea290:     	str	xzr, [x19, #0x10]
1007ea294:     	ldr	x8, [x0]
1007ea298:     	subs	x8, x8, #0x1
1007ea29c:     	str	x8, [x0]
1007ea2a0:     	b.ne	0x1007ea2b0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x9a0>
1007ea2a4:     	ldr	x8, [x0, #0x8]
1007ea2a8:     	ldr	x8, [x8, #0x30]
1007ea2ac:     	blr	x8
1007ea2b0:     	ldr	x8, [x19]
1007ea2b4:     	subs	x8, x8, #0x1
1007ea2b8:     	str	x8, [x19]
1007ea2bc:     	b.ne	0x1007ea2d0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x9c0>
1007ea2c0:     	ldr	x8, [x19, #0x8]
1007ea2c4:     	ldr	x8, [x8, #0x30]
1007ea2c8:     	mov	x0, x19
1007ea2cc:     	blr	x8
1007ea2d0:     	str	xzr, [x19, #0x88]
1007ea2d4:     	ldr	x8, [x22]
1007ea2d8:     	add	x8, x8, #0x1
1007ea2dc:     	str	x8, [x22]
1007ea2e0:     	cbz	x23, 0x1007ea670 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xd60>
1007ea2e4:     	ldr	x8, [x23]
1007ea2e8:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ea2ec:     	ldr	x22, [x22, #0x388]
1007ea2f0:     	subs	x8, x8, #0x1
1007ea2f4:     	str	x8, [x23]
1007ea2f8:     	b.ne	0x1007ea670 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xd60>
1007ea2fc:     	b	0x1007ea660 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xd50>
1007ea300:     	sub	x1, x29, #0x70
1007ea304:     	mov	x0, x19
1007ea308:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007ea30c:     	tbz	w0, #0x0, 0x1007ea8d8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xfc8>
1007ea310:     	mov	w1, #0x0                ; =0
1007ea314:     	ldur	x8, [x29, #-0x60]
1007ea318:     	cbz	x8, 0x1007e9fd4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x6c4>
1007ea31c:     	ldr	x9, [x8, #0x18]
1007ea320:     	cmp	x9, x21
1007ea324:     	b.ne	0x1007e9fd4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x6c4>
1007ea328:     	ldr	w8, [x8, #0x24]
1007ea32c:     	str	w8, [x21, #0x28]
1007ea330:     	b	0x1007e9fd4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x6c4>
1007ea334:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007ea338:     	ldr	x2, [x8, #0xfa8]
1007ea33c:     	sub	x1, x29, #0x70
1007ea340:     	mov	x0, x19
1007ea344:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007ea348:     	ldur	x8, [x29, #-0x70]
1007ea34c:     	cmp	x8, x22
1007ea350:     	b.eq	0x1007ea370 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xa60>
1007ea354:     	cbz	x8, 0x1007ea370 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xa60>
1007ea358:     	sub	x1, x29, #0x70
1007ea35c:     	sub	x8, x29, #0x70
1007ea360:     	orr	x2, x8, #0x8
1007ea364:     	add	x3, x8, #0x10
1007ea368:     	mov	x0, x19
1007ea36c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007ea370:     	ldur	x25, [x29, #-0x68]
1007ea374:     	ldr	x26, [x19, #0x140]
1007ea378:     	mov	w1, #0x42               ; =66
1007ea37c:     	cmp	x26, x25
1007ea380:     	b.eq	0x1007ea41c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xb0c>
1007ea384:     	cbz	x26, 0x1007ea41c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xb0c>
1007ea388:     	cmp	x26, x22
1007ea38c:     	b.eq	0x1007ea41c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xb0c>
1007ea390:     	mov	x0, x26
1007ea394:     	mov	x8, x0
1007ea398:     	ldr	x0, [x0, #0x30]
1007ea39c:     	cbz	x0, 0x1007ea3c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xab8>
1007ea3a0:     	cmp	x0, x25
1007ea3a4:     	b.ne	0x1007ea394 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xa84>
1007ea3a8:     	str	xzr, [x8, #0x30]
1007ea3ac:     	ldr	x8, [x0]
1007ea3b0:     	subs	x8, x8, #0x1
1007ea3b4:     	str	x8, [x0]
1007ea3b8:     	b.ne	0x1007ea3c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xab8>
1007ea3bc:     	ldr	x8, [x0, #0x8]
1007ea3c0:     	ldr	x8, [x8, #0x30]
1007ea3c4:     	blr	x8
1007ea3c8:     	ldr	x8, [x26]
1007ea3cc:     	add	x8, x8, #0x1
1007ea3d0:     	str	x8, [x26]
1007ea3d4:     	ldr	x0, [x25, #0x30]
1007ea3d8:     	str	x26, [x25, #0x30]
1007ea3dc:     	cbz	x0, 0x1007ea418 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xb08>
1007ea3e0:     	ldr	x8, [x0]
1007ea3e4:     	subs	x8, x8, #0x1
1007ea3e8:     	str	x8, [x0]
1007ea3ec:     	b.ne	0x1007ea418 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xb08>
1007ea3f0:     	ldr	x8, [x0, #0x8]
1007ea3f4:     	ldr	x8, [x8, #0x30]
1007ea3f8:     	blr	x8
1007ea3fc:     	b	0x1007ea418 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xb08>
1007ea400:     	ldr	q0, [x19, #0x60]
1007ea404:     	stur	q0, [x29, #-0x70]
1007ea408:     	ldr	x8, [x19, #0x70]
1007ea40c:     	stur	x8, [x29, #-0x60]
1007ea410:     	stp	xzr, xzr, [x19, #0x68]
1007ea414:     	stur	xzr, [x19, #0x60]
1007ea418:     	mov	w1, #0x42               ; =66
1007ea41c:     	ldur	q0, [x29, #-0x70]
1007ea420:     	str	q0, [sp, #0x50]
1007ea424:     	ldur	x8, [x29, #-0x60]
1007ea428:     	str	x8, [sp, #0x60]
1007ea42c:     	stp	xzr, xzr, [x29, #-0x68]
1007ea430:     	stur	xzr, [x29, #-0x70]
1007ea434:     	ldr	x0, [x19, #0x140]
1007ea438:     	str	x24, [x19, #0x140]
1007ea43c:     	cbz	x0, 0x1007ea450 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xb40>
1007ea440:     	ldr	x8, [x0]
1007ea444:     	subs	x8, x8, #0x1
1007ea448:     	str	x8, [x0]
1007ea44c:     	b.eq	0x1007ea494 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xb84>
1007ea450:     	ldr	q0, [sp, #0x50]
1007ea454:     	stur	q0, [x29, #-0x70]
1007ea458:     	ldr	x22, [sp, #0x60]
1007ea45c:     	stur	x22, [x29, #-0x60]
1007ea460:     	cbz	x22, 0x1007ea4bc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xbac>
1007ea464:     	ldr	x8, [x22, #0x18]
1007ea468:     	cmp	x8, x21
1007ea46c:     	b.eq	0x1007ea4f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xbe8>
1007ea470:     	mov	x0, x21
1007ea474:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007ea478:     	str	x22, [x0, #0x10]
1007ea47c:     	ldr	x8, [x22]
1007ea480:     	add	x8, x8, #0x1
1007ea484:     	str	x8, [x22]
1007ea488:     	ldur	x8, [x29, #-0x60]
1007ea48c:     	cbnz	x8, 0x1007ea4cc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xbbc>
1007ea490:     	b	0x1007ea4f4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xbe4>
1007ea494:     	ldr	x8, [x0, #0x8]
1007ea498:     	ldr	x8, [x8, #0x30]
1007ea49c:     	mov	x22, x1
1007ea4a0:     	blr	x8
1007ea4a4:     	mov	x1, x22
1007ea4a8:     	ldr	q0, [sp, #0x50]
1007ea4ac:     	stur	q0, [x29, #-0x70]
1007ea4b0:     	ldr	x22, [sp, #0x60]
1007ea4b4:     	stur	x22, [x29, #-0x60]
1007ea4b8:     	cbnz	x22, 0x1007ea464 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xb54>
1007ea4bc:     	mov	x0, x21
1007ea4c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007ea4c4:     	ldur	x8, [x29, #-0x60]
1007ea4c8:     	cbz	x8, 0x1007ea4f4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xbe4>
1007ea4cc:     	ldr	x9, [x8]
1007ea4d0:     	subs	x9, x9, #0x1
1007ea4d4:     	str	x9, [x8]
1007ea4d8:     	b.ne	0x1007ea4f4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xbe4>
1007ea4dc:     	ldr	x9, [x8, #0x8]
1007ea4e0:     	ldr	x9, [x9, #0x30]
1007ea4e4:     	mov	x22, x0
1007ea4e8:     	mov	x0, x8
1007ea4ec:     	blr	x9
1007ea4f0:     	mov	x0, x22
1007ea4f4:     	stur	x0, [x29, #-0x60]
1007ea4f8:     	ldp	x8, x9, [x20, #0xd8]
1007ea4fc:     	ldp	x10, x11, [x20, #0xe8]
1007ea500:     	stp	x9, x11, [sp, #0x18]
1007ea504:     	stp	x10, x8, [sp, #0x8]
1007ea508:     	str	x23, [sp]
1007ea50c:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1007ea510:     	add	x1, x1, #0x40f
1007ea514:     	mov	x0, x21
1007ea518:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007ea51c:     	adrp	x20, 0x102603000 <_mod_consts+0x598>
1007ea520:     	ldr	x0, [x20, #0xc28]
1007ea524:     	cmp	x21, x0
1007ea528:     	b.ne	0x1007ea54c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xc3c>
1007ea52c:     	ldr	x8, [x0]
1007ea530:     	subs	x8, x8, #0x1
1007ea534:     	str	x8, [x0]
1007ea538:     	b.ne	0x1007ea548 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xc38>
1007ea53c:     	ldr	x8, [x0, #0x8]
1007ea540:     	ldr	x8, [x8, #0x30]
1007ea544:     	blr	x8
1007ea548:     	str	xzr, [x20, #0xc28]
1007ea54c:     	ldr	x8, [x19, #0x38]
1007ea550:     	ldr	x9, [x8, #0x8]
1007ea554:     	ldp	x20, x9, [x9, #0x28]
1007ea558:     	str	x9, [x8, #0x8]
1007ea55c:     	mov	w8, #-0x1               ; =-1
1007ea560:     	str	w8, [x20, #0x40]
1007ea564:     	ldr	x0, [x20, #0x10]
1007ea568:     	cbz	x0, 0x1007ea580 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xc70>
1007ea56c:     	str	xzr, [x20, #0x10]
1007ea570:     	ldr	x8, [x0]
1007ea574:     	subs	x8, x8, #0x1
1007ea578:     	str	x8, [x0]
1007ea57c:     	b.eq	0x1007ea694 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xd84>
1007ea580:     	ldr	x8, [x20]
1007ea584:     	subs	x8, x8, #0x1
1007ea588:     	str	x8, [x20]
1007ea58c:     	b.ne	0x1007ea5a0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xc90>
1007ea590:     	ldr	x8, [x20, #0x8]
1007ea594:     	ldr	x8, [x8, #0x30]
1007ea598:     	mov	x0, x20
1007ea59c:     	blr	x8
1007ea5a0:     	str	xzr, [x20, #0x88]
1007ea5a4:     	ldur	q0, [x29, #-0x70]
1007ea5a8:     	str	q0, [sp, #0x30]
1007ea5ac:     	ldur	x8, [x29, #-0x60]
1007ea5b0:     	str	x8, [sp, #0x40]
1007ea5b4:     	stp	xzr, xzr, [x29, #-0x70]
1007ea5b8:     	stur	xzr, [x29, #-0x60]
1007ea5bc:     	cbz	x23, 0x1007ea5e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xcd0>
1007ea5c0:     	ldr	x8, [x23]
1007ea5c4:     	subs	x8, x8, #0x1
1007ea5c8:     	str	x8, [x23]
1007ea5cc:     	b.ne	0x1007ea5e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xcd0>
1007ea5d0:     	ldr	x8, [x23, #0x8]
1007ea5d4:     	ldr	x8, [x8, #0x30]
1007ea5d8:     	mov	x0, x23
1007ea5dc:     	blr	x8
1007ea5e0:     	ldr	q0, [sp, #0x30]
1007ea5e4:     	stur	q0, [x29, #-0x70]
1007ea5e8:     	ldr	x8, [sp, #0x40]
1007ea5ec:     	stur	x8, [x29, #-0x60]
1007ea5f0:     	ldp	x0, x20, [x19, #0x60]
1007ea5f4:     	ldr	x23, [x19, #0x70]
1007ea5f8:     	ldur	q0, [x29, #-0x70]
1007ea5fc:     	str	q0, [x19, #0x60]
1007ea600:     	str	x8, [x19, #0x70]
1007ea604:     	cbz	x0, 0x1007ea624 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xd14>
1007ea608:     	ldr	x8, [x0]
1007ea60c:     	subs	x8, x8, #0x1
1007ea610:     	str	x8, [x0]
1007ea614:     	b.ne	0x1007ea624 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xd14>
1007ea618:     	ldr	x8, [x0, #0x8]
1007ea61c:     	ldr	x8, [x8, #0x30]
1007ea620:     	blr	x8
1007ea624:     	cbz	x20, 0x1007ea648 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xd38>
1007ea628:     	ldr	x8, [x20]
1007ea62c:     	subs	x8, x8, #0x1
1007ea630:     	str	x8, [x20]
1007ea634:     	b.ne	0x1007ea648 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xd38>
1007ea638:     	ldr	x8, [x20, #0x8]
1007ea63c:     	ldr	x8, [x8, #0x30]
1007ea640:     	mov	x0, x20
1007ea644:     	blr	x8
1007ea648:     	mov	x22, #0x0               ; =0
1007ea64c:     	cbz	x23, 0x1007ea670 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xd60>
1007ea650:     	ldr	x8, [x23]
1007ea654:     	subs	x8, x8, #0x1
1007ea658:     	str	x8, [x23]
1007ea65c:     	b.ne	0x1007ea670 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xd60>
1007ea660:     	ldr	x8, [x23, #0x8]
1007ea664:     	ldr	x8, [x8, #0x30]
1007ea668:     	mov	x0, x23
1007ea66c:     	blr	x8
1007ea670:     	mov	x0, x22
1007ea674:     	ldp	x29, x30, [sp, #0x140]
1007ea678:     	ldp	x20, x19, [sp, #0x130]
1007ea67c:     	ldp	x22, x21, [sp, #0x120]
1007ea680:     	ldp	x24, x23, [sp, #0x110]
1007ea684:     	ldp	x26, x25, [sp, #0x100]
1007ea688:     	ldp	x28, x27, [sp, #0xf0]
1007ea68c:     	add	sp, sp, #0x150
1007ea690:     	ret
1007ea694:     	ldr	x8, [x0, #0x8]
1007ea698:     	ldr	x8, [x8, #0x30]
1007ea69c:     	blr	x8
1007ea6a0:     	ldr	x8, [x20]
1007ea6a4:     	subs	x8, x8, #0x1
1007ea6a8:     	str	x8, [x20]
1007ea6ac:     	b.ne	0x1007ea5a0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xc90>
1007ea6b0:     	b	0x1007ea590 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xc80>
1007ea6b4:     	ldr	x8, [x0, #0x8]
1007ea6b8:     	ldr	x8, [x8, #0x30]
1007ea6bc:     	blr	x8
1007ea6c0:     	mov	w1, #0x3a               ; =58
1007ea6c4:     	b	0x1007ea0e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x7d8>
1007ea6c8:     	ldr	q0, [x19, #0x60]
1007ea6cc:     	stur	q0, [x29, #-0x70]
1007ea6d0:     	ldr	x8, [x19, #0x70]
1007ea6d4:     	stur	x8, [x29, #-0x60]
1007ea6d8:     	stp	xzr, xzr, [x19, #0x68]
1007ea6dc:     	stur	xzr, [x19, #0x60]
1007ea6e0:     	mov	w1, #0x3f               ; =63
1007ea6e4:     	b	0x1007ea704 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdf4>
1007ea6e8:     	ldr	q0, [x19, #0x60]
1007ea6ec:     	stur	q0, [x29, #-0x70]
1007ea6f0:     	ldr	x8, [x19, #0x70]
1007ea6f4:     	stur	x8, [x29, #-0x60]
1007ea6f8:     	stp	xzr, xzr, [x19, #0x68]
1007ea6fc:     	stur	xzr, [x19, #0x60]
1007ea700:     	mov	w1, #0x40               ; =64
1007ea704:     	mov	x23, x24
1007ea708:     	b	0x1007ea0e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x7d8>
1007ea70c:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007ea710:     	ldr	x2, [x8, #0xcc8]
1007ea714:     	sub	x1, x29, #0x70
1007ea718:     	mov	x0, x19
1007ea71c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007ea720:     	b	0x1007e9fd0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x6c0>
1007ea724:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007ea728:     	ldr	x2, [x8, #0xf08]
1007ea72c:     	sub	x1, x29, #0x70
1007ea730:     	mov	x0, x19
1007ea734:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007ea738:     	ldur	x8, [x29, #-0x70]
1007ea73c:     	cmp	x8, x22
1007ea740:     	b.eq	0x1007ea760 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xe50>
1007ea744:     	cbz	x8, 0x1007ea760 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xe50>
1007ea748:     	sub	x1, x29, #0x70
1007ea74c:     	sub	x8, x29, #0x70
1007ea750:     	orr	x2, x8, #0x8
1007ea754:     	add	x3, x8, #0x10
1007ea758:     	mov	x0, x19
1007ea75c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007ea760:     	ldur	x23, [x29, #-0x68]
1007ea764:     	ldr	x25, [x19, #0x140]
1007ea768:     	mov	w1, #0x3f               ; =63
1007ea76c:     	cmp	x25, x23
1007ea770:     	b.eq	0x1007ea704 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdf4>
1007ea774:     	cbz	x25, 0x1007ea704 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdf4>
1007ea778:     	cmp	x25, x22
1007ea77c:     	b.eq	0x1007ea704 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdf4>
1007ea780:     	mov	x0, x25
1007ea784:     	mov	x8, x0
1007ea788:     	ldr	x0, [x0, #0x30]
1007ea78c:     	cbz	x0, 0x1007ea7b8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xea8>
1007ea790:     	cmp	x0, x23
1007ea794:     	b.ne	0x1007ea784 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xe74>
1007ea798:     	str	xzr, [x8, #0x30]
1007ea79c:     	ldr	x8, [x0]
1007ea7a0:     	subs	x8, x8, #0x1
1007ea7a4:     	str	x8, [x0]
1007ea7a8:     	b.ne	0x1007ea7b8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xea8>
1007ea7ac:     	ldr	x8, [x0, #0x8]
1007ea7b0:     	ldr	x8, [x8, #0x30]
1007ea7b4:     	blr	x8
1007ea7b8:     	ldr	x8, [x25]
1007ea7bc:     	add	x8, x8, #0x1
1007ea7c0:     	str	x8, [x25]
1007ea7c4:     	ldr	x0, [x23, #0x30]
1007ea7c8:     	str	x25, [x23, #0x30]
1007ea7cc:     	cbz	x0, 0x1007ea7e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xed0>
1007ea7d0:     	ldr	x8, [x0]
1007ea7d4:     	subs	x8, x8, #0x1
1007ea7d8:     	str	x8, [x0]
1007ea7dc:     	b.eq	0x1007ea8b4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xfa4>
1007ea7e0:     	mov	w1, #0x3f               ; =63
1007ea7e4:     	b	0x1007ea704 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdf4>
1007ea7e8:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007ea7ec:     	ldr	x2, [x8, #0xf08]
1007ea7f0:     	sub	x1, x29, #0x70
1007ea7f4:     	mov	x0, x19
1007ea7f8:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007ea7fc:     	ldur	x8, [x29, #-0x70]
1007ea800:     	cmp	x8, x22
1007ea804:     	b.eq	0x1007ea824 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xf14>
1007ea808:     	cbz	x8, 0x1007ea824 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xf14>
1007ea80c:     	sub	x1, x29, #0x70
1007ea810:     	sub	x8, x29, #0x70
1007ea814:     	orr	x2, x8, #0x8
1007ea818:     	add	x3, x8, #0x10
1007ea81c:     	mov	x0, x19
1007ea820:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007ea824:     	ldur	x23, [x29, #-0x68]
1007ea828:     	ldr	x25, [x19, #0x140]
1007ea82c:     	mov	w1, #0x40               ; =64
1007ea830:     	cmp	x25, x23
1007ea834:     	b.eq	0x1007ea704 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdf4>
1007ea838:     	cbz	x25, 0x1007ea704 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdf4>
1007ea83c:     	cmp	x25, x22
1007ea840:     	b.eq	0x1007ea704 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdf4>
1007ea844:     	mov	x0, x25
1007ea848:     	mov	x8, x0
1007ea84c:     	ldr	x0, [x0, #0x30]
1007ea850:     	cbz	x0, 0x1007ea87c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xf6c>
1007ea854:     	cmp	x0, x23
1007ea858:     	b.ne	0x1007ea848 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xf38>
1007ea85c:     	str	xzr, [x8, #0x30]
1007ea860:     	ldr	x8, [x0]
1007ea864:     	subs	x8, x8, #0x1
1007ea868:     	str	x8, [x0]
1007ea86c:     	b.ne	0x1007ea87c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xf6c>
1007ea870:     	ldr	x8, [x0, #0x8]
1007ea874:     	ldr	x8, [x8, #0x30]
1007ea878:     	blr	x8
1007ea87c:     	ldr	x8, [x25]
1007ea880:     	add	x8, x8, #0x1
1007ea884:     	str	x8, [x25]
1007ea888:     	ldr	x0, [x23, #0x30]
1007ea88c:     	str	x25, [x23, #0x30]
1007ea890:     	cbz	x0, 0x1007ea700 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdf0>
1007ea894:     	ldr	x8, [x0]
1007ea898:     	subs	x8, x8, #0x1
1007ea89c:     	str	x8, [x0]
1007ea8a0:     	b.ne	0x1007ea700 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdf0>
1007ea8a4:     	ldr	x8, [x0, #0x8]
1007ea8a8:     	ldr	x8, [x8, #0x30]
1007ea8ac:     	blr	x8
1007ea8b0:     	b	0x1007ea700 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdf0>
1007ea8b4:     	ldr	x8, [x0, #0x8]
1007ea8b8:     	ldr	x8, [x8, #0x30]
1007ea8bc:     	blr	x8
1007ea8c0:     	mov	w1, #0x3f               ; =63
1007ea8c4:     	b	0x1007ea704 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xdf4>
1007ea8c8:     	mov	w1, #0x39               ; =57
1007ea8cc:     	ldur	x8, [x29, #-0x60]
1007ea8d0:     	cbnz	x8, 0x1007ea1ec <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x8dc>
1007ea8d4:     	b	0x1007ea41c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xb0c>
1007ea8d8:     	mov	w1, #0x3b               ; =59
1007ea8dc:     	ldur	x8, [x29, #-0x60]
1007ea8e0:     	cbnz	x8, 0x1007ea31c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0xa0c>
1007ea8e4:     	b	0x1007e9fd4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__4_write_pipe+0x6c4>

00000001007ea8e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive>:
1007ea8e8:     	sub	sp, sp, #0x120
1007ea8ec:     	stp	x28, x27, [sp, #0xc0]
1007ea8f0:     	stp	x26, x25, [sp, #0xd0]
1007ea8f4:     	stp	x24, x23, [sp, #0xe0]
1007ea8f8:     	stp	x22, x21, [sp, #0xf0]
1007ea8fc:     	stp	x20, x19, [sp, #0x100]
1007ea900:     	stp	x29, x30, [sp, #0x110]
1007ea904:     	add	x29, sp, #0x110
1007ea908:     	mov	x20, x1
1007ea90c:     	mov	x19, x0
1007ea910:     	stp	xzr, xzr, [x29, #-0x70]
1007ea914:     	stur	xzr, [x29, #-0x60]
1007ea918:     	adrp	x27, 0x102603000 <_mod_consts+0x598>
1007ea91c:     	ldr	x21, [x27, #0xc30]
1007ea920:     	cbz	x21, 0x1007ea960 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x78>
1007ea924:     	ldr	x8, [x21]
1007ea928:     	cmp	x8, #0x2
1007ea92c:     	b.lt	0x1007ea93c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x54>
1007ea930:     	sub	x8, x8, #0x1
1007ea934:     	str	x8, [x21]
1007ea938:     	b	0x1007ea960 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x78>
1007ea93c:     	ldr	x9, [x21, #0x10]
1007ea940:     	cbz	x9, 0x1007ea988 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xa0>
1007ea944:     	subs	x8, x8, #0x1
1007ea948:     	str	x8, [x21]
1007ea94c:     	b.ne	0x1007ea960 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x78>
1007ea950:     	ldr	x8, [x21, #0x8]
1007ea954:     	ldr	x8, [x8, #0x30]
1007ea958:     	mov	x0, x21
1007ea95c:     	blr	x8
1007ea960:     	adrp	x22, 0x102603000 <_mod_consts+0x598>
1007ea964:     	add	x22, x22, #0xbc0
1007ea968:     	ldr	x1, [x22]
1007ea96c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1007ea970:     	ldr	x2, [x8, #0xaa0]
1007ea974:     	mov	x0, x19
1007ea978:     	mov	w3, #0x40               ; =64
1007ea97c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1007ea980:     	mov	x21, x0
1007ea984:     	str	x0, [x22, #0x70]
1007ea988:     	ldr	x9, [x19, #0x38]
1007ea98c:     	add	x10, x21, #0x58
1007ea990:     	ldr	x8, [x9, #0x8]
1007ea994:     	str	x8, [x21, #0x88]
1007ea998:     	str	x10, [x9, #0x8]
1007ea99c:     	cbz	x8, 0x1007ea9e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x100>
1007ea9a0:     	ldrb	w9, [x8, #0x45]
1007ea9a4:     	cmp	w9, #0x1
1007ea9a8:     	b.eq	0x1007ea9c8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xe0>
1007ea9ac:     	ldr	x9, [x8, #0x38]
1007ea9b0:     	ldr	x10, [x8, #0x20]
1007ea9b4:     	ldrsw	x11, [x10, #0xa8]
1007ea9b8:     	add	x10, x10, x11, lsl #1
1007ea9bc:     	add	x10, x10, #0xb8
1007ea9c0:     	cmp	x9, x10
1007ea9c4:     	b.lo	0x1007ea9e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x100>
1007ea9c8:     	ldr	x9, [x21, #0x80]
1007ea9cc:     	cbz	x9, 0x1007ea9e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x100>
1007ea9d0:     	ldr	x8, [x8, #0x28]
1007ea9d4:     	str	x8, [x9, #0x10]
1007ea9d8:     	cbz	x8, 0x1007ea9e8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x100>
1007ea9dc:     	ldr	x9, [x8]
1007ea9e0:     	add	x9, x9, #0x1
1007ea9e4:     	str	x9, [x8]
1007ea9e8:     	str	wzr, [x21, #0x40]
1007ea9ec:     	ldr	x8, [x21]
1007ea9f0:     	add	x8, x8, #0x1
1007ea9f4:     	str	x8, [x21]
1007ea9f8:     	ldr	x8, [x20, #0xd8]
1007ea9fc:     	ldr	x8, [x8, #0x10]
1007eaa00:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007eaa04:     	ldr	x26, [x26, #0x388]
1007eaa08:     	cbz	x8, 0x1007eaaac <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1c4>
1007eaa0c:     	cmp	x8, x26
1007eaa10:     	b.eq	0x1007eab8c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x2a4>
1007eaa14:     	bl	0x1007e6184 <_module_var_accessor_backend$services$cli_provider_text_stream$time>
1007eaa18:     	cbz	x0, 0x1007eb758 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xe70>
1007eaa1c:     	mov	x1, x0
1007eaa20:     	mov	w8, #0x45               ; =69
1007eaa24:     	str	w8, [x21, #0x28]
1007eaa28:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eaa2c:     	ldr	x2, [x8, #0xd00]
1007eaa30:     	mov	x0, x19
1007eaa34:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007eaa38:     	cbz	x0, 0x1007eaa84 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x19c>
1007eaa3c:     	ldr	x8, [x20, #0xd8]
1007eaa40:     	ldr	x1, [x8, #0x10]
1007eaa44:     	cbz	x1, 0x1007eace4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x3fc>
1007eaa48:     	mov	x23, x0
1007eaa4c:     	bl	0x102585120 <_RICH_COMPARE_GE_NBOOL_OBJECT_OBJECT>
1007eaa50:     	mov	x22, x0
1007eaa54:     	ldr	x8, [x23]
1007eaa58:     	subs	x8, x8, #0x1
1007eaa5c:     	str	x8, [x23]
1007eaa60:     	b.ne	0x1007eaa74 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x18c>
1007eaa64:     	ldr	x8, [x23, #0x8]
1007eaa68:     	ldr	x8, [x8, #0x30]
1007eaa6c:     	mov	x0, x23
1007eaa70:     	blr	x8
1007eaa74:     	cmp	w22, #0x1
1007eaa78:     	b.eq	0x1007eada8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x4c0>
1007eaa7c:     	cmn	w22, #0x1
1007eaa80:     	b.ne	0x1007eab8c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x2a4>
1007eaa84:     	mov	x22, #0x0               ; =0
1007eaa88:     	mov	x23, #0x0               ; =0
1007eaa8c:     	ldr	q0, [x19, #0x60]
1007eaa90:     	stur	q0, [x29, #-0x70]
1007eaa94:     	ldr	x8, [x19, #0x70]
1007eaa98:     	stur	x8, [x29, #-0x60]
1007eaa9c:     	stp	xzr, xzr, [x19, #0x68]
1007eaaa0:     	str	xzr, [x19, #0x60]
1007eaaa4:     	mov	w1, #0x45               ; =69
1007eaaa8:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eaaac:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eaab0:     	ldr	x2, [x8, #0xfb0]
1007eaab4:     	sub	x1, x29, #0x70
1007eaab8:     	mov	x0, x19
1007eaabc:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007eaac0:     	ldur	x8, [x29, #-0x70]
1007eaac4:     	cmp	x8, x26
1007eaac8:     	b.eq	0x1007eaae8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x200>
1007eaacc:     	cbz	x8, 0x1007eaae8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x200>
1007eaad0:     	sub	x8, x29, #0x70
1007eaad4:     	sub	x1, x29, #0x70
1007eaad8:     	orr	x2, x8, #0x8
1007eaadc:     	add	x3, x8, #0x10
1007eaae0:     	mov	x0, x19
1007eaae4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007eaae8:     	mov	x22, #0x0               ; =0
1007eaaec:     	ldur	x24, [x29, #-0x68]
1007eaaf0:     	ldr	x25, [x19, #0x140]
1007eaaf4:     	mov	w1, #0x45               ; =69
1007eaaf8:     	mov	x23, #0x0               ; =0
1007eaafc:     	cmp	x25, x24
1007eab00:     	b.eq	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eab04:     	cbz	x25, 0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eab08:     	cmp	x25, x26
1007eab0c:     	b.eq	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eab10:     	mov	x0, x25
1007eab14:     	mov	x8, x0
1007eab18:     	ldr	x0, [x0, #0x30]
1007eab1c:     	cbz	x0, 0x1007eab48 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x260>
1007eab20:     	cmp	x0, x24
1007eab24:     	b.ne	0x1007eab14 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x22c>
1007eab28:     	str	xzr, [x8, #0x30]
1007eab2c:     	ldr	x8, [x0]
1007eab30:     	subs	x8, x8, #0x1
1007eab34:     	str	x8, [x0]
1007eab38:     	b.ne	0x1007eab48 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x260>
1007eab3c:     	ldr	x8, [x0, #0x8]
1007eab40:     	ldr	x8, [x8, #0x30]
1007eab44:     	blr	x8
1007eab48:     	ldr	x8, [x25]
1007eab4c:     	add	x8, x8, #0x1
1007eab50:     	str	x8, [x25]
1007eab54:     	ldr	x0, [x24, #0x30]
1007eab58:     	str	x25, [x24, #0x30]
1007eab5c:     	cbz	x0, 0x1007eab7c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x294>
1007eab60:     	ldr	x8, [x0]
1007eab64:     	subs	x8, x8, #0x1
1007eab68:     	str	x8, [x0]
1007eab6c:     	b.ne	0x1007eab7c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x294>
1007eab70:     	ldr	x8, [x0, #0x8]
1007eab74:     	ldr	x8, [x8, #0x30]
1007eab78:     	blr	x8
1007eab7c:     	mov	x22, #0x0               ; =0
1007eab80:     	mov	x23, #0x0               ; =0
1007eab84:     	mov	w1, #0x45               ; =69
1007eab88:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eab8c:     	ldr	x8, [x20, #0xe8]
1007eab90:     	ldr	x1, [x8, #0x10]
1007eab94:     	cbz	x1, 0x1007eac04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x31c>
1007eab98:     	mov	w8, #0x47               ; =71
1007eab9c:     	str	w8, [x21, #0x28]
1007eaba0:     	adrp	x22, 0x102603000 <_mod_consts+0x598>
1007eaba4:     	ldr	x2, [x22, #0xf18]
1007eaba8:     	mov	x0, x19
1007eabac:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007eabb0:     	cbz	x0, 0x1007ead80 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x498>
1007eabb4:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007eabb8:     	ldr	x25, [x25, #0x3a0]
1007eabbc:     	cmp	x0, x25
1007eabc0:     	b.eq	0x1007eae30 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x548>
1007eabc4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007eabc8:     	ldr	x8, [x8, #0x380]
1007eabcc:     	mov	w23, #0x1               ; =1
1007eabd0:     	cmp	x0, x8
1007eabd4:     	b.eq	0x1007eae34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x54c>
1007eabd8:     	cmp	x0, x26
1007eabdc:     	b.eq	0x1007eae34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x54c>
1007eabe0:     	ldr	x8, [x0, #0x8]
1007eabe4:     	ldr	x9, [x8, #0x60]
1007eabe8:     	cbz	x9, 0x1007eade4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x4fc>
1007eabec:     	ldr	x9, [x9, #0x48]
1007eabf0:     	cbz	x9, 0x1007eade4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x4fc>
1007eabf4:     	mov	x24, x0
1007eabf8:     	blr	x9
1007eabfc:     	sxtw	x8, w0
1007eac00:     	b	0x1007eae1c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x534>
1007eac04:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eac08:     	ldr	x2, [x8, #0xf68]
1007eac0c:     	sub	x1, x29, #0x70
1007eac10:     	mov	x0, x19
1007eac14:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007eac18:     	ldur	x8, [x29, #-0x70]
1007eac1c:     	cmp	x8, x26
1007eac20:     	b.eq	0x1007eac40 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x358>
1007eac24:     	cbz	x8, 0x1007eac40 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x358>
1007eac28:     	sub	x8, x29, #0x70
1007eac2c:     	sub	x1, x29, #0x70
1007eac30:     	orr	x2, x8, #0x8
1007eac34:     	add	x3, x8, #0x10
1007eac38:     	mov	x0, x19
1007eac3c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007eac40:     	mov	x22, #0x0               ; =0
1007eac44:     	ldur	x24, [x29, #-0x68]
1007eac48:     	ldr	x25, [x19, #0x140]
1007eac4c:     	mov	w1, #0x47               ; =71
1007eac50:     	mov	x23, #0x0               ; =0
1007eac54:     	cmp	x25, x24
1007eac58:     	b.eq	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eac5c:     	cbz	x25, 0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eac60:     	cmp	x25, x26
1007eac64:     	b.eq	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eac68:     	mov	x0, x25
1007eac6c:     	mov	x8, x0
1007eac70:     	ldr	x0, [x0, #0x30]
1007eac74:     	cbz	x0, 0x1007eaca0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x3b8>
1007eac78:     	cmp	x0, x24
1007eac7c:     	b.ne	0x1007eac6c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x384>
1007eac80:     	str	xzr, [x8, #0x30]
1007eac84:     	ldr	x8, [x0]
1007eac88:     	subs	x8, x8, #0x1
1007eac8c:     	str	x8, [x0]
1007eac90:     	b.ne	0x1007eaca0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x3b8>
1007eac94:     	ldr	x8, [x0, #0x8]
1007eac98:     	ldr	x8, [x8, #0x30]
1007eac9c:     	blr	x8
1007eaca0:     	ldr	x8, [x25]
1007eaca4:     	add	x8, x8, #0x1
1007eaca8:     	str	x8, [x25]
1007eacac:     	ldr	x0, [x24, #0x30]
1007eacb0:     	str	x25, [x24, #0x30]
1007eacb4:     	cbz	x0, 0x1007eacd4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x3ec>
1007eacb8:     	ldr	x8, [x0]
1007eacbc:     	subs	x8, x8, #0x1
1007eacc0:     	str	x8, [x0]
1007eacc4:     	b.ne	0x1007eacd4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x3ec>
1007eacc8:     	ldr	x8, [x0, #0x8]
1007eaccc:     	ldr	x8, [x8, #0x30]
1007eacd0:     	blr	x8
1007eacd4:     	mov	x22, #0x0               ; =0
1007eacd8:     	mov	x23, #0x0               ; =0
1007eacdc:     	mov	w1, #0x47               ; =71
1007eace0:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eace4:     	ldr	x8, [x0]
1007eace8:     	subs	x8, x8, #0x1
1007eacec:     	str	x8, [x0]
1007eacf0:     	b.ne	0x1007ead00 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x418>
1007eacf4:     	ldr	x8, [x0, #0x8]
1007eacf8:     	ldr	x8, [x8, #0x30]
1007eacfc:     	blr	x8
1007ead00:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007ead04:     	ldr	x2, [x8, #0xfb0]
1007ead08:     	sub	x1, x29, #0x70
1007ead0c:     	mov	x0, x19
1007ead10:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007ead14:     	ldur	x8, [x29, #-0x70]
1007ead18:     	cmp	x8, x26
1007ead1c:     	b.eq	0x1007ead3c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x454>
1007ead20:     	cbz	x8, 0x1007ead3c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x454>
1007ead24:     	sub	x8, x29, #0x70
1007ead28:     	sub	x1, x29, #0x70
1007ead2c:     	orr	x2, x8, #0x8
1007ead30:     	add	x3, x8, #0x10
1007ead34:     	mov	x0, x19
1007ead38:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007ead3c:     	mov	x22, #0x0               ; =0
1007ead40:     	ldur	x24, [x29, #-0x68]
1007ead44:     	ldr	x25, [x19, #0x140]
1007ead48:     	mov	w1, #0x45               ; =69
1007ead4c:     	mov	x23, #0x0               ; =0
1007ead50:     	cmp	x25, x24
1007ead54:     	b.eq	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007ead58:     	cbz	x25, 0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007ead5c:     	cmp	x25, x26
1007ead60:     	b.eq	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007ead64:     	mov	x0, x25
1007ead68:     	mov	x8, x0
1007ead6c:     	ldr	x0, [x0, #0x30]
1007ead70:     	cbz	x0, 0x1007eab48 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x260>
1007ead74:     	cmp	x0, x24
1007ead78:     	b.ne	0x1007ead68 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x480>
1007ead7c:     	b	0x1007eab28 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x240>
1007ead80:     	mov	x22, #0x0               ; =0
1007ead84:     	mov	x23, #0x0               ; =0
1007ead88:     	ldr	q0, [x19, #0x60]
1007ead8c:     	stur	q0, [x29, #-0x70]
1007ead90:     	ldr	x8, [x19, #0x70]
1007ead94:     	stur	x8, [x29, #-0x60]
1007ead98:     	stp	xzr, xzr, [x19, #0x68]
1007ead9c:     	str	xzr, [x19, #0x60]
1007eada0:     	mov	w1, #0x47               ; =71
1007eada4:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eada8:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eadac:     	ldr	x2, [x8, #0xfb8]
1007eadb0:     	mov	w8, #0x46               ; =70
1007eadb4:     	str	w8, [x21, #0x28]
1007eadb8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007eadbc:     	ldr	x8, [x8, #0x1b8]
1007eadc0:     	ldr	x1, [x8]
1007eadc4:     	mov	x0, x19
1007eadc8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007eadcc:     	stur	x0, [x29, #-0x70]
1007eadd0:     	sub	x1, x29, #0x70
1007eadd4:     	mov	x0, x19
1007eadd8:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007eaddc:     	mov	w1, #0x46               ; =70
1007eade0:     	b	0x1007eaefc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x614>
1007eade4:     	ldr	x9, [x8, #0x70]
1007eade8:     	cbz	x9, 0x1007eae00 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x518>
1007eadec:     	ldr	x9, [x9]
1007eadf0:     	cbz	x9, 0x1007eae00 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x518>
1007eadf4:     	mov	x24, x0
1007eadf8:     	blr	x9
1007eadfc:     	b	0x1007eae18 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x530>
1007eae00:     	ldr	x8, [x8, #0x68]
1007eae04:     	cbz	x8, 0x1007eae30 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x548>
1007eae08:     	ldr	x8, [x8]
1007eae0c:     	cbz	x8, 0x1007eae30 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x548>
1007eae10:     	mov	x24, x0
1007eae14:     	blr	x8
1007eae18:     	mov	x8, x0
1007eae1c:     	cmp	x8, #0x0
1007eae20:     	b.le	0x1007eb274 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x98c>
1007eae24:     	mov	w23, #0x0               ; =0
1007eae28:     	mov	x0, x24
1007eae2c:     	b	0x1007eae34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x54c>
1007eae30:     	mov	w23, #0x0               ; =0
1007eae34:     	ldr	x8, [x0]
1007eae38:     	subs	x8, x8, #0x1
1007eae3c:     	str	x8, [x0]
1007eae40:     	b.eq	0x1007eaeb4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x5cc>
1007eae44:     	tbz	w23, #0x0, 0x1007eaec4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x5dc>
1007eae48:     	ldr	x8, [x20, #0x100]
1007eae4c:     	ldr	x1, [x8, #0x10]
1007eae50:     	cbz	x1, 0x1007eb16c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x884>
1007eae54:     	mov	w8, #0x49               ; =73
1007eae58:     	str	w8, [x21, #0x28]
1007eae5c:     	ldr	x2, [x22, #0xf18]
1007eae60:     	mov	x0, x19
1007eae64:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1007eae68:     	cbz	x0, 0x1007eb24c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x964>
1007eae6c:     	cmp	x0, x25
1007eae70:     	b.eq	0x1007eb2f4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xa0c>
1007eae74:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007eae78:     	ldr	x8, [x8, #0x380]
1007eae7c:     	mov	w22, #0x1               ; =1
1007eae80:     	cmp	x0, x8
1007eae84:     	b.eq	0x1007eb2f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xa10>
1007eae88:     	cmp	x0, x26
1007eae8c:     	b.eq	0x1007eb2f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xa10>
1007eae90:     	ldr	x8, [x0, #0x8]
1007eae94:     	ldr	x9, [x8, #0x60]
1007eae98:     	cbz	x9, 0x1007eb2a8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x9c0>
1007eae9c:     	ldr	x9, [x9, #0x48]
1007eaea0:     	cbz	x9, 0x1007eb2a8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x9c0>
1007eaea4:     	mov	x23, x0
1007eaea8:     	blr	x9
1007eaeac:     	sxtw	x8, w0
1007eaeb0:     	b	0x1007eb2e0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x9f8>
1007eaeb4:     	ldr	x8, [x0, #0x8]
1007eaeb8:     	ldr	x8, [x8, #0x30]
1007eaebc:     	blr	x8
1007eaec0:     	tbnz	w23, #0x0, 0x1007eae48 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x560>
1007eaec4:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eaec8:     	ldr	x2, [x8, #0xfc0]
1007eaecc:     	mov	w8, #0x48               ; =72
1007eaed0:     	str	w8, [x21, #0x28]
1007eaed4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007eaed8:     	ldr	x8, [x8, #0x188]
1007eaedc:     	ldr	x1, [x8]
1007eaee0:     	mov	x0, x19
1007eaee4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007eaee8:     	stur	x0, [x29, #-0x70]
1007eaeec:     	sub	x1, x29, #0x70
1007eaef0:     	mov	x0, x19
1007eaef4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007eaef8:     	mov	w1, #0x48               ; =72
1007eaefc:     	mov	x22, #0x0               ; =0
1007eaf00:     	mov	x23, #0x0               ; =0
1007eaf04:     	ldur	x24, [x29, #-0x60]
1007eaf08:     	cbz	x24, 0x1007eaf3c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x654>
1007eaf0c:     	ldr	x8, [x24, #0x18]
1007eaf10:     	cmp	x8, x21
1007eaf14:     	b.eq	0x1007eaf78 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x690>
1007eaf18:     	mov	x0, x21
1007eaf1c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007eaf20:     	str	x24, [x0, #0x10]
1007eaf24:     	ldr	x8, [x24]
1007eaf28:     	add	x8, x8, #0x1
1007eaf2c:     	str	x8, [x24]
1007eaf30:     	ldur	x8, [x29, #-0x60]
1007eaf34:     	cbnz	x8, 0x1007eaf4c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x664>
1007eaf38:     	b	0x1007eaf74 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x68c>
1007eaf3c:     	mov	x0, x21
1007eaf40:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007eaf44:     	ldur	x8, [x29, #-0x60]
1007eaf48:     	cbz	x8, 0x1007eaf74 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x68c>
1007eaf4c:     	ldr	x9, [x8]
1007eaf50:     	subs	x9, x9, #0x1
1007eaf54:     	str	x9, [x8]
1007eaf58:     	b.ne	0x1007eaf74 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x68c>
1007eaf5c:     	ldr	x9, [x8, #0x8]
1007eaf60:     	ldr	x9, [x9, #0x30]
1007eaf64:     	mov	x24, x0
1007eaf68:     	mov	x0, x8
1007eaf6c:     	blr	x9
1007eaf70:     	mov	x0, x24
1007eaf74:     	stur	x0, [x29, #-0x60]
1007eaf78:     	ldp	x8, x9, [x20, #0xd8]
1007eaf7c:     	ldp	x11, x10, [x20, #0xf8]
1007eaf80:     	ldp	x12, x13, [x20, #0xe8]
1007eaf84:     	stp	x11, x13, [sp, #0x30]
1007eaf88:     	stp	x10, x9, [sp, #0x20]
1007eaf8c:     	stp	x8, x12, [sp, #0x10]
1007eaf90:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1007eaf94:     	add	x1, x1, #0x415
1007eaf98:     	stp	x23, x22, [sp]
1007eaf9c:     	mov	x0, x21
1007eafa0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1007eafa4:     	ldr	x0, [x27, #0xc30]
1007eafa8:     	cmp	x21, x0
1007eafac:     	b.ne	0x1007eafd0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x6e8>
1007eafb0:     	ldr	x8, [x0]
1007eafb4:     	subs	x8, x8, #0x1
1007eafb8:     	str	x8, [x0]
1007eafbc:     	b.ne	0x1007eafcc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x6e4>
1007eafc0:     	ldr	x8, [x0, #0x8]
1007eafc4:     	ldr	x8, [x8, #0x30]
1007eafc8:     	blr	x8
1007eafcc:     	str	xzr, [x27, #0xc30]
1007eafd0:     	ldr	x8, [x19, #0x38]
1007eafd4:     	ldr	x9, [x8, #0x8]
1007eafd8:     	ldp	x20, x9, [x9, #0x28]
1007eafdc:     	str	x9, [x8, #0x8]
1007eafe0:     	mov	w8, #-0x1               ; =-1
1007eafe4:     	str	w8, [x20, #0x40]
1007eafe8:     	ldr	x0, [x20, #0x10]
1007eafec:     	cbz	x0, 0x1007eb004 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x71c>
1007eaff0:     	str	xzr, [x20, #0x10]
1007eaff4:     	ldr	x8, [x0]
1007eaff8:     	subs	x8, x8, #0x1
1007eaffc:     	str	x8, [x0]
1007eb000:     	b.eq	0x1007eb0fc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x814>
1007eb004:     	ldr	x8, [x20]
1007eb008:     	subs	x8, x8, #0x1
1007eb00c:     	str	x8, [x20]
1007eb010:     	b.ne	0x1007eb024 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x73c>
1007eb014:     	ldr	x8, [x20, #0x8]
1007eb018:     	ldr	x8, [x8, #0x30]
1007eb01c:     	mov	x0, x20
1007eb020:     	blr	x8
1007eb024:     	str	xzr, [x20, #0x88]
1007eb028:     	ldur	q0, [x29, #-0x70]
1007eb02c:     	str	q0, [sp, #0x40]
1007eb030:     	ldur	x8, [x29, #-0x60]
1007eb034:     	str	x8, [sp, #0x50]
1007eb038:     	stp	xzr, xzr, [x29, #-0x70]
1007eb03c:     	stur	xzr, [x29, #-0x60]
1007eb040:     	cbz	x23, 0x1007eb064 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x77c>
1007eb044:     	ldr	x8, [x23]
1007eb048:     	subs	x8, x8, #0x1
1007eb04c:     	str	x8, [x23]
1007eb050:     	b.ne	0x1007eb064 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x77c>
1007eb054:     	ldr	x8, [x23, #0x8]
1007eb058:     	ldr	x8, [x8, #0x30]
1007eb05c:     	mov	x0, x23
1007eb060:     	blr	x8
1007eb064:     	cbz	x22, 0x1007eb088 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x7a0>
1007eb068:     	ldr	x8, [x22]
1007eb06c:     	subs	x8, x8, #0x1
1007eb070:     	str	x8, [x22]
1007eb074:     	b.ne	0x1007eb088 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x7a0>
1007eb078:     	ldr	x8, [x22, #0x8]
1007eb07c:     	ldr	x8, [x8, #0x30]
1007eb080:     	mov	x0, x22
1007eb084:     	blr	x8
1007eb088:     	ldr	q0, [sp, #0x40]
1007eb08c:     	stur	q0, [x29, #-0x70]
1007eb090:     	ldr	x8, [sp, #0x50]
1007eb094:     	stur	x8, [x29, #-0x60]
1007eb098:     	ldp	x0, x21, [x19, #0x60]
1007eb09c:     	ldr	x20, [x19, #0x70]
1007eb0a0:     	ldur	q0, [x29, #-0x70]
1007eb0a4:     	str	q0, [x19, #0x60]
1007eb0a8:     	str	x8, [x19, #0x70]
1007eb0ac:     	cbz	x0, 0x1007eb0c0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x7d8>
1007eb0b0:     	ldr	x8, [x0]
1007eb0b4:     	subs	x8, x8, #0x1
1007eb0b8:     	str	x8, [x0]
1007eb0bc:     	b.eq	0x1007eb11c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x834>
1007eb0c0:     	cbz	x21, 0x1007eb0d4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x7ec>
1007eb0c4:     	ldr	x8, [x21]
1007eb0c8:     	subs	x8, x8, #0x1
1007eb0cc:     	str	x8, [x21]
1007eb0d0:     	b.eq	0x1007eb130 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x848>
1007eb0d4:     	cbz	x20, 0x1007eb144 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x85c>
1007eb0d8:     	ldr	x8, [x20]
1007eb0dc:     	subs	x8, x8, #0x1
1007eb0e0:     	str	x8, [x20]
1007eb0e4:     	b.ne	0x1007eb144 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x85c>
1007eb0e8:     	ldr	x8, [x20, #0x8]
1007eb0ec:     	ldr	x8, [x8, #0x30]
1007eb0f0:     	mov	x0, x20
1007eb0f4:     	blr	x8
1007eb0f8:     	b	0x1007eb144 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x85c>
1007eb0fc:     	ldr	x8, [x0, #0x8]
1007eb100:     	ldr	x8, [x8, #0x30]
1007eb104:     	blr	x8
1007eb108:     	ldr	x8, [x20]
1007eb10c:     	subs	x8, x8, #0x1
1007eb110:     	str	x8, [x20]
1007eb114:     	b.ne	0x1007eb024 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x73c>
1007eb118:     	b	0x1007eb014 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x72c>
1007eb11c:     	ldr	x8, [x0, #0x8]
1007eb120:     	ldr	x8, [x8, #0x30]
1007eb124:     	blr	x8
1007eb128:     	cbnz	x21, 0x1007eb0c4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x7dc>
1007eb12c:     	b	0x1007eb0d4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x7ec>
1007eb130:     	ldr	x8, [x21, #0x8]
1007eb134:     	ldr	x8, [x8, #0x30]
1007eb138:     	mov	x0, x21
1007eb13c:     	blr	x8
1007eb140:     	cbnz	x20, 0x1007eb0d8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x7f0>
1007eb144:     	mov	x22, #0x0               ; =0
1007eb148:     	mov	x0, x22
1007eb14c:     	ldp	x29, x30, [sp, #0x110]
1007eb150:     	ldp	x20, x19, [sp, #0x100]
1007eb154:     	ldp	x22, x21, [sp, #0xf0]
1007eb158:     	ldp	x24, x23, [sp, #0xe0]
1007eb15c:     	ldp	x26, x25, [sp, #0xd0]
1007eb160:     	ldp	x28, x27, [sp, #0xc0]
1007eb164:     	add	sp, sp, #0x120
1007eb168:     	ret
1007eb16c:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eb170:     	ldr	x2, [x8, #0xfa8]
1007eb174:     	sub	x1, x29, #0x70
1007eb178:     	mov	x0, x19
1007eb17c:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007eb180:     	ldur	x8, [x29, #-0x70]
1007eb184:     	cmp	x8, x26
1007eb188:     	b.eq	0x1007eb1a8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x8c0>
1007eb18c:     	cbz	x8, 0x1007eb1a8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x8c0>
1007eb190:     	sub	x8, x29, #0x70
1007eb194:     	sub	x1, x29, #0x70
1007eb198:     	orr	x2, x8, #0x8
1007eb19c:     	add	x3, x8, #0x10
1007eb1a0:     	mov	x0, x19
1007eb1a4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007eb1a8:     	mov	x22, #0x0               ; =0
1007eb1ac:     	ldur	x24, [x29, #-0x68]
1007eb1b0:     	ldr	x25, [x19, #0x140]
1007eb1b4:     	mov	w1, #0x49               ; =73
1007eb1b8:     	mov	x23, #0x0               ; =0
1007eb1bc:     	cmp	x25, x24
1007eb1c0:     	b.eq	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eb1c4:     	cbz	x25, 0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eb1c8:     	cmp	x25, x26
1007eb1cc:     	b.eq	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eb1d0:     	mov	x0, x25
1007eb1d4:     	mov	x8, x0
1007eb1d8:     	ldr	x0, [x0, #0x30]
1007eb1dc:     	cbz	x0, 0x1007eb208 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x920>
1007eb1e0:     	cmp	x0, x24
1007eb1e4:     	b.ne	0x1007eb1d4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x8ec>
1007eb1e8:     	str	xzr, [x8, #0x30]
1007eb1ec:     	ldr	x8, [x0]
1007eb1f0:     	subs	x8, x8, #0x1
1007eb1f4:     	str	x8, [x0]
1007eb1f8:     	b.ne	0x1007eb208 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x920>
1007eb1fc:     	ldr	x8, [x0, #0x8]
1007eb200:     	ldr	x8, [x8, #0x30]
1007eb204:     	blr	x8
1007eb208:     	ldr	x8, [x25]
1007eb20c:     	add	x8, x8, #0x1
1007eb210:     	str	x8, [x25]
1007eb214:     	ldr	x0, [x24, #0x30]
1007eb218:     	str	x25, [x24, #0x30]
1007eb21c:     	cbz	x0, 0x1007eb23c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x954>
1007eb220:     	ldr	x8, [x0]
1007eb224:     	subs	x8, x8, #0x1
1007eb228:     	str	x8, [x0]
1007eb22c:     	b.ne	0x1007eb23c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x954>
1007eb230:     	ldr	x8, [x0, #0x8]
1007eb234:     	ldr	x8, [x8, #0x30]
1007eb238:     	blr	x8
1007eb23c:     	mov	x22, #0x0               ; =0
1007eb240:     	mov	x23, #0x0               ; =0
1007eb244:     	mov	w1, #0x49               ; =73
1007eb248:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eb24c:     	mov	x22, #0x0               ; =0
1007eb250:     	mov	x23, #0x0               ; =0
1007eb254:     	ldr	q0, [x19, #0x60]
1007eb258:     	stur	q0, [x29, #-0x70]
1007eb25c:     	ldr	x8, [x19, #0x70]
1007eb260:     	stur	x8, [x29, #-0x60]
1007eb264:     	stp	xzr, xzr, [x19, #0x68]
1007eb268:     	str	xzr, [x19, #0x60]
1007eb26c:     	mov	w1, #0x49               ; =73
1007eb270:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eb274:     	mov	x0, x24
1007eb278:     	cbz	x8, 0x1007eae34 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x54c>
1007eb27c:     	ldr	q0, [x19, #0x60]
1007eb280:     	stur	q0, [x29, #-0x70]
1007eb284:     	ldr	x8, [x19, #0x70]
1007eb288:     	stur	x8, [x29, #-0x60]
1007eb28c:     	stp	xzr, xzr, [x19, #0x68]
1007eb290:     	str	xzr, [x19, #0x60]
1007eb294:     	ldr	x8, [x0]
1007eb298:     	subs	x8, x8, #0x1
1007eb29c:     	str	x8, [x0]
1007eb2a0:     	b.ne	0x1007eacd4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x3ec>
1007eb2a4:     	b	0x1007eacc8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x3e0>
1007eb2a8:     	ldr	x9, [x8, #0x70]
1007eb2ac:     	cbz	x9, 0x1007eb2c4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x9dc>
1007eb2b0:     	ldr	x9, [x9]
1007eb2b4:     	cbz	x9, 0x1007eb2c4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x9dc>
1007eb2b8:     	mov	x23, x0
1007eb2bc:     	blr	x9
1007eb2c0:     	b	0x1007eb2dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x9f4>
1007eb2c4:     	ldr	x8, [x8, #0x68]
1007eb2c8:     	cbz	x8, 0x1007eb2f4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xa0c>
1007eb2cc:     	ldr	x8, [x8]
1007eb2d0:     	cbz	x8, 0x1007eb2f4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xa0c>
1007eb2d4:     	mov	x23, x0
1007eb2d8:     	blr	x8
1007eb2dc:     	mov	x8, x0
1007eb2e0:     	cmp	x8, #0x0
1007eb2e4:     	b.le	0x1007eb640 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xd58>
1007eb2e8:     	mov	w22, #0x0               ; =0
1007eb2ec:     	mov	x0, x23
1007eb2f0:     	b	0x1007eb2f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xa10>
1007eb2f4:     	mov	w22, #0x0               ; =0
1007eb2f8:     	ldr	x8, [x0]
1007eb2fc:     	subs	x8, x8, #0x1
1007eb300:     	str	x8, [x0]
1007eb304:     	b.ne	0x1007eb314 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xa2c>
1007eb308:     	ldr	x8, [x0, #0x8]
1007eb30c:     	ldr	x8, [x8, #0x30]
1007eb310:     	blr	x8
1007eb314:     	tbz	w22, #0x0, 0x1007eb420 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xb38>
1007eb318:     	ldr	x8, [x20, #0xe0]
1007eb31c:     	ldr	x1, [x8, #0x10]
1007eb320:     	cbz	x1, 0x1007eb478 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xb90>
1007eb324:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1007eb328:     	add	x24, x24, #0xf78
1007eb32c:     	ldr	x2, [x24, #0x160]
1007eb330:     	mov	x0, x19
1007eb334:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007eb338:     	cbz	x0, 0x1007eb45c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xb74>
1007eb33c:     	mov	x22, x0
1007eb340:     	mov	w8, #0x4c               ; =76
1007eb344:     	str	w8, [x21, #0x28]
1007eb348:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eb34c:     	add	x8, x8, #0xee8
1007eb350:     	ldr	x9, [x8, #0xe8]
1007eb354:     	ldr	x3, [x8]
1007eb358:     	add	x2, x9, #0x18
1007eb35c:     	mov	x0, x19
1007eb360:     	mov	x1, x22
1007eb364:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
1007eb368:     	mov	x23, x0
1007eb36c:     	ldr	x8, [x22]
1007eb370:     	subs	x8, x8, #0x1
1007eb374:     	str	x8, [x22]
1007eb378:     	b.ne	0x1007eb38c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xaa4>
1007eb37c:     	ldr	x8, [x22, #0x8]
1007eb380:     	ldr	x8, [x8, #0x30]
1007eb384:     	mov	x0, x22
1007eb388:     	blr	x8
1007eb38c:     	cbz	x23, 0x1007eb45c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xb74>
1007eb390:     	cmp	x23, x26
1007eb394:     	b.eq	0x1007eb6f0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xe08>
1007eb398:     	bl	0x1007dd3bc <_module_var_accessor_backend$services$cli_provider_text_stream$json>
1007eb39c:     	cbz	x0, 0x1007ebd00 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1418>
1007eb3a0:     	mov	x1, x0
1007eb3a4:     	mov	w8, #0x51               ; =81
1007eb3a8:     	str	w8, [x21, #0x28]
1007eb3ac:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eb3b0:     	ldr	x2, [x8, #0xfe0]
1007eb3b4:     	mov	x0, x19
1007eb3b8:     	mov	x3, x23
1007eb3bc:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1007eb3c0:     	mov	x22, x0
1007eb3c4:     	cbz	x0, 0x1007eb738 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xe50>
1007eb3c8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007eb3cc:     	ldr	x1, [x1, #0x98]
1007eb3d0:     	mov	x0, x22
1007eb3d4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1007eb3d8:     	cmn	w0, #0x1
1007eb3dc:     	b.eq	0x1007eb400 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xb18>
1007eb3e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007eb3e4:     	ldr	x8, [x8, #0x380]
1007eb3e8:     	cmp	w0, #0x0
1007eb3ec:     	csel	x0, x8, x25, eq
1007eb3f0:     	bl	0x1007e6c70 <_CHECK_IF_TRUE>
1007eb3f4:     	cbz	w0, 0x1007eb770 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xe88>
1007eb3f8:     	cmn	w0, #0x1
1007eb3fc:     	b.ne	0x1007eb7ac <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xec4>
1007eb400:     	ldr	q0, [x19, #0x60]
1007eb404:     	stur	q0, [x29, #-0x70]
1007eb408:     	ldr	x8, [x19, #0x70]
1007eb40c:     	stur	x8, [x29, #-0x60]
1007eb410:     	stp	xzr, xzr, [x19, #0x68]
1007eb414:     	str	xzr, [x19, #0x60]
1007eb418:     	mov	w1, #0x52               ; =82
1007eb41c:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eb420:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eb424:     	ldr	x2, [x8, #0xfc8]
1007eb428:     	mov	w8, #0x4a               ; =74
1007eb42c:     	str	w8, [x21, #0x28]
1007eb430:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007eb434:     	ldr	x8, [x8, #0x188]
1007eb438:     	ldr	x1, [x8]
1007eb43c:     	mov	x0, x19
1007eb440:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007eb444:     	stur	x0, [x29, #-0x70]
1007eb448:     	sub	x1, x29, #0x70
1007eb44c:     	mov	x0, x19
1007eb450:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007eb454:     	mov	w1, #0x4a               ; =74
1007eb458:     	b	0x1007eaefc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x614>
1007eb45c:     	ldr	q0, [x19, #0x60]
1007eb460:     	stur	q0, [x29, #-0x70]
1007eb464:     	ldr	x8, [x19, #0x70]
1007eb468:     	stur	x8, [x29, #-0x60]
1007eb46c:     	stp	xzr, xzr, [x19, #0x68]
1007eb470:     	str	xzr, [x19, #0x60]
1007eb474:     	b	0x1007eb4c0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xbd8>
1007eb478:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eb47c:     	ldr	x2, [x8, #0xf20]
1007eb480:     	sub	x1, x29, #0x70
1007eb484:     	mov	x0, x19
1007eb488:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007eb48c:     	ldur	x8, [x29, #-0x70]
1007eb490:     	cmp	x8, x26
1007eb494:     	b.eq	0x1007eb4b4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xbcc>
1007eb498:     	cbz	x8, 0x1007eb4b4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xbcc>
1007eb49c:     	sub	x8, x29, #0x70
1007eb4a0:     	sub	x1, x29, #0x70
1007eb4a4:     	orr	x2, x8, #0x8
1007eb4a8:     	add	x3, x8, #0x10
1007eb4ac:     	mov	x0, x19
1007eb4b0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007eb4b4:     	ldur	x1, [x29, #-0x68]
1007eb4b8:     	ldr	x0, [x19, #0x140]
1007eb4bc:     	bl	0x1007e60b4 <_CHAIN_EXCEPTION>
1007eb4c0:     	ldur	q0, [x29, #-0x70]
1007eb4c4:     	str	q0, [sp, #0x80]
1007eb4c8:     	ldur	x8, [x29, #-0x60]
1007eb4cc:     	str	x8, [sp, #0x90]
1007eb4d0:     	stp	xzr, xzr, [x29, #-0x68]
1007eb4d4:     	stur	xzr, [x29, #-0x70]
1007eb4d8:     	ldr	x24, [x19, #0x140]
1007eb4dc:     	cbz	x24, 0x1007eb4ec <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xc04>
1007eb4e0:     	ldr	x8, [x24]
1007eb4e4:     	add	x8, x8, #0x1
1007eb4e8:     	str	x8, [x24]
1007eb4ec:     	ldr	x22, [sp, #0x90]
1007eb4f0:     	mov	x0, x21
1007eb4f4:     	mov	w1, #0x4c               ; =76
1007eb4f8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1007eb4fc:     	cbz	x22, 0x1007eb510 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xc28>
1007eb500:     	str	x22, [x0, #0x10]
1007eb504:     	ldr	x8, [x22]
1007eb508:     	add	x8, x8, #0x1
1007eb50c:     	str	x8, [x22]
1007eb510:     	ldr	x8, [sp, #0x90]
1007eb514:     	cbz	x8, 0x1007eb540 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xc58>
1007eb518:     	ldr	x9, [x8]
1007eb51c:     	subs	x9, x9, #0x1
1007eb520:     	str	x9, [x8]
1007eb524:     	b.ne	0x1007eb540 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xc58>
1007eb528:     	ldr	x9, [x8, #0x8]
1007eb52c:     	ldr	x9, [x9, #0x30]
1007eb530:     	mov	x22, x0
1007eb534:     	mov	x0, x8
1007eb538:     	blr	x9
1007eb53c:     	mov	x0, x22
1007eb540:     	str	x0, [sp, #0x90]
1007eb544:     	add	x1, sp, #0x80
1007eb548:     	mov	x0, x19
1007eb54c:     	bl	0x1007e6e54 <_PUBLISH_CURRENT_EXCEPTION>
1007eb550:     	ldr	x8, [x19, #0x140]
1007eb554:     	ldr	x22, [x8, #0x8]
1007eb558:     	bl	0x1007e5f90 <_module_var_accessor_backend$services$cli_provider_text_stream$queue>
1007eb55c:     	cbz	x0, 0x1007ebc48 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1360>
1007eb560:     	mov	x1, x0
1007eb564:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eb568:     	ldr	x2, [x8, #0xf90]
1007eb56c:     	mov	x0, x19
1007eb570:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007eb574:     	cbz	x0, 0x1007eb5c0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xcd8>
1007eb578:     	mov	x23, x0
1007eb57c:     	mov	x0, x19
1007eb580:     	mov	x1, x22
1007eb584:     	mov	x2, x23
1007eb588:     	bl	0x1007e6f94 <_EXCEPTION_MATCH_BOOL>
1007eb58c:     	ldr	x8, [x23]
1007eb590:     	subs	x8, x8, #0x1
1007eb594:     	str	x8, [x23]
1007eb598:     	b.ne	0x1007eb5b4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xccc>
1007eb59c:     	ldr	x8, [x23, #0x8]
1007eb5a0:     	ldr	x8, [x8, #0x30]
1007eb5a4:     	mov	x22, x0
1007eb5a8:     	mov	x0, x23
1007eb5ac:     	blr	x8
1007eb5b0:     	mov	x0, x22
1007eb5b4:     	cbz	w0, 0x1007eb674 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xd8c>
1007eb5b8:     	cmn	w0, #0x1
1007eb5bc:     	b.ne	0x1007eb6a8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xdc0>
1007eb5c0:     	ldr	q0, [x19, #0x60]
1007eb5c4:     	stur	q0, [x29, #-0x70]
1007eb5c8:     	ldr	x8, [x19, #0x70]
1007eb5cc:     	stur	x8, [x29, #-0x60]
1007eb5d0:     	stp	xzr, xzr, [x19, #0x68]
1007eb5d4:     	str	xzr, [x19, #0x60]
1007eb5d8:     	mov	w1, #0x4d               ; =77
1007eb5dc:     	ldur	q0, [x29, #-0x70]
1007eb5e0:     	str	q0, [sp, #0x60]
1007eb5e4:     	ldur	x8, [x29, #-0x60]
1007eb5e8:     	str	x8, [sp, #0x70]
1007eb5ec:     	stp	xzr, xzr, [x29, #-0x68]
1007eb5f0:     	stur	xzr, [x29, #-0x70]
1007eb5f4:     	ldr	x0, [x19, #0x140]
1007eb5f8:     	str	x24, [x19, #0x140]
1007eb5fc:     	cbz	x0, 0x1007eb624 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xd3c>
1007eb600:     	ldr	x8, [x0]
1007eb604:     	subs	x8, x8, #0x1
1007eb608:     	str	x8, [x0]
1007eb60c:     	b.ne	0x1007eb624 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xd3c>
1007eb610:     	ldr	x8, [x0, #0x8]
1007eb614:     	ldr	x8, [x8, #0x30]
1007eb618:     	mov	x22, x1
1007eb61c:     	blr	x8
1007eb620:     	mov	x1, x22
1007eb624:     	mov	x22, #0x0               ; =0
1007eb628:     	mov	x23, #0x0               ; =0
1007eb62c:     	ldr	q0, [sp, #0x60]
1007eb630:     	stur	q0, [x29, #-0x70]
1007eb634:     	ldr	x8, [sp, #0x70]
1007eb638:     	stur	x8, [x29, #-0x60]
1007eb63c:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eb640:     	mov	x0, x23
1007eb644:     	cbz	x8, 0x1007eb2f8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xa10>
1007eb648:     	ldr	q0, [x19, #0x60]
1007eb64c:     	stur	q0, [x29, #-0x70]
1007eb650:     	ldr	x8, [x19, #0x70]
1007eb654:     	stur	x8, [x29, #-0x60]
1007eb658:     	stp	xzr, xzr, [x19, #0x68]
1007eb65c:     	str	xzr, [x19, #0x60]
1007eb660:     	ldr	x8, [x0]
1007eb664:     	subs	x8, x8, #0x1
1007eb668:     	str	x8, [x0]
1007eb66c:     	b.ne	0x1007eb23c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x954>
1007eb670:     	b	0x1007eb230 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x948>
1007eb674:     	sub	x1, x29, #0x70
1007eb678:     	mov	x0, x19
1007eb67c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1007eb680:     	tbz	w0, #0x0, 0x1007ebcf0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1408>
1007eb684:     	mov	w1, #0x0                ; =0
1007eb688:     	ldur	x8, [x29, #-0x60]
1007eb68c:     	cbz	x8, 0x1007eb5dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xcf4>
1007eb690:     	ldr	x9, [x8, #0x18]
1007eb694:     	cmp	x9, x21
1007eb698:     	b.ne	0x1007eb5dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xcf4>
1007eb69c:     	ldr	w8, [x8, #0x24]
1007eb6a0:     	str	w8, [x21, #0x28]
1007eb6a4:     	b	0x1007eb5dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xcf4>
1007eb6a8:     	ldr	x8, [x26]
1007eb6ac:     	add	x8, x8, #0x1
1007eb6b0:     	str	x8, [x26]
1007eb6b4:     	ldr	x0, [x19, #0x140]
1007eb6b8:     	str	x24, [x19, #0x140]
1007eb6bc:     	cbz	x0, 0x1007eb6dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xdf4>
1007eb6c0:     	ldr	x8, [x0]
1007eb6c4:     	subs	x8, x8, #0x1
1007eb6c8:     	str	x8, [x0]
1007eb6cc:     	b.ne	0x1007eb6dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xdf4>
1007eb6d0:     	ldr	x8, [x0, #0x8]
1007eb6d4:     	ldr	x8, [x8, #0x30]
1007eb6d8:     	blr	x8
1007eb6dc:     	ldr	x0, [x19, #0x38]
1007eb6e0:     	bl	0x1007dccf8 <_popFrameStack>
1007eb6e4:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007eb6e8:     	ldr	x22, [x22, #0x388]
1007eb6ec:     	b	0x1007eb148 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x860>
1007eb6f0:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eb6f4:     	ldr	x2, [x8, #0xfd8]
1007eb6f8:     	mov	w8, #0x50               ; =80
1007eb6fc:     	str	w8, [x21, #0x28]
1007eb700:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007eb704:     	ldr	x8, [x8, #0x188]
1007eb708:     	ldr	x1, [x8]
1007eb70c:     	mov	x0, x19
1007eb710:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007eb714:     	stur	x0, [x29, #-0x70]
1007eb718:     	sub	x1, x29, #0x70
1007eb71c:     	mov	x0, x19
1007eb720:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007eb724:     	mov	w1, #0x50               ; =80
1007eb728:     	mov	x22, #0x0               ; =0
1007eb72c:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007eb730:     	ldr	x23, [x23, #0x388]
1007eb734:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eb738:     	ldr	q0, [x19, #0x60]
1007eb73c:     	stur	q0, [x29, #-0x70]
1007eb740:     	ldr	x8, [x19, #0x70]
1007eb744:     	stur	x8, [x29, #-0x60]
1007eb748:     	stp	xzr, xzr, [x19, #0x68]
1007eb74c:     	str	xzr, [x19, #0x60]
1007eb750:     	mov	w1, #0x51               ; =81
1007eb754:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eb758:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eb75c:     	ldr	x2, [x8, #0xcf8]
1007eb760:     	sub	x1, x29, #0x70
1007eb764:     	mov	x0, x19
1007eb768:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007eb76c:     	b	0x1007eab7c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x294>
1007eb770:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eb774:     	ldr	x2, [x8, #0xfe8]
1007eb778:     	mov	w8, #0x53               ; =83
1007eb77c:     	str	w8, [x21, #0x28]
1007eb780:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007eb784:     	ldr	x8, [x8, #0x1e8]
1007eb788:     	ldr	x1, [x8]
1007eb78c:     	mov	x0, x19
1007eb790:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007eb794:     	stur	x0, [x29, #-0x70]
1007eb798:     	sub	x1, x29, #0x70
1007eb79c:     	mov	x0, x19
1007eb7a0:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007eb7a4:     	mov	w1, #0x53               ; =83
1007eb7a8:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eb7ac:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eb7b0:     	ldr	x1, [x8, #0xff0]
1007eb7b4:     	mov	x0, x22
1007eb7b8:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1007eb7bc:     	cmp	w0, #0x1
1007eb7c0:     	b.eq	0x1007eb7ec <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xf04>
1007eb7c4:     	cmn	w0, #0x1
1007eb7c8:     	b.ne	0x1007eb818 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xf30>
1007eb7cc:     	ldr	q0, [x19, #0x60]
1007eb7d0:     	stur	q0, [x29, #-0x70]
1007eb7d4:     	ldr	x8, [x19, #0x70]
1007eb7d8:     	stur	x8, [x29, #-0x60]
1007eb7dc:     	stp	xzr, xzr, [x19, #0x68]
1007eb7e0:     	str	xzr, [x19, #0x60]
1007eb7e4:     	mov	w1, #0x54               ; =84
1007eb7e8:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eb7ec:     	mov	x25, x24
1007eb7f0:     	adrp	x27, 0x102603000 <_mod_consts+0x598>
1007eb7f4:     	ldr	x1, [x27, #0xe20]
1007eb7f8:     	mov	x0, x22
1007eb7fc:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1007eb800:     	cmp	w0, #0x1
1007eb804:     	b.eq	0x1007eb9a4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x10bc>
1007eb808:     	cmn	w0, #0x1
1007eb80c:     	adrp	x27, 0x102603000 <_mod_consts+0x598>
1007eb810:     	mov	x24, x25
1007eb814:     	b.eq	0x1007eb7cc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xee4>
1007eb818:     	ldr	x2, [x24, #0x160]
1007eb81c:     	mov	x0, x19
1007eb820:     	mov	x1, x22
1007eb824:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007eb828:     	cbz	x0, 0x1007eb984 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x109c>
1007eb82c:     	mov	x25, x0
1007eb830:     	mov	w8, #0x58               ; =88
1007eb834:     	str	w8, [x21, #0x28]
1007eb838:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007eb83c:     	ldr	x2, [x8, #0x8]
1007eb840:     	mov	x0, x19
1007eb844:     	mov	x1, x25
1007eb848:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1007eb84c:     	mov	x24, x0
1007eb850:     	ldr	x8, [x25]
1007eb854:     	subs	x8, x8, #0x1
1007eb858:     	str	x8, [x25]
1007eb85c:     	b.ne	0x1007eb870 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xf88>
1007eb860:     	ldr	x8, [x25, #0x8]
1007eb864:     	ldr	x8, [x8, #0x30]
1007eb868:     	mov	x0, x25
1007eb86c:     	blr	x8
1007eb870:     	cbz	x24, 0x1007eb984 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x109c>
1007eb874:     	mov	x0, x24
1007eb878:     	bl	0x1007e6c70 <_CHECK_IF_TRUE>
1007eb87c:     	cmn	w0, #0x1
1007eb880:     	b.eq	0x1007ebaf0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1208>
1007eb884:     	mov	x25, x0
1007eb888:     	ldr	x8, [x24]
1007eb88c:     	subs	x8, x8, #0x1
1007eb890:     	str	x8, [x24]
1007eb894:     	b.ne	0x1007eb8a8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xfc0>
1007eb898:     	ldr	x8, [x24, #0x8]
1007eb89c:     	ldr	x8, [x8, #0x30]
1007eb8a0:     	mov	x0, x24
1007eb8a4:     	blr	x8
1007eb8a8:     	cbz	w25, 0x1007ebb8c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x12a4>
1007eb8ac:     	ldr	x8, [x20, #0xf0]
1007eb8b0:     	ldr	x1, [x8, #0x10]
1007eb8b4:     	cbz	x1, 0x1007ebbe4 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x12fc>
1007eb8b8:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007eb8bc:     	ldr	x2, [x8, #0x10]
1007eb8c0:     	mov	x0, x19
1007eb8c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1007eb8c8:     	cbz	x0, 0x1007ebcd0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x13e8>
1007eb8cc:     	mov	x24, x0
1007eb8d0:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eb8d4:     	ldr	x2, [x8, #0xeb8]
1007eb8d8:     	mov	x0, x19
1007eb8dc:     	mov	x1, x22
1007eb8e0:     	bl	0x1007e6a08 <_LOOKUP_SUBSCRIPT>
1007eb8e4:     	cbz	x0, 0x1007ebc60 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1378>
1007eb8e8:     	mov	x26, x0
1007eb8ec:     	mov	w8, #0x59               ; =89
1007eb8f0:     	str	w8, [x21, #0x28]
1007eb8f4:     	mov	x0, x19
1007eb8f8:     	mov	x1, x24
1007eb8fc:     	mov	x2, x26
1007eb900:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007eb904:     	mov	x25, x0
1007eb908:     	ldr	x8, [x24]
1007eb90c:     	subs	x8, x8, #0x1
1007eb910:     	str	x8, [x24]
1007eb914:     	b.eq	0x1007ebc9c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x13b4>
1007eb918:     	ldr	x8, [x26]
1007eb91c:     	subs	x8, x8, #0x1
1007eb920:     	str	x8, [x26]
1007eb924:     	b.eq	0x1007ebcbc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x13d4>
1007eb928:     	cbz	x25, 0x1007ebcd0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x13e8>
1007eb92c:     	mov	w8, #0x59               ; =89
1007eb930:     	str	w8, [x21, #0x28]
1007eb934:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007eb938:     	ldr	x8, [x8, #0x188]
1007eb93c:     	ldr	x1, [x8]
1007eb940:     	mov	x0, x19
1007eb944:     	mov	x2, x25
1007eb948:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007eb94c:     	mov	x24, x0
1007eb950:     	ldr	x8, [x25]
1007eb954:     	subs	x8, x8, #0x1
1007eb958:     	str	x8, [x25]
1007eb95c:     	b.ne	0x1007eb970 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1088>
1007eb960:     	ldr	x8, [x25, #0x8]
1007eb964:     	ldr	x8, [x8, #0x30]
1007eb968:     	mov	x0, x25
1007eb96c:     	blr	x8
1007eb970:     	stur	x24, [x29, #-0x70]
1007eb974:     	sub	x1, x29, #0x70
1007eb978:     	mov	x0, x19
1007eb97c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007eb980:     	b	0x1007ebce8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1400>
1007eb984:     	ldr	q0, [x19, #0x60]
1007eb988:     	stur	q0, [x29, #-0x70]
1007eb98c:     	ldr	x8, [x19, #0x70]
1007eb990:     	stur	x8, [x29, #-0x60]
1007eb994:     	stp	xzr, xzr, [x19, #0x68]
1007eb998:     	str	xzr, [x19, #0x60]
1007eb99c:     	mov	w1, #0x58               ; =88
1007eb9a0:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007eb9a4:     	ldr	x8, [x20, #0xf8]
1007eb9a8:     	ldr	x24, [x8, #0x10]
1007eb9ac:     	cbz	x24, 0x1007ebb3c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1254>
1007eb9b0:     	ldr	x27, [x27, #0xe20]
1007eb9b4:     	mov	x0, x19
1007eb9b8:     	mov	x1, x22
1007eb9bc:     	mov	x2, x27
1007eb9c0:     	bl	0x1007e6a08 <_LOOKUP_SUBSCRIPT>
1007eb9c4:     	cbz	x0, 0x1007ebb20 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1238>
1007eb9c8:     	mov	x26, x0
1007eb9cc:     	mov	w0, #0x2                ; =2
1007eb9d0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1007eb9d4:     	mov	x25, x0
1007eb9d8:     	mov	x1, x27
1007eb9dc:     	mov	x2, x26
1007eb9e0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007eb9e4:     	ldr	x8, [x26]
1007eb9e8:     	subs	x8, x8, #0x1
1007eb9ec:     	str	x8, [x26]
1007eb9f0:     	b.ne	0x1007eba04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x111c>
1007eb9f4:     	ldr	x8, [x26, #0x8]
1007eb9f8:     	ldr	x8, [x8, #0x30]
1007eb9fc:     	mov	x0, x26
1007eba00:     	blr	x8
1007eba04:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007eba08:     	add	x8, x8, #0xeb8
1007eba0c:     	ldr	x27, [x8]
1007eba10:     	ldr	x1, [x8, #0x140]
1007eba14:     	mov	x0, x19
1007eba18:     	bl	0x10240e0dc <_DICT_COPY>
1007eba1c:     	mov	x26, x0
1007eba20:     	mov	x0, x25
1007eba24:     	mov	x1, x27
1007eba28:     	mov	x2, x26
1007eba2c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1007eba30:     	ldr	x8, [x26]
1007eba34:     	subs	x8, x8, #0x1
1007eba38:     	str	x8, [x26]
1007eba3c:     	b.ne	0x1007eba50 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1168>
1007eba40:     	ldr	x8, [x26, #0x8]
1007eba44:     	ldr	x8, [x8, #0x30]
1007eba48:     	mov	x0, x26
1007eba4c:     	blr	x8
1007eba50:     	mov	w8, #0x56               ; =86
1007eba54:     	str	w8, [x21, #0x28]
1007eba58:     	mov	x0, x19
1007eba5c:     	mov	x1, x24
1007eba60:     	mov	x2, x25
1007eba64:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007eba68:     	mov	x24, x0
1007eba6c:     	ldr	x8, [x25]
1007eba70:     	subs	x8, x8, #0x1
1007eba74:     	str	x8, [x25]
1007eba78:     	b.ne	0x1007eba8c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x11a4>
1007eba7c:     	ldr	x8, [x25, #0x8]
1007eba80:     	ldr	x8, [x8, #0x30]
1007eba84:     	mov	x0, x25
1007eba88:     	blr	x8
1007eba8c:     	cbz	x24, 0x1007ebb20 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1238>
1007eba90:     	ldr	x8, [x24]
1007eba94:     	subs	x8, x8, #0x1
1007eba98:     	str	x8, [x24]
1007eba9c:     	b.ne	0x1007ebab0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x11c8>
1007ebaa0:     	ldr	x8, [x24, #0x8]
1007ebaa4:     	ldr	x8, [x8, #0x30]
1007ebaa8:     	mov	x0, x24
1007ebaac:     	blr	x8
1007ebab0:     	adrp	x8, 0x102604000 <__MergedGlobals.83+0x480>
1007ebab4:     	ldr	x2, [x8]
1007ebab8:     	mov	w8, #0x57               ; =87
1007ebabc:     	str	w8, [x21, #0x28]
1007ebac0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1007ebac4:     	ldr	x8, [x8, #0x188]
1007ebac8:     	ldr	x1, [x8]
1007ebacc:     	mov	x0, x19
1007ebad0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1007ebad4:     	stur	x0, [x29, #-0x70]
1007ebad8:     	sub	x1, x29, #0x70
1007ebadc:     	mov	x0, x19
1007ebae0:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1007ebae4:     	mov	w1, #0x57               ; =87
1007ebae8:     	adrp	x27, 0x102603000 <_mod_consts+0x598>
1007ebaec:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007ebaf0:     	ldr	q0, [x19, #0x60]
1007ebaf4:     	stur	q0, [x29, #-0x70]
1007ebaf8:     	ldr	x8, [x19, #0x70]
1007ebafc:     	stur	x8, [x29, #-0x60]
1007ebb00:     	stp	xzr, xzr, [x19, #0x68]
1007ebb04:     	str	xzr, [x19, #0x60]
1007ebb08:     	ldr	x8, [x24]
1007ebb0c:     	subs	x8, x8, #0x1
1007ebb10:     	str	x8, [x24]
1007ebb14:     	b.eq	0x1007ebc30 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1348>
1007ebb18:     	mov	w1, #0x58               ; =88
1007ebb1c:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007ebb20:     	ldr	q0, [x19, #0x60]
1007ebb24:     	stur	q0, [x29, #-0x70]
1007ebb28:     	ldr	x8, [x19, #0x70]
1007ebb2c:     	stur	x8, [x29, #-0x60]
1007ebb30:     	stp	xzr, xzr, [x19, #0x68]
1007ebb34:     	str	xzr, [x19, #0x60]
1007ebb38:     	b	0x1007ebb80 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1298>
1007ebb3c:     	ldr	x2, [x25, #0x280]
1007ebb40:     	sub	x1, x29, #0x70
1007ebb44:     	mov	x0, x19
1007ebb48:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007ebb4c:     	ldur	x8, [x29, #-0x70]
1007ebb50:     	cmp	x8, x26
1007ebb54:     	b.eq	0x1007ebb74 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x128c>
1007ebb58:     	cbz	x8, 0x1007ebb74 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x128c>
1007ebb5c:     	sub	x8, x29, #0x70
1007ebb60:     	sub	x1, x29, #0x70
1007ebb64:     	orr	x2, x8, #0x8
1007ebb68:     	add	x3, x8, #0x10
1007ebb6c:     	mov	x0, x19
1007ebb70:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007ebb74:     	ldur	x1, [x29, #-0x68]
1007ebb78:     	ldr	x0, [x19, #0x140]
1007ebb7c:     	bl	0x1007e60b4 <_CHAIN_EXCEPTION>
1007ebb80:     	mov	w1, #0x56               ; =86
1007ebb84:     	adrp	x27, 0x102603000 <_mod_consts+0x598>
1007ebb88:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007ebb8c:     	ldr	x0, [x19, #0x38]
1007ebb90:     	bl	0x1007dccf8 <_popFrameStack>
1007ebb94:     	ldr	x8, [x22]
1007ebb98:     	add	x8, x8, #0x1
1007ebb9c:     	str	x8, [x22]
1007ebba0:     	ldr	x8, [x23]
1007ebba4:     	subs	x8, x8, #0x1
1007ebba8:     	str	x8, [x23]
1007ebbac:     	b.ne	0x1007ebbc0 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x12d8>
1007ebbb0:     	ldr	x8, [x23, #0x8]
1007ebbb4:     	ldr	x8, [x8, #0x30]
1007ebbb8:     	mov	x0, x23
1007ebbbc:     	blr	x8
1007ebbc0:     	ldr	x8, [x22]
1007ebbc4:     	subs	x8, x8, #0x1
1007ebbc8:     	str	x8, [x22]
1007ebbcc:     	b.ne	0x1007eb148 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x860>
1007ebbd0:     	ldr	x8, [x22, #0x8]
1007ebbd4:     	ldr	x8, [x8, #0x30]
1007ebbd8:     	mov	x0, x22
1007ebbdc:     	blr	x8
1007ebbe0:     	b	0x1007eb148 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x860>
1007ebbe4:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007ebbe8:     	ldr	x2, [x8, #0xd70]
1007ebbec:     	sub	x1, x29, #0x70
1007ebbf0:     	mov	x0, x19
1007ebbf4:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
1007ebbf8:     	ldur	x8, [x29, #-0x70]
1007ebbfc:     	cmp	x8, x26
1007ebc00:     	b.eq	0x1007ebc20 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1338>
1007ebc04:     	cbz	x8, 0x1007ebc20 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1338>
1007ebc08:     	sub	x8, x29, #0x70
1007ebc0c:     	sub	x1, x29, #0x70
1007ebc10:     	orr	x2, x8, #0x8
1007ebc14:     	add	x3, x8, #0x10
1007ebc18:     	mov	x0, x19
1007ebc1c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1007ebc20:     	ldur	x1, [x29, #-0x68]
1007ebc24:     	ldr	x0, [x19, #0x140]
1007ebc28:     	bl	0x1007e60b4 <_CHAIN_EXCEPTION>
1007ebc2c:     	b	0x1007ebce8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1400>
1007ebc30:     	ldr	x8, [x24, #0x8]
1007ebc34:     	ldr	x8, [x8, #0x30]
1007ebc38:     	mov	x0, x24
1007ebc3c:     	blr	x8
1007ebc40:     	mov	w1, #0x58               ; =88
1007ebc44:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007ebc48:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007ebc4c:     	ldr	x2, [x8, #0xcc8]
1007ebc50:     	sub	x1, x29, #0x70
1007ebc54:     	mov	x0, x19
1007ebc58:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007ebc5c:     	b	0x1007eb5d8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xcf0>
1007ebc60:     	ldr	q0, [x19, #0x60]
1007ebc64:     	stur	q0, [x29, #-0x70]
1007ebc68:     	ldr	x8, [x19, #0x70]
1007ebc6c:     	stur	x8, [x29, #-0x60]
1007ebc70:     	stp	xzr, xzr, [x19, #0x68]
1007ebc74:     	str	xzr, [x19, #0x60]
1007ebc78:     	ldr	x8, [x24]
1007ebc7c:     	subs	x8, x8, #0x1
1007ebc80:     	str	x8, [x24]
1007ebc84:     	b.ne	0x1007ebce8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1400>
1007ebc88:     	ldr	x8, [x24, #0x8]
1007ebc8c:     	ldr	x8, [x8, #0x30]
1007ebc90:     	mov	x0, x24
1007ebc94:     	blr	x8
1007ebc98:     	b	0x1007ebce8 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1400>
1007ebc9c:     	ldr	x8, [x24, #0x8]
1007ebca0:     	ldr	x8, [x8, #0x30]
1007ebca4:     	mov	x0, x24
1007ebca8:     	blr	x8
1007ebcac:     	ldr	x8, [x26]
1007ebcb0:     	subs	x8, x8, #0x1
1007ebcb4:     	str	x8, [x26]
1007ebcb8:     	b.ne	0x1007eb928 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1040>
1007ebcbc:     	ldr	x8, [x26, #0x8]
1007ebcc0:     	ldr	x8, [x8, #0x30]
1007ebcc4:     	mov	x0, x26
1007ebcc8:     	blr	x8
1007ebccc:     	cbnz	x25, 0x1007eb92c <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x1044>
1007ebcd0:     	ldr	q0, [x19, #0x60]
1007ebcd4:     	stur	q0, [x29, #-0x70]
1007ebcd8:     	ldr	x8, [x19, #0x70]
1007ebcdc:     	stur	x8, [x29, #-0x60]
1007ebce0:     	stp	xzr, xzr, [x19, #0x68]
1007ebce4:     	str	xzr, [x19, #0x60]
1007ebce8:     	mov	w1, #0x59               ; =89
1007ebcec:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>
1007ebcf0:     	mov	w1, #0x4b               ; =75
1007ebcf4:     	ldur	x8, [x29, #-0x60]
1007ebcf8:     	cbnz	x8, 0x1007eb690 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xda8>
1007ebcfc:     	b	0x1007eb5dc <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0xcf4>
1007ebd00:     	adrp	x8, 0x102603000 <_mod_consts+0x598>
1007ebd04:     	ldr	x2, [x8, #0xc50]
1007ebd08:     	sub	x1, x29, #0x70
1007ebd0c:     	mov	x0, x19
1007ebd10:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1007ebd14:     	mov	x22, #0x0               ; =0
1007ebd18:     	mov	w1, #0x51               ; =81
1007ebd1c:     	b	0x1007eaf04 <_impl_backend$services$cli_provider_text_stream$$$function__2_create_cli_text_stream$$$function__1_chunks$$$genobj__1_chunks$$$function__5_receive+0x61c>

