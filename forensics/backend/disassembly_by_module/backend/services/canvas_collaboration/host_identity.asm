; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.host_identity
; NOT original source code.

00000001006c3e24 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity>:
1006c3e24:     	sub	sp, sp, #0x170
1006c3e28:     	stp	x28, x27, [sp, #0x110]
1006c3e2c:     	stp	x26, x25, [sp, #0x120]
1006c3e30:     	stp	x24, x23, [sp, #0x130]
1006c3e34:     	stp	x22, x21, [sp, #0x140]
1006c3e38:     	stp	x20, x19, [sp, #0x150]
1006c3e3c:     	stp	x29, x30, [sp, #0x160]
1006c3e40:     	add	x29, sp, #0x160
1006c3e44:     	mov	x19, x0
1006c3e48:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c3e4c:     	ldr	x8, [x8, #0x10]
1006c3e50:     	ldr	x8, [x8]
1006c3e54:     	stur	x8, [x29, #-0x60]
1006c3e58:     	stp	xzr, xzr, [x29, #-0xa0]
1006c3e5c:     	stur	xzr, [x29, #-0x90]
1006c3e60:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c3e64:     	ldr	x20, [x8, #0x618]
1006c3e68:     	cbz	x20, 0x1006c3ea8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x84>
1006c3e6c:     	ldr	x8, [x20]
1006c3e70:     	cmp	x8, #0x2
1006c3e74:     	b.lt	0x1006c3e84 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x60>
1006c3e78:     	sub	x8, x8, #0x1
1006c3e7c:     	str	x8, [x20]
1006c3e80:     	b	0x1006c3ea8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x84>
1006c3e84:     	ldr	x9, [x20, #0x10]
1006c3e88:     	cbz	x9, 0x1006c3ed0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xac>
1006c3e8c:     	subs	x8, x8, #0x1
1006c3e90:     	str	x8, [x20]
1006c3e94:     	b.ne	0x1006c3ea8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x84>
1006c3e98:     	ldr	x8, [x20, #0x8]
1006c3e9c:     	ldr	x8, [x8, #0x30]
1006c3ea0:     	mov	x0, x20
1006c3ea4:     	blr	x8
1006c3ea8:     	adrp	x21, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c3eac:     	add	x21, x21, #0x608
1006c3eb0:     	ldr	x1, [x21]
1006c3eb4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006c3eb8:     	ldr	x2, [x8, #0x990]
1006c3ebc:     	mov	x0, x19
1006c3ec0:     	mov	w3, #0x48               ; =72
1006c3ec4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
1006c3ec8:     	mov	x20, x0
1006c3ecc:     	str	x0, [x21, #0x10]
1006c3ed0:     	ldr	x9, [x19, #0x38]
1006c3ed4:     	add	x10, x20, #0x58
1006c3ed8:     	ldr	x8, [x9, #0x8]
1006c3edc:     	str	x8, [x20, #0x88]
1006c3ee0:     	str	x10, [x9, #0x8]
1006c3ee4:     	cbz	x8, 0x1006c3f30 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x10c>
1006c3ee8:     	ldrb	w9, [x8, #0x45]
1006c3eec:     	cmp	w9, #0x1
1006c3ef0:     	b.eq	0x1006c3f10 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xec>
1006c3ef4:     	ldr	x9, [x8, #0x38]
1006c3ef8:     	ldr	x10, [x8, #0x20]
1006c3efc:     	ldrsw	x11, [x10, #0xa8]
1006c3f00:     	add	x10, x10, x11, lsl #1
1006c3f04:     	add	x10, x10, #0xb8
1006c3f08:     	cmp	x9, x10
1006c3f0c:     	b.lo	0x1006c3f30 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x10c>
1006c3f10:     	ldr	x9, [x20, #0x80]
1006c3f14:     	cbz	x9, 0x1006c3f30 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x10c>
1006c3f18:     	ldr	x8, [x8, #0x28]
1006c3f1c:     	str	x8, [x9, #0x10]
1006c3f20:     	cbz	x8, 0x1006c3f30 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x10c>
1006c3f24:     	ldr	x9, [x8]
1006c3f28:     	add	x9, x9, #0x1
1006c3f2c:     	str	x9, [x8]
1006c3f30:     	str	wzr, [x20, #0x40]
1006c3f34:     	ldr	x8, [x20]
1006c3f38:     	add	x8, x8, #0x1
1006c3f3c:     	str	x8, [x20]
1006c3f40:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c3f44:     	add	x8, x8, #0x668
1006c3f48:     	adrp	x24, 0x1025d1000 <_global_constants+0x88>
1006c3f4c:     	ldr	x2, [x24, #0x998]
1006c3f50:     	ldp	x1, x4, [x8]
1006c3f54:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006c3f58:     	add	x27, x27, #0xf78
1006c3f5c:     	ldr	x5, [x27, #0x10]
1006c3f60:     	mov	w8, #0xd                ; =13
1006c3f64:     	str	w8, [x20, #0x28]
1006c3f68:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c3f6c:     	ldr	x3, [x3, #0x388]
1006c3f70:     	mov	x0, x19
1006c3f74:     	bl	0x102410ab0 <_IMPORT_MODULE5>
1006c3f78:     	mov	x22, x0
1006c3f7c:     	str	x19, [sp, #0x90]
1006c3f80:     	cbz	x0, 0x1006c4054 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x230>
1006c3f84:     	ldr	x0, [x22, #0x8]
1006c3f88:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c3f8c:     	ldr	x25, [x25, #0x260]
1006c3f90:     	adrp	x21, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c3f94:     	cmp	x0, x25
1006c3f98:     	b.eq	0x1006c3fac <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x188>
1006c3f9c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c3fa0:     	ldr	x1, [x1, #0x260]
1006c3fa4:     	bl	0x102592e14 <dyld_stub_binder+0x102592e14>
1006c3fa8:     	cbz	w0, 0x1006c405c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x238>
1006c3fac:     	ldr	x2, [x24, #0x998]
1006c3fb0:     	ldr	x3, [x21, #0x678]
1006c3fb4:     	ldr	x4, [x27, #0x10]
1006c3fb8:     	mov	x0, x19
1006c3fbc:     	mov	x1, x22
1006c3fc0:     	bl	0x10256e2bc <_IMPORT_NAME_OR_MODULE>
1006c3fc4:     	ldr	x8, [x22]
1006c3fc8:     	subs	x8, x8, #0x1
1006c3fcc:     	str	x8, [x22]
1006c3fd0:     	str	x0, [sp, #0x98]
1006c3fd4:     	b.eq	0x1006c4080 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x25c>
1006c3fd8:     	cbz	x0, 0x1006c4098 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x274>
1006c3fdc:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c3fe0:     	add	x8, x8, #0x680
1006c3fe4:     	ldr	x2, [x24, #0x998]
1006c3fe8:     	ldp	x1, x4, [x8]
1006c3fec:     	ldr	x5, [x27, #0x10]
1006c3ff0:     	mov	w8, #0xe                ; =14
1006c3ff4:     	str	w8, [x20, #0x28]
1006c3ff8:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c3ffc:     	ldr	x3, [x3, #0x388]
1006c4000:     	mov	x0, x19
1006c4004:     	bl	0x102410ab0 <_IMPORT_MODULE5>
1006c4008:     	mov	x22, x0
1006c400c:     	cbz	x0, 0x1006c44c8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x6a4>
1006c4010:     	ldr	x0, [x22, #0x8]
1006c4014:     	adrp	x23, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c4018:     	cmp	x0, x25
1006c401c:     	b.eq	0x1006c4030 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x20c>
1006c4020:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c4024:     	ldr	x1, [x1, #0x260]
1006c4028:     	bl	0x102592e14 <dyld_stub_binder+0x102592e14>
1006c402c:     	cbz	w0, 0x1006c4504 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x6e0>
1006c4030:     	ldr	x2, [x24, #0x998]
1006c4034:     	ldr	x3, [x23, #0x690]
1006c4038:     	ldr	x4, [x27, #0x10]
1006c403c:     	mov	x0, x19
1006c4040:     	mov	x1, x22
1006c4044:     	bl	0x10256e2bc <_IMPORT_NAME_OR_MODULE>
1006c4048:     	str	x0, [sp, #0x88]
1006c404c:     	cbnz	x0, 0x1006c451c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x6f8>
1006c4050:     	b	0x1006c4698 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x874>
1006c4054:     	str	xzr, [sp, #0x98]
1006c4058:     	b	0x1006c40a0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x27c>
1006c405c:     	ldr	x2, [x21, #0x678]
1006c4060:     	mov	x0, x19
1006c4064:     	mov	x1, x22
1006c4068:     	bl	0x102410b54 <_IMPORT_NAME_FROM_MODULE>
1006c406c:     	ldr	x8, [x22]
1006c4070:     	subs	x8, x8, #0x1
1006c4074:     	str	x8, [x22]
1006c4078:     	str	x0, [sp, #0x98]
1006c407c:     	b.ne	0x1006c3fd8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1b4>
1006c4080:     	ldr	x8, [x22, #0x8]
1006c4084:     	ldr	x8, [x8, #0x30]
1006c4088:     	mov	x0, x22
1006c408c:     	blr	x8
1006c4090:     	ldr	x0, [sp, #0x98]
1006c4094:     	cbnz	x0, 0x1006c3fdc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1b8>
1006c4098:     	str	xzr, [sp, #0x98]
1006c409c:     	mov	x22, #0x0               ; =0
1006c40a0:     	mov	x28, #0x0               ; =0
1006c40a4:     	mov	x21, #0x0               ; =0
1006c40a8:     	mov	x27, #0x0               ; =0
1006c40ac:     	mov	x26, #0x0               ; =0
1006c40b0:     	mov	x9, #0x0                ; =0
1006c40b4:     	mov	x10, #0x0               ; =0
1006c40b8:     	str	xzr, [sp, #0x88]
1006c40bc:     	ldr	q0, [x19, #0x60]
1006c40c0:     	stur	q0, [x29, #-0xa0]
1006c40c4:     	ldr	x8, [x19, #0x70]
1006c40c8:     	stur	x8, [x29, #-0x90]
1006c40cc:     	stp	xzr, xzr, [x19, #0x68]
1006c40d0:     	str	xzr, [x19, #0x60]
1006c40d4:     	mov	w25, #0xd               ; =13
1006c40d8:     	ldur	x24, [x29, #-0x90]
1006c40dc:     	cbz	x24, 0x1006c4130 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x30c>
1006c40e0:     	ldr	x8, [x24, #0x18]
1006c40e4:     	cmp	x8, x20
1006c40e8:     	b.eq	0x1006c41a8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x384>
1006c40ec:     	mov	x19, x22
1006c40f0:     	mov	x22, x28
1006c40f4:     	mov	x28, x21
1006c40f8:     	mov	x21, x27
1006c40fc:     	mov	x27, x26
1006c4100:     	mov	x26, x10
1006c4104:     	mov	x23, x9
1006c4108:     	mov	x0, x20
1006c410c:     	mov	x1, x25
1006c4110:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006c4114:     	str	x24, [x0, #0x10]
1006c4118:     	ldr	x8, [x24]
1006c411c:     	add	x8, x8, #0x1
1006c4120:     	str	x8, [x24]
1006c4124:     	ldur	x8, [x29, #-0x90]
1006c4128:     	cbnz	x8, 0x1006c4160 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x33c>
1006c412c:     	b	0x1006c4188 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x364>
1006c4130:     	mov	x19, x22
1006c4134:     	mov	x22, x28
1006c4138:     	mov	x28, x21
1006c413c:     	mov	x21, x27
1006c4140:     	mov	x27, x26
1006c4144:     	mov	x26, x10
1006c4148:     	mov	x23, x9
1006c414c:     	mov	x0, x20
1006c4150:     	mov	x1, x25
1006c4154:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006c4158:     	ldur	x8, [x29, #-0x90]
1006c415c:     	cbz	x8, 0x1006c4188 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x364>
1006c4160:     	ldr	x9, [x8]
1006c4164:     	subs	x9, x9, #0x1
1006c4168:     	str	x9, [x8]
1006c416c:     	b.ne	0x1006c4188 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x364>
1006c4170:     	ldr	x9, [x8, #0x8]
1006c4174:     	ldr	x9, [x9, #0x30]
1006c4178:     	mov	x24, x0
1006c417c:     	mov	x0, x8
1006c4180:     	blr	x9
1006c4184:     	mov	x0, x24
1006c4188:     	stur	x0, [x29, #-0x90]
1006c418c:     	mov	x9, x23
1006c4190:     	mov	x10, x26
1006c4194:     	mov	x26, x27
1006c4198:     	mov	x27, x21
1006c419c:     	mov	x21, x28
1006c41a0:     	mov	x28, x22
1006c41a4:     	mov	x22, x19
1006c41a8:     	mov	x19, x22
1006c41ac:     	stp	x28, x22, [sp, #0x38]
1006c41b0:     	mov	x22, x28
1006c41b4:     	mov	x28, x21
1006c41b8:     	stp	x27, x21, [sp, #0x28]
1006c41bc:     	mov	x21, x27
1006c41c0:     	mov	x27, x26
1006c41c4:     	stp	x9, x26, [sp, #0x18]
1006c41c8:     	mov	x23, x9
1006c41cc:     	mov	x26, x10
1006c41d0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006c41d4:     	add	x1, x1, #0xba9
1006c41d8:     	ldr	x25, [sp, #0x88]
1006c41dc:     	stp	x25, x10, [sp, #0x8]
1006c41e0:     	ldr	x8, [sp, #0x98]
1006c41e4:     	str	x8, [sp]
1006c41e8:     	mov	x0, x20
1006c41ec:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006c41f0:     	adrp	x24, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c41f4:     	ldr	x0, [x24, #0x618]
1006c41f8:     	cmp	x20, x0
1006c41fc:     	b.ne	0x1006c4220 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x3fc>
1006c4200:     	ldr	x8, [x0]
1006c4204:     	subs	x8, x8, #0x1
1006c4208:     	str	x8, [x0]
1006c420c:     	b.ne	0x1006c421c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x3f8>
1006c4210:     	ldr	x8, [x0, #0x8]
1006c4214:     	ldr	x8, [x8, #0x30]
1006c4218:     	blr	x8
1006c421c:     	str	xzr, [x24, #0x618]
1006c4220:     	ldr	x8, [sp, #0x90]
1006c4224:     	ldr	x8, [x8, #0x38]
1006c4228:     	ldr	x9, [x8, #0x8]
1006c422c:     	ldp	x20, x9, [x9, #0x28]
1006c4230:     	str	x9, [x8, #0x8]
1006c4234:     	mov	w8, #-0x1               ; =-1
1006c4238:     	str	w8, [x20, #0x40]
1006c423c:     	ldr	x0, [x20, #0x10]
1006c4240:     	cbz	x0, 0x1006c4258 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x434>
1006c4244:     	str	xzr, [x20, #0x10]
1006c4248:     	ldr	x8, [x0]
1006c424c:     	subs	x8, x8, #0x1
1006c4250:     	str	x8, [x0]
1006c4254:     	b.eq	0x1006c44a8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x684>
1006c4258:     	ldr	x8, [x20]
1006c425c:     	subs	x8, x8, #0x1
1006c4260:     	str	x8, [x20]
1006c4264:     	b.ne	0x1006c4278 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x454>
1006c4268:     	ldr	x8, [x20, #0x8]
1006c426c:     	ldr	x8, [x8, #0x30]
1006c4270:     	mov	x0, x20
1006c4274:     	blr	x8
1006c4278:     	str	xzr, [x20, #0x88]
1006c427c:     	ldur	q0, [x29, #-0xa0]
1006c4280:     	str	q0, [sp, #0xa0]
1006c4284:     	ldur	x8, [x29, #-0x90]
1006c4288:     	str	x8, [sp, #0xb0]
1006c428c:     	stp	xzr, xzr, [x29, #-0xa0]
1006c4290:     	stur	xzr, [x29, #-0x90]
1006c4294:     	ldr	x0, [sp, #0x98]
1006c4298:     	cbz	x0, 0x1006c42b8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x494>
1006c429c:     	ldr	x8, [x0]
1006c42a0:     	subs	x8, x8, #0x1
1006c42a4:     	str	x8, [x0]
1006c42a8:     	b.ne	0x1006c42b8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x494>
1006c42ac:     	ldr	x8, [x0, #0x8]
1006c42b0:     	ldr	x8, [x8, #0x30]
1006c42b4:     	blr	x8
1006c42b8:     	cbz	x25, 0x1006c42dc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x4b8>
1006c42bc:     	ldr	x8, [x25]
1006c42c0:     	subs	x8, x8, #0x1
1006c42c4:     	str	x8, [x25]
1006c42c8:     	b.ne	0x1006c42dc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x4b8>
1006c42cc:     	ldr	x8, [x25, #0x8]
1006c42d0:     	ldr	x8, [x8, #0x30]
1006c42d4:     	mov	x0, x25
1006c42d8:     	blr	x8
1006c42dc:     	cbz	x26, 0x1006c4300 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x4dc>
1006c42e0:     	ldr	x8, [x26]
1006c42e4:     	subs	x8, x8, #0x1
1006c42e8:     	str	x8, [x26]
1006c42ec:     	b.ne	0x1006c4300 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x4dc>
1006c42f0:     	ldr	x8, [x26, #0x8]
1006c42f4:     	ldr	x8, [x8, #0x30]
1006c42f8:     	mov	x0, x26
1006c42fc:     	blr	x8
1006c4300:     	cbz	x23, 0x1006c4324 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x500>
1006c4304:     	ldr	x8, [x23]
1006c4308:     	subs	x8, x8, #0x1
1006c430c:     	str	x8, [x23]
1006c4310:     	b.ne	0x1006c4324 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x500>
1006c4314:     	ldr	x8, [x23, #0x8]
1006c4318:     	ldr	x8, [x8, #0x30]
1006c431c:     	mov	x0, x23
1006c4320:     	blr	x8
1006c4324:     	cbz	x27, 0x1006c4348 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x524>
1006c4328:     	ldr	x8, [x27]
1006c432c:     	subs	x8, x8, #0x1
1006c4330:     	str	x8, [x27]
1006c4334:     	b.ne	0x1006c4348 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x524>
1006c4338:     	ldr	x8, [x27, #0x8]
1006c433c:     	ldr	x8, [x8, #0x30]
1006c4340:     	mov	x0, x27
1006c4344:     	blr	x8
1006c4348:     	cbz	x21, 0x1006c436c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x548>
1006c434c:     	ldr	x8, [x21]
1006c4350:     	subs	x8, x8, #0x1
1006c4354:     	str	x8, [x21]
1006c4358:     	b.ne	0x1006c436c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x548>
1006c435c:     	ldr	x8, [x21, #0x8]
1006c4360:     	ldr	x8, [x8, #0x30]
1006c4364:     	mov	x0, x21
1006c4368:     	blr	x8
1006c436c:     	cbz	x28, 0x1006c4390 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x56c>
1006c4370:     	ldr	x8, [x28]
1006c4374:     	subs	x8, x8, #0x1
1006c4378:     	str	x8, [x28]
1006c437c:     	b.ne	0x1006c4390 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x56c>
1006c4380:     	ldr	x8, [x28, #0x8]
1006c4384:     	ldr	x8, [x8, #0x30]
1006c4388:     	mov	x0, x28
1006c438c:     	blr	x8
1006c4390:     	cbz	x22, 0x1006c43b4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x590>
1006c4394:     	ldr	x8, [x22]
1006c4398:     	subs	x8, x8, #0x1
1006c439c:     	str	x8, [x22]
1006c43a0:     	b.ne	0x1006c43b4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x590>
1006c43a4:     	ldr	x8, [x22, #0x8]
1006c43a8:     	ldr	x8, [x8, #0x30]
1006c43ac:     	mov	x0, x22
1006c43b0:     	blr	x8
1006c43b4:     	cbz	x19, 0x1006c43d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x5b4>
1006c43b8:     	ldr	x8, [x19]
1006c43bc:     	subs	x8, x8, #0x1
1006c43c0:     	str	x8, [x19]
1006c43c4:     	b.ne	0x1006c43d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x5b4>
1006c43c8:     	ldr	x8, [x19, #0x8]
1006c43cc:     	ldr	x8, [x8, #0x30]
1006c43d0:     	mov	x0, x19
1006c43d4:     	blr	x8
1006c43d8:     	ldr	q0, [sp, #0xa0]
1006c43dc:     	stur	q0, [x29, #-0xa0]
1006c43e0:     	ldr	x8, [sp, #0xb0]
1006c43e4:     	stur	x8, [x29, #-0x90]
1006c43e8:     	ldr	x9, [sp, #0x90]
1006c43ec:     	ldp	x0, x20, [x9, #0x60]
1006c43f0:     	ldr	x22, [x9, #0x70]
1006c43f4:     	ldur	q0, [x29, #-0xa0]
1006c43f8:     	str	q0, [x9, #0x60]
1006c43fc:     	str	x8, [x9, #0x70]
1006c4400:     	cbz	x0, 0x1006c4420 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x5fc>
1006c4404:     	ldr	x8, [x0]
1006c4408:     	subs	x8, x8, #0x1
1006c440c:     	str	x8, [x0]
1006c4410:     	b.ne	0x1006c4420 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x5fc>
1006c4414:     	ldr	x8, [x0, #0x8]
1006c4418:     	ldr	x8, [x8, #0x30]
1006c441c:     	blr	x8
1006c4420:     	cbz	x20, 0x1006c4444 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x620>
1006c4424:     	ldr	x8, [x20]
1006c4428:     	subs	x8, x8, #0x1
1006c442c:     	str	x8, [x20]
1006c4430:     	b.ne	0x1006c4444 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x620>
1006c4434:     	ldr	x8, [x20, #0x8]
1006c4438:     	ldr	x8, [x8, #0x30]
1006c443c:     	mov	x0, x20
1006c4440:     	blr	x8
1006c4444:     	mov	x24, #0x0               ; =0
1006c4448:     	cbz	x22, 0x1006c446c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x648>
1006c444c:     	ldr	x8, [x22]
1006c4450:     	subs	x8, x8, #0x1
1006c4454:     	str	x8, [x22]
1006c4458:     	b.ne	0x1006c446c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x648>
1006c445c:     	ldr	x8, [x22, #0x8]
1006c4460:     	ldr	x8, [x8, #0x30]
1006c4464:     	mov	x0, x22
1006c4468:     	blr	x8
1006c446c:     	ldur	x8, [x29, #-0x60]
1006c4470:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c4474:     	ldr	x9, [x9, #0x10]
1006c4478:     	ldr	x9, [x9]
1006c447c:     	cmp	x9, x8
1006c4480:     	b.ne	0x1006c4fd0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x11ac>
1006c4484:     	mov	x0, x24
1006c4488:     	ldp	x29, x30, [sp, #0x160]
1006c448c:     	ldp	x20, x19, [sp, #0x150]
1006c4490:     	ldp	x22, x21, [sp, #0x140]
1006c4494:     	ldp	x24, x23, [sp, #0x130]
1006c4498:     	ldp	x26, x25, [sp, #0x120]
1006c449c:     	ldp	x28, x27, [sp, #0x110]
1006c44a0:     	add	sp, sp, #0x170
1006c44a4:     	ret
1006c44a8:     	ldr	x8, [x0, #0x8]
1006c44ac:     	ldr	x8, [x8, #0x30]
1006c44b0:     	blr	x8
1006c44b4:     	ldr	x8, [x20]
1006c44b8:     	subs	x8, x8, #0x1
1006c44bc:     	str	x8, [x20]
1006c44c0:     	b.ne	0x1006c4278 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x454>
1006c44c4:     	b	0x1006c4268 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x444>
1006c44c8:     	mov	x28, #0x0               ; =0
1006c44cc:     	mov	x21, #0x0               ; =0
1006c44d0:     	mov	x27, #0x0               ; =0
1006c44d4:     	mov	x26, #0x0               ; =0
1006c44d8:     	mov	x9, #0x0                ; =0
1006c44dc:     	mov	x10, #0x0               ; =0
1006c44e0:     	str	xzr, [sp, #0x88]
1006c44e4:     	ldr	q0, [x19, #0x60]
1006c44e8:     	stur	q0, [x29, #-0xa0]
1006c44ec:     	ldr	x8, [x19, #0x70]
1006c44f0:     	stur	x8, [x29, #-0x90]
1006c44f4:     	stp	xzr, xzr, [x19, #0x68]
1006c44f8:     	str	xzr, [x19, #0x60]
1006c44fc:     	mov	w25, #0xe               ; =14
1006c4500:     	b	0x1006c40d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x2b4>
1006c4504:     	ldr	x2, [x23, #0x690]
1006c4508:     	mov	x0, x19
1006c450c:     	mov	x1, x22
1006c4510:     	bl	0x102410b54 <_IMPORT_NAME_FROM_MODULE>
1006c4514:     	str	x0, [sp, #0x88]
1006c4518:     	cbz	x0, 0x1006c4698 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x874>
1006c451c:     	ldr	x0, [x22, #0x8]
1006c4520:     	adrp	x23, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c4524:     	cmp	x0, x25
1006c4528:     	b.eq	0x1006c453c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x718>
1006c452c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c4530:     	ldr	x1, [x1, #0x260]
1006c4534:     	bl	0x102592e14 <dyld_stub_binder+0x102592e14>
1006c4538:     	cbz	w0, 0x1006c4684 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x860>
1006c453c:     	ldr	x2, [x24, #0x998]
1006c4540:     	ldr	x3, [x23, #0x698]
1006c4544:     	ldr	x4, [x27, #0x10]
1006c4548:     	mov	x0, x19
1006c454c:     	mov	x1, x22
1006c4550:     	bl	0x10256e2bc <_IMPORT_NAME_OR_MODULE>
1006c4554:     	cbz	x0, 0x1006c4698 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x874>
1006c4558:     	mov	x23, x0
1006c455c:     	ldr	x8, [x22]
1006c4560:     	subs	x8, x8, #0x1
1006c4564:     	str	x8, [x22]
1006c4568:     	b.ne	0x1006c457c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x758>
1006c456c:     	ldr	x8, [x22, #0x8]
1006c4570:     	ldr	x8, [x8, #0x30]
1006c4574:     	mov	x0, x22
1006c4578:     	blr	x8
1006c457c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c4580:     	add	x8, x8, #0x6a0
1006c4584:     	ldr	x2, [x24, #0x998]
1006c4588:     	ldp	x1, x4, [x8]
1006c458c:     	ldr	x5, [x27, #0x10]
1006c4590:     	mov	w8, #0xf                ; =15
1006c4594:     	str	w8, [x20, #0x28]
1006c4598:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c459c:     	ldr	x3, [x3, #0x388]
1006c45a0:     	mov	x0, x19
1006c45a4:     	bl	0x102410ab0 <_IMPORT_MODULE5>
1006c45a8:     	mov	x22, x0
1006c45ac:     	cbz	x0, 0x1006c4718 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x8f4>
1006c45b0:     	ldr	x0, [x22, #0x8]
1006c45b4:     	adrp	x26, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c45b8:     	cmp	x0, x25
1006c45bc:     	b.eq	0x1006c45d0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x7ac>
1006c45c0:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c45c4:     	ldr	x1, [x1, #0x260]
1006c45c8:     	bl	0x102592e14 <dyld_stub_binder+0x102592e14>
1006c45cc:     	cbz	w0, 0x1006c474c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x928>
1006c45d0:     	ldr	x2, [x24, #0x998]
1006c45d4:     	ldr	x3, [x26, #0x6b0]
1006c45d8:     	ldr	x4, [x27, #0x10]
1006c45dc:     	mov	x0, x19
1006c45e0:     	mov	x1, x22
1006c45e4:     	bl	0x10256e2bc <_IMPORT_NAME_OR_MODULE>
1006c45e8:     	ldr	x8, [x22]
1006c45ec:     	subs	x8, x8, #0x1
1006c45f0:     	str	x8, [x22]
1006c45f4:     	str	x0, [sp, #0x80]
1006c45f8:     	b.ne	0x1006c4610 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x7ec>
1006c45fc:     	ldr	x8, [x22, #0x8]
1006c4600:     	ldr	x8, [x8, #0x30]
1006c4604:     	mov	x0, x22
1006c4608:     	blr	x8
1006c460c:     	ldr	x0, [sp, #0x80]
1006c4610:     	cbz	x0, 0x1006c4714 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x8f0>
1006c4614:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c4618:     	add	x8, x8, #0x6b8
1006c461c:     	ldr	x2, [x24, #0x998]
1006c4620:     	ldp	x1, x4, [x8]
1006c4624:     	ldr	x5, [x27, #0x10]
1006c4628:     	mov	w8, #0x10               ; =16
1006c462c:     	str	w8, [x20, #0x28]
1006c4630:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c4634:     	ldr	x3, [x3, #0x388]
1006c4638:     	mov	x0, x19
1006c463c:     	bl	0x102410ab0 <_IMPORT_MODULE5>
1006c4640:     	mov	x22, x0
1006c4644:     	cbz	x0, 0x1006c4774 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x950>
1006c4648:     	ldr	x0, [x22, #0x8]
1006c464c:     	adrp	x26, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c4650:     	cmp	x0, x25
1006c4654:     	b.eq	0x1006c4668 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x844>
1006c4658:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c465c:     	ldr	x1, [x1, #0x260]
1006c4660:     	bl	0x102592e14 <dyld_stub_binder+0x102592e14>
1006c4664:     	cbz	w0, 0x1006c4788 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x964>
1006c4668:     	ldr	x2, [x24, #0x998]
1006c466c:     	ldr	x3, [x26, #0x6c8]
1006c4670:     	ldr	x4, [x27, #0x10]
1006c4674:     	mov	x0, x19
1006c4678:     	mov	x1, x22
1006c467c:     	bl	0x10256e2bc <_IMPORT_NAME_OR_MODULE>
1006c4680:     	b	0x1006c4798 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x974>
1006c4684:     	ldr	x2, [x23, #0x698]
1006c4688:     	mov	x0, x19
1006c468c:     	mov	x1, x22
1006c4690:     	bl	0x102410b54 <_IMPORT_NAME_FROM_MODULE>
1006c4694:     	cbnz	x0, 0x1006c4558 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x734>
1006c4698:     	ldr	q0, [x19, #0x60]
1006c469c:     	stur	q0, [x29, #-0xa0]
1006c46a0:     	ldr	x8, [x19, #0x70]
1006c46a4:     	stp	xzr, xzr, [x19, #0x68]
1006c46a8:     	str	xzr, [x19, #0x60]
1006c46ac:     	stur	x8, [x29, #-0x70]
1006c46b0:     	ldur	q0, [x29, #-0xa0]
1006c46b4:     	stur	q0, [x29, #-0x80]
1006c46b8:     	stp	xzr, xzr, [x29, #-0x98]
1006c46bc:     	stur	xzr, [x29, #-0xa0]
1006c46c0:     	ldr	x8, [x22]
1006c46c4:     	subs	x8, x8, #0x1
1006c46c8:     	str	x8, [x22]
1006c46cc:     	b.ne	0x1006c46e0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x8bc>
1006c46d0:     	ldr	x8, [x22, #0x8]
1006c46d4:     	ldr	x8, [x8, #0x30]
1006c46d8:     	mov	x0, x22
1006c46dc:     	blr	x8
1006c46e0:     	mov	x22, #0x0               ; =0
1006c46e4:     	mov	x28, #0x0               ; =0
1006c46e8:     	mov	x21, #0x0               ; =0
1006c46ec:     	mov	x27, #0x0               ; =0
1006c46f0:     	mov	x26, #0x0               ; =0
1006c46f4:     	mov	x9, #0x0                ; =0
1006c46f8:     	mov	x10, #0x0               ; =0
1006c46fc:     	ldur	q0, [x29, #-0x80]
1006c4700:     	stur	q0, [x29, #-0xa0]
1006c4704:     	ldur	x8, [x29, #-0x70]
1006c4708:     	stur	x8, [x29, #-0x90]
1006c470c:     	mov	w25, #0xe               ; =14
1006c4710:     	b	0x1006c40d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x2b4>
1006c4714:     	mov	x22, #0x0               ; =0
1006c4718:     	mov	x28, #0x0               ; =0
1006c471c:     	mov	x21, #0x0               ; =0
1006c4720:     	mov	x27, #0x0               ; =0
1006c4724:     	mov	x26, #0x0               ; =0
1006c4728:     	mov	x9, #0x0                ; =0
1006c472c:     	ldr	q0, [x19, #0x60]
1006c4730:     	stur	q0, [x29, #-0xa0]
1006c4734:     	ldr	x8, [x19, #0x70]
1006c4738:     	stur	x8, [x29, #-0x90]
1006c473c:     	stp	xzr, xzr, [x19, #0x68]
1006c4740:     	str	xzr, [x19, #0x60]
1006c4744:     	mov	w25, #0xf               ; =15
1006c4748:     	b	0x1006c4b4c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xd28>
1006c474c:     	ldr	x2, [x26, #0x6b0]
1006c4750:     	mov	x0, x19
1006c4754:     	mov	x1, x22
1006c4758:     	bl	0x102410b54 <_IMPORT_NAME_FROM_MODULE>
1006c475c:     	ldr	x8, [x22]
1006c4760:     	subs	x8, x8, #0x1
1006c4764:     	str	x8, [x22]
1006c4768:     	str	x0, [sp, #0x80]
1006c476c:     	b.ne	0x1006c4610 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x7ec>
1006c4770:     	b	0x1006c45fc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x7d8>
1006c4774:     	mov	x28, #0x0               ; =0
1006c4778:     	mov	x21, #0x0               ; =0
1006c477c:     	mov	x27, #0x0               ; =0
1006c4780:     	mov	x26, #0x0               ; =0
1006c4784:     	b	0x1006c4b2c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xd08>
1006c4788:     	ldr	x2, [x26, #0x6c8]
1006c478c:     	mov	x0, x19
1006c4790:     	mov	x1, x22
1006c4794:     	bl	0x102410b54 <_IMPORT_NAME_FROM_MODULE>
1006c4798:     	mov	x26, x0
1006c479c:     	ldr	x8, [x22]
1006c47a0:     	subs	x8, x8, #0x1
1006c47a4:     	str	x8, [x22]
1006c47a8:     	b.ne	0x1006c47bc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x998>
1006c47ac:     	ldr	x8, [x22, #0x8]
1006c47b0:     	ldr	x8, [x8, #0x30]
1006c47b4:     	mov	x0, x22
1006c47b8:     	blr	x8
1006c47bc:     	cbz	x26, 0x1006c4b1c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xcf8>
1006c47c0:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c47c4:     	ldr	x2, [x8, #0x6d0]
1006c47c8:     	mov	x0, x19
1006c47cc:     	ldr	x24, [sp, #0x80]
1006c47d0:     	mov	x1, x24
1006c47d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c47d8:     	mov	x22, x0
1006c47dc:     	cbz	x0, 0x1006c4b54 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xd30>
1006c47e0:     	mov	w25, #0x11              ; =17
1006c47e4:     	str	w25, [x20, #0x28]
1006c47e8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c47ec:     	ldr	x2, [x8, #0x6d8]
1006c47f0:     	mov	x0, x19
1006c47f4:     	mov	x1, x24
1006c47f8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006c47fc:     	cbz	x0, 0x1006c4b84 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xd60>
1006c4800:     	mov	x24, x0
1006c4804:     	str	w25, [x20, #0x28]
1006c4808:     	mov	x0, x19
1006c480c:     	mov	x1, x22
1006c4810:     	mov	x2, x24
1006c4814:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006c4818:     	mov	x27, x0
1006c481c:     	ldr	x8, [x22]
1006c4820:     	subs	x8, x8, #0x1
1006c4824:     	str	x8, [x22]
1006c4828:     	b.eq	0x1006c4bd8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xdb4>
1006c482c:     	ldr	x8, [x24]
1006c4830:     	subs	x8, x8, #0x1
1006c4834:     	str	x8, [x24]
1006c4838:     	b.eq	0x1006c4bf8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xdd4>
1006c483c:     	cbz	x27, 0x1006c4c0c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xde8>
1006c4840:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c4844:     	ldr	x2, [x8, #0x6e0]
1006c4848:     	mov	x0, x19
1006c484c:     	ldr	x21, [sp, #0x98]
1006c4850:     	mov	x1, x21
1006c4854:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c4858:     	mov	x22, x0
1006c485c:     	cbz	x0, 0x1006c4c34 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xe10>
1006c4860:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c4864:     	ldr	x2, [x8, #0x6e8]
1006c4868:     	mov	x0, x19
1006c486c:     	mov	x1, x21
1006c4870:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c4874:     	cbz	x0, 0x1006c4c58 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xe34>
1006c4878:     	mov	x24, x0
1006c487c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c4880:     	ldr	x2, [x8, #0x6f0]
1006c4884:     	mov	x0, x19
1006c4888:     	mov	x1, x26
1006c488c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c4890:     	cbz	x0, 0x1006c4c8c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xe68>
1006c4894:     	mov	x25, x0
1006c4898:     	str	x27, [sp, #0x78]
1006c489c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c48a0:     	ldr	x8, [x8, #0x6f8]
1006c48a4:     	mov	w9, #0x12               ; =18
1006c48a8:     	str	w9, [x20, #0x28]
1006c48ac:     	stp	x0, x8, [x29, #-0x80]
1006c48b0:     	sub	x2, x29, #0x80
1006c48b4:     	mov	x0, x19
1006c48b8:     	mov	x1, x24
1006c48bc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006c48c0:     	mov	x27, x0
1006c48c4:     	ldr	x8, [x24]
1006c48c8:     	subs	x8, x8, #0x1
1006c48cc:     	str	x8, [x24]
1006c48d0:     	b.eq	0x1006c4cf8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xed4>
1006c48d4:     	ldr	x8, [x25]
1006c48d8:     	subs	x8, x8, #0x1
1006c48dc:     	str	x8, [x25]
1006c48e0:     	b.eq	0x1006c4d18 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xef4>
1006c48e4:     	cbz	x27, 0x1006c4d2c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xf08>
1006c48e8:     	mov	x0, x19
1006c48ec:     	mov	w1, #0x1                ; =1
1006c48f0:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
1006c48f4:     	mov	x24, x0
1006c48f8:     	ldr	x8, [x0, #0x18]
1006c48fc:     	str	x27, [x8]
1006c4900:     	mov	w8, #0x12               ; =18
1006c4904:     	str	w8, [x20, #0x28]
1006c4908:     	mov	x0, x19
1006c490c:     	mov	x1, x22
1006c4910:     	mov	x2, x24
1006c4914:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006c4918:     	mov	x21, x0
1006c491c:     	ldr	x8, [x22]
1006c4920:     	subs	x8, x8, #0x1
1006c4924:     	str	x8, [x22]
1006c4928:     	b.eq	0x1006c4dac <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xf88>
1006c492c:     	ldr	x8, [x24]
1006c4930:     	subs	x8, x8, #0x1
1006c4934:     	str	x8, [x24]
1006c4938:     	ldr	x27, [sp, #0x78]
1006c493c:     	b.eq	0x1006c4dd0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xfac>
1006c4940:     	cbz	x21, 0x1006c4de4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xfc0>
1006c4944:     	bl	0x1006c5da0 <_module_var_accessor_backend$services$canvas_collaboration$host_identity$datetime>
1006c4948:     	cbz	x0, 0x1006c5138 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1314>
1006c494c:     	mov	x1, x0
1006c4950:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c4954:     	ldr	x2, [x8, #0x708]
1006c4958:     	mov	x0, x19
1006c495c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c4960:     	mov	x22, x0
1006c4964:     	cbz	x0, 0x1006c4df0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xfcc>
1006c4968:     	bl	0x1006c5ec4 <_module_var_accessor_backend$services$canvas_collaboration$host_identity$timezone>
1006c496c:     	cbz	x0, 0x1006c526c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1448>
1006c4970:     	mov	x1, x0
1006c4974:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c4978:     	ldr	x2, [x8, #0x718]
1006c497c:     	mov	x0, x19
1006c4980:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c4984:     	cbz	x0, 0x1006c4df8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xfd4>
1006c4988:     	mov	x24, x0
1006c498c:     	mov	w8, #0x13               ; =19
1006c4990:     	str	w8, [x20, #0x28]
1006c4994:     	mov	x0, x19
1006c4998:     	mov	x1, x22
1006c499c:     	mov	x2, x24
1006c49a0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006c49a4:     	mov	x28, x0
1006c49a8:     	ldr	x8, [x22]
1006c49ac:     	subs	x8, x8, #0x1
1006c49b0:     	str	x8, [x22]
1006c49b4:     	b.eq	0x1006c4e3c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1018>
1006c49b8:     	ldr	x8, [x24]
1006c49bc:     	subs	x8, x8, #0x1
1006c49c0:     	str	x8, [x24]
1006c49c4:     	b.eq	0x1006c4e5c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1038>
1006c49c8:     	cbz	x28, 0x1006c4e70 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x104c>
1006c49cc:     	mov	w22, #0x14              ; =20
1006c49d0:     	str	w22, [x20, #0x28]
1006c49d4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c49d8:     	ldr	x2, [x8, #0x720]
1006c49dc:     	mov	x0, x19
1006c49e0:     	ldr	x1, [sp, #0x98]
1006c49e4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006c49e8:     	cbz	x0, 0x1006c4e94 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1070>
1006c49ec:     	mov	x24, x0
1006c49f0:     	str	w22, [x20, #0x28]
1006c49f4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c49f8:     	ldr	x2, [x8, #0x728]
1006c49fc:     	mov	x0, x19
1006c4a00:     	mov	x1, x24
1006c4a04:     	str	x21, [sp, #0x70]
1006c4a08:     	mov	x3, x21
1006c4a0c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006c4a10:     	mov	x22, x0
1006c4a14:     	ldr	x8, [x24]
1006c4a18:     	subs	x8, x8, #0x1
1006c4a1c:     	str	x8, [x24]
1006c4a20:     	b.ne	0x1006c4a34 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xc10>
1006c4a24:     	ldr	x8, [x24, #0x8]
1006c4a28:     	ldr	x8, [x8, #0x30]
1006c4a2c:     	mov	x0, x24
1006c4a30:     	blr	x8
1006c4a34:     	cbz	x22, 0x1006c53d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b4>
1006c4a38:     	mov	w8, #0x14               ; =20
1006c4a3c:     	str	w8, [x20, #0x28]
1006c4a40:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c4a44:     	ldr	x2, [x8, #0x730]
1006c4a48:     	ldr	x0, [sp, #0x90]
1006c4a4c:     	mov	x1, x22
1006c4a50:     	ldr	x3, [sp, #0x70]
1006c4a54:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006c4a58:     	mov	x24, x0
1006c4a5c:     	ldr	x8, [x22]
1006c4a60:     	subs	x8, x8, #0x1
1006c4a64:     	str	x8, [x22]
1006c4a68:     	b.ne	0x1006c4a7c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xc58>
1006c4a6c:     	ldr	x8, [x22, #0x8]
1006c4a70:     	ldr	x8, [x8, #0x30]
1006c4a74:     	mov	x0, x22
1006c4a78:     	blr	x8
1006c4a7c:     	cbz	x24, 0x1006c53d4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b0>
1006c4a80:     	adrp	x25, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c4a84:     	ldr	x2, [x25, #0x738]
1006c4a88:     	ldr	x0, [sp, #0x90]
1006c4a8c:     	mov	x1, x24
1006c4a90:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c4a94:     	mov	x22, x0
1006c4a98:     	ldr	x8, [x24]
1006c4a9c:     	subs	x8, x8, #0x1
1006c4aa0:     	str	x8, [x24]
1006c4aa4:     	b.ne	0x1006c4ab8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xc94>
1006c4aa8:     	ldr	x8, [x24, #0x8]
1006c4aac:     	ldr	x8, [x8, #0x30]
1006c4ab0:     	mov	x0, x24
1006c4ab4:     	blr	x8
1006c4ab8:     	cbz	x22, 0x1006c53d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b4>
1006c4abc:     	mov	w24, #0x14              ; =20
1006c4ac0:     	str	w24, [x20, #0x28]
1006c4ac4:     	ldr	x2, [x25, #0x738]
1006c4ac8:     	ldr	x0, [sp, #0x90]
1006c4acc:     	ldr	x1, [sp, #0x78]
1006c4ad0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006c4ad4:     	cbz	x0, 0x1006c4eb8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1094>
1006c4ad8:     	mov	x25, x0
1006c4adc:     	str	w24, [x20, #0x28]
1006c4ae0:     	ldr	x0, [sp, #0x90]
1006c4ae4:     	mov	x1, x22
1006c4ae8:     	mov	x2, x25
1006c4aec:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006c4af0:     	mov	x24, x0
1006c4af4:     	ldr	x8, [x22]
1006c4af8:     	subs	x8, x8, #0x1
1006c4afc:     	str	x8, [x22]
1006c4b00:     	b.eq	0x1006c4efc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x10d8>
1006c4b04:     	ldr	x8, [x25]
1006c4b08:     	subs	x8, x8, #0x1
1006c4b0c:     	str	x8, [x25]
1006c4b10:     	b.eq	0x1006c4f1c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x10f8>
1006c4b14:     	cbnz	x24, 0x1006c4f30 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x110c>
1006c4b18:     	b	0x1006c53d4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b0>
1006c4b1c:     	mov	x22, #0x0               ; =0
1006c4b20:     	mov	x28, #0x0               ; =0
1006c4b24:     	mov	x21, #0x0               ; =0
1006c4b28:     	mov	x27, #0x0               ; =0
1006c4b2c:     	ldr	q0, [x19, #0x60]
1006c4b30:     	stur	q0, [x29, #-0xa0]
1006c4b34:     	ldr	x8, [x19, #0x70]
1006c4b38:     	stur	x8, [x29, #-0x90]
1006c4b3c:     	stp	xzr, xzr, [x19, #0x68]
1006c4b40:     	str	xzr, [x19, #0x60]
1006c4b44:     	mov	w25, #0x10              ; =16
1006c4b48:     	ldr	x9, [sp, #0x80]
1006c4b4c:     	mov	x10, x23
1006c4b50:     	b	0x1006c40d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x2b4>
1006c4b54:     	mov	x28, #0x0               ; =0
1006c4b58:     	mov	x21, #0x0               ; =0
1006c4b5c:     	mov	x27, #0x0               ; =0
1006c4b60:     	ldr	q0, [x19, #0x60]
1006c4b64:     	stur	q0, [x29, #-0xa0]
1006c4b68:     	ldr	x8, [x19, #0x70]
1006c4b6c:     	stur	x8, [x29, #-0x90]
1006c4b70:     	stp	xzr, xzr, [x19, #0x68]
1006c4b74:     	str	xzr, [x19, #0x60]
1006c4b78:     	mov	w25, #0x11              ; =17
1006c4b7c:     	mov	x9, x24
1006c4b80:     	b	0x1006c4b4c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xd28>
1006c4b84:     	ldr	q0, [x19, #0x60]
1006c4b88:     	stur	q0, [x29, #-0xa0]
1006c4b8c:     	ldr	x8, [x19, #0x70]
1006c4b90:     	stur	x8, [x29, #-0x90]
1006c4b94:     	stp	xzr, xzr, [x19, #0x68]
1006c4b98:     	str	xzr, [x19, #0x60]
1006c4b9c:     	ldr	x8, [x22]
1006c4ba0:     	subs	x8, x8, #0x1
1006c4ba4:     	str	x8, [x22]
1006c4ba8:     	b.ne	0x1006c4bbc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xd98>
1006c4bac:     	ldr	x8, [x22, #0x8]
1006c4bb0:     	ldr	x8, [x8, #0x30]
1006c4bb4:     	mov	x0, x22
1006c4bb8:     	blr	x8
1006c4bbc:     	mov	x10, x23
1006c4bc0:     	mov	x22, #0x0               ; =0
1006c4bc4:     	mov	x28, #0x0               ; =0
1006c4bc8:     	mov	x21, #0x0               ; =0
1006c4bcc:     	mov	x27, #0x0               ; =0
1006c4bd0:     	ldr	x9, [sp, #0x80]
1006c4bd4:     	b	0x1006c40d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x2b4>
1006c4bd8:     	ldr	x8, [x22, #0x8]
1006c4bdc:     	ldr	x8, [x8, #0x30]
1006c4be0:     	mov	x0, x22
1006c4be4:     	blr	x8
1006c4be8:     	ldr	x8, [x24]
1006c4bec:     	subs	x8, x8, #0x1
1006c4bf0:     	str	x8, [x24]
1006c4bf4:     	b.ne	0x1006c483c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xa18>
1006c4bf8:     	ldr	x8, [x24, #0x8]
1006c4bfc:     	ldr	x8, [x8, #0x30]
1006c4c00:     	mov	x0, x24
1006c4c04:     	blr	x8
1006c4c08:     	cbnz	x27, 0x1006c4840 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xa1c>
1006c4c0c:     	mov	x22, #0x0               ; =0
1006c4c10:     	mov	x28, #0x0               ; =0
1006c4c14:     	mov	x21, #0x0               ; =0
1006c4c18:     	ldr	q0, [x19, #0x60]
1006c4c1c:     	stur	q0, [x29, #-0xa0]
1006c4c20:     	ldr	x8, [x19, #0x70]
1006c4c24:     	stur	x8, [x29, #-0x90]
1006c4c28:     	stp	xzr, xzr, [x19, #0x68]
1006c4c2c:     	str	xzr, [x19, #0x60]
1006c4c30:     	b	0x1006c4b48 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xd24>
1006c4c34:     	mov	x28, #0x0               ; =0
1006c4c38:     	mov	x21, #0x0               ; =0
1006c4c3c:     	ldr	q0, [x19, #0x60]
1006c4c40:     	stur	q0, [x29, #-0xa0]
1006c4c44:     	ldr	x8, [x19, #0x70]
1006c4c48:     	stur	x8, [x29, #-0x90]
1006c4c4c:     	stp	xzr, xzr, [x19, #0x68]
1006c4c50:     	str	xzr, [x19, #0x60]
1006c4c54:     	b	0x1006c4cf0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xecc>
1006c4c58:     	ldr	q0, [x19, #0x60]
1006c4c5c:     	stur	q0, [x29, #-0xa0]
1006c4c60:     	ldr	x8, [x19, #0x70]
1006c4c64:     	stur	x8, [x29, #-0x90]
1006c4c68:     	stp	xzr, xzr, [x19, #0x68]
1006c4c6c:     	str	xzr, [x19, #0x60]
1006c4c70:     	ldr	x8, [x22]
1006c4c74:     	subs	x8, x8, #0x1
1006c4c78:     	str	x8, [x22]
1006c4c7c:     	ldr	x9, [sp, #0x80]
1006c4c80:     	b.eq	0x1006c4d80 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xf5c>
1006c4c84:     	mov	x10, x23
1006c4c88:     	b	0x1006c4d98 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xf74>
1006c4c8c:     	ldr	q0, [x19, #0x60]
1006c4c90:     	stur	q0, [x29, #-0xa0]
1006c4c94:     	ldr	x8, [x19, #0x70]
1006c4c98:     	stur	x8, [x29, #-0x90]
1006c4c9c:     	stp	xzr, xzr, [x19, #0x68]
1006c4ca0:     	str	xzr, [x19, #0x60]
1006c4ca4:     	ldr	x8, [x22]
1006c4ca8:     	subs	x8, x8, #0x1
1006c4cac:     	str	x8, [x22]
1006c4cb0:     	b.ne	0x1006c4cc4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xea0>
1006c4cb4:     	ldr	x8, [x22, #0x8]
1006c4cb8:     	ldr	x8, [x8, #0x30]
1006c4cbc:     	mov	x0, x22
1006c4cc0:     	blr	x8
1006c4cc4:     	ldr	x8, [x24]
1006c4cc8:     	subs	x8, x8, #0x1
1006c4ccc:     	str	x8, [x24]
1006c4cd0:     	b.ne	0x1006c4ce4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xec0>
1006c4cd4:     	ldr	x8, [x24, #0x8]
1006c4cd8:     	ldr	x8, [x8, #0x30]
1006c4cdc:     	mov	x0, x24
1006c4ce0:     	blr	x8
1006c4ce4:     	mov	x22, #0x0               ; =0
1006c4ce8:     	mov	x28, #0x0               ; =0
1006c4cec:     	mov	x21, #0x0               ; =0
1006c4cf0:     	mov	w25, #0x12              ; =18
1006c4cf4:     	b	0x1006c4b48 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xd24>
1006c4cf8:     	ldr	x8, [x24, #0x8]
1006c4cfc:     	ldr	x8, [x8, #0x30]
1006c4d00:     	mov	x0, x24
1006c4d04:     	blr	x8
1006c4d08:     	ldr	x8, [x25]
1006c4d0c:     	subs	x8, x8, #0x1
1006c4d10:     	str	x8, [x25]
1006c4d14:     	b.ne	0x1006c48e4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xac0>
1006c4d18:     	ldr	x8, [x25, #0x8]
1006c4d1c:     	ldr	x8, [x8, #0x30]
1006c4d20:     	mov	x0, x25
1006c4d24:     	blr	x8
1006c4d28:     	cbnz	x27, 0x1006c48e8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xac4>
1006c4d2c:     	ldr	q0, [x19, #0x60]
1006c4d30:     	stur	q0, [x29, #-0xa0]
1006c4d34:     	ldr	x8, [x19, #0x70]
1006c4d38:     	stur	x8, [x29, #-0x90]
1006c4d3c:     	stp	xzr, xzr, [x19, #0x68]
1006c4d40:     	str	xzr, [x19, #0x60]
1006c4d44:     	ldr	x8, [x22]
1006c4d48:     	subs	x8, x8, #0x1
1006c4d4c:     	str	x8, [x22]
1006c4d50:     	b.ne	0x1006c4d64 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xf40>
1006c4d54:     	ldr	x8, [x22, #0x8]
1006c4d58:     	ldr	x8, [x8, #0x30]
1006c4d5c:     	mov	x0, x22
1006c4d60:     	blr	x8
1006c4d64:     	mov	x22, #0x0               ; =0
1006c4d68:     	mov	x28, #0x0               ; =0
1006c4d6c:     	mov	x21, #0x0               ; =0
1006c4d70:     	mov	w25, #0x12              ; =18
1006c4d74:     	ldp	x27, x9, [sp, #0x78]
1006c4d78:     	mov	x10, x23
1006c4d7c:     	b	0x1006c40d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x2b4>
1006c4d80:     	ldr	x8, [x22, #0x8]
1006c4d84:     	ldr	x8, [x8, #0x30]
1006c4d88:     	mov	x0, x22
1006c4d8c:     	blr	x8
1006c4d90:     	mov	x10, x23
1006c4d94:     	ldr	x9, [sp, #0x80]
1006c4d98:     	mov	x22, #0x0               ; =0
1006c4d9c:     	mov	x28, #0x0               ; =0
1006c4da0:     	mov	x21, #0x0               ; =0
1006c4da4:     	mov	w25, #0x12              ; =18
1006c4da8:     	b	0x1006c40d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x2b4>
1006c4dac:     	ldr	x8, [x22, #0x8]
1006c4db0:     	ldr	x8, [x8, #0x30]
1006c4db4:     	mov	x0, x22
1006c4db8:     	blr	x8
1006c4dbc:     	ldr	x8, [x24]
1006c4dc0:     	subs	x8, x8, #0x1
1006c4dc4:     	str	x8, [x24]
1006c4dc8:     	ldr	x27, [sp, #0x78]
1006c4dcc:     	b.ne	0x1006c4940 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xb1c>
1006c4dd0:     	ldr	x8, [x24, #0x8]
1006c4dd4:     	ldr	x8, [x8, #0x30]
1006c4dd8:     	mov	x0, x24
1006c4ddc:     	blr	x8
1006c4de0:     	cbnz	x21, 0x1006c4944 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xb20>
1006c4de4:     	mov	x22, #0x0               ; =0
1006c4de8:     	mov	x28, #0x0               ; =0
1006c4dec:     	b	0x1006c4c3c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xe18>
1006c4df0:     	mov	x28, #0x0               ; =0
1006c4df4:     	b	0x1006c4e74 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1050>
1006c4df8:     	ldr	q0, [x19, #0x60]
1006c4dfc:     	stur	q0, [x29, #-0xa0]
1006c4e00:     	ldr	x8, [x19, #0x70]
1006c4e04:     	stur	x8, [x29, #-0x90]
1006c4e08:     	stp	xzr, xzr, [x19, #0x68]
1006c4e0c:     	str	xzr, [x19, #0x60]
1006c4e10:     	ldr	x8, [x22]
1006c4e14:     	subs	x8, x8, #0x1
1006c4e18:     	str	x8, [x22]
1006c4e1c:     	b.ne	0x1006c4e30 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x100c>
1006c4e20:     	ldr	x8, [x22, #0x8]
1006c4e24:     	ldr	x8, [x8, #0x30]
1006c4e28:     	mov	x0, x22
1006c4e2c:     	blr	x8
1006c4e30:     	mov	x22, #0x0               ; =0
1006c4e34:     	mov	x28, #0x0               ; =0
1006c4e38:     	b	0x1006c4e8c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1068>
1006c4e3c:     	ldr	x8, [x22, #0x8]
1006c4e40:     	ldr	x8, [x8, #0x30]
1006c4e44:     	mov	x0, x22
1006c4e48:     	blr	x8
1006c4e4c:     	ldr	x8, [x24]
1006c4e50:     	subs	x8, x8, #0x1
1006c4e54:     	str	x8, [x24]
1006c4e58:     	b.ne	0x1006c49c8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xba4>
1006c4e5c:     	ldr	x8, [x24, #0x8]
1006c4e60:     	ldr	x8, [x8, #0x30]
1006c4e64:     	mov	x0, x24
1006c4e68:     	blr	x8
1006c4e6c:     	cbnz	x28, 0x1006c49cc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xba8>
1006c4e70:     	mov	x22, #0x0               ; =0
1006c4e74:     	ldr	q0, [x19, #0x60]
1006c4e78:     	stur	q0, [x29, #-0xa0]
1006c4e7c:     	ldr	x8, [x19, #0x70]
1006c4e80:     	stur	x8, [x29, #-0x90]
1006c4e84:     	stp	xzr, xzr, [x19, #0x68]
1006c4e88:     	str	xzr, [x19, #0x60]
1006c4e8c:     	mov	w25, #0x13              ; =19
1006c4e90:     	b	0x1006c4b48 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xd24>
1006c4e94:     	mov	x22, #0x0               ; =0
1006c4e98:     	ldr	q0, [x19, #0x60]
1006c4e9c:     	stur	q0, [x29, #-0xa0]
1006c4ea0:     	ldr	x8, [x19, #0x70]
1006c4ea4:     	stur	x8, [x29, #-0x90]
1006c4ea8:     	stp	xzr, xzr, [x19, #0x68]
1006c4eac:     	str	xzr, [x19, #0x60]
1006c4eb0:     	mov	w25, #0x14              ; =20
1006c4eb4:     	b	0x1006c4d74 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xf50>
1006c4eb8:     	ldr	x9, [sp, #0x90]
1006c4ebc:     	ldr	q0, [x9, #0x60]
1006c4ec0:     	stur	q0, [x29, #-0xa0]
1006c4ec4:     	ldr	x8, [x9, #0x70]
1006c4ec8:     	stur	x8, [x29, #-0x90]
1006c4ecc:     	stp	xzr, xzr, [x9, #0x68]
1006c4ed0:     	str	xzr, [x9, #0x60]
1006c4ed4:     	ldr	x8, [x22]
1006c4ed8:     	subs	x8, x8, #0x1
1006c4edc:     	str	x8, [x22]
1006c4ee0:     	b.ne	0x1006c4ef4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x10d0>
1006c4ee4:     	ldr	x8, [x22, #0x8]
1006c4ee8:     	ldr	x8, [x8, #0x30]
1006c4eec:     	mov	x0, x22
1006c4ef0:     	blr	x8
1006c4ef4:     	mov	x22, #0x0               ; =0
1006c4ef8:     	b	0x1006c53f4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15d0>
1006c4efc:     	ldr	x8, [x22, #0x8]
1006c4f00:     	ldr	x8, [x8, #0x30]
1006c4f04:     	mov	x0, x22
1006c4f08:     	blr	x8
1006c4f0c:     	ldr	x8, [x25]
1006c4f10:     	subs	x8, x8, #0x1
1006c4f14:     	str	x8, [x25]
1006c4f18:     	b.ne	0x1006c4b14 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xcf0>
1006c4f1c:     	ldr	x8, [x25, #0x8]
1006c4f20:     	ldr	x8, [x8, #0x30]
1006c4f24:     	mov	x0, x25
1006c4f28:     	blr	x8
1006c4f2c:     	cbz	x24, 0x1006c53d4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b0>
1006c4f30:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c4f34:     	ldr	x2, [x8, #0x740]
1006c4f38:     	ldr	x0, [sp, #0x90]
1006c4f3c:     	mov	x1, x24
1006c4f40:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c4f44:     	mov	x22, x0
1006c4f48:     	ldr	x8, [x24]
1006c4f4c:     	subs	x8, x8, #0x1
1006c4f50:     	str	x8, [x24]
1006c4f54:     	b.ne	0x1006c4f68 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1144>
1006c4f58:     	ldr	x8, [x24, #0x8]
1006c4f5c:     	ldr	x8, [x8, #0x30]
1006c4f60:     	mov	x0, x24
1006c4f64:     	blr	x8
1006c4f68:     	cbz	x22, 0x1006c53d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b4>
1006c4f6c:     	mov	w8, #0x15               ; =21
1006c4f70:     	str	w8, [x20, #0x28]
1006c4f74:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c4f78:     	ldr	x2, [x8, #0x748]
1006c4f7c:     	ldp	x0, x1, [sp, #0x90]
1006c4f80:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006c4f84:     	cbz	x0, 0x1006c50f0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x12cc>
1006c4f88:     	mov	x25, x0
1006c4f8c:     	mov	w8, #0x14               ; =20
1006c4f90:     	str	w8, [x20, #0x28]
1006c4f94:     	ldr	x0, [sp, #0x90]
1006c4f98:     	mov	x1, x22
1006c4f9c:     	mov	x2, x25
1006c4fa0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006c4fa4:     	mov	x24, x0
1006c4fa8:     	ldr	x8, [x22]
1006c4fac:     	subs	x8, x8, #0x1
1006c4fb0:     	str	x8, [x22]
1006c4fb4:     	b.eq	0x1006c4fd4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x11b0>
1006c4fb8:     	ldr	x8, [x25]
1006c4fbc:     	subs	x8, x8, #0x1
1006c4fc0:     	str	x8, [x25]
1006c4fc4:     	b.eq	0x1006c4ff4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x11d0>
1006c4fc8:     	cbnz	x24, 0x1006c5008 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x11e4>
1006c4fcc:     	b	0x1006c53d4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b0>
1006c4fd0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
1006c4fd4:     	ldr	x8, [x22, #0x8]
1006c4fd8:     	ldr	x8, [x8, #0x30]
1006c4fdc:     	mov	x0, x22
1006c4fe0:     	blr	x8
1006c4fe4:     	ldr	x8, [x25]
1006c4fe8:     	subs	x8, x8, #0x1
1006c4fec:     	str	x8, [x25]
1006c4ff0:     	b.ne	0x1006c4fc8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x11a4>
1006c4ff4:     	ldr	x8, [x25, #0x8]
1006c4ff8:     	ldr	x8, [x8, #0x30]
1006c4ffc:     	mov	x0, x25
1006c5000:     	blr	x8
1006c5004:     	cbz	x24, 0x1006c53d4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b0>
1006c5008:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c500c:     	ldr	x2, [x8, #0x750]
1006c5010:     	ldr	x0, [sp, #0x90]
1006c5014:     	mov	x1, x24
1006c5018:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c501c:     	mov	x22, x0
1006c5020:     	ldr	x8, [x24]
1006c5024:     	subs	x8, x8, #0x1
1006c5028:     	str	x8, [x24]
1006c502c:     	b.ne	0x1006c5040 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x121c>
1006c5030:     	ldr	x8, [x24, #0x8]
1006c5034:     	ldr	x8, [x8, #0x30]
1006c5038:     	mov	x0, x24
1006c503c:     	blr	x8
1006c5040:     	cbz	x22, 0x1006c53d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b4>
1006c5044:     	bl	0x1006c5fe8 <_module_var_accessor_backend$services$canvas_collaboration$host_identity$timedelta>
1006c5048:     	cbz	x0, 0x1006c58e4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1ac0>
1006c504c:     	mov	x1, x0
1006c5050:     	mov	w8, #0x15               ; =21
1006c5054:     	str	w8, [x20, #0x28]
1006c5058:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c505c:     	add	x8, x8, #0x760
1006c5060:     	ldp	x9, x3, [x8]
1006c5064:     	add	x2, x9, #0x18
1006c5068:     	ldr	x0, [sp, #0x90]
1006c506c:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
1006c5070:     	cbz	x0, 0x1006c50f0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x12cc>
1006c5074:     	mov	x25, x0
1006c5078:     	mov	x0, x28
1006c507c:     	mov	x1, x25
1006c5080:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
1006c5084:     	mov	x24, x0
1006c5088:     	ldr	x8, [x25]
1006c508c:     	subs	x8, x8, #0x1
1006c5090:     	str	x8, [x25]
1006c5094:     	b.ne	0x1006c50a8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1284>
1006c5098:     	ldr	x8, [x25, #0x8]
1006c509c:     	ldr	x8, [x8, #0x30]
1006c50a0:     	mov	x0, x25
1006c50a4:     	blr	x8
1006c50a8:     	cbz	x24, 0x1006c50f0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x12cc>
1006c50ac:     	mov	w8, #0x14               ; =20
1006c50b0:     	str	w8, [x20, #0x28]
1006c50b4:     	ldr	x0, [sp, #0x90]
1006c50b8:     	mov	x1, x22
1006c50bc:     	mov	x2, x24
1006c50c0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006c50c4:     	mov	x25, x0
1006c50c8:     	ldr	x8, [x22]
1006c50cc:     	subs	x8, x8, #0x1
1006c50d0:     	str	x8, [x22]
1006c50d4:     	b.eq	0x1006c5150 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x132c>
1006c50d8:     	ldr	x8, [x24]
1006c50dc:     	subs	x8, x8, #0x1
1006c50e0:     	str	x8, [x24]
1006c50e4:     	b.eq	0x1006c5170 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x134c>
1006c50e8:     	cbnz	x25, 0x1006c5184 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1360>
1006c50ec:     	b	0x1006c53d4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b0>
1006c50f0:     	ldr	x9, [sp, #0x90]
1006c50f4:     	ldr	q0, [x9, #0x60]
1006c50f8:     	stur	q0, [x29, #-0xa0]
1006c50fc:     	ldr	x8, [x9, #0x70]
1006c5100:     	stur	x8, [x29, #-0x90]
1006c5104:     	stp	xzr, xzr, [x9, #0x68]
1006c5108:     	str	xzr, [x9, #0x60]
1006c510c:     	ldr	x8, [x22]
1006c5110:     	subs	x8, x8, #0x1
1006c5114:     	str	x8, [x22]
1006c5118:     	b.ne	0x1006c512c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1308>
1006c511c:     	ldr	x8, [x22, #0x8]
1006c5120:     	ldr	x8, [x8, #0x30]
1006c5124:     	mov	x0, x22
1006c5128:     	blr	x8
1006c512c:     	mov	x22, #0x0               ; =0
1006c5130:     	mov	w25, #0x15              ; =21
1006c5134:     	b	0x1006c53f8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15d4>
1006c5138:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c513c:     	ldr	x2, [x8, #0x700]
1006c5140:     	sub	x1, x29, #0xa0
1006c5144:     	mov	x0, x19
1006c5148:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006c514c:     	b	0x1006c4e30 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x100c>
1006c5150:     	ldr	x8, [x22, #0x8]
1006c5154:     	ldr	x8, [x8, #0x30]
1006c5158:     	mov	x0, x22
1006c515c:     	blr	x8
1006c5160:     	ldr	x8, [x24]
1006c5164:     	subs	x8, x8, #0x1
1006c5168:     	str	x8, [x24]
1006c516c:     	b.ne	0x1006c50e8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x12c4>
1006c5170:     	ldr	x8, [x24, #0x8]
1006c5174:     	ldr	x8, [x8, #0x30]
1006c5178:     	mov	x0, x24
1006c517c:     	blr	x8
1006c5180:     	cbz	x25, 0x1006c53d4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b0>
1006c5184:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c5188:     	ldr	x2, [x8, #0x770]
1006c518c:     	ldr	x0, [sp, #0x90]
1006c5190:     	mov	x1, x25
1006c5194:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c5198:     	mov	x22, x0
1006c519c:     	ldr	x8, [x25]
1006c51a0:     	subs	x8, x8, #0x1
1006c51a4:     	str	x8, [x25]
1006c51a8:     	b.ne	0x1006c51bc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1398>
1006c51ac:     	ldr	x8, [x25, #0x8]
1006c51b0:     	ldr	x8, [x8, #0x30]
1006c51b4:     	mov	x0, x25
1006c51b8:     	blr	x8
1006c51bc:     	cbz	x22, 0x1006c53d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b4>
1006c51c0:     	bl	0x1006c5fe8 <_module_var_accessor_backend$services$canvas_collaboration$host_identity$timedelta>
1006c51c4:     	cbz	x0, 0x1006c5944 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1b20>
1006c51c8:     	mov	x1, x0
1006c51cc:     	mov	w8, #0x16               ; =22
1006c51d0:     	str	w8, [x20, #0x28]
1006c51d4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c51d8:     	add	x8, x8, #0x778
1006c51dc:     	ldp	x9, x3, [x8]
1006c51e0:     	add	x2, x9, #0x18
1006c51e4:     	ldr	x0, [sp, #0x90]
1006c51e8:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
1006c51ec:     	cbz	x0, 0x1006c52b0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x148c>
1006c51f0:     	mov	x25, x0
1006c51f4:     	mov	x0, x28
1006c51f8:     	mov	x1, x25
1006c51fc:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
1006c5200:     	mov	x24, x0
1006c5204:     	ldr	x8, [x25]
1006c5208:     	subs	x8, x8, #0x1
1006c520c:     	str	x8, [x25]
1006c5210:     	b.ne	0x1006c5224 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1400>
1006c5214:     	ldr	x8, [x25, #0x8]
1006c5218:     	ldr	x8, [x8, #0x30]
1006c521c:     	mov	x0, x25
1006c5220:     	blr	x8
1006c5224:     	cbz	x24, 0x1006c52b0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x148c>
1006c5228:     	mov	w8, #0x14               ; =20
1006c522c:     	str	w8, [x20, #0x28]
1006c5230:     	ldr	x0, [sp, #0x90]
1006c5234:     	mov	x1, x22
1006c5238:     	mov	x2, x24
1006c523c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006c5240:     	mov	x25, x0
1006c5244:     	ldr	x8, [x22]
1006c5248:     	subs	x8, x8, #0x1
1006c524c:     	str	x8, [x22]
1006c5250:     	b.eq	0x1006c52f8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x14d4>
1006c5254:     	ldr	x8, [x24]
1006c5258:     	subs	x8, x8, #0x1
1006c525c:     	str	x8, [x24]
1006c5260:     	b.eq	0x1006c5318 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x14f4>
1006c5264:     	cbnz	x25, 0x1006c532c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1508>
1006c5268:     	b	0x1006c53d4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b0>
1006c526c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c5270:     	ldr	x2, [x8, #0x710]
1006c5274:     	sub	x1, x29, #0xa0
1006c5278:     	mov	x0, x19
1006c527c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006c5280:     	ldr	x8, [x22]
1006c5284:     	subs	x8, x8, #0x1
1006c5288:     	str	x8, [x22]
1006c528c:     	b.ne	0x1006c52a0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x147c>
1006c5290:     	ldr	x8, [x22, #0x8]
1006c5294:     	ldr	x8, [x8, #0x30]
1006c5298:     	mov	x0, x22
1006c529c:     	blr	x8
1006c52a0:     	mov	x22, #0x0               ; =0
1006c52a4:     	mov	x28, #0x0               ; =0
1006c52a8:     	mov	w25, #0x13              ; =19
1006c52ac:     	b	0x1006c4d74 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0xf50>
1006c52b0:     	ldr	x9, [sp, #0x90]
1006c52b4:     	ldr	q0, [x9, #0x60]
1006c52b8:     	stur	q0, [x29, #-0xa0]
1006c52bc:     	ldr	x8, [x9, #0x70]
1006c52c0:     	stur	x8, [x29, #-0x90]
1006c52c4:     	stp	xzr, xzr, [x9, #0x68]
1006c52c8:     	str	xzr, [x9, #0x60]
1006c52cc:     	ldr	x8, [x22]
1006c52d0:     	subs	x8, x8, #0x1
1006c52d4:     	str	x8, [x22]
1006c52d8:     	b.ne	0x1006c52ec <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x14c8>
1006c52dc:     	ldr	x8, [x22, #0x8]
1006c52e0:     	ldr	x8, [x8, #0x30]
1006c52e4:     	mov	x0, x22
1006c52e8:     	blr	x8
1006c52ec:     	mov	x22, #0x0               ; =0
1006c52f0:     	mov	w25, #0x16              ; =22
1006c52f4:     	b	0x1006c53f8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15d4>
1006c52f8:     	ldr	x8, [x22, #0x8]
1006c52fc:     	ldr	x8, [x8, #0x30]
1006c5300:     	mov	x0, x22
1006c5304:     	blr	x8
1006c5308:     	ldr	x8, [x24]
1006c530c:     	subs	x8, x8, #0x1
1006c5310:     	str	x8, [x24]
1006c5314:     	b.ne	0x1006c5264 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1440>
1006c5318:     	ldr	x8, [x24, #0x8]
1006c531c:     	ldr	x8, [x8, #0x30]
1006c5320:     	mov	x0, x24
1006c5324:     	blr	x8
1006c5328:     	cbz	x25, 0x1006c53d4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b0>
1006c532c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c5330:     	ldr	x2, [x8, #0x788]
1006c5334:     	ldr	x0, [sp, #0x90]
1006c5338:     	mov	x1, x25
1006c533c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c5340:     	mov	x24, x0
1006c5344:     	ldr	x8, [x25]
1006c5348:     	subs	x8, x8, #0x1
1006c534c:     	str	x8, [x25]
1006c5350:     	b.ne	0x1006c5364 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1540>
1006c5354:     	ldr	x8, [x25, #0x8]
1006c5358:     	ldr	x8, [x8, #0x30]
1006c535c:     	mov	x0, x25
1006c5360:     	blr	x8
1006c5364:     	cbz	x24, 0x1006c53d4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b0>
1006c5368:     	mov	w8, #0x16               ; =22
1006c536c:     	str	w8, [x20, #0x28]
1006c5370:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c5374:     	ldr	x2, [x8, #0x790]
1006c5378:     	ldp	x1, x0, [sp, #0x88]
1006c537c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006c5380:     	cbz	x0, 0x1006c5408 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15e4>
1006c5384:     	mov	x25, x0
1006c5388:     	mov	w8, #0x14               ; =20
1006c538c:     	str	w8, [x20, #0x28]
1006c5390:     	ldr	x8, [sp, #0x78]
1006c5394:     	stp	x8, x0, [x29, #-0x80]
1006c5398:     	sub	x2, x29, #0x80
1006c539c:     	ldr	x0, [sp, #0x90]
1006c53a0:     	mov	x1, x24
1006c53a4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006c53a8:     	mov	x22, x0
1006c53ac:     	ldr	x8, [x24]
1006c53b0:     	subs	x8, x8, #0x1
1006c53b4:     	str	x8, [x24]
1006c53b8:     	b.eq	0x1006c5444 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1620>
1006c53bc:     	ldr	x8, [x25]
1006c53c0:     	subs	x8, x8, #0x1
1006c53c4:     	str	x8, [x25]
1006c53c8:     	b.eq	0x1006c5464 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1640>
1006c53cc:     	cbnz	x22, 0x1006c5478 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1654>
1006c53d0:     	b	0x1006c53d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b4>
1006c53d4:     	mov	x22, #0x0               ; =0
1006c53d8:     	ldr	x9, [sp, #0x90]
1006c53dc:     	ldr	q0, [x9, #0x60]
1006c53e0:     	stur	q0, [x29, #-0xa0]
1006c53e4:     	ldr	x8, [x9, #0x70]
1006c53e8:     	stur	x8, [x29, #-0x90]
1006c53ec:     	stp	xzr, xzr, [x9, #0x68]
1006c53f0:     	str	xzr, [x9, #0x60]
1006c53f4:     	mov	w25, #0x14              ; =20
1006c53f8:     	ldp	x27, x9, [sp, #0x78]
1006c53fc:     	mov	x10, x23
1006c5400:     	ldr	x21, [sp, #0x70]
1006c5404:     	b	0x1006c40d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x2b4>
1006c5408:     	ldr	x9, [sp, #0x90]
1006c540c:     	ldr	q0, [x9, #0x60]
1006c5410:     	stur	q0, [x29, #-0xa0]
1006c5414:     	ldr	x8, [x9, #0x70]
1006c5418:     	stur	x8, [x29, #-0x90]
1006c541c:     	stp	xzr, xzr, [x9, #0x68]
1006c5420:     	str	xzr, [x9, #0x60]
1006c5424:     	ldr	x8, [x24]
1006c5428:     	subs	x8, x8, #0x1
1006c542c:     	str	x8, [x24]
1006c5430:     	b.ne	0x1006c52ec <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x14c8>
1006c5434:     	ldr	x8, [x24, #0x8]
1006c5438:     	ldr	x8, [x8, #0x30]
1006c543c:     	mov	x0, x24
1006c5440:     	b	0x1006c52e8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x14c4>
1006c5444:     	ldr	x8, [x24, #0x8]
1006c5448:     	ldr	x8, [x8, #0x30]
1006c544c:     	mov	x0, x24
1006c5450:     	blr	x8
1006c5454:     	ldr	x8, [x25]
1006c5458:     	subs	x8, x8, #0x1
1006c545c:     	str	x8, [x25]
1006c5460:     	b.ne	0x1006c53cc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15a8>
1006c5464:     	ldr	x8, [x25, #0x8]
1006c5468:     	ldr	x8, [x8, #0x30]
1006c546c:     	mov	x0, x25
1006c5470:     	blr	x8
1006c5474:     	cbz	x22, 0x1006c53d8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15b4>
1006c5478:     	adrp	x19, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c547c:     	add	x19, x19, #0x798
1006c5480:     	ldr	x25, [x19]
1006c5484:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006c5488:     	add	x8, x8, #0xf78
1006c548c:     	ldr	x21, [x8, #0x18]
1006c5490:     	mov	w0, #0x5                ; =5
1006c5494:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006c5498:     	mov	x24, x0
1006c549c:     	mov	x1, x25
1006c54a0:     	mov	x2, x21
1006c54a4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006c54a8:     	ldr	x19, [x19, #0x8]
1006c54ac:     	bl	0x1006c610c <_module_var_accessor_backend$services$canvas_collaboration$host_identity$secrets>
1006c54b0:     	cbz	x0, 0x1006c5c2c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1e08>
1006c54b4:     	mov	x1, x0
1006c54b8:     	mov	w8, #0x17               ; =23
1006c54bc:     	str	w8, [x20, #0x28]
1006c54c0:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c54c4:     	add	x8, x8, #0x7b0
1006c54c8:     	ldp	x2, x8, [x8]
1006c54cc:     	ldr	x3, [x8, #0x18]
1006c54d0:     	ldr	x0, [sp, #0x90]
1006c54d4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1006c54d8:     	cbz	x0, 0x1006c55e8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x17c4>
1006c54dc:     	mov	x25, x0
1006c54e0:     	mov	x0, x24
1006c54e4:     	mov	x1, x19
1006c54e8:     	mov	x2, x25
1006c54ec:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006c54f0:     	ldr	x8, [x25]
1006c54f4:     	subs	x8, x8, #0x1
1006c54f8:     	str	x8, [x25]
1006c54fc:     	b.ne	0x1006c5510 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x16ec>
1006c5500:     	ldr	x8, [x25, #0x8]
1006c5504:     	ldr	x8, [x8, #0x30]
1006c5508:     	mov	x0, x25
1006c550c:     	blr	x8
1006c5510:     	adrp	x25, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c5514:     	add	x25, x25, #0x7c0
1006c5518:     	ldr	x1, [x25]
1006c551c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006c5520:     	add	x8, x8, #0xf78
1006c5524:     	ldr	x2, [x8, #0x10]
1006c5528:     	mov	x0, x24
1006c552c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006c5530:     	ldp	x8, x2, [x25, #0x8]
1006c5534:     	str	x8, [sp, #0x68]
1006c5538:     	ldr	x0, [sp, #0x90]
1006c553c:     	mov	x1, x22
1006c5540:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c5544:     	cbz	x0, 0x1006c58a0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a7c>
1006c5548:     	mov	x19, x0
1006c554c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c5550:     	ldr	x2, [x8, #0x7d8]
1006c5554:     	ldr	x0, [sp, #0x90]
1006c5558:     	mov	x1, x23
1006c555c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c5560:     	cbz	x0, 0x1006c560c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x17e8>
1006c5564:     	mov	x25, x0
1006c5568:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c556c:     	ldr	x2, [x8, #0x7e0]
1006c5570:     	ldr	x0, [sp, #0x90]
1006c5574:     	mov	x1, x25
1006c5578:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c557c:     	mov	x27, x0
1006c5580:     	ldr	x8, [x25]
1006c5584:     	subs	x8, x8, #0x1
1006c5588:     	str	x8, [x25]
1006c558c:     	b.ne	0x1006c55a0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x177c>
1006c5590:     	ldr	x8, [x25, #0x8]
1006c5594:     	ldr	x8, [x8, #0x30]
1006c5598:     	mov	x0, x25
1006c559c:     	blr	x8
1006c55a0:     	cbz	x27, 0x1006c560c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x17e8>
1006c55a4:     	mov	w8, #0x18               ; =24
1006c55a8:     	str	w8, [x20, #0x28]
1006c55ac:     	ldr	x0, [sp, #0x90]
1006c55b0:     	mov	x1, x19
1006c55b4:     	mov	x2, x27
1006c55b8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006c55bc:     	mov	x21, x0
1006c55c0:     	ldr	x8, [x19]
1006c55c4:     	subs	x8, x8, #0x1
1006c55c8:     	str	x8, [x19]
1006c55cc:     	b.eq	0x1006c564c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1828>
1006c55d0:     	ldr	x8, [x27]
1006c55d4:     	subs	x8, x8, #0x1
1006c55d8:     	str	x8, [x27]
1006c55dc:     	b.eq	0x1006c566c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1848>
1006c55e0:     	cbnz	x21, 0x1006c5680 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x185c>
1006c55e4:     	b	0x1006c58a0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a7c>
1006c55e8:     	ldr	x9, [sp, #0x90]
1006c55ec:     	ldr	q0, [x9, #0x60]
1006c55f0:     	stur	q0, [x29, #-0xa0]
1006c55f4:     	ldr	x8, [x9, #0x70]
1006c55f8:     	stur	x8, [x29, #-0x90]
1006c55fc:     	stp	xzr, xzr, [x9, #0x68]
1006c5600:     	str	xzr, [x9, #0x60]
1006c5604:     	mov	w25, #0x17              ; =23
1006c5608:     	b	0x1006c58c0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a9c>
1006c560c:     	ldr	x9, [sp, #0x90]
1006c5610:     	ldr	q0, [x9, #0x60]
1006c5614:     	stur	q0, [x29, #-0xa0]
1006c5618:     	ldr	x8, [x9, #0x70]
1006c561c:     	stur	x8, [x29, #-0x90]
1006c5620:     	stp	xzr, xzr, [x9, #0x68]
1006c5624:     	str	xzr, [x9, #0x60]
1006c5628:     	ldr	x8, [x19]
1006c562c:     	subs	x8, x8, #0x1
1006c5630:     	str	x8, [x19]
1006c5634:     	b.ne	0x1006c58bc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a98>
1006c5638:     	ldr	x8, [x19, #0x8]
1006c563c:     	ldr	x8, [x8, #0x30]
1006c5640:     	mov	x0, x19
1006c5644:     	blr	x8
1006c5648:     	b	0x1006c58bc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a98>
1006c564c:     	ldr	x8, [x19, #0x8]
1006c5650:     	ldr	x8, [x8, #0x30]
1006c5654:     	mov	x0, x19
1006c5658:     	blr	x8
1006c565c:     	ldr	x8, [x27]
1006c5660:     	subs	x8, x8, #0x1
1006c5664:     	str	x8, [x27]
1006c5668:     	b.ne	0x1006c55e0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x17bc>
1006c566c:     	ldr	x8, [x27, #0x8]
1006c5670:     	ldr	x8, [x8, #0x30]
1006c5674:     	mov	x0, x27
1006c5678:     	blr	x8
1006c567c:     	cbz	x21, 0x1006c58a0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a7c>
1006c5680:     	adrp	x19, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c5684:     	ldr	x2, [x19, #0x7e8]
1006c5688:     	ldr	x0, [sp, #0x90]
1006c568c:     	mov	x1, x21
1006c5690:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c5694:     	mov	x25, x0
1006c5698:     	ldr	x8, [x21]
1006c569c:     	subs	x8, x8, #0x1
1006c56a0:     	str	x8, [x21]
1006c56a4:     	b.ne	0x1006c56b8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1894>
1006c56a8:     	ldr	x8, [x21, #0x8]
1006c56ac:     	ldr	x8, [x8, #0x30]
1006c56b0:     	mov	x0, x21
1006c56b4:     	blr	x8
1006c56b8:     	cbz	x25, 0x1006c58a0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a7c>
1006c56bc:     	mov	w8, #0x18               ; =24
1006c56c0:     	str	w8, [x20, #0x28]
1006c56c4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c56c8:     	ldr	x2, [x8, #0x7f0]
1006c56cc:     	ldr	x0, [sp, #0x90]
1006c56d0:     	mov	x1, x25
1006c56d4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006c56d8:     	mov	x21, x0
1006c56dc:     	ldr	x8, [x25]
1006c56e0:     	subs	x8, x8, #0x1
1006c56e4:     	str	x8, [x25]
1006c56e8:     	b.ne	0x1006c56fc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x18d8>
1006c56ec:     	ldr	x8, [x25, #0x8]
1006c56f0:     	ldr	x8, [x8, #0x30]
1006c56f4:     	mov	x0, x25
1006c56f8:     	blr	x8
1006c56fc:     	cbz	x21, 0x1006c58a0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a7c>
1006c5700:     	mov	x0, x24
1006c5704:     	ldr	x1, [sp, #0x68]
1006c5708:     	mov	x2, x21
1006c570c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006c5710:     	ldr	x8, [x21]
1006c5714:     	subs	x8, x8, #0x1
1006c5718:     	str	x8, [x21]
1006c571c:     	b.ne	0x1006c5730 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x190c>
1006c5720:     	ldr	x8, [x21, #0x8]
1006c5724:     	ldr	x8, [x8, #0x30]
1006c5728:     	mov	x0, x21
1006c572c:     	blr	x8
1006c5730:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c5734:     	add	x8, x8, #0x7f8
1006c5738:     	ldp	x9, x2, [x8]
1006c573c:     	str	x9, [sp, #0x58]
1006c5740:     	ldr	x0, [sp, #0x90]
1006c5744:     	ldr	x1, [sp, #0x78]
1006c5748:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c574c:     	str	x0, [sp, #0x68]
1006c5750:     	cbz	x0, 0x1006c5c08 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1de4>
1006c5754:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c5758:     	ldr	x2, [x8, #0x7d8]
1006c575c:     	ldr	x0, [sp, #0x90]
1006c5760:     	mov	x1, x23
1006c5764:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c5768:     	cbz	x0, 0x1006c590c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1ae8>
1006c576c:     	mov	x25, x0
1006c5770:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c5774:     	ldr	x2, [x8, #0x7e0]
1006c5778:     	ldr	x0, [sp, #0x90]
1006c577c:     	mov	x1, x25
1006c5780:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c5784:     	str	x0, [sp, #0x60]
1006c5788:     	ldr	x8, [x25]
1006c578c:     	subs	x8, x8, #0x1
1006c5790:     	str	x8, [x25]
1006c5794:     	b.ne	0x1006c57a8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1984>
1006c5798:     	ldr	x8, [x25, #0x8]
1006c579c:     	ldr	x8, [x8, #0x30]
1006c57a0:     	mov	x0, x25
1006c57a4:     	blr	x8
1006c57a8:     	ldr	x8, [sp, #0x60]
1006c57ac:     	cbz	x8, 0x1006c590c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1ae8>
1006c57b0:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c57b4:     	ldr	x2, [x8, #0x808]
1006c57b8:     	ldr	x0, [sp, #0x90]
1006c57bc:     	mov	x1, x23
1006c57c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c57c4:     	cbz	x0, 0x1006c596c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1b48>
1006c57c8:     	mov	x25, x0
1006c57cc:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c57d0:     	ldr	x2, [x8, #0x810]
1006c57d4:     	ldr	x0, [sp, #0x90]
1006c57d8:     	mov	x1, x25
1006c57dc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c57e0:     	mov	x21, x0
1006c57e4:     	ldr	x8, [x25]
1006c57e8:     	subs	x8, x8, #0x1
1006c57ec:     	str	x8, [x25]
1006c57f0:     	b.ne	0x1006c5804 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x19e0>
1006c57f4:     	ldr	x8, [x25, #0x8]
1006c57f8:     	ldr	x8, [x8, #0x30]
1006c57fc:     	mov	x0, x25
1006c5800:     	blr	x8
1006c5804:     	cbz	x21, 0x1006c596c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1b48>
1006c5808:     	mov	w25, #0x19              ; =25
1006c580c:     	str	w25, [x20, #0x28]
1006c5810:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c5814:     	ldr	x2, [x8, #0x818]
1006c5818:     	ldr	x0, [sp, #0x90]
1006c581c:     	mov	x1, x23
1006c5820:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006c5824:     	cbz	x0, 0x1006c59e0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1bbc>
1006c5828:     	mov	x27, x0
1006c582c:     	str	w25, [x20, #0x28]
1006c5830:     	ldp	x8, x25, [sp, #0x60]
1006c5834:     	stp	x8, x21, [x29, #-0x80]
1006c5838:     	stur	x0, [x29, #-0x70]
1006c583c:     	sub	x2, x29, #0x80
1006c5840:     	ldr	x0, [sp, #0x90]
1006c5844:     	mov	x1, x25
1006c5848:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
1006c584c:     	str	x0, [sp, #0x50]
1006c5850:     	ldr	x8, [x25]
1006c5854:     	subs	x8, x8, #0x1
1006c5858:     	str	x8, [x25]
1006c585c:     	b.eq	0x1006c5a38 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1c14>
1006c5860:     	ldr	x9, [sp, #0x60]
1006c5864:     	ldr	x8, [x9]
1006c5868:     	subs	x8, x8, #0x1
1006c586c:     	str	x8, [x9]
1006c5870:     	b.eq	0x1006c5a5c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1c38>
1006c5874:     	ldr	x8, [x21]
1006c5878:     	subs	x8, x8, #0x1
1006c587c:     	str	x8, [x21]
1006c5880:     	b.eq	0x1006c5a7c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1c58>
1006c5884:     	ldr	x8, [x27]
1006c5888:     	subs	x8, x8, #0x1
1006c588c:     	str	x8, [x27]
1006c5890:     	b.eq	0x1006c5a9c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1c78>
1006c5894:     	ldr	x8, [sp, #0x50]
1006c5898:     	cbnz	x8, 0x1006c5ab4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1c90>
1006c589c:     	b	0x1006c5c08 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1de4>
1006c58a0:     	ldr	x9, [sp, #0x90]
1006c58a4:     	ldr	q0, [x9, #0x60]
1006c58a8:     	stur	q0, [x29, #-0xa0]
1006c58ac:     	ldr	x8, [x9, #0x70]
1006c58b0:     	stur	x8, [x29, #-0x90]
1006c58b4:     	stp	xzr, xzr, [x9, #0x68]
1006c58b8:     	str	xzr, [x9, #0x60]
1006c58bc:     	mov	w25, #0x18              ; =24
1006c58c0:     	ldr	x8, [x24]
1006c58c4:     	subs	x8, x8, #0x1
1006c58c8:     	str	x8, [x24]
1006c58cc:     	b.ne	0x1006c53f8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15d4>
1006c58d0:     	ldr	x8, [x24, #0x8]
1006c58d4:     	ldr	x8, [x8, #0x30]
1006c58d8:     	mov	x0, x24
1006c58dc:     	blr	x8
1006c58e0:     	b	0x1006c53f8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x15d4>
1006c58e4:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c58e8:     	ldr	x2, [x8, #0x758]
1006c58ec:     	sub	x1, x29, #0xa0
1006c58f0:     	ldr	x0, [sp, #0x90]
1006c58f4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006c58f8:     	ldr	x8, [x22]
1006c58fc:     	subs	x8, x8, #0x1
1006c5900:     	str	x8, [x22]
1006c5904:     	b.ne	0x1006c512c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1308>
1006c5908:     	b	0x1006c511c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x12f8>
1006c590c:     	ldr	x9, [sp, #0x90]
1006c5910:     	ldr	q0, [x9, #0x60]
1006c5914:     	stur	q0, [x29, #-0xa0]
1006c5918:     	ldr	x8, [x9, #0x70]
1006c591c:     	stur	x8, [x29, #-0x90]
1006c5920:     	stp	xzr, xzr, [x9, #0x68]
1006c5924:     	str	xzr, [x9, #0x60]
1006c5928:     	ldr	x9, [sp, #0x68]
1006c592c:     	ldr	x8, [x9]
1006c5930:     	subs	x8, x8, #0x1
1006c5934:     	str	x8, [x9]
1006c5938:     	b.ne	0x1006c59c0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1b9c>
1006c593c:     	ldr	x0, [sp, #0x68]
1006c5940:     	b	0x1006c59cc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1ba8>
1006c5944:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c5948:     	ldr	x2, [x8, #0x758]
1006c594c:     	sub	x1, x29, #0xa0
1006c5950:     	ldr	x0, [sp, #0x90]
1006c5954:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006c5958:     	ldr	x8, [x22]
1006c595c:     	subs	x8, x8, #0x1
1006c5960:     	str	x8, [x22]
1006c5964:     	b.ne	0x1006c52ec <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x14c8>
1006c5968:     	b	0x1006c52dc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x14b8>
1006c596c:     	ldr	x9, [sp, #0x90]
1006c5970:     	ldr	q0, [x9, #0x60]
1006c5974:     	stur	q0, [x29, #-0xa0]
1006c5978:     	ldr	x8, [x9, #0x70]
1006c597c:     	stur	x8, [x29, #-0x90]
1006c5980:     	stp	xzr, xzr, [x9, #0x68]
1006c5984:     	str	xzr, [x9, #0x60]
1006c5988:     	ldr	x9, [sp, #0x68]
1006c598c:     	ldr	x8, [x9]
1006c5990:     	subs	x8, x8, #0x1
1006c5994:     	str	x8, [x9]
1006c5998:     	b.ne	0x1006c59ac <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1b88>
1006c599c:     	ldr	x0, [sp, #0x68]
1006c59a0:     	ldr	x8, [x0, #0x8]
1006c59a4:     	ldr	x8, [x8, #0x30]
1006c59a8:     	blr	x8
1006c59ac:     	ldr	x9, [sp, #0x60]
1006c59b0:     	ldr	x8, [x9]
1006c59b4:     	subs	x8, x8, #0x1
1006c59b8:     	str	x8, [x9]
1006c59bc:     	b.eq	0x1006c59c8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1ba4>
1006c59c0:     	mov	w25, #0x19              ; =25
1006c59c4:     	b	0x1006c58c0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a9c>
1006c59c8:     	ldr	x0, [sp, #0x60]
1006c59cc:     	ldr	x8, [x0, #0x8]
1006c59d0:     	ldr	x8, [x8, #0x30]
1006c59d4:     	blr	x8
1006c59d8:     	mov	w25, #0x19              ; =25
1006c59dc:     	b	0x1006c58c0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a9c>
1006c59e0:     	ldr	x9, [sp, #0x90]
1006c59e4:     	ldr	q0, [x9, #0x60]
1006c59e8:     	stur	q0, [x29, #-0xa0]
1006c59ec:     	ldr	x8, [x9, #0x70]
1006c59f0:     	stur	x8, [x29, #-0x90]
1006c59f4:     	stp	xzr, xzr, [x9, #0x68]
1006c59f8:     	str	xzr, [x9, #0x60]
1006c59fc:     	ldr	x9, [sp, #0x68]
1006c5a00:     	ldr	x8, [x9]
1006c5a04:     	subs	x8, x8, #0x1
1006c5a08:     	str	x8, [x9]
1006c5a0c:     	b.eq	0x1006c5c44 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1e20>
1006c5a10:     	ldr	x9, [sp, #0x60]
1006c5a14:     	ldr	x8, [x9]
1006c5a18:     	subs	x8, x8, #0x1
1006c5a1c:     	str	x8, [x9]
1006c5a20:     	b.eq	0x1006c5c68 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1e44>
1006c5a24:     	ldr	x8, [x21]
1006c5a28:     	subs	x8, x8, #0x1
1006c5a2c:     	str	x8, [x21]
1006c5a30:     	b.ne	0x1006c58c0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a9c>
1006c5a34:     	b	0x1006c5c88 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1e64>
1006c5a38:     	ldr	x0, [sp, #0x68]
1006c5a3c:     	ldr	x8, [x0, #0x8]
1006c5a40:     	ldr	x8, [x8, #0x30]
1006c5a44:     	blr	x8
1006c5a48:     	ldr	x9, [sp, #0x60]
1006c5a4c:     	ldr	x8, [x9]
1006c5a50:     	subs	x8, x8, #0x1
1006c5a54:     	str	x8, [x9]
1006c5a58:     	b.ne	0x1006c5874 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a50>
1006c5a5c:     	ldr	x0, [sp, #0x60]
1006c5a60:     	ldr	x8, [x0, #0x8]
1006c5a64:     	ldr	x8, [x8, #0x30]
1006c5a68:     	blr	x8
1006c5a6c:     	ldr	x8, [x21]
1006c5a70:     	subs	x8, x8, #0x1
1006c5a74:     	str	x8, [x21]
1006c5a78:     	b.ne	0x1006c5884 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a60>
1006c5a7c:     	ldr	x8, [x21, #0x8]
1006c5a80:     	ldr	x8, [x8, #0x30]
1006c5a84:     	mov	x0, x21
1006c5a88:     	blr	x8
1006c5a8c:     	ldr	x8, [x27]
1006c5a90:     	subs	x8, x8, #0x1
1006c5a94:     	str	x8, [x27]
1006c5a98:     	b.ne	0x1006c5894 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a70>
1006c5a9c:     	ldr	x8, [x27, #0x8]
1006c5aa0:     	ldr	x8, [x8, #0x30]
1006c5aa4:     	mov	x0, x27
1006c5aa8:     	blr	x8
1006c5aac:     	ldr	x8, [sp, #0x50]
1006c5ab0:     	cbz	x8, 0x1006c5c08 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1de4>
1006c5ab4:     	ldr	x2, [x19, #0x7e8]
1006c5ab8:     	ldr	x0, [sp, #0x90]
1006c5abc:     	ldr	x19, [sp, #0x50]
1006c5ac0:     	mov	x1, x19
1006c5ac4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006c5ac8:     	mov	x25, x0
1006c5acc:     	ldr	x8, [x19]
1006c5ad0:     	subs	x8, x8, #0x1
1006c5ad4:     	str	x8, [x19]
1006c5ad8:     	b.ne	0x1006c5aec <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1cc8>
1006c5adc:     	ldr	x0, [sp, #0x50]
1006c5ae0:     	ldr	x8, [x0, #0x8]
1006c5ae4:     	ldr	x8, [x8, #0x30]
1006c5ae8:     	blr	x8
1006c5aec:     	cbz	x25, 0x1006c5c08 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1de4>
1006c5af0:     	mov	w8, #0x19               ; =25
1006c5af4:     	str	w8, [x20, #0x28]
1006c5af8:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c5afc:     	ldr	x2, [x8, #0x7f0]
1006c5b00:     	ldr	x0, [sp, #0x90]
1006c5b04:     	mov	x1, x25
1006c5b08:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1006c5b0c:     	mov	x19, x0
1006c5b10:     	ldr	x8, [x25]
1006c5b14:     	subs	x8, x8, #0x1
1006c5b18:     	str	x8, [x25]
1006c5b1c:     	b.ne	0x1006c5b30 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1d0c>
1006c5b20:     	ldr	x8, [x25, #0x8]
1006c5b24:     	ldr	x8, [x8, #0x30]
1006c5b28:     	mov	x0, x25
1006c5b2c:     	blr	x8
1006c5b30:     	cbz	x19, 0x1006c5c08 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1de4>
1006c5b34:     	mov	x0, x24
1006c5b38:     	ldr	x1, [sp, #0x58]
1006c5b3c:     	mov	x2, x19
1006c5b40:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006c5b44:     	ldr	x8, [x19]
1006c5b48:     	subs	x8, x8, #0x1
1006c5b4c:     	str	x8, [x19]
1006c5b50:     	b.ne	0x1006c5b64 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1d40>
1006c5b54:     	ldr	x8, [x19, #0x8]
1006c5b58:     	ldr	x8, [x8, #0x30]
1006c5b5c:     	mov	x0, x19
1006c5b60:     	blr	x8
1006c5b64:     	ldr	x8, [sp, #0x90]
1006c5b68:     	ldr	x0, [x8, #0x38]
1006c5b6c:     	bl	0x1006c3d8c <_popFrameStack>
1006c5b70:     	ldr	x9, [sp, #0x98]
1006c5b74:     	ldr	x8, [x9]
1006c5b78:     	subs	x8, x8, #0x1
1006c5b7c:     	str	x8, [x9]
1006c5b80:     	b.eq	0x1006c5c9c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1e78>
1006c5b84:     	ldr	x9, [sp, #0x88]
1006c5b88:     	ldr	x8, [x9]
1006c5b8c:     	subs	x8, x8, #0x1
1006c5b90:     	str	x8, [x9]
1006c5b94:     	b.eq	0x1006c5cc0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1e9c>
1006c5b98:     	ldr	x8, [x23]
1006c5b9c:     	subs	x8, x8, #0x1
1006c5ba0:     	str	x8, [x23]
1006c5ba4:     	b.eq	0x1006c5ce0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1ebc>
1006c5ba8:     	ldr	x9, [sp, #0x80]
1006c5bac:     	ldr	x8, [x9]
1006c5bb0:     	subs	x8, x8, #0x1
1006c5bb4:     	str	x8, [x9]
1006c5bb8:     	b.eq	0x1006c5d04 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1ee0>
1006c5bbc:     	ldr	x8, [x26]
1006c5bc0:     	subs	x8, x8, #0x1
1006c5bc4:     	str	x8, [x26]
1006c5bc8:     	b.eq	0x1006c5d24 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1f00>
1006c5bcc:     	ldr	x9, [sp, #0x78]
1006c5bd0:     	ldr	x8, [x9]
1006c5bd4:     	subs	x8, x8, #0x1
1006c5bd8:     	str	x8, [x9]
1006c5bdc:     	b.eq	0x1006c5d48 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1f24>
1006c5be0:     	ldr	x9, [sp, #0x70]
1006c5be4:     	ldr	x8, [x9]
1006c5be8:     	subs	x8, x8, #0x1
1006c5bec:     	str	x8, [x9]
1006c5bf0:     	b.eq	0x1006c5d6c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1f48>
1006c5bf4:     	ldr	x8, [x28]
1006c5bf8:     	subs	x8, x8, #0x1
1006c5bfc:     	str	x8, [x28]
1006c5c00:     	b.ne	0x1006c444c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x628>
1006c5c04:     	b	0x1006c5d8c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1f68>
1006c5c08:     	ldr	x9, [sp, #0x90]
1006c5c0c:     	ldr	q0, [x9, #0x60]
1006c5c10:     	stur	q0, [x29, #-0xa0]
1006c5c14:     	ldr	x8, [x9, #0x70]
1006c5c18:     	stur	x8, [x29, #-0x90]
1006c5c1c:     	stp	xzr, xzr, [x9, #0x68]
1006c5c20:     	str	xzr, [x9, #0x60]
1006c5c24:     	mov	w25, #0x19              ; =25
1006c5c28:     	b	0x1006c58c0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a9c>
1006c5c2c:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c5c30:     	ldr	x2, [x8, #0x7a8]
1006c5c34:     	sub	x1, x29, #0xa0
1006c5c38:     	ldr	x0, [sp, #0x90]
1006c5c3c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006c5c40:     	b	0x1006c5604 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x17e0>
1006c5c44:     	ldr	x0, [sp, #0x68]
1006c5c48:     	ldr	x8, [x0, #0x8]
1006c5c4c:     	ldr	x8, [x8, #0x30]
1006c5c50:     	blr	x8
1006c5c54:     	ldr	x9, [sp, #0x60]
1006c5c58:     	ldr	x8, [x9]
1006c5c5c:     	subs	x8, x8, #0x1
1006c5c60:     	str	x8, [x9]
1006c5c64:     	b.ne	0x1006c5a24 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1c00>
1006c5c68:     	ldr	x0, [sp, #0x60]
1006c5c6c:     	ldr	x8, [x0, #0x8]
1006c5c70:     	ldr	x8, [x8, #0x30]
1006c5c74:     	blr	x8
1006c5c78:     	ldr	x8, [x21]
1006c5c7c:     	subs	x8, x8, #0x1
1006c5c80:     	str	x8, [x21]
1006c5c84:     	b.ne	0x1006c58c0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a9c>
1006c5c88:     	ldr	x8, [x21, #0x8]
1006c5c8c:     	ldr	x8, [x8, #0x30]
1006c5c90:     	mov	x0, x21
1006c5c94:     	blr	x8
1006c5c98:     	b	0x1006c58c0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1a9c>
1006c5c9c:     	ldr	x0, [sp, #0x98]
1006c5ca0:     	ldr	x8, [x0, #0x8]
1006c5ca4:     	ldr	x8, [x8, #0x30]
1006c5ca8:     	blr	x8
1006c5cac:     	ldr	x9, [sp, #0x88]
1006c5cb0:     	ldr	x8, [x9]
1006c5cb4:     	subs	x8, x8, #0x1
1006c5cb8:     	str	x8, [x9]
1006c5cbc:     	b.ne	0x1006c5b98 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1d74>
1006c5cc0:     	ldr	x0, [sp, #0x88]
1006c5cc4:     	ldr	x8, [x0, #0x8]
1006c5cc8:     	ldr	x8, [x8, #0x30]
1006c5ccc:     	blr	x8
1006c5cd0:     	ldr	x8, [x23]
1006c5cd4:     	subs	x8, x8, #0x1
1006c5cd8:     	str	x8, [x23]
1006c5cdc:     	b.ne	0x1006c5ba8 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1d84>
1006c5ce0:     	ldr	x8, [x23, #0x8]
1006c5ce4:     	ldr	x8, [x8, #0x30]
1006c5ce8:     	mov	x0, x23
1006c5cec:     	blr	x8
1006c5cf0:     	ldr	x9, [sp, #0x80]
1006c5cf4:     	ldr	x8, [x9]
1006c5cf8:     	subs	x8, x8, #0x1
1006c5cfc:     	str	x8, [x9]
1006c5d00:     	b.ne	0x1006c5bbc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1d98>
1006c5d04:     	ldr	x0, [sp, #0x80]
1006c5d08:     	ldr	x8, [x0, #0x8]
1006c5d0c:     	ldr	x8, [x8, #0x30]
1006c5d10:     	blr	x8
1006c5d14:     	ldr	x8, [x26]
1006c5d18:     	subs	x8, x8, #0x1
1006c5d1c:     	str	x8, [x26]
1006c5d20:     	b.ne	0x1006c5bcc <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1da8>
1006c5d24:     	ldr	x8, [x26, #0x8]
1006c5d28:     	ldr	x8, [x8, #0x30]
1006c5d2c:     	mov	x0, x26
1006c5d30:     	blr	x8
1006c5d34:     	ldr	x9, [sp, #0x78]
1006c5d38:     	ldr	x8, [x9]
1006c5d3c:     	subs	x8, x8, #0x1
1006c5d40:     	str	x8, [x9]
1006c5d44:     	b.ne	0x1006c5be0 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1dbc>
1006c5d48:     	ldr	x0, [sp, #0x78]
1006c5d4c:     	ldr	x8, [x0, #0x8]
1006c5d50:     	ldr	x8, [x8, #0x30]
1006c5d54:     	blr	x8
1006c5d58:     	ldr	x9, [sp, #0x70]
1006c5d5c:     	ldr	x8, [x9]
1006c5d60:     	subs	x8, x8, #0x1
1006c5d64:     	str	x8, [x9]
1006c5d68:     	b.ne	0x1006c5bf4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x1dd0>
1006c5d6c:     	ldr	x0, [sp, #0x70]
1006c5d70:     	ldr	x8, [x0, #0x8]
1006c5d74:     	ldr	x8, [x8, #0x30]
1006c5d78:     	blr	x8
1006c5d7c:     	ldr	x8, [x28]
1006c5d80:     	subs	x8, x8, #0x1
1006c5d84:     	str	x8, [x28]
1006c5d88:     	b.ne	0x1006c444c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x628>
1006c5d8c:     	ldr	x8, [x28, #0x8]
1006c5d90:     	ldr	x8, [x8, #0x30]
1006c5d94:     	mov	x0, x28
1006c5d98:     	blr	x8
1006c5d9c:     	b	0x1006c444c <_impl_backend$services$canvas_collaboration$host_identity$$$function__1_new_identity+0x628>

00000001006c6230 <_impl_backend$services$canvas_collaboration$host_identity$$$function__2_persistent_host_identity>:
1006c6230:     	sub	sp, sp, #0x30
1006c6234:     	stp	x20, x19, [sp, #0x10]
1006c6238:     	stp	x29, x30, [sp, #0x20]
1006c623c:     	add	x29, sp, #0x20
1006c6240:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c6244:     	ldr	x8, [x8, #0x10]
1006c6248:     	ldr	x8, [x8]
1006c624c:     	str	x8, [sp, #0x8]
1006c6250:     	ldr	x0, [x2]
1006c6254:     	bl	0x102408a88 <_Nuitka_Cell_New1>
1006c6258:     	mov	x19, x0
1006c625c:     	str	x0, [sp]
1006c6260:     	ldr	x8, [x0]
1006c6264:     	add	x8, x8, #0x1
1006c6268:     	str	x8, [x0]
1006c626c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006c6270:     	ldr	x1, [x8, #0x990]
1006c6274:     	adrp	x8, 0x1025fd000 <__MergedGlobals.68+0xa8>
1006c6278:     	add	x8, x8, #0x610
1006c627c:     	ldr	x2, [x8, #0x318]
1006c6280:     	ldr	x4, [x8]
1006c6284:     	adrp	x0, 0x1006c6000 <_module_var_accessor_backend$services$canvas_collaboration$host_identity$timedelta+0x18>
1006c6288:     	add	x0, x0, #0x2f8
1006c628c:     	mov	x5, sp
1006c6290:     	mov	x3, #0x0                ; =0
1006c6294:     	mov	w6, #0x1                ; =1
1006c6298:     	mov	w7, #0x1a0              ; =416
1006c629c:     	bl	0x102405f44 <_Nuitka_Generator_New>
1006c62a0:     	ldr	x9, [x19]
1006c62a4:     	subs	x9, x9, #0x1
1006c62a8:     	str	x9, [x19]
1006c62ac:     	b.ne	0x1006c62cc <_impl_backend$services$canvas_collaboration$host_identity$$$function__2_persistent_host_identity+0x9c>
1006c62b0:     	mov	x8, x19
1006c62b4:     	ldr	x9, [x19, #0x8]
1006c62b8:     	ldr	x9, [x9, #0x30]
1006c62bc:     	mov	x19, x0
1006c62c0:     	mov	x0, x8
1006c62c4:     	blr	x9
1006c62c8:     	mov	x0, x19
1006c62cc:     	ldr	x8, [sp, #0x8]
1006c62d0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006c62d4:     	ldr	x9, [x9, #0x10]
1006c62d8:     	ldr	x9, [x9]
1006c62dc:     	cmp	x9, x8
1006c62e0:     	b.ne	0x1006c62f4 <_impl_backend$services$canvas_collaboration$host_identity$$$function__2_persistent_host_identity+0xc4>
1006c62e4:     	ldp	x29, x30, [sp, #0x20]
1006c62e8:     	ldp	x20, x19, [sp, #0x10]
1006c62ec:     	add	sp, sp, #0x30
1006c62f0:     	ret
1006c62f4:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

